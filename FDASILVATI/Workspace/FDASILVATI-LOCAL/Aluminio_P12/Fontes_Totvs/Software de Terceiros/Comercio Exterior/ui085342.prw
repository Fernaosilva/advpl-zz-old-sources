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
User Function UI085342(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI085342(o)}} }
   oUpd:cTitulo    := "Ajuste dos Campos WD_NF_COM e WD_SE_NFC"
   oUpd:cDescricao := "Este Upate altera o titulo dos campos “No. NF Comp” (WD_NF_COMP) para “No. NF” e “Série NF Comp” (WD_SE_NFC) para “Série NF” da tabela de despesas do processo, pois o mesmo é gravado com o numero da NF (Primeira/Mãe/Única) quando despesa base de imposto e (Complementar) quando despesa apenas base de custos."   
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI085342(o)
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
     
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"   ,"X3_TITULO"})
   o:TableData  ("SX3",{     "SWD"  ,"WD_NF_COMP" , "No. NF" })
   o:TableData  ("SX3",{     "SWD"  ,"WD_SE_NFC"  , "Série NF"})   
                                                                                                                                                                                                                                                                                                                                                                                                                                                                       
Return NIL                                                                                                                                                                                          