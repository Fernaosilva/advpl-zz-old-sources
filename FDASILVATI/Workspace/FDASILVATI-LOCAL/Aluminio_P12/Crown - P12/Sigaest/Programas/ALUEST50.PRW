#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE "TOPCONN.CH"


// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : ALUEST50
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Fabio (MRC)       | Manutenção de Devolução                    | 358797         
// ---------+-------------------+--------------------------------------------+---------------
// 21/03/18 | Fernando Silva    | Adicionado parametro bPost para validar a  | 371473
//          |                   | permissao de alteração                     |
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// 28/03/18 | Fernando Silva MRC| Duplicidade de linhas na ZA5               | 376866              
//          |                   | Incluido validação na chamada da função    |               
//          |                   | alterar retornado oModel antes da alteracao|               
//          |                   | chamado 371473                             |               
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function ALUEST50()

	LOCAL oBrowse

	oBrowse := FWmBrowse():New()
	oBrowse:SetAlias("ZA4")
	oBrowse:SetDescription("Cadastro de Devolução")

	oBrowse:AddLegend("ZA4_STATUS == '0'", "BR_VERMELHO"	, "Bloqueado"					)
	oBrowse:AddLegend("ZA4_STATUS == '1'", "BR_AMARELO"		, "Aprovado N1"					)
	oBrowse:AddLegend("ZA4_STATUS == '2'", "BR_AZUL"		, "Aguard. Aprovação N1/N2"		)
	oBrowse:AddLegend("ZA4_STATUS == '3'", "BR_VERDE"		, "Aprovado N2 e Aguar. ARMC"	)
	oBrowse:AddLegend("ZA4_STATUS == '4'", "BR_LARANJA"		, "Aprovado e Aguar. NFE"		)
	oBrowse:AddLegend("ZA4_STATUS == '5'", "BR_PRETO"		, "Processo Finalizado"			)
	oBrowse:AddLegend("ZA4_STATUS == '7'", "BR_CANCEL"		, "Residu"						)

	oBrowse:Activate()

Return NIL



// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : MenuDef
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Fabio (MRC)       | Funcao para definição de opções do menu    | 358797
// ---------+-------------------+--------------------------------------------+---------------
// 31/05/17 | Andre (MRC)       | Adicionado botão Re-Enviar WF e Elim. Resi | 364345
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function MenuDef()

	LOCAL aRotina := {}

	ADD OPTION aRotina Title "Visualizar"			Action "VIEWDEF.ALUEST50"				OPERATION 2 ACCESS 0
	ADD OPTION aRotina Title "Incluir"				Action "VIEWDEF.ALUEST50"				OPERATION 3 ACCESS 0
	ADD OPTION aRotina Title "Alterar"				Action "VIEWDEF.ALUEST50"				OPERATION 4 ACCESS 0
	ADD OPTION aRotina Title "Excluir"				Action "VIEWDEF.ALUEST50"				OPERATION 5 ACCESS 0

	ADD OPTION aRotina Title "Visualizar Etapa 2"	Action "U_fManutencao('V')"				OPERATION 2 ACCESS 0
	ADD OPTION aRotina Title "Inserir Etapa 2"		Action "U_fManutencao('I')"				OPERATION 2 ACCESS 0
	ADD OPTION aRotina Title "Alterar Etapa 2"		Action "U_fManutencao('A')"				OPERATION 2 ACCESS 0
	ADD OPTION aRotina Title "Excluir Etapa 2"		Action "U_fManutencao('E')"				OPERATION 2 ACCESS 0

	ADD OPTION aRotina Title "Atualiza NF Abat."	Action "U_fAtuNFDev( 'A', ZA4->ZA4_FILIAL, ZA4->ZA4_CODIGO, ZA4->ZA4_CODCLI, ZA4->ZA4_LOJCLI, ZA5->ZA5_CODPRO )"	OPERATION 2 ACCESS 0

	ADD OPTION aRotina Title "Consulta NF Abat."	Action "U_fAtuNFDev( 'C', ZA4->ZA4_FILIAL, ZA4->ZA4_CODIGO, ZA4->ZA4_CODCLI, ZA4->ZA4_LOJCLI, ZA5->ZA5_CODPRO )"	OPERATION 2 ACCESS 0

	//Chamado : 364345
	ADD OPTION aRotina Title "Reenviar WF N1"		Action "U_fEnviaWF"						OPERATION 2 ACCESS 0

	//Chamado : 364345
	If RetCodUsr() $ GetMV("CE_USRRES")
		ADD OPTION aRotina Title "Elim. Residuo"	Action "U_fResiduo"						OPERATION 2 ACCESS 0
	Endif

Return aRotina



// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : ModelDef
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Fabio (MRC)       | Funcao para criação de definicao de modelo | 358797
// ##########################################################################################
STATIC Function ModelDef()

	LOCAL oModel
	LOCAL oStruZA4 		:= FWFormStruct( 1, "ZA4", /*bAvalCampo*/, /*lViewUsado*/ )
	LOCAL oStruZA5 		:= FWFormStruct( 1, "ZA5", /*bAvalCampo*/, /*lViewUsado*/ )
    LOCAL nZA5TOTAL		:= 0
    LOCAL nZA5QUANT		:= 0
	
	//371473.I - 20/03/2018 - FERNANDO SILVA - oModel := MPFormModel():New('ALE50MVC', /*bPreValidacao*/, /*bPosValidacao*/, { |oMdl| fGRVZA4(oMdl) } /*bCommit*/, /*bCancel*/ )
    //#376866.o - 28/03/2018- Fernando Silva - Retornado alteração e incluido validação na chamada fa função alterar.
	oModel := MPFormModel():New('ALE50MVC', /*bPreValidacao*/, /*bPosValidacao*/, { |oMdl| fGRVZA4(oMdl) } /*bCommit*/, /*bCancel*/ ) 
    
	oModel:AddFields("ZA4MASTER", /*cOwner*/, oStruZA4 )
	oModel:AddGrid("ZA5DETAIL", "ZA4MASTER", oStruZA5, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )

	// Faz relaciomaneto entre os compomentes do model                
	
	oModel:SetRelation("ZA5DETAIL", { { "ZA5_FILIAL", 'xFilial("ZA5")' }, { "ZA5_CODIGO", "ZA4_CODIGO" } }, ZA5->( IndexKey( 1 ) ) )

	oModel:SetPrimaryKey( { "ZA4_FILIAL", "ZA4_CODIGO" } )

	// Liga o controle de nao repeticao de linha
	oModel:GetModel("ZA5DETAIL"):SetUniqueLine( {"ZA5_FILIAL", "ZA5_ITEM", "ZA5_CODPRO" } )

	// Determina se é opcional a inserção de detalhes da devolução
	oModel:GetModel("ZA5DETAIL"):SetOptional( .F. )

	// Adiciona a descricao do Modelo de Dados
	oModel:SetDescription("Cadastro de Devoluções - ETAPA 01")
	oModel:GetModel("ZA4MASTER"):SetDescription("Dados do Cliente")
	oModel:GetModel("ZA5DETAIL"):SetDescription("Dados da Devolução")

	// Realiza validação da Model - Neste caso estou validando Alteração e Exclusao
    oModel:SetVldActive( { | oModel | fVldModel( oModel ) } )

Return( oModel )



// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : ViewDef
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Fabio (MRC)       | Funcao para criação de definicao de visual.| 358797
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function ViewDef()

	LOCAL oView
	LOCAL oModel   	:= ModelDef()
	LOCAL oStruZA4 	:= FWFormStruct( 2, "ZA4" )
	LOCAL oStruZA5 	:= FWFormStruct( 2, "ZA5" )

	// Cria o objeto de View
	oView := FWFormView():New()
	oView:SetModel( oModel )

	//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
	oView:AddField( "VIEW_ZA4", oStruZA4, "ZA4MASTER" )
	oView:AddGrid( "VIEW_ZA5", oStruZA5, "ZA5DETAIL" )

	// Criar um "box" horizontal para receber algum elemento da view
	oView:CreateHorizontalBox("SUPERIOR", 60 )
	oView:CreateHorizontalBox("INFERIOR", 40 )

	// Relaciona o ID da View com o "box" para exibicao
	oView:SetOwnerView("VIEW_ZA4", "SUPERIOR" )
	oView:SetOwnerView("VIEW_ZA5", "INFERIOR" )

	// Define campos que terao Auto Incremento
	oView:AddIncrementField("VIEW_ZA5", "ZA5_ITEM" )

	//Criar novo botao na barra de botoes
	oView:AddUserButton("Listar Apuração", "CLIPS", { |oView| U_fALUE50_A() }, /*cToolTip*/, /*nShortCut*/, { MODEL_OPERATION_INSERT, MODEL_OPERATION_UPDATE } )

	// Liga a identificacao do componente
	oView:EnableTitleView("VIEW_ZA5", "Itens")

    //Força o fechamento da janela na confirmação
    oView:SetCloseOnOk( { || .T. } )

Return oView






// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : fVldModel()
// Definic: ZA4_STATUS ( 0=Bloqueado;1=Aprovado N1;2=Aguar. Aprovacao N1/N2;3=Aguar. 
//        : ARMC;4=Aguard. NFE;5=Processo Finalizado;6=Nao Aprovado;7=Residuo )
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Andre (MRC)       | Função quer verifica se pode alterar o     | 358797
//          |                   | registro                                   |
// ---------+-------------------+--------------------------------------------+---------------
// 16/08/17 | Andre (MRC)       | Ajustado condições para permitir exclusao  | 367993
//          |                   | do processo armc                           |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function fVldModel( oMdl )

	LOCAL nOperation 	:= oMdl:GetOperation()
	LOCAL oModelZA4		:= oMdl:GetModel("ZA4MASTER")
	LOCAL lRet			:= .T.
    
	//VALIDANDO REGRA DE ALTERAÇÃO
	If nOperation == MODEL_OPERATION_DELETE //CHAMADO 371473 If nOperation == MODEL_OPERATION_UPDATE .OR. nOperation == MODEL_OPERATION_DELETE

		//Andre (MRC) - Chamado :  367993
		//Ajusta codigo para permitir que seja excluído Processo (ARMC) quando Status for diferente de 5 - Processo Finalizado
		If ZA4->ZA4_STATUS = "5"
			lRet := .F.
			MsgInfo("Alteração/Exclusão não permitido" + CRLF+CRLF + "Processo já Finalizado", "AVISO")
		Else                                                        	
			//Realiza a exclusão dos dados independente do status que encontra-se
			//Excluindo ZA5
			dbSelectArea("ZA5")
			dbSetOrder( 1 )
			If dbSeek( xFilial("ZA5") + ZA4->ZA4_CODIGO )

				While !EOF() .AND. ZA5->ZA5_FILIAL = ZA4->ZA4_FILIAL .AND. ZA5->ZA5_CODIGO = ZA4->ZA4_CODIGO
					If RecLock("ZA5", .F.)
						dbDelete()
						MsUnLock()
					Endif

					dbSelectArea("ZA5")
					dbSkip()
				Enddo

			Endif

			//Excluindo ZA6
			dbSelectArea("ZA6")
			dbSetOrder( 1 )
			If dbSeek( xFilial("ZA6") + ZA4->ZA4_CODIGO )

				If RecLock("ZA6", .F.)
					dbDelete()
					MsUnLock()
				Endif
			Endif

			//Excluindo ZB8
			dbSelectArea("ZB8")
			dbSetOrder( 1 )
			If dbSeek( xFilial("ZB8") + ZA4->ZA4_CODIGO )

				While !EOF() .AND. ZB8->ZB8_FILIAL = ZA4->ZA4_FILIAL .AND. ZB8->ZB8_CODIGO = ZA4->ZA4_CODIGO
					If RecLock("ZB8", .F.)
						dbDelete()
						MsUnLock()
					Endif

					dbSelectArea("ZB8")
					dbSkip()
				Enddo
			Endif

			//Excluindo SZD
			dbSelectArea("SZD")
			dbSetOrder( 3 )
			If dbSeek( xFilial("SZD") + ZA4->ZA4_NUM + ZA4->ZA4_SERIE + ZA4->ZA4_PARCEL + MVPROVIS + ZA4->ZA4_CODCLI + ZA4->ZA4_LOJCLI )
				If RecLock("SZD", .F.)
					dbDelete()
					MsUnLock()
				Endif
			Endif

			//Excluindo SE1
			dbSelectArea("SE1")
			dbSetOrder( 1 )
			If dbSeek( xFilial("SE1") + ZA4->ZA4_SERIE + ZA4->ZA4_NUM + ZA4->ZA4_PARCELA + MVPROVIS )
				If RecLock("SE1", .F.)
					dbDelete()
					MsUnLock()
				Endif
			Endif

			//Excluindo ZA4
			dbSelectArea("ZA4")
			dbSetOrder( 1 )
			If dbSeek( xFilial("ZA4") + ZA4->ZA4_CODIGO )

				If RecLock("ZA4", .F.)
					dbDelete()
					MsUnLock()
				Endif

			Endif

			MsgInfo("Exclusão realizada", "AVISO")

			//Parametro passado como falso para não abrir a janela
			lRet := .F.

		Endif
    //#376866.bn - 28/03/2018 - Fernando Silva Inlcuida validação na chamada da função alterar.
	ElseIf 	nOperation == MODEL_OPERATION_UPDATE
		
		If ZA4->ZA4_STATUS $ "1|3|4|5|7"
			lRet := .F.
			Help(nil,nil,"Problema",Nil,"Alteração/Exclusão não permitido" + CRLF+CRLF + "Processo em Andamento";
			,1,0, NIL, NIL, NIL, NIL, NIL, {"Na necessidade de alteração" +CRLF+"Cancelar o Processo."})
		Endif

	Endif
    //#376866.en - 28/03/2018 - Fernando Silva 
Return( lRet )



// ##########################################################################################
// Projeto    : A007/15 - Devolução de Cliente
// Modulo     : SIGACOM
// Fonte      : fGRVZA4()
// Definição  : ZA4_STATUS ( 0=Bloqueado;1=Aprovado N1;2=Aguar. Aprovacao N1/N2;3=Aguar. 
//            : ARMC;4=Aguard. NFE;5=Processo Finalizado;6=Nao Aprovado;7=Residuo )
//            :
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Andre (MRC)       | Função para atualizar aprovador no cadastro| 358797
//          |                   | de devolução                               |
// ---------+-------------------+--------------------------------------------+---------------
// 10/05/17 | Andre (MRC)       | Implementação de Mensagem Verificando      | 364041
//          |                   | se existe título já imputado no financeiro |
// ---------+-------------------+--------------------------------------------+---------------
// 21/03/18 | Fernando Silva    | Ajustado validação de alteração adcionado  | 364041
//          |                   | bPost no MVFormModel para validar a altera |
//          |                   | cao e não gravar os dados caso a alteração | 
//          |                   | tenham algum bloqueio                      |
//          |                   | alterados MsgInfo por Help para mensagem   |       
//          |                   | de erro do bPost.                          |
// ---------+-------------------+--------------------------------------------+---------------
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function fGRVZA4( oMdl )

	LOCAL lRet				:= .T.
	LOCAL nOperation 		:= oMdl:GetOperation()
	LOCAL cFilZA4			:= oMdl:GetValue( "ZA4MASTER", "ZA4_FILIAL" )
	LOCAL cCodigo			:= oMdl:GetValue( "ZA4MASTER", "ZA4_CODIGO" )
	LOCAL cStatus			:= oMdl:GetValue( "ZA4MASTER", "ZA4_STATUS" )
	
	

	//INVOCANDO A GRAVAÇÃO DO MODELO
	////371473.o - 20/03/2018 - FERNANDO SILVA - FWFormCommit( oMdl )-fernando

	If nOperation == MODEL_OPERATION_INSERT
		
		FWFormCommit( oMdl )
		//POSICIONANDO NA TABELA ZA4
		dbSelectArea("ZA4")
		dbSetOrder( 1 )
		dbSeek( xFilial("ZA4") + cCodigo )

		//Chamado: 364041
		//Descric: Adicionado pesquisa de título provisorio
		//Função responsavel para iniciar envio de workflow de divergencia para aprovação da devolução
		If U_fProcDiverg( cFilZA4, cCodigo )
			//Retornando falso para não deixar salvar registro por problema na gravação dos dados
			//nas tabela de divergencia SZD e titulo SE1

			MsgInfo("Foi apresentado inconsistência na geração do envio do WorkFlow" + CRLF+CRLF + "Processo será Abortado", "AVISO")
			lRet := .F.
		
		Endif

	ElseIf 	nOperation == MODEL_OPERATION_UPDATE
		
		If ZA4->ZA4_STATUS $ "1|3|4|5|7"
			lRet := .F.
			Help(nil,nil,"Problema",Nil,"Alteração/Exclusão não permitido" + CRLF+CRLF + "Processo em Andamento";
			,1,0, NIL, NIL, NIL, NIL, NIL, {"Na necessidade de alteração" +CRLF+"Cancelar o Processo."})
			//371473.I - 21/03/2018 - FERNANDO SILVA - MsgInfo("Alteração/Exclusão não permitido" + CRLF+CRLF + "Processo em Andamento", "AVISO")
		    //Descr. Alterado Mensagem para Help devido a validação bpost do MPFomModel
		Else

			//Chamado: 364041
			//Descric: Adicionado pesquisa de título provisorio
			//Verificando se existe Título PR, e caso exista não deixa alterar enquanto não for excluido o mesmo
			dbSelectArea("SE1")
			dbSetOrder( 1 )
			If dbSeek( xFilial("SE1") + ZA4->ZA4_SERIE + ZA4->ZA4_NUM + ZA4->ZA4_PARCELA + MVPROVIS )
					Help(nil,nil,"Problema",Nil,"Identificado Título Provisório no Financeiro"												+CRLF +;
												"Prefixo: " + ZA4->ZA4_SERIE + " Título: " + ZA4->ZA4_NUM + " Parcela: " + ZA4->ZA4_PARCELA	+CRLF ;
				 		,1,0, NIL, NIL, NIL, NIL, NIL, {"Solicite Exclusão do Título Provisório antes de alterar processo"})
				//371473.I - 21/03/2018 - FERNANDO SILVA -
				/*MsgStop("Identificado Título Provisório no Financeiro"											+ CRLF+CRLF +;
						//"Prefixo: " + ZA4->ZA4_SERIE + " Título: " + ZA4->ZA4_NUM + " Parcela: " + ZA4->ZA4_PARCELA	+ CRLF+CRLF +;
				 		//"Solicite Exclusão do Título Provisório antes de alterar processo", "ATENÇÃO" )*/
				lRet := .F.
			Else

				//Função responsavel para iniciar envio de workflow de divergencia para aprovação da devolução
				If U_fProcDiverg( cFilZA4, cCodigo )
					//Retornando falso para não deixar salvar registro por problema na gravação dos dados
					//nas tabela de divergencia SZD e titulo SE1
					MsgInfo("Inconsistência na geração do processo de envio do workflow" + CRLF+CRLF + "Processo Abortado", "AVISO")
					
					lRet := .F.
				Endif

			Endif

		Endif
  
	Endif                                       

