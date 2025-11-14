/*
Funcao      : UI728336
Parametros  : MV_AVG0194
Retorno     : Nenhum
Objetivos   : Criação de Parâmetro para escolher o tipo de descrição quer utilizar.
Autor       : Diogo Felipe dos Santos 
Data/Hora   : 23/04/10 - 15:25 
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UI728336(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI728336(o)}} }
   oUpd:cTitulo    := "Novo Parâmetro MV_AVG0194"
   oUpd:cDescricao := "Este Update implementa o parâmetro 'MV_AVG0194' no Dicionário de Dados SX6 para possibilitar que na geração de Excel no Desembaraço (EICDI502) a descrição do produto (Cadastro de Produtos) seja de acordo com o conteúdo descrito no parâmetro. Onde: 0 = Descrição Resumida; 1 = Descrição em Inglês; 2 = Descrição da LI; 3 = Descrição em Português."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI728336(o)
*-------------------------*
 //            "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC" 
 
 o:TableStruct("SX6",{"X6_FILIAL"  ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                                  ,"X6_DSCSPA"                                                   ,"X6_DSCENG"                                                   ,"X6_DESC1" ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME" })
         Aadd(o:aSX6,{ "  "        ,"MV_AVG0194" ,"C"       ,"Descrição usada na IMP/EXP para Excel no Menu do Desembaraço","Descrição usada na IMP/EXP para Excel no Menu do Desembaraço","Descrição usada na IMP/EXP para Excel no Menu do Desembaraço",""         ,""           ,""           ,""          ,""           ,""           ,"0"          ,"0"          ,"0"          ,""          ,"N"      })

Return
