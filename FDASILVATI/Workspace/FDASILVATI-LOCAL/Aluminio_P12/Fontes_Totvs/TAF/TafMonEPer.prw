#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "TAFCSS.CH"
#INCLUDE "TAFMONDEF.CH"
#INCLUDE "TAFMONTES.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} TafMonEPer
Cria Browse dos eventos Periódiocos e Não Periódicos

@author evandro.oliveira
@since 29/02/2016
@version 1.0
@param oPanel, objeto, (Objeto no qual o browse será criado)
@param lRefresh, logico, (Indica que o browse deve ser atualizado)
@param aChecks, array, (Contem informações dos status selecionados na tela de parâmetros)
@param nRegSelTrb, numerico, (Contador de Itens selecionados no browse trabalhador)
@param nRegSelEvt, numerico, (Contador de Itens selecionados no browse eventos)
@return ${nil}
@obs Na Atualização do browse ele se baseia no evento posicionado no browse 
eventos do trabalhador.
/*/
//---------------------------------------------------------------------
Function TafMonEPer(oPanel, lRefresh, aChecks, nRegSelTrb, nRegSelEvt)

Local cQry			:= ""
Local cQryStus	:= ""
Local aCmpsBrw	:= {}
Local aColsEvt 	:= {}
Local nX			:= 0
Local nY			:= 0
Local lVirgula	:= .F.
Local cStatus   	:= ""
Local aFilSts		:= {}	
Local aFiltro 	:= {}
Local aStru		:= {}
Local aSeek		:= {}
Local cMsgPend  	:= ""
Local cMsgSPend 	:= ""
Local nLinBrw		:= 0
Local nMark		:= 0
Local cMsg	  		:= ""
Local cAliasTrb	:= ""

Default oPanel		:= Nil
Default lRefresh		:= .F.
Default aChecks		:= {}
Default nRegSelTrb	:= 0
Default nRegSelEvt	:= 0


aAdd(aFilSts,{paramStsNaoProcessados,STATUS_NAO_PROCESSADO[1]})
aAdd(aFilSts,{paramStsValidos,STATUS_VALIDO[1]})		 		
aAdd(aFilSts,{paramStsInvalidos,STATUS_INVALIDO[1]})			 
aAdd(aFilSts,{paramStsSemRetorno,STATUS_SEM_RETORNO_GOV[1]})			
aAdd(aFilSts,{paramStsConsistente,STATUS_TRANSMITIDO_OK[1]})		 	
aAdd(aFilSts,{paramStsInconsistente,STATUS_INCONSISTENTE[1]})	

cMsgPend  := IIf(paramVisao == 1,STR0150,STR0148) //'1-Com pendências'#'1-Com pendência'
cMsgSPend := IIf(paramVisao == 1,STR0151,STR0149) //'2-Sem pendências'#'2-Sem pendência' 

For nY := 1 To Len(aChecks)
	If 	aChecks[nY][1]
		IIf (lVirgula,cStatus += ",",lVirgula := .T.)
		cStatus += IIf(aChecks[nY][4] == STATUS_NAO_PROCESSADO[1],"' '","'" + AllTrim(Str(aChecks[nY][4])) + "'")
	EndIf
Next nY

If paramVisao == 1 
	aAdd(aStru,{ "MARK"   	, "C",  002, 0})
	aAdd(aStru,{ "XEVENTO"  	, "C",  060, 0})
	aAdd(aStru,{ "XDESC"  	, "C",  060, 0})
	aAdd(aStru,{ "XQUANT"  	, "N",  016, 0}) //Base para o Status
	
	/*+------------------------------------------------------------------------+
	  | aCmpsBrw - Array dos campos exibidos no Browse                        |
	  | [n][1] - Valor do campo (pode ser uma expressao)                      |
	  | [n][2] - Titulo do campo                                              |
	  | [n][3] - Tamanho do campo                                             |
	  | [n][4] - Tipo de dado do campo                                        |
	  | [n][5] - Valor do campo para uso no fitro (nao pode ser uma expressao)|
	  +-----------------------------------------------------------------------+*/	 		
	aCmpsBrw := {	 {"IIf( (cAliasEvt)->XQUANT == 1 ,'" + cMsgPend + "','" + cMsgSPend + "')" ,STR0112,16,"N","","XQUANT"}; //Status
			 		,{"AllTrim((cAliasEvt)->XEVENTO) + ' - ' + (cAliasEvt)->XDESC"	,STR0111,35,"C","@!","XEVENTO"}} //Evento					 		
