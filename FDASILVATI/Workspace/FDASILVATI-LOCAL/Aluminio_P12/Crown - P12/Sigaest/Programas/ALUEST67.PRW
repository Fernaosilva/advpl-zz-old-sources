#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "TbiConn.CH"
#INCLUDE "MSOLE.CH"

#DEFINE oleWdFormatPDF '17'
#DEFINE oleWdPrintBack


// ##########################################################################################
// Projeto: A013/17 - Laudo de Qualidade
// Modulo : SIGAFAT
// Fonte  : ALUEST67
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 24/04/17 | Andre (MRC)       | Cadastro Laudo Qualidade                   | 363515
// ---------+-------------------+--------------------------------------------+---------------
// 24/11/17 |Alex Borges(MRC)   | Alteração da conexão pela porta do TOP     | 371814
// ---------+-------------------+--------------------------------------------+---------------
// 20/12/17 |Luiz Cesar (MRC)   | Producao data informada                    | 371814
// ---------+-------------------+--------------------------------------------+---------------
// 03/03/18 |Alex Borges(MRC)   | Protheus 12.                               | 362811
// ---------+-------------------+--------------------------------------------+---------------
// 22/03/18 |Eduardo Souza(MRC) | Correção campo ano na chave do ZB5         | 376706
// ---------+-------------------+--------------------------------------------+---------------
// 09/05/18 |Luiz Cesar   (MRC) | Correção validacoes laudo de qualidade     | 378802
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function ALUEST67()

	LOCAL oBrowse

	PRIVATE cArqTrabCB0
	PRIVATE cAliasCB0	:= GetNextAlias()
	PRIVATE cAliasQRY	:= GetNextAlias()

	PRIVATE cDtProdIni	:= CTOD("  /  /  ")
	PRIVATE cHrProdIni	:= ""
	PRIVATE cDtProdFim	:= CTOD("  /  /  ")
	PRIVATE cHrProdFim	:= ""

	//Instanciamento da Classe de Browse
	oBrowse := FWMBrowse():New()

	//Definição da tabela do Browse
	oBrowse:SetAlias("ZB4")

	//Definição do título do browser
	oBrowse:SetDescription("Manutenção do Laudo de Qualidade")

	//Definição da legenda
	oBrowse:AddLegend("ZB4_OK = '1'", "GREEN"	, "Laudo Valido")
	oBrowse:AddLegend("ZB4_OK = '2'", "RED"		, "Laudo Inconsistente")

	//Definição de filtro padrão
	//oBrowse:SetFilterDefault("ZB4_ANO == '" + Year2Str( dDataBase ) + "'" )

	oBrowse:Activate()

Return NIL



// ##########################################################################################
// Projeto: A013/17 - Laudo de Qualidade
// Modulo : SIGAFAT
// Fonte  : MenuDef
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 24/04/17 | Andre (MRC)       | Funcao para definição de opções do menu    | 363515
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function MenuDef()

	LOCAL aRotina := {}

	ADD OPTION aRotina TITLE "Visualizar"		ACTION "VIEWDEF.ALUEST67"	OPERATION 2 ACCESS 0

	If GetMV("CE_HABINC")
		ADD OPTION aRotina TITLE "Incluir"    	ACTION "VIEWDEF.ALUEST67" 	OPERATION 3 ACCESS 0
	Endif

	ADD OPTION aRotina TITLE "Alterar"    		ACTION "VIEWDEF.ALUEST67"	OPERATION 4 ACCESS 0
	ADD OPTION aRotina TITLE "Excluir"    		ACTION "VIEWDEF.ALUEST67"	OPERATION 5 ACCESS 0
	ADD OPTION aRotina TITLE "Copiar" 			Action "VIEWDEF.ALUEST67"	OPERATION 9 ACCESS 0

	ADD OPTION aRotina TITLE "Gera Laudo"		ACTION "U_fLaudoManual()"	OPERATION 3 ACCESS 0
	ADD OPTION aRotina TITLE "Imp. Laudo"		ACTION "U_fImpLaudo()"		OPERATION 3 ACCESS 0

Return aRotina



// ##########################################################################################
// Projeto: A013/17 - Laudo de Qualidade
// Modulo : SIGAFAT
// Fonte  : ModelDef
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-----------------MPFormModel------------------------------------+---------------
// 24/04/17 | Andre (MRC)       | Funcao para criação de definicao de modelo | 363515
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function ModelDef()

	LOCAL oModel
	LOCAL oStruZB4 := FWFormStruct( 1, "ZB4", /*bAvalCampo*/, /*lViewUsado*/ )
	LOCAL oStruZB5 := FWFormStruct( 1, "ZB5", /*bAvalCampo*/, /*lViewUsado*/ )

	oModel := MPFormModel():New("ModelDef_MVC", /*bPreValidacao*/, { |oMdl| fGrvZB4( oMdl ) } /*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

	oModel:AddFields("ZB4MASTER", /*cOwner*/, oStruZB4 )
	oModel:AddGrid("ZB5DETAIL", "ZB4MASTER", oStruZB5, /*bLinePre*/, /*bLinePosMPFormModelVal*/, /*bPosVal*/, /*BLoad*/ )

	// Faz relaciomaneto entre os compomentes do model
	oModel:SetRelation("ZB5DETAIL", { { "ZB5_FILIAL", 'xFilial("ZB5")' }, { "ZB5_LAUDO", "ZB4_LAUDO" },{"ZB5_ANO","ZB4_ANO"} }, ZB5->( IndexKey( 3 ) ) )

	oModel:SetPrimaryKey( { "ZB4_FILIAL", "ZB4_LAUDO", "ZB4_ANO" } )

	// Liga o controle de nao repeticao de linha
	oModel:GetModel("ZB5DETAIL"):SetUniqueLine( {"ZB5_FILIAL", "ZB5_LAUDO", "ZB5_ANO", "ZB5_CODIGO" } )

	// Determina se é opcional a inserção de detalhes da devolução
	oModel:GetModel("ZB5DETAIL"):SetOptional( .F. )

	// Adiciona a descricao do Modelo de Dados
	oModel:SetDescription("Manutenção do Laudo de Qualidade")

	oModel:GetModel("ZB4MASTER"):SetDescription("Laudo de Qualidade")

	oModel:GetModel("ZB5DETAIL"):SetDescription("Item do Laudo de Qualidade")

	// Verificar se pode Excluir
	oModel:SetVldActive( { | oModel | fVldModel( oModel ) } )

Return oModel



// ##########################################################################################
// Projeto: A013/17 - Laudo de Qualidade
// Modulo : SIGAFAT
// Fonte  : ViewDef
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 24/04/17 | Andre (MRC)       | Funcao para criação de definicao de visual.| 363515
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function ViewDef()

	LOCAL oView
	LOCAL oModelVd	:= ModelDef()
	LOCAL oStruZB4	:= FWFormStruct( 2, "ZB4" )
	LOCAL oStruZB5	:= FWFormStruct( 2, "ZB5" )

	// Cria o objeto de View
	oView := FWFormView():New()
	oView:SetModel( oModelVd )

	//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
	oView:AddField("VIEW_ZB4", oStruZB4, "ZB4MASTER" )
	oView:AddGrid("VIEW_ZB5", oStruZB5, "ZB5DETAIL" )

	//Remove os campos que não devem aparecer na janela
	oStruZB4:RemoveField("ZB4_FILIAL")
	oStruZB4:RemoveField("ZB4_DTINC")
	oStruZB4:RemoveField("ZB4_TPINCL")

	//Criar um "box" horizontal para receber algum elemento da view
	oView:CreateHorizontalBox("SUPERIOR", 40 )
	oView:CreateHorizontalBox("INFERIOR", 60 )

	//Relaciona o ID da View com o "box" para exibicao
	oView:SetOwnerView("VIEW_ZB4", "SUPERIOR" )
	oView:SetOwnerView("VIEW_ZB5", "INFERIOR" )

	//Adiciona botão de usuário na janela de edição
	oView:AddUserButton("Insere Caract.", 'CLIPS', { |oModel| fAddCaracteristica( oModel ) } )

	//Liga a identificacao do componente
	oView:EnableTitleView("VIEW_ZB5", "Item do Laudo de Qualidade")

    //Força o fechamento da janela na confirmação
    oView:SetCloseOnOk( { || .T. } )

Return oView



// ##########################################################################################
// Projeto: A013/17 - Laudo de Qualidade
// Modulo : SIGAFAT
// Fonte  : fVldModel()
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 24/04/17 | Andre (MRC)       | Funcao para definir se pode excluir item   | 363515
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function fVldModel( oMdl )

	LOCAL nOperation 	:= oMdl:GetOperation()
	LOCAL lRet			:= .T.

	/*
	//VALIDANDO REGRA DE EXCLUSAO
	If nOperation == MODEL_OPERATION_DELETE

		lRet := .F.
		MsgInfo("Exclusão não permitido", "AVISO")

	Endif
	*/

Return( lRet )



// ##########################################################################################
// Projeto: A013/17 - Laudo de Qualidade
// Modulo : SIGAFAT
// Fonte  : fProxLaudo()
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 24/04/17 | Andre (MRC)       | Funcao para definir o proximo numero de    | 363515
//          |                   | laudo de qualidade com base no ano         |
//          |                   | É disparado atraves de Gatilho ZB4_ANO     |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function fProxLaudo( cAno )

	LOCAL cLaudo	:= "000001"
	LOCAL cQuery	:= ""

	If SELECT("TRBQuery") > 0
		dbSelectArea("TRBQuery")
		dbCloseArea()
	Endif

	cQuery  := " SELECT "
	cQuery	+= "     MAX( ZB4_LAUDO ) ZB4_LAUDO"
	cQuery	+= " FROM " + RetSQLName("ZB4") + " ZB4 "
	cQuery	+= " WHERE "
	cQuery	+= "     ZB4.ZB4_FILIAL = '" + xFilial("ZB4") + "'"
	cQuery	+= " AND ZB4.ZB4_ANO    = '" + cAno + "'"
	cQuery	+= " AND ZB4.D_E_L_E_T_ = ' '"
	cQuery	:= ChangeQuery( cQuery )

	MemoWrite("\SYSTEM\QUERY\ALUEST67_A.SQL", cQuery )

	dbUseArea(.T., "TopConn", TCGenQry(, , cQuery), "TRBQuery", .F., .F. )

	dbSelectArea("TRBQuery")

	If !EOF()
		cLaudo := Soma1( TRBQuery->ZB4_LAUDO )
	Endif

	dbSelectArea("TRBQuery")
	dbCloseArea()

