#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "TJRATCASO.CH"

Function __TJRATCASO() // Function Dummy
ApMsgInfo( 'TJRATCASO -> Utilizar Classe ao inves da funcao' )
Return NIL 

Class TJRATCASO From FWSerialize

	Data	oDlg
	Data	lOk
	//Campos exibidos na tela
	//Variáveis
	Data	cTipoRat
	Data	cEscrit
	Data	cFatura
	Data	cPreFt
	
	Data	CampoRat
	Data	cCliente
	Data	cLoja
	Data	cRazao
	Data	cMoeda
	Data	nVlRatFat
	Data	nTotCaso
	Data	nSaldoCaso
	Data	cGetCCli
	Data	cGetCLoja
	Data	cGetContr
	Data	cGetCCaso
	Data	cGetValor

	// Ojbetos
	Data	oGetEscrit
	Data	oGetFatura
	Data	oGetCClien
	Data	oGetCLoja
	Data	oGetContr
	Data	oGetDClien
	Data	oGetMoeda
	Data	oGetVlFat
	Data	oGetVlCas
	Data	oGetSldCas
	Data	oGetCodCliCaso
	Data	oGetCodLojCaso
	Data	oGetCodCaso
	Data	oGetVlCaso

	Data	oLbxRatCas

	Data	aItems

	Method New(cEscrit, cFatura, cTipo, cCodPre ) Constructor
	Method GetTipoRat()
	Method GetEscrit()
	Method GetFatura()
	Method GetPreFt()
	Method GetCliente()
	Method GetLoja()
	Method GetQtdItems()
	Method GetQtdCaso()
	Method GetGrdCaso(nLinha)

	Method LimpaLista()
	Method addItem( aItem )
	Method addCaso()
	Method remCaso()
	Method remItem()
	Method SomaCol( ncol )

	Method RefreshList( nItem )
	Method RefreshCampos()
	Method SelItem( nItem )
	Method LoadCasos()  
	Method AtualizaSld()
	Method InsereSaldo()
	Method ZeraSaldo()
	Method DrawScreen()
	Method ActiveScreen()
	
	Method ValidaCampos(cAlias)
	Method ValidaSaldos() 
	Method RateioPF() 
	Method RateioF() 
	Method Cancela()
	Method Confirma()
	Method VldDescCas()

EndClass

Method New(cEscrit, cFatura, cTipo, cCodPre)  Class TJRATCASO
	Local cCodMoeda
	Local cCampoRat

	self:aItems	:= {}

	If Empty(cCodPre)

		self:cEscrit	:= cEscrit
		self:cFatura	:= cFatura
		self:cTipoRat	:= cTipo
		self:cPreFt		:= ""
	
		If cTipo == "1" //Rateio do Desconto Especial
			cCampoRat := "NXA_VLDSCE"
		ElseIf cTipo == "2" //Rateio do Acréscimo
			cCampoRat := "NXA_VLACRE"
		ElseIf cTipo == "3" //Rateio do Desconto do Pagador
			cCampoRat := "NXA_VLDSCP"
		EndIF
	
		self:cCliente	:= POSICIONE("NXA",1,xFilial("NXA")+self:GetEscrit()+self:GetFatura() , "NXA_CCLIEN" )
		self:cLoja		:= POSICIONE("NXA",1,xFilial("NXA")+self:GetEscrit()+self:GetFatura() , "NXA_CLOJA" )
	
		cCodMoeda		:= POSICIONE("NXA",1,xFilial("NXA")+self:GetEscrit()+self:GetFatura() , "NXA_CMOEDA" )
		self:cMoeda		:= POSICIONE("CTO",1,xFilial("CTO")+cCodMoeda, "CTO_SIMB" )
	
		self:nVlRatFat	:= POSICIONE("NXA",1,xFilial("NXA")+self:GetEscrit()+self:GetFatura() , cCampoRat )
		self:cRazao		:= POSICIONE("SA1",1,xFilial("SA1")+self:GetCliente()+self:GetLoja()  , "A1_NOME" )
	
	Else
		self:cTipoRat	:= "1"		
		self:cPreFt		:= cCodPre
		self:cFatura	:= cCodPre
		self:cCliente	:= POSICIONE("NX0",1,xFilial("NX0")+self:cPreFt , "NX0_CCLIEN" )
		self:cLoja		:= POSICIONE("NX0",1,xFilial("NX0")+self:cPreFt , "NX0_CLOJA" )
	
		cCodMoeda		:= POSICIONE("NX0",1,xFilial("NX0")+self:cPreFt , "NX0_CMOEDA" )
		self:cMoeda		:= POSICIONE("CTO",1,xFilial("CTO")+cCodMoeda	, "CTO_SIMB" )
	
		self:nVlRatFat	:= FwFldGet("NX0_DESCH")//POSICIONE("NX0",1,xFilial("NX0")+self:cPreFt , "NX0_DESCH" )
		self:cRazao		:= POSICIONE("SA1",1,xFilial("SA1")+self:GetCliente()+self:GetLoja()  , "A1_NOME" )
	EndIf


	self:nTotCaso		:= 0
	self:nSaldoCaso		:= self:nVlRatFat

	self:cGetCCli		:= CriaVar('NVE_CCLIEN', .F.)
	self:cGetCLoja		:= CriaVar('NVE_LCLIEN', .F.)
	self:cGetContr		:= CriaVar('NT0_COD'   , .F.)
	self:cGetCCaso		:= CriaVar('NVE_NUMCAS', .F.)
	self:cGetValor		:= 0
			
	self:LoadCasos()

Return self

Method GetTipoRat() Class TJRATCASO
Return self:cTipoRat

Method GetEscrit() Class TJRATCASO
Return self:cEscrit

Method GetFatura() Class TJRATCASO
Return self:cFatura

Method GetPreFt() Class TJRATCASO
Return self:cPreFt

Method GetCliente() Class TJRATCASO
Return self:cCliente

Method GetLoja() Class TJRATCASO
Return self:cLoja

Method GetQtdItems() Class TJRATCASO
Return len(self:aItems)

Method GetQtdCaso() Class TJRATCASO
 Local nQtdCasos
 	If len(self:aItems) == 1 .AND. Empty(self:aItems[1])
 		nQtdCasos := 0
 	Else
 		nQtdCasos := len(self:aItems)
 	EndIf
Return nQtdCasos

Method GetGrdCaso(nLinha) Class TJRATCASO
	If nLinha <= 0 .OR. nLinha > len( self:aItems )
		nLinha := self:oLbxRatCas:nAt
	EndIf
	
return ( { self:aItems[nLinha][ 2], self:aItems[nLinha][ 3], self:aItems[nLinha][ 5], self:aItems[nLinha][ 6], self:aItems[nLinha][ 8] } )

Method	LimpaLista() Class TJRATCASO 
	Local aTemp	:= {}

	Local cClien		:= CriaVar('NVE_CCLIEN' ,.F. )
	Local cLoja			:= CriaVar('NVE_LCLIEN' ,.F.)
	Local cCaso			:= CriaVar('NVE_NUMCAS' ,.F.)
	Local cContr		:= CriaVar('NT0_COD'    ,.F.)

	Local cNomeCli		:= CriaVar('A1_NOME' ,.F.)
	Local cTitCaso		:= CriaVar('NVE_TITULO' ,.F.)

	Local cGetValor		:= 0
	
	aadd(aTemp,  {"", cClien, cLoja, cNomeCli, cContr, cCaso,  cTitCaso, cGetValor }   )

	self:aItems := {}
	aadd(self:aItems, aTemp[1] )

Return nil

