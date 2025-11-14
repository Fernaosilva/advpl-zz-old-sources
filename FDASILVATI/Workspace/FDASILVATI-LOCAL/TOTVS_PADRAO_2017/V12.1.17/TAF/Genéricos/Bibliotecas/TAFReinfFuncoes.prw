#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFREINFFUNCOES.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFMenuReinf
@type			function
@description	Função responsável por retornar o menu padrão das rotinas do TAF.
@author			Felipe C. Seolin
@since			30/01/2018
@version		1.0
@param			cMenu	-	Nome da Rotina
				aFuncao	-	Array com rotinas adicionais. Posições do array:
								1 - C - Título da rotina, caso não seja predefinida
								2 - C - Função a ser executada
								3 - C - Opção de título predefinida
								4 - N - Número da operação
@return			aRotina	-	Array com as opções de menu
/*/
//---------------------------------------------------------------------
Function TAFMenuReinf( cMenu, aFuncao )

Local nI			as numeric
Local nDel			as numeric
Local nCont			as numeric
Local nPos			as numeric
Local cAlias	 	as char
Local aRotina		as array
Local aRotExc		as array
Local aEvento		as array

Default aFuncao	:=	{}

nI		:=	0
nDel	:=	0
nCont	:=	8 //Parâmetro nOpc do aRotina
nPos	:=	0
aRotina	:=	FWMVCMenu( cMenu )
aRotExc	:=	{}
aEvento	:=	TAFRotinas( cMenu, 1, .F., 5 )
cAlias		:= aEvento[3]

//*********************************************************
//Remove todas as opções do menu padrão, exceto Visualizar
//*********************************************************
For nI := Len( aRotina ) to 1 Step - 1
	If cMenu == "TAFA490" //R-9000
		If aRotina[nI,1] == STR0020 //"Alterar"
			aRotina[nI,2] := "TAF490Pre( 'Alterar' )"
		ElseIf aRotina[nI,1] == STR0021 //"Excluir"
			aRotina[nI,2] := "TAF490Pre( 'Excluir' )"
		ElseIf !( aRotina[nI,1] $ STR0022 + "|" + STR0023 ) //##"Incluir" ##"Visualizar"
			aDel( aRotina, nI )
			nDel ++
		EndIf
	Else
		//Tratamento para situações especificas em eventos
		If cMenu $ "TAFA496|TAFA502" .And. aRotina[nI,1] == STR0021 //"Excluir"
			aRotina[nI,2] := "TAFVMsgReinf('" + cAlias + "')" //Dispara mensagens na tela dependendo da ação executada
		EndIf
	
		If ( aRotina[nI,1] <> STR0023 .and. aRotina[nI,1] <> STR0021 ) .or. ( aRotina[nI,1] == STR0021 .and. Len( aEvento ) >= 12 .and. aEvento[12] == "C" ) //##"Visualizar" ##"Excluir" ##"Excluir"					
			aDel( aRotina, nI )
			nDel ++
		EndIf
	EndIf
Next nI

If nDel > 0
	aSize( aRotina, Len( aRotina ) - nDel )
EndIf

If Len( aEvento ) >= 12 .and. !(aEvento[12] $ "C|T")
	If !( cMenu $ "TAFA490|TAFA496|TAFA502" ) //R-9000|R-2099
		//**************************************************
		//Adiciona opção de Excluir pelo Evento de Exclusão
		//**************************************************
		aAdd( aRotExc, { STR0001, "TAFR9000", 0, nCont, 0, Nil } ) //"Excluir Registro"
		nCont ++
		aAdd( aRotExc, { STR0002, "TAFR9000", 0, nCont, 0, Nil } ) //"Desfazer Exclusão"
		nCont ++
		aAdd( aRotExc, { STR0003, "TAFR9000", 0, nCont, 0, Nil } ) //"Visualizar Registro de Exclusão"
		nCont ++

		If ( nPos := aScan( aRotina, { |x| AllTrim( x[1] ) == STR0021 } ) ) > 0 //"Excluir"
			aRotina[nPos][2] := aRotExc
		EndIf
	EndIf
EndIf

//*****************************
//Adiciona opções customizadas
//*****************************
If !Empty( aFuncao )

	For nI := 1 to Len( aFuncao )

		//O terceiro parâmetro do array aFuncao recebe um caracter contendo as informações abaixo:
		//"1" - Título predefinido -> "Gerar XML Reinf"
		//"2" - Título predefinido -> "Validar Registro"
		//"3" - Título predefinido -> "Exibir Histórico de Alterações"
		//"4" - Título predefinido -> Reservado caso utilize mesma estrutura do eSocial
		//"5" - Título predefinido -> "Gerar XML em Lote"
		//Caso seja informado, o primeiro parâmetro receberá o conteúdo predefinido.
		//Foi desenvolvido para que as strings sejam criadas em único local, em situações que os títulos forem usados com frequência.
		If Len( aFuncao[nI] ) > 2
			If aFuncao[nI,3] <> Nil
				If aFuncao[nI,3] == "1"
					aFuncao[nI,1] := STR0004 //"Gerar XML Reinf"
				ElseIf aFuncao[nI,3] == "2"
					aFuncao[nI,1] := STR0005 //"Validar Registro"
				ElseIf aFuncao[nI,3] == "3" .And. !( cMenu $ "TAFA490|TAFA496" )
					aFuncao[nI,1] := STR0006 //"Exibir Histórico de Alterações"
				ElseIf aFuncao[nI,3] == "5"
					aFuncao[nI,1] := STR0007 //"Gerar XML em Lote"
				ElseIf aFuncao[nI,3] == '6'
					aFuncao[nI,1] := STR0024 //"Gerar exclusão do Evento"
				ElseIf aFuncao[nI,3] == '7'
					aFuncao[nI,1] := "Log de Apuração"
				EndIf
			EndIf
		EndIf

		aAdd( aRotina, { aFuncao[nI,1], aFuncao[nI,2], 0, Iif( Len( aFuncao[nI] ) >= 4, aFuncao[nI,4], nCont ), 0, Nil } )
		nCont += 1
	Next nI
EndIf

Return( aRotina )

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFR9000
@type			function
@description	Cria uma interface para a Exclusão do Registro R-9000 e
@description	realiza as validações e manutenções necessárias no envento gerador.
@author			Felipe C. Seolin
@since			30/01/2018
@version		1.0
@param			cAlias	-	Alias da tabela
@param			nRecno	-	Recno do registro
@param			nOpc	-	Opção de menu executada
/*/
//---------------------------------------------------------------------
Function TAFR9000( cAlias, nRecno, nOpc )

