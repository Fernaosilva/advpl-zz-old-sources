#INCLUDE 'Totvs.ch'
#INCLUDE 'FwMVCDef.ch'
#INCLUDE 'TURA038C.ch'		

/*/{Protheus.doc} T38AutAss
Função para associação automática dos itens da fatura aérea
@type function
@author Anderson Toledo
@since 23/08/2016
@version 1.0
/*/
Function T38AutAss( nTotConc, aItemG6I, oMessage ) 
	Local cAliasAux		:= GetNextAlias()
	Local lRet			:= .T.
	Local lAtuMsg		:= ValType( oMessage ) == 'O'
	Local nX			:= 0
	Local nTamG6I		:= 0
	Local nPercAtu		:= 0
	Local oModel 		:= nil
	Local oModelG6I	    := nil
	Local oModelConc	:= nil
	Local cErroAss		:= ''
	
	DEFAULT nTotConc	:= 0

	

	oModel := FwLoadModel( "TURA038D" )
	oModel:SetOperation( MODEL_OPERATION_UPDATE )

	If !Empty( aItemG6I )
		oModel:GetModel( 'G6I_ITENS' ):SetLoadFilter( { { 'G6I_ITEM', T39Arr2Str( aItemG6I ), MVC_LOADFILTER_IS_CONTAINED } } )
	EndIf
	
	oModel:Activate()
	
	oModelG6I	:= oModel:GetModel( 'G6I_ITENS' )

	nTamG6I := oModelG6I:Length()
	For nX := 1 to nTamG6I
		oModelG6I:GoLine( nX )
	
		If !Empty( oModelG6I:GetValue( 'G6I_SITUAC' ) ) .And. oModelG6I:GetValue( 'G6I_SITUAC' ) <> '1' //Item da fatura já associado
			Loop
		ElseIf oModelG6I:GetValue( 'G6I_TPFOP' ) == '0' //Tipo de FOP desconhecida 
			Loop
		ElseIf oModelG6I:GetValue( 'G6I_STATUS' ) == '2' //Item Cancelado
			Loop		
		EndIf
	
		If T38FindDR( cAliasAux, oModel ) 
			
			BEGIN TRANSACTION
			
				//Pesqisa se já existe uma conciliação aberta para este posto ou cria uma nova
				If T38AddConc( oModel, (cAliasAux)->G3R_OPERAC, (cAliasAux)->G3R_POSTOR, (cAliasAux)->G3M_NIATA, '1'  )
					
					//Cria o vinculo da G6I com G3R				
					If T38G6IxG3R( oModel, (cAliasAux)->G3R_MSFIL, (cAliasAux)->G3R_NUMID, (cAliasAux)->G3R_IDITEM, (cAliasAux)->G3R_NUMSEQ, .T., @cErroAss )	
						
						//Faz o update na G3R para este não ser associado novamente
						T38UpdG3R( oModel, (cAliasAux)->G3R_NUMID, (cAliasAux)->G3R_IDITEM, (cAliasAux)->G3R_NUMSEQ, (cAliasAux)->G3R_FILIAL, (cAliasAux)->G3R_MSFIL )
					ELSE					
						lRet := .F.	
						DisarmTransaction()
						Break
					EndIf
					
				Else
					lRet := .F.	
					DisarmTransaction()
					Break		
					
				EndIf
			
			END TRANSACTION
			
		EndIf
		
		If Select( cAliasAux ) > 0
			(cAliasAux)->( dbCloseArea() )
		EndIf	
		
		If lAtuMsg
			T38AtuMsg( oMessage, @nPercAtu, nX, nTamG6I, STR0002 ) //"Aguarde, gerando associações... "
		EndIf	
		
	Next nX
	
	If lRet
		If oModel:VldData()
			oModel:CommitData()	

			//Variavel utilizada na mensagem de sucesso, informa quantas conciliações a fatura possui
			If oModel:GetModel( 'G6J_ITENS' ):IsEmpty()
				nTotConc 	:= 0
			Else
				nTotConc := oModel:GetModel( 'G6J_ITENS' ):Length( .T. )
			EndIf
			
		Else
			lRet := .F.
			If IsInCallStack("Tu038Asso")
				AtuT38Msg( STR0003 + oModel:GetValue( 'G6H_MASTER', 'G6H_FATURA' ) + CRLF +; //"Fatura: "	
							oModel:GetErrorMessage()[6]	)
			Else
				JurShowErro( oModel:GetErrorMessage() )
			Endif
			
		EndIf
	Else
		lRet := .F.
		If IsInCallStack("Tu038Asso")
			JurShowErro( oModelConc:GetErrorMessage() + '   ' +cErroAss )
		EndIf
	EndIf
	
	

	oModel:DeActivate()
	oModel:Destroy()	

Return lRet


/*/{Protheus.doc} T38FindDR
Função para pesquisa do documento de reserva com base no item da fatura
@type function
@author Anderson Toledo
@since 23/08/2016
@version 1.0
/*/
Function T38FindDR( cAliasAux, oModel ) 
	Local aCondAss 	:= T38CndAss( oModel:GetValue( 'G6I_ITENS', 'G6I_TIPOIT' ) )
	Local cCondTp 	:= T38Tp2Sql( aCondAss )
	Local cCondKey	:= T38Key2Sql( T38KeyAss(), .T., oModel )	
	Local cCondWhere	:= '% %'
	Local cFatura		:=	oModel:GetValue( 'G6H_MASTER', 'G6H_FATURA' )
		
	If Empty( aCondAss )	
		Return .F.
	EndIf	
		
	If !Empty( cCondTp ) .And. !Empty(cCondKey)
		cCondWhere := '% AND ' + cCondTp + ' AND ' + cCondKey + ' %'  	
	ElseIf !Empty( cCondTp )
		cCondWhere := '% AND ' + cCondTp + ' %'  		
	ElseIf !Empty(cCondKey)
		cCondWhere := '% AND ' + cCondKey + ' %' 
	EndIf

	BeginSql Alias cAliasAux
		SELECT	G3R_MSFIL,
				G3R_NUMID, 
				G3R_IDITEM, 
				G3R_NUMSEQ, 								
				G3R_POSTOR,
				G3R_FILIAL, 
				G3R_CONJUG,
				G3R_OPERAC,
				G3M_NIATA
			FROM %Table:G3R% G3R
			INNER JOIN %Table:G6H% G6H
				ON G6H_FORNEC = G3R_FORREP
					AND G6H_LOJA = G3R_LOJREP
					AND G6H_FATURA = %Exp:cFatura%
					AND G6H_FILIAL = %xFilial:G6H%
					AND G6H.%notDel%
			INNER JOIN %Table:G3Q%  G3Q
				ON G3Q_FILIAL = G3R_FILIAL
					AND G3Q_NUMID = G3R_NUMID
					AND G3Q_IDITEM = G3R_IDITEM
					AND G3Q_NUMSEQ = G3R_NUMSEQ
					AND G3Q.%notDel%		
			INNER JOIN %Table:G3M%  G3M
				ON G3M_FILIAL = G3R_FILIAL
					AND G3M_CODIGO = G3R_POSTOR
					AND G3M.%notDel%
			WHERE G3R_CONCIL = ' '
				AND G3R.%notDel%
				%Exp:cCondWhere%
			ORDER BY G3R_EMISS, G3R_IDITEM, G3R_NUMSEQ 	
	EndSql

