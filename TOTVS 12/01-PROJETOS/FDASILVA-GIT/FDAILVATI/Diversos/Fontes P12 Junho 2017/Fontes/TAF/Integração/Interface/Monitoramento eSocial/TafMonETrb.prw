#INCLUDE 'PROTHEUS.CH'
#INCLUDE "TOPCONN.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "TAFCSS.CH"
#INCLUDE "TAFMONDEF.CH"
#INCLUDE "TAFMONTES.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} TafMonETrb
Cria Browse dos eventos relacionados ao trabalhador

@author evandro.oliveira
@since 26/02/2016
@version 1.0
@param oPanel, objeto, (Objeto que o browse será criado.)
@param lRefresh, ${param_type}, (Indica que o Browse deve ser atualizado)
@param aChecks, array, (array com os status normalizados)
@param nRegSelTrb, numerico, (Contador de Itens selecionados no browse trabalhador)
@param nRegSelEvt, numerico, (Contador de Itens selecionados no browse eventos)
@return ${Nil}
@obs Na Atualização do browse ele se baseia no evento posicionado no browse 
dos eventos periódicos e não periódicos
/*/
//---------------------------------------------------------------------
Function TafMonETrb(oPanel, lRefresh, aChecks, nRegSelTrb, nRegSelEvt)

Local cQry 		as char
Local aStruTrb 	as array
Local aCampos 	as array
Local aColsTrb	as array
Local aAuxEvt		as array
Local nX 			as numeric
Local aCmpTrab	as array
Local aFiltro		as array
Local aSeek		as array
Local aStru		as array
Local cMsgPend	as char
Local cMsgSPend 	as char
Local nLinBrw		as numeric
Local nMark	 	as numeric
Local cMsg			as char
Local cAlsTrb 	as char

Default oPanel		:= Nil
Default lRefresh		:= .F.	
Default aChecks		:= {}
Default nRegSelTrb	:= 0
Default nRegSelEvt	:= 0

cQry 		:= ""
aStruTrb 	:= {}
aCampos 	:= {}
aColsTrb	:= {}
aAuxEvt	:= {}
nX 			:= 0
aCmpTrab	:= {}
aFiltro	:= {}
aSeek		:= {}
aStru		:= {}
cMsgPend	:= ""
cMsgSPend 	:= ""
nLinBrw	:= 0
nMark		:= 0
cMsg	  	:= ""
cAlsTrb	:= ""


aCmpTrab	:= {"C9V_FILIAL","C9V_NOME","C9V_MATRIC","C9V_CPF","C9V_ID"}
aAuxEvt 	:= IIf(paramVisao == 1,TAFRotinas( AllTrim((cAliasEvt)->XEVENTO) ,4,.F.,2),{}) 

aAdd(aStru,{ "C9V_OK"   	 	, "C",  02, 0})
aAdd(aStru,{ "RECNO"   	 	, "N",  06, 0})
aAdd(aStru,{ "C9V_FILIAL"  	, GetSx3Cache("C9V_FILIAL" 		,"X3_TIPO"),GetSx3Cache("C9V_FILIAL"		,"X3_TAMANHO"), 0})
aAdd(aStru,{ "VLRSTATUS"  	, "N",  16, 0})
aAdd(aStru,{ "C9V_MATRIC"	, GetSx3Cache("C9V_MATRIC"	,"X3_TIPO"),GetSx3Cache("C9V_MATRIC"	,"X3_TAMANHO"), 0})
aAdd(aStru,{ "C9V_CPF"  		, GetSx3Cache("C9V_CPF"	 	,"X3_TIPO"),GetSx3Cache("C9V_CPF"		,"X3_TAMANHO"), 0})
aAdd(aStru,{ "C9V_NOME"  	, GetSx3Cache("C9V_NOME"		,"X3_TIPO"),GetSx3Cache("C9V_NOME"		,"X3_TAMANHO"), 0})
aAdd(aStru,{ "C9V_ID"  		, GetSx3Cache("C9V_ID" 		,"X3_TIPO"),GetSx3Cache("C9V_ID"		,"X3_TAMANHO"), 0})
aAdd(aStru,{ "C9V_NOMEVE"  	, GetSx3Cache("C9V_ID" 		,"X3_TIPO"),GetSx3Cache("C9V_ID"		,"X3_TAMANHO"), 0})

If (!lRefresh)	

	cArqTrb := CriaTrab(aStru,.T.)
	dbUseArea(.T.,__LocalDriver,cArqTrb,(cAliasTrb),.F.)
	For nX:= Len(aCmpTrab) To 1 Step -1
		&('cArqTrb' + AllTrim(Str(nX))) := CriaTrab(Nil,.F.)
		IndRegua((cAliasTrb),&('cArqTrb' + AllTrim(Str(nX))),aCmpTrab[nX])
	Next nX
	
	For nX := 1 To Len( aCmpTrab )
		DBSetIndex( &( "cArqTrb" + AllTrim( Str( nX ) ) ) + OrdBagExt() )
	Next nX
	
	FFillBrow(aClone(aStru),aAuxEvt,aCmpTrab)
	/*+-------------------------------+
	  | Cria colunas para o Browse    | 
	  +--------------------------------+*/
	cMsgPend := IIf(paramVisao == 2,STR0150,STR0148)//"1-Com pendências"#"1-Com pendência"
	cMsgSPend := IIf(paramVisao == 2,STR0151,STR0149)//"2-Sem pendências"#"2-Sem pendência"
	
	aAdd(aColsTrb,FWBrwColumn():New())
	aColsTrb[1]:SetTitle('Status')
	aColsTrb[1]:SetData({||IIf( (cAliasTrb)->VLRSTATUS == 1 ,cMsgPend,cMsgSPend)})	

	aColsTrb[1]:SetSize(15)
	aColsTrb[1]:SetDecimal( 0 )
	aColsTrb[1]:SetPicture("")		
	aColsTrb[1]:SetDoubleClick( {||FWMsgRun( ,{|| FopenPnTrab( (cAliasTrb)->RECNO, (cAliasTrb)->C9V_FILIAL, aChecks, "S-"+Substr((cAliasTrb)->C9V_NOMEVE,2,4)) },STR0079,STR0156)} )	//'Trabalhador'#'Abrindo Painel do Trabalhador'	
		
	aAdd(aFiltro	,{"VLRSTATUS",STR0112,'N',1,0,""}) //'Status'


	For nX := 1 To Len(aCmpTrab)
		aAdd(aColsTrb,FWBrwColumn():New())
		aColsTrb[Len(aColsTrb)]:SetTitle(RTrim(GetSx3Cache(aCmpTrab[nX],"X3_TITULO")))
		aColsTrb[Len(aColsTrb)]:SetData(&("{||" + aCmpTrab[nX] + "}"))	
		aColsTrb[Len(aColsTrb)]:SetSize(GetSx3Cache(aCmpTrab[nX],"X3_TAMANHO"))
		aColsTrb[Len(aColsTrb)]:SetDecimal( 0 )
		aColsTrb[Len(aColsTrb)]:SetPicture(GetSx3Cache(aCmpTrab[nX],"X3_PICTURE"))
		aColsTrb[Len(aColsTrb)]:SetDoubleClick( {||FWMsgRun(,{||FopenPnTrab( (cAliasTrb)->RECNO, (cAliasTrb)->C9V_FILIAL, , "S-"+Substr((cAliasTrb)->C9V_NOMEVE,2,4)) },STR0079,STR0156)}  )//'Trabalhador'#'Abrindo Painel do Trabalhador'
		
		aAdd(aFiltro	,{aCmpTrab[nX];
						,RTrim(GetSx3Cache(aCmpTrab[nX],"X3_TITULO"));
					 	,GetSx3Cache(aCmpTrab[nX],"X3_TIPO");
					 	,GetSx3Cache(aCmpTrab[nX],"X3_TAMANHO");
					 	,0;
					 	,"@!"})

		aAdd(aSeek	,{RTrim(GetSx3Cache(aCmpTrab[nX],"X3_TITULO"));
					,{{'';
					,GetSx3Cache(aCmpTrab[nX],"X3_TIPO");
					,GetSx3Cache(aCmpTrab[nX],"X3_TAMANHO");
					,0;
					,aCmpTrab[nX];
					,"@!"}}})			 			 	
	Next nX 
	
	oPanTrb  := TPanel():New(00,00,"",oPanel,,.F.,.F.,,,10,20,.F.,.F.)
	oPanTrb:Align := CONTROL_ALIGN_ALLCLIENT
	oPanTrb:setCSS(QLABEL_AZUL_A)

	oMarkTrb := FWMarkBrowse():New()  
	oMarkTrb:SetAlias(cAliasTrb)
	oMarkTrb:SetColumns(aColsTrb)
	If (paramEtvPeriodicos .Or. paramEtvNaoPeriodicos) .And. paramVisao == 2
		oMarkTrb:SetChange({||FWMsgRun(oPanelEvt,{||TafMonEPer(,.T.,aChecks,@nRegSelTrb,@nRegSelEvt)}) })
	EndIf
	oMarkTrb:SetFieldMark("C9V_OK")
	oMarkTrb:SetDescription(STR0079) //Trabalhador 
	oMarkTrb:DisableDetails()
	oMarkTrb:oBrowse:SetUseFilter(.T.)
	oMarkTrb:oBrowse:SetDBFFilter() 
	oMarkTrb:oBrowse:SetFieldFilter(aFiltro)
	oMarkTrb:oBrowse:SetSeek(.T.,aSeek)
	oMarkTrb:bMark  := {||FCountMark(nRegSelEvt,@nRegSelTrb)}  
	oMarkTrb:SetValid( {|| FPerAcess(cAlsTrb,"S-"+Substr((cAliasTrb)->C9V_NOMEVE,2,4),@cMsg,@nMark)} ) //Valida a permissão de acesso
	oMarkTrb:SetAllMark({||FMarkAll(@nRegSelTrb)})
	oMarkTrb:Activate(oPanTrb)
	cAlsTrb := oMarkTrb:Alias()

	
