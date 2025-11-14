/*
Funcao      : UETDWVEG
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Flavio D. Ricardo - FDR
Data/Hora   : 02/12/2011
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UETDWVEG(o)//Nao retire o parametro. No lugar de M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO) e no lugar de xxxxxx = Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UETDWVEG(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo    := "Permissão para alterar decimal do campo EXL_PAFR"
   oUpd:cDescricao := "Este Update implementa a melhoria na rotina de Embarque(EECAE100), que consiste na validação do campo Paridade (EXL_PAFR), para que seja possível alterar o decimal através do Configurador (SIGACFG)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETDWVEG(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_RESERV"})
   o:TableData("SX3"  ,{"EXL"       ,"22"      ,"EXL_PAFR",DEC})
   
Return