Return ( cAliasAux )->( !EOF() )


/*/{Protheus.doc} T38AddConc
Função para avalidar se já existe uma conciliação aberta para o item da fatura, ou criar uma nova
@type function
@author Anderson Toledo
@since 23/08/2016
@version 1.0
/*/
Function T38AddConc( oModel, cG3ROperac, cPosto, cNumIATA, cTpAss )
	Local aSeek	:= {}
	Local cOperac := ""
	Local lRet  	:= .T.
	If cG3ROperac == "M"
		cOperac := "3"
	Else
		cOperac := IF(cG3ROperac == '2', '2', '1' ) 
	Endif
	aAdd( aSeek, { 'G6J_FATURA'	, oModel:GetValue( 'G6H_MASTER', 'G6H_FATURA' )	} )
	aAdd( aSeek, { 'G6J_CPIATA'	, cPosto												} )
	aAdd( aSeek, { 'G6J_TIPO'	, cOperac 												} )
	
	If !oModel:GetModel( 'G6J_ITENS' ):SeekLine( aSeek )
		//Se não encontrou nenhuma conciliação em aberto que satisfaça as condições, cria uma nova
		If oModel:GetModel( 'G6J_ITENS' ):IsEmpty() .Or. oModel:GetModel( 'G6J_ITENS' ):Length() < oModel:GetModel( 'G6J_ITENS' ):AddLine() 
			 
			oModel:GetModel( 'G6J_ITENS' ):SetValue( 'G6J_CONCIL'	, TurGetNum("G6J","G6J_CONCIL")					)
			oModel:GetModel( 'G6J_ITENS' ):SetValue( 'G6J_FATURA'	, oModel:GetValue( 'G6H_MASTER', 'G6H_FATURA' )	) 
			oModel:GetModel( 'G6J_ITENS' ):SetValue( 'G6J_CPIATA'	, cPosto												)	//cPosto
			oModel:GetModel( 'G6J_ITENS' ):SetValue( 'G6J_NRIATA'	, cNumIATA			 									)	//cIATA
			oModel:GetModel( 'G6J_ITENS' ):SetValue( 'G6J_ASSOCI'	, '1'													)
			oModel:GetModel( 'G6J_ITENS' ):SetValue( 'G6J_APROVA'	, '1'													)	
			oModel:GetModel( 'G6J_ITENS' ):SetValue( 'G6J_TIPO'		, cOperac												)
			oModel:GetModel( 'G6J_ITENS' ):SetValue( 'G6J_AUTO'		, cTpAss												)
			oModel:GetModel( 'G6J_ITENS' ):SetValue( 'G6J_EFETIV'	, '2'													)
			oModel:GetModel( 'G6J_ITENS' ):SetValue( 'G6J_FATFOR'	, oModel:GetValue( 'G6H_MASTER', 'G6H_FATFOR' )			)
			oModel:GetModel( 'G6J_ITENS' ):SetValue( 'G6J_FORNEC'	, oModel:GetValue( 'G6H_MASTER', 'G6H_FORNEC' )			)
			oModel:GetModel( 'G6J_ITENS' ):SetValue( 'G6J_LOJA'		, oModel:GetValue( 'G6H_MASTER', 'G6H_LOJA' )			)
			oModel:GetModel( 'G6J_ITENS' ):SetValue( 'G6J_VENCTO'	, oModel:GetValue( 'G6H_MASTER', 'G6H_VENCTO' )			)
					
		Else
			lRet  := .F.
			
		EndIf
		 
	EndIf
	
		
Return lRet


/*/{Protheus.doc} T38G6IxG3R
Função para criar o vínculo do item da fatura com o documento de reserva
@type function
@author Anderson Toledo
@since 23/08/2016
@version 1.0
/*/
Function T38G6IxG3R( oModel, cFilDR, cNumId, cIdItem, cNumSeq, lAutomatico,cErroAss )
Local lRet := .T.
Local cError:= ''
Local cFilialAux:=	oModel:GetValue( 'G6I_ITENS', 'G6I_FILIAL' )
Local cFatura	:=	oModel:GetValue( 'G6I_ITENS', 'G6I_FATURA' )
Local cItem		:=	oModel:GetValue( 'G6I_ITENS', 'G6I_ITEM' )
DEFAULT	cErroAss := ''

	If oModel:SetValue( 'G6I_ITENS', 'G6I_CONCIL', oModel:GetValue( 'G6J_ITENS', 'G6J_CONCIL' ) )
		If oModel:SetValue( 'G6I_ITENS', 'G6I_FILDR' , cFilDR				 		)	
				If oModel:SetValue( 'G6I_ITENS', 'G6I_NUMID'	, cNumId				 		)	
					If oModel:SetValue( 'G6I_ITENS', 'G6I_IDITEM', cIdItem				 		)
						If oModel:SetValue( 'G6I_ITENS', 'G6I_NUMSEQ', cNumSeq						)
							If !oModel:SetValue( 'G6I_ITENS', 'G6I_ASSAUT', IIF(lAutomatico,'1','2')	)	//1-Sim;2-Não
								cError:= 'G6I_ASSAUT'+STR0007+IIF(lAutomatico,'1','2')
								lRet := .F.					
							EndIf
						ELSE
							cError:= 'G6I_NUMSEQ'+STR0007+cNumSeq
							lRet := .F.
						EndIf
					ELSE
						cError:= 'G6I_IDITEM'+STR0007+cIdItem
						lRet := .F.
					EndIf
				ELSE
					cError:= 'G6I_NUMID'+STR0007+cNumId
					lRet := .F.
				EndIf
		ELSE
			cError:= 'G6I_FILDR'+STR0007+cFilDR
			lRet := .F.
		EndIf
	ELSE
		cError:= 'G6I_CONCIL'+STR0007+oModel:GetValue( 'G6J_ITENS', 'G6J_CONCIL' )
		lRet := .F.
	EndIf
	
	
	//Se associação automática ou gera acerto na associação manual, o campo 'Status' é iniciado como 4 - Pendente avaliação automática,
	//na rotina de acerto automático estes casos serão avaliados e alterados para 2 - Associado
	If lRet
		If !oModel:SetValue( 'G6I_ITENS', 'G6I_SITUAC', IIF(lAutomatico .Or. !IsInCallStack("TA39JCAlFO"),'4','2'))		//5 - Pendente avaliação natureza
			cError:= 'G6I_SITUAC'+STR0007+'4'
			lRet := .F.
		Else
			dbSelectArea("G6I")
			G6I->(dbSetOrder(1))
			If G6I->(dbSeek( cFilialAux+cFatura+cItem))
				RecLock("G6I")	
				G6I->G6I_CONCIL	:= oModel:GetValue( 'G6J_ITENS', 'G6J_CONCIL' )				
				G6I->G6I_FILDR	:= cFilDR
				G6I->G6I_NUMID	:= cNumId
				G6I->G6I_IDITEM	:= cIdItem
				G6I->G6I_NUMSEQ	:= cNumSeq
				G6I->G6I_ASSAUT	:= IIF(lAutomatico,'1','2')
				G6I->G6I_SITUAC	:= oModel:GetValue( 'G6I_ITENS', 'G6I_SITUAC')
				G6I->(MsUnlock())
			EndIf	
		EndIf
	EndIf
	
	cErroAss := cError
	