ElseIf !Empty(oMarkTrb)

	nLinBrw := oMarkTrb:oBrowse:nAt
	dbSelectArea((cAliasTrb))
	ZAP
	FFillBrow(aClone(aStru),aAuxEvt,aCmpTrab)
	oMarkTrb:GoTo(nLinBrw)
	oMarkTrb:Refresh(.T.)
	nRegSelTrb := 0
EndIf

Return Nil
//---------------------------------------------------------------------
/*/{Protheus.doc} FFillBrow
Realiza consulta para aBrowse do Trabalhador
e alimenta o arquivo de trabalho.

@author evandro.oliveira
@since 16/02/2016
@version 1.0
@param aCmpsGrv, array, (Campos do arquivo de trabalho)
@param cStatus, caracter, (Range de Status para o filtro da consulta)
@param aCmpTrab, array, (array com campos para o Select da consulta)
@return ${Nil}
/*/
//---------------------------------------------------------------------
Static Function FFillBrow(aCmpsGrv, aAuxEvt, aCmpTrab)

Local cQryStus	as char
Local cAuxQry	  	as char
Local cAuxSts	  	as char
Local nX,nZ,nY	as numeric
Local cQry		  	as char
Local lVirgula  	as logical
Local aFilSts    	as array
Local nInd		  	as numeric

