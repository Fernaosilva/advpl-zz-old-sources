#Include 'Protheus.ch'
#Include 'UPDINT01.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} TrtCbInt
   Funcao que trata o array com indice para combo de tipo de integracao.

   @author  Luís Gustavo dias <luis.gustavo@totvs.com.br>
   @version P11
   @since   22/11/2012

   @return xIntegracao Array contendo os nomes das integracoes idexados
   para serem exibidas no combo.
/*/
//-------------------------------------------------------------------
Static Function TrtCbInt(nOpcao, cCodigo)
   Local aIntegracao := {}
   Local xIntegracao := Nil

   Default nOpcao    := 1

   // Adicione aqui as integracoes disponiveis para configuracao
   // O código da integração deve possuir três letras
   aadd(aIntegracao, STR0001) //"TOP=Protheus x TOTVS OBRAS e Projetos"
   aadd(aIntegracao, STR0002) //"MNT=RM x Manutenção de Ativos (SIGAMNT)"

   If nOpcao == 1
      xIntegracao := aIntegracao
   Else
      // Retorna a descrição do código de uma determinada integração
      xIntegracao := SubStr(aIntegracao[aScan(aIntegracao, {|x| SubStr(x, 1, 3) == cCodigo})], 5)
   EndIf
Return xIntegracao

//-------------------------------------------------------------------
/*/{Protheus.doc} UPDINT01
Função para cadastrar os adapters para um determinado projeto.

