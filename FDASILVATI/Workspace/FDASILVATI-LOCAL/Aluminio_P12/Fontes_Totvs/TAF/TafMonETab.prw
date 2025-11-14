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
@param lRefresh, logico, (Indica que o browse deve ser atualizado)
@param aChecks, array, (Contem informações dos status selecionados na tela de parâmetros)
@param oMBrwTabs, objeto, (Browse dos regsitros de tabela)
@return ${Nil}
/*/
//---------------------------------------------------------------------
Function TafMonETab(oPanel, lRefresh, aChecks, oMBrwTabs)

Local aStru    	:= {}
Local aHeadTab 	:= {}
Local aFiltro  	:= {}
Local nZ       	:= 0
Local nStatus  	:= 0
Local cCmpAux  	:= ""
Local cStsAux  	:= ""
Local lVirgula 	:= .F.
Local nTotal   	:= 0
Local aSeek    	:= {}
Local nLinBrw  	:= 0
Local nMark		:= 0
Local cMsg	  		:= ""
Local cAliasTrb	:= ""

Default oPanel	:= Nil
Default lRefresh	:= .F.  
Default aChecks	:= {}
Default oMBrwTabs	:= Nil

If !lRefresh

	/*+-------------------------------------------+
	  | Cria estrutura para o arquivo de trabalho | 
	  +--------------------------------------------+*/	
	aAdd(aStru,{ "MARK"   	, "C",  002, 0})
	aAdd(aStru,{ "XEVENTO"  	, "C",  060, 0})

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
	cArqTabls := CriaTrab(aStru,.T.)
	dbUseArea(.T.,__LocalDriver,cArqTabls,cAliasTab,.F.)
	IndRegua((cAliasTab),cArqTabls,"XEVENTO")
	FFillBrow(aChecks)

	/*+-------------------------+
	  | Cria e ativa o Browse   | 
	  +-------------------------+*/	
	oPGerTb := TPanel():New(00,00,"",oPanel,,.F.,.F.,,,10,oPanel:NCLIENTHEIGHT * 0.50,.F.,.F.) 
	oPGerTb:Align = CONTROL_ALIGN_ALLCLIENT
	oPGerTb:setCSS(QLABEL_AZUL_A)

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
	
Else
	nLinBrw := oMBrwTabs:oBrowse:nAt
	dbSelectArea((cAliasTab))
	ZAP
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
Static Function FFillBrow(aChecks)

Local nX   	:= 0
local nY		:= 0
local nZ		:= 0
Local cQry 	:= ""

Default aChecks := {}

For nX := 1 To Len(aRotESoc)
	
	If aRotESoc[nX][12] == EVENTOS_INICIAIS[2] //.OR. (aRotESoc[nX][12] == EVENTOS_EVENTUAIS[2] .And. Empty(aRotESoc[nX][11]))
	
		cQry := " SELECT COUNT(*) QUANT, " + aRotESoc[nX][3]  + "_STATUS XSTATUS "
		cQry += " FROM " + RetSqlName(aRotESoc[nX][3])
		cQry += " WHERE " + aRotESoc[nX][3] + "_ATIVO = '1'"
		cQry += " AND D_E_L_E_T_ <> '*'"
		cQry += "   AND "+ aRotESoc[nX][3]+ "_FILIAL IN (" 
	  	nZ := 0
	  	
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
		
		//cQry += " AND " + aRotESoc[nX][3] + "_FILIAL = '" + xFilial(aRotESoc[nX][3]) + "'"
		cQry += " GROUP BY " + aRotESoc[nX][3] + "_STATUS"	
	
		cQry := ChangeQuery(cQry)
		TCQuery cQry New Alias "AliasTot"
		
		RecLock((cAliasTab),.T.)
		(cAliasTab)->MARK 	:= '  '
		(cAliasTab)->XEVENTO	:= aRotESoc[nX][4] + " - " + Posicione("C8E",2,xFilial("C8E")+aRotESoc[nX][4],"C8E_DESCRI")
		nTotal := 0
		
		While AliasTot->(!Eof())
			nStatus := IIf(Empty(AllTrim(AliasTot->XSTATUS)),STATUS_NAO_PROCESSADO[1],Val(AliasTot->XSTATUS)) //Troco os status em branco por 99
			If (nPos := aScan(aChecks,{|x|x[4] == nStatus})) > 0
				cCmpAux := aChecks[nPos][2]
				(cAliasTab)->&(cCmpAux) := AliasTot->QUANT
				If aChecks[nPos][1]
					nTotal += AliasTot->QUANT
				EndIf
			EndIf
			AliasTot->(dbSkip())  
		EndDo
		
		(cAliasTab)->TOTAL := nTotal
		(cAliasTab)->(MsUnlock())
		
		AliasTot->(dbCloseArea())
	
	EndIf

Next nX

Return Nil 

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

Local cAlias		:= ""
Local cMark		:= ""
Local nRecno		:= 0

Private lMarkAll 	:= .T.

Default oMBrwTabs	:=	Nil

cAlias		:=	oMBrwTabs:Alias()
cMark		:=	oMBrwTabs:Mark()
nRecno		:=	( cAlias )->( Recno() )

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

