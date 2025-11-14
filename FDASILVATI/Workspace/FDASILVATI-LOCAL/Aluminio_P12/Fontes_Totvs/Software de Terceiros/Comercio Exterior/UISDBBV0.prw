/* - PO
Funcao      : UISDBBV0
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Felipe Sales Martinez
Data/Hora   : 
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UISDBBV0(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UISDBBV0(o)}}, {EEC,{|o|UEEXPORT(o)}} }
   oUpd:aDados    := { {|o|AtuSYB(o)} }
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T. 

*-------------------------*
Static Function UISDBBV0(o)
*-------------------------*

        
//Alterando o filtro da consulta padrao EOD
        Aadd(o:aSXB,{ "EOD   "  , "6"      ,"01"     ,"  "        ,           ,                      ,                      ,"SYR->YR_VIA = M->W2_TIPO_EM .And. !Empty(SYR->YR_PAIS_OR)" , ""})

//Relatório Saldo Armazem
//           "XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"       ,"XB_DESCSPA"        ,"X5_DESCENG"        ,"XB_CONTEM"                ,XB_WCONTEM
Aadd(o:aSXB,{  "SW2DA" ,   "1"  ,  "01"  ,    "DB"   , "Purchase Orders" ,  "Purchase Orders" ,  "Purchase Orders" ,           "SW2"           ,""})
Aadd(o:aSXB,{  "SW2DA" ,   "2"  ,  "01"  ,    "01"   ,    "No. da DA"    ,     "No. da DA"    ,     "No. da DA"    ,            ""             ,""})
Aadd(o:aSXB,{  "SW2DA" ,   "2"  ,  "02"  ,    "04"   ,      "Data"       ,       "Data"       ,       "Data"       ,            ""             ,""})
Aadd(o:aSXB,{  "SW2DA" ,   "2"  ,  "03"  ,    "02"   ,   "Fornecedor"    ,    "Fornecedor"    ,    "Fornecedor"    ,            ""             ,""})
Aadd(o:aSXB,{  "SW2DA" ,   "4"  ,  "01"  ,    "01"   ,    "No. da DA"    ,     "No. da DA"    ,     "No. da DA"    ,        "W2_HAWB_DA"       ,""})
Aadd(o:aSXB,{  "SW2DA" ,   "4"  ,  "01"  ,    "02"   ,      "Data"       ,       "Data"       ,       "Data"       ,         "W2_PO_DT"        ,""})
Aadd(o:aSXB,{  "SW2DA" ,   "4"  ,  "01"  ,    "03"   ,   "Fornecedor"    ,    "Fornecedor"    ,    "Fornecedor"    ,         "W2_FORN"         ,""})
Aadd(o:aSXB,{  "SW2DA" ,   "4"  ,  "01"  ,    "04"   ,    "Proforma"     ,     "Proforma"     ,     "Proforma"     ,         "W2_NR_PRO"       ,""})
Aadd(o:aSXB,{  "SW2DA" ,   "4"  ,  "02"  ,    "05"   ,      "Data"       ,       "Data"       ,       "Data"       ,         "W2_PO_DT"        ,""})
Aadd(o:aSXB,{  "SW2DA" ,   "4"  ,  "02"  ,    "06"   ,    "No. da DA"    ,     "No. da DA"    ,     "No. da DA"    ,        "W2_HAWB_DA"       ,""})
Aadd(o:aSXB,{  "SW2DA" ,   "4"  ,  "02"  ,    "07"   ,   "Fornecedor"    ,    "Fornecedor"    ,    "Fornecedor"    ,         "W2_FORN"         ,""})
Aadd(o:aSXB,{  "SW2DA" ,   "4"  ,  "02"  ,    "08"   ,    "Proforma"     ,     "Proforma"     ,     "Proforma"     ,        "W2_NR_PRO"        ,""})
Aadd(o:aSXB,{  "SW2DA" ,   "4"  ,  "03"  ,    "09"   ,   "Fornecedor"    ,    "Fornecedor"    ,    "Fornecedor"    ,         "W2_FORN"         ,""})
Aadd(o:aSXB,{  "SW2DA" ,   "4"  ,  "03"  ,    "10"   ,    "No. da DA"    ,     "No. da DA"    ,     "No. da DA"    ,        "W2_HAWB_DA"       ,""})
Aadd(o:aSXB,{  "SW2DA" ,   "4"  ,  "03"  ,    "11"   ,      "Data"       ,       "Data"       ,       "Data"       ,        "W2_PO_DT"         ,""})
Aadd(o:aSXB,{  "SW2DA" ,   "4"  ,  "03"  ,    "12"   ,    "Proforma"     ,     "Proforma"     ,     "Proforma"     ,        "W2_NR_PRO"        ,""})
Aadd(o:aSXB,{  "SW2DA" ,   "5"  ,  "01"  ,     ""    ,        ""         ,         ""         ,         ""         ,       "SW2->W2_HAWB_DA"   ,""})
Aadd(o:aSXB,{  "SW2DA" ,   "6"  ,  "01"  ,     ""    ,        ""         ,         ""         ,         ""         , "!EMPTY(SW2->W2_HAWB_DA)" ,""})



Return Nil


//TRP - 09/11/2010 - Acerto na tabela SYB
*------------------------*
Static Function AtuSYB(o)
*------------------------*
Local cTextSYB:= ""

SYB->(DbSetOrder(1))

If SYB->(DbSeek(xFilial("SYB") + "333"))
   Reclock("SYB",.F.)
   SYB->YB_DESCR := "ADICIONAL DE FRETE"
   SYB->(MsUnLock())
   cTextSYB:= "Despesa 333 da tabela SYB atualizada com sucesso!"
Endif

Return cTextSYB


*-------------------------*
Static Function UEEXPORT(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*-------------------------*
Local cDir, cTexto
Local cVar := "MV_AVG0135", cConteud := "\Comex\easylink"  


Begin Sequence

   cDir := GetSrvProfString("ROOTPATH","") + "\XML"

   If lIsDir(cDir)
      cTexto := "Não foi necessaria nenhuma atualização no dicionario de dados"   
      break
   EndIf
   
   SX6->(DbSetOrder(1))
   If SX6->(DbSeek(xFilial("SX6")+ AvKey(cVar,"X6_VAR")))
      If SX6->(RecLock("SX6",.F.)) 
         SX6->X6_CONTEUD := cConteud
         SX6->X6_CONTSPA := cConteud
         SX6->X6_CONTENG := cConteud
         cTexto := "O Campo X6_CONTEUD foi alterado com o conteudo:  "+  cConteud
      SX6->(MSUNLOCK())
      EndIf
   EndIf
   
End Sequence 

   
Return cTexto 
