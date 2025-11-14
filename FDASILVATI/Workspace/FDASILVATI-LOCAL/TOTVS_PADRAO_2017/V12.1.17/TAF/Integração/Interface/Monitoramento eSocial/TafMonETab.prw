#INCLUDE 'PROTHEUS.CH'
#INCLUDE "TOPCONN.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "TAFCSS.CH"
#INCLUDE "TAFMONDEF.CH"
#INCLUDE "TAFMONTES.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} TafMonETab
Browse dos Eventos de Tabelas e-Social

@author evandro.oliveira
@since 26/02/2016
@version 1.0
@param oPanel, objeto, (Objeto que o Browse será criado.)
@param lRefresh, logico, (Indica que o browse deve ser atualizado )
@param aChecks, array, (Contem informações dos status selecionados na tela de parâmetros)
@param oMBrwTabs, objeto, (Browse dos regsitros de tabela)
@param lTempTable - Verifica se o build em execução permite a utilização de tabelas 
	   temporarias no banco de dados.
@return ${Nil}
/*/
//---------------------------------------------------------------------
Function TafMonETab(oPanel, lRefresh, aChecks, oMBrwTabs,lTempTable)

Local aStru    	as array
Local aHeadTab 	as array
Local aFiltro  	as array
Local nZ       	as numeric
Local nStatus  	as numeric
Local cCmpAux  	as char
Local cStsAux  	as char
Local lVirgula 	as logical
Local nTotal   	as numeric
Local aSeek    	as array
Local nLinBrw  	as numeric
Local nMark	 	as numeric
Local cMsg			as char
Local cAliasTrb 	as char
Local cErroSQL		as char

Default oPanel	   := Nil
Default lRefresh   := .F.  
Default aChecks	   := {}
Default oMBrwTabs  := Nil
Default lTempTable := .F.

aStru    	:= {}
aHeadTab 	:= {}
aFiltro  	:= {}
nZ       	:= 0
nStatus  	:= 0
cCmpAux  	:= ''
cStsAux  	:= ""
lVirgula 	:= .F.
nTotal   	:= 0
aSeek    	:= {}
nLinBrw  	:= 0
nMark		:= 0
cMsg	  	:= ""
cAliasTrb	:= ""
cErroSQL	:= ""

If !lRefresh

	/*+-------------------------------------------+
	  | Cria estrutura para o arquivo de trabalho | 
	  +--------------------------------------------+*/	
	aAdd(aStru,{ "MARK"   	, "C",  002, 0})
	aAdd(aStru,{ "XEVENTO"  , "C",  060, 0})

	aAdd(aStru,{"REGINVLD"	, "N",  010, 0})
	aAdd(aStru,{"REGSRET"	, "N",  010, 0})
	aAdd(aStru,{"REGVALID"	, "N",  010, 0})
	aAdd(aStru,{"REGNPROC"	, "N",  010, 0})
	aAdd(aStru,{"REGINCOS"	, "N",  010, 0})
	aAdd(aStru,{"REGCONST"	, "N",  010, 0})
	
	aAdd(aStru,{ "TOTAL" 	, "N",  010, 0})
	
	/*+-------------------------------+
	  | Cria colunas para o Browse    | 
	  +-------------------------------+*/	
    aAdd(aHeadTab,FWBrwColumn():New())
    aHeadTab[Len(aHeadTab)]:SetData( {||AllTrim((cAliasTab)->XEVENTO) } )
    aHeadTab[Len(aHeadTab)]:SetTitle(STR0111) //Evento 
    aHeadTab[Len(aHeadTab)]:SetSize(50) 
    aHeadTab[Len(aHeadTab)]:SetDecimal(0)
    aHeadTab[Len(aHeadTab)]:SetPicture("@!") 
    aHeadTab[Len(aHeadTab)]:SetAlign(1)
    aAdd(aFiltro,{"XEVENTO"  ,STR0111,"C",60,0,"@!"}) //Evento
     
	For nZ := 1 To Len(aChecks)
		If aChecks[nZ][1]
		   	aAdd(aHeadTab,FWBrwColumn():New())
		   	aHeadTab[Len(aHeadTab)]:SetData( &("{||"+ aChecks[nZ][2]+ "}") )
		   	aHeadTab[Len(aHeadTab)]:SetTitle(aChecks[nZ][3]) 
		   	aHeadTab[Len(aHeadTab)]:SetSize(10) 
		   	aHeadTab[Len(aHeadTab)]:SetDecimal(0) 
	    	aHeadTab[Len(aHeadTab)]:SetType("N")
		  	aHeadTab[Len(aHeadTab)]:SetAlign(0)
		  	aHeadTab[Len(aHeadTab)]:SetDoubleClick( &("{|oColl|IIf((cAliasTab)->&(aChecks[" + AllTrim(Str(nZ)) + "][2]) > 0,FWMsgRun(,{|oColl|TafMonDet(oColl,aChecks[" + AllTrim(Str(nZ)) + "][4] ,(aChecks[" + AllTrim(Str(nZ)) + "][3]),Substr((cAliasTab)->XEVENTO,1,6),,,,,,'Tabelas'),TafMonETab(,.T.,aChecks,oMBrwTabs)},'" + STR0084 +"','" +STR0157 +"'),.F.)}"))  //'Detalhamento'#'Consultando Registros no TSS'
		
			IIf (lVirgula,cStsAux += ",",lVirgula := .T.)
			cStsAux += "'" + IIf(aChecks[nZ][4] == STATUS_NAO_PROCESSADO[1], "  ",AllTrim(Str(aChecks[nZ][4])) ) + "'"
			aAdd(aFiltro,{aChecks[nZ][2]  ,aChecks[nZ][3],"N",10,0,""})

		EndIf
	Next nZ        
	
	aAdd(aHeadTab,FWBrwColumn():New())
   	aHeadTab[Len(aHeadTab)]:SetData( {||(cAliasTab)->TOTAL } )
   	aHeadTab[Len(aHeadTab)]:SetTitle(STR0158) //'Total de Registros'
   	aHeadTab[Len(aHeadTab)]:SetSize(10) 
   	aHeadTab[Len(aHeadTab)]:SetDecimal(0)
   	aHeadTab[Len(aHeadTab)]:SetType("N")
   	aHeadTab[Len(aHeadTab)]:SetAlign(0)
   	aHeadTab[Len(aHeadTab)]:SetDoubleClick( {|oColl|FWMsgRun(,{|oColl|TafMonDet(oColl,cStsAux,STR0159,Substr((cAliasTab)->XEVENTO,1,6))},STR0084,STR0157) } ) //''TODOS'#Detalhamento'#'Consultando Registros no TSS'
	aAdd(aFiltro,{"TOTAL"  ,STR0158,"N",10,0,"@!"}) //Total de Registros
	
	/*+---------------------------------------+
	  | Cria e preenche arquivo de Trabalho   | 
	  +---------------------------------------+*/	
	If lTempTable

		cArqTabls := FWTemporaryTable():New(cAliasTab)
		cArqTabls:SetFields(aStru)
		cArqTabls:AddIndex("I1",{"XEVENTO"}) 
		cArqTabls:Create()

	Else 

		cArqTabls := CriaTrab(aStru,.T.)
		dbUseArea(.T.,__LocalDriver,cArqTabls,cAliasTab,.F.)
		IndRegua((cAliasTab),cArqTabls,"XEVENTO")
		
	EndIf 

	FFillBrow(aChecks)

	/*+-------------------------+
	  | Cria e ativa o Browse   | 
	  +-------------------------+*/	
	oPGerTb := TPanel():New(00,00,"",oPanel,,.F.,.F.,,,10,oPanel:NCLIENTHEIGHT * 0.50,.F.,.F.) 
	oPGerTb:Align = CONTROL_ALIGN_ALLCLIENT
	If !(GetRemoteType() == REMOTE_HTML)
		oPGerTb:setCSS(QLABEL_AZUL_A)
	EndIf

	aAdd( aSeek, {STR0111,{{ "", "C", 6, 0, "XEVENTO","@!", }}}) //Eventos
	
	oMBrwTabs := FWMarkBrowse():New()
	oMBrwTabs:SetAlias(cAliasTab)
	oMBrwTabs:oBrowse:SetFieldFilter(aFiltro)
	oMBrwTabs:SetColumns(aHeadTab)
	oMBrwTabs:SetFieldMark("MARK")
	oMBrwTabs:SetValid( {|| FPerAcess(cAliasTrb,Substr((cAliasTab)->XEVENTO,1,6),@cMsg,@nMark)} ) //Valida a permissão de acesso
	oMBrwTabs:SetDescription(STR0160 +" / " + STR0168) //'Eventos de Tabelas'
	oMBrwTabs:DisableDetails()
	oMBrwTabs:SetUseFilter( .T. )
	oMBrwTabs:oBrowse:SetDBFFilter()
	oMBrwTabs:SetSeek(.T.,aSeek)
	oMBrwTabs:SetAllMark({||FMarkAll(oMBrwTabs)})
	oMBrwTabs:Activate(oPGerTb)
	cAliasTrb := oMBrwTabs:Alias()
	//Força o posicionamento do primeiro registro
	oMBrwTabs:GoTo(1)
	
