#INCLUDE "JURA106.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"

Static xVarSugFw   := NIL // Variavel Static  para passagem de valores entre funcoes
Static xVarCodFw   := '' // Variavel Static do Código do Follow-up para passagem de valores entre funções
Static lPq 					// Valor da variavel lPesq na função JURA106 

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA106
Follow-ups
@param  lChgAll		Permissão para alterar registros de outras Filiais	

@param  cProcesso   Código do processo vigente
@param  lPesq   	    .T. - Indica que a rotina foi chamada pela tela de 
											Pesquisa(JURA106) ou
											.F. - Indica que a rotina foi chamada por dentro
											do Processo(JURA095) via ações relacionadas 

@author Juliana Iwayama Velho
@since 27/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA106( cProcesso, lPesq, lChgAll, cBrwFilial )

Local cHabPesqF	:= SuperGetMV("MV_JHBPESF",, '1') //“Habilita a tela de pesquisa de follow-ups (1=Sim;2=Não)"
Local cIdx   := SuperGetMV('MV_J106IDX',, '1') // parametro com indice para ordenar 
Local oBrowse
Local aArea    := GetArea()
Local aAreaNSZ := NSZ->( GetArea() )
Local lRet := FWAliasInDic("NYB")
Local nIndice := JurIndiceN(cIdx, 'NTA')
Default cProcesso := ''
Default lPesq     := .T.
Default lChgAll		:= .T. 

lPq := lPesq

//tratamento da mudança de dicionário.
If !lRet
	JurMsgErro(STR0045)//"É necessário rodar o pacote de atualização do chamado TPCJNI, devido a nova estrutura de tipos de assuntos jurídicos. Verifique no portal do cliente."
Else

	If cHabPesqF == '1' .AND. !(IsInCallStack( 'JURA095' ) .Or. IsInCallStack( 'JURA162' ))
		JURA162("2")
	Else
		NTA->(DBSETORDER(nIndice))
		
		oBrowse := FWMBrowse():New()
		oBrowse:SetChgAll( lChgAll )
		oBrowse:SetDescription( STR0007 )
		oBrowse:SetAlias( "NTA" )
		oBrowse:SetLocate()
		//oBrowse:DisableDetails()
		If !Empty( cProcesso )
			oBrowse:SetFilterDefault( " NTA_FILIAL == '"+cBrwFilial +"' .AND. NTA_CAJURI == '" + cProcesso + "'" )
		EndIf
		oBrowse:SetMenuDef( 'JURA106' )
		JurSetBSize( oBrowse, '50,50,50' )
		JurSetLeg( oBrowse, "NTA"  )
		oBrowse:Activate()
		RestArea( aAreaNSZ )
		RestArea( aArea )
	EndIf

Endif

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
If JA162AcRst('05')
	aAdd( aRotina, { STR0002, "VIEWDEF.JURA106", 0, 2, 0, NIL } ) // "Visualizar"
EndIf
If JA162AcRst('05',3 )
	aAdd( aRotina, { STR0003, "VIEWDEF.JURA106", 0, 3, 0, NIL } ) // "Incluir"
EndIf
If JA162AcRst('05',4 )
	aAdd( aRotina, { STR0004, "VIEWDEF.JURA106", 0, 4, 0, NIL } ) // "Alterar"
EndIf
If JA162AcRst('05',5 )
	aAdd( aRotina, { STR0005, "VIEWDEF.JURA106", 0, 5, 0, NIL } ) // "Excluir"
EndIf

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Follow-ups

@author Juliana Iwayama Velho
@since 27/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel     := FWLoadModel( "JURA106" )
Local oStruct    
Local oStructNTE := FWFormStruct( 2, "NTE" )
//Local oStructNTF := FWFormStruct( 2, "NTF" ) comentado enquanto a rotina não está pronta
Local cGrpRest   := JurGrpRest()
Local aBotoes    := {}
Local cTipoAs    := ""
Local cTipoAsP   := ""
Local cCajuri    := ""

If !lPq
	cCajuri := NSZ->NSZ_COD
Else
	cCajuri := NTA->NTA_CAJURI
EndIf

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
EndIf

cTipoAsP  := cTipoAs

If cTipoAsP > '050' .And. cTipoAsP != 'CFG'
	cTipoASP := JurGetDados('NYB', 1, xFilial('NYB') + cTipoAS, 'NYB_CORIG')
EndIf

If cTipoAJ != 'CFG'
	oStruct    := FWFormStruct( 2, "NTA", { | cCampo | JURCPO(cCampo, xFilial('NTA'), cCajuri) } ) //restrição normal dos campos.
	JGetNmFld(oStruct		, cTipoAs, cTipoAsP)
Else
	oStruct    := FWFormStruct( 2, "NTA") //quando na tela de papel de trabalho, não ocultar nenhum campo.
Endif

JurSetAgrp( 'NTA',, oStruct )

oStructNTE:RemoveField( "NTE_CFLWP" )
oStructNTE:RemoveField( "NTE_CPART" )
//oStructNTF:RemoveField( "NTF_CFLWP" )comentado enquanto a rotina não está pronta
//oStructNTF:RemoveField( "NTF_CAJURI" )comentado enquanto a rotina não está pronta

oView := FWFormView():New()
oView:SetModel( oModel )

oView:AddField( "JURA106_VIEW"   , oStruct   , "NTAMASTER"  )
oView:AddGrid ( "JURA106_GRIDNTE", oStructNTE, "NTEDETAIL"  )
//oView:AddGrid ( "JURA106_GRIDNTF", oStructNTF, "NTFDETAIL"  )comentado enquanto a rotina não está pronta

oView:CreateFolder("FOLDER_01")
oView:AddSheet("FOLDER_01", "ABA_01_01", STR0007 )
//oView:AddSheet("FOLDER_01", "ABA_01_02", STR0013 )comentado enquanto a rotina não está pronta

oView:createHorizontalBox("BOX_01_F01_A01", 70,,,"FOLDER_01","ABA_01_01")
oView:createHorizontalBox("BOX_01_F01_A02", 30,,,"FOLDER_01","ABA_01_01")
//oView:createHorizontalBox("BOX_01_F01_A03",100,,,"FOLDER_01","ABA_01_02")comentado enquanto a rotina não está pronta

oView:CreateFolder("FOLDER_02","BOX_01_F01_A02")
oView:AddSheet("FOLDER_02","ABA_02_01", STR0010)

oView:createHorizontalBox("BOX_01_F02_A01",100,,,"FOLDER_02","ABA_02_01")

oView:SetOwnerView( "JURA106_VIEW"   , "BOX_01_F01_A01" )
oView:SetOwnerView( "JURA106_GRIDNTE", "BOX_01_F02_A01" )
//oView:SetOwnerView( "JURA106_GRIDNTF", "BOX_01_F01_A03" )comentado enquanto a rotina não está pronta

oView:SetDescription( STR0007 ) // "Follow-ups"
oView:EnableControlBar( .T. )

If Existblock( 'J106RETBOT' )
	aBotoes := Execblock('J106RETBOT', .F., .F.)
EndIf

