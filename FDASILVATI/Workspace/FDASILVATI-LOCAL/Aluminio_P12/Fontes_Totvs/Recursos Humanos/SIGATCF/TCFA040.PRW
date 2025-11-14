#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TCFA040.CH"
#INCLUDE "PONCALEN.CH"

#DEFINE VIEW_RESULT_OK		0
#DEFINE VIEW_RESULT_CANCEL 	1

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ TCFA040  ³ Autor ³ Totvs                      ³ Data ³ 02/10/2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atendimento de Solicitacoes                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.               ³±±±±±±±±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄ¿±±
±±³Programador   ³ Data   ³ PRJ/REQ-Chamado ³  Motivo da Alteracao                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcelo Faria ³01/09/13³PRJ. M_RH001     ³-GSP- Criado novo tipo "N" e regras para    ³±±
±±³              ³        ³REQ. 002109      ³ atender ao tipo alteracao de jornada       ³±±
±±³Marcelo Faria ³20/10/13³PRJ. M_RH001     ³-GSP- Criado novo tipo "Q" e regras para    ³±±
±±³              ³        ³REQ. 002110(prh4)³ atender ao tipo Solicitacao de diarias     ³±±
±±³Fabricio Amaro³19/11/13³PRJ. M_RH001     ³-GSP- Criado novo tipo "P" e regras para    ³±±
±±³              ³        ³REQ. 001851      ³ atender ao tipo Programação Férias         ³±±
±±³Everson Jr    ³12/12/13³PRJ. M_RH001     ³-GSP- Criado novo tipo "Q" e o relatorio    ³±±
±±³              ³        ³REQ. 002087      ³ em ações relacionadas.                     ³±±
±±³Fabio G.      ³25/02/13³TIGEJZ	        ³Ajuste na funcao grava para gerar Workflow  ³±±
±±³              ³        ³                 ³quando RH Aprovar ou Rejeitar solicitacao e ³±±
±±³              ³        ³                 ³ajustado para quando for efetuado solic. p/ ³±±
±±³              ³        ³                 ³candidato externo nao efetue o envio.		 ³±±
±±³Allyson M.    ³25/03/14³TPBAFB	        ³Ajuste p/ efetivacao de solicitacao de des- ³±±
±±³              ³        ³                 ³ligamento.									 ³±±
±±³Allyson M.    ³03/04/14³TPERUC	        ³Ajuste p/ efetivacao de solicitacao de      ³±±
±±³              ³        ³                 ³ferias quando possui abono/1a. parcela do 13³±±
±±³              ³        ³                 ³e ajuste referente carregamento da filial.  ³±±
±±³Marcos Pereira³04/04/14³PRJ. M_RH001     ³-GSP- Ajuste no tipo "P" para nao enviar    ³±±
±±³              ³        ³REQ. 002110(prh4)³ segunda linha quando estiver em branco     ³±±
±±³Allyson M.    ³08/04/14³TPEOJZ	        ³Ajuste p/ efetivacao de solicitacao de      ³±±
±±³              ³        ³                 ³acao salarial no GSP/MP.					 ³±±
±±³Renan Borges  ³15/08/14³TQBUE4	        ³Ajuste p/ validar modo de acessa tabelas    ³±±
±±³              ³        ³                 ³vinculadas com informações do funcionário.	 ³±±
±±³Marcelo Faria ³21/11/14³PRJ. M_RH001     ³GSP- Inclusão da possibilidade de visualizar³±±
±±³              ³        ³                 ³o historico de aprovacoes - tabela RGK      ³±±
±±³Marcos Pereira³24/11/14³PRJ. M_RH001     ³GSP- Ajuste no Tipo R Licenca/Afastamento   ³±±
±±³              ³        ³                 ³para executar a GPEA241                     ³±±
±±³Marcos Pereira³08/01/15³TRJF80		    ³GSP- Ajuste de dbsetorder e msseek para o   ³±±
±±³              ³        ³                 ³posicionamento RCM e SRA p/Tipo R Licenca/Af³±±
±±³Henrique V.   ³02/06/15³TSKDDU           ³Ajuste na função GetNmRH3 para tratar a fili³±±
±±³              ³        ³                 ³al do registro no momento de buscar o Nome. ³±±
±±³Joao Balbino  ³05/08/15³TSTKEB           ³Ajuste na função Grava para não deixar gravar±±
±±³              ³        ³                 ³RF0 quando já existir lanc. no periodo      ³±±
±±³Mariana M.    ³05/08/15³TSZB69           ³Ajuste no fonte TCFA040 para que não gere   ³±±
±±³              ³        ³                 ³error.log referente a variável CVERGSP que  ³±±
±±³              ³        ³                 ³não existe.A mesma foi declarada no ModelDef³±±
±±³              ³        ³                 ³e no ViewDef como variável Local.			 ³±±
±±³Matheus M.    ³19/08/15³TSWWU5           ³Realizado ajuste para aprovar solicitação de³±±
±±³              ³        ³                 ³desligamento quando a mesma é efetuada pelo ³±±
±±³              ³        ³                 ³Portal Gestão do Capital Humano.            ³±±
±±³Matheus M.    ³30/10/15³TTHOGX           ³Realizado criação da aprovacao de solicita -³±±
±±³              ³        ³                 ³cao cadastral eSocial.						 ³±±
±±³Allyson M.    ³03/03/16³TTVYL5	        ³Ajuste p/ exibir pergunta p/ solicitacao de ³±±
±±³              ³        ³                 ³acao salarial p/ usuario definir atualiza o ³±±
±±³              ³        ³                 ³campo de salario base de dissidio ou nao    ³±±
±±³Flavio C.     ³28/06/16³TVHF14	        ³Marcação de Ponto via Portal				 ³±±
±±³Joao Balbino  ³05/08/15³TVQSFM           ³Ajuste para exibir o aviso de aprovação uma ³±±
±±³              ³        ³                 ³única vez.                                  ³±±
±±³Matheus M.    ³05/10/16³TW3941	        ³Criação do P.E TCF040VLD para validar se 	 ³±±
±±³              ³        ³                 ³deverá ou não atender a solicitação.        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

