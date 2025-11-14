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
@param lTempTable - Verifica se o build em execução permite a utilização de tabelas 
	   temporarias no banco de dados
@return ${nil}
@obs Na Atualização do browse ele se baseia no evento posicionado no browse 
eventos do trabalhador.
/*/
//---------------------------------------------------------------------
Function TafMonEPer(oPanel, lRefresh, aChecks, nRegSelTrb, nRegSelEvt,lTempTable)

Local cQry			as char
Local cQryStus		as char
Local aCmpsBrw		as array
Local aColsEvt 		as array
Local nX,nY			as numeric
Local lVirgula		as logical
Local cStatus   	as char
Local aFilSts		as array
Local aFiltro 		as array
Local aStru			as array
Local aSeek			as array
Local cMsgPend  	as char
Local cMsgSPend 	as char
Local nLinBrw		as numeric
Local nMark	 		as numeric
Local cMsg			as char
Local cAliasTrb 	as char
Local cErroSQL		as char

Default oPanel		:= Nil
Default lRefresh	:= .F.
Default aChecks		:= {}
Default nRegSelTrb	:= 0
Default nRegSelEvt	:= 0
Default lTempTable  := .F.

cQry		:= ""
cQryStus	:= ""
aCmpsBrw	:= {}
aColsEvt 	:= {}
nX			:= 0
nY			:= 0
lVirgula	:= .F.
cStatus   	:= ""
aFilSts		:= {}	
aFiltro 	:= {}
aStru		:= {}
aSeek		:= {}
cMsgPend  	:= ""
cMsgSPend 	:= ""
nLinBrw	:= 0
nMark		:= 0
cMsg	  	:= ""
cAliasTrb	:= ""
cErroSQL	:= ""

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

aAdd(aStru,{ "MARK"   	, "C",  002, 0})
aAdd(aStru,{ "XEVENTO"  , "C",  060, 0})
aAdd(aStru,{ "XDESC"  	, "C",  060, 0})
aAdd(aStru,{ "XALIAS"  	, "C",  003, 0})
aAdd(aStru,{ "XCMPTRAB" , "C",  010, 0})
aAdd(aStru,{ "XCMPDATA" , "C",  010, 0})
aAdd(aStru,{ "XTIPOEVT" , "C",  001, 0})
aAdd(aStru,{ "PENDENTE" , "N",  016, 0}) //Base para o Status


If paramVisao == 1 
	
	/*+------------------------------------------------------------------------+
	  | aCmpsBrw - Array dos campos exibidos no Browse                        |
	  | [n][1] - Valor do campo (pode ser uma expressao)                      |
	  | [n][2] - Titulo do campo                                              |
	  | [n][3] - Tamanho do campo                                             |
	  | [n][4] - Tipo de dado do campo                                        |
	  | [n][5] - Valor do campo para uso no fitro (nao pode ser uma expressao)|
	  +-----------------------------------------------------------------------+*/	 		
	aCmpsBrw := {	 {"IIf( (cAliasEvt)->PENDENTE == 1 ,'" + cMsgPend + "','" + cMsgSPend + "')" ,STR0112,16,"N","","PENDENTE"}; //Status
			 		,{"AllTrim((cAliasEvt)->XEVENTO) + ' - ' + (cAliasEvt)->XDESC"	,STR0111,35,"C","@!","XEVENTO"}} //Evento					 		
Else
/*	aAdd(aStru,{ "MARK"   		, "C",  002, 0})
	aAdd(aStru,{ "XEVENTO"  	, "C",  060, 0})
	aAdd(aStru,{ "TRABEVT"  	, "C",  006, 0})  	
	aAdd(aStru,{ "PENDENTE"  	, "N",  016, 0}) //Base para o Status
*/
	
	aCmpsBrw := {	 {"AllTrim((cAliasEvt)->XEVENTO) + ' - ' + (cAliasEvt)->XDESC"	,STR0111	,40,"C","!@","XEVENTO"}; //Evento
		      		, {"IIf( (cAliasEvt)->PENDENTE == 1 ,'" + cMsgPend + "','" + cMsgSPend + "')" ,STR0112,16,"N","","PENDENTE"}}  //Status  -- TafRetStus((cAliasEvt)->XSTATUS,3)
