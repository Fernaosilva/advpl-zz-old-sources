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
@param lTempTable - Verifica se o build em execução permite a utilização de tabelas 
	   temporarias no banco de dados.
@return ${Nil}
@obs Na Atualização do browse ele se baseia no evento posicionado no browse 
dos eventos periódicos e não periódicos
/*/
//---------------------------------------------------------------------
Function TafMonETrb(oPanel, lRefresh, aChecks, nRegSelTrb, nRegSelEvt,lTempTable)

Local cQry 		as char
Local aStruTrb 	as array
Local aCampos 	as array
Local aColsTrb	as array
Local nX 		as numeric
Local aCmpTrab	as array
Local aFiltro	as array
Local aSeek		as array
Local aStru		as array
Local cMsgPend	as char
Local cMsgSPend as char
Local nLinBrw	as numeric
Local nMark	 	as numeric
Local cMsg		as char
Local cAlsTrb 	as char
Local cErroSQL  as char 

Default oPanel		:= Nil
Default lRefresh	:= .F.	
Default aChecks		:= {}
Default nRegSelTrb	:= 0
Default nRegSelEvt	:= 0
Default lTempTable  := .F.

cQry 		:= ""
aStruTrb 	:= {}
aCampos 	:= {}
aColsTrb	:= {}
nX 			:= 0
aCmpTrab	:= {}
aFiltro		:= {}
aSeek		:= {}
aStru		:= {}
cMsgPend	:= ""
cMsgSPend 	:= ""
nLinBrw		:= 0
nMark		:= 0
cMsg	  	:= ""
cAlsTrb		:= ""
cErroSQL    := ""


aCmpTrab	:= {"C9V_FILIAL","C9V_NOME","C9V_MATRIC","C9V_CPF","C9V_ID","C9V_NOMEVE","C9V_CADINI"}

aAdd(aStru,{ "C9V_OK"   	, "C"									, 02										, 0})
aAdd(aStru,{ "RECNO"   	 	, "N"									, 08										, 0})
aAdd(aStru,{ "C9V_FILIAL"  	, GetSx3Cache("C9V_FILIAL" 	,"X3_TIPO")	,GetSx3Cache("C9V_FILIAL"	,"X3_TAMANHO")	, 0})
aAdd(aStru,{ "PENDENTE"  	, "N"									, 12										, 0})
aAdd(aStru,{ "C9V_MATRIC"	, GetSx3Cache("C9V_MATRIC"	,"X3_TIPO")	,GetSx3Cache("C9V_MATRIC"	,"X3_TAMANHO")	, 0})
aAdd(aStru,{ "C9V_CPF"  	, GetSx3Cache("C9V_CPF"	 	,"X3_TIPO")	,GetSx3Cache("C9V_CPF"		,"X3_TAMANHO")	, 0})
aAdd(aStru,{ "C9V_NOME"  	, GetSx3Cache("C9V_NOME"	,"X3_TIPO")	,GetSx3Cache("C9V_NOME"		,"X3_TAMANHO")	, 0})
aAdd(aStru,{ "C9V_ID"  		, GetSx3Cache("C9V_ID" 		,"X3_TIPO")	,GetSx3Cache("C9V_ID"		,"X3_TAMANHO")	, 0})
aAdd(aStru,{ "C9V_VERSAO"  	, GetSx3Cache("C9V_VERSAO" 	,"X3_TIPO")	,GetSx3Cache("C9V_VERSAO"	,"X3_TAMANHO")	, 0})
aAdd(aStru,{ "C9V_NOMEVE"  	, GetSx3Cache("C9V_ID" 		,"X3_TIPO")	,GetSx3Cache("C9V_NOMEVE"	,"X3_TAMANHO")	, 0})
aAdd(aStru,{ "C9V_CADINI"  	, GetSx3Cache("C9V_CADINI" 	,"X3_TIPO")	,GetSx3Cache("C9V_CADINI"	,"X3_TAMANHO")	, 0})

If (!lRefresh)	

	If lTempTable

		cArqTrb := FWTemporaryTable():New(cAliasTrb)
		cArqTrb:SetFields(aStru)

		For nX := 1 To Len( aCmpTrab )
			cArqTrb:AddIndex("I" + AllTrim(Str(nX)),{aCmpTrab[nX]}) 
		Next nX

		cArqTrb:Create()

	Else

		cArqTrb := CriaTrab(aStru,.T.)
		dbUseArea(.T.,__LocalDriver,cArqTrb,(cAliasTrb),.F.)
		For nX:= Len(aCmpTrab) To 1 Step -1
			&('cArqTrb' + AllTrim(Str(nX))) := CriaTrab(Nil,.F.)
			IndRegua((cAliasTrb),&('cArqTrb' + AllTrim(Str(nX))),aCmpTrab[nX])
		Next nX

		For nX := 1 To Len( aCmpTrab )
			DBSetIndex( &( "cArqTrb" + AllTrim( Str( nX ) ) ) + OrdBagExt() )
		Next nX
	
	EndIf 

	FFillBrow(aClone(aStru))
	/*+-------------------------------+
	  | Cria colunas para o Browse    | 
	  +--------------------------------+*/
	cMsgPend := IIf(paramVisao == 2,STR0150,STR0148)//"1-Com pendências"#"1-Com pendência"
	cMsgSPend := IIf(paramVisao == 2,STR0151,STR0149)//"2-Sem pendências"#"2-Sem pendência"
	
	aAdd(aColsTrb,FWBrwColumn():New())
	aColsTrb[1]:SetTitle('Status')
	aColsTrb[1]:SetData({||IIf( (cAliasTrb)->PENDENTE == 1 ,cMsgPend,cMsgSPend)})	

	aColsTrb[1]:SetSize(15)
	aColsTrb[1]:SetDecimal( 0 )
	aColsTrb[1]:SetPicture("")		

	aAdd(aFiltro	,{"PENDENTE",STR0112,'N',1,0,""}) //'Status'


	For nX := 1 To Len(aCmpTrab)
		aAdd(aColsTrb,FWBrwColumn():New())
		aColsTrb[Len(aColsTrb)]:SetTitle(getTitleBrw(aCmpTrab[nX]))
		aColsTrb[Len(aColsTrb)]:SetData(&("{||" + getValueBrw(aCmpTrab[nX]) + "}"))	
		aColsTrb[Len(aColsTrb)]:SetSize(GetSx3Cache(aCmpTrab[nX],"X3_TAMANHO"))
		aColsTrb[Len(aColsTrb)]:SetDecimal( 0 )
		aColsTrb[Len(aColsTrb)]:SetPicture(GetSx3Cache(aCmpTrab[nX],"X3_PICTURE"))

		If aCmpTrab[nX] == "C9V_NOMEVE" .Or. aCmpTrab[nX] == "C9V_CADINI"
			aColsTrb[Len(aColsTrb)]:SetAlign(0)
		EndIf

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
	If !(GetRemoteType() == REMOTE_HTML)
		oPanTrb:setCSS(QLABEL_AZUL_A)
	EndIf

	oMarkTrb := FWMarkBrowse():New()  
	oMarkTrb:SetAlias(cAliasTrb)
	oMarkTrb:SetColumns(aColsTrb)
	If (paramEtvPeriodicos .Or. paramEtvNaoPeriodicos) .And. paramVisao == 2
		oMarkTrb:SetChange({||FWMsgRun(oPanelEvt,{||TafMonEPer(,.T.,aChecks,@nRegSelTrb,@nRegSelEvt)}) })
	EndIf
	oMarkTrb:SetFieldMark("C9V_OK")
	oMarkTrb:SetDescription(STR0260) //"Trabalhor Com e Sem Vinculo (S-2200/S-2300)"
	oMarkTrb:DisableDetails()
	oMarkTrb:oBrowse:SetUseFilter(.T.)
	oMarkTrb:oBrowse:SetDBFFilter() 
	oMarkTrb:oBrowse:SetFieldFilter(aFiltro)
	oMarkTrb:oBrowse:SetSeek(.T.,aSeek)
	oMarkTrb:bMark  := {||FCountMark(nRegSelEvt,@nRegSelTrb)}  
	oMarkTrb:SetValid( {|| FPerAcess(cAlsTrb,"S-"+Substr((cAliasTrb)->C9V_NOMEVE,2,4),@cMsg,@nMark)} ) //Valida a permissão de acesso
	oMarkTrb:bAllMark := {||FMarkAll(nRegSelEvt,@nRegSelTrb)}   
	setFilterOpc(oMarkTrb)
	oMarkTrb:AddButton(STR0261,{||FWMsgRun( ,{|| FopenPnTrab( (cAliasTrb)->RECNO, (cAliasTrb)->C9V_FILIAL, aChecks, "S-"+Substr((cAliasTrb)->C9V_NOMEVE,2,4),@nRegSelTrb,@nRegSelEvt) },STR0079,STR0156) })	//"Exibir Painel do Trabalhador"#'Trabalhador'#'Abrindo Painel do Trabalhador'   
	oMarkTrb:Activate(oPanTrb)
	cAlsTrb := oMarkTrb:Alias()

	
