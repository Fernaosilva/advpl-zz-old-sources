/*
Funcao      : UD082562
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação do parametro MV_EDC0007 para que seja possivel não trazer os insumos na exportação sem que 
              os mesmos estejam importados
Autor       : André Ceccheto Balieiro
Data/Hora   : 21/07/2010
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UD082562(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EDC,{|o|UD082562(o)}} }
   oUpd:cTitulo    := "Inclusão do parâmetro MV_EDC0007"
   oUpd:cDescricao := "Este update implementa a inclusão do parâmetro MV_EDC0007 para que no item do Embarque de Exportação (EECAE101) ao clicar no botão “Insumo” seja apresentado somente os itens que foram importados."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UD082562(o)
*-------------------------*

   /////////////////////////
   //Criação de Parâmetros//
   /////////////////////////
   //             "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                    ,"X6_DSCSPA"                                     ,"X6_DSCENG"                                      ,"X6_DESC1" ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME" , "X6_VALID" , "X6_INIT" ,     "X6_DEFPOR" , "X6_DEFSPA" , "X6_DEFENG" 
   Aadd(o:aSX6,{ "  "         ,"MV_EDC0007" ,"L"       ,"Exibe os insumos sem importacao no sigaeec"    ,"Exibe os insumos sem importacao no sigaeec"    ,"Exibe os insumos sem importacao no sigaeec"     ,""         ,""           ,""           ,""          ,""           ,""           ,".T."        ,".T."        ,".T."        ,"S"         ,"N"       ,            ,           ,                 ,             ,           })
   
Return NIL