Return( lRet)
                                                                     

//371473.b - Validação para Alteração inclusão do bPos gravação do


// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : ALUE50_B
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Fabio (MRC)       | Retorna NtFiscal faturado no periodo       | 358797
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function fALUE50_A()

	PRIVATE aCpoBrw			:= {}
	PRIVATE aRotina			:= {}
	PRIVATE noBrowse		:= 8
	PRIVATE cCadastro		:= "Faturamento Realizado no Periodo de Apuração"
	PRIVATE cAliasTRB		:= GetNextAlias()
	PRIVATE cMarca			:= GetMark()
	PRIVATE cArqTrabTRB

	PRIVATE aRotina		:= { { OemToAnsi("Pesquisar")	, "AxPesqui", 0, 1 }, ;
						 	 { OemToAnsi("Visualizar")	, "AxVisual", 0, 2 } }


	MsAguarde( { || U_fTBNFPeriodo() }	, "Aguarde...", "Selecionando Notas do Periodo de Apuração", .T. )

	mBrowse(08, 03, 16, 75, cAliasTRB, aCpoBrw, /*cCpo*/, /*nPar*/, /*cCorFun*/, /*nClickDef*/, /*aColors*/, /*cTopFun*/, /*cBotFun*/, /*nPar14*/, /*bInitBloc*/, /*lNoMnuFilter*/, /*lSeeAll*/, /*lChgAll*/, /*cExprFilTop*/, /*nInterval*/, /*uPar22*/, /*uPar23*/ )

	dbSelectArea( cAliasTRB )
	dbCloseArea()

	//APAGANDO TABELA TEMPORARIA
	If !Empty( cArqTrabTRB )
		If File( cArqTrabTRB + ".*" )
			FErase( cArqTrabTRB + ".*" )
		Endif
	Endif

Return



// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : fTBNFPeriodo
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Fabio (MRC)       | Funcao p/ montar tabela temporaria         | 358797
//          |                   | que sera utilizada na funcao fALUE50_B     |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function fTBNFPeriodo()

	LOCAL cQuery	:= ""
	LOCAL aStru		:= {}
	LOCAL _cTipo	:= "N"

	cQuery  := " SELECT "
	cQuery	+= "     SD2.D2_DOC, SD2.D2_PRUNIT, SD2.D2_SERIE, SD2.D2_COD, SB1.B1_DESC, SB1.B1_PESO AS PESOLIQ, SB1.B1_PESOBR "
	cQuery	+= " FROM " + RetSQLName("SB1") + " SB1, " + RetSQLName("SD2") + " SD2 "
	cQuery	+= " WHERE "
	cQuery	+= "     SD2.D2_FILIAL  = '" + xFilial("SD2") + "'"
	cQuery	+= " AND SB1.B1_FILIAL  = SD2.D2_FILIAL "
	cQuery	+= " AND SB1.B1_COD     = SD2.D2_COD "
	cQuery	+= " AND SD2.D2_CLIENTE = '" + M->ZA4_CODCLI + "'"
	cQuery	+= " AND SD2.D2_LOJA    = '" + M->ZA4_LOJCLI + "'"
	cQuery	+= " AND SD2.D2_EMISSAO >= '" + DTOS( M->ZA4_APUDE ) + "'"
	cQuery	+= " AND SD2.D2_EMISSAO <= '" + DTOS( M->ZA4_APUATE ) + "'"
	cQuery	+= " AND SD2.D2_TIPO    = '" + _cTipo + "'"
	cQuery	+= " AND SD2.D2_TP      = 'PA' "
	cQuery	+= " AND SD2.D_E_L_E_T_ = ' ' "
	cQuery	+= " AND SD2.D_E_L_E_T_ = ' ' "
	cQuery	+= " AND SB1.D_E_L_E_T_ = ' ' "
	cQuery	:= ChangeQuery( cQuery )

	//CAMPOS DO MBROWSE
	AAdd(aCpoBrw, {"Nt. Fiscal"		, "D2_DOC"			, "C", 09, 00, PesqPict("SD2", "D2_DOC")			} )
	AAdd(aCpoBrw, {"Serie"				, "D2_SERIE"		, "C", 03, 00, PesqPict("SD2", "D2_SERIE")			} )
	AAdd(aCpoBrw, {"Produto"			, "D2_COD"			, "C", 15, 00, PesqPict("SD2", "D2_COD")			} )
	AAdd(aCpoBrw, {"Descrição"		, "B1_DESC"			, "C", 30, 00, PesqPict("SB1", "B1_DESC")			} )
	AAdd(aCpoBrw, {"Pr.Unitario"		, "D2_PRUNIT"		, "N", 16, 08, PesqPict("SD2", "D2_PRCVEN")		} )
	AAdd(aCpoBrw, {"Peso Liq."		, "PESOLIQ"			, "N", 12, 05, PesqPict("SB1", "B1_PESO")			} )
	AAdd(aCpoBrw, {"Peso Brut."		, "B1_PESOBR"	, "N", 14, 05, PesqPict("SB1", "B1_PESOBR")		} )

	AAdd(aStru, {"TROK"				, "C", 02, 00} )
	AAdd(aStru, {"D2_DOC"			, "C", 09, 00} )
	AAdd(aStru, {"D2_SERIE"		, "C", 03, 00} )
	AAdd(aStru, {"D2_COD"			, "C", 15, 00} )
	AAdd(aStru, {"B1_DESC"		, "C", 30, 00} )
	AAdd(aStru, {"D2_PRUNIT"		, "N", 16, 08} )
	AAdd(aStru, {"PESOLIQ"		, "N", 12, 05} )
	AAdd(aStru, {"B1_PESOBR"	, "N", 14, 05} )

	If Select( cAliasTRB ) > 0
		dbSelectArea( cAliasTRB )
		dbCloseArea()
	Endif

	cArqTrabTRB := CriaTrab( aStru, .T.)
	dbUseArea(.T., __LocalDriver, cArqTrabTRB, cAliasTRB, .T., .F.)
	IndRegua( cAliasTRB, ( cArqTrabTRB + "A" ), "TROK", , , "Indexando registros....")

	dbClearIndex()

	dbSetIndex( ( cArqTrabTRB + "A" ) + OrdBagExt() )

	Processa( {|| SqlToTrb( cQuery, aStru, cAliasTRB ) } )

Return




//------------------------------------------------------- AUTORIZAÇÃO DE DEVOLUÇÃO DO CLIENTE - ARMC -------------------------------------------------------//

// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : andre.fra
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Andre (MRC)       | Monta janela para edição dos dados         | 358797
// ---------+-------------------+--------------------------------------------+---------------
// 31/05/17 | Andre (MRC)       | Adicionando regras para permitir digirar   | 364345
//          |                   | mais de uma nota fiscal do cliente         |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function fManutencao( pOpcao )

	LOCAL cTexto		:= "Add NF Cli"

	PRIVATE cCodigo		:= SPACE( 06 )
	PRIVATE dEmissa		:= dDataBase
	PRIVATE nNumRAC	:= 0
	PRIVATE cCodCli		:= SPACE( 06 )
	PRIVATE cLojCli		:= SPACE( 02 )
	PRIVATE cNomCli		:= SPACE( 50 )
	PRIVATE cDscSet		:= SPACE( 30 )
	PRIVATE cDscInc		:= SPACE( 30 )
	PRIVATE cMesRef		:= SPACE( 30 )
	PRIVATE dApuDe		:= dDataBase
	PRIVATE dApuAte		:= dDataBase

	PRIVATE aListaDisp	:= {"1=Analise Qualidade", "2=Sucata", "3=Estoque", "4=Analise Carga"}
	PRIVATE nListaDisp	:= SPACE( 01 )

	PRIVATE cNFCTRC	:= SPACE( 09 )
	PRIVATE cSRCTRC	:= SPACE( 03 )
	PRIVATE cFORNEC	:= SPACE( 06 )
	PRIVATE cLFORNE	:= SPACE( 02 )
	PRIVATE cMOTORI	:= SPACE( 50 )
	PRIVATE cPLCAVA	:= SPACE( 07 )
	PRIVATE cPLCARR	:= SPACE( 07 )

	PRIVATE aListaVol	:= {"1=Blocos", "2=Palete", "3=Big Bag", "4=Cx Papelao", "5=Saco Plastico"}
	PRIVATE nListaVol	:= SPACE( 01 )

	PRIVATE cVOLUME	:= SPACE( 30 )

	//Chamado : 364345
	//Data    : 31/05/17
	//PRIVATE cNFCLIE		:= SPACE( 09 )
	//PRIVATE cSRCLIE		:= SPACE( 03 )

	PRIVATE cNFABAT	:= SPACE( 09 )
	PRIVATE cSRABAT	:= SPACE( 03 )

	PRIVATE lEdicao		:= .F.

	PRIVATE aCpoBro		:= {}

	aCpoBro		:= { {"MARCA"			, , " "					, "  "					}, ;
					 {"ZA5_CODPRO"		, , "Produto"			, "@!"					}, ;
					 {"ZA5_DSCPRO"		, , "Descrição"			, "@!"					}, ;
					 {"ZA5_QUANT"		, , "Quantidade"		, "@E 999,999,999.9999"	}, ;
					 {"ZA5_PRCUNI"		, , "Preço Unitário"	, "@E 999,999,999.9999"	}, ;
					 {"ZA5_TOTAL"		, , "Total"				, "@E 999,999,999.9999"	}, ;
					 {"ZA5_PESUNI"		, , "Peso Unitário"		, "@E 999,999,999.9999"	}, ;
					 {"ZA5_PESTOT"		, , "Peso Total"		, "@E 999,999,999.9999"	}, ;
					 {"ZA5_NFREF"		, , "Nt Referência"		, "@!"					} }

	//AJUSTANDO PARAMETRO DE EDICAO DE CAMPO
	DO CASE
		CASE pOpcao == "V"
			lEdicao := .T.
		CASE pOpcao == "I"
			lEdicao := .F.
			dbSelectArea("ZA4")
			If ZA4->ZA4_STATUS == "0"					//Bloqueado
				MsgInfo("Aguardando Aprovação N1 do Processo ETAPA 01", "ALERTA")
				Return .F.
			ElseIf ZA4->ZA4_STATUS == "1"				//Aprovado N1
				MsgInfo("Aguardando Aprovação N2 do Processo ETAPA 02", "ALERTA")
				Return .F.
			ElseIf ZA4->ZA4_STATUS == "2"				//Aprovado N1/N2
				MsgInfo("Aguardando Aprovação N1/N2 do Processo ETAPA 02", "ALERTA")
				Return .F.
			ElseIf ZA4->ZA4_STATUS == "4"				//Aprovado N1 e Aguardando NFE
				MsgInfo("ARMC já inserida", "ALERTA")
				Return .F.
			ElseIf ZA4->ZA4_STATUS $ "5|7|"				//Processo Encerrado
				MsgInfo("Processo já Finalizado", "ALERTA")
				Return .F.
			Endif
		CASE pOpcao == "A"
			lEdicao := .F.
			If ZA4->ZA4_STATUS == "0"					//Bloqueado
				MsgInfo("Aguardando Aprovação N1 do Processo ETAPA 01", "ALERTA")
				Return .F.
			ElseIf ZA4->ZA4_STATUS == "1"				//Aprovado N1
				MsgInfo("Aguardando Aprovação N2 do Processo ETAPA 02", "ALERTA")
				Return .F.
			ElseIf ZA4->ZA4_STATUS == "2"				//Aprovado N1/N2
				MsgInfo("Aguardando Aprovação N1/N2 do Processo ETAPA 02", "ALERTA")
				Return .F.
			ElseIf ZA4->ZA4_STATUS == "4"				//Aprovado N1 e Aguardando NFE
				MsgInfo("ARMC já inserida", "ALERTA")
				If !MsgYesNo("Alterar mesmo assim ?", "AVISO")
					Return .F.
				Endif
			ElseIf ZA4->ZA4_STATUS $ "5|7|"				//Processo Encerrado
				MsgInfo("Processo já Finalizado", "ALERTA")
				Return .F.
			Else
				Return .F.
			Endif
		CASE pOpcao == "E"
			lEdicao := .T.
			cTexto	:= "Exc NF Cli"
			If ZA4->ZA4_STATUS $ "0|1"					//0=Bloqueado ; 1=Aprovado N1
				Return .F.
			ElseIf ZA4->ZA4_STATUS $ "5|7|"				//Processo Encerrado
				MsgInfo("Processo já Finalizado", "ALERTA")
				Return .F.
			Endif
	ENDCASE

	SetPrvt("oFont1"	, "oWindow"	, "oSay1"			, "oSay2"		, "oSay3"		, "oSay4"		, "oSay5"		, "oSay6"		, "oSay7"		, "oSay8"		, "oSay9"	, "oSay10"	)
	SetPrvt("oSay12"	, "oSay13"		, "oSay14"		, "oSay15"		, "oSay16"		, "oSay17"		, "oSay18"		, "oSay19"		, "oSay20"		, "oSay21"		, "oSay22"				)
	SetPrvt("oSay24"	, "oSay25"		, "oSay26"		, "oSay27"		, "oSay28"		, "oBROWSER"	, "oGet1"		, "oGet2"		, "oGet3"		, "oGet4"		, "oGet5"				)
	SetPrvt("oGet7"		, "oGet8"		, "oGet9"		, "oGet10"		, "oGet11"		, "oGet12"		, "oCBox1"		, "oGet13"		, "oGet14"		, "oGet15"		, "oGet16"				)
	SetPrvt("oGet18"	, "oGet19"		, "oCBox2"		, "oGet20"		, "oGet21"		, "oGet22"		, "oGet23"		, "oGet24")

	SetPrvt("oBTNConfirma", "oBTNCancela", "oBTNAddNFCli", "oBTNLstNF")

	oFont1		:= TFont():New( "MS Sans Serif", 0, -19, , .T., 0, , 700, .T., .T., , , , , , )

	oWindow		:= MSDialog():New( 086, 230, 548, 1358, "Autorização do Recebimento de Material de Cliente", , , .F., , , , , , .T., , , .T. )

   		oSay1		:= TSay():New( 008, 008, { || "Informação DEVOLUÇÃO"			}, oWindow, , oFont1, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 540, 012 )
		oSay2		:= TSay():New( 027, 008, { || "Cod. Processo"					}, oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 036, 008 )
		oSay3		:= TSay():New( 027, 085, { || "Data"							}, oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 015, 008 )
		oSay4		:= TSay():New( 027, 146, { || "Nr. RAC"							}, oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 022, 010 )
		oSay6		:= TSay():New( 027, 212, { || "Cod. Cliente"					}, oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 032, 010 )
		oSay7		:= TSay():New( 027, 285, { || "Loja"							}, oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 015, 010 )
		oSay8		:= TSay():New( 027, 334, { || "Nome"							}, oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 018, 010 )
		oSay9		:= TSay():New( 044, 008, { || "Setor"							}, oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 018, 010 )
		oSay10		:= TSay():New( 044, 153, { || "Incidente"						}, oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 027, 010 )
		oSay11		:= TSay():New( 044, 280, { || "Mês Ref."						}, oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 027, 010 )
		oSay12		:= TSay():New( 044, 353, { || "Apuração De"						}, oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 033, 010 )
		oSay13		:= TSay():New( 044, 440, { || "Apuração Ate"					}, oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 036, 010 )
		oSay14		:= TSay():New( 145, 009, { || "Preenchimento da ARMC"			}, oWindow, , oFont1, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 540, 012 )
		oSay15		:= TSay():New( 165, 008, { || "Disposição"						}, oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 032, 008 )
		oSay16		:= TSay():New( 166, 113, { || "Nr. CTRC"						}, oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 032, 008 )
		oSay17		:= TSay():New( 166, 194, { || "Série"							}, oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 018, 008 )
		oSay18		:= TSay():New( 166, 247, { || "Transport."						}, oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 029, 008 )
		oSay19		:= TSay():New( 166, 320, { || "Loja"							}, oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 016, 008 )
		oSay20		:= TSay():New( 166, 373, { || "Motorista"						}, oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 027, 008 )
		oSay21		:= TSay():New( 183, 008, { || "Placa Cavalo"					}, oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 032, 008 )
		oSay22		:= TSay():New( 183, 113, { || "Placa Carreta"					}, oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 032, 008 )
		oSay23		:= TSay():New( 183, 194, { || "Tipo Volume"						}, oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 032, 008 )
		oSay24		:= TSay():New( 183, 287, { || "Volume"							}, oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 032, 008 )

		//Chamado : 364345
		//Data    : 31/05/17
		//oSay25		:= TSay():New( 184, 376, { || "NF Cliente"}				, oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 032, 008 )
		//oSay26		:= TSay():New( 184, 453, { || "Série"}					, oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 019, 008 )

		oSay27		:= TSay():New( 200, 008, { || "NF Abatimento"					}, oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 036, 008 )
		oSay28		:= TSay():New( 200, 112, { || "Série"								}, oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 020, 008 )

	//MONTANDO TABELA TEMPORARIA COM INFORMAÇÕES DOS PRODUTO CONTIDOS NO PROCESSO DE DEVOLUÇÃO
	fMontaTMPZA5( ZA4->ZA4_FILIAL, ZA4->ZA4_CODIGO )

	oBROWSER	:= MsSelect():New( "TMPZA5", "MARCA", "", aCpoBro, .F., .F., { 064, 008, 136, 548 }, , ,  oWindow )

	//ATRIBUINDO DADOS AS VARIAVEIS
	oGet1	:= TGet():New( 027, 046, { |u| If( PCount() > 0, cCodigo	:= u, cCodigo ) }, oWindow, 036, 008, "@!"		, , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .T., .F., "", "cCodigo", , )
	cCodigo	:= ZA4->ZA4_CODIGO

	oGet2 	:= TGet():New( 027, 100, { |u| If( PCount() > 0, dEmissa	:= u, dEmissa ) }, oWindow, 041, 008, "99/99/99", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .T., .F., "", "dEmissa", , )
	dEmissa	:= ZA4->ZA4_EMISSA

	oGet3 	:= TGet():New( 027, 174, { |u| If( PCount() > 0, nNumRAC	:= u, nNumRAC ) }, oWindow, 026, 008, ''		, , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .T., .F., "", "nNumRAC", , )
	nNumRAC	:=  ZA4->ZA4_NUMRAC

	oGet5 	:= TGet():New( 027, 247, { |u| If( PCount() > 0, cCodCli	:= u, cCodCli ) }, oWindow, 028, 008, ''		, , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .T., .F., "", "cCodCli", , )
	cCodCli	:= ZA4->ZA4_CODCLI

	oGet6 	:= TGet():New( 027, 308, { |u| If( PCount() > 0, cLojCli	:= u, cLojCli ) }, oWindow, 019, 008, ''		, , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .T., .F., "", "cLojCli", , )
	cLojCli := ZA4->ZA4_LOJCLI

	oGet7 	:= TGet():New( 027, 353, { |u| If( PCount() > 0, cNomCli	:= u, cNomCli ) }, oWindow, 126, 008, ''		, , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .T., .F., "", "cNomCli", , )
	cNomCli := ZA4->ZA4_NOMCLI

	oGet8 	:= TGet():New( 044, 027, { |u| If( PCount() > 0, cDscSet	:= u, cDscSet ) }, oWindow, 117, 008, ''		, , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .T., .F., "", "cDscSet", , )
	cDscSet := ZA4->ZA4_DSCSET

	oGet9 	:= TGet():New( 044, 180, { |u| If( PCount() > 0, cDscInc	:= u, cDscInc ) }, oWindow, 092, 008, ''		, , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .T., .F., "", "cDscInc", , )
	cDscInc := ZA4->ZA4_DSCINC

	oGet10	:= TGet():New( 044, 305, { |u| If( PCount() > 0, cMesRef	:= u, cMesRef ) }, oWindow, 039, 008, ''		, , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .T., .F., "", "cMesRef", , )
	cMesRef :=  NGRetSX3Box("ZA4_MESREF", ZA4->ZA4_MESREF )

	oGet11	:= TGet():New( 044, 390, { |u| If( PCount() > 0, dApuDe	:= u, dApuDe ) }, oWindow, 039, 008, ''				, , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .T., .F., "", "dApuDe", , )
	dApuDe	:= ZA4->ZA4_APUDE

	oGet12	:= TGet():New( 044, 479, { |u| If( PCount() > 0, dApuAte	:= u, dApuAte ) }, oWindow, 039, 008, ''		, , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .T., .F., "", "dApuAte", , )
	dApuAte	:= ZA4->ZA4_APUATE

	//POSICIONANDO NA TABELA ZA5 - ITENS DA DEVOLUCAO
	Posicione("ZA5", 1, xFilial("ZA5") + cCodigo, "ZA5_CODIGO")

	//POSICIONANDO NA TABELA ZA6 - ARMC DE DEVOLUCAO
	Posicione("ZA6", 1, xFilial("ZA6") + cCodigo, "ZA6_CODIGO")

	oCBox1	:= TComboBox():New( 165, 044, {|u| If( PCount() > 0, nListaDisp := u, nListaDisp ) }, aListaDisp, 060, 010, oWindow, , , , CLR_BLACK, CLR_WHITE, .T., , "", , , , , , , nListaDisp )
	If pOpcao != "I"
		oCBox1:SetFocus()
		nListaDisp := IIF( ZA6->ZA6_DIPOSI == Nil, 1, ZA6->ZA6_DIPOSI )
	Endif

	oGet13	:= TGet():New( 165, 148, { |u| If( PCount() > 0, cNFCTRC	:= u, cNFCTRC ) }, oWindow, 039, 008, "999999999"	, , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , lEdicao, .F., "", "cNFCTRC", , )
	If pOpcao != "I"
		cNFCTRC := ZA6->ZA6_CTRC
	Else
		oGet13:bValid := { || LEN( AllTrim( cNFCTRC ) ) >= 9 }
	Endif

	oGet14	:= TGet():New( 165, 213, { |u| If( PCount() > 0, cSRCTRC	:= u, cSRCTRC ) }, oWindow, 019, 008, '999'			, , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , lEdicao, .F., ""	, "cSRCTRC", , )
	If pOpcao != "I"
		cSRCTRC := ZA6->ZA6_SCTRC
	Else
		oGet14:bValid := {|| !Empty( cSRCTRC ) }
	Endif

	oGet15	:= TGet():New( 165, 278, { |u| If( PCount() > 0, cFORNEC	:= u, cFORNEC ) }, oWindow, 034, 008, '@!'			, , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , lEdicao, .F., "SA2", "cFORNEC", , )
	If pOpcao != "I"
		cFORNEC := ZA6->ZA6_FCTRC
	Else
		oGet15:bValid := { || LEN( cFORNEC ) >= 6 }
		Posicione("SA2", 1, xFilial("SA2") + cFORNEC, "A2_LOJA" )
		cLFORNE := SA2->A2_LOJA
	Endif

	oGet16	:= TGet():New( 165, 335, { |u| If( PCount() > 0, cLFORNE	:= u, cLFORNE ) }, oWindow, 017, 008, '@!'			, , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , lEdicao, .F., ""	, "cLFORNE", , )
	If pOpcao != "I"
		cLFORNE := ZA6->ZA6_LFCTRC
	Else
		oGet16:bValid := {|| !Empty( cLFORNE ) }
	Endif

	oGet17	:= TGet():New( 165, 404, { |u| If( PCount() > 0, cMOTORI	:= u, cMOTORI ) }, oWindow, 140, 008, '@!'			, , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , lEdicao, .F., ""	, "cMOTORI", , )
	If pOpcao != "I"
		cMOTORI := ZA6->ZA6_MOTORI
	Endif

	oGet18	:= TGet():New( 183, 045, { |u| If( PCount() > 0, cPLCAVA	:= u, cPLCAVA ) }, oWindow, 043, 008, '@!'			, , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , lEdicao, .F., ""	, "cPLCAVA", , )
	If pOpcao != "I"
		cPLCAVA := ZA6->ZA6_PLCAVA
	Endif

	oGet19	:= TGet():New( 183, 148, { |u| If( PCount() > 0, cPLCARR	:= u, cPLCARR ) }, oWindow, 043, 008, '@!'			, , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , lEdicao, .F., ""	, "cPLCARR", , )
	If pOpcao != "I"
		cPLCARR := ZA6->ZA6_PLCARR
	Endif

	oCBox2	:= TComboBox():New( 183, 228, {|u| If( PCount() > 0, nListaVol := u, nListaVol ) }, aListaVol, 052, 010, oWindow, , , , CLR_BLACK, CLR_WHITE, .T., , "", , , , , , , nListaVol )
	If pOpcao != "I"
		nListaVol := IIF( ZA6->ZA6_TPVOLU == Nil, 1, ZA6->ZA6_TPVOLU )
	Endif

	oGet20	:= TGet():New( 183, 313, { |u| If( PCount() > 0, cVOLUME	:= u, cVOLUME ) }, oWindow, 055, 008, '999999'		, , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , lEdicao, .F., ""	, "cVOLUME", , )
	If pOpcao != "I"
		cVOLUME := ZA6->ZA6_VOLUM
	Else
		oGet20:bValid := { || IsDigit( cVOLUME ) }
	Endif

	//Chamado : 364345
	//Data    : 31/05/17
	//oGet21	:= TGet():New( 183, 406, { |u| If( PCount() > 0, cNFCLIE	:= u, cNFCLIE ) }, oWindow, 042, 008, '999999999'	, , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , lEdicao, .F., ""	, "cNFCLIE", , )
	//If pOpcao != "I"
	//	cNFCLIE := ZA6->ZA6_NFCLIE
	//Else
	//	oGet21:bValid := { || LEN( cNFCLIE ) >= 9 }
	//Endif

	//oGet22	:= TGet():New( 183, 479, { |u| If( PCount() > 0, cSRCLIE	:= u, cSRCLIE ) }, oWindow, 025, 008, '@!'			, , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , lEdicao, .F., ""	, "cSRCLIE", , )
	//If pOpcao != "I"
	//	cSRCLIE := ZA6->ZA6_SNFCLI
	//Else
	//	oGet22:bValid := {|| !Empty( cSRCLIE ) }
	//Endif

	//EXECUTANDO FUNCAO PARA RETORNAR ULTIMA NOTA FISCAL DE VENDA REALIZADA PARA O CLIENTE
	If pOpcao == "I"
		U_fAtuNFDev( pOpcao, ZA4->ZA4_FILIAL, ZA4->ZA4_CODIGO, ZA4->ZA4_CODCLI, ZA4->ZA4_LOJCLI, ZA5->ZA5_CODPRO )
	Endif

	oGet23	:= TGet():New( 200, 043, { |u| If( PCount() > 0, cNFABAT	:= u, cNFABAT ) }, oWindow, 042, 008, '999999999'	, , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , !lEdicao, .F., "SF2", "cNFABAT", , )
	If pOpcao != "I"
		cNFABAT := ZA6->ZA6_NFABAT
	Else
		cNFABAT := cNFABAT
	Endif

	oGet24	:= TGet():New( 200, 136, { |u| If( PCount() > 0, cSRABAT	:= u, cSRABAT ) }, oWindow, 012, 008, '@!'			, , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , !lEdicao, .F., ""	, "cSRABAT", , )
	If pOpcao != "I"
		cSRABAT := ZA6->ZA6_SNFABA
	Else
		cSRABAT := cSRABAT
	Endif

	//Chamado : 364345
	//Data    : 31/05/17
	If pOpcao $ "V|A|E|"
		oBTNLstNF	:= TButton():New( 210, 368, "Lista NF Cli"	, oWindow, { || fLstNF( cCodigo ) }																																		, 044, 012, , , , .T., , "", , , , .F. )
	Endif
	If pOpcao $ "I|A|E|"
		oBTNAddNFCli	:= TButton():New( 210, 417, cTexto		, oWindow, { || fMntNFCli( pOpcao, cCodigo ) }																															, 044, 012, , , , .T., , "", , , , .F. )
	Endif

	oBTNConfirma := TButton():New( 210, 466, "Confirma"	, oWindow, { || fConfirma( cCodigo, pOpcao, nListaDisp, cNFCTRC, cSRCTRC, cFORNEC, cLFORNE, cMOTORI, cPLCAVA, cPLCARR, nListaVol, cVOLUME, , cNFABAT, cSRABAT  ), oWindow:End() }	, 044, 012, , , , .T., , "", , , , .F. )
	oBTNCancela  := TButton():New( 210, 515, "Cancela"	, oWindow, { || .F., oWindow:End() }																																				, 044, 012, , , , .T., , "", , , , .F. )

	oWindow:Activate(, , , .T. )