Else
	aAdd(aStru,{ "MARK"   	, "C",  002, 0})
	aAdd(aStru,{ "XEVENTO"  	, "C",  060, 0})
	aAdd(aStru,{ "XSTATUS"  	, "C",  060, 0})
	aAdd(aStru,{ "TRABEVT"  	, "C",  006, 0})
	aAdd(aStru,{ "VERSAO"  	, "C",  014, 0})
	aAdd(aStru,{ "PROTOC"  	, "C",  044, 0})
	aAdd(aStru,{ "RECNO"  	, "N",  6	, 0})
	
	aCmpsBrw := {	 {"XEVENTO"								,STR0111	,40,"C","!@","XEVENTO"}; //Evento
		      		,{"TafRetStus((cAliasEvt)->XSTATUS,2)"	,STR0112 	,25,"C","!@","XSTATUS"}; //Status
		      		,{"TafRetStus((cAliasEvt)->XSTATUS,3)"	,STR0114	,50,"C","!@","XDESCR"}}  //Descrição
EndIf
	
If (!lRefresh)
	cArqEvts := CriaTrab(aStru,.T.)
	dbUseArea(.T.,__LocalDriver,cArqEvts,(cAliasEvt),.F.)
	IndRegua((cAliasEvt),cArqEvts,"XEVENTO")
	
	FFillBrow(aClone(aStru),cStatus)
	/*+-------------------------------+
	  | Cria colunas para o Browse    | 
	  +-------------------------------+*/
	For nX := 1 To Len(aCmpsBrw)

		aAdd(aColsEvt,FWBrwColumn():New())
		aColsEvt[nX]:SetTitle(aCmpsBrw[nX][2])
		aColsEvt[nX]:SetData(&("{||" + aCmpsBrw[nX][1] + "}"))	
		aColsEvt[nX]:SetPicture(aCmpsBrw[nX][5])
		aColsEvt[nX]:SetSize(aCmpsBrw[nX][3])
		aColsEvt[nX]:SetDecimal( 0 )
		  
		If paramVisao == 2
			aColsEvt[nX]:SetDoubleClick({||FWMsgRun(,{||TafMonDet(;
												,IIf(Empty(AllTrim((cAliasEvt)->XSTATUS)),STATUS_NAO_PROCESSADO[1],Val((cAliasEvt)->XSTATUS));
												,TafRetStus((cAliasEvt)->XSTATUS,2);
												,IIf(paramVisao == 2,SubsTr((cAliasEvt)->XEVENTO,1,6),(cAliasEvt)->XEVENTO);
												,.F.,,(cAliasEvt)->RECNO,,.T.)},STR0152,STR0153) }) //"Eventos"#'Carregando evento(s)'
		Else	
			aColsEvt[nX]:SetDoubleClick({||FWMsgRun(,{||TafMonDet(,cStatus,'',Substr((cAliasEvt)->XEVENTO,1,6),.F.)},STR0152,STR0153)})//"Eventos"#'Carregando evento(s)'
		EndIf
		
		aAdd(aFiltro,{aCmpsBrw[nX][6],aCmpsBrw[nX][2],aCmpsBrw[nX][4],aCmpsBrw[nX][3],0,aCmpsBrw[nX][5]})	

	Next nX
	
	aAdd( aSeek, {STR0154,{{ "", "C", 6, 0, "XEVENTO","@!", }}}) //"Codigo do Evento"

	/*+-------------------------------+
	  | Cria objeto FWMarkBrowse      | 
	  +-------------------------------+*/
	  
	oPanEvt  := TPanel():New(00,00,"",oPanel,,.F.,.F.,,,10,20,.F.,.F.)
	oPanEvt:Align := CONTROL_ALIGN_ALLCLIENT
	oPanEvt:setCSS(QLABEL_AZUL_A)		  
	  
	  
	oMarkEvt := FWMarkBrowse():New()
	oMarkEvt:SetAlias(cAliasEvt)
	oMarkEvt:SetColumns(aColsEvt)
	If paramVisao == 1
		oMarkEvt:SetChange({|| FWMsgRun(oPanelTrb,{||TafMonETrb(,.T.,,@nRegSelTrb,@nRegSelEvt)}) })
	EndIf
	oMarkEvt:SetFieldMark("MARK")
	oMarkEvt:SetValid( {|| FPerAcess(cAliasTrb,SubsTr((cAliasEvt)->XEVENTO,1,6),@cMsg,@nMark)} ) //Valida a permissão de acesso
	oMarkEvt:SetDescription(STR0155)
	oMarkEvt:DisableDetails() 
	oMarkEvt:oBrowse:SetUseFilter(.T.)  
	oMarkEvt:oBrowse:SetDBFFilter()
	oMarkEvt:oBrowse:SetFieldFilter(aFiltro)
	oMarkEvt:SetSeek(.T.,aSeek)
	oMarkEvt:bMark  := {||FCountMark(@nRegSelEvt,nRegSelTrb)}
	oMarkEvt:SetAllMark({||FMarkAll(@nRegSelEvt)})
	cAliasTrb := oMarkEvt:Alias()
	oMarkEvt:Activate(oPanEvt)
		
