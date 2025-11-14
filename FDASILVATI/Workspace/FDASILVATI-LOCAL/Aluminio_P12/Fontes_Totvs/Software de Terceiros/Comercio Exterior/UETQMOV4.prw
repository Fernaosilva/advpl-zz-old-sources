#include "average.ch"

#define FO_READWRITE  2 
#define FO_EXCLUSIVE 16    // Exclusive use (other processes have no access)
#define BLOCK_READ 1024
#define TAB CHR(9)+CHR(9)+CHR(9)+CHR(9)
#define TA2 CHR(9)+CHR(9)+CHR(9) 
#define TA1 CHR(9)+CHR(9)

User Function UETQMOV4(o)

If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o| UETQMOV4(o)}} }
   oUpd:aDados     := {}
   oUpd:cTitulo    := "Atualização do Easy Export Control"
   oUpd:cDescricao := "Este update tem como objetivo ajustar a quantidade de casas decimais dos campos de paridade das despesas internacionais."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

Static Function UETQMOV4(o)
   
   o:TableStruct('SX3', {'X3_ARQUIVO', 'X3_CAMPO'    ,'X3_TAMANHO','X3_DECIMAL','X3_PICTURE'                         })
   o:TableData("SX3"  , {"EXL"       , "EXL_PAFR"    ,18          ,8           ,"@E 999,999,999.99999999"            })
   o:TableData("SX3"  , {"EXL"       , "EXL_PASE"    ,18          ,8           ,"@E 999,999,999.99999999"            })
   o:TableData("SX3"  , {"EXL"       , "EXL_PAFA"    ,18          ,8           ,"@E 999,999,999.99999999"            })
   o:TableData("SX3"  , {"EXL"       , "EXL_PADI"    ,18          ,8           ,"@E 999,999,999.99999999"            })
   
Return Nil