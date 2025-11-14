/*
Funcao      : UI088896
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação da consulta padrão para a rotina de cotação de preços
Autor       : Saimon Vinicius Gava - SVG - 
Data/Hora   : 31/08/2011
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UI088896(o)//Nao retire o parametro. No lugar de M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO) e no lugar de xxxxxx = Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI088896(o)}} }
//   oUpd:aChkFlags := {{"EECFLAGS","NOVA_ROTINA"},; //Chama o EECFlags ou AvFlags para checar se a rotina está ligada e mostra no log do update.
   oUpd:cTitulo    := "Consulta Padrão na Cotação de Preço"
   oUpd:cDescricao := "Este Update implementa uma melhoria na rotina Cotação de Preço (EICQC210) para que o sistema realize a consulta correta no momento da inserção de uma cotação para um fornecerdor no campo Origem (WT_ORIGEM)."
//                      {"AVFLAGS" ,"NOVA_ROTINA"}}
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UI088896(o)
*-------------------------*

   o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"           ,"XB_DESCSPA"          ,"XB_DESCENG"          ,"XB_CONTEM"                         ,"XB_WCONTEM"})
   o:TableData("SXB"  ,{"SYRQC",	"1",	"01",	"DB",	"Origem na Cotacao",	"Origem na cotacao"	,"Origem na cotacao",	"SYR" ,})
   o:TableData("SXB"  ,{"SYRQC",	"2",	"01",	"01",	"Via + Origem + desti",	"Via + Origem + desti",	"Via + Origem + desti",   , })
   o:TableData("SXB"  ,{"SYRQC",	"4",	"01" ,	"01",	"Via",	"Via",	"Via"	,"YR_VIA", })
   o:TableData("SXB"  ,{"SYRQC",	"4",	"01" ,	"02",	"Origem",	"Origen",	"Source"	,"YR_ORIGEM", })
   
   o:TableData("SXB"  ,{"SYRQC",	"4",	"01",	"03",	"Destino",	"Destino",	"Destination",	"YR_DESTINO",})
   
   o:TableData("SXB"  ,{"SYRQC",	"5",	"01",		,			,             ,               ,"SYR->YR_ORIGEM", })
   
   o:TableData("SXB"  ,{"SYRQC",	"6",	"01",		,			,             ,               ,"SYR->YR_VIA = M->WR_VIA .AND. !EMPTY(SYR->YR_PAIS_OR)", })


  
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO","X3_F3"})
   o:TableData("SX3"  ,{"SWT","WT_ORIGEM"   , "SYRQC" })
   
Return NIL 