EndIf
	
If (!lRefresh)

	If lTempTable

		cArqEvts := FWTemporaryTable():New(cAliasEvt)
		cArqEvts:SetFields(aStru)
		cArqEvts:AddIndex("I1",{"XEVENTO"}) 
		cArqEvts:Create()

	Else

		cArqEvts := CriaTrab(aStru,.T.)
		dbUseArea(.T.,__LocalDriver,cArqEvts,(cAliasEvt),.F.)
		IndRegua((cAliasEvt),cArqEvts,"XEVENTO")
	
	EndIf 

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

		aColsEvt[nX]:SetDoubleClick({||FWMsgRun(,{||TafMonDet(;
											,cStatus;
											,'';
											,Substr((cAliasEvt)->XEVENTO,1,6);
											,.F.;
											,;
											,;
											,;
											,;
											,"EvtsPer")},STR0152,STR0153)})//"Eventos"#'Carregando evento(s)'

		
		
		aAdd(aFiltro,{aCmpsBrw[nX][6],aCmpsBrw[nX][2],aCmpsBrw[nX][4],aCmpsBrw[nX][3],0,aCmpsBrw[nX][5]})	

	Next nX
	
	aAdd( aSeek, {STR0154,{{ "", "C", 6, 0, "XEVENTO","@!", }}}) //"Codigo do Evento"

	/*+-------------------------------+
	  | Cria objeto FWMarkBrowse      | 
	  +-------------------------------+*/
	  
	oPanEvt  := TPanel():New(00,00,"",oPanel,,.F.,.F.,,,10,20,.F.,.F.)
	oPanEvt:Align := CONTROL_ALIGN_ALLCLIENT
	If !(GetRemoteType() == REMOTE_HTML)
		oPanEvt:setCSS(QLABEL_AZUL_A)	
	EndIf	  
	  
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
	oMarkEvt:bAllMark := {||FMarkAll(@nRegSelEvt,nRegSelTrb)}
	cAliasTrb := oMarkEvt:Alias()
	setFilterOpc(oMarkEvt)
	oMarkEvt:Activate(oPanEvt)
		
ElseIf !Empty(oMarkEvt)

	nLinBrw := oMarkEvt:oBrowse:nAt

	If FindFunction("TafMEraseTrab")
		TafMEraseTrab(cArqEvts,lTempTable,cAliasEvt)
	EndIf 

	FFillBrow(aClone(aStru),cStatus)
	oMarkEvt:GoTo(nLinBrw)
	oMarkEvt:Refresh(.T.)
	nRegSelEvt := 0
EndIf

Return Nil 

//---------------------------------------------------------------------
/*/{Protheus.doc} setFilterOpc
Define os Filtros padrões do Browse

@author evandro.oliveira
@since 27/03/2018
@version 1.0
@param oMarkBrw - Objeto FWMarkBrowse
@return Nil 
/*/
//---------------------------------------------------------------------
Static Function setFilterOpc(oMarkBrw)

	oMarkBrw:AddFilter(STR0257,'PENDENTE == 1') //'Com Pendências'
	oMarkBrw:AddFilter(STR0258,'PENDENTE == 2') //'Sem Pendências'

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

Local cQry		 as character
Local cQryStus	 as character
Local cAuxInic	 as character
Local cTAFKEY	 as character
Local cQryData   as character
Local nX		 as numeric
Local nY		 as numeric
Local nZ		 as numeric
Local nI		 as numeric
Local aTAFKEY	 as array
Local lVirgula	 as logical
Local lVazioTrb	 as logical
Local lTAFKEY	 as logical
Local cVerSchema as character	 
Local cDescEvt	 as character
Local cCmpTrab	 as character
Local cTipoEvt	 as character
Local cCmpData	 as character
Local cRelacTrb  as character
Local cAliasLay	 as character
Local cC9VFilPar as character
Local cLayFilpar as character
Local cBancoDB	 as character
Local cIniEsoc   as character

Default aCmpsGrv	:=	{}
Default cStatus		:=	""