If ( Empty(aBotoes) .Or. (Valtype( aBotoes ) == 'A' .And. aScan(aBotoes, {|x| AllTrim(x)=="BT01"} ) <= 0 ) ) .And. JA162AcRst('03')
	oView:AddUserButton( STR0021, "CLIPS", {| oView | JURANEXDOC("NTA","NTAMASTER","NTA_CAJURI","NTA_COD") } )
EndIf

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Follow-ups

@author Juliana Iwayama Velho
@since 27/05/09
@version 1.0

@obs NTAMASTER - Dados do Follow-ups

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, "NTA" )
Local oStructNTE := FWFormStruct( 1, "NTE" )
//Local oStructNTF := FWFormStruct( 1, "NTF" )comentado enquanto a rotina não está pronta

oStructNTE:RemoveField( "NTE_CFLWP" )
//oStructNTF:RemoveField( "NTF_CFLWP" )comentado enquanto a rotina não está pronta
//oStructNTF:RemoveField( "NTF_CAJURI" )comentado enquanto a rotina não está pronta

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA106", /*Pre-Validacao*/, {|oX| JURA106TOK(oX)}/*Pos-Validacao*/, {|oX| JURA106COM(oX)}/*Commit*/,/*Cancel*/)
oModel:AddFields( "NTAMASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/)
oModel:AddGrid( "NTEDETAIL", "NTAMASTER" /*cOwner*/, oStructNTE, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
//oModel:AddGrid( "NTFDETAIL", "NTAMASTER" /*cOwner*/, oStructNTF, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )comentado enquanto a rotina não está pronta

oModel:SetDescription( STR0008 ) // "Modelo de Dados de Follow-ups"
oModel:GetModel( "NTAMASTER" ):SetDescription( STR0009 ) // "Dados de Follow-ups"
oModel:GetModel( "NTEDETAIL" ):SetDescription( STR0010 ) //"Responsaveis"

oModel:SetRelation( "NTEDETAIL", { { "NTE_FILIAL", "XFILIAL('NTE')" }, { "NTE_CFLWP", "NTA_COD" } }, NTE->( IndexKey( 2 ) ) )
//oModel:SetRelation( "NTFDETAIL", { { "NTF_FILIAL", "XFILIAL('NTF')" }, { "NTF_CFLWP", "NTA_COD" } }, NTF->( IndexKey( 1 ) ) )comentado enquanto a rotina não está pronta

oModel:GetModel( "NTEDETAIL" ):SetUniqueLine( { "NTE_CPART" } )
//oModel:GetModel( "NTFDETAIL" ):SetUniqueLine( { "NTF_CADVCR" , "NTF_CENVOL" , "NTF_CPREPO" } )comentado enquanto a rotina não está pronta

oModel:SetActivate ( { |oX| JA106INCPS( oX ) } )

oModel:GetModel( "NTEDETAIL" ):SetDelAllLine( .F. )
oModel:GetModel( "NTEDETAIL" ):SetUseOldGrid( .F. )

JurSetRules( oModel, 'NTAMASTER',, 'NTA' )
JurSetRules( oModel, 'NTEDETAIL',, 'NTE' )
//JurSetRules( oModel, 'NTFDETAIL',, 'NTF' )comentado enquanto a rotina não está pronta

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA106AVA
Verifica se o tipo de follow-up tem configuração para avaliação
obrigatória
Uso no cadastro de Follow-ups.

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 20/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
/*comentado enquanto a rotina não está pronta
Function JURA106AVA()
Local lRet     := .F.
Local aArea    := GetArea()
Local oModel   := FWModelActive()

lRet := Posicione('NQS', 1 , xFilial('NQS') + oModel:GetValue('NTAMASTER','NTA_CTIPO') , 'NQS_AVALIA') == '1'

RestArea( aArea )

Return lRet*/

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA106TAV
Verifica se já existe avaliação de participação para o follow-up
Uso no cadastro de Follow-ups.

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 29/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
/*comentado enquanto a rotina não está pronta
Function JURA106TAV()
Local lRet     := .F.
Local aArea    := GetArea()
Local cQuery   := ""
Local oModel   := FWModelActive()
Local cFollowup:= oModel:GetValue('NTAMASTER','NTA_COD')
Local cAlias   := GetNextAlias()

cQuery += "SELECT COUNT(*) NTF_QTDE"
cQuery += " FROM "+RetSqlName("NTF")+" NTF"
cQuery += " WHERE NTF_FILIAL = '"+xFilial("NTF")+"'"
cQuery += " AND NTF_CFLWP = '"+cFollowup+"'"
cQuery += " AND NTF.D_E_L_E_T_ = ' '"

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

if !Eof()
	lRet := (cAlias)->NTF_QTDE == 0
endif

(cAlias)->( dbcloseArea() )
RestArea( aArea )

Return lRet*/

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA106DPD
Valida se o tipo de follow-up está configurado para sugerir a descrição
ao incluir um follow-up
Uso no cadastro de Follow-ups (gatilho no campo de Tipo).

@param 	cTipo  		Tipo a ser verificado
@Return cDescPad	Descrição padrão
@sample

@author Juliana Iwayama Velho
@since 20/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA106DPD(cTipo)
Local cDescPad := ""
Local oModel   := FWModelActive()
Local nOpc     := oModel:GetOperation()
Local aArea    := GetArea()

cDescPad := oModel:GetValue('NTAMASTER','NTA_DESC')

If nOpc == 3

	If Posicione('NQS', 1 , xFilial('NQS') + cTipo , 'NQS_SUGDES') == '1'

		cDescPad := Posicione('NQS', 1 , xFilial('NQS') + cTipo , 'NQS_DESPAD')

	EndIf

EndIf

RestArea( aArea )

Return cDescPad

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA106NQN
Valida se o resultado de follow-up é do tipo concluido
Uso no cadastro de Follow-ups.

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 20/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA106NQN()
Local lRet     := .F.
Local aArea    := GetArea()
Local oModel   := FWModelActive()

lRet := Posicione('NQN', 1 , xFilial('NQN') + oModel:GetValue('NTAMASTER','NTA_CRESUL') , 'NQN_TIPO') == '2'

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA106TOK
Valida informações ao salvar

@param 	oModel  	Model a ser verificado
@Return lRet	 	.T./.F. As informações são válidas ou não
@sample
oModel:AddFields( "NTAMASTER", NIL, oStruct,, {|oX| JURA106TOK(oX)})

@author Juliana Iwayama Velho
@since 20/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA106TOK(oModel)
Local lRet     := .T.
Local aArea    := GetArea()
Local aAreaNTA := NTA->( GetArea() )
Local nOpc     := oModel:GetOperation()
Local cRespons := AllTrim(oModel:GetValue('NTEDETAIL','NTE_CPART'))
//Local oM     := oModel:GetModel( 'NTFDETAIL')comentado enquanto a rotina não está pronta
Local cFwpPrinc:= ''
Local cAndPrinc:= ''

If nOpc == 3 .Or. nOpc == 4

	If Empty(cRespons)
		JurMsgErro(STR0035)
		lRet := .F.
	EndIf

	//-----------------------------------------------------------------
	//Verifica o parametro para bloqueio de data em final de semana ou
	//feriado
	//-----------------------------------------------------------------
	If lRet
		lRet := JURA106FDS()
	EndIf
	//-----------------------------------------------------------------
	//Verifica se o tipo de follow-up está configurado pra obrigar o
	//preenchimento da hora
	//-----------------------------------------------------------------
	If lRet
		lRet := JURA106HDU()
	EndIf
	//-----------------------------------------------------------------
	//Verifica o parametro para inclusão com data retroativa
	//-----------------------------------------------------------------
	If lRet .AND. (nOpc == 3 .Or. nOpc == 4) //INCLUSAO ou Alteração
		lRet := JURA106DTR()
	EndIf
	//-----------------------------------------------------------------
	//Verifica se o tipo de follow-up está configurado pra obrigar o
	//preenchimento da avaliação de participação e se o follow-up é do
	//tipo Efetuado
	//-----------------------------------------------------------------
	/* comentado enquanto a rotina não está pronta
	If lRet .And. JURA106AVA() .And. GetMV('MV_JAVALIA',, '2') == '1' .And. JURA106NQN()
	If JURA106TAV()
	If Empty(oM:GetValue('NTF_CRESPA'))
	JurMsgErro(STR0011)
	lRet := .F.
	Else
	//-----------------------------------------------------------------
	//Verifica se o preenchimento de campos da avaliação
	//-----------------------------------------------------------------
	lRet := JURA111CMP()
	EndIf
	EndIf
	endif
	*/

	If lRet
		If nOpc == 3
			//-----------------------------------------------------------------
			//Preenche a data original com a data do follow-up ao incluí-lo
			//-----------------------------------------------------------------
			If lRet
				oModel:LoadValue("NTAMASTER",'NTA_DTORIG', FwFldGet( 'NTA_DTFLWP' ) )
			EndIf

			If lRet .And. SuperGetMV('MV_JVINCAF',, '2') == '1' //.And. IsInCallStack( 'JURA100COM')
				JA106SetCf( oModel:GetValue("NTAMASTER","NTA_COD") )
			EndIf

		ElseIf nOpc == 4
			oModel:SetValue("NTAMASTER",'NTA_DTALT' ,DATE())
			oModel:LoadValue("NTAMASTER",'NTA_USUALT',PadR( USRRETNAME(__CUSERID), TamSX3('NTA_USUALT')[1] ) )
			//-----------------------------------------------------------------
			//Verifica a alteração do resultado do follow-up, para preenchimento
			//do campos
			//-----------------------------------------------------------------
			If oModel:IsFieldUpdated('NTAMASTER','NTA_CRESUL') .And.;
				(Posicione('NQN', 1 , xFilial('NQN') + oModel:GetValue('NTAMASTER','NTA_CRESUL'), 'NQN_TIPO') == '2' .Or.;
				Posicione('NQN', 1 , xFilial('NQN') + oModel:GetValue('NTAMASTER','NTA_CRESUL'), 'NQN_TIPO') == '3')

				oModel:SetValue("NTAMASTER",'NTA_DTCON' ,DATE())
				oModel:LoadValue("NTAMASTER",'NTA_USUCON',PadR( USRRETNAME(__CUSERID), TamSX3('NTA_USUCON')[1] ) )
			EndIf
			//-----------------------------------------------------------------
			//Reagenda o follow-up ao alterar a data e o mesmo estiver pendente
			//-----------------------------------------------------------------
			If oModel:IsFieldUpdated('NTAMASTER','NTA_DTFLWP') .And.;
				Posicione('NQN', 1 , xFilial('NQN') + oModel:GetValue('NTAMASTER','NTA_CRESUL'), 'NQN_TIPO') == '1'

				oModel:SetValue("NTAMASTER",'NTA_REAGEN' ,'1')

			EndIf

		EndIf

	EndIf

EndIf

If nOpc > 2 .And. lRet

	lRet := JURSITPROC(oModel:GetValue("NTAMASTER","NTA_CAJURI"), 'MV_JTVENFW')

	If nOpc == 5 .And. lRet

		lRet := JurExcAnex ('NTA',oModel:GetValue("NTAMASTER","NTA_COD"))

		If lRet
			lRet := JA106EXCFP( oModel:GetValue("NTAMASTER","NTA_COD") )
		EndIf

		If lRet .And. SuperGetMV('MV_JVINCAF',, '2') == '1'
			cFwpPrinc := NTA->NTA_COD
			cAndPrinc := NTA->NTA_CANDAM
			JA106SetCf(cFwpPrinc)
			lRet := JA106VincA(1,cFwpPrinc,cAndPrinc)
			If lRet
				lRet := JA106VincA(2,cFwpPrinc,cAndPrinc)
			EndIf
			JA106SetCf('')
		EndIf

	EndIf

EndIf

//***********************************************************************
//Rotina para exibição de mensagem de alteração no Model
//***********************************************************************
If lRet .And. oModel:lModify .And. nOpc != 3 
	MsgAlert(STR0038,STR0004)
Endif

if lRet .And. SuperGetMV('MV_JINTJUR',, '2') == '1'
	JurIntJuri(oModel:GetValue("NTAMASTER","NTA_COD"),oModel:GetValue("NTAMASTER","NTA_CAJURI"), "3", Str(nOpc))
Endif

RestArea(aAreaNTA)
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA106R
Verifica se há preferência para sugestão do resultado do follow-up e atualiza as
informações de código e descrição na tela
Uso no cadastro de Follow-ups.

@param 	cCampo  	Campo a ser verificado
@Return cResultPad	Código do resultado do folllow-up
@sample

@author Juliana Iwayama Velho
@since 21/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA106R( cCampo, nOpc )
Local aArea     := GetArea()
Local cResultPad:= ''
Local aVar      := {}

cCampo := PadR( cCampo, 10 )

If nOpc == 3

	If cCampo $ 'NTA_CRESUL/NTA_DRESUL'

		If !(IsInCallStack( 'JURA100COM' ))

			cResultPad := GetMV('MV_JRESUFW',, '')

		ElseIf !(IsInCallStack( 'JA100GFWAT' )) .And. !(IsInCallStack( 'JA106GFWIU' ))

			cResultPad:= JURA106ATO( 'NRT_CRESUL' )

		EndIf

		If !Empty(cResultPad)

			cResultPad := Posicione('NQN', 1 , xFilial('NQN') + cResultPad, 'NQN_COD')

		EndIf

		If IsInCallStack( 'JA106GFWIU' )

			aVar := JURGETXVAR()
		    If aVar <> NIL
	  			cResultPad:= aVar[7]
			EndIf
		EndIf

	EndIf

EndIf

RestArea( aArea )

Return cResultPad

//-------------------------------------------------------------------
/*/{Protheus.doc} JA106F3SU5
Customiza a consulta padrão de advogado credenciado para verificar o
escritório credenciado do assunto jurídico
Uso no cadastro de Follow-ups.

@param 	cMaster  	NTAMASTER - Dados do Follow-ups
@Return cCampo	    NTA_CAJURI - Campo de código de Assunto Jurídico
@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 22/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA106F3SU5(cMaster, cCampo)
Local lRet     := .F.
Local aArea    := GetArea()
Local oModel   := Nil
Local cQuery   := ''
Local aPesq    := {"U5_CODCONT","U5_CONTAT"}

If IsPesquisa()
	cQuery   := JA106SU5()
Else
    oModel   := FWModelActive()
    cQuery   := JA106SU5(oModel:GetValue(cMaster,cCampo))
EndIf

cQuery := ChangeQuery(cQuery, .F.)

uRetorno := ''

RestArea( aArea )

If JurF3Qry( cQuery, 'JURA106F3', 'SU5RECNO', @uRetorno,,aPesq )
	SU5->( dbGoto( uRetorno ) )
	lRet := .T.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA106SU5
Monta a query de advogado a partir de parâmetro para filtro de

Uso no cadastro de Follow-up.

@param cAssJur	    Campo de código de Assunto Jurídico
@Return cQuery	 	Query montada

@author Juliana Iwayama Velho
@since 29/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA106SU5(cAssJur)
Local cQuery   := ""

cQuery += "SELECT DISTINCT U5_CODCONT, U5_CONTAT, SU5.R_E_C_N_O_ SU5RECNO "
cQuery += " FROM "+RetSqlName("SU5")+" SU5,"+RetSqlName("SA2")+" SA2,"+RetSqlName("AC8")+" AC8"
cQuery += " WHERE U5_FILIAL = '"+xFilial("SU5")+"'"
cQuery += " AND A2_FILIAL = '"+xFilial("SA2")+"'"
cQuery += " AND AC8_FILIAL = '"+xFilial("AC8")+"'"
cQuery += " AND AC8_CODCON = U5_CODCONT"
cQuery += " AND AC8_ENTIDA = 'SA2'"
cQuery += " AND A2_COD     = SUBSTRING( AC8_CODENT, 1," + AllTrim( Str( TamSX3('A2_COD')[1] ) ) + ")"
cQuery += " AND A2_LOJA    = SUBSTRING( AC8_CODENT, 7," + AllTrim( Str( TamSX3('A2_LOJA')[1] ) ) + ")"
cQuery += " AND SU5.D_E_L_E_T_ = ' '"
cQuery += " AND SA2.D_E_L_E_T_ = ' '"
cQuery += " AND AC8.D_E_L_E_T_ = ' '"
If !Empty(cAssJur)
	cQuery += " AND SA2.A2_COD IN (SELECT NUQ_CCORRE FROM "+RetSqlName("NUQ")+" NUQ "
	cQuery += "                    WHERE NUQ_FILIAL= '"+xFilial("NUQ")+"'"
	cQuery += "                    AND NUQ.D_E_L_E_T_ = ' '"
	cQuery += "                    AND NUQ_CAJURI = '"+cAssJur+"')"
EndIf

Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} JA106VSU5
Verifica se o valor do campo de advogado credenciado é válido
Uso no cadastro de Follow-up.

@param 	cMaster  	NTAMASTER - Dados do Pedido Valor Juridico
@Return cCampo	    NTA_CAJURI - Campo de código de Assunto Jurídico
@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 29/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA106VSU5(cMaster, cCampo)
Local lRet     := .F.
Local aArea    := GetArea()
Local oModel   := FWModelActive()
Local cAssJur  := oModel:GetValue(cMaster,cCampo)
Local cQuery   := JA106SU5(cAssJur)
Local cAlias   := GetNextAlias()

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

(cAlias)->( dbSelectArea( cAlias ) )
(cAlias)->( dbGoTop() )

While !(cAlias)->( EOF() )
	If (cAlias)->U5_CODCONT == oModel:GetValue(cMaster,'NTA_CADVCR')
		lRet := .T.
		Exit
	EndIf
	(cAlias)->( dbSkip() )
End

If !lRet
	JurMsgErro(STR0012)
EndIf

(cAlias)->( dbcloseArea() )
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J106HABCAJ
Verifica se é a tela de follow-up não está sendo chamada a partir de Assunto Jurídico
nem Andamento e se a operação é de inclusão, para habilitar o campo de
Código de Assunto Jurídico para preenchimento pelo usuário

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 30/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function J106HABCAJ()
Local lRet  := .T.

If IsInCallStack( 'JURA100COM' ) .Or. IsInCallStack( 'JA106GFWIU' ) .Or. (IsInCallStack('JURA162') .And. !Empty(M->NSZ_COD))
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR106SGDT
Verifica se o ato processual possui configurações para a sugestão da data do follow-up
Se a data do andamento for no sábado ou domingo, verifica a quantidade de dias para alteração

@Return dFollowup	 	Data do Follow-up

@author Juliana Iwayama Velho
@since 31/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR106SGDT()
Local nDow
Local dFollowup := ctod('')
Local aArea     := GetArea()
Local aVar      := {}

If IsInCallStack( 'JURA100COM' ) .And. !(IsInCallStack( 'JA100GFWAT' )) .And. !(IsInCallStack( 'JA106GFWIU' ))

	dFollowup := NT4->NT4_DTANDA

	nQteDias:= JURA106ATO( 'NRT_QTDED' )

	nDow:= DOW(NT4->NT4_DTANDA+nQteDias)

	If nDow == 1
		dFollowup := nQteDias + 1 + NT4->NT4_DTANDA
	ElseIf nDow == 7
		dFollowup := nQteDias + 2 + NT4->NT4_DTANDA
	Else
		dFollowup := nQteDias + NT4->NT4_DTANDA
	EndIf

ElseIf IsInCallStack( 'JA106GFWIU' )

	aVar := JURGETXVAR()
	If aVar <> NIL
		dFollowup := aVar[2]
	EndIf

EndIf


RestArea(aArea)

Return dFollowup

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR106SGDE
Verifica se o ato processual possui configurações para a sugestão da descrição do follow-up
a partir da descrição do andamento ou da descrição do follow-up padrão

@Return cDescricao	 	Descrição do Follow-up

@author Juliana Iwayama Velho
@since 31/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR106SGDE()
Local cDescricao:= ""
Local cSugere   := ""
Local aArea     := GetArea()
Local aVar      := {}

If IsInCallStack( 'JURA100COM') .And. !(IsInCallStack( 'JA100GFWAT' )) .And. !(IsInCallStack( 'JA106GFWIU' ))

	cSugere := JURA106ATO( 'NRT_SUGDES' )

	If cSugere == '1'
		cDescricao := NT4->NT4_DESC
	ElseIf cSugere = '2'
		cDescricao := JURA106ATO( 'NRT_DESC' )
	EndIf

ElseIf IsInCallStack( 'JA106GFWIU' )

  aVar := JURGETXVAR()

  If aVar <> NIL
	  cSugere    := aVar[10]
	  If cSugere == '2'
		  cDescricao := aVar[11]
	  EndIf
  EndIf

EndIf

RestArea(aArea)

Return cDescricao

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR106SGTF
Sugere o tipo de follow-up configurado no follow-up padrão do ato processual
do andamento

@Return cTipo	 	Tipo do Follow-up

@author Juliana Iwayama Velho
@since 31/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR106SGTF()
Local cTipo := ""
Local aArea := GetArea()
Local aVar  := {}

If(IsInCallStack( 'JURA100COM' )) .And. !(IsInCallStack( 'JA100GFWAT' )) .And. !(IsInCallStack( 'JA106GFWIU' ))
	cTipo := JURA106ATO( 'NRT_CTIPOF' )

ElseIf IsInCallStack( 'JA106GFWIU' )

  aVar  := JURGETXVAR()
  If aVar <> NIL
	  cTipo := aVar[1]
  EndIf

EndIf

RestArea(aArea)

Return cTipo

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR106SGHO
Sugere o horário configurado no follow-up padrão do ato processual
do andamento

@Return cHora	 	Hora do Follow-up

@author Juliana Iwayama Velho
@since 31/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR106SGHO()
Local cHora := ""
Local aArea := GetArea()
Local aVar  := {}

If(IsInCallStack( 'JURA100COM' )) .And. !(IsInCallStack( 'JA100GFWAT' )) .And. !(IsInCallStack( 'JA106GFWIU' ))
	cHora := JURA106ATO( 'NRT_HORAF' )

ElseIf IsInCallStack( 'JA106GFWIU' )

  aVar := JURGETXVAR()
  If aVar <> NIL
	  cHora:= aVar[3]
  EndIf

EndIf

RestArea(aArea)

Return cHora

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR106SGPR
Sugere o preposto configurado no follow-up padrão do ato processual
do andamento

@Return cPreposto	 	Código do Preposto do Follow-up

@author Juliana Iwayama Velho
@since 31/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR106SGPR()
Local cPreposto := ""
Local aArea     := GetArea()
Local aVar      := {}

If(IsInCallStack( 'JURA100COM' )) .And. !(IsInCallStack( 'JA100GFWAT' )) .And. !(IsInCallStack( 'JA106GFWIU' ))
	cPreposto := JURA106ATO( 'NRT_CPREPO' )

ElseIf IsInCallStack( 'JA106GFWIU' )

  aVar := JURGETXVAR()
  If aVar <> NIL
	  cPreposto:= aVar[5]
  EndIf

EndIf

RestArea(aArea)

Return cPreposto

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR106SGAT
Sugere o ato configurado no follow-up padrão do ato processual
do andamento

@Return cAto	 	Código do Ato

@author Juliana Iwayama Velho
@since 31/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR106SGAT()
Local cAto := ""
Local aArea:= GetArea()
Local aVar := {}

If(IsInCallStack( 'JURA100COM' )) .And. !(IsInCallStack( 'JA100GFWAT' )) .And. !(IsInCallStack( 'JA106GFWIU' ))

	cAto := JURA106ATO( 'NRT_CSUATO' )

ElseIf IsInCallStack( 'JA106GFWIU' )

    aVar := JURGETXVAR()
    If aVar <> NIL
	    cAto := aVar[8]
	EndIf

EndIf

RestArea(aArea)

Return cAto

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR106SGFS
Sugere a fase configurada no follow-up padrão do ato processual
do andamento

@Return cFase	 	Código da Fase

@author Juliana Iwayama Velho
@since 31/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR106SGFS()
Local cFase := ""
Local aArea := GetArea()
Local aVar  := {}

If(IsInCallStack( 'JURA100COM' )) .And. !(IsInCallStack( 'JA100GFWAT' )) .And. !(IsInCallStack( 'JA106GFWIU' ))

	cFase := JURA106ATO( 'NRT_CFASE' )

ElseIf IsInCallStack( 'JA106GFWIU' )

  	aVar := JURGETXVAR()
    If aVar <> NIL
  	  cFase:= aVar[9]
  	EndIf

EndIf

RestArea(aArea)

Return cFase

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR106SGDU
Sugere a duração configurada no follow-up padrão do ato processual
do andamento

@Return cDuracao	 	Duração

@author Juliana Iwayama Velho
@since 31/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR106SGDU()
Local cDuracao := ""
Local aArea    := GetArea()
Local aVar     := {}

If(IsInCallStack( 'JURA100COM' )) .And. !(IsInCallStack( 'JA100GFWAT' )) .And. !(IsInCallStack( 'JA106GFWIU' ))
	cDuracao := JURA106ATO( 'NRT_DURACA' )

ElseIf IsInCallStack( 'JA106GFWIU' )

    aVar := JURGETXVAR()
    If aVar <> NIL
	    cDuracao:= aVar[4]
	EndIf

EndIf

RestArea(aArea)

Return cDuracao

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA106ATO
Verifica qual campo do cadastro de follow-up é necessário para realizar
as configurações de sugestão de follow-up a partir do andamento

@Return xCampo	 	Valor do campo solicitado
@param 	cCampo  	Campo a ser verificado

@author Juliana Iwayama Velho
@since 31/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JURA106ATO(cCampo)
Local xCampo   := nil
Local aArea    := GetArea()
Local aAreaNRO := NRO->( GetArea() )
Local aAreaNRT := NRT->( GetArea() )

NRO->( dbSetOrder( 1 ) )
If NRO->( dbSeek( xFilial( 'NRO' ) + NT4->NT4_CATO ) )
	If !Empty(NRO->NRO_CFWPAD)
		NRT->( dbSetOrder( 1 ) )
		If NRT->( dbSeek( xFilial( 'NRT' ) + NRO->NRO_CFWPAD ) )
			xCampo:= &('NRT->'+cCampo)
		EndIf
	EndIf
EndIf

RestArea(aAreaNRO)
RestArea(aAreaNRT)
RestArea(aArea)

Return xCampo

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA106HDU
Valida se o campo de tipo de follow-up está configurado para compromisso
com hora marcada ou duração
Uso no cadastro de Follow-ups.

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 06/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JURA106HDU()
Local lRet     := .T.
Local aArea    := GetArea()
Local oModel   := FWModelActive()

If Posicione('NQS', 1 , xFilial('NQS') + oModel:GetValue('NTAMASTER','NTA_CTIPO') , 'NQS_HORAM') == '1'

	If Empty(oModel:GetValue('NTAMASTER','NTA_HORA')) .Or. (oModel:GetValue('NTAMASTER','NTA_HORA') == '  :  ') .Or.;
			(oModel:GetValue('NTAMASTER','NTA_HORA') == ':    ')
		JurMsgErro(STR0014)
		lRet := .F.
	EndIf

	If lRet .And. (Empty(oModel:GetValue('NTAMASTER','NTA_DURACA')) .Or. oModel:GetValue('NTAMASTER','NTA_DURACA') == ':    ' .Or.;
                   oModel:GetValue('NTAMASTER','NTA_DURACA') == '  :  ' .Or. oModel:GetValue('NTAMASTER','NTA_DURACA') == '00:00')
		JurMsgErro(STR0015)
		lRet := .F.
	EndIf

EndIf

RestArea( aArea )

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JURA106DUR
Verifica se o campo de tipo de follow-up possui configuração de duração
Uso no cadastro de Follow-ups.

@Return cDuracao	 	Duracao do follow-up
@param 	cTipo  			Tipo de follow-up

@author Juliana Iwayama Velho
@since 05/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA106DUR(cTipo)
Local cDuracao := ""
Local oModel   := FWModelActive()
Local nOpc     := oModel:GetOperation()
Local aArea    := GetArea()

If nOpc == 3 .Or. nOpc == 4

	cDuracao := Posicione('NQS', 1 , xFilial('NQS') + cTipo , 'NQS_DURACA')

EndIf

RestArea( aArea )

Return cDuracao

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR106SGRP
Sugere os responsáveis configurados no follow-up padrão do ato processual
do andamento
Uso no cadastro de Follow-ups.

@Return oModel	 	Model a ser verificado

@author Juliana Iwayama Velho
@since 05/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JUR106SGRP(oModel)
Local cFwPadrao  := ''
Local aArea      := GetArea()
Local cQuery     := ''
Local cAlias     := GetNextAlias()
Local oModelGrid := NIL
Local nCt 		 := 0
Local aVar       := {}

If oModel:GetOperation() == 3

	If IsInCallStack( 'JURA100COM' ) .And. !(IsInCallStack( 'JA100GFWAT' )) .And. !(IsInCallStack( 'JA106GFWIU' ))

		cFwPadrao := JURA106ATO( 'NRT_COD' )

	ElseIf IsInCallStack( 'JA106GFWIU' )

		aVar := JURGETXVAR()
        If aVar <> NIL
			cFwPadrao:= aVar[12]
		EndIf

	EndIf

	If !Empty(cFwPadrao)

		cQuery := ChangeQuery( JURA106NRR(cFwPadrao) )

		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cAlias, .T., .F. )
		(cAlias)->( dbSelectArea( cAlias ) )
		(cAlias)->( dbGoTop() )

		oModelGrid := oModel:GetModel( "NTEDETAIL" )

		nCt := 0

		While !(cAlias)->( EOF() )

			nCt++

			If nCt > 1
				oModelGrid:AddLine()
			EndIf

			If !oModel:SetValue("NTEDETAIL", "NTE_CPART", (cAlias)->NRR_CPART )
				JurMsgErro( STR0044 )//'Erro ao incluir linha de responsavel'
				Exit
			EndIf

			If !oModel:LoadValue("NTEDETAIL", "NTE_SIGLA", (cAlias)->NRR_SIGLA )
				JurMsgErro( STR0044 ) //'Erro ao incluir linha de responsavel'
				Exit
			EndIf


			(cAlias)->( dbSkip() )
		End

		(cAlias)->( dbCloseArea() )

	EndIf

EndIf

RestArea(aArea)

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA106FDS
Verifica parametro para validação da data de follow-up quando é um final
de semana ou feriado
Uso no cadastro de Follow-ups.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 06/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JURA106FDS()
Local lRet     := .T.
Local oModel   := FWModelActive()
Local aArea    := GetArea()
Local dFollowup

If GetMV('MV_JBLQFER',, '2') <> '1'

	nDow:= DOW(oModel:GetValue('NTAMASTER','NTA_DTFLWP'))

	If nDow == 1 .Or. nDow == 7

		JurMsgErro(STR0016)
		lRet := .F.

	Else

		dFollowup := DataValida(oModel:GetValue('NTAMASTER','NTA_DTFLWP'))

		If dFollowup <> oModel:GetValue('NTAMASTER','NTA_DTFLWP')

			JurMsgErro(STR0017)
			lRet := .F.

		EndIf

	EndIf

EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA106DTR
Verifica parametro para validação da data de follow-up retroativa

@Return lRet	 	.T./.F. As informações são válidas ou não
Uso no cadastro de Follow-ups.

@author Juliana Iwayama Velho
@since 07/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JURA106DTR()
Local lRet     := .T.
Local oModel   := FWModelActive()
Local aArea    := GetArea()

If GetMV('MV_JTRFWDR',, '2') != '2' .And. oModel:GetValue('NTAMASTER','NTA_DTFLWP') < DATE()
	JurMsgErro(STR0018) //"Bloqueia a inclusão de follow-up com data retroativa"
	lRet := .F.
Endif

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA106COM
Salvar as informações do follow-up e verificação a inclusão/alteração
automática e de intervenção de usuário

@param 	oModel  	Model a ser verificado

@author Juliana Iwayama Velho
@since 10/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JURA106COM(oModel)
Local cAssJur  := oModel:GetValue("NTAMASTER","NTA_CAJURI")
Local cCliente := Posicione('NSZ', 1, xFilial('NSZ') + cAssJur, 'NSZ_CCLIEN')
Local cLoja    := Posicione('NSZ', 1, xFilial('NSZ') + cAssJur, 'NSZ_LCLIEN')
Local aArea    := GetArea()
Local dDtFlwpOld := FwFldGet( 'NTA_DTORIG' )
Local aAreaNQS   := NQS->( GetArea() )
Local nOpc       := oModel:GetOperation()
Local oModelNTA  := oModel
Local lRet       := .T.
Local lMaior     := .T.
Local nQtdeDias  := 0
Local lVincAnd   := SuperGetMV('MV_JVINCAF',, '2') == '1'

FWFormCommit(oModelNTA)
NTA->( dbSeek( xFilial( 'NTA' )  + FwFldGet( 'NTA_COD' ) ) )

	If nOpc == 3 .Or. nOpc == 4

		//--------------------------------------------------------------
		// Verifica	recursividade na configuração
		//--------------------------------------------------------------
		If Empty( FwFldGet( 'NTA_CFLWPP' ) )
			lRet := JA106TIPOP( FwFldGet( 'NTA_CTIPO' ) )
		EndIf

		If lRet
			//--------------------------------------------------------------
			// Verifica	a inclusão / alteração de follow-ups de configuração
			// automática ou intervenção de usuário
			//--------------------------------------------------------------
			If nOpc == 3

				NQS->( dbSetOrder( 1 ) )
				If NQS->( dbSeek( xFilial( 'NQS' ) + FwFldGet( 'NTA_CTIPO' ) ) )
					//-------------------------------------------------
					//Verifica configuração para sugestão de andamento
					//-------------------------------------------------
					If NQS->NQS_SUGERE == '1'

						If ApMsgYesNo(STR0034)
							JA106SETXV( { NQS->NQS_DESCRI, NQS->NQS_CSUGES, FwFldGet( 'NTA_DTFLWP' ), FwFldGet( 'NTA_HORA' ),;
							FwFldGet( 'NTA_DESC' ), FwFldGet( 'NTA_CAJURI' ) } )

							FWExecView(STR0003,'JURA100',3,,{||lRet := .T., lRet})
							JA106CLEXV()
						EndIf
					EndIf

				EndIf

				/*o usuário respondendo sim ou não, zeramos o valor da variável para
				que futuros andammentos não venham com o valor do código do follow up
				preenchido*/
				JA106SetCf('')

				JA106GFLWP(FwFldGet( 'NTA_CAJURI' ) , FwFldGet( 'NTA_COD' ), FwFldGet( 'NTA_DTFLWP' ), FwFldGet( 'NTA_CTIPO' ),;
				FwFldGet( 'NTA_CFLWPP' )	)

			ElseIf nOpc == 4 .And. oModelNTA:IsFieldUpdated('NTAMASTER','NTA_DTFLWP')

				If FwFldGet( 'NTA_DTFLWP' ) > dDtFlwpOld
					nQtdeDias := FwFldGet( 'NTA_DTFLWP' ) - dDtFlwpOld

				Else
					nQtdeDias := dDtFlwpOld - FwFldGet( 'NTA_DTFLWP' )
					lMaior    := .F.
				EndIf

				JA106ALTFP(FwFldGet( 'NTA_COD' ), nQtdeDias, lMaior , .F.)

			EndIf

			//Vínculo de andamento e follow-up
			If lRet .And. lVincAnd
				JA100SetCa('')
			EndIf
		EndIf
	EndIf

RestArea( aAreaNQS )
RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA106TIPOP
Verifica se o tipo de follow-up está configurado com recursividade
Uso no cadastro de Follow-ups.

@param 	cTipoPai  	Código do tipo de follow-up
@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 10/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA106TIPOP(cTipoPai)
Local lRet     := .T.

aTipoFW := {} // Array para controlar a  recursividade das chamadas de tipo de follow-up

aAdd( aTipoFW, cTipoPai )
lRet := JA106VTIPO(cTipoPai)
aTipoFW := {}

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA106VTIPO
Valida o tipo de follow-up se possui configuração de follow-up padrão
com recursividade
Uso no cadastro de Follow-ups.

@param 	cTipoPai  	Código do tipo de follow-up
@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 10/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA106VTIPO(cTipoPai)
Local lRet     := .T.
Local aArea    := GetArea()
Local aAreaNVD := NVD->( GetArea() )
Local aAreaNRT := NRT->( GetArea() )
Local nPos     := 0
Local nAt      := 0

NVD->( dbSetOrder( 1 ) )
NVD->( dbSeek( xFilial( 'NVD' ) + cTipoPai ) )

While !NVD->( EOF() ) .And. xFilial( 'NVD' ) + cTipoPai == NVD->NVD_FILIAL + NVD->NVD_CTIPOF

	NRT->( dbSetOrder( 1 ) )

	If NRT->( dbSeek( xFilial( 'NRT' ) + NVD->NVD_CTFPAD) )

		If ( nAt := aScan( aTipoFW, NRT->NRT_CTIPOF) ) > 0

			lRet := .F.
			JurMsgErro( STR0032 )
			Exit

		EndIf

		aAdd( aTipoFW, NRT->NRT_CTIPOF )

		nPos := Len( aTipoFW )

		If !JA106VTIPO(NRT->NRT_CTIPOF)
		    lRet := .F.
		    Exit
        EndIf

        aDel( aTipoFW, nPos  )

	EndIf

	NVD->( dbSkip() )

End

RestArea( aAreaNVD )
RestArea( aAreaNRT )
RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA106NRR
Monta a query de responsáveis do follow-up padrão
Uso no cadastro de Follow-up.

@Return cFwPadrao   Código de Follow-up Padrão
@Return cQuery	 	Query montada

@author Juliana Iwayama Velho
@since 08/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA106NRR(cFwPadrao)
Local cQuery  := ""

cQuery := "SELECT NRR.NRR_CPART, RD0.RD0_SIGLA NRR_SIGLA  "
cQuery += "FROM " + RetSqlName( "NRR" ) + " NRR, "+ RetSqlName( "RD0" ) + " RD0 "
cQuery += "WHERE NRR_FILIAL = '" + xFilial( "NRR" ) + "' "
cQuery += "  AND RD0.D_E_L_E_T_ = ' ' "
cQuery += "  AND RD0.RD0_FILIAL = '" + xFilial( "RD0" ) + "' "
cQuery += "  AND NRR.NRR_CFOLWP = '" +cFwPadrao+ "' "
cQuery += "  AND NRR.D_E_L_E_T_ = ' ' "
cQuery += "  AND NRR.NRR_CPART  = RD0.RD0_CODIGO"

Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR106REAG
Verifica se um follow-up pendente foi reagendado
Uso na Legenda do cadastro de Follow-up.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 20/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR106REAG()
Local lRet := .F.

lRet := Posicione('NQN',1,xFilial('NQN')+NTA->NTA_CRESUL,'NQN_TIPO') == '1' .AND. ;
		NTA->NTA_DTFLWP >= DATE() .AND. NTA->NTA_REAGEN == '1'

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR106PEN
Verifica se um follow-up pendente não foi reagendado, ou seja, está em
andamento
Uso na Legenda do cadastro de Follow-up.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 20/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR106PEN()
Local lRet := .F.

lRet:= Posicione('NQN',1,xFilial('NQN')+NTA->NTA_CRESUL,'NQN_TIPO') == '1' .AND. ;
NTA->NTA_DTFLWP >= DATE() .AND. NTA->NTA_REAGEN == '2'

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA106CAJUR
Verifica o preenchimento do campo de código de assunto jurídico
Uso no cadastro de Follow-up.

@Return cRet	 	Código do assunto jurídico

@author Juliana Iwayama Velho
@since 06/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA106CAJUR()
Local cRet := ''
Local aVar := {}

/*
If IsInCallStack( 'JURA095' ) .Or. IsInCallStack( 'JURA162' )

	cRet := If (!Empty(M->NSZ_COD),M->NSZ_COD,NSZ->NSZ_COD)
*/

If IsInCallStack('JURA100COM')
	cRet := NT4->NT4_CAJURI
ElseIf IsInCallStack('JA106GFWIU')
	aVar := JURGETXVAR()
	If aVar <> NIL
		cRet:= aVar[13]
	EndIf
ElseIf IsInCallStack('JURA162') .And. !Empty(M->NSZ_COD) 
	cRet := M->NSZ_COD
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA106CFPAI
Verifica o preenchimento do campo de código de followup pai
Uso no cadastro de Follow-up.

@Return cRet	 	Código do follow-up pai

@author Juliana Iwayama Velho
@since 06/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA106CFPAI()
Local cRet := ''
Local aVar := {}
If IsInCallStack('JA106GFWIU')

//	If !IsInCallStack('JURA100COM')
		aVar := JURGETXVAR()
		If aVar <> NIL
			cRet:= aVar[14]
		EndIf
//	EndIf

EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA106SETXV
Guarda os valores do array de sugestão de campos de follow-up para o
andamento
Uso Follow-up.

@Param xConteudo	 	Array de valores

@author Juliana Iwayama Velho
@since 20/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA106SETXV( xConteudo )
	xVarSugFw := xConteudo
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JA106GETXV
Retorna o valor guardado na variável
Uso Geral.

@Return xVarSugFw	 	Conteúdo de valores

@author Juliana Iwayama Velho
@since 20/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA106GETXV()
Return xVarSugFw

//-------------------------------------------------------------------
/*/{Protheus.doc} JA106CLEXV
Limpa o conteúdo da variavel
Uso Geral.

@author Juliana Iwayama Velho
@since 20/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA106CLEXV()
	xVarSugFw := NIL
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JA106INCPS
Verifica se os campos devem ser preenchidos ao entrar na tela. Utilização
desta rotina ao invés de inicializador padrão em cada campo
Uso no cadastro de Follow-ups.

@param 	oModel  	Model a ser verificado
@sample

@author Juliana Iwayama Velho
@since 17/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA106INCPS(oModel)
Local aArea  := GetArea()
Local nOpc   := oModel:GetOperation()

If nOpc == 3

	oModel:SetValue("NTAMASTER",'NTA_DTFLWP',JUR106SGDT())
	oModel:SetValue("NTAMASTER",'NTA_HORA'  ,JUR106SGHO())
	oModel:SetValue("NTAMASTER",'NTA_CTIPO' ,JUR106SGTF())
	oModel:SetValue("NTAMASTER",'NTA_DURACA',JUR106SGDU())
	oModel:SetValue("NTAMASTER",'NTA_CPREPO',JUR106SGPR())
	oModel:SetValue("NTAMASTER",'NTA_CRESUL',JURA106R( 'NTA_CRESUL' , nOpc))
	oModel:SetValue("NTAMASTER",'NTA_CATO'  ,JUR106SGAT())
	oModel:SetValue("NTAMASTER",'NTA_CFASE' ,JUR106SGFS())
	oModel:SetValue("NTAMASTER",'NTA_DESC'  ,JUR106SGDE())
	oModel:SetValue("NTAMASTER",'NTA_CFLWPP',JA106CFPAI())
	JUR106SGRP(oModel)
	oModel:SetValue("NTAMASTER",'NTA_CANDAM',JA100GetCa())
EndIf

RestArea( aArea )

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JA106SetCf
Guarda o valor do código do follow-up inserido pela sugestão de andamento

@Param xConteudo	 	Código do follow-up

@author Juliana Iwayama Velho
@since 08/08/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA106SetCf( xConteudo )
	xVarCodFw := xConteudo
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JA106GetCf
Retorna o valor guardado na variável
Uso Geral.

@Return xVarCodFw	 	Código do follow-up

@author Juliana Iwayama Velho
@since 08/08/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA106GetCf()
Return xVarCodFw

//-------------------------------------------------------------------
/*/{Protheus.doc} JA106VincA
Verifica o vínculo de andamento ao follow-up

@param 	cCodAnd  	Código do andamento
@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 22/08/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA106VincA(nVez,cCod,cCodPai,dData,cHoras,cTipo)
Local lRet     := .T.
Local dDtAnd   := ctod('')
Local cCodAto  := ''
Local cDesAto  := ''
Local cCodAnd  := ''
Local dDtFw    := ctod('')
Local cHrsFw   := ''
Local cTipoFw  := ''
Local cDesTipo := ''
Local lMsg     := .T.
Local cCodProx := ''
Local lApaga   := .F.

Default dData     := ctod('')
Default cHoras    := ''
Default cTipo     := ''

If !Empty(cCod)
	cCodAnd:= Posicione('NT4', 5 , xFilial('NT4') + cCod, 'NT4_COD')
EndIf

If Empty(cCodAnd)
  cCodAnd :=  JACodAnd(cCod)
Endif

If nVez = 2
    cCodAnd:= Posicione('NTA', 1 , xFilial('NTA') + cCod, 'NTA_CANDAM')
    If Empty(cCodAnd)
		cCodAnd := cCodPai
	EndIf
ElseIf cCodAnd == JA100GetCa()
	cCodAnd := ''
EndIf

If !Empty(cCodAnd)
	DbSelectArea("NT4")
	NT4->( dbSetOrder( 1 ) )
	If NT4->( dbSeek( xFilial( 'NT4' ) + cCodAnd ) )
		dDtAnd    := Posicione('NT4', 1 , xFilial('NT4') + cCodAnd, 'NT4_DTANDA'       )
		cCodAto   := Posicione('NT4', 1 , xFilial('NT4') + cCodAnd, 'NT4_CATO'         )
		cDesAto   := AllTrim(Posicione('NRO', 1 , xFilial('NRO') + cCodAto, 'NRO_DESC'))

		If Empty(cCod)
			cCod  := Posicione('NTA', 5 , xFilial('NTA') + cCodAnd, 'NTA_COD')
		EndIf

		dDtFw:= Posicione('NTA', 1 , xFilial('NTA') + cCod, 'NTA_DTFLWP')
		If Empty(dDtFw)
			dDtFw := dData
		EndIf

		cHrsFw:= Posicione('NTA', 1 , xFilial('NTA') + cCod, 'NTA_HORA')
		If Empty(cHrsFw)
			cHrsFw := cHoras
		EndIf

		cTipoFw:= Posicione('NTA', 1 , xFilial('NTA') + cCod, 'NTA_CTIPO')
		If Empty(cTipoFw)
			cTipoFw := cTipo
		EndIf

		cDesTipo := AllTrim(Posicione('NQS', 1 , xFilial('NQS') + cTipoFw, 'NQS_DESC'))

		If lMsg
		    If !Empty(NT4->NT4_CFWLP)
		    	cCodProx:= NT4->NT4_CFWLP
		    Else
		        cCodProx := cCod
		    EndIf

			If nVez == 1
				If Empty(Posicione('NTA', 5 , xFilial('NTA') + cCodAnd, 'NTA_COD'))
					lApaga  := .T.
				EndIf
			Else
				If Empty(Posicione('NT4', 5 , xFilial('NT4') + cCodProx, 'NT4_COD'))
					lApaga  := .T.
				EndIf
			EndIf

			If ApMsgYesNo(STR0036+cCod+', '+STR0039+DTOC(dDtFw)+', '+STR0040+cHrsFw+', '+STR0043+AllTrim(cDesTipo)+STR0041+cCodAnd+', '+STR0039+DTOC(dDtAnd)+', '+STR0037+AllTrim(cDesAto)+STR0042)
				DbSelectArea("NT4")
				NT4->( dbSetOrder( 1 ) )
				If NT4->( dbSeek( xFilial( 'NT4' ) + cCodAnd ) )
					Reclock( 'NT4', .F. )
					dbDelete()
					MsUnlock()
					lRet := DELETED()
				EndIf

			Else
				If nVez == 1
					If Empty(Posicione('NTA', 5 , xFilial('NTA') + cCodAnd, 'NTA_COD'))
						lApaga  := .T.
					EndIf
				Else
					If Empty(Posicione('NT4', 5 , xFilial('NT4') + cCodProx, 'NT4_COD'))
						lApaga  := .T.
					EndIf

					If cCod == JA106GetCf() .And. !Empty(NTA->NTA_CANDAM)
						Reclock( 'NTA', .F. )
						NTA->NTA_CANDAM := ''
						MsUnlock()
					EndIf

				EndIf
				If !Empty(cCodAnd)
					DbSelectArea("NT4")
					NT4->( dbSetOrder( 1 ) )
					If NT4->( dbSeek( xFilial( 'NT4' ) + cCodAnd ) )
						Reclock( 'NT4', .F. )
						NT4->NT4_CFWLP := ''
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

			If cCodProx == JA106GetCf()
				cCodProx := ''
			EndIf
			lRet := JA100VincF(nVez,cCodAnd,cCodProx,dDtAnd,cCodAto)
		EndIf

	EndIf
EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JACodAnd
Verifica o vínculo de andamento ao follow-up
@param 	cCodAnd  	Código do andamento
@Return lRet	 	.T./.F. As informações são válidas ou não

@author Clóvis Eduardo Teixeira
@since 22/08/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JACodAnd(cCodFw)
Local aArea     := GetArea()
Local cAliasQry := GetNextAlias()
Local cCodAnd   := ''

	BeginSql Alias cAliasQry

		SELECT NT4.NT4_COD
		  FROM %Table:NT4% NT4
		 WHERE NT4.NT4_CFWLP  = %Exp:cCodFW%
		   AND NT4.NT4_FILIAL = %xFilial:NT4%
		   AND NT4.%notDel%
	EndSql

dbSelectArea(cAliasQry)
(cAliasQry)->(DbgoTop())

IF !(cAliasQry)->(EOF())
  cCodAnd := (cAliasQry)->NT4_COD
Endif

(cAliasQry)->(dbCloseArea())

RestArea(aArea)

Return cCodAnd