Return( cLaudo )



// ##########################################################################################
// Projeto: A013/17 - Laudo de Qualidade
// Modulo : SIGAFAT
// Fonte  : fRetEsp()
// Param  : cParam01 = Codigo do Produto
//        : cParam02 = Define se retorna dados do produto ou chama a função para compor nr. lote
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 24/04/17 | Andre (MRC)       | Funcao para retornar Medida (pol) definido | 363515
//          |                   | no cadastro de volume                      |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function fRetEsp( cParam01, cParam02 )

	LOCAL cRet	:= ""

	If cParam02 = 1

		//Define o valor do campo medida
		dbSelectArea("SB1")
		dbSetOrder( 1 )
		If dbSeek( xFilial("SB1") + cParam01 )
			dbSelectArea("ZZL")
			dbSetOrder( 1 )
			If dbSeek( xFilial("ZZL") + SB1->B1_A_VOLUM )
				cRet := ZZL->ZZL_MEDIDA
			Endif
		Endif

	ElseIf cParam02 = 2

		//FUNCAO PARA COMPOR NUMERO DO LOTE
		cRet := U_fComporLote( , , )

	Endif

Return( cRet )



// ##########################################################################################
// Projeto: A013/17 - Laudo de Qualidade
// Modulo : SIGAFAT
// Fonte  : fAddCaract()
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 24/04/17 | Andre (MRC)       | Funcao para retornar Cadastro de Caract.   | 363515
//          |                   | do Cliente ou CROWN                        |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function fAddCaracteristica( oMdl )

	LOCAL lRet			:= .T.
	LOCAL nOperation 	:= oMdl:GetOperation()

	LOCAL cQuery		:= ""
	LOCAL cPerg			:= "ALUEST67_A"

	LOCAL oModel		:= FWModelActive()

	LOCAL oModelZB4		:= oModel:GetModel("ZB4MASTER")
	LOCAL oModelZB5		:= oModel:GetModel("ZB5DETAIL")

	//CARREGANDO CARACTERISTICA CLIENTE SOMENTE QUANDO PREENCHIDO O CODIGO DO PRODUTO
	If ( nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE ) .AND. !Empty( oModelZB4:GetValue("ZB4_CODPRO") )

		//Define Caracteristica CLIENTE e não achando, retorna Caracteristica CROWN
		If SELECT("TRBQuery") > 0
			dbSelectArea("TRBQuery")
			dbCloseArea()
		EndIf

		cQuery := ""
		cQuery := " SELECT "
		cQuery += "     B1.B1_COD, "
		cQuery += "     SBM.BM_GRUPO, "
		cQuery += "     B1.B1_A_VOLUM, "
		cQuery += "     PBU.PBU_A_COD, "
		cQuery += "     ACY.ACY_GRPVEN "
		cQuery += " FROM " + RetSQLName("SB1") + " B1, "  + RetSQLName("ZZL") + " ZZL, "
		cQuery +=            RetSQLName("SBM") + " SBM, " + RetSQLName("PBU") + " PBU, "
		cQuery +=            RetSQLName("ACY") + " ACY "
		cQuery += " WHERE "
		cQuery += "     B1.B1_FILIAL   = '" + xFilial("SB1") + "'"
		cQuery += " AND ZZL.ZZL_FILIAL = '" + xFilial("ZZL") + "'"
		cQuery += " AND ACY.ACY_FILIAL = '" + xFilial("ACY") + "'"
		cQuery += " AND SBM.BM_FILIAL  = B1.B1_FILIAL "
		cQuery += " AND PBU.PBU_FILIAL = SBM.BM_FILIAL "
		cQuery += " AND B1.B1_COD      = '" + oModelZB4:GetValue("ZB4_CODPRO") + "'"
		cQuery += " AND ZZL.ZZL_CODIGO = B1.B1_A_VOLUM "
		cQuery += " AND SBM.BM_GRUPO   = B1.B1_GRUPO "
		cQuery += " AND PBU.PBU_A_COD  = SBM.BM_A_SUBG "
		cQuery += " AND ACY.ACY_GRPVEN = B1.B1_A_GRCLI "
		cQuery += " AND B1.D_E_L_E_T_  = ' ' "
		cQuery += " AND SBM.D_E_L_E_T_ = ' ' "
		cQuery += " AND ZZL.D_E_L_E_T_ = ' ' "
		cQuery += " AND PBU.D_E_L_E_T_ = ' ' "
		cQuery += " AND ACY.D_E_L_E_T_ = ' ' "

		cQuery := ChangeQuery( cQuery )
		dbUseArea(.T., "TOPCONN", TcGenQry(, , cQuery ), "TRBQuery", .T., .T.)

		dbSelectArea("TRBQuery")
		If !EOF()
			//RETORNANDO CARACTERISTICAS CLIENTE
			dbSelectArea("ZB9")
			dbSetOrder( 2 )		//volume + tipo bebida + grupo de cliente
			If dbSeek( xFilial("ZB9") + TRBQuery->B1_A_VOLUM + TRBQuery->PBU_A_COD + TRBQuery->ACY_GRPVEN )

				dbSelectArea("ZB1")
				dbSetOrder( 1 )
				If dbSeek( xFilial("ZB1") + ZB9->ZB9_CODIGO )

					//DEFININDO TIPO DE LAUDO E CODIGO ORIGEM
					oModelZB4:SetValue("ZB4_TPCAR"	, "1"				)
					oModelZB4:SetValue("ZB4_TPINCL"	, "1"				)
					oModelZB4:SetValue("ZB4_CODES1"	, ZB9->ZB9_CODIGO	)

					While !EOF() .AND. ZB1->ZB1_CODIGO = ZB9->ZB9_CODIGO

						oModelZB5:SetValue("ZB5_LAUDO"	, oModelZB4:GetValue("ZB4_LAUDO")	)
						oModelZB5:SetValue("ZB5_CODIGO"	, ZB1->ZB1_CODESP					)
						oModelZB5:SetValue("ZB5_UN"		, ZB1->ZB1_UN						)
						oModelZB5:SetValue("ZB5_MEDIA"	, ZB1->ZB1_MEDIA					)
						oModelZB5:SetValue("ZB5_MAXIMA"	, ZB1->ZB1_MAXIMA					)
						oModelZB5:SetValue("ZB5_MINIMO"	, ZB1->ZB1_MINIMO					)
						oModelZB5:SetValue("ZB5_ESPECI"	, ZB1->ZB1_ESPECI					)
						oModelZB5:SetValue("ZB5_AMOSTR"	, 0									)
						oModelZB5:SetValue("ZB5_METODO"	, ZB1->ZB1_METODO					)
						oModelZB5:SetValue("ZB5_ANO"	, oModelZB4:GetValue("ZB4_ANO")  	)

						dbSelectArea("ZB1")
						dbSkip()

						//ADICIONANDO LINHA AO GRID
						If !EOF() .AND. ZB1->ZB1_CODIGO = ZB9->ZB9_CODIGO
							oModelZB5:AddLine()
						Endif

					Enddo
				Endif

			Else
				//RETORNANDO CARACTERISTICAS CROWN (DEFAULT)

				//CARREGANDO PERGUNTA PARA SELECIONAR CODIGO DE CARACTERISTICAS CROWN (DEFAULT)
				If Pergunte(cPerg, .T.)

					dbSelectArea("ZB0")
					dbSetOrder( 1 )
					If dbSeek( xFilial("ZB0") + MV_PAR01 )

						//DEFININDO TIPO DE LAUDO E CODIGO ORIGEM
						oModelZB4:SetValue("ZB4_TPCAR"	, "2"				)
						oModelZB4:SetValue("ZB4_TPINCL"	, "1"				)
						oModelZB4:SetValue("ZB4_CODES2"	, ZB0->ZB0_CODIGO	)

						While !EOF() .AND. ZB0->ZB0_CODIGO = MV_PAR01

							oModelZB5:SetValue("ZB5_LAUDO"	, oModelZB4:GetValue("ZB4_LAUDO")	)
							oModelZB5:SetValue("ZB5_CODIGO"	, ZB0->ZB0_CODESP					)
							oModelZB5:SetValue("ZB5_UN"		, ZB0->ZB0_UN						)
							oModelZB5:SetValue("ZB5_MEDIA"	, ZB0->ZB0_MEDIA					)
							oModelZB5:SetValue("ZB5_MAXIMA"	, ZB0->ZB0_MAXIMA					)
							oModelZB5:SetValue("ZB5_MINIMO"	, ZB0->ZB0_MINIMO					)
							oModelZB5:SetValue("ZB5_ESPECI"	, ZB0->ZB0_ESPECI					)
							oModelZB5:SetValue("ZB5_AMOSTR"	, 0									)
							oModelZB5:SetValue("ZB5_METODO"	, ZB0->ZB0_METODO					)
							oModelZB5:SetValue("ZB5_ANO"	, oModelZB4:GetValue("ZB4_ANO")  	)

							dbSelectArea("ZB0")
							dbSkip()

							//ADICIONANDO LINHA AO GRID
							If !EOF() .AND. ZB0->ZB0_CODIGO = MV_PAR01
								oModelZB5:AddLine()
							Endif

						Enddo

					Else

						lRet := .F.
						MsgInfo("Caracteristica CROWN não encontrado" + CRLF+CRLF + "Contate Depto. Qualidade", "AVISO")

					Endif

				Endif

			Endif

		Endif

	Endif

Return( lRet )



// ##########################################################################################
// Projeto: A013/17 - Laudo de Qualidade
// Modulo : SIGAFAT
// Fonte  : fGrvZB4
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 24/04/17 | Andre (MRC)       | Função para verificar inconsistencia de    | 363515
//                              | dados                                      |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################



