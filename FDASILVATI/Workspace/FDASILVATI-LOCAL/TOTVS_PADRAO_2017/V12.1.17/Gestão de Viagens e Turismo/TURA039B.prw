#Include "Totvs.ch"
#Include "FWMVCDef.ch"

//+-----------------------------------------------------------------------------------------------------
//|MVC
//+-----------------------------------------------------------------------------------------------------

/*/{Protheus.doc} ModelDef
Modelo de dados referete a pesquisa de Documentos de reserva para conciliação - outros (terrestre)
@type function
@author Anderson Toledo
@since 08/01/2016
@version 12.1.7
/*/
Static Function ModelDef()
	Local oModel	:= FWLoadModel( "TURA039A" )

Return oModel


/*/{Protheus.doc} ViewDef
Visão de dados referete a pesquisa de Documentos de reserva para conciliação terrestre
@type function
@author Anderson Toledo
@since 09/11/2015
@version 12.1.7
/*/
Static Function ViewDef()
	Local oView   	:= FWLoadView( "TURA039A" )
	Local oModel		:= oView:GetModel()

	oModel:bCommit := {|oModel| TA039BCommit(oModel), TA039ADestroy() }

Return oView

Static Function TA039BCommit(oModelPesq)
	Local nX			:= 0
	Local nLine		:= 0

	Local oModel 			:= TA042Model()
	Local oMdlDocReserv	:= oModel:GetModel("G3R_ITENS")
	Local oMdlRegVenda	:= oModel:GetModel("G3P_FIELDS")
	Local oMdlItemVenda	:= oModel:GetModel("G3Q_ITENS")
	Local oMdlSubAcoCli	:= oModel:GetModel("G48A_ITENS")
	Local oMdlSubItensFin:= oModel:GetModel("G4CA_ITENS")
	Local oMdlPassageiros:= oModel:GetModel("G3S_ITENS")
	Local oMdlPasAereo	:= oModel:GetModel("G3T_ITENS")
	Local oMdlPasHotel	:= oModel:GetModel("G3U_ITENS")
	Local oMdlPasCarro	:= oModel:GetModel("G3V_ITENS")
	Local oMdlPasRodovia	:= oModel:GetModel("G3W_ITENS")
	Local oMdlPasCruzeiro:= oModel:GetModel("G3Y_ITENS")
	Local oMdlPasTrem		:= oModel:GetModel("G3X_ITENS")
	Local oMdlPasVisto	:= oModel:GetModel("G42_ITENS")
	Local oMdlPasSeguro	:= oModel:GetModel("G41_ITENS")
	Local oMdlPasTour		:= oModel:GetModel("G40_ITENS")
	Local oMdlPasPacote	:= oModel:GetModel("G3Z_ITENS")
	Local oMdlPasOutros	:= oModel:GetModel("G43_ITENS")
	Local oMdlTarifas		:= oModel:GetModel("G44_ITENS")
	Local oMdlTaxas		:= oModel:GetModel("G46_ITENS")
	Local oMdlExtras		:= oModel:GetModel("G47_ITENS")
	Local oMdlAcordForn	:= oModel:GetModel("G48B_ITENS")
	Local oMdlImpostos	:= oModel:GetModel("G49_ITENS")
	Local oMdlIteFinFor	:= oModel:GetModel("G4CB_ITENS")
	Local oMdlPesqResult	:= oModelPesq:GetModel("TMP_DETAIL")
	Local oStruModel		:= nil
	Local oStruPesq		:= nil


	G3R->( dbSetOrder(1) )
	For nLine := 1 to oMdlPesqResult:Length()
		oMdlPesqResult:GoLine( nLine )

		If oMdlPesqResult:GetValue("TMP_OK") .And. !oMdlPesqResult:IsDeleted()

			If !TA039Tb2Md(	oMdlDocReserv,;
						 		"G3R",;
						 		1,;
						 		"G3R_FILIAL+G3R_NUMID+G3R_IDITEM+G3R_NUMSEQ",;
						 		xFilial("G3R") + oMdlPesqResult:GetValue("G3R_NUMID") + oMdlPesqResult:GetValue("G3R_IDITEM") + oMdlPesqResult:GetValue("G3R_NUMSEQ"),;
						 		{|| !Empty( oMdlDocReserv:GetValue("G3R_NUMID") )},;
						 		/*aSeek*/,;
						 		/*bCondReg*/,;
						 		{ {"G3R_CONORI", oModel:GetValue( "G8C_MASTER", "G8C_CONCIL" ) } };
						 	)
				Exit
			EndIf

			oMdlDocReserv:SetValue( "G3R_CONCIL", oModel:GetValue( "G8C_MASTER", "G8C_CONCIL" ) )
			oMdlDocReserv:SetValue( "G3R_STATUS", "2")

			If !TA039Tb2Md(	oMdlRegVenda,;
						 		"G3P",;
						 		1,;
						 		"G3P_FILIAL+G3P_NUMID",;
						 		xFilial("G3P") + oMdlPesqResult:GetValue("G3R_NUMID"),;
						 		{|| .F. },;
						 		/*aSeek*/,;
						 		/*bCondReg*/,;
						 		/*aValues*/;
						 	)
				Exit
			EndIf


			If !TA039Tb2Md(	oMdlItemVenda,;
						 		"G3Q",;
						 		1,;
						 		"G3Q_FILIAL+G3Q_NUMID+G3Q_IDITEM+G3Q_NUMSEQ",;
						 		xFilial("G3Q") + oMdlPesqResult:GetValue("G3R_NUMID") + oMdlPesqResult:GetValue("G3R_IDITEM") + oMdlPesqResult:GetValue("G3R_NUMSEQ"),;
						 		{|| !Empty( oMdlItemVenda:GetValue("G3Q_NUMID") )},;
						 		/*aSeek*/,;
						 		/*bCondReg*/,;
						 		{ {"G3Q_CONORI", oModel:GetValue( "G8C_MASTER", "G8C_CONCIL" ) } };
						 	)
				Exit
			EndIf

			If !TA039Tb2Md(	oMdlSubAcoCli,;
						 		"G48",;
						 		1,;
						 		"G48_FILIAL+G48_NUMID+G48_IDITEM+G48_NUMSEQ",;
						 		xFilial("G48") + oMdlPesqResult:GetValue("G3R_NUMID") + oMdlPesqResult:GetValue("G3R_IDITEM") + oMdlPesqResult:GetValue("G3R_NUMSEQ"),;
						 		{|| !Empty( oMdlSubAcoCli:GetValue("G48_NUMID") ) },;
						 		/*aSeek*/,;
						 		{|| G48->G48_CLIFOR == "1"},;
						 		{ {"G48_CONORI", oModel:GetValue( "G8C_MASTER", "G8C_CONCIL" ) } };
						 	)
				Exit
			EndIf


			If !TA039Tb2Md(	oMdlSubItensFin,;
						 		"G4C",;
						 		1,;
						 		"G4C_FILIAL+G4C_NUMID+G4C_IDITEM+G4C_NUMSEQ",;
						 		xFilial("G4C") + oMdlPesqResult:GetValue("G3R_NUMID") + oMdlPesqResult:GetValue("G3R_IDITEM") + oMdlPesqResult:GetValue("G3R_NUMSEQ"),;
						 		{|| !Empty( oMdlSubItensFin:GetValue("G4C_NUMID") ) },;
						 		/*aSeek*/,;
						 		{|| G4C->G4C_CLIFOR == "1"},;
						 		{ {"G4C_CONORI", oModel:GetValue( "G8C_MASTER", "G8C_CONCIL" ) } };
						 	)
				Exit
			EndIf

			If !TA039Tb2Md(	oMdlPassageiros,;
						 		"G3S",;
						 		1,;
						 		"G3S_FILIAL+G3S_NUMID+G3S_IDITEM+G3S_NUMSEQ",;
						 		xFilial("G4S") + oMdlPesqResult:GetValue("G3R_NUMID") + oMdlPesqResult:GetValue("G3R_IDITEM") + oMdlPesqResult:GetValue("G3R_NUMSEQ"),;
						 		{|| !Empty( oMdlPassageiros:GetValue("G3S_NUMID") ) },;
						 		/*aSeek*/,;
						 		/*bCondReg*/,;
						 		{ {"G3S_CONORI", oModel:GetValue( "G8C_MASTER", "G8C_CONCIL" ) } };
						 	)
				Exit
			EndIf

			If !TA039Tb2Md(	oMdlPasAereo,;
						 		"G3T",;
						 		1,;
						 		"G3T_FILIAL+G3T_NUMID+G3T_IDITEM+G3T_NUMSEQ",;
						 		xFilial("G3T") + oMdlPesqResult:GetValue("G3R_NUMID") + oMdlPesqResult:GetValue("G3R_IDITEM") + oMdlPesqResult:GetValue("G3R_NUMSEQ"),;
						 		{|| !Empty( oMdlPasAereo:GetValue("G3T_NUMID") ) },;
						 		{oMdlPassageiros,{{"G3S_CODPAX",{|| G3T->G3T_CODPAX } }}},;
						 		/*bCondReg*/,;
						 		{ {"G3T_CONORI", oModel:GetValue( "G8C_MASTER", "G8C_CONCIL" ) } };
						 	)
				Exit
			EndIf

			If !TA039Tb2Md(	oMdlPasHotel,;
						 		"G3U",;
						 		1,;
						 		"G3U_FILIAL+G3U_NUMID+G3U_IDITEM+G3U_NUMSEQ",;
						 		xFilial("G3U") + oMdlPesqResult:GetValue("G3R_NUMID") + oMdlPesqResult:GetValue("G3R_IDITEM") + oMdlPesqResult:GetValue("G3R_NUMSEQ"),;
						 		{|| !Empty( oMdlPasHotel:GetValue("G3U_NUMID") ) },;
						 		{oMdlPassageiros,{{"G3S_CODPAX",{|| G3U->G3U_CODPAX } }}},;
						 		/*bCondReg*/,;
						 		{ {"G3U_CONORI", oModel:GetValue( "G8C_MASTER", "G8C_CONCIL" ) } };
						 	)
				Exit
			EndIf

			If !TA039Tb2Md(	oMdlPasCarro,;
						 		"G3V",;
						 		1,;
						 		"G3V_FILIAL+G3V_NUMID+G3V_IDITEM+G3V_NUMSEQ",;
						 		xFilial("G3V") + oMdlPesqResult:GetValue("G3R_NUMID") + oMdlPesqResult:GetValue("G3R_IDITEM") + oMdlPesqResult:GetValue("G3R_NUMSEQ"),;
						 		{|| !Empty( oMdlPasCarro:GetValue("G3V_NUMID") ) },;
						 		{oMdlPassageiros,{{"G3S_CODPAX",{|| G3V->G3V_CODPAX } }}},;
						 		/*bCondReg*/,;
						 		{ {"G3V_CONORI", oModel:GetValue( "G8C_MASTER", "G8C_CONCIL" ) } };
						 	)
				Exit
			EndIf

			If !TA039Tb2Md(	oMdlPasRodovia,;
						 		"G3W",;
						 		1,;
						 		"G3W_FILIAL+G3W_NUMID+G3W_IDITEM+G3W_NUMSEQ",;
						 		xFilial("G3W") + oMdlPesqResult:GetValue("G3R_NUMID") + oMdlPesqResult:GetValue("G3R_IDITEM") + oMdlPesqResult:GetValue("G3R_NUMSEQ"),;
						 		{|| !Empty( oMdlPasRodovia:GetValue("G3W_NUMID") ) },;
						 		{oMdlPassageiros,{{"G3S_CODPAX",{|| G3W->G3W_CODPAX } }}},;
						 		/*bCondReg*/,;
						 		{ {"G3W_CONORI", oModel:GetValue( "G8C_MASTER", "G8C_CONCIL" ) } };
						 	)
				Exit
			EndIf

			If !TA039Tb2Md(	oMdlPasCruzeiro,;
						 		"G3Y",;
						 		1,;
						 		"G3Y_FILIAL+G3Y_NUMID+G3Y_IDITEM+G3Y_NUMSEQ",;
						 		xFilial("G3Y") + oMdlPesqResult:GetValue("G3R_NUMID") + oMdlPesqResult:GetValue("G3R_IDITEM") + oMdlPesqResult:GetValue("G3R_NUMSEQ"),;
						 		{|| !Empty( oMdlPasCruzeiro:GetValue("G3Y_NUMID") ) },;
						 		{oMdlPassageiros,{{"G3S_CODPAX",{|| G3Y->G3Y_CODPAX } }}},;
						 		/*bCondReg*/,;
						 		{ {"G3Y_CONORI", oModel:GetValue( "G8C_MASTER", "G8C_CONCIL" ) } };
						 	)
				Exit
			EndIf

			If !TA039Tb2Md(	oMdlPasTrem,;
						 		"G3X",;
						 		1,;
						 		"G3X_FILIAL+G3X_NUMID+G3X_IDITEM+G3X_NUMSEQ",;
						 		xFilial("G3X") + oMdlPesqResult:GetValue("G3R_NUMID") + oMdlPesqResult:GetValue("G3R_IDITEM") + oMdlPesqResult:GetValue("G3R_NUMSEQ"),;
						 		{|| !Empty( oMdlPasTrem:GetValue("G3X_NUMID") ) },;
						 		{oMdlPassageiros,{{"G3S_CODPAX",{|| G3X->G3X_CODPAX } }}},;
						 		/*bCondReg*/,;
						 		{ {"G3X_CONORI", oModel:GetValue( "G8C_MASTER", "G8C_CONCIL" ) } };
						 	)
				Exit
			EndIf

			If !TA039Tb2Md(	oMdlPasVisto,;
						 		"G42",;
						 		1,;
						 		"G42_FILIAL+G42_NUMID+G42_IDITEM+G42_NUMSEQ",;
						 		xFilial("G42") + oMdlPesqResult:GetValue("G3R_NUMID") + oMdlPesqResult:GetValue("G3R_IDITEM") + oMdlPesqResult:GetValue("G3R_NUMSEQ"),;
						 		{|| !Empty( oMdlPasVisto:GetValue("G42_NUMID") ) },;
						 		{oMdlPassageiros,{{"G3S_CODPAX",{|| G42->G42_CODPAX } }}},;
						 		/*bCondReg*/,;
						 		{ {"G42_CONORI", oModel:GetValue( "G8C_MASTER", "G8C_CONCIL" ) } };
						 	)
				Exit
			EndIf

			If !TA039Tb2Md(	oMdlPasSeguro,;
						 		"G41",;
						 		1,;
						 		"G41_FILIAL+G41_NUMID+G41_IDITEM+G41_NUMSEQ",;
						 		xFilial("G41") + oMdlPesqResult:GetValue("G3R_NUMID") + oMdlPesqResult:GetValue("G3R_IDITEM") + oMdlPesqResult:GetValue("G3R_NUMSEQ"),;
						 		{|| !Empty( oMdlPasSeguro:GetValue("G41_NUMID") ) },;
						 		{oMdlPassageiros,{{"G3S_CODPAX",{|| G41->G41_CODPAX } }}},;
						 		/*bCondReg*/,;
						 		{ {"G41_CONORI", oModel:GetValue( "G8C_MASTER", "G8C_CONCIL" ) } };
						 	)
				Exit
			EndIf

			If !TA039Tb2Md(	oMdlPasTour,;
						 		"G40",;
						 		1,;
						 		"G40_FILIAL+G40_NUMID+G40_IDITEM+G40_NUMSEQ",;
						 		xFilial("G40") + oMdlPesqResult:GetValue("G3R_NUMID") + oMdlPesqResult:GetValue("G3R_IDITEM") + oMdlPesqResult:GetValue("G3R_NUMSEQ"),;
						 		{|| !Empty( oMdlPasTour:GetValue("G40_NUMID") ) },;
						 		{oMdlPasTour,{{"G3S_CODPAX",{|| G40->G40_CODPAX } }}},;
						 		/*bCondReg*/,;
						 		{ {"G40_CONORI", oModel:GetValue( "G8C_MASTER", "G8C_CONCIL" ) } };
						 	)
				Exit
			EndIf

			If !TA039Tb2Md(	oMdlPasPacote,;
						 		"G3Z",;
						 		1,;
						 		"G3Z_FILIAL+G3Z_NUMID+G3Z_IDITEM+G3Z_NUMSEQ",;
						 		xFilial("G3Z") + oMdlPesqResult:GetValue("G3R_NUMID") + oMdlPesqResult:GetValue("G3R_IDITEM") + oMdlPesqResult:GetValue("G3R_NUMSEQ"),;
						 		{|| !Empty( oMdlPasPacote:GetValue("G3Z_NUMID") ) },;
						 		{oMdlPasPacote,{{"G3S_CODPAX",{|| G3Z->G3Z_CODPAX } }}},;
						 		/*bCondReg*/,;
						 		{ {"G3Z_CONORI", oModel:GetValue( "G8C_MASTER", "G8C_CONCIL" ) } };
						 	)
				Exit
			EndIf

			If !TA039Tb2Md(	oMdlPasOutros,;
						 		"G43",;
						 		1,;
						 		"G43_FILIAL+G43_NUMID+G43_IDITEM+G43_NUMSEQ",;
						 		xFilial("G43") + oMdlPesqResult:GetValue("G3R_NUMID") + oMdlPesqResult:GetValue("G3R_IDITEM") + oMdlPesqResult:GetValue("G3R_NUMSEQ"),;
						 		{|| !Empty( oMdlPasOutros:GetValue("G43_NUMID") ) },;
						 		{oMdlPasOutros,{{"G3S_CODPAX",{|| G43->G43_CODPAX } }}},;
						 		/*bCondReg*/,;
						 		{ {"G43_CONORI", oModel:GetValue( "G8C_MASTER", "G8C_CONCIL" ) } };
						 	)
				Exit
			EndIf

			If !TA039Tb2Md(	oMdlTarifas,;
						 		"G44",;
						 		1,;
						 		"G44_FILIAL+G44_NUMID+G44_IDITEM+G44_NUMSEQ",;
						 		xFilial("G44") + oMdlPesqResult:GetValue("G3R_NUMID") + oMdlPesqResult:GetValue("G3R_IDITEM") + oMdlPesqResult:GetValue("G3R_NUMSEQ"),;
						 		{|| !Empty( oMdlTarifas:GetValue("G44_NUMID") ) },;
						 		/*aSeek*/,;
						 		/*bCondReg*/,;
						 		{ {"G44_CONORI", oModel:GetValue( "G8C_MASTER", "G8C_CONCIL" ) } };
						 	)
				Exit
			EndIf

			If !TA039Tb2Md(	oMdlTaxas,;
						 		"G46",;
						 		1,;
						 		"G46_FILIAL+G46_NUMID+G46_IDITEM+G46_NUMSEQ",;
						 		xFilial("G46") + oMdlPesqResult:GetValue("G3R_NUMID") + oMdlPesqResult:GetValue("G3R_IDITEM") + oMdlPesqResult:GetValue("G3R_NUMSEQ"),;
						 		{|| !Empty( oMdlTaxas:GetValue("G46_NUMID") ) },;
						 		/*aSeek*/,;
						 		/*bCondReg*/,;
						 		{ {"G46_CONORI", oModel:GetValue( "G8C_MASTER", "G8C_CONCIL" ) } };
						 	)
				Exit
			EndIf

			If !TA039Tb2Md(	oMdlExtras,;
						 		"G47",;
						 		1,;
						 		"G47_FILIAL+G47_NUMID+G47_IDITEM+G47_NUMSEQ",;
						 		xFilial("G47") + oMdlPesqResult:GetValue("G3R_NUMID") + oMdlPesqResult:GetValue("G3R_IDITEM") + oMdlPesqResult:GetValue("G3R_NUMSEQ"),;
						 		{|| !Empty( oMdlExtras:GetValue("G47_NUMID") ) },;
						 		/*aSeek*/,;
						 		/*bCondReg*/,;
						 		{ {"G47_CONORI", oModel:GetValue( "G8C_MASTER", "G8C_CONCIL" ) } };
						 	)
				Exit
			EndIf

			If !TA039Tb2Md(	oMdlImpostos,;
						 		"G49",;
						 		1,;
						 		"G49_FILIAL+G49_NUMID+G49_IDITEM+G49_NUMSEQ",;
						 		xFilial("G49") + oMdlPesqResult:GetValue("G3R_NUMID") + oMdlPesqResult:GetValue("G3R_IDITEM") + oMdlPesqResult:GetValue("G3R_NUMSEQ"),;
						 		{|| !Empty( oMdlImpostos:GetValue("G49_NUMID") ) },;
						 		/*aSeek*/,;
						 		/*bCondReg*/,;
						 		{ {"G49_CONORI", oModel:GetValue( "G8C_MASTER", "G8C_CONCIL" ) } };
						 	)
				Exit
			EndIf

			If !TA039Tb2Md(	oMdlAcordForn,;
						 		"G48",;
						 		1,;
						 		"G48_FILIAL+G48_NUMID+G48_IDITEM+G48_NUMSEQ",;
						 		xFilial("G48") + oMdlPesqResult:GetValue("G3R_NUMID") + oMdlPesqResult:GetValue("G3R_IDITEM") + oMdlPesqResult:GetValue("G3R_NUMSEQ"),;
						 		{|| !Empty( oMdlAcordForn:GetValue("G48_NUMID") ) },;
						 		/*aSeek*/,;
						 		{|| G48->G48_CLIFOR == "2"},;
						 		{ {"G48_CONORI", oModel:GetValue( "G8C_MASTER", "G8C_CONCIL" ) } };
						 	)
				Exit
			EndIf

			If !TA039Tb2Md(	oMdlIteFinFor,;
						 		"G4C",;
						 		1,;
						 		"G4C_FILIAL+G4C_NUMID+G4C_IDITEM+G4C_NUMSEQ",;
						 		xFilial("G4C") + oMdlPesqResult:GetValue("G3R_NUMID") + oMdlPesqResult:GetValue("G3R_IDITEM") + oMdlPesqResult:GetValue("G3R_NUMSEQ"),;
						 		{|| !Empty( oMdlIteFinFor:GetValue("G4C_NUMID") ) },;
						 		/*aSeek*/,;
						 		{|| G4C->G4C_CLIFOR == "2"},;
						 		{ {"G4C_CONORI", oModel:GetValue( "G8C_MASTER", "G8C_CONCIL" ) } };
						 	)
				Exit
			EndIf

		EndIf

	Next

