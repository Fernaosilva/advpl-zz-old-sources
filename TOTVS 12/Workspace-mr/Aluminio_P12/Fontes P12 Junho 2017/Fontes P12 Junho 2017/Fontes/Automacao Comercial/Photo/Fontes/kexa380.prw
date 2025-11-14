#include "KEXA380.ch"    
#include "rwmake.ch"
/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ KEXA380	³ Autor ³ Humberto S. Favero    ³ Data ³ 01.09.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Cadastro de Especie de Produtos                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 									                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXA380()  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro
Private aRotina

CriaSXB()

cCadastro := OemToAnsi(STR0001)   //"Especie de Produtos"

aRotina :=  {{ OemToAnsi(STR0002) ,"AxPesqui" , 0, 1},; //Pesquisar
             { OemToAnsi(STR0003) ,"AxVisual" , 0, 2},; //Visualizar            
             { OemToAnsi(STR0004) ,"AxInclui" , 0, 3},; //Incluir            
             { OemToAnsi(STR0005) ,"AxAltera" , 0, 4},; //Alterar
             { OemToAnsi(STR0006) ,"AxDeleta" , 0, 5} } //Excluir            

dbSelectArea("PC7")
mBrowse(6,1,22,75,"PC7",,,,)   

Return

Static Function CriaSXB()

Local aArea := GetArea()                    
Local aRegs := {}         
Local cSXB	:= "PC7"
Local i , j 

aAdd(aRegs,{cSXB,"1","01","DB","Especie de Produto","PC7"})          // Base de Dados
aAdd(aRegs,{cSXB,"2","01","01","Codigo",""})             // Indice
aAdd(aRegs,{cSXB,"4","01","01","Codigo             ","PC7_COD"})
aAdd(aRegs,{cSXB,"4","01","02","Descricao          ","PC7_DESCRI"})
aAdd(aRegs,{cSXB,"5","01","01","                   ","PC7->PC7_COD"})   // Retorno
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
Return