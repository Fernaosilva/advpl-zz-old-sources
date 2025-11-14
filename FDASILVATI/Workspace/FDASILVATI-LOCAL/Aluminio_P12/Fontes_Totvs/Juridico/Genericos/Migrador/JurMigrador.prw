#INCLUDE "PROTHEUS.CH"
//#INCLUDE "JurMigrador.CH"
#INCLUDE "FWMVCDef.ch"

#DEFINE CAMPO    1
#DEFINE VALOR    2
#DEFINE SETVALUE 3

#DEFINE _NEW		1
#DEFINE _OLD		2
#DEFINE _SET		3
#DEFINE _VLR		4

//-------------------------------------------------------------------
/*/{Protheus.doc} JurMigrador
CLASS JurMigrador

@author Felipe Bonvicini Conti
@since 15/01/13
@version 1.0
-------------------------------------------------------------------*/
Function __JurMigrador() // Function Dummy
	ApMsgInfo( 'JurMigrador -> Utilizar Classe ao inves da funcao' )
Return NIL

CLASS JurMigrador

	DATA nRecnoNX3
	DATA oModel
	DATA oModelMIG1
	DATA oModelX
	DATA lUseModel
	DATA lForceModel
	DATA cTopServer
	DATA cEnvTop
	DATA cTabOld
	DATA cTabNew
	DATA cModel
	DATA cAliasOLD
	DATA aMIG1Dados
	DATA lByModel
	DATA aModelsX
	DATA oModelXMaster
	DATA nTimeIni
	DATA lRelations

	METHOD New(nRecnoNX3, oModel) CONSTRUCTOR
	METHOD Destroy()
	METHOD SetModel(oModel)
	METHOD SetRecnoNX3(nRecnoNX3)
	METHOD SetForceModel(lForce)
	METHOD GetNX3Value(cField)
	METHOD AtuMIG1Dados()
	METHOD GetMIG1Value(cField, nLinha)
	METHOD SetMIG1Value(cField, nLinha, xValue)
	METHOD SetFindMIG1Value(cField, cFind, cValue)
	METHOD GetSelectOLD()
	METHOD Migrate()
	METHOD GetMdlMIG1()
	METHOD SetFields()
	METHOD Run(nQtd)
	METHOD Save()
	METHOD IsMdlNX3()
	METHOD TimeINI()
	METHOD TimeFIM()
	METHOD ValidRelations()

ENDCLASS

METHOD New(nRecnoNX3, oModel) Class JurMigrador

Default nRecnoNX3  := 0
Default oModel     := NIL

	Self:cTopServer  := GetSrvProfString("TOPServer", "")
	Self:lForceModel := .F.
	Self:aModelsX    := {}
	Self:lRelations  := .F.

	Self:SetRecnoNX3(nRecnoNX3)
	Self:SetModel(oModel)

	Self:lUseModel := !Empty(Self:oModel)
	Self:oModelMIG1 := Self:GetMdlMIG1()

	Self:TimeINI()

Return Self

METHOD Destroy() Class JurMigrador
Local lRet := .T.

	If !Select(Self:cAliasOLD) == 0
		(Self:cAliasOLD)->(DBCloseArea())
		Self:cAliasOLD := Nil
	EndIf

	If Self:oModel:lActivate
		Self:oModel:DeActivate()
	EndIf

	FreeObj(Self)

Return lRet

METHOD IsMdlNX3(oModel) Class JurMigrador
Local lRet := .T.
Default oModel := Self:oModel

	lRet := !Empty(oModel) .And. ValType(oModel) == "O" .And. oModel:ClassName() == "FWFORMMODEL" .And. oModel:GetID() == "JURA208"

Return lRet

METHOD SetRecnoNX3(nRecnoNX3) Class JurMigrador

	If !Empty(nRecnoNX3) .And. ValType(nRecnoNX3) == "N" .And. nRecnoNX3 > 0

		Self:nRecnoNX3 := nRecnoNX3

		If Self:lForceModel
			If Self:SetModel(FWLoadModel("JURA208"), .F.)
				NX3->(DBGoTo(Self:nRecnoNX3)) // Só para garantir q estara no mesmo registro.
				Self:oModel:SetOperation(MODEL_OPERATION_VIEW)
				Self:oModel:Activate()
			EndIF			
		EndIf

	EndIf

Return Self:nRecnoNX3 == nRecnoNX3