STATIC Function fGrvZB4( oMdl )

	LOCAL lRet			:= .T.
	LOCAL nOperation 	:= oMdl:GetOperation()
	LOCAL nCont			:= 0
	LOCAL cAliasVLD		:= ""

	LOCAL oModel		:= FWModelActive()

	LOCAL oModelZB4		:= oModel:GetModel("ZB4MASTER")
	LOCAL oModelZB5		:= oModel:GetModel("ZB5DETAIL")

	LOCAL cCodEs1		:= oModel:GetValue("ZB4MASTER", "ZB4_CODES1" )
	LOCAL cCodEs2		:= oModel:GetValue("ZB4MASTER", "ZB4_CODES2" )

	LOCAL nPosCODIGO	:= AScan( oModelZB5:aHeader, { |x| AllTrim( x[2] ) == "ZB5_CODIGO"	} )
	LOCAL nPosUN		:= AScan( oModelZB5:aHeader, { |x| AllTrim( x[2] ) == "ZB5_UN"		} )
	LOCAL nPosMEDIA		:= AScan( oModelZB5:aHeader, { |x| AllTrim( x[2] ) == "ZB5_MEDIA"	} )
	LOCAL nPosMAXIMA	:= AScan( oModelZB5:aHeader, { |x| AllTrim( x[2] ) == "ZB5_MAXIMA"	} )
	LOCAL nPosMINIMO	:= AScan( oModelZB5:aHeader, { |x| AllTrim( x[2] ) == "ZB5_MINIMO"	} )
	LOCAL nPosESPECI	:= AScan( oModelZB5:aHeader, { |x| AllTrim( x[2] ) == "ZB5_ESPECI"	} )
	LOCAL nPosAMOSTR	:= AScan( oModelZB5:aHeader, { |x| AllTrim( x[2] ) == "ZB5_AMOSTR"	} )
	LOCAL nPosMETODO	:= AScan( oModelZB5:aHeader, { |x| AllTrim( x[2] ) == "ZB5_METODO"	} )

	//VALIDANDO CAMPOS DO GRID
	If nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE

		//VALIDANDO PREENCHIMENTO DOS CAMPOS DO GRID

		For _ncont := 1 TO oModelZB5:Length()
                 
            // Luiz Cesar - chamado 378802 - 09/05/2018 - avançar itens e fazer validacoes
            oModelZB5:GoLine(_nCont)

			If !oModelZB5:IsDeleted()

				//VALIDANDO REGRA DE VALORES
				If oModelZB5:GetValue("ZB5_AMOSTR") = 0
					lRet := .F.
					MsgInfo("Número de Amostras não informado", "AVISO")
					Exit
				Endif
                              
                _cMedia := oModelZB5:GetValue("ZB5_MEDIA")
                _cMin   := oModelZB5:GetValue("ZB5_MINIMO")
                _cMax   := oModelZB5:GetValue("ZB5_MAXIMA")

				If oModelZB5:GetValue("ZB5_MEDIA") < oModelZB5:GetValue("ZB5_MINIMO") .OR. oModelZB5:GetValue("ZB5_MEDIA") > oModelZB5:GetValue("ZB5_MAXIMA")
					lRet := .F.
					MsgInfo("Comparativo entre os próprios valores de Media, Maxima e Minimo do Laudo")
					MsgInfo("Verifique a Característica : " + GetAdvFVal("ZA7", "ZA7_DESCRI", xFilial("ZA7") + oModelZB5:GetValue("ZB5_CODIGO"), 1, "" ) + CRLF+CRLF + "Inconsistência nos valores Media -> Minimo e Media -> Maximo", "AVISO")
					Exit
				Endif

				If oModelZB5:GetValue("ZB5_MAXIMA") < oModelZB5:GetValue("ZB5_MINIMO") .OR. oModelZB5:GetValue("ZB5_MAXIMA") < oModelZB5:GetValue("ZB5_MEDIA")
					lRet := .F.
					MsgInfo("Comparativo entre os próprios valores de Media, Maxima e Minimo do Laudo")
					MsgInfo("Verifique a Característica : " + GetAdvFVal("ZA7", "ZA7_DESCRI", xFilial("ZA7") + oModelZB5:GetValue("ZB5_CODIGO"), 1, "" ) + CRLF+CRLF + "Inconsistência nos valores Maximo -> Minimo e Maximo -> Media", "AVISO")
					Exit
				Endif

				If oModelZB5:GetValue("ZB5_MINIMO") > oModelZB5:GetValue("ZB5_MEDIA") .OR. oModelZB5:GetValue("ZB5_MINIMO") > oModelZB5:GetValue("ZB5_MAXIMA")
					lRet := .F.
					MsgInfo("Comparativo entre os próprios valores de Media, Maxima e Minimo do Laudo")
					MsgInfo("Verifique a Característica : " + GetAdvFVal("ZA7", "ZA7_DESCRI", xFilial("ZA7") + oModelZB5:GetValue("ZB5_CODIGO"), 1, "" ) + CRLF+CRLF + "Inconsistência nos valores Minimo -> Maximo e Maximo -> Media", "AVISO")
					Exit
				Endif

				//Realiza comparação entre media, maxima e menor com o cadastro de caracteristica crown ou cliente dependendo de
				//  onde veio a informação
				If !Empty( cCodEs1)
					dbSelectArea("ZB1")
					dbSetOrder( 4 )
					If dbSeek( xFilial("ZB1") + cCodEs1 + oModelZB5:GetValue("ZB5_CODIGO") )

						If oModelZB5:GetValue("ZB5_MAXIMA") > ZB1->ZB1_MAXIMA
							lRet := .F.
							MsgInfo("Comparativo entre Maxima e Minimo do Laudo com Cadastro de Característica CLIENTE")
							MsgInfo("Verifique a Característica : " + GetAdvFVal("ZA7", "ZA7_DESCRI", xFilial("ZA7") + oModelZB5:GetValue("ZB5_CODIGO"), 1, "" ) + CRLF+CRLF + "Inconsistência nos valores Maximo -> Minimo e Maximo -> Media", "AVISO")
							Exit
						Endif

						If oModelZB5:GetValue("ZB5_MINIMO") < ZB1->ZB1_MINIMO
							lRet := .F.
							MsgInfo("Comparativo entre Maxima e Minimo do Laudo com Cadastro de Característica CROWN")
							MsgInfo("Verifique a Característica : " + GetAdvFVal("ZA7", "ZA7_DESCRI", xFilial("ZA7") + oModelZB5:GetValue("ZB5_CODIGO"), 1, "" ) + CRLF+CRLF + "Inconsistência nos valores Minimo -> Maximo e Maximo -> Media", "AVISO")
							Exit
						Endif

					Endif

				Else

					dbSelectArea("ZB0")
					dbSetOrder( 4 )
					If dbSeek( xFilial("ZB0") + cCodEs2 + oModelZB5:GetValue("ZB5_CODIGO") )

						If oModelZB5:GetValue("ZB5_MAXIMA") > ZB0->ZB0_MAXIMA
							lRet := .F.
							MsgInfo("Comparativo entre Maxima e Minimo do Laudo com Cadastro de Característica CLIENTE")
							MsgInfo("Verifique a Característica : " + GetAdvFVal("ZA7", "ZA7_DESCRI", xFilial("ZA7") + oModelZB5:GetValue("ZB5_CODIGO"), 1, "" ) + CRLF+CRLF + "Inconsistência nos valores Maximo -> Minimo e Maximo -> Media", "AVISO")
							Exit
						Endif

						If oModelZB5:GetValue("ZB5_MINIMO") < ZB0->ZB0_MINIMO
							lRet := .F.
							MsgInfo("Comparativo entre Maxima e Minimo do Laudo com Cadastro de Característica CROWN")
							MsgInfo("Verifique a Característica : " + GetAdvFVal("ZA7", "ZA7_DESCRI", xFilial("ZA7") + oModelZB5:GetValue("ZB5_CODIGO"), 1, "" ) + CRLF+CRLF + "Inconsistência nos valores Minimo -> Maximo e Maximo -> Media", "AVISO")
							Exit
						Endif

					Endif

				Endif

			Endif
            
		Next

	Endif

	//Atualizando STATUS para liberar impressão do laudo
	If lRet
		If RecLock("ZB4", .F.)
			ZB4->ZB4_OK 	:= "1"
			MsUnLock()
		Endif
	Else
		If RecLock("ZB4", .F.)
			ZB4->ZB4_OK 	:= "2"
			MsUnLock()
		Endif
	Endif

Return( lRet )



// ##########################################################################################
// Projeto: A013/17 - Laudo de Qualidade
// Modulo : SIGAFAT
// Fonte  : fLaudoManual
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 24/04/17 | Andre (MRC)       | Função para gerar Laudo de Qualidade de    | 363515
//                              | forma automática                           |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function fLaudoManual()

	LOCAL lRet		:= .T.
	LOCAL cPerg		:= "ALUEST67"
	LOCAL lMarcar	:= .F.
	LOCAL andre	:= ""

	PRIVATE oBrowse
	PRIVATE aRotina	:= {}
	PRIVATE aCpos	:= {}

	oBrowse := FWMarkBrowse():New()

	//CARREGANDO PERGUNTA PARA SELECIONAR DATA DE PRODUCAO
	If Pergunte(cPerg, .T.)

		//Atribuindo dada do parametro a variavei para futuro tratamento
		cDtProdIni	:= MV_PAR01
		cHrProdIni	:= MV_PAR02
		cDtProdFim	:= MV_PAR03
		cHrProdFim	:= MV_PAR04

		//Indica que o Browse utiliza tabela temporária
		oBrowse:SetTemporary( .T. )

		//FUNCAO RESPONSAVEL POR CRIAR TABELA TEMPORARIA
		fCriaMsSel( cDtProdIni, cHrProdIni, cDtProdFim, cHrProdFim )

		//Adiciona uma coluna no Browse em tempo de execução
		AAdd( aCpos, {"Produto"		, "CB0_CODPRO"	, "C", 15, 00, PesqPict("CB0", "CB0_CODPRO")	} )
		AAdd( aCpos, {"Descricao"	, "CB0_DESC"	, "C", 50, 00, PesqPict("SB1", "B1_DESC")		} )
		AAdd( aCpos, {"Qtdade"		, "CB0_QTDE"	, "N", 12, 04, PesqPict("CB0", "CB0_QTDE")		} )

		//Define a tabela do MarkBrowse
		oBrowse:SetAlias( cAliasCB0 )

		//Define o titulo do MarkBrowse
		oBrowse:SetDescription("Seleção de Produção")

		//Define o campo utilizado para a marcacao
		oBrowse:SetFieldMark("MARCA")

		//Define os campos a serem mostrados no MarkBrowse
		oBrowse:SetFields( aCpos )

		// Desabilita a exibicao dos detalhes do MarkBrowse
		oBrowse:DisableDetails()

		ADD OPTION aRotina Title "Processar"	ACTION 'MsgRun("Gerando Laudo Qualidade", "Aguarde ....", { || U_fProcessa(), CloseBrowse() } )'  OPERATION 3 ACCESS 0

		//Indica o Code-Block executado no clique do header da coluna de marca/desmarca
        oBrowse:bAllMark := { || U_fMarkTd(oBrowse:Mark(), lMarcar := !lMarcar ), oBrowse:Refresh( .T. ) }

		//Ativa janela
		oBrowse:Activate()

	Endif