Return Nil



// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : fConfirma
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Andre (MRC)       | Função para confirmar operação de Inc,Alt  | 358797
//          |                   | Exc e Visualização                         |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function fConfirma( pCodigo, pOpcao, pListaDisp, pNFCTRC, pSRCTRC, pFORNEC, pLFORNE, pMOTORI, pPLCAVA, pPLCARR, pListaVol, pVOLUME, pNFABAT, pSRABAT )

	If pOpcao == "I"
		dbSelectArea("ZA6")
		If RecLock("ZA6", .T.)
			ZA6->ZA6_FILIAL		:= xFilial("ZA6")
			ZA6->ZA6_CODIGO		:= pCodigo
			ZA6->ZA6_DIPOSI		:= pListaDisp
			ZA6->ZA6_CTRC		:= pNFCTRC
			ZA6->ZA6_SCTRC		:= pSRCTRC
			ZA6->ZA6_FCTRC		:= pFORNEC
			ZA6->ZA6_LFCTRC		:= pLFORNE
			ZA6->ZA6_MOTORI		:= pMOTORI
			ZA6->ZA6_PLCAVA		:= pPLCAVA
			ZA6->ZA6_PLCARR		:= pPLCARR
			ZA6->ZA6_TPVOLU		:= pListaVol
			ZA6->ZA6_VOLUM		:= VAL( pVOLUME )
			ZA6->ZA6_OBS		:= ""

			//Chamado : 364345
			//Data    : 31/05/17
			//ZA6->ZA6_NFCLIE	:= pNFCLIE
			//ZA6->ZA6_SNFCLI	:= pSRCLIE

			ZA6->ZA6_NFABAT	:= pNFABAT
			ZA6->ZA6_SNFABA	:= pSRABAT
			MsUnLock()

			dbSelectArea("ZA4")
			If RecLock("ZA4", .F.)
				ZA4->ZA4_OKARMC 	:= "1"
				ZA4->ZA4_STATUS	:= "4"
				MsUnLock()
			Endif
		Endif
	ElseIf pOpcao == "A"
		dbSelectArea("ZA6")
		dbSetOrder( 1 )
		If dbSeek( xFilial("ZA6") + pCodigo )
			If RecLock("ZA6", .F.)
				ZA6->ZA6_DIPOSI		:= pListaDisp
				ZA6->ZA6_CTRC		:= pNFCTRC
				ZA6->ZA6_SCTRC		:= pSRCTRC
				ZA6->ZA6_FCTRC		:= pFORNEC
				ZA6->ZA6_LFCTRC		:= pLFORNE
				ZA6->ZA6_MOTORI		:= pMOTORI
				ZA6->ZA6_PLCAVA		:= pPLCAVA
				ZA6->ZA6_PLCARR		:= pPLCARR
				ZA6->ZA6_TPVOLU		:= pListaVol
				ZA6->ZA6_VOLUM		:= pVOLUME

				//Chamado : 364345
				//Data    : 31/05/17
				//ZA6->ZA6_NFCLIE	:= pNFCLIE
				//ZA6->ZA6_SNFCLI	:= pSRCLIE

				ZA6->ZA6_NFABAT	:= pNFABAT
				ZA6->ZA6_SNFABA	:= pSRABAT
				MsUnLock()
			Endif
		Endif
	ElseIf pOpcao == "E"
		If ZA4->ZA4_STATUS $ "3|4"		//STATUS "Aprovado e Aguar. NFE"

			//Chamado : 364345
			//Data    : 31/05/17
			//Verifica se existe Nt Fiscal Cliente. Caso exista solicita a exclusão antes
			// de excluir a segunda etapa do processo
			dbSelectArea("ZB8")
			dbSetOrder( 1 )
			If dbSeek( xFilial("ZB8") + pCodigo )
				MsgInfo("Primeiro deve ser excluído a(s) Nt Fiscal Cliente", "ALERTA")
				Return .F.
			Endif

			dbSelectArea("ZA6")
			dbSetOrder( 1 )
			If dbSeek( xFilial("ZA6") + pCodigo )
				If RecLock("ZA6", .F.)
					dbDelete()
					MsUnLock()

					dbSelectArea("ZA4")
					If RecLock("ZA4", .F.)
						ZA4->ZA4_OKARMC 	:= "2"
						ZA4->ZA4_STATUS 	:= "3"
						MsUnLock()
					Endif
				Endif
			Endif

		Else

			MsgInfo("Processo já esta em fase de aprovação" + CRLF+CRLF + "Impossível Exclusão", "ALERTA")

		Endif
	Endif