Return lRet

/*/{Protheus.doc} T38UpdG3R
Função para criar o vinculo do documento de reserva com a conciliação
@type function
@author Anderson Toledo
@since 23/08/2016
@version 1.0
/*/
Function T38UpdG3R( oModel, cNumId, cIdItem, cNumSeq, cFilG3R, cG3RMsFil )
	Local cSts := ''
	Local lRet := .T.	
	Local nReg := 0 
		
	//Cria o vínculo da G3R com a conciliação	
	dbSelectArea("G3R")
	G3R->(dbSetOrder(1))
	If G3R->(dbSeek(cFilG3R+cNumId+cIdItem ))
	
		While( G3R->(G3R_FILIAL+G3R_NUMID+G3R_IDITEM) == cFilG3R+cNumId+cIdItem )
		
			If(G3R->G3R_NUMSEQ == cNumSeq .OR. G3R->G3R_SEQACR == cNumSeq) .AND. Empty(G3R->G3R_CONCIL)
			
				RecLock("G3R",.F.)					
				G3R->G3R_CONCIL	:= oModel:GetValue( 'G6J_ITENS', 'G6J_CONCIL' )
				G3R->G3R_FATURA	:= oModel:GetValue( 'G6J_ITENS', 'G6J_FATURA' )
				G3R->G3R_FILCON	:= xFilial('G6J')
				G3R->(MsUnlock())
				
			EndIf
		
			G3R->(DbSkip())
		EndDo
	
	Else
		lRet := .F.
	EndIf
	
	/*	
	//Acerta os acordos com serviço para serem cobrados na fatura	
	cSts := "UPDATE " + RetSqlName( "G48" )
	cSts += 	" SET G48_COMSER = '1',"
	cSts += 		" G48_RECCON = 'T'"
	cSts += "WHERE R_E_C_N_O_ IN ( "
	cSts += "SELECT G48.R_E_C_N_O_ "
	cSts += "FROM "+RetSqlName( 'G48' )+" G48 "
	cSts += 									" INNER JOIN " + RetSqlName('G4W') + " G4W"
	cSts += 										" ON G4W_CODACO = G48_CODACD"
	cSts += 											" AND G4W_CODREV = G48_CODREC"
	cSts += 											" AND G4W_DESCFT = '1'"
	cSts += 											" AND G4W_FILIAL = '"+ xFilial('G4W',cG3RMsFil) +"'"
	cSts += 											" AND G4W.D_E_L_E_T_ = ' '"
	cSts += 							" WHERE G48_NUMID	= '"+ cNumId +"'"
	cSts += 								" AND G48_IDITEM = '"+ cIdItem +"'" 
	cSts += 								" AND G48_NUMSEQ = '"+ cNumSeq +"'"
	cSts += 								" AND G48_CLIFOR = '2'
	cSts += 								" AND G48_STATUS = '1'"
	cSts += 								" AND G48_FILIAL = '"+ cFilG3R +"'"
	cSts += 								" AND G48.D_E_L_E_T_ = ' '"
	cSts += ")"
	 
	nReg := TCSQLExec( cSts )   
	 
	//Acerta os itens financeiros de acordos cobrados na fatura
	cSts := "UPDATE " + RetSqlName("G4C")
	cSts +=		" SET G4C_STATUS = '1'"
	cSts +=		" WHERE R_E_C_N_O_ IN(" 
	cSts +=								" SELECT G4C.R_E_C_N_O_" 
	cSts +=									" FROM " + RetSqlName('G4C') + " G4C" 
	cSts +=									" INNER JOIN " + RetSqlName('G48') + " G48" 
	cSts +=										" ON G48_FILIAL = G4C_FILIAL" 
	cSts +=											" AND G48_NUMID = G4C_NUMID" 
	cSts +=											" AND G48_IDITEM = G4C_IDITEM" 
	cSts +=											" AND G48_NUMSEQ = G4C_NUMSEQ" 
	cSts +=											" AND G48_APLICA = G4C_APLICA" 
	cSts +=											" AND G48_CLIFOR = G4C_CLIFOR" 
	cSts +=											" AND G48_RECCON = 'T'"
	cSts +=											" AND G48_STATUS = '1'" 
	cSts +=											" AND G48_CODAPU = ' '" 
	cSts +=											" AND G48.D_E_L_E_T_ = ' '" 
	cSts +=									" WHERE G4C_FILIAL = '"+ cFilG3R +"'" 	
	cSts +=										" AND G4C_NUMID = '"+ cNumId +"'" 	
	cSts +=										" AND G4C_IDITEM = '"+ cIdItem  +"'" 	
	cSts +=										" AND G4C_NUMSEQ = '"+ cNumSeq +"'" 
	cSts +=										" AND G4C_CLIFOR = '2'" 
	cSts +=										" AND G4C.D_E_L_E_T_ = ' '" 
	cSts +=								" )" 
	
	nReg := TCSQLExec( cSts )


	//Acerta os acordos sem serviço para serem cobrados na apuração 
	cSts := "UPDATE " + RetSqlName( "G48" )
	cSts += 	" SET G48_COMSER = '2',"
	cSts += 		" G48_RECCON = 'F'"
	cSts += "WHERE R_E_C_N_O_ IN ( "
	cSts += "SELECT G48.R_E_C_N_O_ "
	cSts += "FROM "+RetSqlName( 'G48' )+" G48 "
	cSts += 									" INNER JOIN " + RetSqlName('G4W') + " G4W"
	cSts += 										" ON G4W_CODACO = G48_CODACD"
	cSts += 											" AND G4W_CODREV = G48_CODREC"
	cSts += 											" AND G4W_DESCFT = '2'"
	cSts += 											" AND G4W_FILIAL = '"+ xFilial('G4W',cG3RMsFil) +"'"
	cSts += 											" AND G4W.D_E_L_E_T_ = ' '"
	cSts += 							" WHERE G48_NUMID	= '"+ cNumId +"'"
	cSts += 								" AND G48_IDITEM = '"+ cIdItem +"'" 
	cSts += 								" AND G48_NUMSEQ = '"+ cNumSeq +"'"
	cSts += 								" AND G48_CLIFOR = '2'
	cSts += 								" AND G48_STATUS <> '1'"
	cSts += 								" AND G48_FILIAL = '"+ cFilG3R +"'"
	cSts += 								" AND G48.D_E_L_E_T_ = ' '"
	cSts += ")"	
	
	nReg := TCSQLExec( cSts )


	//Acerta os itens financeiros de acordos cobrados na apuração
	cSts := "UPDATE " + RetSqlName("G4C")
	cSts +=		" SET G4C_STATUS = '2'"
	cSts +=		" WHERE R_E_C_N_O_ IN(" 
	cSts +=								" SELECT G4C.R_E_C_N_O_" 
	cSts +=									" FROM " + RetSqlName('G4C') + " G4C" 
	cSts +=									" INNER JOIN " + RetSqlName('G48') + " G48" 
	cSts +=										" ON G48_FILIAL = G4C_FILIAL" 
	cSts +=											" AND G48_NUMID = G4C_NUMID" 
	cSts +=											" AND G48_IDITEM = G4C_IDITEM" 
	cSts +=											" AND G48_NUMSEQ = G4C_NUMSEQ" 
	cSts +=											" AND G48_APLICA = G4C_APLICA" 
	cSts +=											" AND G48_CLIFOR = G4C_CLIFOR" 
	cSts +=											" AND G48_RECCON = 'F'"
	cSts +=											" AND G48_STATUS <> '1'"  
	cSts +=											" AND G48.D_E_L_E_T_ = ' '" 
	cSts +=									" WHERE G4C_FILIAL = '"+ cFilG3R +"'" 	
	cSts +=										" AND G4C_NUMID = '"+ cNumId +"'" 	
	cSts +=										" AND G4C_IDITEM = '"+ cIdItem  +"'" 	
	cSts +=										" AND G4C_NUMSEQ = '"+ cNumSeq +"'" 
	cSts +=										" AND G4C_CLIFOR = '2'" 
	cSts +=										" AND G4C.D_E_L_E_T_ = ' '" 
	cSts +=								" )" 
	
	nReg := TCSQLExec( cSts )
	*/
