#INCLUDE "PROTHEUS.CH"
#INCLUDE "JURA201A.CH"

#DEFINE PREFATURA	1
#DEFINE FATURA		2

//TIPO EXEC = 1 (EMISSÃO DE PRÉ)
//-------------------------------------------------------------------
/*/{Protheus.doc} JAFATTS(oParams)

Rotina para filtrar os Time-Sheets que atendam aos parâmetros na
emissão da pré-fatura.

@author David G. Fernandes
@since 19/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA201AEmi(aParams, lAutomato)
Local aRet       := {.T., ""}
Local cQuery     := ""
Local cQueryCont := ""
Local aArea      := GetArea()
Local cQryRes    := ""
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
Local cXMLParam  := ""
Local cPresFat   := ""
Local oFilaExe   := Nil
Local nI         := 1
Local lLimExc    := SuperGetMv( "MV_JLIMEXC", .F. , "2" ) == "1" //Indica se emite pré-fatura para Contratos com o limite geral excedido? (1-Sim; 2-Não)
//Local cContrLim  := ""
Local lTemLT     := .F.
Local lTemFX     := .F.
Local lTemFA     := .F.
Local lTemDP     := .F.
Local nQryRes    := 0
Local nQryCount  := 0
Local lOkEmite   := .F.
Local lPodeEmit  := .F.
Local aSaldo     := {}


Default aParams    := {}
Default lAutomato  := .F.

If Len(aParams) >= 2 .And. aParams[2] > 0
	cXMLParam   := aParams[1][4][2]
	cRecno      := aParams[2]
Else
	aRet := {.F., "JA201AEmi: Empty Parameter"}
EndIf
oParams := TJPREFATPARAM():New()
oParams:Deserialize(Decode64(cXMLParam))
oParams:PtInternal("LockContratos")
aRet[1] := oParams:LockContratos()[1]
If aRet[1]
	oParams:PtInternal() // "Working"
Else
	aRet := oParams:EventInsert(PREFATURA, STR0001 +" ("+AToC(oParams:aContratos, ", ")+")", 2) // "Algum contrato do filtro selecionado já esta sendo emitido por outro usuário!"
EndIf

If aRet[1]
	__cUserID  := oParams:GetCodUser()
	oFilaExe   := JurFilaExe():New("JURA201", "2") // 2 = Impressão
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
	cQuery +=           " A.NT0_COD,"
	cQuery +=           " A.SEPARA DESC,"
	cQuery +=           " A.NT0_CRELAT,"
	cQuery +=           " A.NVE_CCLIEN,"
	cQuery +=           " A.NVE_LCLIEN,"
	cQuery +=           " A.NVE_NUMCAS"

	oParams:PtInternal("Busca Contratos")

	cQuery  := ChangeQuery(cQuery, .F.)
	cQryRes := GetNextAlias()
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )

	oParams:PtInternal("Busca Contratos (Abriu)")

	nCount := 0

	If !(cQryRes)->(EOF())
		(cQryRes)->(DbEVal( { || nQryCount++ } ))
		(cQryRes)->(Dbgotop())
		aRet := oParams:EventInsert(PREFATURA, STR0011+JurGetDados("RD0",1,xFilial("RD0")+JurUsuario(oParams:GetCodUser()),"RD0_NOME")) // "Iniciando emissão de préfatura do uruário: " 
	EndIf
EndIf


BEGIN TRANSACTION

While aRet[1] .AND. !(cQryRes)->(EOF())
	
	oParams:PtInternal("Contrato "+(cQryRes)->NT0_COD)
	
		lAguarda := .T.
		nVezes   := 0 
		
		// Bloco para impedir a emissão de pré-faturas para contratos com Limite Geral excedido, conforme parâmetro MV_JLIMEXC */
		If !lLimExc
			nQryRes := nQryRes + 1
			aLimite := JurGetDados("NT0", 1, xFilial("NT0") + (cQryRes)->NT0_COD, {"NT0_CMOELI", "NT0_VLRLI", "NT0_CFXCVL", "NT0_CTBCVL", "NT0_CFACVL"})
			If !Empty(aLimite[1]) .And. !Empty(aLimite[2])
				nSaldo := J201ASaldo((cQryRes)->NT0_COD, @aSaldo) //retorna o Valor Disponível do contrato
				If nSaldo <= 0

					lTemDP := (cQryRes)->TEMDP == "1" //Tem Despesas
					lTemFX := (cQryRes)->TEMFX == "1" .And. aLimite[3] == "2" //Tem Fixo e não faz parte do limite do contrato excedido
					lTemLT := (cQryRes)->TEMLT == "1" .And. aLimite[4] == "2" //Tem Tabelado e não faz parte do limite do contratoexcedido
					lTemFA := (cQryRes)->TEMFA == "1" .And. aLimite[5] == "2" //Tem Fatura Adicional e não faz parte do limite do contrato excedido

					lPodeEmit := (nQryRes == nQryCount .And. lOkEmite) //Controle para permitir o EOF() da query e liberar a emissão caso tenha algo para emitir

					If !(lTemDP .Or. lTemLT .Or. lTemFX .Or. lTemFA) .And. !lPodeEmit
						(cQryRes)->(DbSkip())
						Loop
					Else
						lOkEmite := .T. //Tem algo que a regra de Limite Geral excedido permite emitir
					EndIf

				EndIf
			EndIf
		EndIf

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
				cCodPre := JurGetNum("NX0", "NX0_COD") //Pega o primeiro numero de Pre Fatura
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
						(cNVVCOD == (cQryRes)->NVV_COD ) ;
				);
				);
				) .OR.;
				((cQryRes)->SEPARA == '1')

				If !Empty(cNW2COD)
					cNT0COD := ""
				EndIf

				If aRet[1]
					oParams:PtInternal("Emitindo...")
					aRet    := JA201CEmi(oParams, cCodPre, cNVVCOD, cNW2COD, cNT0COD)
				EndIf

				iF Empty( cPresFat )
					cPresFat := cCodPre
				Else
					cPresFat := cPresFat + "," + cCodPre
				EndIf
			
				// MUDANÇA NO CONTROLE DE TRANSAÇÕES
				IF !aRet[1]
					
					DisarmTransaction()
					While __lSX8  //Libera os registros usados na transação
						RollBackSX8()
					EndDo
					
				Else
					
					While __lSX8
						ConfirmSX8()
					EndDo
					
				EndIf

				oParams:PtInternal() // "Working"
				lEmitiu := .T. 
				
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
				aRet    := JA201BVinc(oParams, cCodFixo, cCodPre, cNVVCOD, cNW2COD, cNT0COD, cNVECCLIEN, cNVELCLIEN, cNVENUMCAS, cTEMTS, cTEMLT, cTEMDP, cTEMFX, cTEMFA ) //, cContrLim)
			oParams:PtInternal() // "Working"
			lEmitiu	:= .F.
		EndIf
		
		(cQryRes)->(DbSkip())
		nCount := nCount + 1
		
		If aRet[1] .AND. (cQryRes)->(Eof()) .AND. !lEmitiu

			oParams:PtInternal("Emitindo.")
			aRet 	:= JA201CEmi(oParams, cCodPre, cNVVCOD, cNW2COD, cNT0COD)

			iF Empty( cPresFat )
				cPresFat := cCodPre
			Else
				cPresFat := cPresFat + "," + cCodPre
			EndIf

			// MUDANÇA NO CONTROLE DE TRANSAÇÕES
			IF !aRet[1]
				
				DisarmTransaction()
				While __lSX8  //Libera os registros usados na transação
					RollBackSX8()
				EndDo
				
			Else
				
				While __lSX8
					ConfirmSX8()
				EndDo
				
			EndIf
			
			oParams:PtInternal() // "Working"
			lEmitiu	:= .T.
			
		EndIf
	Else
		nCount := -1 // tratamento para não exibir mensagem de "sem dados para emissão" erronemente	
	EndIf	
	
	If aRet[1]
		cEvent += J201AGetInfo(cCodPre, nCount)
	EndIf
	