cQry		:=	""
cQryStus	:=	""
cAuxInic	:=	""
cTAFKEY		:=	""
cDescEvt	:=  ""
cCmpTrab	:=  ""
cTipoEvt	:=  ""
cCmpData	:=  ""
cRelacTrb   :=  ""
cAliasLay   :=  ""
cC9VFilPar  :=  ""
cLayFilpar	:=  ""
cBancoDB	:=	tcGetDb()
nX			:=	0
nY			:=	0
nZ			:=	0
nI			:=  0
aTAFKEY		:=	{}
lVirgula	:=	.F.
lVazioTrb	:=	.F.
lTAFKEY		:=	.F.
cVerSchema	:= SuperGetMv('MV_TAFVLES',.F.,"02_04_01")
cIniEsoc	:= SuperGetMv('MV_TAFINIE',.F.," ")

If !Empty( paramTAFKEY )
	aTAFKEY	:=	StrToKArr( paramTAFKEY, "," )

	For nX := 1 to Len( aTAFKEY )
		cTAFKEY += "'" + AllTrim( aTAFKEY[nX] ) + "'" + ","
	Next nX

	cTAFKEY := SubStr( cTAFKEY, 1, Len( cTAFKEY ) - 1 )

	lTAFKEY	:= !Empty( cTAFKEY )
EndIf

//Retiro o campo MARK
aCmpsGrv := aDel(aCmpsGrv,1)
aCmpsGrv := aSize(aCmpsGrv,Len(aCmpsGrv)-1)