Return lRet


/*/{Protheus.doc} T38CndAss
Função que retorna os valores aceitos por tipo para a realização da associação
@type function
@author Anderson Toledo
@since 23/08/2016
/*/
Function T38CndAss( cTipo )
	Local aCondAss := {}
	
	Do Case
		Case cTipo == '0' //Documento Cancelado
			aAdd( aCondAss, { 'G3R_TPSEG'	, {'1'} 		} )	//Tipo de segmento: 1 = Aéreo
			aAdd( aCondAss, { 'G3R_OPERAC'	, {'1','3'} 	} ) //Tipo de operação: 1 = Emissão, 3 = Reemissão
			aAdd( aCondAss, { 'G3R_STATUS'	, {'1','3','4'} 	} ) //Status: 1 = Pendente, 3 = Finalizado, 4 = Cancelado

		Case cTipo == '1'	//Venda Mista (MCO, MPD, ARV, etc.) 
			aAdd( aCondAss, { 'G3R_TPSEG'	, {'1'} 			} )	//Tipo de segmento: 1 = Aéreo
			aAdd( aCondAss, { 'G3R_OPERAC'	, {'1','3'} 		} )	//Tipo de operação: 1 = Emissão, 3 = Reemissão
			aAdd( aCondAss, { 'G3R_TPDOC'	, {'2','3','7','8'} } )	//Tipo documento: 2 = Bilhete, 3 = Localizador, 7 = EMD, 8 = MCO
			aAdd( aCondAss, { 'G3R_STATUS'	, {'1','3','4'} 		} )	//Status: 1 = Pendente, 3 = Finalizado, 4 = Cancelado

		Case cTipo == '2'	//Venda de Bilhete (e-Ticket)
			aAdd( aCondAss, { 'G3R_TPSEG'	, {'1'} 		} )	//Tipo de segmento: 1 = Aéreo
			aAdd( aCondAss, { 'G3R_OPERAC'	, {'1','3'} 	} )	//Tipo de operação: 1 = Emissão, 3 = Reemissão
			aAdd( aCondAss, { 'G3R_TPDOC'	, {'2','3'} 	} )	//Tipo documento: 2 = Bilhete, 3 = Localizador
			aAdd( aCondAss, { 'G3R_STATUS'	, {'1','3','4'} 	} )	//Status: 1 = Pendente, 3 = Finalizado, 4 = Cancelado
			
		Case cTipo == '3'	//Reembolso
			aAdd( aCondAss, { 'G3R_TPSEG'	, {'1'} 				} )	//Tipo de segmento: 1 = Aéreo
			aAdd( aCondAss, { 'G3R_OPERAC'	, {'2'}	 			} )	//Tipo de operação: 2 = Reembolso
			aAdd( aCondAss, { 'G3R_TPDOC'	, {'2','3','7','8'} 	} )	//Tipo documento: 2 = Bilhete, 3 = Localizador, 7 = EMD, 8 = MCO
			aAdd( aCondAss, { 'G3R_STATUS'	, {'1','3','4'} 		} )	//Status: 1 = Pendente, 3 = Finalizado, 4 = Cancelado

		Case cTipo == '4'	//ADM
			aAdd( aCondAss, { 'G3R_TPSEG'	, {'1'} 		} ) //Tipo de segmento: 1 = Aéreo
			aAdd( aCondAss, { 'G3R_OPERAC'	, {'1','3'} 	} ) //Tipo de operação: 1 = Emissão, 3 = Reemissão
			aAdd( aCondAss, { 'G3R_TPDOC'	, {'5'} 		} ) //Tipo documento: 5 = ADM
			aAdd( aCondAss, { 'G3R_STATUS'	, {'1','3','4'} 	} )	//Status: 1 = Pendente, 3 = Finalizado, 4 = Cancelado
			
		Case cTipo == '5'	//ACM
			aAdd( aCondAss, { 'G3R_TPSEG'	, {'1'} 		} ) //Tipo de segmento: 1 = Aéreo
			aAdd( aCondAss, { 'G3R_OPERAC'	, {'2'} 		} ) //Tipo de operação: 2 = Reembolso
			aAdd( aCondAss, { 'G3R_TPDOC'	, {'6'} 		} ) //Tipo documento: 6 = ACM
			aAdd( aCondAss, { 'G3R_STATUS'	, {'1','3','4'} 	} )	//Status: 1 = Pendente, 3 = Finalizado, 4 = Cancelado

		Case cTipo == '7'	//VMPD 
			aAdd( aCondAss, { 'G3R_TPSEG'	, {'1'} 		} ) //Tipo de segmento: 1 = Aéreo
			aAdd( aCondAss, { 'G3R_OPERAC'	, {'1','3'} 	} ) //Tipo de operação: 1 = Emissão, 3 = Reemissão
			aAdd( aCondAss, { 'G3R_TPDOC'	, {'7'} 		} ) //Tipo documento: 7 = EMD
			aAdd( aCondAss, { 'G3R_STATUS'	, {'1','3','4'} 	} )	//Status: 1 = Pendente, 3 = Finalizado, 4 = Cancelado

		Case cTipo == '9'	//BSP 
			aAdd( aCondAss, { 'G3R_TPSEG'	, {'1'} 		} ) //Tipo de segmento: 1 = Aéreo
			aAdd( aCondAss, { 'G3R_OPERAC'	, {'1'} 		} ) //Tipo de operação: 1 = Emissão
			aAdd( aCondAss, { 'G3R_TPDOC'	, {'5'} 		} ) //Tipo documento: 5 = ADM
			aAdd( aCondAss, { 'G3R_STATUS'	, {'1','3','4'} 	} )	//Status: 1 = Pendente, 3 = Finalizado, 4 = Cancelado
						
	EndCase

