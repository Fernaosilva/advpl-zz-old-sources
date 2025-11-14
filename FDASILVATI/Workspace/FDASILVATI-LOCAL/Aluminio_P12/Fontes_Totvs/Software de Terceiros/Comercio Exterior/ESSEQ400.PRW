/*
Programa   : ESSEQ400()
Objetivo   : Rotina de Cadastro de Enquadramentos
Retorno    : Nil
Autor      : Rafael Ramos Capuano - RRC
Data/Hora  : 18/03/2013 13:39 
Revisao    : 
*/

#Include 'Protheus.ch'               
#Include "Average.ch"
Function ESSEQ400()   
   Private aRotina := MenuDef()
   
   AxCadastro("ELC","Enquadramentos")  
Return

Static Function MenuDef()
   Local aRotina := {}

   Aadd(aRotina, { "Pesquisar" , "AxPesqui" , 0 , 1}) //"Pesquisar"
   Aadd(aRotina, { "Visualizar", "AxVisual" , 0 , 2}) //"Visualizar"
   Aadd(aRotina, { "Incluir"   , "AxInclui" , 0 , 3}) //"Incluir"
   Aadd(aRotina, { "Alterar"   , "AxAltera" , 0 , 4}) //"Alterar"
   Aadd(aRotina, { "Excluir"   , "AxExclui" , 0 , 5}) //"Excluir"                                            
Return aRotina   