METHOD SetModel(oModel, lSetRecno) Class JurMigrador
Default lSetRecno := .T.

	If !Empty(oModel)
		If Self:IsMdlNX3(oModel)
			Self:oModel := oModel
			Self:lUseModel := .T.
			If lSetRecno
				Self:SetRecnoNX3(NX3->(Recno()))
			EndIf
			Self:oModelMIG1 := Self:GetMdlMIG1()
		Else
			MsgStop("Favor usar o model do fonte JURA208!") // "Favor usar o model do fonte JURA208!"
			Self:oModel := Nil
		EndIf
	EndIf

Return Self:oModel == oModel

METHOD SetForceModel(lForce) Class JurMigrador
Default lForce := .T.

	If ValType(lForce) == "L"
		Self:lForceModel := lForce
	EndIf

Return Self:lForceModel == lForce

METHOD GetMdlMIG1() Class JurMigrador
Local oModelMIG1 := Nil

	If Self:lUseModel .And. Self:IsMdlNX3()
		oModelMIG1 := Self:oModel:GetModel("MIG1DETAIL")
	EndIf

Return oModelMIG1

METHOD GetNX3Value(cField) Class JurMigrador
Local xRet

	If Self:lUseModel
		xRet := Self:oModel:GetValue("NX3MASTER", cField)
	Else
		xRet := NX3->&(cField)
	EndIf

	If ValType(xRet) == "C"
		xRet := AllTrim(xRet)
	EndIf

Return xRet

METHOD GetMIG1Value(cField, nLinha) Class JurMigrador
Local xRet

	If !Empty(Self:aMIG1Dados)
		Do Case
			Case cField == "MIG1_NEW"
				xRet := Self:aMIG1Dados[nLinha][_NEW]
			Case cField == "MIG1_OLD"
				xRet := Self:aMIG1Dados[nLinha][_OLD]
			Case cField == "MIG1_SET"
				xRet := Self:aMIG1Dados[nLinha][_SET]
			Case cField == "MIG1_VLR"
				xRet := Self:aMIG1Dados[nLinha][_VLR]			
		End Case
	EndIf

	If ValType(xRet) == "C"
		xRet := AllTrim(xRet)
	EndIf

Return xRet

METHOD SetMIG1Value(cField, nLinha, xValue) Class JurMigrador
Local lRet := .T.

Default cField := ""
Default nLinha := 0

	If Empty(Self:aMIG1Dados) .Or. Empty(cField) .Or. (nLinha == 0) 
		lRet := .F.
	Else
		Do Case
			Case cField == "MIG1_NEW"
				Self:aMIG1Dados[nLinha][_NEW] := xValue
			Case cField == "MIG1_OLD"
				Self:aMIG1Dados[nLinha][_OLD] := xValue
			Case cField == "MIG1_SET"
				Self:aMIG1Dados[nLinha][_SET] := xValue
			Case cField == "MIG1_VLR"
				Self:aMIG1Dados[nLinha][_VLR] := xValue
		End Case
	EndIf	

Return lRet

METHOD SetFindMIG1Value(cField, cFind, cValue) Class JurMigrador
Local lRet := .T.
Local nQtd, nI
Local cAux

Default cField := ""

	If (lRet := !Empty(Self:aMIG1Dados))
		nQtd := Len(Self:aMIG1Dados)
		For nI := 1 to nQtd
			cAux := Self:GetMIG1Value(cField, nI)
			If At(cAux, cFind) > 0
				cAux := StrTran( cAux, cFind, cValue )
				Self:SetMIG1Value(cField, nI, cAux)
			EndIf
		Next
	EndIf

Return lRet

METHOD AtuMIG1Dados() Class JurMigrador
Local nI

	Self:aMIG1Dados := {}

	If Self:lUseModel

		For nI := 1 to Self:oModelMIG1:GetQtdLine()
			aAdd(Self:aMIG1Dados, { Self:oModelMIG1:GetValue("MIG1_NEW", nI), ;
			                        Self:oModelMIG1:GetValue("MIG1_OLD", nI), ;
			                        Self:oModelMIG1:GetValue("MIG1_SET", nI), ;
			                        Self:oModelMIG1:GetValue("MIG1_VLR", nI) } )
		Next

	EndIf

Return Self:aMIG1Dados

