#INCLUDE "PROTHEUS.CH" 
#INCLUDE "TAFCSS.CH"
#INCLUDE "TAFMONDEF.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TAFMONTES.CH" 

/*/{Protheus.doc} TafMonDet
Browse com o detalhamento dos registros e-Social de acordo com a selecão
do Browse da rotina superior
@author evandro.oliveira
@since 25/02/2016
@version 1.0
@param oBrow, objeto, (Browse que está sendo executado a função)
@param xStatus, variável, (Status para filtro na query, quando passado isoladamente
deve ser do tipo numerico, quando conter 2 ou mais status deve ser passado sendo tipo caracter
separado por virgula, exemplo: "1,2,4")
@param cNomeSts, character, (Descrição do status)
@param xEvento, variável, (Eventos para filtro da query, quando passado isoladamente
dever ser do tipo caracter, quando conter 2 ou mais eventos deve ser do tipo Array
com 1 evento em cada posição)
@param lEvtsRot, lógico,(determina se o parâmetro xEvento já vem com as informações do
TafRotinas quando o mesmo for do tipo Array)
@param lMultTp, lógico,(Informa se os eventos selecionados são de + de 1 tipo ex: tabelas,periodios etc..)
@param xRecLin, numerico/caracter, (obsoleto)
@param lDetal, logico, ( Define se o browse de detalhamento (painel da direita) foi selecionado )
@param oProcess, object, (Objeto MsNewProcess)
@param lCancel, logico, ( Informa que o usuário efetuou o cancelamento do processamento)
@return ${Nil}
/*/
Function TafMonDet( oBrow, xStatus, cNomeSts, xEvento, lEvtsRot, lMultTp, xRecLin, aIDsSel, lDetal, cIDBrowse,lTempTable,oProcess,lCancel )

Local oSize		as object
Local cQuery		as character
Local cStatus		as character
Local cArqTrbDet	as character
Local cArqTrb1	as character
Local cArqTrb2	as character
Local cMsg			as character
Local nX			as numeric
Local nTotRegs	as numeric
Local nPenAnt		as numeric
Local nPenDep		as numeric
Local nAjust		as numeric
Local nPos			as numeric
Local nRetTSS		as numeric
Local aCampos		as array
Local aStruct		as array
Local aTAFXERP	as array
Local aHeaderT	as array
Local aIndex		as array
Local aSeek		as array
Local aFiltro		as array
Local lMaisD1		as logical
Local lConxTSS	as logical
Local aFiliais 	as array
Local cErroSQL	as char
Local lJob			as logical 
Local lNewProcess   as logical 
Local cEvent		as char

Private oMBrowse	as object
Private cAliasDet	as character
Private aRetorno	as array

Default lEvtsRot	:=	.F.
Default lMultTp	:=	.F.
Default lDetal	:=	.F.
Default lTempTable	:=  .F.
Default lCancel		:= .F. 
Default oProcess	:= Nil 

oSize		:=	FWDefSize():New( .F. )
cQuery		:=	""
cStatus	:=	""
cArqTrbDet	:=	""
cArqTrb1	:=	""
cArqTrb2	:=	""
cMsg		:=	""
nX			:=	0
nTotRegs	:=	0
nPenAnt	:=	0
nPenDep	:=	0
nAjust		:=	0
nPos		:=	0
nRetTSS	:=	1
aCampos	:=	{}
aStruct	:=	{}
aTAFXERP	:=	{}
aHeaderT	:=	{}
aIndex		:=	{}
aSeek		:=	{}
aFiltro	:=	{}
lMaisD1	:=	.F.
lConxTSS	:=	.F.
cErroSQL 	:= ""
cEvent		:= ""
lJob		:= isBlind()
lNewProcess := .F. 

oMBrowse	:= Nil
cAliasDet	:= ""
aRetorno	:= {}

If ValType(oProcess) == "O"
	lNewProcess := .T. //Informa que a barra de processamento é um MsNewProcess
EndIf 

//Verifico se o usuário corrente tem acesso a rotina
If FPerAcess( , AllTrim( xEvento ) )

	If !lJob .And. lNewProcess
		oProcess:SetRegua1(6) 
	EndIf 

	If TAFAlsInDic( "T0X" )
		DBSelectArea( "T0X" )
		T0X->( DBSetOrder( 3 ) )
	EndIf
	
	If ValType(xEvento) == "A"
		cEvent := xEvento[1][4]
	Else
		cEvent	:= xEvento
	EndIf

	If !Empty( xEvento ) .or. !Empty( aIDsSel )
		If !Empty( xEvento )
			aEvents := FTrataEvt( xEvento, lEvtsRot, @lMultTp, @lMaisD1 )
		Else
			aEvents := TAFRotinas( ,, .T., 2 )

			/*+------------------------------------------------------+
			| Quando houver seleção no browse do trabalhador, assumo |
			| que existem múltiplos eventos de diversos tipos        |
			+--------------------------------------------------------+*/
			If paramVisao == 2 .and. !lDetal
				lMaisD1 := .T.
				lMultTp := .T.
			EndIf
		EndIf

		lConxTSS := TAFWVerUrl( , @cMsg )

		If !lConxTSS
			cMsg := STR0107 //"Não foi possível conectar-se a um servidor TSS, a interface de detalhamento será criada, porém os registros com status de transmissão não terão suas descrições exibidas."
			cMsg += CRLF + CRLF + STR0108 //"Clique em Ok para continuar."

			nRetTSS := Aviso( STR0109, cMsg, { STR0077, STR0110 }, 3 ) //##"Divergência de Parâmetros" ##"Cancelar"
		EndIf

		If nRetTSS == 1 .and. ( !Empty( xEvento ) .or. !Empty( aIDsSel ) ) .and. xStatus <> Nil .and. Len( aEvents[1] ) > 0
			/*+---------------------------------------------------+
			| Criar estrutura dos campos                          |
			| [x][1] - Descrição                                  |
			| [x][2] - Nome do Campo                              |
			| [x][3] - Tamanho do Campo                           |
			| [x][4] - Tipo do Campo                              |
			| [x][5] - Picture do Campo                           |
			| [x][6] - Alinhamento                                |
			| [x][7] - Atributo do campo no Objeto ( WebService ) |
			| [x][8] - Define se o campo deve aparecer no Browse  |
			| [x][9] - Tamanho da coluna Browse					  |
			+-----------------------------------------------------+*/
			If lMaisD1
				aAdd( aCampos, { STR0111, "EVENTO", Len( aEvents[1][4] ), "C", "@!", 1, "",.T.} ) //"Evento"
			EndIf

			aAdd( aCampos, { STR0112	, "XSTATUS"	, 15														, "N"	, ""	, 1	, "",.T. } ) //"Status"
			aAdd( aCampos, { "Filial"	, "FILIAL"	, GetSX3Cache( aEvents[1][3] + "_FILIAL", "X3_TAMANHO" )	, "C"	, ""	, 1	, "",.T. } ) //"Filial"
			aAdd( aCampos, { STR0113	, "ID"		, GetSX3Cache( aEvents[1][3] + "_ID", "X3_TAMANHO" )		, "C"	, "@!"	, 1	, "",.T. } ) //"ID do Registro"

			If (aEvents[1][12] == EVENTOS_INICIAIS[2] .and. cIDBrowse == "Tabelas") .or. alltrim(xEvento) == "S-1005"
				aAdd( aCampos, { STR0169, "CODIGO", 30, "C", "@!", 1, "",.T.,10} ) //"Código"
			EndIf

			aAdd( aCampos, { STR0114, "DESCR", 100, "C", "@!", 1, "",.T.,50 } ) //"Descrição"
			
			If Alltrim(cEvent) == "S-2230"
				aAdd( aCampos, { STR0262	, "XMLENV"	, 25										, "C"	, "@!"	, 1	, "",.T.} ) //"XML Recebido"
			EndIf

			If aEvents[1][12] == EVENTOS_INICIAIS[2] .and. cIDBrowse == "Tabelas"
				aAdd( aCampos, { STR0115	, "INIVALD"	, 7	, "C"	, GetSX3Cache( aEvents[1][3] + "_DTINI", "X3_PICTURE" )		, 0	, "",.T. } ) //"Início Validade"
				aAdd( aCampos, { STR0116	, "FINVALID"	, 7	, "C"	, GetSX3Cache( aEvents[1][3] + "_DTFIN", "X3_PICTURE" )		, 0	, "",.T. } ) //"Fim Validade"
			ElseIf aEvents[1][12] == EVENTOS_MENSAIS[2] .or. lMultTp
				aAdd( aCampos, { STR0117	, "INDAPU"		, 1	, "C"	, GetSX3Cache( aEvents[1][3] + "_INDAPU", "X3_PICTURE" )	, 0	, "",.T. } ) //"Ind. Apuração"
				aAdd( aCampos, { STR0118	, "PERAPU"		, 6	, "C"	, GetSX3Cache( aEvents[1][3] + "_PERAPU", "X3_PICTURE" )	, 0	, "",.T. } ) //"Per. Apuração"
			EndIf

			aAdd( aCampos, { STR0218	, "MENSG"	, 300	, "C", "", 1	, "CDETSTATUS"	,.T. } ) //"Situação do Evento"            
			aAdd( aCampos, { STR0219	, "RETGOV"	, 200	, "C", "", 1	, "CDSCRECEITA"	,.T. } ) //"Descrição da Receita"
			aAdd( aCampos, { STR0187	, "DATALI"	, 10	, "C", "", 1	, ""			,.T. } ) //"Data"
			
			aTAFXERP := xTAFGetStru( "TAFXERP" )[1]
			If ( nPos := aScan( aTAFXERP, { |x| AllTrim( x[1] ) == "TAFKEY" } ) ) > 0
				aAdd( aCampos, { STR0201, aTAFXERP[nPos,1], aTAFXERP[nPos,3], aTAFXERP[nPos,2], "", 1, "",.T.} ) //"Chave de Integração"
			EndIf

			aAdd( aCampos, { STR0188	, "REGRA"		, 350															, "C"	, ""	, 1	, ""				,.T.} ) //"Regra"
			aAdd( aCampos, { STR0208	, "RECIBO"		, GetSX3Cache( aEvents[1][3] + "_PROTUL", "X3_TAMANHO" ), "C"	, "@!"	, 1	, "CRECIBO"		,.T.} ) //"Recibo"
			aAdd( aCampos, { STR0122	, "VERSAO"		, GetSX3Cache( aEvents[1][3] + "_VERSAO", "X3_TAMANHO" ), "C"	, "@!"	, 1	, ""				,.F.} ) //"Versão"
			aAdd( aCampos, { STR0123	, "RECNO"		, 6																, "N"	, ""	, 1	, ""				,.F.} ) //"RecNo"
			aAdd( aCampos, { ''		, "HISTPROC"	, 10															, "M"	, ""	, 1	, "CHISTPROC"		,.F.} ) //"Historico Processo TSS"
			aAdd( aCampos, { ''		, "XMLERRO"	, 10															, "M"	, ""	, 1	, "CXMLERRORET"	,.F.} ) //"Inconsistências"
			aAdd( aCampos, { ''		, "CODRECEITA", 3																, "C"	, ""	, 1	, "CCODRECEITA"	,.F.} ) //"Codigo de Receita"
			aAdd( aCampos, { ''		, "STATUSTSS"	, 1																, "C"	, ""	, 1	, "CSTATUS"		,.F.} ) //"Status TSS"
			aAdd( aCampos, { ''		, "EXTEMP"		, 1																, "C"	, ""	, 1	, ""				,.F.} ) //"Evento Extemporâneo"

			
			For nX := 1 to Len( aCampos )
				
				aAdd( aStruct, { aCampos[nX][2], aCampos[nX][4], aCampos[nX][3], 0 } )
				
				if !( aCampos [ nX, 2 ] $ 'XSTATUS|HISTPROC|XMLERRO|CODRECEITA|STATUSTSS|EXTEMP|RECNO|' )
					aAdd( aFiltro, { aCampos[nX][2], aCampos[nX][1], aCampos[nX][4], aCampos[nX][3], 0, aCampos[nX][5] } )
				endif		
			
			Next nX

			If lMaisD1
				aAdd( aSeek, { "Evento+Id", { { "", "C", Len( aEvents[1][4] ), 0, "EVENTO", "@!", }, { "", "C", GetSX3Cache( aEvents[1][3] + "_ID", "X3_TAMANHO" ), 0, "ID", "@!", } } } )
				aAdd( aSeek, { STR0201, { { "", aTAFXERP[nPos,2], aTAFXERP[nPos,3], aTAFXERP[nPos,4], aTAFXERP[nPos,1], "@!", } } } ) //"Chave de Integração"
			Else
				aAdd( aSeek, { "Id", { { "", "C", Len( aEvents[1][4] ), 0, "ID", "@!", } } } )
				aAdd( aSeek, { STR0201, { { "", aTAFXERP[nPos,2], aTAFXERP[nPos,3], aTAFXERP[nPos,4], aTAFXERP[nPos,1], "@!", } } } ) //"Chave de Integração"
			EndIf

			If ValType( xStatus ) == "C"
				cStatus := xStatus
			ElseIf ValType( xStatus ) == "N"
				cStatus := Iif( xStatus == STATUS_NAO_PROCESSADO[1], "' '", AllTrim( Str( xStatus ) ) )
			Else
				ConOut( STR0124 ) //"Tipo do Status Inválido."
			EndIf

			cAliasDet := GetNextAlias()

			If lTempTable

				cArqTrbDet := FWTemporaryTable():New(cAliasDet)
				cArqTrbDet:SetFields(aStruct)

				If lMaisD1
					cArqTrbDet:AddIndex("I1",{"EVENTO","ID","VERSAO"}) 
				Else
					cArqTrbDet:AddIndex("I1",{"ID","VERSAO"}) 
				EndIf

				cArqTrbDet:AddIndex("I2",{aTAFXERP[nPos,1]}) 

				cArqTrbDet:Create()

			Else

				cArqTrbDet := CriaTrab( aStruct, .T. )
				DBUseArea( .T., __LocalDriver, cArqTrbDet, cAliasDet, .F. )
				
				If lMaisD1
					aAdd( aIndex, "EVENTO+ID+VERSAO" )
				Else
					aAdd( aIndex, "ID+VERSAO" )
				EndIf

				aAdd( aIndex, aTAFXERP[nPos,1] )

				For nX := Len( aIndex ) to 1 Step - 1
					&( "cArqTrbDet" + AllTrim( Str( nX ) ) ) := CriaTrab( Nil, .F. )
					IndRegua( cAliasDet, &( "cArqTrbDet" + AllTrim( Str( nX ) ) ), aIndex[nX] )
				Next nX

				For nX := 1 to Len( aIndex )
					DBSetIndex( &( "cArqTrbDet" + AllTrim( Str( nX ) ) ) + OrdBagExt() )
				Next nX
			
			EndIf 

			BuildTemp( cStatus, aEvents, aIDsSel, cIDBrowse, aCampos, @nTotRegs, lConxTSS, @nPenAnt, @nPenDep, lMaisD1,,@lCancel,@oProcess)
			
			aFiliais := FWLoadSM0()
			/*+--------------------------+
			| Cria colunas para o Browse |
			+----------------------------+*/
			For nX := 1 to Len( aCampos )
				If aCampos[nX][8]
					aAdd( aHeaderT, FWBrwColumn():New() )
	
					If aCampos[nX][2] == "XSTATUS"
						aHeaderT[nX]:SetData( &( "{ || nPos := aScan( aStatus, { |x| x[1] == ( cAliasDet )->" + aCampos[nX][2] + " } ), Iif( nPos > 0, AllTrim( Str( aStatus[nPos][1] ) ) + '-' + aStatus[nPos][2], '' ) } " ) )
					ElseIf aCampos[nX][2] == "DESCR"
						aHeaderT[nX]:SetData( &( "{ || TafMDetDescr(lMaisD1,xEvento,aFiliais) }" ) )
					ElseIf aCampos[nX][2] == "XMLENV"
						aHeaderT[nX]:SetData( &( "{ || AfastaEnv((cAliasDet)->" + aCampos[nX][2] + ") }" ) )
					Else
						aHeaderT[nX]:SetData( &( "{ || (cAliasDet)->" + aCampos[nX][2] + " }" ) )
					EndIf
	
					aHeaderT[nX]:SetTitle( aCampos[nX][1] )
					aHeaderT[nX]:SetSize( aCampos[nX][3] )
					aHeaderT[nX]:SetType( aCampos[nX][4] )
					aHeaderT[nX]:SetDecimal( 0 )
					aHeaderT[nX]:SetPicture( aCampos[nX][5] )
					aHeaderT[nX]:SetAlign( aCampos[nX][6] )
				EndIf
			Next nX
	
			/*+----------------------------------------+
			| Cria interface utilizando o objeto Layer |
			+------------------------------------------+*/
			Define MSDialog oDlg1 Title STR0078 From oSize:aWindSize[1], oSize:aWindSize[2] to oSize:aWindSize[3], oSize:aWindSize[4] Pixel //"Monitor eSocial - Detalhamento"
	
			oLayer := FWLayer():New()
			oLayer:Init( oDlg1, .F. )
	
			oLayer:AddLine( "LINE01", 013 )
			oLayer:AddLine( "LINE02", 077 )
			oLayer:AddLine( "LINE03", 010 )
			//oLayer:AddLine( "LINE04", 005 )
	
			oCabec := oLayer:GetLinePanel( "LINE01" )
			oEventos := oLayer:GetLinePanel( "LINE02" )
			oRodape := oLayer:GetLinePanel( "LINE03" )
			//oSair := oLayer:GetLinePanel( "LINE04" )
	
			oPanCab := Nil
			FPanStus( @oPanCab, oCabec, 1, nTotRegs, nPenAnt, nPenDep, nAjust,,,,,, lConxTSS, aIDsSel, cIDBrowse,@lCancel,@oProcess,lTempTable,cArqTrbDet )
	
			oPanRod := Nil
			FPanStus( @oPanRod, oRodape, 2, @nTotRegs, nPenAnt, @nPenDep, @nAjust, lMaisD1, cStatus, aEvents, lMultTp, aCampos, lConxTSS, aIDsSel, cIDBrowse,@lCancel,@oProcess,lTempTable,cArqTrbDet )
	
			If lMaisD1
				If cIDBrowse == "Tabelas"
					cDescr := STR0127 //"Eventos de Tabelas ( DIVERSOS )"
				Else
					cDescr := STR0128 //"Eventos ( DIVERSOS )"
				EndIf
			Else
				cDescr := aEvents[1][4] + " - " + AllTrim( Posicione( "C8E", 2, xFilial( "C8E" ) + aEvents[1][4], "C8E_DESCRI" ) ) + " " + cNomeSts
			EndIf
	
			oMBrowse := FWMBrowse():New()
			oMBrowse:SetAlias( cAliasDet )
			oMBrowse:SetColumns( aHeaderT )
			oMBrowse:SetDescription( cDescr )
	
			oMBrowse:DisableDetails()
			oMBrowse:SetUseFilter( .T. )
			oMBrowse:SetDBFFilter()
			oMBrowse:SetFieldFilter( aFiltro )
			oMBrowse:SetSeek( .T., aSeek )
	
			oMBrowse:SetDoubleClick( { || FWMsgRun( , { || FeSocCallV( Iif( lMaisD1, ( cAliasDet )->EVENTO, aEvents[1][4]),	 ( cAliasDet )->RECNO, Iif( ( cAliasDet )->XSTATUS == STATUS_INCONSISTENTE[1] .or. ( cAliasDet )->XSTATUS == STATUS_INVALIDO[1], 4, 1 ),, ( cAliasDet )->FILIAL ) }, STR0129, STR0130 ) } ) //##"Manutenção dos Itens" ##"Carregando Cadastro do Evento"
			oMBrowse:AddButton(STR0220,{||mostraXMLErro(lMaisD1,xEvento) })	//"Inconsistências no Governo"
			setFilterOpc(oMBrowse)
			oMBrowse:Activate( oEventos )
	
			//oPanRdp := TPanel():New( 00, 00, "", oSair,, .F., .F.,,, 0, 0, .T., .F. )
			//oPanRdp:Align = CONTROL_ALIGN_ALLCLIENT
			//oPanRdp:SetCSS( QLABEL_AZUL_C )
	
			Activate MSDialog oDlg1 Centered

			If lTempTable

				If !TafDelTempTable(cArqTrbDet:GetRealName(),@cErroSQL)
					MsgInfo (cErroSQL,"Exclusão Tabela Temporária") 
				EndIf 

			Else
	
				( cAliasDet )->( DBCloseArea() )
				FErase( cArqTrbDet + GetDBExtension() )
		
				For nX := 1 to Len( aIndex )
					FErase( &( "cArqTrbDet" + AllTrim( Str( nX ) ) ) + OrdBagExt() )
				Next nX
					
			EndIf 

		EndIf
	Else
		ConOut( "Nenhum Evento ou Id selecionado para a Rotina. - " + FunName() )
	EndIf