Return( lRet )



// ##########################################################################################
// Projeto: A013/17 - Laudo de Qualidade
// Modulo : SIGAFAT
// Fonte  : fCriaMsSel
// Param  : cParam01 = Data de Producao Inicial
//        : cParam02 = Hr de Producao Inicial
//        : cParam03 = Data de Producao Final
//        : cParam04 = Hr de Producao Final
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 24/04/17 | Andre (MRC)       | Cria tabela temporaria com as informações  | 363515
//          |                   | para aprovação                             |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function fCriaMsSel( cParam01, cParam02, cParam03, cParam04 )

	LOCAL aStru		:= {}
	LOCAL cQueryCB0	:= ""

	If SELECT( cAliasCB0 ) > 0
		dbSelectArea( cAliasCB0 )
		dbCloseArea()
	EndIf

	//MONTANDO QUERY COM TODOS AS ETIQUETAS GERADAS
	cQueryCB0 := ""
	cQueryCB0 += " SELECT "
	cQueryCB0 += "     CB0.CB0_CODPRO, TRIM( B1.B1_DESC ) CB0_DESC, SUM( CB0.CB0_QTDE ) CB0_QTDE, "
//	cQueryCB0 += "     CB0.CB0_DTNASC, MAX(CB0.CB0_CLINHA) CB0_CLINHA "
    // Luiz Cesar - chamado 371895 - Producao Data Informada - 20/12/2017
	cQueryCB0 += "     CB0.CB0_A_ORIG, MAX(CB0.CB0_CLINHA) CB0_CLINHA "  
	cQueryCB0 += " FROM " + RetSQLName("CB0") + " CB0,  " + RetSQLName("SB1") + " B1 "
	cQueryCB0 += " WHERE "
	cQueryCB0 += " B1.B1_FILIAL    = CB0.CB0_FILIAL "
	cQueryCB0 += " AND B1.B1_COD       = CB0.CB0_CODPRO	"
	cQueryCB0 += " AND CB0.CB0_FILIAL  = '" + xFilial("CB0") + "' "
	cQueryCB0 += " AND CB0.CB0_DTNASC = CB0.CB0_DTNASC  " //Alex Borges 03/03/2018 - Chamado 362811 Tunning na Query
	// Luiz Cesar - chamado 371895 - Producao Data Informada - 20/12/2017
	cQueryCB0 += " AND CB0.CB0_A_ORIG  = '" + DTOS( cParam01 ) + "' "
	cQueryCB0 += " AND CB0.CB0_TM      = '001' "    
	cQueryCB0 += " AND CB0.CB0_LOCALI != '               ' "
	cQueryCB0 += " AND CB0.D_E_L_E_T_  = ' ' "
	cQueryCB0 += " AND B1.D_E_L_E_T_   = ' ' "
	cQueryCB0 += " GROUP BY "
// Luiz Cesar - chamado 371895 - Producao Data Informada - 20/12/2017
	cQueryCB0 += "     CB0.CB0_FILIAL, CB0.CB0_CODPRO, B1.B1_DESC, CB0.CB0_A_ORIG "		//, CB0.CB0_CLINHA, foi retirado devido a manaus
	cQueryCB0 += " ORDER BY "
	cQueryCB0 += "     CB0.CB0_FILIAL, CB0.CB0_CODPRO "
	cQueryCB0 := ChangeQuery( cQueryCB0 )

	MemoWrite("\SYSTEM\QUERY\ALUEST67_B.SQL", cQueryCB0 )

	//CRIANDO ESTRUTURA DO ARQUIVO TEMPORARIO
	AAdd( aStru, {"MARCA"		, "C", 02, 00} )                                                
	AAdd( aStru, {"CB0_CODPRO"	, "C", 15, 00} )
	AAdd( aStru, {"CB0_DESC"	, "C", 50, 00} )
	AAdd( aStru, {"CB0_QTDE"	, "N", 12, 04} )
// Luiz Cesar - chamado 371895 - Producao Data Informada - 20/12/2017
	AAdd( aStru, {"CB0_A_ORIG"	, "D", 08, 00} )
	AAdd( aStru, {"CB0_CLINHA"	, "C", 01, 00} )

	If SELECT( cAliasCB0 ) > 0
		dbSelectArea( cAliasCB0 )
		dbCloseArea()
	Endif

	cArqTrabCB0 := CriaTrab( aStru, .T.)
	dbCreate( cArqTrabCB0, aStru )
	dbUseArea( .T., __LocalDriver, cArqTrabCB0, cAliasCB0, .T., .F.)

	Processa( {|| SqlToTrb( cQueryCB0, aStru, cAliasCB0 ) } )

Return



// ##########################################################################################
// Projeto: A013/17 - Laudo de Qualidade
// Modulo : SIGAFAT
// Fonte  : fMarkTd
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 24/04/17 | Andre (MRC)       | Marca todos os regisro para aprovação      | 363515
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function fMarkTd( cMarca, lMarcar )

	LOCAL oMark := GetMarkBrow()

	dbSelectArea( cAliasCB0 )
	( cAliasCB0 )->( dbGotop() )
	While !EOF()

		RecLock( ( cAliasCB0 ), .F. )
			( cAliasCB0 )->MARCA := IIf( lMarcar, cMarca, "  " )
		MsUnlock()

		( cAliasCB0 )->( dbSkip() )

	Enddo

Return



// ##########################################################################################
// Projeto: A013/17 - Laudo de Qualidade
// Modulo : SIGAFAT
// Fonte  : fProcessa
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 24/04/17 | Andre (MRC)       | Funcao responsavel por gerar o laudo de    | 363515
//          |                   | qualidade com base na producao gerado no   |
//          |                   | dia                                        |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function fProcessa( )

	LOCAL lOkDataLyzer	:= .T.
	LOCAL cQuery		:= ""
	LOCAL cTpCaract		:= CriaVar("ZB4_TPCAR")
	LOCAL cProxLaudo	:= CriaVar("ZB4_LAUDO")
	LOCAL cCodEspDt		:= ""
	LOCAL cCondic		:= ""
	LOCAL cDesEspDT		:= ""
	LOCAL aResult 		:= {}
	LOCAL _cAlias		:= ""
	LOCAL lAchouCAR		:= .F.

	LOCAL nMaiorCEsp	:= 0
	LOCAL nMenorCEsp	:= 0
	LOCAL lOk			:= .F.
	LOCAL lErro			:= .F.

	//Lendo todas as produções geradas no periodo selecionado para geração do laudo de qualidade
	//Selecionando dados de producao (produto, qtd, linha)
	dbSelectArea( cAliasCB0 )
	dbGoTop()
	If !EOF()
		While !EOF()

			If !Empty( ( cAliasCB0 )->MARCA )

				BEGIN Transaction

					//Reiniciando variavel
					lAchouCAR	:= .F.

					//Retornando proximo numero de laudo
					cProxLaudo	:= U_fProxLaudo( Year2Str( dDatabase ) )

					//Gerando cabecalho do laudo
					dbSelectArea("ZB4")
					If RecLock("ZB4", .T.)
						ZB4->ZB4_FILIAL	:= FWCodFil()
						ZB4->ZB4_LAUDO	:= cProxLaudo
						ZB4->ZB4_ANO	:= Year2Str( dDatabase )
						ZB4->ZB4_DATA	:= Day2Str( dDatabase )
						ZB4->ZB4_CODPRO	:= ( cAliasCB0 )->CB0_CODPRO
						ZB4->ZB4_MEDPOL	:= U_fRetEsp( ( cAliasCB0 )->CB0_CODPRO, 1 )
                        // Luiz Cesar - chamado 371895 - Producao Data Informada - 20/12/2017
