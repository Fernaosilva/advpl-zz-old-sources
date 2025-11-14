/*
Funcao      : UI730569()
Parametros  : Objeto de update PAI
Retorno     : NIL
Objetivos   : Criação do parâmetro "MV_EIC0001" que possibilita escolher o campo que será utilizado no preenchimento
              do Cheque(EF_NUM), e se será preenchido este campo.
Autor       : Tamires Daglio Ferreira
Data/Hora   : 06/08/2010
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UI730569(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI730569(o)}} }
   oUpd:cTitulo    := "Inclusão do parâmetro MV_EIC0001"
   oUpd:cDescricao := "Este Update implementa a inclusão do parâmetro MV_EIC0001 cujo conteúdo padrão é 'WB_CA_NUM' que possibilitará escolher o campo que será utilizado como base para o preenchimento do campo 'Nº cheque' (EF_NUM) que se encontra na rotina de Movimento Bancário (FINA030) . O conteúdo padrão do parâmetro é 'WB_CA_NUM' que utiliza o Nº do contrato para preencher o Nº do cheque (EF_NUM), caso não queira o preenchimento automático retire o conteúdo do parâmetro."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI730569(o)
*-------------------------*
   
   /////////////////////////
   //Criação de Parâmetros//
   /////////////////////////
o:TableStruct("SX6",{"X6_FILIAL" ,"X6_VAR"      ,"X6_TIPO" ,"X6_DESCRIC"                                       ,"X6_DSCSPA"                                        ,"X6_DSCENG"                                        ,"X6_DESC1"  ,"X6_DSCSPA1"  ,"X6_DSCENG1"  ,"X6_DESC2" ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD"         ,"X6_CONTSPA"       ,"X6_CONTENG"       ,"X6_PROPRI" ,"X6_PYME" })
        Aadd(o:aSX6,{ "  "       ,"MV_EIC0001"  , "C"      , "Campo para utilizar no preenchimento do cheque"  , "                                                ", "                                               " , ""        ,  ""           , ""           ,  ""       ,   ""        ,     ""      , "SWB->WB_CA_NUM"    , "SWB->WB_CA_NUM"  , "SWB->WB_CA_NUM"  , "S"        , "N"      })

Return NIL
