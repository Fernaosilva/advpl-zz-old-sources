/*
Funcao      : UI102945
Retorno     : cTexto
Objetivos   : Atualiza o texto help AVG0000356,AVG0000341,AVG0000370 e AVG0000374"
Autor       : Lucas Raminelli
Data/Hora   : 4/10/2013
Revisao     :              
Obs.        : 
*/
*----------------------*
User Function UI102945(o)//Nao retire o parametro. No lugar de M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO) e no lugar de xxxxxx = Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UI102945(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo   := "Atualiza o texto help AVG0000356,AVG0000341,AVG0000370 e AVG0000374"
   oUpd:cDescricao:= "Este compatibilizador tem o objetivo de efetuar ajustes na descrição de help AVG0000356,AVG0000341,AVG0000370 e AVG0000374 " +;
                     "informando ao usuário quando uma PO tiver L.I. ou Embarque que não é possivel alterar o Incoterms, Tipo de Frete " +;
                     ", Importador e Consignatario."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.
                                      
*-------------------------*
Static Function UI102945(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Trade-Easy/Chamado TOTVS
*-------------------------*

   
   o:TableStruct("HELP" ,{"NOME"  ,"PROBLEMA"                                              ,"SOLUCAO"})
   o:TableData("HELP"  ,{"AVG0000356" ,"Incoterms não pode ser Alterado - P.O.  possui L.I ou Embarque cadastrado.","Estorne os processos posteriores ao PO que possui este registro vinculado" })  
   o:TableData("HELP"  ,{"AVG0000341" ,"Tipo de Frete não pode ser Alterado - P.O.  possui L.I ou Embarque cadastrado.","Estorne os processos posteriores ao PO que possui este registro vinculado" })
   o:TableData("HELP"  ,{"AVG0000370" ,"Importador não pode ser Alterado - P.O.  possui L.I ou Embarque cadastrado.","Estorne os processos posteriores ao PO que possui este registro vinculado" }) 
   o:TableData("HELP"  ,{"AVG0000374" ,"Consignatario não pode ser alterado - P.O. possui L.I ou Embarque cadastrado.","Estorne os processos posteriores ao PO que possui este registro vinculado" })
   
   
Return