//						ZB4->ZB4_DTPROD	:= ( cAliasCB0 )->CB0_DTNASC
						ZB4->ZB4_DTPROD	:= ( cAliasCB0 )->CB0_A_ORIG
						ZB4->ZB4_DTVALI	:= YearSum( ( cAliasCB0 )->CB0_A_ORIG, 2 )
						ZB4->ZB4_QTDPRO	:= ( ( cAliasCB0 )->CB0_QTDE * 1000 )
						ZB4->ZB4_TURNO	:= U_fComporTurno( ( cAliasCB0 )->CB0_A_ORIG, ( cAliasCB0 )->CB0_CODPRO )
						ZB4->ZB4_LINHA	:= U_fRetLinha( ( cAliasCB0 )->CB0_A_ORIG, ( cAliasCB0 )->CB0_CODPRO )
						ZB4->ZB4_DTINC	:= dDatabase
						ZB4->ZB4_TPINCL	:= "2"
						ZB4->ZB4_LOTE	:= U_fComporLote( ( cAliasCB0 )->CB0_CLINHA, ( cAliasCB0 )->CB0_A_ORIG, ( cAliasCB0 )->CB0_CODPRO )

						//Retornando referencia utilizada para criação dos dados do laudo de qualidade
						dbSelectArea("SB1")
						dbSetOrder( 1 )
						dbSeek( xFilial("SB1") + ( cAliasCB0 )->CB0_CODPRO )

						dbSelectArea("SBM")
						dbSetOrder( 1 )
						dbSeek( xFilial("SBM") + SB1->B1_GRUPO )

						dbSelectArea("ZZL")
						dbSetOrder( 1 )
						dbSeek( xFilial("ZZL") + SB1->B1_A_VOLUM )

						dbSelectArea("ACY")
						dbSetOrder( 1 )
						dbSeek( xFilial("ACY") + SB1->B1_A_GRCLI )

						dbSelectArea("PBU")
						dbSetOrder( 1 )
						dbSeek( xFilial("PBU") + SBM->BM_A_SUBG )

						//Atualizando idioma para impressao do laudo
						ZB4->ZB4_XIDIOM	:= IIf( !Empty( SB1->B1_XIDILQ ), SB1->B1_XIDILQ, "1" )

						dbSelectArea("ZB9")
						dbSetOrder( 2 )			//volume + tipo de bebida + grupo de cliente
						If dbSeek( xFilial("ZB9") + SB1->B1_A_VOLUM + SBM->BM_A_SUBG + ACY->ACY_GRPVEN )
							dbSelectArea("ZB4")
							ZB4->ZB4_TPCAR	:= "2"
							ZB4->ZB4_CODES1	:= ZB9->ZB9_CODIGO

							//Posicionando nos detalhes do cadastro de caracteristicas cliente
							dbSelectArea("ZB1")
							dbSetOrder( 1 )
							dbSeek( xFilial("ZB1") + ZB9->ZB9_CODIGO )

							_cAlias 	:= "ZB1"
							cCondic		:= "ZB1->ZB1_FILIAL = ZB9->ZB9_FILIAL .AND. ZB1->ZB1_CODIGO = ZB9->ZB9_CODIGO"

							lAchouCAR	:= .T.

						Else
							dbSelectArea("ZB7")
							IIf( FWCodFil() == "01", dbSetOrder( 3 ), dbSetOrder( 2 ) )
							If dbSeek( xFilial("ZB7") + IIf( FWCodFil() == "01", SB1->B1_A_VOLUM + SB1->B1_XCORTAM, SB1->B1_A_VOLUM + SBM->BM_A_SUBG ) )
								ZB4->ZB4_TPCAR	:= "1"
								ZB4->ZB4_CODES2	:= ZB7->ZB7_CODIGO

								//Posicionando nos detalhes do cadastro de caracteristicas crown
								dbSelectArea("ZB0")
								dbSetOrder( 1 )
								dbSeek( xFilial("ZB0") + ZB7->ZB7_CODIGO )

								_cAlias 	:= "ZB0"
								cCondic		:= "ZB0->ZB0_FILIAL = ZB7->ZB7_FILIAL .AND. ZB0->ZB0_CODIGO = ZB7->ZB7_CODIGO"

								lAchouCAR	:= .T.

							Endif
						Endif

						dbSelectArea("ZB4")
						MsUnLock()

					Endif

					If lAchouCAR
						//Selecionando detalhes das caracteristicas seja ela crown ou cliente
						dbSelectArea( _cAlias )
						While ( _cAlias )->( !EOF() ) .AND. &cCondic

							//Zerando variavies
							cDesEspDT	:= ""
							cCodEspDt	:= ""

							nMaiorCEsp	:= 0
							nMenorCEsp	:= 0

							aResult		:= {}

							//Gerando itens do laudo de qualidade
							dbSelectArea("ZB5")
							If RecLock("ZB5", .T.)
								ZB5->ZB5_FILIAL	:= FWCodFil()
								ZB5->ZB5_LAUDO	:= cProxLaudo
								ZB5->ZB5_CODIGO	:= IIf( _cAlias = "ZB1", ( _cAlias )->ZB1_CODESP	, ( _cAlias )->ZB0_CODESP )
								ZB5->ZB5_UN		:= IIf( _cAlias = "ZB1", ( _cAlias )->ZB1_UN		, ( _cAlias )->ZB0_UN )

								cCodEspDt		:= IIf( _cAlias = "ZB1", ( _cAlias )->ZB1_CODESP	, ( _cAlias )->ZB0_CODESP )

								nMaiorCEsp		:= IIf( _cAlias = "ZB1", ( _cAlias )->ZB1_MAXIMA	, ( _cAlias )->ZB0_MAXIMA	)
								nMenorCEsp		:= IIf( _cAlias = "ZB1", ( _cAlias )->ZB1_MINIMO	, ( _cAlias )->ZB0_MINIMO	)
								ZB5->ZB5_ANO    := ZB4->ZB4_ANO

								//Retornando descricao da caracteristica do datalyzer
								dbSelectArea("ZB6")
								dbSetOrder( 3 )
								If dbSeek( xFilial("ZB6") + cCodEspDt + ( cAliasCB0 )->CB0_CLINHA )
									While !EOF() .AND. ZB6->ZB6_FILIAL = FWCodFil() .AND. ZB6->ZB6_CODIGO = cCodEspDt .AND. ZB6->ZB6_LINHA = ( cAliasCB0 )->CB0_CLINHA
										cDesEspDT := cDesEspDT + "'" + AllTrim( ZB6->ZB6_DESDTL ) + "',"
										dbSelectArea("ZB6")
										dbSkip()
									Enddo

									//Ajustando campo para ser utilizado na pesquisa da query. Retirado "," da ultima posição
									cDesEspDT := Substr( cDesEspDT, 1, LEN( cDesEspDT ) -1 )

									//Definindo Nome do Banco(MSSQL7)/Nome do Ambiente (Fonte ODBC) no TOPCONNECT e Endereco do Servidor
									//Retorna dados de Media, Maxima, Minimo e Nr. Amostras
									aResult := fConDataLyzer( cDtProdIni, cHrProdIni, cDtProdFim, cHrProdFim, cDesEspDT )

									dbSelectArea("ZB5")

									If aResult[ 1 ]	= "Ok"					//posicao 1 = Indica se houve conexao a base do DataLyzer
										ZB5->ZB5_MEDIA	:= aResult[ 2 ]		//posicao 2 = Media
										ZB5->ZB5_MAXIMA	:= aResult[ 3 ]		//posicao 3 = Maior
										ZB5->ZB5_MINIMO	:= aResult[ 4 ]		//posicao 4 = Menor
										ZB5->ZB5_ESPECI	:= IIf( _cAlias = "ZB1", ( _cAlias )->ZB1_ESPECI	, AllTrim( ( _cAlias )->ZB0_ESPECI ) )
										ZB5->ZB5_ANO    := ZB4->ZB4_ANO

										//Retornando Nr Inspecao da característica para calcular a amostragem real
										dbSelectArea("ZA7")
										dbSetOrder( 1 )
										dbSeek( xFilial("ZA7") + cCodEspDt )

										ZB5->ZB5_AMOSTR	:= IIF( ZA7->ZA7_NUMINS = 0, aResult[ 5 ], ( aResult[ 5 ] / ZA7->ZA7_NUMINS ) )		//posicao 5 = Amostras
										ZB5->ZB5_METODO	:= IIf( _cAlias = "ZB1", ( _cAlias )->ZB1_METODO	, ( _cAlias )->ZB0_METODO )

									Else
										ZB5->ZB5_MEDIA	:= IIf( _cAlias = "ZB1", ( _cAlias )->ZB1_MEDIA				, ( _cAlias )->ZB0_MEDIA )
										ZB5->ZB5_MAXIMA	:= IIf( _cAlias = "ZB1", ( _cAlias )->ZB1_MAXIMA			, ( _cAlias )->ZB0_MAXIMA )
										ZB5->ZB5_MINIMO	:= IIf( _cAlias = "ZB1", ( _cAlias )->ZB1_MINIMO			, ( _cAlias )->ZB0_MINIMO )
										ZB5->ZB5_ESPECI	:= IIf( _cAlias = "ZB1", AllTrim( ( _cAlias )->ZB1_ESPECI )	, AllTrim( ( _cAlias )->ZB0_ESPECI ) )
										ZB5->ZB5_AMOSTR	:= 0
										ZB5->ZB5_METODO	:= IIf( _cAlias = "ZB1", ( _cAlias )->ZB1_METODO			, ( _cAlias )->ZB0_METODO )
                                        ZB5->ZB5_ANO    := ZB4->ZB4_ANO
	
										lErro			:= .T.

									Endif

									//Gravando efetivamente os dados na tabela ZB5
									MsUnLock()

									If !lErro

										//Atualizando Status do Laudo Qualidade com base no resultado dos valores da caracteristica
										// devolvida pelo DataLyzer
										dbSelectArea("ZB4")
										If RecLock("ZB4", .F.)
											ZB4->ZB4_OK := IIf( aResult[ 1 ] = "Ok", IIf( aResult[ 6 ] = "False", "2", "1" ), "2" )
											MsUnLock()
										Endif

										//Atualizando Status do Laudo Qualidade com base no resultado dos valores da caracteristica
										// retornada pelo DataLyzer versus o cadastro de caracteristica crown ou cliente
										//Caso lOk = .T., indica que os valores retornado pelo DataLyzer esta fora da especificacao
										// indicado no cadastro de característica crown ou cliente
										If aResult[ 1 ]	= "Ok"
											If aResult[ 3 ] > nMaiorCEsp
												lOk := .T.
											Endif
											If aResult[ 4 ] < nMenorCEsp
												lOk := .T.
											Endif

											//Atualizando Status do Laudo Qualidade
											If lOK
												dbSelectArea("ZB4")
												If RecLock("ZB4", .F.)
													ZB4->ZB4_OK := "2"
													MsUnLock()
												Endif
											Endif
										Endif
									Else

										//Atualizando Status do Laudo Qualidade com base no resultado dos valores da caracteristica
										// devolvida pelo DataLyzer
										dbSelectArea("ZB4")
										If RecLock("ZB4", .F.)
											ZB4->ZB4_OK := "2"
											MsUnLock()
										Endif

									Endif

								Else

									MsgInfo("A T E N Ç Ã O"																													+ CRLF+CRLF +;
											"Problema : " 																													+ CRLF+CRLF +;
											"    Não foi identificado relacionamento do Cadastro de Característica X Característica DataLyzer "								+ CRLF+CRLF +;
											"Solução  : "																													+ CRLF+CRLF +;
											"    Acessar Cadastro de Característica e ajustar informações"																	+ CRLF+CRLF +;
											"    Característica " + cCodEspDt + " - " + GetAdvFVal("ZA7", "ZA7_DESCRI", xFilial("ZA7") + cCodEspDt, 1, "" ), "ALERTA !!!!")

									DisarmTransaction()

								Endif

							Endif

							//Posicionando na Tabela ZB0 ou ZB1 dependendo do retorno
							dbSelectArea( _cAlias )
							dbSkip()

						Enddo

					Else

						MsgInfo("A T E N Ç Ã O"																																									+ CRLF+CRLF +;
								"Problema : "																																									+ CRLF+CRLF +;
								"    Não foi possível gerar Laudo Qualidade do Produto " + ( cAliasCB0 )->CB0_CODPRO + " - " + GetAdvFVal("SB1", "B1_DESC", xFilial("SB1") + ( cAliasCB0 )->CB0_CODPRO, 1, "" ) + CRLF+CRLF +;
								"Solução  : "																																									+ CRLF+CRLF +;
								"    1. Ajustar Cadastro Produto, campos {Grupo Produto, Grp. Cliente ou Volume} ou Cadastro Sub-Grupo {Tipo de Bebida} - Depto Comercial"										+ CRLF+CRLF +;
								"    2. Ajustar Cadastro Característica CROWN ou Característica CLIENTE - Depto. Qualidade"																						+ CRLF+CRLF +;
								"    3. Reprocessar produto novamente", "ALERTA !!!!")

						DisarmTransaction()

					Endif

				END Transaction

			Endif

			//Posicionando na Tabela Temporaria contendo todos os itens produzidos
			dbSelectArea( cAliasCB0 )
			dbSkip()

		Enddo

	Endif