ElseIf !Empty(oMarkTrb)

	nLinBrw := oMarkTrb:oBrowse:nAt

	If FindFunction("TafMEraseTrab")
		TafMEraseTrab(cArqTrb,lTempTable,cAliasTrb)
	EndIf 

	FFillBrow(aClone(aStru))
	oMarkTrb:GoTo(nLinBrw)
	oMarkTrb:Refresh(.T.)
	nRegSelTrb := 0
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

	oMarkBrw:AddFilter(STR0255,'C9V_CADINI == "1"') //'Cadastro Inicial'
	oMarkBrw:AddFilter("Admissão",'C9V_CADINI == "2"') //'Admissão'
	oMarkBrw:AddFilter(STR0257,'PENDENTE == 1') //'Com Pendências'
	oMarkBrw:AddFilter(STR0258,'PENDENTE == 2') //'Sem Pendências'

Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} getValueBrw
Retorna o Valor que Será exibido no Browse

@author evandro.oliveira
@since 27/03/2018
@version 1.0
@param cField - Nome do Campo
@return Nil 
/*/
//---------------------------------------------------------------------
Static Function getValueBrw(cField)

	Local cValue := ''

	If cField == "C9V_CADINI"
		cValue := "IIf (C9V_CADINI == '1','1-" + STR0254 + "',IIf (C9V_CADINI == '2','2-" + STR0256 + "',''))" //'1-Sim'#'2-Não'
	Else
		cValue := cField
	EndIf 

Return cValue

//---------------------------------------------------------------------
/*/{Protheus.doc} getTitleBrw
Retorna o Titulo que Será exibido no Browse

