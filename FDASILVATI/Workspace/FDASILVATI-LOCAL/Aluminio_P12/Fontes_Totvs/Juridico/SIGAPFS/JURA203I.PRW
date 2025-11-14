#include "protheus.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA203I
Rotina para calcular o numero da fatura na geracao
e geral

@Params		cTpNum		Char	Tipo de fatura:
FT - Fatura
MF - Minuta de Fatura
MP - Minuta de Pre-Fatura
MS - Minuta de Sócio

cCodEscr	Char	Cod do Escritorio
cCodMoeda	Char	Cod da Moeda da Fatura
lHonor		Bool	Possui honorarios?
lDesp		Bool	Possui despesas?
dDtEmiss	Date	Data de emissão da Fatura

@Return		aNumFat	aNumFat[1]: .T. ou .F. para o numero da fatura; 
					aNumFat[2]:	função JURA203I ou chave do tipo de numeração em caso de falha 		   

@author Daniel Magalhaes
@since 29/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA203I( cTpNum, cCodEscr, cCodMoeda, lHonor, lDesp, cMsgProc, dDtEmiss )
//Parametros
Local lMV_JDFTINT := GetMv( "MV_JDFTINT", Nil, .F.                ) // Diferenciar Numeração de Faturas Internacionais? - Padrão .F.
Local lMV_JDFTHON := GetMv( "MV_JDFTHON", Nil, .F.                ) // Diferenciar Numeração de Faturas de Honorários? - Padrão .F.
Local lMV_JDFTDES := GetMv( "MV_JDFTDES", Nil, .F.                ) // Diferenciar Numeração de Faturas de Despesas? - Padrão .F.
Local cMV_JMOENAC := GetMv( "MV_JMOENAC", Nil, "01"               ) // Moeda Nacional
Local cMV_JNFTINT := GetMv( "MV_JNFTINT", Nil, CriaVar("NXA_COD") ) // Numeração Diferenciada para Faturas Internacionais
Local cMV_JNFTHON := GetMv( "MV_JNFTHON", Nil, CriaVar("NXA_COD") ) // Numeração Diferenciada para Faturas de Honorários
Local cMV_JNTDES  := GetMv( "MV_JNTDES" , Nil, CriaVar("NXA_COD") ) // Numeração Diferenciada para Faturas de Despesas

Local cMsgLog   := ""

Local lFatIntl  := (cCodMoeda <> cMV_JMOENAC)
Local nTamCod   := TamSX3("NXA_COD")[1]
Local cNumFat   := StrZero(0,nTamCod)

Local lRegraInt := .F. //Usa Regra de Fat Internacional
Local lRegraHon := .F. //Usa Regra de Fat Honorarios
Local lRegraDsp := .F. //Usa Regra de Fat Despesas

Local lGetNext 	:= .T.
Local cCondNext := ""
Local cFlagSXE  := ""
Local aNumFat	:= {.F., "JURA203I" }
Local cChave	:= ""

Local lCode     := .F.

Local cMaxEx 	:= StrZero(0,nTamCod) //Número máximo das exceções.
Local cMinFt 	:= StrZero(0,nTamCod) //Número inicial da fatura 
Local nProgresso := 0 //Número para tratar a barra de progresso (step)

//Privates utilizadas na rotina J203CriaSXE para inicializacao do controle de numeracao
Private cCodMin := ""
Private cCodMax := ""


cMsgLog := CRLF
cMsgLog += "Initializing Function JURA203I" + Chr(13)
cMsgLog += "==============================" + CRLF

cMsgLog += "Input Parameters" + Chr(13)
cMsgLog += "----------------" + Chr(13)

cMsgLog += "cTpNum    := " + cTpNum              + Chr(13)
cMsgLog += "cCodEscr  := " + cCodEscr            + Chr(13)
cMsgLog += "cCodMoeda := " + cCodMoeda           + Chr(13)
cMsgLog += "lHonor    := " + IIf(lHonor,"T","F") + Chr(13)
cMsgLog += "lDesp     := " + IIf(lDesp ,"T","F") + CRLF

cMsgLog += "Used System Parameters" + Chr(13)
cMsgLog += "----------------------" + Chr(13)