METHOD GetSelectOLD() Class JurMigrador
Local cSQL    := ""
Local cCampos := ""
Local nI, nQtd

	nQtd := Len(Self:aMIG1Dados)
	If nQtd == 0 // Empty
		cSQL += "SELECT * FROM "+Self:cTabOld
	Else

		For nI := 1 To nQtd
			If AVSX3(Self:GetMIG1Value("MIG1_NEW", nI))[2] == "D" // Tipo do campo
				cCPO_OLD := Self:GetMIG1Value("MIG1_OLD", nI) 
				cCampos +=	" TO_CHAR(OLD."+cCPO_OLD+", 'YYYYMMDD') "+cCPO_OLD+"_D ,"
				Self:SetMIG1Value("MIG1_OLD", nI, cCPO_OLD+"_D")
				Self:SetFindMIG1Value("MIG1_VLR", "#"+cCPO_OLD+"#", "#"+cCPO_OLD+"_D"+"#")
			EndIf
		Next

		cSQL += "SELECT " + cCampos + " OLD.* FROM "+Self:cTabOld + " OLD " 

	EndIf

Return cSQL

METHOD Migrate() Class JurMigrador
Local lRet  := .T.
Local aArea := GetArea()
Local nQTD  := 0
Local cMsg := ""
Local oLegado, cAliasCount

	Self:cEnvTop := Self:GetNX3Value("NX3_ENVTOP")
	Self:cTabOld := UPPER(Self:GetNX3Value("NX3_OLD"))
	Self:cTabNew := UPPER(Self:GetNX3Value("NX3_NEW"))
	Self:cModel  := UPPER(Self:GetNX3Value("NX3_MDL"))

	Self:lByModel := !Empty(Self:cModel)

	If !Self:ValidRelations()
		cMsg := "Existem tabelas relacionadas a "+Self:cTabNew+" que ainda não foram migradas! " + CRLF 
	EndIf

	If APMsgYesNo(cMsg+"Deseja realmente migrar os dados?") // "Deseja realmente migrar os dados?"

		Self:TimeINI()

		If !(lRet := !Empty(Self:AtuMIG1Dados()) )
			MsgStop("Favor cadastrar os campos a serem migrados!") // "Favor cadastrar os campos a serem migrados!"
		EndIf

		If lRet
			oLegado := FWDBAccess():New( Self:cEnvTop, Self:cTopServer)
			oLegado:SetConsoleError(.T.)

			If !(lRet := oLegado:OpenConnection())
		    MsgStop("Falha Conexão com a base Externa - Erro: " + AllTrim( oLegado:ErrorMessage() )) // "Falha Conexão com a base Externa - Erro:"
			EndIf
	
			If lRet
		
				cAliasCount := JNewAlias(oLegado, "SELECT Count(*) QTD FROM "+Self:cTabOld)
				If lRet := (!cAliasCount == Nil)
					nQTD := (cAliasCount)->QTD
				EndIf
				(cAliasCount)->(DBCloseArea())
				cAliasCount := Nil
		
				If lRet
					Self:cAliasOLD := JNewAlias( oLegado, Self:GetSelectOLD() )
					lRet := !Self:cAliasOLD == Nil
				EndIf
		
				If lRet
					Processa( {|| lRet := Self:Run(nQTD) }, "Aguarde", "Migrando...", .F. ) // "Aguarde" e "Migrando..."
				EndIf
		
			EndIf
		
			oLegado:CloseConnection()
			oLegado:Finish()

			If lRet
				RecLock("NX3", .F.)
				NX3->NX3_MIGRA := .T.
				NX3->(MsUnlock())
				MsgInfo("Migração terminada! (Tabela: "+Self:cTabNew+" | Duração: "+	Self:TimeFIM()+")") // "Migração terminada!"
			EndIf

		EndIf

	EndIf

	RestArea(aArea)

Return lRet