Return



// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : fMontaTMPZA5
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 25/01/17 | Andre (MRC)       | Função para retorna iten da devolução      | 358797
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function fMontaTMPZA5( pFilial, pCodigo )

	LOCAL cArq		:= CriaTrab( NIL, .F.)
	PRIVATE aCampos := {}

	aCampos := { {"MARCA"		, "C", 02, 0}, ;
				 {"ZA5_CODPRO"		, "C", 15, 0}, ;
				 {"ZA5_DSCPRO"		, "C", 20, 0}, ;
				 {"ZA5_QUANT"			, "N", 14, 4}, ;
				 {"ZA5_PRCUNI"		, "N", 14, 4}, ;
				 {"ZA5_TOTAL"			, "N", 14, 4}, ;
				 {"ZA5_PESUNI"		, "N", 14, 4}, ;
				 {"ZA5_PESTOT"		, "N", 14, 4}, ;
				 {"ZA5_NFREF"			, "C", 09, 0} }

	If ( SELECT("TMPZA5" ) !=  0 )
		dbSelectArea("TMPZA5")
		dbCloseArea()
	Endif

	dbCreate( cArq, aCampos )
	dbUseArea( .T., , cArq, "TMPZA5", .F., .F.)

	dbSelectArea("ZA5")
	dbSetOrder( 1 )
	If dbSeek( pFilial + pCodigo )
		While !EOF() .AND. xFilial("ZA5") == pFilial .AND. ZA5->ZA5_CODIGO == pCodigo
			dbSelectArea("TMPZA5")
			RecLock("TMPZA5", .T.)
			TMPZA5->MARCA			:= ""
			TMPZA5->ZA5_CODPRO		:= ZA5->ZA5_CODPRO
			TMPZA5->ZA5_DSCPRO		:= ZA5->ZA5_DSCPRO
			TMPZA5->ZA5_QUANT 		:= ZA5->ZA5_QUANT
			TMPZA5->ZA5_PRCUNI		:= ZA5->ZA5_PRCUNI
			TMPZA5->ZA5_TOTAL		:= ZA5->ZA5_TOTAL
			TMPZA5->ZA5_PESUNI		:= ZA5->ZA5_PESUNI
			TMPZA5->ZA5_PESTOT		:= ZA5->ZA5_PESTOT
			TMPZA5->ZA5_NFREF		:= ZA5->ZA5_NFREF
			MSUnLock()

			dbSelectArea("ZA5")
			dbSkip()
		Enddo
	Endif

	dbSelectArea("TMPZA5")
	dbGoTop()

