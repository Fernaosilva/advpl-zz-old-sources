#Include 'Protheus.ch'
/*
Funcao      : UITIHITC
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 05/02/2014 - 16:06
*/
*----------------------*
User Function UITIHITC(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITIHITC(o)}} }
   oUpd:cTitulo     := "Criação do parâmetro MV_EIC0041"
   oUpd:cDescricao  := "Criação do parâmetro MV_EIC0041 para o módulo 'Easy Import Control' (SIGAEIC) que permite ao usuário definir se o processo de importação"+;
                          "deve utilizar o peso líquido da tabela de Produtos (SB1) ou da tabela de Produtos x Fornecedor (SA5)."+ CHR(13)+CHR(10)+;
                          "Para que seja utilizado o peso líquido do cadastro de Produtos, o conteúdo do parâmetro deve ser '1'."+ CHR(13)+CHR(10)+;
                          "Para que seja utilizado o peso líquido do cadastro de Produtos x Fornecedor, o conteúdo do parâmetro deve ser '2'."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITIHITC(o)
*-------------------------*
 
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                           ,"X6_DSCSPA"                                              ,"X6_DSCENG"                                              ,"X6_DESC1"                                   ,"X6_DSCSPA1"                                 ,"X6_DSCENG1"                                  ,"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EIC0041" ,"N"      ,"Define se o processo deve utilizar o peso líquido","Define se o processo deve utilizar o peso líquido","Define se o processo deve utilizar o peso líquido","da tabela SB1 (1) ou da tabela SA5 (2).","da tabela SB1 (1) ou da tabela SA5 (2).","da tabela SB1 (1) ou da tabela SA5 (2)." ,""        ,""           ,""            ,"1"           ,"1"          ,"1"          ,"S"          ,"S"    })
   
Return NIL