//-------------------------------------------------------------------
/*/{Protheus.doc} TCFA040()
Atendimento de Solicitacoes

@author Rogerio Ribeiro da Cruz
@since 02/10/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function TCFA040()
   Local oMBrowse                   
   Local cFiltro  := ""
   Local aAllUser := {}
   Local nTamEmp  := 0
   Local nTamFil  := 0

   Private oReturn
   Private cAliasQry
   Private cOBS    := space(250)
   Private cFilUsr := ""
   Private cMatUsr := ""

   Private cVerGSP := SuperGetMv("MV_GSPUBL",,"1")
   If cVerGSP == "2" .And. GetMv("MV_VDFLOGO",,"0") <> "0"
      cVerGSP := "3"
   EndIf

   If !ValTab()
   		Return
   	EndIf

   //Busca vinculo funcional
   If (PswSeek(__cUserId,.T.))
       aAllUser := PswRet()

       nTamEmp := len(Alltrim(cEmpAnt)) 
       nTamFil := len(Alltrim(cFilAnt)) 

       cFilUsr := SUBSTR(aAllUser[1,22], nTamEmp+1, nTamFil)
       cMatUsr := SUBSTR(aAllUser[1,22], nTamEmp+nTamFil+1, 6)
   EndIf   


	AjustaSx5()
			
	oMBrowse := FWMBrowse():New()
	oMBrowse:SetAlias("RH3")
	oMBrowse:AddLegend('RH3->RH3_STATUS=="1"',  "YELLOW", STR0004) //"Solicitado"
	oMBrowse:AddLegend('RH3->RH3_STATUS=="2"',  "GREEN"	, STR0005) //"Atendido"
	oMBrowse:AddLegend('RH3->RH3_STATUS=="3"',  "RED"	, STR0006) //"Rejeitado"
	oMBrowse:AddLegend('RH3->RH3_STATUS=="5"',  "ORANGE", STR0010) //"Aguardando Aprovacao RH"
    oMBrowse:AddLegend('RH3->RH3_STATUS=="4"',  "BLUE"	, STR0009) //"Aguardando Efetivacao RH"
	
	Do Case
		Case cModulo == "GPE"
			cFiltro := 'RH3_TIPO $ "B/7/6/4/2/1"'
		Case cModulo == "RSP"
			cFiltro := 'RH3_TIPO $ "9/5/2/1/H"'
		Case cModulo == "TRM"
			cFiltro := 'RH3_TIPO $ "A/2/1"'
		Case cModulo == "ORG"
			cFiltro := 'RH3_TIPO $ "3/2/1"'
		Case cModulo == "PON"
			cFiltro := 'RH3_TIPO $ "8/Z"'
		Case cModulo == "VDF"
        	cFiltro := 'RH3_TIPO $ "N/O/P/Q/R/S/T"'
      	Otherwise						
        	cFiltro := 'RH3_TIPO $ ""'
	EndCase
	
	oMBrowse:SetFilterDefault(cFiltro)
	oMBrowse:Activate()
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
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
                7 - Copia
                8 - Imprimir
            [n,5] Nivel de acesso
            [n,6] Habilita Menu Funcional
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
	Local aRotina := {}

	ADD OPTION aRotina TITLE STR0001 ACTION "VIEWDEF.TCFA040" OPERATION 2 ACCESS 0	//"Atende"
		
	aAdd( aRotina, { STR0012,"TCFA040Leg", 0 , 2,,.F.} )	//"Legenda"	
Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} TCFA040Leg()
Legendas do workflow

@author Marcelo Faria
@since 04/04/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function TCFA040Leg()

	Local aLegenda	:= {}
	Local aSvKeys	:= GetKeys()
	
	aLegenda := {;
							{ "BR_AMARELO" , OemToAnsi( STR0004 ) } ,; //"Solicitado"
							{ "BR_VERDE"   , OemToAnsi( STR0005 ) } ,; //"Atendido"				
							{ "BR_VERMELHO", OemToAnsi( STR0006 ) } ,; //"Rejeitado"					
							{ "BR_AZUL"    , OemToAnsi( STR0009 ) } ,; //"Aguardando efetivacao RH"
							{ "BR_LARANJA" , OemToAnsi( STR0010 ) }  ; //"Aguardando aprovacao RH"
						 }
	
	BrwLegenda(	STR0011 , STR0012 , aLegenda ) //"Legendas do Workflow"
	
	RestKeys( aSvKeys )

Return( NIL )

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Definicao do modelo da regra de negocios

@author Rogerio Ribeiro
@since 02/10/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
	Local oModel     := MPFormModel():New("TCFA040")
	Local oStructRH3 := FWFormStruct(1, "RH3")
	Local oStructRH4 := FWFormStruct(1, "RH4")
    Local oStructRGK := FWFormStruct(1, "RGK")
    Local cVerGSP 	 := SuperGetMv("MV_GSPUBL",,"1")
    
	oStructRH3:SetProperty( "RH3_MAT", MODEL_FIELD_OBRIGAT, .F. )

    oModel:AddFields("TCFA040_RH3", NIL, oStructRH3)

   //Gestao Publica - MP
   If cVerGSP == "3" 
        oStructRGK:AddField( ;                  // Ord. Tipo Desc.
        AllTrim( 'Nome Aprovador' )   , ;      // [01]  C   Titulo do campo
        AllTrim( 'Nome Aprovador' )   , ;      // [02]  C   ToolTip do campo
        'RGK_NMAPR'                     , ;      // [03]  C   Id do Field
        'C'                              , ;      // [04]  C   Tipo do campo
        70                               , ;      // [05]  N   Tamanho do campo
        0                                , ;      // [06]  N   Decimal do campo
        NIL                              , ;      // [07]  B   Code-block de validação do campo
        NIL                              , ;      // [08]  B   Code-block de validação When do campo
        NIL                              , ;      // [09]  A   Lista de valores permitido do campo
        NIL                              , ;      // [10]  L   Indica se o campo tem preenchimento obrigatório
        FwBuildFeature( STRUCT_FEATURE_INIPAD,'GetNomeSRA(RGK->RGK_FILAPR,RGK->RGK_MATAPR)') , ;  // [11]  B   Code-block de inicializacao do campo
        NIL                              , ;      // [12]  L   Indica se trata-se de um campo chave
        NIL                              , ;      // [13]  L   Indica se o campo pode receber valor em uma operação de update.
        .T.                              )        // [14]  L   Indica se o campo é virtual
    
        oStructRGK:AddField( ;                  // Ord. Tipo Desc.
        AllTrim( 'Observação' )       , ;      // [01]  C   Titulo do campo
        AllTrim( 'Observação' )       , ;      // [02]  C   ToolTip do campo
        'RGK_OBS'                       , ;      // [03]  C   Id do Field
        'M'                              , ;      // [04]  C   Tipo do campo
        80                               , ;      // [05]  N   Tamanho do campo
        0                                , ;      // [06]  N   Decimal do campo
        NIL                              , ;      // [07]  B   Code-block de validação do campo
        NIL                              , ;      // [08]  B   Code-block de validação When do campo
        NIL                              , ;      // [09]  A   Lista de valores permitido do campo
        NIL                              , ;      // [10]  L   Indica se o campo tem preenchimento obrigatório
        FwBuildFeature( STRUCT_FEATURE_INIPAD,'GetMemoRDY(RGK->RGK_CODCON)') , ;      // [11]  B   Code-block de inicializacao do campo
        NIL                              , ;      // [12]  L   Indica se trata-se de um campo chave
        NIL                              , ;      // [13]  L   Indica se o campo pode receber valor em uma operação de update.
        .T.                              )        // [14]  L   Indica se o campo é virtual
    
        oModel:AddGrid(   "TCFA040_RGK",;     //cId - Identificador do modelo 
                            "TCFA040_RH3",;     //cOwner - Identificador superior do modelo
                               oStructRGK,;     //oModelStruct - Objeto com a estrutura de dados                
                                       NIL,;     //bLinePre - Code-Block de pre-edição da linha do grid de edição. Indica se a edição esta liberada
                                       NIL,;     //bLinePost - Code-Block de validação da linha do grid de edição
                                       NIL,;     //bPre - Code-Block de pre-edição do grid de edição. Indica se a edição esta liberada
                                       NIL,;     //bPost - Code-Block de validação do grid de edição
                                        NIL;     //bLoad - Code-Block de carga dos dados do formulário de edição
                         )
    EndIf


	oModel:AddGrid(	"TCFA040_RH4",;			//cId - Identificador do modelo 
						"TCFA040_RH3",;			//cOwner - Identificador superior do modelo
					  	   	oStructRH4,;			//oModelStruct - Objeto com a estrutura de dados				
									NIL,;			//bLinePre - Code-Block de pre-edição da linha do grid de edição. Indica se a edição esta liberada
									NIL,;			//bLinePost - Code-Block de validação da linha do grid de edição
									NIL,;			//bPre - Code-Block de pre-edição do grid de edição. Indica se a edição esta liberada
									NIL,;			//bPost - Code-Block de validação do grid de edição
									{|oGrid|CargaGrid(oGrid)};			//bLoad - Code-Block de carga dos dados do formulário de edição
							)
	oModel:GetModel("TCFA040_RH4"):SetOnlyQuery(.T.)
	oModel:SetPrimaryKey({"RH3_CODIGO"})

   //Gestao Publica - MP
   If cVerGSP == "3" 
        oModel:GetModel("TCFA040_RGK"):SetUniqueLine({"RGK_SEQUEN"}) //Diz ao model que o campo deve ser validado quanto a repeticao
        oModel:SetRelation(  "TCFA040_RGK",;
                            {   {"RGK_FILIAL", "xFilial('RGK')"},;
                                {"RGK_CODIGO", "RH3_CODIGO"}    },;
                                 "RGK_FILIAL+RGK_CODIGO+STR(RGK_SEQUEN,3)")
    EndIf
    
    oModel:GetModel("TCFA040_RH4"):SetUniqueLine({"RH4_ITEM"}) //Diz ao model que o campo deve ser validado quanto a repeticao
	oModel:SetRelation(	 "TCFA040_RH4",;
						{	{"RH4_FILIAL", "xFilial('RH4')"},;
					      	{"RH4_CODIGO", "RH3_CODIGO"}	},;
							 "RH4_FILIAL+RH4_CODIGO+STR(RH4_ITEM,3)")
										 
Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()

@author Rogerio Ribeiro
@since 02/10/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
	Local oModel 	:= FWLoadModel("TCFA040")
	Local oView 	:= FWFormView():New()	

	Local oStructRH3 := FWFormStruct(2, "RH3")
	Local oStructRH4 := FWFormStruct(2, "RH4")
	Local oStructRGK := FWFormStruct(2, "RGK")
	Local cVerGSP 	 := SuperGetMv("MV_GSPUBL",,"1")

	oStructRH3:RemoveField("RH3_FILIAL")	
	oStructRH3:RemoveField("RH3_VISAO")
	oStructRH3:RemoveField("RH3_NVLINI")
	oStructRH3:RemoveField("RH3_FILINI")
	oStructRH3:RemoveField("RH3_MATINI")
	oStructRH3:RemoveField("RH3_NVLAPR")
	oStructRH3:RemoveField("RH3_FILAPR")
	oStructRH3:RemoveField("RH3_MATAPR")
	oStructRH3:RemoveField("RH3_WFID")
	oStructRH3:RemoveField("RH3_IDENT")
	oStructRH3:RemoveField("RH3_KEYINI")
		
	oStructRH4:RemoveField("RH4_FILIAL")
	oStructRH4:RemoveField("RH4_CAMPO")
	oStructRH4:RemoveField("RH4_CODIGO")   

    If !(RH3->RH3_TIPO $ "1")
        oStructRH4:RemoveField("RH4_VALANT")
    EndIf

   //Gestao Publica - MP
   If cVerGSP == "3"
      oStructRGK:RemoveField("RGK_FILIAL")
      oStructRGK:RemoveField("RGK_MAT")
      oStructRGK:RemoveField("RGK_CODIGO")
      oStructRGK:RemoveField("RGK_CODCON")
      oStructRGK:RemoveField("RGK_CONTEU")

      oStructRGK:AddField( ;                     // Ord. Tipo Desc.
        'RGK_NMAPR'                       , ;      // [01]  C   Nome do Campo
        '10'                                , ;      // [02]  C   Ordem
        AllTrim( 'Nome Aprovador' )     , ;      // [03]  C   Titulo do campo
        AllTrim( 'Nome Aprovador' )     , ;      // [04]  C   Descricao do campo
        NIL                                , ;      // [05]  A   Array com Help
        'M'                                , ;      // [06]  C   Tipo do campo
        NIL                                , ;      // [07]  C   Picture
        NIL                                , ;      // [08]  B   Bloco de Picture Var
        ''                                 , ;      // [09]  C   Consulta F3
        .F.                                , ;      // [10]  L   Indica se o campo é alteravel
        NIL                                , ;      // [11]  C   Pasta do campo
        NIL                                , ;      // [12]  C   Agrupamento do campo
        NIL                                , ;      // [13]  A   Lista de valores permitido do campo (Combo)
        NIL                                , ;      // [14]  N   Tamanho maximo da maior opção do combo
        NIL                                , ;      // [15]  C   Inicializador de Browse
        .T.                                , ;      // [16]  L   Indica se o campo é virtual
        NIL                                , ;      // [17]  C   Picture Variavel
        NIL                                )        // [18]  L   Indica pulo de linha após o campo
    
     oStructRGK:AddField( ;                     // Ord. Tipo Desc.
        'RGK_OBS'                          , ;      // [01]  C   Nome do Campo
        '11'                               , ;      // [02]  C   Ordem
        AllTrim( 'Observacao' )          , ;      // [03]  C   Titulo do campo
        AllTrim( 'Observacao' )          , ;      // [04]  C   Descricao do campo
        NIL                                , ;      // [05]  A   Array com Help
        'M'                                , ;      // [06]  C   Tipo do campo
        NIL                                , ;      // [07]  C   Picture
        NIL                                , ;      // [08]  B   Bloco de Picture Var
        ''                                 , ;      // [09]  C   Consulta F3
        .F.                                , ;      // [10]  L   Indica se o campo é alteravel
        NIL                                , ;      // [11]  C   Pasta do campo
        NIL                                , ;      // [12]  C   Agrupamento do campo
        NIL                                , ;      // [13]  A   Lista de valores permitido do campo (Combo)
        NIL                                , ;      // [14]  N   Tamanho maximo da maior opção do combo
        NIL                                , ;      // [15]  C   Inicializador de Browse
        .T.                                , ;      // [16]  L   Indica se o campo é virtual
        NIL                                , ;      // [17]  C   Picture Variavel
        NIL                                )        // [18]  L   Indica pulo de linha após o campo
    

        oView:SetModel(oModel)
        oView:AddField("TCFA040_RH3", oStructRH3)   
        oView:AddGrid("TCFA040_RGK", oStructRGK)
        oView:AddGrid("TCFA040_RH4", oStructRH4)

        oView:CreateHorizontalBox("TOP", 30)
        oView:CreateHorizontalBox("MIDDLE", 30)
        oView:CreateHorizontalBox("BOTTOM", 40)
    
        oView:SetOwnerView("TCFA040_RH3", "TOP")
        oView:SetOwnerView("TCFA040_RGK", "MIDDLE")
        oView:SetOwnerView("TCFA040_RH4", "BOTTOM")
    Else
        oView:SetModel(oModel)
        oView:AddField("TCFA040_RH3", oStructRH3)   
        oView:AddGrid("TCFA040_RH4", oStructRH4)

        oView:CreateHorizontalBox("TOP", 50)
        oView:CreateHorizontalBox("BOTTOM", 50)
    
        oView:SetOwnerView("TCFA040_RH3", "TOP")
        oView:SetOwnerView("TCFA040_RH4", "BOTTOM")
    EndIf

		
	oView:AddUserButton(STR0039, "SDUSETDEL", {|| TCFA040Atende() })				            //"Aprovar"
	//oView:AddUserButton(STR0039, "SDUSETDEL", {|oModel| oModel:DeActivate() })				//"Aprovar"
	//oView:AddUserButton("FechaTela", "TCFA040",{|oView|oView:ButtonCancelAction(oView)})  
	
	oView:AddUserButton(STR0040, "BMPDEL"   , {|| TCFA040Rejeita() }) 			                //"Reprovar"
	If RH3->RH3_TIPO $ "Q"
		oView:AddUserButton('Relat.Afast.', "TCFA040", {|oModel|VDFR040(oModel) })			//"Relat.Afast."	
	EndIf
	
	If GetRpoRelease() >= "R7" .and. cVerGSP == "1"
		oView:AddUserButton(STR0038, "CLIPS", {|oModel| ViewCurric(oModel) }) 	                //"Currículo"
		oView:AddUserButton(STR0046, "CLIPS", {|| RSPM002() }) 					                //"Seleção Interna"
	EndIf		
	
Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} TCFA040Atende()

@author Rogerio Ribeiro
@since 02/10/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function TCFA040Atende()
	
	Local lRF0OK 		:= .F.
	Local lTCF040Vld 	:= ExistBlock( "TCF040VLD" )
	Local lTCF040PE		:= .F.
	
	If !Valida()
		Return
	EndIf

   //Aprovacao Gestao Publica - MP
   If cVerGSP == "3" 
      If !empty(RH3_WKFAPV) .and. RH3_STATUS == '5' 
         If MsgYesNo(STR0067, STR0014) //Confirma a aprovacao da solicitacao na etapa do workflow?

            If fCapturaHistorico() //Captura historico
                Grava("5", @lRF0OK)
                    
                If oReturn <> Nil
                   //Atualiza historico
                   Reclock("RGK",.T.)
                   RGK->RGK_FILIAL := RH3_FILIAL
                   RGK->RGK_MAT    := RH3_MAT
                   RGK->RGK_CODIGO := RH3_CODIGO
                   RGK->RGK_DATA   := dDataBase
                   RGK->RGK_SEQUEN := GetRGKSeq(RH3_CODIGO)
                   RGK->RGK_FILAPR := cFilUsr
                   RGK->RGK_MATAPR := cMatUsr
                   RGK->RGK_OPERAC := '3' //Aprovacao
                   ApdMsMm(RGK->RGK_CODCON, NIL, NIL, cOBS, 1, NIL, NIL, "RGK", "RGK_CODCON")      
                   RGK->( MsUnlock() )

                   WFSolicPortal(3, RH3_CODIGO, Nil, RH3_FILIAL,"3")
   
                   MsgInfo(STR0068, STR0013) //Solicitacao aprovada na etapa!
                Else      
                   MsgInfo(STR0061, STR0013) //Etapa do workflow nao localizada!
                Endif
            Else
                MsgInfo(STR0062, STR0013) //Procedimento cancelado!
            EndIf       
         EndIf

         Return
      EndIf  
   EndIf 


   //Aprovacao Padrao 
	If MsgYesNo(STR0016, STR0014) //Confirma a aprovacao da solicitacao?
      
		If cVerGSP == "3"             //Gestao Publica - MP   
			If fCapturaHistorico()    //Captura historico
            	Grava("2",@lRF0OK)
         	EndIf                            
		Else
			// - Ponto de Entrada para validar os registros antes de efetuar a gravação.
			// - Caso o cliente possua necessidade de customizar o momento de atender a solicitação.
			If lTCF040VLD 
				lTCF040PE := ExecBlock("TCF040VLD")
				If lTCF040PE
					// - Dependendo do retorno da User Function do P.E 
					// - Será ou não gravada a solicitação.
					Grava("2",@lRF0OK)
				Else
					MsgInfo(STR0088) //A solicitação não poderá ser aprovada.
					If MsgYesNo(STR0018, STR0015) //Confirma a reprovação da solicitacao?
						Grava("3",@lRF0OK)
						MsgInfo(STR0019, STR0013) //Solicitação reprovada!
						Return
					Else
						MsgInfo(STR0009) // - Aguardando Aprovação do RH.
					EndIf
				EndIf
    		Else
    			Grava("2",@lRF0OK)
    		EndIf
    	EndIf			                   
		
		If oReturn <> Nil
           If cVerGSP == "3"     //Gestao Publica - MP   
               //Atualiza historico
                Reclock("RGK",.T.)
                RGK->RGK_FILIAL := RH3_FILIAL
                RGK->RGK_MAT    := RH3_MAT
                RGK->RGK_CODIGO := RH3_CODIGO
                RGK->RGK_DATA   := dDataBase
                RGK->RGK_SEQUEN := GetRGKSeq(RH3_CODIGO)
                RGK->RGK_FILAPR := cFilUsr
                RGK->RGK_MATAPR := cMatUsr
                RGK->RGK_OPERAC := '3' //Aprovacao
                ApdMsMm(RGK->RGK_CODCON, NIL, NIL, cOBS, 1, NIL, NIL, "RGK", "RGK_CODCON")      
                RGK->( MsUnlock() )
           EndIf
           
           	// Justificativa de pré abono
            If lRF0OK .AND. (RH3_TIPO == "8") .Or. (!lRF0OK .And. RH3_TIPO != "8") 
				MsgInfo(STR0017, STR0013) //Solicitacao aprovada!
		    EndIf 
		    
		Endif
		
		If !lRF0OK .AND. (RH3_TIPO == "8") //Justificativa de pré abono
			MsgInfo(STR0077, STR0013) //Aprovação não pode ser efetuada pois existem marcações nesse período
		EndIf
			
	EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} TCFA040Rejeita()

@author Rogerio Ribeiro
@since 02/10/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function TCFA040Rejeita()
	Local lConfirma := .T.    

	If !Valida()
		Return
	EndIf

	If MsgYesNo(STR0018, STR0015) //Confirma a reprovação da solicitacao?

      If cVerGSP == "3"          //Gestao Publica - MP
         If fCapturaHistorico() //Captura historico
             Grava("3")

             If oReturn <> Nil
               //Atualiza historico
               Reclock("RGK",.T.)
               RGK->RGK_FILIAL := RH3_FILIAL
               RGK->RGK_MAT    := RH3_MAT
               RGK->RGK_CODIGO := RH3_CODIGO
               RGK->RGK_DATA   := dDataBase
               RGK->RGK_SEQUEN := GetRGKSeq(RH3_CODIGO)
               RGK->RGK_FILAPR := cFilUsr
               RGK->RGK_MATAPR := cMatUsr
               RGK->RGK_OPERAC := '4' //Reprovacao
               ApdMsMm(RGK->RGK_CODCON, NIL, NIL, cOBS, 1, NIL, NIL, "RGK", "RGK_CODCON")      
               RGK->( MsUnlock() )
    
               MsgInfo(STR0019, STR0013) //Solicitação reprovada!
             EndIf
         Else
             MsgInfo(STR0062, STR0013) //Procedimento cancelado!
         EndIf
      Else         
        Grava("3")
        MsgInfo(STR0019, STR0013) //Solicitação reprovada!
      EndIf

	EndIf
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} Grava()

@author Rogerio Ribeiro
@since 02/10/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Grava(cStatus, lRF0OK)
	Local nx
	Local oModel    				:= FWLoadModel("TCFA040")
	Local oModRH3   				:= oModel:GetModel("TCFA040_RH3")
	Local cSolicRej   			:= GetMv("MV_SOLICRP", NIL, "0") //0=Volta para Solicitante;1=Volta para Gestor do solicitante
   	Local aWorkflow               := {} 

	local cTpAlt    				:= ""
	Local cFuncao   				:= ""
	Local cCargo    				:= ""
	Local nSalario  				:= 0
	Local cCateg					:= ""
	Local cAliasRF0Qry			:= ""
	Local cCodAbo					:= ""
	Local cMat					    := ""
	Local dDtPreF					:= cToD("//")
	Local dDtPreI					:= cToD("//")
	Local dDtPreI					:= cToD("//")
	Local nHorFim					:= 0
	Local nHorIni					:= 0
	Local nTamFilial				:= FWGETTAMFILIAL
	
	Local cTrmFilial				:= ""
	Local cTrmMat					:= ""	
	Local cTrmCalend				:= ""
	Local cTrmCurso				:= ""	
	Local cTrmTurma				:= ""
	
	Local cFerFilial				:= ""
	Local cFerMat					:= ""	
	Local lFerAbono				:= .F.
	Local lFer13Sal				:= .F.
	Local cCodFer					:= ""
	Local lPerOK					:= .F.
	Local cMsgEmail				:= ''		
	Local aArea
	
	Local cEndEmail 				:= ''
	Local cCodMsgApr				:= ''
	Local nErro		 			:= 0

   	Local cJornFilial             := ""
   	Local cJornMat                := ""   
   	Local cJornada                := ""

    Local cFSubst                 := ""
    Local cMSubst                 := ""
    Local cSeq                     := ""
    Local aPerAtual               := {}
	
	Local nOrd1RH4                := RetOrdem( "RH4" , "RH4_FILIAL+RH4_CODIGO+STR(RH$_ITEM,3,0)" )
	Local nOrd1SQG                := RetOrdem( "SQG" , "QG_FILIAL+QG_CURRIC" )
	Local nOrd1SQS                := RetOrdem( "SQS" , "QS_FILIAL+QS_VAGA" )
	Local nOrd3SQG                := RetOrdem( "SQG" , "QG_FILIAL+QG_CIC" )
	
	Local aRotAuto := {}
   	Local nOpcES 	 := 4 // alteração
   	Local nI 		 := 0
   	Local aErro 	 := {}
   	Local nHdl		 := 0
   	Local cStartPath := ""
   	Local cXmlRet  := ""  
   	Local aAreaTp2 := {}
   	Local aAreaSRA := {}
	
	Private cCadastro 			:= ""
	Private cTipSolicPortal		:= ""
	Private cFilFun    			:= ""
	Private cMatFun   			:= ""
	Private dFerDtIni			    := CToD("")
	Private dFerDtFim			    := CToD("")	
	Private nFerDuracao			:= 0	
	Private cCodSolic  			:= RH3->RH3_CODIGO
	Private aCPosPortal			:= {}
	Private aParamPortal		    := {}
   	Private lUseSPJ               := ( SuperGetMv("MV_USESPJ",NIL,"0")  == "1" )
   	
   	Private aCpoSRA := {}
   	Private lMsErroAuto    := .F.
	Private lMsHelpAuto    := .T.
	Private lAutoErrNoFile := .T.
   	
   	Default lRF0OK				:= .F. //Controle de gravação da RF0
				
	oModel:SetOperation(MODEL_OPERATION_UPDATE)
	oModel:Activate()	
	

   // Aprovacao na etapa do workflow - Gestao Publica
   // Essa etapa somente podera ser acionada caso a solicitacao esteja usando o modelo de workflow do GSP
   	If cStatus == "5"
	  aWorkflow := fBuscaWorkflow(RH3_FILINI, RH3_MATINI, RH3_WKFAPV, STRZERO( (val(RH3_WKFETP) + 1) , 3), .F.)
      
      If Len(aWorkflow) > 0
         oModRH3:SetValue("RH3_WKFETP", aWorkflow[2])
         oModRH3:SetValue("RH3_FILAPR", "")  
         oModRH3:SetValue("RH3_MATAPR", "")  

         DO CASE
            CASE aWorkflow[4] == "98" 
               oModRH3:SetValue("RH3_STATUS", "5")  
               oModRH3:SetValue("RH3_NVLAPR", 98)   //ApproverLevel - Direcionado remote (RH) - aprovacao parcial
               
            CASE aWorkflow[4] == "99" 
               oModRH3:SetValue("RH3_STATUS", "4") 
               oModRH3:SetValue("RH3_NVLAPR", 99)   //ApproverLevel - Direcionado remote (RH) - aprovacao parcial
            Otherwise                     
               oModRH3:SetValue("RH3_STATUS", "1") 
               oModRH3:SetValue("RH3_NVLAPR", 0)    //ApproverLevel - Em processo de aprovacao
               oModRH3:SetValue("RH3_FILAPR", aWorkflow[7])  
               oModRH3:SetValue("RH3_MATAPR", aWorkflow[8])  
         ENDCASE

         oReturn := 0        
      EndIf
    EndIf 


	// Reprovacao
	If cStatus == "3"
		// Atualiza Status da Solicitacao
		oModRH3:SetValue("RH3_STATUS", cStatus)
		oModRH3:SetValue("RH3_DTATEN", dDataBase)
		oReturn := 0		

		If cSolicRej == "0"
			oModRH3:SetValue("RH3_NVLAPR", oModRH3:GetValue("RH3_NVLINI"))
			oModRH3:SetValue("RH3_FILAPR", oModRH3:GetValue("RH3_FILINI"))
			oModRH3:SetValue("RH3_MATAPR", oModRH3:GetValue("RH3_MATINI"))
		Else
			aSuper:= GetSuperior(oModRH3:GetValue("RH3_FILINI"),;
								 oModRH3:GetValue("RH3_MATINI"),;
								 oModRH3:GetValue("RH3_VISAO"))
		
			oModRH3:SetValue("RH3_NVLAPR", aSuper[1, 4])
			oModRH3:SetValue("RH3_FILAPR", aSuper[1, 1])
			oModRH3:SetValue("RH3_MATAPR", aSuper[1, 2])
		EndIf
		
		If (oModRH3:GetValue("RH3_TIPO") == "H")
			// ********************* Candidato Externo	
		   	DbSelectArea("RH4")
		   	RH4->(DbSetOrder(nOrd1RH4))		
			RH4->(dbSeek(xFilial("RH4")+oModRH3:GetValue("RH3_CODIGO")))
		   	
		   	//Analisa se existe email cadastrado no Curriculo e se existe messagem de reprovacao cadastrada na vaga
		   	While RH4->(!Eof())
				If (Alltrim(RH4->RH4_CAMPO) == "QG_CURRIC")
					DbSelectArea("SQG")
		   			SQG->(DbSetOrder(nOrd1SQG))		
					SQG->(dbSeek(xFilial("SQG")+RH4->RH4_VALNOV))
				ElseIf (Alltrim(RH4->RH4_CAMPO) == "TMP_VAGA")	
					DbSelectArea("SQS")
		   			SQS->(DbSetOrder(nOrd1SQS))		
					SQS->(dbSeek(xFilial("SQS")+RH4->RH4_VALNOV))				
				EndIf
				RH4->(dbSkip())
			EndDo
			
			//Questiona se deseja enviar email de reprovacao 
			If !Empty(SQS->QS_MSGREP) .AND. !Empty(SQG->QG_EMAIL)
				If MsgYesNo(STR0044)//"Deseja enviar email informando a reprovação?"
					//STR0036 - "Retorno sobre Processo Seletivo"  					
					cMsgEmail	:= ApdMsMm( Fdesc("RDG",SQS->QS_MSGREP,"RDG_CODMEM") )

					MsgRun( "Aguarde. Enviando Email...","",;	//"Aguarde. Enviando Email..."
								{||nErro := RH_Email(Lower(Alltrim(SQG->QG_EMAIL)),'',STR0036,cMsgEmail,'','')})

					If nErro != 0
					   RH_ErroMail(nErro)
					EndIf
					
				EndIf
			EndIf					
		EndIf	
	
		If (oModRH3:GetValue("RH3_TIPO") == "Z") //Marcação de Ponto via Portal
			oModRH3:LoadValue("RH3_STATUS", cStatus)
			oModRH3:LoadValue("RH3_DTATEN", dDataBase)
			DbSelectArea("RS3")
			DbSetOrder(1)
			If DbSeek(RH3->(RH3_FILIAL + RH3_CODIGO))
				RecLock("RS3",.F.)
				RS3->RS3_STATUS := "2"
				MsUnLock()
			EndIf
		EndIf
	EndIF

cXmlRet:= FWNoAccent(cXmlRet)
cXmlRet:= EncodeUTF8(cXmlRet)
	
	// Aprovacao
   If cStatus == "2"
		If (oModRH3:GetValue("RH3_TIPO") == "2") 
			// ********************* Alteracao Cadastral
			
			//Busca Filial do funcionario 
				cAliasQry := "FilRes"  
				BeginSql alias cAliasQry
					SELECT RH4.RH4_VALNOV
					FROM %table:RH4% RH4
					WHERE RH4.RH4_CODIGO = %exp:cCodSolic% AND
						  	RH4.RH4_CAMPO = "RA_FILIAL"     AND
				    	  RH4.%notDel%     
				EndSql                                           
				cFilFun := SubStr( (cAliasQry)->RH4_VALNOV, 1, nTamFilial)
				(cAliasQry)->( DbCloseArea() )

				//Busca Matricula do funcionario a ter os dados alterados.
				cAliasQry := "MatRes"  
				BeginSql alias cAliasQry
					SELECT RH4.RH4_VALNOV
					FROM %table:RH4% RH4
					WHERE RH4.RH4_CODIGO = %exp:cCodSolic% AND
						  	RH4.RH4_CAMPO = "RA_MAT"     	 AND
				    	  RH4.%notDel%     
				EndSql       
				cMatFun := Alltrim( (cAliasQry)->RH4_VALNOV )                                    
				(cAliasQry)->( DbCloseArea() )
				
				//Busca todos os campos da RH4
				//Itens da solicitação.
				cAliasQry := "Fields"  
				BeginSql alias cAliasQry
					SELECT RH4.RH4_CAMPO,RH4.RH4_VALNOV
					FROM %table:RH4% RH4
					WHERE 	RH4.RH4_FILIAL = %exp:cFilFun%  	 AND
						  	RH4.RH4_CODIGO = %exp:cCodSolic%	 AND
				    	  	RH4.%notDel%     
				EndSql 

				/***************************************
				- VERIFICA OS CAMPOS DA REQUISIÇÃO
				- E EFETUA A INSERÇÃO.
				- DADOS DA SRB MANTIDOS, PARA FUTURA
				- IMPLEMENTAÇÃO.
				****************************************/
				
				aAreaTp2 := GetArea()
   				aAreaSRA := SRA->( GetArea() )	
			//	RecLock('SRA',.F.)
					While !(cAliasQry)->( Eof() )
						IF 	'RA_' $ (cAliasQry)->RH4_CAMPO 
							IF Alltrim ((cAliasQry)->RH4_CAMPO ) $ 'RA_FILIAL' // Trata a filial.
								aAdd(aCpoSRA,{(cAliasQry)->RH4_CAMPO,Substr((cAliasQry)->RH4_VALNOV,1,FWGETTAMFILIAL),Nil})
							Elseif Alltrim ((cAliasQry)->RH4_CAMPO ) $ 'RA_MAT' // Trata a Matrícula.
								aAdd(aCpoSRA,{(cAliasQry)->RH4_CAMPO,Substr((cAliasQry)->RH4_VALNOV,1,TAMSX3((cAliasQry)->RH4_CAMPO)[1]),Nil})
							ElseIf Alltrim ( (cAliasQry)->RH4_CAMPO ) == 'RA_DEXPRIC' // Data expedição RIC
								aAdd(aCpoSRA,{(cAliasQry)->RH4_CAMPO,cToD( AllTrim( (cAliasQry)->RH4_VALNOV ) ),Nil})
							ElseIf Alltrim ( (cAliasQry)->RH4_CAMPO ) == 'RA_RNEDEXP' // Data expedição RNE
								aAdd(aCpoSRA,{(cAliasQry)->RH4_CAMPO,cToD( AllTrim( (cAliasQry)->RH4_VALNOV ) ),Nil})
							ElseIf Alltrim ( (cAliasQry)->RH4_CAMPO ) == 'RA_DATCHEG' // Data de chegada ( Estrangeiro )
								aAdd(aCpoSRA,{(cAliasQry)->RH4_CAMPO,cToD( AllTrim( (cAliasQry)->RH4_VALNOV ) ),Nil})
							ElseIf Alltrim ( (cAliasQry)->RH4_CAMPO ) == 'RA_OCDTEXP' // Expedição orgão de Classe
								aAdd(aCpoSRA,{(cAliasQry)->RH4_CAMPO,cToD( AllTrim( (cAliasQry)->RH4_VALNOV ) ),Nil})
							ElseIf Alltrim ( (cAliasQry)->RH4_CAMPO ) == 'RA_OCDTVAL' // Orgão de Classe validade
								aAdd(aCpoSRA,{(cAliasQry)->RH4_CAMPO,cToD( AllTrim( (cAliasQry)->RH4_VALNOV ) ),Nil})
							ElseIf Alltrim ( (cAliasQry)->RH4_CAMPO ) == 'RA_DTEMCNH' // Data de emissão CNH
								aAdd(aCpoSRA,{(cAliasQry)->RH4_CAMPO,cToD( AllTrim( (cAliasQry)->RH4_VALNOV ) ),Nil})
							ElseIf Alltrim ( (cAliasQry)->RH4_CAMPO ) == 'RA_DTVCCNH' // Data de vencimento CNH
								aAdd(aCpoSRA,{(cAliasQry)->RH4_CAMPO,cToD( AllTrim( (cAliasQry)->RH4_VALNOV ) ),Nil})
							Else
								aAdd(aCpoSRA,{(cAliasQry)->RH4_CAMPO,AllTrim( (cAliasQry)->RH4_VALNOV ),Nil})
							EndIF
						EndIF
						
						(cAliasQry)->( dbSkip() )
					EndDo
					
					/*************************
					- GRAVAÇÃO DOS DADOS
					- COM SUAS VALIDAÇÕES.
					*************************/
					MSExecAuto({|x, y, z, w| GPEA010(x, y, z, w)},,, aCpoSRA, nOpcES,)
											
					// CAPTURA O ERRO CASO HAJA	
						If lMsErroAuto
							DisarmTransaction()
							RollBackSX8()
							aErro := GetAutoGRLog()
							lRet := .F.
							For nI := 1 To Len(aErro) // Capturar o Erro
								cXMLRet += StrTran( StrTran( StrTran( StrTran( StrTran( aErro[nI], CHR(10), "" ), CHR(13), "" ), "/", "" ), "<", "" ), ">", "" ) + "|"
							Next nI	
							nHdl := FCreate("TCFA040.txt", 0) // StartPath (SYSTEM). 
							FWrite(nHdl,cXMLRet,Len(cXMLRet)) // Efetua a gravação do Buffer.
							FClose(nHdl) // Finaliza.
							lRet := .F.			
						Else
							oReturn := 0 
						EndIF
											
			 //MsUnlock()	 // Destrava o registro SRA ( FUNCIONÁRIOS )
			(cAliasQry)->( DbCloseArea() ) // Fecha o alias tmp da query.
			
			RestArea( aAreaTp2 ) //Area Ativa.
			RestArea( aAreaSRA ) //Area Funcionários.
			
			If (oReturn == 0 .AND. (lMsErroAuto == .F.) )  //0 - CONFIRMOU A ROTINA   |  1 - FECHOU A ROTINA
				oModRH3:SetValue("RH3_STATUS", cStatus)
				oModRH3:SetValue("RH3_DTATEN", dDataBase)
			Else
				// CASO ALGUMA PROPIEDADE ENVIADA, NÃO SEJA VALIDADA PELA EXECAUTO.
				MsgInfo( OemToAnsi('Há inconsistência nos dados enviados!' + chr(10) + chr(13) + 'Não foi possível efetuar a aprovação, arquivo de log gerado (TCFA040.txt).') )
				oReturn := Nil
			EndIf	
			
	    //UpdateFields(oModel)                      
		ElseIf (oModRH3:GetValue("RH3_TIPO") == "3") 
			// ********************* Solicitacao de Postos;

			If MsgYesNo(STR0021, STR0014) //Deseja complementar as informacoes vindas do portal?
				RegToMemory("RBT", .T., .F. )
				
				cCadastro := STR0022 //Complemento da solicitacao
				Private aAcho  	  := GetRBTFields(.T.)
				Private aAlter 	  := {}

				// Inicializa
				M->RBT_JUSTIF	  := "02"
				M->RBT_TIPOR	  := "2"
				M->RBT_STATUS	  := "1"

				// Verifica quais campos foram informados na solicitacao
				// de desligamento, inicializa memoria e bloqueia para edicao
				cAliasQry := "QRH4"
				For nx := 1 to Len(aAcho)

					BeginSql alias cAliasQry
						SELECT RH4.RH4_CAMPO, RH4.RH4_VALNOV
						FROM %table:RH4% RH4
						WHERE RH4.RH4_FILIAL = %exp:RH3->RH3_FILIAL% AND
							  RH4.RH4_CODIGO = %exp:RH3->RH3_CODIGO% AND
							  RH4.RH4_CAMPO  = %exp:aAcho[nx]% AND
							  RH4.%notDel%
					EndSql
	
					If (cAliasQry)->(eof())
						If aAcho[nx] == "RBT_DTAMOV"
							M->RBT_DTAMOV := RH3->RH3_DTSOLI						
						Elseif aAcho[nx] == "RBT_CODMOV"
							M->RBT_CODMOV := GetSx8Num("RBT", "RBT_CODMOV")
						Else
							AAdd(aAlter, aAcho[nx])
						Endif	
					Else
						Do Case
						Case alltrim((cAliasQry)->RH4_CAMPO) == "RBT_CC"
							M->RBT_CC				  		 := (cAliasQry)->RH4_VALNOV
						Case alltrim((cAliasQry)->RH4_CAMPO) == "RBT_DEPTO"
							M->RBT_DEPTO	 		  		 := (cAliasQry)->RH4_VALNOV
						Case alltrim((cAliasQry)->RH4_CAMPO) == "RBT_FUNCAO"
							M->RBT_FUNCAO			    	 := (cAliasQry)->RH4_VALNOV
						Case alltrim((cAliasQry)->RH4_CAMPO) == "RBT_CARGO"
							M->RBT_CARGO			   		 := (cAliasQry)->RH4_VALNOV
						Case alltrim((cAliasQry)->RH4_CAMPO) == "RBT_REMUNE"
							M->RBT_REMUNE		    		 := val((cAliasQry)->RH4_VALNOV)
						Case alltrim((cAliasQry)->RH4_CAMPO) == "RBT_TPOSTO"
							M->RBT_TPOSTO		   			 := (cAliasQry)->RH4_VALNOV
						Case alltrim((cAliasQry)->RH4_CAMPO) == "RBT_TPCONT"
							M->RBT_TPCONT		   		     := (cAliasQry)->RH4_VALNOV
						Case (cAliasQry)->RH4_CAMPO == "RBT_QTDMOV"
							M->RBT_QTDMOV		   		 	 := val((cAliasQry)->RH4_VALNOV)
                        Case (cAliasQry)->RH4_CAMPO == "RBT_CODPOS"
                            M->RBT_CODPOS                  := (cAliasQry)->RH4_VALNOV
						EndCase
					Endif
					(cAliasQry)->( DbCloseArea() )
				Next nx

				If AxInclui040("RBT", 1, 3, aAcho, NIL, aAlter, "GA1040TudOk()",,,,) == 1

					// Atualizando RBX - Registro de movimentacao do departamento
					dbSelectArea("RBX")
					RecLock("RBX",.T.)
					RBX->RBX_FILIAL	:=	xFilial("RBX")
					RBX->RBX_DEPTO 	:=	RBT->RBT_DEPTO
					RBX->RBX_CODMOV :=	RBT->RBT_CODMOV
					RBX->RBX_DTAMOV :=	RBT->RBT_DTAMOV
					RBX->RBX_CODOPE :=	"1"
					RBX->RBX_TPOSTO :=	RBT->RBT_TPOSTO
					RBX->RBX_QTDOPE	:=	RBT->RBT_QTDMOV
					RBX->RBX_RESOPE	:=	cUsername
					RBX->RBX_JUSTIF :=  "01"
					MsUnLock()
				Endif	
      		else
         	// Atualiza RBT
	       	// Busca RH4
				cAliasQry := "QRH4"
				BeginSql alias cAliasQry
					SELECT RH4.RH4_CAMPO, RH4.RH4_VALNOV
					FROM %table:RH4% RH4
					WHERE RH4.RH4_FILIAL = %exp:RH3->RH3_FILIAL% AND
						  RH4.RH4_CODIGO = %exp:RH3->RH3_CODIGO% AND
				    	  RH4.%notDel%
				EndSql

				Begin Transaction
					RecLock("RBT", .T.)
					RBT->RBT_FILIAL					:= xFilial("RBT")
					RBT->RBT_CODMOV					:= GetSx8Num("RBT", "RBT_CODMOV")
					RBT->RBT_DTAMOV					:= dDataBase

					Dbselectarea(cAliasQry)
					While !(cAliasQry)->(eof())

						Do Case
						Case alltrim((cAliasQry)->RH4_CAMPO) == "RBT_CC"
							RBT->RBT_CC			  			 := (cAliasQry)->RH4_VALNOV
						Case alltrim((cAliasQry)->RH4_CAMPO) == "RBT_DEPTO"
							RBT->RBT_DEPTO 		  			 := (cAliasQry)->RH4_VALNOV
						Case alltrim((cAliasQry)->RH4_CAMPO) == "RBT_FUNCAO"
							RBT->RBT_FUNCAO		    		 := (cAliasQry)->RH4_VALNOV
						Case alltrim((cAliasQry)->RH4_CAMPO) == "RBT_CARGO"
							RBT->RBT_CARGO		   			 := (cAliasQry)->RH4_VALNOV
						Case alltrim((cAliasQry)->RH4_CAMPO) == "RBT_REMUNE"
							RBT->RBT_REMUNE		    		 := val((cAliasQry)->RH4_VALNOV)
						Case alltrim((cAliasQry)->RH4_CAMPO) == "RBT_TPOSTO"
							RBT->RBT_TPOSTO		   			 := (cAliasQry)->RH4_VALNOV
						Case alltrim((cAliasQry)->RH4_CAMPO) == "RBT_TPCONT"
							RBT->RBT_TPCONT		   			 := (cAliasQry)->RH4_VALNOV
						Case (cAliasQry)->RH4_CAMPO == "RBT_QTDMOV"
							RBT->RBT_QTDMOV		   			 := val((cAliasQry)->RH4_VALNOV)
                        Case (cAliasQry)->RH4_CAMPO == "RBT_CODPOS"
                            RBT->RBT_CODPOS                    := (cAliasQry)->RH4_VALNOV
						EndCase

						(cAliasQry)->(dbskip())               
					Enddo

					RBT->RBT_JUSTIF					:= "02"
					RBT->RBT_TIPOR					:= "2"
					RBT->RBT_STATUS					:= "1"
	
					MsUnLock()
				End Transaction					
				(cAliasQry)->( DbCloseArea() )

				// Atualizando RBX - Registro de movimentacao do departamento
				dbSelectArea("RBX")
				RecLock("RBX",.T.)
				RBX->RBX_FILIAL	:=	xFilial("RBX")
				RBX->RBX_DEPTO 	:=	RBT->RBT_DEPTO
				RBX->RBX_CODMOV :=	RBT->RBT_CODMOV
				RBX->RBX_DTAMOV :=	RBT->RBT_DTAMOV
				RBX->RBX_CODOPE :=	"1"
				RBX->RBX_TPOSTO :=	RBT->RBT_TPOSTO
				RBX->RBX_QTDOPE	:=	RBT->RBT_QTDMOV
				RBX->RBX_RESOPE	:=	cUsername
				RBX->RBX_JUSTIF :=  "01"
				MsUnLock()
      		Endif
            //Valida tipo de posto se a solicitacao for de atualizacao de posto que ja existe
            If !Empty(RBT->RBT_CODPOS) .And. AllTrim(RBT->RBT_CODPOS) != STR0057//"Novo"
                If !( ValidTipPos( RBT->RBT_FILIAL, RBT->RBT_CODPOS ) )
                    Return .F.          
                EndIf           
            EndIf
            // Atualiza Status da Solicitacao
            oModRH3:SetValue("RH3_STATUS", cStatus)
            oModRH3:SetValue("RH3_DTATEN", dDataBase)
            oReturn := 0            
            //Efetua gravacao de postos/historico
            OrgXAprova( RBT->RBT_FILIAL, RBT->RBT_CODMOV, RBX->RBX_CODOPE, RBX->RBX_QTDOPE, RBX->RBX_JUSTIF, .F., .T. ) 
		ElseIf (oModRH3:GetValue("RH3_TIPO") == "4") 
				// **************************** Transferencia;
                Private cCodTrasfPortal := RH3->RH3_CODIGO
                Private cItemClVl        := SuperGetMv( "MV_ITMCLVL", .F., "2" )
                Private lItemClVl        := SuperGetMv( "MV_ITMCLVL", .F., "2" ) $ "13"
                cCadastro                 := OemToAnsi( STR0023 )  //"Transferˆncias"
                cTipSolicPortal          := "4"
								
	            GPEA180MAT("RH3",3,2)
				if (oReturn == 0)
					oModRH3:SetValue("RH3_STATUS", cStatus)
					oModRH3:SetValue("RH3_DTATEN", dDataBase)
				else
					MsgInfo(STR0024, STR0013) //Transferencia nao localizada					
				EndIF

		ElseIf (oModRH3:GetValue("RH3_TIPO") == "5")	
				// **************************** Admissao (Novas Contratacoes/Substituicoes/Vagas Internas);
				oModRH3:SetValue("RH3_STATUS", cStatus)
				oModRH3:SetValue("RH3_DTATEN", dDataBase)
				oReturn := 0
					
		ElseIf (oModRH3:GetValue("RH3_TIPO") == "6")	
				// **************************** Desligamento;
				Private cTipResPortal 	:= ""

				//Busca Filial do funcionario a ser desligado
				cAliasQry := "FilRes"  
				BeginSql alias cAliasQry
					SELECT RH4.RH4_VALNOV
					FROM %table:RH4% RH4
					WHERE RH4.RH4_CODIGO = %exp:cCodSolic% AND
						  	RH4.RH4_CAMPO = "RA_FILIAL"     AND
				    	  RH4.%notDel%     
				EndSql                                           
				cFilFun := SubStr( (cAliasQry)->RH4_VALNOV, 1, nTamFilial)
				(cAliasQry)->( DbCloseArea() )

				//Busca Matricula do funcionario a ser desligado
				cAliasQry := "MatRes"  
				BeginSql alias cAliasQry
					SELECT RH4.RH4_VALNOV
					FROM %table:RH4% RH4
					WHERE RH4.RH4_CODIGO = %exp:cCodSolic% AND
						  	RH4.RH4_CAMPO = "RA_MAT"     	 AND
				    	  RH4.%notDel%     
				EndSql                                           
				cMatFun := (cAliasQry)->RH4_VALNOV
				(cAliasQry)->( DbCloseArea() )

				//Busca tipo de desligamento
				cAliasQry := "TipoRes"  
				BeginSql alias cAliasQry
					SELECT RH4.RH4_VALNOV
					FROM %table:RH4% RH4
					WHERE 	RH4.RH4_FILIAL = %exp:cFilFun%  	 AND
						  	RH4.RH4_CODIGO = %exp:cCodSolic%	 AND
						  	RH4.RH4_CAMPO  = "RX_COD"      	 AND
				    	  RH4.%notDel%     
				EndSql                                           
				cTipResPortal := SUBSTR((cAliasQry)->RH4_VALNOV,1,2)
				(cAliasQry)->( DbCloseArea() )
				
				GPEM040()

				IF Select("SRG") > 0
					SRG->(dbCloseArea())
		        Endif
						
				dbSelectArea("SRG")
				IF SRG->( MsSeek( ( cFilFun + rtrim(cMatFun) ) ) )
					oModRH3:SetValue("RH3_STATUS", cStatus)
					oModRH3:SetValue("RH3_DTATEN", dDataBase)
					oReturn := 0
				else
					MsgInfo(STR0020, STR0013) //Rescisao nao calculada					
				EndIF
				SRG->(dbCloseArea())
		
		ElseIf (oModRH3:GetValue("RH3_TIPO") == "7")	
				// **************************** Acao Salarial
				//Busca Filial do funcionario a ser desligado
				cAliasQry := "FilAct"  
				BeginSql alias cAliasQry
					SELECT RH4.RH4_VALNOV
					FROM %table:RH4% RH4
					WHERE 	RH4.RH4_CODIGO = %exp:cCodSolic% AND
						  	RH4.RH4_CAMPO  = "RB7_FILIAL"    AND
				    	  RH4.%notDel%     
				EndSql                                           
				If !(cAliasQry)->(eof())
					cFilFun := SubStr( (cAliasQry)->RH4_VALNOV, 1, nTamFilial)
				EndIF	
				(cAliasQry)->( DbCloseArea() )

				//Busca Matricula do funcionario a ser desligado
				cAliasQry := "MatAct"  
				BeginSql alias cAliasQry
					SELECT RH4.RH4_VALNOV
					FROM %table:RH4% RH4
					WHERE RH4.RH4_CODIGO = %exp:cCodSolic% AND
						  	RH4.RH4_CAMPO  = "RB7_MAT"      AND
				    	  RH4.%notDel%     
				EndSql                                           
				If !(cAliasQry)->(eof())
					cMatFun := (cAliasQry)->RH4_VALNOV
				EndIF	
				(cAliasQry)->( DbCloseArea() )

				If cMatFun != ""
					//Seleciona SRA
					IF Select("SRA") > 0
						SRA->(dbCloseArea())
					Endif
					dbSelectArea("SRA")
					IF SRA->( MsSeek( ( cFilFun + rtrim(cMatFun) ) ) )

			            //Busca RH4 e Inicializa variaveis locais
						cAliasQry := "QRYRH4"
						BeginSql alias cAliasQry
							SELECT RH4.RH4_CAMPO, RH4.RH4_VALNOV
							FROM %table:RH4% RH4
							WHERE RH4.RH4_FILIAL = %exp:RH3->RH3_FILIAL% AND
								  RH4.RH4_CODIGO = %exp:RH3->RH3_CODIGO% AND
						    	  RH4.%notDel%
						EndSql
		
						Begin Transaction
							Dbselectarea(cAliasQry)
							While !(cAliasQry)->(eof())
		
								Do Case
								Case alltrim((cAliasQry)->RH4_CAMPO) == "RB7_TPALT"
									cTpALT				  			 := (cAliasQry)->RH4_VALNOV
								Case alltrim((cAliasQry)->RH4_CAMPO) == "RB7_FUNCAO"
									cFuncao				  			 := (cAliasQry)->RH4_VALNOV
								Case alltrim((cAliasQry)->RH4_CAMPO) == "RB7_CARGO"
									cCargo				    		 := (cAliasQry)->RH4_VALNOV
								Case alltrim((cAliasQry)->RH4_CAMPO) == "RB7_SALARI"
									nSalario			    		 := val((cAliasQry)->RH4_VALNOV)
								Case alltrim((cAliasQry)->RH4_CAMPO) == "RB7_CATEG"
									cCateg				   			 := (cAliasQry)->RH4_VALNOV
								EndCase
		
								(cAliasQry)->(dbskip())               
							Enddo
						End Transaction					
						(cAliasQry)->( DbCloseArea() )

						lAtualiza	:= MsgYesNo("Deseja atualizar o campo do salário base do dissídio?", STR0007) //Atencao!##Atencao!

						//Atualiza SR3 e SR7
						//Inicializa M->SRA com possiveis alteracoes dos campos
						//pedidos na solicitacao de acao salarial
						RegToMemory("SRA", .F., .F. )
						M->RA_TIPOALT 		:= cTpALT
						M->RA_DATAALT 		:= dDataBase
						if cCargo != ""
							M->RA_CARGO   	:= cCargo	
						Endif
						if cFuncao != ""
							M->RA_CODFUNC  	:= cFuncao	
						Endif						
						if nSalario != 0
							M->RA_SALARIO 	:= nSalario	
						Endif						
						If nSalario != 0 .And. lAtualiza
							M->RA_ANTEAUM 	:= nSalario	
						EndIf												
						if cCateg != ""
							M->RA_CATFUNC 	:= cCateg	
						Endif						
												
						fGravaSr3( dDataBase, cTpALT, nSalario )

						//Atualiza SRA
						RecLock("SRA", .F.)
						if cCargo != ""
							SRA->RA_CARGO	 := cCargo
						Endif						
						if cFuncao != ""
							SRA->RA_CODFUNC	 := cFuncao
						Endif
						if nSalario != 0
							SRA->RA_SALARIO	 := nSalario
						Endif	
						If nSalario != 0 .And. lAtualiza
							SRA->RA_ANTEAUM  := nSalario	
						EndIf	
						if cCateg != ""
							SRA->RA_CATFUNC	 := cCateg
						Endif							
						MsUnLock()

						//Atualiza RH3
						oModRH3:SetValue("RH3_STATUS", cStatus)
						oModRH3:SetValue("RH3_DTATEN", dDataBase)
						oReturn := 0
					else
						MsgInfo(STR0025, STR0013) //Acao salarial nao executada					
					EndIF
					SRA->(dbCloseArea())					

				else
					MsgInfo(STR0025, STR0013) //Acao salarial nao executada					
				EndIF

		ElseIf (oModRH3:GetValue("RH3_TIPO") == "8")	
				// **************************** Justificativa de Horario
	      // Busca RH4
				cAliasQry := "JUSTIFHOR"
				BeginSql alias cAliasQry
					SELECT RH4.RH4_CAMPO, RH4.RH4_VALNOV
					FROM %table:RH4% RH4
					WHERE RH4.RH4_FILIAL = %exp:RH3->RH3_FILIAL% AND
						   RH4.RH4_CODIGO = %exp:RH3->RH3_CODIGO% AND
				    	 RH4.%notDel%
				EndSql

		//Verifica se ha um pre-abono cadastrado com todas informacoes iguais
				Dbselectarea(cAliasQry)
				While !(cAliasQry)->(eof())
					Do Case
					Case Alltrim((cAliasQry)->RH4_CAMPO) == "RF0_MAT"
						cMat := AllTrim( (cAliasQry)->RH4_VALNOV )
					Case Alltrim((cAliasQry)->RH4_CAMPO) == "RF0_DTPREI"
						dDtPreI	:= dToS( cToD( AllTrim( (cAliasQry)->RH4_VALNOV ) ) )
					Case Alltrim((cAliasQry)->RH4_CAMPO) == "RF0_HORINI"
						nHorIni := Str( Val( AllTrim( (cAliasQry)->RH4_VALNOV ) ), 5, 2 )
					Case Alltrim((cAliasQry)->RH4_CAMPO) == "RF0_DTPREF"
						dDtPreF := dToS( cToD( AllTrim( (cAliasQry)->RH4_VALNOV ) ) )
					Case Alltrim((cAliasQry)->RH4_CAMPO) == "RF0_HORFIM"
						nHorFim := Str( Val( AllTrim( (cAliasQry)->RH4_VALNOV ) ), 5, 2 )
					Case Alltrim((cAliasQry)->RH4_CAMPO) == "RF0_CODABO"
						cCodAbo := AllTrim( (cAliasQry)->RH4_VALNOV )
					Case Alltrim((cAliasQry)->RH4_CAMPO) == "RF0_FILIAL"
						cFilRF0 := SubStr( (cAliasQry)->RH4_VALNOV, 1, nTamFilial)
					EndCase

					(cAliasQry)->(dbskip())               
				Enddo

				cAliasRF0Qry := "QRF0"
				BeginSql alias cAliasRF0Qry
					SELECT COUNT(*) as nRegs
					FROM %table:RF0% RF0
					WHERE RF0.RF0_FILIAL  = %exp:cFilRF0% AND
						   RF0.RF0_MAT    = %exp:cMat%    AND
						   RF0.RF0_DTPREI = %exp:dDtPreI% AND
						   RF0.RF0_DTPREF = %exp:dDtPreF% AND
						   RF0.RF0_HORINI <= %exp:nHorFim% AND
						   RF0.RF0_HORFIM >= %exp:nHorIni% AND
						   RF0.RF0_CODABO = %exp:cCodAbo% AND
				    	   RF0.%notDel%
				EndSql

        // Atualiza RF0
				If (cAliasRF0Qry)->nRegs == 0
					Begin Transaction
						RecLock("RF0", .T.)
						RF0->RF0_FILIAL	:= cFilRF0
						RF0->RF0_MAT	:= cMat
						RF0->RF0_DTPREI	:= sToD(dDtPreI)
						RF0->RF0_HORINI	:= Val(nHorIni)
						RF0->RF0_DTPREF	:= sToD(dDtPreF)
						RF0->RF0_HORFIM	:= Val(nHorFim)
						RF0->RF0_CODABO	:= cCodAbo
						RF0->RF0_HORTAB	:= "N"
						RF0->RF0_ABONA 	:= "N"
						RF0->RF0_USUAR 	:= UsrRetName(RetCodUsr())
						RF0->RF0_FLAG  	:= "I"
		
						MsUnLock()
					End Transaction	
					
					oModRH3:SetValue("RH3_STATUS", cStatus)
					oModRH3:SetValue("RH3_DTATEN", dDataBase)
					oReturn := 0
					lRF0OK	:= .T.
									
				EndIf
				(cAliasQry)->( DbCloseArea() )
				(cAliasRF0Qry)->( DbCloseArea() )

				

		ElseIf (oModRH3:GetValue("RH3_TIPO") == "A") 
				// **************************** Treinamento
				//Busca Dados da Reserva
				cAliasQry := "MATTrm"
				BeginSql alias cAliasQry
					SELECT *
					FROM %table:RH4% RH4
					WHERE 	RH4.RH4_CODIGO = %exp:cCodSolic% AND
				    	  RH4.%notDel%     
				EndSql                                           

				Dbselectarea(cAliasQry)
					While !(cAliasQry)->(eof())
						Do Case
						Case alltrim((cAliasQry)->RH4_CAMPO) == "RA3_FILIAL"
							cTrmFilial				  		:= SubStr( (cAliasQry)->RH4_VALNOV, 1, nTamFilial)
						Case alltrim((cAliasQry)->RH4_CAMPO) == "RA3_MAT"
							cTrmMat					  		:= (cAliasQry)->RH4_VALNOV
						Case alltrim((cAliasQry)->RH4_CAMPO) == "RA3_CALEND"
							cTrmCalend			    		:= (cAliasQry)->RH4_VALNOV
						Case alltrim((cAliasQry)->RH4_CAMPO) == "RA3_CURSO"
							cTrmCurso			  			 	:= (cAliasQry)->RH4_VALNOV
						Case alltrim((cAliasQry)->RH4_CAMPO) == "RA3_TURMA"
							cTrmTurma			    		 	:= (cAliasQry)->RH4_VALNOV
						EndCase

						(cAliasQry)->(dbskip())               
					Enddo
				(cAliasQry)->( DbCloseArea() )
				
				//Verifica disponibilidade de vagas
				cAliasQry := "RA2Trm"
				BeginSql alias cAliasQry
					SELECT *
					FROM %table:RA2% RA2
					WHERE 	RA2.RA2_CALEND = %exp:cTrmCalend% AND
						  	RA2.RA2_CURSO  = %exp:cTrmCurso%  AND
						  	RA2.RA2_TURMA  = %exp:cTrmTurma%  AND						  
				    	  RA2.%notDel%     
				EndSql

				If !(cAliasQry)->(eof())
					If !((cAliasQry)->RA2_VAGAS > (cAliasQry)->RA2_RESERV)
						(cAliasQry)->( DbCloseArea() )
	                    
						MsgAlert(STR0026 , STR0007) //"Nao existem mais vagas disponiveis para esse treinamento!"
						oReturn := Nil
						Return .F.
					EndIf
				Else
					(cAliasQry)->( DbCloseArea() )
	
					MsgAlert(STR0027 , STR0007) //"Treinamento da solicitacao nao localizado!"
					oReturn := Nil
					Return .F.
				Endif	
				(cAliasQry)->( DbCloseArea() )

        // Atualiza treinamento RA3
				dbSelectArea("RA3")
				RecLock("RA3", .T.)
				RA3->RA3_FILIAL	:= xFilial("RA3", cTrmFilial)
				RA3->RA3_MAT		:= cTrmMat
				RA3->RA3_CALEND	:= cTrmCalend
				RA3->RA3_CURSO	:= cTrmCurso
				RA3->RA3_TURMA	:= cTrmTurma
				RA3->RA3_DATA		:= dDataBase
				RA3->RA3_RESERV := "S"
				MsUnlock()

        // Atualiza reservas calendario RA2
				dbSelectArea("RA2")
				DbSetOrder(1)
				IF RA2->( MsSeek( ( xFilial("RA2", cTrmFilial) + rtrim(cTrmCalend) + rtrim(cTrmCurso) + rtrim(cTrmTurma) ) ) )
					RecLock("RA2", .F.)
					RA2->RA2_RESERV := (RA2->RA2_RESERV + 1)
					MsUnlock()
				Endif
	
				//Atualiza status solicitacao
				oModRH3:SetValue("RH3_STATUS", cStatus)
				oModRH3:SetValue("RH3_DTATEN", dDataBase)
				oReturn := 0

		//PROGRAMACAO DE FÉRIAS - GESTAO PUBLICA
		ElseIf (oModRH3:GetValue("RH3_TIPO") == "P")	

			//DECLARA AS VARIAVEIS DESSE ITEM
			cFil	    := ""
			cMat	    := ""
			cPD			:= ""
			dDtBIni    := STOD("")
			dDtBFim	:= STOD("")
			nDiasPer1	:= 0
			dPerIni1	:= STOD("")
			dPerFim1	:= STOD("")
			cFilSub1	:= ""
			cMatSub1	:= ""
			dAbono		:= 0
			dOport		:= 0
			nDiasPer2	:= 0
			dPerIni2	:= STOD("")
			dPerFim2	:= STOD("")
			cFilSub2	:= ""
			cMatSub2	:= ""
            cTipSolicPortal := "P"
					
			//TEM QUE DECLARAR ESSAS VARIAVEIS, POIS ELAS ESTAO NA CHAMADA PRINCIPAL DA ROTINA GPEA051
			Private aSRF040 	 := {}
			Private aRIA040 	 := {}
			Private lSuspensao := .F.
            Private lCancela    := .F. 
            Private lRetifica   := .F. 
            Private LCANCSRF    := .F. 
            Private LTCFA040     := .T.

			Private cGsPubl      := GetMv( "MV_GSPUBL",,"1")
			Private nGSPopc      := 0
			Private bFiltraBrw   := {|| Nil}		//Variavel para Filtro
			Private lHabAba      := .F.				//Variavel para habilitar a aba de Programação de férias
            Private lVerRI6      := .T.  //Variavel para validar publicação			

            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
            //³O parametro MV_GSPUBL = "2" identifica que eh GSP-Caixa. Se existir o ³
            //³parametro MV_VDFLOGO eh porque eh GSP-MP (novo modelo de GSP).        ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
            If cGsPubl == "2" .And. GetMv("MV_VDFLOGO",,"0") <> "0"
                cGsPubl := "3"
            EndIf
			
			//Busca Dados da solicitacao de ferias
			cAliasQry := "PerFer"
			BeginSql alias cAliasQry
				SELECT * FROM %table:RH4% RH4 WHERE RH4.RH4_CODIGO = %exp:cCodSolic% AND RH4.%notDel%     
			EndSql                                           

			Dbselectarea(cAliasQry)
				While !(cAliasQry)->(eof())
					Do Case
					
					//CABEÇALHO - SRF
					Case alltrim((cAliasQry)->RH4_CAMPO) == "RA_FILIAL"
						cFil	    := SubStr((cAliasQry)->RH4_VALNOV,1,TamSx3('RA_FILIAL')[1])
					Case alltrim((cAliasQry)->RH4_CAMPO) == "RA_MAT"
						cMat	    := SubStr((cAliasQry)->RH4_VALNOV,1,TamSx3('RA_MAT')[1])
					Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_PD"
						cPD			:= SubStr((cAliasQry)->RH4_VALNOV,1,TamSx3('RV_COD')[1])
					Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_DTBINI"
						dDtBIni    	:= CtoD((cAliasQry)->RH4_VALNOV)
					Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_DTBFIM"
						dDtBFim		:= CtoD((cAliasQry)->RH4_VALNOV)
					
					//LINHA 1 DA RIA
					Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_DPER1"
						nDiasPer1	:= Val((cAliasQry)->RH4_VALNOV)
					Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_DTINI1"
						dPerIni1	:= CtoD((cAliasQry)->RH4_VALNOV)
					Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_DTFIM1"
						dPerFim1		:= CtoD((cAliasQry)->RH4_VALNOV)
					Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_FSUB1"
						cFilSub1		:= SubStr((cAliasQry)->RH4_VALNOV,1,TamSx3('RIA_FILIAL')[1])
					Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_MSUB1"
						cMatSub1		:= SubStr((cAliasQry)->RH4_VALNOV,1,TamSx3('RIA_MAT')[1])
					Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_DABONO"
						dAbono		:= VAL((cAliasQry)->RH4_VALNOV)
					Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_DOPORT"
						dOport		:= VAL((cAliasQry)->RH4_VALNOV)
						
					//LINHA 2 DA RIA
					Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_DPER2"
						nDiasPer2	:= Val((cAliasQry)->RH4_VALNOV)
					Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_DTINI2"
						dPerIni2	:= CtoD((cAliasQry)->RH4_VALNOV)
					Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_DTFIM2"
						dPerFim2		:= CtoD((cAliasQry)->RH4_VALNOV)
					Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_FSUB2"
						cFilSub2		:= SubStr((cAliasQry)->RH4_VALNOV,1,TamSx3('RIA_FILIAL')[1])
					Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_MSUB2"
						cMatSub2		:= SubStr((cAliasQry)->RH4_VALNOV,1,TamSx3('RIA_MAT')[1])
					
					EndCase
					(cAliasQry)->(dbskip())               
				Enddo
			(cAliasQry)->( DbCloseArea() )
			
			dbSelectArea("SRA")
			dbSetOrder(1)
			dbSeek(cFil+cMat)
			Aadd(aSRF040,{cFil,cMat,cPd,dDtBIni,dDtBFim,SRA->RA_PROCES,cCodSolic}) 
			Aadd(aRIA040,{nDiasPer1,dPerIni1,dPerFim1,cFilSub1,cMatSub1,dAbono,dOport})
			If !empty(dPerIni2)
				Aadd(aRIA040,{nDiasPer2,dPerIni2,dPerFim2,cFilSub2,cMatSub2,0     ,0     })
			EndIf

			SETFUNNAME("GPEA051")
			
			oReturn := FWExecView(,'GPEA051', MODEL_OPERATION_UPDATE, , { || .T. } )  //CHAMA A TELA DE PROGRAMAÇÃO
			
			SETFUNNAME("TCFA040")
			dbSelectArea("SRA")  //REPOSICIONA O FUNCIONARIO
			
			If (oReturn == 0)  //0 - CONFIRMOU A ROTINA   |  1 - FECHOU A ROTINA
				oModRH3:SetValue("RH3_STATUS", cStatus)
				oModRH3:SetValue("RH3_DTATEN", dDataBase)
			Else
				oReturn := Nil
			EndIf

        //SALDO DE FÉRIAS E LICENÇA PRÊMIO - GESTAO PUBLICA
        ElseIf (oModRH3:GetValue("RH3_TIPO") == "O")    

            //DECLARA AS VARIAVEIS DESSE ITEM
            cFil             := ""
            cMat             := ""
            cPD              := ""
            cNumDoc          := ""
            nSeq             := 0
            nRegID           := 0
            dDtINPA          := STOD("")
            dDtIni           := STOD("")
            dDtFim           := STOD("")
            cTipSolicPortal := "O"
                                    
            //TEM QUE DECLARAR ESSAS VARIAVEIS, POIS ELAS ESTAO NA CHAMADA PRINCIPAL DA ROTINA GPEA051
            Private aSRF040     := {}
            Private aRIA040     := {}
            Private LTCFA040    := .T.
            Private lVerRI6      := .T.  //Variavel para validar publicação
            Private lSuspensao  := .F. //VARIAVEL QUE CONTROLA A EXECUÇÃO DE UMA SUSPENSÃO    DE PROGRAMAÇÃO
            Private lCancela    := .F. //VARIAVEL QUE CONTROLA A EXECUÇÃO DE UM  CANCELAMENTO DE PROGRAMAÇÃO
            Private lRetifica   := .F. //VARIAVEL QUE CONTROLA A EXECUÇÃO DE UM  RETIFICAÇÃO  DE PROGRAMAÇÃO
            Private lEmProgr    := .F. //VARIAVEL QUE CONTROLA AS PROGRAMAÇÕES, NAO PERMITINDO O USUÁRIO FAZER MAIS DE UMA SEM CONFIRMAR
            Private lEmInc      := .F. //VARIAVEL QUE CONTROLA AS INCLUSÕES, NAO PERMITINDO O USUÁRIO FAZER MAIS DE UMA SEM CONFIRMAR
            Private lHabAba     := .F. //Variavel para habilitar a aba de Programação de férias
            Private lCancSRF    := .F. 
            Private lErrRet     := .F.
            Private cNumAto     := ""
            Private cEnt        := chr(13) + chr(10)
            Private cTxtReman   := substr(alltrim(STR0072),2,len(alltrim(STR0072))-1) //"(Remanescente)"

            Private cGsPubl     := GetMv( "MV_GSPUBL",,"1")
            Private nGSPopc     := 0
            Private bFiltraBrw  := {|| Nil}      //Variavel para Filtro

            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
            //³O parametro MV_GSPUBL = "2" identifica que eh GSP-Caixa. Se existir o ³
            //³parametro MV_VDFLOGO eh porque eh GSP-MP (novo modelo de GSP).        ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
            If cGsPubl == "2" .And. GetMv("MV_VDFLOGO",,"0") <> "0"
                 cGsPubl := "3"
            EndIf
            
            //Busca Dados da solicitacao de ferias
            cAliasQry := "SalFer"
            BeginSql alias cAliasQry
                SELECT * FROM %table:RH4% RH4 WHERE RH4.RH4_CODIGO = %exp:cCodSolic% AND RH4.%notDel%     
            EndSql                                           

            Dbselectarea(cAliasQry)
                While !(cAliasQry)->(eof())
                    Do Case
                    
                    //LINHA DA RIA
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "RA_FILIAL"
                        cFil        := SubStr((cAliasQry)->RH4_VALNOV,1,TamSx3('RA_FILIAL')[1])
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "RA_MAT"
                        cMat        := SubStr((cAliasQry)->RH4_VALNOV,1,TamSx3('RA_MAT')[1])
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "RIA_SEQPRG"
                        nSeq        := Val((cAliasQry)->RH4_VALNOV)
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "RIA_PD"
                        cPD         := SubStr((cAliasQry)->RH4_VALNOV,1,TamSx3('RV_COD')[1])
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "RIA_DTINPA"
                        dDtINPA     := CtoD(Substr((cAliasQry)->RH4_VALNOV,7,2)+'/'+Substr((cAliasQry)->RH4_VALNOV,5,2)+'/'+Substr((cAliasQry)->RH4_VALNOV,1,4))
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "RIA_DATINI"
                        dDtIni      := CtoD(Substr((cAliasQry)->RH4_VALNOV,7,2)+'/'+Substr((cAliasQry)->RH4_VALNOV,5,2)+'/'+Substr((cAliasQry)->RH4_VALNOV,1,4))
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "RIA_DATFIM"
                        dDtFim      := CtoD(Substr((cAliasQry)->RH4_VALNOV,7,2)+'/'+Substr((cAliasQry)->RH4_VALNOV,5,2)+'/'+Substr((cAliasQry)->RH4_VALNOV,1,4))
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "RI6_NUMDOC"
                        cNumDoc     := SubStr((cAliasQry)->RH4_VALNOV,1,TamSx3('RI6_NUMDOC')[1])
                    
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_REGID"
                        nRegID      := Val((cAliasQry)->RH4_VALNOV)
                    EndCase
                    (cAliasQry)->(dbskip())
                Enddo
            (cAliasQry)->( DbCloseArea() )

            
            dbSelectArea("SRA")
            dbSetOrder(1)
            dbSeek(cFil+cMat)
            Aadd(aSRF040,{cFil,cMat,cPd,dDtINPA,,SRA->RA_PROCES,cCodSolic}) 
            Aadd(aRIA040,{0,dDtIni,dDtFim,,,0,0,nRegID,cNumDoc})

            SETFUNNAME("GPEA051")
            Altera := .T.            

            //CHAMA A TELA DE PROGRAMAÇÃO
            oReturn := FWExecView(STR0066,'GPEA051', MODEL_OPERATION_UPDATE, , { || .T. } ) //Cancelamento de programacao 
            
            SETFUNNAME("TCFA040")
            dbSelectArea("SRA")  //REPOSICIONA O FUNCIONARIO
            
            If (oReturn == 0)  //0 - CONFIRMOU A ROTINA   |  1 - FECHOU A ROTINA
                oModRH3:SetValue("RH3_STATUS", cStatus)
                oModRH3:SetValue("RH3_DTATEN", dDataBase)
            Else
                oReturn := Nil
            EndIf

		ElseIf (oModRH3:GetValue("RH3_TIPO") == "B")	
				// **************************** Ferias
				cTipSolicPortal	:= "B"

				//Busca Dados da solicitacao de ferias
				cAliasQry := "SolFer"
				BeginSql alias cAliasQry
					SELECT *
					FROM %table:RH4% RH4
					WHERE 	RH4.RH4_CODIGO = %exp:cCodSolic% AND
				    	  RH4.%notDel%     
				EndSql                                           

				Dbselectarea(cAliasQry)
					While !(cAliasQry)->(eof())
						Do Case
						Case alltrim((cAliasQry)->RH4_CAMPO) == "R8_FILIAL"
							cFerFilial				    := SubStr( (cAliasQry)->RH4_VALNOV, 1, nTamFilial)
						Case alltrim((cAliasQry)->RH4_CAMPO) == "R8_MAT"
							cFerMat					    := (cAliasQry)->RH4_VALNOV
						Case alltrim((cAliasQry)->RH4_CAMPO) == "R8_DATAINI"
							dFerDtIni				      := CtoD((cAliasQry)->RH4_VALNOV)
						Case alltrim((cAliasQry)->RH4_CAMPO) == "R8_DATAFIM"
							dFerDtFim			  		  := CtoD((cAliasQry)->RH4_VALNOV)
						Case alltrim((cAliasQry)->RH4_CAMPO) == "R8_DURACAO"
							nFerDuracao		    	  := val((cAliasQry)->RH4_VALNOV)
						Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_ABONO"
							lFerAbono			    	  := If (alltrim((cAliasQry)->RH4_VALNOV) == ".T.",.T.,.F.)
						Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_1P13SL"
							lFer13Sal			    	  := If (alltrim((cAliasQry)->RH4_VALNOV) == ".T.",.T.,.F.)
						EndCase
						(cAliasQry)->(dbskip())               
					Enddo
				(cAliasQry)->( DbCloseArea() )

				If (cPaisLoc $ "BRA|CHI|PAR|URU") 
						IF Select("SRA") > 0
							SRA->(dbCloseArea())
		        Endif
						dbSelectArea("SRA")
						If !SRA->( MsSeek( cFerFilial + alltrim(cFerMat) ) )
								MsgAlert(STR0034 , STR0007) //"Cadastro do funcionario da solicitacao nao localizado!"
								oReturn := Nil
								Return .F.
						EndIf

						dbSelectArea("SRF")
						DbSetOrder(1)
						If !SRF->( MsSeek( cFerFilial + alltrim(cFerMat) ) )
								MsgAlert(STR0028 , STR0007) //"Nao existe periodo de ferias no cadastro de Programacao de Ferias!"
								oReturn := Nil
								Return .F.
						EndIf
	
						If (lFerAbono .or. lFer13Sal)
								If !MsgYesNo(STR0029+CRLF+STR0030, STR0031) //"O funcionario solicitou abono de ferias e/ou adiantamento de 13 salario," + "a tela de programacao de ferias sera aberta para o complemento dos dados!" - "Deseja continuar?"
										oReturn := Nil
										Return .F.
								EndIf
	
								//Atualiza solicitacao para o Brasil pelo GPEA050				
								IF 	(!Empty(SRF->RF_DATAINI) .and. !Empty(SRF->RF_DATINI2) .and. !Empty(SRF->RF_DATINI3)) 
										MsgAlert(STR0032, STR0007) //"Todas as programacoes disponiveis ja estao ocupadas, verifique!"
										oReturn := Nil
										Return .F.
								EndIf
	
								aParamPortal	:= { { |x| TCF040Prep(dFerDtIni,nFerDuracao, @M->RF_DATAINI,@M->RF_DFEPRO1,@M->RF_DATINI2,@M->RF_DFEPRO2,@M->RF_DATINI3,@M->RF_DFEPRO3) } , {|x|.T.} , {|| .F.} , {|| .F.} }
								gp050Atu("SRA",SRF->(Recno()),3)								
								If (oReturn == 0)
									oModRH3:SetValue("RH3_STATUS", cStatus)
									oModRH3:SetValue("RH3_DTATEN", dDataBase)
								EndIf
						Else
								//Atualiza direto SRF(Programacao de ferias)
								IF Empty(SRF->RF_DATAINI)
										RecLock("SRF", .F.)
										SRF->RF_DATAINI	:= dFerDtIni
										SRF->RF_DFEPRO1	:= nFerDuracao
										MsUnlock()
								ElseIf Empty(SRF->RF_DATINI2)
										RecLock("SRF", .F.)
										SRF->RF_DATINI2	:= dFerDtIni
										SRF->RF_DFEPRO2	:= nFerDuracao
										MsUnlock()
								ElseIf Empty(SRF->RF_DATINI3)
										RecLock("SRF", .F.)
										SRF->RF_DATINI3	:= dFerDtIni
										SRF->RF_DFEPRO3	:= nFerDuracao
										MsUnlock()
								Else
									MsgAlert(STR0032 , STR0007) //"Todas as programacoes disponiveis ja estao ocupadas, verifique!"
									oReturn := Nil
									Return .F.
								EndIf
	
								oModRH3:SetValue("RH3_STATUS", cStatus)
								oModRH3:SetValue("RH3_DTATEN", dDataBase)
								oReturn := 0
						EndIf
						
						SRA->(dbCloseArea())						
						SRF->(dbCloseArea())						
				EndIF
				
				If (cPaisLoc $ "ARG") 
						GPEM033()	

						IF Select("RHI") > 0
							RHI->(dbCloseArea())
		        Endif
					
						dbSelectArea("RHI")
						dbSetOrder(RetOrder("RHI", "RHI_FILIAL+RHI_MAT+DTOS(RHI_DTINI)"))
						IF RHI->(dbSeek( cFerFilial + rtrim(cFerMat) + DTOS(dFerDtIni) ))
							oModRH3:SetValue("RH3_STATUS", cStatus)
							oModRH3:SetValue("RH3_DTATEN", dDataBase)
							oReturn := 0
						EndIF
						RHI->(dbCloseArea())
				EndIF

				If (cPaisLoc $ "MEX|COS|BOL") 
						IF Select("SRA") > 0
							SRA->(dbCloseArea())
		        Endif
						dbSelectArea("SRA")
						If !SRA->( MsSeek( cFerFilial + alltrim(cFerMat) ) )
								MsgAlert(STR0034 , STR0007) //"Cadastro do funcionario da solicitacao nao localizado!"
								oReturn := Nil
								Return .F.
						EndIf

						dbSelectArea("SR8")
						DbSetOrder(1)
						If SR8->( MsSeek( cFerFilial + alltrim(cFerMat) ) )
							//Processo de alteracao de afastamento
							gp240Atu( "SRA" , 1 , 4 )
						Else
							//Processo Inclusao de afastamento
							gp240Aux("SRA" , 1 , 4 )
						EndIf

						dbSelectArea("SR8")
						DbSetOrder(1)
						If SR8->( MsSeek( cFerFilial + alltrim(cFerMat) + DTOS(dFerDtIni)  ) )
							oModRH3:SetValue("RH3_STATUS", cStatus)
							oModRH3:SetValue("RH3_DTATEN", dDataBase)
							oReturn := 0							
						EndIf
				EndIF

				If (cPaisLoc $ "ANG|POR|EQU") 
						IF Select("SRA") > 0
							SRA->(dbCloseArea())
		        Endif
						dbSelectArea("SRA")
						If !SRA->( MsSeek( cFerFilial + alltrim(cFerMat) ) )
								MsgAlert(STR0034 , STR0007) //"Cadastro do funcionario da solicitacao nao localizado!"
								oReturn := Nil
								Return .F.
						EndIf

						If Type("P_FERPAC") == "U"
								Private P_FERPAC := "S"
						EndIf		
						GPFerias("SRA",SRA->(Recno()),4)

						dbSelectArea("SR8")
						DbSetOrder(1)
						If SR8->( MsSeek( cFerFilial + alltrim(cFerMat) + DTOS(dFerDtIni)  ) )
							oModRH3:SetValue("RH3_STATUS", cStatus)
							oModRH3:SetValue("RH3_DTATEN", dDataBase)
							oReturn := 0							
						EndIf
				EndIF
        ElseIf (oModRH3:GetValue("RH3_TIPO") == "H")	 .And. (GetRpoRelease() >= "R7")
				// **************************** Candidato Externo
				
			DbSelectArea("RH4")
		   	RH4->(DbSetOrder(nOrd1RH4))		
			RH4->(dbSeek(xFilial("RH4")+oModRH3:GetValue("RH3_CODIGO")))
		   	
		   	//Analisa se existe email cadastrado no Curriculo e se existe messagem de aprovacao cadastrada na vaga
		   	While RH4->(!Eof()) .AND. RH4->RH4_FILIAL+RH4->RH4_CODIGO == xFilial("RH4")+oModRH3:GetValue("RH3_CODIGO")
				If (Alltrim(RH4->RH4_CAMPO) == "QG_CURRIC")
					DbSelectArea("SQG")
		   			SQG->(DbSetOrder(nOrd1SQG))		
					SQG->(dbSeek(xFilial("SQG")+RH4->RH4_VALNOV))
					cEndEmail	:= Alltrim(SQG->QG_EMAIL)
				ElseIf (Alltrim(RH4->RH4_CAMPO) == "TMP_VAGA")	
					DbSelectArea("SQS")
		   			SQS->(DbSetOrder(nOrd1SQS))		
					SQS->(dbSeek(xFilial("SQS")+RH4->RH4_VALNOV))	
					cCodMsgApr	:= AllTrim(SQS->QS_MSGAPV)			
				EndIf
				RH4->(dbSkip())
			EndDo
						
			Private	nTamaCols	:= 0
					   	
			aArea := GetArea()

			Rs150List(3,2,SQS->QS_VAGA)

			RestArea(aArea)
			 
			
			If oReturn == 0
				oModRH3:SetValue("RH3_STATUS", cStatus)
				oModRH3:SetValue("RH3_DTATEN", dDataBase)
				
				//Questiona se deseja enviar email de reprovacao 
				If !Empty(cCodMsgApr) .AND. !Empty(cEndEmail)
					If MsgYesNo(STR0045)   //"Deseja enviar email informando a aprovação?" 
						//STR0036 - "Retorno sobre Processo Seletivo"  					
						cMsgEmail	:= ApdMsMm( Fdesc("RDG",cCodMsgApr,"RDG_CODMEM") )
						RH_Email(Lower(Alltrim(cEndEmail)),'',STR0036,cMsgEmail,'','')
					EndIf
				EndIf			
			Else
				oReturn := Nil
			EndIf     	
		ElseIf (oModRH3:GetValue("RH3_TIPO") == "9")	 .And. (GetRpoRelease() >= "R7")
				// **************************** Candidato Interno
			Private	nTamaCols	:= 0
			
			DbSelectArea("SQG")
		   	SQG->(DbSetOrder(nOrd3SQG))		
			SQG->(dbSeek(xFilial("SQG")+SRA->RA_CIC))
			
			If AllTrim(SRA->RA_CIC) == AllTrim(SQG->QG_CIC)
				DbSelectArea("RH4")
			   	RH4->(DbSetOrder(nOrd1RH4))		
				RH4->(dbSeek(xFilial("RH4")+oModRH3:GetValue("RH3_CODIGO")))
				
				//Analisa se existe email cadastrado no Curriculo e se existe messagem de aprovacao cadastrada na vaga
		   		While RH4->(!Eof()) .AND. RH4->RH4_FILIAL+RH4->RH4_CODIGO == xFilial("RH4")+oModRH3:GetValue("RH3_CODIGO")
			   	   	If (Alltrim(RH4->RH4_CAMPO) == "TMP_VAGA")	
						DbSelectArea("SQS")
			   			SQS->(DbSetOrder(nOrd1SQS))		
						SQS->(dbSeek(xFilial("SQS")+RH4->RH4_VALNOV))
					EndIf
					RH4->(dbSkip())
				EndDo
				aArea := GetArea()
	
				Rs150List(3,2,SQS->QS_VAGA)
	
				RestArea(aArea)
				If oReturn == 0
					oModRH3:SetValue("RH3_STATUS", cStatus)
					oModRH3:SetValue("RH3_DTATEN", dDataBase)
				Else
					oReturn := Nil
				EndIf
			Else
				Alert(STR0047)//"Esse funcionário ainda não possui o currículo cadastrado, utilize a função 'Seleção Interna' em Ações Relacionadas ou 'Miscelânea -> Seleção Interna' para gerar os dados do funcionário no cadastro de currículos."
				oReturn := Nil
			EndIf
			
       ElseIf (oModRH3:GetValue("RH3_TIPO") == "N") .And. (GetRpoRelease() >= "R7")
            // **************************** Alteracao de Jornada - Gestao publica
            
            //Buscar jornada solicitada
            DbSelectArea("RH4")
            RH4->(DbSetOrder(nOrd1RH4))     
            RH4->(dbSeek(xFilial("RH4")+oModRH3:GetValue("RH3_CODIGO")))
                
            While RH4->(!Eof()) .AND. RH4->RH4_FILIAL+RH4->RH4_CODIGO == xFilial("RH4")+oModRH3:GetValue("RH3_CODIGO")

                 Do Case
                    Case alltrim(RH4->RH4_CAMPO) == "PF_FILIAL"
                         cJornFilial            := RH4->RH4_VALNOV
                    Case alltrim(RH4->RH4_CAMPO) == "PF_MAT"
                         cJornMat               := RH4->RH4_VALNOV
                    Case alltrim(RH4->RH4_CAMPO) == "PF_JORNAPA"
                         cJornada               := RH4->RH4_VALNOV
                 EndCase
                 
                 RH4->(dbSkip())
            EndDo
            aArea := GetArea()
                       
            //Atualizacao da jornada
            Pn161Verif(cJornFilial,cJornMat,dtos(dDataBase),cJornada) // filial,matricula,data alt, op jornada (30,35 ou 40hs)
            
            If oReturn == 0
               oModRH3:SetValue("RH3_STATUS", cStatus)
               oModRH3:SetValue("RH3_DTATEN", dDataBase)
            Else
               oReturn := Nil
            EndIf

		ElseIf (oModRH3:GetValue("RH3_TIPO") == "Q") .And. (GetRpoRelease() >= "R7")
            // **************************** Diarias - Gestao publica
            oModRH3:SetValue("RH3_STATUS", cStatus)
            oModRH3:SetValue("RH3_DTATEN", dDataBase)
            oReturn := 0

        ElseIf (oModRH3:GetValue("RH3_TIPO") == "R") .And. (GetRpoRelease() >= "R7")
            // **************************** Licenca e Afastamento - Gestao publica
            cAliasQry := "LicGsp"
            BeginSql alias cAliasQry
                SELECT * FROM %table:RH4% RH4 WHERE RH4.RH4_CODIGO = %exp:cCodSolic% AND RH4.%notDel%     
            EndSql                                           

            Dbselectarea(cAliasQry)
                While !(cAliasQry)->(eof())
                    Do Case
                    
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "RA_FILIAL"
                        cFil        := SubStr((cAliasQry)->RH4_VALNOV,1,TamSx3('RA_FILIAL')[1])
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "RA_MAT"
                        cMat        := SubStr((cAliasQry)->RH4_VALNOV,1,TamSx3('RA_MAT')[1])
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "RCM_TIPO"
                        cTpALT      := SubStr((cAliasQry)->RH4_VALNOV,1,TamSx3('RCM_TIPO')[1])
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_DTINI"
                        dFerDtIni  := CtoD((cAliasQry)->RH4_VALNOV)
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_DTFIM"
                        dFerDtFim   := CtoD((cAliasQry)->RH4_VALNOV)
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_DIAREQ"
                        nFerDuracao := val((cAliasQry)->RH4_VALNOV)
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_FSUBST"
                        cFSubst     := SubStr((cAliasQry)->RH4_VALNOV,1,TamSx3('RA_FILIAL')[1])
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_MSUBST"
                        cMSubst     := SubStr((cAliasQry)->RH4_VALNOV,1,TamSx3('RA_MAT')[1])
                    
                    EndCase
                    (cAliasQry)->(dbskip())               
                Enddo
            (cAliasQry)->( DbCloseArea() )
            
            //Busca SRA
            dbSelectArea("SRA")
            SRA->(dbsetorder(1))
            If !SRA->( MsSeek( cFil + cMat ) )
                MsgAlert(STR0034 , STR0007) //"Cadastro do funcionario da solicitacao nao localizado!"
                oReturn := Nil
                Return .F.
            EndIf

            //Busca detalhes da licenca (RCM)
            dbSelectArea("RCM")
            RCM->(dbsetorder(1))
            If !RCM->( MsSeek( xFilial("RCM") +cTpALT ) )
                  MsgAlert(STR0069 , STR0007) //"Registro da licenca nao localizado!"
                  oReturn := Nil
                  Return .F.
            EndIf

            //Procura a ultima sequencia
            cAliasQry := "QSEQSR8"
            BeginSql alias cAliasQry
                SELECT MAX(R8_SEQ) R8_SEQ
                FROM %table:SR8% SR8
                WHERE SR8.R8_FILIAL = %exp:cFil% AND
                       SR8.R8_MAT    = %exp:cMat% AND
                       SR8.%notDel%
            EndSql
            If !(cAliasQry)->(eof())        
                cSeq := soma1((cAliasQry)->R8_SEQ)
            Else
                cSeq := "001"
            EndIf
            (cAliasQry)->( DbCloseArea() )
              
            //Busca Período em aberto para o servidor
            fGetPerAtual(@aPerAtual, , SRA->RA_PROCES, "FOL" )
            //varinfo("Periodo atual-> ",aPerAtual)
            If len(aPerAtual) == 0
                  MsgAlert(STR0070 , STR0007) //"Periodo em aberto nao localizado!"
                  oReturn := Nil
                  Return .F.
            EndIf
             
			aCamposSR8 := {}
			aadd(aCamposSR8,{"R8_FILIAL"	,SRA->RA_FILIAL})
			aadd(aCamposSR8,{"R8_MAT"		,SRA->RA_MAT})
			aadd(aCamposSR8,{"R8_TIPO"		,RCM->RCM_TIPOAF})
			aadd(aCamposSR8,{"R8_TIPOAFA"	,RCM->RCM_TIPO})
			aadd(aCamposSR8,{"R8_PD"		,RCM->RCM_PD})
			aadd(aCamposSR8,{"R8_AFARAIS"	,RCM->RCM_CODRAI})
			aadd(aCamposSR8,{"R8_DIASEMP"	,RCM->RCM_DIASEM})
			aadd(aCamposSR8,{"R8_DATAINI"	,dFerDtIni})
			aadd(aCamposSR8,{"R8_DATAFIM"	,dFerDtFim})
			aadd(aCamposSR8,{"R8_DURACAO"	,nFerDuracao})
			aadd(aCamposSR8,{"R8_PROCES"	,SRA->RA_PROCES})
			aadd(aCamposSR8,{"R8_PER"		,aPerAtual[1][1]})
			aadd(aCamposSR8,{"R8_NUMPAGO"	,aPerAtual[1][2]})
			aadd(aCamposSR8,{"R8_FILSUB"	,cFSubst})
			aadd(aCamposSR8,{"R8_MATSUB"	,cMSubst})
			aadd(aCamposSR8,{"R8_OBSAFAS"   ,STR0074+" "+dtoc(dDataBase)+" - "+STR0075+" "+cCodSolic})  //"PORTAL "###"Solicitação "

            oReturn := Nil
            SETFUNNAME("GPEA241")
			gp241Atu("SR8",0,3,aCamposSR8)
            SETFUNNAME("TCFA040")
            
            If (oReturn == 0)  //0 - CONFIRMOU A ROTINA   
                MsgInfo(STR0071 , STR0007) //"Licença registrada com sucesso!"
                oModRH3:SetValue("RH3_STATUS", cStatus)
                oModRH3:SetValue("RH3_DTATEN", dDataBase)
			Else
	            oReturn := Nil
            EndIf

        ElseIf (oModRH3:GetValue("RH3_TIPO") == "S") .And. (GetRpoRelease() >= "R7")
            // **************************** Certidao - Gestao publica
            oModRH3:SetValue("RH3_STATUS", cStatus)
            oModRH3:SetValue("RH3_DTATEN", dDataBase)
            oReturn := 0

        ElseIf (oModRH3:GetValue("RH3_TIPO") == "T") .And. (GetRpoRelease() >= "R7")
            // **************************** Dias de Folga - Gestao publica

            //DECLARA AS VARIAVEIS DESSE ITEM
            cFil        := ""
            cMat        := ""
            cPD         := ""
            dDtBIni     := STOD("")
            dDtBFim     := STOD("")
            nDiasPer1   := 0
            dPerIni1    := STOD("")
            dPerFim1    := STOD("")
            cFilSub1    := ""
            cMatSub1    := ""
            dAbono      := 0
            dOport      := 0
            nDiasPer2   := 0
            dPerIni2    := STOD("")
            dPerFim2    := STOD("")
            cFilSub2    := ""
            cMatSub2    := ""
            cNumDoc     := ""
            nRegID      := 0
                    
            //TEM QUE DECLARAR ESSAS VARIAVEIS, POIS ELAS ESTAO NA CHAMADA PRINCIPAL DA ROTINA GPEA051
            Private aSRF040      := {}
            Private aRIA040      := {}

            Private LTCFA040    := .T.
            Private lVerRI6     := .T.  //Variavel para validar publicação
            Private lSuspensao  := .F. //VARIAVEL QUE CONTROLA A EXECUÇÃO DE UMA SUSPENSÃO    DE PROGRAMAÇÃO
            Private lCancela    := .F. //VARIAVEL QUE CONTROLA A EXECUÇÃO DE UM  CANCELAMENTO DE PROGRAMAÇÃO
            Private lRetifica   := .F. //VARIAVEL QUE CONTROLA A EXECUÇÃO DE UM  RETIFICAÇÃO  DE PROGRAMAÇÃO
            Private lEmProgr    := .F. //VARIAVEL QUE CONTROLA AS PROGRAMAÇÕES, NAO PERMITINDO O USUÁRIO FAZER MAIS DE UMA SEM CONFIRMAR
            Private lEmInc      := .F. //VARIAVEL QUE CONTROLA AS INCLUSÕES, NAO PERMITINDO O USUÁRIO FAZER MAIS DE UMA SEM CONFIRMAR
            Private lHabAba     := .F. //Variavel para habilitar a aba de Programação de férias
            Private lCancSRF    := .F. 
            Private lErrRet     := .F.
            Private cNumAto     := ""
            Private cEnt        := chr(13) + chr(10)
            Private cTxtReman   := substr(alltrim(STR0072),2,len(alltrim(STR0072))-1) //"(Remanescente)"
            Private lHabAba     := .F.             //Variavel para habilitar a aba de Programação
            Private cCode       := ""              //Sub-tipo da solicitação

            Private cGsPubl     := GetMv( "MV_GSPUBL",,"1")
            Private nGSPopc     := 0
            Private bFiltraBrw  := {|| Nil}      //Variavel para Filtro

            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
            //³O parametro MV_GSPUBL = "2" identifica que eh GSP-Caixa. Se existir o ³
            //³parametro MV_VDFLOGO eh porque eh GSP-MP (novo modelo de GSP).        ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
            If cGsPubl == "2" .And. GetMv("MV_VDFLOGO",,"0") <> "0"
                cGsPubl := "3"
            EndIf
            
            //Busca Dados da solicitacao de saldo de dias de folga
            cAliasQry := "PerFer"
            BeginSql alias cAliasQry
                SELECT * FROM %table:RH4% RH4 WHERE RH4.RH4_CODIGO = %exp:cCodSolic% AND RH4.%notDel%     
            EndSql                                           

            Dbselectarea(cAliasQry)
                While !(cAliasQry)->(eof())
                    Do Case
                    
                    //CABEÇALHO - SRF
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "RA_FILIAL"
                        cFil        := SubStr((cAliasQry)->RH4_VALNOV,1,TamSx3('RA_FILIAL')[1])
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "RA_MAT"
                        cMat        := SubStr((cAliasQry)->RH4_VALNOV,1,TamSx3('RA_MAT')[1])
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_PD"
                        cPD         := SubStr((cAliasQry)->RH4_VALNOV,1,TamSx3('RV_COD')[1])
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_DTBINI"
                        dDtBIni     := CtoD((cAliasQry)->RH4_VALNOV)
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_DTBFIM"
                        dDtBFim     := CtoD((cAliasQry)->RH4_VALNOV)
                    
                    //LINHA 1 DA RIA
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_COD"
                        cCode       := alltrim((cAliasQry)->RH4_VALNOV)
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_DPER1"
                        nDiasPer1   := Val((cAliasQry)->RH4_VALNOV)
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_DTINI1"
                        dPerIni1    := CtoD((cAliasQry)->RH4_VALNOV)
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_DTFIM1"
                        dPerFim1    := CtoD((cAliasQry)->RH4_VALNOV)
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_FSUB1"
                        cFilSub1    := SubStr((cAliasQry)->RH4_VALNOV,1,TamSx3('RIA_FILIAL')[1])
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_MSUB1"
                        cMatSub1    := SubStr((cAliasQry)->RH4_VALNOV,1,TamSx3('RIA_MAT')[1])
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_DABONO"
                        dAbono      := VAL((cAliasQry)->RH4_VALNOV)
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_DOPORT"
                        dOport      := VAL((cAliasQry)->RH4_VALNOV)
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "RI6_NUMDOC"
                        cNumDoc     := SubStr((cAliasQry)->RH4_VALNOV,1,TamSx3('RI6_NUMDOC')[1])
                    Case alltrim((cAliasQry)->RH4_CAMPO) == "TMP_REGID"
                        nRegID      := Val((cAliasQry)->RH4_VALNOV)
                    
                    EndCase
                    (cAliasQry)->(dbskip())               
                Enddo
            (cAliasQry)->( DbCloseArea() )
            

            dbSelectArea("SRA")
            dbSetOrder(1)
            dbSeek(cFil+cMat)

            If cCode == "1" .or. cCode == "2"
               //prepara o solicitacao para ter o mesmo comportamento
               //que a programação de férias dentro do GPEA051 
               cTipSolicPortal := "P"
               Altera := .F.            

               Aadd(aSRF040,{cFil,cMat,cPd,dDtBIni,dDtBFim,SRA->RA_PROCES,cCodSolic}) 
               Aadd(aRIA040,{nDiasPer1,dPerIni1,dPerFim1,cFilSub1,cMatSub1,dAbono,dOport})
            EndIf
            If cCode == "3" .or. cCode == "4"
               //prepara o solicitacao para ter o mesmo comportamento
               //que o cancelamento de programação dentro do GPEA051 
               cTipSolicPortal := "O"
               Altera := .T.            

               Aadd(aSRF040,{cFil,cMat,cPd,dDtBIni,dDtBFim,SRA->RA_PROCES,cCodSolic}) 
               Aadd(aRIA040,{nDiasPer1,dPerIni1,dPerFim1,cFilSub1,cMatSub1,dAbono,dOport,nRegID,cNumDoc})

               //Aadd(aSRF040,{cFil,cMat,cPd,dDtINPA,,SRA->RA_PROCES,cCodSolic}) 
               //Aadd(aRIA040,{0,dDtIni,dDtFim,,,0,0,nRegID,cNumDoc})
            EndIf


            SETFUNNAME("GPEA051")
            oReturn := FWExecView(,'GPEA051', MODEL_OPERATION_UPDATE, , { || .T. } )  //CHAMA A TELA DE PROGRAMAÇÃO
            
            SETFUNNAME("TCFA040")
            dbSelectArea("SRA")  //REPOSICIONA O FUNCIONARIO
            
            If (oReturn == 0)  //0 - CONFIRMOU A ROTINA   |  1 - FECHOU A ROTINA
                oModRH3:SetValue("RH3_STATUS", cStatus)
                oModRH3:SetValue("RH3_DTATEN", dDataBase)
            Else
                oReturn := Nil
            EndIf
		ElseIf (oModRH3:GetValue("RH3_TIPO") == "Z") //Marcação de Ponto via Portal
		
			DbSelectArea("SRA")
			DbSetOrder(1)
			SRA->(DbSeek(RH3->RH3_FILIAL + RH3->RH3_MAT))

			aPeriods	:= GetPerAponta( 1 , SRA->RA_FILIAL , SRA->RA_MAT, .F.)
			dPerIni 	:= aPeriods[1,1]
			dPerFim     := aPeriods[1,2]

	        cAliasQry := GetNextAlias()
    
            BeginSql alias cAliasQry
                SELECT * FROM %table:RH4% RH4 WHERE RH4.RH4_CODIGO = %exp:RH3->RH3_CODIGO% AND RH4.%notDel%     
            EndSql                                           

            While !(cAliasQry)->(Eof())
                Do Case
	                Case Alltrim((cAliasQry)->RH4_CAMPO) == "P8_FILIAL"
	                    cFil        := SubStr((cAliasQry)->RH4_VALNOV,1,TamSx3('P8_FILIAL')[1])
	                Case Alltrim((cAliasQry)->RH4_CAMPO) == "P8_MAT"
	                    cMat        := SubStr((cAliasQry)->RH4_VALNOV,1,TamSx3('P8_MAT')[1])
	                Case Alltrim((cAliasQry)->RH4_CAMPO) == "P8_DATA"
	                    dData := CtoD((cAliasQry)->RH4_VALNOV)
	                Case Alltrim((cAliasQry)->RH4_CAMPO) == "P8_HORA"
	                    nHora := Val(StrTran((cAliasQry)->RH4_VALNOV,":","."))
	                Case Alltrim((cAliasQry)->RH4_CAMPO) == "P8_MOTIVRG"
	                    cMotivo := (cAliasQry)->RH4_VALNOV
                EndCase
                (cAliasQry)->(dbskip())               
            Enddo
            
            (cAliasQry)->( DbCloseArea() )
            
			aMarcacoes := Array( 01 , Array( ELEMENTOS_AMARC ) )
			aTabCalend := {}
			
			aMarcacoes[ 01 , AMARC_DATA    	] := dData
			aMarcacoes[ 01 , AMARC_HORA    	] := nHora
			aMarcacoes[ 01 , AMARC_MOTIVRG	] := cMotivo
			aMarcacoes[ 01 , AMARC_ORDEM   	] := Space( GetSx3Cache( "P8_ORDEM  " , "X3_TAMANHO" ) )				//03 - Ordem da Marcacao
			aMarcacoes[ 01 , AMARC_FLAG    	] := "P"								//04 - Flag (Origem) da Marcacao
			aMarcacoes[ 01 , AMARC_RECNO   	] := 0									//05 - Recno
			aMarcacoes[ 01 , AMARC_TURNO   	] := Space( GetSx3Cache( "P8_TURNO  " , "X3_TAMANHO" ) )				//06 - Turno da Marcacao (Sera Carregado na PutOrdMarc())
			aMarcacoes[ 01 , AMARC_FUNCAO  	] := Space( GetSx3Cache( "P8_FUNCAO  " , "X3_TAMANHO" ) )				//07 - Funcao do Relogio
			aMarcacoes[ 01 , AMARC_GIRO    	] := Space( GetSx3Cache( "P8_GIRO  " , "X3_TAMANHO" ) )					//08 - Giro do Relogio
			aMarcacoes[ 01 , AMARC_CC      	] := SRA->RA_CC							//09 - Centro de Custo da Marcacao
			aMarcacoes[ 01 , AMARC_APONTA  	] := "N"								//10 - Flag de Marcacao Apontada
			aMarcacoes[ 01 , AMARC_RELOGIO	] := Space( GetSx3Cache( "P8_RELOGIO  " , "X3_TAMANHO" ) )					//11 - Relogio da Marcacao
			aMarcacoes[ 01 , AMARC_TIPOMARC	] := Space( GetSx3Cache( "P8_TPMARCA" , "X3_TAMANHO" ) )				//12 - Flag de Tipo de Marcacao
			aMarcacoes[ 01 , AMARC_L_ORIGEM	] := .F.								//13 - Define Se a Marcacao Pode ou Nao ser (Re)Ordenada
			aMarcacoes[ 01 , AMARC_PERAPONTA] := Space( GetSx3Cache( "P8_PAPONTA" , "X3_TAMANHO" ) )				//15 - String de Data com o Periodo de Apontamento
			aMarcacoes[ 01 , AMARC_DATAAPO	] := CtoD('//')					  		//25 - Data de Apontamento
			aMarcacoes[ 01 , AMARC_NUMREP	] := ""							   		//26 - Numero do REP
			aMarcacoes[ 01 , AMARC_TPMCREP	] := Space(01)					   		//27 - Tipo de Marcacao no REP
			aMarcacoes[ 01 , AMARC_TIPOREG	] := "I"								//28 - Tipo de Registro
			aMarcacoes[ 01 , AMARC_EMPORG	] := ""							   		//31 - Empresa Origem da marcacao
			aMarcacoes[ 01 , AMARC_FILORG	] := ""		       				   		//32 - Filial Origem da marcacao
			aMarcacoes[ 01 , AMARC_MATORG	] := ""									//33 - Matricula Origem da marcacao
			aMarcacoes[ 01 , AMARC_DHORG	] := ""									//34 - Data/Hora Origem da marcacao
			aMarcacoes[ 01 , AMARC_IDORG	] := ""							   		//35 - Identificacao da Origem da marcacao
			
			If dData < dPerIni .or. dData > dPerFim
                MsgAlert(STR0076 , STR0007) //"Marcação esta fora do período aberto, não poderá ser incluída!"
                oReturn := Nil
                Return .F.			
			EndIf

			//Cria calendario para a data
			CriaCalend(		dPerIni	 	,;	//01 -> Data Inicial do Calendario
						   	dPerFim		,;	//02 -> Data Final do Calendario
					   		NIL			,;	//03 -> Turno de Trabalho
					   		NIL			,;	//04 -> Sequencia de Turno
					   		NIL			,;	//05 -> Tabela de Horario Padrao
					   		@aTabCalend	,;	//06 -> Calendario de Marcacoes
					   		cFil     	,;	//07 -> Filial do Funcionario
					   		cMat   		,;	//08 -> Matricula do Funcionario
					   		NIL   		,;	//09 -> Centro de Custo do Funcionario
							NIL			,;	//10 -> Array com as Trocas de Turno
							NIL			,;	//11 -> Array com Todas as Excecoes do Periodo
							NIL			,;	//12 -> Se executa Query para a Montagem da Tabela Padrao
							.F.			,;	//13 -> Se executa a funcao se sincronismo do calendario
							NIL			 ;	//14 -> Se Forca a Criacao de Novo Calendario
					  	  );

			//Ordena as marcacoes
			PutOrdMarc( @aMarcacoes , aTabCalend)

			//Grava a marcação
			PutMarcacoes( aMarcacoes , cFil , cMat , "SP8" , .T. )
			
            oModRH3:LoadValue("RH3_STATUS", cStatus)
            oModRH3:LoadValue("RH3_DTATEN", dDataBase)
            oReturn := 0    			
			
			DbSelectArea("RS3")
			DbSetOrder(1)
			If DbSeek(RH3->(RH3_FILIAL + RH3_CODIGO))
				RecLock("RS3",.F.)
				RS3->RS3_STATUS := "1"
				MsUnlock()
			EndIf
		EndIf
	EndIf
	
	If (oModRH3:GetValue("RH3_TIPO") != "H") .And. (cStatus $ "2|3")
        WFSolicPortal(3, RH3_CODIGO, Nil, RH3_FILIAL, cStatus)      
	EndIf

	If oModel:VldData()		
	   oModel:CommitData()
	Else
		MsgAlert(oModel:GetErrorMessage()[6], STR0007) //"Atencao!"
	EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Valida()