Default aCmpsGrv	:= {}
Default aAuxEvt	:= {}		
Default aCmpTrab	:=	{}

cQryStus	:= ""
cAuxQry	:= ""
cAuxSts	:= ""
nX		  	:= 0
nZ        	:= 0
nY        	:= 0
cQry	  	:= ""
lVirgula  	:= .F.
aFilSts   	:= {}
nInd	  	:= 0


aAdd(aFilSts,{paramStsNaoProcessados,STATUS_NAO_PROCESSADO[1]})
aAdd(aFilSts,{paramStsValidos,STATUS_VALIDO[1]})		 		
aAdd(aFilSts,{paramStsInvalidos,STATUS_INVALIDO[1]})			 
aAdd(aFilSts,{paramStsSemRetorno,STATUS_SEM_RETORNO_GOV[1]})			
aAdd(aFilSts,{paramStsConsistente,STATUS_TRANSMITIDO_OK[1]})		 	
aAdd(aFilSts,{paramStsInconsistente,STATUS_INCONSISTENTE[1]})

//Retiro o campo MARK
aCmpsGrv := aDel(aCmpsGrv,1)
aCmpsGrv := aSize(aCmpsGrv,Len(aCmpsGrv)-1)	

For nX := 1 To Len(aFilSts)
	If aFilSts[nX][1]
		IIf (lVirgula,cAuxSts += ",",)
			cAuxSts += IIf(aFilSts[nX][2] == STATUS_NAO_PROCESSADO[1], "' '" , + "'" + AllTrim(Str(aFilSts[nX][2])) + "'")
		lVirgula := .T.
	EndIf
