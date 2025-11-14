#include "average.ch"

#define FO_READWRITE  2 
#define FO_EXCLUSIVE 16    // Exclusive use (other processes have no access)
#define BLOCK_READ 1024
#define TAB CHR(9)+CHR(9)+CHR(9)+CHR(9)
#define TA2 CHR(9)+CHR(9)+CHR(9) 
#define TA1 CHR(9)+CHR(9)

/*
Funcao      : UETQYO99
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Equipe Inovação  
Data/Hora   : 
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UETQYO99(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o| UETQYO99(o)}} }
   oUpd:cTitulo   := "Atualização de índices da Nota Fiscal de Saída"
   oUpd:cDescricao:= "Este update tem por objetivo atualizar os dicionários de dados do sistema vizando permitir a busca  "+;
                     "das Notas Fiscais faturadas para exportação quando não se tem a informação do embarque nos casos "+;
                     "em que a mesma ainda não foi vinculada."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.


*-------------------------*
Static Function UETQYO99(o)
*-------------------------*

o:TableStruct('SIX',{'INDICE','ORDEM','CHAVE'                                              ,'DESCRICAO'                                ,'DESCSPA'                                  ,'DESCENG'                                  ,'PROPRI'    ,'F3','NICKNAME','SHOWPESQ'})
o:TableData('SIX'  ,{'EEM'   ,'4'    ,'EEM_FILIAL+EEM_NRNF+EEM_SERIE+EEM_TIPOCA+EEM_TIPONF','Nota Fiscal + Serie + Tipo Cad. + Tipo NF','Nota Fiscal + Serie + Tipo Cad. + Tipo NF','Nota Fiscal + Serie + Tipo Cad. + Tipo NF','S'         ,    ,          ,'S'       })


Return 