Else

	nLinBrw := oMBrwTabs:oBrowse:nAt

	If FindFunction("TafMEraseTrab")
		TafMEraseTrab(cArqTabls,lTempTable,cAliasTab)
	EndIf 

	FFillBrow(aChecks)
	oMBrwTabs:GoTo(nLinBrw)
	oMBrwTabs:Refresh(.T.)

EndIf
	 
Return NIL 

//---------------------------------------------------------------------
/*/{Protheus.doc} FFillBrow
Realiza consulta para aBrowse Eventos Iniciais (Tabelas)
e alimenta o arquivo de trabalho.

@author evandro.oliveira
@since 16/02/2016
@version 1.0
@param aChecks, array, (Contem informações dos status selecionados na tela de parâmetros)
@return ${Nil}
/*/
//---------------------------------------------------------------------
Static Function FFillBrow( aChecks )

Local cQry		as character
Local cTAFKEY	as character
Local nX		as numeric
Local nY		as numeric
Local nI		as numeric
Local nTotal	as numeric
Local aTAFKEY	as array
Local aAux		as array
Local lTAFKEY	as logical
Local cAliasLay as character
Local cLayout 	as character
Local cDescEvt 	as character
Local cTipoEvt 	as character
Local cCmpData 	as character
Local cRelacTrb as character