Local oModel	as object
Local cTitulo	as char
Local cFunction	as char
Local cEvento	as char
Local cCodEvt	as char
Local cIDTpEvt	as char
Local cDescEvt	as char
Local cChave	as char
Local cRecibo	as char
Local cOption	as char
Local nOper		as numeric
Local nRet		as numeric
Local nI		as numeric
Local aRotinas	as array
Local lView		as logical

Default cAlias	:=	""
Default nRecno	:=	0
Default nOpc	:=	1

oModel		:=	Nil
cTitulo		:=	STR0008 //"Exclusão de Evento"
cFunction	:=	FunName()
cEvento		:=	""
cCodEvt		:=	""
cIDTpEvt	:=	""
cDescEvt	:=	""
cChave		:=	""
cRecibo		:=	""
cOption		:=	""
nOper		:=	3
nRet		:=	0
nI			:=	0
aRotinas	:=	TAFRotinas( cFunction, 1, .F., 5 )
lView		:=	.F.

cEvento := aRotinas[4]

//Pesquisa da função TAFR9000 na Pilha de Chamada para capturar a opção selecionada no menu
For nI := 1 to 99
	If "TAFR9000" $ ProcName( nI )
		If Upper( STR0001 ) $ Upper( ProcName( nI ) ) //"Excluir Registro"
			cOption := "1"
		ElseIf Upper( STR0002 ) $ Upper( ProcName( nI ) ) //"Desfazer Exclusão"
			cOption := "2"
		ElseIf Upper( STR0003 ) $ Upper( ProcName( nI ) ) //"Visualizar Registro de Exclusão"
			cOption := "3"
		EndIf

		Exit
	ElseIf Empty( ProcName( nI ) )
		Exit
	EndIf
