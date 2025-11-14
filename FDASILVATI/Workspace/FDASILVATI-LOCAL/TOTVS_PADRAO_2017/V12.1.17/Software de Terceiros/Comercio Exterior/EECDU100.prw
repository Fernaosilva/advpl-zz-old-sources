#INCLUDE 'TOTVS.CH'
#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#Include 'EECDU100.ch'
#Include 'topconn.ch'

/*/{Protheus.doc} EECDU100
   (rotina para histórico e controle da geração e transmissão da DUE)
   @type  Function
   @author Miguel Prado Gontijo
   @since 28/03/2018
   @version 1
   @param param, param_type, param_descr
   @return returno,return_type, return_description
   @example
   (examples)
   #@see (lINCLUDEinks_or_references) 'TOTVS.CH'
   /*/
Function EECDU100()
 
Local aArea         := GetArea()
Local aAreaEK0	    := EK0->(GetArea())
Local cFiltro       := iif( IsInCallStack("EECAE100") , "EK0_FILIAL+EK0_PROCES == EEC->EEC_FILIAL+EEC->EEC_PREEMB" , "" )

Private oBrowse
Private lFlagdue3   := AvFlags("DU-E3")
Private cTitulo     := OemToAnsi(STR0001) //"Transmissão DUE"
Private aRotina     := MenuDef()

   //Instânciando FWMBrowse - Somente com dicionário de dados
   oBrowse := FWMBrowse():New()
   oBrowse:setmenudef("EECDU100")
   //oBrowse:AddFilter("Embarque",cFiltro)
   oBrowse:SetFilterDefault( cFiltro )
    
   //Setando a tabela de cadastro de Autor/Interprete
   oBrowse:SetAlias("EK0")

   //Setando a descrição da rotina
   oBrowse:SetDescription(cTitulo)
   
    //Legendas
   oBrowse:AddLegend( "EK0->EK0_STATUS == '1'", "BR_AMARELO",    STR0002 ) // "Aguardando transmissão"
   oBrowse:AddLegend( "EK0->EK0_STATUS == '2'", "BR_VERDE",      STR0003 ) // "Transmitido com sucesso"
   oBrowse:AddLegend( "EK0->EK0_STATUS == '3'", "BR_VERMELHO",   STR0004 ) // "Falha na transmissão"

   //Ativa a Browse
   oBrowse:Activate()

RestArea(aAreaEK0)
RestArea( aArea )

Return
/*---------------------------------------------------------------------*
 | Func:  MenuDef                                                      |
 | Autor: Miguel Gontijo                                               |
 | Data:  28/03/2018                                                   |
 | Desc:  Menu com as rotinas                                          |
 | Obs.:  /                                                            |
 *---------------------------------------------------------------------*/
Static Function MenuDef()
    Local aRot := {}

    ADD OPTION aRot TITLE 'Visualizar' ACTION 'VIEWDEF.EECDU100' OPERATION MODEL_OPERATION_VIEW   ACCESS 0 //OPERATION 1
    ADD OPTION aRot TITLE 'Legenda'    ACTION 'LegEK0()'         OPERATION 6                      ACCESS 0 //OPERATION X
    ADD OPTION aRot TITLE 'Gerar Declaração' ACTION 'GeraDecl()' OPERATION MODEL_OPERATION_INSERT ACCESS 0 //OPERATION X
    ADD OPTION aRot TITLE 'Transmitir'    ACTION 'DUETransmit()' OPERATION 6                      ACCESS 0 //OPERATION X
    ADD OPTION aRot TITLE 'Excluir'    ACTION 'VIEWDEF.EECDU100' OPERATION MODEL_OPERATION_DELETE ACCESS 0 //OPERATION 5
    //ADD OPTION aRot TITLE 'Incluir'    ACTION 'VIEWDEF.EECDU100' OPERATION MODEL_OPERATION_INSERT ACCESS 0 //OPERATION 3
    //ADD OPTION aRot TITLE 'Alterar'    ACTION 'VIEWDEF.EECDU100' OPERATION MODEL_OPERATION_UPDATE ACCESS 0 //OPERATION 4

Return aRot
/*---------------------------------------------------------------------*
 | Func:  LegEK0                                                      |
 | Autor: Miguel Gontijo                                               |
 | Data:  28/03/2018                                                   |
 | Desc:  Legendas                                                     |
 | Obs.:  /                                                            |
 *---------------------------------------------------------------------*/
Function LegEK0()
Local _aLegenda := {}

_aLegenda := {{'BR_AMARELO', STR0002 },; // 'Aguardando transmissão'
               {'BR_VERDE', STR0003 },; // 'Transmitido com sucesso'
               {'BR_VERMELHO', STR0004 }} // 'Falha na transmissão'

BrwLegenda( "Status", "Legenda", _aLegenda)

