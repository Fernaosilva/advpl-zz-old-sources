#Include 'Protheus.ch'
#DEFINE ENTER CHR(13)+CHR(10)
/*
Funcao      : UITSKDY2
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 19/05/2015 :: 11:16
*/
*----------------------*
User Function UITSKDY2(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITSKDY2(o)}} }
   oUpd:cTitulo     := "Ajuste de tamanho do campo WZ_ICMSDIF"
   oUpd:cDescricao  := "Ajuste de tamanho do campo '% Diferimento' (WZ_ICMSDIF) na rotina de cadastro de C.F.O. (EICOP100) no módulo Easy Import Control (SIGAEIC)." + ENTER +;
                       "Este ajuste permite ao usuário informar uma alíquota de diferimento com mais casas decimais, tornando o calculo de ICMS mais preciso."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITSKDY2(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_TAMANHO","X3_DECIMAL","X3_PICTURE"       },2)
   o:TableData("SX3"  ,{"WZ_ICMSDIF",13          ,8           ,"@E 9,999.99999999"})
   
Return NIL