#include "FiveWin.ch"
#include "EISA010.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณEISA010   บ Autor ณ AP5 IDE            บ Data ณ  27/09/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Codigo gerado pelo AP5 IDE.                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Template Function EISa010
Local aCamposD := {}
Local oListGroup, nI, 			lGrp 	:= .T., 	lOK 			:= .F., 			nPos, lInd := .T.
Local oGrp, 	nGrp 	:= 1, 	aGrp 	:= {}, 	aGBitmaps 	:= {"GROUP"}
Local oGrp2, 	nGrp2 := 0, 	aGrp2 := {}, 	aUBitmaps 	:= {"GROUP"}
Local oInd, 	nInd 	:= 1, 	aInd 	:= {}, 	aGBitmaps2 	:= {"GROUP"}
Local oInd2, 	nInd2 := 0, 	aInd2 := {}, 	aUBitmaps2 	:= {"GROUP"}
Local oBtn1, 	oBtn2
Local aCamposI := {}

//ChkTemplate("VIFAT")

CheckMV()  // Verifica se existem os parametros necessarios

AADD(aCamposD,{"01",STR0001})		//Filial
AADD(aCamposD,{"02",STR0002})		//Data de Emissao
AADD(aCamposD,{"03",STR0003})		//Grupo de Material
AADD(aCamposD,{"04",STR0004})		//Codigo do Produto
AADD(aCamposD,{"05",STR0005})		//Descricao do Produto
AADD(aCamposD,{"06",STR0006})		//Nome do Vendedor
AADD(aCamposD,{"07",STR0007})		//Nome da Regiao
AADD(aCamposD,{"08",STR0008})		//Estado
AADD(aCamposD,{"09",STR0009})		//Municipio
AADD(aCamposD,{"10",STR0010})		//Nome do Cliente
AADD(aCamposD,{"11",STR0011})		//CNPJ do Cliente
AADD(aCamposD,{"12",STR0012})		//Condicao de Pagamento
AADD(aCamposD,{"13",STR0013})		//Faixa de Hora

AADD(aCamposI,{"01",STR0031})		//Qtde UM 01
AADD(aCamposI,{"02",STR0032})		//Qtde UM 02
AADD(aCamposI,{"03",STR0033})		//Valor Total
AADD(aCamposI,{"04",STR0034})		//Valor Liquido
AADD(aCamposI,{"05",STR0035})		//Valor do IPI
AADD(aCamposI,{"06",STR0036})		//Valor do ICMS
AADD(aCamposI,{"07",STR0037})		//Valor do Desconto
AADD(aCamposI,{"08",STR0038})		//Valor do Frete
AADD(aCamposI,{"09",STR0039})		//Margem Lucratividade

cParamD  := TRIM(GETMV("MV_EISFATD"))
cParamI  := TRIM(GETMV("MV_EISFATI"))

For nI := 1 To Len(aCamposD)       
  	If ( ! aCamposD[ni,1] $ cParamD )
    	Aadd(aGrp,aCamposD[nI,2])
	Else
  		Aadd(aGrp2,aCamposD[nI,2])
	EndIf
Next

For nI := 1 To Len(aCamposI)       
  	If ( ! aCamposI[ni,1] $ cParamI )
    	Aadd(aInd,aCamposI[nI,2])
	Else
  		Aadd(aInd2,aCamposI[nI,2])
	EndIf
Next


//-------------------------------------     
// TELA DE CONFIGURACAO DO FATURAMENTO
//-------------------------------------
DEFINE MSDIALOG oListGroup TITLE STR0100 FROM 0,0 TO 410,450 OF oMainWnd PIXEL // Configuracao - Faturamento

//---------- LIST BOX DIMENSAO
@01,05 SAY STR0101 PIXEL                 // "Campos Disponiveis :"
@10,05 LISTBOX oGrp VAR nGrp ITEMS aGrp PIXEL SIZE 80,80 BITMAPS aGBitmaps
oGrp:bChange := {|| nGrp2 := 0, oGrp2:Refresh()}
oGrp:bLostFocus := {|| lGrp := .T.}