METHOD Run(nQTD) Class JurMigrador
Local lRet      := .T.
Local aArea     := GetArea()
Local cCPO_OLD  := ""
Local cCPO_NEW  := ""
Local lCPO_SET  := .F.
Local nCount    := 0
Local aValores  := {}
Local xValue
Local nI, nQtdMIG1

	If Self:lByModel
		Self:oModelX       := FWLoadModel(Self:cModel) // Carrego aqui para não carregar para cada registro.
		Self:aModelsX      := Self:oModelX:GetModelID()
		Self:oModelXMaster := Self:oModelX:GetModel(Self:aModelsX[1])
		Self:oModelX:SetOperation(MODEL_OPERATION_INSERT)
	EndIf

	ProcRegua(0)
	nQtdMIG1 := Len(Self:aMIG1Dados)
	While !(Self:cAliasOLD)->(Eof()) .And. lRet

		BeginTran() // TRANSAÇÕES

		nCount++
		IncProc("Migrando " + cValToChar(nCount) + " de " + cValToChar(nQTD) + " registros da tabela " + Self:cTabOld)

		aValores := {}
		For nI := 1 to nQtdMIG1

			cCPO_OLD := UPPER(AllTrim(Self:GetMIG1Value("MIG1_OLD", nI)))
			cCPO_NEW := UPPER(AllTrim(Self:GetMIG1Value("MIG1_NEW", nI)))
			lCPO_SET := Self:GetMIG1Value("MIG1_SET", nI)
			cVlrPdr  := AllTrim(Self:GetMIG1Value("MIG1_VLR", nI))
			If Empty(cVlrPdr)
				xValue := (Self:cAliasOLD)->(FieldGet(FieldPos(cCPO_OLD)))
			Else
				If !Empty(cCPO_OLD)
					If At('##', cVlrPdr) > 0
						cVlrPdr := StrTran( cVlrPdr, '##', "'"+(Self:cAliasOLD)->(FieldGet(FieldPos(cCPO_OLD)))+"'" )
					EndIf
				EndIf
				cVlrPdr := GetCpo(Self:cAliasOLD, cVlrPdr)

				xValue := eVal({|| &cVlrPdr })
				If xValue == NIL
					xValue := eVal({|| cVlrPdr })
				EndIf
			EndIf

			xValue := TratCpo(cCPO_NEW, xValue)

			aAdd(aValores, {cCPO_NEW, xValue, lCPO_SET})

		Next
		(Self:cAliasOLD)->(DBSkip())

		If !Self:Save(aValores) .And. !MsgYesNo("Continuar migrando?", "Atenção!") // "Continuar migrando?" e "ATENÇÃO"
			lRet := .F.
		EndIf

		If lRet
			EndTran()
			While __lSX8 //Libera os registros usados na transação
				ConfirmSX8()
			EndDo
		Else
			DisarmTransaction()
			While __lSX8
				RollBackSX8()
			EndDo
		EndIf

	EndDo

	RestArea(aArea)

Return lRet

//Static __APosfields := Nil

METHOD Save(aValores) Class JurMigrador
Local lRet  := .F.
Local aArea := GetArea()
Local nI, nQtd, nQtdMdls
/*
Local atmp := {}
Local oStr

If __APosfields  == Nil
	__APosfields := {}
	oStr := Self:oModelX:GetModel("NRIMASTER")
	oStr := oStr:GetStruct()
	aEval(aValores,{|x| aAdd(atmp,x[CAMPO])})
	__APosfields := oStr:GetArrayPos(atmp)
Endif
*/
	nQtd := Len(aValores)
	If !Empty(Self:cTabNew) .And. nQtd > 0

		If Self:lByModel

			nQtdMdls := Len(Self:aModelsX)
			If ( lRet := (nQtdMdls > 0) )

				Self:oModelX:Activate()
				For nI := 1 To nQtd
					If aValores[nI][SETVALUE] // Por SetValue
						IIF(lRet, lRet := Self:oModelXMaster:SetValue( aValores[nI][CAMPO], aValores[nI][VALOR] ), )
					Else
						IIF(lRet, lRet := Self:oModelXMaster:LoadValue( aValores[nI][CAMPO], aValores[nI][VALOR] ), )
						//IIF(lRet, lRet := oModelXMaster:LdValueByPos( __APosfields[nI], aValores[nI][VALOR] ), )
					EndIf
				Next

				// VERIFICAR AS DEPENDENCIAS!!!!
/*
				For nI := 2 to nQtdMdls // Pulo o Master que sempre é o primeiro!
					oDetail := Self:oModelX:GetModel(Self:aModelsX[nI])
					If oDetail:ClassName() == "FWFORMFIELD "
						oDetail:IsOptional()
					EndIf
				Next
*/
				If lRet
					lRet := (Self:oModelX:VldData() .And. Self:oModelX:CommitData())
				EndIf

				If !lRet
					JurShowErro( Self:oModelX:GetErrormessage() )
				EndIf

			 	Self:oModelX:DeActivate()
				
			Else
				MsgAlert("Erro no model!"+" ("+Self:oModelX:GetID()+")") // "Erro no model!"
      EndIf

		Else

			RecLock(Self:cTabNew,.T.)
			For nI := 1 To nQtd
				(Self:cTabNew)->(FieldPut(FieldPos(aValores[nI][CAMPO]), aValores[nI][VALOR]))
			Next
			(Self:cTabNew)->(MsUnlock())                                                                           	

			lRet := .T.

		EndIf

	EndIf
	
	RestArea(aArea)