EndIf

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} setFilterOpc
Define os Filtros padrões do Browse

@author evandro.oliveira
@since 27/03/2018
@version 1.0
@param oBrw - Objeto FWMBrowse
@return Nil 
/*/
//---------------------------------------------------------------------
Static Function setFilterOpc(oBrowse)

	oBrowse:AddFilter(STR0025,"XSTATUS == " + AllTrim(Str(STATUS_NAO_PROCESSADO[1]))) 	//Não processado
	oBrowse:AddFilter(STR0026,"XSTATUS == " + AllTrim(Str(STATUS_VALIDO[1]))) 			//Aguardando Transmissão
	oBrowse:AddFilter(STR0027,"XSTATUS == " + AllTrim(Str(STATUS_INVALIDO[1]))) 		//Inválidos
	oBrowse:AddFilter(STR0028,"XSTATUS == " + AllTrim(Str(STATUS_SEM_RETORNO_GOV[1]))) 	//Sem Retorno do Governo
	oBrowse:AddFilter(STR0029,"XSTATUS == " + AllTrim(Str(STATUS_INCONSISTENTE[1]))) 	//Inconsitente
	oBrowse:AddFilter("Transmitido com Sucesso","XSTATUS == " + AllTrim(Str(STATUS_TRANSMITIDO_OK[1]))) 	//Tramitido com Sucesso

Return Nil

/*/{Protheus.doc} mostraXMLErro
Exibe retorno do XML quando é retornado uma inconsistência.
@param lMaisD1 -> Identifica se existe eventos com codigos diferentes no detalhamento
necessário para saber se o campo EVENTO foi criado no browse.
@param xEvento -> Layout do Evento (quando não há eventos com codigos diferentes)

