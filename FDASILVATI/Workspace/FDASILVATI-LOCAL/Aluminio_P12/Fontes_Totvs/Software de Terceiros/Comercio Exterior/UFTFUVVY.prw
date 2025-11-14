/*
Funcao      : UFTFUVVY
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Felipe Sales Martinez
Data/Hora   : 20/09/2012 - 12:20
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UFTFUVVY(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EFF,{|o| UFTFUVVY(o)}} }
   oUpd:cTitulo    := 'Inclusão do parâmetro "MV_EFF0007"'
   oUpd:cDescricao := 'No módulo Financeiro ao contabilizar os contratos de financiamentos através da rotina Aprop.apl/Emp.fin. em um cenário em que os tipos das contas contábeis de crédito, de débito e de estornos estão configuradas como "Cliente", o sistema utiliza a informação preenchida no campo C.Contab.Imp (A1_CONTAB) da tabela de Clientes, porem  caso queira alterar o padrão, deve-se permitir ao usuário que informe o nome do campo, presentes no cadastro de clientes, onde consta a informação de conta contábil para contabilização de financiamentos. Para suprir esta necessidade foi criado o parâmetro MV_EFF0007 que indica em qual campo do cadastro de cliente consta a conta contábil para contabilização de financiamento no SIGACTB.'
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UFTFUVVY(o)
*-------------------------*

o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                        ,"X6_DSCSPA" ,"X6_DSCENG" ,"X6_DESC1"                                            ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2"          ,"X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
o:TableData("SX6"  ,{"  "       ,"MV_EFF0007" ,"C"      ,"Indica em qual campo do cadastro de cliente consta",""          ,""          ," a conta contábil para contabilização de financiam"  ,""          ,""          ,"ento no SIGACTB."  ,""          ,""          ,"A1_CONTAB" ,"A1_CONTAB" ,"A1_CONTAB" ,"S"        ,"N"      })

Return