Method addItem(aItem) Class TJRATCASO
	Local aRet := {.F., "addItem" }

	If Len( self:aItems ) == 1 .AND. Empty(self:aItems[1][2])
		self:aItems := {}
	EndIf
	
	If !Empty(self:aItems) .AND. len(self:aItems[1]) <> len(aItem)
		aRet := {.F., "addItem: len(self:aItems[1]) <> len(aItem) "}
		
	else
		aadd(self:aItems , aItem )
	EndIf

Return aRet

Method addCaso() Class TJRATCASO
	Local aRet 			:= {.T., "addCaso"}
	Local cGetCCli		:= self:cGetCCli
	Local cGetCLoja		:= self:cGetCLoja
	Local cRazao		:= ""
	Local cGetContr		:= self:cGetContr
	Local cGetCCaso		:= self:cGetCCaso
	Local cTitulo		:= ""
	Local cGetValor		:= self:cGetValor
	Local nSaldoCaso 	:= self:nSaldoCaso
	Local nItem			:= 0

	Local aTemp 	:= {}

	If cGetValor <= 0
		aRet := {.F., STR0001 }	//"Deve ser informado um valor positivo para ratear"
	EndIf

	If aRet [1] .AND. !Empty( cGetCCli ) .AND. !Empty( cGetCLoja ) .AND. !Empty( cGetContr ) .AND. !Empty( cGetCCaso )

       // {"", cClien, cLoja, cContr, cNomeCli, cCaso, cTitCaso, cGetValor }
		nPos  := ascan( self:aItems , { |ax| ax[2] == cGetCCli .AND. ax[3] == cGetCLoja .AND. ax[5] == cGetContr .AND. ax[6] == cGetCCaso  }  )
		
		If nPos == 0

			If nSaldoCaso - cGetValor >= 0
				cRazao	:= Posicione('SA1',1,xFilial('SA1')+cGetCCli+cGetCLoja, 'A1_NOME')
				cTitulo	:= Posicione('NVE',1,xFilial('NVE')+cGetCCli+cGetCLoja+cGetCCaso, 'NVE_TITULO')
				aadd(aTemp, {"", cGetCCli , cGetCLoja, cRazao, cGetContr, cGetCCaso, cTitulo, cGetValor } )

				self:addItem(aTemp[1])				
				nItem := self:GetQtdItems()
			Else
				aRet := {.F., STR0002 } //"O Saldo Ficará negativo"
			EndIF

		Else
				//Ajusta o valor
			If nSaldoCaso + self:aItems[nPos][ 8 ] - cGetValor >= 0
				self:aItems[nPos][ 8 ] := cGetValor
				nItem	:= nPos
			Else
				aRet := {.F., STR0002 } //"O Saldo Ficará negativo"
			EndIf

		EndIf				

		self:RefreshList( nItem )
		self:RefreshCampos()

	Else
		aRet := {.F., STR0003 }// "Preencha os campos"
	EndIf

	If !aRet[1]
		MsgAlert(aRet[2])
	EndIf

Return aRet

Method remCaso(  ) Class TJRATCASO
	Local aRet	:= {.T., "remCaso"}
	Local nItem := self:oLbxRatCas:nAt

	If Len(self:aItems) > 1 
		self:aItems := JaRemPos(self:aItems, nItem  )
	Else
		self:LimpaLista()
	EndIF
	self:RefreshList( self:GetQtdItems() )
	nItem := nItem - 1
	If nItem <= 0
		nItem := 1
	EndIf
	self:SelItem( nItem )
	self:RefreshCampos()

Return aRet

Method SomaCol( ncol ) Class TJRATCASO
	Local nSoma 	:= 0
	Local nCount 	:= 0

	If !Empty(self:aItems) .AND. Valtype(self:aItems[1][ncol]) == "N"

		For nCount := 1 to len(self:aItems)
			nSoma := nSoma + self:aItems[nCount][ncol]
		Next
	
	EndIf

Return nSoma

Method	RefreshList( nItem ) Class TJRATCASO

If len(self:aItems) >= (self:oLbxRatCas:nAt)
	self:oLbxRatCas:setarray(self:aItems)
	self:oLbxRatCas:bLine := { || {;
	self:aItems[ self:oLbxRatCas:nAt, 1], ;
	self:aItems[ self:oLbxRatCas:nAt, 2], ;
	self:aItems[ self:oLbxRatCas:nAt, 3], ;
	self:aItems[ self:oLbxRatCas:nAt, 4], ;
	self:aItems[ self:oLbxRatCas:nAt, 5], ;
	self:aItems[ self:oLbxRatCas:nAt, 6], ;
	self:aItems[ self:oLbxRatCas:nAt, 7], ;
	Transform( self:aItems[ self:oLbxRatCas:nAt, 8], "@E 999,999,999.99")  } }
	If nItem == 0
		self:oLbxRatCas:nAt	:= 1
	Else
		self:oLbxRatCas:nAt	:= nItem
	EndIf
	self:oLbxRatCas:refresh()
EndIf
		
Return nil

Method	RefreshCampos() Class TJRATCASO
	If Empty(self:cPreFt)
		self:oGetEscrit:Refresh()
	EndIf
	self:oGetFatura:Refresh()
	self:oGetCClien:Refresh()
	self:oGetCLoja:Refresh()
	self:oGetDClien:Refresh()
	self:oGetMoeda:Refresh()
	self:oGetVlFat:Refresh()
	self:oGetVlCas:Refresh()
	self:oGetSldCas:Refresh()
	self:oGetCodCliCaso:Refresh()
	self:oGetCodLojCaso:Refresh()
	self:oGetContr:Refresh()
	self:oGetCodCaso:Refresh()
	self:oGetVlCaso:Refresh()
	self:AtualizaSld()
Return nil

Method SelItem( nItem ) Class TJRATCASO

	self:cGetCCli		:= self:aItems[ nItem ][ 2 ]
	self:cGetCLoja		:= self:aItems[ nItem ][ 3 ]
	self:cGetContr		:= self:aItems[ nItem ][ 5 ]
	self:cGetCCaso		:= self:aItems[ nItem ][ 6 ]
	self:cGetValor		:= self:aItems[ nItem ][ 8 ]

	self:oLbxRatCas:nAt := nItem
	
	self:RefreshList(nItem)
	self:RefreshCampos()

Return nil

