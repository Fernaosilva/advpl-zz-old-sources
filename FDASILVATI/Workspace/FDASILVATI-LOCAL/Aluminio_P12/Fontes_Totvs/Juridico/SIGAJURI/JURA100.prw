#INCLUDE "JURA100.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"                                                                                                                   
#INCLUDE "FWMVCDEF.CH"

Static xVarCodAnd  := ''  // Variavel Static do Código do Andamento para passagem de valores entre funções
Static __lFirstUse := .T.
Static lPq                // Valor da variavel lPesq na função JURA100
Static oModel095   := Nil // Ira transportar o oModel do JURA095 para a ExecView.
Static aModel095   := {}  // Retorna os Modelos utilizados no JURA095.
Static lIniJ95     := .T. // Inicializa os campos da Liminar no processo quando chamado pela primeira vez.
//-------------------------------------------------------------------
/*/{Protheus.doc} JURA100
Andamentos

@author Juliana Iwayama Velho
@since 27/05/09
@version 1.0
/*/
//-------------------------------------------------------------------

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA100
Filtra os andamentos do assunto jurídico
Uso no cadastro de Andamentos.

@param 	cProcesso 	Código do Assunto Jurídico \r\n
@param  lChgAll		Permissão para alterar registros de outras Filiais				
@param  lPesq   	  .T. - Indica que a rotina foi chamada pela tela de 
										Pesquisa(JURA100) ou
										.F. - Indica que a rotina foi chamada por dentro
										do Processo(JURA095) via ações relacionadas


@author Juliana Iwayama Velho
@since 23/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA100( cProcesso, lPesq, lChgAll, oXModel095, aXModel095, cBrwFilial )

Local cHabPesqA    := SuperGetMV("MV_JHBPESA",, '1') //“Habilita a tela de pesquisa de andamentos (1=Sim;2=Não)"
Local cIdx         := SuperGetMV('MV_J100IDX',, '1') // parametro com indice para ordenar 
Local oBrowse
Local aArea        := GetArea()
Local aAreaNSZ     := NSZ->( GetArea() )
Local lRet         := FWAliasInDic("NYB")
Local nIndice      := JurIndiceN(cIdx, 'NT4')
Default cProcesso  := ''
Default lPesq      := .T.
Default lChgAll    := .T.
Default oXModel095 := nil
Default aXModel095 := {}

lPq := lPesq

oModel095 := oXModel095 //Passa o Model para a variavel Static.
aModel095 := aXModel095 //Passa os Modelos utilizados no JURA095 para a variavel Static.

lIniJ95   := .T. //Ao chamar a tela de processo pela primeira vez, inicializa os campos da Liminar.

//tratamento da mudança de dicionário.
If !lRet
	JurMsgErro(STR0039)//"É necessário rodar o pacote de atualização do chamado TPCJNI, devido a nova estrutura de tipos de assuntos jurídicos. Verifique no portal do cliente."
Else

	If cHabPesqA == '1' .AND. !(IsInCallStack( 'JURA095' ) .Or. IsInCallStack( 'JURA162' ))
		JURA162("4")
	Else
	
		dbSelectArea("NT4")
		NT4->(DBSETORDER(nIndice))
		
		oBrowse := FWMBrowse():New()
		oBrowse:SetChgAll( lChgAll ) 
		oBrowse:SetDescription( STR0007 )
		oBrowse:SetAlias( "NT4" )
		oBrowse:SetLocate()
	
		If !Empty( cProcesso )
			oBrowse:SetFilterDefault( " NT4_FILIAL == '"+cBrwFilial +"' .AND. NT4_CAJURI == '" + cProcesso + "'" )		
	  	//Else
			//oBrowse:AddFilter(STR0014,"NSZ_TIPOAS IN ("+ JurTpAsJr(__CUSERID) +" ) AND D_E_L_E_T_ = ' '",.T.,.T.,"NSZ")
		EndIf
		oBrowse:SetMenuDef( 'JURA100' )
	
		JurSetBSize( oBrowse, '50,50,50' )
		JurSetLeg( oBrowse, "NT4"  )
		//Ordenação do grid de andamentos de forma decrescente
		//NT4->(dbSetOrder(6))
	
		oBrowse:Activate()
	
		RestArea( aAreaNSZ )
		RestArea( aArea )
	EndIf

Endif

oXModel095 := oModel095 //Passa o Model da variavel Static alterada para o oModel referenciado do JURA095.

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@return aRotina - Estrutura
[n,1] Nome a aparecer no cabecalho
[n,2] Nome da Rotina associada
[n,3] Reservado
[n,4] Tipo de Transação a ser efetuada:
1 - Pesquisa e Posiciona em um Banco de Dados
2 - Simplesmente Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
6 - Alteração sem inclusão de registros
7 - Cópia
8 - Imprimir
[n,5] Nivel de acesso
[n,6] Habilita Menu Funcional

@author Juliana Iwayama Velho
@since 27/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
If JA162AcRst('04')
	aAdd( aRotina, { STR0002, "VIEWDEF.JURA100", 0, 2, 0, NIL } ) // "Visualizar"
EndIf
If JA162AcRst('04',3)
	aAdd( aRotina, { STR0003, "VIEWDEF.JURA100", 0, 3, 0, NIL } ) // "Incluir"
EndIf
If JA162AcRst('04',4)
	aAdd( aRotina, { STR0004, "VIEWDEF.JURA100", 0, 4, 0, NIL } ) // "Alterar"
EndIf
If JA162AcRst('04',5)
	aAdd( aRotina, { STR0005, "VIEWDEF.JURA100", 0, 5, 0, NIL } ) // "Excluir"
EndIf
If  JA162AcRst('13')
	aAdd( aRotina, { STR0019, "RelatAnd()", 0, 1, 0, NIL } ) // "Relatório"
EndIf

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Andamentos

@author Juliana Iwayama Velho
@since 27/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel     := FWLoadModel( "JURA100" )
//Local oStruct    := FWFormStruct( 2, "NT4" )
Local oStruct    //:= FWFormStruct( 2, "NT4", { | cCampo | JURCPO(cCampo, xFilial('NT4'), xCajuri/*NT4->NT4_CAJURI*/) } )
Local cGrpRest   := JurGrpRest()
Local cTipoAs    := ""
Local cTipoAsP   := ""
Local cCajuri    := ""

If !lPq
	cCajuri := NSZ->NSZ_COD
Else
	cCajuri := NT4->NT4_CAJURI
EndIf

oStruct    := FWFormStruct( 2, "NT4", { | cCampo | JURCPO(cCampo, xFilial('NT4'), cCajuri/*NT4->NT4_CAJURI*/) } )

If Type("cTipoAj") == 'U'
	cTipoAJ := 'CFG' //Indica que se trata da configuração de papeis de trabalho feitos pelo SIGACFG
	cTipoAs := cTipoAj