Return .t.
/*---------------------------------------------------------------------*
 | Func:  ModelDef                                                     |
 | Autor: Miguel Gontijo                                               |
 | Data:  28/03/2018                                                   |
 | Desc:  Criação do modelo de dados MVC                               |
 | Obs.:  /                                                            |
 *---------------------------------------------------------------------*/
 Static Function ModelDef()

    //Criação do objeto do modelo de dados
    Local oModel := Nil
    Local bPost := { |o| DU100VALID(o) }

    //Criação da estrutura de dados utilizada na interface
    Local oStEK0 := FWFormStruct(1, "EK0")
    Local oStEK1 := FWFormStruct(1, "EK1")
    Local oStEK2 := FWFormStruct(1, "EK2")
    Local oStEK3 := FWFormStruct(1, "EK3")
    Local oStEK4 := FWFormStruct(1, "EK4")

    aRelEK1 := {{"EK1_FILIAL","EK0_FILIAL"},;
                {"EK1_PROCES","EK0_PROCES"},;
                {"EK1_NUMSEQ","EK0_NUMSEQ"}}

    aRelEK2 := {{"EK2_FILIAL","EK1_FILIAL"},;
                {"EK2_PROCES","EK1_PROCES"},;
                {"EK2_NUMSEQ","EK1_NUMSEQ"}}

    aRelEK3 := {{"EK3_FILIAL","EK2_FILIAL"},;
                {"EK3_PROCES","EK2_PROCES"},;
                {"EK3_NUMSEQ","EK2_NUMSEQ"}}

    aRelEK4 := {{"EK4_FILIAL","EK2_FILIAL"},;
                {"EK4_PROCES","EK2_PROCES"},;
                {"EK4_NUMSEQ","EK2_NUMSEQ"}}

    //Instanciando o modelo, não é recomendado colocar nome da user function (por causa do u_), respeitando 10 caracteres
    oModel := MPFormModel():New("EECDU100",/*bPre*/, bPost ,/*bCommit*/,/*bCancel*/)
     
    //Atribuindo formulários para o modelo
    oModel:AddFields("EK0MASTER",/*cOwner*/ ,oStEK0 )

    //Setando a chave primária da rotina
    oModel:SetPrimaryKey({'EK0_FILIAL','EK0_PROCES','EK0_NUMSEQ'})

    oModel:AddFields("EK1DETAIL","EK0MASTER",oStEK1 )
    oModel:AddGrid(  "EK2DETAIL","EK1DETAIL",oStEK2 )
    oModel:AddGrid(  "EK3DETAIL","EK2DETAIL",oStEK3 )
    oModel:AddGrid(  "EK4DETAIL","EK2DETAIL",oStEK4 )
        
    oModel:SetRelation("EK1DETAIL",aRelEK1, EK1->(IndexKey(1)))
    oModel:SetRelation("EK2DETAIL",aRelEK2, EK2->(IndexKey(1)))
    oModel:SetRelation("EK3DETAIL",aRelEK3, EK3->(IndexKey(1)))
    oModel:SetRelation("EK4DETAIL",aRelEK4, EK4->(IndexKey(1)))

    //Adicionando descrição ao modelo
    oModel:SetDescription(cTitulo)
     
    //Setando a descrição do formulário
    oModel:GetModel("EK0MASTER"):SetDescription(cTitulo)
    oModel:GetModel("EK1DETAIL"):SetDescription("Capa Embarque")
    oModel:GetModel("EK2DETAIL"):SetDescription("Itens Embarque / Itens NF")
    oModel:GetModel("EK3DETAIL"):SetDescription("NFs de Saída")
    oModel:GetModel("EK4DETAIL"):SetDescription("NFs de Entrada")

Return oModel
/*---------------------------------------------------------------------*
 | Func:  ViewDef                                                      |
 | Autor: Miguel Gontijo                                               |
 | Data:  28/03/2018                                                   |
 | Desc:  Criação da visão MVC                                         |
 | Obs.:  /                                                            |
 *---------------------------------------------------------------------*/
