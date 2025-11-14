/*
Funcao      : UETIESDM
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Leonardo Brisola Leme Ferreira - LBL
Data/Hora   : 21/10/13 as 11:15hs
*/
*----------------------*
User Function UETIESDM(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UETIESDM(o)}} }
   oUpd:cTitulo := "Criação do parâmetro MV_EEC0032"
   oUpd:cDescricao := "Criação do Parâmetro MV_EEC0032 para possibilitar a definição do Motivo de Baixa a ser utilizado no momento da Baixa dos Títulos Provisórios gerados na emissão da NF de Exportação."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETIESDM(o)
*-------------------------*

   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                    ,"X6_DSCSPA","X6_DSCENG","X6_DESC1"      ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EEC0032" ,"C"      ,"Indica o motivo da baixa para os titulos gerados n",""         ,""         ,"a emissao da Nota Fiscal (provisorios).",""          ,""          ,""        ,""          ,""          ,"NORMAL"       ,"NORMAL"       ,"NORMAL"       ,"S"        ,"N"      })
   
Return