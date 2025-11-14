#INCLUDE "PROTHEUS.CH"
#INCLUDE "JURA201A.CH"

#DEFINE PREFATURA	1
#DEFINE FATURA		2

//TIPO EXEC = 1 (EMISSÃO DE PRÉ)
//-------------------------------------------------------------------
/*/{Protheus.doc} JAFATTS(oParams)

Rotina para filtrar os Time-Sheets que atendam aos parâmetros na
emissão da pré-fatura

@author David G. Fernandes
@since 19/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA201AEmi(cXMLParam, cFileTMP, cTipoImp, nCodThread)
Local aRet := {.F., "JA201AEmi: Empty"}
Local cQuery     := ""
Local cQueryCont := ""
Local aArea      := GetArea()
Local cQryRes    := GetNextAlias()
Local cCodPre    := ""
Local cNVVCOD    := ""
Local cNW2COD    := ""
Local cNT0COD    := ""
Local cNT0CRELAT := ""
Local cNVECCLIEN := ""
Local cNVELCLIEN := ""
Local cNVENUMCAS := ""
Local cTEMTS     := ""
Local cTEMLT     := ""
Local cTEMDP     := ""
Local cTEMFX     := ""
Local cTEMFA     := ""
Local nCount     := 0
Local cCodFixo   := ""
Local lEmitiu    := .F.
Local oParams    := Nil
Local lAguarda   := .T.
Local nVezes     := 0
Local cEvent     := ""
Local aNVV       := {}
Local lFirstApag := .T.

Default cFileTMP	:= ""
Default cTipoImp	:= ""
Default nCodThread	:= 0

//BeginTran()

oParams := TJPREFATPARAM():New()
oParams:Deserialize(cXMLParam)

oParams:PtInternal("LockContratos")

aRet[1] := oParams:LockContratos()[1]

If aRet[1]

	oParams:PtInternal() // "Working"

	cFileTMP := AllTrim( cFileTMP )
	If Select(cFileTMP)==0
		DbUseArea(.T.,,cFileTMP,cFileTMP,.T.,.F.)
		If NetErr()
			ConOut("JA201AEmi: Problema ao abrir tabela temporaria")
		EndIf
	EndIf

	(cFileTMP)->(dbGoTo(nCodThread))
	RecLock(cFileTMP,.F.)
	(cFileTMP)->CONTRATOS := AToC(oParams:aContratos, ", ")
	(cFileTMP)->HH        := oParams:GetFltrHH()
	(cFileTMP)->HHO       := oParams:GetFltrHO()
	(cFileTMP)->DH        := oParams:GetFltrDH()
	(cFileTMP)->DHO       := oParams:GetFltrDO()
	(cFileTMP)->TH        := oParams:GetFltrTH()
	(cFileTMP)->THO       := oParams:GetFltrTO()
	(cFileTMP)->FA        := oParams:GetFltrFA()
	(cFileTMP)->(MsUnlock())

Else
	aRet := oParams:EventInsert(PREFATURA, STR0001 +" ("+AToC(oParams:aContratos, ", ")+")", 2) // "Algum contrato do filtro selecionado já esta sendo emitido por outro usuário!"
EndIf

__cUserID  := oParams:GetCodUser()

cQueryCont := oParams:GetQueryPre()

//Executa o filtro de TS sem valor de honorarios

cQuery := " SELECT A.NVV_COD,"
cQuery +=        " A.NW2_COD,"
cQuery +=        " A.NT0_COD,"
cQuery +=        " A.NT0_CRELAT,"
cQuery +=        " A.NVE_CCLIEN,"
cQuery +=        " A.NVE_LCLIEN,"
cQuery +=        " A.NVE_NUMCAS,"
cQuery +=        " MIN(A.TEMTS) TEMTS,"
cQuery +=        " MIN(A.TEMLT) TEMLT,"
cQuery +=        " MIN(A.TEMDP) TEMDP,"
cQuery +=        " MIN(A.TEMFX) TEMFX,"
cQuery +=        " MIN(A.TEMFA) TEMFA,"
cQuery +=        " A.SEPARA "+CRLF
cQuery +=  " FROM ( "+ cQueryCont + " ) A"
cQuery +=  " GROUP BY A.NVV_COD,"
cQuery +=           " A.NW2_COD,"
cQuery +=           " A.NT0_COD,"
cQuery +=           " A.NT0_CRELAT,"
cQuery +=           " A.NVE_CCLIEN,"
cQuery +=           " A.NVE_LCLIEN,"
cQuery +=           " A.NVE_NUMCAS,"
cQuery +=           " A.SEPARA "
cQuery += " ORDER BY A.NVV_COD,"
cQuery +=           " A.NW2_COD,"
cQuery +=           " A.SEPARA DESC,"
cQuery +=           " A.NT0_COD,"
cQuery +=           " A.NT0_CRELAT,"
cQuery +=           " A.NVE_CCLIEN,"
cQuery +=           " A.NVE_LCLIEN,"
cQuery +=           " A.NVE_NUMCAS"

oParams:PtInternal("Busca Contratos")

cQuery := ChangeQuery(cQuery, .F.)
dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )

oParams:PtInternal("Busca Contratos (Abriu)")

nCount := 0

If !(cQryRes)->(EOF())
	aRet := oParams:EventInsert(PREFATURA, STR0011+JurGetDados("RD0",1,xFilial("RD0")+JurUsuario(oParams:GetCodUser()),"RD0_NOME")) // "Iniciando emissão de préfatura do uruário: "
EndIf

While aRet[1] .AND. !(cQryRes)->(EOF())

	oParams:PtInternal("Contrato "+(cQryRes)->NT0_COD)

		lAguarda := .T.
		nVezes   := 0

		If (cQryRes)->TEMFA == "1"
			//Verifica as flags de transferencia para vincular os lançamentos na Fatura Adicional
			aNVV := JurGetDados("NVV", 1 , xFilial("NVV") + (cQryRes)->NVV_COD ,;
								{"NVV_TRATS" , "NVV_TRALT" , "NVV_TRADSP", "NVV_DSPCAS", "NVV_DTINIH", ; //5
								"NVV_DTFIMH", "NVV_DTINID", "NVV_DTFIMD", "NVV_DTINIT", "NVV_DTFIMT" } ) //10

					oParams:SetDIniH( aNVV[5] )
					oParams:SetDFinH( aNVV[6] )
					oParams:SetDIniD( aNVV[7] )
					oParams:SetDFinD( aNVV[8] )
					oParams:SetDIniT( aNVV[9] )
					oParams:SetDFinT( aNVV[10])
		EndIf

		While lAguarda .and. nVezes <= 2000

			//lAguarda := !LockByName("SIGAPFS_ERASING_JURA201A", .T., .T., /*lMayIUseDisk*/)
			lAguarda := J201AWaitDel("JA201AEmi: Erasing")
			If !lAguarda

				oParams:PtInternal("Erasing")
				aRet := JA201JApag( oParams, ;
				(cQryRes)->NVV_COD, ;
				(cQryRes)->NW2_COD, ;
				(cQryRes)->NT0_COD, ;
				(cQryRes)->NVE_CCLIEN, ;
				(cQryRes)->NVE_LCLIEN, ;
				(cQryRes)->NVE_NUMCAS,  ;
				Alltrim((cQryRes)->TEMTS),; //Tratamento para banco POSTGRES
				Alltrim((cQryRes)->TEMLT),;
				Alltrim((cQryRes)->TEMDP),;
				Alltrim((cQryRes)->TEMFX),;
				Alltrim((cQryRes)->TEMFA),;
				cCodPre,;
				STR0012 ) // #Cancelamento por emissão de pré-fatura
				oParams:PtInternal("Working")
				//UnLockByName("SIGAPFS_ERASING_JURA201A", .T., .T., /*lMayIUseDisk*/)
			Else
				If nVezes == 0 .And. lFirstApag
					oParams:EventInsert(PREFATURA, STR0002) // "Aguardando outras emissões de pré-faturas terminarem de substituir prés antigas."
					lFirstApag := .F.
				EndIf
				oParams:PtInternal("Waiting erase ("+Str(nVezes)+")")
				Sleep(10)
				nVezes++
			EndIf
		EndDo

		If nVezes == 2000
			aRet := {.F., "JA201AEmi: JA201JApag - "+STR0003+"."}
			oParams:EventInsert(PREFATURA, STR0003, 2) // "Tempo de espera por outras emissões de pré-faturas foi esgotado! Favor Gerar novamente"
		EndIF

	If aRet[1]
		If nCount == 0
			//Pega o primeiro numero de Pre Fatura

			BeginTran() // MUDANÇA NO CONTROLE DE TRANSAÇÕES

			cCodPre := JurGetNum("NX0", "NX0_COD")
		EndIf

		// Se não forem:
		//		Casos do mesmo Contrato
		//		ou
		//		Contratos da mesma Junção
		//		ou
		//		Casos da mesma Fatura Adicional
		If nCount > 0
			If 	aRet[1].AND. ;
				!(;
				(	Empty(cNVVCOD) .AND. Empty(cNW2COD)	.AND. ;
				(cNVVCOD		== (cQryRes)->NVV_COD   ) .AND. ;
				(cNW2COD		== (cQryRes)->NW2_COD   ) .AND. ;
				(cNT0COD		== (cQryRes)->NT0_COD   ) .AND. ;
				(cNT0CRELAT		== (cQryRes)->NT0_CRELAT) .AND. ;
				(cNVECCLIEN		== (cQryRes)->NVE_CCLIEN) .AND. ;
				(cNVELCLIEN		== (cQryRes)->NVE_LCLIEN) ;
				) ;
				.OR.;
				(	Empty(cNVVCOD) .AND. !Empty(cNW2COD)	.AND.;
				(cNW2COD		== (cQryRes)->NW2_COD ) ;
				) ;
				.OR.;
				(	;
				(cNT0COD		== (cQryRes)->NT0_COD   ) .AND. ;
				(	Empty(cNVVCOD) .OR.;
				( cNVVCOD = (cQryRes)->NVV_COD )  ;
				);
				);
				) .OR.;
				((cQryRes)->SEPARA == '1')

				If !Empty(cNW2COD)
					cNT0COD := ""
				EndIf
				// verifica se há categorias não cadastradas na Tab hon.
				//If cTEMTS == "1"

				//EndIf
				If aRet[1]
					oParams:PtInternal("Emitindo...")
					aRet    := JA201CEmi(oParams, cCodPre, cNVVCOD, cNW2COD, cNT0COD)
				EndIf

				RecLock(cFileTMP,.F.)
				iF Empty( (cFileTMP)->CPRE )
					(cFileTMP)->CPRE := cCodPre
				Else
					(cFileTMP)->CPRE := (cFileTMP)->CPRE + "," + cCodPre
				EndIf
				(cFileTMP)->(MsUnlock())

				// MUDANÇA NO CONTROLE DE TRANSAÇÕES
				IF !aRet[1]

					DisarmTransaction()
					While __lSX8  //Libera os registros usados na transação
						RollBackSX8()
					EndDo

					If !oParams:IsThread()
						//JurMsgErro(aRet[2])
					EndIF

				Else

					EndTran()

					While __lSX8
						ConfirmSX8()
					EndDo

				EndIf

				oParams:PtInternal() // "Working"
				lEmitiu := .T.

				 BeginTran() // MUDANÇA NO CONTROLE DE TRANSAÇÕES

				cCodPre := JurGetNum("NX0", "NX0_COD")

			EndIf
		EndIf

		If aRet[1]
			cNVVCOD		:= (cQryRes)->NVV_COD
			cNW2COD		:= (cQryRes)->NW2_COD
			cNT0COD		:= (cQryRes)->NT0_COD
			cNT0CRELAT	:= (cQryRes)->NT0_CRELAT
			cNVECCLIEN	:= (cQryRes)->NVE_CCLIEN
			cNVELCLIEN	:= (cQryRes)->NVE_LCLIEN
			cNVENUMCAS	:= (cQryRes)->NVE_NUMCAS
			cTEMTS		:= Alltrim((cQryRes)->TEMTS) //Tratamento para banco POSTGRES
			cTEMLT		:= Alltrim((cQryRes)->TEMLT)
			cTEMDP		:= Alltrim((cQryRes)->TEMDP)
			cTEMFX		:= Alltrim((cQryRes)->TEMFX)
			cTEMFA		:= Alltrim((cQryRes)->TEMFA)

			If cTEMFA == "1"
				//Verifica as flags de transferencia para vincular os lançamentos na Fatura Adicional
				aNVV := JurGetDados("NVV", 1 , xFilial("NVV") + cNVVCOD ,;
								{"NVV_TRATS", "NVV_TRALT", "NVV_TRADSP", "NVV_DSPCAS", "NVV_DTINIH", ; //5
								 "NVV_DTFIMH", "NVV_DTINID", "NVV_DTFIMD", "NVV_DTINIT", "NVV_DTFIMT" } ) //10

				cTEMTS		:= aNVV[1]
				cTEMLT		:= aNVV[2]
				IF aNVV[3] =="1" .OR. aNVV[4] == "1"
					cTEMDP		:= "1"
				Else
					cTEMDP		:= "2"
				EndIf

				oParams:SetDIniH( aNVV[5] )
				oParams:SetDFinH( aNVV[6] )
				oParams:SetDIniD( aNVV[7] )
				oParams:SetDFinD( aNVV[8] )
				oParams:SetDIniT( aNVV[9] )
				oParams:SetDFinT( aNVV[10])

			EndIf

			//Vincula lanctos do caso atual
			oParams:PtInternal("Vincula lanctos do caso atual")
			aRet 	:= JA201BVinc(oParams, cCodFixo, cCodPre, cNVVCOD, cNW2COD, cNT0COD, cNVECCLIEN, cNVELCLIEN, cNVENUMCAS, cTEMTS, cTEMLT, cTEMDP, cTEMFX, cTEMFA  )
			oParams:PtInternal() // "Working"
			lEmitiu	:= .F.
		EndIf

		(cQryRes)->(DbSkip())
		nCount := nCount + 1

		If aRet[1] .AND. (cQryRes)->(Eof()) .AND. !lEmitiu
			// verifica se há categorias não cadastradas na Tab hon.
			//If cTEMTS == "1"
				// Remove os vinculos dos lançamentos (todos os tipos) se não tiver categoria
			//EndIf
			oParams:PtInternal("Emitindo.")
			aRet 	:= JA201CEmi(oParams, cCodPre, cNVVCOD, cNW2COD, cNT0COD)


			RecLock(cFileTMP,.F.)
			iF Empty( (cFileTMP)->CPRE )
				(cFileTMP)->CPRE := cCodPre
			Else
				(cFileTMP)->CPRE := (cFileTMP)->CPRE + "," + cCodPre
			EndIf
			(cFileTMP)->(MsUnlock())

			// MUDANÇA NO CONTROLE DE TRANSAÇÕES
			IF !aRet[1]

				DisarmTransaction()
				While __lSX8  //Libera os registros usados na transação
					RollBackSX8()
				EndDo

				If !oParams:IsThread()
					//JurMsgErro(aRet[2])
				EndIF

			Else

				EndTran()

				While __lSX8
					ConfirmSX8()
				EndDo

			EndIf

			oParams:PtInternal() // "Working"
			lEmitiu	:= .T.
			//nCount 	:= nCount + 1

		EndIf
	Else
		nCount := -1 // tratamento para não exibir mensagem de "sem dados para emissão" erronemente
	EndIf

	If aRet[1]
		cEvent += J201AGetInfo(cCodPre, nCount)
	EndIf