@author evandro.oliveira
@since 27/03/2018
@version 1.0
@param cField - Nome do Campo
@return Nil 
/*/
//---------------------------------------------------------------------
Static Function getTitleBrw(cField)

	Local cTitle := ""

	If cField == "C9V_CADINI"
		cTitle := STR0255 //"Cadastro Inicial"
	Else
		cTitle := RTrim(GetSx3Cache(cField,"X3_TITULO"))
	EndIf 

Return cTitle

//---------------------------------------------------------------------
/*/{Protheus.doc} FFillBrow
Realiza consulta para aBrowse do Trabalhador
e alimenta o arquivo de trabalho.

@author evandro.oliveira
@since 16/02/2016
@version 1.0
@param aCmpsGrv, array, (Campos do arquivo de trabalho)
@return ${Nil}
/*/
//---------------------------------------------------------------------
Static Function FFillBrow(aCmpsGrv)

Local cQryStus		as character
Local cAuxQry		as character
Local cAuxSts		as character
Local cQry			as character
Local cTAFKEY		as character
Local cVerSchema 	as character
Local cLayFilpar	as character
Local cC9VFilpar	as character
Local cAliasLay 	as character 
Local cLayout   	as character 
Local cCmpTrab  	as character 
Local cTipoEvt  	as character 
Local cCmpData  	as character 
Local cRelacTrb 	as character
Local cIniEsoc		as character
Local nX			as numeric
Local nI			as numeric
Local nY			as numeric
Local nInd			as numeric
Local nTamQry		as numeric
Local aFilSts		as array
Local aTAFKEY		as array
Local lVirgula		as logical
Local lTAFKEY		as logical

Default aCmpsGrv	:=	{}

cQryStus	:= ""
cAuxSts		:= ""
cQry		:= ""
cTAFKEY		:= ""
cLayFilpar  := ""
cC9VFilpar  := ""
cAliasLay 	:= "" 
cLayout   	:= "" 
cCmpTrab  	:= "" 
cTipoEvt  	:= "" 
cCmpData  	:= "" 
cRelacTrb 	:= ""
nX			:= 0
nI			:= 0
nY			:= 0
nInd		:= 0
nTamQry		:= 0
aFilSts		:= {}
aTAFKEY		:= {}
lVirgula	:= .F.
lTAFKEY		:= .F.
cVerSchema	:= SuperGetMv('MV_TAFVLES',.F.,"02_04_01")
cIniEsoc	:= SuperGetMv('MV_TAFINIE',.F.," ")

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

If !Empty( paramTAFKEY )
	aTAFKEY	:=	StrToKArr( paramTAFKEY, "," )

	For nX := 1 to Len( aTAFKEY )
		cTAFKEY += "'" + AllTrim( aTAFKEY[nX] ) + "'" + ","
	Next nX

	cTAFKEY := SubStr( cTAFKEY, 1, Len( cTAFKEY ) - 1 )

	lTAFKEY	:= !Empty( cTAFKEY )
EndIf

cC9VFilpar := TafMonPFil("C9V")

If paramVisao == 1 

	/*+-------------------------------------------------------------------------------------+
	  | Quando a visão é por evento pego as informações diretamente do TAFRotinas 		    |
      | para melhorar a performance realizando a consulta somente no evento posicionado.    |
	  +-------------------------------------------------------------------------------------+*/
	If !Empty((cAliasEvt)->XEVENTO)
		aEventoPos := TAFRotinas(AllTrim((cAliasEvt)->XEVENTO),4,.F.,2)
		
		cAliasLay := aEventoPos[03] //Alias do Evento
		cLayout   := aEventoPos[04] //Layout
		cCmpTrab  := aEventoPos[11] //Campo relacionado ao Trabalhador 
		cTipoEvt  := aEventoPos[12] //Tipo do Evento
		cCmpData  := aEventoPos[06] //Campo que determina o periodo ou data do evento
		cRelacTrb := aEventoPos[15] //Define se o evento tem relação com o Trabalhador
		
		cLayFilpar := TafMonPFil(cAliasLay)

		FGetQuery(@cQry,cAliasLay,cLayout,cCmpTrab,cTipoEvt,cCmpData,cRelacTrb,cLayFilpar,cC9VFilpar,cAuxSts,lTAFKEY,cTAFKEY,cIniEsoc,cVerSchema)

		If !Empty(AllTrim(cQry))  	
			GravaArqTrb(cQry,aCmpsGrv)
		EndIf
	EndIf