Return lRet

METHOD TimeINI() Class JurMigrador
Return (Self:nTimeIni := Seconds())

METHOD TimeFIM() Class JurMigrador
Local nTimeFim := 0
Local cTime := ""
Local nHora, nMinuto, nSegundo

	nTimeFim := Seconds() - Self:nTimeIni
	nSegundo := Mod(nTimeFim, 60)
	nMinuto  := nTimeFim/60
	nHora    := nMinuto/60

	cTime := STRZERO(int(nHora), 2)+":"+STRZERO(int(nMinuto), 2)+":"+STRZERO(int(nSegundo), 2)

Return cTime

METHOD ValidRelations() Class JurMigrador
Local aRelations := {}
Local nQtd       := 0
Local nI         := 0
Local lOk        := .T.

	If !Self:lRelations
		aRelations := JurRelaSX9(Self:cTabNew, .F., 2)
		If !Empty(aRelations)

			lOk  := .T.
			nQtd := Len(aRelations)
			For nI := 1 to nQtd
				If(lOk, lOk := J208Migred(aRelations[nI]), )
			Next

		EndIf
	EndIf

Return (Self:lRelations := lOk)

Static Function JNewAlias(oBDAccess, cQry)
Local lOk       := .T.
Local cAliasTMP := GetNextAlias()

	If !Empty(oBDAccess) .And. !Empty(cQry)

		oBDAccess:NewAlias( cQry, cAliasTMP )
		If oBDAccess:HasError()
	    MsgStop( "Erro na selecao dos dados - Erro: [" + AllTrim( oBDAccess:ErrorMessage() ) + "]" )
	    lOk := .F.
		EndIf

	EndIf

	If !lOk
		(cAliasTMP)->(DBCloseArea())
		cAliasTMP := Nil
	EndIf

Return cAliasTMP

Static Function GetCpo(cAliasOLD, cString)
Local cRet   := ""
Local xValor, nFirst, nSecond
Local cFirst, cSecond, cCampo

	nFirst  := AT("#", cString)
	If nFirst > 0
		cFirst  := SUBSTR(cString,         1, nFirst-1 )
		cSecond := SUBSTR(cString ,  nFirst+1          )
		nSecond := AT("#", cSecond)
		cCampo  := SUBSTR(cSecond,         1, nSecond-1)
		cSecond := SUBSTR(cSecond, nSecond+1           )

		If (cAliasOLD)->(FieldPos(AllTrim(cCampo))) > 0
			xValor := (cAliasOLD)->(FieldGet(FieldPos(AllTrim(cCampo))))
		Else
			MsgStop("O campo "+cCampo+" não existe!") // "O campo " e " não existe!"
		EndIf
	
		Do Case
			Case ValType(xValor) == "N"
				xValor := AllTrim(Str(xValor))
			Case ValType(xValor) == "D"
				xValor := Dtoc(xValor)
			OtherWise
				xValor := ""
		EndCase
	
		cRet := cFirst + "'"+xValor+"'"+ cSecond

		If AT("#", cRet) > 0
			cRet := GetCpo(cAliasOLD, cRet)
		EndIf

	Else
		cRet := cString
	EndIf
	
Return cRet

Static Function TratCpo(cCPO_NEW, xValue)
Local xRet
Local cTipoCpo := AVSX3(cCPO_NEW)[2]

Default xValue := CriaVar(cCPO_NEW, .F.)

	Do Case
		Case cTipoCpo == ValType(xValue)
			xRet := xValue

		Case cTipoCpo == "C"
			xRet := AvKey(xValue, cCPO_NEW)

		Case cTipoCpo == "N"
			xRet := Val(xValue)

		Case cTipoCpo == "D"
			xRet := StoD(xValue)
		
		Case cTipoCpo == "M"
			xRet := cValToChar(xValue)

	EndCase

Return xRet