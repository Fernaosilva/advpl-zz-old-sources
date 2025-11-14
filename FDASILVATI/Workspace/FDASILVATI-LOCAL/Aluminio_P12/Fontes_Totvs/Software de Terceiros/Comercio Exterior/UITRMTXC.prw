/*
Funcao      : UITRMTXC
Retorno     : Nenhum
Objetivos   : Grupo de Campos EIC
Autor       : Lucas Raminelli - LRS
Data/Hora   : 29/01/2015 
Obs.        : 
*/

*----------------------*
User Function UITRMTXC(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UITRMTXC(o)}} }
   oUpd:cTitulo    := "Grupo de campos INVOICE no Módulo SIGAEIC" 
   oUpd:cDescricao := "Criação do grupo de campos INVOICE no Módulo SIGAEIC, para mudança de tamanho de todos os campo Invoice do processo Importação"
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UITRMTXC(o)
*-------------------------*
 
o:TableStruct("SXG",{"XG_GRUPO","XG_DESCRI","XG_SIZEMAX","XG_SIZEMIN","XG_SIZE","XG_PICTURE"})
o:TableData  ("SXG",{"096"     ,"Invoice  ","30"        ,"15"        ,15       ,"@!"})

o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_TAMANHO","X3_GRPSXG"},2)

o:TableData  ("SX3",{"EC5_INVOIC",15          ,"096"})
o:TableData  ("SX3",{"EC7_INVOIC",15          ,"096"})
o:TableData  ("SX3",{"EC8_INVOIC",15          ,"096"})
o:TableData  ("SX3",{"EC9_INVOIC",15          ,"096"})
o:TableData  ("SX3",{"ECA_INVOIC",15          ,"096"})
o:TableData  ("SX3",{"ECE_INVOIC",15          ,"096"})
o:TableData  ("SX3",{"ECF_INVOIC",15          ,"096"})
o:TableData  ("SX3",{"ECF_INVORI",15          ,"096"})
o:TableData  ("SX3",{"ED2_INVOIC",15          ,"096"})
o:TableData  ("SX3",{"ED8_INVOIC",15          ,"096"})
o:TableData  ("SX3",{"EDD_INVOIC",15          ,"096"})
o:TableData  ("SX3",{"EDF_INVOIC",15          ,"096"})
o:TableData  ("SX3",{"EDH_INVOIC",15          ,"096"})
o:TableData  ("SX3",{"EF3_INVIMP",15          ,"096"})
o:TableData  ("SX3",{"EI2_INVOIC",15          ,"096"})
o:TableData  ("SX3",{"EID_INVOIC",15          ,"096"})
o:TableData  ("SX3",{"EJ3_INVOIC",15          ,"096"})
o:TableData  ("SX3",{"EW4_INVOIC",15          ,"096"})
o:TableData  ("SX3",{"EW5_INVOIC",15          ,"096"})
o:TableData  ("SX3",{"EYR_INVOIC",15          ,"096"})
o:TableData  ("SX3",{"EZZ_INVOIC",15          ,"096"})
o:TableData  ("SX3",{"W5_INVANT" ,15          ,"096"})
o:TableData  ("SX3",{"W7_INVOICE",15          ,"096"})
o:TableData  ("SX3",{"W8_INVOICE",15          ,"096"})
o:TableData  ("SX3",{"W9_INVOICE",15          ,"096"})
o:TableData  ("SX3",{"WB_INVOICE",15          ,"096"})
o:TableData  ("SX3",{"WG_INVOICE",15          ,"096"})
o:TableData  ("SX3",{"WN_INVOICE",15          ,"096"})
o:TableData  ("SX3",{"WV_INVOICE",15          ,"096"})
o:TableData  ("SX3",{"WW_INVOICE",15          ,"096"})
o:TableData  ("SX3",{"YS_INVOICE",15          ,"096"})
o:TableData  ("SX3",{"EIW_INVOIC",15          ,"096"})
o:TableData  ("SX3",{"EIY_INVOIC",15          ,"096"})
 
Return 