Return



// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : fAtuNFDev
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Fabio (MRC)       | Função para atualizar NF Devolução com a   | 358797
//          |                   | ultima NF faturado para o cliente          |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function fAtuNFDev( pOpcao, pFilial, pDevolucao, pCliente, pLoja, pProduto )

	LOCAL aArea		:= GetArea()
	LOCAL cQuery	:= ""

	//VERIFICANDO SE É CONSULTA PARA ATUALIZAR VARIAVEL pPRODUTO
	If pOpcao $ "A|C"
		pProduto := Posicione("ZA5", 1, xFilial("ZA5") + pDevolucao, "ZA5_CODPRO")
	Endif

	If SELECT("TRBSF2") > 0
		dbSelectArea("TRBSF2")
		dbCloseArea()
	Endif

	cQuery += " SELECT "
	cQuery += "     MAX( SF2.F2_DOC ) F2_DOC"
	cQuery += " FROM " + RetSQLName("SF2") + " SF2, " + RetSQLName("SD2") + " SD2 "
	cQuery += " WHERE "
	cQuery += "     SF2.F2_FILIAL  = '" + pFilial + "'"
	cQuery += " AND SF2.F2_CLIENTE = '" + pCliente + "'"
	cQuery += " AND SF2.F2_LOJA    = '" + pLoja + "'"
	cQuery += " AND SD2.D2_FILIAL  = SF2.F2_FILIAL "
	cQuery += " AND SD2.D2_DOC     = SF2.F2_DOC "
	cQuery += " AND SD2.D2_SERIE   = SF2.F2_SERIE "
	cQuery += " AND SD2.D2_CLIENTE = SF2.F2_CLIENTE "
	cQuery += " AND SD2.D2_LOJA    = SF2.F2_LOJA "
	cQuery += " AND SD2.D2_COD     = '" + pProduto + "'"
	cQuery += " AND SF2.D_E_L_E_T_ = ' ' "
	cQuery += " AND SD2.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery( cQuery )

	MemoWrite("\SYSTEM\QUERY\ALUEST50.SQL", cQuery )
	dbUseArea(.T., "TopConn", TCGenQry(, , cQuery), "TRBSF2", .F., .F. )
	dbSelectArea("TRBSF2")

	If !EOF()
		If pOpcao == "I"
			cNFABAT := TRBSF2->F2_DOC
			cSRABAT := GetAdvFVal("SF2", "F2_SERIE", pFilial + TRBSF2->F2_DOC, 1, "" )
		ElseIf pOpcao == "A"
			If ZA4->ZA4_STATUS $ "3|4"
				dbSelectArea("ZA6")
				dbSetOrder( 1 )
				If dbSeek( pFilial + pDevolucao )
					If RecLock("ZA6", .F.)
						ZA6->ZA6_NFABAT := TRBSF2->F2_DOC
						ZA6->ZA6_SNFABA	:= GetAdvFVal("SF2", "F2_SERIE", pFilial + TRBSF2->F2_DOC, 1, "" )
						MsUnLock()
					Endif
				Endif
			Endif
		ElseIf pOpcao == "C"
			MsgInfo("Nota Fiscal Abatimento : " + CRLF+CRLF + TRBSF2->F2_DOC, "AVISO")
		Endif
	Else
		MsgInfo("Não foi encontrado nenhum Nota Fiscal de Venda para o Cliente", "Aviso - ALUEST50")
	Endif

	RestArea( aArea )

Return



// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : lEdicao()
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Andre (MRC)       | Função para habilitar edição de campo      | 358797
//          |                   | apenas se Incidente = Gera NDF             |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function lEdicao()

	LOCAL lRet := .F.

	If INCLUI
		dbSelectArea("ZA3")
		dbSetOrder( 1 )
		If dbSeek( xFilial("ZA3") + M->ZA4_CODINC )
			If ZA3->ZA3_GNDF == "1"
				lRet := .T.
			Endif
		Endif
	Endif

Return( lRet )



// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : fProcDiverg()
// Param  : cParam01 = Filial
// Param  : cParam02 = Codigo Devolucao
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 10/05/17 | Andre (MRC)       | Função responsável por criar processo de   | 364041
//          |                   | divergencia responsavel pela aprovação     |
//          |                   | da devolução                               |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function fProcDiverg( cParam01, cParam02 )

	LOCAL lRet				:= .F.
	LOCAL cNumSE1			:= SPACE( 09 )
	LOCAL aMatSE1 			:= {}
	LOCAL nQtdDevolucao		:= 0
	LOCAL nValor			:= 0
    
	PRIVATE lMsErroAuto 	:= .F.

	//RETORNANDO A QUANTIDADE A SER DEVOLVIDA E TOTAL DEVOLVIDO ($)
	dbSelectArea("ZA5")
	dbSetOrder( 1 )
	If dbSeek( xFilial("ZA5") + cParam02 )
		While !EOF() .AND. ZA5->ZA5_FILIAL = xFilial("ZA5") .AND. ZA5->ZA5_CODIGO = cParam02
			nQtdDevolucao	:= nQtdDevolucao + ZA5->ZA5_QUANT
			nValor			:= nValor + ZA5->ZA5_TOTAL
            
			dbSelectArea("ZA5")
			dbSkip()
		Enddo
	
	Endif   

	
	If MsgNoYes("Confirma Envio do WorkFlow para Aprovação ?" 													+ CRLF+CRLF + ;
				"Grupo Aprovador: " + Posicione("ZA8", 1, xFilial("ZA8") + ZA4->ZA4_CODSET, "ZA8_GRPAP" )		+ "-"		+ ;
									  Posicione("SAL", 1, xFilial("SAL") + ZA8->ZA8_GRPAP, "AL_DESC" )			+ CRLF+CRLF	+ ;
				"Quantidade Devolvida : "	+ AllTrim( Transform( nQtdDevolucao, X3Picture("ZA5_QUANT") ) )		+ CRLF+CRLF	+ ;
				"Total a Aprovar R$ "		+ AllTrim( Transform( nValor, X3Picture("ZA5_TOTAL") ) ), "AVISO")

		//GERANDO TITULO PROVISÓRIO PARA RELACIONAR A TABELA DE DIVERGENCIA
		lMsErroAuto := .F.
		cNumSE1		:= U_CRWCBV03()
		aMatSE1		:= {}

		aMatSE1 := { { "E1_FILIAL"		, xFilial("SE1")					, NIL }, ;
					 { "E1_PREFIXO"		, "DEV"								, NIL }, ;
		             { "E1_NUM"			, cNumSE1							, NIL }, ;
		             { "E1_PARCELA"		, "1"								, NIL }, ;
		             { "E1_TIPO"		, MVPROVIS							, NIL }, ;
		             { "E1_NATUREZ"		, GetMV("CE_NATNCC")				, NIL }, ;
		             { "E1_CLIENTE"		, ZA4->ZA4_CODCLI					, NIL }, ;
		             { "E1_LOJA"		, ZA4->ZA4_LOJCLI					, NIL }, ;
		             { "E1_NOMCLI"		, AllTrim( ZA4->ZA4_NOMCLI )		, NIL }, ;
		             { "E1_EMISSAO"		, ZA4->ZA4_EMISSA					, NIL }, ;
		             { "E1_VENCTO"		, ZA4->ZA4_EMISSA					, NIL }, ;
		             { "E1_VENCREA"		, DataValida( ZA4->ZA4_EMISSA )		, NIL }, ;
		             { "E1_VALOR"		, nValor							, NIL }, ;
		             { "E1_MOEDA"		, 1									, NIL }, ;
		             { "E1_HIST"		, "ARMC Nr. " + cParam02			, NIL }, ;
		             { "E1_A_DIVER"		, "S"								, NIL } }

		MsExecAuto( { |x, y| FINA040(x, y) }, aMatSE1, , 3)		// 3 - Inclusao, 4 - Alteração, 5 - Exclusão

		If lMsErroAuto

			MostraErro()

			MsgStop("Inconsistencia na Geração do Título Provisório no Financeiro", "ATENÇÃO" )

			lRet := .T.

		Else

			//GERANDO DADOS NA TABELA DE DIVERGENCIA
			If RecLock("SZD", .T.)
				SZD->ZD_FILIAL  		:= xFilial("SZD")
				SZD->ZD_CRWCP			:= "P"
				SZD->ZD_NUM				:= SE1->E1_NUM
				SZD->ZD_SERIE			:= SE1->E1_PREFIXO
				SZD->ZD_SOLICIT			:= ZA4->ZA4_USER
				SZD->ZD_NREDUZ			:= Posicione("SA1", 1, xFilial("SA1") + ZA4->ZA4_CODCLI + ZA4->ZA4_LOJCLI, "A1_NREDUZ" )
				SZD->ZD_DATA			:= ZA4->ZA4_EMISSA
				SZD->ZD_DTVENC			:= SE1->E1_VENCREA
				SZD->ZD_FORNECE			:= SE1->E1_CLIENTE
				SZD->ZD_LOJA			:= SE1->E1_LOJA
				SZD->ZD_DIVERG			:= "B"

				//SZD->ZD_SOLUCAO	:= "Devolução Cliente - ARMC Nr. " + cParam02
				SZD->ZD_SOLUCAO			:= ZA4->ZA4_OBSINC
				SZD->ZD_USUAR			:= ZA4->ZA4_USER
				SZD->ZD_VALOR			:= nValor
				SZD->ZD_PARCELA			:= SE1->E1_PARCELA
				SZD->ZD_TIPO			:= SE1->E1_TIPO
				SZD->ZD_A_GAPR			:= Posicione("ZA8", 1, xFilial("ZA8") + ZA4->ZA4_CODSET, "ZA8_GRPAP" )
				SZD->ZD_QTDENTT			:= nQtdDevolucao
				MsUnlock()
			Endif

			//AMARRANDO DADOS DO TITULO PROVISORIO A TABELA DE DEVOLUÇÃO PARA FUTURA PESQUISA
			dbSelectArea("ZA4")
			dbSetOrder( 1 )
			If dbSeek( xFilial("ZA4") + cParam02 )
				If RecLock("ZA4", .F.)
					ZA4->ZA4_NUM			:= SE1->E1_NUM
					ZA4->ZA4_SERIE			:= SE1->E1_PREFIXO
					ZA4->ZA4_PARCELA		:= SE1->E1_PARCELA
					ZA4->ZA4_RECSZD			:= SZD->( Recno( ) )
					ZA4->ZA4_STATUS 		:= "2"
					MsUnLock()
				Endif
			Endif
		Endif

		//CHAMANDO ROTINA PARA ENVIO DO WF REFERENTE A DIVERGENCIA
		U_COM46APR( 1 /*nOpc*/, "01" /*cNivel*/, /*cAprov*/, /*lAproSup*/, /*cUsrSub*/, /*lWF*/, .F. /*lTemProc*/ )

	Else

		MsgAlert("ATENÇÃO... Foi cancelado o envio do workflow para aprovação" + CRLF+CRLF +;
				 "Para envio do processo de devolução, é necessário alterar e confirmar pergunta")

		lRet := .F.

	Endif