@author evandro.oliveira
@since 21/08/2017
@version 1.0
/*/
Static Function mostraXMLErro(lMaisD1,xEvento)

	Local cEvento	:= ""
	Local cFuncao	:= ""
	Local aEvento	:= {}
	Local cFilBkp	:= ""

	//Ajusta para Filial do Registro
	cFilBkp	:= cFilAnt
	cFilAnt := (cAliasDet)->FILIAL

	If (cAliasDet)->STATUSTSS == '5'

		ShowLog(STR0247 , ( cAliasDet )->RETGOV, xIdentXML( ( cAliasDet )->XMLERRO ) ) //"Inconsistências retornadas do RET"

	ElseIf (cAliasDet)->XSTATUS == 3 .OR. (cAliasDet)->XSTATUS == 1

		If lMaisD1
			cIdUnic := STRTRAN((cAliasDet)->EVENTO,"-","") + AllTrim((cAliasDet)->ID) + AllTrim((cAliasDet)->VERSAO)
		Else

			If ValType(xEvento) == "A"   
				cEvento := xEvento[1][4]
			Else
				cEvento := xEvento
			EndIf

			cIdUnic := STRTRAN(cEvento,"-","") + AllTrim((cAliasDet)->ID) + AllTrim((cAliasDet)->VERSAO)
		EndIf

		If TafSeekT0X(cIdUnic)
			If T0X->T0X_TPERRO = 'S' .And. (cAliasDet)->XSTATUS == 3
				Aviso(STR0245, T0X->T0X_DCERRO, {STR0246}, 3 ) //"Erro de Schema"#"Fechar"
			Else
				If T0X->T0X_TPERRO = 'P' .And. (cAliasDet)->XSTATUS == 1
					Aviso(STR0244, STR0165 + T0X->T0X_PREDEC, {STR0246}, 3 ) //"Erro de Predecessão"#"Fechar"
				Else
					MsgAlert(STR0242) //"Não há Inconsistências para este registro ."
				EndIf
			EndIf
		ElseIf (cAliasDet)->XSTATUS == 1
			aEvento := TAFRotinas(cEvento,4,.F.,2)
			cFuncao	:= aEvento[2]
			&cFuncao.(aEvento[3],(cAliasDet)->RECNO)
		EndIf

	ElseIf (cAliasDet)->XSTATUS == 2 .And. !Empty((cAliasDet)->HISTPROC)
		Aviso(STR0243, (cAliasDet)->HISTPROC, {STR0246}, 3 ) //"Status do processo retorno TSS"#"Fechar"
	Else
		MsgAlert(STR0242) //"Não há Inconsistências para este registro ."
	EndIf

	//Retorna filial original
	cFilAnt := cFilBkp
	
Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} ShowLog

Exibe o log com inconsistências encontradas durante o processamento.

@Param		cTitulo	-	Título da interface
			cHeader	-	Cabeçalho da inconsistência
			cBody	-	Mensagem de inconsistência

@Author		Felipe C. Seolin
@Since		17/01/2018
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function ShowLog( cTitulo, cHeader, cBody )

Local oModal	as object

oModal	:=	Nil

oModal := FWDialogModal():New()
oModal:SetTitle( cTitulo )
oModal:SetFreeArea( 290, 250 )
oModal:SetEscClose( .T. )
oModal:SetBackground( .T. )
oModal:CreateDialog()

TMultiGet():New( 030, 020, { || cHeader + Chr( 13 ) + Chr( 10 ) + Chr( 13 ) + Chr( 10 ) + cBody }, oModal:GetPanelMain(), 250, 190,,,,,, .T.,,,,,, .T.,,,,, .T. )

oModal:Activate()

Return()

/*/{Protheus.doc} FTrataEvt
Adequa array de eventos para a rotina
@author evandro.oliveira
@since 07/03/2016
@version 1.0
@param xEvento, variável, (Eventos não normalizados)
@param lEvtsRot, lógico,(determina se o parâmetro xEvento já vem com as informações do TafRotinas quando o mesmo for do tipo Array) 
@param lMultTp, lógico,(Informa se os eventos selecionados são de + de 1 tipo ex: tabelas,periodios etc..)
@param lMaisD1, lógico,(Indica que será exibido mais de 1 evento)
@return ${aEventos}, ${Eventos normalizados}
/*/
Static Function FTrataEvt(xEvento, lEvtsRot, lMultTp, lMaisD1)
Local aEvents as array
Local nX	  as numeric
Local cAuxTp  as character

aEvents  := {} 
nX	     := 0
cAuxTp   := ""

If ValType(xEvento) == "C"
	aAdd(aEvents,TAFRotinas( xEvento ,4,.F.,2))
Else
	If lEvtsRot
		aEvents := xEvento
	Else
		For nX := 1 To Len(xEvento)
		 	aAdd(aEvents,TAFRotinas( xEvento[nX] ,4,.F.,2))	
		 	If aTail(aEvents)[12] <> cAuxTp .And. nX <> 1
		 		lMultTp := .T.
		 	ElseIf nX > 1
		 		cAuxTp := aTail(aEvents)[12]
		 	EndIf
		Next nX
	EndIf
	lMaisD1 := IIf(Len(aEvents) > 1,.T.,.F.)
EndIf

Return (aEvents)

/*/{Protheus.doc} FPanStus
Cria painel de cabeçalho e rodapé do Browse.
Estes paineis contem os totalizadores.
@author evandro.oliveira
@since 25/02/2016
@version 1.0
@param oPanel, objeto, (Variavel referente ao objeto Panel)
@param oOwner, objeto, (Objeto que sera criado o Panel)
@param nTitulo, numérico, (Titulo do Painel)
@param nTotRegs, numérico, (Total de registros exibidos no Browse)
@param nPenAnt, numérico, (Total de registros pendentes do Browse)
@param nPenDep, numérico, (Total de registros pendentes após ajustes)
@param nAjust, numérico, (Total de registros ajustados)
@param lConxTSS, logico , (Informa se ha conexao com servidor TSS)
@param aIDsSel, array, (Ids do Trabalhador)
@param cIDBrowse, char, (Identificador do Browse que está "chamando" a função")
@param lCancel, char, (Variavel que controla o cancelamento da barra de processo)
@param lTempTable, logico , (Indica se o arquivo de trabalho foi criado no banco)
@param cArqTrbDet, character, arquivo de trabalho do monitor de detalhamento
@return ${Nil}
/*/
Static Function FPanStus(oPanel, oOwner, nTitulo, nTotRegs, nPenAnt, nPenDep, nAjust, lMaisD1, cStatus, aEvents, lMultTp, aCampos, lConxTSS, aIDsSel,cIDBrowse,lCancel,oProcess,lTempTable,cArqTrbDet)

Local nLin    	  as numeric
Local cMsgHelp	  as character
Local oBtSair 	  as object
Local oBJob3   	  as object
Local cMsgAmb  	  as character
Local cAmbEsocial as character
Local cNmAmb	  as character

nLin     	:= 010
cMsgHelp 	:= ""
cMsgAmb	 	:= ""
cAmbEsocial := GetNewPar( "MV_TAFAMBE", "3" )
cNmAmb		:= ""
oBtSair  	:= Nil
oBJob3   	:= Nil

//Verifica qual tipo de ambiente foi configurado 
//pela wizard de configuração do esocial
If cAmbEsocial == "1"
	cNmAmb := STR0171 //Produção
ElseIf cAmbEsocial == "2"
	cNmAmb := STR0172 //Pré-produção - dados reais
Else
	cNmAmb := STR0173 //Pré-produção - dados fictícios
EndIf

oPanel:= TPanel():New(00,00,"",oOwner,,.F.,.F.,,,0,0,.T.,.F.) 
oPanel:Align = CONTROL_ALIGN_ALLCLIENT
oPanel:setCSS(QLABEL_AZUL_A)

cMsgAmb := "<font size='2' color='RED'>"
cMsgAmb +=  STR0170 + "<b>" + cNmAmb +"</b>" //Ambiente do eSocial configurado para transmissão de Eventos
cMsgAmb += "</font>"
oSayAmb := TSay():New(002,005,{||cMsgAmb},oPanel,,,,,,.T.,,,oPanel:NCLIENTWIDTH * 0.49,030,,,,,,.T.)

oSaySI := TSay():New(nLin,005,{||IIf(nTitulo == 1,STR0131,STR0132)},oPanel,,,,,,.T.,,,100,030,,,,,,.F.) //"Status Inicial:"#"Status pós-ajustes:"	

If nTitulo==2

	oSayPenR := TSay():New(nLin,oPanel:NCLIENTWIDTH * 0.20,{||STR0134 + '<font size="3"><b>' + AllTrim(Str(nPenDep)) + '</b>' },oPanel,,,,,,.T.,,,100,030,,,,,,.T.) //Pendentes:
	oSayAju  := TSay():New(nLin,oPanel:NCLIENTWIDTH * 0.35,{||STR0135 + '<font size="3"><b>' + AllTrim(Str(nAjust)) + '</b>' },oPanel,,,,,,.T.,,,100,030,,,,,,.T.) //Ajustados:

	nLin+= (oPanel:NCLIENTHEIGHT * 0.15)
	oSayTR := TSay():New(oPanel:NCLIENTHEIGHT -(oPanel:NCLIENTHEIGHT * 0.7),005,{||'<font size="3">' + STR0133 + '<b>' + AllTrim(Str(nTotRegs)) + '</b>'},oPanel,,,,,,.T.,,,100,030,,,,,,.T.) //Total de Registros:	

	oBttRvd  := TButton():New(oPanel:NCLIENTHEIGHT -(oPanel:NCLIENTHEIGHT * 0.65),oPanel:NCLIENTWIDTH * 0.37, STR0136,; //"Re-avaliar Pendencias"
	oPanel,{||FWMsgRun(,{||FAtuPan(lMaisD1,cStatus,aEvents,lMultTp,aCampos,@nTotRegs,nPenAnt,@nPenDep,@nAjust,lConxTSS,aIDsSel,cIDBrowse,@lCancel,@oProcess,lTempTable,cArqTrbDet)},STR0137,STR0138)}, 65,10,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Validação"#"Re-Avalidando os registros"
	oBttRvd:SetCSS(BTNLINK) //CSSBOTAO
   
   	oBJob3 := TButton():New(oPanel:NCLIENTHEIGHT -(oPanel:NCLIENTHEIGHT * 0.65),oPanel:NCLIENTWIDTH * 0.30,STR0031,oPanel,{||TafVldNProc(),; //"Validar Não Processados"
   	FWMsgRun(,{||FAtuPan(lMaisD1,cStatus,aEvents,lMultTp,aCampos,@nTotRegs,nPenAnt,@nPenDep,@nAjust,.F.,aIDsSel,cIDBrowse,@lCancel,@oProcess,lTempTable,cArqTrbDet)},STR0137,STR0138)}, 75,10,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Validação"#"Re-Avalidando os registros"
   	oBJob3:SetCSS(BTNLINK) 

	oBtSair := TButton():New(oPanel:NCLIENTHEIGHT -(oPanel:NCLIENTHEIGHT * 0.7),oPanel:NCLIENTWIDTH * 0.47, STR0106,oPanel,{||oDlg1:End()}, 30,12,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Sair" 
	oBtSair:SetCSS(CSSBOTAO)
	
Else
	nLin+= (oPanel:NCLIENTHEIGHT * 0.112)
	oSayTR := TSay():New(nLin,005,{||'<font size="3">' + STR0133 + '<b>' + AllTrim(Str(nTotRegs)) + '</b>'},oPanel,,,,,,.T.,,,100,030,,,,,,.T.) //Total de Registros:	


	oSayPenC := TSay():New(nLin,oPanel:NCLIENTWIDTH * 0.20,{||'<font size="3">' + STR0134 +' <b>' + AllTrim(Str(nPenAnt)) + '</b>' },oPanel,,,,,,.T.,,,100,030,,,,,,.T.) //Pendentes:

	nLin += (oPanel:NCLIENTHEIGHT * 0.11)
	
  	cMsgHelp := FONT_HELP_1
	cMsgHelp += STR0140 + ' <b>' + STR0141 + '</b> ' + STR0145 + ' <b>' + STR0142 + '</b>. '  //São considerados pendentes os registros cujo o status é igual a#INVÁLIDO#INCONSISTENTE
	cMsgHelp += STR0143 //'Clicando 2 vezes em cima de um registro será aberto uma janela para edição do mesmo caso o status seja igual '
	cMsgHelp += STR0144 //'a um dos dois citados anteriormente, caso contrario a janela será aberta em modo de visualização.'
	oSHelp	:= TSay():New(nLin,005,{||cMsgHelp},oPanel,,,,,,.T.,,,oPanel:NCLIENTWIDTH * 0.49,030,,,,,,.T.) 	
  	
EndIf

Return Nil 

/*/{Protheus.doc} FAtuPan
Atualiza as informações do browse
@author evandro.oliveira
@since 16/03/2016
@version 1.0
@param lMaisD1, ${param_type}, (Indica que existe mais de 1 evento no browse)
@param cStatus, character, (Status de acordo com a parametrização inicial)
@param aEvents, array, (Array com as informações do evento)
@param lMultTp, ${param_type}, (Indica que existe eventos de diferentes 
tipos ex: Periodicos,Não Periodicos etc..)
@param aCampos, array, (Campos do browse)
@param nTotRegs, numérico, (Numero total de registros no browse)
@param nPenAnt, numérico, (Numero de registros pendentes Inicialmente)
@param nPenDep, numérico, (Numero de registros pendentes após a re-avalição
dos itens)
@param nAjust, numérico, (Numero de registros ajustados)
@param lConxTSS, logico , (Informa se ha conexao com servidor TSS)
@param aIDsSel, array, (Ids do Trabalhador)
@param lCancel, logico, (variavel de controle do cancelamento da barra de processo)
@param cArqTrbDet, character, arquivo de trabalho do monitor de detalhamento
@return ${Nil}
/*/
Static Function FAtuPan( lMaisD1, cStatus, aEvents, lMultTp, aCampos, nTotRegs, nPenAnt, nPenDep, nAjust, lConxTSS, aIDsSel, cIDBrowse,lCancel,oProcess,lTempTable,cArqTrbDet)

	Local cErroSQL := ""

	Default lTempTable := .F. 

	If lTempTable
		If !TafDelTempTable(cArqTrbDet:GetRealName(),@cErroSQL)
			MsgInfo (cErroSQL,"Exclusão Tabela Temporária") 
		EndIf 
	Else
		DBSelectArea( cAliasDet )
		ZAP
	EndIf 

	BuildTemp( cStatus, aEvents, aIDsSel, cIDBrowse, aCampos, @nTotRegs, lConxTSS, nPenAnt, @nPenDep, lMaisD1, .T.,@lCancel,@oProcess)

nAjust := nPenAnt - nPenDep

oMBrowse:Refresh( .T. )

Return()


//--------------------------------------------------------------------
/*/{Protheus.doc} TafVldNProc

Função chamada para validar registros não processados considerando a
filial do registro

@Author	Felipe Rossi Moreira
@Since	21/03/2018

@Version 1.0
/*/
//---------------------------------------------------------------------
Static Function TafVldNProc()

Local nF			as numeric
Local cOrigFilAnt	as char
Local aFiliais		as array
Local aAreaDet		as array

aAreaDet := (cAliasDet)->( GetArea() )
cOrigFilAnt := cFilAnt
aFiliais := {}

//Verifica as filiais na lista
(cAliasDet)->( dbGoTop() )
while (cAliasDet)->( !Eof() )
	if !Empty((cAliasDet)->FILIAL) .And. (aScan(aFiliais, (cAliasDet)->FILIAL) <= 0)
		aAdd(aFiliais, (cAliasDet)->FILIAL)
	endif
	(cAliasDet)->( dbSkip() )
enddo

//Executa a fiial para cada filial
For nF := 1 to Len(aFiliais)
	cFilAnt := aFiliais[nF]
	TAFAINTEG(,3,,,,,"3")
Next nF

cFilAnt := cOrigFilAnt
(cAliasDet)->( RestArea(aAreaDet) )

Return Nil



//---------------------------------------------------------------------
/*/{Protheus.doc} BuildTemp

Construção da consulta a banco de dados para preenchimento do arquivo temporário.

@Param		cStatus		-	Status de filtro dos registros
			aEvents		-	Eventos selecionados
			aIDsTrb		-	IDs do(s) trabalhador(es) selecionados
			cIDBrowse	-	Identificador do Browse executor
			aCampos		-	Campos para tabela temporária
			nTotRegs	-	Contador do total de registros ( referência )
			lConxTSS	-	Indicador do conexão com TSS
			nPenAnt		-	Contador de registros pendentes ( referência )
			nPenDep		-	Contador de registros pendentes após ajuste ( referência )
			lMaisD1		-	Indicador de seleção de mais de 1 evento
			lUpdate		-	Indicador de execução de Atualização do Painel
			lCancel		- 	Variavel de controle do botão de cancelamento da barra de processo
			oProcess	-   Objeto MSNewProcess

@Author		Felipe C. Seolin
@Since		14/07/2017
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function BuildTemp( cStatus, aEvents, aIDsTrb, cIDBrowse, aCampos, nTotRegs, lConxTSS, nPenAnt, nPenDep, lMaisD1, lUpdate ,lCancel,oProcess )

Local cQuery	 as character
Local cAuxDesc	 as character
Local cBanco	 as character
Local cTAFKEY	 as character
Local cAuxFil	 as character
Local cAuxTrab	 as character
Local cAliasLay  as character
Local cLayout    as character
Local cDescEvt   as character
Local cNomeFunc  as character
Local cTagEvt    as character
Local cIdTrab    as character
Local cCmpData   as character
Local cTipoEvt   as character
Local cCmpDescr  as character
Local cRelacTrb  as character
Local cIniEsoc	 as character
Local cVerSchema as character
Local nX		 as numeric
Local nY		 as numeric
Local nZ		 as numeric
Local nRange	 as numeric
Local nVolume	 as numeric
Local nI		 as numeric
Local aTAFKEY	 as array
Local lTAFKEY	 as logical
Local lVirgula	 as logical
Local lEvtMarcado as logical

Default aIDsTrb	:=	{}
Default lUpdate	:=	.F.
Default cIDBrowse := ""
Default lCancel := .F.

cQuery		:=	""
cAuxDesc	:=	""
cBanco		:=	AllTrim( TCGetDB() )
cTAFKEY		:=	""
cAuxFil		:=	""
cAuxTrab	:=	""
cAliasLay   :=  ""
cLayout     :=  ""
cDescEvt    :=  ""
cNomeFunc   :=  ""
cTagEvt     :=  ""
cIdTrab     :=  ""
cCmpData    :=  ""
cTipoEvt    :=  ""
cCmpDescr   :=  ""
cRelacTrb   :=  ""
cIniEsoc	:= SuperGetMv('MV_TAFINIE',.F.," ")
cVerSchema	:= SuperGetMv('MV_TAFVLES',.F.,"02_04_01")
nX			:=	0
nY			:=	0
nZ			:=	0
nI 			:=  0
nRange		:=	5
nVolume		:=	1
aTAFKEY		:=	{}
lTAFKEY		:=	.F.
lVirgula	:=	.F.

//Zerar contadores a cada vez que executar a construção do temporário
nTotRegs := 0
nPenDep := 0

If !Empty( paramTAFKEY )
	aTAFKEY	:=	StrToKArr( paramTAFKEY, "," )

	For nX := 1 to Len( aTAFKEY )
		cTAFKEY += "'" + AllTrim( aTAFKEY[nX] ) + "'" + ","
	Next nX

	cTAFKEY := SubStr( cTAFKEY, 1, Len( cTAFKEY ) - 1 )

	lTAFKEY	:= !Empty( cTAFKEY )
EndIf

//Verifica se o Evento foi Selecionado //Realizar Refatoração desta função
For nX := 1 To Len(aEventosParm)
	If aEventosParm[nX][2]
		For nI := 1 To Len(aEventosParm[nX][1])
			
			nPos := aScan(aEvents,{|x|x[4] == aEventosParm[nX][1][nI][2] })
			If nPos > 0
				aEventosParm[nX][1][nI][12] := .T. 
			Else
				aEventosParm[nX][1][nI][12] := .F. 
			EndIf
			
		Next nI
	EndIf
Next nX

For nI := 1 To Len(aEventosParm)

	If lCancel //Cancelamento da barra de processo
		nI := Len(aEventosParm)+1
	EndIf 

	nEventos := Len(aEventosParm[nI][1]) 
	
	//Verifico se o Tipo de Evento foi Marcado e se o mesmo faz parte do escopo da query, tenho que pegar os mensais e os eventuais por
	//causa dos eventos que não tem relação com o trabalhador.	
	If nEventos > 0 .And. aEventosParm[nI][2] .And. aEventosParm[nI][3] $ EVENTOS_INICIAIS[2] + EVENTOS_MENSAIS[2] + EVENTOS_EVENTUAIS[2] 
		For nX := 1 To nEventos 
		
			lEvtMarcado	:= aEventosParm[nI][1][nX][12] 
			
			If lEvtMarcado
		
				cAliasLay := aEventosParm[nI][1][nX][1] //Alias do Evento
				cLayout   := aEventosParm[nI][1][nX][2] //Layout
				cDescEvt  := aEventosParm[nI][1][nX][3] //Descrição do evento
				cNomeFunc := aEventosParm[nI][1][nX][4] //Função de geração do XML
				cTagEvt   := aEventosParm[nI][1][nX][5] //Tag de Identificação do Evento	
				cIdTrab   := aEventosParm[nI][1][nX][6] //Nome do campo relativo ao Id do Trabalhador
				cCmpData  := aEventosParm[nI][1][nX][7] //Campo que determina o periodo ou data do evento
				cTipoEvt  := aEventosParm[nI][1][nX][8] //Tipo do Evento
				cCmpDescr := aEventosParm[nI][1][nX][10] //Campo de descrição do evento no monitor do e-Social. Deve ser um campo que identifique o registro ex: Nome do trabalhador, Desc. Rubrica etc.
				cRelacTrb := aEventosParm[nI][1][nX][11] //Define se o evento tem relação com o Trabalhador  
		
				//Verifico se o tipo de evento é correspondente ao browse se não for eu pulo.
				If cIDBrowse $ "Eventos|EvtsPer|Trabalhador" .And. (cTipoEvt == EVENTOS_INICIAIS[2] .Or. cRelacTrb == "S")
					Loop
				EndIf
				
				If cIDBrowse == "Tabelas" .And. (cTipoEvt != EVENTOS_INICIAIS[2]  .And. (cTipoEvt $ EVENTOS_MENSAIS[2] + EVENTOS_EVENTUAIS[2] .And. Empty(cRelacTrb)))
					Loop
				EndIf
				
				If !Empty( AllTrim( cQuery ) )
					If nVolume > nRange
						cQuery := ChangeQuery( cQuery )
						FillTemp( cQuery, aCampos, @nTotRegs, @nPenAnt, @nPenDep, lConxTSS, cStatus, aIDsTrb, lMaisD1, lUpdate,lCancel,oProcess)
						nVolume := 1
						cQuery := ""
					Else
						cQuery += " UNION ALL "
						nVolume ++
					EndIf
				EndIf
				
				cQuery += "SELECT DISTINCT '" + cLayout + "' EVENTO "
				cQuery += " ," + cAliasLay + "." + cAliasLay + "_FILIAL FILIAL "
				cQuery += " ," + cAliasLay + "." + cAliasLay + "_STATUS XSTATUS "
				cQuery += " ,TAFKEY TAFKEY "
				cQuery += " ," + cAliasLay + "." + cAliasLay + "_ID ID "
		
				If AllTrim( cLayout ) $ "S-1020|S-1030|S-1035|S-1040|S-1050|S-1060"
					cQuery += " ," + cAliasLay + "." + cAliasLay + "_CODIGO CODIGO "
				ElseIf AllTrim( cLayout ) $ "S-1000"
					cQuery += " ," + cAliasLay + "." + cAliasLay + "_FILTAF CODIGO "
				ElseIf AllTrim( cLayout ) $ "S-1005"
					cQuery += " ," + cAliasLay + "." + cAliasLay + "_NRINSC CODIGO "
				ElseIf AllTrim( cLayout ) $ "S-1010"
					cQuery += " ," + cAliasLay + "." + cAliasLay + "_CODRUB CODIGO "
				ElseIf AllTrim( cLayout ) $ "S-1070"
					cQuery += " ," + cAliasLay + "." + cAliasLay + "_NUMPRO CODIGO "
				ElseIf AllTrim( cLayout ) $ "S-1080"
					cQuery +=  " ," + cAliasLay + "_CNPJOP CODIGO "
				Else
					cQuery += " ,' ' CODIGO "
				EndIf
		
				If cTipoEvt == EVENTOS_INICIAIS[2]
					cAuxDesc := getDescrTabs(cLayout, cBanco) 
				ElseIf cTipoEvt == EVENTOS_EVENTUAIS[2]
					cAuxDesc := getDescrPeriodicos(cLayout)
				ElseIf cTipoEvt == EVENTOS_MENSAIS[2]
					cAuxDesc := getDescrNaoPeriodicos(cLayout)
				Else
					cAuxDesc := "' '"
				EndIf
		
				cQuery += " ," + cAuxDesc + " DESCR "
		
				If cTipoEvt == EVENTOS_INICIAIS[2]
					cQuery += " ," + cAliasLay + "." + cAliasLay + "_DTINI INIVALD "
					cQuery += " ," + cAliasLay + "." + cAliasLay + "_DTFIN FINVALID "
				Else
					cQuery += " ,' ' INIVALD "
					cQuery += " ,' ' FINVALID "
				EndIf
		
				If cTipoEvt <> EVENTOS_MENSAIS[2]
					cQuery += " , ' ' INDAPU "
					cQuery += " ,' ' PERAPU "
				Else
					cQuery += " ," + cAliasLay + "." + cAliasLay + "_INDAPU INDAPU "
					cQuery += " ," + cAliasLay + "." + cAliasLay + "_PERAPU PERAPU "
				EndIf
				
				cQuery += " ,' ' MENSG "
				cQuery += " ,' ' XMLERRO "
				cQuery += " ,' ' DATALI "
				cQuery += " ,' ' REGRA "
				cQuery += " ," + cAliasLay + "." + cAliasLay + "_PROTUL RECIBO "
				cQuery += " ," + cAliasLay + "." + cAliasLay + "_VERSAO VERSAO "
				cQuery += " ," + cAliasLay + ".R_E_C_N_O_ RECNO "
				cQuery += " ,'" + cNomeFunc + "' FUNCAO "
				cQuery += " ,'" + cAliasLay + "' ALIAS "
				cQuery += " ,'" + cLayout + "' LAYOUT "
				cQuery += " ,'" + cTagEvt + "' CREGNODE "
				cQuery += " ,'" + cAliasLay + "' TABELA "

				If TafColumnPos( cAliasLay + "_STASEC" )
					cQuery += " ," + cAliasLay + "_STASEC EXTEMP "
				Else
					cQuery += " , ' ' EXTEMP "
				EndIf
				
				If TafColumnPos( cAliasLay + "_XMLREC" )
					cQuery += " ," + cAliasLay + "_XMLREC XMLENV "
				Else
					cQuery += " , ' ' XMLENV "
				EndIf
		
				cQuery += "FROM " + RetSqlName( cAliasLay ) + " " + cAliasLay + " "
				
		        If cLayout == "S-2200"

		        	cQuery += " INNER JOIN " + RetSqlName("CUP") + " CUP ON C9V_FILIAL = CUP_FILIAL "
					cQuery += " AND C9V_ID = CUP_ID "
					cQuery += " AND C9V_VERSAO = CUP_VERSAO "
					cQuery += " AND CUP.D_E_L_E_T_ <> '*' "
					cQuery += TafMonPVinc(cIniEsoc,cVerSchema,cLayout,,,cTipoEvt)

		        EndIf
		
				If lTAFKEY
					cQuery += "INNER JOIN TAFXERP TAFXERP "
					cQuery += "   ON TAFXERP.TAFALIAS = '" + cAliasLay +  "' "
					cQuery += "  AND TAFXERP.TAFRECNO = " + cAliasLay + ".R_E_C_N_O_ "
					cQuery += "  AND TAFXERP.TAFKEY IN ( " + cTAFKEY + " ) "
					cQuery += "  AND TAFXERP.D_E_L_E_T_ = '' "
				Else

					//Tratamento específico para ORACLE que não aceita LEFT JOIN com uma tabela onde o
					//on utiliza uma SubQuery
					If cBanco == "ORACLE" .Or. cBanco == "OPENEDGE" 
						
						cQuery += "LEFT JOIN "
						cQuery += " ( "
						cQuery += "    SELECT C.TAFKEY, C.TAFALIAS, C.TAFRECNO FROM TAFXERP C WHERE C.D_E_L_E_T_ <> '*' 
						cQuery += "    AND C.R_E_C_N_O_ = "
						cQuery += "        ( "
						cQuery += "			 SELECT MAX( B.R_E_C_N_O_ ) RECNO "
						cQuery += "          FROM TAFXERP B "
						cQuery += "			 WHERE B.TAFALIAS = C.TAFALIAS "
						cQuery += "          AND B.TAFRECNO = C.TAFRECNO "
						cQuery += "          AND B.D_E_L_E_T_ = '' "						
						cQuery += "        ) "
						cQuery += "  ) TAFXERP
						cQuery += " ON TAFXERP.TAFALIAS = '" + cAliasLay +  "' "
						cQuery += " AND TAFXERP.TAFRECNO = " + cAliasLay + ".R_E_C_N_O_ "

					Else
						If cBanco == "DB2"

							cQuery += "LEFT JOIN ( "
							cQuery += "SELECT * "
							cQuery += "  FROM TAFXERP SUBTAFX "
							cQuery += " WHERE SUBTAFX.D_E_L_E_T_ = '' "
							cQuery += "ORDER BY SUBTAFX.R_E_C_N_O_ DESC "
							cQuery += " FETCH FIRST 1 ROWS ONLY ) TAFXERP "
							cQuery += "  ON TAFXERP.TAFALIAS = '" + cAliasLay +  "' "
							cQuery += " AND TAFXERP.TAFRECNO = " + cAliasLay + ".R_E_C_N_O_ "

						Else

							cQuery += "LEFT JOIN TAFXERP TAFXERP "
							cQuery += "  ON TAFXERP.TAFALIAS = '" + cAliasLay +  "' "
							cQuery += " AND TAFXERP.TAFRECNO = " + cAliasLay + ".R_E_C_N_O_ "
							cQuery += " AND TAFXERP.TAFKEY = ( "
						
							If !( cBanco $ ( "INFORMIX|DB2|OPENEDGE|MYSQL|POSTGRES" ) )
								cQuery += "SELECT TOP 1 B.TAFKEY TAFKEY "
							Else
								cQuery += "SELECT B.TAFKEY TAFKEY "
							EndIf
			
							cQuery += "FROM TAFXERP B "
							cQuery += "WHERE B.TAFALIAS = TAFXERP.TAFALIAS "
							cQuery += "  AND B.TAFRECNO = TAFXERP.TAFRECNO "
							cQuery += "  AND B.D_E_L_E_T_ = '' "
					
							cQuery += "  AND TAFXERP.D_E_L_E_T_ = '' "
			
							If cBanco == "DB2"
								cQuery += "ORDER BY B.R_E_C_N_O_ DESC "
								cQuery += "FETCH FIRST 1 ROWS ONLY "
							ElseIf cBanco $ "POSTGRES|MYSQL"
								cQuery += "ORDER BY B.R_E_C_N_O_ DESC LIMIT 1 "
							ElseIf cBanco <> "INFORMIX"
								cQuery += "ORDER BY B.R_E_C_N_O_ DESC "
							EndIf
			
							cQuery += " ) "
						EndIf
					Endif
				EndIf
		
				If "'" $ cStatus
					cQuery += "WHERE " + cAliasLay + "." + cAliasLay + "_STATUS IN (" + cStatus + ") "
				Else
					cQuery += "WHERE " + cAliasLay + "." + cAliasLay + "_STATUS IN ('" + cStatus + "') "
				EndIf

				If cAliasLay == "C9V" .or. cAliasLay == "C91"
					cQuery += "  AND " + cAliasLay + "." + cAliasLay + "_NOMEVE = '" + StrTran( cLayout, "-", "" ) + "' "
				EndIf
		
				cQuery += "  AND " + cAliasLay + ".D_E_L_E_T_ <> '*' "

				If cAliasLay == "CM6"
					cQuery += "  AND ( CM6_ATIVO = '1' OR CM6_STASEC = 'E' OR ( CM6_ATIVO = '2' AND CM6_STATUS NOT IN ('4','7') AND CM6_PROTUL = ' ' ) )"
				ElseIf TafColumnPos( cAliasLay + "_STASEC" )
					cQuery += "  AND (" + cAliasLay + "." + cAliasLay + "_ATIVO = '1'  OR " + cAliasLay + "." +cAliasLay + "_STASEC = 'E' )"					
				Else
					cQuery += "  AND " + cAliasLay + "." + cAliasLay + "_ATIVO = '1' "
				EndIf

				//Os Eventos de tabela não usam o S-3000 por isso eu considero o Status E
				If cTipoEvt != EVENTOS_INICIAIS[2]
					cQuery += " AND " + cAliasLay + "_STATUS <> 'E'
				EndIf
		
				If cTipoEvt == EVENTOS_MENSAIS[2] .Or. cAliasLay $ "CMJ"  
					cQuery += " AND ( "
					cQuery += " (" + cAliasLay + "_INDAPU = '1' " 
					cQuery += " AND " + cAliasLay + "." + cCmpData + " >= '" + AnoMes(paramDataInicial) + "'" 
					cQuery += " AND " + cAliasLay + "." + cCmpData + " <= '" + AnoMes(paramDataFim) + "')"
					cQuery += " OR (" + cAliasLay + "_INDAPU = '2' " 
					cQuery += " AND " + cAliasLay + "." + cCmpData +  " BETWEEN '" + AllTrim(Str(Year(paramDataInicial))) + "' AND '" + AllTrim(Str(Year(paramDataFim))) + "')" 
					cQuery += " OR (" + cAliasLay + "_INDAPU = ' ' " 
					cQuery += " AND " + cAliasLay + "." + cCmpData + " = ' ' AND '" + cAliasLay + "' = 'CMJ')" //Gera o evento 3000 quando nao for mensal.
					cQuery += ")"				
				ElseIf cTipoEvt == EVENTOS_EVENTUAIS[2] .And. !Empty(AllTrim(cCmpData)) .And. cAliasLay != "CMJ" 
					cQuery += " AND " + cAliasLay + "." + cCmpData + " >= '" + DtoS(paramDataInicial) + "'" 
					cQuery += " AND " + cAliasLay + "." + cCmpData + " <= '" + DtoS(paramDataFim) + "'"			
				EndIf

				//Só pego S-1000 da matriz
				If cAliasLay == "C1E"
					cQuery += " AND C1E_MATRIZ = 'T' "
				EndIf

				If cLayout == "S-2300" 
					cQuery += TafMonPSVinc(cIniEsoc,cVerSchema,cLayout) 
				EndIf

				If cAliaslay ==  "CM6"
		        	cQuery+= " AND (( "
					cQuery+= TafMonPAfast(cVerSchema)
					cQuery+= " ) " 	
				EndIf
				
				/*+--------------------------------------------------------------------------------------+
				  | Quando a variável aIDsTrb está preenchida, foi realizada uma ou mais seleções        |
				  | no Browse do Trabalhador, neste caso precisa filtrar por Id + Filial do Trabalhador. |
				  +--------------------------------------------------------------------------------------+*/
				If Len( aIDsTrb ) > 0 .And. cTipoEvt != EVENTOS_INICIAIS[2] .And. Empty(cRelacTrb)
					For nY := 1 to Len( aIDsTrb )
						If nY == 1
							cQuery += "  AND ( "
						Else
							cQuery += " OR "
						EndIf
		
						cQuery += " ( " + cAliasLay + "." + cAliasLay + "_FILIAL = '" + aIDsTrb[nY][1] + "' "
						cQuery += " AND " + cAliasLay + "." + cIdTrab + " IN ("
		
						lVirgula := .F.
						For nZ := 1 to Len( aIDsTrb[nY][2] )
							Iif( lVirgula, cAuxTrab += ",", )
							cAuxTrab += "'" + aIDsTrb[nY][2][nZ] + "'"
							lVirgula := .T.
						Next nZ
		
						cQuery += cAuxTrab
						cQuery += " ) ) "
						cAuxTrab := ""
					Next nY
		
					cQuery += " ) "
				Else
					If paramVisao == 1 .Or. (cTipoEvt == EVENTOS_INICIAIS[2]) .Or. cRelacTrb == "S"
						/*+--------------------------------------------------------------------------+
						  | Quando o aIDsTrb está vazio, foi chamada de um duplo-clique ou do browse |
						  | de tabelas. Neste caso, pego as filiais selecionadas na tela de filtro.  |
						  +--------------------------------------------------------------------------+*/
						
						If cAliasLay == "C1E"
							cQuery += "  AND " + cAliasLay + "." + cAliasLay + "_FILTAF IN ( "
						Else
							cQuery += "  AND " + cAliasLay + "." + cAliasLay + "_FILIAL IN ( "
						Endif
						
						lVirgula := .F.
						
						For nY := 1 to Len( paramFiliais )
							If paramFiliais[nY][1]
								
								Iif( lVirgula, cAuxFil += ",", )
								
								if cAliasLay == 'C1E'
									cAuxFil += "'" + paramFiliais[nY][2] + "'"
								else	
									cAuxFil += "'" +  xFilial( cAliasLay, paramFiliais[nY][2] ) + "'"
								endif
								
								lVirgula := .T.
							EndIf
						Next nY
		
						cQuery += cAuxFil
						cQuery += " ) "
						cAuxFil := ""
					Else
						/*+-----------------------------------------------------------------+
						  | Na Visão por Trabalhador, pego as informações de Filial e Id do |
						  | Trabalhador do registro posicionado no Browse do Trabalhador.   |
						  +-----------------------------------------------------------------+*/
						cQuery += "  AND " + cAliasLay + "." + cAliasLay + "_FILIAL = '" + ( cAliasTrb )->C9V_FILIAL + "' "
						cQuery += "  AND " + cAliasLay + "." + cIdTrab + " = '" + ( cAliasTrb )->C9V_ID + "' "
					EndIf
				EndIf

				If cAliaslay ==  "CM6"
					cQuery += ")"
				EndIf
		
				//Só considera Evento do eSocial
			  	If AllTrim( cLayout ) $ "S-1070"
			  		cQuery += "  AND " + cAliasLay + "." + cAliasLay + "_ESOCIA = '1' "
			  	EndIf
			EndIf
		Next nX
	EndIf
Next nI
  
If !Empty( cQuery )
	 cQuery := ChangeQuery( cQuery )
	FillTemp( cQuery, aCampos, @nTotRegs, @nPenAnt, @nPenDep, lConxTSS, cStatus, aIDsTrb, lMaisD1, lUpdate,@lCancel,@oProcess)
EndIf   
 
Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} FillTemp