Next nX 
lVirgula := .F.

If paramVisao == 2 .Or. (paramVisao == 1  .And. !Empty(aAuxEvt[11])) 
	
	If (paramVisao == 1  .And. !Empty(aAuxEvt[11]))
		cQry := " SELECT DISTINCT '' C9V_OK, C9V.R_E_C_N_O_ RECNO, " + aAuxEvt[3] + "_STATUS VLRSTATUS, C9V_NOMEVE " 
		For nX := 1 To Len(aCmpTrab)
			cQry += "," + aCmpTrab[nX] + " " 
		Next nX
		cQry += " FROM " + RetSqlName("C9V") + " C9V "

		If aAuxEvt[3] <> "C9V"
	   		cQry += " INNER JOIN " + RetSqlName(aAuxEvt[3]) + " " + aAuxEvt[3] + " ON " + aAuxEvt[11] + " = C9V_ID AND " + aAuxEvt[3] + "_FILIAL = C9V_FILIAL "
	   		If  aAuxEvt[12] == EVENTOS_MENSAIS[2]
				cQry += " AND " + aAuxEvt[3] + "_PERAPU >= '" + AnoMes(paramDataInicial) + "'" 
				cQry += " AND " + aAuxEvt[3] + "_PERAPU <= '" + AnoMes(paramDataFim) + "'"
	   		EndIf
	   		cQry += " AND " + aAuxEvt[3] + "_ATIVO = '1' "
	   		If aAuxEvt[3] == "C91"
	   			cQry += " AND C91_NOMEVE = '" + StrTran(aAuxEvt[4],"-","") + "' "
	   		EndIf
	   		cQry += " AND "+ aAuxEvt[3]+ "_FILIAL IN (" 
		  	nZ := 0
		  	For nY := 1 To Len(paramFiliais)
		  		If nZ = 0
			  		If paramFiliais[nY][1]
				  		cQry += "'" + xFilial(aAuxEvt[3],paramFiliais[nY][2]) + "'"
				  		nZ++		
			  		EndIf
			  	Else
			  		If paramFiliais[nY][1]
			  			cQry += ",'" + xFilial(aAuxEvt[3],paramFiliais[nY][2]) + "'"
			  		EndIf
			  	EndIf
		  	Next
		  	cQry += ") "

	   		cQry += " AND " + aAuxEvt[3] + ".D_E_L_E_T_ <> '*' " 
	   		cQry += " AND " + aAuxEvt[3] + "_STATUS IN (" + cAuxSts + ") "
	   			   		
	   	Else
	   		cAuxQry := " AND C9V_NOMEVE = '" + StrTran(aAuxEvt[4],"-","") + "'"	
	   	EndIf

		cQry += " WHERE C9V_ATIVO = '1' "
		cQry += " AND C9V.D_E_L_E_T_ <> '*' " 
		
		If paramEtvIniciais .And. !paramEtvNaoPeriodicos
			cQry += " AND C9V_NOMEVE = 'S2100' "
		Else
			cQry += cAuxQry
			cAuxQry := ""
		EndIf			

		cQry += "   AND C9V.C9V_FILIAL IN (" 
		nZ := 0
	  	For nY := 1 To Len(paramFiliais)
	  		If nZ = 0
		  		If paramFiliais[nY][1]
			  		cQry += "'" + xFilial('C9V',paramFiliais[nY][2]) + "'"
			  		nZ++		
		  		EndIf
		  	Else
		  		If paramFiliais[nY][1]
		  			cQry += ",'" + xFilial('C9V',paramFiliais[nY][2]) + "'"
		  		EndIf
		  	EndIf
	  	Next
	  	cQry += ") ORDER BY C9V_FILIAL, C9V_CPF, C9V_MATRIC " 
	  	
	Else
	
		cQry := " SELECT '' C9V_OK, C9V.R_E_C_N_O_ RECNO, C9V_NOMEVE "

		For nX := 1 To Len(aRotESoc)
			If aRotESoc[nX][12] $ EVENTOS_EVENTUAIS[2]+EVENTOS_MENSAIS[2] .And. !Empty(aRotESoc[nX][11]) .And. TAFAlsInDic(aRotESoc[nX][3])  
				
				If !Empty(cQryStus)
					cQryStus += " UNION ALL " 
				EndIf
					
				cQryStus += " SELECT COUNT (" + aRotESoc[nX][11] + " ) NREGS "
				cQryStus += " FROM " + RetSqlName(aRotESoc[nX][3]) + " WHERE " + aRotESoc[nX][11] + " = C9V.C9V_ID " 
				cQryStus += " AND " + aRotESoc[nX][3]  + "_ATIVO = '1' AND D_E_L_E_T_ <> '*' "  			
				cQryStus += " AND "+ aRotESoc[nX][3]+ "_FILIAL IN (" 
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
				cQryStus += " AND " + aRotESoc[nX][3] + "_STATUS <> '" + AllTrim(Str(STATUS_TRANSMITIDO_OK[1])) + "'"
		   		If  aRotESoc[nX][12] == EVENTOS_MENSAIS[2]
					cQryStus += " AND " + aRotESoc[nX][3] + "_PERAPU >= '" + AnoMes(paramDataInicial) + "'" 
					cQryStus += " AND " + aRotESoc[nX][3] + "_PERAPU <= '" + AnoMes(paramDataFim) + "'"
		   		EndIf

				If aRotESoc[nX][3] == "C9V"
					cQryStus += " AND C9V_NOMEVE = '" + StrTran(aRotESoc[nX][4],"-","") + "'"
					cQryStus += " AND C9V_ATIVO = '1' "
				EndIf
				
			EndIf
		Next nX
		
		cQryStus :=  " , (SELECT SUM(NREGS) NEVENTOS FROM (" + cQryStus
		cQryStus +=  " ) TBL) VLRSTATUS "
		cQry += cQryStus 
			
		For nX := 1 To Len(aCmpTrab)
			cQry += "," + aCmpTrab[nX] + " " 
		Next nX
		cQry += " FROM " + RetSqlName("C9V") + " C9V "
		cQry += " WHERE C9V_ATIVO = '1' "
		cQry += " AND C9V.D_E_L_E_T_ <> '*' " 
		
		If paramEtvIniciais .And. !paramEtvNaoPeriodicos
			cQry += " AND C9V_NOMEVE = 'S2100' "
		EndIf
		
		cQry += " AND C9V_STATUS IN (" + cAuxSts + ") "
		cQry += "   AND C9V.C9V_FILIAL IN (" 
		nZ := 0
	  	For nY := 1 To Len(paramFiliais)
	  		If nZ = 0
		  		If paramFiliais[nY][1]
			  		cQry += "'" + xFilial('C9V',paramFiliais[nY][2]) + "'"
			  		nZ++		
		  		EndIf
		  	Else
		  		If paramFiliais[nY][1]
		  			cQry += ",'" + xFilial('C9V',paramFiliais[nY][2]) + "'"
		  		EndIf
		  	EndIf
	  	Next
	  	cQry += ") "
		cQry += " AND C9V.C9V_NOMEVE <> 'TAUTO' "
		cQry += cAuxQry
		
		cAuxQry := ""
	EndIf
	cQry := ChangeQuery(cQry)
