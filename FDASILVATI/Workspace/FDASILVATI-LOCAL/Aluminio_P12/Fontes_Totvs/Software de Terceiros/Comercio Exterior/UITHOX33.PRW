/*
Funcao      : UITHOX33
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Inclusão do parametro responsavel para que a rotina de pre-calculo calcule o o frete somente com a base na rotina de Tabela de Pre-Calculo.
Autor       : Fabio Satoru Yamamoto
Data/Hora   : 15/07/2013
*/

*----------------------*
User Function UITHOX33(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITHOX33(o)}} }
   oUpd:cTitulo    := "Inclusão do parametro para calcular o frete com taxa fixo na rotina de Pre-Calculo"
   oUpd:cDescricao := "Este Update cria o parâmetro MV_AVG0227 que é responsavel para Habilitar/Desabilitar o calculo do frete (1.02) pela porcentagem fixo do campo %Aplicado (WI_PERCAPL) na rotina de Tabela Pre-Calculo."
   oUpd:Init(o)
Else                        

   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITHOX33(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Trade-Easy/Chamado TOTVS
*-------------------------*
 
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                      ,"X6_DSCSPA"                                     ,"X6_DSCENG"                                     ,"X6_DESC1"                                     ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_AVG0227" ,"L"      ,"Habilita/Desabilita Pre-calculo do frete com a ",                                                ,                                                ,"porcentagem % fixo pela tabela de Pre-calculo.",""          ,""          ,""        ,""          ,""          ,".F."       ,""          ,""          ,"S"        ,"N"      })

Return