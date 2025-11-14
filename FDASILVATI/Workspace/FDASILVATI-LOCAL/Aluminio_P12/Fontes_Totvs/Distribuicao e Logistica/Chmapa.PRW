#include "FiveWin.ch"
Function CHMapa()
Local oDlgEsp
Local cProduto    := Space(15) 
Local cQuantidade := Space(15)
Local cEndPick    := {}                                                    
Private aHeader 	:= {}
Private aCols		:= {}
Private oDlg
Private oGetD   
Private aRotina := {{	"Pesquisar"	, "", 0 , 1 },;	//"Pesquisar"
			            {	"Visualizar", "", 0 , 2 },;	//"Visualizar"
							{	"Incluir"	, "", 0 , 3 },;	//"Incluir"
							{	"Alterar"	, "", 0 , 4 },;	//"Alterar"
							{	"Excluir"	, "", 0 , 5 } }	//"Excluir"


Aadd(aHeader,{"Produto"	,"PROD" 	,"@!"			,  6 , 0 , ".T." , "û" , "C" , "  "," " })	
Aadd(aHeader,{"Almoxar"	,"Alm" 	,"@!"			,  2 , 0 , ".T." , "û" , "C" , "  "," " })	
Aadd(aHeader,{"Est Ori"	,"ESTO" 	,"@!"			, 30 , 0 , ".T." , "û" , "C" , "  "," " })
Aadd(aHeader,{"Descri "	,"DESEST" 	,"@!"		, 30 , 0 , ".T." , "û" , "C" , "  "," " })		
Aadd(aHeader,{"End Ori"	,"EndO" 	,"@!"			, 15 , 0 , ".T." , "û" , "C" , "  "," " })	
Aadd(aHeader,{"Quatade"	,"QtdO" 	,"@E 999"	, 10 , 0 , ".T." , "û" , "N" , "  "," " })	
Aadd(aHeader,{"Est Des"	,"ESTD" 	,"@!"			, 30 , 0 , ".T." , "û" , "C" , "  "," " })
Aadd(aHeader,{"Descri "	,"DESESD","@!"			, 30 , 0 , ".T." , "û" , "C" , "  "," " })		
Aadd(aHeader,{"End Des"	,"EndD" 	,"@!"			, 15 , 0 , ".T." , "û" , "C" , "  "," " })	


Aadd(aCols,Array(Len(aHeader)+1))
For nCntFor := 1 To Len(aHeader)
	If	aHeader[nCntFor,8] == "C"
		aCols[Len(aCols),nCntFor]:= Space(aHeader[nCntFor,4])
	Else
		aCols[Len(aCols),nCntFor]:= 0
	EndIf
Next
aCols[Len(aCols),Len(aHeader)+1]:=.F.

                                                        //Na msdialog topo,esquerda to baixo,direita
DEFINE MSDIALOG oDlgEsp TITLE OemToAnsi("Mapa de Separacao ...") FROM 6.5,00 TO 28.5,69
	
	//@ 02,  2 TO 40,270 LABEL ""																				OF oDlgEsp PIXEL
	//@ 11,  9 SAY "Produto "																	SIZE 41, 9		OF oDlgEsp PIXEL
	//@ 24,  9 SAY "Quantidade  "																	SIZE 41, 9		OF oDlgEsp PIXEL
	
	//Campos para edicao  
	//@ 11, 55 MSGET cProduto	Picture "@!"	VALID ExistCPO("SB1",cProduto)	SIZE 50, 9		OF oDlgEsp PIXEL F3 "SB1"
	//@ 24, 55 MSGET CQuantidade		                  								SIZE 30, 9		OF oDlgEsp PIXEL
	
   
   oGetD := MSGetDados():New(43,03,145,272,4,"AllWaysTrue","AllWaysTrue" )
   
	DEFINE SBUTTON FROM 145,100 TYPE 1 ACTION (DlgxMpa()) ENABLE OF oDlgEsp
	DEFINE SBUTTON FROM 145,135 TYPE 2 ACTION (oDlgEsp:End()) ENABLE OF oDlgEsp
ACTIVATE MSDIALOG oDlgEsp CENTERED                                                                                                  //2
Return NIL          

Static Function PreArray(cEndPick)
Local tamArray := len(cEndPick)
Local contAcols := 1
Acols := {}
for i:= 1 to tamArray    
    Aadd(aCols,Array(Len(aHeader)+1))
    acols[contAcols,1] := cEndPick[i,1]    //Produto
    acols[contAcols,2] := cEndPick[i,2][4] //Almoxarifado
    acols[contAcols,3] := cEndPick[i,2][1] //Cod Estrutura de Origem
    acols[contAcols,4] := Posicione("DC8",1,XFilial("DC8")+cEndPick[i,2][1],"DC8_DESEST")
    acols[contAcols,5] := cEndPick[i,2][2] //Endereco de Origem
    acols[contAcols,6] := cEndPick[i,2][3] //Quantidade
    acols[contAcols,7] := cEndPick[i,3][1] //Cod Estrutura de Destino
    acols[contAcoLs,8] := Posicione("DC8",1,XFilial("DC8")+cEndPick[i,3][1],"DC8_DESEST")
    acols[contAcols,9] := cEndPick[i,3][2] //Endereco de Destino
    aCols[Len(aCols),Len(aHeader)+1]:=.F.
    contAcols := contAcols + 1
next 
oGetD:oBrowse:Refresh()  
return

Function DlgxMpa
Local aListaProd := {}
aAdd(aListaProd,{"10100"+Replicate(" ",10),33,{"000001","0101"},,}) 
aAdd(aListaProd,{"20200"+Replicate(" ",10),15,{"000001","0101"},,})
aAdd(aListaProd,{"20201"+Replicate(" ",10),40,{"000001","0102"},"LOTE","0000000001"})
aAdd(aListaProd,{"30300"+Replicate(" ",10),5,{"000001","0103"},,})
aAdd(aListaProd,{"30301"+Replicate(" ",10),15,{"000001","0103"},"SERIE","00000000000000000001"})
vEndMapas := P_DlgxMapaSep(@aListaProd)
PreArray(vEndMapas)
return