EndDo
(cQryRes)->(DbCloseArea())

cFileTMP := AllTrim( cFileTMP )
If Select(cFileTMP)==0
	DbUseArea(.T.,,cFileTMP,cFileTMP,.T.,.F.)
	If NetErr()
		ConOut("JA201AEmi: Problema ao abrir tabela temporaria")
	EndIf
EndIf

// Grava o registro desta pré
(cFileTMP)->(dbGoTo(nCodThread))
If aRet[1]

	RecLock(cFileTMP,.F.)
	(cFileTMP)->STATUS := "1" // Concluído
	(cFileTMP)->(MsUnlock())
	oParams:EventInsert(PREFATURA, cEvent + STR0007) // "Fim do processamento."
Else
	RecLock(cFileTMP,.F.)
	(cFileTMP)->(dbDelete())
	(cFileTMP)->(MsUnlock())
	If nCount == 0
		oParams:EventInsert(PREFATURA, STR0008, 2) // "Não foram encontrados dados para emissão da Pré-Fatura."
	Else
		oParams:EventInsert(PREFATURA, cEvent + STR0009+cCodPre+" - "+STR0010+": " + aRet[2], 3) // "Processamento da pré-fatura:" e "Erro"
	EndIf
EndIF

MsUnlockAll()

oParams:Destroy()