ElseIf !Empty(AllTrim(cTipoAj)) //Private vinda da JURA162
	If cTipoAj == JurGetDados("NSZ",1,XFILIAL("NSZ")+cCajuri, "NSZ_TIPOAS")
		cTipoAs := JurGetDados("NSZ",1,XFILIAL("NSZ")+cCajuri, "NSZ_TIPOAS")
	Else
		cTipoAs := cTipoAj
	EndIf
Else
	cTipoAs := JurGetDados("NSZ",1,XFILIAL("NSZ")+cCajuri, "NSZ_TIPOAS")
Endif
	
cTipoAsP  := cTipoAs

If cTipoAsP > '050' .And. cTipoAsP != 'CFG'
	cTipoASP := JurGetDados('NYB', 1, xFilial('NYB') + cTipoAS, 'NYB_CORIG')
EndIf

If cTipoAJ != 'CFG'
	oStruct    := FWFormStruct( 2, "NT4", { | cCampo | JURCPO(cCampo, xFilial('NT4'), cCajuri/*NT4->NT4_CAJURI*/) } )
	JGetNmFld(oStruct		, cTipoAs, cTipoAsP)
Else
	oStruct    := FWFormStruct( 2, "NT4" )	
EndIf

JurSetAgrp( 'NT4',, oStruct )

oStruct:RemoveField( "NT4_DTDESC" )

If cTipoAsP > '004' .And. cTipoAsP != 'CFG'
	oStruct:RemoveField( "NT4_CINSTA" )
EndIf

oView := FWFormView():New()
oView:SetModel( oModel )

oView:AddField( "JURA100_VIEW" , oStruct , "NT4MASTER"  )
oView:createHorizontalBox("FORMFIELD", 100)
oView:SetOwnerView( "JURA100_VIEW","FORMFIELD" )
oView:SetDescription( STR0007 ) // "Andamentos"
oView:EnableControlBar( .T. )

//oView:AddUserButton( STR0015, "TROCO_OCEAN", {| oView | Jura158() } )  comentado enquanto a rotina não está pronta
If JA162AcRst('03')
	oView:AddUserButton( STR0016, "CLIPS", {| oView | JURANEXDOC("NT4","NT4MASTER","NT4_CAJURI","NT4_COD") } )
EndIf
oView:setUseCursor(.F.)

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Andamentos

@author Juliana Iwayama Velho
@since 27/05/09
@version 1.0

@obs NT4MASTER - Dados do Andamentos

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, "NT4" )

oStruct:RemoveField( "NT4_DTDESC" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA100", /*Pre-Validacao*/, {|oX| JURA100TOK(oX)}/*Pos-Validacao*/, {|oX| JURA100COM(oX)}/*Commit*/,/*Cancel*/)
oModel:AddFields( "NT4MASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )

oModel:SetDescription( STR0008 ) // "Modelo de Dados de Andamentos"
oModel:GetModel( "NT4MASTER" ):SetDescription( STR0009 ) // "Dados de Andamentos"

oModel:SetVldActivate ( { |oX| JURA100VAL( oX ) } )

JurSetRules( oModel, "NT4MASTER",, "NT4" )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA100Fase
Retorna a fase processual de maior prioridade dos andamentos
Uso no cadastro de Andamentos.

@param 	cAssJur  	Código do Assunto Jurídico
@Return cDescItem	Descrição da fase
@sample

@author Juliana Iwayama Velho
@since 03/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA100Fase()
Local cQueryNumP := ""
Local cQueryDescP:= ""
Local cDescItem  := ""
Local cNumItem   := ""
Local aArea      := GetArea()
Local aAreaNT4   := NT4->( GetArea() )
Local cNumPrior  := GetNextAlias()
Local cDesPrior  := GetNextAlias()
Local oModel     := FWModelActive()
Local cAssJur    := oModel:GetValue('NT4MASTER','NT4_CAJURI')

cQueryNumP += "SELECT MAX(NQG_PRIORI) NQG_PRIORI"
cQueryNumP += " FROM "+RetSqlName("NQG")+" NQG,"+RetSqlName("NT4")+" NT4"
cQueryNumP += " WHERE NQG_FILIAL = '"+xFilial("NQG")+"'"
cQueryNumP += " AND NT4_FILIAL = '"+xFilial("NT4")+"'"
cQueryNumP += " AND NT4_CAJURI = '"+cAssJur+"'"
cQueryNumP += " AND NT4_CFASE = NQG_COD"
cQueryNumP += " AND NT4.D_E_L_E_T_ = ' '"
cQueryNumP += " AND NQG.D_E_L_E_T_ = ' '"

cQueryNumP := ChangeQuery(cQueryNumP)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQueryNumP),cNumPrior,.T.,.T.)

if !Eof()
	cNumItem := (cNumPrior)->NQG_PRIORI
endif

If !Empty(cNumItem)
	cQueryDescP += "SELECT NQG_DESC"
	cQueryDescP += " FROM "+RetSqlName("NQG")+" NQG"
	cQueryDescP += " WHERE NQG_FILIAL = '"+xFilial("NQG")+"'"
	cQueryDescP += " AND NQG.D_E_L_E_T_ = ' '"
	cQueryDescP += " AND NQG_COD = (SELECT MAX(NQG_COD) NQG_COD"
	cQueryDescP += " 				FROM "+RetSqlName("NQG")+" NQG"
	cQueryDescP += " WHERE NQG_FILIAL = '"+xFilial("NQG")+"'"
	cQueryDescP += " AND NQG.D_E_L_E_T_ = ' '"
	cQueryDescP += " AND NQG_PRIORI = '"+cNumItem+"')"

	cQueryDescP := ChangeQuery(cQueryDescP)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQueryDescP),cDesPrior,.T.,.T.)

	if !Eof()
		cDescItem := (cDesPrior)->NQG_DESC
	endif

	(cDesPrior)->(dbCloseArea())
EndIf

(cNumPrior)->(dbCloseArea())
RestArea(aArea)
RestArea(aAreaNT4)

Return cDescItem

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA100GFw
Verifica se o ato processual está configurado para sugestão de follow-up
Uso no cadastro de Andamentos.

@param 	oModel  	Model a ser verificado
@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 03/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA100GFw(oModel)
Local lRet     := .T.
Local aArea    := GetArea()
Local aAreaNRO := NRO->( GetArea() )
Local aAreaNRT := NRT->( GetArea() )
Local cAto     := oModel:GetValue("NT4MASTER","NT4_CATO")
Local lVincFwp := SuperGetMV('MV_JVINCAF',, '2') == '1'
Local oModelNT4:= oModel
Local cCodAnd  := oModelNT4:GetValue('NT4MASTER','NT4_COD')