Return



// ##########################################################################################
// Projeto: A013/17 - Laudo de Qualidade
// Modulo : SIGAFAT
// Fonte  : fConDataLyzer
// Param  : cParam01 = Data Inicio Producao
//        : cParam02 = Hr Inicio Producao
//        : cParam03 = Data Fim Producao
//        : cParam04 = Hr Fim Producao
//        : cParam05 = Descrição da Caracteristica retornada do relacionamento do
//                     Cadastro de Caracteristica X Descrição Caracteristica DataLyzer
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 24/04/17 | Andre (MRC)       | Funcao responsavel por conectar ao banco   | 363515
//          |                   | de dados do DataLyzer                      |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function fConDataLyzer( cParam01, cParam02, cParam03, cParam04, cParam05 )

	LOCAL nCon		:= 0
	LOCAL cQuery	:= ""
	LOCAL nMedia	:= 0
	LOCAL nMaior	:= 0
	LOCAL nMenor	:= 10000000			//Definido valor para contemplar regra
	LOCAL nAmostras	:= 0
	LOCAL nQtdReg	:= 0
	LOCAL aValores	:= {}
	LOCAL lRet		:= .T.

	//Realiza a conexao com o banco
	TCCONTYPE("TCPIP")                                     // RETORNAR 
//	nCon			:= TCLink( GetMV("CE_CONBCO"), GetMV("CE_CODSER"), 7894 ) // Alex Borges - 24/11/2017 - Chamado 371814
	nCon			:= TCLink( GetMV("CE_CONBCO"), GetMV("CE_CODSER"), GetMV("CE_PORDTLY"))

	If nCon < 0

		MsgInfo("A T E N Ç Ã O"													+ CRLF+CRLF +;
				"Problema : Não foi possível acessar Banco de Dados DataLyzer"	+ CRLF+CRLF +;
				"Banco    : " + GetMV("CE_CONBCO")								+ CRLF+CRLF +;
				"Solução  : Os dados de medição serão gerados a partir do cadastro de Característica CROWN ou Característica CLIENTE", "ALERTA !!!!")

		//Retornando vazio para futuro tratamento de campo. Tem que retornar os 6 vetores para o correto tratamento da matriz
		AAdd( aValores, " " )
		AAdd( aValores, " " )
		AAdd( aValores, " " )
		AAdd( aValores, " " )
		AAdd( aValores, " " )
		AAdd( aValores, "False" )

	Else

		//Retornando dados do datalyzer
		//A condição para retorno dos dados deve ser Parametro - 1 dia para inicio e data fim igual ao parametro
		cQuery	:= ""
		cQuery	+= "SELECT DESCRICAO, REPLACE(MEDIA, ',', '.') MEDIA, REPLACE(MAIOR, ',', '.') MAIOR, REPLACE(MENOR, ',', '.') MENOR, AMOSTRAS "
		cQuery	+= "FROM dbo.Protheus('" + DTOS( cParam01 ) + " " + cParam02 + "','" + DTOS( cParam03 ) + " " + cParam04 + "') "
		cQuery	+= "WHERE DESCRICAO IN(" + cParam05 + ") "

		MemoWrite("\SYSTEM\QUERY\ALUEST67_C.SQL", cQuery )

		If SELECT("QueryDTL") > 0
			dbSelectArea("QueryDTL")
			dbCloseArea()
		EndIf

		dbUseArea(.T., "TopConn", TCGenQry(, , cQuery), "QueryDTL", .F., .F. )

		dbSelectArea("QueryDTL")
		dbGoTop()
		If !EOF()
			While !EOF()

				nMedia		:= nMedia + VAL( QueryDTL->MEDIA )
				nMaior		:= IIF( VAL( QueryDTL->MAIOR ) >= nMaior, VAL( QueryDTL->MAIOR ), nMaior )
				nMenor		:= IIF( VAL( QueryDTL->MENOR ) <= nMenor, VAL( QueryDTL->MENOR ), nMenor )
				nAmostras	:= nAmostras + QueryDTL->AMOSTRAS

				nQtdReg		:= nQtdReg + 1

				dbSelectArea("QueryDTL")
				dbSkip()

			Enddo

			AAdd( aValores, "Ok" )
			AAdd( aValores, nMedia / nQtdReg )
			AAdd( aValores, nMaior )
			AAdd( aValores, nMenor )
			AAdd( aValores, nAmostras )

			//Aplicando regras de validação Media, Maior, Menor e Média
			If nMedia < nMenor .OR. nMedia > nMaior
				lRet := .F.
			Endif

			If nMaior < nMenor .OR. nMaior < nMedia
				lRet := .F.
			Endif

			If nMenor > nMedia .OR. nMenor > nMaior
				lRet := .F.
			Endif

			If nAmostras = 0
				lRet := .F.
			Endif

			If !lRet
				AAdd( aValores, "False")
			Else
				AAdd( aValores, "True")
			Endif
		Else

			MsgInfo("A T E N Ç Ã O"																			+ CRLF+CRLF +;
					"Problema : "																			+ CRLF+CRLF +;
					"    Não houve nenhum retorno de Media, Maior, Menor e Amostras do DataLyzer"			+ CRLF+CRLF +;
					"Solução : "																			+ CRLF+CRLF +;
					"    Verificar Cadastro de Característica X Característica DataLyzer", "ALERTA !!!!")

			//Retornando vazio para futuro tratamento de campo. Tem que retornar os 6 vetores para o correto tratamento da matriz
			AAdd( aValores, " " )
			AAdd( aValores, " " )
			AAdd( aValores, " " )
			AAdd( aValores, " " )
			AAdd( aValores, " " )
			AAdd( aValores, "False" )

		Endif

		//FECHANDO CONEXÃO COM TABELA TEMPORARIA
		dbSelectArea("QueryDTL")
		dbCloseArea()

		//FECHANDO CONEXAO COM BANCO DE DADOS DATALYZER
		TCUnLink( nCon )
	Endif

Return( aValores )



// ##########################################################################################
// Projeto: A013/17 - Laudo de Qualidade
// Modulo : SIGAFAT
// Fonte  : fComporLote
// Descri : cParam01 = Codigo da Linha
//        : cParam02 = Data da Producao
//        : cParam03 = Codigo do Produto
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 24/04/17 | Andre (MRC)       | Função responsável por compor o número do  | 363515
//                              | lote do laudo de qualidade                 |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function fComporLote( cParam01, cParam02, cParam03 )

	LOCAL cFabric	:= ""
	LOCAL cAno		:= ""
	LOCAL cDecora	:= ""
	LOCAL cMes		:= ""
	LOCAL cDia		:= ""
	LOCAL cTurno	:= ""
	LOCAL cLote		:= ""
	LOCAL cQuery	:= ""

	//Posicionando na Tabela DECORADORA X LINHA PRODUCAO
	dbSelectArea("PBL")
	dbSetOrder( 2 )
	If dbSeek( xFilial("PBL") + cParam01 )
		While !EOF() .AND. PBL->PBL_LPROD = cParam01

			//Redefinindo valores das variavies
			cFabric	:= ""
			cAno	:= ""
			cDecora	:= ""
			cMes	:= ""
			cDia	:= ""
			cTurno	:= ""

			//Construindo variavel cLote
			cFabric	:= Substr( GETMV("CE_CODFAB"), AT( FWCodFil(), GetMV("CE_CODFAB") ) + 3, 1 )

			cAno	:= Substr( Year2Str( cParam02 ), 04, 01 )

			//Posicionando na Tabela CADASTRO DECORADORA
			dbSelectArea("PBK")
			dbSetOrder( 1 )
			If dbSeek( xFilial("PBK") + PBL->PBL_DECORA )
				cDecora	:= AllTrim( PBK->PBK_DESCRI )
			Endif

			cMes	:= GetAdvFVal("ZB3", "ZB3_LETRA", xFilial("ZB3") + Substr( DTOC( cParam02 ), 04, 02 ), 1, "" )

			cDia	:= Day2Str( cParam02 )

			//Retornando quais turnos o produto foi fabricado
			cQuery	:= ""
			cQuery	+= " SELECT "
			cQuery	+= "     CB0.CB0_CODPRO, "
			cQuery	+= "     CB0.CB0_CTURNO "
			cQuery	+= " FROM " + RetSQLName("CB0") + " CB0 "
			cQuery	+= " WHERE "
			cQuery	+= "     CB0.CB0_FILIAL  = '" + xFilial("CB0") + "'"
			cQuery	+= " AND CB0.CB0_TM      = '001' "

			cQuery	+= " AND CB0.CB0_A_ORIG  = '" + DTOS( cParam02 ) + "'"
			cQuery	+= " AND CB0.CB0_LOCALI != '               ' "
			cQuery	+= " AND CB0.CB0_CODPRO  = '" + cParam03 + "'"
			cQuery	+= " AND CB0.D_E_L_E_T_  = ' ' "
			cQuery	+= " GROUP BY "
			cQuery	+= "     CB0.CB0_FILIAL, CB0.CB0_CODPRO, CB0.CB0_CTURNO "
			cQuery	+= " ORDER BY "
			cQuery	+= "     CB0.CB0_FILIAL, CB0.CB0_CODPRO "
			cQuery	:= ChangeQuery( cQuery )

			MemoWrite("\SYSTEM\QUERY\ALUEST67_D.SQL", cQuery )

			If SELECT("QueryLOTE") > 0
				dbSelectArea("QueryLOTE")
				dbCloseArea()
			EndIf

			dbUseArea(.T., "TopConn", TCGenQry(, , cQuery), "QueryLOTE", .F., .F. )

			dbSelectArea("QueryLOTE")
			dbGoTop()
			If !EOF()
				While !EOF()

					cTurno	:= AllTrim( QueryLOTE->CB0_CTURNO )
					cLote	:= cLote + cFabric + cAno + cDecora + cMes + cDia + cTurno + ","

					dbSelectArea("QueryLOTE")
					dbSkip()
				Enddo
			Endif

			//Fechando Tabela Temporaria de Turnos
			dbSelectArea("QueryLOTE")
			dbCloseArea()

			//Retornando a Tabela DECORADORA X LINHA PRODUCAO
			dbSelectArea("PBL")
			dbSkip()
		Enddo

	Endif