ElseIf !Empty(oMarkEvt)

	nLinBrw := oMarkEvt:oBrowse:nAt
	dbSelectArea((cAliasEvt))
	ZAP
	FFillBrow(aClone(aStru),cStatus)
	oMarkEvt:GoTo(nLinBrw)
	oMarkEvt:Refresh(.T.)
	nRegSelEvt := 0
EndIf

Return Nil 
//---------------------------------------------------------------------
/*/{Protheus.doc} FFillBrow
Realiza consulta para aBrowse Eventos Mensais e Periodicos
e alimenta o arquivo de trabalho.

@author evandro.oliveira
@since 16/02/2016
@version 1.0
@param aCmpsGrv, array, (Campos do arquivo de trabalho)
@param cStatus, caracter, (Range de Status para o filtro da consulta)
@return ${xValor}, ${Valor do Status}
/*/
//---------------------------------------------------------------------
Static Function FFillBrow(aCmpsGrv, cStatus)
Local cQry		:= ""
Local cQryStus	:= ""
Local nX		:= 0
Local nY		:= 0
Local nZ		:= 0
Local lVirgula	:= .F.
Local cAuxEvts	:= ""
Local cAuxInic	:= ""
Local lVazioTrb	:= .F.

Default aCmpsGrv	:= {}
Default cStatus	:= ""


cAuxEvts += IIf (paramEtvPeriodicos,EVENTOS_MENSAIS[2],"")
cAuxEvts += IIf (paramEtvNaoPeriodicos,EVENTOS_EVENTUAIS[2],"")
cAuxEvts += IIf (paramEtvIniciais,EVENTO_INICIAL_VINCULO[2],"")
cAuxInic += IIf (!paramEtvIniciais,"S-2100","")

//Retiro o campo MARK
aCmpsGrv := aDel(aCmpsGrv,1)
aCmpsGrv := aSize(aCmpsGrv,Len(aCmpsGrv)-1)