NRO->( dbSetOrder( 1 ) )
If NRO->( dbSeek( xFilial( 'NRO' ) + cAto ) )
	If !Empty(NRO->NRO_CFWPAD)
		NRT->( dbSetOrder( 1 ) )
		If NRT->( dbSeek( xFilial( 'NRT' ) + NRO->NRO_CFWPAD ) )
			lRet := JA106TIPOP( NRT->NRT_CTIPOF )
			If lRet
				If !IsInCallStack( 'JURA020' ) .And. NRT->NRT_TIPOGF == '2'
					If ApMsgYesNo(STR0010)
						FWExecView(STR0003,'JURA106',3,,{||lRet := .T., lRet})
					EndIf
					//Vínculo de andamento e follow-up
					If lRet .And. lVincFwp
						JA106SetCf('')
					EndIf
				ElseIf NRT->NRT_TIPOGF == '1'
					//JA100GFWAT(FwFldGet( 'NT4_CAJURI' ), FwFldGet( 'NT4_DTANDA' ), NRT->NRT_CTIPOF )
					JA100GFWAT(oModelNT4:GetValue('NT4MASTER','NT4_CAJURI'), oModelNT4:GetValue('NT4MASTER','NT4_DTANDA'), NRT->NRT_CTIPOF )
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

RestArea( aAreaNRT )
RestArea( aAreaNRO )
RestArea( aArea )
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA100GFWAT
Rotina para inclusão de follow-ups automático pelo andamento

@param 	cAssJur  	Código do assunto jurídico
@param 	dDtFw  		Data do andamento
@param 	cTipoFw  	Tipo de follow-up a partir do ato processual

@author Juliana Iwayama Velho
@since 26/03/10
@version 1.0

/*/
//-------------------------------------------------------------------
Function JA100GFWAT(cAssJur, dDtFw , cTipoFw)
Local aArea      := GetArea()
J106GFWAUT(cAssJur, '', dDtFw, cTipoFw)
RestArea( aArea )
Return nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA100CAN
Verifica se o processo está cancelado e o parametro de configuração. Se sim, só é possível
visualizar o andamento

@param 	cAssJur  	Código do assunto jurídico
@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 03/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA100CAN(cAssJur)
Local lRet       := .T.
Local cCancelado := ''
If !Empty(cAssJur)
	cCancelado := Posicione('NSZ', 1 , xFilial('NSZ') + cAssJur, 'NSZ_CANCEL')

	If (GetMV('MV_JANDCAN',, '2') == '1') .And. (cCancelado == '1')
		JurMsgErro(STR0011)
		lRet := .F.
	EndIf
EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA100VAL
Verifica situação do processo e se o mesmo está cancelado, para permitir ou não operações
de andamento

@param 	oModel  	Model a ser verificado
@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 03/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA100VAL(oModel)
Local lRet    := .T.
Local cAssJur := ''
Local nOpc    := oModel:GetOperation()

If IsInCallStack('JURA106COM') .And. (nOpc > 2 .Or. nOpc > 3)
	cAssJur := NTA->NTA_CAJURI
ElseIf (  IsInCallStack( 'JURA095' ) .Or. IsInCallStack( 'JURA162' )  .And. nOpc > 2 ) .Or. ;
   ( !IsInCallStack( 'JURA095' ) .And. !IsInCallStack( 'JURA162' ) .And. nOpc > 3 )
	cAssJur := If(Empty(NT4->NT4_CAJURI),M->NT4_CAJURI,NT4->NT4_CAJURI)
EndIf

If !Empty(cAssJur)
	lRet := JURA100CAN(cAssJur)
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA100DTD
Verifica se a data do andamento é menor que a data de distribuição do processo
ou maior que a data atual, conforme configuração de parametro
Uso no cadastro de Andamentos.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 03/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA100DTD(oModel)
Local lRet      := .T.
Local dDistrib
//Local oModel    := FWModelActive()
Local cAssJur   := oModel:GetValue("NT4MASTER","NT4_CAJURI")
Local dAndam    := oModel:GetValue("NT4MASTER","NT4_DTANDA")

dDistrib := Posicione('NUQ', 2 , xFilial('NUQ') + cAssJur, 'NUQ_DTDIST')

if GetMV('MV_JTRVADT',, '2') == '1'
	If !Empty(dDistrib) .And. ((dAndam < dDistrib).Or.(dAndam > Date()))
		//"A data do andamento não pode ser superior à data atual (data base) e inferior à data de distribuição da instância atual."
		JurMsgErro(STR0012) 
		lRet := .F.
	EndIf
endif

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JURA100TOK
Valida as informações de andamento
Uso no cadastro de Andamentos.

@param 	oModel  	Model a ser verificado
@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 05/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA100TOK(oModel)
Local lRet        := .T.
Local aArea       := GetArea()
Local aAreaNT4    := NT4->( GetArea() )
Local aAreaNRO    := NRO->( GetArea() )
Local aAreaNSZ    := NSZ->( GetArea() )
Local nOpc        := oModel:GetOperation()
Local cAndPrinc   := ''
Local cFwpPrinc   := ''
Local cTipoAto    := ''
Local cStsAto     := ''
Local cMensJust   := ''
Local nAtualiza   := 0 //1=Alterou o processo e esta tentando salvar / 2=esta fechando a tela apos ter gravado dos dados.
Local nRet        := 1
Local lAtualizar  := .F. //Se o assunto faz parte do processo de Sentença ou de Liminar.
Local lJustificar := .F. //Justificar o porque da não atualização dos valores de Sentença ou Liminar
Local aShow       := {{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,STR0040},{.T.,STR0041},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil}} //"Confirmar" - "Fechar"
Local aSaveLines  := FWSaveRows()
Local oModelOLD   := FwModelActive(,.T.)
Local lSentenca   := (SuperGetMV("MV_JTVRSEN",,"1") == "1"/*Sim*/)

Private cTipoAsJ	:= ""

