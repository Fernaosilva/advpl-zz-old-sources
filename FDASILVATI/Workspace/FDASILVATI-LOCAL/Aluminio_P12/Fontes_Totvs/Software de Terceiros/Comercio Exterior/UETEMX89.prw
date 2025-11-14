/*
Funcao      : UETEMX89
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps - Para permitir informar Memorando de Exportacao por item
Autor       : Nilson César C. Filho
Data/Hora   : 06/02/2012
Revisao     : 08/06/2012
Obs.        : 
*/
*----------------------*
User Function UETEMX89(o)//Nao retire o parametro. No lugar de M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO) e no lugar de xxxxxx = Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o| UETEMX89(o)}} }
   oUpd:cTitulo    := "Memorando de Exportaçao por Item"
   oUpd:cDescricao := "Este Update implementa na rotina de Notas Fiscais de Remessa (EECAE100) uma melhoria para que seja permitido informar em um mesmo processo de Exportação indireta mais de um número de Memorando de Exportação. Desta forma, os memorandos podem ser informados por item das notas fiscais de remessa, permitindo gerar mais de um memorando para um mesmo fabricante."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETEMX89(o)
*-------------------------*
  
   // Campos incluidos
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"   , "X3_DESCRIC"                , "X3_PICTURE","X3_VALID"             ,"X3_USADO"     ,"X3_RELACAO","X3_F3","X3_RESERV"           ,"X3_TRIGGER","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_CBOX","X3_WHEN"                 ,"X3_INIBRW","X3_FOLDER"})
   o:TableData(  "SX3",{"EYY"       ,"C1"      ,"EYY_NROMEX" ,"C"      ,20          ,0           ,"No.Mem.Exp"  , "Nro.Memo.Exportacao"       ,"@!"         ,                       ,TODOS_AVG      ,            ,       ,NOME+TIPO+ORDEM+USO   ,            ,"S"        ,"A"        ,"R"         ,            ,         ,                          ,           ,           })      
   o:TableData(  "SX3",{"EYY"       ,"C2"      ,"EYY_DTMEX"  ,"D"      ,8           ,0           ,"Dt.Mem.Exp"  , "Data do Memo. Exportacao"  ,""           ,                       ,TODOS_AVG      ,            ,       ,NOME+TIPO+ORDEM+USO   ,            ,"S"        ,"A"        ,"R"         ,            ,         ,                          ,           ,           })      

   // Helps
   Aadd(o:aHelpProb,{"EYY_NROMEX" ,{"Numero do Memorando"}}) 
   Aadd(o:aHelpSol ,{"EYY_NROMEX" ,{"Numero do Memorando de Exportação do item"}})     
   Aadd(o:aHelpProb,{"EYY_DTMEX"  ,{"Data do Memorando"}}) 
   Aadd(o:aHelpSol ,{"EYY_DTMEX"  ,{"Data do Memorando de Exportação do item"}})

   //Estrutura do SIX:
   o:TableStruct("SIX",{"INDICE","ORDEM" ,"CHAVE"                                      ,"DESCRICAO","DESCSPA","DESCENG","PROPRI"})  
   //Indice da tabelas SAH
   o:TableData(  "SIX",{"EYY"   ,"3"     ,"EYY_FILIAL+EYY_PREEMB+EYY_PEDIDO+EYY_SEQUEN","Item"     ,"Item"   ,"Item"   ,"U"     })
   
Return o:cTexto //- Pode ser retornado texto para o log do update.