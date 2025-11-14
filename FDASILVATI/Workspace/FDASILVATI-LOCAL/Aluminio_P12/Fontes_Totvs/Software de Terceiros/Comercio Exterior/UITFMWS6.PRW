/*
Funcao      : UITFMWS6
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 02/08/2012 - 10:33
*/
*----------------------*
User Function UITFMWS6(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITFMWS6(o)}} }
   oUpd:cTitulo     := "Ajuste na chave única da tabela "
   oUpd:cDescricao  := "Efetuado ajuste na chave única da tabela EYZ (Capa Proforma) para que seja possível incluir diferentes Proformas para um mesmo processo de importação."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITFMWS6(o)
*-------------------------*
   
o:TableStruct("SX2",{"X2_CHAVE","X2_UNICO"                         },1)
o:TableData("SX2"  ,{"EYZ"     ,"EYZ_FILIAL+EYZ_PO_NUM+EYZ_NR_PRO" })
  
Return