If nOpc == 3 .Or. nOpc == 4

	If nOpc == 3
		If ( !IsInCallStack( 'JURA095' ) .And. !IsInCallStack( 'JURA162' ) )
			lRet := JURA100CAN(oModel:GetValue("NT4MASTER","NT4_CAJURI"))
		EndIf

		If lRet .And. SuperGetMV('MV_JVINCAF',, '2') == '1' //.And. IsInCallStack( 'JURA106COM')
			JA100SetCa( oModel:GetValue("NT4MASTER","NT4_COD") )
		EndIf
	EndIf

	If lRet
		lRet := JURA100DTD(oModel)
	EndIf

	If lRet
		If nOpc == 4
			oModel:SetValue("NT4MASTER",'NT4_DTALTE' ,DATE())
			oModel:LoadValue("NT4MASTER",'NT4_USUALT',PadR( USRRETNAME(__CUSERID), TamSX3('NT4_USUALT')[1] ) )
		EndIf
	EndIf

	//Validacoes da Sentenca e Liminar
	If lRet .And. !( Empty(oModel:GetValue("NT4MASTER","NT4_CAJURI")) ) 
		cTipoAto  := JurGetDados("NRO",1,xFilial("NRO")+oModel:GetValue("NT4MASTER","NT4_CATO"),"NRO_TIPO")     //Obtem o tipo de Ato Processual
		cStsAto   := JurGetDados("NRO",1,xFilial("NRO")+oModel:GetValue("NT4MASTER","NT4_CATO"),"NRO_CSTATL")   //Obtem o Status da Liminar
		cTipoAsJ  := J162PaiAJur(JurGetDados("NSZ",1,xFilial("NSZ")+oModel:GetValue("NT4MASTER","NT4_CAJURI"),"NSZ_TIPOAS")) //Obtem o tipo de assunto juridico

		If (cTipoAto == '1') .And. lSentenca //Decisao = Andamento tipo sentenca.

			If (cTipoAsJ $ '001|002|003|004') //Contencioso / Criminal / Administrativo / CADE.

				lAtualizar := .T.  //Este Assunto poderá atualizar os valores do processo

				If Empty(oModel:GetValue("NT4MASTER","NT4_CINSTA")) .And. !IsInCallStack('JURA020')
					JurMsgErro(STR0027) //"Campo Código Instância deve ser preenchido quando o andamento for uma sentença!"
					lRet := .F.
				EndIf

			EndIf

			If (cTipoAsJ == '006') //Contrato.

				lAtualizar := .F.  //Este Assunto não atualiza os valores do processo

				If  lRet .And. Empty(oModel:GetValue("NT4MASTER","NT4_CADITI"))
					JurMsgErro(STR0028) //"Campo Código Aditivo deve ser preenchido quando o andamento for uma sentença!"
					lRet := .F.
				EndIf

			EndIf

			If  (cTipoAsJ == '008') //Societario.

				lAtualizar := .F.  //Este Assunto não atualiza os valores do processo

				If  lRet .And. Empty(oModel:GetValue("NT4MASTER","NT4_CUNIDA")) .And. Empty(oModel:GetValue("NT4MASTER","NT4_CCONCE"))
					JurMsgErro(STR0029) //"Um dos campos deve ser preenchido quando o andamento for uma sentença: Código Unidade ou Código Concessão!"
					lRet := .F.
				EndIf

				If  lRet .And. !( Empty(oModel:GetValue("NT4MASTER","NT4_CUNIDA")) ) .And. !( Empty(oModel:GetValue("NT4MASTER","NT4_CCONCE")) )
					JurMsgErro(STR0030) //"Não permitido o preenchimento de ambos os campos juntos: Código Unidade e Código Concessão, quando o andamento for uma sentença!"
					lRet := .F.
				EndIf

			EndIf

			If lRet .And. lAtualizar .And. lSentenca  //Se ira questionar o usuario para atualizacao de valores

				If (oModel:GetValue("NT4MASTER","NT4_IMPXML") == "1") .Or.; //Caso tenha sido importado ou
				    oModel:GetModel("NT4MASTER"):IsFieldUpdated("NT4_CATO") .Or.; //Caso o campo Codigo do Ato tenha sido alterado ou os demais campos referente ao tipo de assunto.
				   ((cTipoAsJ $ "001|002|003|004") .And. oModel:GetModel("NT4MASTER"):IsFieldUpdated("NT4_CINSTA")) .Or.; //Contencioso / Criminal / Administrativo / CADE.
				   ((cTipoAsJ == "006") .And. oModel:GetModel("NT4MASTER"):IsFieldUpdated("NT4_CADITI")) .Or.; //Contrato.
				   ((cTipoAsJ == "008") .And. (oModel:GetModel("NT4MASTER"):IsFieldUpdated("NT4_CUNIDA") .Or. oModel:GetModel("NT4MASTER"):IsFieldUpdated("NT4_CCONCE"))) //Societario.

					nAtualiza := 0

					If ApMsgYesNo(STR0031)  //"Deseja atualizar os valores da sentença?"

						If (SuperGetMV("MV_JTLATVR",,"1") == "1"/*Valores do Processo*/)  //Se ira apresentar tela de valores do processo ou em discussao.
							INCLUI := .F.
							ALTERA := .T.

							If !( Empty(oModel095) )
								FwModelActive(oModel095) //Ao entrar no JURA095 ira, ao iniciar, obter o oModel anterior ativo antes de iniciar um novo.
							EndIf    

							//Tela Valores do Processo - Validacao "1" qdo o usuario confirma a gravacao / Validacao "2" qdo o usuario clica no botao fechar.
							MsgRun(STR0032,STR0033,{|| nRet := FWExecView(STR0004,"JURA095", 4,,{|| .T. },{|oV| JURA100RET(oV,"1",@nAtualiza,) },,aShow,{|oV| JURA100RET(oV,"2",@nAtualiza,) },,, )}) //"Carregando..." , "Pesquisa de Processos" , "Alterar"

						Else

							//Tela Valores em discussao
							JCall094(oModel:GetValue("NT4MASTER","NT4_CAJURI"), oModel, @nAtualiza, .F., cFilAnt)//Chamada do JURA094.
						EndIf

						If  !( Empty(oModelOld) )
							FwModelActive(oModelOld) //Voltar ao modelo do JURA100
						EndIf

					EndIf

					lJustificar := (nAtualiza < 2)  //Caso nao tenha atualizado os valores deve justificar.

					If lJustificar
						Aviso(STR0004, STR0035, {"Ok"}) //"Alterar"##"Valores da sentença não atualizados, favor preencher as informações de justificativa!"
						Set020lMsg(!lJustificar)
						cMensJust := STR0034 //"Valores da sentença devem ser atualizados ou preencher as informações de justificativa!"
					EndIf

				EndIf
			EndIf

		ElseIf (cTipoAto == '2') //Liminar = Andamento tipo liminar.

			If (cTipoAsJ == '001') //Contencioso.
				lAtualizar := .T.  //Este Assunto poderá atualizar os valores do processo.
			EndIf

			If lRet .And. lAtualizar .And. (SuperGetMV("MV_JATLIMI",,"1") == "1"/*Sim*/)  //Se ira questionar o usuario para atualizacao de valores

				If (oModel:GetValue("NT4MASTER","NT4_IMPXML") == "1") .Or.; //Caso tenha sido importado ou
					  oModel:GetModel("NT4MASTER"):IsFieldUpdated("NT4_CATO")  //Caso o campo Codigo do Ato tenha sido alterado ou os demais campos referente ao tipo de assunto.

					If ApMsgYesNo(STR0036) //"Deseja atualizar os campos da liminar?" 
						INCLUI := .F.
						ALTERA := .T.

						If !( Empty(oModel095) )
							FwModelActive(oModel095) //Ao entrar no JURA095 ira, ao iniciar, obter o oModel anterior ativo antes de iniciar um novo.
						EndIf

						If  lIniJ95 .And. (cStsAto $ "123")
							//Inicializa as variaveis staticas da liminar para passagem dos valores para os campos de liminar.
							J95IniVar1(.T./*lLiminar*/, cStsAto, oModel:GetValue("NT4MASTER","NT4_DESC"))
						EndIf        

						//Tela Valores do Processo - Validacao "1" quando o usuario confirma a gravacao / Validacao "2" quando o usuario clica no botao fechar.
						MsgRun(STR0032,STR0033,{|| nRet := FWExecView(STR0004,"JURA095", 4,,{|| .T. },{|oV| JURA100RET(oV,"1",@nAtualiza,.T.) },,aShow,{|oV| JURA100RET(oV,"2",@nAtualiza,.T.) },,, )}) //"Carregando..." , "Pesquisa de Processos" , "Alterar"

						If !( Empty(oModelOld) )
							FwModelActive(oModelOld) //Voltar ao modelo do JURA100
						EndIf

					EndIf

					lJustificar := (nAtualiza < 2)  //Caso nao tenha atualizado os valores deve justificar.

					If lJustificar
						Aviso(STR0004, STR0037, {"Ok"}) //"Alterar"##"Campos da liminar não atualizados, favor preencher as informações de justificativa!"
						cMensJust := STR0038 //"Campos da liminar devem ser atualizados ou preencher as informações de justificativa!" 
					EndIf

				EndIf

			EndIf

		EndIf

		If  lRet .And. lJustificar
			//Justificativa
			//0 Se o usuário finalizar a operação com o botão confirmar;
			//1 Se o usuário finalizar a operação com o botão cancelar;
			lRet := (FWExecView(STR0003,'JURA166',3,,{||.T.} ) == 0)

			If !( Empty(oModelOld) )
				FwModelActive(oModelOld) //Voltar ao modelo do JURA100
			EndIf

			If !( lRet )
				JurMsgErro(cMensJust)
			EndIf

		EndIf 
	
	EndIf
	