@10,95 BUTTON oBtn1 PROMPT STR0102 SIZE 35, 11 PIXEL WHEN !Empty(aGrp);    // "&Adicionar >>"
ACTION If(lGrp,MoveGroup(@lGrp,@aGrp,@nGrp,@aGBitmaps,@oGrp,@aGrp2,@nGrp2,@aUBitmaps,@oGrp2,.T.),)

@31,95 BUTTON oBtn2 PROMPT STR0103 SIZE 35, 11 PIXEL WHEN !Empty(aGrp2);  // "<< &Remover"
ACTION If(!lGrp,MoveGroup(@lGrp,@aGrp,@nGrp,@aGBitmaps,@oGrp,@aGrp2,@nGrp2,@aUBitmaps,@oGrp2,.F.),)

@01,140 SAY STR0104 PIXEL   // "Campos escolhidos"
@10,140 LISTBOX oGrp2 VAR nGrp2 ITEMS aGrp2 SIZE 80,80 PIXEL BITMAPS aUBitmaps
oGrp2:bChange := {|| nGrp := 0, oGrp:Refresh()}
oGrp2:bLostFocus := {|| lGrp := .F.}
          
//---------- LIST BOX INDICADORES
@100,05 LISTBOX oInd VAR nInd ITEMS aInd PIXEL SIZE 80,80 BITMAPS aGBitmaps2
oInd:bChange := {|| nInd2 := 0, oInd2:Refresh()}
oInd:bLostFocus := {|| lInd := .T.}

@100,95 BUTTON oBtn1 PROMPT STR0102  SIZE 35, 11 PIXEL WHEN !Empty(aInd);   // "&Adicionar >>"
ACTION If(lInd,MoveGroup2(@lInd,@aInd,@nInd,@aGBitmaps2,@oInd,@aInd2,@nInd2,@aUBitmaps2,@oInd2,.T.),)

@121,95 BUTTON oBtn2 PROMPT STR0103 SIZE 35, 11 PIXEL WHEN !Empty(aInd2);   // "<< &Remover"
ACTION If(!lInd,MoveGroup2(@lInd,@aInd,@nInd,@aGBitmaps2,@oInd,@aInd2,@nInd2,@aUBitmaps2,@oInd2,.F.),)

@100,140 LISTBOX oInd2 VAR nInd2 ITEMS aInd2 SIZE 80,80 PIXEL BITMAPS aUBitmaps2
oInd2:bChange := {|| nInd := 0, oInd:Refresh()}
oInd2:bLostFocus := {|| lInd := .F.}

// ------------- botoes
DEFINE SBUTTON FROM 190,163 TYPE 1 ENABLE OF oListGroup ACTION (lOK := .T.,oListGroup:End())
DEFINE SBUTTON FROM 190,193 TYPE 2 ENABLE OF oListGroup ACTION oListGroup:End()

ACTIVATE DIALOG oListGroup CENTERED

If ( lOK )
	aParam := {}
	cParam := ""
  	For nI := 1 To Len(aGrp2)
	   nPos 	:= aScan(aCamposD, { |X| X[2] == aGrp2[nI]})
	   IF nPos > 0
	     	cParam := cParam + aCamposD[nPos][1] + ','
	   ENDIF
	Next   
   SETMV("MV_EISFATD",SUBST(cParam,1,LEN(TRIM(cParam))-1))  // Grava os campos de dimensao   

	aParam := {}
	cParam := ""
  	For nI := 1 To Len(aInd2)
	   nPos 	:= aScan(aCamposI, { |X| X[2] == aInd2[nI]})
	   IF nPos > 0
	     	cParam := cParam + aCamposI[nPos][1] + ','
	   ENDIF
	Next   
   SETMV("MV_EISFATI",SUBST(cParam,1,LEN(TRIM(cParam))-1))  // Grava os campos de Indicadores
EndIf
Return NIL

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMoveGroup บAutor  ณJoao Marcelo Selleiro      ณ  27/09/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออออออฯอออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/

Static Function MoveGroup(lGrp,aGrp,nGrp,aGBitmaps,oGrp,aGrp2,nGrp2,aUBitmaps,oGrp2,lAdd)
Local nMove := 0