Else	

	FGetQuery(@cQry,,,,,,,,cC9VFilpar,cAuxSts,lTAFKEY,cTAFKEY,cIniEsoc,cVerSchema)

	If !Empty(AllTrim(cQry))  	
		GravaArqTrb(cQry,aCmpsGrv)
	EndIf	

	/*+-------------------------------------------------------------------------------------+
	  | Só Verifico pendencias caso o filtro de registros consistentes esteja marcado,		|
      | caso contrario o mesmo se faz desnecessário uma vez que todos os registros estarão  |
      | pendentes.																		    |
	  +-------------------------------------------------------------------------------------+*/
	If paramStsConsistente
		FGrvPendente(cAuxSts,cIniEsoc,cVerSchema)
	EndIf

EndIf
	

Return (Nil)

//---------------------------------------------------------------------
/*/{Protheus.doc} FGetQuery
Retorna Sring com a Query a ser utilizada pelo browse

@author evandro.oliveira
@since 07/07/2017
@version 1.0
@param cQry 		- String para retorno da Query (referencia)
@param cAliasLay 	- Alias do Evento 
@param cLayout 		- Layout do Evento 
@param cCmpTrab 	- Campo de relação com o evento do trabalhador
@param cTipoEvt		- Tipo do evento (ex: M-Mensal, I-Inicial, C-Carga)
@param cCmpData		- Campo para uso no filtro do periodo (campo de data)
@param cRelacTrb	- Determina se o campo tem relação com trabalhador
@param cLayFilpar	- String com o Filtro de filiais (dinamico de acordo com o evento)
@param cC9VFilpar   - String com o Filtro de filiais para o trabalhador
@param cAuxSts		- String com os status selecionados na tela de filtro
@param lTAFKEY		- Determina se ocorreu filtro por TAFKEY
@param cTAFKEY		- String com TafKeys 
@param cIniEsoc 	- Data de Inicio do e-Social
@param cVerSchema	- Versão do Schema e-Social

@return Nil
/*/
//---------------------------------------------------------------------
Static Function FGetQuery(cQry,cAliasLay,cLayout,cCmpTrab,cTipoEvt,cCmpData,cRelacTrb,cLayFilpar,cC9VFilpar,cAuxSts,lTAFKEY,cTAFKEY,cIniEsoc,cVerSchema)

	Default cQry 		:= ""
	Default cAliasLay 	:= ""
	Default cLayout		:= ""
	Default cCmpTrab	:= ""
	Default cTipoEvt	:= ""
	Default cCmpData	:= ""
	Default cRelacTrb	:= ""
	Default cLayFilpar	:= ""
	Default cC9VFilpar	:= ""
	Default cAuxSts		:= ""
	Default cTAFKEY		:= ""
	Default cIniEsoc	:= ""
	Default cVerSchema	:= ""
	Default lTAFKEY 	:= .T.
	
	If cRelacTrb != "S"
	
		If paramVisao == 1 //Por Evento
		
			cQry += " SELECT DISTINCT " 
			cQry += " '' C9V_OK "
	        cQry += " ,C9V.R_E_C_N_O_ RECNO " 
	        cQry += " ,C9V_NOMEVE "
	        cQry += " ,C9V_FILIAL "
	        cQry += " ,C9V_NOME "
	        cQry += " ,C9V_MATRIC "
	        cQry += " ,C9V_CPF "
	        cQry += " ,C9V_ID "
			cQry += " ,C9V_VERSAO "
			cQry += " ,C9V_CADINI "
	        
	        //Nesta visão faço o COUNT de pendentes na mesma query
	        cQry += " ,(SELECT COUNT(*) " 
	        cQry += " FROM " + RetSqlName(cAliasLay) + " C9VA"  
	        
	        If cLayout == "S-2200" 

	        	cQry += " LEFT JOIN " + RetSqlName("CUP") + " CUP ON C9V_FILIAL = CUP_FILIAL "
				cQry += " AND C9V_ID = CUP_ID "
				cQry += " AND C9V_VERSAO = CUP_VERSAO "
				cQry += " AND CUP.D_E_L_E_T_ <> '*' "
				cQry +=  TafMonPVinc(cIniEsoc,cVerSchema,cLayout) 

	        EndIf
		        
	        cQry += " WHERE " + cAliasLay + "_FILIAL = C9V.C9V_FILIAL " 
	        cQry += " AND " + cCmpTrab + " = C9V.C9V_ID "
	        If cAliasLay == "C9V"
				cQry += " AND C9V_NOMEVE = '" + StrTran(cLayout,"-","") + "'"	
			EndIf	
			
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
			
			If cAliasLay ==  "CM6"
				cQry += " AND ( "
				cQry += TafMonPAfast(cVerSchema) 
				cQry += " ) " 							
			EndIf	
		
	        If cLayout = "S-2300" 
		    	cQry +=  TafMonPSVinc(cIniEsoc,cVerSchema,cLayout) 
			EndIf
	        
	        cQry += " AND (" + cAliasLay + "_STATUS IN (" + cAuxSts + ") "
	        cQry += " AND " + cAliasLay + "_STATUS <> '4')
	        If TafColumnPos( cAliasLay + "_STASEC" )
	        	cQry += " AND (" + cAliasLay + "_ATIVO = '1' OR " +cAliasLay + "_STASEC = 'E' )" 
	        Else
	        	cQry += " AND " + cAliasLay + "_ATIVO = '1' "
	        EndIf
	        
	        cQry += " AND " + cAliasLay + "_EVENTO <> 'E' "
	        cQry += " AND C9VA.D_E_L_E_T_ <> '*' " 
	        cQry += ") PENDENTE " 
	        
	        cQry += " FROM " + RetSqlName("C9V") + " C9V "
	        
	        If cLayout == "S-2200"
	        	
	        	cQry += " INNER JOIN " + RetSqlName("CUP") + " CUP ON C9V_FILIAL = CUP_FILIAL "
				cQry += " AND C9V_ID = CUP_ID "
				cQry += " AND C9V_VERSAO = CUP_VERSAO "
				cQry += " AND CUP.D_E_L_E_T_ <> '*' "
				cQry += TafMonPVinc(cIniEsoc,cVerSchema,cLayout) 
	        
	        EndIf
	        
			//Join com o Evento relacionado ao trabalhador 	
			If cAliasLay <> 'C9V'
		   		cQry += " INNER JOIN " + RetSqlName(cAliasLay) + " " + cAliasLay + " ON " + cAliasLay + "_FILIAL = C9V_FILIAL AND " + cCmpTrab+ " = C9V_ID  " 
		   		
		   		If  cTipoEvt == EVENTOS_MENSAIS[2]
					cQry += " AND ( "
					cQry += " (" + cAliasLay + "_INDAPU = '1' " 
					cQry += " AND " + cAliasLay + "_PERAPU >= '" + AnoMes(paramDataInicial) + "'" 
					cQry += " AND " + cAliasLay + "_PERAPU <= '" + AnoMes(paramDataFim) + "')"
					cQry += " OR (" + cAliasLay + "_INDAPU = '2' " 
					cQry += " AND " + cAliasLay +  "_PERAPU BETWEEN '" + AllTrim(Str(Year(paramDataInicial))) + "' AND '" + AllTrim(Str(Year(paramDataFim))) + "')" 
					cQry += ")"	
		   		ElseIf cTipoEvt == EVENTOS_EVENTUAIS[2] .And. !Empty(AllTrim(cCmpData)) .And. cAliasLay != "CMJ" 
		   			cQry += " AND " + cCmpData + " >= '" + DtoS(paramDataInicial) + "'" 
					cQry += " AND " + cCmpData + " <= '" + DtoS(paramDataFim) + "'"
				EndIf
				
				If cAliasLay ==  "CM6"
					cQry += " AND (" + TafMonPAfast(cVerSchema) 
					cQry += " AND CM6_FILIAL = C9V.C9V_FILIAL "
					cQry += " AND CM6_FUNC = C9V.C9V_ID	)"							
				EndIf
		   		
		        If TafColumnPos( cAliasLay + "_STASEC" )
		        	cQry += " AND (" + cAliasLay + "_ATIVO = '1' OR " +cAliasLay + "_STASEC = 'E' )" 
		        Else
		        	cQry += " AND " + cAliasLay + "_ATIVO = '1' "
		        EndIf

		   		cQry += " AND " + cAliasLay + "_EVENTO <> 'E' "
		   		If cAliasLay == "C91"
		   			cQry += " AND C91_NOMEVE = '" + StrTran(cLayout,"-","") + "' "
		   		EndIf
		   		cQry += " AND "+ cAliasLay+ "_FILIAL IN (" 
			  	cQry += cLayFilpar
			  	cQry += ") "
	
		   		cQry += " AND " + cAliasLay + ".D_E_L_E_T_ <> '*' " 
		   		cQry += " AND " + cAliasLay + "_STATUS IN (" + cAuxSts + ") "
	   		EndIf
	   		
	        //Verifica se foi inserido TAFKEy no Filtro
		   	If lTAFKEY
				cQry += "INNER JOIN TAFXERP TAFXERP "
				cQry += "   ON TAFXERP.TAFALIAS = 'C9V' "
				cQry += "  AND TAFXERP.TAFRECNO = C9V.R_E_C_N_O_ "
				cQry += "  AND TAFXERP.TAFKEY IN ( " + cTAFKEY + " ) "
				cQry += "  AND TAFXERP.D_E_L_E_T_ = '' "
			EndIf

			cQry += " WHERE " 
			cQry += " C9V.C9V_ATIVO = '1' "
			cQry += " AND C9V.C9V_EVENTO <> 'E' "
			cQry += " AND C9V.D_E_L_E_T_ <> '*' " 
			
	        If cLayout = "S-2300" 
		    	cQry +=  TafMonPSVinc(cIniEsoc,cVerSchema,cLayout) 
			EndIf
			
			cQry += " AND C9V.C9V_STATUS IN (" + cAuxSts + ") "
			
			
			If cAliasLay == "C9V"
				cQry += " AND C9V_NOMEVE = '" + StrTran(cLayout,"-","") + "'"	
			EndIf		
			
			cQry += "   AND C9V.C9V_FILIAL IN (" 
			cQry += cC9VFilpar
		  	cQry += ") " 

		Else //Por Trabalhador
		
			cQry += " SELECT DISTINCT " 
			cQry += " '' C9V_OK "
	        cQry += " ,C9V.R_E_C_N_O_ RECNO " 
	        cQry += " ,C9V_NOMEVE "
	        cQry += " ,C9V_FILIAL "
	        cQry += " ,C9V_NOME "
	        cQry += " ,C9V_MATRIC "
	        cQry += " ,C9V_CPF "
	        cQry += " ,C9V_ID "
			cQry += " ,C9V_VERSAO "
			cQry += " ,C9V_CADINI "
	        cQry += ', 2 PENDENTE' //Por Default deixo 2 - Sem Pendencia e utilizo a função FGrvPendente
	        
	        cQry += " FROM " + RetSqlName("C9V") + " C9V "

			cQry += " INNER JOIN " + RetSqlName("CUP") + " CUP ON C9V_FILIAL = CUP_FILIAL "
			cQry += " AND C9V_ID = CUP_ID "
			cQry += " AND C9V_VERSAO = CUP_VERSAO "
			cQry += " AND CUP.D_E_L_E_T_ <> '*' "
			cQry += TafMonPVinc(cIniEsoc,cVerSchema,cLayout) 
	        
	        //Verifica se foi inserido TAFKEy no Filtro   	
		   	If lTAFKEY
				cQry += "INNER JOIN TAFXERP TAFXERP "
				cQry += "   ON TAFXERP.TAFALIAS = 'C9V' "
				cQry += "  AND TAFXERP.TAFRECNO = C9V.R_E_C_N_O_ "
				cQry += "  AND TAFXERP.TAFKEY IN ( " + cTAFKEY + " ) "
				cQry += "  AND TAFXERP.D_E_L_E_T_ = '' "
			EndIf
			
			cQry += " WHERE C9V.C9V_ATIVO = '1' "
			cQry += " AND C9V.C9V_EVENTO <> 'E' "
			cQry += " AND C9V.C9V_NOMEVE <> 'TAUTO' "
			cQry += " AND C9V.D_E_L_E_T_ <> '*' " 
			cQry += " AND C9V.C9V_STATUS IN (" + cAuxSts + ") "
        
			cQry += " AND C9V_NOMEVE = 'S2200'"	

			cQry += "   AND C9V.C9V_FILIAL IN (" 
			cQry += cC9VFilpar
		  	cQry += ") " 

			cQry += " UNION ALL"

			cQry += " SELECT " 
			cQry += " '' C9V_OK "
	        cQry += " ,C9V.R_E_C_N_O_ RECNO " 
	        cQry += " ,C9V_NOMEVE "
	        cQry += " ,C9V_FILIAL "
	        cQry += " ,C9V_NOME "
	        cQry += " ,C9V_MATRIC "
	        cQry += " ,C9V_CPF "
	        cQry += " ,C9V_ID "
			cQry += " ,C9V_VERSAO "
			cQry += " ,C9V_CADINI "
	        cQry += ', 2 PENDENTE' //Por Default deixo 2 - Sem Pendencia e utilizo a função FGrvPendente
	        
	        cQry += " FROM " + RetSqlName("C9V") + " C9V "
	        
	        //Verifica se foi inserido TAFKEy no Filtro   	
		   	If lTAFKEY
				cQry += "INNER JOIN TAFXERP TAFXERP "
				cQry += "   ON TAFXERP.TAFALIAS = 'C9V' "
				cQry += "  AND TAFXERP.TAFRECNO = C9V.R_E_C_N_O_ "
				cQry += "  AND TAFXERP.TAFKEY IN ( " + cTAFKEY + " ) "
				cQry += "  AND TAFXERP.D_E_L_E_T_ = '' "
			EndIf
			
			cQry += " WHERE C9V.C9V_ATIVO = '1' "
			cQry += " AND C9V.C9V_EVENTO <> 'E' "
			cQry += " AND C9V.C9V_NOMEVE <> 'TAUTO' "
			cQry += " AND C9V.D_E_L_E_T_ <> '*' " 
			cQry += " AND C9V.C9V_STATUS IN (" + cAuxSts + ") "
        
			cQry += " AND C9V_NOMEVE = 'S2300'"	
			cQry +=  TafMonPSVinc(cIniEsoc,cVerSchema,cLayout) 
			cQry += "   AND C9V.C9V_FILIAL IN (" 
			cQry += cC9VFilpar
		  	cQry += ") " 

		EndIf
		
		//Verifica registos pendentes (Não transmitidos com Sucesso)
		FGrvPendente(cAuxSts,cIniEsoc,cVerSchema)
		
	EndIf 
					

