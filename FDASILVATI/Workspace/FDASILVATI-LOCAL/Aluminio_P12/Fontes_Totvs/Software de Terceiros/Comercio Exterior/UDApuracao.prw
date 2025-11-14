#Include 'Protheus.ch'

/*
Funcao      : UDApuracao
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : 
Data/Hora   : 
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UDApuracao(o)

If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EDC,{|o|UDApuracao(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo    := "Reapuração de Saldos"
   oUpd:cDescricao := "Este Update implementa uma melhoria na rotina de Reapuração de Saldos(EDCAP400) para verificar, reajustar e apresentar todos os saldos divergentes referente ao Ato Concessório e as comprovações de anterioridades de Importações, Exportações, Vendas p/ Exportadores, Compras Nacionais e Tipos de Ocorrências."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf

Return .T.

Static Function UDApuracao(o)
  
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_ARQUIVO" ,"X3_ORDEM" ,"X3_PICTURE" ,"X3_VALID" },2)   
   o:TableData("SX3"  ,{'EDH_UMITEM',"EDH"        ,'41'       ,"@!"         ,""})     

   o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"              ,"XB_DESCSPA"          ,"XB_DESCENG"        ,"XB_CONTEM"                                     })
   o:TableData("SXB"  ,{"ED0A"     , "1"      ,"01"     ,"DB"       ,"Drawback"            ,"Drawback"            ,"Drawback"          ,"ED0"                                           })
   o:TableData("SXB"  ,{"ED0A"     , "2"      ,"01"     ,"01"       ,"Pedido + Ato Conc. " ,"Pedido + Ato Conc. " ,"Pedido + Ato Conc.",""                                              })
   o:TableData("SXB"  ,{"ED0A"     , "4"      ,"01"     ,"01"       ,"Pedido"              ,"Pedido"              ,"Pedido"            ,"ED0_PD"                                        })
   o:TableData("SXB"  ,{"ED0A"     , "4"      ,"01"     ,"02"       ,"Ato Concessório"     ,"Ato Concessório"     ,"Ato Concessório"   ,"ED0_AC"                                        })
   o:TableData("SXB"  ,{"ED0A"     , "5"      ,"01"     ,""         ,""                    ,""                    ,""                  ,"ED0->ED0_AC"                                   })
   o:TableData("SXB"  ,{"ED0A"     , "6"      ,"01"     ,""         ,""                    ,""                    ,""                  ,"!Empty(ED0->ED0_AC) .And. Empty(ED0_DT_ENC)"   })
   
   o:TableData("MENU",{"SIGAEDC","EDCAP400",{"Miscelanea"},"EICIN100" ,{"Reapuracao Saldos","",""},"1",{""},"xxxxxxxxxx","0"})
   
Return
