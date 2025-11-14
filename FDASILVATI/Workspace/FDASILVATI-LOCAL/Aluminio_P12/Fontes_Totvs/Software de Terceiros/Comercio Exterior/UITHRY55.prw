/*
Funcao      : UITHRY55
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 15/08/2013 :: 13:22
*/
*----------------------*
User Function UITHRY55(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITHRY55(o)}} }
   oUpd:cTitulo     := "Criação do parâmetro MV_EIC0032"
   oUpd:cDescricao  := "Criação do parâmetro MV_EIC0032 que habilita a possibilidade de gerar NF Filhas com " +;
                          "quantidade superior a 5% da manifestada. (Conforme legislação vigente - Artigo 706 §5º)"
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITHRY55(o)
*-------------------------*

   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                          ,"X6_DSCSPA","X6_DSCENG","X6_DESC1"                                    ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2"                                            ,"X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EIC0032" ,"L"      ,"Habilita a possibilidade de gerar NF Filhas com ",""          ,""          ,"quantidade superior a 5% da manifestada.",""           ,""            ,"(Conforme legislação vigente - Artigo 706 §5º)",""            ,""           ,".F."        ,".F."        ,".F."        ,".T."      ,".T."    })
   
Return NIL