@author Rogerio Ribeiro
@since 02/10/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Valida()
	Local lValid:= .T.
	
	If RH3->RH3_STATUS == "2" .OR. RH3->RH3_STATUS == "3"
		MsgAlert(STR0008, STR0007)		//"A solicitacao ja foi atendida!"###"Atencao!"
		lValid:= .F.
	EndIf
	
   If cVerGSP == "3" // Gestao Publica - MP
      If RH3->RH3_STATUS == "1"
          MsgAlert(STR0033, STR0007) //"A solicitacao ainda esta em processo de aprovação!"
          lValid:= .F.
      EndIf
   Else 
    	If RH3->RH3_STATUS == "1" .OR. RH3->RH3_STATUS == "5"
    		MsgAlert(STR0033, STR0007) //"A solicitacao ainda esta em processo de aprovação!"
    		lValid:= .F.
    	EndIf
   EndIf 	
Return lValid

Static Function UpdateFields(oModel)
	Local nLine
	//Local oModel:= FWLoadModel("GPEA010_MVC")
	Local oModSRA:= oModel:GetModel("TCFA040_SRA")
	Local oModRH4:= oModel:GetModel("TCFA040_RH4")
	
	//Posicione("SRA", 1, cFil+cMat, "")

	//oModel:SetOperation(MODEL_OPERATION_UPDATE)
	//oModel:Activate()
	      
	For nLine:= 1 To oModRH4:GetQtdLine()
		oModSRA:SetValue(oModRH4:GetValue("RH4_CAMPO", nLine), AllTrim(oModRH4:GetValue("RH4_VALNOV", nLine)))
	Next
	