Default aChecks	:=	{}

cQry		:=	""
cTAFKEY		:=	""
nY			:=	0
nX			:=	0
nI			:=  0
nTotal		:=  0
aTAFKEY		:=	{}
aAux		:=	{}
lTAFKEY		:=	.F.
cAliasLay 	:= ""
cLayout   	:= ""
cDescEvt  	:= ""
cTipoEvt  	:= ""
cCmpData  	:= ""
cRelacTrb 	:= ""

If !Empty( paramTAFKEY )
	aTAFKEY	:=	StrToKArr( paramTAFKEY, "," )

	For nX := 1 to Len( aTAFKEY )
		cTAFKEY += "'" + AllTrim( aTAFKEY[nX] ) + "'" + ","
	Next nX

	cTAFKEY := SubStr( cTAFKEY, 1, Len( cTAFKEY ) - 1 )

	lTAFKEY	:= !Empty( cTAFKEY )
EndIf

For nI := 1 To Len(aEventosParm)

	nEventos := Len(aEventosParm[nI][1]) 
	
	//Verifico se o Tipo de Evento foi Marcado e se o mesmo faz parte do escopo da query, tenho que pegar os mensais e os eventuais por
	//causa dos eventos que não tem relação com o trabalhador.	
	If nEventos > 0 .And. aEventosParm[nI][2] .And. aEventosParm[nI][3] $ EVENTOS_INICIAIS[2] + EVENTOS_MENSAIS[2] + EVENTOS_EVENTUAIS[2] 
		For nX := 1 To nEventos 
		
			cAliasLay := aEventosParm[nI][1][nX][1] //Alias do Evento
			cLayout   := aEventosParm[nI][1][nX][2] //Layout
			cDescEvt  := aEventosParm[nI][1][nX][3] //Descrição do evento
			cTipoEvt  := aEventosParm[nI][1][nX][8] //Tipo do Evento
			cCmpData  := aEventosParm[nI][1][nX][7] //Campo que determina o periodo ou data do evento
			cRelacTrb := aEventosParm[nI][1][nX][11] //Define se o evento tem relação com o Trabalhador
			
			If  aEventosParm[nI][3] $ EVENTOS_INICIAIS[2]  // Já está considerando também cRelacTrb == "S" 

				cQry := "SELECT COUNT(*) QUANT "
				cQry += "      , " + cAliasLay + "_STATUS XSTATUS "
				cQry += "FROM " + RetSqlName( cAliasLay ) + " " + cAliasLay + " "
		
				If lTAFKEY
					cQry += "INNER JOIN TAFXERP TAFXERP "
					cQry += "  ON TAFXERP.TAFALIAS = '" + cAliasLay +  "' "
					cQry += " AND TAFXERP.TAFRECNO = " + ( cAliasLay ) + ".R_E_C_N_O_ "
					cQry += " AND TAFXERP.TAFKEY IN ( " + cTAFKEY + " ) "
					cQry += " AND TAFXERP.D_E_L_E_T_ = '' "
				EndIf
		
				If TafColumnPos( cAliasLay + "_STASEC" )
					cQry += " WHERE " + "(" + cAliasLay + "." + cAliasLay + "_ATIVO = '1' OR " + cAliasLay + "." + cAliasLay + "_STASEC = 'E' )" 
				Else
					cQry += " WHERE " + cAliasLay + "." + cAliasLay + "_ATIVO = '1' "
				EndIf

				//Os Eventos de tabela não usam o S-3000 por isso eu considero os Excluidos
				If cTipoEvt != EVENTOS_INICIAIS[2]
					cQry += " AND " + cAliasLay + "_STATUS <> 'E'
				EndIf
				cQry += " AND " + cAliasLay + ".D_E_L_E_T_ <> '*' "
				
				//para C1E devo olhar para o campo _FILTAF ao invés de _FILIAL
				If cAliasLay == "C1E"
					cQry += " AND " + cAliasLay + "." + cAliasLay + "_FILTAF IN ( "
				Else
					cQry += " AND " + cAliasLay + "." + cAliasLay + "_FILIAL IN ( "
				Endif
				cQry += TafMonPFil(cAliasLay)
				cQry += ") "
		
				If AllTrim( cLayout ) $ "S-1070"
					cQry += "  AND " + cAliasLay + "." + cAliasLay + "_ESOCIA = '1' "
				EndIf
				
				If cTipoEvt == EVENTOS_MENSAIS[2] .Or. cAliasLay = "CMJ"  
					cQry += " AND ( "
					cQry += " (" + cAliasLay + "_INDAPU = '1' " 
					cQry += " AND " + cAliasLay + "." + cCmpData + " >= '" + AnoMes(paramDataInicial) + "'" 
					cQry += " AND " + cAliasLay + "." + cCmpData + " <= '" + AnoMes(paramDataFim) + "')"
					cQry += " OR (" + cAliasLay + "_INDAPU = '2' " 
					cQry += " AND " + cAliasLay + "." + cCmpData +  " BETWEEN '" + AllTrim(Str(Year(paramDataInicial))) + "' AND '" + AllTrim(Str(Year(paramDataFim))) + "')" 
					cQry += " OR (" + cAliasLay + "_INDAPU = ' ' " 
					cQry += " AND " + cAliasLay + "." + cCmpData + " = ' ' AND '" + cAliasLay + "' = 'CMJ')" //Gera o evento 3000 quando nao for mensal.
					cQry += ")"				
				ElseIf cTipoEvt == EVENTOS_EVENTUAIS[2] .And. !Empty(AllTrim(cCmpData)) .And. cAliasLay != "CMJ" 
					cQry += " AND " + cAliasLay + "." + cCmpData + " >= '" + DtoS(paramDataInicial) + "'" 
					cQry += " AND " + cAliasLay + "." + cCmpData + " <= '" + DtoS(paramDataFim) + "'"			
				EndIf
				//Só pego o registro da Matriz
				If cAliasLay == "C1E"
					cQry += " AND C1E_MATRIZ = 'T' "
				EndIf
		
				cQry += "GROUP BY " + cAliasLay + "." + cAliasLay + "_STATUS "
		
				cQry := ChangeQuery( cQry )
		
				TCQuery cQry New Alias "AliasTot"
		
				nTotal	:=	0
				aAux	:=	{}
		
				While AliasTot->( !Eof() )
					nStatus := Iif( Empty( AllTrim( AliasTot->XSTATUS ) ), STATUS_NAO_PROCESSADO[1], Val( AliasTot->XSTATUS ) ) //Troco os status em branco por 99
		
					If ( nPos := aScan( aChecks,{ |x| x[4] == nStatus } ) ) > 0
						cCmpAux := aChecks[nPos][2]
		
						aAdd( aAux, { cCmpAux, ALIASTOT->QUANT } )
		
						If aChecks[nPos][1]
							nTotal += AliasTot->QUANT
						EndIf
					EndIf
		
					AliasTot->( DBSkip() )
				EndDo
		
				AliasTot->( DBCloseArea() )
		
				If lTAFKEY
				 	If nTotal > 0
				 		RecLock( ( cAliasTab ), .T. )
				 		( cAliasTab )->MARK		:=	"  "
				 		( cAliasTab )->XEVENTO	:=	cLayout + " - " + cDescEvt 
		
				 		For nY := 1 to Len( aAux )
				 			( cAliasTab )->&( aAux[nY,1] ) := aAux[nY,2]
				 		Next nY
		
				 		( cAliasTab )->TOTAL := nTotal
				 		( cAliasTab )->( MsUnlock() )
				 	EndIf
				Else
					RecLock( ( cAliasTab ), .T. )
					( cAliasTab )->MARK		:=	"  "
					( cAliasTab )->XEVENTO	:=	cLayout + " - " + cDescEvt 
		
					For nY := 1 to Len( aAux )
						( cAliasTab )->&( aAux[nY,1] ) := aAux[nY,2]
					Next nY
		
					( cAliasTab )->TOTAL := nTotal
					( cAliasTab )->( MsUnlock() )
				EndIf
			EndIf
		Next nX
	EndIf
Next nI

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} FMarkAll
Inverte a indicação de seleção de todos registros do Browse.

@Param		oBrowse	->	Objeto contendo campo de seleção
@Return	Nil
@Author	Evandro dos Santos 
@Since		10/03/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FMarkAll(oMBrwTabs)

Local cAlias	as char
Local cMark	as char
Local nRecno	as numeric

Private lMarkAll as logical

Default oMBrwTabs	:=	Nil

cAlias		:=	oMBrwTabs:Alias()
cMark		:=	oMBrwTabs:Mark()
nRecno		:=	( cAlias )->( Recno() )

lMarkAll	:= .T.

( cAlias )->( DBGoTop() )
While ( cAlias )->( !Eof() )

	If RecLock( cAlias, .F. )
		( cAlias )->MARK := Iif(( cAlias )->MARK == cMark, "  ", cMark )
		( cAlias )->( MsUnlock() )
	EndIf
	( cAlias )->( DBSkip() )
EndDo
( cAlias )->( DBGoTo( nRecno ) )

oMBrwTabs:Refresh()

Return()