Return Nil

//-----------------------------------------------------------------------------
/*/{Protheus.doc} FGrvPendente
Verifica se existem eventos pendentes de transmissão e realiza a gravação
do campo PENDENTE

@param cStatus - Status selecionados no Filtro
@param cIniEsoc - Data de incio do eSocial
@param cVerSchema - Versão do Schema e-Social

@author evandro.oliveira
@since 07/07/2017
@version 1.0
@return ${Nil}
/*/
//------------------------------------------------------------------------------
Static Function FGrvPendente(cStatus,cIniEsoc,cVerSchema)

	Local nI 		 as numeric
	Local nX 		 as numeric
	Local nEventos   as numeric
	Local nStusPend  as numeric //1 - Com Pendecia/ 2 - Sem Pendencia
	Local cAliasLay  as character
	Local cTipoEvt 	 as character
	Local cLayout 	 as character
	Local cCmpData 	 as character
	Local cCmpTrab	 as character
	Local cRelacTrb	 as character
	
	Default cStatus  := ""
	Default cIniEsoc := ""
	
	nI := 0
	nX := 0
	nStusPend := 2
	
	(cAliasTrb)->(dbGoTop())
	
	While (cAliasTrb)->(!Eof())

		For nI := 1 To Len(aEventosParm)
		
			nEventos := Len(aEventosParm[nI][1]) 
				
			If nEventos > 0 .And. aEventosParm[nI][2] .And. aEventosParm[nI][3] $ EVENTOS_MENSAIS[2] + EVENTOS_EVENTUAIS[2] 
				For nX := 1 To nEventos 
				
					cAliasLay := aEventosParm[nI][1][nX][1]  //Alias do Evento
					cLayout   := aEventosParm[nI][1][nX][2]  //Layout
					cCmpTrab  := aEventosParm[nI][1][nX][6]  //Campo relacionado ao Trabalhador 
					cTipoEvt  := aEventosParm[nI][1][nX][8]  //Tipo do Evento
					cCmpData  := aEventosParm[nI][1][nX][7]  //Campo que determina o periodo ou data do evento
					cRelacTrb := aEventosParm[nI][1][nX][11] //Define se o evento tem relação com o Trabalhador
					
					If cRelacTrb != "S" 

						cQry := " SELECT COUNT(*) QTDPEND "
						cQry += " FROM " + RetSqlName(cAliasLay)

						If paramVisao == 1
						
							If AllTrim((cAliasTrb)->C9V_NOMEVE) == "S2200"
							
								cQry += " INNER JOIN " + RetSqlName("CUP") + " CUP ON '" + (cAliasTrb)->C9V_FILIAL + "' = CUP_FILIAL "
								cQry += " AND '" + (cAliasTrb)->C9V_ID + "' = CUP_ID "
								cQry += " AND '" + (cAliasTrb)->C9V_VERSAO + "' = CUP_VERSAO "
								cQry += " AND CUP.D_E_L_E_T_ <> '*' "
								cQry += TafMonPVinc(cIniEsoc,cVerSchema,cLayout,,,cTipoEvt) 
							EndIf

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
					
						If cAliasLay ==  "CM6"
							cQry += " AND ( "
							cQry += TafMonPAfast(cVerSchema) 
							cQry += " ) " 							
						EndIf	
						
						If cAliasLay $ "C9V|C91|"
							cQry += " AND " + cAliasLay + "_NOMEVE = '" + StrTran(cLayout,"-","") + "'"	
						EndIf	
						
						If cLayout = "S-2300" 
							cQry +=  TafMonPSVinc(cIniEsoc,cVerSchema,cLayout) 
						EndIf
					
						cQry += " AND " + cCmpTrab + " =  '" + (cAliasTrb)->C9V_ID + "'"
						cQry += " AND " +  RetSqlName(cAliasLay) + ".D_E_L_E_T_ <> '*' " 
						cQry += " AND "+ cAliasLay+ "_FILIAL = '" + (cAliasTrb)->C9V_FILIAL  + "'"
						
						TCQuery cQry New Alias "AliasPend"
						
						//MemoWrite("D:\memowrite\" + cLayout + "_pend_trab_" + (cAliasTrb)->C9V_ID + ".txt", cQry )
						If AliasPend->QTDPEND > 0
							nStusPend := 1
						EndIf
						AliasPend->(dbCloseArea())
						
						If nStusPend == 1
							//Só gravo quando NÃO tiver pendencia por que por default o campo PENDENTE é igual a 2 - Com Pendencia
							RecLock((cAliasTrb),.F.)
							(cAliasTrb)->PENDENTE := nStusPend
							(cAliasTrb)->(MsUnlock())
							
							//Na Primeira ocorrência de evento pendente eu não preciso percorrer os demais eventos
							//por este motivo "forço o estouro" dos indices das estruturas de repetição para sair do laço.
							nX := nEventos + 1
							nI := Len(aEventosParm[nI][1])  + 1
						EndIf
					EndIf
				Next nX
			EndIf
			nStusPend := 2
		Next nI
	
		(cAliasTrb)->(dbSkip())
	EndDo
	
	(cAliasTrb)->(dbGoTop())