EndDo

END TRANSACTION

If (!Empty(cQryRes))
	(cQryRes)->(DbCloseArea())
EndIf

If aRet[1] .And. !(Empty(cPresFat) .Or. Empty(cCodPre))

	oFilaExe:AddParams("Lista de Pre Fatura", cPresFat)
	nI := 1
	//aParams[1][nI][1] - Nome do Campo
	//aParams[1][nI][2] - Valor do Campo
	//aParams[1][nI][3] - Visivel
	For nI := 1 To Len(aParams[1])
		If( aParams[1][nI][1] !=  "oParams" )
			oFilaExe:AddParams(aParams[1][nI][1], aParams[1][nI][2], aParams[1][nI][3])
		EndIf
	Next nI

	oFilaExe:SetConcl(cRecno)
	
	oFilaExe:Insert() //Salvar registro para imprssão
	oParams:EventInsert(PREFATURA, cEvent + STR0007) // "Fim do processamento."
Else
	OH1->(dbGoTo(cRecno))
	RecLock("OH1",.F.)
	OH1->(dbDelete())
	OH1->(MsUnlock())
	If nCount == 0
		//Tratamento para as situações onde é emitido apenas um contrato cujo limite está excedido e o parâmetro não permite emitir pré
		If aRet[1] .And. (Empty(cPresFat) .Or. Empty(cCodPre))
			aRet[1] := .F.
			aRet[2] := "JA201AEmi: Empty"
		EndIf
		oParams:EventInsert(PREFATURA, STR0008, 2) // "Não foram encontrados dados para emissão da Pré-Fatura."
	Else
		oParams:EventInsert(PREFATURA, cEvent + STR0009+cCodPre+" - "+STR0010+": " + aRet[2], 3) // "Processamento da pré-fatura:" e "Erro" 
	EndIf
EndIF

MsUnlockAll()

Iif(oParams:IsThread() .And. lAutomato ,IPCGo("JTESTCASE"),) //Avisa que a emissão foi concluida para continuar os casos de testes.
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


//-------------------------------------------------------------------
/*/{Protheus.doc} J201ASaldo()
Rotina para pesquizar e memorizar o saldo do contrato

@Param cContr  Codigo do contrato
@Param aSaldo  Array pesquizas já realizadas, passado por referencia

@author Luciano Pereira dos Santos
@since 07/06/17
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J201ASaldo(cContr, aSaldo)
Local nRet       := 0
Local nPos       := 0

Default cContr   := ""
Default aSaldo   := {}

If Len(aSaldo) > 0 .And. (nPos := aScan(aSaldo, {|aX| aX[1] == cContr})) > 0
	nRet := aSaldo[nPos][2]
Else
	nRet := J201GSldLm(cContr, '2')
	aAdd(aSaldo, {cContr, nRet})
EndIf

Return nRet