Return( cLote )



// ##########################################################################################
// Projeto: A013/17 - Laudo de Qualidade
// Modulo : SIGAFAT
// Fonte  : fComporTurno
// Descri : cParam01 = Data da Producao
//        : cParam02 = Codigo do Produto
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 24/04/17 | Andre (MRC)       | Função responsável por compor o turno no   | 363515
//                              | qual o produto foi produzido               |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function fComporTurno( cParam01, cParam02 )

	LOCAL cRet		:= ""
	LOCAL cQuery	:= ""

	//Retornando quais turnos o produto foi fabricado
	cQuery	:= ""
	cQuery	+= " SELECT "
	cQuery	+= "     CB0.CB0_CODPRO, "
	cQuery	+= "     CB0.CB0_CTURNO "
	cQuery	+= " FROM " + RetSQLName("CB0") + " CB0 "
	cQuery	+= " WHERE "
	cQuery	+= "     CB0.CB0_FILIAL  = '" + xFilial("CB0") + "'"
	cQuery	+= " AND CB0.CB0_TM      = '001' "
    // Luiz Cesar - chamado 371895 - Producao Data Informada - 20/12/2017
	cQuery	+= " AND CB0.CB0_A_ORIG  = '" + DTOS( cParam01 ) + "'"
	cQuery	+= " AND CB0.CB0_LOCALI != '               ' "
	cQuery	+= " AND CB0.CB0_CODPRO  = '" + cParam02 + "'"
	cQuery	+= " AND CB0.D_E_L_E_T_  = ' ' "
	cQuery	+= " GROUP BY "
	cQuery	+= "     CB0.CB0_FILIAL, CB0.CB0_CODPRO, CB0.CB0_CTURNO "
	cQuery	+= " ORDER BY "
	cQuery	+= "     CB0.CB0_FILIAL, CB0.CB0_CODPRO "
	cQuery	:= ChangeQuery( cQuery )

	MemoWrite("\SYSTEM\QUERY\ALUEST67_E.SQL", cQuery )

	If SELECT("QueryTURNO") > 0
		dbSelectArea("QueryTURNO")
		dbCloseArea()
	EndIf

	dbUseArea(.T., "TopConn", TCGenQry(, , cQuery), "QueryTURNO", .F., .F. )

	dbSelectArea("QueryTURNO")
	dbGoTop()
	If !EOF()
		While !EOF()

			cRet	:= cRet + AllTrim( QueryTURNO->CB0_CTURNO ) + " - "

			dbSelectArea("QueryTURNO")
			dbSkip()
		Enddo
	Endif

	//Fechando Tabela Temporaria de Turnos
	dbSelectArea("QueryTURNO")
	dbCloseArea()

Return( cRet )



// ##########################################################################################
// Projeto: A013/17 - Laudo de Qualidade
// Modulo : SIGAFAT
// Fonte  : fRetLinha
// Descri : cParam01 = Data da Producao
//        : cParam02 = Codigo do Produto
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 24/04/17 | Andre (MRC)       | Função responsável por compor a linha no   | 363515
//                              | qual o produto foi produzido               |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function fRetLinha( cParam01, cParam02 )

	LOCAL cRet		:= ""
	LOCAL cQuery	:= ""

	//Retornando quais turnos o produto foi fabricado
	cQuery	:= ""
	cQuery	+= " SELECT "
	cQuery	+= "     CB0.CB0_CODPRO, "
	cQuery	+= "     CB0.CB0_CLINHA "
	cQuery	+= " FROM " + RetSQLName("CB0") + " CB0 "
	cQuery	+= " WHERE "
	cQuery	+= "     CB0.CB0_FILIAL  = '" + xFilial("CB0") + "'"
	cQuery	+= " AND CB0.CB0_TM      = '001' "
    // Luiz Cesar - chamado 371895 - Producao Data Informada - 20/12/2017
	cQuery	+= " AND CB0.CB0_A_ORIG  = '" + DTOS( cParam01 ) + "'"
	cQuery	+= " AND CB0.CB0_LOCALI != '               ' "
	cQuery	+= " AND CB0.CB0_CODPRO  = '" + cParam02 + "'"
	cQuery	+= " AND CB0.D_E_L_E_T_  = ' ' "
	cQuery	+= " GROUP BY "
	cQuery	+= "     CB0.CB0_FILIAL, CB0.CB0_CODPRO, CB0.CB0_CLINHA "
	cQuery	+= " ORDER BY "
	cQuery	+= "     CB0.CB0_FILIAL, CB0.CB0_CLINHA "
	cQuery	:= ChangeQuery( cQuery )

	MemoWrite("\SYSTEM\QUERY\ALUEST67_E.SQL", cQuery )

	If SELECT("QueryLINHA") > 0
		dbSelectArea("QueryLINHA")
		dbCloseArea()
	EndIf

	dbUseArea(.T., "TopConn", TCGenQry(, , cQuery), "QueryLINHA", .F., .F. )

	dbSelectArea("QueryLINHA")
	dbGoTop()
	If !EOF()
		While !EOF()

			cRet	:= cRet + AllTrim( QueryLINHA->CB0_CLINHA ) + " - "

			dbSelectArea("QueryLINHA")
			dbSkip()
		Enddo
	Endif

	//Fechando Tabela Temporaria de Turnos
	dbSelectArea("QueryLINHA")
	dbCloseArea()

Return( cRet )



