#INCLUDE "plsatmk.ch"
#INCLUDE "rwmake.ch"
#INCLUDE "PROTHEUS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSATMK 
Funções PLS x Ocorrências Call Center 

@author  David de Oliveira	
@version P11
@since   12/07/07 
/*/
//-------------------------------------------------------------------
Function PLSATMK()

//Declaracao de Variaveis                                             
Private cCadastro := STR0001 //"Funções PLS x Ocorrências Call Center"

Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock
Private aRotina := MenuDef()
Private cString := "B20"

dbSelectArea(cString)
dbSetOrder(1)

dbSelectArea(cString)
mBrowse( 6,1,22,75,cString)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef 
Funções MenuDef 

@author  David de Oliveira	
@version P11
@since   12/07/07 
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aRotina:={ {STR0002,"AxPesqui",0,1} ,; //"Pesquisar"
             {STR0003,"AxVisual",0,2} ,; //"Visualizar"
             {STR0004,"AxInclui",0,3} ,; //"Incluir"
             {STR0005,"AxAltera",0,4} ,; //"Alterar"
             {STR0006,"AxDeleta",0,5} } //"Excluir"

Return(aRotina)

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSENTID 
Retorna a matrícula nova caso o usuário digite a matricula antiga. 

@author  Thiago Guilherme	
@version P11
@since   07/07/2017
/*/
//-------------------------------------------------------------------
Function PLSENTID(cChave,nOrdEnt)

Default cChave  := ""
Default nOrdEnt := 2

BA1->(DbSetOrder(5))
If BA1->(MsSeek(xFilial("BA1") + cChave))
    cChave := BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)
EndIf

Return cChave
