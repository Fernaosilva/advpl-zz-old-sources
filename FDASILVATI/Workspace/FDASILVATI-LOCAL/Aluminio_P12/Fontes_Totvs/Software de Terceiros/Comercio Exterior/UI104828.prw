#Include 'Protheus.ch'
#Define ENTER CHR(13)+CHR(10)
/*
Funcao      : UI104828
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 25/11/2013 :: 13:25
*/
*----------------------*
User Function UI104828(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UI104828(o)}} }
   oUpd:cTitulo     := "Criação do parâmetro MV_EICNUMT"
   oUpd:cDescricao  := "Criação do parâmetro MV_EICNUMT para a geração de Títulos a Pagar no 'Financeiro' (SIGAFIN) para que o usuário possa " + ;
                          "controlar se a numeração a ser utilizada será pelo campo das tabelas de Comex ou pelo campo 'E2_NUM'." + ENTER + ;
                          "Para que a numeração seja pelo campo das tabelas de Comércio Exterior, o conteúdo deve ser '1'. " + ENTER + ;
                          "Para que a numeração seja pelo campo 'E2_NUM', o conteúdo deve ser '2'."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UI104828(o)
*-------------------------*
   
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                      ,"X6_DSCSPA"                                        ,"X6_DSCENG"                                        ,"X6_DESC1"                                                 ,"X6_DSCSPA1"                                               ,"X6_DSCENG1"                                              ,"X6_DESC2"         ,"X6_DSCSPA2"       ,"X6_DSCENG2"       ,"X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EICNUMT" ,"C"      ,"Controla se a numeracao de titulos deve ser ","Controla se a numeracao de titulos deve ser ","Controla se a numeracao de titulos deve ser ","feita pelo campo das tabelas de Comex (1), ou pelo ","feita pelo campo das tabelas de Comex (1), ou pelo ","feita pelo campo das tabelas de Comex (1), ou pelo ","campo E2_NUM (2)","campo E2_NUM (2)","campo E2_NUM (2)","2"           ,"2"          ,"2"          ,"S"          ,"S"       })

Return NIL

