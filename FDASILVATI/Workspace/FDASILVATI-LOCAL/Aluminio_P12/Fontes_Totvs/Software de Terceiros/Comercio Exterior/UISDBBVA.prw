/* - Rel
Funcao      : UISDBBVA
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Felipe Sales Martinez
Data/Hora   : 
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UISDBBVA(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd             := AVUpdate01():New()
   oUpd:aChamados   := { {EIC,{|o|UISDBBVA(o)}}  }
   oUpd:cTitulo     := "Alteração do pergunte EIC154 do Rel. Pos. Fornecedores"
   oUpd:cDescricao  := "Este Update implementa uma melhoria no filtro do relatório da rotina Rel. Pos. Fornecedores (EICAP151) para a alteração do GSC do pergunte (SIX) EIC154, com a inclusão de uma lista de opções (ComboBox)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T. 

*-------------------------*
Static Function UISDBBVA(o)
*-------------------------*

//           "X1_GRUPO" ,"X1_ORDEM"      ,"X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE","X1_IDFIL"
aAdd(o:aSX1,{"EIC154   ","04"            ,            ,           ,           ,            ,         ,            ,            ,           ,"C"   	 ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,       ,         ,           ,         ,            ,        })

Return Nil