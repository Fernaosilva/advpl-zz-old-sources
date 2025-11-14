/*
Funcao      : UFTREKL3
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Nilson César C. Filho
Data/Hora   : 08/12/2014
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UFTREKL3(o)//Nao retire o parametro. No lugar de M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO) e no lugar de xxxxxx = Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EFF,{|o|UFTREKL3(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo := "Criação do Parâmetro MV_EFF0009"
   oUpd:cDescricao := "Este parâemtro tem por finalidade habilitar a geração de título a pagar na integração via EAI para os eventos 180 e 190 que são gerados quando encerrado o contrato de financiamento."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UFTREKL3(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Trade-Easy/Chamado TOTVS
*-------------------------*

   
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                    ,"X6_DSCSPA" ,"X6_DSCENG" ,"X6_DESC1"                                       ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2"                                         ,"X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EFF0009" ,"L"      ,"Define se será gerado título integrado ao ERP" ,""          ,""          ,"Externo(T) ou apenas contabilizados(F) eventos" ,""          ,""          ,"eventos 180/190/670 pós encerramento de contrato" ,""          ,""          ,".T."       ,".F."       ,".F."       ,"S"        ,"S"      })
   
Return