// ##########################################################################################
// Projeto: A013/17 - Laudo de Qualidade
// Modulo : SIGAFAT
// Fonte  : fImpLaudo
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 22/05/17 | Andre (MRC)       | Função responsável para imprimir laudo de  | 363515
//                              | qualidade                                  |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function fImpLaudo()

	LOCAL nItem			:= 1
	LOCAL cArquivoDOT	:= GetMV("CE_PATHLAU") + "\" + GetMV("CE_MODDIR")
	LOCAL cPathLocal	:= GETTEMPPATH()
	LOCAL cArqSAI		:= GETTEMPPATH()
	LOCAL lOkZB5		:= .F.
	LOCAL cPerg			:= "ALUEST67_B"
	LOCAL cNtFiscal		:= ""
	LOCAL cDtNtFiscal	:= CTOD("  /  /  ")
	LOCAL cTXTIdade		:= ""

	PRIVATE oWord

	If ZB4->ZB4_OK == "2"
		MsgAlert("Laudo Qualidade faltando informações sobre medição. Corriga antes de imprimir")
		Return .F.
	Endif

	If Pergunte(cPerg, .T.)

		//Posicionando tabela para retorno das informações
		//Somente imprime Laudo quando o mesmo esta com Status OK, ou seja, todos os requisitos do Laudo foram preenchidos
		dbSelectArea("ZB4")
		//dbSetOrder( 1 ) 
		dbOrderNickName("ANOLAUDO")
		dbSeek( xFilial("ZB4") + ZB4->ZB4_LAUDO + ZB4->ZB4_ANO )

		//Verificando qual o idioma a ser impresso o laudo de qualidade
		If ZB4->ZB4_XIDIOM = "1"			//Portugues

			cArquivoDOT := cArquivoDOT + GetMV("CE_MODLAU")
			cTXTIdade	:= "IDADE PRODUTO (dias) : "

		ElseIf ZB4->ZB4_XIDIOM = "2"		//Espanhol

			If FWCodFil() = "01"
				cArquivoDOT := cArquivoDOT + GetMV("CE_MODMAOE")
			Else
				cArquivoDOT := cArquivoDOT + GetMV("CE_MODLES")
			Endif

			cTXTIdade	:= "EDAD PRODUCTO (días) : "

		ElseIf ZB4->ZB4_XIDIOM = "3"		//Ingles

			If FWCodFil() = "01"
				cArquivoDOT := cArquivoDOT + GetMV("CE_MODMAOI")
			Else
				cArquivoDOT := cArquivoDOT + GetMV("CE_MODLIN")
			Endif

			cTXTIdade	:= "PRODUCT AGE (day) : "

		Endif

		dbSelectArea("ZB5")
		//dbSetOrder( 1 )
		dbOrderNickName("ZB5ANOLAU")
		If !dbSeek( xFilial("ZB5") + ZB4->ZB4_LAUDO + ZB4->ZB4_ANO )
			MsgAlert("Laudo Qualidade faltando informações sobre medição. Corriga antes de imprimir")
			Return .F.
		Endif

		Posicione("SB1", 1, xFilial("SB1") + ZB4->ZB4_CODPRO, "B1_A_GRCLI" )
		Posicione("ACY", 1, xFilial("ACY") + SB1->B1_A_GRCLI, "ACY_XGERID" )

		If ( OLE_CreateLink() < "0" )
			Alert("MS-WORD nao encontrado nessa maquina!!!")
			Return .F.
		Endif

		//Copiando arquivo para pasta local, e a partir do arquivo local processar geracao do laudo
		CpyS2T(cArquivoDOT, cPathLocal, .T.)

		If ZB4->ZB4_XIDIOM = "1"			//Portugues

			cPathLocal	:= cPathLocal + GetMV("CE_MODLAU")

		ElseIf ZB4->ZB4_XIDIOM = "2"		//Espanhol

			If FWCodFil() = "01"
				cPathLocal	:= cPathLocal + GetMV("CE_MODMAOE")
			Else
				cPathLocal	:= cPathLocal + GetMV("CE_MODLES")
			Endif

		ElseIf ZB4->ZB4_XIDIOM = "3"		//Ingles

			If FWCodFil() = "01"
				cPathLocal	:= cPathLocal + GetMV("CE_MODMAOI")
			Else
				cPathLocal	:= cPathLocal + GetMV("CE_MODLIN")
			Endif

		Endif

		If !Empty( MV_PAR01 )
			dbSelectArea("SF2")
			dbSetOrder( 1 )
			dbSeek( xFilial("SF2") + MV_PAR01 + Substr(GetMV("CE_SERNFS"), 01, 03 ) )

			dbSelectArea("SD2")
			dbSetOrder( 3 )
			dbSeek( xFilial("SD2") + SF2->F2_DOC + SF2->F2_SERIE )

			cNtFiscal	:= SF2->F2_DOC
			cDtNtFiscal	:= SF2->F2_EMISSAO
		Endif

		//INICIALIZA O OLE COM O MS-WORD E CRIA LINK DO PROTHEUS COM WORD
		oWord := OLE_CreateLink()

		//CRIA NOVO ARQUIVO BASEADO NO MODELO
		OLE_NewFile( oWord, cPathLocal )

		//EXIBE OU OCULTA A JANELA DO APLICATIVO WORD NO MOMENTO DO CARREGAMENTO DOS VALORES
		OLE_SetProperty( oWord, oleWdVisible, .F. )

		//EXIBE OU OCULTA APLICAÇÃO WORD
		OLE_SetProperty( oWord, oleWdWindowState, '1' )

		//---Preenchendo informações no documento modelo
		OLE_SetDocumentVar( oWord, "CAB_LAUDO"		, ZB4->ZB4_LAUDO + "/" + ZB4->ZB4_ANO 																				)
		OLE_SetDocumentVar( oWord, "CAB_PLANTA"		, AllTrim( SM0->M0_CIDENT ) 																						)
		OLE_SetDocumentVar( oWord, "CAB_EMISSAO"	, Day2Str( DTOC( ZB4->ZB4_DTPROD ) ) + " " + MesExtenso( ZB4->ZB4_DTPROD ) + " de " + Year2Str( ZB4->ZB4_DTPROD )	)
		OLE_SetDocumentVar( oWord, "CAB_CLIENTE"	, AllTrim( GetAdvFVal("ACY", "ACY_A_NOME", xFilial("ACY") + SB1->B1_A_GRCLI, 1, "" ) )								)
		OLE_SetDocumentVar( oWord, "CAB_CODPRO"		, AllTrim( ZB4->ZB4_CODPRO )																						)
		OLE_SetDocumentVar( oWord, "CAB_DTPROD"		, DTOC( ZB4->ZB4_DTPROD ) 																							)
		OLE_SetDocumentVar( oWord, "CAB_DESPRO"		, AllTrim( SB1->B1_DESC )																							)
		OLE_SetDocumentVar( oWord, "CAB_DTVALID"	, DTOC( ZB4->ZB4_DTVALI ) 																							)
		OLE_SetDocumentVar( oWord, "CAB_QTDPROD"	, TRANSFORM( ZB4->ZB4_QTDPRO, "@E 999,999,999" )																	)
		OLE_SetDocumentVar( oWord, "CAB_TURNO"		, ZB4->ZB4_TURNO																									)
		OLE_SetDocumentVar( oWord, "CAB_LINHA"		, ZB4->ZB4_LINHA 																									)
		OLE_SetDocumentVar( oWord, "CAB_NF"			, IIf( !Empty( cNtFiscal ), cNtFiscal, "" )																			)
		OLE_SetDocumentVar( oWord, "CAB_ARTE"		, AllTrim( SB1->B1_A_NRART ) 																						)

		//Imprimindo Idade da Lata com base no cadastro de grupo de cliente
		If ACY->ACY_XGERID = "1"
			OLE_SetDocumentVar( oWord, "CAB_IDADE"		, cTXTIdade + IIf( !Empty( cNtFiscal ), STR( DateDiffDay( cDtNtFiscal, ZB4->ZB4_DTPROD ) ), "" )				)
		Else
			OLE_SetDocumentVar( oWord, "CAB_IDADE"		, "" 																											)
		Endif

		OLE_SetDocumentVar( oWord, "CAB_LOTE"		, AllTrim( ZB4->ZB4_LOTE )																							)

		//Imprime dados de tampa somente quando filial for manaus
		If FWCodFil() = "01"
			OLE_SetDocumentVar( oWord, "CAB_COR"	, NGRetSX3Box("B1_XCORTAM", SB1->B1_XCORTAM )																		)
			OLE_SetDocumentVar( oWord, "CAB_CORANEL", NGRetSX3Box("B1_XCORATP", SB1->B1_XCORATP )																		)
		Endif

		//Atualizando variaveis do documento
		dbSelectArea("ZB5")
		While !EOF() .AND. ZB5->ZB5_FILIAL = ZB4->ZB4_FILIAL .AND. ZB5->ZB5_LAUDO = ZB4->ZB4_LAUDO

			//Verificando qual o idioma a ser impresso o laudo de qualidade
			If ZB4->ZB4_XIDIOM = "1"			//Portugues
				OLE_SetDocumentVar( oWord, "IT_DESC"	+ AllTrim( STR( nItem ) ), AllTrim( GetAdvFVal("ZA7", "ZA7_DESLAU", xFilial("ZA7") + ZB5->ZB5_CODIGO, 1, "" ) )	)
			ElseIf ZB4->ZB4_XIDIOM = "2"		//Espanhol
				OLE_SetDocumentVar( oWord, "IT_DESC"	+ AllTrim( STR( nItem ) ), AllTrim( GetAdvFVal("ZA7", "ZA7_DESESP", xFilial("ZA7") + ZB5->ZB5_CODIGO, 1, "" ) )	)
			ElseIf ZB4->ZB4_XIDIOM = "3"		//Ingles
				OLE_SetDocumentVar( oWord, "IT_DESC"	+ AllTrim( STR( nItem ) ), AllTrim( GetAdvFVal("ZA7", "ZA7_DESING", xFilial("ZA7") + ZB5->ZB5_CODIGO, 1, "" ) )	)
			Endif

			OLE_SetDocumentVar( oWord, "IT_POL"			+ AllTrim( STR( nItem ) ), AllTrim( GetAdvFVal("ZB2", "ZB2_DESCRI", xFilial("ZB2") + ZB5->ZB5_UN, 1, "" ) )		)
			OLE_SetDocumentVar( oWord, "IT_MEDIA"		+ AllTrim( STR( nItem ) ), AllTrim( TRANSFORM( ZB5->ZB5_MEDIA, "999.999" ) )									)
			OLE_SetDocumentVar( oWord, "IT_MAIOR"		+ AllTrim( STR( nItem ) ), AllTrim( TRANSFORM( ZB5->ZB5_MAXIMA, "999.999" ) )									)
			OLE_SetDocumentVar( oWord, "IT_MENOR"		+ AllTrim( STR( nItem ) ), AllTrim( TRANSFORM( ZB5->ZB5_MINIMO, "999.999" ) )									)
			OLE_SetDocumentVar( oWord, "IT_ESPECIFIC"	+ AllTrim( STR( nItem ) ), AllTrim( ZB5->ZB5_ESPECIF )															)
			OLE_SetDocumentVar( oWord, "IT_AMOSTRAS"	+ AllTrim( STR( nItem ) ), AllTrim( TRANSFORM( ZB5->ZB5_AMOSTRAS, "9999" ) )									)
			OLE_SetDocumentVar( oWord, "IT_CONDIC"		+ AllTrim( STR( nItem ) ), "Aprovado"																			)
			OLE_SetDocumentVar( oWord, "IT_METODO"		+ AllTrim( STR( nItem ) ), NGRetSX3Box("ZB5_METODO", ZB5->ZB5_METODO )											)

			dbSelectArea("ZB5")
			dbSkip()

			//Faz a verificação antes de somar um a variavel para correta impressao do laudo de qualidade
			If !EOF() .AND. ZB5->ZB5_FILIAL = ZB4->ZB4_FILIAL .AND. ZB5->ZB5_LAUDO = ZB4->ZB4_LAUDO
				nItem	:= nItem + 1
			Endif

		Enddo

		//Atualizando variaveis do documento
		OLE_SetDocumentVar( oWord, "NITEM", LTrim( STR( nItem ) ), "" )

		// Executa a macro do Word.
    	OLE_ExecuteMacro( oWord , "tabitem" )

		//ATUALIZANDO VARIAVEIS DO WORD
		OLE_UpDateFields( oWord )

		//IMPRIMINDO DIRETAMENTE NA IMPRESSORA
		//OLE_SetProperty( oWord, oleWdPrintBack, .F. )
		//OLE_PrintFile( oWord, "ALL", /*nFrom*/, /*nTo*/, 1 /*nCopies*/)

		//SALVANDO EM FORMATO PDF
		OLE_SaveAsFile( oWord, cArqSAI + FWCodFil() + "_" + AllTrim( ZB4->ZB4_CODPRO ) + "_" + DTOS( ZB4->ZB4_DTPROD ) + ".PDF", "", "", .F., oleWdFormatPDF )

		//---Fecha o documento
		OLE_CloseFile( oWord )

		//---Fecha o Link com o Word
		OLE_CloseLink( oWord )

		MsgAlert("Laudo Qualidade gerado no diretório : " + cArqSAI + " -> " + FWCodFil() + "_" + AllTrim( ZB4->ZB4_CODPRO ) + "_" + DTOS( ZB4->ZB4_DTPROD ) + ".PDF")

	Endif

Return