EndIf

If nOpc > 2 .And. lRet

	lRet := JURSITPROC(oModel:GetValue("NT4MASTER","NT4_CAJURI"), 'MV_JTVENAN')

	If lRet .And. nOpc == 5

		lRet := JurExcAnex ('NT4',oModel:GetValue("NT4MASTER","NT4_COD"))

		If lRet .And. SuperGetMV('MV_JVINCAF',, '2') == '1'
	    	cAndPrinc := NT4->NT4_COD
	    	cFwpPrinc := NT4->NT4_CFWLP
	    	JA100SetCa(cAndPrinc)
			lRet := JA100VincF(1,cAndPrinc,cFwpPrinc)
	        If lRet
		        lRet:= JA100VincF(2,cAndPrinc,cFwpPrinc)
	        EndIf
	        JA100SetCa('')
		EndIf

	EndIf

EndIf
If !(Empty(oModel:GetValue("NT4MASTER","NT4_CUNIDA"))).AND.;
		!(Empty(oModel:GetValue("NT4MASTER","NT4_CCONCE")))
		lRet := .F.
		JurMsgErro(STR0042)
	EndIf
If lRet .And. oModel:lModify .And. nOpc != 3
	MsgAlert(STR0022,STR0004) //"Alteração realizada com sucesso."##"Alterar"
Endif

if lRet .And. SuperGetMV('MV_JINTJUR',, '2') == '1'
	JurIntJuri(oModel:GetValue("NT4MASTER","NT4_COD"),oModel:GetValue("NT4MASTER","NT4_CAJURI"), "2", Str(nOpc))
Endif

FWRestRows( aSaveLines )

RestArea(aAreaNSZ)
RestArea(aAreaNRO)
RestArea(aAreaNT4)
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA100RET
Processa o retorno da execview do JURA095 verificando se ocorreu alguma alteração no dados.
@param 	oView  	View a ser verificado
@author Antonio Carlos Ferreira
@since 24/02/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA100RET(oView, cAcao, nAtualiza, lLiminar)
Local oModelATU   := FWModelActive()
Local lAtualizou  := oModelATU:lModify //Indica se o modelo foi atualizado

Default lLiminar := .F.

If nAtualiza == 2
	//Se nAtualiza == 2 indica que já passou por essa função e entrou nas condições
	//necessárias, porém o modelo da JURA095 não validou e ao confirmar novamente 
	//ou fechar a JURA095 ele irá passar aqui novamente e precisa ter o valor = 0
	//para indicar valor = 2 somente se entrar nas condições dessa função 
 nAtualiza := 0
EndIf

If lLiminar 

	If oModelATU:GetModel("NSZMASTER"):HasField("NSZ_CSITUL") .And. ;
	   oModelATU:GetModel("NSZMASTER"):HasField("NSZ_DTINLI") .And. ;
	   oModelATU:GetModel("NSZMASTER"):HasField("NSZ_DTFILI") .And. ;
	   oModelATU:GetModel("NSZMASTER"):HasField("NSZ_OBSLIR")

		If oModelATU:IsFieldUpdated("NSZMASTER","NSZ_CSITUL") .Or. ; 
		   oModelATU:IsFieldUpdated("NSZMASTER","NSZ_DTINLI") .Or. ;
		   oModelATU:IsFieldUpdated("NSZMASTER","NSZ_DTFILI") .Or. ;
		   oModelATU:IsFieldUpdated("NSZMASTER","NSZ_OBSLIR")
			lAtualizou := .T.
		Else
			If cAcao == "1"
				lAtualizou := .F. //Não atualizou os campos necessários
			ElseIf cAcao == "2"
				lAtualizou := .T. //Já foram editados automáticamente os campos de Status e Obs Vigor
			EndIf
		EndIf
	
	EndIf

Else//Caso não seja liminar, será decisão
	If oModelATU:GetModel("NSZMASTER"):HasField("NSZ_DTCAUS") .And. ;
	   oModelATU:GetModel("NSZMASTER"):HasField("NSZ_CMOCAU") .And. ;
	   oModelATU:GetModel("NSZMASTER"):HasField("NSZ_VLCAUS")

		If oModelATU:IsFieldUpdated("NSZMASTER","NSZ_DTCAUS") .Or. ; 
		   oModelATU:IsFieldUpdated("NSZMASTER","NSZ_CMOCAU") .Or. ;
		   oModelATU:IsFieldUpdated("NSZMASTER","NSZ_VLCAUS")
			lAtualizou := .T.
		Else
			If cAcao == "1"
				lAtualizou := .F. //Não atualizou os campos necessários
			ElseIf cAcao == "2"
				lAtualizou := .T.
			EndIf
		EndIf
	EndIf
EndIf

If ((cAcao == "1"/*Confirma*/) .And. lAtualizou)
	nAtualiza := 2  //Alterou e esta tentando salvar.
ElseIf (cAcao == "2"/*Fechar*/) .And. !(lAtualizou)
	nAtualiza := 2  //Esta fechando a tela apos a gravacao.
EndIf         

If (nAtualiza == 2) .And. (oModel095 != nil)
	//Copia do Atual para o Anterior passando as alteracoes do usuario em tela.
	J95COPYMOD(@oModelATU, @oModel095, "NSZMASTER", aModel095)
	lIniJ95 := .F. //Caso volte ao processo não precisa inicializar os campos de Liminar.
EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA100COM
Salvar as informações de andamento e verifica a sugestão de follow-up
@param 	oModel  	Model a ser verificado
@author Juliana Iwayama Velho
@since 31/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA100COM(oModel)
Local nOpc     := oModel:GetOperation()
Local aArea    := GetArea()

	FWFormCommit(oModel)

	If nOpc == 3
		JURA100GFw(oModel)
	EndIf

	//Gravar os campos de Decisao na instancia vinculada
	If J100PCpoDe()
		If !( Empty(oModel:GetValue("NT4MASTER","NT4_CATO")) ) .And. !( Empty(oModel:GetValue("NT4MASTER","NT4_CINSTA")) )
			If (JurGetDados("NRO",1,xFilial("NRO")+oModel:GetValue("NT4MASTER","NT4_CATO"),"NRO_TIPO") == '1') //tipo de Ato Processual = Decisao = Andamento tipo sentenca.
				If !( Empty(Posicione("NUQ",5,xFilial("NUQ")+oModel:GetValue("NT4MASTER","NT4_CAJURI")+oModel:GetValue("NT4MASTER","NT4_CINSTA"),"NUQ_COD")) )
					If  NUQ->( DbRLock(Recno()) )
						NUQ->NUQ_CCLASS := NRO->NRO_CCLASS
						NUQ->NUQ_CDECIS := NRO->NRO_CDECIS
						NUQ->NUQ_DTDECI := oModel:GetValue("NT4MASTER","NT4_DTANDA")
						NUQ->( MsUnLock() )
					EndIf

					//Se o modelo não foi alterado, atualiza as informações da tela.
					If !Empty(oModel095)
						If !oModel095:lModify
							oModel095:DeActivate()
							oModel095:Activate()
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf
	//Ordenação do grid de andamentos de forma decrescente
	NT4->(dbSetOrder(6))

RestArea( aArea )

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA100MP
Verifica se o ato processual é utilizado pelo Ministério Público
Uso no cadastro de Andamentos.

@param 	cAto  	Código do ato processual
@Return lRet	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 14/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA100MP(cAto)
Local lRet      := .F.
Local aArea     := GetArea()
Local aAreaNRO  := NRO->( GetArea() )

If !Empty(cAto)

	NRO->( dbSetOrder( 1 ) )
	If NRO->( dbSeek( xFilial( 'NRO' ) + cAto ) )
		lRet := (NRO->NRO_MINPUB == '1')
	EndIf

EndIf

RestArea(aArea)
RestArea(aAreaNRO)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA100JZ
Verifica se o ato processual é utilizado pelo Ministério Público e
do tipo Decisão ou Liminar, para habilitar campos de juiz
Uso no cadastro de Andamentos.

@param 	oModel  	Model a ser verificado
@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 14/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA100JZ()
Local lRet      := .F.
Local oModel    := FWModelActive()
Local cAto      := oModel:GetValue("NT4MASTER","NT4_CATO")
Local aArea     := GetArea()
Local cTipo     := ''

If !Empty(oModel:GetValue("NT4MASTER","NT4_CAJURI"))

	If (JURA100MP(cAto))

		cTipo := Posicione('NRO', 1 , xFilial('NRO') + cAto, 'NRO_TIPO')
		lRet := cTipo == '1' .Or. cTipo == '2'

	EndIf

EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA100WHJZ
Verifica se o campo de juiz deve ser habilitado conforme informações da
instância atual

@param 	cCampo  	Nome do campo
@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 13/08/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA100WHJZ(cCampo)
Local lRet      := .F.
Local cInstan   := ''
Local cQuery    := ''
Local cAlias    := GetNextAlias()
Local aArea     := GetArea()

cQuery := "SELECT NUQ_INSTAN INSTANCIA"
cQuery += " FROM "+RetSqlName("NUQ")+" NUQ "
cQuery += " WHERE NUQ_FILIAL = '"+xFilial("NUQ")+"'"
cQuery += "   AND NUQ_INSATU = '1'"
cQuery += "   AND NUQ_CAJURI = '"+FwFldGet("NT4_CAJURI")+"'"
cQuery += "   AND NUQ.D_E_L_E_T_ = ' '"

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

If !(cAlias)->( EOF() )
	cInstan := (cAlias)->INSTANCIA
EndIf

(cAlias)->( dbcloseArea() )

If !Empty(cInstan)

	Do Case
		Case "NT4_CJZREL" $ cCampo
			lRet := cInstan == '1'
		Case "NT4_CJZREV" $ cCampo
			lRet := cInstan == '2'
		Case "NT4_CJZVOG" $ cCampo
			lRet := cInstan == '3'
	End Case

EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA100SGDES
Função para sugerir o preenchimento do campo de descrição do andamento
quando a inclusão do mesmo é a partir da inclusão de um follow-up
Uso no cadastro de Andamentos.

@Return cRet	   	Descrição do andamento

@author Juliana Iwayama Velho
@since 20/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA100SGDES()
Local cRet := ''

If IsInCallStack('JURA106COM')

	aVar := JA106GETXV()

	If aVar <> NIL
		If !Empty( aVar[4] ) .And. ( aVar[4] <> '  :  ' .Or. aVar[4] <> '00:00' )

			If !Empty ( AllTrim (aVar[1] ) )
				//sugestão de descricao do andamento a partir do tipo de follow-up / data - hora
				cRet := AllTrim( aVar[1] ) + ' ' +  DTOC( aVar[3] ) + ' - ' + aVar[4]
			Else
				//descricao do follow-up / data - hora
				cRet := AllTrim( aVar[5] ) + ' ' +  DTOC( aVar[3] ) + ' - ' + aVar[4]
			EndIf

		Else

			If !Empty ( AllTrim( aVar[1] ) )
				//sugestão de descricao do andamento a partir do tipo de follow-up / data
				cRet := AllTrim( aVar[1] ) + ' ' +  DTOC( aVar[3] )
			Else
				//descricao do follow-up / data
				cRet := AllTrim( aVar[5] ) + ' ' +  DTOC( aVar[3] )
			EndIf

		EndIf
	EndIf

EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA100SGATO
Função para sugerir o preenchimento do campo de ato processual
quando a inclusão do andamento é a partir da inclusão de um follow-up
Uso no cadastro de Andamentos.

@Return cRet	   	Código do ato processual

@author Juliana Iwayama Velho
@since 20/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA100SGATO()
Local cRet:= ''

If IsInCallStack('JURA106COM')

	aVar := JA106GETXV()

	If aVar <> NIL
		cRet := aVar[2]
	EndIf

EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA100CAJUR
Verifica o preenchimento do campo de código de assunto jurídico
Uso no cadastro de Andamentos.

@Return cRet	 	Código do assunto jurídico

@author Juliana Iwayama Velho
@since 20/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA100CAJUR()
Local cRet := ''
Local aVar := {}

If IsInCallStack('JURA106COM')
	aVar := JA106GETXV()
	If aVar <> NIL
		cRet:= aVar[6]
	EndIf
ElseIf IsInCallStack('JURA162') .And. !Empty(M->NSZ_COD)
	cRet := M->NSZ_COD
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J100HABCAJ
Verifica se a tela de andamento não está sendo chamada a partir de Assunto Jurídico
nem Follow-up e se a operação é de inclusão, para habilitar o campo de
Código de Assunto Jurídico para preenchimento pelo usuário

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 20/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function J100HABCAJ()
Local lRet  := .T.

