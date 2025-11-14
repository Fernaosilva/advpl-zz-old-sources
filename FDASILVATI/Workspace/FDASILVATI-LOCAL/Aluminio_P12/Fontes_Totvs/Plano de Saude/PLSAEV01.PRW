#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "PLSAEV01.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLSEVREA   ºAutor  ³Microsiga         º Data ³  08/07/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cadastro de Reajuste Manual  		                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SEGMENTO SAUDE VERSAO 11.5                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PLSAEV01(cCodOpe, cCodTDE, cCodPad)
	Local oBrowse
	Private aRotina   := MenuDef()
	Private cCodTab    := ""

	oBrowse := FWmBrowse():New()
	oBrowse:SetAlias( 'BO1' )
	oBrowse:SetDescription( STR0001) //"Reajuste Manual"
	oBrowse:SetFilterDefault("BO1_FILIAL == '" + xFilial("BO1") + "' .AND. BO1_CODTDE == " + cCodOpe+cCodTDE )
	oBrowse:Activate()

Return( NIL )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLSEVREA   ºAutor  ³Microsiga         º Data ³  08/07/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Menu da Rotina				  		                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SEGMENTO SAUDE VERSAO 11.5                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MenuDef()
	Private aRotina := {}

	aAdd( aRotina, {STR0002 , 	'PesqBrw'         , 0, 1, 0, .T. } ) //'Pesquisar'
	aAdd( aRotina, {STR0003 , 	'VIEWDEF.PLSAEV01', 0, 2, 0, NIL } ) //'Visualizar'
	aAdd( aRotina, {STR0004 , 	'VIEWDEF.PLSAEV01', 0, 3, 0, NIL } ) //'Incluir'
	aAdd( aRotina, {STR0005 , 	'VIEWDEF.PLSAEV01', 0, 4, 0, NIL } ) //'Alterar'
	aAdd( aRotina, {STR0006 , 	'VIEWDEF.PLSAEV01', 0, 5, 0, NIL } ) //'Excluir'
	aAdd( aRotina, {STR0007 , 	'VIEWDEF.PLSAEV01', 0, 8, 0, NIL } ) //'Imprimir'
	aAdd( aRotina, {STR0009 ,	'PLSGRVREA()'		 , 0, 9, 0, NIL } ) //'Aplicar Reajuste'

Return aRotina

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLSEVREA   ºAutor  ³Microsiga         º Data ³  08/07/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funçao ModelDef				 		                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SEGMENTO SAUDE VERSAO 11.5                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ModelDef()
	// Cria a estrutura a ser usada no Modelo de Dados

	Local oStruBO1 := FWFormStruct( 1, 'BO1', , )
	Local oStruBO2 := FWFormStruct( 1, 'BO2', , )

	// Cria o objeto do Modelo de Dados
	oModel := MPFormModel():New( STR0001, /*bPreValidacao*/, { |oModel| PLSVLDEVI( oModel ) }, /*bCommit*/, /*bCancel*/ ) //"Reajuste Manual"

	// Adiciona ao modelo uma estrutura de formulário de edição por campo
	oModel:AddFields( 'BO1MASTER', NIL, oStruBO1 )

	// Adiciona ao modelo uma estrutura de formulário de edição por grid
	oModel:AddGrid( 'BO2DETAIL', 'BO1MASTER', oStruBO2, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )

	// Faz relaciomaneto entre os compomentes do model
	oModel:SetRelation( 'BO2DETAIL', { { 'BO2_FILIAL', 'xFilial( "BO2" ) ' } , { 'BO2_CODIGO', 'BO1_CODIGO' } } ,  BO2->( IndexKey( 1 ) ) )

	// Adiciona a descricao do Componente do Modelo de Dados
	oModel:GetModel( 'BO1MASTER' ):SetDescription( STR0001 ) //"Reajuste Manual"

	// Adiciona a descricao do Modelo de Dados
	oModel:SetDescription( STR0001 ) //"Reajuste Manual"

	//Valida se existem codigos duplicados no aCols
	oModel:GetModel('BO2DETAIL'):SetUniqueLine({'BO2_PROCIN'})
	oModel:GetModel('BO2DETAIL'):SetUniqueLine({'BO2_PROCFI'})