Return .T.

Static Function TA039Tb2Md(oModel, cTable, nIndex, cFldKey, cKey, bCondNewLine, aSeek , bCondReg, aValues)
	Local aErro	:= {}
	Local aSeekModel	:= {}
	Local cErro	:= ""
	Local lLoop	:= .F.
	Local lRet 	:= .T.
	Local nX		:= 0
	Local nY		:= 0
	Local oMdlActive	:= nil

	DEFAULT bCondReg		:= {|| .T. }
	DEFAULT bCondNewLine	:= {|| .T. }
	DEFAULT aSeek			:= {}
	DEFAULT aValues		:= {}

	(cTable)->( dbSetOrder(nIndex) )
	(cTable)->( dbSeek( cKey ) )

	While (cTable)->( !EOF() ) .And. (cTable)->( &(cFldKey) ) == cKey
		If !Eval( bCondReg )
			(cTable)->( dbSkip() )
			Loop
		EndIf

 		If len(aSeek) > 0
 			aSeekModel := {}
 			For nY := 1 to len(aSeek[2])
 				aAdd( aSeekModel, { aSeek[2][nY][1], IIF( ValType(aSeek[2][nY][2]) == "B", Eval(aSeek[2][nY][2]), aSeek[2][nY][1]) } )
 			Next

 			If !aSeek[1]:SeekLine( aSeekModel )
				(cTable)->( dbSkip() )
				Loop
			EndIf
		EndIf

		If Eval( bCondNewLine )
			If oModel:Length() == oModel:AddLine()
				oMdlActive := FwModelActive()
				TA039ShwError( "TURA039BADDLINE",  oMdlActive:GetErrorMessage() )

				Return .F.

			EndIf
		EndIf


 		For nX := 1 To (cTable)->( FCount() )
			If oModel:HasField( AllTrim((cTable)->( FieldName(nX) ) ) )

				//É realizado um LoadValue por se tratar de uma cópia da linha original
				If !oModel:LoadValue( AllTrim((cTable)->( FieldName(nX) ) ), (cTable)->( FieldGet(nX) ) )
					oMdlActive := FwModelActive()
					TA039ShwError( "TURA039BSETVALUE",  oMdlActive:GetErrorMessage() )
					lRet := .F.
					Exit
				EndIf
			EndIf
		Next

		For nX := 1 To len( aValues )
			If !oModel:LoadValue( aValues[nX][1], aValues[nX][2] )
				oMdlActive := FwModelActive()
				TA039ShwError( "TURA039BSETVALUE",  oMdlActive:GetErrorMessage() )
				lRet := .F.
				Exit
			EndIf
		Next

 		(cTable)->( dbSkip() )
	EndDo

Return lRet

Static Function TA039ShwError( cIdHelp, aErro )
	Local cErro := ""

	cErro := "Id do formulário de origem:"	+ " [" + AllToChar( aErro[1] ) + "]" + CRLF
	cErro += "Id do campo de origem: " 	+ " [" + AllToChar( aErro[2] ) + "]" + CRLF
	cErro += "Id do formulário de erro: " 	+ " [" + AllToChar( aErro[3] ) + "]" + CRLF
	cErro += "Id do campo de erro: " 		+ " [" + AllToChar( aErro[4] ) + "]" + CRLF
	cErro += "Id do erro: " 					+ " [" + AllToChar( aErro[5] ) + "]" + CRLF
	cErro += "Mensagem do erro: " 			+ " [" + AllToChar( aErro[6] ) + "]" + CRLF
	cErro += "Mensagem da solução: " 		+ " [" + AllToChar( aErro[7] ) + "]" + CRLF
	cErro += "Valor atribuído: "			+ " [" + AllToChar( aErro[8] ) + "]" + CRLF
	cErro += "Valor anterior: " 			+ " [" + AllToChar( aErro[9] ) + "]" + CRLF

	Help(,,cIdHelp,,cErro,1,0)
Return