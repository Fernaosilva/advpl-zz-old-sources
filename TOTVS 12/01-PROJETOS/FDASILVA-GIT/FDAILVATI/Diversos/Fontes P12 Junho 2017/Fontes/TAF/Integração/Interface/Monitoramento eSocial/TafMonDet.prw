#INCLUDE "PROTHEUS.CH"
#INCLUDE "TAFCSS.CH"
#INCLUDE "TAFMONDEF.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TAFMONTES.CH"


/*/{Protheus.doc} TafMonDet
Browse com o detalhamento dos registros e-Social de acordo com a selecão
do Browse da rotina superior.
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
@param lDetal, logico, (Define se o browse de detalhamento (painel da direita) foi selecionado)
@return ${Nil}
/*/
Function TafMonDet( oBrow,xStatus, cNomeSts,xEvento,lEvtsRot, lMultTp,xRecLin,aIDsSel, lDetal, cIDBrowse )

Local oSize		as object
Local cQuery		as character
Local cAuxEvt		as character
Local cStatus		as character
Local cArqTrb		as character
Local cIDEvt		as character
Local cAliasAux	as character
Local cMsg			as character
Local cRegra		as character
Local cDataLim	as character
Local nX			as numeric
Local nY			as numeric
Local nZ			as numeric
Local nTotRegs	as numeric
Local nPenAnt		as numeric
Local nPenDep		as numeric
Local nAjust		as numeric
Local nAuxSts		as numeric
Local nPos			as numeric
Local nTamID		as numeric
Local nTamVer		as numeric
Local nTamEvt		as numeric
Local nRetTSS		as numeric
Local aCampos		as array
Local aStruct		as array
Local aHeaderT	as array
Local aReg4Trans	as array
Local aSeek		as array
Local aFiltro		as array
Local aAreaCUP	as array
Local aAreaCUU	as array
Local aAreaT3A	as array
Local lMaisD1		as logical
Local lConxTSS	as logical

Private oMBrowse	as object
Private cAliasDet	as character
Private aRetorno	as array

Default lEvtsRot		:=	.F.
Default lMultTp		:=	.F.
Default lDetal		:=	.F.

oSize		:=	FWDefSize():New( .F. )
cQuery		:=	""
cAuxEvt	:=	""
cStatus	:=	""
cArqTrb	:=	""
cIDEvt		:=	""
cAliasAux	:=	GetNextAlias()
cMsg		:=	""
cRegra		:=	""
cDataLim	:=	""
nX			:=	0
nY			:=	0
nZ			:=	0
nTotRegs	:=	0
nPenAnt	:=	0
nPenDep	:=	0
nAjust		:=	0
nAuxSts	:=	0
nPos		:=	0
nTamID		:=	0
nTamVer	:=	0
nTamEvt	:=	0
nRetTSS	:=	1
aCampos	:=	{}
aStruct	:=	{}
aHeaderT	:=	{}
aReg4Trans	:=	{}
aSeek		:=	{}
aFiltro	:=	{}
aAreaCUP	:=	CUP->( GetArea() )
aAreaCUU	:=	CUU->( GetArea() )
aAreaT3A	:=	T3A->( GetArea() )
lMaisD1	:=	.F.
lConxTSS	:=	.F.

oMBrowse	:=	Nil
cAliasDet	:=	""
aRetorno	:=	{}