Static Function ViewDef()

    //Criação do objeto do modelo de dados da Interface
    Local oModel := FWLoadModel("EECDU100")
     
    //Criação da estrutura de dados utilizada na interface
    Local oStEK0 := FWFormStruct(2, "EK0")  //pode se usar um terceiro parâmetro para filtrar os campos exibidos { |cCampo| cCampo $ 'EK0_NOME|EK0_DTAFAL|'}
    Local oStEK1 := FWFormStruct(2, "EK1")  //, {|x| x $ "EK1_PROCES|EK1_NUMSEQ|EK1_TIPDUE|EK1_NRODUE|EK1_URFDSP|EK1_RECALF|EK1_EMFRRC|EK1_FOREXP"} )
    Local oStEK2 := FWFormStruct(2, "EK2")
    Local oStEK3 := FWFormStruct(2, "EK3")
    Local oStEK4 := FWFormStruct(2, "EK4")

    //Criando oView como nulo
    Local oView := Nil
 
    //Criando a view que será o retorno da função e setando o modelo da rotina
    oView := FWFormView():New()
    oView:SetModel(oModel)
     
    //Atribuindo formulários para interface
    oView:AddField("VIEW_EK0", oStEK0, "EK0MASTER")
    oView:AddField("VIEW_EK1", oStEK1, "EK1DETAIL")
    oView:AddGrid( "VIEW_EK2", oStEK2, "EK2DETAIL")
    oView:AddGrid( "VIEW_EK3", oStEK3, "EK3DETAIL")
    oView:AddGrid( "VIEW_EK4", oStEK4, "EK4DETAIL")

    //FOLDERR PARA CAPA E ITENS EMBARQUE, NFS ENTRADA E SAIDA
    oView:CreateFolder( 'EK0FOLDER') //, 'TELA')

    oView:AddSheet('EK0FOLDER',"DUE","Histórico Due")
    oView:CreateHorizontalBox( 'BOXEK0', 100, , , 'EK0FOLDER', 'DUE')

    // ADCIONA A ABA PARA A EK1 E EK2
    oView:AddSheet('EK0FOLDER',"EMB","Processo Embarque")
    oView:CreateHorizontalBox( 'BOXEK1', 50, , , 'EK0FOLDER', 'EMB')
    oView:CreateHorizontalBox( 'BOXEK2', 50, , , 'EK0FOLDER', 'EMB')

    // ADCIONA A ABA PARA A EK3 E EK4
    oView:AddSheet('EK0FOLDER',"NFS","Notas Fiscais")
    oView:CreateHorizontalBox( 'BOXEK3', 50, , , 'EK0FOLDER', 'NFS')
    oView:CreateHorizontalBox( 'BOXEK4', 50, , , 'EK0FOLDER', 'NFS')

    oView:SetOwnerView("VIEW_EK0","BOXEK0")
    oView:SetOwnerView("VIEW_EK1","BOXEK1")
    oView:SetOwnerView("VIEW_EK2","BOXEK2")
    oView:SetOwnerView("VIEW_EK3","BOXEK3")
    oView:SetOwnerView("VIEW_EK4","BOXEK4")

    oModel:GetModel("EK0MASTER"):SetDescription(cTitulo)
    oModel:GetModel("EK1DETAIL"):SetDescription("Capa Embarque")
    oModel:GetModel("EK2DETAIL"):SetDescription("Itens Embarque / Itens NF")
    oModel:GetModel("EK3DETAIL"):SetDescription("NFs de Saída")
    oModel:GetModel("EK4DETAIL"):SetDescription("NFs de Entrada")

    oView:EnableTitleView('VIEW_EK0', cTitulo )
    oView:EnableTitleView('VIEW_EK1', "Capa Embarque")
    oView:EnableTitleView('VIEW_EK2', "Itens Embarque / Itens NF")
    oView:EnableTitleView('VIEW_EK3', "NFs de Saída")
    oView:EnableTitleView('VIEW_EK4', "NFs de Entrada")

Return oView
/*---------------------------------------------------------------------*
 | Func:  GeraDecl                                                     |
 | Autor: Miguel Gontijo                                               |
 | Data:  28/03/2018                                                   |
 | Desc:  Tela para selecionar um processo e gerar a declaração        |
 | Obs.:  /                                                            |
 *---------------------------------------------------------------------*/
Function GeraDecl()
   Local aAreaEEC	:= EEC->(GetArea())
   Local oDlg, oPanel, oGet
   Local nAlt, nLarg, nOpca := 0

   Private cProcess := space(TamSX3("EEC_PREEMB")[1])

      //Define a janela do Browse
      nAlt  := 300
      nLarg := 400
      oDlg = TDialog():New(0, 0, nAlt, nLarg ,cTitulo,,,,,,,,,.T.)
         nLin  := 5
         nCol  := 5
         nAlt  := 140
         nLarg := 193
			lLowered := .F.
			lRaised	:= .T.
         oPanel:= tPanel():New(nLin,nCol,,oDlg,,,,,/*CLR_GRAY*/,nLarg,nAlt,lLowered,lRaised)

            nAlt  := 040
            nLarg := 180
            oSay:= TSay():New(nLin,nCol,{|| STR0005 },oPanel,,,,,,.T.,,,nLarg,nAlt) // 'Selecione o processo de exportação para o qual deseja gerar a declaração.'
            oSay:enable()

            nLin  := 050
            nCol  := 030
            nAlt  := 011
            nLarg := 100
            @ nlin,nCol MSGET oGet VAR cProcess SIZE nLarg,nAlt PIXEL HASBUTTON OF oPanel F3 "EEC" ;
            VALID ( iif( nOpca == 1 , naovazio(cProcess) .and. EEC->( dbsetorder(1) , msseek( xFilial("EEC") + cProcess ) ), .T. )) ;
            WHEN .T. PICTURE "@!" 

            nLin  := 100
            nCol  := 030
            nAlt  := 020
            nLarg := 060
            oTButton := TButton():New( nLin, nCol, "Gerar Declaração", oPanel,{|| nOpca := 1,oDlg:End() }, nLarg,nAlt,,,.F.,.T.,.F.,,.F.,,,.F. )
            oTButton := TButton():New( nLin, nCol + 070, "Cancela"   , oPanel,{|| nOpca := 0,oDlg:End(),oBrowse:Refresh(.T.) }, nLarg,nAlt,,,.F.,.T.,.F.,,.F.,,,.F. )

      oPanel:align := CONTROL_ALIGN_ALLCLIENT
      oDlg:Activate(,,,.T.)

   If nOpca == 1
      EEC->( dbsetorder(1) , msseek( xFilial("EEC") + cProcess ) )
      EECDU400()

        // PONTO DE ENTRADA PADRÃO ROTINA
        If EasyEntryPoint("EECDU100")
            ExecBlock("EECDU100",.f.,.f.,"OK_DUE")
        EndIf
    endif