Preenchimento do arquivo temporário.

@Param		cQuery		-	Estrutura da consulta
			aCampos		-	Campos para tabela temporária
			nTotRegs	-	Contador do total de registros ( referência )
			nPenAnt		-	Contador de registros pendentes ( referência )
			nPenDep		-	Contador de registros pendentes após ajuste ( referência )
			lConxTSS	-	Indicador do conexão com TSS
			cStatus		-	Status de filtro dos registros
			aIDsSel		-	IDs do(s) trabalhador(es) selecionados
			lMaisD1		-	Indicador de seleção de mais de 1 evento

@Author		Felipe C. Seolin
@Since		14/07/2017
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FillTemp( cQuery, aCampos, nTotRegs, nPenAnt, nPenDep, lConxTSS, cStatus, aIDsSel, lMaisD1, lUpdate,lCancel,oProcess)

Local cAuxEvt		as character
Local cIdUnic		as character
Local cAliasAux		as character
Local cRegra		as character
Local cDataLim		as character
Local cChave		as character
Local nX			as numeric
Local nY			as numeric
Local nZ			as numeric
Local nAuxSts		as numeric
Local nTamID		as numeric
Local nTamVer		as numeric
Local nTamEvt		as numeric
Local nPendentes	as numeric
Local nQtdRegs		as numeric 
Local aReg4Trans	as array
Local aAreaT0X		as array
Local aAreaCUP		as array
Local aAreaCUU		as array
Local aAreaT3A		as array
Local lEnd			as logical
Local lJob			as logical 
Local cFilBkp		as character
Local lNewProcess	as logical 

