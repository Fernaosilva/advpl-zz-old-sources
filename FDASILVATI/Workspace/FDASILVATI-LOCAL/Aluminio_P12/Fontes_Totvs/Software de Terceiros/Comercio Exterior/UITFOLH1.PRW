/*
Funcao      : UITFOLH1
Parametros  : 
Retorno     : 
Objetivos   : Consulta padrão na rotina Ship Instruction para selecionar os PO que tenha mensagem salva. 
Autores     : Fabio Satoru Yamamoto
Data/Hora   : 10/08/2012 
Revisao     : 
*/
*------------------------*
User Function UITFOLH1(o)
*------------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o| UITFOLH1(o)}} }
   oUpd:cTitulo   := "Ajustes na rotina de Shipping Instructions"
   oUpd:cDescricao:= "Este compatibilizador tem o objetivo de efetuar ajustes na rotina de Shipping Instruction do módulo Easy Import Control (SIGAEIC) " +;
                     "através da criação da consulta padrão 'SY71 - Purchase Orders' para que sejam exibidos apenas os P.O.s que possuem mensagens modelos."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*--------------------------*
Static Function UITFOLH1(o)
*--------------------------*
Local cTexto := ""

   o:TableStruct("SXB",{"XB_ALIAS" ,"XB_TIPO" ,"XB_SEQ" ,"XB_COLUNA" ,"XB_DESCRI"          ,"XB_DESCSPA"            ,"XB_DESCENG"            ,"XB_CONTEM"                                      ,"XB_WCONTEM"})
   o:TableData("SXB"  ,{"SY71"     , "1"      ,"01"     ,"DB"        ,"Purchase Orders"    ,"Purchase Orders"       ,""                      ,"SY7"                                            ,            })
   o:TableData("SXB"  ,{"SY71"     , "2"      ,"01"     ,"01"        ,"No. do P.O."        ,"No. do P.O."           ,"No. do P.O."           ,""                                               ,            })
   o:TableData("SXB"  ,{"SY71"     , "4"      ,"01"     ,"01"        ,"No. do P.O."        ,"No. do P.O."           ,"No. do P.O."           ,"Y7_PO_NUM"                                      ,            })
   o:TableData("SXB"  ,{"SY71"     , "5"      ,"01"     ,""          ,""                   ,""                      ,""                      ,"SY7->Y7_PO_NUM"                                 ,            })
   o:TableData("SXB"  ,{"SY71"     , "6"      ,"01"     ,""          ,""                   ,""                      ,""                      ,"!EMPTY(SY7->Y7_PO_NUM) .AND. SY7->Y7_POGI=='8'" ,            })
      
Return cTexto