@author  Mateus Gustavo de Freitas e Silva
@version P11
@since   11/09/2012
/*/
//-------------------------------------------------------------------
User Function UPDINT01()
   Local cMsg     := ""
   Private oMainWnd := Nil

   cMsg := STR0003 + Chr(10) //"Este programa tem como objetivo configurar as Integrações Protheus x RM."
   cMsg += STR0004 //"Esta rotina deve ser processada em modo exclusivo! "
   cMsg += STR0005 //"Faça um backup dos dicionários e base de dados antes do processamento."

   oMainWnd := MSDIALOG():Create()
   oMainWnd:cName := "oMainWnd"
   oMainWnd:cCaption := STR0006 //"Integraçõe Protheus x RM"
   oMainWnd:nLeft := 0
   oMainWnd:nTop := 0
   oMainWnd:nWidth := 460
   oMainWnd:nHeight := 210
   oMainWnd:lShowHint := .F.
   oMainWnd:lCentered := .T.
   oMainWnd:bInit := {|| if( Aviso(STR0007, cMsg, {STR0008, STR0009}, 2) == 2, (UpdMain(), oMainWnd:End()), (MsgAlert(STR0010), oMainWnd:End()))} //"Atenção" "Cancelar" "Prosseguir" "Operação cancelada!"

   oMainWnd:Activate()
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} UpdMain
Função para montar a tela de configuração.

@author  Mateus Gustavo de Freitas e Silva
@version P11
@since   20/11/2012
/*/
//-------------------------------------------------------------------
Static Function UpdMain()
   Local lOpen          := .F.                                      //Indica se a empresa pode ser aberta em modo exclusivo

   // Variáveis para o painel 1 - Bem Vindo
   Local chTitle        := ""                                       //Titulo do cabeçalho
   Local chMsg          := ""                                       //Mensagem do cabeçalho
   Local cTitle         := ""                                       //Título do painel de apresentação
   Local cText          := ""                                       //Texto do painel de apresentação
   Local oComboTpInt                                                //
   Local oSayTpInt                                                  //

   // Variáveis para o painel 2 - Parametros
   Local chTitle2       := ""                                       //
   Local chMsg2         := ""                                       //
   Local oGroupEAI                                                  //
   Local oGetURL                                                    //
   Local cGetURL        := ""                                       //
   Local oGetUser                                                   //
   Local cGetUser       := ""                                       //
   Local oGetPass                                                   //
   Local cGetPass       := ""                                       //
   Local oGetWebService                                             //
   Local cGetWebService := ""                                       //
   Local oGetMeth                                                   //
   Local cGetMeth       := ""                                       //
   Local oComboLog                                                  //
   Local aLog           := {"0=NONE", "1=INFO", "2=DEBUG"}          //
   Local cComboLog      := 1                                        //
   Local oGetPathLog                                                //
   Local cGetPathLog    := ""                                       //
   Local oGetPathXSD                                                //
   Local cGetPathXSD    := ""                                       //
   Local oGroupLog                                                  //
   Local oSayPathXSD                                                //
   Local oSayURL                                                    //
   Local oSayMeth                                                   //
   Local oSayNLog                                                   //
   Local oSayPathLog                                                //
   Local oSayPass                                                   //
   Local oSayUser                                                   //
   Local oSayWebService                                             //

   // Variáveis para o panel 3 - adapteres
   Local chTitle3       := ""                                       //
   Local chMsg3         := ""                                       //
   Local oOK            := LoadBitmap(GetResources(),'br_verde')    //
   Local oNO            := LoadBitmap(GetResources(),'br_vermelho') //

   // Variáveis para o panel 4 - parâmetros
   Local chTitle4       := ""                                       //
   Local chMsg4         := ""                                       //
   Local oSayIntegracao                                             //
   Local oCmbIntegracao                                             //
   Local cIntegracao    := "S"                                      //
   Local oSayPMS                                                    //
   Local oCmbPMS                                                    //
   Local cPMS           := "S"                                      //
   Local oSayCalendario                                             //
   Local oGetCalendario                                             //
   Local cCalendario                                                //
   Local oSayPagPref                                                //
   Local oGetPagPref                                                //
   Local cPrefPag                                                   //
   Local oSayPagNat                                                 //
   Local oGetPagNat                                                 //
   Local cNatPag                                                    //
   Local oSayRecPref                                                //
   Local oGetRecPref                                                //
   Local cPrefRec                                                   //
   Local oSayRecNat                                                 //
   Local oGetRecNat                                                 //
   Local cNatRec                                                    //
   Local oSayUsrCom                                                 //
   Local oGetUsrCom                                                 //
   Local cUsrCom                                                    //
   Local lFWCodFil      := FindFunction("FWCodFil")                 //
   Local nTamFilial     := 0                                        //
   Local aParametros    := {}                                       //

   // Variáveis para o panel 5 - dicionário
   Local chTitle5       := ""                                       //
   Local chMsg5         := ""                                       //
   Local cListDic       := ""                                       //


   // Variáveis para o panel 6 - resumo
   Local chTitle6       := ""                                       //
   Local chMsg6         := ""                                       //
   Local aSX3           := {}                                       //

   // Variáveis compartilhadas
   Private oWizard      := Nil                                      //
   Private oGridAdp                                                 //
   Private cComboTpInt  := ""                                       //
   Private oListDic     := Nil                                      //
   Private aEmpresas    := {}                                       //
   Private aLogUpd      := {}                                       //
   Private oGridMsg     := Nil                                      //

   // Abre a tabela de empresas em modo exclusivo
   lOpen := MyOpenSm0Ex()

   If lOpen
      dbSelectArea("SM0")
      dbSetOrder(1)
      aEmpresas := aClone(LoadEmpr())
      SM0->(dbGotop())

      // Loga na filial padrão
      RpcSetType(3)
      RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)

      nTamFilial := IIf(FindFunction("FWCodFil"), FWGETTAMFILIAL, 2)

      // Cria um objeto Wizard
      chTitle := STR0011 //"Rotina de configuração de Integrações utilizando mensagem única"
      chMsg   := STR0012 //""
      cTitle  := STR0013 //"Configurações - Integração Protheus com mensagem única"
      cText   := STR0014 + Chr(10) //"Este assistente irá auxiliá-lo no processo de configuração das integrações Protheus utilizando mensagem única."
      cText   += STR0015 //"Durante este processo serão configurandos os parâmetros necessários ao funcionamento da integração, serão cadastros os "
      cText   += STR0016 //"adapters utilizados, serão cadastrados os parâmetro utilizados e serão realizadas as alterações no dicionário necessárias "
      cText   += STR0017 //"ao funcionamento da integração."

      oWizard := APWizard():New(chTitle, chMsg, cTitle, cText, {|| .T.}, {|| .T.}, , , , )
      @ 088, 067 SAY oSayTpInt PROMPT STR0018 SIZE 150, 007 OF oWizard:oMPanel[1] COLORS 0, 16777215 PIXEL //"Selecione a integração a ser configurada:"
      @ 088, 067 MSCOMBOBOX oComboTpInt VAR cComboTpInt ITEMS TrtCbInt() SIZE 150, 010 OF oWizard:oMPanel[1] COLORS 0, 16777215 PIXEL

     /* oWizard:NewPanel(chTitle6, chMsg6, {|| .T.}, {||.T.}, {|| .T.}, .T.,;
     {|| }) */
      // Cria a tela de parâmetros do EAI
      chTitle2 := STR0019 //"Parâmetros da Integração"
      chMsg2   := STR0020 + Chr(10) //"Passo 01."
      chMsg2   += STR0021 //"Informe os dados para conexão com o sistema remoto, os parâmetros do log e clique em Avançar >> ."
      oWizard:NewPanel(chTitle2, chMsg2, {||.T.}, {|a, b, c, d, e, f, g, h, i| VldPrmEAI(cGetURL, cGetUser, cGetPass, cGetMeth, cGetWebService,;
         cGetPathXSD, cComboLog, cGetPathLog, cGetMeth)}, {|| .T.}, .T.,;
         {|| MsgRun(STR0022, STR0023, {|| CriaParams(ASX6EAI(), .F.)}),; //"Cadastrando parâmetros do EAI" "Por favor aguarde..."
         MsgRun(STR0024, STR0023, {|| AddAgnt()}),; //"Cadastrando Agent para Integração" "Por favor aguarde..."
         MsgRun(STR0025, STR0023, {|| AddAgend()}),; //"Cadastrando Agendamento para Integração" "Por favor aguarde..."
         MsgRun(STR0026, STR0023, {|| IntAddCad(cComboTpInt)})}) //"Cadastrando registros auxiliares" "Por favor aguarde..."

      cGetURL        := PadR(GetNewPar("MV_EAIURL2", "http://"), 251)
      cGetUser       := PadR(GetNewPar("MV_EAIUSER", ""), 251)
      cGetPass       := PadR(GetNewPar("MV_EAIPASS", ""), 251)
      cGetWebService := GetNewPar("MV_EAIWS", "WSEAISERVICE")
      cGetMeth       := GetNewPar("MV_EAIMETH", "receiveMessage")
      cGetPathXSD    := PadR(GetNewPar("MV_EAIXSD", ""), 251)
      cComboLog      := Str(GetNewPar("MV_INTLOG", 2))
      cGetPathLog    := PadR(GetNewPar("MV_INTPATH", "\logs\EAI\"), 251)

      @ 003, 040 GROUP oGroupEAI TO 104, 265 PROMPT STR0027 OF oWizard:oMPanel[2] COLOR 0, 16777215 PIXEL //"Parâmetros do EAI"
      @ 012, 050 SAY oSayURL PROMPT STR0028 SIZE 025, 007 OF oWizard:oMPanel[2] COLORS 0, 16777215 PIXEL //"Endereço"
      @ 020, 050 MSGET oGetURL VAR cGetURL SIZE 205, 007 OF oWizard:oMPanel[2] COLORS 0, 16777215 PIXEL
      @ 035, 050 SAY oSayUser PROMPT STR0029 SIZE 025, 007 OF oWizard:oMPanel[2] COLORS 0, 16777215 PIXEL //"Usuário"
      @ 042, 050 MSGET oGetUser VAR cGetUser SIZE 100, 007 OF oWizard:oMPanel[2] COLORS 0, 16777215 PIXEL
      @ 035, 155 SAY oSayPass PROMPT STR0030 SIZE 025, 007 OF oWizard:oMPanel[2] COLORS 0, 16777215 PIXEL //"Senha"
      @ 042, 155 MSGET oGetPass VAR cGetPass SIZE 100, 007 OF oWizard:oMPanel[2] COLORS 0, 16777215 PIXEL
      @ 057, 050 SAY oSayWebService PROMPT STR0031 SIZE 033, 007 OF oWizard:oMPanel[2] COLORS 0, 16777215 PIXEL //"WebService"
      @ 065, 050 MSGET oGetWebService VAR cGetWebService SIZE 100, 007 OF oWizard:oMPanel[2] COLORS 0, 12910591 PIXEL READONLY
      @ 057, 155 SAY oSayMeth PROMPT STR0032 SIZE 025, 007 OF oWizard:oMPanel[2] COLORS 0, 16777215 PIXEL //"Método"
      @ 065, 155 MSGET oGetMeth VAR cGetMeth SIZE 100, 007 OF oWizard:oMPanel[2] COLORS 0, 12910591 PIXEL READONLY
      @ 080, 050 SAY oSayPathXSD PROMPT STR0033 SIZE 036, 007 OF oWizard:oMPanel[2] COLORS 0, 16777215 PIXEL //"Caminho XSD"
      @ 087, 050 MSGET oGetPathXSD VAR cGetPathXSD SIZE 205, 007 OF oWizard:oMPanel[2] COLORS 0, 16777215 PIXEL
      @ 106, 040 GROUP oGroupLog TO 139, 265 PROMPT STR0034 OF oWizard:oMPanel[2] COLOR 0, 16777215 PIXEL //"Parâmetros de Log do EAI"
      @ 115, 050 SAY oSayNLog PROMPT STR0035 SIZE 036, 007 OF oWizard:oMPanel[2] COLORS 0, 16777215 PIXEL //"Nivél de Log"
      @ 123, 050 MSCOMBOBOX oComboLog VAR cComboLog ITEMS aLog SIZE 056, 007 OF oWizard:oMPanel[2] COLORS 0, 16777215 PIXEL
      @ 115, 112 SAY oSayPathLog PROMPT STR0036 SIZE 036, 007 OF oWizard:oMPanel[2] COLORS 0, 16777215 PIXEL //"Caminho Log"
      @ 123, 112 MSGET oGetPathLog VAR cGetPathLog SIZE 143, 007 OF oWizard:oMPanel[2] COLORS 0, 16777215 PIXEL

      // cria a tela de adapters
      chTitle3 := STR0058 //"Cadastro de Adapters"
      chMsg3   := STR0059 + Chr(10) //"Passo 02."
      chMsg3   += STR0060 //"Clique em Avançar >> para instalar os seguintes adapters utilizados na integração "
      chMsg3   += TrtCbInt(2, cComboTpInt) + "."

      oWizard:NewPanel(chTitle3, chMsg3, {||.T.}, {||.T.}, {|| .T.}, .T., {|| MdCbInt(cComboTpInt)})
      oGridAdp := TWBrowse():New(005, 007, 290, 130, {|| {LoadBitmap(GetResources(), 'br_verde'), "", "", "", "", "", "", ""}}, {"", STR0061, STR0062, STR0063, STR0064, STR0065, STR0066, STR0067, STR0068}, {20, 60, 70, 25, 30, 20, 25, 30, 30}, oWizard:oMPanel[3], , , , , {|| }, , , , , , , .F., , .T., , .F., , .T., .F.) //"Mensagem" "Descrição" "Rotina" "Método" "Envia" "Recebe" "Operação" "Versão"

      // Cria a tela de configuração de parâmetros
      chTitle4 := STR0037 //"Configuração de parâmetros"
      chMsg4   := STR0038 + Chr(10) //"Passo 03." + Chr(10)
      chMsg4   += STR0039 //"Preencha as informações dos parâmetros utilizados na integração "
      chMsg4   += TrtCbInt(2, cComboTpInt) + "."

      // Parâmetros a serem criados
      //{"X6_FIL",     "X6_VAR",     "X6_TIPO",    "X6_DESCRIC", "X6_DSCSPA",  "X6_DSCENG", ;
      // "X6_DESC1",   "X6_DSCSPA1", "X6_DSCENG1", "X6_DESC2",   "X6_DSCSPA2", "X6_DSCENG2",;
      // "X6_CONTEUD", "X6_CONTSPA", "X6_CONTENG", "X6_PROPRI",  "X6_PYME"}
      Do Case
         Case cComboTpInt == "TOP"
             aAdd(aParametros, {Space(nTamFilial), "MV_PMSITMU", "C", "Indica utilizacao de mensagem unica", "Indica utilizac de mensaje unico", "Defines the use of a single message",;
                "como modo de integracao com o modulo SIGAPMS.", "como modo de integrac con el modulo SIGAPMS.", "as an integration method with SIGAPMS.", "Opcoes: 0 = Nao (padrao) ou 1 = Sim", "Opciones: 0 = No (estandar) o 1 = Si", "Options: 0 = No (default) or 1 = Yes",;
                "1", "1", "1", "", "N"})
             aAdd(aParametros, {Space(nTamFilial), "MV_INTPMS", "C", "Identifica se o Modulo  de  Controle  de  Projetos", "Identifica si el Modulo de Control de Proyectos", "It indicates if the Project Control Module is",;
                " esta integrado aos outros Modulos.", "esta integrado a los  otros Modulos.", "integrated with the other modules.", "", "", "",;
                "S", "S", "S", "", "N"})
             aAdd(aParametros, {Space(nTamFilial), "MV_INTCAL", "C", "Código do calendário que será utilizado no ", "Codigo de calendari que se usara en el", "",;
                "cadastro de projetos vindos do TOTVS Obras e ", "archivo de proyectos de TOTVS Obras y", "", "Projetos via mensagem única.", "Projectos via mensaje unico.", "",;
                "001", "001", "001", "", "N"})
             aAdd(aParametros, {Space(nTamFilial), "MV_SLMPREP", "C", "Define o prefixo dos titulos a pagar gerados", "Define el prefijo de titulos por pagar generados", "It defines the bills payable generated",;
                " na integração com TOTVS obras e Projetos.", "en la integracion con TOTVS Obras y Proyectos", "during integration with TOTVS obras and projects.", "", "", "",;
                "PPA", "PPA", "PPA", "", "N"})
             aAdd(aParametros, {Space(nTamFilial), "MV_SLMNATP", "C", "Define a natureza de um titulo a pagar gerado pelo ", "Define modalidad de titulo por pagar generado por", "It defines bills payable class generated by",;
                "adiantamento de contrato pelo TOTVS Obras e ", "anticipo de contrato por el TOTVS Obras y", "contract advance by TOTVS Obras and", "Projetos", "Proyectos", "Project.",;
                "", "", "", "", "N"})
             aAdd(aParametros, {Space(nTamFilial), "MV_SLMPRER", "C", "Define o prefixo dos titulos a receber gerados", "Define el prefijo de titulos por cobrar generados", "It defines prefix of bills receivable generated",;
                " na integração com TOTVS obras e Projetos.", "en la integracion con TOTVS Obras y Projetos.", "during integration with TOTVS obras and projects.", "", "", "",;
                "PRA", "PRA", "PRA", "", "N"})
             aAdd(aParametros, {Space(nTamFilial), "MV_SLMNATR", "C", "Define a natureza de um titulo a receber gerado", "Define modalidad de titulo por cobrar generado por", "It defines bills receivable clss generated by",;
                "pelo adiantamento de contrato pelo TOTVS Obras e ", "anticipo de contrato por el TOTVS Obras y", "contract advance by TOTVS Obras and", "Projetos", "Proyectos", "Project.",;
                "", "", "", "", "N"})
             aAdd(aParametros, {Space(nTamFilial), "MV_SLMCOMP", "C", "Define nome do usuario comprador para alcada/WS", "Define nombre usuario comprador p/ pertinencia/WS", "It defines the buyer user name for permission/WS",;
                "na integração entre Protheus x TOP", "en la integracion entre Protheus vs.TOP", "during integration between Protheus x TOP.",;
                "", "", "", "", "N"})
         Case cComboTpInt == "MNT"
             aAdd(aParametros, {Space(nTamFilial), "MV_INTPMS", "C", "Identifica se o Modulo  de  Controle  de  Projetos", "Identifica si el Modulo de Control de Proyectos", "It indicates if the Project Control Module is",;
                " esta integrado aos outros Modulos.", "esta integrado a los  otros Modulos.", "integrated with the other modules.", "", "", "",;
                "S", "S", "S", "", "N"})
             aAdd(aParametros, {Space(nTamFilial), "MV_INTCAL", "C", "Código do calendário que será utilizado no ", "Codigo de calendari que se usara en el", "",;
                "cadastro de projetos vindos do TOTVS Obras e ", "archivo de proyectos de TOTVS Obras y", "", "Projetos via mensagem única.", "Projectos via mensaje unico.", "",;
                "001", "001", "001", "", "N"})
      EndCase

      oWizard:NewPanel(chTitle4, chMsg4, {||.T.}, {||.T.}, {|| .T.}, .T., {|| CriaParams(aParametros),;
         MsgRun(STR0040, STR0023, {||AddAdpPrj(cComboTpInt),; //"Criando os parâmetros da integração" "Por favor, aguarde..."
         AddAdpOld(cComboTpInt)})})

      Do Case
         Case cComboTpInt == "TOP"
            cIntegracao := GetNewPar("MV_PMSITMU",  "1")
            cPMS        := GetNewPar("MV_INTPMS",  "S")
            cCalendario := PadR(GetNewPar("MV_INTCAL",  ""), TamSX3("H7_CODIGO")[1])
            cPrefPag    := PadR(GetNewPar("MV_SLMPREP", ""), TamSX3("E2_PREFIXO")[1])
            cNatPag     := PadR(GetNewPar("MV_SLMNATP", ""), TamSX3("ED_CODIGO")[1])
            cPrefRec    := PadR(GetNewPar("MV_SLMPRER", ""), TamSX3("E1_PREFIXO")[1])
            cNatRec     := PadR(GetNewPar("MV_SLMNATR", ""), TamSX3("ED_CODIGO")[1])
            cUsrCom     := PadR(GetNewPar("MV_SLMCOMP", ""), 251)

            @ 000, 000 FOLDER oFolder1 SIZE 301, 131 OF oWizard:oMPanel[4] ITEMS STR0041, STR0042, STR0043, STR0044 COLORS 0, 14215660 PIXEL //"Integração" "PMS" "Financeiro" "Compras"

            @ 012, 048 SAY oSayIntegracao PROMPT STR0045 SIZE 119, 007 OF oFolder1:aDialogs[1] COLORS 0, 16777215 PIXEL //"Habilitar Integração com TOTVS Obras e Projetos"
            @ 020, 048 MSCOMBOBOX oCmbIntegracao VAR cIntegracao ITEMS {STR0046,STR0047} SIZE 072, 010 OF oFolder1:aDialogs[1] COLORS 0, 16777215 PIXEL //"S=Sim" "N=Não"

            @ 012, 048 SAY oSayPMS PROMPT STR0048 SIZE 105, 007 OF oFolder1:aDialogs[2] COLORS 0, 16777215 PIXEL //"PMS integrado com demais módulos"
            @ 020, 048 MSCOMBOBOX oCmbPMS VAR cPMS ITEMS {STR0046,STR0047} SIZE 072, 007 OF oFolder1:aDialogs[2] COLORS 0, 16777215 PIXEL //"S=Sim" "N=Não"
            @ 012, 157 SAY oSayCalendario PROMPT STR0049 SIZE 105, 007 OF oFolder1:aDialogs[2] COLORS 0, 16777215 PIXEL //"Calendário para integração de projeto"
            @ 020, 157 MSGET oGetCalendario VAR cCalendario SIZE 072, 007 OF oFolder1:aDialogs[2] COLORS 0, 16777215 PIXEL

            @ 012, 048 SAY oSayPagPref PROMPT STR0050 SIZE 105, 007 OF oFolder1:aDialogs[3] COLORS 0, 16777215 PIXEL //"Prefíxo do título a pagar"
            @ 020, 048 MSGET oGetPagPref VAR cPrefPag SIZE 072, 007 OF oFolder1:aDialogs[3] COLORS 0, 16777215 PIXEL
            @ 036, 048 SAY oSayPagNat PROMPT STR0051 SIZE 105, 007 OF oFolder1:aDialogs[3] COLORS 0, 16777215 PIXEL //"Natureza do título a pagar"
            @ 043, 048 MSGET oGetPagNat VAR cNatPag SIZE 072, 007 OF oFolder1:aDialogs[3]COLORS 0, 16777215 PIXEL
            @ 012, 157 SAY oSayRecPref PROMPT STR0052 SIZE 105, 007 OF oFolder1:aDialogs[3] COLORS 0, 16777215 PIXEL //"Prefíxo do título a receber"
            @ 020, 157 MSGET oGetRecPref VAR cPrefRec SIZE 072, 007 OF oFolder1:aDialogs[3] COLORS 0, 16777215 PIXEL
            @ 036, 157 SAY oSayRecNat PROMPT STR0053 SIZE 105, 007 OF oFolder1:aDialogs[3] COLORS 0, 16777215 PIXEL //"Natureza do título a receber"
            @ 043, 157 MSGET oGetRecNat VAR cNatRec SIZE 072, 007 OF oFolder1:aDialogs[3] COLORS 0, 16777215 PIXEL

            @ 012, 048 SAY oSayUsrCom PROMPT STR0054 SIZE 105, 007 OF oFolder1:aDialogs[4] COLORS 0, 16777215 PIXEL //"Usuário comprador"
            @ 020, 048 MSGET oGetUsrCom VAR cUsrCom SIZE 072, 007 OF oFolder1:aDialogs[4] COLORS 0, 16777215 PIXEL
         Case cComboTpInt == "MNT"
            cPMS        := GetNewPar("MV_INTPMS",  "S")
            cCalendario := PadR(GetNewPar("MV_INTCAL",  ""), TamSX3("H7_CODIGO")[1])

            @ 000, 000 FOLDER oFolder1 SIZE 301, 131 OF oWizard:oMPanel[4] ITEMS STR0041 COLORS 0, 14215660 PIXEL //"Integração"

            @ 012, 048 SAY oSayPMS PROMPT STR0048 SIZE 105, 007 OF oFolder1:aDialogs[2] COLORS 0, 16777215 PIXEL //"PMS integrado com demais módulos"
            @ 020, 048 MSCOMBOBOX oCmbPMS VAR cPMS ITEMS {STR0046,STR0047} SIZE 072, 007 OF oFolder1:aDialogs[2] COLORS 0, 16777215 PIXEL //"S=Sim" "N=Não"
            @ 012, 157 SAY oSayCalendario PROMPT STR0049 SIZE 105, 007 OF oFolder1:aDialogs[2] COLORS 0, 16777215 PIXEL //"Calendário para integração de projeto"
            @ 020, 157 MSGET oGetCalendario VAR cCalendario SIZE 072, 007 OF oFolder1:aDialogs[2] COLORS 0, 16777215 PIXEL
      EndCase

      // Cria a tela de configuração de dicionário
      chTitle5 := STR0055 //"Atualização de Dicionário"
      chMsg5   := STR0056 + Chr(10) //"Passo 04."
      chMsg5   += STR0057 //"Realizando as alterações de campos necessárias ao funcionamento da integração."

      Do Case
         Case cComboTpInt == "TOP"
            //aAdd(aSX3, {})
         Case cComboTpInt == "MNT"
            //aAdd(aSX3, {})
      EndCase

      oWizard:NewPanel(chTitle5, chMsg5, {||.T.}, {||.T.}, {|| .T.}, .T.)

      oListDic := TListBox():New(005, 007, {|u| If(Pcount() > 0, cListDic := u, cListDic)}, {STR0069, "", ""}, 290, 130, , oWizard:oMPanel[5], {||, .T.}, 0, 16777215, .T., , , , , , {|| .T.}, , , , , ) //"Iniciando atualizações ..."

      AtuSX3(aSX3)

      //oListDic:Insert("", oListDic:Len() + 1)
      oListDic:Insert(STR0070, oListDic:Len() + 1) //"Atualizações aplicadas"

      // Cria tela de finalização
      chTitle6 := STR0071 //"Configuração Finalizada"
      chMsg6   := STR0072 + Chr(10) //"Final."
      chMsg6   += STR0073 + TrtCbInt(2, cComboTpInt) + STR0074 //"Integração " " finalizada com sucesso!."

      oWizard:NewPanel(chTitle6, chMsg6, {|| .T.}, {||.T.}, {|| .T.}, .T., {|| MdCbMsg()})
      oGridMsg := TWBrowse():New(005, 007, 290, 130, {|| {LoadBitmap(GetResources(), 'br_verde'), "", ""}}, {.T., ""}, {20, 200}, oWizard:oMPanel[6], , , , , {|| }, , , , , , , .F., , .T., , .F., , .T., .F.)

      oWizard:Activate(.T., , , )

      VarInfo("aLogUpd: ", aLogUpd)

      RpcClearEnv()
   Else
      MsgAlert(STR0075) //"Não foi possível obter dados da empresa!"
   EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} VldPrmEAI
Função para validar os parâmetros do EAI definidos pelo usuário.

@author  Mateus Gustavo de Freitas e Silva
@version P11
@since   20/11/2012

@return  lResult Valor booleano informando se a parametrização está correta.
/*/
//-------------------------------------------------------------------
Static Function VldPrmEAI(cGetURL, cGetUser, cGetPass, cGetMeth, cGetWebService, cGetPathXSD, cComboLog, cGetPathLog, cGetMeth)
   Local lResult := .T.
   Local nI      := 0

   //Valida se a URL foi preenchida
   If !Empty(cGetURL)
      CursorWait()

      For nI := 1 To Len(aEmpresas)
         If cEmpAnt != aEmpresas[nI][1]
            RpcClearEnv()
            MsgRun(STR0076 + aEmpresas[nI][1] + STR0077 + aEmpresas[nI][2], STR0078, {|| RpcSetEnv(aEmpresas[nI][1], aEmpresas[nI][2])}) //"Abrindo empresa " " filial " "Aguarde"
         EndIf

         PutMV("MV_EAIURL2", cGetURL)
         PutMV("MV_EAIUSER", cGetUser)
         PutMV("MV_EAIPASS", cGetPass)
         PutMV("MV_EAIMETH", cGetMeth)
         PutMV("MV_EAIWS",   cGetWebService)
         PutMV("MV_EAIXSD",  cGetPathXSD)
         PutMV("MV_INTLOG",  Val(cComboLog))
         PutMV("MV_INTPATH", cGetPathLog)
         PutMV("MV_EAIMETH", cGetMeth)
      Next nI

      If cEmpAnt != aEmpresas[1][1]
         RpcClearEnv()
         MsgRun(STR0076 + aEmpresas[1][1] + STR0077 + aEmpresas[1][2], STR0078, {|| RpcSetEnv(aEmpresas[1][1], aEmpresas[1][2])}) //"Abrindo empresa " " filial " "Aguarde"
      EndIf

      CursorArrow()

      lResult := IntCheckUrl(cGetURL, cGetUser, cGetPass)
   Else
      MsgAlert(STR0079) //"O campo Endereço não foi preenchido."
      lResult := .F.
   EndIf
Return lResult

//-------------------------------------------------------------------
/*/{Protheus.doc} CriaParams
Função para criar os parâmetros das integrações.

@param   aSX6 Array com os dados dos parametros que serao criados
@param   lMultiEmpresa Valor booleano indicando se o(s) parâmetro(s)
         deve(m) ser criado(s) em todas as empresas.
@author  Mateus Gustavo de Freitas e Silva
@version P11
@since   21/11/2012

@return  lResult Valor booleano informando se os parâmetros foram criados.
/*/
//-------------------------------------------------------------------
Static Function CriaParams(aSX6, lMultiEmpresa)
   Local lResult    := .T.
   Local aEstrut    := {}
   Local nI         := 1
   Local nJ         := 1
   Local nK         := 1

   Default lMultiEmpresa := .T.

   aEstrut := {"X6_FIL", "X6_VAR", "X6_TIPO", "X6_DESCRIC", "X6_DSCSPA", "X6_DSCENG",;
         "X6_DESC1", "X6_DSCSPA1", "X6_DSCENG1", "X6_DESC2", "X6_DSCSPA2", "X6_DSCENG2",;
         "X6_CONTEUD", "X6_CONTSPA", "X6_CONTENG", "X6_PROPRI", "X6_PYME"}

   CursorWait()

   For nK := 1 To Len(aEmpresas)
      If cEmpAnt != aEmpresas[nK][1]
         RpcClearEnv()
         MsgRun(STR0076 + aEmpresas[nK][1] + STR0077 + aEmpresas[nK][2], STR0078, {|| RpcSetEnv(aEmpresas[nK][1], aEmpresas[nK][2])}) //"Abrindo empresa " " filial " "Aguarde"
         CursorWait()
      EndIf

      dbSelectArea("SX6")
      dbSetOrder(1)

      For nI:= 1 To Len(aSX6)
         If !Empty(aSX6[nI][2])
            If !dbSeek(aSX6[nI, 1] + aSX6[nI, 2])
               aAdd(aLogUpd, {1, STR0080 + aSX6[nI, 2] + STR0081 + aEmpresas[nK][1]}) //"Adicionando o parâmetro " " para a empresa "

               RecLock("SX6",.T.)

               For nJ := 1 To Len(aSX6[nI])
                  If !Empty(FieldName(FieldPos(aEstrut[nJ])))
                     FieldPut(FieldPos(aEstrut[nJ]), aSX6[nI, nJ])
                  EndIf
               Next nJ

               dbCommit()
               MsUnLock()
            Else
               aAdd(aLogUpd, {1, STR0082 + aSX6[nI, 2] + STR0081 + aEmpresas[nK][1]}) //"Atualizando o parâmetro " " para a empresa "

               RecLock("SX6",.F.)

               SX6->X6_DESCRIC := aSX6[nI,4]
               SX6->X6_DSCSPA  := aSX6[nI,5]
               SX6->X6_DSCENG  := aSX6[nI,6]
               SX6->X6_DESC1   := aSX6[nI,7]
               SX6->X6_DSCSPA1 := aSX6[nI,8]
               SX6->X6_DSCENG1 := aSX6[nI,9]
               SX6->X6_DESC2   := aSX6[nI,10]
               SX6->X6_DSCSPA2 := aSX6[nI,11]
               SX6->X6_DSCENG2 := aSX6[nI,12]

               dbCommit()
               MsUnLock()
            EndIf
         EndIf
      Next nI

      dbCloseArea()

      If !lMultiEmpresa
         Exit
      EndIf
   Next nK

   If cEmpAnt != aEmpresas[1][1]
      RpcClearEnv()
      MsgRun(STR0076 + aEmpresas[1][1] + STR0077 + aEmpresas[1][2], STR0078, {|| RpcSetEnv(aEmpresas[1][1], aEmpresas[1][2])}) //"Abrindo empresa " " filial " "Aguarde"
      CursorWait()
   EndIf

   CursorArrow()
Return lResult

//-------------------------------------------------------------------
/*/{Protheus.doc} CriaAgnt
Funcao para criar o agendamento utilizado na integracao

@param
@author  Leandro de Faria
@version P11
@since   11/01/2013

@return Retorna se o cadastro foi executado com sucesso
/*/
//-------------------------------------------------------------------
Static Function AddAgnt()
   Local lRegXX0  := .T.
   Local nCodAgnt := 1
   Local nI       := 0
   Local aAreas   := {XX0->(GetArea()), GetArea()}

   //Inclui o Agent em cada empresa
   For nI := 1 To Len(aEmpresas)
      If cEmpAnt != aEmpresas[nI][1]
         RpcClearEnv()
         MsgRun(STR0076 + aEmpresas[nI][1] + STR0077 + aEmpresas[nI][2], STR0078, {|| RpcSetEnv(aEmpresas[nI][1], aEmpresas[nI][2])}) //"Abrindo empresa " " filial " "Aguarde"
      EndIf

      //Verifica se ja existe algum Agent cadastrado para empresa posicionada
      XX0->(dbSetOrder(4))

      While (XX0->(!Eof()))
         If (XX0->XX0_STATUS == "0")
            lRegXX0 := .F.
            Exit
         EndIf

         nCodAgnt++
         XX0->(dbSkip())
      EndDo

      If (lRegXX0)
         //Grava os dados na tabela
         RecLock("XX0", .T.)

         XX0->XX0_CODIGO := StrZero(nCodAgnt,2)                                            //Codigo
         XX0->XX0_DESCR  := "AGENT " + aEmpresas[nI][1]                                    //Descricao do agente + empresa posicionada
         XX0->XX0_IP     := GetServerIp()                                                  //Ip do Server
         XX0->XX0_PORTA  := Val(GetPvProfString("TCP", "Port", "\\undefined", GetAdv97())) //Porta do Server
         XX0->XX0_ENV    := GetEnvServer()                                                 //Ambiente
         XX0->XX0_EMP    := aEmpresas[nI][1]                                               //Empresa posicionada
         XX0->XX0_THREAD := 2                                                              //THREAD == 2
         XX0->XX0_STATUS := "0"                                                            //Status == 0

         XX0->(dbCommit())
         XX0->(MsUnLock())
      EndIf
   Next nI

   If cEmpAnt != aEmpresas[1][1]
      RpcClearEnv()
      MsgRun(STR0076 + aEmpresas[1][1] + STR0077 + aEmpresas[1][2], STR0078, {|| RpcSetEnv(aEmpresas[1][1], aEmpresas[1][2])}) //"Abrindo empresa " " filial " "Aguarde"
   EndIf

   //Restaura a area padrao
   aEval(aAreas,{|x| RestArea(x)})

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} AddAgend
Funcao para adicionar o agendamento utilizado na integracao

@param
@author  Leandro de Faria
@version P11
@since   14/01/2013

@return Retorno da funcao
/*/
//-------------------------------------------------------------------
Static function AddAgend()
   Local lRegXX1  := .T.
   Local nCodAgen := 1
   Local I        := 0
   Local aAreas   := {XX1->(GetArea()),GetArea()}

   //Inclui o Agendamento em cada empresa
   For I := 1 To Len(aEmpresas)
      If cEmpAnt != aEmpresas[I][1]
         RpcClearEnv()
         MsgRun(STR0076 + aEmpresas[I][1] + STR0077 + aEmpresas[I][2], STR0078, {|| RpcSetEnv(aEmpresas[I][1], aEmpresas[I][2])}) //"Abrindo empresa " " filial " "Aguarde"
      EndIf

      //Verifica se ja existe algum Agendamento cadastrado para empresa posicionada
      XX1->(dbSetOrder(3))

      While (XX1->(!Eof()))
         If (XX1->XX1_STATUS == "0")
            lRegXX1 := .F.
            Exit
         EndIf

         nCodAgen++
         XX1->(dbSkip())
      EndDo

      //Verifica se ja existe algum Agendamento cadastrado para empresa posicionada
      If (lRegXX1)
         //Grava os dados na tabela
         RecLock("XX1",.T.)

         XX1->XX1_CODIGO := StrZero(nCodAgen,6)              //Codigo
         XX1->XX1_USERID := "000000"                         //Usuario
         XX1->XX1_ROTINA := "FWEAI"                          //Rotina
         XX1->XX1_DATA   := DToS(Date())                     //Data
         XX1->XX1_HORA   := "00:00"                          //Hora
         XX1->XX1_RECORR := "A"                              //Recorrencia
         XX1->XX1_ENV    := GetEnvServer()                   //Ambiente
         XX1->XX1_PARAM  := ""                               //Parametros
         XX1->XX1_MODULO := 99                               //Modulo
         XX1->XX1_STATUS := "0"                              //Status == 0 (Habilitado)
         XX1->XX1_DESCR  := STR0083                          //Descricao "Job para funcionamento do EAI."
         XX1->XX1_EMPFIL := aEmpresas[I][1] + ";"

         XX1->(dbCommit())
         XX1->(MsUnLock())

         //Grava os dados da empresa
         RecLock("XX2",.T.)

         XX2->XX2_AGEND  := StrZero(nCodAgen,2) //Codigo
         XX2->XX2_EMPFIL := aEmpresas[I][1] + "/" + aEmpresas[I][2]

         XX2->(dbCommit())
         XX2->(MsUnLock())
      EndIf
   Next I

   If cEmpAnt != aEmpresas[1][1]
      RpcClearEnv()
      MsgRun(STR0076 + aEmpresas[1][1] + STR0077 + aEmpresas[1][2], STR0078, {|| RpcSetEnv(aEmpresas[1][1], aEmpresas[1][2])}) //"Abrindo empresa " " filial " "Aguarde"
   EndIf

   //Restaura a area padrao
   AEval(aAreas,{|x| RestArea(x)})
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} AddAdpPrj
Função para cadastrar os adapters que serão utilizados na integração.