Return Nil

//-----------------------------------------------------------------------------
/*/{Protheus.doc} GravaArqTrb
Grava as informações da consulta no arquivo de trabalho do trabalhador

@author evandro.oliveira
@since 07/07/2017
@version 1.0
@param 		cQry	 - Query a ser utilizada para retorno das informações do 
					   arquivo de trabalho
@param 		aCmpsGrv - Campos do arquivo de trabalho para a gravação das
					   informações
@return ${Nil}
/*/
//------------------------------------------------------------------------------
Static Function GravaArqTrb(cQry,aCmpsGrv)

	TCQuery cQry New Alias "AliasTemp"

	While AliasTemp->(!Eof())
	
		RecLock((cAliasTrb),.T.)

		aEval(aCmpsGrv,{|aCampo|(cAliasTrb)->&(aCampo[1]) := getValueCmp(aCampo)})
		
		(cAliasTrb)->(MsUnlock())
		AliasTemp->(dbSkip())
	EndDo
		
	AliasTemp->(dbCloseArea())
/* **** esboço para cache do trabalhador
		If Findfunction("TAFMSetTrb" ) .And.  paramVisao == 2
			If Val(GetVersao(.F.)) > 11 
				oCacheTrb2 :=	AToHM(xCacheCmps,1,3)
				TAFMSetTrb(oCacheTrb2)
			Else
				TAFMSetTrb(xCacheCmps)
			Endif
		EndIf  
	Else
		If Val(GetVersao(.F.)) > 11 

			HMList(xCacheCmps,@aAuxCache) // Está retornando errado, abrir chamado para o frame

			For nX := 1 To Len(aAuxCache)
				If RecLock(cAliasTrb,.T.)
					aAuxCampos := aAuxCache[nX][2][1][2]
					For nY := 1 To Len(aAuxCampos)
						(cAliasTrb)->&(aAuxCampos[nY][1]) := aAuxCampos[nY][2]
						(cAliasTrb)->(MsUnlock())
					Next nY
				EndIf
			Next nX

		Else
			//Função para versão 11
		EndIf
		
	EndIf
*/
Return Nil

