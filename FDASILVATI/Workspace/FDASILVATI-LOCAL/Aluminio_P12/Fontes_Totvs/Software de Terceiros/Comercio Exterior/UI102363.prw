#Include 'Protheus.ch'
/*
Funcao      : UI102363
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 11/11/2013 - 16:40
*/
*----------------------*
User Function UI102363(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UI102363(o)}} }
   oUpd:cTitulo     := "Criação do parâmetro MV_EIC0039"
   oUpd:cDescricao  := "Criação do parâmetro MV_EIC0039 para a rotina de Integração de NCM que possibilita ao usuário "+;
                          "atualizar a  aliquota pela Ex contida na descrição do arquivo de integração."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UI102363(o)
*-------------------------*
  
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                            ,"X6_DSCSPA","X6_DSCENG","X6_DESC1"                                       ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EIC0039" ,"L"      ,"Atualiza Aliquota pela Ex contida na descrição do",""           ,""          ,"arquivo de integração InterfWeb Aduaneiras",""            ,""           ,""         ,""            ,""           ,".F."        ,".F."        ,".F."        ,"S"         ,"S"    })

Return NIL