If paramVisao == 2 
	If Empty(AllTrim((cAliasTrb)->C9V_ID))
		lVazioTrb := .T.
	Else
		For nX := 1 To Len(aRotESoc)
			If aRotESoc[nX][12] $ cAuxEvts .And. !Empty(aRotESoc[nX][11]) .And. TAFAlsInDic(aRotESoc[nX][3]) .And. (Empty(cAuxInic) .Or. aRotESoc[nX][4] <> cAuxInic)
						
				cQry := "	SELECT ' ' MARK
				cQry += ",	'" + aRotESoc[nX][4] + " - " + Posicione("C8E",2,xFilial("C8E")+aRotESoc[nX][4],"C8E_DESCRI") + "' XEVENTO
				cQry += ",	" + aRotESoc[nX][3] + "_STATUS XSTATUS "
				cQry += ",	' ' XDESCR "
				cQry += ",	" + aRotESoc[nX][11] + " TRABEVT"
				cQry += ",	" + aRotESoc[nX][3] + "_VERSAO VERSAO" 
				cQry += ",	" + aRotESoc[nX][3] + "_PROTUL PROTOC"
				cQry += ", R_E_C_N_O_ RECNO "
				cQry += " 	FROM " + RetSqlName(aRotESoc[nX][3])
				
			  	cQry += " 	WHERE " + aRotESoc[nX][3] + "_ATIVO = '1' " 
			   	cQry += " 	AND " + aRotESoc[nX][11] + " = '" +(cAliasTrb)->C9V_ID + "'"  
			  	cQry += " 	AND D_E_L_E_T_ <> '*' "
			  	cQry += "   AND "+ aRotESoc[nX][3]+ "_FILIAL ='" + (cAliasTrb)->C9V_FILIAL + "'" 
			  	nZ := 0
			  	/*
			  	For nY := 1 To Len(paramFiliais)
			  		If nZ = 0
				  		If paramFiliais[nY][1]
					  		cQry += "'" + xFilial(aRotESoc[nX][3],paramFiliais[nY][2]) + "'"
					  		nZ++		
				  		EndIf
				  	Else
				  		If paramFiliais[nY][1]
				  			cQry += ",'" + xFilial(aRotESoc[nX][3],paramFiliais[nY][2]) + "'"
				  		EndIf
				  	EndIf
			  	Next
			  	cQry += ") "
			  	*/
			  	
				If aRotESoc[nX][12] == "M" .Or. aRotESoc[nX][3] $ "CMJ"  
					cQry += " AND " + aRotESoc[nX][6] + " >= '" + AnoMes(paramDataInicial) + "'" 
					cQry += " AND " + aRotESoc[nX][6] + " <= '" + AnoMes(paramDataFim) + "'"				
				ElseIf aRotESoc[nX][12] == "E" .And. !Empty(AllTrim(aRotESoc[nX][6]))
					cQry += " AND " + aRotESoc[nX][6] + " >= '" + DtoS(paramDataInicial) + "'" 
					cQry += " AND " + aRotESoc[nX][6] + " <= '" + DtoS(paramDataFim) + "'"
				EndIf

				If aRotESoc[nX][3] $ "C9V|C91"
					cQry += " AND " + aRotESoc[nX][3] + "_NOMEVE = '" + StrTran(aRotESoc[nX][4],"-","") + "'"
				EndIf
				
				If (aRotESoc[nX][12] == EVENTOS_MENSAIS[2]) .Or. (aRotESoc[nX][12] == EVENTOS_EVENTUAIS[2] .And. !Empty(aRotESoc[nX][11]))
					cQry += " AND " + aRotESoc[nX][3] + "_STATUS IN (" + cStatus + ") "
				EndIf
				
				cQry := ChangeQuery(cQry)
				TCQuery cQry New Alias "AliasTemp"
				While AliasTemp->(!Eof())
				
					cEvento := AliasTemp->XEVENTO
					
					RecLock((cAliasEvt),.T.)
					/*+--------------------------------------------------------------------------------------------------------------+
					  | Obs: Gravo 1 ou 2 no XQUANT para o mesmo ficar compativel com o filtro, o filtro deste campo é o Status      | 
					  | Quando este campo retorna um valor acima de zero é por existe pendências para o evento.                      |
					  +--------------------------------------------------------------------------------------------------------------+*/
					aEval(aCmpsGrv,{|cCampo|(cAliasEvt)->&(cCampo[1]) := IIf(cCampo[1] == "XQUANT",IIf(AliasTemp->&(cCampo[1])>0,1,2),AliasTemp->&(cCampo[1]))})
					(cAliasEvt)->(MsUnlock())
					
					while AliasTemp->XEVENTO == cEvento
						AliasTemp->(dbSkip())
					enddo
				EndDo
				AliasTemp->(dbCloseArea())
				
			EndIf
		Next nX	
	EndIf
