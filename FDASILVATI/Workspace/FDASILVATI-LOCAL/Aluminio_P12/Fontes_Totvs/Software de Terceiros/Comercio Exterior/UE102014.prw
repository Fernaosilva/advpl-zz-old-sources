#Include 'Protheus.ch'
/*
Funcao      : UE102014
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 13/11/2013 :: 09:36
*/
*----------------------*
User Function UE102014(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UE102014(o)}} }
   oUpd:cTitulo     := "Ajuste de validação do campo EE8_TES e Criação do gatilho para o campo EE8_CF"
   oUpd:cDescricao  := "Efetuado ajuste na validação do campo EE8_TES e a criação do gatilho para o campo EE8_CF que possibilita a " +;
                         "validação do CFOP informado na rotina de Pedido de Exportação (EECAP100). "
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UE102014(o)
*-------------------------*
  
   o:TableStruct("SX3",{"X3_CAMPO","X3_VALID"                          ,"X3_TRIGGER"})
   o:TableData("SX3"  ,{"EE8_TES"  ,                                    ,"S"          })
   o:TableData("SX3"  ,{"EE8_CF"   ,"NaoVazio() .AND. AP100Valid()" ,             })
   
   o:TableStruct("SX7",{"X7_CAMPO" ,"X7_SEQUENC","X7_REGRA"       ,"X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE"              ,"X7_CONDIC","X7_PROPRI"})
   o:TableData("SX7"  ,{"EE8_TES"  ,"001"        ,"SF4->F4_CF"     ,"EE8_CF"    ,"P"      ,"S"       ,"SF4"      ,"1"        ,"xFilial()+M->EE8_TES",""           ,"S"         })

Return NIL