Next nI

If cOption == "1"
	cRecibo := PadR( AllTrim( &( cAlias + "->" + cAlias + "_PROTUL" ) ), GetSX3Cache( cAlias + "_PROTUL", "X3_TAMANHO" ) )
ElseIf cOption == "2" .or. cOption == "3"
	cRecibo := PadR( AllTrim( &( cAlias + "->" + cAlias + "_PROTPN" ) ), GetSX3Cache( cAlias + "_PROTPN", "X3_TAMANHO" ) )
EndIf

DBSelectArea( "T9B" )
T9B->( DBSetorder( 2 ) )
If T9B->( MsSeek( xFilial( "T9B" ) + cEvento ) )
	cCodEvt := T9B->T9B_CODIGO
	cDescEvt := T9B->T9B_DESCRI
	cIDTpEvt := T9B->T9B_ID
EndIf
T9B->( DBCloseArea() )

//Se selecionado opção 1 ( Excluir Registro ) no menu
If cOption == "1"

	If &( cAlias + "->" + cAlias + "_STATUS" ) $ "4" .and. &( cAlias + "->" + cAlias + "_EVENTO" ) <> "E"
		DBSelectArea( cAlias )
		( cAlias )->( DBGoto( nRecno ) )

		If MsgYesNo( I18N( STR0009, { CRLF } ) ) //"Ao confirmar esta ação, será exibido uma interface para inclusão de um registro R-9000 ( Exclusão ) para este evento.#1Confirma a ação?"
			//Carrego no modelo as informações do evento de exclusão
			If GerEventEx( cEvento, cCodEvt, cAlias, cDescEvt, nRecno, nOper, cRecibo, cTitulo, cIDTpEvt )
				( cAlias )->( DBGoto( nRecno ) )
					// Limpa campo _PROCID
					TAFLimpId( cAlias, cAlias + "->" + cAlias + "_PROCID", cFunction )
			EndIf
		EndIf

	ElseIf &( cAlias + "->" + cAlias + "_STATUS" ) $ "2|6"
		Aviso( cTitulo, STR0010, { STR0011 }, 1 ) //##"Não é possivel realizar a exclusão de um evento que está aguardando o retorno do RET." ##"Fechar"

	ElseIf &( cAlias + "->" + cAlias + "_STATUS" ) == "7"
		Aviso( cTitulo, STR0012, { STR0011 }, 1 ) //##"Não é possível realizar a exclusão de um evento que já foi excluído e validado pelo RET." ##"Fechar"

	Else
		oModel := FWLoadModel( cFunction )
		oModel:SetOperation( 5 )
		oModel:Activate()
		cChave := &( cAlias + "->" + cAlias + "_ID" ) + &( cAlias + "->" + cAlias + "_VERANT" )
		
		nRet := FWExecView( cTitulo, cFunction, 5,, { || .T. },,,,,,, oModel )
		If nRet == 0
			
			FWFormCommit( oModel )
			
			If (cAlias $ "T95|CMN|V0L|") .And. (Type( "oBrw" ) <> "U")
				oBrw:SetFilterDefault( cAlias + "_ATIVO == '2'" )
			EndIf
			
			TAFRastro( cAlias, 1, cChave, .T., .T. )

			// Limpa campo _PROCID
			If (cAlias $ "T95|CMN|V0L") .And. (Type( "oBrw" ) <> "U")
				oBrw:SetFilterDefault( cAlias + "_ATIVO == '1'" )
			EndIf
			
			TAFLimpId( cAlias, cAlias + "->" + cAlias + "_PROCID", cFunction )
		EndIf
	EndIf