Else
	cQry += "	SELECT ' ' MARK "
	cQry += " ,C8E_CODIGO XEVENTO "
	cQry += " ,C8E_DESCRI XDESC "
	cQry += " ,TBLS.QUANT XQUANT "
	cQry += " FROM " + RetSqlName('C8E') 
	cQry += " INNER JOIN (
	For nX := 1 To Len(aRotESoc)
		If aRotESoc[nX][12] $ cAuxEvts .And. !Empty(aRotESoc[nX][11]) .And. TAFAlsInDic(aRotESoc[nX][3]) .And. Empty(aRotESoc[nX][15])
		   
			If !Empty(cQryStus)
				cQryStus += " UNION ALL"	
			EndIf
			cQryStus += " SELECT COUNT(*) QUANT, '" +  aRotESoc[nX][4] + "' EVENTO "
			cQryStus += " FROM " + RetSqlName("C9V") + " C9V "
			If aRotESoc[nX][3] <> "C9V"
				cQryStus += " INNER JOIN " + RetSqlName(aRotESoc[nX][3]) + " " + aRotESoc[nX][3] + " ON  " + aRotESoc[nX][11] + " = C9V_ID "
				cQryStus += " AND " + aRotESoc[nX][3] + "_STATUS <> '" + AllTrim(Str(STATUS_TRANSMITIDO_OK[1])) + "'"
				cQryStus += " AND " + aRotESoc[nX][3] + ".D_E_L_E_T_ <> '*' "
				//cQryStus += " AND " + aRotESoc[nX][3] +  "_FILIAL = '" + xFilial(aRotESoc[nX][3]) + "'"
				cQryStus += "   AND "+ aRotESoc[nX][3]+ "_FILIAL IN (" 
			  	nZ := 0
			  	For nY := 1 To Len(paramFiliais)
			  		If nZ = 0
				  		If paramFiliais[nY][1]
					  		cQryStus += "'" + xFilial(aRotESoc[nX][3],paramFiliais[nY][2]) + "'"
					  		nZ++		
				  		EndIf
				  	Else
				  		If paramFiliais[nY][1]
				  			cQryStus += ",'" + xFilial(aRotESoc[nX][3],paramFiliais[nY][2]) + "'"
				  		EndIf
				  	EndIf
			  	Next
			  	cQryStus += ") "

				If aRotESoc[nX][12] == "M" .Or. aRotESoc[nX][3] $ "CMJ"  
					cQryStus += " AND " + aRotESoc[nX][6] + " >= '" + AnoMes(paramDataInicial) + "'" 
					cQryStus += " AND " + aRotESoc[nX][6] + " <= '" + AnoMes(paramDataFim) + "'"				
				ElseIf aRotESoc[nX][12] == "E" .And. !Empty(AllTrim(aRotESoc[nX][6]))
					cQryStus += " AND " + aRotESoc[nX][6] + " >= '" + DtoS(paramDataInicial) + "'" 
					cQryStus += " AND " + aRotESoc[nX][6] + " <= '" + DtoS(paramDataFim) + "'"
				EndIf
				
			EndIf
			cQryStus += " WHERE C9V_ATIVO = '1'"
			If aRotESoc[nX][3] $ "C9V|C91"
				cQryStus += " AND " + aRotESoc[nX][3] + "_NOMEVE = '" + StrTran(aRotESoc[nX][4],"-","") + "'"
				cQryStus += " AND C9V_STATUS <> '" + AllTrim(Str(STATUS_TRANSMITIDO_OK[1])) + "'"
			EndIf
			cQryStus += " AND " + aRotESoc[nX][3] + "_STATUS IN (" + cStatus + ") "
			cQryStus += " AND C9V.D_E_L_E_T_ <> '*' "
			//cQryStus += " AND C9V_FILIAL = '" + xFilial(aRotESoc[nX][3]) + "'"
			cQryStus += "   AND C9V_FILIAL IN (" 
		  	nZ := 0
		  	For nY := 1 To Len(paramFiliais)
		  		If nZ = 0
			  		If paramFiliais[nY][1]
				  		cQryStus += "'" + xFilial("CV9",paramFiliais[nY][2]) + "'"
				  		nZ++		
			  		EndIf
			  	Else
			  		If paramFiliais[nY][1]
			  			cQryStus += ",'" + xFilial("CV9",paramFiliais[nY][2]) + "'"
			  		EndIf
			  	EndIf
		  	Next
		  	cQryStus += ") "
			
			
		EndIf
	Next nX
	cQry += cQryStus
	cQry += ") TBLS ON TBLS.EVENTO = C8E_CODIGO"
	
	/*
	cQryStus := ""
	cQry += " INNER JOIN ( "
	For nX := 1 To Len(aRotESoc)
		If aRotESoc[nX][12] $ cAuxEvts .And. !Empty(aRotESoc[nX][11]) .And. TAFAlsInDic(aRotESoc[nX][3])
			If !Empty(cQryStus)
				cQryStus += " UNION ALL"	
			EndIf
			cQryStus += " SELECT COUNT(*) QUANT, '" +  aRotESoc[nX][4] + "' EVENTO "
			cQryStus += " FROM " + RetSqlName("C9V") + " C9V "
			If aRotESoc[nX][3] <> "C9V"
				cQryStus += " INNER JOIN " + RetSqlName(aRotESoc[nX][3]) + " " + aRotESoc[nX][3] + " ON  " + aRotESoc[nX][11] + " = C9V_ID "
				cQryStus += " AND " + aRotESoc[nX][3] + ".D_E_L_E_T_ <> '*' "
				//cQryStus += " AND " + aRotESoc[nX][3] +  "_FILIAL = '" + xFilial(aRotESoc[nX][3]) + "'"
				cQryStus += "   AND "+ aRotESoc[nX][3]+ "_FILIAL IN (" 
				nZ := 0
			  	For nY := 1 To Len(paramFiliais)
			  		If nZ = 0
				  		If paramFiliais[nY][1]
					  		cQryStus += "'" + xFilial(aRotESoc[nX][3],paramFiliais[nY][2]) + "'"
					  		nZ++		
				  		EndIf
				  	Else
				  		If paramFiliais[nY][1]
				  			cQryStus += ",'" + xFilial(aRotESoc[nX][3],paramFiliais[nY][2]) + "'"
				  		EndIf
				  	EndIf
			  	Next
			  	cQryStus += ") "
				
				
				If aRotESoc[nX][12] == "M"
					cQryStus += " AND " + aRotESoc[nX][3] + "_PERAPU >= '" + AnoMes(paramDataInicial)  + "' AND " + aRotESoc[nX][3] + "_PERAPU <= '" + AnoMes(paramDataFim) + "'"
				EndIf
			EndIf
			cQryStus += " WHERE C9V_ATIVO = '1'"
			If aRotESoc[nX][3] $ "C9V|C91"
				cQryStus += " AND " + aRotESoc[nX][3] + "_NOMEVE = '" + StrTran(aRotESoc[nX][4],"-","") + "'"
			EndIf
			cQryStus += " AND " + aRotESoc[nX][3] + "_STATUS IN (" + cStatus + ") "
			cQryStus += " AND C9V.D_E_L_E_T_ <> '*' "
			//cQryStus += " AND C9V_FILIAL = '" + xFilial(aRotESoc[nX][3]) + "'"
			cQryStus += "   AND C9V_FILIAL IN (" 
		  	nZ := 0
		  	For nY := 1 To Len(paramFiliais)
		  		If nZ = 0
			  		If paramFiliais[nY][1]
				  		cQryStus += "'" + xFilial("CV9",paramFiliais[nY][2]) + "'"
				  		nZ++		
			  		EndIf
			  	Else
			  		If paramFiliais[nY][1]
			  			cQryStus += ",'" + xFilial("CV9",paramFiliais[nY][2]) + "'"
			  		EndIf
			  	EndIf
		  	Next
		  	cQryStus += ") "
			
		EndIf
	Next nX
	cQry += cQryStus
	cQry += ") TOTALREGS ON TOTALREGS.EVENTO = C8E_CODIGO AND TOTALREGS.QUANT > 0"
	
	*/
	cQry += " WHERE TBLS.QUANT > 0 AND C8E_CODIGO IN ( 
	For nX := 1 To Len(aRotESoc)
		If aRotESoc[nX][12] $ cAuxEvts .And. TAFAlsInDic(aRotESoc[nX][3]) //.And. aRotESoc[nX][4] <> cAuxInic
			IIf (lVirgula,cQry += ",",)
			cQry += "'" + aRotESoc[nX][4] + "'"
			lVirgula :=.T.
		EndIf
	Next nX
	cQry += ")"
	cQry += " 	AND D_E_L_E_T_ <> '*' "   
	//cQry += " AND C8E_FILIAL = '" + xFilial('C8E') + "'"
	cQry += "   AND C8E_FILIAL IN (" 
  	nZ := 0
  	For nY := 1 To Len(paramFiliais)
  		If nZ = 0
	  		If paramFiliais[nY][1]
		  		cQry += "'" + xFilial("C8E",paramFiliais[nY][2]) + "'"
		  		nZ++		
	  		EndIf
	  	Else
	  		If paramFiliais[nY][1]
	  			cQry += ",'" + xFilial("C8E",paramFiliais[nY][2]) + "'"
	  		EndIf
	  	EndIf
  	Next
  	cQry += ") "

	If !lVazioTrb
		cQry := ChangeQuery(cQry)
		TCQuery cQry New Alias "AliasTemp"
		While AliasTemp->(!Eof())
			RecLock((cAliasEvt),.T.)
			/*+--------------------------------------------------------------------------------------------------------------+
			  | Obs: Gravo 1 ou 2 no XQUANT para o mesmo ficar compativel com o filtro, o filtro deste campo é o Status      | 
			  | Quando este campo retorna um valor acima de zero é por existe pendências para o evento.                      |
			  +--------------------------------------------------------------------------------------------------------------+*/
			aEval(aCmpsGrv,{|cCampo|(cAliasEvt)->&(cCampo[1]) := IIf(cCampo[1] == "XQUANT",IIf(AliasTemp->&(cCampo[1])>0,1,2),AliasTemp->&(cCampo[1]))})
			(cAliasEvt)->(MsUnlock())
			AliasTemp->(dbSkip())
		EndDo
		AliasTemp->(dbCloseArea())
	EndIf
	
	lVirgula :=.F.	