restarea(aAreaEEC)
Return
/*---------------------------------------------------------------------*
 | Func:  DU100VALID                                                   |
 | Autor: Miguel Gontijo                                               |
 | Data:  28/03/2018                                                   |
 | Desc:  Validação para deletar a linha                               |
 | Obs.:  /                                                            |
 *---------------------------------------------------------------------*/
Static Function DU100VALID(oModel)
Local lRet := .T.
Local nOperation := oModel:GetOperation()

If nOperation == 5 .and. EK0->EK0_STATUS <> "1"
   Help( ,, 'HELP',cTitulo, STR0006 , 1, 0) // "Não é permitido exclusão de declarações já transmitidas."
   lRet := .F.
EndIf

return lRet
/*---------------------------------------------------------------------*
 | Func:  EECDU100GRV                                                  |
 | Autor: Miguel Gontijo                                               |
 | Data:  28/03/2018                                                   |
 | Desc:  Função para gravar na tabela EK0 chamada na geração e        |
 | transmissão dos XMLs da DUE                                         |
 | Obs.:  /                                                            |
 *---------------------------------------------------------------------*/
Function EECDU100GRV( nOpt, cFil , cProcesso, cSeq , __cUserID , dDataBase, cBuffer , cMsg )

    begin transaction
        If nOpt == 1 // geração do xml
            // busca próxima sequencia do histórico
            cSeq    := xSeqEK0()
            // Grava a capa do histórico
            reclock("EK0",.T.)
            EK0->EK0_STATUS   := "1"
            EK0->EK0_FILIAL   := cFil
            EK0->EK0_PROCES   := cProcesso
            EK0->EK0_USER     := __cUserID
            EK0->EK0_DATA     := dDataBase
            EK0->EK0_TRANSM   := cBuffer
            EK0->EK0_NUMSEQ   := cSeq
            EK0->( msunlock() )
            
            // FUNÇÃO PARA GRAVAR AS EK'S FILHAS
            GerEKs()
            
            // gera o xml de espelho
            cBuffer := EasyExecAHU("DUE3") // GERA XML DUE VERSÃO 3

            if !empty(cBuffer)
                reclock("EK0",.F.)
                EK0->EK0_TRANSM   := cBuffer
                EK0->( msunlock() )
            endif

        elseif nOpt == 2 // pega o retorno do envio
            EK0->( reclock("EK0"),.F.)
            EK0->EK0_STATUS   := "2"
            EK0->EK0_RECEBI   := cBuffer
            EK0->EK0_MESAGE   := cMsg
            EK0->( msunlock() )

        elseif nOpt == 3 // grava a msg de falha
            EK0->( reclock("EK0"),.F.)
            EK0->EK0_STATUS   := "3"
            EK0->EK0_MESAGE   := cMsg
            EK0->( msunlock() )
            
        endif
    end transaction

Return 
/*---------------------------------------------------------------------*
 | Func:  xSeqEK0                                                      |
 | Autor: Miguel Gontijo                                               |
 | Data:  28/03/2018                                                   |
 | Desc:  retorna o próximo sequencial do histórico due                |
 | Obs.:  /                                                            |
 *---------------------------------------------------------------------*/
Function xSeqEK0()
Local aAreaEK0 := EK0->(GetArea())
Local cSeq     := "001"
Local cQry     := ""

If TcSrvType()<>"AS/400"

    cQry += "SELECT MAX(EK0_NUMSEQ) EK0_NUMSEQ " + CRLF
    cQry += "FROM "+RetSQLName("EK0")+" " + CRLF
    cQry += "WHERE EK0_FILIAL   = '"+EEC->EEC_FILIAL +"' " + CRLF
    cQry += "AND EK0_PROCES     = '"+EEC->EEC_PREEMB+"' " + CRLF
    cQry += "AND D_E_L_E_T_ <> '*'"

    if Select( "TMPEK0" ) > 0
        TMPEK0->( dbclosearea() )
    endif

    DBUseArea(.T., "TOPCONN" , TCGenQry(,, cQry), "TMPEK0", .T., .T.) 
    iif( TMPEK0->(!EOF()) , cSeq := Soma1(TMPEK0->EK0_NUMSEQ) , cSeq )

else

    EK0->( dbsetorder(1) , MsSeek( EEC->EEC_FILIAL + EEC->EEC_PREEMB) )
    cXPreemb := EEC->EEC_FILIAL + EEC->EEC_PREEMB
    While EK0->(!EOF()) .and. EK0->EK0_FILIAL + EK0->EK0_PROCES == cXPreemb
        cSeq := Soma1(EK0->EK0_NUMSEQ)
        EK0->(dbskip())
    EndDo

endif