Method	LoadCasos()  Class TJRATCASO
	Local lRet			:= .F.  
	Local aArea			:= GetArea()
	Local cQuery		:= ""
	Local cQryRes		:= GetNextAlias()
	Local aTemp			:= {}
	Local cCampoRat		:= ""
	Local oModel		:= nil
	Local oModelNX0		:= nil
	Local oModelNX8		:= nil
	Local oModelNX1		:= nil
	Local aSaveLines 	:= {}
	Local nNX8			:= 0
	Local nNX1 			:= 0

	If Empty(self:cPreFt)

		if self:GetTipoRat() == "1"
			cCampoRat	:= "NXC_DRATE"
		ElseIf self:GetTipoRat() == "2"
			cCampoRat	:= "NXC_ARATF"
		ElseIf self:GetTipoRat() == "3"
			cCampoRat	:= "NXC_DRATP"
		EndIF   
	
		cQuery := "		SELECT	NXC.NXC_CESCR, NXC.NXC_CFATUR, NXC.NXC_CCLIEN CCLIEN, NXC.NXC_CLOJA CLOJA, SA1.A1_NOME NOME, " + CRLF
		cQuery += "				NXC.NXC_CCONTR CCONTR, NXC.NXC_CCASO CCASO, NVE.NVE_TITULO TITULO, NXC." +cCampoRat+ " VALOR " + CRLF
		cQuery += "		FROM	" + RetSqlName( 'NXC' ) + " NXC, " + RetSqlName( 'SA1' ) + " SA1, " + RetSqlName( 'NVE' ) + " NVE " + CRLF
		cQuery += "		WHERE	NXC.NXC_FILIAL	= '" + xFilial('NXC') + "'  " + CRLF
		cQuery += "		AND		SA1.A1_FILIAL	= '" + xFilial('SA1') + "'  " + CRLF
		cQuery += "		AND		NVE.NVE_FILIAL	= '" + xFilial('NVE') + "'  " + CRLF
		cQuery += "		AND		NXC.NXC_CCLIEN	= NVE.NVE_CCLIEN " + CRLF
		cQuery += "		AND		NXC.NXC_CLOJA	= NVE.NVE_LCLIEN " + CRLF
		cQuery += "		AND		NXC.NXC_CCASO	= NVE.NVE_NUMCAS " + CRLF
		cQuery += "		AND		NXC.NXC_CCLIEN	= SA1.A1_COD " + CRLF
		cQuery += "		AND		NXC.NXC_CLOJA	= SA1.A1_LOJA " + CRLF
		cQuery += "		AND		NXC.NXC_CESCR	= '" + self:GetEscrit() + "' " + CRLF
		cQuery += "		AND		NXC.NXC_CFATUR	= '" + self:GetFatura() + "' " + CRLF
		cQuery += "		AND		NXC." +cCampoRat+ " > 0 " + CRLF
		cQuery += "		AND		NXC.D_E_L_E_T_ = ' ' " + CRLF
		cQuery += "		AND		SA1.D_E_L_E_T_ = ' ' " + CRLF
		cQuery += "		AND		NVE.D_E_L_E_T_ = ' ' " + CRLF

		cQuery := ChangeQuery(cQuery, .F.)
		DbCommitAll() // Para efetivar a alteração no banco de dados (não impacta no rollback da trasação)	
		dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )
	    self:aItems := {}
		If 	!(cQryRes)->(EOF())
			While !(cQryRes)->(EOF())
				// {"", cClien, cLoja, cNomeCli, cContr, cCaso,  cTitCaso, cGetValor } 
				aTemp := {}
				aadd(aTemp, {"", (cQryRes)->CCLIEN , (cQryRes)->CLOJA, (cQryRes)->NOME  , (cQryRes)->CCONTR, (cQryRes)->CCASO, (cQryRes)->TITULO, (cQryRes)->VALOR } )
				self:addItem(aTemp[1])
		
				(cQryRes)->(DbSkip())
			EndDo
			(cQryRes)->(dbCloseArea())
			RestArea(aArea)
	
		Else 
			self:LimpaLista()
		EndIf
	
	Else

		oModel		:= FWModelActive()
		oModelNX0	:= oModel:GetModel("NX0MASTER")
		oModelNX8	:= oModel:GetModel("NX8DETAIL")
		oModelNX1	:= oModel:GetModel("NX1DETAIL")
		aSaveLines 	:= FWSaveRows( )

		self:aItems := {}
		
		For nNX8 := 1 to oModelNX8:GetQtdLine()
	
			oModelNX8:GoLine(nNX8)
			
			For nNX1 := 1 to oModelNX1:GetQtdLine()
	         
				oModelNX1:GoLine(nNX1)   
				aTemp := {}
				If (oModelNX1:GetValue( "NX1_VLDESC" ) > 0)
					aadd(aTemp, {"", 	oModelNX1:GetValue( "NX1_CCLIEN" ), ;
										oModelNX1:GetValue( "NX1_CLOJA" ), ;
										oModelNX1:GetValue( "NX1_DCLIEN" ), ;
										oModelNX1:GetValue( "NX1_CCONTR" ), ;
										oModelNX1:GetValue( "NX1_CCASO" ), ;
										oModelNX1:GetValue( "NX1_DCASO" ), ;
										oModelNX1:GetValue( "NX1_VLDESC" ) } )
		
					self:addItem(aTemp[1])
				EndIf
			
			Next nNX1
		
		Next nNX8
	    	    
	 	FWRestRows(aSaveLines)
	    
	    If len(self:aItems) = 0
	    		aadd(aTemp, {"", 	CriaVar('NVE_CCLIEN' ,.F.), ;
									CriaVar('NVE_LCLIEN' ,.F.), ;
									CriaVar('A1_NOME' ,.F.), ;
									CriaVar('NT0_COD'    ,.F.), ;
									CriaVar('NVE_NUMCAS' ,.F.), ;
									CriaVar('NVE_TITULO' ,.F.), ;
									0.00 } )
	
			self:addItem(aTemp[1])
	    EndIf


	EndIf


	self:AtualizaSld()
	
	lRet := .T.

Return lRet

Method AtualizaSld()  Class TJRATCASO
	Local nValor := 0
	
	nValor	:= self:SomaCol( 8 )

	self:nTotCaso	:= nValor
	self:nSaldoCaso	:= self:nVlRatFat - nValor

Return nil