Return( lRet )



// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : fMntNFCli()
// Param  : cParam01 = Indica qual operação esta sendo executada. Incl, Excl, Alt, Cons
// Param  : cParam02 = Codigo da Devolucao
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 31/05/17 | Andre (MRC)       | Função responsável por permitir a digitação| 364345
//          |                   | de mais de uma nota fiscal do cliente      |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function fMntNFCli( cParam01, cParam02 )

	LOCAL cTexto	:= "Adicionar"
	PRIVATE cNFCLIE		:= SPACE( 09 )
	PRIVATE cSRCLIE	:= SPACE( 03 )

	SetPrvt("oWinNFCL", "oSayNFCLIE", "oSaySRCLIE", "oBTNAdicionar", "oBTNCancelar", "oGetNFCLIE", "oGetSRCLIE")

	If cParam01 = "E"
		cTexto	:= "Excluir"
		lEdicao	:= .F.
	Endif

	oWinNFCL		:= MSDialog():New( 091, 232, 284, 507, "Inserção de Nota Fiscal Cliente", , , .F., , , , , , .T., , , .T. )

	oSayNFCLIE		:= TSay():New( 020, 016, { || "Nota Fiscal"}, oWinNFCL, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 032, 008 )
	oSaySRCLIE		:= TSay():New( 037, 016, { || "Série"}		, oWinNFCL, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 032, 008 )

	oGetNFCLIE		:= TGet():New( 020, 056, { |u| If( PCount() > 0, cNFCLIE := u, cNFCLIE ) }, oWinNFCL, 052, 008, "999999999"	, , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , lEdicao, .F., "", "cNFCLIE", , )
	If cParam01 = "I|A|E|"
		oGetNFCLIE:bValid := { || LEN( cNFCLIE ) >= 9 }
	Endif

	oGetSRCLIE		:= TGet():New( 036, 056, { |u| If( PCount() > 0, cSRCLIE := u, cSRCLIE ) }, oWinNFCL, 020, 008, "@N" /* "@!"  Fernando da Silva CHAMADO 369291 */ 		, , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , lEdicao, .F., "", "cSRCLIE", , )
	If cParam01 = "I|A|E|"                                                                                               
		oGetSRCLIE:bValid := {|| !Empty( cSRCLIE ) }
	Endif

	oBTNAdicionar	:= TButton():New( 068, 044, cTexto	, oWinNFCL, { || fGRVZB8( cParam01, cParam02, cNFCLIE, cSRCLIE ) }	, 037, 012, , , , .T., , "", , , , .F. )
	oBTNCancelar	:= TButton():New( 068, 089, "Fechar", oWinNFCL, { || .F., oWinNFCL:End() }								, 037, 012, , , , .T., , "", , , , .F. )

	oWinNFCL:Activate( , , , .T.)

Return



// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : fGRVZB8
// Param  : cParam01 = Indica qual operação esta sendo executada. Incl, Excl, Alt, Cons
//        : cParam02 = Codigo da Devolução
//        : cParam03 = Nota Fiscal Cliente
//        : cParam04 = Serie NF Cliente
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 31/05/17 | Andre (MRC)       | Função para confirmar operação de Inc,Alt  | 364345
//          |                   | Exc e Visualização                         |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function fGRVZB8( cParam01, cParam02, cParam03, cParam04 )

	If cParam01 $ "I|A|"
		dbSelectArea("ZB8")
		If RecLock("ZB8", .T.)
			ZB8->ZB8_FILIAL		:= xFilial("ZB8")
			ZB8->ZB8_CODIGO		:= cParam02
			ZB8->ZB8_NFCLIE		:= cParam03
			ZB8->ZB8_SNFCLI		:= cParam04
			ZB8->ZB8_OK			:= "2"
			MsUnLock()

			MsgAlert("Nt Fiscal Cliente Adicionado !!!!")
		Endif
	ElseIf cParam01 = "E"
		dbSelectArea("ZB8")
		dbSetOrder( 2 )
		If dbSeek( xFilial("ZB8") + cParam02 + cParam03 )
			If RecLock("ZB8", .F.)
				dbDelete()
				MSUnlock()

				MsgAlert("Nt Fiscal Cliente Excluída !!!!")
			Endif
		Else
			MsgAlert("Nt Fiscal Cliente não encontrada !!!!")
		Endif
	Endif

	cNFCLIE	:= SPACE( 09 )
	cSRCLIE	:= SPACE( 03 )

	oGetNFCLIE:SetText( cNFCLIE )
	oGetSRCLIE:SetText( cSRCLIE )

	oGetNFCLIE:Refresh()
	oGetNFCLIE:SetFocus()
Return



// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : fLstNF
// Param  : cParam01 = Codigo da Devolução
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 31/05/17 | Andre (MRC)       | Função responsavel por demonstrar as notas | 364345
//          |                   | emitidas pelo cliente                      |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function fLstNF( cParam01 )

	LOCAL cMsg := ""

	dbSelectArea("ZB8")
	dbSetOrder( 1 )
	If dbSeek( xFilial("ZB8") + cParam01 )
		While !EOF() .AND. ZB8->ZB8_FILIAL = ZA4->ZA4_FILIAL .AND. ZB8->ZB8_CODIGO = cParam01

			cMsg := cMsg + ZB8->ZB8_NFCLIE + " ; "

			dbSelectArea("ZB8")
			dbSkip()
		Enddo

		MsgAlert( cMsg )
	Else

		MsgAlert("Nenhuma Nota Fiscal Cliente foi relacionada a Devolução")
	Endif

Return



// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : fResiduo
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 31/05/17 | Andre (MRC)       | Função responsavel por alterar o status da | 364345
//          |                   | devolução deixando como 6 - Residuo        |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function fResiduo()

	LOCAL cMsg := ""

	If RetCodUsr() $ GetMV("CE_USRRES")
		If RecLock("ZA4")
			ZA4->ZA4_STATUS = "7"
			MsUnLock()
			MsgAlert("Eliminado resíduo do Processo!!!!")
		Endif
	Endif

Return



// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : fEnviaWF
// Definic: ZA4_STATUS ( 0=Bloqueado;1=Aprovado N1;2=Aguar. Aprovacao N1/N2;3=Aguar. ARMC;4=Aguard. NFE;5=Processo Finalizado;6=Nao Aprovado;7=Residuo )
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 31/05/17 | Andre (MRC)       | Função responsavel por re-enviar workflow  | 364345
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function fEnviaWF()

	If !ZA4->ZA4_STATUS $ "3|4|5|6|7"

		dbSelectArea("SZD")
		dbSetOrder( 3 )
		If dbSeek( xFilial("SZD") + ZA4->ZA4_NUM + ZA4->ZA4_SERIE + ZA4->ZA4_PARCEL + MVPROVIS + ZA4->ZA4_CODCLI + ZA4->ZA4_LOJCLI )
			//Chamando função do fonte CRWALU01 "Consulta Divergencia" para tratamento do re-envio em N1 e N2
			// ele quem faz a validação se sera enviado para N1 ou N2 quanto ao reenvio
			U_EnvWFDiv()

		Endif

		dbSelectArea("ZA4")

	Endif

Return