Return aCondAss


/*/{Protheus.doc} T38KeyAss
Fornece os campos chaves e valores para a associação
@type function
@author Anderson Toledo
@since 23/08/2016
@version 1.0
/*/
Function T38KeyAss()
	Local aKeyAss := {}
	
	aAdd( aKeyAss, { 'G3R_FORREP'	, {|oMdl| FwFldGet( 'G6H_FORNEC',,oMdl) }, .T., {|| .T. }	} )	
	aAdd( aKeyAss, { 'G3R_LOJREP' 	, {|oMdl| FwFldGet( 'G6H_LOJA'  ,,oMdl) }, .T., {|| .T. }	} )	
	aAdd( aKeyAss, { 'G3R_DOC'		, {|oMdl| FwFldGet( 'G6I_BILHET',,oMdl) }, .F., {|| !Empty( FwFldGet( 'G6I_BILHET' ) ) }	 } )
	aAdd( aKeyAss, { 'G3R_DOC'		, {|oMdl| FwFldGet( 'G6I_LOCALI',,oMdl) }, .F., {|| !Empty( FwFldGet( 'G6I_LOCALI' ) ) }	 } )
	
Return aKeyAss


/*/{Protheus.doc} T38Key2Sql
Função para parse do vetor de tipos aceitos da conciliação para SQL
@type function
@author Anderson Toledo
@since 23/08/2016
@version 1.0
/*/
Function T38Key2Sql( aCond, lAutomatico, oModel )
	Local cCond 	:= ''
	Local nX		:= 0
	
	DEFAULT lAutomatico := .T.

	For nX := 1 to Len( aCond )

		If ( aCond[nX][3] .Or. lAutomatico ) .And. Eval( aCond[nX][4] )
			If len( cCond ) > 0 
				cCond += ' AND '
			EndIf

			cCond += aCond[nX][1] + " = '" + Eval( aCond[nX][2], oModel ) + "'"
		EndIf
	Next
		
Return cCond