Method InsereSaldo(lExibe) Class TJRATCASO
	Local aArea	  	:= GetArea()
	Local nNXC	  	:= 0
	Local cQuery  	:= ""
	Local cQryRes 	:= GetNextAlias()
	Local nSomaCaso	:= 0
	Local nSomaHon  := 0
	Local nQtdCaso  := 0
	Local nValor  	:= 0
	Local nResto    := 0
	Local nIdxCaso  := 0
	Local aTemp	  	:= {}
	Local cGetCCli	:= ""
	Local cGetCLoja	:= ""
	Local cGetContr	:= ""
	Local cRazao  	:= ""
	Local cGetCCaso	:= ""
	Local cTitulo 	:= ""
	Local nPos	  	:= 0
	Local cCpoClien	:= ""
	Local cCpoLoja	:= ""
	Local cCpoContr	:= ""
	Local cCpoCaso	:= ""
	Local cCpoVlTs	:= ""
	Local nGetVlTs	:= 0
	Local lRet      := .T.
	Local nSomaPeso := 0  
	Local nQtdDec   := 0
	Local oModel	:= Nil
	Local oModelNX0 := Nil
	Local oModelNX8 := Nil
	Local oModelNX1 := Nil
	Local nLNX8		:= 0
	Local nLNX1		:= 0
	Local nIMod		:= 0
	Local ACASMOD	:= {}
	Local nMaiorTS	:= 0
	Local nPosMaior := 0
	Local cTpDiv    := AllTrim(GetMv("MV_JDIVCAS",,"1")) //Padrao "1" - (1=”TS”;2=”Peso do Caso”)
	
	DEFAULT lExibe := .T.

	If self:nSaldoCaso > 0

		If IsInCallStack("JURA202")  .AND. !IsInCallStack("JURA203")
		
			oModel		:= FwModelActive()
			oModelNX0	:= oModel:GetModel("NX0MASTER")
			oModelNX8	:= oModel:GetModel("NX8DETAIL")
			oModelNX1	:= oModel:GetModel("NX1DETAIL")
			nQtdDec   	:= TamSX3('NX1_VLDESC')[2]
			
			nSomaCaso	:= 0
			nSomaHon	:= 0
			nQtdCaso	:= 0
			nTotDesc	:= 0
			
			For nLNX8 := 1 to oModelNX8:Length()
				oModelNX8:GoLine(nLNX8)
				
				For nLNX1 := 1 to oModelNX1:Length()

					oModelNX1:GetValue("NX1_CCLIEN", nLNX1 )

					cGetCCli	:= oModelNX1:GetValue("NX1_CCLIEN", nLNX1 )
					cGetCLoja	:= oModelNX1:GetValue("NX1_CLOJA", nLNX1 )
					cGetContr	:= oModelNX1:GetValue("NX1_CCONTR", nLNX1 )
					cGetCCaso	:= oModelNX1:GetValue("NX1_CCASO", nLNX1 )
					nGetVlTs	:= oModelNX1:GetValue("NX1_VTS" , nLNX1 )

					nPeso	    := JurGetDados("NVE",1, xFilial("NVE")+oModelNX1:GetValue("NX1_CCLIEN")+; 
												oModelNX1:GetValue("NX1_CLOJA")+oModelNX1:GetValue("NX1_CCASO"), "NVE_PESO")
					
					nPos  := ascan( self:aItems    , { |ax| 		ax[2] == cGetCCli  ;
															.AND. 	ax[3] == cGetCLoja   ;
															.AND. 	ax[5] == cGetContr  ;
															.AND. 	ax[6] == cGetCCaso  }  )
					
					aAdd( aCasMod, { nPos, cGetCCli, cGetCLoja, cGetContr, cGetCCaso, nGetVlTs, nPeso })
				
					IF nPos = 0
						nSomaCaso  += oModelNX1:GetValue("NX1_VTS" , nLNX1 )
						nSomaHon   += oModelNX1:GetValue("NX1_VHON", nLNX1 ) - oModelNX1:GetValue("NX1_VTAB", nLNX1 )
						nSomaPeso  += nPeso 		 	
						nQtdCaso   += 1
					EndIF
					
				Next nLNX1

			Next nLNX8
			
			nMaiorTS	:= 0
			nPosMaior 	:= 0

			If nSomaHon > 0  .Or. nSomaCaso > 0
			
				For nIMod := 1 to Len(aCasMod)
	
					aTemp 		:= {}
	
					If aCasMod[nIMod][1] = 0
					
						//Por Valor TS
						If cTpDiv == "1"
					
							If nSomaCaso > 0
								nValor :=  round( ( aCasMod[nIMod][6]) / nSomaCaso * ( self:nSaldoCaso ) ,  nQtdDec )
							Else 
								nValor :=  round( self:nSaldoCaso / nQtdCaso ,  nQtdDec )
							EndIf   
						
						//Por Peso de Caso
						ElseIf cTpDiv == "2" .And. nSomaPeso > 0
							nValor := round(  aCasMod[nIMod][7] / nSomaPeso * ( self:nSaldoCaso ) ,  nQtdDec )
						
						//Se não tem TS e nem peso Valor dividido pela quantidade de casos
						Else
							nValor :=  round( self:nSaldoCaso / nQtdCaso ,  nQtdDec )
						EndIf 
						
						If  nValor > 0
						
							cRazao	:= Posicione('SA1',1,xFilial('SA1')+aCasMod[nIMod][2]+aCasMod[nIMod][3], 'A1_NOME')
							cTitulo	:= Posicione('NVE',1,xFilial('NVE')+aCasMod[nIMod][2]+aCasMod[nIMod][3]+aCasMod[nIMod][5], 'NVE_TITULO')
							cPeso  	:= Posicione('NVE',1,xFilial('NVE')+aCasMod[nIMod][2]+aCasMod[nIMod][3]+aCasMod[nIMod][5], 'NVE_PESO')
				
							aadd(aTemp, {"", aCasMod[nIMod][2] , aCasMod[nIMod][3], cRazao, aCasMod[nIMod][4] , aCasMod[nIMod][5], cTitulo, nValor } )
				            			                                                                
							self:addItem(aTemp[1])	
							
							nTotDesc += nValor
							
							If aCasMod[nIMod][6] > nMaiorTS
								nMaiorTS	:= aCasMod[nIMod][6]
								nPosMaior 	:= self:GetQtdCaso()
							EndIf
						
						EndIf
					
					EndIf 
				
				Next nIMod
			
			EndIf
			
			nResto	:= self:nSaldoCaso - nTotDesc
			
			If nResto <> 0 .AND. nPosMaior > 0
			
				self:aItems[nPosMaior][8] += nResto
			
			EndIF

		ElseIf Empty(self:cPreFt)
			//Insere Saldo dos Casos:
			cQuery := " SELECT SUM(NXC.NXC_VLTS) as SOMACASO, " + CRLF
			cQuery += "        SUM(NXC.NXC_VLHFAT) as SOMAHON, " + CRLF
			cQuery += "        SUM(NVE.NVE_PESO) as SOMAPESO, " + CRLF
			cQuery += "        COUNT(*) as QTDCASO" + CRLF
			cQuery += "   FROM 	"+ RetSqlName( 'NXC' ) + " NXC (nolock), " + CRLF
			cQuery += "   		"+ RetSqlName( 'NVE' ) + " NVE (nolock) " + CRLF
			cQuery += "  WHERE NXC.D_E_L_E_T_ = ' ' " + CRLF
			cQuery += "    AND NXC.NXC_FILIAL = '" + xFilial('NXC') + "' " + CRLF
			cQuery += "    AND NVE.NVE_FILIAL = '" + xFilial('NVE') + "' " + CRLF
			cQuery += "    AND NVE.NVE_CCLIEN = NXC.NXC_CCLIEN " + CRLF
			cQuery += "    AND NVE.NVE_LCLIEN = NXC.NXC_CLOJA " + CRLF
			cQuery += "    AND NVE.NVE_NUMCAS = NXC.NXC_CCASO " + CRLF
			cQuery += "    AND NXC.NXC_CESCR  = '" + self:cEscrit + "' " + CRLF
			cQuery += "    AND NXC.NXC_CFATUR = '" + self:cFatura + "' " + CRLF
            
			If self:cTipoRat == '1'  // filtro somente para desconto Especial, para o pagador ou acréscimo é automático para todos os casos
				cQuery += "  AND NXC.NXC_CCLIEN||NXC.NXC_CLOJA||NXC.NXC_CCONTR||NXC.NXC_CCASO NOT IN ( "
				For nNXC := 1 to oRateio:GetQtdCaso()
					cQuery += " '"+ self:aItems[nNXC][2]+'||'+self:aItems[nNXC][3]+'||'+self:aItems[nNXC][5]+'||'+self:aItems[nNXC][6] +"',"
				Next
				cQuery += " '' ) " + CRLF
	    	EndIf
	
			cQuery := ChangeQuery(cQuery, .F.)
			DbCommitAll() // Para efetivar a alteração no banco de dados (não impacta no rollback da trasação)	
			dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )
	
			nSomaCaso  := (cQryRes)->SOMACASO
			nSomaHon   := (cQryRes)->SOMAHON
			nQtdCaso   := (cQryRes)->QTDCASO
			nSomaPeso  := (cQryRes)->SOMAPESO
	
			(cQryRes)->(dbCloseArea())
	
			If self:cTipoRat == '1' // filtro somente para desconto Espedial, para o pagador ou acréscimo é automático para todos os casos
				cQuery += "  AND NXC.NXC_CCLIEN||NXC.NXC_CLOJA||NXC.NXC_CCONTR||NXC.NXC_CCASO NOT IN ( "
				For nNXC := 1 to oRateio:GetQtdCaso()
					cQuery += " '"+ self:aItems[nNXC][2]+'||'+self:aItems[nNXC][3]+'||'+self:aItems[nNXC][5]+'||'+self:aItems[nNXC][6] +"',"
				Next
				cQuery += " '' ) " + CRLF
			EndIf	
			
			cQuery := J203QRYRAT(self:cEscrit, self:cFatura, "NXC", '3', "" )
			
			cCpoClien	:= "NXC_CCLIEN"
			cCpoLoja	:= "NXC_CLOJA"
			cCpoContr	:= "NXC_CCONTR"
			cCpoCaso	:= "NXC_CCASO"
			cCpoVlTs	:= "NXC_VLTS"
			nQtdDec   := TamSX3('NXC_DRATE')[2]


			cQuery := ChangeQuery(cQuery, .F.)	
			dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )
	
			nResto   := self:nSaldoCaso
			nIdxCaso := 0
	       
			While !(cQryRes)->(EOF()) 
				aTemp 		:= {}
				cGetCCli	:= (cQryRes)->&(cCpoClien)
				cGetCLoja	:= (cQryRes)->&(cCpoLoja)
				cGetContr	:= (cQryRes)->&(cCpoContr)
				cGetCCaso	:= (cQryRes)->&(cCpoCaso)
	
				cRazao	:= Posicione('SA1',1,xFilial('SA1')+cGetCCli+cGetCLoja, 'A1_NOME')
				cTitulo	:= Posicione('NVE',1,xFilial('NVE')+cGetCCli+cGetCLoja+cGetCCaso, 'NVE_TITULO')
				cPeso  	:= Posicione('NVE',1,xFilial('NVE')+cGetCCli+cGetCLoja+cGetCCaso, 'NVE_PESO')
	
				If nSomaCaso > 0
					nValor :=  round( ( (cQryRes)->&(cCpoVlTs)) / nSomaCaso * ( self:nSaldoCaso ) ,  nQtdDec )
				ElseIf nSomaHon > 0
					nValor :=  round( self:nSaldoCaso / nQtdCaso ,  nQtdDec )
				Else
					iF nSomaPeso > 0 
						nValor := round(  cPeso / nSomaPeso * ( self:nSaldoCaso ) ,  nQtdDec ) 
					Else
						nValor :=  round( self:nSaldoCaso / nQtdCaso ,  nQtdDec )
					EndIf
				EndIf
				
				nIdxCaso++
				nResto -= nValor
				
				If nIdxCaso == nQtdCaso .And. nResto <> 0
					nValor += nResto
				EndIf
	
				aadd(aTemp, {"", cGetCCli , cGetCLoja, cRazao, cGetContr , cGetCCaso, cTitulo, nValor } )
	                                                                 
				self:addItem(aTemp[1])				
	
				(cQryRes)->(dbSkip()) 
			EndDo
			
			(cQryRes)->( DBCloseArea() ) 
			RestArea(aArea)					

		EndIf
				
		If nSomaCaso > 0 .Or. nSomaHon > 0 .OR. ( nSomaCaso == 0 .AND. nSomaHon == 0 .AND. self:cTipoRat == '2')
			nPos := Len(self:aItems)
			self:AtualizaSld() 		                                                             
			If ( self:nVlRatFat - self:nTotCaso ) <> 0
				self:aItems[nPos][ 8 ] := self:aItems[nPos][ 8 ] + self:nVlRatFat - self:nTotCaso
			EndIf
		Else
			MsgAlert( STR0019 ) //  "Não há Casos disponíveis para incluir
			lRet := .F.
		EndIf
		
		If lExibe
			self:RefreshList( self:GetQtdItems() )
			self:SelItem( 1 )
			self:RefreshCampos()
		EndIf
		

    EndIF
	
