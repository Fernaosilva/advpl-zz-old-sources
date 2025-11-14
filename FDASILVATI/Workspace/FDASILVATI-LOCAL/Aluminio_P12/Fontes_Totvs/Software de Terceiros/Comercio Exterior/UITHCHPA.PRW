/*
Funcao      : UITHCHPA
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Flavio D. Ricardo - FDR
Data/Hora   : 25/04/2013 as 14hs
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UITHCHPA(o)//Nao retire o parametro. No lugar de M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO) e no lugar de xxxxxx = Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITHCHPA(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo := "Alteração Layout PLI Suframa 5.0"
   oUpd:cDescricao := "Foi implementada as modificações referentes à alteração de layout do arquivo de envio à Suframa uma vez que este foi recentemente atualizado para versão 5.0. Com estas modificações, o módulo Easy Import Control fará a geração dos arquivos de integração com a Suframa de acordo com o disposto no novo layout 5.0 mantendo o sincronismo entre a integração destes sistemas."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITHCHPA(o)
*-------------------------*
 
   o:TableStruct("SX5",{"X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI" ,"X5_DESCSPA" ,"X5_DESCENG" })
   o:TableData("SX5"  ,{""         ,"Y4"       ,"06"      ,"PEXPAM"    ,"PEXPAM"     ,"PEXPAM"     })
                     
Return 