cMsgLog += "MV_JDFTINT := " + IIf(lMV_JDFTINT,"T","F") + Chr(13)
cMsgLog += "MV_JDFTHON := " + IIf(lMV_JDFTHON,"T","F") + Chr(13)
cMsgLog += "MV_JDFTDES := " + IIf(lMV_JDFTDES,"T","F") + Chr(13)
cMsgLog += "MV_JMOENAC := " + cMV_JMOENAC              + Chr(13)
cMsgLog += "MV_JNFTINT := " + cMV_JNFTINT              + Chr(13)
cMsgLog += "MV_JNFTHON := " + cMV_JNFTHON              + Chr(13)
cMsgLog += "MV_JNTDES  := " + cMV_JNTDES               + Chr(13)

ConOut(cMsgLog)

ProcRegua( 0 )
IncProc()
IncProc()
IncProc()
IncProc()
IncProc()

While !(lCode := MayIUseCode("JURA203I")) 
	Sleep(1000)
EndDo

cCodMin := ""
cCodMax := ""

If cTpNum == "FT"

	lRegraInt := (lMV_JDFTINT .And. !Empty(cMV_JNFTINT) .And. lFatIntl)
	lRegraHon := (lMV_JDFTHON .And. !Empty(cMV_JNFTHON) .And. lHonor  )
	lRegraDsp := (lMV_JDFTDES .And. !Empty(cMV_JNTDES ) .And. lDesp   )

	//Aplica regra de Fat Internacional com Honorarios e Despesas
	If      lRegraInt .And.  lRegraHon .And.  lRegraDsp

	   //	Conout("JURA203I: Condicao 1 - INT+HON+DES")

		cCodMin   := StrZero(Val(cMV_JNFTHON)+Val(cMV_JNFTINT),nTamCod)
		cCodMax   := ""

		cFlagSXE  := "JURNFTINTHONDES"
		cCondNext := "!(Val(cNumFat) >= Val(cCodMin)) .Or. J203TemNXA(cCodEscr, cNumFat, cTpNum, dDtEmiss) .Or. J203TEMNSE(cCodEscr, cNumFat)"
		
	ElseIf  lRegraInt .And.  lRegraHon .And. !lRegraDsp

	 //	Conout("JURA203I: Condicao 2 - INT+HON")

		cCodMin   := StrZero(Val(cMV_JNFTHON)+Val(cMV_JNFTINT),nTamCod)
		cCodMax   := ""

		cFlagSXE  := "JURNFTINTHON"
		cCondNext := "!(Val(cNumFat) >= Val(cCodMin)) .Or. J203TemNXA(cCodEscr, cNumFat, cTpNum, dDtEmiss) .Or. J203TEMNSE(cCodEscr, cNumFat)"

	ElseIf  lRegraInt .And. !lRegraHon .And.  lRegraDsp

	 //	Conout("JURA203I: Condicao 3 - INT+DES")
		
		cCodMin   := cMV_JNFTINT
		cCodMax   := IIf(cMV_JNFTHON > cMV_JNFTINT, cMV_JNFTHON, Replicate("9",nTamCod) )

		cFlagSXE  := "JURNFTINTDES"
		cCondNext := "!( Val(cNumFat) >= Val(cCodMin) .And. Val(cNumFat) < Val(cCodMax) ) .Or. J203TemNXA(cCodEscr, cNumFat, cTpNum, dDtEmiss) .Or. J203TEMNSE(cCodEscr, cNumFat)"
		
	ElseIf !lRegraInt .And.  lRegraHon .And.  lRegraDsp

	 //	Conout("JURA203I: Condicao 4 - HON+DES")
		
		cCodMin   := cMV_JNFTHON
		cCodMax   := IIf(cMV_JNTDES > cMV_JNFTHON, cMV_JNTDES, Replicate("9",nTamCod) )

		cFlagSXE  := "JURNFTHONDES"
		cCondNext := "!( Val(cNumFat) >= Val(cCodMin) .And. Val(cNumFat) < Val(cCodMax) ) .Or. J203TemNXA(cCodEscr, cNumFat, cTpNum, dDtEmiss) .Or. J203TEMNSE(cCodEscr, cNumFat)"
		
	ElseIf  lRegraInt .And. !lRegraHon .And. !lRegraDsp

	 //	Conout("JURA203I: Condicao 5 - INT")
		
		cCodMin   := cMV_JNFTINT
		cCodMax   := ""

		cFlagSXE  := "JURNFTINT"
		cCondNext := "!(Val(cNumFat) >= Val(cCodMin)) .Or. J203TemNXA(cCodEscr, cNumFat, cTpNum, dDtEmiss) .Or. J203TEMNSE(cCodEscr, cNumFat)"
		
	ElseIf !lRegraInt .And. !lRegraHon .And.  lRegraDsp

	 //	Conout("JURA203I: Condicao 6 - DES")

		cCodMin   := cMV_JNTDES
		cCodMax   := ""

		cFlagSXE  := "JURNFTDES"
		cCondNext := "!(Val(cNumFat) >= Val(cCodMin)) .Or. J203TemNXA(cCodEscr, cNumFat, cTpNum, dDtEmiss) .Or. J203TEMNSE(cCodEscr, cNumFat)"
		
	ElseIf !lRegraInt .And.  lRegraHon .And. !lRegraDsp

	 //	Conout("JURA203I: Condicao 7 - HON")
		
		cCodMin   := cMV_JNFTHON
		cCodMax   := ""

		cFlagSXE  := "JURNFTHON"
		cCondNext := "!(Val(cNumFat) >= Val(cCodMin)) .Or. J203TemNXA(cCodEscr, cNumFat, cTpNum, dDtEmiss) .Or. J203TEMNSE(cCodEscr, cNumFat)"
		
	ElseIf !lRegraInt .And. !lRegraHon .And. !lRegraDsp

	 //	Conout("JURA203I: Condicao 8 - Sem Regra especifica de numeracao")
		
		cCodMin   := ""
		cCodMax   := ""

		cFlagSXE  := "JURNFT"
		cCondNext := "J203TemNXA(cCodEscr, cNumFat, cTpNum, dDtEmiss) .Or. J203TEMNSE(cCodEscr, cNumFat)"

	Else

	 //	Conout("JURA203I: Condicao 9 - Regra nao prevista - " + IIf(lRegraInt,"INT","") + " " + IIf(lRegraHon,"HON","") + " " + IIf(lRegraDsp,"DES",""))
		
		cCodMin   := ""
		cCodMax   := ""

		cFlagSXE  := "JURNFT" + IIf(lRegraInt,"INT","") + IIf(lRegraHon,"HON","") + IIf(lRegraDsp,"DES","")
		cCondNext := "J203TemNXA(cCodEscr, cNumFat, cTpNum, dDtEmiss) .Or. J203TEMNSE(cCodEscr, cNumFat)"

	EndIf
	
	cMaxEx := J203MAXNSE(cCodEscr)
	
	If Empty(cCodMin)
		cMinFt := "0"
	Else
		cMinFt := cCodMin
	Endif
	
	While lGetNext
	
		cMsgLog := "JURA203I: Condicoes para geracao da numeracao" + Chr(13)
		cMsgLog += "cCodMin   := " + cCodMin   + Chr(13)
		cMsgLog += "cCodMax   := " + cCodMax   + Chr(13)
		cMsgLog += "cFlagSXE  := " + cFlagSXE  + Chr(13)
		cMsgLog += "cCondNext := " + cCondNext + Chr(13)
		
	  //ConOut(cMsgLog)
		//Ajustado para GetSXEnum, pois a função JurGetNum, não valida as regras de numeração da fatura (o sistema grava numero diferente do gerado pelo SX)
		While (val(cNumFat  := GetSXEnum("NXA","NXA_COD",xFilial("NXA") + cCodEscr + cFlagSXE)) < val(cMaxEx) .Or. val(cNumFat)<val(cMinFt)) 
			if (nProgresso == 0)
				nProgresso := IIF(val(cMaxEx)>val(cMinFt),val(cMaxEx),val(cMinFt)) - val(cNumFat) 
				ProcRegua( nProgresso )	
			Endif
			IncProc(cMsgProc + CRLF + AllTrim(str(val(cNumFat))) + "/" + AllTrim(str(IIF(val(cMaxEx)>val(cMinFt),val(cMaxEx),val(cMinFt)))) )
		End
		
		lGetNext := Eval(&("{||"+cCondNext+"}"))

		If lGetNext
			ConfirmSX8()
		EndIf
	End
	
	// ConOut("JURA203I: Numeracao gerada: " + cNumFat + CRLF)
	
	//Validação para erro no controle de numeração
	If (substr(cNumFat,1,2) $ "MF|MP|MS")
		aNumFat := {.F., "JURA203I - "+cFlagSXE+" - "+cNumFat}
	Else
		aNumFat := {.T., cNumFat}
	EndIf
	
