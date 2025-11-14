#include "protheus.ch"

#IFDEF SPANISH
   #define STR0001 "Buscar"
   #define STR0002 "Visualizar"
   #define STR0003 "Incluir"
   #define STR0004 "Modificar"
   #define STR0005 "Borrar"
   #define STR0006 "Imprimir"
   #define STR0007 "Busqueda"
#ELSE
   #IFDEF ENGLISH
      #define STR0001 "Search"
      #define STR0002 "View"
      #define STR0003 "Insert"
      #define STR0004 "Edit"
      #define STR0005 "Delete"
      #define STR0006 "Print"
      #define STR0007 "Search"
   #ELSE
      #define STR0001 "Pesquisar"
      #define STR0002 "Visualizar"
      #define STR0003 "Incluir"
      #define STR0004 "Alterar"
      #define STR0005 "Excluir"
      #define STR0006 "Imprimir"
      #define STR0007 "Pesquisa"
   #ENDIF
#ENDIF


Function axMenuDef()
Local aRotina := {}

Aadd(aRotina,{STR0001, "AxPesqui",1}) //"Pesquisar"
Aadd(aRotina,{STR0002, "AxPrepare",2}) //"Visualizar"
Aadd(aRotina,{STR0003, "AxPrepare",3}) //"Incluir"
Aadd(aRotina,{STR0004, "AxPrepare",4}) //"Alterar"
Aadd(aRotina,{STR0005, "AxPrepare",5}) //"Excluir"
Aadd(aRotina,{STR0006, "AxPrint",7}) //"Imprimir"

Return aRotina