Return lRet

Method ZeraSaldo(lExibe) Class TJRATCASO
Local lRet := .T.

While Len(self:aItems) > 0 .And. !Empty(self:aItems[1][2])

	self:remCaso()

EndDo

Return lRet

Method DrawScreen() Class TJRATCASO

	Local OTELA

	Local nSizeX := 460
	Local nSizeY := 700
	
	//Horizontal Boxex
	Local cIdDetalhe
	Local cIdRateio
	Local cIdFooter
	//Panel
	Local oPnlDet
	Local oPnlRat
	Local oPnlFoot  
	
	Local oBtnOk, oBtnCancel, oBtnSld, oBtnZera
	Local oBtnAddCs, oBtnRemCs 
	
	Local clblEscr		:= ""
	Local clblFatu		:= ""
	
	Local clblClien		:= ""
	Local clblLoja		:= ""
	Local clblContr 	:= ""
	Local clblNome		:= ""
	Local clblCaso		:= ""
	Local clblTitulo	:= ""
	
	Local clblMoeda		:= ""
	Local clblDesFat	:= ""
	Local clblDesCas	:= ""
	Local clblSldCas	:= ""
	Local clblVlIns		:= ""
	
	Local clblAdd		:= ""
	Local clblRem		:= ""
	
	Local clblOK		:= ""
	Local clblCanc		:= ""
	Local clblInsSld	:= ""
	Local clblZeraSld   := ""
	Local cAlias		:= ""
	
	clblEscr := RetTitle( "NXA_CESCR"  )  // "Cód Escritório"
	If Empty(self:cPreFt)
		clblFatu   := RetTitle( "NXA_COD"    ) // "Número Fat"
		clblClien  := RetTitle( "NXA_CCLIEN" ) // "Cód Cliente"
		clblLoja   := RetTitle( "NXA_CLOJA"  ) // "Cód Loja"
		clblNome   := RetTitle( "A1_NOME"    ) // "Nome"
		clblContr  := RetTitle( "NXC_CCONTR" ) // "Título"
		clblCaso   := RetTitle( "NXC_CCASO"  ) // "Cód Caso"
		clblTitulo := RetTitle( "NVE_TITULO" ) // "Título"

		clblMoeda  := RetTitle( "NXA_CMOEDA" ) // "Moeda"
		IF self:cTipoRat == "1"
			clblDesFat := RetTitle( "NXA_VLDSCE" ) + STR0023  // "Des Especial Fatura
			clblDesCas := RetTitle( "NXC_DRATE"  ) + STR0022  // "Des Especial Casos"
			clblVlIns  := RetTitle( "NXA_VLDSCE" )            // "Des Especial"
		ElseIf self:cTipoRat == "2"
			clblDesFat := RetTitle( "NXA_VLACRE" ) + STR0023  // "Vl Acréscimo Fatura
			clblDesCas := RetTitle( "NXC_ARATF"  )            // "Acre Rat Fat"
			clblVlIns  := RetTitle( "NXA_VLACRE" )
		ElseIf self:cTipoRat == "3"
			clblDesFat := RetTitle( "NXA_VLDSCP" )
			clblDesCas := RetTitle( "NXC_DRATP"  )
			clblVlIns  := RetTitle( "NXA_VLDSCP" )
		EndIf
		    
		cAlias		:= "NXC"
		cF3			:= "NXC001"
	Else
		clblFatu   := RetTitle( "NX0_COD"  ) // "Número Fat"

		clblClien  := RetTitle( "NX0_CCLIEN" ) // "Cód Cliente"
		clblLoja   := RetTitle( "NX0_CLOJA"  ) // "Cód Loja"
		clblNome   := RetTitle( "A1_NOME"    ) // "Nome"
		clblContr  := RetTitle( "NX1_CCONTR" ) // "Título"
		clblCaso   := RetTitle( "NX1_CCASO"  ) // "Cód Caso"
		clblTitulo := RetTitle( "NVE_TITULO" ) // "Título"

		clblMoeda  := RetTitle( "NX0_CMOEDA" ) // "Moeda"
		clblDesFat := RetTitle( "NX0_DESCH"  ) + STR0021  // "Desc Especial Pré
		clblDesCas := RetTitle( "NX1_VLDESC" ) + STR0022  // "Desc Especial Casos"
		clblVlIns  := RetTitle( "NX0_DESCH"  )  //

		cAlias		:= "NX1"
		cF3			:= "NX1001"

	EndIf

	clblTitulo	:= 	IIf(self:cTipoRat $ "13", STR0004, STR0005 )  // "Rateio do Desconto", "Rateio do Acréscimo"

	clblSldCas	:= STR0006	//"Saldo Casos"
		
	clblAdd		:= STR0007	//"Adiciona"
	clblRem		:= STR0008	//"Remove"
	
	clblOK		:= STR0009	//"Confirma"
	clblCanc	:= STR0010	//"Cancela"
	clblInsSld	:= STR0011	//"Insere Saldo"
	clblZeraSld := STR0020  //"Exclui todos"
	
	Self:lOk := .T.
		
	DEFINE MSDIALOG  self:oDlg TITLE clblTitulo FROM 0,0 TO  nSizeX, nSizeY  PIXEL Style DS_MODALFRAME //"Rateio do Desconto"
		oTela      := FWFormContainer():New(  self:oDlg )

		cIdDetalhe := oTela:CreateHorizontalBox( 20 )
		cIdRateio  := oTela:CreateHorizontalBox( 65 )
		cIdFooter  := oTela:CreateHorizontalBox( 15 )
		oTela:Activate(  self:oDlg, .F. )
		
		oPnlDet    := oTela:GeTPanel( cIdDetalhe )
		oPnlRat    := oTela:GeTPanel( cIdRateio  )
		oPnlFoot   := oTela:GeTPanel( cIdFooter  )

		//---------------------HEADER-------------------/
		If Empty(self:cPreFt)
			@ 003,005 Say clblEscr Size 040,008 PIXEL OF oPnlDet //"Cód Escritório"
			@ 011,005 MsGet  self:oGetEscrit Var  self:cEscrit Size 040,009 PIXEL OF oPnlDet HasButton
			 self:oGetEscrit:Disable()
		EndIf
		
		@ 003,050 Say clblFatu  Size 040,008 PIXEL OF oPnlDet //"Número Fat" 
		@ 011,050 MsGet  self:oGetFatura Var  self:cFatura Size 040,009 PIXEL OF oPnlDet HasButton
		 self:oGetFatura:Disable()

		@ 003,095 Say clblClien Size 040,008 PIXEL OF oPnlDet //"Cód Cliente"
		@ 011,095 MsGet  self:oGetCClien Var  self:cCliente Size 040,009 PIXEL OF oPnlDet HasButton
		 self:oGetCClien:Disable()

		@ 003,140 Say clblLoja Size 030,008 PIXEL OF oPnlDet //"Cód Loja"
		@ 011,140 MsGet  self:oGetCLoja Var  self:cLoja Size 030,009 PIXEL OF oPnlDet HasButton
		 self:oGetCLoja:Disable()	

		@ 003,175 Say clblNome Size 170,008 PIXEL OF oPnlDet //"Nome"
		@ 011,175 MsGet  self:oGetDClien Var  self:cRazao Size 170,009 PIXEL OF oPnlDet HasButton
		 self:oGetDClien:Disable()

		//------------------------------------------------

		// Valores Ratear Rateados
		@ 025,005 Say clblMoeda   Size 040,008 PIXEL OF oPnlDet //"Desconto Fatura" 
		@ 033,005 MsGet  self:oGetMoeda Var  self:cMoeda Size 040,009 PIXEL OF oPnlDet HasButton
		 self:oGetMoeda:Disable()
		
		@ 025,050 Say clblDesFat   Size 060,008 PIXEL OF oPnlDet //"Desc Especial Pré
		@ 033,050 MsGet  self:oGetVlFat Var  self:nVlRatFat Size 085,009 Picture '@E 999,999,999.99' PIXEL OF oPnlDet HasButton
		 self:oGetVlFat:Disable()
		
		@ 025,175 Say clblDesCas Size 065,008 PIXEL OF oPnlDet //"Desc Especial Casos"
		@ 033,175 MsGet  self:oGetVlCas Var  self:nTotCaso Size 065,009 Picture '@E 999,999,999.99' PIXEL OF oPnlDet HasButton
		 self:oGetVlCas:Disable()
	
		@ 025,250 Say clblSldCas    Size 065,008 PIXEL OF oPnlDet //"Saldo Casos" 
		@ 033,250 MsGet  self:oGetSldCas Var  self:nSaldoCaso Size 065,009 Picture '@E 999,999,999.99' PIXEL OF oPnlDet HasButton
		self:oGetSldCas:Disable()

		
		@ 003,050 Say clblClien Size 050,008 PIXEL OF oPnlRat//"Cód Cliente"
		@ 011,050 MsGet self:oGetCodCliCaso Var  self:cGetCCli Size 050,009 F3 cF3 HasButton ;
		          PIXEL OF oPnlRat ;
		          VALID ( self:ValidaCampos(cAlias) .OR. Empty( self:cGetCCli ) .OR. Empty( self:cGetCLoja ).OR. Empty( self:cGetContr ) .OR. Empty( self:cGetCCaso ) )
		
		@ 003,103 Say clblLoja Size 030,008 PIXEL OF oPnlRat//"Cód Loja"
		@ 011,103 MsGet self:oGetCodLojCaso Var  self:cGetCLoja Size 030,009  HasButton ;
		          PIXEL OF oPnlRat ;
		          VALID ( self:ValidaCampos(cAlias) .OR. Empty( self:cGetCCli ) .OR. Empty( self:cGetCLoja ).OR. Empty( self:cGetContr ) .OR. Empty( self:cGetCCaso ) )

		@ 003,136 Say clblContr Size 050,008 PIXEL OF oPnlRat//"Cód Contrato"
		@ 011,136 MsGet  self:oGetContr Var  self:cGetContr Size 050,009  HasButton ;
		          PIXEL OF oPnlRat ;
		          VALID ( self:ValidaCampos(cAlias) .OR. Empty( self:cGetCCli ) .OR. Empty( self:cGetCLoja ).OR. Empty( self:cGetContr ) .OR. Empty( self:cGetCCaso ) )
				

		@ 003,189 Say clblCaso Size 050,008 PIXEL OF oPnlRat//"Cód Caso"
		@ 011,189 MsGet  self:oGetCodCaso Var  self:cGetCCaso Size 050,009  HasButton ;
		          PIXEL OF oPnlRat ;
		          VALID ( self:ValidaCampos(cAlias) .OR. Empty( self:cGetCCli ) .OR. Empty( self:cGetCLoja ).OR. Empty( self:cGetContr ) .OR. Empty( self:cGetCCaso ) )
		
		@ 003,242 Say clblVlIns Size 070,008 PIXEL OF oPnlRat//"Vl Desc"
		@ 011,242 MsGet  self:oGetVlCaso Var  self:cGetValor Picture '@E 999,999,999,999.99' Size 070,009 HasButton PIXEL;
				  OF oPnlRat;
				  Valid ( self:ValidaCampos("") )

		//Adiciona 
		@ 002,320 Button oBtnAddCs  Prompt clblAdd Size 025,012 Of  oPnlRat Pixel ;
			Action ( self:addCaso() )
		
		//Remove 
		@ 016,320 Button  oBtnRemCs Prompt clblRem Size 025,012 Of  oPnlRat Pixel ;
			Action ( self:remCaso( ) )

		nSizeX := 351
		nSizeY := 129

		@ 029,001 ListBox self:oLbxRatCas Fields Header '', clblClien, clblLoja, clblNome, clblContr,  clblCaso, clblTitulo, clblVlIns Size nSizeX,nSizeY  Of oPnlRat Pixel ;
		          ON CHANGE ( self:SelItem( self:oLbxRatCas:nAt ) )       //"Cód Cliente","Loja", "Nome Cliente", "Cód Caso", "Título" ,"Desconto"
		self:RefreshList(0)


		//-------------------------------------------------------------------
		// Define a área dos botões
		//-------------------------------------------------------------------    
		//Confirma
		@ oPnlFoot:nTop + 05, oPnlFoot:nLeft + 005 Button oBtnOk  Prompt clblOK Size 35, 12 Of oPnlFoot Pixel ;
		                                           Action ( iif(self:Confirma(), ( Self:lOk := .T., self:oDlg:End()), Self:lOk := .F.) )

		//Cancela
		@ oPnlFoot:nTop + 05, oPnlFoot:nLeft + 045 Button oBtnCancel  Prompt clblCanc Size 35, 12 Of oPnlFoot Pixel ;
		                                           Action ( iif(!self:Cancela(), ( Self:lOk := .F., self:oDlg:End()), ) )		         		
		
		//Insere Saldo
		@ oPnlFoot:nTop + 05, oPnlFoot:nLeft + 085 Button oBtnSld Prompt clblInsSld Size 35, 12 Of oPnlFoot Pixel ;
		                                           Action ( self:InsereSaldo()  )
		                                           
		//Exclui todos
		@ oPnlFoot:nTop + 05, oPnlFoot:nLeft + 125 Button oBtnZera Prompt clblZeraSld Size 35, 12 Of oPnlFoot Pixel ;
		                                           Action ( self:ZeraSaldo()  )   

	self:oDlg:lEscClose := .F.
	self:RefreshCampos()
	self:SelItem(1)