EndIf

If !Empty(AllTrim(cQry))

	TCQuery cQry New Alias "AliasTemp"
	While AliasTemp->(!Eof())
		
		cTrab := AliasTemp->( C9V_FILIAL + C9V_CPF + C9V_MATRIC)
		
		RecLock((cAliasTrb),.T.)
		If paramVisao == 1
			aEval(aCmpsGrv,{|cCampo|(cAliasTrb)->&(cCampo[1]) := IIf(cCampo[1] == "VLRSTATUS",IIf(AllTrim(AliasTemp->&(cCampo[1])) != AllTrim(Str(STATUS_TRANSMITIDO_OK[1])),1,2),AliasTemp->&(cCampo[1]))})
		Else
			aEval(aCmpsGrv,{|cCampo|(cAliasTrb)->&(cCampo[1]) := IIf(cCampo[1] == "VLRSTATUS",IIf(AliasTemp->&(cCampo[1])>0,1,2),AliasTemp->&(cCampo[1]))})
		EndIF
		(cAliasTrb)->(MsUnlock())
		
		while cTrab == AliasTemp->( C9V_FILIAL + C9V_CPF + C9V_MATRIC)
			AliasTemp->(dbSkip())
		enddo
	EndDo
	
	AliasTemp->(dbCloseArea())
