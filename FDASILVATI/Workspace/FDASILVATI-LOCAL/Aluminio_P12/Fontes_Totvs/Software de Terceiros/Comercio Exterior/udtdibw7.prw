#INCLUDE "Average.ch"

#define FO_READWRITE  2 
#define FO_EXCLUSIVE 16    // Exclusive use (other processes have no access)
#define BLOCK_READ 1024
#define TAB CHR(9)+CHR(9)+CHR(9)+CHR(9)
#define TA2 CHR(9)+CHR(9)+CHR(9) 
#define TA1 CHR(9)+CHR(9)



/*
Funcao      : UDTDIBW7   
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : O Drawback Integrado permite a suspensão de impostos dos insumos adquiridos no mercado interno e no mercado externo
              para utilização em produto destinado a exportação
Autor       : Allan Oliveira Monteiro
Data/Hora   : 14/10/10
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UDTDIBW7   (o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EDC,{|o|UDTDIBW7(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo    := "Reajuste nos campos de Ato Concessório"
   oUpd:cDescricao := "Reajustar os campos Ato Concess.(ED9_AC) e Ato Concess.(ED8_AC) das rotinas de RE`s Externo (EDCRE400) e Manutenção de DI`s(EDCMN400) para serem apresentados como não obrigatórios."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf



Return .T.



*-------------------------*
Static Function UDTDIBW7(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*-------------------------*
   


   
   //////////////////////
   //Criação dos Campos//                                                                                                                    
   //////////////////////  
   //***USADO***
   //Caso seja alterar USADO, seguir regra de no campo X3_USADO usar:
   //TODOS_MODULOS = Todos os modulos.
   //TODOS_AVG     = Modulos EIC, EEC, EDC, EFF, ECO
   //BASICO_AVG    = Modulos EIC, EEC, EDC  
   //EIC_USADO     = EIC
   //EEC_USADO     = EEC
   //EDC_USADO     = EDC
   //NAO_USADO     = Não usado  
   //***RESERVADO*** // inserir os nomes das defines que deseja colocar no reservado, por exemplo NOME+TIPO+TAM+DEC+OBRIGAT
   //NOME
   //TIPO
   //TAM 
   //DEC 
   //ORDEM
   //OBRIGAT
   //USO
    

    //Alteração
                //"X3_ARQUIVO" ,"X3_ORDEM"   ,"X3_CAMPO"       ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"           ,"X3_DESCRIC"                            ,"X3_DESCSPA"   ,"X3_DESCENG"    ,"X3_PICTURE"              ,"X3_VALID"                                                ,"X3_USADO"   ,"X3_RELACAO"                                                ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"           ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"                                             ,"X3_CBOXSPA"   ,"X3_CBOXENG"  ,"X3_PICTVAR" ,"X3_WHEN"                                     ,"X3_INIBRW"                                                    ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
     Aadd(o:aSX3,{"ED8"        ,'29'         ,'ED8_AC'         ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,           ,NOME+ORDEM+USO        ,           ,             ,            ,            ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })       
     Aadd(o:aSX3,{"ED9"        ,'17'         ,'ED9_AC'         ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,           ,NOME+ORDEM+USO        ,           ,             ,            ,            ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })          
Return NIL   