RestArea(aArea)

Return (aRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} J201AWaitDel()

Rotina para verificar se a rotina de apagar pre-fatura esta sendo executada
por algum usuário.

@author Felipe Bonvicini Conti
@since 20/12/12
@version 1.0
/*/
//-------------------------------------------------------------------
Function J201AWaitDel(cObs)
Local lRet  := .F.
Local aInfo := GetUserInfoArray()

aEVal( aInfo, { |x| IIf( Upper(x[11]) $ Upper(cObs), lRet := .T., ) } )

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J201AGetInfo(oParams)

Rotina para gerar as informações para o EventViewer.

@author Felipe Bonvicini Conti
@since 20/12/12
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J201AGetInfo(cCodPre, nCount)
Local cRet := ""
Local aInfos := {}

	If !Empty(cCodPre)

		cRet += STR0005+" "+AllTrim(Str(nCount)) + " - " // "Etapa"
		aInfos := JurGetDados("NX0",1 , xFilial("NX0")+cCodPre, {"NX0_CJCONT", "NX0_CCONTR", "NX0_CGRUPO", "NX0_CCLIEN", "NX0_CLOJA"})
		If !Empty(aInfos)
			If !Empty(aInfos[1]) // Se tem Junção
				cRet += AllTrim(RetTitle("NX0_CJCONT")) + ": " + aInfos[1] + " - " // "Junção: "
			Else
				cRet += AllTrim(RetTitle("NX0_CCONTR")) + ": " + aInfos[2] + " - " // "Contrato: "
			EndIf
			cRet += AllTrim(RetTitle("NX0_CGRUPO")) + ": " + aInfos[3] + " - " // "Grupo: "
			cRet += AllTrim(RetTitle("NX0_CCLIEN")) + ": " + aInfos[4] + " - " // "Cliente: "
			cRet += AllTrim(RetTitle("NX0_CLOJA")) + ": " + aInfos[5] + " - " // "Loja: "
		EndIf

		cRet += STR0004 + cCodPre + CRLF // "Pré-fatura: "

	EndIf

Return cRet