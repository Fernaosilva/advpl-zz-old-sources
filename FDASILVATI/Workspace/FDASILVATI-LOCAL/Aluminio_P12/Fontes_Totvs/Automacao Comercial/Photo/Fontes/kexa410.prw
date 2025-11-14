#include "rwmake.ch"
#include "kexa410.ch"

/*
+----------+----------+----------------------------+--------------------+
|Programa  | KEXA410  |Autor  TI1469 - Paulo Felix | Data   13/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Cadastro de Rotas                                          |
+----------+------------------------------------------------------------|
|Funcao    | Cadastrar as rotas de faturamento do cliente, para uso     |
|          | em faturamento por rotas                                   |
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
FUNCTION KEXA410()
PRIVATE aRotina

CriaSXB()

// Monta aRotina para tela de browse, caso seja chamado pelo menu
//
dbSelectArea("PD2")
dbSetOrder(1)
RetIndex("PD2")
cCadastro := STR001

aRotina := { {STR009 , 'AxPesqui()' , 0 , 1},;
             {STR002 , 'KX410Vis' , 0 , 2},;
             {STR004 , 'KX410Inc' , 0 , 3},;
             {STR003 , 'KX410Alt' , 0 , 4},;
             {STR005 , 'KX410Exc' , 0 , 5} }
                        
mBrowse( 6, 1, 22, 75, "PD2")

     
RETURN()

/*
+----------+----------+----------------------------+--------------------+
|Programa  | Kx410Vis |Autor  TI1469 - Paulo Felix | Data   13/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Rotina de visualizacao de dados                            |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
Function Kx410Vis()

AxVisual("PD2",RECNO(),1,,,,)

RETURN()

/*
+----------+----------+----------------------------+--------------------+
|Programa  | Kx410Inc |Autor  TI1469 - Paulo Felix | Data   13/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Rotina de inclusao de dados                                |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
Function Kx410Inc()
PRIVATE cokfunc := "KX410VLINC()"

AxCadInc("PD2")

RETURN()

/*
+----------+----------+----------------------------+--------------------+
|Programa  | Kx410Alt |Autor  TI1469 - Paulo Felix | Data   13/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Rotina de alteracao de dados                               |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
Function Kx410Alt()
PRIVATE cokfunc := "KX410VLALT()"
PRIVATE cCodigo := PD2->PD2_CODIGO

AxCadAlt("PD2", RECNO(), 4, , , , , )

RETURN()

/*
+----------+----------+----------------------------+--------------------+
|Programa  | Kx410Exc |Autor  TI1469 - Paulo Felix | Data   13/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Rotina de exclusao de dados                                |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
Function Kx410Exc()

AxDeleta("PD2",RECNO(),5)

RETURN()

/*
+----------+----------+----------------------------+--------------------+
|Programa  |Kx410VlInc|Autor  TI1469 - Paulo Felix | Data   13/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Rotina de inclusao de dados                                |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
Function Kx410VlInc()

dbSelectArea("PD2")
IF dbSeek(xFilial("PD2")+M->PD2_CODIGO)
   HELP(" ",1,"JAGRAVADO")
   RETURN(.F.)
ENDIF

RETURN(.T.)

/*
+----------+----------+----------------------------+--------------------+
|Programa  |Kx410VlAlt|Autor  TI1469 - Paulo Felix | Data   13/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Rotina de inclusao de dados                                |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
Function Kx410VlAlt()

IF M->PD2_CODIGO <> cCodigo
   HELP(" ",1,"NAOALTERA")
   M->PD2_CODIGO := cCodigo
   RETURN(.F.)
ENDIF   

RETURN(.T.)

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
Local cSXB	:= "PD2"
Local i , j

aArea := GetArea()
                    

aAdd(aRegs,{cSXB,"1","01","DB",STR006,"PD2"})          // Base de Dados
aAdd(aRegs,{cSXB,"2","01","01",STR006,""})             // Indice
aAdd(aRegs,{cSXB,"4","01","01",STR007,"PD2_CODIGO"})       // Campos
aAdd(aRegs,{cSXB,"4","01","02",STR008,"PD2_DESCRI"})
aAdd(aRegs,{cSXB,"5","01","01","                   ","PD2->PD2_CODIGO"})   // Retorno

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