Return oModel

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLSEVREA   ºAutor  ³Microsiga         º Data ³  08/07/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funçao ViewDef				  		                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SEGMENTO SAUDE VERSAO 11.5                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ViewDef()

	// Cria a estrutura a ser usada na View
	Local oStruBO2 := FWFormStruct( 2, 'BO2' )

	// Cria a estrutura a ser usada na View
	Local oModel   := FWLoadModel( 'PLSAEV01' )
	Local oStruBO1 := FWFormStruct( 2, 'BO1' )
	Local oView    := FWFormView():New()

	// Define qual o Modelo de dados será utilizado
	oView:SetModel( oModel )

	//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
	oView:AddField( 'VIEW_BO1' , oStruBO1, 'BO1MASTER'   )

	//Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
	oView:AddGrid(  'VIEW_BO2' , oStruBO2, 'BO2DETAIL'   )

	// Criar "box" horizontal para receber algum elemento da view
	oView:CreateHorizontalBox( 'GERAL', 50 )
	oView:CreateHorizontalBox( 'GRID', 50 )

	// Cria Folder na view
	//oView:CreateFolder( 'PASTA', 'GRID' )

	//oView:AddSheet( 'PASTA', "ABABO2", 'Interação Negativa'  )

	// Relaciona o ID da View com o "box" para exibicao
	oView:SetOwnerView( 'VIEW_BO1' , 'GERAL'  )
	oView:SetOwnerView( 'VIEW_BO2' , 'GRID'  )

	oView:EnableTitleView( 'VIEW_BO2' )

	// Define campos que terao Auto Incremento
	oView:AddIncrementField( 'VIEW_BO2', 'BO2_ITEM' )

