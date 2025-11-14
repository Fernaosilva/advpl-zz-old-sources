#Include 'Protheus.ch'

/*
Funcao      : UITHNSBT
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 09/08/2013 - 14:20
*/
*----------------------*
User Function UITHNSBT(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITHNSBT(o)}} }
   oUpd:cTitulo     := "Alteração do X3_WHEN dos campos 'No. Proforma' (W2_NR_PRO) e 'Dt Proforma' (W2_DT_PRO)"
   oUpd:cDescricao  := "Alteração do X3_WHEN dos campos 'No. Proforma' (W2_NR_PRO) e 'Dt Proforma' (W2_DT_PRO) "+;
                         "para que o sistema desabilite estes campos quando a tabela EYZ (Proformas) possuir proformas do PO selecionado."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITHNSBT(o)
*-------------------------*

   o:TableStruct("SX2",{"X2_CHAVE","X2_UNICO"                            },1)
   o:TableData("SX2"  ,{"EYZ"      ,"EYZ_FILIAL+EYZ_PO_NUM+EYZ_NR_PRO" })
 
  
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"  ,"X3_WHEN"                                              },2)
   o:TableData("SX3"  ,{"SW2"        ,"W2_NR_PRO" ,"!(EYZ->(DbSeek(xFilial('EYZ')+SW2->W2_PO_NUM)))"})
   o:TableData("SX3"  ,{"SW2"        ,"W2_DT_PRO" ,"!(EYZ->(DbSeek(xFilial('EYZ')+SW2->W2_PO_NUM)))"})

Return NIL


