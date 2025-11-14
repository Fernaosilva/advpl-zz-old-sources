/*
Funcao      : UITHHCIT
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 22/05/2013 :: 17:20
*/
*----------------------*
User Function UITHHCIT(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|    UITHHCIT(o)}}}
   oUpd:cTitulo := "Update de Atualização da base de dados do módulo SIGAEIC para implementação do parâmetro MV_EIC0029"+;
                   " que determina a alíquota utilizada para calcular o valor do ICMS a integrar a própria base de cálculo"+;
                   " quando reduzido o ICMS de Importação por C.f.o/Operação de Carga Tributária Equivalente"
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITHHCIT(o)
*-------------------------*

o:TableStruct(  "SX6",{ "X6_FILIAL"           ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                                            ,"X6_DSCSPA"                                                             ,"X6_DSCENG"                                                             ,"X6_DESC1"                                                                     ,"X6_DSCSPA1"                                                                     ,"X6_DSCENG1"                                                                     ,"X6_DESC2"                                                  ,"X6_DSCSPA2"                                                 ,"X6_DSCENG2"                                                 ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME"})  
o:TableData(    "SX6",{ ""                    ,"MV_EIC0029" ,"C"       ,"Define se no cálculo de Carga Tribut. Equivalente"                     ,"Define se no cálculo de Carga Tribut. Equivalente"                     ,"Define se no cálculo de Carga Tribut. Equivalente"                     ,"de ICMS o valor do ICMS na base de cálculo é obtid"                           ,"de ICMS o valor do ICMS na base de cálculo é obtid"                             ,"de ICMS o valor do ICMS na base de cálculo é obtid"                             ,"o pela alíquota normal ou pela alíquota reduzida"          ,"o pela alíquota normal ou pela alíquota reduzida"           ,"o pela alíquota normal ou pela alíquota reduzida"           ,"R"           ,"R"         ,"R"          ,"S"         ,".F."    })

                          
Return 
