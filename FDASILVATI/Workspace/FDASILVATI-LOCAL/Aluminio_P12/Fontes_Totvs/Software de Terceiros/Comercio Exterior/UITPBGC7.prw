#Include 'Protheus.ch'
/*
Funcao      : UITPBGC7
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 29/04/2014 - 08:50
*/
*----------------------*
User Function UITPBGC7(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITPBGC7(o)}} }
   oUpd:cTitulo     := "Alteração de tamanho do campo B1_FPCOD"
   oUpd:cDescricao  := "Efetuado alteração de tamanho do campo 'Cod.Familia' (B1_FPCOD) no cadastro de Produtos (MATA011) para que o "+;
                       "mesmo esteja em conformidade com o campo 'Codigo' (YC_COD) no cadastro de Familias (EICA120)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITPBGC7(o)
*-------------------------*
  
   o:TableStruct("SX3",{"X3_CAMPO" ,"X3_TAMANHO"},2)
   o:TableData("SX3"  ,{"B1_FPCOD" ,10          })
 
Return NIL