//Verifico se o usuário corrente tem acesso a rotina
If FPerAcess( , AllTrim( xEvento ) )
	If TAFAlsInDic( "T0X" )
		DBSelectArea( "T0X" )
		T0X->( DBSetOrder( 2 ) )
	EndIf

	If !Empty( xEvento ) .or. !Empty( aIDsSel )
		If !Empty( xEvento )
			aEvents := FTrataEvt( xEvento, lEvtsRot, @lMultTp, @lMaisD1 )
		Else
			aEvents := TAFRotinas( ,, .T., 2 )

			/*+--------------------------------------------------------+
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
			+-----------------------------------------------------+*/
			If lMaisD1
				aAdd( aCampos, { STR0111, "EVENTO", Len( aEvents[1][4] ), "C", "@!", 1, "" } ) //"Evento"
			EndIf

			aAdd( aCampos, { "Filial"	, "FILIAL"	, GetSX3Cache( aEvents[1][3] + "_FILIAL", "X3_TAMANHO" )	, "C"	, ""	, 1	, "" } ) //"Filial"
			aAdd( aCampos, { STR0112	, "XSTATUS"	, 15														, "N"	, ""	, 1	, "" } ) //"Status"
			aAdd( aCampos, { STR0113	, "ID"		, GetSX3Cache( aEvents[1][3] + "_ID", "X3_TAMANHO" )		, "C"	, "@!"	, 1	, "" } ) //"ID do Registro"
			
			If aEvents[1][12] == EVENTOS_INICIAIS[2] .and. cIDBrowse == "Tabelas"
				aAdd( aCampos, { STR0169, "CODIGO", 30, "C", "@!", 1, "" } ) //"Código"
			EndIf

			aAdd( aCampos, { STR0114, "DESCR", 40, "C", "@!", 1, "" } ) //"Descrição"

			If aEvents[1][12] == EVENTOS_INICIAIS[2] .and. cIDBrowse == "Tabelas"
				aAdd( aCampos, { STR0115	, "INIVALD"		, 7	, "C"	, GetSX3Cache( aEvents[1][3] + "_DTINI", "X3_PICTURE" )		, 0	, "" } ) //"Início Validade"
				aAdd( aCampos, { STR0116	, "FINVALID"	, 7	, "C"	, GetSX3Cache( aEvents[1][3] + "_DTFIN", "X3_PICTURE" )		, 0	, "" } ) //"Fim Validade"
			ElseIf aEvents[1][12] == EVENTOS_MENSAIS[2] .or. lMultTp
				aAdd( aCampos, { STR0117	, "INDAPU"		, 1	, "C"	, GetSX3Cache( aEvents[1][3] + "_INDAPU", "X3_PICTURE" )	, 0	, "" } ) //"Ind. Apuração"
				aAdd( aCampos, { STR0118	, "PERAPU"		, 6	, "C"	, GetSX3Cache( aEvents[1][3] + "_PERAPU", "X3_PICTURE" )	, 0	, "" } ) //"Per. Apuração"
			EndIf

			aAdd( aCampos, { STR0119	, "TPMSG"	, 10														, "L"	, "@!"	, 0	, "LSUCESSO" } ) //"Tipo Msg"
			aAdd( aCampos, { STR0120	, "MENSG"	, 350														, "C"	, ""	, 1	, "CDETSTATUS" } ) //"Mensagem"
			aAdd( aCampos, { STR0187	, "DATALI"	, 10														, "C"	, ""	, 1	, "CDATA" } ) //"Data"
			aAdd( aCampos, { STR0188	, "REGRA"	, 350														, "C"	, ""	, 1	, "CDREGRA" } ) //"Regra"
			aAdd( aCampos, { STR0121	, "PROTC"	, GetSX3Cache( aEvents[1][3] + "_PROTUL", "X3_TAMANHO" )	, "C"	, "@!"	, 1	, "CPROTOCOLO" } ) //"Protocolo"
			aAdd( aCampos, { STR0122	, "VERSAO"	, GetSX3Cache( aEvents[1][3] + "_VERSAO", "X3_TAMANHO" )	, "C"	, "@!"	, 1	, "" } ) //"Versão"
			aAdd( aCampos, { STR0123	, "RECNO"	, 6															, "N"	, ""	, 1	, "" } ) //"RecNo"

			For nX := 1 to Len( aCampos )
				aAdd( aStruct, { aCampos[nX][2], aCampos[nX][4], aCampos[nX][3], 0 } )
				aAdd( aFiltro, { aCampos[nX][2], aCampos[nX][1], aCampos[nX][4], aCampos[nX][3], 0, aCampos[nX][5] } )
			Next nX

			If ValType( xStatus ) == "C"
				cStatus := xStatus
			ElseIf ValType( xStatus ) == "N"
				cStatus := Iif( xStatus == STATUS_NAO_PROCESSADO[1], "' '", AllTrim( Str( xStatus ) ) )
			Else
				ConOut( STR0124 ) //"Tipo do Status Inválido."
			EndIf

			cQuery := FCriaQry(cStatus,aEvents,aIDsSel,cIDBrowse )

			If !Empty( cQuery )
				TCQuery cQuery New Alias (cAliasAux)
				cAliasDet := GetNextAlias()
				cArqTrb := CriaTrab( aStruct, .T. )
				DBUseArea( .T., __LocalDriver, cArqTrb, cAliasDet, .F. )

				If lMaisD1
					IndRegua( cAliasDet, cArqTrb, "EVENTO+ID+VERSAO" )
					aAdd( aSeek, { "Evento+Id", { { "", "C", Len( aEvents[1][4] ), 0, "EVENTO", "@!", }, { "", "C", GetSX3Cache( aEvents[1][3] + "_ID", "X3_TAMANHO" ), 0, "ID", "@!", } } } )
				Else
					IndRegua( cAliasDet, cArqTrb, "ID+VERSAO" )
					aAdd( aSeek, { "Id", { { "", "C", Len( aEvents[1][4] ), 0, "ID", "@!", } } } )
				EndIf

				nTamId := GetSX3Cache( "C1E_ID", "X3_TAMANHO" )
				nTamVer := GetSX3Cache( "C1E_VERSAO", "X3_TAMANHO" )
				nTamEvt := GetSX3Cache( "C8E_CODIGO", "X3_TAMANHO" )

				While ( cAliasAux )->( !Eof() )
					RecLock( cAliasDet, .T. )

					For nX := 1 to Len( aCampos )
						If Empty( aCampos[nX][7] ) .or. aCampos[nX][7] == "PROTC"
							If aCampos[nX][2] == "XSTATUS"
								( cAliasDet )->&( aCampos[nX][2] ) := Iif( Empty( ( cAliasAux )->&( aCampos[nX][2] ) ), STATUS_NAO_PROCESSADO[1], Val( ( cAliasAux )->&( aCampos[nX][2] ) ) )
							ElseIf aCampos[nX][2] == "DESCR"
								( cAliasDet )->&( aCampos[nX][2] ) := Iif( ValType( ( cAliasAux )->&( aCampos[nX][2] ) ) == "N", AllTrim( Str( ( cAliasAux )->&( aCampos[nX][2] ) ) ), ( cAliasAux )->&( aCampos[nX][2] ) )
							Else
								( cAliasDet )->&( aCampos[nX][2] ) := ( cAliasAux )->&( aCampos[nX][2] )
							EndIf
						EndIf
					Next nX

					nTotRegs ++

					( cAliasDet )->( MSUnlock() )

					nAuxSts := ( cAliasDet )->XSTATUS

					If nAuxSts == STATUS_TRANSMITIDO_OK[1] .or. nAuxSts == STATUS_INCONSISTENTE[1] .or. nAuxSts == STATUS_SEM_RETORNO_GOV[1]
						If lConxTSS
							If Empty( aReg4Trans ) .or. ( nPos := aScan( aReg4Trans, { |x| x[4] == ( cAliasAux )->LAYOUT } ) ) == 0
								aAdd( aReg4Trans, TAFRotinas( ( cAliasAux )->LAYOUT, 4, .F., 2 ) )
							EndIf
						Else
							( cAliasDet )->MENSG := STR0125
						EndIf
					ElseIf nAuxSts == STATUS_INVALIDO[1]
						cIDEvt := Posicione( "C8E", 2, xFilial( "C8E" ) + ( cAliasAux )->EVENTO, "C8E_ID" )

						If TAFAlsInDic( "T0X" ) .and. T0X->( MsSeek( xFilial( "T0X" ) + ( cIDEvt + ( cAliasDet )->ID ) ) )
							( cAliasDet )->MENSG := STR0165 + T0X->T0X_PREDEC
						Else
							( cAliasDet )->MENSG := STATUS_INVALIDO[3]
						EndIf
					ElseIf nAuxSts == STATUS_VALIDO[1]
						( cAliasDet )->TPMSG := .T.
						( cAliasDet )->MENSG := STATUS_VALIDO[3]
					ElseIf nAuxSts == STATUS_NAO_PROCESSADO[1]
						( cAliasDet )->MENSG := STATUS_NAO_PROCESSADO[3]
					EndIf

					//Considero somente os inválidos e os inconsistentes como pendentes
					If nAuxSts == STATUS_INVALIDO[1] .or. nAuxSts == STATUS_INCONSISTENTE[1]
						nPenAnt ++
					EndIf

					//Retorna as regras específicas de transmissão de cada um dos eventos do eSocial
					TafRegra( ( cAliasAux )->ID + ( cAliasAux )->VERSAO, ( cAliasAux )->ALIAS, ( cAliasAux )->LAYOUT, @cRegra, @cDataLim )

					( cAliasDet )->DATALI := cDataLim
					( cAliasDet )->REGRA := cRegra

					//Zero a variável que será reutilizada
					cRegra := ""

					( cAliasAux )->( DBSkip() )
				EndDo

				( cAliasAux )->( DBCloseArea() )

				RestArea( aAreaCUP )
				RestArea( aAreaCUU )
				RestArea( aAreaT3A )

				nPenDep := nPenAnt

				lEnd := .F.

				If Len( aReg4Trans ) > 0
					If lConxTSS
						/*+-----------------------------------------------+
						| Realiza consulta dos registros no WS e atualiza |
						| status e protocolo no arquivo de trabalho       |
						+-------------------------------------------------+*/
						aRetorno := TAFProc5TSS( .F., aReg4Trans, cStatus,, aIDsSel,, @lEnd )

						For nX := 1 to Len( aRetorno )
							For nZ := 1 to Len( aRetorno[nX] )
								If lMaisD1
									cChave := SubStr( aRetorno[nX][nZ]:cId, 1, 1 ) + "-" + SubStr( aRetorno[nX][nZ]:cId, 2, ( nTamEvt + nTamId + nTamVer ) - 2 )
								Else
									cChave := SubStr( aRetorno[nX][nZ]:cId, nTamEvt, nTamId + nTamVer )
								EndIf

								cAuxEvt := SubStr( aRetorno[nX][nZ]:cId, 1, 5 )

								If ( cAliasDet )->( MsSeek( cChave ) )
									If RecLock( cAliasDet, .F. )
										For nY := 1 to Len( aCampos )
											If !Empty( aCampos[nY][7] )
												( cAliasDet )->&( aCampos[nY][2] ) := &( "aRetorno[" + AllTrim( Str( nX ) ) + "][" + AllTrim( Str( nZ ) ) + "]:" + aCampos[nY][7] )
											EndIf
										Next nY

										( cAliasDet )->( MsUnlock() )
									Else
										ConOut( STR0126 + aRetorno[nX][nY]:cId ) //"Erro na tentativa de bloquear o registro."
									EndIf
								EndIf
							Next nZ
						Next nX

						( cAliasDet )->( DBGoTop() )
					EndIf
				EndIf

				/*+--------------------------+
				| Cria colunas para o Browse |
				+----------------------------+*/
				For nX := 1 to Len( aCampos )
					If aCampos[nX][2] <> "VERSAO" .and. aCampos[nX][2] <> "RECNO"
						aAdd( aHeaderT, FWBrwColumn():New() )

						If aCampos[nX][2] == "TPMSG"
							aHeaderT[nX]:SetData( &( "{ || Iif( ( cAliasDet )->" + aCampos[nX][2] + ", 'OK', 'ERRO' ) }" ) )
						ElseIf aCampos[nX][2] == "XSTATUS"
							aHeaderT[nX]:SetData( &( "{ || nPos := aScan( aStatus, { |x| x[1] == ( cAliasDet )->" + aCampos[nX][2] + " } ), Iif( nPos > 0, AllTrim( Str( aStatus[nPos][1] ) ) + '-' + aStatus[nPos][2], '' ) } " ) )
						Else
							aHeaderT[nX]:SetData( &( "{ || ( cAliasDet )->" + aCampos[nX][2] + " }" ) )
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
				FPanStus( @oPanCab, oCabec, 1, nTotRegs, nPenAnt, nPenDep, nAjust,,,,,, lConxTSS, aIDsSel, cIDBrowse )

				oPanRod := Nil
				FPanStus( @oPanRod, oRodape, 2, @nTotRegs, @nPenAnt, @nPenDep, @nAjust, lMaisD1, cStatus, aEvents, lMultTp, aCampos, lConxTSS, aIDsSel, cIDBrowse )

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

				oMBrowse:SetDoubleClick( { || FWMsgRun( , { || FeSocCallV( Iif( lMaisD1, ( cAliasDet )->EVENTO, aEvents[1][4]), ( cAliasDet )->RECNO, Iif( ( cAliasDet )->XSTATUS == STATUS_INCONSISTENTE[1] .or. ( cAliasDet )->XSTATUS == STATUS_INVALIDO[1], 4, 1 ) ) }, STR0129, STR0130 ) } ) //##"Manutenção dos Itens" ##"Carregando Cadastro do Evento"

				oMBrowse:Activate( oEventos )

				//oPanRdp := TPanel():New( 00, 00, "", oSair,, .F., .F.,,, 0, 0, .T., .F. )
				//oPanRdp:Align = CONTROL_ALIGN_ALLCLIENT
				//oPanRdp:SetCSS( QLABEL_AZUL_C )

				Activate MSDialog oDlg1 Centered

				( cAliasDet )->( DBCloseArea() )
				FErase( cArqTrb + GetDBExtension() )
				FErase( cArqTrb + OrdBagExt() )
			Else
				ConOut( "Não houve criação string para Query. - " + FunName() )
			EndIf
		EndIf
	Else
		ConOut( "Nenhum Evento ou Id selecionado para a Rotina. - " + FunName() )
	EndIf