Return (Self:lOk)

Method ActiveScreen()  Class TJRATCASO
		ACTIVATE MSDIALOG  self:oDlg CENTERED
Return (Self:lOk)


Method ValidaCampos(cAlias)  Class TJRATCASO
	Local lRet		:= .F.  
	Local aArea 	:= GetArea()
	Local cQuery 	:= ""
	Local cQryRes 	:= GetNextAlias()
	Local cMsg		:= ""

	If  cAlias == 'NXC'
	
		If ( !Empty(self:cGetCCli)  .OR. !Empty(self:cGetCLoja) .OR. !Empty(self:cGetContr) .OR. !Empty(self:cGetCCaso) )
	
			cQuery := J203QRYRAT(self:cEscrit, self:cFatura, cAlias, '1' )
			If !Empty(self:cGetCCli)
				cQuery += "    AND NXC.NXC_CCLIEN = '" + self:cGetCCli  + "' " + CRLF
			EndIf
			If !Empty(self:cGetCLoja)
				cQuery += "    AND NXC.NXC_CLOJA  = '" + self:cGetCLoja + "' " + CRLF
			EndIf
			If !Empty(self:cGetContr)
				cQuery += "    AND NXC.NXC_CCONTR = '" + self:cGetContr + "' " + CRLF
			EndIf
			If !Empty(self:cGetCCaso)
				cQuery += "    AND NXC.NXC_CCASO  = '" + self:cGetCCaso + "' " + CRLF
			EndIf
	
			cQuery := ChangeQuery(cQuery, .F.)	
			DbCommitAll() // Para efetivar a alteração no banco de dados (não impacta no rollback da trasação)
			dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )		
	
			lRet := (cQryRes)->COUNTNXC > 0	
	
			cMsg := STR0012	//"Não existe registro relacionado a este código"
	
			(cQryRes)->(dbCloseArea())
		Else
			lRet		:= .T.
		EndIf
	ElseIf cAlias == "NX1"

		If ( !Empty(self:cGetCCli)  .OR. !Empty(self:cGetCLoja) .OR. !Empty(self:cGetContr) .OR. !Empty(self:cGetCCaso) )

			cQuery := J203QRYRAT("", "", "NX1", '1', self:cPreFT )
			If !Empty(self:cGetCCli)
				cQuery += "    AND NX1.NX1_CCLIEN = '" + self:cGetCCli  + "' " + CRLF
			EndIf
			If !Empty(self:cGetCLoja)
				cQuery += "    AND NX1.NX1_CLOJA  = '" + self:cGetCLoja + "' " + CRLF
			EndIf
			If !Empty(self:cGetContr)
				cQuery += "    AND NX1.NX1_CCONTR = '" + self:cGetContr + "' " + CRLF
			EndIf
			If !Empty(self:cGetCCaso)
				cQuery += "    AND NX1.NX1_CCASO  = '" + self:cGetCCaso + "' " + CRLF
			EndIf
			
			cQuery := ChangeQuery(cQuery, .F.)	
			DbCommitAll() // Para efetivar a alteração no banco de dados (não impacta no rollback da trasação)
			dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )		
	
			lRet := (cQryRes)->COUNTNX1 > 0	
	
			cMsg := STR0012	//"Não existe registro relacionado a este código"
	
			(cQryRes)->(dbCloseArea())
		Else
			lRet		:= .T.
		EndIf


	ElseIf cAlias == ""
		If self:cGetValor < 0
			lRet := .F.
			cMsg := STR0013	//"O valor não pode ser negativo"
		Else
			If !Empty(self:cPreFt)
				lRet := self:VldDescCas()
				cMsg := STR0024 //"O caso não possue valor de honorários para serem descontados!"
			Else
				lRet := .T.
			EndIf
		EndIf
	EndIf
	
	If !lRet
		MsgAlert(cMsg)
	EndIF
	
	RestArea(aArea)
	                                        