If IsInCallStack( 'JURA106COM' ) .And. !Empty(M->NT4_CAJURI) .And. INCLUI
	lRet := .F.
ElseiF IsInCallStack('JURA162') .And. !Empty(M->NSZ_COD)
	lRet := .F.
EndIf

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JA100QYNQH
Monta a query de juizes para trazer conforme a instância atual do
processo

@param  cAssJur	 	Código do assunto jurídico
@Return cQuery	 	Query montada

@author Juliana Iwayama Velho
@since 27/04/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA100QYNQH(cAssJur)
Local cQuery   := ""

If !Empty(cAssJur)

	cQuery += "SELECT DISTINCT NQH_COD, NQH_NOME, NQH.R_E_C_N_O_ NQHRECNO "
	cQuery += " FROM "+RetSqlName("NQH")+" NQH, "+RetSqlName("NTD")+" NTD, "+RetSqlName("NUQ")+" NUQ "
	cQuery += " WHERE NUQ.D_E_L_E_T_ = ' '"
	cQuery += "   AND NQH.D_E_L_E_T_ = ' '"
	cQuery += "   AND NTD.D_E_L_E_T_ = ' '"
	cQuery += "   AND NUQ_FILIAL = '"+xFilial("NUQ")+"'"
	cQuery += "   AND NQH_FILIAL = '"+xFilial("NQH")+"'"
	cQuery += "   AND NTD_FILIAL = '"+xFilial("NTD")+"'"
	cQuery += "   AND NUQ_INSATU = '1'"
	cQuery += "   AND NUQ_CAJURI = '"+cAssJur+"'"
	cQuery += "   AND NQH_COD    = NTD_CODJUI"
	cQuery += "   AND NQH_TIPO   = NUQ_INSTAN"
	cQuery += "   AND NTD_CCOMAR = NUQ_CCOMAR"
	cQuery += "   AND NTD_CFORO  = NUQ_CLOC2N"
	cQuery += "   AND NTD_CVARA  = NUQ_CLOC3N"

Else

	cQuery += "SELECT DISTINCT NQH_COD, NQH_NOME, NQH.R_E_C_N_O_ NQHRECNO "
	cQuery += " FROM "+RetSqlName("NQH")+" NQH "
	cQuery += " WHERE NQH.D_E_L_E_T_ = ' '"
	cQuery += "   AND NQH_FILIAL = '"+xFilial("NQH")+"'"

EndIf

Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} JA100F3NQH
Customiza a consulta padrão de juiz conforme a instância atual

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 27/04/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA100F3NQH(lInclui)
Local lRet   := .F.
Local aArea  := GetArea()
Local cQuery := ''
Local oModel
Local aPesq  := {"NQH_COD","NQH_NOME"}

Default lInclui := .T.

	If isPesquisa()
		cQuery := JA100QYNQH('')
	Else
		If JURA100JZ()
			oModel := FWModelActive()
			cQuery := JA100QYNQH(oModel:GetValue('NT4MASTER','NT4_CAJURI'))
		EndIf
	EndIf

	If Len(ALLTRIM(cQuery)) > 0
		cQuery := ChangeQuery(cQuery, .F.)
		uRetorno := ''
		RestArea( aArea )

		If JurF3Qry( cQuery, 'JA100F3NQH', 'NQHRECNO', @uRetorno,,aPesq,,lInclui,,,'NQH')
			NQH->( dbGoto( uRetorno ) )
			lRet := .T.
		EndIf
	Else
	 	lRet   := .F.
	EndIF

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA100VLNQH
Verifica se o valor do campo de juiz é válido

@Return cCampo	    Campo de juiz a ser validado
@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 27/04/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA100VLNQH(cCampo)
Local lRet     := .F.
Local aArea    := GetArea()
Local oModel   := FWModelActive()
Local cQuery   := JA100QYNQH(oModel:GetValue('NT4MASTER','NT4_CAJURI'))
Local cAlias   := GetNextAlias()

If JURA100JZ()

	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

	(cAlias)->( dbSelectArea( cAlias ) )
	(cAlias)->( dbGoTop() )

	While !(cAlias)->( EOF() )
		If (cAlias)->NQH_COD == oModel:GetValue('NT4MASTER',cCampo)
			lRet := .T.
			Exit
		EndIf
		(cAlias)->( dbSkip() )
	End

	If !lRet
		JurMsgErro(STR0013)
	EndIf

	(cAlias)->( dbcloseArea() )

EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} RelatAnd()
Modelo de dados de Andamentos

@author Clóvis Eduardo Teixeira
@since 24/06/10
@version 1.0

/*/
//-------------------------------------------------------------------
Function RelatAnd( cCodJur , cFilAnt )
Local cRelat    := "JUR100"
Local cOptions  := "1;0;1;Relatório de Andamento"
Local cNumPag   := 'S'
Local cFasePro  := ''
Local cDtAnda   := ''
Local cAtoPro   := ''
Local cAndam    := ''
Local aTables   := {'NT4','NQG','NRO'}
Local cParams
Local lTipRela := (SuperGetMV('MV_JTIPREL',, '1') == '2') // Permite habilitar qual tipo de relatório será usado 1 = FWMSPrinter ou 2 = Crystal Padrão 

// SuperGetMV("MV_JHBPESA",, 1) == '2' 
// “Habilita a tela de pesquisa de andamentos"
// Solicitacao do relatorio diretamente pela JURA100
Default cCodJur := NT4->NT4_CAJURI
Default cFilAnt := NT4->NT4_FILIAL

cParams := cNumPag
cParams += ';'  + cCodJur
cParams += ';'  + cFasePro
cParams += ';'  + cDtAnda
cParams += ';'  + cAtoPro
cParams += ';'  + cAndam
cParams += ';"' + cFilAnt + '";' 

//<- Chamada do Crystal ->
/*
	options = Opções para não se mostrar a tela de configuração de impressão , no formato x;y;z;w ,onde:
		x = Impressão em Vídeo(1) ou Impressora(2)
		y = Atualiza Dados(0) ou não(1)
		z = Número de Cópias
		w = Título do Report
	'MV_JCRYSER' --> Parametro para verificar se o relatorio será gerado no server ou local
	aTables	   --> Array com tabelas para ignorar os registros deletados
*/

If lTipRela // Habilita o tipo do relatório em Crystal
	JCallCrys(cRelat,cParams,cOptions,.T.,.F.,,aTables)//Chamada da função de impressão do relatório
Else 			// Habilita o tipo do relatório em FWMSPrinter 
	If Existblock( 'JURR100' )
		U_JURR100(cCodJur) //Chamada da função que define as regras do relatório e faz a impressão usando a ferramenta TMSPrinter
	Else	
		JURR100(cCodJur, cFilAnt) //Chamada da função que define as regras do relatório e faz a impressão usando a ferramenta TMSPrinter
	EndIf
Endif

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JA100SetCa
Guarda o valor do código do andamento inserido pela sugestão de follow-up
Uso Follow-up.

@Param xConteudo	 	Código do andamento

