#Include "TOPCONN.CH"

/*
Funcao      : UI082210
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Exclusão de campo W6_INVOICE da base de dados
Autor       : Diogo Felipe dos Santos	
Data/Hora   : 07/07/10 - 15:30
*/

*----------------------*
User Function UI082210(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd             := AVUpdate01():New()
   oUpd:aChamados   := { {EIC,{|o|UI082210(o)}} }
   oUpd:cTitulo    := "Exclusão do campo W6_INVOICE"
   oUpd:cDescricao := "Este Update implementa a melhoria no Desembaraço retirando o campo W6_INVOICE da tabela SW6 por não ser mais utilizado e causar dúvidas em usuários."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI082210(o)
*-------------------------*

 Local cQuery  := ""  ,;
       cFrom   := ""  ,;
       cWhere  := ""  ,;
       cTexto  := ""    

If SW6->(FieldPos("W6_INVOICE")) > 0
   cQuery := "SELECT COUNT(*) AS TOTAL "
   cFrom  := "FROM "+RetSqlName("SW6")+" SW6 "
   cWhere := "WHERE W6_INVOICE <> ' ' AND D_E_L_E_T_ <> '*'" 
   TcQuery cQuery+cFrom+cWhere ALIAS "TRB" NEW
   DBSelectArea("TRB")
   

   If TRB->TOTAL == 0
      aAdd(o:aDel,{"SX3"     ,{         ,       ,"W6_INVOICE" ,       ,            ,            ,       ,       ,   ,      ,       ,        ,           ,          ,          ,               ,      ,          ,          ,         ,           ,          ,         ,          ,          ,          ,          ,        ,            ,            ,           ,        ,          ,          ,            ,      ,            ,           ,           ,            ,           ,         }})
      cTexto := "Campo W6_INVOICE deletado com sucesso!"
   Else
      cTexto := "Há registros no campo W6_INVOICE e por isso o mesmo não pôde ser deletado!"
   Endif
Else
   cTexto := "Não foi necessária nenhuma alteração na base de dados"
EndIf
  
Return cTexto 