Return (lRet)

Method ValidaSaldos()  Class TJRATCASO
	Local aRet		:= {.T., }

	If aRet[1] .AND.  ( round(self:nSaldoCaso, 2) < 0  )
		aRet[2] := STR0014 //"O saldo não pode ser negativo"
		aRet[1] := .F.
	EndIf
	
	If aRet[1] .AND. ( round(self:nSaldoCaso, 2) > 0 )
		aRet[2] := STR0015	 //"É preciso zerar o saldo antes de continuar"
		aRet[1] := .F.
	EndIf

Return (aRet)

Method RateioF() Class TJRATCASO
	Local lRet   := .T.
	Local ni     := 0
	Local cCpCas := ""
	Local cSkCas := ""
	Local cCpCon := ""
	Local cSkCon := ""
	Local cCpPar := ""
	Local cSkPar := ""
	Local nVlPar := 0
	Local nQtPar := 0
	Local nSaldo := 0
	
	If self:cTipoRat == "1"
		cCpCon := "NXB_DRATE"
		cCpCas := "NXC_DRATE"
		cCpPar := "NXD_DESCTO"
	ElseIf self:cTipoRat == "2"
		cCpCon := "NXB_ARATF"
		cCpCas := "NXC_ARATF"
		cCpPar := "NXD_ACRESC"
	ElseIf self:cTipoRat == "3"
		cCpCon := "NXB_DRATP"
		cCpCas := "NXC_DRATP"
		cCpPar := "NXD_DESCTO"
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza os valores³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For ni := 1 to len(self:aItems)
		lRet := .F.
		
		nSaldo += self:aItems[ni][8]

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza os contratos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cSkCon := xFilial("NXB") +  self:cEscrit + self:cFatura + self:aItems[ni][2] + self:aItems[ni][3] + self:aItems[ni][5]
		//NXB_FILIAL+NXB_CESCR+NXB_CFATUR+NXB_CCLIEN+NXB_CLOJA+NXB_CCONTR
		
		NXB->(dbSetOrder(1))
		If NXB->( DBSeek(cSkCon)  )
			RecLock("NXB", .F.)			
			NXB->&(cCpCon) += self:aItems[ni][8]
			NXB->NXB_DRATF := NXB->NXB_DRATL + NXB->NXB_DRATE + NXB->NXB_DRATP
			NXB->(MsUnlock())
			NXB->(DbSkip())
			NXB->(DbGoTop())
			lRet := .T.
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza os casos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
															   //cliente            loja                  contrato            caso
		cSkCas := xFilial("NXC") +  self:cEscrit + self:cFatura + self:aItems[ni][2] + self:aItems[ni][3] + self:aItems[ni][5] + self:aItems[ni][6]
		//NXC_FILIAL+NXC_CESCR+NXC_CFATUR+NXC_CCLIEN+NXC_CLOJA+NXC_CCONTR+NXC_CCASO
		
		NXC->(dbSetOrder(1))
		if NXC->( DBSeek(cSkCas)  )
			RecLock("NXC", .F.)			
			NXC->&(cCpCas) := self:aItems[ni][8]
			NXC->NXC_DRATF := NXC->NXC_DRATL + NXC->NXC_DRATE + NXC->NXC_DRATP
			NXC->(MsUnlock())
			NXC->(DbSkip())
			NXC->(DbGoTop())
			lRet := .T.
		EndIf

	Next ni
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza os participantes³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cSkPar := xFilial("NXD") + self:cFatura + self:cEscrit
	//NXD_FILIAL+NXD_CFATUR+NXD_CESCR

	nVlPar := 0
	nQtPar := 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Sumariza os valores nVlPar e nQtPar dos participantes³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	NXD->(dbSetOrder(1))
	If NXD->( DBSeek(cSkPar)  )
		While !NXD->(Eof()) .And. NXD->(NXD_FILIAL+NXD_CFATUR+NXD_CESCR) == cSkPar
			nVlPar += NXD->NXD_VLCORR
			nQtPar++
			NXD->(DbSkip())
		EndDo
	EndIf

	NXD->(DbGoTop())

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Distribui os valores de desconto/acrescimo dos participantes³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If NXD->( DBSeek(cSkPar)  )
		While !NXD->(Eof()) .And. NXD->(NXD_FILIAL+NXD_CFATUR+NXD_CESCR) == cSkPar
			RecLock("NXD", .F.)			
			NXD->&(cCpPar) := Round(NXD->&(cCpPar) + (nSaldo * (NXD->NXD_VLCORR / nVlPar)), TamSX3(cCpPar)[2])
			NXD->(MsUnlock())
			NXD->(DbSkip())
		EndDo
	EndIf