/*	If oModel:VldData()
		oModel:CommitData()
	Else
		MsgAlert(oModel:GetErrorMessage()[6], "Atencao!")		//"Atencao!"
	EndIf
*/
Return

Static Function ViewWebDef(nOperation, cPk, cFormMVC)
	Local oView := ViewDef()
Return( oView:GetXML2Web(nOperation, cPk, cFormMVC) )

Function RH4InitDesc()
	Local cDesc := ""               
	Local aDescCampos := {{"TMP_TIPO"  , STR0048},;	//"Tipo Desligamento"
						  {"TMP_RAZAO" , STR0049},;	//"Motivo Desligamento"
						  {"TMP_NOVAC" , STR0050},;	//"Gera Nova Contratação?"
						  {"TMP_POSTO" , STR0051},;	//"Posto"
						  {"TMP_TIPO"  , STR0052},;	//"Tipo Posto"
						  {"TMP_FILIAL", STR0053},;	//"Filial"
						  {"TMP_MAT"   , STR0054},;	//"Matricula"
						  {"TMP_VAGA"  , STR0055},;	//"Vaga"
						  {"TMP_DESC"  , STR0056}}	//"Descrição"
	
	cDesc := Posicione("SX3", 2, RH4->RH4_CAMPO, "X3Descric()")
	If Empty(cDesc)
		If (nPos := aScan(aDescCampos, {|x| Alltrim(x[1]) == AllTrim(RH4->RH4_CAMPO)})) > 0
			cDesc := aDescCampos[nPos][2]
		EndIf
	EndIf

	If Empty(cDesc)
		cDesc := AllTrim(RH4->RH4_CAMPO)
	EndIf
	
