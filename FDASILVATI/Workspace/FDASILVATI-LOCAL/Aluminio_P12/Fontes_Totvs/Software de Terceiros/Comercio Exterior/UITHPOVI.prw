#INCLUDE "AVERAGE.CH" 
/*

Funcao      : UITHPOVI
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização do campo Y3_LEDESC
Autor       : Leonardo Brisola Leme Ferreira
Data/Hora   : 23/07/2013
Revisao     : 
Obs.        : 

*/

*----------------------*
User Function UITHPOVI(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UITHPOVI(o)}} }
   oUpd:cTitulo    := "Ajuste no campo Y3_LEDESC"
   oUpd:cDescricao := "Esse Update vincula a Função E_Field ao Campo Y3_LEDESC"   
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UITHPOVI(o)
*-------------------------*

   //*******Instruções**********//
   //O AVUPDATE se encarregará de atualizar dicionario e base de dados.
   //Quando um campo não é preenchido, o AVUPDATE mantém o conteudo do dicionário atual.
   //Quando não forem preenchidos campos obrigatórios do dicionário, o update não fará inclusão, apenas alteração.
   //Utilizar os comentários abaixo como molde para preenchimento dos dados.
   //APAGAR OS COMENTÁRIOS APÓS O TÉRMINO DO UPDATE.
   //***************************//
   
   //////////////////////
   //Criação dos Campos//                                                                                                                    
   //////////////////////  
   //***USADO***
   //Caso seja alterar USADO, seguir regra de no campo X3_USADO usar:
   //TODOS_MODULOS = Todos os modulos.
   //TODOS_AVG     = Modulos EIC, EEC, EDC, EFF, ECO
   //BASICO_AVG    = Modulos EIC, EEC, EDC  
   //EIC_USADO     = EIC
   //EEC_USADO     = EEC
   //EDC_USADO     = EDC
   //NAO_USADO     = Não usado  
   //***RESERVADO*** // inserir os nomes das defines que deseja colocar no reservado, por exemplo NOME+TIPO+TAM+DEC+OBRIGAT
   //NOME
   //TIPO
   //TAM 
   //DEC 
   //ORDEM
   //OBRIGAT
   //USO
     
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"   ,"X3_INIBRW"})
   o:TableData  ("SX3",{     "SY3"  ,"Y3_LEDESC"  ,"E_Field('Y3_LE','Y2_DESC',,.T.,,SY3->Y3_FILIAL)"})   
                                                                                                                                                                                                                                                                                                                                                                                                                                                                       
Return NIL                                                                                                                                                                                          