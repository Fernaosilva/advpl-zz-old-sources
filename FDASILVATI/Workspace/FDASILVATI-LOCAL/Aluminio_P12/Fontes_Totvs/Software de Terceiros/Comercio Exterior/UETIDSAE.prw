#Include 'Protheus.ch'
/*
Funcao      : UETIDSAE
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 07/01/2014 - 11:12
*/
*----------------------*
User Function UETIDSAE(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UETIDSAE(o)}} }
   oUpd:cTitulo     := "Ajuste no campo EYY_NFENT"
   oUpd:cDescricao  := "Efetuado ajuste no campo 'EYY_NFENT' para a rotina de Embarque (EECAE100) de forma que o Sistema permita a "+;
                          "vinculação de Números de Notas Fiscais alfanuméricos."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETIDSAE(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_PICTURE","X3_GRPSXG"},2)
   o:TableData("SX3"  ,{"EYY_NFENT" ,""            ,"018"      })
  
Return NIL