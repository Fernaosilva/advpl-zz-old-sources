#include "FiveWin.ch"
Function CHPICK()
Local oDlgEsp
Local cProduto := Space(15) 
Local cQuantidade := Space(15)
Local cEndPick := {}                                                    
Private aHeader 	:= {}
Private aCols		:= {}
Private oDlg
Private oGetD   
Private aRotina := {{	"Pesquisar"	, "", 0 , 1 },;	//"Pesquisar"
			            {	"Visualizar", "", 0 , 2 },;	//"Visualizar"
							{	"Incluir"	, "", 0 , 3 },;	//"Incluir"
							{	"Alterar"	, "", 0 , 4 },;	//"Alterar"
							{	"Excluir"	, "", 0 , 5 } }	//"Excluir"


Aadd(aHeader,{"Cod Estru"	   ,"EST" 	,"@!"			,  6 , 0 , ".T." , "û" , "C" , "  "," " })	
Aadd(aHeader,{"Estrutura"	   ,"DEST" 	,"@!"			, 30 , 0 , ".T." , "û" , "C" , "  "," " })	
Aadd(aHeader,{"Endereco"	   ,"End" 	,"@!"			, 15 , 0 , ".T." , "û" , "C" , "  "," " })	
Aadd(aHeader,{"Quantidade"	   ,"Qtd"  	,"@E 999"	, 10 , 0 , ".T." , "û" , "N" , "  "," " })
Aadd(aHeader,{"Almoxarifado"	,"Alm"  	,"@!"	      ,  2 , 0 , ".T." , "û" , "N" , "  "," " })		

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
DEFINE MSDIALOG oDlgEsp TITLE OemToAnsi("Enderecos de Picking ...") FROM 6.5,00 TO 28.5,69
	
	@ 02,  2 TO 40,270 LABEL ""																				OF oDlgEsp PIXEL
	@ 11,  9 SAY "Produto "																	SIZE 41, 9		OF oDlgEsp PIXEL
	@ 24,  9 SAY "Quantidade  "																	SIZE 41, 9		OF oDlgEsp PIXEL
	
	//Campos para edicao  
	@ 11, 55 MSGET cProduto	Picture "@!"	VALID ExistCPO("SB1",cProduto)	SIZE 50, 9		OF oDlgEsp PIXEL F3 "SB1"
	@ 24, 55 MSGET CQuantidade		                  								SIZE 30, 9		OF oDlgEsp PIXEL
	
   
   oGetD := MSGetDados():New(43,03,145,272,4,"AllWaysTrue","AllWaysTrue" )
   
	DEFINE SBUTTON FROM 145,100 TYPE 1 ACTION (cEndPick:={},P_DlgxPicking(cProduto, VAL(cQuantidade),@cEndPick),PreArray(cEndPick)) ENABLE OF oDlgEsp
	DEFINE SBUTTON FROM 145,135 TYPE 2 ACTION (oDlgEsp:End()) ENABLE OF oDlgEsp
ACTIVATE MSDIALOG oDlgEsp CENTERED                                                                                                  //2
Return NIL          

Static Function PreArray(cEndPick)
Local tamArray := len(cEndPick)
Local contAcols := 1
Acols := {}
for i:= 1 to tamArray    
  //if !cEndPick[i,4]
    Aadd(aCols,Array(Len(aHeader)+1))
    acols[contAcols,1] := cEndPick[i,1] 
    acols[contAcols,2] := Posicione("DC8",1,XFilial("DC8")+cEndPick[i,1],"DC8_DESEST")
    acols[contAcols,3] := cEndPick[i,2]    
    acols[contAcols,4] := cEndPick[i,3] 
    acols[contAcols,5] := cEndPick[i,4]
    aCols[Len(aCols),Len(aHeader)+1]:=.F.
    contAcols := contAcols + 1
  //Endif
  oGetD:oBrowse:Refresh()  
next 
return