//Se selecionado opção 2 ( Desfazer Exclusão ) ou 3 ( Visualizar Registro de Exclusão ) no menu
ElseIf cOption == "2" .or. cOption == "3"

	nOper := Iif( cOption == "2", MODEL_OPERATION_DELETE, MODEL_OPERATION_VIEW )

	DBSelectArea( "T9D" )
	T9D->( DBSetOrder( 2 ) )

	If T9D->( MsSeek( xFilial( "T9D" ) + cIDTpEvt + PadR( cRecibo, GetSX3Cache( "T9D_NRRECI", "X3_TAMANHO" ) ) + "1" ) )
		If cOption == "2"
			If T9D->T9D_STATUS $ "246"
				Aviso( cTitulo, STR0013, { STR0011 }, 2 ) //##"Não foi possível desfazer a exclusão pois o evento já foi transmitido." ##"Fechar"
			Else
				lView := MsgYesNo( I18N( STR0014, { CRLF } ) ) //"Ao confirmar esta ação, será exibida uma interface para a exclusão do evento R-9000 vinculado a este registro.#1Confirma a ação?"
			EndIf
		ElseIf cOption = "3"
			lView := .T.
		EndIf
	Else
		Aviso( cTitulo, STR0015, { STR0011 }, 2 ) //##"Não há registro de exclusão relacionado a este registro." ##"Fechar"
	EndIf

	If lView
		nRet := FWExecView( cTitulo, "TAFA490", nOper,, { || .T. } )

		If nRet == 0 .and. nOper == 5
			DBSelectArea( cAlias )
			( cAlias )->( DBGoTo( nRecno ) )
			cChave := &( cAlias + "->" + cAlias + "_ID" ) + &( cAlias + "->" + cAlias + "_VERANT" )

			oModel := FWLoadModel( cFunction )
			oModel:SetOperation( 5 )
			oModel:Activate()
			FWFormCommit( oModel )

			TAFRastro( cAlias, 1, cChave, .T., .T. )
		EndIf
	EndIf