ElseIf (cTpNum $ "MF|MP|MS")
	
	While lGetNext
		//Ajustado para GetSXEnum, pois a função JurGetNum, não valida as regras de numeração da fatura (o sistema grava numero diferente do gerado SX)
		cNumFat := GetSXEnum("NXA","NXA_COD",xFilial("NXA") + cCodEscr + "JURN"+cTpNum)
		

	    //	Conout("JURA203I: Condicao 13 - Numeracao de Minuta de (Pre) Fatura")
		// Adiciona o prefixo de minuta, caso a numeração seja reinciada 
		If !(substr(cNumFat,1,2) $ cTpNum)
			cNumFat := cTpNum + StrZero(val(cNumFat), nTamCod-Len(cTpNum) )	   
		EndIf                   
		
		lGetNext := J203TemNXA(cCodEscr, cNumFat, cTpNum, dDtEmiss) 

		If lGetNext
			ConfirmSX8()
		EndIf
	EndDo
    
	aNumFat := {.T., cNumFat}	

EndIf

Leave1Code("JURA203I")

Return aNumFat

//-------------------------------------------------------------------
/*/{Protheus.doc} J203TEMNSE
Função para verificar se o cod. a ser utilizado é uma excessão.

@author Felipe Bonvicini Conti
@since 12/08/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203TEMNSE(cCodEscr, cNumFat)
Local lRet      := .F.
Local aArea     := GetArea()
Local cQuery    := ""
Local cAliasQry := GetNextAlias()

Default cNumFat := ""

If (substr(cNumFat,1,2) $ "MF|MP|MS")
	cNumFat := substr(cNumFat,3,len(cNumFat)-2)
EndIf

cQuery += " Select Count(NSE.NSE_FILIAL) QTD"
cQuery += CRLF + " from " + RetSqlName("NSE") + " NSE (nolock)"
cQuery += CRLF + " where NSE.NSE_FILIAL = '" + xFilial("NSE") + "'"
cQuery += CRLF + " and NSE.NSE_CESC = '" + cCodEscr + "'"
cQuery += CRLF + " and '"+cNumFat+"' between NSE.NSE_NUMINI and NSE.NSE_NUMFIN"
cQuery += CRLF + " and NSE.D_E_L_E_T_ = ' '"

cQuery := ChangeQuery(cQuery, .F.)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)

If !(cAliasQry)->(Eof())
	lRet := (cAliasQry)->QTD > 0
EndIf
(cAliasQry)->( dbCloseArea() )

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J203TemNXA
Funcao para verificar se o cod da NXA já esta sendo utilizado.

@author Felipe Bonvicini Conti
@since 12/08/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203TemNXA(cCodEscr, cNumFat, cTpNum, dDtEmiss)
Local lRet		:= .F.
Local cPrefixo	:= PadR( SuperGetMV( 'MV_JPREFAT',, 'PFS' ), TamSX3( 'E1_PREFIXO' )[1] )
Local aArea 	:= GetArea()
Local cQuery	:= ""
Local cAliasQry	:= GetNextAlias()

NXA->(dbSetOrder(1))
lRet := NXA->(dbSeek(xFilial('NXA') + cCodEscr + cNumFat))
If !lRet
	SE1->(dbSetOrder(1))
	lRet := SE1->(dbSeek(xFilial('SE1') + cPrefixo + cNumFat))
EndIf

If !lRet //CH THXFM4 - Proteção contra aproveitamento de lacunas
	cQuery := " Select '1' EXISTE " + CRLF
	cQuery += " From " + RetSqlName("NXA") + " NXA " + CRLF
	cQuery += " Where NXA.NXA_FILIAL  = '" + xFilial('NXA') + "'" + CRLF
	cQuery += " and NXA.NXA_CESCR = '" + cCodEscr + "'" + CRLF
	cQuery += " and NXA.NXA_TIPO  = '" + PadR( cTpNum , TamSX3("NXA_TIPO")[1] ) + "' " + CRLF 
	cQuery += " and NXA.NXA_DTEMI < '" + DtoC(dDtEmiss) + "'" + CRLF
	cQuery += " and NXA.NXA_COD  > '" + cNumFat + "'" + CRLF
	cQuery += " group by NXA_TIPO "  + CRLF

	cQuery := ChangeQuery(cQuery, .F.)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)

	If !(cAliasQry)->(Eof())
		lRet := .T.
	EndIf

	(cAliasQry)->( dbCloseArea() )
EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J203CriaSXE
Funcao para calculo da numeracao das faturas quando o SXE estiver
zerado

@Return cNextNum Proximo Numero de Fatura

@Param PARAMIXB do ponto de entrada u_CriaSXE()

@author Daniel Magalhaes
@since 01/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203CriaSXE(ParamIXB)
Local cAlias   := ""
Local cCampo   := ""
Local cChave   := ""

Local cNextNum := Nil

Local cLLimit  := ""
Local cULimit  := ""

Local cQuery   := ""
Local cQryFil  := ""
Local cQryEsc  := ""

Local cAliasQr := GetNextAlias()

Default ParamIXB := {}

If Len(ParamIXB) == 0
	Return nil
EndIf

cAlias := ParamIXB[1]
cCampo := ParamIXB[2]
cChave := ParamIXB[3]
//nOrdem := ParamIXB[4]

SetPrvt("cCodMin")
SetPrvt("cCodMax")

If cAlias == "NXA" .And. cCampo == "NXA_COD"

	cQryFil := Left(cChave,2)
	cQryEsc := SubStr(cChave,3,TamSX3("NXA_CESCR")[1])

	If "JURNFT" $ cChave //Faturas
	
		//Variaveis Private da JURA203I
		If ValType(cCodMin) == "C"
			cLLimit := cCodMin
		EndIf
		
		If ValType(cCodMax) == "C"
			cULimit := cCodMax
		EndIf
		
		cQuery := " select" + CRLF
		cQuery += "     max(NXA_COD) as MAX_COD" + CRLF
		cQuery += " from" + CRLF
		cQuery += "     " + RetSqlName("NXA") + " NXA (nolock)" + CRLF
		cQuery += " where" + CRLF
		cQuery += "     NXA.NXA_FILIAL     = '" + cQryFil + "'" + CRLF
		cQuery += "     and NXA.NXA_CESCR  = '" + cQryEsc + "'" + CRLF
		cQuery += "     and substring(NXA.NXA_COD,1,2) not in ('MF','MP','MS' )" + CRLF
		If !Empty(cLLimit) .And. !Empty(cULimit)
			cQuery += "     and NXA.NXA_COD between '" + cLLimit + "' and '" + cULimit + "'" + CRLF
		ElseIf !Empty(cLLimit)
			cQuery += "     and NXA.NXA_COD >= '" + cLLimit + "'" + CRLF
		EndIf
		cQuery += "     and NXA.D_E_L_E_T_ = ' '" + CRLF
		
		cQuery := ChangeQuery( cQuery )
		
		dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasQr, .T., .T. )
		
		If !Empty((cAliasQr)->MAX_COD)
			cNextNum := Soma1((cAliasQr)->MAX_COD)
		Else
			If !Empty(cLLimit)
				cNextNum := cLLimit
			Else
				cNextNum := StrZero(1,TamSX3("NXA_COD")[1])
			EndIf
		EndIf
		
		(cAliasQr)->(DbCloseArea())
	
	
	ElseIf "JURNMF" $ cChave //Minuta Fatura

		cQuery := " select" + CRLF
		cQuery += "     max(NXA_COD) as MAX_COD" + CRLF
		cQuery += " from" + CRLF
		cQuery += "     " + RetSqlName("NXA") + " NXA (nolock)" + CRLF
		cQuery += " where" + CRLF
		cQuery += "     NXA.NXA_FILIAL     = '" + cQryFil + "'" + CRLF
		cQuery += "     and NXA.NXA_CESCR  = '" + cQryEsc + "'" + CRLF
		//cQuery += "     and substring(NXA.NXA_COD,1,2) = 'MF'" + CRLF
		cQuery += "     and NXA_TIPO       = '" + PadR( "MF", TamSX3("NXA_TIPO")[1] ) + "' " + CRLF 
		cQuery += "     and NXA.D_E_L_E_T_ = ' '" + CRLF
		
		cQuery := ChangeQuery( cQuery )
		
		dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasQr, .T., .T. )
		
		If !Empty((cAliasQr)->MAX_COD)
			cNextNum := (cAliasQr)->MAX_COD
		    cNextNum := '00'+Substr(cNextNum,3) //Retira o prefixo
			cNextNum := Soma1(cNextNum) //Incrementa o numero			
		Else
			cNextNum := StrZero( 1, TamSX3("NXA_COD")[1] )
		EndIf
		
		(cAliasQr)->(DbCloseArea())

	ElseIf "JURNMP" $ cChave //Minuta Pre-Fatura
		
		cQuery := " select" + CRLF
		cQuery += "     max(NXA_COD) as MAX_COD" + CRLF
		cQuery += " from" + CRLF
		cQuery += "     " + RetSqlName("NXA") + " NXA (nolock)" + CRLF
		cQuery += " where" + CRLF
		cQuery += "     NXA.NXA_FILIAL     = '" + cQryFil + "'" + CRLF
		cQuery += "     and NXA.NXA_CESCR  = '" + cQryEsc + "'" + CRLF
		//cQuery += "     and substring(NXA.NXA_COD,1,2) = 'MP'" + CRLF
		cQuery += "     and NXA_TIPO       = '" + PadR( "MP", TamSX3("NXA_TIPO")[1] ) + "' " + CRLF 
		cQuery += "     and NXA.D_E_L_E_T_ = ' '" + CRLF
		
		cQuery := ChangeQuery( cQuery )
		
		dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasQr, .T., .T. )
		
		If !Empty((cAliasQr)->MAX_COD)
			cNextNum := (cAliasQr)->MAX_COD
			cNextNum := '00'+Substr(cNextNum,3) //Retira o prefixo
			cNextNum := Soma1(cNextNum) //Incrementa o numero			
		Else
			cNextNum := StrZero( 1, TamSX3("NXA_COD")[1] )
		EndIf
			
		(cAliasQr)->(DbCloseArea())

	ElseIf "JURNMS" $ cChave //Minuta Sócio
		
		cQuery := " select" + CRLF
		cQuery += "     max(NXA_COD) as MAX_COD" + CRLF
		cQuery += " from" + CRLF
		cQuery += "     " + RetSqlName("NXA") + " NXA (nolock)" + CRLF
		cQuery += " where" + CRLF
		cQuery += "     NXA.NXA_FILIAL     = '" + cQryFil + "'" + CRLF
		cQuery += "     and NXA.NXA_CESCR  = '" + cQryEsc + "'" + CRLF
		//cQuery += "     and substring(NXA.NXA_COD,1,2) = 'MS'" + CRLF
		cQuery += "     and NXA_TIPO       = '" + PadR( "MS", TamSX3("NXA_TIPO")[1] ) + "' " + CRLF 		
		cQuery += "     and NXA.D_E_L_E_T_ = ' '" + CRLF
		
		cQuery := ChangeQuery( cQuery )
		
		dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasQr, .T., .T. )
		
		If !Empty((cAliasQr)->MAX_COD)
		 	cNextNum := (cAliasQr)->MAX_COD
		 	cNextNum := '00'+Substr(cNextNum,3) //Retira o prefixo
			cNextNum := Soma1(cNextNum) //Incrementa o numero		
		Else
			cNextNum := StrZero( 1, TamSX3("NXA_COD")[1] )
		EndIf
		
		(cAliasQr)->(DbCloseArea())
		
	EndIf

EndIf

Return cNextNum

//-------------------------------------------------------------------
/*/{Protheus.doc} J203ITest
Funcao de usuario para teste da rotina J203ITest

