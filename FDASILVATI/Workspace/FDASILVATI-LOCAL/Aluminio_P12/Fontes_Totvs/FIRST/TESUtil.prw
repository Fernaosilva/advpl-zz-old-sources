#INCLUDE "Protheus.ch"
#INCLUDE "ISAMQry.ch"
//-------------------------------------------------------------------
/*/{Protheus.doc} GetOperTES 
Caso a TES inteligente esteja preenchida, considera-la de acordo com o cadastro
@param	cProd - Codigo do produto
		cEstado - UF
		cPessoa - Codigo Pessoa
		cTpOper - Tipo de operacao
		lTesSaida - .t. - Saida / .f. - entrada
		cTesDef - TES default
@author Bruno Akyo Kubagawa
@since 25/07/2013
/*/
//-------------------------------------------------------------------
Function GetOperTES(cProd, cEstado, cPessoa, cTpOper, lTesSaida, cTabela, cCampo, cTesDef)
Local cRet       := ""
Local aAreas	 := GetAreas({"SA1", "SB1"})
Local aDadosCfo  := {} 
Local cTesRet    := "   "
Local cProg      := "MT100"
Local cModelDet  := ""
Local cNCM       := ""
Local nPosCpo    := 0 
Local nPosCfo    := 0 
Local oModel     := FWModelActive()
Local cCFOP      := ""
Local cTmp
Local nI
Local aTes       := {} //Array usado para guardar o TES e a sua prioridade de uso

Default cProd    := ""
Default cEstado  := ""
Default cPessoa  := ""
Default cTpOper  := ""
Default lTesSaida:= .T.
Default cTabela    := ""
Default cCampo      := ""
Default cTesDef     := "   "

cNCM := Left(Alltrim(Posicione("SB1", 1, cProd, "B1_NCM")), TamSX3("FM_POSIPI")[1])
dbSelectArea("SA1")
SA1->(dbSetOrder(1))
SA1->(SMSeek(xFilial("SA1")+cPessoa))
				
dbSelectArea("SFM")
SFM->(dbSetOrder(1)) // FM_FILIAL+FM_TIPO+FM_EST+FM_PRODUTO+FM_PESSOA

If (Type("aHeader") == "A" .And. (nPosCpo := aScan(aHeader,{|x| AllTrim(x[2]) == AllTrim(cCampo) })) > 0 ) .And. Type('aCols') <> "U"
#IFDEF TOP
	cModelDet := "SELECT TOP 1 FM_TS, FM_TE FROM SFM "
	cModelDet += "WHERE " + SmSubRegFil("SFM", xFilial("SFM"))
	cModelDet += " AND FM_TIPO = " + Any2dbStr(cTpOper)
	cModelDet += " AND (FM_EST = " + Any2dbStr(cEstado) + " OR FM_EST = '')"
	cModelDet += " AND (FM_PRODUTO = " + Any2dbStr(cProd)
	cModelDet += 	" OR (FM_PRODUTO = ''  and FM_POSIPI = " + Any2dbStr(cNCM) + ")"
	cModelDet += 	" OR (FM_PRODUTO = ''  and FM_POSIPI = ''))"
	cModelDet += " AND (FM_PESSOA = " + Any2dbStr(cPessoa) + " OR FM_PESSOA = '')"
	cModelDet += IIF(lTesSaida, "and FM_TS != ''", "and FM_TE != ''")
	cModelDet += " ORDER BY FM_PRODUTO DESC, FM_POSIPI DESC, FM_PESSOA DESC, FM_EST DESC"
	cTmp := SMSQLExec(cModelDet)

	If SmHasResult()
		cTesRet := If(lTesSaida,FM_TS, FM_TE)
