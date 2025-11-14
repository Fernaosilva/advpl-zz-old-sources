/*
Funcao      : UITQTROT
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Laercio G Souza Junior
Data/Hora   : 08/10/2014 16:56
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UITQTROT(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UITQTROT(o)}} }
   oUpd:cTitulo    := "Campo de Peso Total(W6_PESOTOT) e Peso Unitário(W7_PESO)"
   oUpd:cDescricao := "Este Update implementa correção dos campo W6_PESOTOT e W7_PESO para que seja alterado a picture dos campos. "
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITQTROT(o)
*-------------------------*

      o:TableStruct("SX3" ,{"X3_ARQUIVO","X3_CAMPO"  ,"X3_TAMANHO","X3_DECIMAL","X3_PICTURE"         },2)
      o:TableData(   "SX3",{"SW7"       ,"W7_PESO"   ,13          ,6           ,"@E 999,999.999999"  })
      o:TableData(   "SX3",{"SW6"       ,"W6_PESOTOT",13          ,6           ,"@E 999,999.999999"  })
   
Return