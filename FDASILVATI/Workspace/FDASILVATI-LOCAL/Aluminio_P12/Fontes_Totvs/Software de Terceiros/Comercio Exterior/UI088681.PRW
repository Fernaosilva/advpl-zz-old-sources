/*
Funcao      : UI088681
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Felipe Sales Martinez
Data/Hora   : 6 de Setembro de 2011
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UI088681(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI088681(o)}} }
   oUpd:cTitulo    := "Criação do parâmetro MV_EIC0015"
   oUpd:cDescricao := "Este Update implementa uma melhoria na rotina do Desembaraço(EICDI502) com a inclusão do parâmetro MV_EIC0015 que permite a geração de títulos NF’s de despesas que sejam impostos, quando o parâmetro MV_TEM_DI = T."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UI088681(o)
*-------------------------*


   //o:TableStruct("SX6",{"X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                   ,"X6_DSCSPA"   ,"X6_DSCENG"  ,"X6_DESC1"                                   ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA"  ,"X6_CONTENG"  ,"X6_PROPRI" ,"X6_PYME","X6_VALID","X6_INIT","X6_DEFPOR","X6_DEFESP","X6_DEFENG"},1)
      
   Aadd(o:aSX6,{           "  "     ,"MV_EIC0015" ,"L"       ,"Habilita a geracao de titulos NFs de despesas",""            ,""           ," quando MV_TEM_DI ligado"                   ,""           ,""           ,""          ,""           ,""           ,"T"          ,"T"           ,"T"           ,""          ,"N"      ,""        ,""       ,""         ,""         ,""         })
   
   

Return