If paramVisao == 2 

	For nI := 1 To Len(aEventosParm)
	
		nEventos := Len(aEventosParm[nI][1]) 
				
		If nEventos > 0 .And. aEventosParm[nI][2] .And. aEventosParm[nI][3] $ EVENTOS_MENSAIS[2] + EVENTOS_EVENTUAIS[2]  
			
			For nX := 1 To nEventos 
			
				cAliasLay := aEventosParm[nI][1][nX][1] //Alias do Evento
				cLayout   := aEventosParm[nI][1][nX][2] //Layout
				cDescEvt  := aEventosParm[nI][1][nX][3] //Descrição do evento
				cCmpTrab  := aEventosParm[nI][1][nX][6] //Campo Id do Trabalhador
				cTipoEvt  := aEventosParm[nI][1][nX][8] //Tipo do Evento
				cCmpData  := aEventosParm[nI][1][nX][7] //Campo que determina o periodo ou data do evento
				cRelacTrb := aEventosParm[nI][1][nX][11] //Define se o evento tem relação com o Trabalhador
				cQryData  := ""
				
				If  cRelacTrb != "S"
								
					If cTipoEvt == EVENTOS_MENSAIS[2] .Or. cAliasLay $ "CMJ"  				
						cQryData := " AND ( "
						cQryData += " (" + cAliasLay + "_INDAPU = '1' " 
						cQryData += " AND " + cCmpData + " >= '" + AnoMes(paramDataInicial) + "'" 
						cQryData += " AND " + cCmpData + " <= '" + AnoMes(paramDataFim) + "')"
						cQryData += " OR (" + cAliasLay + "_INDAPU = '2' " 
						cQryData += " AND " + cCmpData +  " BETWEEN '" + AllTrim(Str(Year(paramDataInicial))) + "' AND '" + AllTrim(Str(Year(paramDataFim))) + "')" 
						cQryData += ")"			
					ElseIf cTipoEvt == "E" .And. !Empty(AllTrim(cCmpData)) .And. cAliasLay != "CMJ" 
						cQryData := " AND " + cCmpData + " >= '" + DtoS(paramDataInicial) + "'" 
						cQryData += " AND " + cCmpData + " <= '" + DtoS(paramDataFim) + "'"
					EndIf
					
					cQry := " SELECT DISTINCT '" 	+ cLayout 	+ "' XEVENTO " 
					cQry += ", '" 					+ cDescEvt 	+ "' XDESC " 
					cQry += ", '" 					+ cAliasLay + "' XALIAS " 
					cQry += ", '" 					+ cCmpTrab 	+ "' XCMPTRAB "
					cQry += ", '" 					+ cCmpData 	+ "' XCMPDATA "
					cQry += ", '" 					+ cTipoEvt 	+ "' XTIPOEVT "
					cQry += ", 1 PENDENTE " 	//Por Default deixo 1 - Com Pendencia
					cQry += " FROM " + RetSqlname("C9V")+ " C9V "
					If cAliasLay != "C9V"
						cQry += " INNER JOIN  " + RetSqlname(cAliasLay) + " " + cAliasLay
						cQry += " ON C9V.C9V_ID = " + cCmpTrab + " AND C9V.C9V_FILIAL = " + cAliasLay + "_FILIAL "
					EndIf
					
					If cLayout = "S-2200"
        	
			        	cQry += " INNER JOIN " + RetSqlName("CUP") + " CUP ON C9V_FILIAL = CUP_FILIAL "
						cQry += " AND C9V_ID = CUP_ID "
						cQry += " AND C9V_VERSAO = CUP_VERSAO "
						cQry += " AND CUP.D_E_L_E_T_ <> '*' "
						cQry += TafMonPVinc(cIniEsoc,cVerSchema,cLayout,,,cTipoEvt)
			        
			        EndIf
					
					cQry += " WHERE " 
					cQry += " C9V.C9V_FILIAL = '" + (cAliasTrb)->C9V_FILIAL +  "'"
					cQry += " AND C9V.C9V_ID = '" + (cAliasTrb)->C9V_ID  + "'"			
					cQry += " AND C9V.C9V_ATIVO = '1' "
					cQry += " AND C9V.C9V_EVENTO <> 'E' "
					cQry += " AND C9V.D_E_L_E_T_ <> '*' " 
					If cAliasLay $  "C91|C9V"
						cQry += " AND " + cAliasLay + "_NOMEVE = '" + StrTran(cLayout,"-","") + "'"	
					EndIf

					If cLayout = "S-2300" 
						cQry +=  TafMonPSVinc(cIniEsoc,cVerSchema,cLayout) 
					EndIf
					
					If cAliasLay ==  "CM6"
						cQry += " AND ("
						cQry += TafMonPAfast(cVerSchema)
						cQry += " AND CM6_FILIAL = '" + (cAliasTrb)->C9V_FILIAL 		+ "'"
						cQry += " AND " + cCmpTrab    + " = '" + (cAliasTrb)->C9V_ID 	+ "')" 									
					EndIf
					
					
					cQry += cQryData
					cQry += " AND " + cAliasLay + "_STATUS IN (" + cStatus + ") "
					
			        If TafColumnPos( cAliasLay + "_STASEC" )
			        	cQry += " AND (" + cAliasLay + "_ATIVO = '1' OR " +cAliasLay + "_STASEC = 'E' )" 
			        Else
			        	cQry += " AND " + cAliasLay + "_ATIVO = '1' "
			        EndIf
					
					
					cQry += " AND " + cAliasLay +  "_EVENTO <> 'E'"
					cQry += " AND " + cAliasLay + "." +  "D_E_L_E_T_ <> '*'" 
				
					cQry := ChangeQuery(cQry)
					//MemoWrite("C:\memowrite\" + cLayout + "_" + cTipoEvt + ".txt", cQry )
					TCQuery cQry New Alias "AliasTemp"
					While AliasTemp->(!Eof())
											
						RecLock((cAliasEvt),.T.) 
						/*+--------------------------------------------------------------------------------------------------------------+
						  | Obs: Gravo 1 ou 2 no PENDENTE para o mesmo ficar compativel com o filtro, o filtro deste campo é o Status    | 
						  | Quando este campo retorna um valor acima de zero é por existe pendências para o evento.                      |
						  +--------------------------------------------------------------------------------------------------------------+*/
							
						aEval(aCmpsGrv,{|cCampo|(cAliasEvt)->&(cCampo[1]) := AliasTemp->&(cCampo[1])})
						(cAliasEvt)->(MsUnlock())
						AliasTemp->(dbSkip())
					EndDo
					AliasTemp->(dbCloseArea())
					
				EndIf	
			Next nX		
		EndIf
	Next nI