restarea(aAreaEK0)
Return cSeq
/*---------------------------------------------------------------------*
 | Func:  DUETransmit                                                  |
 | Autor: Miguel Gontijo                                               |
 | Data:  28/03/2018                                                   |
 | Desc:  Função para geração do arquivo e transmissão dos XMLs da DUE |
 | Obs.:  /                                                            |
 *---------------------------------------------------------------------*/
Function DUETransmit()
Local aAreaEEC := EEC->(GetArea())

If msgyesno( STR0007 ,cTitulo) // "Deseja transmitir esta Declaração Única de Exportação?"
    IF VldDUETrmt(EK0->EK0_FILIAL , EK0->EK0_PROCES)
        Help( ,, 'HELP',cTitulo, "Já foi realizado uma transmissão para uma sequência acima do processo " + Alltrim(EK0->EK0_PROCES) , 1, 0)
    else
        If EEC->( dbsetorder(1), msseek( EK0->EK0_FILIAL + EK0->EK0_PROCES ) )
            cBuffer := EK0->EK0_TRANSM
            cBuffer := EncodeUTF8(cBuffer)
            cBuffer := StrTran(cBuffer,"&","e")
            GerXMLDue(cBuffer)
            DU400GrvStatus() //Atualzia o status da DUE na tabela EEC
        else
            Help( ,, 'HELP',cTitulo, STR0008 + Alltrim(EK0->EK0_PROCES) , 1, 0) // "Não foi encontrado o processo: "
        endif
    endif
endif

RestArea(aAreaEEC)
Return
/*---------------------------------------------------------------------*
 | Func:  VldDUETrmt                                                  |
 | Autor: Miguel Gontijo                                               |
 | Data:  28/03/2018                                                   |
 | Desc:  Função para verificar se o processo tem transmissão finalziada DUE |
 | Obs.:  /                                                            |
 *---------------------------------------------------------------------*/
Function VldDUETrmt(cFil,cPreemb)
    Local aAreaEK0  := EK0->(getarea())
    Local lRet := .F.
        EK0->( dbsetorder(1) , MsSeek( cFil+cPreemb ) )
        cSeq := EK0->EK0_NUMSEQ
        While EK0->(!EOF()) .AND. EK0->EK0_PROCES == cPreemb
            If EK0->EK0_STATUS == "2"
                lRet := .t.
            endif
            if lRet .and. cSeq < EK0->EK0_NUMSEQ .and. aAreaEK0[3] == EK0->(recno())
                lRet := .f.
            elseif !lRet .and. cSeq < EK0->EK0_NUMSEQ .and. aAreaEK0[3] <> EK0->(recno())
                lRet := .t.
            endif
            cSeq := EK0->EK0_NUMSEQ
            EK0->(dbskip())
        EndDo
    restarea(aAreaEK0)
Return lRet
/*---------------------------------------------------------------------*
 | Func:  VldSttDUE                                                  |
 | Autor: Miguel Gontijo                                               |
 | Data:  28/03/2018                                                   |
 | Desc:  Função para verificar se o ultimo item do processo foi transmitido |
 | Obs.:  /                                                            |
 *---------------------------------------------------------------------*/
Function VldSttDUE(cFil,cPreemb)
Local aAreaEK0  := EK0->(getarea())
Local cQry := ""
Local lRet := .F.

If TcSrvType()<>"AS/400"
    cQry += "SELECT EK0_FILIAL,EK0_PROCES,EK0_NUMSEQ,EK0_STATUS " + CRLF
    cQry += "FROM "+RetSQLName("EK0")+" " + CRLF
    cQry += "WHERE EK0_FILIAL = '"+cFil+"' " + CRLF
    cQry += "AND EK0_PROCES = '"+cPreemb+"' " + CRLF
    cQry += "AND D_E_L_E_T_<>'*'" + CRLF
//    cQry += "AND EK0_STATUS <> '2'" + CRLF
    cQry += "ORDER BY EK0_PROCES, EK0_NUMSEQ DESC"

    if Select( "TMPEK0" ) > 0
        TMPEK0->( dbclosearea() )
    endif

    DBUseArea(.T., "TOPCONN" , TCGenQry(,, cQry), "TMPEK0", .T., .T.) 

    iif( TMPEK0->(!EOF()) .and. TMPEK0->EK0_STATUS <> "2" , lRet:= .T. , lRet )
else
    
    EK0->( dbsetorder(1) , MsSeek( EEC->EEC_FILIAL + EEC->EEC_PREEMB) )
    While EK0->(!EOF()) .and. EK0->EK0_PROCES == cPreemb
        nRecnoEK0 := EK0->(recno())
        EK0->(dbskip())
    EndDo
    EK0->(dbgoto(nRecnoEK0))
    iif( EK0->EK0_STATUS <> "2" , lRet:= .T. , lRet )

endif

restarea(aAreaEK0)
Return lRet

/*-------------------------------------------------------------------------*
 | Func:  GerEKs                                                           |
 | Autor: Miguel Gontijo                                                   |
 | Data:  28/03/2018                                                       |
 | Desc:  Grava as ek's com os dados a serem enviados no xml para histórico|
 | Obs.:  /                                                                |
 *------------------------------------------------------------------------*/
