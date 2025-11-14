/*
Funcao      : UETHJDOK
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Gustavo Cunha
Data/Hora   : 06/06/2013 - 18:30
Revisao     : 
Obs.        : Ajuste na validação dos campos EE9_NLNCCA e EE9_NALSH para gravação correta dos dados na tabela EE9 - Itens de Embarque 
*/
*----------------------*
User Function UETHJDOK(o) 
*----------------------*    

If FindFunction("AVUpdate01")

   oUpd           	:= AVUpdate01():New()
   oUpd:aChamados 	:= { {EEC,{|o|UETHJDOK(o)}} }
   oUpd:cTitulo     := "Ajuste na validação dos campos EE9_NLNCCA e EE9_NALSH"
   oUpd:cDescricao  := "Ajuste na validação de ambos os campos através da atualização do dicionário de dados (X3_VALID) para que os mesmos " + ; 
   					   "possam ser gravados com o conteúdo em branco, dessa forma a validação do campo EE9_NLNCCA deve ter o X3_VALID com o" + ;
   					   " conteudo Vazio().Or.ExistCpo('SJ2',M->EE9_NLNCCA) e o campo EE9_NALSH com Vazio().Or.ExistCpo('SJ1',M->EE9_NALSH)."

   oUpd:Init(o)
   
Else

   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
   
EndIf
	
Return .T.

*-------------------------*
Static Function UETHJDOK(o)
*-------------------------*

	o:TableStruct	("SX3",	{"X3_CAMPO"   ,	"X3_VALID"								  })
	o:TableData		("SX3",	{"EE9_NALSH"  ,	"Vazio().Or.ExistCpo('SJ1',M->EE9_NALSH)" })
	o:TableData		("SX3", {"EE9_NLNCCA" ,	"Vazio().Or.ExistCpo('SJ2',M->EE9_NLNCCA)"})
   
Return Nil