@Return Nil

@Param Nil

@author Daniel Magalhaes
@since 29/07/2011
@version 1.0
/*/
//-------------------------------------------------------------------
User Function J203ITest()
Local cMsg := ""

Local cRet01 := JURA203I( 'FT', PadR('SP',TamSx3('NXA_CESCR')[1]), '01', .T., .F. )
Local cRet02 := JURA203I( 'MF', PadR('SP',TamSx3('NXA_CESCR')[1]), '01', .T., .F. )
Local cRet03 := JURA203I( 'MP', PadR('SP',TamSx3('NXA_CESCR')[1]), '01', .T., .F. )

Local cRet04 := JURA203I( 'FT', PadR('SP',TamSx3('NXA_CESCR')[1]), '01', .T., .T. )
Local cRet05 := JURA203I( 'FT', PadR('SP',TamSx3('NXA_CESCR')[1]), '01', .T., .F. )
Local cRet06 := JURA203I( 'FT', PadR('SP',TamSx3('NXA_CESCR')[1]), '01', .F., .T. )
Local cRet07 := JURA203I( 'FT', PadR('SP',TamSx3('NXA_CESCR')[1]), '01', .F., .F. )

Local cRet08 := JURA203I( 'FT', PadR('SP',TamSx3('NXA_CESCR')[1]), '02', .T., .T. )
Local cRet09 := JURA203I( 'FT', PadR('SP',TamSx3('NXA_CESCR')[1]), '02', .T., .F. )
Local cRet10 := JURA203I( 'FT', PadR('SP',TamSx3('NXA_CESCR')[1]), '02', .F., .T. )
Local cRet11 := JURA203I( 'FT', PadR('SP',TamSx3('NXA_CESCR')[1]), '02', .F., .F. )

cMsg := "Teste da rotina JURA203I" + CRLF + CRLF

cMsg += "JURA203I( 'FT', PadR('SP',TamSx3('NXA_CESCR')[1]), '01', .T., .F. ) == '" + cRet01 + "'" + CRLF
cMsg += "JURA203I( 'MF', PadR('SP',TamSx3('NXA_CESCR')[1]), '01', .T., .F. ) == '" + cRet02 + "'" + CRLF
cMsg += "JURA203I( 'MP', PadR('SP',TamSx3('NXA_CESCR')[1]), '01', .T., .F. ) == '" + cRet03 + "'" + CRLF

cMsg += "JURA203I( 'FT', PadR('SP',TamSx3('NXA_CESCR')[1]), '01', .T., .T. ) == '" + cRet04 + "'" + CRLF
cMsg += "JURA203I( 'FT', PadR('SP',TamSx3('NXA_CESCR')[1]), '01', .T., .F. ) == '" + cRet05 + "'" + CRLF
cMsg += "JURA203I( 'FT', PadR('SP',TamSx3('NXA_CESCR')[1]), '01', .F., .T. ) == '" + cRet06 + "'" + CRLF
cMsg += "JURA203I( 'FT', PadR('SP',TamSx3('NXA_CESCR')[1]), '01', .F., .F. ) == '" + cRet07 + "'" + CRLF

cMsg += "JURA203I( 'FT', PadR('SP',TamSx3('NXA_CESCR')[1]), '02', .T., .T. ) == '" + cRet08 + "'" + CRLF
cMsg += "JURA203I( 'FT', PadR('SP',TamSx3('NXA_CESCR')[1]), '02', .T., .F. ) == '" + cRet09 + "'" + CRLF
cMsg += "JURA203I( 'FT', PadR('SP',TamSx3('NXA_CESCR')[1]), '02', .F., .T. ) == '" + cRet10 + "'" + CRLF
cMsg += "JURA203I( 'FT', PadR('SP',TamSx3('NXA_CESCR')[1]), '02', .F., .F. ) == '" + cRet11 + "'" + CRLF

MsgInfo(cMsg)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J203MAXNSE
Função para verificar o máx cod. a ser utilizado em uma excessão.

@author André Spirigoni Pinto
@since 25/06/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203MAXNSE(cCodEscr)
Local cRet      := 0
Local aArea     := GetArea()
Local cQuery    := ""
Local cAliasQry := GetNextAlias()

cQuery += " Select MAX(NSE.NSE_NUMFIN) NSE_NUMFIN"
cQuery += CRLF + " from " + RetSqlName("NSE") + " NSE (nolock)"
cQuery += CRLF + " where NSE.NSE_FILIAL = '" + xFilial("NSE") + "'"
cQuery += CRLF + " and NSE.NSE_CESC = '" + cCodEscr + "'"
cQuery += CRLF + " and NSE.D_E_L_E_T_ = ' '"

cQuery := ChangeQuery(cQuery, .F.)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)

If !(cAliasQry)->(Eof())
	cRet := (cAliasQry)->NSE_NUMFIN
EndIf
(cAliasQry)->( dbCloseArea() )

RestArea(aArea)

Return cRet 