cAuxEvt		:=	""
cIdUnic		:=	""
cAliasAux	:=	GetNextAlias()
cRegra		:=	""
cDataLim	:=	""
cChave		:=	""
nX			:=	0
nY			:=	0
nZ			:=	0
nAuxSts		:=	0
nTamID		:=	0
nTamVer		:=	0
nTamEvt		:=	0
nPendentes	:=	0
nQtdRegs	:=  0
aReg4Trans	:=	{}
aAreaCUP	:=	CUP->( GetArea() )
aAreaCUU	:=	CUU->( GetArea() )
aAreaT3A	:=	T3A->( GetArea() )
lEnd		:=	.F.
cFilBkp		:= cFilAnt
lJob		:= isBlind()
lNewProcess := .F. 

If ValType(oProcess) == "O"
	lNewProcess := .T. // Informa que a barra de processamento é um MsNewProcess
EndIf 


If !Empty( cQuery )

	If TAFAlsInDic( "T0X" )
		aAreaT0X :=	T0X->( GetArea() )
		T0X->( DBSetOrder( 3 ) )
	EndIf
	
//	MemoWrite("D:\memowrite\tafmondet.txt", cQuery )
	TCQuery cQuery New Alias ( cAliasAux )

	If !lJob .And. lNewProcess
		oProcess:IncRegua1("Criando monitor de detalhamento .")
		Count To nQtdRegs
		(cAliasAux)->(dbGoTop())
		oProcess:SetRegua2(nQtdRegs)	                        
	Endif 

	If !lUpdate
		nTamId := GetSX3Cache( "C1E_ID", "X3_TAMANHO" )
		nTamVer := GetSX3Cache( "C1E_VERSAO", "X3_TAMANHO" )
		nTamEvt := GetSX3Cache( "C8E_CODIGO", "X3_TAMANHO" )
	EndIf
	
	While ( cAliasAux )->( !Eof() ) .And. !lCancel
		RecLock( cAliasDet, .T. )

		For nX := 1 to Len( aCampos )
			If Empty( aCampos[nX][7] ) .Or. aCampos[nX][7] == "CRECIBO"
				If lUpdate
					( cAliasDet )->&( aCampos[nX][2] ) := Iif( aCampos[nX][1] == STR0112, Iif( Empty( ( cAliasAux )->&( aCampos[nX][2] ) ), STATUS_NAO_PROCESSADO[1], Val( ( cAliasAux )->&( aCampos[nX][2] ) ) ), ( cAliasAux )->&( aCampos[nX][2] ) ) //"Status"
				Else
					If aCampos[nX][2] == "XSTATUS"
						( cAliasDet )->&( aCampos[nX][2] ) := Iif( Empty( ( cAliasAux )->&( aCampos[nX][2] ) ), STATUS_NAO_PROCESSADO[1], Val( ( cAliasAux )->&( aCampos[nX][2] ) ) )
					ElseIf aCampos[nX][2] == "DESCR"
						( cAliasDet )->&( aCampos[nX][2] ) := Iif( ValType( ( cAliasAux )->&( aCampos[nX][2] ) ) == "N", AllTrim( Str( ( cAliasAux )->&( aCampos[nX][2] ) ) ), ( cAliasAux )->&( aCampos[nX][2] ) )
					Else
						( cAliasDet )->&( aCampos[nX][2] ) := ( cAliasAux )->&( aCampos[nX][2] )
					EndIf
				EndIf
			EndIf
		Next nX

		nTotRegs ++

		If !lJob .And. lNewProcess
			oProcess:IncRegua2("Populando interface de detalhamento. " + AllTrim(Str(nTotRegs)) + "/" + AllTrim(Str(nQtdRegs))) 
		EndIf 

		nAuxSts := ( cAliasDet )->XSTATUS

		//Como eu não tenho uma tabela para gravar as inconsistências tenho que ficar verificando 
		//os registros que já retornaram erro para poder conseguir pegar a descrição do erro no TSS
		//e assim conseguir mostrar no detalhamento.
		If nAuxSts == STATUS_SEM_RETORNO_GOV[1] .Or. nAuxSts == STATUS_INCONSISTENTE[1] 
			If lConxTSS
				If Empty( aReg4Trans ) .Or. ( nPos := aScan( aReg4Trans, { |x| x[4] == AllTrim( ( cAliasAux )->LAYOUT ) } ) ) == 0
					aAdd( aReg4Trans, TAFRotinas( AllTrim( ( cAliasAux )->LAYOUT ), 4, .F., 2 ) )
				EndIf
			Else
				( cAliasDet )->MENSG := STR0146 //"Servidor TSS desconectado."#
			EndIf
		ElseIf nAuxSts == STATUS_TRANSMITIDO_OK[1]
			( cAliasDet )->MENSG  := STATUS_TRANSMITIDO_OK[3]
		ElseIf nAuxSts == STATUS_INVALIDO[1]

			cIdUnic := STRTRAN((cAliasAux)->EVENTO,"-","") + AllTrim((cAliasAux)->ID) + AllTrim((cAliasAux)->VERSAO)
			cFilAnt := (cAliasAux)->FILIAL //Ajusta a Filial para posicionamento da T0X

			If TAFAlsInDic( "T0X" ) .and. T0X->( MsSeek( xFilial( "T0X" ) +cIdUnic) )
				( cAliasDet )->MENSG := STR0165 + T0X->T0X_PREDEC
			Else
				( cAliasDet )->MENSG := STATUS_INVALIDO[3]
			EndIf

		ElseIf nAuxSts == STATUS_VALIDO[1]
			( cAliasDet )->MENSG := STATUS_VALIDO[3]
		ElseIf nAuxSts == STATUS_NAO_PROCESSADO[1]
			( cAliasDet )->MENSG := STATUS_NAO_PROCESSADO[3]
		EndIf

		//Considero somente os inválidos e os inconsistentes como pendentes
		If nAuxSts == STATUS_INVALIDO[1] .or. nAuxSts == STATUS_INCONSISTENTE[1]
			nPendentes ++
		EndIf

		//Retorna as regras específicas de transmissão de cada um dos eventos do eSocial
		TafRegra( ( cAliasAux )->ID + ( cAliasAux )->VERSAO, ( cAliasAux )->ALIAS, AllTrim( ( cAliasAux )->LAYOUT ), @cRegra, @cDataLim )

		( cAliasDet )->DATALI := cDataLim
		( cAliasDet )->REGRA := cRegra

		//Zero a variável que será reutilizada
		cRegra := ""

		( cAliasDet )->( MSUnlock() )

		( cAliasAux )->( DBSkip() )
	EndDo

	( cAliasAux )->( DBCloseArea() )

	If !lJob .And. lNewProcess
		oProcess:IncRegua1("")
	EndIf 

	If TAFAlsInDic( "T0X" )
		RestArea( aAreaT0X )
	endif
	RestArea( aAreaCUP )
	RestArea( aAreaCUU )
	RestArea( aAreaT3A )

	nPenDep += nPendentes

	If !lUpdate
		nPenAnt += nPendentes
	EndIf

	lEnd := .F.

	If Len( aReg4Trans ) > 0
		/*+-------------------------------------------------+
		  | Realiza consulta dos registros no WS e atualiza |
		  | status e protocolo no arquivo de trabalho       |
		  +-------------------------------------------------+*/
		//Tenho que mudar o Status para que seja consultado somente o que está transmitido e pendente de transmissão.  
		cStatus := "'" + AllTrim(Str(STATUS_SEM_RETORNO_GOV[1])) 
		cStatus += "','" + AllTrim(Str(STATUS_INCONSISTENTE[1])) 
		cStatus += "','" + AllTrim(Str(STATUS_EXCLUSAO_PENDENTE[1])) + "'"
		FGrvRetTSS( aReg4Trans, lMaisD1, cStatus, aCampos,oProcess)
	//	( cAliasDet )->( DBGoTop() )
	EndIf