EndIf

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
Local cAuxTp  as char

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
@param cIDBrowse, char, (Identificador do Browse que está "chamando" a função"
@return ${Nil}
/*/
Static Function FPanStus(oPanel, oOwner, nTitulo, nTotRegs, nPenAnt, nPenDep, nAjust, lMaisD1, cStatus, aEvents, lMultTp, aCampos, lConxTSS, aIDsSel,cIDBrowse)
Local nLin    	  as numeric
Local cMsgHelp	  as character
Local oBtSair 	  as object
Local oBJob3   	  as object
Local cMsgAmb  	  as char
Local cAmbEsocial as char  
Local cNmAmb	  as char  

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
	oPanel,{||FWMsgRun(,{||FAtuPan(lMaisD1,cStatus,aEvents,lMultTp,aCampos,@nTotRegs,@nPenAnt,@nPenDep,@nAjust,lConxTSS,aIDsSel,cIDBrowse)},STR0137,STR0138)}, 65,10,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Validação"#"Re-Avalidando os registros"
	oBttRvd:SetCSS(BTNLINK) //CSSBOTAO
   
   	oBJob3 := TButton():New(oPanel:NCLIENTHEIGHT -(oPanel:NCLIENTHEIGHT * 0.65),oPanel:NCLIENTWIDTH * 0.30,STR0031,oPanel,{||TAFAINTEG(,3),; //"Validar Não Processados"
   	FWMsgRun(,{||FAtuPan(lMaisD1,cStatus,aEvents,lMultTp,aCampos,@nTotRegs,@nPenAnt,@nPenDep,@nAjust,.F.,aIDsSel,cIDBrowse)},STR0137,STR0138)}, 75,10,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Validação"#"Re-Avalidando os registros"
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
@return ${Nil}
/*/
Static Function FAtuPan(lMaisD1, cStatus, aEvents, lMultTp, aCampos, nTotRegs, nPenAnt, nPenDep, nAjust, lConxTSS, aIDsSel,cIDBrowse)
Local cQry       	as character
Local cAliasAux  	as character
Local nX 		 	as numeric
Local nTot 			as numeric
Local nTotAnt    	as numeric
Local nPendent   	as numeric
Local aReg4Trans 	as array
Local cRegra		as character
Local cDataLim		as character
Local aAreaCUP		as array
Local aAreaCUU		as array
Local aAreaT3A		as array

cQry 	   	:= "" 
cAliasAux 	:= GetNextAlias()
nX 		   	:= 0
nTot 	  	:= 0
nTotAnt   	:= 0
nPendent 	:= 0
aReg4Trans	:= {}
cRegra 	 	:= ""
aAreaCUP	:= CUP->( getArea() )
aAreaCUU	:= CUU->( getArea() )
aAreaT3A	:= T3A->( getArea() )

nTotAnt := nTotRegs

cQry := FCriaQry(cStatus,aEvents,aIDsSel,cIDBrowse) 

If !Empty(cQry)
	dbSelectArea(cAliasDet)
	ZAP
	TCQuery cQry New Alias (cAliasAux)
	While (cAliasAux)->(!Eof())
		
		RecLock((cAliasDet),.T.)
		
		For nX := 1 To Len(aCampos)
			If Empty(aCampos[nX][7]) .Or. aCampos[nX][7] == "PROTC"
				(cAliasDet)->&(aCampos[nX][2]) := IIf(aCampos[nX][1] == STR0112,IIf(Empty((cAliasAux)->&(aCampos[nX][2])),STATUS_NAO_PROCESSADO[1],Val((cAliasAux)->&(aCampos[nX][2]))),(cAliasAux)->&(aCampos[nX][2])) //"Status"
			EndIf
		Next nX 
		
		nAuxSts := (cAliasDet)->XSTATUS
		
		If nAuxSts == STATUS_TRANSMITIDO_OK[1] .Or. nAuxSts == STATUS_INCONSISTENTE[1] .Or. nAuxSts == STATUS_SEM_RETORNO_GOV[1]
			If lConxTSS
				If Empty(aReg4Trans) .Or. (nPos := aScan(aReg4Trans,{|x|x[4] == (cAliasAux)->LAYOUT})) == 0
					aAdd(aReg4Trans,TAFRotinas((cAliasAux)->LAYOUT,4,.F.,2))
				EndIf
			Else
				(cAliasDet)->MENSG := STR0146
			EndIf
			If nAuxSts == STATUS_INCONSISTENTE[1]
				nPendent++
			EndIf
		ElseIf nAuxSts == STATUS_INVALIDO[1]
			(cAliasDet)->MENSG := STATUS_INVALIDO[3]
			nPendent++
		ElseIf nAuxSts == STATUS_VALIDO[1]
			(cAliasDet)->TPMSG := .T.
			(cAliasDet)->MENSG := STATUS_VALIDO[3]
		ElseIf nAuxSts == STATUS_NAO_PROCESSADO[1] 
			(cAliasDet)->MENSG := STATUS_NAO_PROCESSADO[3]
		EndIf	   
	   
		//Retorna as regras específicas de transmissão de cada um dos eventos do esocial
		TafRegra( ( cAliasAux )->ID + ( cAliasAux )->VERSAO , ( cAliasAux )->ALIAS , ( cAliasAux )->LAYOUT , @cRegra , @cDataLim )  			
			
		(cAliasDet)->DATALI := cDataLim			
		(cAliasDet)->REGRA  := cRegra
			
		//Zero a variavel q será reutilizada
		cRegra := ""	   
	   
	   (cAliasDet)->(MsUnlock())
		nTot++
		(cAliasAux)->(dbSkip())
	EndDo
	(cAliasAux)->(dbCloseArea())
	
	If Len(aReg4Trans) > 0
		FGrvRetTSS(aReg4Trans,lMaisD1,cStatus,aCampos)
		(cAliasDet)->(dbGoTop())
	EndIf
	
	nTotRegs := nTot
	nPenDep  := nPendent
	nAjust   := nPenAnt - nPendent
	
	oMBrowse:Refresh(.T.)
Else
	MsgStop(STR0162) //"Não Foi possivel re- avaliar o Browse, possivelmente o fonte TAFROTINAS  não está atualizado"
EndIf

restArea( aAreaCUP )
restArea( aAreaCUU )
restArea( aAreaT3A )

Return Nil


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
Static Function FGrvRetTSS(aReg4Trans, lMaisD1, cStatus, aCampos)
Local aRetorno as array
Local cChave   as char
Local nTamId   as numeric
Local nTamVer  as numeric
Local nTamExt  as numeric
Local nX,nZ,nY as numeric
Local cAuxEvt  as char
Local lEnd     as logical

aRetorno := {}
cChave   := ""
nTamId   := 0
nTamVer  := 0
nTamExt  := 0
nX		 := 0
nZ		 := 0
nY 		 := 0	
cAuxEvt  := ""
lEnd     := .F.
		
nTamId	 := GetSx3Cache("C1E_ID"		,"X3_TAMANHO")
nTamVer  := GetSx3Cache("C1E_VERSAO","X3_TAMANHO")
nTamEvt  := GetSx3Cache("C8E_CODIGO","X3_TAMANHO")

aRetorno := TAFProc5TSS(.F.,aReg4Trans,cStatus,,,lEnd)

For nX := 1 To Len(aRetorno)
	For nZ := 1 To Len(aRetorno[nX])
		If lMaisD1
			cChave := Substr(aRetorno[nX][nZ]:cId,1,1) + "-" + Substr(aRetorno[nX][nZ]:cId,2,(nTamEvt+nTamId+nTamVer)-2)
		Else
			cChave := Substr(aRetorno[nX][nZ]:cId,nTamEvt,nTamId+nTamVer)
		EndIf
		
		cAuxEvt := Substr(aRetorno[nX][nZ]:cId,1,5)
		If (cAliasDet)->(MsSeek(cChave))
			If RecLock((cAliasDet),.F.)
				For nY := 1 To Len(aCampos)
					If !Empty(aCampos[nY][7])
						(cAliasDet)->&(aCampos[nY][2]) := &("aRetorno["+ AllTrim(Str(nX)) + "][" + AllTrim(Str(nZ)) + "]:"+aCampos[nY][7])
					EndIf
				Next nY
				(cAliasDet)->(MsUnlock())
			Else
				ConOut(STR0147 + aRetorno[nX][nY]:cId)
			EndIf
		EndIf
	Next nZ
Next nX

Return Nil 


/*/{Protheus.doc} FCriaQry
Retorna a String para execução da Query.
@author evandro.oliveira
@since 26/02/2016
@param cStatus,caracter, (Status para filtro da query)
@param aEvents,array, (Eventos para filtro da query)
@param aIdsTrb,array, (Ids + Filial do Trabalhador)
@param	cIDBrowse,caracter, (Browse que executou a função)
@version 1.0
@return ${nil}
/*/
Static Function FCriaQry(cStatus,aEvents,aIdsTrb,cIDBrowse)

Local cQry	    	as char
Local cAuxDesc 	as char
Local cTpEvt    	as char
Local nX,nY,nZ  	as numeric
Local lEvtTrb   	as logical
Local lVirgula	as logical 
Local cAuxFil		as char
Local cAuxTrab	as char

Default aIdsTrb := {}

cQry	   	:= ''
cAuxDesc  	:= ''
cTpEvt    	:= ''
nX		   	:= 0
nY	    	:= 0
nZ			:= 0
lEvtTrb   	:= .F.
lVirgula	:= .F.
cAuxFil	:= ''
cAuxTrab 	:= ''

lEvtTrb := IIf(Len(aIdsTrb) > 0,.T.,.F.)

/*+----------------------------------------------------------------+
  | Cria consulta de acordo com os evento(s) e status  informados. |
  | Ela é realizada evento a evento e agrupada via UNION           |
  +----------------------------------------------------------------+*/
For nX := 1 To Len(aEvents)
		If TAFAlsInDic(aEvents[nX][3]) .And. !Empty(aEvents[nX][4]) .And. verificaEvento(cIDBrowse,aEvents[nX][4],aEvents[nX][12],aEvents[nX][15])
		If !Empty(AllTrim(cQry))
				cQry += " UNION ALL "
		EndIf 

		cQry += " SELECT DISTINCT " + aEvents[nX][3] +"_ID ID "
		cQry += " ," + aEvents[nX][3] + "_STATUS XSTATUS"
		cQry += " ," + aEvents[nX][3] + "_FILIAL FILIAL"
		cQry += " ,'" + aEvents[nX][4] + "'  EVENTO"
		cQry += " ,'" + aEvents[nX][8] + "'  FUNCAO"
		cQry += " ,'" + aEvents[nX][3] + "'  ALIAS"
		cQry += " ,'" + aEvents[nX][4] + "'  LAYOUT"
		cQry += " ,'" + aEvents[nX][9] + "'  CREGNODE"

		If Alltrim(aEvents[nX][4]) $ "S-1020|S-1030|S-1035|S-1040|S-1050|S-1060"
			cQry += " ," + aEvents[nX][3] + "_CODIGO CODIGO"
		ElseIf Alltrim(aEvents[nX][4]) $ "S-1000"
			cQry += " ," + aEvents[nX][3] + "_CODFIL CODIGO"
		ElseIf Alltrim(aEvents[nX][4]) $ "S-1005"
			cQry += " ," + aEvents[nX][3] + "_NRINSC CODIGO"			
		ElseIf Alltrim(aEvents[nX][4]) $ "S-1010"
			cQry += " ," + aEvents[nX][3] + "_CODRUB CODIGO"
		ElseIf Alltrim(aEvents[nX][4]) $ "S-1070"
			cQry += " ," + aEvents[nX][3] + "_NUMPRO CODIGO"					
		ElseIf Alltrim(aEvents[nX][4]) $ "S-1080"
			cQry += " ," + aEvents[nX][3] + "_CNPJOP CODIGO"	
		Else
			cQry += " , ' ' CODIGO"				
		EndIf
		
		If (aEvents[nX][12] == EVENTOS_INICIAIS[2]) 
			cQry += " ," + aEvents[nX][3] +"_DTINI INIVALD"
			cQry += " ," + aEvents[nX][3] +"_DTFIN FINVALID"
		Else
			cQry += " ,' ' INIVALD"
			cQry += " ,' ' FINVALID"
		EndIf		
			
		If aEvents[nX][12] <> EVENTOS_MENSAIS[2] 
			cQry += " ,' ' INDAPU"'
			cQry += " ,' ' PERAPU"
		Else
			cQry += " ," + aEvents[nX][3] +"_INDAPU INDAPU"
			cQry += " ," + aEvents[nX][3] +"_PERAPU PERAPU"
		EndIf
		If aEvents[nX][12] == "C"
			cAuxDesc := IIf (!Empty(aEvents[nX][14]),aEvents[nX][14],"' '")
		Else
			cAuxDesc := IIf (!Empty(aEvents[nX][11]),aEvents[nX][11],"' '")
		Endif
		
		cQry += " , " + cAuxDesc + " DESCR"
		cQry += " ,' ' TPMSG"
		cQry += " ,' ' MENSG"
		cQry += " ," + aEvents[nX][3] +"_PROTUL PROTC"
		cQry += " ," + aEvents[nX][3] +"_VERSAO VERSAO"
		cQry += " ,'" + aEvents[nX][3] + "' TABELA"
		cQry += " ,R_E_C_N_O_ RECNO "
		cQry += " FROM " + RetSqlName(aEvents[nX][3])

		If "' '" $ cStatus
			cQry += " WHERE " + aEvents[nX][3] + "_STATUS IN (" + cStatus + ")"
		Else
			cQry += " WHERE " + aEvents[nX][3] + "_STATUS IN ('" + cStatus + "')"		
		EndIf	
		
		If aEvents[nX][3] == "C9V" .or. aEvents[nX][3] == "C91" 
	   		cQry += " AND " + aEvents[nX][3] + "_NOMEVE = '" + StrTran(aEvents[nX][4],"-","") + "'"	
	   	EndIf

		cQry += " AND D_E_L_E_T_ <> '*'"
		cQry += " AND " + aEvents[nX][3] + "_ATIVO = '1' "
		
		If aEvents[nX][12] == "M" .Or. aEvents[nX][3] $ "CMJ"  
			cQry += " AND " + aEvents[nX][6] + " >= '" + AnoMes(paramDataInicial) + "'" 
			cQry += " AND " + aEvents[nX][6] + " <= '" + AnoMes(paramDataFim) + "'"				
		ElseIf aEvents[nX][12] == "E" .And. !Empty(AllTrim(aEvents[nX][6]))
			cQry += " AND " + aEvents[nX][6] + " >= '" + DtoS(paramDataInicial) + "'" 
			cQry += " AND " + aEvents[nX][6] + " <= '" + DtoS(paramDataFim) + "'"
		EndIf
		
		/*+--------------------------------------------------------+
		  | Quando a variavel aIdsTrb está preenchido é por que    |
		  | foi realizada uma ou mais seleções no Browse do        |
		  | Trabalhador, neste caso preciso filtrar por Id + Filial| 
		  | do Trabalhador.                   						   |
		  +--------------------------------------------------------+*/
		If Len(aIdsTrb) > 0
			For nY := 1 To Len(aIdsTrb)
				If nY == 1
					cQry += " AND ("
				Else
					cQry += " OR "
				Endif
				cQry += " (" + aEvents[nX][3]+ "_FILIAL = '" + aIdsTrb[nY][1] + "'"
				cQry += " AND " + aEvents[nX][11] + " IN ("
				lVirgula := .F.
				For nZ := 1 To Len(aIdsTrb[nY][2])
					IIf (lVirgula,cAuxTrab += ",",)
					cAuxTrab += "'" + aIdsTrb[nY][2][nZ] + "'"
					lVirgula := .T.
				Next nZ
				cQry += cAuxTrab
				cQry += ")) "
				cAuxTrab := ""
			Next nY
			cQry += ")"
		Else
			If paramVisao == 1 .Or. (aEvents[nX][12] == EVENTOS_INICIAIS[2]) .Or. aEvents[nX][15] == "S"
				/*+----------------------------------------------------+
				  | Quando o aIdsTrb está vazio é por que a chamada    |
				  | é de um duplo-clique ou do browse de tabelas. Neste|    
				  | caso pego as filiaisselecionadas na tela de filtro.|
				  +----------------------------------------------------+*/
				cQry += " AND "+ aEvents[nX][3]+ "_FILIAL IN ("
				lVirgula := .F.
			  	For nY := 1 To Len(paramFiliais)
			  		If paramFiliais[nY][1]
			  			IIf (lVirgula,cAuxFil += ",",)
						cAuxFil += "'" + xFilial(aEvents[nX][3],paramFiliais[nY][2]) + "'"
						lVirgula := .T.
			  		EndIf
			  	Next

				cQry += cAuxFil
				cQry += ") "
				cAuxFil := ""
			Else
				/*+----------------------------------------------------+
				  | Na Visão por Trabalhador pego as informações de    |
				  | Filial e Id do Trabalhador do registro posicionado |
				  | no browse do trabalhador.                          |
				  +----------------------------------------------------+*/ 
				cQry += " AND "+ aEvents[nX][3]+ "_FILIAL = '" + (cAliasTrb)->C9V_FILIAL 	+ "'"	
		  		cQry += " AND " +aEvents[nX][11] + " = '" + (cAliasTrb)->C9V_ID + "'"
			EndIf
		EndIf

		// --> Só considera evento do e-social
	  	If Alltrim(aEvents[nX][4]) $ "S-1070"
	  		cQry += "  AND " + aEvents[nX][3] + "_ESOCIA = '1' "
	  	EndIf
	  
	Else
		xTAFMsgJob( "Alias " + aEvents[nX][3] + " não encontrado no dicionário.")
	EndIf
Next nX

If !Empty(cQry)
	cQry := ChangeQuery(cQry)
EndIf

Return (cQry)

//--------------------------------------------------------------------
/*/{Protheus.doc} TafRegra
Valida as regras de transmissão para os eventos do esocial
Esta função é usada para as validações especificas de cada evento

Ex: 1200 - Deve ser transmitido até o dia 07 do mê seguinte ao mês de referência, 
porém se o dia 07 não houver expediente bancário (sábado, domingo e feriados) 
antecipar para  o dia útil anterior

@Param

@Author	Fabio V Santana
@Since		16/04/2015

@Obs

@Version	1.0
/*/
//---------------------------------------------------------------------
Function TafRegra( cChave , cAlias , cLayout , cRegra , cDataLim )

Local dData as date
Local cAno	 as char

dData	:= CTOD("  /  /    ")
cAno	:= ""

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
				
				T3A->(DbSetOrder(1))
				DbSelectArea('T3A')					
				//Posiciona no evento S-2190 - Cadastro preliminar
				If MsSeek(xFilial("T3A") + C9V->C9V_CPF + DTOS(CUP->CUP_DTINVI) + "1")					
					
					//Registro não transmitido
					If T3A->T3A_STATUS <> '4'				
						//Caso não tenha transmitido o evento preliminar (S-2199), a data de envio é um dia antes da admissão.		
						If !Empty(CUP->CUP_DTINVI)
							dData := CUP->CUP_DTINVI -1
							cDataLim := Substr(DtoS(dData),7,2) + "/" + Substr(DtoS(dData),5,2) + "/" + Substr(DtoS(dData),1,4) 
							cRegra := STR0179
						Else
							//'Data não preenchida no cadastro, não será possível calcular a data limite para transmissão.'
							cRegra := STR0189
							cDataLim := ''												
						EndIF							
					Else
						//Caso o evento preliminar tenha sido transmitido
						//Se houver entrada ou se o registro se tratar de órgão público, deve ser transmitido até o dia 07 do mês seguinte ao mês de referência, 
						//Porém se o dia 07 não houver expediente bancário (sábado, domingo e feriados) antecipar para o dia útil anterior.
						If !Empty(CUP->CUP_DTINVI)
							dData := xFunDtPer( Substr(DTOS(CUP->CUP_DTINVI),1,6), .T. , .T.) + 7							
							dData := DataValida(dData,.F.)
							cDataLim := Substr(DtoS(dData),7,2) + "/" + Substr(DtoS(dData),5,2) + "/" + Substr(DtoS(dData),1,4) 
							cRegra := STR0180			
						Else
							//'Data não preenchida no cadastro, não será possível calcular a data limite para transmissão.'
							cRegra := STR0189
							cDataLim := ''		
						EndIF			
					EndIf 
				Else				
					
					//Caso não tenha transmitido o evento preliminar (S-2199), a data de envio é um dia antes da admissão.		
					If !Empty(CUP->CUP_DTINVI)
						dData := CUP->CUP_DTINVI -1
						cDataLim := Substr(DtoS(dData),7,2) + "/" + Substr(DtoS(dData),5,2) + "/" + Substr(DtoS(dData),1,4) 
						cRegra := STR0179			
					Else
						//'Data não preenchida no cadastro, não será possível calcular a data limite para transmissão.'
						cRegra := STR0189
						cDataLim := ''							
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
				
				dData := &( cAlias + "->" + cAlias + "_DTDESL" ) + 1
				dData := DataValida(dData,.T.)
			
				cDataLim := Substr(DtoS(dData),7,2) + "/" + Substr(DtoS(dData),5,2) + "/" + Substr(DtoS(dData),1,4) 
				cRegra := STR0186
			
				//Somo 10 dias a data de desligamento
				dData := &( cAlias + "->" + cAlias + "_DTDESL" ) + 10
				
				//Após somar 10 dias, vejo se o mês mudou
				//Comparo o mes da variavel ddata com o mes gravado no registro
				If Substr(DtoS(dData),5,2) <> Substr(DtoS(&( cAlias + "->" + cAlias + "_DTDESL" )),5,2)
				
					//Caso tenha mudado o mês, preciso verificar se nao passou do setimo dia do mes subsequente
					//que é o limite para transmissão da folha de pagamento deste funcionario
					If Val(Substr(DtoS(dData),7,2)) > 07
						
						//Se passou do dia 7, mudo o dia da transmissão para 07 do mes em questão
						//verifico se o dia 7 é um dia válido para transmissão						
						dData := CtoD ("07/" + Substr(DtoS(dData),5,2) + "/" + Substr(DtoS(dData),1,4))
						dData := DataValida(dData,.F.)														
					Else
						
						//Se for dia 7, verifico se é um dia util, senao, devo adiantar para o primeiro dia util imediatamente antes do dia 7
						dData := DataValida(dData,.F.)										
					EndIf								
				EndIF 				
			
				cRegra += " (" + Substr(DtoS(dData),7,2) + "/" + Substr(DtoS(dData),5,2) + "/" + Substr(DtoS(dData),1,4)  + ")" 	
			Else
				//'Data não preenchida no cadastro, não será possível calcular a data limite para transmissão.'
				cRegra := STR0189
				cDataLim := ''			
			EndIf						
				
		Case cLayout $ "S-2300"
		
			//Retorno o ultimo dia do mes + 7	
			CUU->(DbSetOrder(1))
			DbSelectArea('CUU')			
			If MsSeek(xFilial("CUU") + cChave)				
				
				If !Empty(CUU->CUU_DTINCI)
					//Retorno o ultimo dia do mes + 7
					dData := xFunDtPer( Substr(DTOS(CUU->CUU_DTINCI),1,6), .T. , .T.) + 7
				
					//Para a correta transmissão, o 7º dia deverá ser uma data valida
					//Porém se o dia 07 não houver expediente bancário (sábado, domingo e feriados) antecipar para o dia útil anterior
					dData := DataValida(dData,.F.)
					cDataLim := Substr(DtoS(dData),7,2) + "/" + Substr(DtoS(dData),5,2) + "/" + Substr(DtoS(dData),1,4) 
					cRegra := STR0175
				Else
					//'Data não preenchida no cadastro, não será possível calcular a data limite para transmissão.'
					cRegra := STR0189
					cDataLim := ''
				EndIf			
			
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
			CUU->(DbSetOrder(1))
			DbSelectArea('CUU')			
			If MsSeek(xFilial("CUU") + cChave)									
				//O registro deve ser transmitido até o 7º dia da sua ocorrência.
				If !Empty(CUU->CUU_DTERAV)
					dData := CUU->CUU_DTERAV + 7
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
					If data() > CtoD("07/02/" + cAno   )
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

Return Nil

/*/{Protheus.doc} verificaEvento
Verifica a origem do Browse para a montagem da Query do detalhamento
de acordo com o tipo de evento. 

@type function
@author Evandro dos Santos O. Teixeira
@since 08/07/2016
@version 1.0
@param cIDBrowse					- Identificador do Browse
@param cNomeEvento				- Nome do Evento (S-1000,S-1020 etc..)
@param cTipoEvento				- Tipo do evento (inicial, mensal etc..)
@param cSemRelacaoTrabalhador	- Indica se o evento tem relacão com o Trabalhador
@return lEventoValido				- Determina se o evento deve entrar na Query 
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
		If cTipoEvento $ EVENTOS_MENSAIS[2]+"|"+EVENTOS_EVENTUAIS[2]+"|"+EVENTO_INICIAL_VINCULO[2] .And. Empty(cSemRelacaoTrabalhador)
			lEventoValido := .T.
		EndIf
	EndIf

Return (lEventoValido)