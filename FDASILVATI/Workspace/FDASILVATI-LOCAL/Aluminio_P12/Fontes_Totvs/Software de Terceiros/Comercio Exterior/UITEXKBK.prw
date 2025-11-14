/*
Funcao      : UITEXKBK
Parametros  : Objeto de update PAI
Objetivos   : Acerto em Consulta Padrão
Autor       : Guilherme Fernandes Pilan
Data/Hora   : 14/05/2012

*/
*----------------------*
User Function UITEXKBK(o)//Nao retire o parametro. No lugar de M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO) e no lugar de xxxxxx = Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITEXKBK(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo   := "Ajuste dos Perguntes 'EIC285' e 'EIC330'"
   oUpd:cDescricao:= "Efetuado ajuste nos Perguntes 'EIC285' e 'EIC330' para que os mesmos gatilhem o campo Loja do Fornecedor."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITEXKBK(o)
*-------------------------*
   
   o:TableStruct("SX1",{"X1_GRUPO"  ,"X1_ORDEM"  ,"X1_VALID"                       ,"X1_F3"},1)
   o:TableData("SX1"  ,{"EIC285   " ,"01"        ,                                 ,"SA2A" }  )
   o:TableData("SX1"  ,{"EIC330   " ,"01"        ,                                 ,"SA2A" }  )
   o:TableData("SX1"  ,{"EIC330   " ,"04"        ,"TR330ValData(mv_par03,mv_par04)",       }  )

Return //cTexto - Pode ser retornado texto para o log do update.