EndIf

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} GerEventEx
@type			function
@description	Função utilizada para gerar as informações de exclusão no modelo.
@author			Felipe C. Seolin
@since			30/01/2018
@version		1.0
@param			cEvento		-	Sigla do Evento
@param			cCodEvt		-	Código do Evento
@param			cAlias		-	Alias da tabela
@param			cDescEvt	-	Descrição do Evento
@param			nRecno		-	Recno do registro
@param			nOper		-	Indicador da operação a ser executada
@param			cRecibo		-	Recibo de transmissão do Evento
@param			cTitulo		-	Título da View
@return			lReturn		-	Indica se a operação foi executada com sucesso
/*/
//---------------------------------------------------------------------
Static Function GerEventEx( cEvento, cCodEvt, cAlias, cDescEvt, nRecno, nOper, cRecibo, cTitulo, cIDTpEvt )

Local oModelT9D	as object
Local nRet		as numeric
Local lReturn	as logical

oModelT9D	:=	Nil
nRet		:=	0
lReturn		:=	.F.

Default cIDTpEvt	:= ''

DBSelectArea( cAlias )
DBGoto( nRecno )

oModelT9D := FWLoadModel( "TAFA490" )
oModelT9D:SetOperation( 3 )
oModelT9D:Activate()

oModelT9D:LoadValue( "MODEL_T9D", "T9D_TPEVEN", cCodEvt )
oModelT9D:LoadValue( "MODEL_T9D", "T9D_IDTPEV", cIDTpEvt )
oModelT9D:LoadValue( "MODEL_T9D", "T9D_DTPEVE", cDescEvt )
oModelT9D:LoadValue( "MODEL_T9D", "T9D_PERAPU", &( cAlias + "->" + cAlias + "_PERAPU" ) )
oModelT9D:LoadValue( "MODEL_T9D", "T9D_REGREF", nRecno )
oModelT9D:LoadValue( "MODEL_T9D", "T9D_NRRECI", cRecibo )

nRet := FWExecView( cTitulo, "TAFA490", nOper,, { || .T. },,,,,,, oModelT9D )
lReturn := Iif( nRet == 0, .T., .F. )

Return( lReturn )


//---------------------------------------------------------------------
/*/{Protheus.doc} TafCkReinf
@type			function
@description	Função utilizada para verificar a integridade das funções e tabelas do reinf informadas no TafaRotinas.
@author			Roberto Souza
@since			26/02/2018
@version		1.0
@param			
@return			aDiag		-	Retorna os dados de inconsistencia
/*/
//---------------------------------------------------------------------
Function TafCkReinf()
	Local aDiag 	as Array
	Local aRotinas	as Array 
	Local aRotReinf	as Array 
	Local Nx 		as numeric

	aDiag		:= {}
	aRotinas 	:= TAFRotinas()
	aRotReinf 	:= {}
	Nx 			:= 0

	For Nx := 1 To Len( aRotinas )
		If aRotinas[Nx][04]<> Nil .And. Substr(aRotinas[Nx][04],1,2) == "R-"
			AADD(aRotReinf,aRotinas[Nx] )
		EndIf
	Next
	For Nx := 1 To Len( aRotReinf )

		//Função Principal
		If !Empty( aRotReinf[Nx][01] )
			If !FindFunction(aRotReinf[Nx][01])
				AADD( aDiag ,{aRotReinf[Nx][01],STR0016 })//"Rotina Principal não encontrada."	
			EndIf
		EndIf

		If !Empty( aRotReinf[Nx][08] )
			If !FindFunction(aRotReinf[Nx][08])
				AADD( aDiag ,{aRotReinf[Nx][08],STR0017})//"Rotina de XML não encontrada."	
			EndIf
		EndIf

		If !Empty( aRotReinf[Nx][16] )
			If !FindFunction(aRotReinf[Nx][16])
				AADD( aDiag ,{aRotReinf[Nx][16],STR0018})	//"Rotina de Apuração não encontrada."
			EndIf
		EndIf

		If !Empty( aRotReinf[Nx][03] )
			If !TAFAlsInDic(aRotReinf[Nx][03])
				AADD( aDiag ,{aRotReinf[Nx][03],STR0019})	//"Tabela não encontrada."
			EndIf
		EndIf
	Next

Return( aDiag )
//---------------------------------------------------------------------
/*/{Protheus.doc} TAFLimpId
@description	Função para limpar o campo _PROCID das tabelas do legado quando algum registro do espelho é excluído
@author		Henrique Pereira
@since			13/03/2018
@version		1.0
@param1		cAlias: Alias da tabelas espelho que está sendo excluída
@param2		cId: _PROCID da tabela espelho que está sendo excluída
@param3		cFunction: rotina (MVC) da tabela espelho que está sendo excluída
@return		NIL
/*/
//---------------------------------------------------------------------

Function TAFLimpId(cTblLeg, cId, cFunction, cConSQL)
	Local aGetArea 	as Array
	Local aAlsProc	as Array
	Local cConteudo	as Character
	Local cAliasUPD	as Character
	Local cTabProc	as Character
	Local nX			as Numeric
		
	aGetArea 		:= {}
	aAlsProc		:= {}
	cConteudo	:= &cId
	cAliasUPD	:= ""
	cTabProc	:= ""
	nX			:= 0
	Default cConSQL	:= ''
	// sempre adicionar a nova tabela em TAFRetAls()
	aAlsProc := TAFRetAls(cTblLeg, cFunction, cConSQL)
	
	For nX := 1 to Len(aAlsProc)
		cTabProc := aAlsProc[nX][1]
		aGetArea := (cTabProc)->(GetArea())
		DbSelectArea(cTabProc)
		
		cFrom 	:= RetSqlName(cTabProc) + " " + cTabProc
		cWhere	:= cTabProc +"." + cTabProc + "_PROCID = '" + cConteudo + "' "
		If !Empty(aAlsProc[nX][2])
			cWhere	+= aAlsProc[nX][2]
		EndIf 
		
		cFrom 	:= "%" + cFrom	+ 	"%"
		cWhere := "%" + cWhere	+ 	"%"
		
		cAliasUPD := GetNextAlias()	
		BeginSql Alias cAliasUPD
			SELECT R_E_C_N_O_
			FROM
			%Exp:cFrom%
			WHERE 
			%Exp:cWhere%
		EndSql
		
		(cAliasUPD)->(DbGoTop())		
		While !(cAliasUPD)->(EOF())
		
			DbSelectArea(cTabProc)
			DbGoTo((cAliasUPD)->R_E_C_N_O_)
				
				If (Recno(cTabProc) == (cAliasUPD)->R_E_C_N_O_) .AND. !Empty(&(cTabProc+ "->" + cTabProc + "_PROCID"))
					RecLock(cTabProc,.F.)
						&(cTabProc+ "->" + cTabProc + "_PROCID") := ' '
					(cTabProc)->(MsUnLock())
				EndIf
			(cAliasUPD)->(DBSKIP())
			
		EndDo
		
		RestArea( aGetArea )
		(cAliasUPD)->(MsUnLock())	
	Next nX
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFRetAls
@description	Retorna um array com as tabelas do legado que devem ser verificadas para ter o seu campo _PROCID zerado o conteúdo
@author		Henrique Pereira
@since			13/03/2018
@version		1.0
@param1		cAlias: Alias da tabelas espelho que está sendo excluída
@param2		cFunction: rotina (MVC) da tabela espelho que está sendo excluída
@return		Array com duas posições [1] nome da tabela legado a ter campo _PROCID zerado o conteúdo [2] espessão SQL a ser usada como WHERE para encontrar a tabela espelho
/*/
//---------------------------------------------------------------------

