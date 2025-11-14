#INCLUDE "AVERAGE.CH" 
/*
Funcao      : UI085007
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização do campo EIJ_QTUIPI
Autor       : Saimon Vinicius Gava
Data/Hora   : 21/01/2011
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UI085007(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UI085007(o)}} }
   oUpd:cTitulo := "Alteração dos campos de peso do Siscomex"
   oUpd:cDescricao := "Este Update implementa melhorias em Desembaraço (EICDI502) e Recebimento de Importação (EICDI154) que consistem respectivamente na alteração dos campos: Qtd Uni Esp(EIJ_QTUIPI), Qtde Esp Pis (EIJ_QTUPIS), Qtd Esp COF (EIJ_QTUCOF) nas adições e os campos Peso liquido (WN_PESOL) e Peso total (W6_PESOL)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI085007(o)
*-------------------------*

   //*******Instruções**********//
   //O AVUPDATE se encarregará de atualizar dicionario e base de dados.
   //Quando um campo não é preenchido, o AVUPDATE mantém o conteudo do dicionário atual.
   //Quando não forem preenchidos campos obrigatórios do dicionário, o update não fará inclusão, apenas alteração.
   //Utilizar os comentários abaixo como molde para preenchimento dos dados.
   //APAGAR OS COMENTÁRIOS APÓS O TÉRMINO DO UPDATE.
   //***************************//
   
   //////////////////////
   //Criação dos Campos//                                                                                                                    
   //////////////////////  
   //***USADO***
   //Caso seja alterar USADO, seguir regra de no campo X3_USADO usar:
   //TODOS_MODULOS = Todos os modulos.
   //TODOS_AVG     = Modulos EIC, EEC, EDC, EFF, ECO
   //BASICO_AVG    = Modulos EIC, EEC, EDC  
   //EIC_USADO     = EIC
   //EEC_USADO     = EEC
   //EDC_USADO     = EDC
   //NAO_USADO     = Não usado  
   //***RESERVADO*** // inserir os nomes das defines que deseja colocar no reservado, por exemplo NOME+TIPO+TAM+DEC+OBRIGAT
   //NOME
   //TIPO
   //TAM 
   //DEC 
   //ORDEM
   //OBRIGAT
   //USO

   //             "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"           ,"X3_DESCRIC"  ,"X3_DESCSPA"   ,"X3_DESCENG"    ,"X3_PICTURE" ,"X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
    Aadd(o:aSX3,{"EIJ"        ,       ,"EIJ_QTUIPI" ,       ,AVSX3("EIJ_PESOL",AV_TAMANHO)            ,AVSX3("EIJ_PESOL",AV_DECIMAL)            ,       ,       ,   ,      ,       ,        ,           ,          ,  ,               ,,          , ,         ,           ,          ,         ,          ,          ,          ,          ,        ,             ,            ,           ,        ,          ,          ,            ,     ,            ,           ,           ,            ,           ,         })
 
Return NIL