/*/{Protheus.doc} T38Tp2Sql
(long_description)
@type function
@author anderson.toledo
@since 23/08/2016
@version 1.0
@param aCond, array, (Descrição do parâmetro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/Function T38Tp2Sql( aCond )
	Local cCond 	:= ''
	Local nX		:= 0
	Local nY		:= 0
	
	For nX := 1 to len( aCond )
		If nX > 1
			cCond += ' AND '
		EndIf
		
		If len( aCond[nX][2] ) > 1
			cCond += '( '
			For nY := 1 to len( aCond[nX][2] )
				If nY > 1 
					cCond += ' OR '
				EndIf
				
				cCond += aCond[nX][1] + " = '" + aCond[nX][2][nY] + "'"	
			Next
			cCond += ' )'
			
		Else
			cCond += aCond[nX][1] + " = '" + aCond[nX][2][1]	+ "'"

		EndIf

	Next

Return cCond


/*/{Protheus.doc} T38GetConc
Função que retorna dos os códigos da conciliação vinculados a fatura
@type function
@author Anderson Toledo
@since 23/08/2016
@version 1.0
/*/
Function T38GetConc( cFatura, aItemG6I, lPendAval )
	Local aFaturas	:= {}	
	Local cExpWhere	:= ''
	Local cAliasAux 		:= GetNextAlias()
	
	DEFAULT aItemG6I 	:= {}
	DEFAULT lPendAval	:= .F.
	
	If !Empty( aItemG6I )
		cExpWhere += ' AND G6I_ITEM IN ' + T39Arr2Str( aItemG6I, .T. ) + ' '
	EndIf
	
	If lPendAval
		cExpWhere += " AND G6I_SITUAC = '4' "
	EndIf	
	
	cExpWhere := '% ' + cExpWhere + ' %'
	
	BeginSql Alias cAliasAux
		SELECT DISTINCT G6I_CONCIL 
			FROM %Table:G6I%
			WHERE G6I_FATURA = %Exp:cFatura%
				AND G6I_CONCIL <> ' '
				AND G6I_FILIAL = %xFilial:G6I%
				%Exp:cExpWhere%
				AND %notDel%
	EndSql


	While ( cAliasAux )->( !EOF() )
		aAdd( aFaturas, (cAliasAux)->G6I_CONCIL )
		( cAliasAux )->( dbSkip() )
	EndDo

	( cAliasAux )->( dbCloseArea() )

Return aFaturas



/*/{Protheus.doc} T38AutAcr
Função utilizada para verificar e gerar os acertos necessários em itens associados automaticamente
@type function
@author Anderson Toledo
@since 23/08/2016
/*/
Function T38AutAcr( cFatura, aItemG6I, oMessage )
	Local aConcil 		:= T38GetConc( cFatura, aItemG6I, .T. )
	Local cMsg			:= ""
	Local lRet			:= .T.
	Local lExistFunc	:= Findfunction('U_TURNAT')
	Local lAtuMsg		:= ValType( oMessage ) == 'O'
	Local lExit			:= .F.
	Local nX			:= 0
	Local nY			:= 0
	Local nPercAtu		:= 0	
	Local nTotal		:= 0
	Local oModelConc	:= nil
	Local oModelG6I	:= nil
	Local oModelG48B	:= nil

	//Já aprova os itens com valores e FOP´s corretas via update
	T38CAprIt( cFatura, aItemG6I )
	
	G6J->( dbSetOrder(1) )
	oModelConc := FwLoadModel( 'TURA039MDL' )
	oModelConc:GetModel( 'G6I_ITENS' ):SetLoadFilter( { { 'G6I_SITUAC', "'4'", MVC_LOADFILTER_EQUAL } } )
	oModelConc:GetModel( 'G6I_ITENS' ):SetMaxLine( 1 )

	For nX := 1 to len( aConcil )
		G6J->( dbSeek( xFilial( 'G6J' ) + aConcil[nX] ) )

		lExit 		:= .F.
		nTotal		:= T38CTotConcil( cFatura, aConcil[nX], '4' )
		nPercAtu	:= 0
		nItemAtu	:= 0	
		While !lExit

			oModelConc:SetOperation( MODEL_OPERATION_UPDATE  )
			oModelConc:Activate()

			oModelConc:GetModel('G6J_MASTER'):SetOnlyQuery(.F.)
			oModelConc:GetModel('G6I_ITENS'):SetOnlyQuery(.F.)

			oModelG6I  := oModelConc:GetModel( 'G6I_ITENS' )
			oModelG48B := oModelConc:GetModel( 'G48B_ITENS' )
			oModelG48B:SetNoUpdateLine( .F. )

			If lAtuMsg
				
				cMsg := i18n(STR0001, {nX, len(aConcil) } ) //"Verificando necessidade de acertos, conciliação #1[Atual]# de #2[Total]#. Progresso: "
			
				T38AtuMsg( oMessage, @nPercAtu, nItemAtu, IIF( nTotal == 0, 1, nTotal ) , cMsg )
			EndIf
			
			If oModelG6I:IsEmpty()
				lExit := .T.
				
			Else
				If oModelG6I:GetValue( 'G6I_SITUAC' ) == '4'
					//Realiza o ajuste dos acordos de fornecedor
					T38CAtuAco( oModelConc )				

					//Ajusta as naturezas
					If lExistFunc
						TA038AtNat( oModelConc )
					EndIf

					//Gera acerto caso seja necessário
					If TA039VerAc( oModelConc )
						oModelG6I:LoadValue( 'G6I_SITUAC', '2' ) //Documento Associado
					Else
						lExit := .T.
					EndIf
				EndIf
				
				If oModelConc:VldData()
					oModelConc:CommitData()
				
				Else
					If IsInCallStack("Tu038Asso")
						AtuT38Msg( STR0003 + oModelConc:GetValue( 'G6J_MASTER', 'G6J_FATURA' ) + CRLF +; //"Fatura: "
									"Item Fatura: " + oModelConc:GetValue( 'G6I_ITENS', 'G6I_ITEM' ) + CRLF +;
									"RV - Seq.: " + oModelConc:GetValue( 'G6I_ITENS', 'G6I_NUMID' ) + ' - ' + oModelConc:GetValue( 'G6I_ITENS', 'G6I_IDITEM' )  + CRLF +;
									oModelConc:GetErrorMessage()[6]	)
					Else
						JurShowErro( oModelConc:GetErrorMessage() )
					Endif
				
					//Desassocia todos os RV's selecionados					
					If Tur39EsAss( oModelConc, .T. )
						oModelConc:GetModel('G6J_MASTER'):SetOnlyQuery(.T.)
						oModelConc:GetModel('G6I_ITENS'):SetOnlyQuery(.T.)
						
						//Retira o valor dos campos utilizados no Relation, impedindo que o model reatribua os valores na G3R
						oModelConc:LoadValue( 'G6J_MASTER', 'G6J_FILIAL', '' )
						oModelConc:LoadValue( 'G6J_MASTER', 'G6J_CONCIL', '' )
						
						If oModelConc:VldData()
							oModelConc:CommitData()
						Else
							If IsInCallStack("Tu038Asso") 
								AtuT38Msg( STR0004 +; //"Não foi possível desassociar o item automaticamente, deverá ser realizado via conciliação manualmente."
								 			oModelConc:GetValue( 'G6J_MASTER', 'G6J_FATURA' ) + CRLF +; //"Fatura: "
								 			STR0005 + oModelConc:GetValue( 'G6I_ITENS', 'G6I_ITEM' ) + CRLF +; //"Item Fatura: "
								 			STR0006 + oModelConc:GetValue( 'G6I_ITENS', 'G6I_NUMID' ) + ' - ' + oModelConc:GetValue( 'G6I_ITENS', 'G6I_IDITEM' )  + CRLF +; //"RV - Seq.: "
								 			oModelConc:GetErrorMessage()[6]	)
							Else
								JurShowErro( oModelConc:GetErrorMessage() )
							Endif     
														
							//TRATAR PARA EXCLUIR
							If ApagarG6J(oModelConc:GetValue( 'G6J_MASTER', 'G6J_FATURA'), aConcil[nX])
								oModelConc:GetModel('G6J_MASTER'):SetOnlyQuery(.F.)
								oModelConc:GetModel('G6I_ITENS'):SetOnlyQuery(.F.)
								oModelConc:DeActivate()
								oModelConc:SetOperation( MODEL_OPERATION_DELETE  )
								oModelConc:Activate()
								If oModelConc:VldData()
									oModelConc:CommitData()
								EndIf
							EndIf
														
						EndIf
						
					Else
						If IsInCallStack("Tu038Asso")
							AtuT38Msg( STR0004 +; //"Não foi possível desassociar o item automaticamente, deverá ser realizado via conciliação manualmente."
								 		oModelConc:GetValue( 'G6J_MASTER', 'G6J_FATURA' ) + CRLF +; //"Fatura: "
								 		STR0005 + oModelConc:GetValue( 'G6I_ITENS', 'G6I_ITEM' ) + CRLF +; //"Item Fatura: "
								 		STR0006 + oModelConc:GetValue( 'G6I_ITENS', 'G6I_NUMID' ) + ' - ' + oModelConc:GetValue( 'G6I_ITENS', 'G6I_IDITEM' )  + CRLF +; //"RV - Seq.: "
								 		oModelConc:GetErrorMessage()[6]	)
						Else
							JurShowErro( oModelConc:GetErrorMessage() )
						Endif
						
					EndIf
					
					//Saimos da conciliação e vamos para a próxima pois houve um erro.
					//O erro será exibido ao final do processo.
					lExit := .T.
					
				EndIf
			
			EndIf
			
			oModelConc:DeActivate()
		
			nItemAtu++
			
		EndDo
	
	Next
		
	oModelConc:Destroy()

Return lRet

/*/{Protheus.doc} T38CAtuAco
Função utilizada para atualização do status de na fatura para o acordo do fornecedor
@type function
@author Anderson Toledo
@since 26/09/2016
/*/
Function T38CAtuAco( oModel )
	Local nX := 0
	Local nY := 0
	Local oModelG3R	:= oModel:GetModel( 'G3R_ITENS' )
	Local oModelG48B	:= oModel:GetModel( 'G48B_ITENS' )
	Local lCanUpdLine	:= !( oModelG48B:CanUpdateLine() )	

	oModelG48B:SetNoUpdateLine( .F. )

	For nX := 1 to oModelG3R:Length()
		If !oModelG48B:IsEmpty()
			For nY := 1 to oModelG48B:Length()
				oModelG48B:GoLine( nY )

				If oModelG48B:GetValue( 'G48_STATUS' ) == '1'
					oModelG48B:LoadValue( 'G48_RECCON', oModelG48B:GetValue( 'G48_COMSER' ) == '1' )
				EndIf
			Next
		EndIf
	Next

	oModelG48B:SetNoUpdateLine( lCanUpdLine )

Return

/*/{Protheus.doc} TA038AtNat
Função utilizada para atualização de naturezas da conciliação aérea
@type function
@author Anderson Toledo
@since 14/09/2016
/*/
Function TA038AtNat( oModel, cFilDR )
	Local cNatureza 	:= ''
	Local cTipo 		:= ''
	Local cFornecedor	:= ''
	Local cLoja 		:= ''	
	Local nX			:= 0
	Local nY			:= 0
	Local oModelG3P	:= oModel:GetModel('G3P_FIELDS')
	Local oModelG3R	:= oModel:GetModel('G3R_ITENS')
	Local oModelG48B	:= oModel:GetModel('G48B_ITENS')
	Local lCanUpdLine	:= !( oModelG48B:CanUpdateLine() )	

	DEFAULT cFilDR		:= cFilAnt

	oModelG48B:SetNoUpdateLine( .F. )

	For nX := 1 to oModelG3R:Length()
		oModelG3R:GoLine( nX )

		If Empty( oModelG3R:GetValue( 'G3R_NATURE' ) )
			
			cTipo := IIF( oModelG3R:GetValue( 'G3R_OPERAC' ) $ '1|3|4', '1', '2' )

			cNatureza := U_TURNAT( oModelG3R:GetValue('G3R_MSFIL')				,;
											cTipo								,;
											''											,;
											oModelG3P:GetValue('G3P_SEGNEG')		,;
											oModelG3R:GetValue('G3R_PROD')			,;
											'2'											,;
											oModelG3R:GetValue('G3R_FORREP')		,;
											oModelG3R:GetValue('G3R_LOJREP') 		)

			SED->( dbSetOrder(1) )
			If SED->( dbSeek( xFilial('SED',cFilDR) + cNatureza ) )
				oModelG3R:LoadValue( "G3R_NATURE"	, cNatureza )
			EndIf
		EndIf

		If !oModelG48B:IsEmpty()
			SED->( dbSetOrder(1) )

			For nY := 1 to oModelG48B:Length()
				oModelG48B:GoLine( nY )

				If Empty( oModelG48B:GetValue( 'G48_NATURE' ) )
					If oModelG48B:GetValue( 'G48_TPACD' )  == '1'
						cTipo := '3'
					ElseIf oModelG48B:GetValue( 'G48_TPACD' ) == '2'
						cTipo := '4'
					Else
						Loop
					EndIf

	
					G4W->(dbSetOrder(1))
					G4W->(dbSeek(xFilial("G4W")+oModelG48B:GetValue("G48_CODACD")+oModelG48B:GetValue("G48_CODREC")))
					If G4W->G4W_TPENT == "2" //Fornecedor de Reporte
						cFornecedor := oModelG3R:GetValue("G3R_FORREP")
						cLoja 		:= oModelG3R:GetValue("G3R_LOJREP")
				
					Else //Fornecedor de Produto
						cFornecedor	:= oModelG3R:GetValue("G3R_FORNEC")
						cLoja		:= oModelG3R:GetValue("G3R_LOJA"  )
				
					EndIf
				
					cNatureza := U_TURNAT( oModelG3R:GetValue('G3R_MSFIL')		,;
											cTipo									,;
											oModelG48B:GetValue('G48_CLASS')	,;
											oModelG3P:GetValue('G3P_SEGNEG')	,;
											oModelG3R:GetValue('G3R_PROD')		,;
											'2'										,;
											cFornecedor							,;
											cLoja 								)
	

					If SED->( dbSeek( xFilial('SED') + cNatureza ) )
						oModelG48B:LoadValue( 'G48_NATURE', cNatureza )
					EndIf

				EndIf

			Next

		EndIf
	Next

	oModelG48B:SetNoUpdateLine( lCanUpdLine )

Return

Function T38AtuSt(cFatura)
Local lRet		:= .T.
Local oModel	:= Nil 
Local oModelG6J	:= Nil
Local oModelG6I	:= Nil
Local nX		:= 0
Default cFatura	:= G6H->G6H_FATURA	

If G6H->(DbSeek(xFilial("G6H")+cFatura))
	oModel := FwLoadModel('TURA038D')

	oModel:SetOperation( MODEL_OPERATION_UPDATE )
	oModel:GetModel( 'G6I_ITENS' ):SetLoadFilter( { { 'G6I_CONCIL', "''", MVC_LOADFILTER_NOT_EQUAL } } )
	oModel:Activate()

	oModelG6J	:= oModel:GetModel("G6J_ITENS")
	oModelG6I	:= oModel:GetModel("G6I_ITENS")

	For nX := 1 to oModelG6J:Length()
		oModelG6J:GoLine(nX)
		//Se não encontrar nenhum G6I "Associado" ou "Pendente aval.", entende-se que estão todos "aprovados"
		//e o status da G6J é alterado para "aprovado total"
		If !oModelG6I:SeekLine({ {'G6I_CONCIL',oModelG6J:GetValue('G6J_CONCIL')},{"G6I_SITUAC","2"} }) .And.;
			!oModelG6I:SeekLine({ {'G6I_CONCIL',oModelG6J:GetValue('G6J_CONCIL')},{"G6I_SITUAC","4"} }) .And.;
			!oModelG6I:SeekLine({ {'G6I_CONCIL',oModelG6J:GetValue('G6J_CONCIL')},{"G6I_SITUAC","5"} })
			lRet := oModelG6J:LoadValue("G6J_APROVA","3")
		//Se achar algum registro com a situação = "Associado", procura-se ao menos um registro "aprovado"
		//para alterar o status da G6J para "parcialmente aprovado"
		ElseIf oModelG6I:SeekLine({ {'G6I_CONCIL',oModelG6J:GetValue('G6J_CONCIL')},{"G6I_SITUAC","3"} })
			lRet := oModelG6J:LoadValue("G6J_APROVA","2")
		Else
			lRet := oModelG6J:LoadValue("G6J_APROVA","1")
		Endif
		If !lRet
			Exit
		Endif
	Next

	If lRet .and. oModel:VldData() 
		oModel:CommitData()
	Else
		lRet := .F.
			IF IsInCallStack("Tu038Asso")
				AtuT38Msg( STR0003 + oModel:GetValue( 'G6H_MASTER', 'G6H_FATURA' ) + CRLF +; //"Fatura: "	
							oModel:GetErrorMessage()[6]	)
			Else
				JurShowErro( oModel:GetErrorMessage() )
			Endif
	EndIf
	oModel:DeActivate()
	oModel:Destroy()	
Endif
	
Return lRet


/*/{Protheus.doc} T38AtuMsg
Função para atualização da mensagem de processamento informando o percentual já processado
@type function
@author Anderson Toledo
@since 14/09/2016
/*/
Static Function T38AtuMsg( oMessage, nPercAtu, nItemAtu, nTotal, cMsg )
	Local nPerc := Int( ( nItemAtu * 100 ) / nTotal )
	
	DEFAULT	cMsg := ""
	
	If nPerc > nPercAtu
		oMessage:SetText(  cMsg + cValToChar( nPerc ) + '%' )
		ProcessMessages()
		
		//Atualiza o próximo % de atualização da mensagem, sempre de 5% em 5%
		nPercAtu := nPerc + 5 
	EndIf

Return

/*/{Protheus.doc} T38CAprIt
Função para atualização via update de itens pendentes de avaliação da geração de acerto
@type function
@author Anderson Toledo
@since 12/09/2017
/*/
Static Function T38CAprIt( cFatura, aItemG6I )
	Local cSts 	:= ''
	Local lRet	:= .F.
	
	DEFAULT aItemG6I := {}
	
	cSts := "UPDATE " + RetSqlName( 'G6I' ) + " "
	cSts +=		"SET G6I_SITUAC = '2' "
	cSts +=		"WHERE G6I_FILIAL + G6I_FATURA + G6I_ITEM IN ( "
	cSts += 													"SELECT G6I_FILIAL + G6I_FATURA + G6I_ITEM "
	cSts +=															"FROM ( "
	cSts +=																	"SELECT	G6I_FILIAL,G6I_FATURA,G6I_ITEM,G6I_MOEDA,G6I_TARIFA,G6I_TAXAS,G6I_TAXADU,G6I_VLRCOM,G6I_VLRINC,G6I_TXREE,G6I_TXCCDU,G3R_OPERAC,G3R_MOEDA,G3R_STATUS,SUM( G3R_TARIFA ) G3R_TARIFA,SUM( G3R_TAXA + G3R_EXTRAS ) G3R_TAXA,SUM( G3R_TAXADU ) G3R_TAXADU,SUM( G3R_VLCOMI ) G3R_VLCOMI,SUM( G3R_VLINCE ) G3R_VLINCE,SUM( G3R_TXREE ) G3R_TXREE,SUM( G3R_TXFORN ) G3R_TXFORN "
	cSts +=																		"FROM " + RetSqlName('G6I') + " G6I " 
	cSts +=																		"INNER JOIN " + RetSqlName('G3R') + " G3R "
	cSts +=																			"ON G3R_NUMID = G6I_NUMID "
	cSts +=																			"AND G3R_IDITEM = G6I_IDITEM "
	cSts +=																			"AND G3R_FILIAL = G6I_FILDR "
	cSts +=																			"AND G3R_CONCIL = G6I_CONCIL "
	cSts +=																			"AND G3R.D_E_L_E_T_ = ' ' "
	cSts +=															"WHERE G6I_FATURA = '" + cFatura + "' " 
	cSts +=																"AND G6I_SITUAC = '4' "
	cSts +=																"AND G6I_TPFOP IN	(	SELECT ( " 
	cSts +=																									"CASE " 
	cSts +=																											"WHEN G9K_TPFOP = '1' AND G9K_MODO = '1' THEN '1' "	//Intermediação
	cSts +=																											"WHEN G9K_TPFOP = '3' AND G9K_MODO = '5' THEN '2' " // Cartão Cliente
	cSts +=																											"WHEN G9K_TPFOP = '1' AND G9K_MODO = '4' THEN '2' " // Cartão Agência
	cSts +=																										"END "
	cSts +=																								" ) "
	cSts +=																								"FROM " + RetSqlName( 'G9K' ) + " G9K "
	cSts +=																								"WHERE G9K_FILIAL = G3R_FILIAL "
	cSts +=																									"AND G9K_NUMID = G3R_NUMID "
	cSts +=																									"AND G9K_IDITEM = G9K_IDITEM "
	cSts +=																									"AND G9K.D_E_L_E_T_ = ' ' " 
	cSts +=																						") " 
	
	If len( aItemG6I ) > 0
		cSts +=															"AND G6I_ITEM IN " + T39Arr2Str( aItemG6I, .T. ) + " "	
	EndIf
	
	cSts +=																"AND G6I_FILIAL = '" + xFilial('G6I') + "' "
	cSts +=																"AND G6I.D_E_L_E_T_ = ' ' "
	cSts +=															"GROUP BY G6I_FILIAL,G6I_FATURA,G6I_ITEM,G6I_MOEDA,G6I_TARIFA,G6I_TAXAS,G6I_TAXADU,G6I_VLRCOM,G6I_VLRINC,G6I_TXREE,G6I_TXCCDU,G3R_OPERAC,G3R_MOEDA,G3R_STATUS "
	cSts +=														") TRB "
	cSts +=														"WHERE G6I_MOEDA = G3R_MOEDA " 
	cSts +=															"AND G6I_TARIFA = G3R_TARIFA " 
	cSts +=															"AND G6I_TAXAS = G3R_TAXA "
	cSts +=															"AND G6I_TXREE = G3R_TXREE "
	cSts +=															"AND G6I_TAXADU = (CASE WHEN G3R_OPERAC = 2 THEN G3R_TAXADU * -1 ELSE G3R_TAXADU END) "
	cSts +=															"AND G6I_VLRCOM = (CASE WHEN G3R_OPERAC = 2 THEN G3R_VLCOMI * -1 ELSE G3R_VLCOMI END) "
	cSts +=															"AND G6I_VLRINC = (CASE WHEN G3R_OPERAC = 2 THEN G3R_VLINCE * -1 ELSE G3R_VLINCE END) "
	cSts +=															"AND G6I_TXCCDU = (CASE WHEN G3R_OPERAC = 2 THEN G3R_TXFORN * -1 ELSE G3R_TXFORN END) "
	cSts +=															"AND ((G6I_TIPOIT IN ('1','2','3','4','5','7','9') AND G3R_STATUS ='1') OR (G6I_TIPOIT='0' AND G3R_STATUS='4')) "
	cSts +=													") "
	cSts += " AND D_E_L_E_T_ = ' '"

	lRet := TCSQLExec( cSts ) >= 0

Return lRet

Static Function T38CTotConcil( cFatura, cConcil, cStatus )
	Local cAliasAux 	:= GetNextAlias()
	Local cExpWhere := '% %'
	Local nRet		:= 0

	If !Empty( cStatus )
		cExpWhere := "% AND G6I_SITUAC = '" + cStatus + "' %"
	EndIf

	BeginSql Alias cAliasAux
		SELECT COUNT(*) TOTAL
			FROM %Table:G6I%
			WHERE G6I_FATURA = %Exp:cFatura%
				AND G6I_CONCIL = %Exp:cConcil%
				AND G6I_FILIAL = %xFilial:G6I%
				AND %notDel%
				%Exp:cExpWhere%
	EndSql

	nRet := (cAliasAux)->TOTAL

	(cAliasAux)->( dbCloseArea() )

Return nRet


Static Function ApagarG6J(cFatura,cConcil)
Local lRet := .F.
Local cAliasAux 	:= GetNextAlias()

	BeginSql Alias cAliasAux
		SELECT COUNT(*) TOTAL
			FROM %Table:G6I%
			WHERE G6I_FATURA = %Exp:cFatura%
				AND G6I_CONCIL = %Exp:cConcil%
				AND G6I_FILIAL = %xFilial:G6I%
				AND %notDel%
	EndSql

	lRet := ((cAliasAux)->TOTAL == 0)

	(cAliasAux)->( dbCloseArea() )
	
Return lRet