EndIf

Return Nil 
//---------------------------------------------------------------------
/*/{Protheus.doc} TafRetStus
Retorna Descrição do Status de acordo com os itens
do array aStatus

@author evandro.oliveira
@since 16/02/2016
@version 1.0
@param cCampo, character, (Campo Status da tabela avaliada)
@param nItem, numeric, (Sub-Item do array aStatus )
@return ${xValor}, ${Valor do Status}
/*/
//---------------------------------------------------------------------
Function TafRetStus(cCampo, nItem)

Local nStatus	:= 0
Local nPos 		:= 0

Default cCampo	:= ""
Default nItem	:= 0

//Se o Campo for vazio troco por 99 (Status dos registros não validados)
nStatus := IIf (Empty(AllTrim(cCampo)),STATUS_NAO_PROCESSADO[1],Val(cCampo) )

nPos := aScan(aStatus,{|x|x[1] == nStatus })
If nPos > 0 
	xValor := aStatus[nPos][nItem]
EndIf
	
Return xValor
//---------------------------------------------------------------------
/*/{Protheus.doc} FCountMark
Calcula os itens selecionados no Browse

@author evandro.oliveira
@since 07/04/2016
@version 1.0
@param 		nRegSelEvt	- Contador de Registros selecionados no browse eventos 
@param 		nRegSelTrb	- Contador de Registros selecionados no browse trabalhador
@return ${Nil}
/*/
//---------------------------------------------------------------------
Static Function FCountMark(nRegSelEvt, nRegSelTrb)