@author Juliana Iwayama Velho
@since 05/08/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA100SetCa( xConteudo )
	xVarCodAnd := xConteudo
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JA100GetCa
Retorna o valor guardado na variável
Uso Geral.

@Return xVarCodAnd	 	Código do andamento

@author Juliana Iwayama Velho
@since 05/08/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA100GetCa()
Return xVarCodAnd

//-------------------------------------------------------------------
/*/{Protheus.doc} JA100VincF
Verifica o vínculo de follow-up ao andamento

@param 	cCodFw  	Código do follow-up
@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 22/08/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA100VincF(nVez,cCod,cCodPai,dData,cAto)
Local lRet      := .T.
Local dDtFw     := ctod('')
Local cHrsFw    := ''
Local cTipoFw   := ''
Local cDesTipo  := ''
Local cCodFw    := ''
Local dDtAnd    := ctod('')
Local cCodAto   := ''
Local cDesAto   := ''
Local lMsg      := .T.
Local cCodProx  := ''
Local lApaga    := .F.

Default dData    := ctod('')
Default cAto     := ''

If !Empty(cCod)
	cCodFw := Posicione('NTA', 5 , xFilial('NTA') + cCod, 'NTA_COD')
EndIf

If nVez = 2
    cCodFw := Posicione('NT4', 1 , xFilial('NT4') + cCod, 'NT4_CFWLP')
	If Empty(cCodFw)
		cCodFw := cCodPai
	EndIf
ElseIf cCodFw == JA106GetCf()
	cCodFw := ''
EndIf

If !Empty(cCodFw)
	DbSelectArea("NTA")
	NTA->( dbSetOrder( 1 ) )
	If NTA->( dbSeek( xFilial( 'NTA' ) + cCodFw ) )
		dDtFw    := Posicione('NTA', 1 , xFilial('NTA') + cCodFw, 'NTA_DTFLWP'        )
		cHrsFw   := Posicione('NTA', 1 , xFilial('NTA') + cCodFw, 'NTA_HORA'          )
		cTipoFw  := Posicione('NTA', 1 , xFilial('NTA') + cCodFw, 'NTA_CTIPO'         )
		cDesTipo := AllTrim(Posicione('NQS', 1 , xFilial('NQS') + cTipoFw, 'NQS_DESC'))

		If Empty(cCod)
			cCod := Posicione('NT4', 5 , xFilial('NT4') + cCodFw, 'NT4_COD')
		EndIf

		dDtAnd:= Posicione('NT4', 1 , xFilial('NT4') + cCod, 'NT4_DTANDA')
		If Empty(dDtAnd)
			dDtAnd := dData
		EndIf

		cCodAto:= Posicione('NT4', 1 , xFilial('NT4') + cCod, 'NT4_CATO')
		If Empty(cCodAto)
			cCodAto:= cAto
		EndIf

		cDesAto:= AllTrim(Posicione('NRO', 1 , xFilial('NRO') + cCodAto, 'NRO_DESC'))

		If lMsg
			If !Empty(NTA->NTA_CANDAM)
				cCodProx:= NTA->NTA_CANDAM
			Else
				cCodProx := cCod
			EndIf

			If nVez == 1
				If Empty(Posicione('NT4', 5 , xFilial('NT4') + cCodFw, 'NT4_COD'))
					lApaga  := .T.
				EndIf
			Else
				If Empty(Posicione('NTA', 5 , xFilial('NTA') + cCodProx,'NTA_COD'))
					lApaga  := .T.
				EndIf
			EndIf

			If ApMsgYesNo(STR0017+cCod+', '+STR0025+DTOC(dDtAnd)+', '+STR0021+AllTrim(cDesAto)+STR0023+cCodFw+', '+STR0025+DTOC(dDtFw)+', '+STR0020+cHrsFw+' ,'+STR0021+AllTrim(cDesTipo)+STR0024)
				DbSelectArea("NTA")
				NTA->( dbSetOrder( 1 ) )
				If NTA->( dbSeek( xFilial( 'NTA' ) + cCodFw ) )
					Reclock( 'NTA', .F. )
					dbDelete()
					MsUnlock()
					lRet := DELETED()
				EndIf

			Else
				If nVez == 1
					If Empty(Posicione('NT4', 5 , xFilial('NT4') + cCodFw, 'NT4_COD'))
						lApaga  := .T.
					EndIf
				Else
					If Empty(Posicione('NTA', 5 , xFilial('NTA') + cCodProx,'NTA_COD'))
						lApaga  := .T.
					EndIf

					If cCod == JA100GetCa() .And. !Empty(NT4->NT4_CFWLP)
						Reclock( 'NT4', .F. )
						NT4->NT4_CFWLP := ''
						MsUnlock()
					EndIf

				EndIf
				If !Empty(cCodFw)
					DbSelectArea("NTA")
					NTA->( dbSetOrder( 1 ) )
					If NTA->( dbSeek( xFilial( 'NTA' ) + cCodFw ) )
						Reclock( 'NTA', .F. )
						NTA->NTA_CANDAM := ''
						MsUnlock()
					EndIf
				EndIf
			EndIf
		EndIf

		If lRet
			If lApaga
				cCodAnd := ''
				cCodProx:= ''
			EndIf

			If cCodProx == JA100GetCa()
				cCodProx := ''
			EndIf
			lRet := JA106VincA(nVez,cCodFw,cCodProx,dDtFw,cHrsFw,cTipoFw)
		EndIf
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA100DTDES
Rotina para apresentar o grid de andamentos em ordem decrescente pelo campo
NT4_DTDESC

@author Juliana Iwayama Velho
@since 09/12/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA100DTDES (cField,nOper)
If NT4->(FieldPos("NT4_DTDESC")) > 0
	RecLock("NT4",.F.)
	NT4->NT4_DTDESC := DESCEND(DTOS(NT4->NT4_DTANDA))
	NT4->(MsUnLock())
EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JURInitFun
Rotina para configurar a atualização do campo de data decrescente do andamento
@author Ernani Forastieri / Juliana Iwayama Velho
@since 31/05/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURInitFun()
Local aArea := GetArea()

If FWAliasInDic("NT4")
	If __lFirstUse
		//aArea := GetArea()
		dbSelectArea( "NT4" )
		&("FldSettrigger(NT4_DTANDA, 8192+16384, {|cField, nOper| JA100DTDES(cField,nOper)})")
		__lFirstUse  := .F.
		//RestArea( aArea )
	EndIf
EndIf

RestArea( aArea )
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} J100PCpoDe
Proteção para campos de decisão
@author Jorge Luis Branco Martins Junior
@since 08/10/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function J100PCpoDe()
Local lRet  := .F. 

If NRO->( FieldPos("NRO_CCLASS") > 0 ) .And. ;
   NRO->( FieldPos("NRO_CDECIS") > 0 ) .And. ;
   NT4->( FieldPos("NT4_CINSTA") > 0 ) .And. ;
   NUQ->( FieldPos("NUQ_CCLASS") > 0 )
   
   lRet := .T.
EndIf

Return lRet