Return (lRet)

Method RateioPF() Class TJRATCASO
	Local lRet 			:= .T.
	Local nNX8			:= 0
	Local nNX1 			:= 0
	Local npos			:= 0
	Local oModel		:= FWModelActive()
	Local oModelNX0		:= oModel:GetModel("NX0MASTER")
	Local oModelNX8		:= oModel:GetModel("NX8DETAIL")
	Local oModelNX1		:= oModel:GetModel("NX1DETAIL")
	Local aSaveLines 	:= FWSaveRows( )
	Local nSomaDesc		:= 0
	
	For nNX8 := 1 to oModelNX8:GetQtdLine()
	
		oModelNX8:GoLine(nNX8)
		nSomaDesc := 0
		For nNX1 := 1 to oModelNX1:GetQtdLine()
		
			oModelNX1:GoLine(nNX1)
			
			nPos  := ascan( self:aItems    , { |ax| ax[2] == oModelNX1:GetValue( "NX1_CCLIEN" ) .AND.;
			ax[3] == oModelNX1:GetValue( "NX1_CLOJA" ) .AND. ;
			ax[5] == oModelNX1:GetValue( "NX1_CCONTR" ) .AND. ;
			ax[6] == oModelNX1:GetValue( "NX1_CCASO" )  }  )
			
			If nPos > 0
				nNewDesc	:= self:aItems[nPos][8]
			Else
				nNewDesc	:= 0
			EndIf
			nOldDesc	:= oModelNX1:GetValue( "NX1_VLDESC" )
			nVlHon		:= oModelNX1:GetValue( "NX1_VHON" )  - oModelNX1:GetValue( "NX1_VTAB" )
			
			If nNewDesc <> nOldDesc
				nVlDif	:= nNewDesc - nOldDesc 
				
				lRet :=	oModelNX1:LoadValue( "NX1_VLDESC", nNewDesc )
				lRet := oModelNX1:LoadValue( "NX1_PCDESC", ( nNewDesc / nVlHon ) * 100)
	
				nSomaDesc += oModelNX1:GetValue( "NX1_VLDESC" )
				lRet :=	oModelNX1:LoadValue( "NX1_VDESCT", oModelNX1:GetValue( "NX1_VLDESC" ) + oModelNX1:GetValue( "NX1_VDESCO" ) )

			EndIF	
			
		Next nNX1
		
		lRet :=	oModelNX8:LoadValue( "NX8_VLDESC", nSomaDesc  )
		lRet :=	oModelNX8:LoadValue( "NX8_VDESCT", oModelNX8:GetValue( "NX8_VLDESC" ) + oModelNX8:GetValue( "NX8_VDESCO" )  )		
	
	Next nNX8

	FWRestRows(aSaveLines)

Return (lRet)

Method Cancela() Class TJRATCASO
	Local lRet := .T.
	  If MsgYesNo(STR0016) //"Deseja realmente cancelar a Rotina Rateio?"
		  lRet := .F.		
	  Endif	
Return (lRet)

Method Confirma() Class TJRATCASO
	Local lRet := .F.
	
	If self:ValidaSaldos()[1]
		If Empty(self:cPreFt) 
			if self:RateioF()
				lRet := .T.
			Else
				lRet := .F.
				cMsg := STR0018 // Erro ao Gravar o rateio na Fatura.
			EndIF
		Else
			if self:RateioPF()
				lRet := .T.
			Else
				lRet := .F.
				cMsg := STR0018 // Erro ao Gravar o rateio na Fatura.
			EndIF			
		EndIf
    Else
		lRet := .F.
		cMsg := STR0015 // "É preciso zerar o saldo antes de continuar
	EndIf

	If !lRet
		MsgAlert(cMsg)
	EndIf
Return (lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} J201DCotPag(cCodPre, dDtEmi )
Método para verificar se o caso pode sofrer desconto.

@Params	    Nil

@Return		.F. Se o caso não tem valores de honorarios para sofrerem desconto	

@author Luciano Pereira dos Santos
@since 15/05/12
@version 1.0
/*/
//-------------------------------------------------------------------
Method VldDescCas() Class TJRATCASO
Local lRet := .T.
Local oModel		:= FWModelActive()
Local oModelNX8		:= oModel:GetModel("NX8DETAIL")
Local oModelNX1		:= oModel:GetModel("NX1DETAIL")
Local aSaveLines 	:= FWSaveRows( )
Local nSavlNX8 		:= 0
Local nSavlNX1 		:= 0
Local nNX8			:= 0
Local nNX1 			:= 0

If self:cGetValor > 0
	
	nSavlNX8 := oModelNX8:GetLine()
	For nNX8 := 1 to oModelNX8:GetQtdLine()
		
		If oModelNX8:GetValue("NX8_CCONTR", nNX8) == self:cGetContr
			nSavlNX1 := oModelNX1:GetLine()
			For nNX1 := 1 to oModelNX1:GetQtdLine()
				
				If oModelNX1:GetValue("NX1_CCLIEN", nNX1) == self:cGetCCli .and.;
					oModelNX1:GetValue("NX1_CLOJA", nNX1)  == self:cGetCLoja .and. ;
					oModelNX1:GetValue("NX1_CCASO", nNX1) ==  self:cGetCCaso
					
					If oModelNX1:GetValue("NX1_VHON", nNX1) - oModelNX1:GetValue("NX1_VTAB", nNX1) == 0 .and.;
						oModelNX1:GetValue("NX1_VTS", nNX1) == 0
						lRet := .F.
						Exit
					EndIf
					
				EndIF
				
			Next nNX1
			oModelNX1:GoLine(nSavlNX1)
		EndIf
		
	Next nNX8
	oModelNX8:GoLine(nSavlNX8)
	
EndIf

FWRestRows(aSaveLines)

Return (lRet)