@param   cCodigo Código da integração
@author  Mateus Gustavo de Freitas e Silva
@version P11
@since   10/09/2012

@return  Retorna verdadeiro (.T.)

/*/
//-------------------------------------------------------------------
Static Function AddAdpPrj(cCodigo)
   Local aAdapters := {}
   Local I         := 1
   Local J         := 1
   Local Z         := 1
   Local aCampos   := {}
   Local cAlias    := "XX4"
   Local aFields   := {}
   Local lRet      := .T.
   Local cCmpPos   := ""
   Local nTamFil   := IIf(FindFunction("FWCodFil"), FWGETTAMFILIAL, 2)

   CursorWait()

   dbSelectArea("SX6")

   For J := 1 To Len(aEmpresas)
      If cEmpAnt != aEmpresas[J][1]
         RpcClearEnv()
         MsgRun(STR0076 + aEmpresas[J][1] + STR0077 + aEmpresas[J][2], STR0078, {|| RpcSetEnv(aEmpresas[J][1], aEmpresas[J][2])}) //"Abrindo empresa " " filial " "Aguarde"
      EndIf

      aCampos := {'XX4_FILIAL', 'XX4_ROTINA', 'XX4_MODEL', 'XX4_DESCRI', 'XX4_SENDER', 'XX4_RECEIV',;
                 'XX4_METODO', 'XX4_TPOPER', 'XX4_EXPFIL', 'XX4_LOADRE', 'XX4_LOADSE', 'XX4_CHANEL',;
                 'XX4_UNMESS', 'XX4_XSD', 'XX4_FILEXE', 'XX4_CHGXML', 'XX4_SNDVER'}

      aAdapters := AdpPrj("", cCodigo)

       dbSelectArea("XX4")
       XX4->(dbSetOrder(1))

      For I := 1 To Len(aAdapters)
         oModel := FWLoadModel('APCFG020')

         If aAdapters[I][18]
            If XX4->(dbSeek(PadR(aAdapters[I][01], nTamFil) + PadR(aAdapters[I][02], 50) + PadR(aAdapters[I][03], 50)) == .T.)
               aAdd(aLogUpd, {1, STR0084 + aAdapters[I][02] + STR0081 + aEmpresas[J][1]}) //"Atualizando o adapter " " para a empresa "

               oModel:SetOperation(4)
            Else
               aAdd(aLogUpd, {1, STR0085 + aAdapters[I][02] + STR0081 + aEmpresas[J][1]}) //"Incluindo o adapter " " para a empresa "

               oModel:SetOperation(3)
            EndIf

            oModel:Activate()
            oModelXX4 := oModel:GetModel('CFGA020_' + cAlias)
            aFields := oModelXX4:GetStruct():GetFields()

            For Z := 1 To Len(aCampos)
               // Verifica se os campos passados existem na estrutura do modelo
               If aScan(aFields, {|x| AllTrim(x[3]) == AllTrim(aCampos[Z])}) > 0
                  // É feita a atribuição do dado ao campo do Model
                  cCmpPos := iIf(AllTrim(aCampos[Z]) == "XX4_FILIAL", AllTrim(aAdapters[I][01]), aAdapters[I][Z])
                  If !oModel:SetValue('CFGA020_' + cAlias, aCampos[Z], cCmpPos)
                     // Caso a atribuição não possa ser feita, por algum motivo (validação, por exemplo)
                     // o método SetValue retorna .F.
                     lRet := .F.
                     Exit
                  EndIf
               EndIf
            Next Z

            If (lRet)
               // Faz-se a validação dos dados, note que diferentemente das tradicionais
               // "rotinas automáticas"
               // neste momento os dados não são gravados, são somente validados.
               If oModel:VldData()
                  // Se o dados foram validados faz-se a gravação efetiva dos dados (commit)
                  oModel:CommitData()
               Else
                  lRet := .F.
               EndIf
            EndIf

            If !lRet
                // Se os dados não foram validados obtemos a descrição do erro para gerar LOG ou mensagem de aviso
               aErro := oModel:GetErrorMessage()
               cErro := STR0086 + AllToChar(aErro[6]) //"Mensagem do erro: "
               cErro += STR0087 + AllToChar(aErro[7]) //"Mensagem da solução: "
               cErro += STR0088 + AllToChar(aErro[8]) //"Valor atribuído: "
               cErro += STR0089 + AllToChar(aErro[9]) //"Valor anterior: "
               cErro += STR0090 + AllToChar(aErro[1]) //"Id do formulário de origem: "
               cErro += STR0091 + AllToChar(aErro[2]) //"Id do campo de origem: "
               cErro += STR0092 + AllToChar(aErro[3]) //"Id do formulário de erro: "
               cErro += STR0093 + AllToChar(aErro[4]) //"Id do campo de erro: "
               cErro += STR0094 + AllToChar(aErro[5]) //"Id do erro: "

               aAdd(aLogUpd, {2, STR0095 + aAdapters[I][02] + STR0081 + aEmpresas[J][1] + ". " + STR0086 + AllToChar(aErro[6])}) //"Erro ao cadastrar o adapter " " para a empresa " "Mensagem do erro: "
               ConOut(cErro)

               lRet := .T.
            EndIf

            // Desativamos o Model
            oModel:DeActivate()
         EndIf
      Next I
   Next J

   If cEmpAnt != aEmpresas[1][1]
      RpcClearEnv()
      MsgRun(STR0076 + aEmpresas[1][1] + STR0077 + aEmpresas[1][2], STR0078, {|| RpcSetEnv(aEmpresas[1][1], aEmpresas[1][2])}) //"Abrindo empresa " " filial " "Aguarde"
   EndIf

   CursorArrow()
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} AddAdpOld
Função para cadastrar os adapters que serão utilizados na integração e
que não foram cadastros pela rotina AddAdpPrj.

@param   cCodigo Código da integração

@author  Mateus Gustavo de Freitas e Silva
@version P11
@since   25/08/2013

@return  Lógico, .T..
/*/
//-------------------------------------------------------------------
Static Function AddAdpOld(cCodigo)
   Local aAdapters := {}
   Local nI        := 1
   Local nJ        := 1
   Local aCampos   := {}
   Local cAlias    := "XX4"
   Local aFields   := {}
   Local lRet      := .T.
   Local cCmpPos   := ""
   Local nTamFil   := IIf(FindFunction("FWCodFil"), FWGETTAMFILIAL, 2)

   CursorWait()

   dbSelectArea("SX6")

   aCampos := {'XX4_FILIAL', 'XX4_ROTINA', 'XX4_MODEL', 'XX4_DESCRI', 'XX4_SENDER', 'XX4_RECEIV',;
              'XX4_METODO', 'XX4_TPOPER', 'XX4_EXPFIL', 'XX4_LOADRE', 'XX4_LOADSE', 'XX4_CHANEL',;
              'XX4_UNMESS', 'XX4_XSD', 'XX4_FILEXE', 'XX4_CHGXML', 'XX4_SNDVER'}

   aAdapters := AdpPrj("", cCodigo)

   dbSelectArea("XX4")
   XX4->(dbSetOrder(1))

   For nI := 1 To Len(aAdapters)
      If aAdapters[nI][18]
         If !XX4->(dbSeek(PadR(aAdapters[nI][01], nTamFil) + PadR(aAdapters[nI][02], 50) + PadR(aAdapters[nI][03], 50)) == .T.)
            RecLock(cAlias, .T.)

            For nJ := 1 To Len(aCampos)
               &("XX4->" + aCampos[nJ]) := aAdapters[nI][nJ]
            Next nJ

            msUnlock()
         EndIf
      EndIf
   Next nI

   CursorArrow()
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} AdpPrj
Função que recebe o código do projeto e retorna um array com os
adapters do mesmo.

