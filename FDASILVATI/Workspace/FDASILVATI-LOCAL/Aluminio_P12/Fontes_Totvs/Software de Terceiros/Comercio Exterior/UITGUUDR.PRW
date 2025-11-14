/*
Funcao      : UITGUUDR
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 07/03/2013 - 11:50
*/
*----------------------*
User Function UITGUUDR(o) 
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITGUUDR(o)}} }
   oUpd:cTitulo     := "Ajuste nos campos W6_PAISVEI e W6_PAISNOM"
   oUpd:cDescricao  := "Efetuado ajuste nos campos W6_PAISVEI e W6_PAISNOM para que os mesmos sejam gatilhados com a informação de bandeira da embarcação vinculada ao processo de desembaraço."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITGUUDR(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"           ,"X3_DESCSPA"           ,"X3_DESCENG"           ,"X3_TRIGGER"},2)
   o:TableData("SX3"  ,{"W6_IDENTVE",               ,               ,               ,                       ,                       ,                       ,"S"         })
   o:TableData("SX3"  ,{"W6_PAISVEI","Bandeira"     ,"Bandeira"     ,"Bandeira"     ,"Bandeira"             ,"Bandeira"             ,"Bandeira"             ,"S"         })
   o:TableData("SX3"  ,{"W6_PAISNOM","Desc.Bandeira","Desc.Bandeira","Desc.Bandeira","Descrição da Bandeira","Descrição da Bandeira","Descrição da Bandeira",""          })

   o:TableStruct("SX7",{"X7_CAMPO"  ,"X7_SEQUENC","X7_REGRA"                            ,"X7_CDOMIN" ,"X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE"                    ,"X7_CONDIC","X7_PROPRI"})
   o:TableData("SX7"  ,{"W6_IDENTVE","001"       ,"EE6->EE6_BANDEI"                     ,"W6_PAISVEI","P"      ,"S"      ,"EE6"     ,"1"       ,"xFilial('EE6')+M->W6_IDENTVE",""         ,"S"        })
   o:TableData("SX7"  ,{"W6_IDENTVE","002"       ,"E_Field('W6_PAISVEI','YA_DESCR','G')","W6_PAISNOM","P"      ,"N"      ,""        ,""        ,""                            ,""         ,"S"        })
   
Return Nil