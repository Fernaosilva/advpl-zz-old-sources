#Include "Protheus.ch"
#include "AVERAGE.CH"

/*
Funcao      : UELOGIX()
Objetivos   : Update para Integração EEC X Logix
Autor       : Allan Oliveira Monteiro - AOM
              Bruno Akyo Kubagawa - BAK
              Felipe Sales Martinez - FSM
              Guilherme Fernandes Pilan - GFP      
Data/Hora   : 01/12/11
*/

User Function UELOGIX(o)

If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UELOGIX(o)}} }
   oUpd:cTitulo   := "Facilitador para Integração Protheus x Logix"
   oUpd:cDescricao:= "Implementou-se adquações para a integração do Protheus x Logix."
   
   If (nPosSXG:= aScan(oUpd:aDics,{|X| X[1] == "SXG"})) > 0
      oUpd:aDics[nPosSXG][6] := {} //Não deve ignorar a diferença no XG_SIZE pois esse update tem o intuito de configurar o tamanho do grupo de campos.
   Else
      MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte.")
   EndIf
   
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte.")
   
EndIf

Return .T.


*---------------------------*
Static Function UELOGIX(o)
*---------------------------*

   o:TableData("MENU",{"SIGAEEC","EECNF400",{"Atualizações","Embarque"}, "EECNU400"    ,{"Nota Fiscal de Saida","Salida de la factura","Invoice Output"},"1" ,{"EEM","EES"},"xxxxxxxxxx","0"  })

   o:TableStruct("SXG",{"XG_GRUPO","XG_SIZE"})
   o:TableData(  "SXG",{"001"     ,15})
   o:TableData(  "SXG",{"018"     ,20})
   o:TableData(  "SXG",{"030"     ,30})
   o:TableData(  "SXG",{"089"     ,15})

   //AAF 21/07/2014 - Grupos de campos de importação
   o:TableData(  "SXG",{"083"     ,9})
   o:TableData(  "SXG",{"084"     ,8})
   
   //AAF 21/07/2014 - Apenas caso integrado ao Logix, grupo de campos do transportador deve ser o de fornecedor.
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_TAMANHO"  ,"X3_GRPSXG"},2)
   o:TableData("SX3"  ,{"A4_COD"    ,15            ,"001"})
   o:TableData("SX3"  ,{"W6_TRANSIN",15            ,"001"})
   o:TableData("SX3"  ,{"W6_TRANS"  ,15            ,"001"})
   
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_TAMANHO"  ,"X3_GRPSXG"},2)
   SX3->(DbSetOrder(3))  //X3_GRPSXG+X3_ARQUIVO+X3_ORDEM
   //Alteração para a rotina de cadastro de Clientes
   SX3->(DbSeek("001"))   //Grupo de Campos - Codigo Cliente/Fornecedor
   Do While SX3->X3_GRPSXG ==  "001"
      o:TableData("SX3"  ,{SX3->X3_CAMPO , 15    ,   })
      SX3->(DbSkip())
   EndDo    

   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_TAMANHO"  ,"X3_GRPSXG"},2)
   SX3->(DbSetOrder(3))  //X3_GRPSXG+X3_ARQUIVO+X3_ORDEM
   //Alteração para a rotina de cadastro de Produtos   
   SX3->(DbSeek("018"))  //Grupo de Campos - Codigo Empresa Export / Despac.
   Do While SX3->X3_GRPSXG == "018" 
      o:TableData("SX3"  ,{SX3->X3_CAMPO , 20    ,   })
      SX3->(DbSkip())
   EndDo

   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_TAMANHO"  ,"X3_GRPSXG"},2)
   SX3->(DbSetOrder(3))  //X3_GRPSXG+X3_ARQUIVO+X3_ORDEM
   //Alteração para a rotina de cadastro de Produtos   
   SX3->(DbSeek("030"))  //Grupo de Campos - Tamanho do Produto 
   Do While SX3->X3_GRPSXG == "030" 
      o:TableData("SX3"  ,{SX3->X3_CAMPO , 30    ,   })
      SX3->(DbSkip())
   EndDo

   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_TAMANHO"  ,"X3_GRPSXG"},2)
   SX3->(DbSetOrder(3))  //X3_GRPSXG+X3_ARQUIVO+X3_ORDEM
   //Alteração para a rotina de cadastro de Produtos   
   SX3->(DbSeek("089"))  //Grupo de Campos - Codigo Empresa Export / Despac.
   Do While SX3->X3_GRPSXG == "089" 
      o:TableData("SX3"  ,{SX3->X3_CAMPO , 15    ,   })
      SX3->(DbSkip())
   EndDo

   o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_TAMANHO"},2)
   o:TableData("SX3"  ,{"EE9_NF"     ,20          })
   o:TableData("SX3"  ,{"EE9_SERIE"  ,05          })
   o:TableData("SX3"  ,{"A1_NOME"    ,60          })
   //o:TableData("SX3"  ,{"EYE_FUNCT"  ,100         })
   
Return