Return cDesc

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ AxInclui ³ Autor ³ Jorge Queiroz			³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Programa generico para inclusao                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AxInclui040(cAlias,nReg,nOpc,aAcho,cFunc,aCpos,cTudoOk,lF3,cTransact,aButtons,;
						aParam,aAuto,lVirtual,lMaximized,cTela,lPanelFin,oFather,aDim,uArea, lFlat )

	Local aArea    := GetArea(cAlias)
	Local aCRA     := { oemtoansi(STR0001),oemtoansi(STR0002),oemtoansi(STR0003) }//"Confirma" ### "Redigita" ### "Abandona"
	Local aSvRot   := Nil
	Local aPosEnch := {}
	Local cMemo    := ""
	Local nX       := 0
	Local nOpcA    := 0
	Local nLenSX8  := GetSX8Len()
	Local bCampo   := {|nCPO| Field(nCPO) }
	Local bOk      := Nil
	Local bOk2     := {|| .T.}
	Local oDlg
	Local nTop
	Local nLeft
	Local nBottom
	Local nRight
	Local cAliasMemo
	Local bEndDlg := {|lOk| lOk:=oDlg:End(), nOpcA:=1, lOk}
	Local oEnc01
	
	Private aTELA[0][0]
	Private aGETS[0]
	
	DEFAULT cTudoOk := ".T."
	DEFAULT bOk     := &("{|| "+cTudoOk+"}")
	DEFAULT lF3     := .F.
	DEFAULT lVirtual:= .F.
	DEFAULT lPanelFin := .F.
	DEFAULT lFlat		:= .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processamento de codeblock de validacao de confirmacao            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(aParam)
		bOk2 := aParam[2]
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta a entrada de dados do arquivo							 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpc == Nil
		nOpc := 3
		If Type("aRotina") == "A"
			aSvRot := aClone(aRotina)
		EndIf
		Private aRotina := { { " "," ",0,1 } ,{ " "," ",0,2 },{ " "," ",0,3 } }
	EndIf
	//RegToMemory(cAlias, .T., lVirtual )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa variaveis para campos Memos Virtuais (GILSON)			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Type("aMemos")=="A"
		For nX :=1 To Len(aMemos)
			cMemo := aMemos[nX][2]
			If ExistIni(cMemo)
				&cMemo := InitPad(SX3->X3_RELACAO)
			Else
				&cMemo := ""                    
			EndIf
		Next nX
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Funcoes executadas antes da chamada da Enchoice      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cFunc != NIL
		&cFunc.()
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processamento de codeblock de antes da interface                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(aParam)
		Eval(aParam[1],nOpc)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia para processamento dos Gets		 			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aAuto == Nil
		If !lPanelFin .AND. !lFlat
			If SetMDIChild()
				oMainWnd:ReadClientCoors()
				nTop := 40
				nLeft := 30 
				nBottom := oMainWnd:nBottom-80
				nRight := oMainWnd:nRight-70		
			Else
				nTop := 135
				nLeft := 0
				nBottom := TranslateBottom(.T.,28)
				nRight := 632
			EndIf
			If FindFunction("ISPDA") .and. IsPDA()
				nTop := 0
				nLeft := 0
				nBottom := PDABOTTOM
				nRight  := PDARIGHT
			EndIf
	
			// Build com correção no tratamento dos controles pendentes na dialog ao executar o método End()
			If GetBuild() >= "7.00.060302P" 
				bEndDlg := {|lOk| If(lOk:=oDlg:End(),nOpcA:=1,nOpcA:=3), lOk}
			EndIf
		
			DEFINE MSDIALOG oDlg TITLE cCadastro FROM nTop,nLeft TO nBottom,nRight PIXEL OF oMainWnd
			If lMaximized <> NIL
				oDlg:lMaximized := lMaximized
			EndIf
	
	
			If FindFunction("ISPDA") .and. IsPDA()
				aPosEnch := {,,,}
				oEnc01:= MsMGet():New( cAlias, nReg, nOpc, aCRA,"CRA",oemtoansi(STR0005),aAcho, aPosEnch , aCpos, , , ,cTudoOk,,lF3,lVirtual,.t.,,,,,,,,cTela) //"Quanto … inclus„o?"
				oEnc01:oBox:align := CONTROL_ALIGN_ALLCLIENT
			Else
				aPosEnch := {,,,}
				oEnc01:= MsMGet():New( cAlias, nReg, nOpc, aCRA,"CRA",oemtoansi(STR0005),aAcho, aPosEnch , aCpos, , , ,cTudoOk,,lF3,lVirtual,,,,,,,,,cTela) //"Quanto … inclus„o?"
				oEnc01:oBox:align := CONTROL_ALIGN_ALLCLIENT
			Endif
			
			ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(Obrigatorio(aGets,aTela).And.Eval(bOk).And.Eval(bOk2,nOpc),Eval(bEndDlg),(nOpcA:=3,.f.))},{|| nOpcA := 3,oDlg:End()},,aButtons)
	
		ElseIf lPanelFin .OR. lFlat
		
			DEFINE MSDIALOG ___oDlg OF oFather:oWnd FROM 0, 0 TO 0, 0 PIXEL STYLE nOR( WS_VISIBLE, WS_POPUP )
	
			aPosEnch := {,,,}
			oEnc01:= MsMGet():New( cAlias, nReg, nOpc, aCRA,"CRA",oemtoansi(STR0005),aAcho,aPosEnch,aCpos,,,,cTudoOk,___oDlg,lF3,lVirtual,.F.,,,,,,,,cTela) //"Quanto … inclus„o?"
			oEnc01:oBox:Align := CONTROL_ALIGN_ALLCLIENT
				
			bEndDlg := {|lOk| If(lOk:=___oDlg:End(),nOpcA:=1,nOpcA:=3), lOk}
	
			// posiciona dialogo sobre a celula
			___oDlg:Move(aDim[1],aDim[2],aDim[4]-aDim[2], aDim[3]-aDim[1])
	
			ACTIVATE MSDIALOG ___oDlg  ON INIT FaMyBar(___oDlg,{|| If(Obrigatorio(aGets,aTela).And.Eval(bOk).And.Eval(bOk2,nOpc),Eval(bEndDlg),(nOpcA:=3,.f.))},{|| nOpcA := 3,___oDlg:End()},aButtons)
	
			(cAlias)->(MsGoto( nReg ) )
	
		EndIf
	
		If lF3  // Esta na conpad, desabilita o trigger por execblock
			SetEntryPoint(.f.)
		EndIf
	Else
		If EnchAuto(cAlias,aAuto,{|| Obrigatorio(aGets,aTela).And.Eval(bOk).And.Eval(bOk2,nOpc)},nOpc,aCpos)
			nOpcA := 1
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravacao da enchoice                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpcA == 1
		Begin Transaction
			RecLock(cAlias,.T.)
			For nX := 1 TO FCount()
				If "_FILIAL"$FieldName(nX)
					FieldPut(nX,xFilial(cAlias))
				Else
					FieldPut(nX,M->&(EVAL(bCampo,nX)))
				EndIf
			Next nX
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava os campos Memos Virtuais         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Type("aMemos") == "A"
				For nX := 1 to Len(aMemos)
					cVar := aMemos[nX][2]
					//Incluído parametro com o nome da tabela de memos => para módulo APT
					cAliasMemo := If(len(aMemos[nX]) == 3,aMemos[nX][3],Nil)
					MSMM(,TamSx3(aMemos[nX][2])[1],,&cVar,1,,,cAlias,aMemos[nX][1],cAliasMemo)
				Next nX
			EndIf
			While ( GetSX8Len() > nLenSX8 )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Confirma a numeracao com a verificacao do numero gravado ativado  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				ConfirmSx8()
			EndDo
			If cTransact != Nil
				If !("("$cTransact)
					cTransact+="()"
				EndIf
				&cTransact
			EndIf		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Processamento de codeblock dentro da transacao                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(aParam)
				Eval(aParam[3],nOpc)
			EndIf		
		End Transaction
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processamento de codeblock fora da transacao                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(aParam)
			Eval(aParam[4],nOpc)
		EndIf
	Else
		While ( GetSX8Len() > nLenSX8 )
			RollBackSX8()
		EndDo
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura a integridade dos dados                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aSvRot != Nil
		aRotina := aClone(aSvRot)
	EndIf
	RestArea(aArea)
	lRefresh := .T.
	
	If lPanelFin
		FinVisual(cAlias,uArea,(cAlias)->(Recno()))
	Endif	
