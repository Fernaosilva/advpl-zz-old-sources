/*
Funcao      : UI081478
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização do Help A110TIPINV
Autor       : Nilson César
Data/Hora   : 07/05/2010 / 10:43 hrs
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UI081478(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI081478(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo    := "Liberação do Cadastro de Despesas com inicializadas com “8" "
   oUpd:cDescricao := "Este Update implementa a liberação de cadastro das despesas com código iniciado em “8”, anteriormente de uso interno do sistema. Com esta melhoria é possível utilizar despesas de código inicial “8” aumentando a capacidade de cadastros para novas despesas utilizadas em diversas rotinas dos módulos de importação."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o HelpDesk Trade-Easy.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI081478(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*-------------------------*


   ///////////////////////////////////
   //Carregamento do Help de Campos //
   ///////////////////////////////////
   //   **Em caso de Help de campo (F1) somente usar o aHelpProb com o Nome do campo**
      Aadd(o:aHelpProb,{"A110TIPINV",{'Código de Despesa invalido para inclusão',; 
                                      'Despesas com prefixo "1","2" e "9"'      ,;
                                      'são reservadas para uso interno do'      ,;
                                      'sistema.'}})
                                       
      Aadd(o:aHelpSol ,{"A110TIPINV",{'Utilize outro prefixo.'}})
      
      Aadd(o:aHelpProb,{"YB_DESP",{ 'Informe o código da despesa através do ',; 
                                    'F3 ou pasta incluir. Os códigos 1,2 e, ',;
                                    '9 não poderão ser utilizados. Os demais',;
                                    'estão livres para utilização'}})
   

   Return o:cTexto 
   
Return NIL