Else

	For nI := 1 To Len(aEventosParm)
	
		nEventos := Len(aEventosParm[nI][1]) 
			
		If nEventos > 0 .And. aEventosParm[nI][2] .And. aEventosParm[nI][3] $ EVENTOS_MENSAIS[2] + EVENTOS_EVENTUAIS[2]
			For nX := 1 To nEventos 
			
				cAliasLay := aEventosParm[nI][1][nX][1] //Alias do Evento
				cLayout   := aEventosParm[nI][1][nX][2] //Layout
				cDescEvt  := aEventosParm[nI][1][nX][3] //Descrição do evento
				cCmpTrab  := aEventosParm[nI][1][nX][6] //Id do Trabalhador
				cTipoEvt  := aEventosParm[nI][1][nX][8] //Tipo do Evento
				cCmpData  := aEventosParm[nI][1][nX][7] //Campo que determina o periodo ou data do evento
				cRelacTrb := aEventosParm[nI][1][nX][11] //Define se o evento tem relação com o Trabalhador
			
				If  cRelacTrb != "S"
				
					cLayFilpar := TafMonPFil(cAliasLay)
					
					cQry := " SELECT DISTINCT '" 	+ cLayout 	+ "' XEVENTO " 
					cQry += ", '" 					+ cDescEvt 	+ "' XDESC " 
					cQry += ", '" 					+ cAliasLay + "' XALIAS " 
					cQry += ", '" 					+ cCmpTrab 	+ "' XCMPTRAB "
					cQry += ", '" 					+ cCmpData 	+ "' XCMPDATA "
					cQry += ", '" 					+ cTipoEvt 	+ "' XTIPOEVT "
					cQry += ", 1 PENDENTE " //Por Default deixo 2 - Com Pendencia
					cQry += " FROM " + RetSqlName(cAliasLay) + " " + cAliasLay
					
					If lTAFKEY
						cQry += " INNER JOIN TAFXERP TAFXERP "
						cQry += "    ON TAFXERP.TAFALIAS = '" + cAliasLay + "' "
						cQry += "   AND TAFXERP.TAFRECNO = " + cAliasLay + ".R_E_C_N_O_ "
						cQry += "   AND TAFXERP.TAFKEY IN ( " + cTAFKEY + " ) "
						cQry += "   AND TAFXERP.D_E_L_E_T_ = '' "
					EndIf
					
					cQry += " WHERE " 
				  	cQry +=  cAliasLay + "_FILIAL IN (" 
				  	cQry += cLayFilpar
				  	cQry += ")

			        If TafColumnPos( cAliasLay + "_STASEC" )
			        	cQry += " AND (" + cAliasLay + "_ATIVO = '1' OR " +cAliasLay + "_STASEC = 'E' )" 
			        Else
			        	cQry += " AND " + cAliasLay + "_ATIVO = '1' "
			        EndIf
				  	
					cQry += " AND " + cAliasLay + "_EVENTO <> 'E' "
					cQry += " AND " + cAliasLay + "_STATUS IN (" + cStatus + ") "
					
					If cAliasLay $ "C9V|C91"
						cQry += " AND " + cAliasLay + "_NOMEVE = '" + StrTran(cLayout,"-","") + "'"
					EndIf
					
					cQry += " AND " + cAliasLay + ".D_E_L_E_T_ <> '*' "
											  		
					cQry := ChangeQuery(cQry)
					//MemoWrite("C:\memowrite\" + cLayout + "_visao1.txt", cQry )
					TCQuery cQry New Alias "AliasTemp"
					While AliasTemp->(!Eof())
						RecLock((cAliasEvt),.T.)
						/*+--------------------------------------------------------------------------------------------------------------+
						  | Obs: Gravo 1 ou 2 no PENDENTE para o mesmo ficar compativel com o filtro, o filtro deste campo é o Status    | 
						  | Quando este campo retorna um valor acima de zero é por existe pendências para o evento.                      |
						  +--------------------------------------------------------------------------------------------------------------+*/
						If paramVisao == 1
							aEval(aCmpsGrv,{|cCampo|(cAliasEvt)->&(cCampo[1]) := AliasTemp->&(cCampo[1])})
						Else
							aEval(aCmpsGrv,{|cCampo|(cAliasEvt)->&(cCampo[1]) := IIf(cCampo[1] == "PENDENTE",IIf(AliasTemp->&(cCampo[1])>0,1,2),AliasTemp->&(cCampo[1]))})
						EndIf

						(cAliasEvt)->(MsUnlock())
						AliasTemp->(dbSkip())
					EndDo
					AliasTemp->(dbCloseArea())  
				EndIf
			Next nX
		EndIf
	Next nI
		