Return(nOpcA)

Static Function GetRBTFields(lCodigo)
	Local aRbtHeader 	:= {}
	Local aReturn		:= {}
	Local aNoFields		:= {"RBT_FILIAL","RBT_STATUS","RBT_RESPON"}
	
	If !lCodigo
		AAdd(aNoFields, "RBT_CODMOV")
	EndIf
      
	aRbtHeader 			:= GdMontaHeader(	NIL				,;	//01 -> Por Referencia contera o numero de campos em Uso
											NIL				,;	//02 -> Por Referencia contera os Campos do Cabecalho da GetDados que sao Virtuais
											NIL				,;	//03 -> Por Referencia contera os Campos do Cabecalho da GetDados que sao Visuais
											"RBT"			,;	//04 -> Opcional, Alias do Arquivo Para Montagem do aHeader
											aNoFields		,;	//05 -> Opcional, Campos que nao Deverao constar no aHeader
											.F.				,;	//06 -> Opcional, Carregar Todos os Campos
											.F.			 	,;	//07 -> Nao Carrega os Campos Virtuais
											.F.				,;	//08 -> Carregar Coluna Fantasma e/ou BitMap ( Logico ou Array )
											NIL				,;	//09 -> Inverte a Condicao de aNotFields carregando apenas os campos ai definidos
											.T.				,;	//10 -> Verifica se Deve Checar se o campo eh usado
											.T.				,;	//11 -> Verifica se Deve Checar o nivel do usuario
											.F.				 ;	//12 -> Utiliza Numeracao na GhostCol
						  	 			)
		
	Aeval(aRbtHeader, {|X| AADD(aReturn,x[2])})