Function GerEKs()
Local aAreaEE9 := EE9->(GetArea())
Local aAreaEEM := EEM->(GetArea())
Local aAreaEES := EES->(GetArea())
Local aAreaEEY := EEY->(GetArea())
Local aAreaSA1 := SA1->(GetArea())
Local aAreaSA2 := SA2->(GetArea())
Local acodMoeda := {} 
Local cPaisOriPrc := ""
Local cPaisDstPrc := ""
Local lSemNota := .T. 
Local lEE9NFPOS:= .F. //Utilizada para veroficara se posicionou o item da EE9 referente ao item da NF (EES)
Local lSF1NFPOS:= .T.
Local cChaveEEM := xFilial("EEM")+EEC->EEC_PREEMB+AvKey('N',"EEM_TIPOCA")
 
     SA2->( dbsetorder(1) , msseek( xFilial("SA2")+EEC->EEC_FORN+EEC->EEC_FOLOJA ) )
          cPaisOriPrc := GetAdvFVal("SYA","YA_PAISDUE",xFilial("SYA")+SA2->A2_PAIS ,1,"",.T.)
     SA1->( dbsetorder(1) , msseek( xFilial("SA1")+EEC->EEC_IMPORT+EEC->EEC_IMLOJA ) )
          cPaisDstPrc := GetAdvFVal("SYA","YA_PAISDUE",xFilial("SYA")+SA1->A1_PAIS ,1,"",.T.)

     If EEM->( DbSetOrder(1) , msseek( cChaveEEM ))
          lSemNota := .F. 
     EndIf 

     reclock("EK1",.T.)
     EK1->EK1_FILIAL := EK0->EK0_FILIAL
     EK1->EK1_PROCES := EK0->EK0_PROCES
     EK1->EK1_NUMSEQ := EK0->EK0_NUMSEQ

     EK1->EK1_TIPDUE := iif( lSemNota , "2" , "1" ) //Tem NF? 1=Sim; 2=Não
     EK1->EK1_NRODUE := EEC->EEC_NRODUE
     EK1->EK1_URFDSP := EEC->EEC_URFDSP

     EK1->EK1_RECALF := EEC->EEC_RECALF
     EK1->EK1_EMFRRC := EEC->EEC_EMFRRC

     EK1->EK1_FOREXP := EEC->EEC_FOREXP
     EK1->EK1_DESFOR := GetAdvFVal( "EVN", "EVN_DESCRI" , xFilial("EVN")+EEC->EEC_FOREXP+"CUS" , 1, "" , .T. )
     EK1->EK1_OBSFOR := EEC->EEC_OBSFOR

     EK1->EK1_SITESP := EEC->EEC_SITESP
     EK1->EK1_DESSIT := GetAdvFVal( "EVN", "EVN_DESCRI" , xFilial("EVN")+EEC->EEC_SITESP+"AHZ" , 1, "" , .T. )
     EK1->EK1_OBSSIT := EEC->EEC_OBSSIT

     EK1->EK1_ESPTRA := EEC->EEC_ESPTRA
     EK1->EK1_DESTRA := GetAdvFVal( "EVN", "EVN_DESCRI" , xFilial("EVN")+EEC->EEC_ESPTRA+"TRA" , 1, "" , .T. )
     EK1->EK1_OBSTRA := EEC->EEC_OBSTRA

     EK1->EK1_MOTDIS := EEC->EEC_MOTDIS
     EK1->EK1_DESDIS := GetAdvFVal( "EVN", "EVN_DESCRI" , xFilial("EVN")+EEC->EEC_MOTDIS+"ACG" , 1, "" , .T. )

     aCodMoeda := DU400ChgMd(Alltrim(EEC->EEC_MOEDA)) 
     EK1->EK1_MOEDA := acodMoeda[2]

     EK1->EK1_FORN   := SA2->A2_COD
     EK1->EK1_FOLOJA := SA2->A2_LOJA
     EK1->EK1_FORNDE := SA2->A2_NOME
     EK1->EK1_CGC    := SA2->A2_CGC
     EK1->EK1_PAISDU := cPaisOriPrc
     EK1->EK1_FOREST := SA2->A2_EST
     EK1->EK1_FOREND := SA2->A2_END

     EK1->EK1_NRORUC := EEC->EEC_NRORUC
     EK1->EK1_INCOTE := EEC->EEC_INCOTE

     EK1->EK1_IMPORT := SA1->A1_COD
     EK1->EK1_IMLOJA := SA1->A1_LOJA
     EK1->EK1_IMPODE := SA1->A1_NOME
     EK1->EK1_PAISIM := cPaisDstPrc
     EK1->EK1_ENDIMP := SA1->A1_END

     EK1->EK1_ENQCOD := EEC->EEC_ENQCOD
     EK1->EK1_ENQCO1 := EEC->EEC_ENQCO1
     EK1->EK1_ENQCO2 := EEC->EEC_ENQCO2
     EK1->EK1_ENQCO3 := EEC->EEC_ENQCO3
     EK1->(msunlock())
    If lSemNota
        EE9->( DbSetOrder(3) , msseek( xFilial("EE9")+EEC->EEC_PREEMB))
        While EE9->(!Eof()) .And. EE9->(EE9_FILIAL+EE9_PREEMB) == EEC->(EEC_FILIAL+EEC_PREEMB)
            reclock("EK2",.T.)
            EK2->EK2_FILIAL := EK0->EK0_FILIAL
            EK2->EK2_PROCES := EK0->EK0_PROCES
            EK2->EK2_NUMSEQ := EK0->EK0_NUMSEQ
            EK2->EK2_SEQUEN := EE9->EE9_SEQUEN
            EK2->EK2_SEQEMB := EE9->EE9_SEQEMB
            EK2->EK2_COD_I  := EE9->EE9_COD_I
            EK2->EK2_SLDINI := EE9->EE9_SLDINI
            EK2->EK2_PRCTOT := EE9->EE9_PRCTOT
            EK2->EK2_PRCINC := EE9->EE9_PRCINC
            EK2->EK2_ATOCON := EE9->EE9_ATOCON
            EK2->EK2_PCARGA := EE9->EE9_PCARGA
            EK2->EK2_OBSPCA := EE9->EE9_OBSPCA
            EK2->EK2_PERCOM := EE9->EE9_PERCOM
            EK2->EK2_LPCO   := EE9->EE9_LPCO
            EK2->EK2_PEDIDO := EE9->EE9_PEDIDO
            EK2->EK2_VM_DES := MSMM(EE9->EE9_DESC,AVSX3("EE9_VM_DES",3))
            EK2->EK2_POSIPI := EE9->EE9_POSIPI
            EK2->EK2_UNIDAD := EE9->EE9_UNIDAD
            EK2->EK2_UNPES  := EE9->EE9_UNPES
            EK2->(msunlock())

            EE9->(dbSkip())
        End
    Else
        if EEM->( DbSetOrder(1) , msseek( cChaveEEM ))
            While EEM->(!EOF()) .AND. cChaveEEM == EEM->(EEM_FILIAL + EEM_PREEMB + EEM->EEM_TIPOCA)
                //Grava capa da Nota Fiscal - EEM
                RecLock("EK3",.T.)
                EK3->EK3_FILIAL := EK0->EK0_FILIAL
                EK3->EK3_PROCES := EK0->EK0_PROCES
                EK3->EK3_NUMSEQ := EK0->EK0_NUMSEQ
                EK3->EK3_TIPOCA := EEM->EEM_TIPOCA
                EK3->EK3_NRNF   := EEM->EEM_NRNF
                EK3->EK3_SERIE  := EEM->EEM_SERIE
                EK3->EK3_DTNF   := EEM->EEM_DTNF

                EK3->EK3_CODEMI := SA1->A1_COD
                EK3->EK3_LOJEMI := SA1->A1_LOJA
                EK3->EK3_CGC    := SA1->A1_CGC
                EK3->EK3_CHVNFE := EEM->EEM_CHVNFE
                EK3->(msunlock())

                //Grava itens da Nota Fiscal - EES
                cChaveEES := xFilial("EES")+AvKey(EEC->EEC_PREEMB,"EES_PREEMB") +AvKey(EEM->EEM_NRNF,"EES_NRNF")+AvKey(EEM->EEM_SERIE,"EES_SERIE")
                if EES->( dbsetorder(1) , msseek( cChaveEES ))
                    While EES->(!EOF()) .AND. cChaveEES == EES->(EES_FILIAL + EES_PREEMB + EES_NRNF + EES_SERIE)

                        lEE9NFPOS := PosEE9ItNF(xFilial("EE9")+EES->EES_PREEMB+EES->EES_PEDIDO+EES->EES_SEQUEN, EES->EES_NRNF, EES->EES_SERIE) //Posiciona o item da EE9 referente ao item da EES

                        RecLock("EK2",.T.)
                        EK2->EK2_FILIAL := EES->EES_FILIAL
                        EK2->EK2_PROCES := EES->EES_PREEMB
                        EK2->EK2_NUMSEQ := EK0->EK0_NUMSEQ
                        EK2->EK2_SEQUEN := EES->EES_SEQUEN
                        EK2->EK2_COD_I  := EES->EES_COD_I
                        EK2->EK2_SLDINI := EES->EES_QTDE
                        EK2->EK2_PRCTOT := EES->EES_VLNFM
                        EK2->EK2_PRCINC := EES->EES_VLMERM
                        EK2->EK2_FATSEQ := EES->EES_FATSEQ
                        EK2->EK2_PEDIDO := EES->EES_PEDIDO
                        EK2->EK2_NRNF   := EES->EES_NRNF
                        EK2->EK2_SERIE  := EES->EES_SERIE
                        If lEE9NFPOS
                            EK2->EK2_SEQEMB := EE9->EE9_SEQEMB
                            EK2->EK2_ATOCON := EE9->EE9_ATOCON
                            EK2->EK2_PCARGA := EE9->EE9_PCARGA
                            EK2->EK2_OBSPCA := EE9->EE9_OBSPCA
                            EK2->EK2_PERCOM := EE9->EE9_PERCOM
                            EK2->EK2_LPCO   := EE9->EE9_LPCO
                            EK2->EK2_VM_DES := MSMM(EE9->EE9_DESC,AVSX3("EE9_VM_DES",3))
                            EK2->EK2_POSIPI := EE9->EE9_POSIPI
                            EK2->EK2_UNIDAD := EE9->EE9_UNIDAD
                            EK2->EK2_UNPES  := EE9->EE9_UNPES
                        EndIf
                        EK2->(MsUnlock())

                        EES->(dbSkip())
                    End
                
                EndIf

                EEM->(dbSkip())
            End
        EndIf
        // 1 - EYY_FILIAL+EYY_PREEMB+EYY_SEQEMB+EYY_NFSAI+EYY_SERSAI+EYY_D1ITEM
        // 3 - EYY_FILIAL+EYY_PREEMB+EYY_PEDIDO+EYY_SEQUEN+EYY_NFSAI+EYY_SERSAI+EYY_SQFNFS
        cChaveEYY := xFilial("EYY")+EEC->EEC_PREEMB //+AvKey(EE9->EE9_NF,"EYY_NFSAI")+AvKey(EE9->EE9_SERIE,"EYY_SERSAI") 
        if EYY->( dbsetorder(1) , msseek( cChaveEYY ))
            While EYY->( !Eof() ) .AND. cChaveEYY == EYY->(EYY_FILIAL+EYY_PREEMB) //+EYY_NFSAI+EYY_SERSAI)
                // 1- F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO
                If !Empty(EYY->EYY_NFENT) .And. !Empty(EYY->EYY_SERENT) .And. !Empty(EYY->EYY_CHVNFE) .And. !Empty(EYY->EYY_D1ITEM)

                    lSF1NFPOS := SF1->( dbsetorder(1) , msseek( xfilial("SF1")+AvKey(EYY->EYY_NFENT,"F1_DOC")+AvKey(EYY->EYY_SERENT,"F1_SERIE")+AvKey(EYY->EYY_FORN,"F1_FORNECE")+AvKey(EYY->EYY_FOLOJA,"F1_LOJA") ) )
                    SA2->( dbsetorder(1) , msseek( xFilial("SA2")+AvKey(EYY->EYY_FORN,"F1_FORNECE")+AvKey(EYY->EYY_FOLOJA,"F1_LOJA") ) )

                    reclock("EK4",.T.)
                    EK4->EK4_FILIAL := EYY->EYY_FILIAL
                    EK4->EK4_PROCES := EYY->EYY_PREEMB
                    EK4->EK4_NUMSEQ := EK0->EK0_NUMSEQ
                    EK4->EK4_SEQUEN := EYY->EYY_SEQEMB
                    EK4->EK4_NFENT  := EYY->EYY_NFENT
                    EK4->EK4_SERENT := EYY->EYY_SERENT
                    If lSF1NFPOS
                        EK4->EK4_ESPECI := SF1->F1_ESPECIE
                    EndIf
                    EK4->EK4_FORNEC := SA2->A2_COD
                    EK4->EK4_LOJA   := SA2->A2_LOJA
                    EK4->EK4_CGC    := SA2->A2_CGC
                    EK4->EK4_PEDIDO := EYY->EYY_PEDIDO
                    EK4->EK4_SEQPED := EYY->EYY_SEQUEN //Sequencia do Pedido
                    EK4->EK4_COD_I  := EYY->EYY_D1PROD
                    EK4->EK4_QUANT  := EYY->EYY_QUANT
                    EK4->EK4_D1ITEM := EYY->EYY_D1ITEM
                    EK4->EK4_CHVNFE := EYY->EYY_CHVNFE
                    EK4->EK4_NFSAI  := EYY->EYY_NFSAI
                    EK4->EK4_SERSAI := EYY->EYY_SERSAI
                    EK4->(msunlock())

                EndIf
                EYY->(dbskip())
            EndDo
        endif
    EndIf