#ELSE

	cTmp := XSELECT #(FM_TIPO), #(If(lTesSaida,FM_TS, FM_TE)), #(FM_PRODUTO), #(FM_POSIPI), #(FM_PESSOA), #(FM_EST) ;
					FROM (TAB SFM ;
					WHERE FM_FILIAL == ?xFilial('SFM')? ;
						.AND. FM_TIPO == ?cTpOper? ;
						.AND. (FM_EST == ?cEstado? .OR. Empty(FM_EST));
						.AND. (FM_PRODUTO = ?cProd? ;
							.OR. (Empty(FM_PRODUTO) .And. FM_POSIPI = ?cNCM?) ;
							.OR. (Empty(FM_PRODUTO) .And. Empty(FM_POSIPI)) ;
						) ;
						.AND. (FM_PESSOA = ?cPessoa? .OR. Empty(FM_PESSOA)) ;
					FOR IIF(lTesSaida, FM_TS != '', FM_TE != '') ;
					ORDER 1) ;
					PARAMS {{"cTpOper", cTpOper} ;
						,	{"cEstado", cEstado} ;
						,	{"cProd", cProd} ;
						,	{"cPessoa", cPessoa} ;
						,	{"cNCM", cNCM} ;
						}
	If Len(cTmp) > 0
		//cTmp := aSort(cTmp, 1, Len(cTmp), {|l1, l2| l1[2] >= l2[2] .And. l1[3] >= l2[3] .And. l1[4] >= l2[4] .And. l1[5] >= l2[5]})
		Aadd(aTes, {"5", cTmp[1, 2]})
		For nI := 1 TO Len(cTmp)
			If cTmp[nI, 1] == cTpOper .And. cTmp[nI, 5] == cPessoa .And. ;
			(Empty(cTmp[nI, 3]) .Or. cTmp[nI, 3] == cProd) .And. ;
			(Empty(cTmp[nI, 4]) .Or. cTmp[nI, 4] == cNCM)
				aTes[1][1] := "1" 
				aTes[1][2] := cTmp[nI, 2]
			EndIf
			If cTmp[nI, 1] == cTpOper .And. cTmp[nI, 6] == cEstado .And. ;
			(Empty(cTmp[nI, 3]) .Or. cTmp[nI, 3] == cProd) .And. ;
			(Empty(cTmp[nI, 4]) .Or. cTmp[nI, 4] == cNCM)
				If aTes[1][1] > "1"
					aTes[1][1] := "2" 
					aTes[1][2] := cTmp[nI, 2]
				EndIf
			EndIf
			If cTmp[nI, 1] == cTpOper .And. cTmp[nI, 3] == cProd .And. ;
			(Empty(cTmp[nI, 4]) .Or. cTmp[nI, 4] == cNCM)
				If aTes[1][1] > "2"
					aTes[1][1] := "3" 
					aTes[1][2] := cTmp[nI, 2]
				EndIf
			EndIf
			If cTmp[nI, 1] == cTpOper .And. cTmp[nI, 4] == cNCM
				If aTes[1][1] > "3"
					aTes[1][1] := "4" 
					aTes[1][2] := cTmp[nI, 2]
				EndIf
			EndIf
		Next
		cTesRet := aTes[1][2]
		FWFreeObj(cTmp)
#ENDIF
		aCols[n][nPosCpo] := cTesRet
	
		nPosCfo := aScan(aHeader, {|x| Alltrim(SubStr(x[2], At("_", x[2]))) == "_CFOP" })
		dbSelectArea("SF4")
		SF4->(dbSetOrder(1))
		If nPosCfo > 0 .And. SF4->(SMSeek(xFilial("SF4")+cTesRet))
			cCFOP := MaFisCfo(N,SF4->F4_CF)
			aCols[n][nPosCfo] := cCFOP 
		EndIf
	
		If Valtype(oModel) == "O" .And. cTabela$"SC6|SD2" 
	
			If cTabela$"SD2"
				cModelDet := "SD2DETAIL"
			Else
				cModelDet := "SC6DETAIL"
			EndIf
	
			If ValType(oModDet := oModel:GetMOdel(cModelDet)) == "O"  .And. Valtype(oModDet:aDataModel) == "A" .And. Valtype(oModDet:aCols) == "A"
				aStru := oModDet:GetStruct():GetFields()
				nPosCFOP := aScan(aStru,{|x| Alltrim(SubStr(x[3],At("_", x[3]))) == "_CFOP" })
				oModDet:aDataModel[N][1][1][nPosCFOP] := cCFOP
				oModDet:aDataModel[N][1][2][nPosCFOP] := .T.
	
				nPosTES := aScan(aStru,{|aCampos| AllTrim(aCampos[3]) == AllTrim(cCampo)})
				oModDet:aDataModel[N][1][2][nPosTES] := .T.
			EndIf
		EndIf
	
		If MaFisFound("IT",N) 
			MaFisAlt("IT_TES",cTesRet,n)
			MaFisRef("IT_TES",cProg,cTesRet)
		EndIf
	EndIf
EndIf

If Empty(cTesRet)
	If Empty(cTpOper)
		nPosTes := aScan(aHeader, {|x| Alltrim(SubStr(x[2], At("_", x[2]))) == "_TES" })
		If nPosTes > 0
			cTesRet := aCols[N,nPosTes]
	  	EndIf
	Else
		cTesRet := cTesDef
	EndIf
EndIf

#IFDEF TOP
	(cTmp)->(dbCloseArea())
#ENDIF

RestAreaS(aAreas)

cRet := cTesRet

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SmValTes 
Verifica se o TES pode ser usado antes de chamar o MaAvalTes
 
@author paulo.barbosa
@since 13/03/2017
/*/
//-------------------------------------------------------------------
Function SmValTes(cTes, cTable, cTipo)
Local lRet       := .T.
Local aArea      := GetArea()
Local aAreaSF4   := SF4->(GetArea())

If cTable $ "SD1|SC8" .And. (cTes <= "500" .Or. cTipo != "2")
	lRet := MaAvalTes("E",cTes)
ElseIf cTable $ "SD2|SC6" .And. (cTes > "500" .Or. cTipo != "2")
	lRet := MaAvalTes("S",cTes)
Else
	If Empty(Posicione("SF4",1,cTes,"F4_CFDEVOL"))
		lRet := .F.
		SmHelp(2, "TES", "TES de devolução inválida", "Informar TES correta para a operação")
	Else
		lRet := MaAvalTes(, cTes, .T.)
	EndIf
EndIf

RestArea(aAreaSF4)
RestArea(aArea)
Return lRet