Default nRegSelEvt	:= 0
Default nRegSelTrb	:= 0

If !Empty((cAliasEvt)->MARK)
	
	If nRegSelTrb > 0
		MsgAlert("Retirar a Seleção do Browse Trabalhador para realizar a marcação do Browse Eventos")
		//Retiro a Marcação do Item por que o mesmo já recebeu a marca do sistema.
		If RecLock(cAliasEvt,.F.)
			(cAliasEvt)->MARK := "  "
			(cAliasEvt)->(MsUnlock())
		EndIf
	Else
		nRegSelEvt++
	EndIf

Else
	nRegSelEvt--
EndIf

ConOut(AllTrim(STR(nRegSelEvt)))

Return Nil 

//---------------------------------------------------------------------
/*/{Protheus.doc} FMarkAll
Inverte a indicação de seleção de todos registros do Browse.

@param		oBrowse - Objeto contendo campo de seleção
@param 		nRegSelEvt	- Contador de Registros selecionados no browse eventos 
@param 		nRegSelTrb	- Contador de Registros selecionados no browse trabalhador
@Return	Nil
@Author	Evandro dos Santos 
@Since		10/03/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FMarkAll(nRegSelEvt, nRegSelTrb)

Local cAlias	 := oMarkEvt:Alias()
Local cMark	  	 := oMarkEvt:Mark()
Local nRecno	 := (cAlias)->(Recno())
Local nLenRegs	 := 0

Private lMarkAll := .T.

Default nRegSelTrb := 0
Default nRegSelEvt := 0

(cAlias)->(dbGoTop())
While (cAlias)->(!Eof())
	If RecLock(cAlias,.F.)
		(cAlias)->MARK := Iif((cAlias)->MARK == cMark, "  ", cMark)
		(cAlias)->(MsUnlock())
	EndIf
	nLenRegs++
	(cAlias)->(dbSkip())
EndDo

(cAlias)->(dbGoTo(nRecno))
oMarkEvt:Refresh()

nRegSelEvt := nLenRegs - nRegSelEvt


Return()