Else
	ConOut( "Não houve criação string para Query. - " + FunName() )
EndIf

cFilAnt := cFilBkp //Ajusta a filial

Return()

/*/{Protheus.doc} FGrvRetTSS
Grava o Retono do TSS
@author evandro.oliveira
@since 17/03/2016
@version 1.0
@param aReg4Trans, array, (Array dos itens para a consulta no TSS)
@param lMaisD1, ${param_type}, (Informa que existe eventos de tipos diferentes)
@param cStatus, character, (Status para filtro)
@param aCampos, array, (Campos do Browse)
@return ${Nil}, ${return_description}
/*/
Static Function FGrvRetTSS(aReg4Trans,lMaisD1,cStatus,aCampos,oProcess)

Local cChave		as character
Local nTamId		as numeric
Local nTamVer		as numeric
Local nTamExt		as numeric
Local nX,nZ,nY		as numeric
Local cAuxEvt		as character
Local cDetalhe		as character
Local cTentativas	as character
Local lEnd			as logical
Local lHistProc		as logical
Local lNewProcess	as logical 

Private aRetLnTSS		as array
Private oJsonHistProc	as object

cChave   	:= ""
nTamId   	:= 0
nTamVer  	:= 0
nTamExt  	:= 0
nX		 	:= 0
nZ		 	:= 0
nY 		 	:= 0	
cAuxEvt  	:= ""
cTentativas	:= ""
cDetalhe	:= ""
lEnd     	:= .F.
lNewProcess := .F.

nTamId	 := GetSx3Cache("C1E_ID"	,"X3_TAMANHO")
nTamVer  := GetSx3Cache("C1E_VERSAO","X3_TAMANHO")
nTamEvt  := GetSx3Cache("C8E_CODIGO","X3_TAMANHO")

aRetorno := TAFProc5Tss(.F.,aReg4Trans,cStatus,,,lEnd,,paramFiliais,paramDataInicial,paramDataFim,,,,oProcess)

If ValType(oProcess) == "O"
	lNewProcess := .T. // Informa que a barra de processamento é um MsNewProcess
EndIf 

If lNewProcess 
	oProcess:IncRegua1("Atualizando Interface ...")
	oProcess:SetRegua2(Len(aRetorno))
EndIf 

For nX := 1 To Len(aRetorno)

	If lNewProcess 
		oProcess:IncRegua2("Atualizado status dos registros. Lote: " + AllTrim(Str(nX)) + "/" +  AllTrim(Str(Len(aRetorno))) + "." )
	EndIf 

	For nZ := 1 To Len(aRetorno[nX])
		If lMaisD1
			cChave := Substr(aRetorno[nX][nZ]:cId,1,1) + "-" + Substr(aRetorno[nX][nZ]:cId,2,(nTamEvt+nTamId+nTamVer)-2)
		Else
			cChave := Substr(aRetorno[nX][nZ]:cId,nTamEvt,nTamId+nTamVer)
		EndIf

		aRetLnTSS := aRetorno[nX][nZ]

		If Type("aRetLnTSS:CHISTPROC") <> "U"
			If( !fwJsonDeserialize(aRetLnTSS:CHISTPROC, @oJsonHistProc) .or. Valtype(oJsonHistProc) <> "O" )

				cDetalhe := " Aguardando processamento no TSS. Aguarde mais alguns minutos. " + aRetLnTSS:CHISTPROC

			Else
				If Type("oJsonHistProc:log:detalhe") <> "U"
					cDetalhe	:= Alltrim( Decode64(oJsonHistProc:log:detalhe) )
				Else
					cDetalhe	:= Alltrim( Decode64(oJsonHistProc:log:datalhe) )
				EndIf
				cTentativas	:= oJsonHistProc:log:tentativas
				lHistProc	:= .T.

			EndIf
		Else
			cDetalhe := STR0234 + Chr(10) + Chr(13) +; //"TSS desatualizado"
			 			STR0235 +; //"Em uma liberação mais recente do TSS na central de downloads, "
			 			STR0236 +; //"foi implementado o tratamento que retorna um detalhe maior dos "
			 			STR0237 +; //"processamentos junto ao Governo; para se beneficiar deste recurso, "
			 			STR0238 +; //"é necessário promover a atualização do mesmo, e após isso os detalhes "   
			 			STR0239+ Chr(10) + Chr(13) +; //"serão apresentados."
			 			STR0240 +; //"Importante: Esta atualização nada impacta no fluxo padrão de entrega do "
			 			STR0241 //"eSocial, trata-se apenas de maiores detalhes na apresentação das mensagens."
		EndIf

		cAuxEvt := Substr(aRetorno[nX][nZ]:cId,1,5)
		If (cAliasDet)->(MsSeek(cChave))
			If RecLock((cAliasDet),.F.)
				For nY := 1 To Len(aCampos)
					If !Empty(aCampos[nY][7])
						If aCampos[nY][2] == "HISTPROC" 
							(cAliasDet)->&(aCampos[nY][2]) := iif(lHistProc,"Histórico do processo TSS:" + Chr(10) + Chr(13),"") + cDetalhe + iif(lHistProc, Chr(10) + Chr(13) + "Tentativas: " + AllTrim(cTentativas),"")
						Else
							(cAliasDet)->&(aCampos[nY][2]) := &("aRetorno["+ AllTrim(Str(nX)) + "][" + AllTrim(Str(nZ)) + "]:"+aCampos[nY][7]) + iif(aCampos[nY][2] == "MENSG" .And. lHistProc .And. aRetorno[nX][nZ]:CSTATUS $ "124"," - " + cDetalhe,"")
						EndIf
					ElseIf aCampos[nY][2] == "XSTATUS"
						If !Empty(aRetorno[nX][nZ]:CSTATUS)
							( cAliasDet )->&( aCampos[nY][2] ) := Val(TAFStsXTSS(aRetorno[nX][nZ]:CSTATUS))
						EndIf
					EndIf
				Next nY
				(cAliasDet)->(MsUnlock())
			Else
				ConOut( STR0126 + aRetorno[nX][nY]:cId ) //"Erro na tentativa de bloquear o registro."
			EndIf
		EndIf
	Next nZ
Next nX

If lNewProcess
	oProcess:IncRegua1("")
EndIf 

aSize(aRetorno,0)
aRetorno := Nil 

Return Nil 
//--------------------------------------------------------------------
/*/{Protheus.doc} TafRegra
Valida as regras de transmissão para os eventos do esocial
Esta função é usada para as validações especificas de cada evento

Ex: 1200 - Deve ser transmitido até o dia 07 do mê seguinte ao mês de referência, 
porém se o dia 07 não houver expediente bancário (sábado, domingo e feriados) 
antecipar para  o dia útil anterior

@Param

@Author	Fabio V Santana
@Since	16/04/2015

@Obs

@Version	1.0
/*/
//---------------------------------------------------------------------
Function TafRegra( cChave , cAlias , cLayout , cRegra , cDataLim )

Local dData as date
Local cAno	 as character

dData	:= CTOD("  /  /    ")
cAno	:= ""
cAlias  := alltrim( cAlias )   

If cAlias != 'C1E'

	DbSelectArea( cAlias )
	( cAlias )->( DbSetOrder( 1 ) )