Return oView

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLSEVREA   ºAutor  ³Microsiga         º Data ³  08/07/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validação do X3_WHEN       		                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SEGMENTO SAUDE VERSAO 11.5                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function EV01When()
	Local cCpo    := ReadVar()
	Local lRet    := .F.
	Local nPercen := 0
	Local cIndice := ""
	Local oModel  := FwModelActive()

	If "BO2_INDREA" $ cCpo
		nPercen := oModel:GetValue('BO2DETAIL','BO2_PERCEN')

		If nPercen == 0
			lRet := .T.
		EndIf
	ElseIf "BO2_PERCEN" $ cCpo
		cIndice := oModel:GetValue('BO2DETAIL','BO2_INDREA')

		If Empty(cIndice)
			lRet := .T.
		EndIf
	EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLSEVREA   ºAutor  ³Microsiga         º Data ³  08/07/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funçao para buscar os registros que serão reajustados.     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SEGMENTO SAUDE VERSAO 11.5                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PLSGRVREA()

	Local cSQL			:= ""
	Local nIndice		:= 0
	local lAplicado	:= .F.
	Local lPercen		:= .F.
	Local lIndice		:= .F.
	Local cCodigo		:= BO1->BO1_CODIGO
	Local cCodTDE 	:= BO1->BO1_CODTDE
	Local cCodTab		:= ""
	Local cProIni		:= ""
	Local cProFin		:= ""
	Local cCodPro		:= ""
	Local nRecBd4 	:= 0

	//dbSelecTArea("BO2")
	BO2->(dbSetOrder(1)) //BO2_FILIAL, BO2_CODIGO, BO2_ITEM
	If BO2->(DbSeek(xFilial("BO2")+BO1->BO1_CODIGO))
		While !BO2->(EOF()) .And. BO2->(xFilial("BO2")+BO2->BO2_CODIGO) == BO2->(xFilial("BO2")+BO1->BO1_CODIGO)

			cCodTab := BO2->BO2_CODTAB
			cProIni := BO2->BO2_PROCIN
			cProFin := BO2->BO2_PROCFI

			cSQL := " SELECT BD4_FILIAL, BD4_CODPRO,BD4_CODTAB,BD4_CDPADP,BD4_CODIGO,BD4_VALREF,BD4_PORMED,
			cSQL += " BD4_VLMED,BD4_PERACI,BD4_VIGINI,BD4_VIGFIM,BD4_CODSB1,BD4_CODTES,BD4_CODTPA,BD4_CONSFT,BD4_CODREA, "
			cSQL += " BO1_CODIGO,BO1_INDREA,BO1_PERCEN,BO2_INDREA,BO2_PERCEN,BO1_VIGINI "

			cSQL += " FROM " + RetSQLName("BD4")+" BD4 "

			cSQL += " INNER JOIN "+RetSQLName("BO1")+" BO1 "
			cSQL += " ON BO1_FILIAL  = '"+xFilial("BO1")+"' "
			cSQL += " AND BO1_CODTDE = BD4_CODTAB
			cSQL += " AND BD4_CODTAB = '"+cCodTDE+"' "
			cSQL += " AND BO1.D_E_L_E_T_ <> '*' "

			cSQL += " INNER JOIN "+RetSQLName("BO2")+" BO2 "
			cSQL += " ON BO2_FILIAL  = '"+xFilial("BO2")+"' "
			cSQL += " AND BO2_CODIGO = BO1_CODIGO
			cSQL += " AND BO2_CODIGO = '"+cCodigo+"' "
			cSQL += " AND BD4_CDPADP = BO2_CODTAB
			cSQL += " AND BD4_CDPADP = '"+cCodTab+"' "
			cSQL += " AND BD4_CODPRO >= BO2_PROCIN
			cSQL += " AND BD4_CODPRO <= BO2_PROCFI
			cSQL += " AND BD4_CODPRO >= '"+cProIni+"' "
			cSQL += " AND BD4_CODPRO <= '"+cProFin+"' "
			cSQL += " AND BO2.D_E_L_E_T_ <> '*'

			cSQL += " WHERE BD4_FILIAL = '" + xFilial("BD4") +"' "
			cSQL += " AND BD4_CODIGO = 'REA' "
			cSQL += " AND (BD4_CODREA = '' "
			cSQL += " OR BD4_CODREA <> '"+cCodigo+"' )"

			cSQL += " AND BD4_VIGFIM = '' "
			cSQL += " AND BO1_CODIGO = '"+cCodigo+"' "
			cSQL += " AND BO1_DTAPLI = '' "
			cSQL += " AND BD4.D_E_L_E_T_ <> '*' "

			cSQL += " GROUP BY BD4_FILIAL, BD4_CODPRO,BD4_CODTAB,BD4_CDPADP,BD4_CODIGO,BD4_VALREF,BD4_PORMED,
			cSQL += " BD4_VLMED,BD4_PERACI,BD4_VIGINI,BD4_VIGFIM,BD4_CODSB1,BD4_CODTES,BD4_CODTPA,BD4_CONSFT,BD4_CODREA, "
			cSQL += " BO1_CODIGO,BO1_INDREA,BO1_PERCEN,BO2_INDREA,BO2_PERCEN, BO1_VIGINI "

			cSQL += " ORDER BY BD4_CODPRO "

			If Select("PLSBO2") > 0
				PLSBO2->(DbCloseArea())
			EndIf

			PLSQuery(cSQL,"PLSBO2")

			While !PLSBO2->(EOF())

				If cCodPro <> PLSBO2->BD4_CODPRO
					//dbSelectarea("BD4")
					BD4->(dbSetorder(1))//BD4_FILIAL, BD4_CODTAB, BD4_CDPADP, BD4_CODPRO, BD4_CODIGO, BD4_VIGINI
					If BD4->(DbSeek(xFilial("BD4")+PLSBO2->BD4_CODTAB+PLSBO2->BD4_CDPADP+PLSBO2->BD4_CODPRO+PLSBO2->BD4_CODIGO+DTOS(PLSBO2->BD4_VIGINI)))
						nRecBd4 := BD4->(RECNO())
					EndIf

					//calculo do reajuste
					If !Empty(PLSBO2->BO2_INDREA)
						lIndice := .T.
						nIndice := PLSBUSIND(PLSBO2->BO2_INDREA,SUBSTR(DTOS(PLSBO2->BO1_VIGINI),1,4),SUBSTR(DTOS(PLSBO2->BO1_VIGINI),5,2))

						If Empty(nIndice)
							MsgAlert(STR0018+ PLSBO2->BD4_CODTAB + STR0019+ PLSBO2->BD4_CDPADP +; //"Não foi encontrado o Indice de Reajuste para a TDE - "  ###  " Tabela Padrão - "  
							STR0020 + PLSBO2->BD4_CODPRO + STR0021 + PLSBO2->BD4_CODIGO) //" Procedimento - "  ### " Un. Med. Valor - "  
						EndIf
					ElseIf !Empty(PLSBO2->BO2_PERCEN)
						lPercen := .T.

					ElseIf !Empty(PLSBO2->BO1_INDREA)
						lIndice := .T.
						nIndice := PLSBUSIND(PLSBO2->BO1_INDREA,SUBSTR(DTOS(PLSBO2->BO1_VIGINI),1,4),SUBSTR(DTOS(PLSBO2->BO1_VIGINI),5,2))

						If Empty(nIndice)
							MsgAlert(STR0018+ PLSBO2->BD4_CODTAB + STR0019 + PLSBO2->BD4_CDPADP +; //"Não foi encontrado o Indice de Reajuste para a TDE - "  ###" Tabela Padrão - " 
							STR0020 + PLSBO2->BD4_CODPRO + STR0021 + PLSBO2->BD4_CODIGO) //" Procedimento - " ### " Un. Med. Valor - " 
						EndIf

					ElseIf !Empty(PLSBO2->BO1_PERCEN)
						lPercen := .T.
					EndIf

					If lPercen
						lIndice := .F.
					EndIf

					If (lIndice .And. nIndice > 0) .Or. (!lIndice .And. lPercen)
						RecLock("BD4",.F.)
						BD4->BD4_VIGFIM := dDataBase -1
						MsUnLock()

						RecLock("BD4",.T.)
						BD4->BD4_FILIAL := xFilial("BD4")
						BD4->BD4_CODPRO := PLSBO2->BD4_CODPRO
						BD4->BD4_CODTAB := PLSBO2->BD4_CODTAB
						BD4->BD4_CDPADP := PLSBO2->BD4_CDPADP
						BD4->BD4_CODIGO := PLSBO2->BD4_CODIGO

						//calculo do reajuste
						If !Empty(PLSBO2->BO2_INDREA)
							BD4->BD4_VALREF := (((PLSBO2->BD4_VALREF * nIndice)/100)+PLSBO2->BD4_VALREF)
						ElseIf !Empty(PLSBO2->BO2_PERCEN)
							BD4->BD4_VALREF := (((PLSBO2->BD4_VALREF * PLSBO2->BO2_PERCEN)/100)+PLSBO2->BD4_VALREF)
						ElseIf !Empty(PLSBO2->BO1_INDREA)
							BD4->BD4_VALREF := (((PLSBO2->BD4_VALREF * nIndice)/100)+PLSBO2->BD4_VALREF)
						ElseIf !Empty(PLSBO2->BO1_PERCEN)
							BD4->BD4_VALREF := (((PLSBO2->BD4_VALREF * PLSBO2->BO1_PERCEN)/100)+PLSBO2->BD4_VALREF)
						EndIf

						BD4->BD4_PORMED := PLSBO2->BD4_PORMED
						BD4->BD4_VLMED  := PLSBO2->BD4_VLMED
						BD4->BD4_PERACI := PLSBO2->BD4_PERACI
						BD4->BD4_VIGINI := dDataBase
						BD4->BD4_CODSB1 := PLSBO2->BD4_CODSB1
						BD4->BD4_CODTES := PLSBO2->BD4_CODTES
						BD4->BD4_CODTPA := PLSBO2->BD4_CODTPA
						BD4->BD4_CONSFT := PLSBO2->BD4_CONSFT
						BD4->BD4_CODREA := PLSBO2->BO1_CODIGO
						BD4->BD4_REGANT := nRecBd4
						MsUnLock()

						lAplicado := .T.

					EndIf

					lIndice := .F.
					lPercen := .F.
					cCodPro :=  PLSBO2->BD4_CODPRO
				EndIf

				PLSBO2->(dbSkip())
			EndDo

			BO2->(dbSkip())
		EndDo
	EndIf

	If lAplicado
		//dbSelectArea("PLSBO2")
		//PLSBO2->(dbGoTop())
		//If !PLSBO2->(EOF())
		//dbSelectarea("BO1")
		BO1->(dbSetorder(1))//BO1_FILIAL, BO1_CODIGO
		If BO1->(DbSeek(xFilial("BO1")+cCodigo))
			RecLock("BO1",.F.)
			BO1->BO1_DTAPLI := dDataBase
			MsUnLock()
		EndIf
		//EndIf

		MsgInfo(STR0010) //"Reajuste Aplicado com Sucesso!"
	Else
		MsgInfo(STR0011) //"Reajuste Não foi Aplicado, verifique as configurações!"
	EndIf

	If Select("PLSBO2") > 0
		PLSBO2->(DbCloseArea())
	EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLSEVREA   ºAutor  ³Microsiga         º Data ³  08/07/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função para validaçoes apos clicar no confirmar.           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SEGMENTO SAUDE VERSAO 11.5                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PLSVLDEVI(oModel)
	Local lRet			:= .T.
	Local nOperation 	:= oModel:GetOperation()
	Local aHeadBO2	:= {}
	Local aColsBO2	:= {}
	Local nPosDado	:= 0
	Local nI			:= 0

	If nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE //Inclusão ou Alteração
		aHeadBO2 := oModel:getModel("BO2DETAIL"):aHeader
		aColsBO2 := oModel:getModel("BO2DETAIL"):aCols
		nPosInd  := Ascan(aHeadBO2,{ |x| x[2] == "BO2_INDREA"})
		nPosPerc := Ascan(aHeadBO2,{ |x| x[2] == "BO2_PERCEN"})

		If Empty(M->BO1_INDREA) .And. M->BO1_PERCEN == 0
			For nI := 1 To Len(aColsBO2)
				If 	nPosInd > 0 .And. Empty(aColsBO2[nI][nPosInd])
					If 	nPosPerc > 0 .And. aColsBO2[nI][nPosPerc] == 0
						HELP(,, STR0012,, STR0013 + cValToChar(ni) + STR0014, 1, 0) //'Atenção'###"Informe um Indice de Reajuste ou Percentual na linha"### " do Grid!"
						lRet := .F.
					EndIf
				EndIf
			Next nI
		EndIf
	EndIf

	If nOperation == MODEL_OPERATION_DELETE
		If !Empty(BO1->BO1_DTAPLI)
			//HELP(,, 'Atenção',, "Esta Regra de Reajuste já foi aplicada, não será permitido excluí-la.", 1, 0)
			//lRet := .F.
			cSQL := " SELECT R_E_C_N_O_ nRec "
			cSQL += " FROM " + RetSQLName("BD4")+" BD4 "
			cSQL += " WHERE BD4_FILIAL = '" + xFilial("BD4") +"' "
			cSQL += " AND BD4_CODREA = " + BO1->BO1_CODIGO
			cSQL += " AND BD4.D_E_L_E_T_ <> '*' "

			If Select("PLSBD4") > 0
				PLSBD4->(DbCloseArea())
			EndIf

			PLSQuery(cSQL,"PLSBD4")

			While !PLSBD4->(EOF())
				//DbSelectArea("BD4")
				BD4->(DbGoTo(PLSBD4->nRec))

				nRecno := BD4->BD4_REGANT

				BD4->(RecLock("BD4",.F.))
				BD4->(DbDelete())
				BD4->(MsUnLock())

				BD4->(DbGoTo(nRecno))

				BD4->(RecLock("BD4",.F.))
				BD4->BD4_VIGFIM := CTOD(" / / ")
				BD4->(MsUnLock())
				PLSBD4->(dbSkip())
			EndDo

			If Select("PLSBD4") > 0
				PLSBD4->(DbCloseArea())
			EndIf
		EndIf
	EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PlsEViVld  ºAutor  ³Microsiga         º Data ³  08/07/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função para validaçoes de campos.					           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SEGMENTO SAUDE VERSAO 11.5                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PlsEVVld01()
