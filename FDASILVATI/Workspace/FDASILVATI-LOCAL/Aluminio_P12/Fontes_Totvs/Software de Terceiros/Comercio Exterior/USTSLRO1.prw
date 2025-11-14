#Include 'Protheus.ch'
/*
Funcao      : USTSLRO1
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 26/05/2015 :: 09:01
*/
*----------------------*
User Function USTSLRO1(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {ESS,{|o|USTSLRO1(o)}} }
   oUpd:cTitulo     := "Criação do índice 15 na tabela EEQ"
   oUpd:cDescricao  := "Criação do índice 15 na tabela EEQ (Valor das Parcelas do Embarque) para a rotina de Invoices (ESSIS400) no módulo Easy Siscoserv Control (SIGAESS)." + ENTER +;
                       "Este ajuste permite ao sistema gravar a chave correta dos registros afim de evitar problemas na geração de Invoices dos processos."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function USTSLRO1(o)
*-------------------------*

   o:TableStruct("SIX",{ "INDICE","ORDEM" ,"CHAVE"                                               ,"DESCRICAO"                       ,"DESCSPA"                                        ,"DESCENG"                         ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ"})
   o:TableData("SIX"  ,{"EEQ"    ,"F"     ,"EEQ_FILIAL+EEQ_TPPROC+EEQ_PROCES+EEQ_NRINVO+EEQ_PARC"  ,"Tipo + Nro. Proc + Nro. Parcela" ,"Tipo + Nro. Proc + Nro. Invoice + Nro. Parcela" ,"Tipo + Nro. Proc + Nro. Parcela" ,"S"      ,""   ,""         ,""        })
   
   o:TableStruct("SX2",{"X2_CHAVE","X2_UNICO"                                                   },1)
   o:TableData("SX2"  ,{"EEQ"     ,"EEQ_FILIAL+EEQ_NRINVO+EEQ_PREEMB+EEQ_PARC+EEQ_FASE+EEQ_PROCES"})
   
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_GRPSXG"},2)
   o:TableData("SX3"  ,{"EEQ_PROC"  ,"074"      })
   
Return NIL