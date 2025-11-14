/*
Funcao      : UETHQ675
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Laércio G. Souza Junior
Data/Hora   : 26/07/2013
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UETHQ675(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UETHQ675(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo     := "Alteração nas Consultas Padrões AVE010 e AVE012"
   oUpd:cDescricao  := "Este Update implementa uma correção nas propriedades das Consultas Padrões – AVE010/AVE012, na rotina Pedido Export. com o objetivo de filtrar as informações trazidas pela consulta, permitindo assim correto funcionamento da mesma."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETHQ675(o)
*-------------------------*
  
   ///////////////////////////////
   //// Carga de Dados, SXB	  ////
   ///////////////////////////////
   
   o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"           ,"XB_DESCSPA"          ,"XB_DESCENG"          ,"XB_CONTEM"                         ,"XB_WCONTEM"},1)
   o:TableData("SXB"  ,{"AVE010"  , "5"     ,"01"    ,""         ,""                    ,""                    ,""                    ,"EEH->EEH_COD"	                   ,            })
   o:TableData("SXB"  ,{"AVE012"  , "5"     ,"01"    ,""         ,""		            ,""			           ,""				      ,"EEG->EEG_COD"					   ,            })

   ///////////////////////////////
   //// Exclusao SXB     	  ////
   ///////////////////////////////

   o:DelTableData("SXB"  ,{"AVE010"  , "5"     ,"02"    ,""         ,""                    ,""                    ,""                    ,"EEH->EEH_NOME"                     ,            })
   o:DelTableData("SXB"  ,{"AVE012"  , "5"     ,"02"    ,""         ,""                    ,""                    ,""                    ,"EEG->EEG_NOME"                     ,            })

      
Return Nil