Return aReturn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TCFA040   º															  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ AjustaSx5 											    			  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSx5()
	Local aArea := GetArea()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ajusta SX5 para tabela de tipos JQ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SX5Tipos()
	RestArea( aArea )
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TCFA040   ºAutor  ³Marcelo Faria       º Data ³  28/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ AjustaSx5  - Ajusta SX5 para tipos de solicitacoes			  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SX5Tipos()
	Local aArea 	:= GetArea()
	Local aSX5Area 	:= SX5->(GetArea()) 
	Local cFilSX5
	
		DbSelectArea("SX5")
		DbSetOrder(1)
	    
		cFilSX5	:= xFilial("SX5")  
		
		If !SX5->(dbSeek(cFilSX5+"JQ"+"B"))
		   	RecLock("SX5",.T.)
			SX5->X5_FILIAL 	:= cFilSX5
			SX5->X5_TABELA 	:= "JQ"
			SX5->X5_CHAVE  	:= "B"
			SX5->X5_DESCRI	:= "Ferias" 
			SX5->X5_DESCSPA	:= "Vacaciones" 
			SX5->X5_DESCENG	:= "Vacations" 
			MsUnLock()
		EndIf
	
	RestArea( aSX5Area )
	RestArea( aArea )
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TCFA040   ºAutor  ³Marcelo Faria       º Data ³  13/06/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Prepara dados para integracao									  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
//Function TCF040Prep(dDataIni,nDuracao, RF_DATAINI,RF_DFEPRO1,RF_DATINI2,RF_DFEPRO2,RF_DATINI3,RF_DFEPRO3)
Function TCF040Prep(dDataIni,nDuracao, RF_DATAINI,RF_DFEPRO1,RF_DATINI2,RF_DFEPRO2,RF_DATINI3,RF_DFEPRO3,cPD)
	//Inicializa M->SRF
	IF Empty(SRF->RF_DATAINI)
			RF_DATAINI	:= dDataIni
			RF_DFEPRO1	:= nDuracao
			aCPosPortal	:=	{"RF_FERCOLE","RF_TEMABPE","RF_DABPRO1","RF_ABOPEC","RF_DATABAS","RF_DFERANT","RF_DFERVAT","RF_DFERAAT","RF_PERC13S","RF_PAR13AT","RF_DVENPEN","RF_IVENPEN","RF_FVENPEN","RF_DFALVAT","RF_DFALAAT"}
	ElseIf Empty(SRF->RF_DATINI2)
			RF_DATINI2	:= dDataIni
			RF_DFEPRO2	:= nDuracao
			aCPosPortal	:=	{"RF_FERCOLE","RF_TEMABPE","RF_DABPRO2","RF_ABOPEC","RF_DATABAS","RF_DFERANT","RF_DFERVAT","RF_DFERAAT","RF_PERC13S","RF_PAR13AT","RF_DVENPEN","RF_IVENPEN","RF_FVENPEN","RF_DFALVAT","RF_DFALAAT"}
	ElseIf Empty(SRF->RF_DATINI3)
			RF_DATINI3	:= dDataIni
			RF_DFEPRO3	:= nDuracao
			aCPosPortal	:=	{"RF_FERCOLE","RF_TEMABPE","RF_DABPRO3","RF_ABOPEC","RF_DATABAS","RF_DFERANT","RF_DFERVAT","RF_DFERAAT","RF_PERC13S","RF_PAR13AT","RF_DVENPEN","RF_IVENPEN","RF_FVENPEN","RF_DFALVAT","RF_DFALAAT"}
	EndIf
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GetNmRH3  ºAutor  ³Emerson Campos      º Data ³  27/09/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna o nome do Funcionário no SRA ou para candidato     º±±
±±º          ³ Externo o conteudo salvo na posicao 3 da tabela RH4 que    º±±
±±º          ³ contém o nome salvo no Curriculo                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso      ³ X3_INIBRW                                                  º±±
±±º          ³ GetNmRH3(RH3_CODIGO, RH3->RH3_MAT, RH3_TIPO)               º±±
±±º          ³ X3_RELACAO 												  º±±
±±º          ³ IF(INCLUI, "",GetNmRH3(RH3_CODIGO, RH3->RH3_MAT, RH3_TIPO))º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GetNmRH3(cCodRH3, cCodMat, cTipo)
	Local aArea	:= GetArea()
	Local cNome	
		If Empty(cCodMat) .AND. cTipo == "H" //Candidato externo
			dbSelectArea("RH4")
			RH4->(DbSetOrder(1))		
			RH4->(dbSeek(xFilial("RH4")+cCodRH3+'  3'))
			cNome	:= STR0035+RH4->RH4_VALNOV //"(Cand. Externo) - "
		Else
			cNome	:= FDesc("SRA", cCodMat, "RA_NOME", ,xFilial("SRA",RH3->RH3_FILIAL))
		EndIf
	RestArea(aArea)