//-----------------------------------------------------------------------------
/*/{Protheus.doc} getValueCmp
Define o valor do campo a ser gravado no arquivo de trabalho recuperando o 
valor na consulta (Query).

@author evandro.oliveira
@since 01/02/2018
@version 1.0
@param  aCampo	   - Array com as informações do campo (estrutura do Trb)

@return xValCampo - Valor do Campo a ser gravado
/*/
//------------------------------------------------------------------------------
Static Function getValueCmp(aCampo)

	Local xValCampo 

	If paramVisao == 1
		xValCampo := IIf(aCampo[1] == "PENDENTE",IIf(AliasTemp->&(aCampo[1])>0,1,2),AliasTemp->&(aCampo[1]))
	Else
		xValCampo := AliasTemp->&(aCampo[1])
	EndIf

Return xValCampo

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
		MsgAlert(STR0259) //"Retirar a Seleção do Browse Eventos para realizar a marcação do Browse Trabalhador"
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

If nRegSelEvt > 0
	MsgAlert(STR0259) //"Retirar a Seleção do Browse Eventos para realizar a marcação do Browse Trabalhador"
Else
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
EndIf
	
Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} FopenPnTrab

Função genérica para abertura do painel de trabalhador
@param		nRecnoPn    - Recno de abertura do cadastro
@param 		cFilPn      - Filial para abertura do painel 
@param 		aChecks 	- 
@param 		cEvePn 		- Evento
@param		nRegSelTrb  - Contador de Itens selecionados no browse trabalhador

@Return	Nil
@Author	Evandro dos Santos 
@Since		10/03/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FopenPnTrab( nRecnoPn, cFilPn, aChecks, cEvePn,nRegSelTrb )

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
				TafMonETrb(,.T.,aChecks,@nRegSelTrb)
			EndIf 
		Else
			MsgAlert( STR0190 ) //"Para trabalhador cuja categoria não está sujeita ao evento de admissão ou ao evento de início de 'Trabalhador Sem Vínculo' não é possível abrir o painel do trabalhador pois não podem existir eventos vinculados a ele."
		Endif 
		
	EndIf	
	
Return 