@param   cProjeto Código do Projeto

@author  Mateus Gustavo de Freitas e Silva
@version P11
@since   11/09/2012

@return  aReturn Array com as informações dos adapters.
/*/
//-------------------------------------------------------------------
Static Function AdpPrj(cFilia, cProj)
   Local aReturn := {}

   If cProj == 'MNT'
      aAdd(aReturn, {cFilia, 'AGRA045',    'WAREHOUSE',                        STR0105, '2', '1', '1', '1', '', '', '', '2', '1', '', '', '', '1.000', .T.}) //"LOCAL DE ESTOQUE"
      aAdd(aReturn, {cFilia, 'APCFG060',   'WHOIS',                            STR0103, '1', '1', '1', '1', '', '', '', '2', '1', '', '', '', '1.000', .T.}) //"WHOIS MENSAGEM UNICA"
      aAdd(aReturn, {cFilia, 'ATFA010',    'ASSETS',                           STR0106, '2', '1', '1', '1', '', '', '', '2', '1', '', '', '', '1.000', .T.}) //"ATIVOS"
      aAdd(aReturn, {cFilia, 'CFGI020',    'INTERNALID',                       STR0107, '1', '2', '2', '1', '', '', '', '2', '1', '', '', '', '1.000', .F.}) //"INTERNALID"
      aAdd(aReturn, {cFilia, 'CTBA030',    'COSTCENTER',                       STR0104, '2', '1', '1', '1', '', '', '', '2', '1', '', '', '', '1.000', .T.}) //"CENTRO DE CUSTO"
      aAdd(aReturn, {cFilia, 'CTBA140',    'CURRENCY',                         STR0109, '2', '1', '1', '1', '', '', '', '2', '1', '', '', '', '1.000', .T.}) //"MOEDA"
      aAdd(aReturn, {cFilia, 'GPEA010',    'EMPLOYEE',                         STR0111, '2', '1', '1', '1', '', '', '', '2', '1', '', '', '', '1.000', .T.}) //"FUNCIONARIO"
      aAdd(aReturn, {cFilia, 'MATA010',    'ITEM',                             STR0117, '2', '1', '1', '1', '', '', '', '2', '1', '', '', '', '1.000', .T.}) //"PRODUTO"
      aAdd(aReturn, {cFilia, 'MATA020',    'CUSTOMERVENDOR',                   STR0118, '2', '1', '1', '1', '', '', '', '2', '1', '', '', '', '1.000', .T.}) //"FORNECEDOR"
      aAdd(aReturn, {cFilia, 'MATA030',    'CUSTOMERVENDOR',                   STR0119, '2', '1', '1', '1', '', '', '', '2', '1', '', '', '', '1.000', .T.}) //"CLIENTE"
      aAdd(aReturn, {cFilia, 'MATA360',    'PAYMENTCONDITION',                 STR0125, '2', '1', '1', '1', '', '', '', '2', '1', '', '', '', '1.000', .T.}) //"CONDICAO DE PAGAMENTO"
      aAdd(aReturn, {cFilia, 'PMSA200',    'PROJECT',                          STR0127, '2', '1', '1', '1', '', '', '', '2', '1', '', '', '', '1.000', .T.}) //"PROJETO"
      aAdd(aReturn, {cFilia, 'PMSA201',    'STEPPROJECT',                      STR0130, '2', '1', '1', '1', '', '', '', '2', '1', '', '', '', '1.000', .T.}) //"ETAPA (EDT)"
      aAdd(aReturn, {cFilia, 'PMSA201',    'SUBPROJECT',                       STR0129, '2', '1', '1', '1', '', '', '', '2', '1', '', '', '', '1.000', .T.}) //"OBRA (EDT)"
      aAdd(aReturn, {cFilia, 'PMSA203',    'TASKPROJECT',                      STR0131, '2', '1', '1', '1', '', '', '', '2', '1', '', '', '', '1.000', .T.}) //"TAREFA"
      aAdd(aReturn, {cFilia, 'QIEA030',    'UNITOFMEASURE',                    STR0132, '2', '1', '1', '1', '', '', '', '2', '1', '', '', '', '1.000', .T.}) //"UNIDADE DE MEDIDA"
      aAdd(aReturn, {cFilia, 'NGMUAMPPAT', 'ASSETSVALUATION',                  STR0133, '1', '2', '1', '1', '', '', '', '2', '1', '', '', '', '1.000', .T.}) //"AMPLIAÇÃO PATRIMONIAL"
      aAdd(aReturn, {cFilia, 'NGMUAPRCST', 'APPOINTMENTCOST',                  STR0134, '1', '2', '1', '1', '', '', '', '2', '1', '', '', '', '1.000', .T.}) //"APROPRIAÇÃO DE CUSTO"
      aAdd(aReturn, {cFilia, 'NGMUCANMNO', 'CANCELMAINTENANCEORDER',           STR0135, '1', '2', '1', '1', '', '', '', '2', '1', '', '', '', '1.000', .T.}) //"CANCELAMENTO DE OS"
      aAdd(aReturn, {cFilia, 'NGMUCANREQ', 'CANCELREQUEST',                    STR0136, '1', '1', '1', '1', '', '', '', '2', '1', '', '', '', '1.000', .T.}) //"CANCELAMENTO DE REQUISIÇÃO"
      aAdd(aReturn, {cFilia, 'NGMUINFPAR', 'INFOOFPARCELVALUES',               STR0137, '2', '1', '1', '1', '', '', '', '2', '1', '', '', '', '1.000', .T.}) //"INFORMAÇÕES DE PARCELAS"
      aAdd(aReturn, {cFilia, 'NGMUMNTORD', 'MAINTENANCEORDER',                 STR0138, '1', '1', '1', '1', '', '', '', '2', '1', '', '', '', '1.000', .T.}) //"ORDEM DE SERVIÇO"
      aAdd(aReturn, {cFilia, 'NGMUORDER',  'ORDER',                            STR0139, '1', '1', '1', '1', '', '', '', '2', '1', '', '', '', '3.002', .T.}) //"ORDEM"
      aAdd(aReturn, {cFilia, 'NGMUREQUES', 'REQUEST',                          STR0140, '1', '1', '1', '1', '', '', '', '2', '1', '', '', '', '1.000', .T.}) //"SOLICITAÇÃO"
      aAdd(aReturn, {cFilia, 'NGMUSTOLVL', 'STOCKLEVEL',                       STR0141, '1', '2', '1', '1', '', '', '', '2', '1', '', '', '', '1.001', .T.}) //"CONSULTA DE SALDO"
      aAdd(aReturn, {cFilia, 'NGMUSTOTUO', 'STOCKTURNOVER',                    STR0142, '1', '1', '1', '1', '', '', '', '2', '1', '', '', '', '1.002', .T.}) //"BAIXA DE ESTOQUE"
   EndIf

   If cProj == 'TOP'
      AAdd(aReturn, {cFilia, 'AGRA045',    'WAREHOUSE',                        STR0105, '1', '2', '1', '1', '', '', '', '2', '1', '', '', '', '1.000', .T.}) //"LOCAL DE ESTOQUE"
      AAdd(aReturn, {cFilia, 'APCFG060',   'WHOIS',                            STR0103, '1', '1', '1', '1', '', '', '', '2', '1', '', '', '', '1.000', .T.}) //"WHOIS MENSAGEM UNICA"
      AAdd(aReturn, {cFilia, 'CFGI020',    'INTERNALID',                       STR0107, '1', '1', '1', '1', '', '', '', '2', '1', '', '', '', '1.000', .F.}) //"INTERNALID"
      AAdd(aReturn, {cFilia, 'CFGX201',    'COMPANY',                          STR0108, '1', '2', '1', '1', '', '', '', '2', '1', '', '', '', '1.000', .F.}) //"EMPRESA"
      AAdd(aReturn, {cFilia, 'CFGX204',    'BRANCH',                           STR0110, '1', '2', '1', '1', '', '', '', '2', '1', '', '', '', '1.000', .F.}) //"FILIAL"
      AAdd(aReturn, {cFilia, 'CTBA030',    'COSTCENTER',                       STR0104, '1', '2', '1', '1', '', '', '', '2', '1', '', '', '', '2.000', .T.}) //"CENTRO DE CUSTO"
      AAdd(aReturn, {cFilia, 'CTBA140',    'CURRENCY',                         STR0109, '1', '2', '1', '1', '', '', '', '2', '1', '', '', '', '2.000', .T.}) //"MOEDA"
      AAdd(aReturn, {cFilia, 'CTBA150',    'CURRENCYQUOTATION',                STR0112, '1', '2', '1', '1', '', '', '', '2', '1', '', '', '', '2.000', .T.}) //"COTACAO"
      AAdd(aReturn, {cFilia, 'FINA040',    'ACCOUNTRECEIVABLEDOCUMENT',        STR0113, '2', '1', '1', '1', '', '', '', '2', '1', '', '', '', '2.000', .T.}) //"TITULO A RECEBER"
      AAdd(aReturn, {cFilia, 'FINA040',    'ACCOUNTRECEIVABLEDOCUMENTREPLACE', STR0114, '2', '1', '1', '1', '', '', '', '2', '1', '', '', '', '1.000', .T.}) //"SUBSTITUICAO DE TIT. A RECEBER"
      AAdd(aReturn, {cFilia, 'FINA050',    'ACCOUNTPAYABLEDOCUMENT',           STR0115, '1', '1', '1', '1', '', '', '', '2', '1', '', '', '', '2.000', .T.}) //"TITULO A PAGAR"
      AAdd(aReturn, {cFilia, 'FINA050',    'ACCOUNTPAYABLEDOCUMENTREPLACE',    STR0116, '2', '1', '1', '1', '', '', '', '2', '1', '', '', '', '1.000', .T.}) //"SUBSTITUICAO DE TITULO A PAGAR"
      AAdd(aReturn, {cFilia, 'MATA010',    'ITEM',                             STR0117, '1', '2', '1', '1', '', '', '', '2', '1', '', '', '', '2.001', .T.}) //"PRODUTO"
      AAdd(aReturn, {cFilia, 'MATA020',    'CUSTOMERVENDOR',                   STR0118, '1', '2', '1', '1', '', '', '', '2', '1', '', '', '', '2.002', .T.}) //"FORNECEDOR"
      AAdd(aReturn, {cFilia, 'MATA030',    'CUSTOMERVENDOR',                   STR0119, '1', '2', '1', '1', '', '', '', '2', '1', '', '', '', '2.002', .T.}) //"CLIENTE"
      AAdd(aReturn, {cFilia, 'MATA103',    'INVOICE',                          STR0120, '1', '2', '1', '1', '', '', '', '2', '1', '', '', '', '3.001', .T.}) //"NOTA FISCAL DE ENTRADA"
      AAdd(aReturn, {cFilia, 'MATA105',    'REQUEST',                          STR0121, '1', '1', '1', '1', '', '', '', '2', '1', '', '', '', '1.002', .T.}) //"SOLICITACAO DE ARMAZEM"
      AAdd(aReturn, {cFilia, 'MATA110',    'REQUEST',                          STR0122, '1', '1', '1', '1', '', '', '', '2', '1', '', '', '', '1.002', .T.}) //"SOLICITACAO DE COMPRA"
      AAdd(aReturn, {cFilia, 'MATA120',    'ORDER',                            STR0123, '1', '1', '1', '1', '', '', '', '2', '1', '', '', '', '3.002', .T.}) //"PEDIDO DE COMPRA"
      AAdd(aReturn, {cFilia, 'MATA241',    'STOCKTURNOVER',                    STR0124, '1', '2', '1', '1', '', '', '', '2', '1', '', '', '', '1.001', .T.}) //"BAIXA DE ESTOQUE"
      AAdd(aReturn, {cFilia, 'MATA360',    'PAYMENTCONDITION',                 STR0125, '1', '2', '1', '1', '', '', '', '2', '1', '', '', '', '2.000', .T.}) //"CONDICAO DE PAGAMENTO"
      AAdd(aReturn, {cFilia, 'MATA410',    'ORDER',                            STR0126, '1', '1', '1', '1', '', '', '', '2', '1', '', '', '', '3.002', .T.}) //"PEDIDO DE VENDA"
      AAdd(aReturn, {cFilia, 'PMSA200',    'PROJECT',                          STR0127, '2', '1', '1', '1', '', '', '', '2', '1', '', '', '', '2.000', .T.}) //"PROJETO"
      AAdd(aReturn, {cFilia, 'PMSA200',    'CONTRACT',                         STR0128, '2', '1', '1', '1', '', '', '', '2', '1', '', '', '', '1.000', .T.}) //"CONTRATO"
      AAdd(aReturn, {cFilia, 'PMSA201',    'SUBPROJECT',                       STR0129, '2', '1', '1', '1', '', '', '', '2', '1', '', '', '', '2.000', .T.}) //"OBRA (EDT)"
      AAdd(aReturn, {cFilia, 'PMSA201',    'STEPPROJECT',                      STR0130, '2', '1', '1', '1', '', '', '', '2', '1', '', '', '', '2.000', .T.}) //"ETAPA (EDT)"
      AAdd(aReturn, {cFilia, 'PMSA203',    'TASKPROJECT',                      STR0131, '2', '1', '1', '1', '', '', '', '2', '1', '', '', '', '2.000', .T.}) //"TAREFA"
      AAdd(aReturn, {cFilia, 'QIEA030',    'UNITOFMEASURE',                    STR0132, '1', '2', '1', '1', '', '', '', '2', '1', '', '', '', '2.000', .T.}) //"UNIDADE DE MEDIDA"
   EndIf
Return aReturn

//-------------------------------------------------------------------
/*/{Protheus.doc} AdpToPanel
   Função que recebe o código do projeto e retorna um array com os
   adapters do mesmo configurado para ser exibido no panel de configuração de integracao.

   @param   cProjeto Código do Projeto

   @author  Luís Gustavo dias <luis.gustavo@totvs.com.br>
   @version P11
   @since   20/11/2012

   @return  aReturn Array com as informações dos adapters.