EndIf

Return (Nil)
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

If !Empty((cAliasTrb)->C9V_OK)
	
	If nRegSelEvt > 0
		MsgAlert("Retirar a Seleção do Browse Eventos para realizar a marcação do Browse Trabalhador")
		//Retiro a Marcação do Item por que o mesmo já recebeu a marca do sistema.
		If RecLock(cAliasTrb,.F.)
			(cAliasTrb)->C9V_OK := "  "
			(cAliasTrb)->(MsUnlock())
		EndIf
	EndIf
	nRegSelTrb++

Else
	nRegSelTrb--
EndIf
	
	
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

cAlias	  	:= oMarkTrb:Alias()
cMark	  	:= oMarkTrb:Mark()
nRecno	  	:= (cAlias)->(Recno())
nLenRegs	:= 0

lMarkAll	:= .T.

(cAlias)->(dbGoTop())
While (cAlias)->(!Eof())
	If RecLock(cAlias,.F.)
		(cAlias)->C9V_OK := Iif((cAlias)->C9V_OK == cMark, "  ", cMark)
		(cAlias)->(MsUnlock())
	EndIf
	nLenRegs++
	(cAlias)->(dbSkip())
EndDo

(cAlias)->(dbGoTo(nRecno))
oMarkTrb:Refresh()

nRegSelTrb := nLenRegs - nRegSelTrb

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} FopenPnTrab

Função genérica para abertura do painel de trabalhador
@param		nRecnoPn    - Recno de abertura do cadastro
@param 		cFilPn      - Filial para abertura do painel 
@param 		aChecks 	- 
@param 		cEvePn 		- Evento

@Return	Nil
@Author	Evandro dos Santos 
@Since		10/03/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FopenPnTrab( nRecnoPn, cFilPn, aChecks, cEvePn )

Default nRecnoPn	:= 0
Default cFilPn	:= ""	
Default aChecks	:= {}
Default cEvePn	:= ""

//Verifico se o usuário corrente tem acesso a rotina
If FPerAcess(,Alltrim(cEvePn))

	If !('AUTO' $ cEvePn)
		FeSocCallV('TAFAPNFUNC',nRecnoPn,4,,cFilPn )
		
		If Len( aChecks ) > 0
			TafMonEPer(,.T.,aChecks)
			TafMonETrb(,.T.,aChecks)
		EndIf 
	Else
		MsgAlert( STR0190 ) //"Para trabalhador cuja categoria não está sujeita ao evento de admissão ou ao evento de início de 'Trabalhador Sem Vínculo' não é possível abrir o painel do trabalhador pois não podem existir eventos vinculados a ele."
	Endif 
	
EndIf	
	
Return 
