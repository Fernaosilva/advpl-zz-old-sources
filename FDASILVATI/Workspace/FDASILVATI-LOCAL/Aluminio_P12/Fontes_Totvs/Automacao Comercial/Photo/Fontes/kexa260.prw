#include "rwmake.ch"
#include "kexa260.ch"

/*
+----------+----------+----------------------------+--------------------+
|Programa  | KEXA260  |Autor  TI1469 - Paulo Felix | Data    17/jul/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Rotina de sangria simplificada                             |
+----------+------------------------------------------------------------|
|Funcao    | Rotina de digitacao de informacoes de sangria de forma     |
|          | simplificada.                                              |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
|Atualizacoes/Revisoes deste programa                                   |
|                                                                       |
|Autor       :                                Data Solicit:             |
|Solicitante :                                                          |
|Alteracoes  :                                                          |
+-----------------------------------------------------------------------+
*/
FUNCTION KEXA260()
PRIVATE aRotina
PRIVATE cCadastro
PRIVATE cTelaFil
Private cCan := "C"

//Private cAlias
//Private nReg
//Private nOpc

//CriaSXB()

//
// Monta aRotina para tela de browse, caso seja chamado pelo menu
//
cCadastro := STR001
cTelaFil  := ALLTRIM(STR023)


aRotina := { {OemToAnsi(STR002) , 'KEXA261("S")', 0 , 3},;  // Incluir
	           {OemToAnsi(STR019) , 'KEXA261("V")', 0 , 4},;  // Visualizar
              {OemToAnsi(STR004) , 'Kx261Can'    , 0 , 4},;    // Alterar         
              {OemToAnsi(STR025) , 'Kx261Leg'    , 0 , 4} }    // "Legenda"
                        
dbSelectArea("SE5")
dbSetOrder(4)

//mBrowse( 6, 1, 22, 75, "SE5",,"!E5_SITUACA")
mBrowse( 6, 1,22,75,"SE5",,"SE5->E5_SITUACA == cCan",,,,,'INISE5()','FIMSE5()')
        
RETURN(.T.)

// Filtro do Mbrowse                 
Function INISE5()
SE5->(DBSetOrder(4))
Return xFilial("SE5")+cTelaFil 

Function FIMSE5()
SE5->(DBSetOrder(4))
Return xFilial("SE5")+cTelaFil 

/*
+----------+----------+----------------------------+--------------------+
|Programa  | CriaSXB  |Autor  Marcelo Almeida      | Data    07/ago/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Criar consulta padronizada no SXB                          |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
Static Function CriaSXB()
Local aRegs := {}         
Local cSXB	:= "K20"
Local i , j 

aArea := GetArea()
                    

aAdd(aRegs,{cSXB,"1","01","DB","Caixas             ","SA6"})          // Base de Dados
aAdd(aRegs,{cSXB,"2","01","01","Caixas             ",""})             // Indice
aAdd(aRegs,{cSXB,"4","01","01","Codigo             ","A6_COD"})       // Campos
aAdd(aRegs,{cSXB,"4","01","02","Nome               ","A6_NOME"})
aAdd(aRegs,{cSXB,"5","01","01","                   ","SA6->A6_COD"})   // Retorno

dbSelectArea("SXB")
If !dbSeek(cSXB)
   For i:=1 to Len(aRegs)
       RecLock("SXB",.T.)
       For j:=1 to FCount()
           If j <= Len(aRegs[i])
              FieldPut(j,aRegs[i,j])
           Endif
       Next
       MsUnlock()
   Next
Endif

RestArea(aArea)

RETURN()
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KX261LEG   | Autor ³ Ronaldo Ricardo     ³ Data ³07/07/03  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibe uma legenda contendo as descricoes das cores.        ³±±
±±³          ³ 																			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ KX261LEG()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KX261LEG()

Local aLegenda := { {"BR_VERDE"   ,OemToAnsi(STR026)},;	//"Sangria Efetuada"
                     {"BR_VERMELHO",OemToAnsi(STR027)}}		//"Sangria Cancelada"

BrwLegenda(OemToAnsi(STR028),OemToAnsi(STR025),aLegenda)		//"Sangria Simplificada" ### "Legenda"

Return .T.