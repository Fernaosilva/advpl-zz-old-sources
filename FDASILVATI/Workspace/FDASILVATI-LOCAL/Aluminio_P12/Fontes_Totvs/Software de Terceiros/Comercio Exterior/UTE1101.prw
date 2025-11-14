#Include "TOPCONN.ch"
/*
Funcao      : UTE1101
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criacao e carga do campo WZ_BASENFT para IPI Base ICMS NFT
Autor       : Tiago Henrique Tudisco dos Santos - THTS
Data/Hora   : 07/06/2017
Revisao     :
Obs.        :
*/
*---------------------------*
User Function UTE1101(o)
*---------------------------*

If FindFunction("AVUpdate01")

   oUpd           	:= AVUpdate01():New()
   oUpd:aChamados 	:= { {EIC,{|o|UTRADE1101(o)}} }
   oUpd:aDados      := { {|o| AtuWZBASE(o) }}
   oUpd:cTitulo     := "Nova configuração para incidência de IPI na base de ICMS em Nota Fiscal de Transferência."
   oUpd:cDescricao  := "Este update tem por objetivo a atualização dos dicionários de dados para condicionar o sistema "+;
                       "ao IPI na base de ICMS em Nota Fiscal de Transferência."
   oUpd:Init(o)

Else

   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")

EndIf

Return .T.

*-----------------------------*
Static Function UTRADE1101(o)
*-----------------------------*

o:TableStruct('SX3',{'X3_ARQUIVO','X3_ORDEM','X3_CAMPO'  ,'X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO'    ,'X3_TITSPA' ,'X3_TITENG' ,'X3_DESCRIC'               ,'X3_DESCSPA'              ,'X3_DESCENG'              ,'X3_PICTURE'     ,'X3_VALID'                      ,'X3_USADO'   ,'X3_RELACAO'                 ,'X3_F3','X3_NIVEL','X3_RESERV'  ,'X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL'   ,'X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX'                                         ,'X3_CBOXSPA' ,'X3_CBOXENG' ,'X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'})
o:TableData('SX3',  {'SWZ'       ,'25'      ,'WZ_BASENFT','C'      ,1           ,0           ,'IPI Base NFT' ,            ,            ,'IPI Base ICMS NFT'        ,                          ,                          ,'@!'             ,'NaoVazio()'                    ,EIC_USADO    ,'"3"'                          ,       ,          ,             ,          ,            ,           ,           ,'A'           ,'R'         ,            ,            ,'1=Sim;2=Nao;3=Nao Configurado'                   ,             ,             ,            ,         ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })

o:TableStruct("HELP" ,{"NOME"       ,"PROBLEMA"                                                                                                                                                                                                                                                                                                                         ,"SOLUCAO"})
o:TableData("HELP"   ,{"WZ_BASENFT" ,"Opção SIM: Mantém funcionamento, se a despesa IPI for marcada irá compor a base de icms na NFT; Opção NÃO: mesmo que a despesa IPI seja selecionada no momento de geração da NFT, ela não irá compor a base de ICMS do  item que tiver este CFO apropriado; Opção NÃO CONFIGURADO: respeitará o conteúdo do parâmetro MV_EIC0058;",""       })

Return Nil

/*
Função     : AtuWZBASE()
Objetivo   : Atualização do Status do campo WZ_BASENFT
Retorno    : 
Autor      : Tiago Henrique Tudisco dos Santos - THTS
Data       : 07/06/2017
*/
Static Function AtuWZBASE()
Local aSM0:= {}
Local nCont, cOldFilial

Begin Sequence

    cOldFilial:= cFilAnt
    aSM0:= FWLoadSM0()
    
    For nCont:= 1 To Len(aSM0)
        If aSm0[nCont][1] == cEmpAnt
            cFilAnt:= aSm0[nCont][2]
            AtuStFilial(cFilAnt)
        EndIf
    Next

    cFilAnt:= cOldFilial

End Sequence

Return

/*
Função     : AtuStFilial()
Objetivo   : Query para atualização, por filial
Retorno    : 
Autor      : WFS - Wilsimar Fabrício da Silva
Data       : 26/05/2017
*/
Static Function AtuStFilial(cFil)
Local cQuery

   cQuery:= "Select R_E_C_N_O_ RECNO From " + RetSqlName("SWZ") + " WHERE WZ_BASENFT = ' ' "
   If TcSrvType() <> "AS/400"
      cQuery += " AND D_E_L_E_T_ <> '*'"
   EndIf

   cQuery:= ChangeQuery(cQuery)
   TcQuery cQuery Alias "TMPSZW" New

    While TMPSZW->(!Eof())
        SWZ->(dbGoTo(TMPSZW->(RECNO)))
        SWZ->(RecLock("SWZ", .F.))
        SWZ->WZ_BASENFT := '3' //Nao Configurado
        SWZ->(MsUnlock())
  
        TMPSZW->(DBSkip())
   EndDo

   TMPSZW->(DBCloseArea())
Return