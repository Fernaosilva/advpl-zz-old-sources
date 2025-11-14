/*
Funcao      : UE736823
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Inclusão de Parâmetro no arquivo SX6
Autor       : Nilson César C. Filho
Data/Hora   : 26/12/2012
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UITGJCGJ(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AvUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UITGJCGJ(o)}} }
   oUpd:cTitulo    := "Rateio das Despesas da NF de Transferência por CIF+II"
   oUpd:cDescricao := "Este Update implementa no módulo SIGAEIC, na rotina de Conta e Ordem onde o cliente é adquirente da mercadoria o rateio das despesas "+;
                     "pelo cirtério CIF+II durante a geração dos valores da Nota Fiscal de Tranferência quando o parâmetro MV_EIC0021 é ativado (T). "+;
                     "Desta forma, o usuário poderá optar por este rateio via parametrização."
   oUpd:Init(o)
  
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITGJCGJ(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Trade-Easy/Chamado TOTVS
*-------------------------*

   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                     ,"X6_DSCSPA"                                      ,"X6_DSCENG"                                      ,"X6_DESC1"                                       ,"X6_DSCSPA1"                                      ,"X6_DSCENG1"                                       ,"X6_DESC2"                          ,"X6_DSCSPA2"                         ,"X6_DSCENG2"                       ,"X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EIC0021" ,"L"      ,"Define se as despesas da DI serão rateadas por" ,"Define se as despesas da DI serão rateadas por" ,"Define se as despesas da DI serão rateadas por" ,"CIF + II quando o rateio por CIF (MV_RATCIF) "  ,"CIF + II quando o rateio por CIF (MV_RATCIF) "   ,"CIF + II quando o rateio por CIF (MV_RATCIF) "    ,"estiver habilitado"                ,"estiver habilitado"                 ,"estiver habilitado"               ,"F"         ,"F"         ,"F"         ,"S"        ,"N"      })
      
Return o:cTexto 