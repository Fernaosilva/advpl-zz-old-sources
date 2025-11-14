/*
Funcao      : UI731194
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação do parâmetro MV_EIC0004 para que seja possivel escolher se os itens serão marcados sem Peso 
Autor       : André C. Balieiro
Data/Hora   : 16/09/2010 14:30
Revisao     : 
Obs.        : default .F. (não marcar itens sem o peso preenchido)
*/

*----------------------*
User Function UI731194(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI731194(o)}} }
   oUpd:cTitulo    := "Inclusão do parâmetro MV_EIC0004" 
   oUpd:cDescricao := "Este Update implementa a inclusão do parâmetro MV_EIC0004 que possibilitará um novo tratamento na rotina de Embarque/ Desembaraço (ECIDI500). De acordo com o conteúdo do parâmetro (.T. = permite que os itens que não possuem peso sejam marcados ou .F. = não permite que os itens sem peso sejam marcados), ao clicar em “Marca\Desmarca Todos”, todos os itens serão marcados e o processo poderá ser salvo mesmo que os itens não estejam com seu peso preenchido."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI731194(o)
*-------------------------*

   /////////////////////////
   //Criação de Parâmetros//
   /////////////////////////
   o:TableStruct("SX6",{"X6_FILIAL"       ,"X6_VAR"       ,"X6_TIPO" ,"X6_DESCRIC"                                        ,"X6_DSCSPA"                                     ,"X6_DSCENG"                                      ,"X6_DESC1"               ,"X6_DSCSPA1"           ,"X6_DSCENG1"           ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD"   ,"X6_CONTSPA"   ,"X6_CONTENG"   ,"X6_PROPRI" ,"X6_PYME" })
           Aadd(o:aSX6,{ "  "             ,"MV_EIC0004"   ,"L"       ,"Permite que itens sem peso sejam marcados no  "    ,"Permite que itens sem peso sejam marcados no  ","Permite que itens sem peso sejam marcados no  " ,"embarque/desembaraço"   ,"embarque/desembaraço" ,"embarque/desembaraço" ,""          ,""           ,""           ,".F."          ,".F."          ,".F."          ,"S"         ,"N"      })
      
Return NIL