EndIf

If paramStsConsistente
	FGrvPendente(cStatus,cIniEsoc,cVerSchema)
EndIf

Return Nil 

//-----------------------------------------------------------------------------
/*/{Protheus.doc} FGrvPendente
Verifica se existem eventos pendentes de transmissão e realiza a gravação
do campo PENDENTE

@param cStatus - Status selecionados no Filtro
@param cIniEsoc - Data de inicio do e-Social

@author evandro.oliveira
@since 07/07/2017
@version 1.0
@return ${Nil}
/*/
//------------------------------------------------------------------------------
Static Function FGrvPendente(cStatus,cIniEsoc,cVerSchema)

	Local nI 		 as numeric
	Local nX 		 as numeric
	Local nStusPend  as numeric  //1 - Com Pendecia/ 2 - Sem Pendencia
	Local cLayout 	 as character
	Local cAliasLay  as character
	Local cCmpTrab	 as character
	Local cCmpData	 as character
	Local cTipoEvt	 as character
	Local cLayFilpar as character
	
	Default cIniEsoc := ""
	
	nI := 0
	nX := 0
	nStusPend  := 1
	cLayFilpar := ""
	
	(cAliasEvt)->(dbGoTop())
	
	While (cAliasEvt)->(!Eof())
	
		cLayout   := AllTrim((cAliasEvt)->XEVENTO)
		cAliasLay := (cAliasEvt)->XALIAS
		cCmpTrab  := (cAliasEvt)->XCMPTRAB
		cCmpData  := (cAliasEvt)->XCMPDATA
		cTipoEvt  := (cAliasEvt)->XTIPOEVT
		
		cLayFilpar := TafMonPFil(cAliasLay)
		
		cQry := " SELECT COUNT(*) QTDPEND " 
		cQry += " FROM " + RetSqlName(cAliasLay) + " " + cAliasLay
		If cAliasLay <>  "C9V"
			cQry += " INNER JOIN " + RetSqlName("C9V") + " ON " + cAliasLay + "_FILIAL = C9V_FILIAL AND " + cCmpTrab + " = C9V_ID " 
		EndIf
		
		If cLayout == "S-2200" 
	    	cQry += " INNER JOIN " + RetSqlName("CUP") + " CUP ON C9V_FILIAL = CUP_FILIAL "
			cQry += " AND C9V_ID = CUP_ID "
			cQry += " AND C9V_VERSAO = CUP_VERSAO "
			cQry += " AND CUP.D_E_L_E_T_ <> '*' "
			cQry += TafMonPVinc(cIniEsoc,cVerSchema,cLayout,,,cTipoEvt)
		EndIf
		
		cQry += " WHERE " 
		cQry += " ( " + cAliasLay + "_STATUS IN (" + cStatus + ") "
		cQry += " AND " + cAliasLay + "_STATUS <> '" + AllTrim(Str(STATUS_TRANSMITIDO_OK[1])) + "'"
		cQry += " AND " + cAliasLay + "_STATUS <> '" + AllTrim(Str(STATUS_EXCLUSAO_OK[1])) + "')"
		
		If cTipoEvt == EVENTOS_MENSAIS[2] .Or. cAliasLay $ "CMJ"  
			cQry += " AND ( "
			cQry += " (" + cAliasLay + "_INDAPU = '1' " 
			cQry += " AND " + cCmpData + " >= '" + AnoMes(paramDataInicial) + "'" 
			cQry += " AND " + cCmpData + " <= '" + AnoMes(paramDataFim) + "')"
			cQry += " OR (" + cAliasLay + "_INDAPU = '2' " 
			cQry += " AND " + cCmpData +  " BETWEEN '" + AllTrim(Str(Year(paramDataInicial))) + "' AND '" + AllTrim(Str(Year(paramDataFim))) + "')" 
			cQry += ")"				
		ElseIf cTipoEvt == EVENTOS_EVENTUAIS[2] .And. !Empty(AllTrim(cCmpData)) .And. cAliasLay != "CMJ" 
			cQry += " AND " + cCmpData + " >= '" + DtoS(paramDataInicial) + "'" 
			cQry += " AND " + cCmpData + " <= '" + DtoS(paramDataFim) + "'"
		EndIf
		
		If cAliasLay $ "C9V|C91|"
			cQry += " AND " + cAliasLay + "_NOMEVE = '" + StrTran(cLayout,"-","") + "'"	
			If cTipoEvt == EVENTOS_EVENTUAIS[2]
				cQry += "AND  C9V_CADINI = '2'
			EndIf
		EndIf
		
		If cLayout = "S-2300" 
			cQry +=  TafMonPSVinc(cIniEsoc,cVerSchema,cLayout) 
		EndIf
		
		If cAliasLay ==  "CM6"
			cQry+= " AND ("
			cQry+= TafMonPAfast(cVerSchema)
			
			If paramVisao == 2  
				cQry+= " AND CM6_FILIAL = '"   + (cAliasTrb)->C9V_FILIAL 		+ "'"
				cQry+= " AND " + cCmpTrab  	   + " = '" + (cAliasTrb)->C9V_ID	+ "')" 
			Else
				cQry+= ")"
			EndIf 			
		EndIf
		
		If paramVisao == 2 
			cQry += " AND " + cAliasLay + "_FILIAL ='" + (cAliasTrb)->C9V_FILIAL +  "'"
			cQry += " AND " + cCmpTrab  	   + " = '" + (cAliasTrb)->C9V_ID	+ "'" 	
		Endif
		
        If TafColumnPos( cAliasLay + "_STASEC" )
        	cQry += " AND (" + cAliasLay + "_ATIVO = '1' OR " +cAliasLay + "_STASEC = 'E' )" 
        Else
        	cQry += " AND " + cAliasLay + "_ATIVO = '1' "
        EndIf
		
		cQry += " AND " + cAliasLay + "_EVENTO <> 'E'"
	  	cQry += " AND " + cAliasLay + "_FILIAL IN (" 
	  	cQry += cLayFilpar
	  	cQry += ")
	  	cQry += " AND " + cAliasLay + ".D_E_L_E_T_ <> '*' "
		
		TCQuery cQry New Alias "AliasPend"
		
		//MemoWrite("D:\memowrite\Count_" + cLayout + ".txt", cQry )
		If AliasPend->QTDPEND == 0
			nStusPend := 2
		EndIf
		AliasPend->(dbCloseArea())
		
		If nStusPend == 2
			//Só gravo quando NÃO tiver pendencia por que por default o campo PENDENTE é igual a 1 - Com Pendencia
			RecLock((cAliasEvt),.F.)
			(cAliasEvt)->PENDENTE := nStusPend
			(cAliasEvt)->(MsUnlock())
		EndIf
		
		nStusPend  := 1
		(cAliasEvt)->(dbSkip())
	EndDo
	(cAliasEvt)->(dbGoTop())
	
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

Local nStatus	as numeric
Local nPos 	as numeric

Default cCampo	:= ""
Default nItem		:= 0

nStatus := 0
nPos    := 0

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

Local cAlias		as char
Local cMark		as char
Local nRecno		as numeric
Local nLenRegs	as numeric

Private lMarkAll	as logical

Default nRegSelTrb := 0
Default nRegSelEvt := 0

cAlias	  	:= oMarkEvt:Alias()
cMark	  	:= oMarkEvt:Mark()
nRecno	  	:= (cAlias)->(Recno())
nLenRegs	:= 0

lMarkAll	:= .T.

If nRegSelTrb > 0
	MsgAlert("Retirar a Seleção do Browse Trabalhador para realizar a marcação do Browse Eventos")
Else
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
EndIf

Return()