If MsSeek(xFilial(cAlias) + cChave) .And. &( cAlias + "->" + cAlias + "_STATUS" ) <> '4'

	Do Case
		
		Case cLayout $ "S-1200|S-1202|S-1207|S-1210|S-1250|S-1260|S-1270|S-1280|S-1299|S-2205|S-2206|S-2220|S-2240|S-2298"
		
			Do Case
				//Retorno o ultimo dia do mes + 7			
				Case cLayout $ "S-2205|S-2206"
					If !Empty(&( cAlias + "->" + cAlias + "_DTALT" ))
						dData := xFunDtPer( Substr(DTOS(&( cAlias + "->" + cAlias + "_DTALT" )),1,6), .T. , .T.) + 7
					EndIf
				Case cLayout $ "S-2220"				
					If !Empty(&( cAlias + "->" + cAlias + "_DTASO" )) 
						dData := xFunDtPer( Substr(DTOS(&( cAlias + "->" + cAlias + "_DTASO" )),1,6), .T. , .T.) + 7
					EndIF
				Case cLayout $ "S-2240"
					If !Empty(&( cAlias + "->" + cAlias + "_DTINI" ))
						dData := xFunDtPer( Substr(DTOS(&( cAlias + "->" + cAlias + "_DTINI" )),1,6), .T. , .T.) + 7
					EndIf				
				Case cLayout $ "S-2298"
					If !Empty(&( cAlias + "->" + cAlias + "_DTEFEI" ))
						dData := xFunDtPer( Substr(DTOS(&( cAlias + "->" + cAlias + "_DTEFEI" )),1,6), .T. , .T.) + 7 
					EndIf
				OtherWise	
					If !Empty(&( cAlias + "->" + cAlias + "_PERAPU" ))
						dData := xFunDtPer( &( cAlias + "->" + cAlias + "_PERAPU" ), .T. , .T.) + 7
					EndIf	
			EndCase
			
			//Para a correta transmissão, o 7º dia deverá ser uma data valida
			//Porém se o dia 07 não houver expediente bancário (sábado, domingo e feriados) antecipar para o dia útil anterior
			If !Empty(dData)
				dData := DataValida(dData,.F.)
				cDataLim := Substr(DtoS(dData),7,2) + "/" + Substr(DtoS(dData),5,2) + "/" + Substr(DtoS(dData),1,4) 
				cRegra := STR0175 
			Else
				//'Data não preenchida no cadastro, não será possível calcular a data limite para transmissão.'
				cRegra := STR0189
				cDataLim := ''			
			EndIf
			
		Case cLayout $ "S-2190"
		
			If !Empty(&( cAlias + "->" + cAlias + "_DTADMI" ))
				dData := &( cAlias + "->" + cAlias + "_DTADMI" ) -1
				cDataLim := Substr(DtoS(dData),7,2) + "/" + Substr(DtoS(dData),5,2) + "/" + Substr(DtoS(dData),1,4) 
				cRegra := STR0176
			Else
				//'Data não preenchida no cadastro, não será possível calcular a data limite para transmissão.'
				cRegra := STR0189
				cDataLim := ''				
			EndIf	
			
		Case cLayout $ "S-2200"
			
			CUP->(DbSetOrder(1))
			DbSelectArea('CUP')		
			If MsSeek(xFilial("CUP") + cChave)					
				
				T3A->(DbSetOrder(2))
				DbSelectArea('T3A')					
				//Posiciona no evento S-2190 - Cadastro preliminar
				If MsSeek(xFilial("T3A") + C9V->C9V_CPF + DTOS(CUP->CUP_DTADMI) + "1")					
					
					//Registro não transmitido
					If T3A->T3A_STATUS <> '4'				
						//CLT
						If !Empty(CUP->CUP_TPADMI) 
							//Caso não tenha transmitido o evento preliminar (S-2190), a data de envio é um dia antes da admissão.	
							If CUP->CUP_TPADMI == "1"
								If !Empty(CUP->CUP_DTADMI)	
									If C9V->C9V_CADINI <> '1'
										dData := CUP->CUP_DTADMI -1
										cDataLim := Substr(DtoS(dData),7,2) + "/" + Substr(DtoS(dData),5,2) + "/" + Substr(DtoS(dData),1,4) 
										cRegra := STR0179	//Se não houve entrega do S-2190 referente a este CPF, o registro deve ser enviado até o final do dia imediatamente anterior ao início da prestação.																
									EndIf	
								Else
									//'Data não preenchida no cadastro, não será possível calcular a data limite para transmissão.'
									cRegra := STR0189
									cDataLim := ''							
								EndIf
							ElseIf CUP->CUP_TPADMI $ "2|3|4|" 
								If !Empty(CUP->CUP_DTINVI)	
									If C9V->C9V_CADINI <> '1'
										dData := CUP->CUP_DTINVI -1
										cDataLim := Substr(DtoS(dData),7,2) + "/" + Substr(DtoS(dData),5,2) + "/" + Substr(DtoS(dData),1,4) 
										cRegra := STR0251 //"Se não houve entrega do S-2190 referente a este CPF, o registro deve ser enviado até o final do dia imediatamente anterior ao início do vinculo."
									EndIf	
								Else
									//'Data não preenchida no cadastro, não será possível calcular a data limite para transmissão.'
									cRegra := STR0189
									cDataLim := ''							
								EndIf
							Else
								If !Empty(CUP->CUP_DTTRAN)
									If C9V->C9V_CADINI <> '1'	
										dData := CUP->CUP_DTTRAN -1
										cDataLim := Substr(DtoS(dData),7,2) + "/" + Substr(DtoS(dData),5,2) + "/" + Substr(DtoS(dData),1,4) 
										cRegra := STR0252 // "Se não houve entrega do S-2190 referente a este CPF, o registro deve ser enviado até o final do dia imediatamente anterior a data de transferencia."
									EndIf	
								Else
									//'Data não preenchida no cadastro, não será possível calcular a data limite para transmissão.'
									cRegra := STR0189
									cDataLim := ''							
								EndIf
							EndIf	
						//Estatutário
						Else
							If !Empty(CUP->CUP_DTNOME)	
								If C9V->C9V_CADINI <> '1'
									dData := CUP->CUP_DTNOME -1
									cDataLim := Substr(DtoS(dData),7,2) + "/" + Substr(DtoS(dData),5,2) + "/" + Substr(DtoS(dData),1,4) 
									cRegra := STR0253 //"Se não houve entrega do S-2190 referente a este CPF, o registro deve ser enviado até o final do dia imediatamente anterior a Data da Nomeação do Servidor"
								EndIf	
							Else
								//'Data não preenchida no cadastro, não será possível calcular a data limite para transmissão.'
								cRegra := STR0189
								cDataLim := ''							
							EndIf
						EndIf						
					Else
						//Caso o evento preliminar tenha sido transmitido
						//Se houver entrada ou se o registro se tratar de órgão público, deve ser transmitido até o dia 07 do mês seguinte ao mês de referência, 
						//Porém se o dia 07 não houver expediente bancário (sábado, domingo e feriados) antecipar para o dia útil anterior.
						If !Empty(CUP->CUP_DTADMI)
							If C9V->C9V_CADINI <> '1'
								dData := xFunDtPer( Substr(DTOS(CUP->CUP_DTADMI),1,6), .T. , .T.) + 7							
								dData := DataValida(dData,.F.)
								cDataLim := Substr(DtoS(dData),7,2) + "/" + Substr(DtoS(dData),5,2) + "/" + Substr(DtoS(dData),1,4) 
								cRegra := STR0180			
							EndIf	
						Else
							//'Data não preenchida no cadastro, não será possível calcular a data limite para transmissão.'
							cRegra := STR0189
							cDataLim := ''		
						EndIF			
					EndIf 
				Else				
					//CLT
					If !Empty(CUP->CUP_TPADMI) 
						//Caso não tenha transmitido o evento preliminar (S-2190), a data de envio é um dia antes da admissão.	
						If CUP->CUP_TPADMI == "1"
							If !Empty(CUP->CUP_DTADMI)	
								If C9V->C9V_CADINI <> '1'
									dData := CUP->CUP_DTADMI -1
									cDataLim := Substr(DtoS(dData),7,2) + "/" + Substr(DtoS(dData),5,2) + "/" + Substr(DtoS(dData),1,4) 
									cRegra := STR0179		
								EndIf	
							Else
								//'Data não preenchida no cadastro, não será possível calcular a data limite para transmissão.'
								cRegra := STR0189
								cDataLim := ''							
							EndIf
						ElseIf CUP->CUP_TPADMI $ "2|3|4|" 
							If !Empty(CUP->CUP_DTINVI)
								If C9V->C9V_CADINI <> '1'	
									dData := CUP->CUP_DTINVI
									cDataLim := Substr(DtoS(dData),7,2) + "/" + Substr(DtoS(dData),5,2) + "/" + Substr(DtoS(dData),1,4) 
									cRegra := STR0251 //"Se não houve entrega do S-2190 referente a este CPF, o registro deve ser enviado até o final do dia imediatamente anterior ao início do vinculo."	
								EndIf	
							Else
								//'Data não preenchida no cadastro, não será possível calcular a data limite para transmissão.'
								cRegra := STR0189
								cDataLim := ''							
							EndIf
						Else
							If !Empty(CUP->CUP_DTTRAN)	
								If C9V->C9V_CADINI <> '1'
									dData := CUP->CUP_DTTRAN
									cDataLim := Substr(DtoS(dData),7,2) + "/" + Substr(DtoS(dData),5,2) + "/" + Substr(DtoS(dData),1,4) 
									cRegra := STR0252 //"Se não houve entrega do S-2190 referente a este CPF, o registro deve ser enviado até o final do dia imediatamente anterior a data de transferencia."
								EndIf	
							Else
								//'Data não preenchida no cadastro, não será possível calcular a data limite para transmissão.'
								cRegra := STR0189
								cDataLim := ''							
							EndIf
						EndIf	
					//Estatutário
					Else
						If !Empty(CUP->CUP_DTNOME)	
							If C9V->C9V_CADINI <> '1'
								dData := CUP->CUP_DTNOME
								cDataLim := Substr(DtoS(dData),7,2) + "/" + Substr(DtoS(dData),5,2) + "/" + Substr(DtoS(dData),1,4) 
								cRegra := STR0253 //"Se não houve entrega do S-2190 referente a este CPF, o registro deve ser enviado até o final do dia imediatamente anterior a Data da Nomeação do Servidor"	
							EndIf	
						Else
							//'Data não preenchida no cadastro, não será possível calcular a data limite para transmissão.'
							cRegra := STR0189
							cDataLim := ''							
						EndIf
					EndIf
				EndIf
			EndIf
		
		Case cLayout $ "S-2230"
		
			//Retorno o ultimo dia do mes + 7			
			If &( cAlias + "->" + cAlias + "_EVENTO" ) == 'I' .And. !Empty(&( cAlias + "->" + cAlias + "_DTAFAS" )) 
				dData := xFunDtPer( Substr(DTOS(&( cAlias + "->" + cAlias + "_DTAFAS" )),1,6), .T. , .T.) + 7
			ElseIf &( cAlias + "->" + cAlias + "_EVENTO" ) == 'A' .And. !Empty(&( cAlias + "->" + cAlias + "_ADTAFA" ))				
				dData := xFunDtPer( Substr(DTOS(&( cAlias + "->" + cAlias + "_ADTAFA" )),1,6), .T. , .T.) + 7
			ElseIf &( cAlias + "->" + cAlias + "_EVENTO" ) == 'F' .And. !Empty(&( cAlias + "->" + cAlias + "_DTFAFA" )) 
				dData := xFunDtPer( Substr(DTOS(&( cAlias + "->" + cAlias + "_DTFAFA" )),1,6), .T. , .T.) + 7
			EndIf
			
			//Para a correta transmissão, o 7º dia deverá ser uma data valida
			//Porém se o dia 07 não houver expediente bancário (sábado, domingo e feriados) antecipar para o dia útil anterior
			If !Empty(dData)
				dData := DataValida(dData,.F.)
				cDataLim := Substr(DtoS(dData),7,2) + "/" + Substr(DtoS(dData),5,2) + "/" + Substr(DtoS(dData),1,4) 
				cRegra := STR0175
			Else
				//'Data não preenchida no cadastro, não será possível calcular a data limite para transmissão.'
				cRegra := STR0189
				cDataLim := ''			
			EndIf			
			
		Case cLayout $ "S-2250"
		
			//Data atual + 10		
			If !Empty(&( cAlias + "->" + cAlias + "_DTAVIS" ))	
				dData := &( cAlias + "->" + cAlias + "_DTAVIS" ) + 10					
				cDataLim := Substr(DtoS(dData),7,2) + "/" + Substr(DtoS(dData),5,2) + "/" + Substr(DtoS(dData),1,4) 
				cRegra := STR0177
			Else
				//'Data não preenchida no cadastro, não será possível calcular a data limite para transmissão.'
				cRegra := STR0189
				cDataLim := ''				
			EndIf
			
		Case cLayout $ "S-2299"
		
			If !Empty(&( cAlias + "->" + cAlias + "_DTDESL" ))
				
				// Regra de validacao: As informações de desligamento de empregados devem ser enviadas até 10 (dez) dias seguintes à data do desligamento, 
				// desde que não ultrapasse a data do envio do evento “S-1200 – Remuneração”, para o empregado a que se refere o desligamento. 
				// Para servidores de regime jurídico estatutário e regime administrativo especial, deverá ser observada a data do envio do 
				// evento “S-1200 – Remuneração de Trabalhador Vinculado ao Regime Geral de Previdência Social” e “S-1202 – Remuneração de servidor vinculado a 
				// Regime Próprio de Previdência Social”. 
				// No caso de desligamento por sucessão, o prazo de envio é até o dia 7 do mês seguinte ao do desligamento.

				If !Empty(&( cAlias + "->" + cAlias + "_CNPJSU" ))
					//Somo 7 dias a partir do último dia do mês da data de desligamento
					dData := LastDay(&( cAlias + "->" + cAlias + "_DTDESL" )) + 7
				Else
					//Somo 10 dias a data de desligamento
 					dData := &( cAlias + "->" + cAlias + "_DTDESL" ) + 10
				EndIf 

				//Após somar, vejo se o mês mudou
				//Comparo o mes da variavel ddata com o mes gravado no registro
				If Substr(DtoS(dData),5,2) <> Substr(DtoS(&( cAlias + "->" + cAlias + "_DTDESL" )),5,2)
				
					//Caso tenha mudado o mês, preciso verificar se nao passou do setimo dia do mes subsequente
					//que é o limite para transmissão da folha de pagamento deste funcionario
					If Val(Substr(DtoS(dData),7,2)) > 07
						
						//Se passou do dia 7, mudo o dia da transmissão para 07 do mes em questão
						//verifico se o dia 7 é um dia válido para transmissão						
						dData := CtoD ("07/" + Substr(DtoS(dData),5,2) + "/" + Substr(DtoS(dData),1,4))
					EndIf								
				EndIF 				
			
				dData    := DataValida(dData,.T.)
				cDataLim := Substr(DtoS(dData),7,2) + "/" + Substr(DtoS(dData),5,2) + "/" + Substr(DtoS(dData),1,4) 
				cRegra   := STR0186 + " (" + cDataLim + ")" 	
			Else
				//'Data não preenchida no cadastro, não será possível calcular a data limite para transmissão.'
				cRegra := STR0189
				cDataLim := ''			
			EndIf						

		Case cLayout $ "S-2300" 
				
				If !Empty(C9V->C9V_DTINIV)
					If C9V->C9V_CADINI <> '1'
						//Retorno o ultimo dia do mes + 7
						dData := xFunDtPer( Substr(DTOS(C9V->C9V_DTINIV),1,6), .T. , .T.) + 7
				
						//Para a correta transmissão, o 7º dia deverá ser uma data valida
						//Porém se o dia 07 não houver expediente bancário (sábado, domingo e feriados) antecipar para o dia útil anterior
						dData := DataValida(dData,.F.)
						cDataLim := Substr(DtoS(dData),7,2) + "/" + Substr(DtoS(dData),5,2) + "/" + Substr(DtoS(dData),1,4) 
						cRegra := STR0175
					EndIf	
				Else
					//'Data não preenchida no cadastro, não será possível calcular a data limite para transmissão.'
					cRegra := STR0189
					cDataLim := ''
				EndIf			
	
		Case cLayout $ "S-2306"
			
			If !Empty(&( cAlias + "->" + cAlias + "_DTALT" ))		
				//O registro deve ser transmitido até o 7º dia da sua ocorrência.			
				dData := &( cAlias + "->" + cAlias + "_DTALT" ) + 7	
						
				//O registro deve ser transmitido até o 7º dia da sua ocorrência.
				cDataLim := Substr(DtoS(dData),7,2) + "/" + Substr(DtoS(dData),5,2) + "/" + Substr(DtoS(dData),1,4) 
				cRegra := STR0178
			Else
				//'Data não preenchida no cadastro, não será possível calcular a data limite para transmissão.'
				cRegra := STR0189
				cDataLim := ''			
			EndIf	 
				
		Case cLayout $ "S-2399"

			//Retorno o ultimo dia do mes + 7	
			T92->(DbSetOrder(1))
			DbSelectArea('T92')			
			If MsSeek(xFilial("T92") + cChave)									
				//O registro deve ser transmitido até o 7º dia da sua ocorrência.
				If !Empty(T92->T92_DTERAV)
					dData := LastDay(T92->T92_DTERAV) + 7
					dData := DataValida(dData,.F.)
					cDataLim := Substr(DtoS(dData),7,2) + "/" + Substr(DtoS(dData),5,2) + "/" + Substr(DtoS(dData),1,4) 
					cRegra := STR0178
				Else
					//'Data não preenchida no cadastro, não será possível calcular a data limite para transmissão.'
					cRegra := STR0189
					cDataLim := ''
				EndIf			
			EndIf
	
		Case cLayout $ "S-1300"
	
			If !Empty(&( cAlias + "->" + cAlias + "_PERAPU" ))
				If &( cAlias + "->" + cAlias + "_INDAPU" ) == '1'				
					//Retorno o ultimo dia do mes + 7			
					dData := xFunDtPer( &( cAlias + "->" + cAlias + "_PERAPU" ), .T. , .T.) + 7
		
					//Para a correta transmissão, o 7º dia deverá ser uma data valida
					//Porém se o dia 07 não houver expediente bancário (sábado, domingo e feriados) antecipar para o dia útil anterior
					dData := DataValida(dData,.F.)
					cDataLim := Substr(DtoS(dData),7,2) + "/" + Substr(DtoS(dData),5,2) + "/" + Substr(DtoS(dData),1,4)
					cRegra := STR0181 					
				Else					
					//Os registros anuais devem ser transmitidos somente nos dias 7 de fevereiro de cada ano ou 7 de outubro para empregadores rurais.
					cAno 	  := SubStr(&( cAlias + "->" + cAlias + "_PERAPU" ),1,4)				
					If date() > CtoD("07/02/" + cAno   )
						dData 	  := CtoD("07/02/" + cAno   ) 
					Else
						dData 	  := CtoD("07/10/" + cAno   )
					EndIf				
					
					cDataLim := Substr(DtoS(dData),7,2) + "/" + Substr(DtoS(dData),5,2) + "/" + Substr(DtoS(dData),1,4) 
					cRegra   := STR0182								
				EndIF
			Else
				//'Data não preenchida no cadastro, não será possível calcular a data limite para transmissão.'
				cRegra := STR0189
				cDataLim := ''			
			EndIf			
			
		Case cLayout $ "S-2210"
	
			If !Empty(&( cAlias + "->" + cAlias + "_DTACID" ))
				If &( cAlias + "->" + cAlias + "_INDOBI" ) == '1'					
					//Eventos de acidentes de trabalho onde haja óbito, devem ser transmitidos no mesmo dia da ocorrência.
					dData 	  := &( cAlias + "->" + cAlias + "_DTACID" )
					cDataLim := Substr(DtoS(dData),7,2) + "/" + Substr(DtoS(dData),5,2) + "/" + Substr(DtoS(dData),1,4) 
					cRegra   := STR0183 	
				Else					
					//Eventos de acidentes de trabalho onde não haja óbito, devem ser transmitidos no próximo dia util após a ocorrência
					dData := &( cAlias + "->" + cAlias + "_DTACID" ) +1											
					dData := DataValida(dData,.T.)							
					cDataLim := Substr(DtoS(dData),7,2) + "/" + Substr(DtoS(dData),5,2) + "/" + Substr(DtoS(dData),1,4)					
					cRegra := STR0184 				
				EndIf
			Else
				//'Data não preenchida no cadastro, não será possível calcular a data limite para transmissão.'
				cRegra := STR0189
				cDataLim := ''			
			EndIf
	EndCase

