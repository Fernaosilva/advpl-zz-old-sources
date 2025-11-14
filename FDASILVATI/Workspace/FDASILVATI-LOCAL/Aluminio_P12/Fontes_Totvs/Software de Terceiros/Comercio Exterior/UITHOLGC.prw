#Include 'Protheus.ch'
/*
Funcao      : UITHOLGC
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 17/12/2013
*/
*----------------------*
User Function UITHOLGC(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITHOLGC(o)}} }
   oUpd:cTitulo     := "Atualização de Chave Única e Índice da tabela SYD"
   oUpd:cDescricao  := "Atualização de Chave Única e Índice da tabela SYD para que o Sistema atenda a legislação vigente que "+;
                          "permite ser incluído N.C.M.'s iguais com Número de Destaque diferentes."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITHOLGC(o)
*-------------------------*

   o:TableStruct("SIX",{ "INDICE","ORDEM" ,"CHAVE"                                                 ,"DESCRICAO"                              ,"DESCSPA"                                 ,"DESCENG"                                 ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ"})
   o:TableData("SIX"  ,{"SYD"    ,"1"     ,"YD_FILIAL+YD_TEC+YD_EX_NCM+YD_EX_NBM+YD_DESTAQU"  ,"TEC + Ex-NCM + Ex-NBM + N.Destaque"  ,"TEC + Ex-NCM + Ex-NBM + N.Destaque"  ,"TEC + Ex-NCM + Ex-NBM + N.Destaque"  ,"U"       ,""   ,""          ,""         })
   
   o:TableStruct("SX2",{"X2_CHAVE","X2_UNICO"                                              },1)
   o:TableData("SX2"  ,{"SYD"      ,"YD_FILIAL+YD_TEC+YD_EX_NCM+YD_EX_NBM+YD_DESTAQU" })
   
Return NIL