Static Function TAFRetAls(cAlias, cFunction, cConSQL)
Local aAlsProc	as Array

aAlsProc		:= {}
Default cFunction	:= ''
Default cConSQL	:= ''
		
		Do case
			Case (cAlias $ "T95|CMN|C9B|T9K") // tabelas ESPELHO			
				If cFunction $ "TAFA486|TAFA491" // R-2010|R-2040
					AADD(aAlsProc,{'C20'," AND C20.C20_INDOPE = '0' "})
					AADD(aAlsProc,{'LEM'," AND LEM.LEM_NATTIT = '0' "})
				ElseIf	cFunction $ "TAFA478|TAFA255" // R-2020|R-2030
					AADD(aAlsProc,{'C20'," AND C20.C20_INDOPE = '1' "})
					AADD(aAlsProc,{'LEM'," AND LEM.LEM_NATTIT = '1' "})
				Else
					AADD(aAlsProc,{'C20'," "})
					AADD(aAlsProc,{'LEM'," "}) 			
				EndIf
			Case (cAlias $ "T9U")	// R-1000
				AADD(aAlsProc,{'C1E'," "})
			Case (cAlias $ "T9V")	// R-1070
				AADD(aAlsProc,{'C1G', cConSQL})
			Case (cAlias $ "V1D")	// R-2050
				AADD(aAlsProc,{'C20'," AND C20.C20_INDOPE = '1' "})
			Case (cAlias $ "V0S")	// R-2060
				AADD(aAlsProc,{'C5M',"  "})
			Case (cAlias $ "V0L")	// R-3010
				AADD(aAlsProc,{'T9F',"  "})			 	
		EndCase 		

Return aAlsProc	
/*/{Protheus.doc} TAFVMsgReinf
Funcao que verifica se exclusão do evento é permitida e dispara mensagem na tela 
@param cAlias, character, (Alias do registro posicionado)
@Return .T.

@Author Vitor Henrique Ferreira
@Since 21/03/2018
@Version 1.0
/*/
//-------------------------------------------------------------------
Function TAFVMsgReinf(cAlias)
Local cNmFun  	:= FunName()
Local cTitulo  	:= STR0017

Default cAlias := ''

	/*---------------------------------------------------------
	Se o registro ja foi transmitido
	---------------------------------------------------------*/
	If (cAlias)->&(cAlias + '_STATUS') == ( "4" )
		MsgAlert(xValStrEr("001099")) //"Não é possível realizar a exclusão de um registro já transmitidos."		
	Else
		FWExecView(cTitulo,cNmFun,MODEL_OPERATION_DELETE)
	Endif
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} TafFReinfNum
@type			function
@description	Função utilizada para formatar o valor número recebido conforme o layout do reinf
@author			Vitor Siqueira
@since			26/02/2018
@version		1.0
@param			
@return			nNumFormat - número formato
/*/
//---------------------------------------------------------------------
Function TafFReinfNum(nNum)
Local nNumFormat as numeric

nNumFormat :=  StrTran(Alltrim((TRANSFORM(nNum, "@E 9,999,999,999,999.99"))),"." ,"")

Return nNumFormat 