restarea(aAreaEE9)
restarea(aAreaEEM)
restarea(aAreaEES)
restarea(aAreaEEY)
restarea(aAreaSA1)
restarea(aAreaSA2)

Return 

/*
Função     : PosEE9ItNF()
Parametros : cChave - Chave de pesquina na EE9 (xFilial("EE9")+EES->EES_PREEMB+EES->EES_PEDIDO+EES->EES_SEQUEN)
Retorno    : lRet - Retorna .T. se posicionou o item da EE9 referente ao item da NF - EES
Objetivos  : Posicionar o item da EE9 equivalente ao item da NF
Autor      : THTS - Tiago Henrique Tudisco dos Santos
Data/Hora  : 26/04/2018
*/
Static Function PosEE9ItNF(cChave,cNota,cSerie)
Local lRet := .F.

EE9->(DbSetOrder(2)) //EE9_FILIAL+EE9_PREEMB+EE9_PEDIDO+EE9_SEQUEN
EE9->(MsSeek(cChave))
While EE9->(!Eof()) .And. cChave == EE9->EE9_FILIAL + EE9->EE9_PREEMB + EE9->EE9_PEDIDO + EE9->EE9_SEQUEN
    If EE9->EE9_NF == cNota .And. EE9->EE9_SERIE == cSerie
        lRet := .T.
        Exit
    EndIf
    EE9->(dbSkip())
End

Return lRet