Local cCpo    := ReadVar()
Local lRet    := .T.
Local cCodTab := ""
Local cProIni := ""
Local cProFin := ""
Local cTabPad := ""
Local oModel  := FwModelActive()
Local aAreaBBI	:= BBI->(GetArea())

aHeadBO2	:= oModel:getModel("BO2DETAIL"):aHeader
aColsBO2	:= oModel:getModel("BO2DETAIL"):aCols
cTabPad 	:= oModel:GetValue('BO2DETAIL','BO2_CODTAB')

If "BO2_PROCIN" $ cCpo
	cProFin := oModel:GetValue('BO2DETAIL','BO2_PROCFI')
	If BR8->(ExistCpo('BR8',cTabPad+M->BO2_PROCIN,1))
		If M->BO2_PROCIN > cProFin .And. !Empty(cProFin)
			HELP('',, '',, STR0015, 1, 0) //"O Valor do campo Proced. De nao pode ser maior do que o valor do campo Proced. Ate!"
			lRet := .F.
		EndIf
	Else
		lRet := .F.
	EndIf

	cCodTab := &(cCpo)

ElseIf "BO2_PROCFI" $ cCpo
	cProIni := oModel:GetValue('BO2DETAIL','BO2_PROCIN')
	If 	BR8->(ExistCpo('BR8',cTabPad+M->BO2_PROCFI,1))
		If M->BO2_PROCFI < cProIni .And. !Empty(cProIni)
			HELP('',, '',, STR0016, 1, 0) //"O Valor do campo Proced. Ate nao pode ser menor do que o valor do campo Proced. De!"
			lRet := .F.
		EndIf
	Else
		lRet := .F.
	EndIf

	cCodTab := &(cCpo)
EndIf

Return lRet