If ( lAdd )
	nMove := nGrp
  	Aadd(aGrp2,aGrp[nGrp])
  	ASize(aUBitmaps,Len(aGrp2))
	AFill(aUBitmaps,"GROUP")
	ADel(aGrp,nGrp)
	ASize(aGrp,Len(aGrp)-1)
	ASize(aGBitmaps,Len(aGrp))
	AFill(aGBitmaps,"GROUP")
	
  	oGrp2:SetItems(aGrp2)
	oGrp:SetItems(aGrp)
	If ( !Empty(aGrp) )
		nGrp := nMove
		If ( nGrp > Len(aGrp) )
			nGrp := Len(aGrp)
		EndIf
		oGrp:Refresh()
	Else
		lGrp := .F.
    	nGrp2 := Len(aGrp2)
    	oGrp2:Refresh()
	EndIf
Else
  	nMove := nGrp2
  	Aadd(aGrp,aGrp2[nGrp2])
	ASize(aGBitmaps,Len(aGrp))
	AFill(aGBitmaps,"GROUP")
  	ADel(aGrp2,nGrp2)
  	ASize(aGrp2,Len(aGrp2)-1)
  	ASize(aUBitmaps,Len(aGrp2))
	AFill(aUBitmaps,"GROUP")
	
  	oGrp2:SetItems(aGrp2)
	oGrp:SetItems(aGrp)
  	If ( !Empty(aGrp2) )
    	nGrp2 := nMove
    	If ( nGrp2 > Len(aGrp2) )
      	nGrp2 := Len(aGrp2)
		EndIf
    	oGrp2:Refresh()
	Else
		lGrp := .T.
		nGrp := Len(aGrp)
		oGrp:Refresh()
	EndIf
EndIf
Return NIL

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMoveGroup2 บAutor  ณJoao Marcelo Selleiro      ณ  27/09/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออออออฯอออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/

Static Function MoveGroup2(lInd,aInd,nInd,aGBitmaps2,oInd,aInd2,nInd2,aUBitmaps2,oInd2,lAdd)
Local nMove := 0

If ( lAdd )
	nMove := nInd
  	Aadd(aInd2,aInd[nInd])
  	ASize(aUBitmaps2,Len(aInd2))
	AFill(aUBitmaps2,"GROUP")
	ADel(aInd,nInd)
	ASize(aInd,Len(aInd)-1)
	ASize(aGBitmaps2,Len(aInd))
	AFill(aGBitmaps2,"GROUP")
	
  	oInd2:SetItems(aInd2)
	oInd:SetItems(aInd)
	If ( !Empty(aInd) )
		nInd := nMove
		If ( nInd > Len(aInd) )
			nInd := Len(aInd)
		EndIf
		oInd:Refresh()
	Else
		lInd := .F.
    	nInd2 := Len(aInd2)
    	oInd2:Refresh()
	EndIf
Else
  	nMove := nInd2
  	Aadd(aInd,aInd2[nInd2])
	ASize(aGBitmaps2,Len(aInd))
	AFill(aGBitmaps2,"GROUP")
  	ADel(aInd2,nInd2)
  	ASize(aInd2,Len(aInd2)-1)
  	ASize(aUBitmaps2,Len(aInd2))
	AFill(aUBitmaps2,"GROUP")
	
  	oInd2:SetItems(aInd2)
	oInd:SetItems(aInd)
  	If ( !Empty(aInd2) )
    	nInd2 := nMove
    	If ( nInd2 > Len(aInd2) )
      	nInd2 := Len(aInd2)
		EndIf
    	oInd2:Refresh()
	Else
		lInd := .T.
		nInd := Len(aInd)
		oInd:Refresh()
	EndIf
EndIf
Return NIL

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณChkMv  v  บAutor  ณMicrosiga           บ Data ณ  06/05/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/

Static Function CheckMV()
Local aEisFatD := {}
Local aEisFatI := {}

aEISFatD := {"MV_EISFATD","C","Especifico EIS","Contem os campos definidos para o faturamento","Dimensao",""}
aEISFatI := {"MV_EISFATI","C","Especifico EIS","Contem os campos definidos para o faturamento","Indicadores",""}
           
IF !ExisteSX6("MV_EISFATD") 
    EisSaveMv(aEisFATD)
ENDIF

IF !ExisteSX6("MV_EISFATI") 
    EisSaveMv(aEisFATI)
ENDIF
RETURN
