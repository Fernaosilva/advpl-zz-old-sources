#INCLUDE "AVERAGE.CH" 
/*
Funcao      : UI085342
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização do campo WD_NF_COMP
Autor       : Leonardo Brisola Leme Ferreira
Data/Hora   : 01/07/2013
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UTHTWPJ(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UTHTWPJ(o)}} }
   oUpd:cTitulo    := "Ajuste dos Campos Y9_DAP"
   oUpd:cDescricao := "Este Update altera X3_USADO do campo Y9_DAP para aparecer nos módulos EIC, EEC, EDC, EFF, ECO"   
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UTHTWPJ(o)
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
     
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"   ,"X3_USADO"})
   o:TableData  ("SX3",{     "SY9"  ,"Y9_DAP" , "TODOS_AVG" })
                                                                                                                                                                                                                                                                                                                                                                                                                                                                       
Return NIL                                                                                                                                                                                          