/*/
//-------------------------------------------------------------------
Static Function AdpToPanel (cProj)
   Local nI          := 0
   Local cMensagem   := ""
   Local cDescricao  := ""
   Local cRotina     := ""
   Local cMetodo     := ""
   Local cEnvia      := ""
   Local cRecebe     := ""
   Local cOperacao   := ""
   Local cVersao     := ""
   Local aAdapters   := {}
   Local aAdpToPanel := {}

   // recupera o array que será inserido no sistema
   aAdapters := AdpPrj("", cProj)

   // itera sobre o array dos adapters populando o array que será exibido no panel
   For nI := 1 To Len(aAdapters)
      cRotina := aAdapters[nI][02]
      cMensagem  := aAdapters[nI][03]
      cDescricao:= aAdapters[nI][04]

      cEnvia := aAdapters[nI][05]
      cEnvia := Iif(cEnvia == "1", STR0096, STR0097) //"Sim" "Não"

      cRecebe := aAdapters[nI][06]
      cRecebe := Iif(cRecebe == "1", STR0096, STR0097) //"Sim" "Não"

      cMetodo := aAdapters[nI][07]
      cMetodo := Iif(cMetodo == "1", STR0098, STR0099) //"Síncrono" "Assíncrono"

      cOperacao := aAdapters[nI][08]

      Do Case
         Case cOperacao == "1"
            cOperacao := STR0100 //"Todas"
         Case cOperacao == "2"
            cOperacao := STR0101 //"Atualização"
         Case cOperacao == "3"
            cOperacao := STR0102 //"Exclusão"
      EndCase

      cVersao := aAdapters[nI][17]

      Aadd(aAdpToPanel,{cMensagem, cDescricao, cRotina, cMetodo, cEnvia, cRecebe, cOperacao, cVersao, aAdapters[nI][18]})
   Next nI
Return aAdpToPanel

//-------------------------------------------------------------------
/*/{Protheus.doc} ASX6EAI
   Função que retorna um array com os parametros que devem ser criados
   no momento de configuração das integracoes que utilizam o EAI PROTHEUS

   @param aParam Array com os dados dos parametros de integracao
   @author  Luís Gustavo dias <luis.gustavo@totvs.com.br>
   @version P11
   @since   22/11/2012

   @return aParam Array com os parametros que devem ser criados no ambiente Protheus.