Endif

	//Se não entrou em nenhuma regra, considero que foi atendida corretamente
	If Empty(cRegra)
		cRegra := STR0185 //Regra de transmissão atendida corretamente 
	EndIF 

EndIf 

Return Nil

/*/{Protheus.doc} verificaEvento
Verifica a origem do Browse para a montagem da Query do detalhamento
de acordo com o tipo de evento. 

@type function
@author Evandro dos Santos O. Teixeira
@since 08/07/2016
@version 1.0
@param cIDBrowse				- Identificador do Browse
@param cNomeEvento				- Nome do Evento (S-1000,S-1020 etc..)
@param cTipoEvento				- Tipo do evento (inicial, mensal etc..)
@param cSemRelacaoTrabalhador	- Indica se o evento tem relacão com o Trabalhador
@return lEventoValido			- Determina se o evento deve entrar na Query 
/*/
Static Function verificaEvento(cIDBrowse,cNomeEvento,cTipoEvento,cSemRelacaoTrabalhador)
	
	Local lEventoValido := .F.
	
	If cIDBrowse == "Tabelas"
		If cTipoEvento == EVENTOS_INICIAIS[2] .Or. cSemRelacaoTrabalhador == "S"
			If cNomeEvento != "TAUTO"
				lEventoValido := .T.
			EndIf
		EndIf
	Else 
		If cTipoEvento $ EVENTOS_MENSAIS[2]+"|"+EVENTOS_EVENTUAIS[2] .And. Empty(cSemRelacaoTrabalhador)
			lEventoValido := .T.
		EndIf
	EndIf

Return (lEventoValido)

/*/{Protheus.doc} TafMDetDescr
Retorna a descrição dos eventos que necessitam de posiciomento
para a obtenção do valor.

@type function
@author Evandradmin	o dos Santos O. Teixeira
@since 04/02/2018
@version 1.0

@param lMaisD1 - Indica se a seleção de varios eventos
@param xEvento - Variavel com o nome do evento caso lMaisD1 igual a .F.
@param aFiliais - Array da função FWLoadSM0	

@return cDescricao - Descrição do evento
/*/
Function TafMDetDescr(lMaisD1,xEvento,aFiliais)

	Local cDescricao := " "
	Local cEvento := ""
	Local nPos := 0

	If lMaisD1
		cEvento := (cAliasDet)->EVENTO
	Else
		If ValType(xEvento) == "A"   
			cEvento := xEvento[1][4]
		Else
			cEvento := xEvento
		EndIf
	Endif

	cEvento := AllTrim(cEvento)

	If cEvento == "S-1005"
		 
		nPos := aScan(aFiliais,{|aFil|AllTrim(aFil[18]) == AllTrim((cAliasDet)->CODIGO) })
		If nPos > 0
			cDescricao := aFiliais[nPos][17]
		Else
			cDescricao := AllTrim((cAliasDet)->CODIGO)
		EndIf
	Else
		If (cAliasDet)->EXTEMP == "E"
			cDescricao := STR0233 + " - " + AllTrim((cAliasDet)->DESCR) //EXTEMPORÂNEO 
		Else
			cDescricao := AllTrim((cAliasDet)->DESCR)
		EndIf
	EndIf

Return cDescricao  

/*/{Protheus.doc} getDescrTabs
Retorna a descrição para os eventos de tabela

@type function
@author Evandro dos Santos O. Teixeira
@since 04/02/2018
@version 1.0
@param cLayout - Codigo do Layout
@return cDescricao - Descrição do evento
/*/
Static Function getDescrTabs(cLayout, cBanco)

	Local cDescricao as char 

	Default cLayout := ""

	Do Case
		Case  cLayout == "S-1000"
			cDescricao := "C1E.C1E_NOME " 
		Case cLayout == "S-1005"
			cDescricao := "C92.C92_NRINSC "
		Case cLayout == "S-1010"
			cDescricao := "C8R.C8R_DESRUB "
		Case cLayout == "S-1020"
			cDescricao := "C99.C99_DESCRI "
		Case cLayout == "S-1030"
			cDescricao := "C8V.C8V_DESCRI "
		Case cLayout == "S-1035"
			cDescricao := "T5K.T5K_DESCRI " 
		Case cLayout == "S-1040"
			cDescricao := "C8X.C8X_DESCRI "
		Case cLayout == "S-1050"
			cDescricao := "C90.C90_DESCRI "
		Case cLayout == "S-1060"
			If cBanco == "ORACLE"
				cDescricao := " utl_raw.cast_to_varchar2(dbms_lob.substr(T04.T04_DESCRI)) "
			Else
				cDescricao := " CAST(T04.T04_DESCRI AS VARCHAR) " //Nao colocado o tamaho do TamSX3, campo memo //vER pq sai desconfigurado no POSTGRES
			endif
		Case cLayout == "S-1070"
			cDescricao := " CASE WHEN C1G.C1G_TPPROC = '1' THEN 'PROCESSO JUDICIAL' "
			cDescricao += " 	 WHEN C1G.C1G_TPPROC = '2' THEN 'PROCESSO ADMINISTRATIVO' "
			cDescricao += " 	 WHEN C1G.C1G_TPPROC = '3' THEN 'NÚMERO DE BENEFÍCIO (NB) do INSS' "
			cDescricao += " 	 WHEN C1G.C1G_TPPROC = '4' THEN 'PROCESSO FAP' END"
		Case cLayout == "S-1080"
			cDescricao := "C8W.C8W_DTINI "
		OtherWise
			cDescricao := ""
	EndCase

Return cDescricao

/*/{Protheus.doc} getDescrPeriodicos
Retorna a descrição para os eventos Periódicos

@type function
@author Evandro dos Santos O. Teixeira
@since 04/02/2018
@version 1.0
@param cLayout - Codigo do Layout
@return cDescricao - Descrição do evento
/*/
Static Function getDescrPeriodicos(cLayout)

	Local cDescricao as char

	Default cLayout := ""

	Do Case
		Case cLayout == "S-2200"
			cDescricao := "C9V.C9V_NOME " 
		Case cLayout == "S-2205"
			cDescricao := "T1U.T1U_NOME "
		Case cLayout == "S-2206"
			cDescricao := "T1V.T1V_NOME "
		Case cLayout == "S-2210"
			cDescricao := getDescrTrab('CM0.CM0_FILIAL', 'CM0.CM0_TRABAL')
		Case cLayout == "S-2220"
			cDescricao := getDescrTrab('C8B.C8B_FILIAL', 'C8B.C8B_FUNC')
		Case cLayout == "S-2230"
			cDescricao := getDescrTrab('CM6.CM6_FILIAL', 'CM6.CM6_FUNC')
		Case cLayout == "S-2240"
			cDescricao := getDescrTrab('CM9.CM9_FILIAL', 'CM9.CM9_FUNC')
		Case cLayout == "S-2241"
			cDescricao := getDescrTrab('T3B.T3B_FILIAL', 'T3B.T3B_IDTRAB')
		Case cLayout == "S-2250"
			cDescricao := getDescrTrab('CM8.CM8_FILIAL', 'CM8.CM8_TRABAL')
		Case cLayout == "S-2260"
			cDescricao := getDescrTrab('T87.T87_FILIAL', 'T87.T87_TRABAL')
		Case cLayout == "S-2298"
			cDescricao := getDescrTrab('CMF.CMF_FILIAL', 'CMF.CMF_FUNC') 
		Case cLayout == "S-2299"
			cDescricao := getDescrTrab('CMD.CMD_FILIAL', 'CMD.CMD_FUNC') 
		Case cLayout == "S-2300"
			cDescricao := "C9V.C9V_NOME "
		Case cLayout == "S-2306"
			cDescricao := "T0F.T0F_NOME  "
		Case cLayout == "S-2399"
			cDescricao := getDescrTrab('T92.T92_FILIAL', 'T92.T92_TRABAL')
		Case cLayout == "S-2400"
			cDescricao := "T5T.T5T_NOME "
		Case cLayout == "S-3000"
			cDescricao := " (SELECT C8E_DESCRI FROM " + RetSqlName("C8E") + " WHERE C8E_FILIAL = '"+xFilial("C8E")+"' AND C8E_ID = CMJ.CMJ_TPEVEN AND D_E_L_E_T_ <> '*') "
		OtherWise
			cDescricao := "' '"
	EndCase

Return cDescricao

/*/{Protheus.doc} getDescrTrab
Retorna a descrição para os eventos que tem relação com o trabalhador

@type function
@author Evandro dos Santos O. Teixeira
@since 04/02/2018
@version 1.0
@param cIdTrab - Campo que contem o Id do Trabalhador
@return cDescricao - Descrição do evento
/*/
Static Function getDescrTrab(cFilTrab, cIdTrab)

	Local cDescricao := ""

	If paramVisao == 1
		cDescricao := "(SELECT DISTINCT C9V_NOME FROM "  + RetSqlName("C9V")  + " C9V " 
		cDescricao += " WHERE C9V.C9V_FILIAL = "+cFilTrab+" " 
		cDescricao += " AND C9V.C9V_ID = " + cIdTrab + " AND C9V.C9V_ATIVO = '1' AND C9V.D_E_L_E_T_ <> '*') "
	Else
		cDescricao := "'" + AllTrim((cAliasTrb)->C9V_NOME) + "'"
	EndIf

Return cDescricao

/*/{Protheus.doc} getDescrNaoPeriodicos
Retorna a descrição para os eventos Não Periodicos

@type function
@author Evandro dos Santos O. Teixeira
@since 04/02/2018
@version 1.0
@param cLayout - Codigo do Layout
@return cDescricao - Descrição do evento
/*/
Static Function getDescrNaoPeriodicos(cLayout)

	Local cDescricao as char

	Default cLayout := ""

	Do Case
		Case cLayout == "S-1200" .Or. cLayout == "S-1202"
			cDescricao := getDescrTrab('C91.C91_FILIAL', 'C91.C91_TRABAL')
		Case cLayout == "S-1207"
			cDescricao := "T62.T62_CPF"
		Case cLayout == "S-1210"
			cDescricao := getDescrTrab('T3P.T3P_FILIAL', 'T3P.T3P_BENEFI')
		Case cLayout == "S-1250"
			cDescricao := " CASE WHEN CMR.CMR_INDAPU = '1' THEN 'PERIODO DE APURAÇÃO MENSAL'  END " 
		Case cLayout == "S-1260"
			cDescricao := getDescEstab("T1M.T1M_FILIAL", "T1M.T1M_IDESTA")
		Case cLayout == "S-1270"
			cDescricao := " CASE WHEN T2A.T2A_INDAPU = '1' THEN 'PERIODO DE APURAÇÃO MENSAL'  END " 
		Case cLayout == "S-1280"
			cDescricao := getDescApuracao("T3V.T3V_INDAPU")
		Case cLayout == "S-1295"
			cDescricao := getDescApuracao("T72.T72_INDAPU")
		Case cLayout == "S-1298"
			cDescricao := getDescApuracao("T1S.T1S_INDAPU")
		Case cLayout == "S-1299"
			cDescricao := getDescApuracao("CUO.CUO_INDAPU")
		Case cLayout == "S-1300"
			cDescricao := getDescApuracao("T3Z.T3Z_INDAPU")
		OtherWise
			cDescricao := "' '"
	EndCase

Return cDescricao

/*/{Protheus.doc} getDescEstab
Retorna a descrição para os eventos que tem relação com o estabelecimento

@type function
@author Evandro dos Santos O. Teixeira
@since 04/02/2018
@version 1.0
@param cIdEstab - Campo Relativo ao Inscrição do estabeleciomento
@return cDescricao - Descrição do evento
/*/
Static Function getDescEstab(cFilEstab, cIdEstab)

	Local cDescricao := ""   

	cDescricao := "(SELECT C92_NRINSC FROM "  + RetSqlName("C92")  + " C92  " 
	cDescricao += " WHERE C92.C92_FILIAL = "+cFilEstab+" AND C92.C92_ID = " + cIdEstab + " AND C92.C92_ATIVO = '1' AND C92.D_E_L_E_T_ <> '*') "

Return cDescricao

/*/{Protheus.doc} getDescApuracao
Retorna a Descrição do Indice de Apuração

@type function
@author Evandro dos Santos O. Teixeira
@since 04/02/2018
@version 1.0
@param cIndApu - Numero de Inscrição do estabeleciomento
@return cDescricao - Descrição do evento
/*/
Static Function getDescApuracao(cIndApu)

	Local cDescricao := ""   

	cDescricao := " CASE WHEN " + cIndApu + " = '1' THEN 'PERIODO DE APURAÇÃO MENSAL' ELSE 'PERIDO DE APURAÇÃO ANUAL'  END "

Return cDescricao
//-------------------------------------------------------------------
/*/{Protheus.doc} AfastaEnv
Retorna a descrição do tipo do afastamento enviado

@type function
@author Denis R. de Oliveira
@since 15/05/2018
@version 1.0

@return cDscAfast - Descrição do Evento de Afastamento
/*/
//-------------------------------------------------------------------
Function AfastaEnv(cTpAfast)

	Local cDscAfast	:= ""
	
	Default cTpAfast	:= ""

	If AllTrim(cTpAfast) == "INIC"
		cDscAfast := "Início de Afastamento"
	ElseIf AllTrim(cTpAfast) == "TERM"
		cDscAfast := "Término de Afastamento"
	ElseIf AllTrim(cTpAfast) == "COMP"
		cDscAfast := "Completo (Início e Término)"
	EndIf

Return cDscAfast  