Return cNome

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ViewCurricºAutor  ³Emerson Campos      º Data ³  01/10/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna o currículo cadastro no SQG do funcionário ou do   º±±
±±º          ³ Candidato Externo                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso      ³ TCFA040                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ViewCurric(oModel)
	Local oModRH3   	:= oModel:GetModel("TCFA040_RH3")
	Local oModRH4   	:= oModel:GetModel("TCFA040_RH4")
	Local nOrdRH4 := RetOrdem( "RH4" , "RH4_FILIAL+RH4_CODIGO+STR(RH4_ITEM,3,0)" )
	Local nOrdSRA := RetOrdem( "SRA" , "RA_FILIAL+RA_MAT" )
	Local nOrdSQG := ''
	
	Private cCadastro 	:= OemToAnsi(STR0041) //"Curriculos"
		
	If Empty(oModRH3:GetValue("RH3_MAT")) //Candidato Externo
		DbSelectArea("RH4")
		RH4->(DbSetOrder(nOrdRH4))	
		If RH4->(DbSeek(xFilial("RH4")+oModRH3:GetValue("RH3_CODIGO")+'  2'))		
			nOrdSQG := RetOrdem( "SQG" , "QG_FILIAL+QG_CURRIC" )
			DbSelectArea("SQG")
			SQG->(DbSetOrder(nOrdSQG))
			
			If SQG->(DbSeek(xFilial("SQG")+RH4->RH4_VALNOV))		
				RSP010Rot("SQG", SQG->(Recno()), 2)
			Else
				Alert(STR0042)	//Não há currículo cadastrado.
			EndIf
		Else
			Alert(STR0043)	//'Não foi possível localizar o currículo cadastrado'
		EndIf
	Else  //Funcionarios
		DbSelectArea("SRA")
		SRA->(DbSetOrder(nOrdSRA))
		If SRA->(DbSeek(xFilial('SRA')+oModRH3:GetValue("RH3_MAT")))
			nOrdSQG := RetOrdem( "SQG" , "QG_FILIAL+QG_CIC" )
			DbSelectArea("SQG")
			SQG->(DbSetOrder(nOrdSQG))
			
			If SQG->(DbSeek(xFilial("SQG")+SRA->RA_CIC))		
				RSP010Rot("SQG", SQG->(Recno()), 2)
			Else
				Alert(STR0042)	//Não há currículo cadastrado.
			EndIf
		Else
			Alert(STR0043)	//'Não foi possível localizar o currículo cadastrado'
		EndIf
	EndIf
Return .T.


Function AtuRH4(oModRH3, aAltRH4)
	Local aSaveArea	:= GetArea()
	Local nTamRH4	:= 0
	Local nI		:= 0
	Local nItem		:= 1
	Local nCampo	:= 2
	Local nValNov	:= 3
	Local cCodRH3	:= Str(Alltrim(oModRH3:GetValue("RH3_CODIGO")), TamSX3("RH3_CODIGO")[2], 0)
	Local cCodFil	:= Str(AllTrim(oModRH3:GetValue("RH3_FILIAL")), TamSX3("RH3_FILIAL")[2], 0)
	/***************************************************************
	*aAltRH4	:= {                                               *
	*			     {RH4_ITEM   - Item do Campo a ser alterado},; *
	*			     {RH4_CAMPO  - Nome do Campo a ser alterado},; *
	*                {RH4_VALNOV - Valor do campo a ser alterado}  *
	*              }                                               *
	* Ex.: 
	* aAltRH4 := {{'6','TMP_SITUAC','3'}}
	***************************************************/
	If ValType(aAltRH4) == "A"
		nTamRH4	:= Len(aAltRH4)
		
		dbSelectArea("RH4")
		RH4->(DbSetOrder(1))
			
		For nI := 1 To nTamRH4
					
			If RH4->(dbSeek(cCodFil+cCodRH3+STR(AllTrim(aAltRH4[nI,nItem]),TamSX3("RH4_ITEM")[2],0)))
				RecLock("RH4",.F.)
					Replace &("AllTrim(aAltRH4[nI,nCampo])")	WITH AllTrim(aAltRH4[nI,nValNov])
				MsUnlock()
			EndIf
		Next nI
	EndIf     
	
	RestArea(aSaveArea) 
Return Nil


Function fCapturaHistorico()
	Local bOk     := {||lRet := .T.,oDlg:End()} 
	Local bCancel := {||oDlg:End()} 
	Local lRet   := .F.
	
	local cNome
	
	Local oDlg      
	Local oMemo
	Local oGET1
	
	Begin Sequence
	      DEFINE FONT oFont NAME "Arial" SIZE 0,-9 BOLD
	      DEFINE MSDIALOG oDlg TITLE STR0063 FROM 9,0 TO 16,60                  //'Historico de Movimento'
	       
	      //****************************************************************
	      @ 010,005 SAY STR0064 OF oDlg PIXEL                                   //'Observacao:'                        
	      @ 010,040 MSGET oMemo VAR cOBS SIZE 180,10 OF oDlg PIXEL PICTURE "@#"
	      @ 023,040 SAY STR0065 OF oDlg PIXEL FONT oFont                         //'Maximo 250 caracteres!'
	
	   ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,bOk,bCancel)
	End Sequence
Return lRet

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³ValidTipPos³Autor³Equipe RH                  ³Data³01/10/2013³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Validar tipo de posto                                        ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³<Vide Parametros Formais>                                    ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³<Vide Parametros Formais>                                    ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³TCFA040                                                      ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Static Function ValidTipPos( cFilRCL, cCodPos )

Local aArea := GetArea()
Local lRet  := .T.

dbSelectArea("RCL")
dbSetOrder(RetOrder("RCL", "RCL_FILIAL+RCL_POSTO"))
RCL->(dbSeek(cFilRCL + cCodPos))

If RCL->RCL_TPOSTO == "1"
    If !MsgYesNo( OemToAnsi(STR0059) + CRLF + OemToAnsi(STR0060), OemToAnsi(STR0058) ) //"O Posto Origem é Individual, após a aprovação ele se tornará Genérico!"##"Deseja continuar?"##"Atenção"
        lRet := .F.
    EndIf
EndIf

Restarea(aArea)

Return( lRet )

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³ValTab  ³Autor³Renan Borges                 ³Data³15/08/2014³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Validar modos de acesso das tabelas.                         ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³<Vide Parametros Formais>                                    ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³<Vide Parametros Formais>                                    ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³TCFA040                                                      ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Static Function ValTab()

Local aArea := GetArea()
Local lRet  := .T.

	IF !( ValidArqPon() )
		lRet := .F.
	EndIF
	
	IF !( xRetModo("SRA","RH3",.T.) )
		lRet := .F.
	EndIF
	
	IF !( xRetModo("SRA","RH4",.T.) )
		lRet := .F.
	EndIF
	
	IF !( xRetModo("SRA","RGK",.T.) )
		lRet := .F.
	EndIF

Restarea(aArea)

Return( lRet )

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Autor     ³ Equipe RH                                   ³Data³21/11/2014³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…cao ³ Funcoes para inicializador padrao de modelo                ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³ TCFA040                                                    ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Function GetMemoRDY(CODCON)
    Local cObs := ""  

    cObs := ApdMsMM(CODCON)
Return cObs

Function GetNomeSRA(Filial,Mat)
    Local cNome := ""  

    SRA->(dbSetOrder(1))
    If SRA->(dbSeek(Filial+Mat))    
        If !empty(SRA->RA_NOMECMP)
           cNome := SRA->RA_NOMECMP
        Else
           cNome := SRA->RA_NOME
        ENDIf
    EndIF        
Return cNome

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CargaGrid  ºAutor  ³Flavio Correa      º Data ³  09/01/2017 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Carrega RH4												  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGAGPE                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function CargaGrid(oGrid)
Local aRet 			:= {}
Local aRet2			:= {}
Local nX			:= 0
Local nPosVal		:= oGrid:GetIdField("RH4_VALNOV")
Local nPosCampo		:= oGrid:GetIdField("RH4_CAMPO")
Local cCampo		:= ""

aRet2 := FormLoadGrid(oGrid)
For nX:= 1 to Len(aRet2)
	cCampo := Alltrim(aRet2[nX][2][nPosCampo])
	If cCampo == "RB7_TPALT"
		aRet2[nX][2][nPosVal] := Alltrim(aRet2[nX][2][nPosVal]) + " - " + FDESC("SX5","41"+aRet2[nX][2][nPosVal],"X5DESCRI()")
	ElseIf cCampo == "RB7_FUNCAO"
		dbSelectArea("SRJ")
		aRet2[nX][2][nPosVal] := Alltrim(aRet2[nX][2][nPosVal]) + " - " + FDESC("SRJ",aRet2[nX][2][nPosVal],"RJ_DESC")
	ElseIf cCampo == "RB7_CARGO"
		dbSelectArea("SQ3")
		aRet2[nX][2][nPosVal] := Alltrim(aRet2[nX][2][nPosVal]) + " - " +  FDESC("SQ3",aRet2[nX][2][nPosVal],"Q3_DESCSUM")
	Endif
	aAdd(aRet,aClone(aRet2[nX]))
Next

Return aRet