/*/
//-------------------------------------------------------------------
Static Function ASX6EAI()
   Local lFWCodFil  := FindFunction("FWCodFil")
   Local nTamFilial := IIf(lFWCodFil, FWGETTAMFILIAL, 2)
   Local aParam := {}

   /* Configuracao do array conforme insercao na tabela SX6
   aAdd(aParam, {"X6_FIL", "X6_VAR", "X6_TIPO", "X6_DESCRIC", "X6_DSCSPA", "X6_DSCENG",;
      "X6_DESC1", "X6_DSCSPA1", "X6_DSCENG1", "X6_DESC2", "X6_DSCSPA2", "X6_DSCENG2",;
      "X6_CONTEUD", "X6_CONTSPA", "X6_CONTENG", "X6_PROPRI", "X6_PYME"})
   */

   aAdd(aParam, {Space(nTamFilial), "MV_INTLOG", "N", "Parametro para definir o nivel de log dos adapters", "Parametro para definir el nivel de log de adapters", "",;
      " de mensagem unica. 0-NONE, 1-INFO e 2-DEBUG.", " de mensaje unico. 0-NONE, 1-INFO, 2-DEBUG.", "", "", "", "",;
      "0", "0", "0", "", "N"})
   aAdd(aParam, {Space(nTamFilial), "MV_INTPATH", "C", "Parametro para definir o local onde sera gravado o", "Parametro para definir el local donde se grabara", "",;
      " log dos adapters do EAI.", "el log de adaptadores de EAI.", "", "O nome do arquivo e EAI-dd-mm-yyyy.log.", "El nombre del archivo es EAI-dd-mm-yyy.log", "",;
      "\logs\EAI\", "\logs\EAI\", "\logs\EAI\", "", "N"})
   aAdd(aParam, {Space(nTamFilial), "MV_EAIURL2", "C", "Informe o nome do canal configurado no EAI para", "Informe el nombre del canal configurado en el EAI", "Enter the name of the channel configured in EAI to",;
      "envio a outro EAI", "para envio a otro EAI", "be sent to another EAI", "", "", "",;
      "http://", "http://", "http://", "Microsiga", "N"})
   aAdd(aParam, {Space(nTamFilial), "MV_EAIWS", "C", "Informe o nome do Client WebService do EAI para", "Informe el nombre del Client WebService del EAI pa", "Enter the name of Client WEbService of EAI to",;
      "envio a outro EAI", "ra envio a otro EAI", "be sent to another EAI", "", "", "",;
      "WSEAISERVICE", "WSEAISERVICE", "WSEAISERVICE", "Microsiga", "N"})
   aAdd(aParam, {Space(nTamFilial), "MV_EAIMETH", "C", "Informe o metodo de envio do EAI para envio a", "Informe el metodo de envio del EAI para envio a", "Enter the name of EAI transmission to be sent",;
      "outro EAI", "otro EAI", "to another EAI", "", "", "",;
      "receiveMessage", "receiveMessage", "receiveMessage", "Microsiga", "N"})
   aAdd(aParam, {Space(nTamFilial), "MV_EAIUSER", "C", "Informe o usuario para autenticacao do EAI para", "Informe el usuario para autentication del EAI para", "Enter the user for EAI authentication to be",;
      "uso no envio de mensagens", "uso en el envio de mensajes", "used to send messages", "tipo basic Authentication", "tipo Basic Authentication", "Basic Authentication type",;
      "", "", "", "Microsiga", "N"})
   aAdd(aParam, {Space(nTamFilial), "MV_EAIPASS", "C", "Informe a senha para autenticacao do EAI para uso", "Informe la contrasena para autentication del EAI p", "Enter the password for EAI authentication to be",;
      "no envio de mensagens", "ara uso en el envio de mesajes", "used to send messages", "", "", "",;
      "", "", "", "Microsiga", "N"})
Return aParam

//-------------------------------------------------------------------
/*/{Protheus.doc} MdCbInt
   Função que preenche o grid de acordo com a integração selecionada.

   @param   Código da integração
   @author  Luís Gustavo dias <luis.gustavo@totvs.com.br>
   @version P11
   @since   22/11/2012

   @return True
/*/
//-------------------------------------------------------------------
Static Function MdCbInt(cSelect)
   Local aAdapters := {}
   Local oOK := LoadBitmap(GetResources(), 'br_verde')
   Local oNO := LoadBitmap(GetResources(), 'br_vermelho')

   aAdapters:= AdpToPanel(cSelect)

   oGridAdp:SetArray(aAdapters)

   oGridAdp:bLine := {|| {If(aAdapters[oGridAdp:nAt, 9], oOK, oNO),;
      aAdapters[oGridAdp:nAt, 1],;
      aAdapters[oGridAdp:nAt, 2],;
      aAdapters[oGridAdp:nAt, 3],;
      aAdapters[oGridAdp:nAt, 4],;
      aAdapters[oGridAdp:nAt, 5],;
      aAdapters[oGridAdp:nAt, 6],;
      aAdapters[oGridAdp:nAt, 7],;
      aAdapters[oGridAdp:nAt, 8];
   }}

   oGridAdp:Refresh()
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} MdCbMsg
Função que preenche o grid de mensagens do update.

@param   Código da integração
@author  Mateus Gustavo de Freitas e Silva
@version P11
@since   28/06/2013

@return True
/*/
//-------------------------------------------------------------------
Static Function MdCbMsg()
   Local oCheckOk := LoadBitmap(GetResources(), 'ic_20_gravar')
   Local oWarning := LoadBitmap(GetResources(), 'ic_exclamacao')
   Local oError   := LoadBitmap(GetResources(), 'ic_20_x_cancelar')

   oGridMsg:SetArray(aLogUpd)

   oGridMsg:bLine := {|| {If(aLogUpd[oGridMsg:nAt, 1] == 1, oCheckOk, If(aLogUpd[oGridMsg:nAt, 1] == 2, oWarning, oError)), aLogUpd[oGridMsg:nAt, 2]}}

   oGridMsg:Refresh()
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} IntCheckUrl
Função que recebe um endereço de webservice TOTVS EAI e retorna se o
Endereço foi acessado corretamente.

@param   Caracter, cEndereco, Endereço do webservice
@author  Mateus Gustavo de Freitas e Silva
@version P11
@since   25/11/2012

@return lResult Valor lógico indicando se a conexão foi be sucedida.
/*/
//-------------------------------------------------------------------
Static Function IntCheckUrl(cEndereco, cUsuario, cSenha)
   Local oEAI      := Nil
   Local cMsg      := ""
   Local cXML      := ""
   Local lResult   := .T.
   Local cError    := ""
   Local cWarning  := ""
   Local I         := 1
   Local oXML
   Local nCount    := 0

   //Instancia um novo objeto do webservice
   oEAI := WSEAIRMService():New()

   // Monta a mensagem de WhoIs
   cMsg := '<TOTVSMessage>'
   cMsg +=    '<MessageInformation version="1.000">'
   cMsg +=       '<UUID>' + GenUUID() + '</UUID>'
   cMsg +=       '<Type>BusinessMessage</Type>'
   cMsg +=       '<Transaction>WhoIs</Transaction>'
   cMsg +=       '<StandardVersion>1.000</StandardVersion>'
   cMsg +=       '<SourceApplication>' + AllTrim(GetEnvServer()) + '</SourceApplication>'
   cMsg +=       '<Product name="PROTHEUS" version="11.' + PadR(SubStr(GetRpoRelease(), 2), 2, "0") + '"/>'
   cMsg +=       '<GeneratedOn>' + SubStr(DTOS(Date()), 1, 4) + '-' + SubStr(DTOS(Date()), 5, 2) + '-' + SubStr(DTOS(Date()), 7, 2) + 'T' + Time() + '</GeneratedOn>'
   cMsg +=       '<DeliveryType>Sync</DeliveryType>'
   cMsg +=    '</MessageInformation>'
   cMsg +=    '<BusinessMessage>'
   cMsg +=       '<BusinessRequest>'
   cMsg +=          '<Operation>WhoIs</Operation>'
   cMsg +=       '</BusinessRequest>'
   cMsg +=       '<BusinessContent/>'
   cMsg +=    '</BusinessMessage>'
   cMsg += '</TOTVSMessage>'

   //Conecta no ws
   If oEAI:receiveMessage(cMsg, cEndereco, cUsuario, cSenha)
      cXML := oEAI:creceiveMessageResult

      oXML := xmlParser(cXML, "_", @cError, @cWarning)

      If(Empty(oXML) .And. "UTF-8" $ Upper(cXML))
         oXML := xmlParser(EncodeUTF8(cXML), "_", @cError, @cWarning)
      EndIf

      // Se não houve erros no parser
      If oXML != Nil .And. Empty(cError) .And. Empty(cWarning)
         cMsg := STR0143 + Chr(10) + Chr(10) //"Conexão realizada com sucesso!"

         If ValType(oXML:_TOTVSMessage:_MessageInformation:_Product:_name:Text) != "U" .And. !Empty(oXML:_TotvsMessage:_MessageInformation:_Product:_name:Text)
            cMsg += STR0144 + AllTrim(oXML:_TOTVSMessage:_MessageInformation:_Product:_name:Text) + Chr(10) //"Produto: "
         EndIf

         If ValType(oXML:_TOTVSMessage:_MessageInformation:_Product:_version:Text) != "U" .And. !Empty(oXML:_TotvsMessage:_MessageInformation:_Product:_version:Text)
            cMsg += STR0145 + AllTrim(oXML:_TOTVSMessage:_MessageInformation:_Product:_version:Text) + Chr(10) //"Versão: "
         EndIf

         If ValType(oXML:_TOTVSMessage:_MessageInformation:_SourceApplication:Text) != "U" .And. !Empty(oXML:_TotvsMessage:_MessageInformation:_SourceApplication:Text)
            cMsg += STR0146 + AllTrim(oXML:_TOTVSMessage:_MessageInformation:_SourceApplication:Text) + Chr(10) //"Ambiente: "
         EndIf

         MsgAlert(cMsg)

         cMsg += Chr(10) + STR0147 //"Métodos suportados:"

         If Upper(oXML:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_Status:Text) == 'OK'

            If ValType(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_EnabledTransactions:_Transaction) != "A"
               // Transforma em array
               XmlNode2Arr(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_EnabledTransactions:_Transaction, "_Transaction")
            EndIf

            For I := 1 To Len(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_EnabledTransactions:_Transaction)
               If ValType(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_EnabledTransactions:_Transaction[I]:_Name:Text) != "U" .And. !Empty(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_EnabledTransactions:_Transaction[I]:_Name:Text)
                  cMsg +=  Chr(10) + STR0148 + oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_EnabledTransactions:_Transaction[I]:_Name:Text + ", " //"Mensagem: "
               EndIf

               If ValType(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_EnabledTransactions:_Transaction[I]:_Mode:Text) != "U" .And. !Empty(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_EnabledTransactions:_Transaction[I]:_Mode:Text)
                  cMsg += STR0149 //"Modo: "

                  Do Case
                     Case Upper(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_EnabledTransactions:_Transaction[I]:_Mode:Text) == "SEND_ENABLED"
                        cMsg += STR0150 //"Envio, "
                     Case Upper(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_EnabledTransactions:_Transaction[I]:_Mode:Text) == "RECEIVE_ENABLED"
                        cMsg += STR0151 //"Recebimento, "
                     Case Upper(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_EnabledTransactions:_Transaction[I]:_Mode:Text) == "BOTH_ENABLED"
                        cMsg += STR0152 //"Envio e Recebimento, "
                  EndCase
               EndIf

               If ValType(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_EnabledTransactions:_Transaction[I]:_Version:Text) != "U" .And. !Empty(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_EnabledTransactions:_Transaction[I]:_Version:Text)
                  cMsg += STR0145 + oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_EnabledTransactions:_Transaction[I]:_Version:Text + "." //"Versão: "
               EndIf
            Next I
        Else
             // Se não for array
             If(ValType(oXml:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message) != "A")
                // Transforma em array
                XmlNode2Arr(oXml:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message, "_Message")
             EndIf

             // Percorre o array para obter os erros gerados
             For nCount := 1 To Len(oXml:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message)
                cError += "- "+oXml:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message[nCount]:Text + Chr(10)
             Next nCount

             MsgAlert(STR0153 + Chr(10) + Chr(10) + cError) //"Informativo: "
             lResult := .F.
        EndIf

      Else
         cMsg := STR0154 //"Retorno do webservice inválido!"

         MsgAlert(cMsg)

         lResult := .F.

         cMsg += Chr(10) + Chr(10) + cXML
      EndIf
   Else
      cMsg := STR0155 + AllTrim(cEndereco) + STR0156 + Chr(10) + Chr(10) + AllTrim(GetWSCError()) //"Não foi possível conectar-se no endereço " ". Por favor verifique os parâmetros informados."

      MsgAlert(cMsg)
      lResult := .F.
   EndIf

   AdpLogEAI(2, PadR(" ", 80 - Len(STR0157) / 2, "#") + STR0157 + PadR(" ", (80 - Len(STR0157) / 2) + IIF(80 - Len(STR0157) % 2 == 0, 0, 1), "#")) //"INICIO TESTE CONEXÃO EAI"
   AdpLogEAI(2, cMsg)
   AdpLogEAI(2, PadR(" ", 80 - Len(STR0158) / 2, "#") + STR0158 + PadR(" ", (80 - Len(STR0158) / 2) + IIF(80 - Len(STR0158) % 2 == 0, 0, 1), "#")) //"FINAL TESTE CONEXÃO EAI"
   AdpLogEAI(2, "")
Return lResult

//-------------------------------------------------------------------
/*/{Protheus.doc} GenUUID
Função para gerar um UUID para a mensagem única.

@author  Mateus Gustavo de Freitas e Silva
@version P11
@since   01/12/2013

@return cUUID UUID gerada.
/*/
//-------------------------------------------------------------------
Static Function GenUUID()
   Local cUUID := ""
   Local I     := 1
   Local nTemp := 0

   For I := 1 To 36
      If I == 9 .Or. I == 14 .Or. I == 19 .Or. I == 24
         cUUID += "-"
      Else
         nTemp := Randomize(0, 16)

         If ntemp < 10
            cUUID += Chr(ntemp + 48)
         Else
            cUUID += Chr(ntemp + 55)
         EndIf
      EndIf
   Next I
Return cUUID

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuSX3
Função que atualiza a tabela SX3.

@param   aSX3 Array com os campos a serem criados/atualizados.
@author  Mateus Gustavo de Freitas e Silva
@version P11
@since   18/12/2012

@return lResult Retorna true.
/*/
//-------------------------------------------------------------------
Static Function AtuSX3(aSX3)
   Local lResult := .T.
   Local nI      := 1
   Local nJ      := 1
   Local nK      := 1

   Local aEstrut:= {"X3_ARQUIVO", "X3_ORDEM",   "X3_CAMPO",   "X3_TIPO",    "X3_TAMANHO", "X3_DECIMAL", "X3_TITULO",  "X3_TITSPA",  "X3_TITENG" ,;
              "X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", "X3_PICTURE", "X3_VALID",   "X3_USADO",   "X3_RELACAO", "X3_F3",      "X3_NIVEL"  ,;
              "X3_RESERV",  "X3_CHECK",   "X3_TRIGGER", "X3_PROPRI",  "X3_BROWSE",  "X3_VISUAL",  "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER",;
              "X3_CBOX",    "X3_CBOXSPA", "X3_CBOXENG", "X3_PICTVAR", "X3_WHEN",    "X3_INIBRW",  "X3_GRPSXG",  "X3_FOLDER",  "X3_PYME"}

   CursorWait()

   For nK := 1 To Len(aEmpresas)
      If cEmpAnt != aEmpresas[nK][1]
         RpcClearEnv()
         MsgRun(STR0076 + aEmpresas[nK][1] + STR0077 + aEmpresas[nK][2], STR0078, {|| RpcSetEnv(aEmpresas[nK][1], aEmpresas[nK][2])}) //"Abrindo empresa " " filial " "Aguarde"
         CursorWait()
      EndIf

      For nI := 1 To Len(aSX3)
         If !Empty(aSX3[nI][1])
            If !dbSeek(aSX3[nI, 3])
               lAtu := .T.

               oListDic:Insert(STR0159 + aSX3[nI][1] + STR0160 + aSX3[nI][3], oListDic:Len() + 1) //"Atualizando tabela " " atualizando campo "
               aAdd(aLogUpd, {1, STR0159 + aSX3[nI][1] + STR0160 + aSX3[nI][3]}) //"Atualizando tabela " " atualizando campo "
            Else
               lAtu := .F.

               oListDic:Insert(STR0159 + aSX3[nI][1] + STR0161 + aSX3[nI][3], oListDic:Len() + 1) //"Atualizando tabela " " criando campo "
               aAdd(1, {.T., STR0159 + aSX3[nI][1] + STR0161 + aSX3[nI][3]}) //"Atualizando tabela " " criando campo "
            EndIf

            RecLock("SX3", lAtu)

            For nJ := 1 To Len(aSX3[nI])
               If FieldPos(aEstrut[nJ]) > 0 .And. aSX3[nI, nJ] != NIL
                  FieldPut(FieldPos(aEstrut[nJ]), aSX3[nI, nJ])
               EndIf
            Next nJ

            SX3->(MsUnLock())
         EndIf
      Next nI
   Next K

   If cEmpAnt != aEmpresas[1][1]
      RpcClearEnv()
      MsgRun(STR0076 + aEmpresas[1][1] + STR0077 + aEmpresas[1][2], STR0078, {|| RpcSetEnv(aEmpresas[1][1], aEmpresas[1][2])}) //"Abrindo empresa " " filial " "Aguarde"
      CursorWait()
   EndIf

   CursorArrow()
Return lResult

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadEmpr
Função que retorna as empresas cadastradas no sistema.

@author  Mateus Gustavo de Freitas e Silva
@version P11
@since   18/12/2012

@return aEmpresas Array com as empresas cadastradas.
/*/
//-------------------------------------------------------------------
Static Function LoadEmpr()
   Local aEmpresas := {}
   Local aTemp     := {}
   Local cEmpresa  := ""
   Local nI        := 1

   Set Deleted On
   aTemp := FWAllGrpCompany()

   For nI := 1 To Len(aTemp)
      aAdd(aEmpresas, {aTemp[nI], FWAllFilial(Nil, NIl, aTemp[nI], .F.)[1]})
   Next nI

/*   dbSelectArea("SM0")
   //Ignora Registros Deletados ...
   Set Deleted On
   DbSetIndex("SIGAMAT.IND")
   SM0->(dbGotop())

   While !SM0->(Eof())
      If cEmpresa != SM0->M0_CODIGO
         aAdd(aEmpresas, {SM0->M0_CODIGO, SM0->M0_CODFIL})
         cEmpresa := SM0->M0_CODIGO
      EndIf

      SM0->(dbSkip())
   EndDo*/
Return aEmpresas