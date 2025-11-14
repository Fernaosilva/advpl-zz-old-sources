/*
Funcao      : UITHYEK7
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários - SX3
Autor       : Gustavo Cunha 
Data/Hora   : 08/10/2013
Revisao     : Nenhuma 
Obs.        : 1. Inclusão de novas opções para o campo WA_PO_DI, devido as novas modalidades de pagamentos antecipados.
			  2. Alterado o X3_WHEN do campo WA_CODCEDE para que no tempo de execução de inclusão de títulos na modalidade de Adiantamento por Fornecedor ou por Crédito o mesmo não poderá ser alterado.
			  3. Alterado o X3_VISUAL do campo WB_FORN para quando o usuário incluir um titulo na modalidade Adiantamento por Fornecedor ou por Crédito o campo poderá ser editadO.
			  4. Alterado o X3_FOLDER do campo WB_LOJA para que o campo seja visualizado juntamente com o campo WB_FORN pelo usuário, X3_VISUAL para edição do campo e o X3_VALID para validar o conteúdo do campo Fornecedor e Loja.	
*/

*----------------------*
User Function UITHYEK7(o) 
*----------------------*    

If FindFunction("AVUpdate01")

   oUpd           	:= AVUpdate01():New()
   oUpd:aChamados 	:= { {EIC,{|o|UITHYEK7(o)}} }
   oUpd:cTitulo     := "Ajustes nas Tabelas SWA e SWB - Capa e Itens de Câmbio"
   oUpd:cDescricao  := "1. Inclusão de novas opções para o campo WA_PO_DI, devido as novas modalidades de pagamentos antecipados.																				   								" + ENTER +;
				 	   "2. Alterado o X3_WHEN do campo WA_CODCEDE para que no tempo de execução de inclusão de títulos na modalidade de Adiantamento por Fornecedor ou por Crédito o mesmo não poderá ser alterado.								" + ENTER +;
				 	   "3. Alterado o X3_VISUAL do campo WB_FORN para quando o usuário incluir um titulo na modalidade Adiantamento por Fornecedor ou por Crédito o campo poderá ser editado.													" + ENTER +;
				 	   "4. Alterado o X3_FOLDER do campo WB_LOJA para que o campo seja visualizado juntamente com o campo WB_FORN pelo usuário, X3_VISUAL para edição do campo e o X3_VALID para validar o conteúdo do campo Fornecedor e Loja.	"
					   
   oUpd:Init(o)
   
Else

   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
   
EndIf
	
Return .T.

*-------------------------*
Static Function UITHYEK7(o)
*-------------------------*
 
   o:TableStruct("SX3",	{"X3_CAMPO"  , "X3_VISUAL", "X3_CBOX"											    , "X3_WHEN"		      , "X3_FOLDER" })
   o:TableData	("SX3",	{"WA_PO_DI"  ,			  , "D=Desembaraco;A=Adiant. PO;F=Adiant. Fornec.;C=Credito",			          , 			})
   o:TableData	("SX3", {"WA_CODCEDE",			  ,            											    , "M->WA_PO_DI $ 'AD'",    		    })
   o:TableData	("SX3", {"WB_FORN"   , "A"		  , 														,					  , 			})
   o:TableData	("SX3", {"WB_LOJA"   , "A"		  ,			  											    ,					  , "1"		    })
   
Return Nil