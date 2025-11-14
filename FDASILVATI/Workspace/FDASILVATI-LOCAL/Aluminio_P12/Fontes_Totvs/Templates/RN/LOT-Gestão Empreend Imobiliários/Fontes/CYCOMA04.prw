#include "PROTHEUS.CH"
#include "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CYCOMA04  º Autor ³Carlos A. Gomes Jr. º Data ³  07/11/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Saldos dos Custos                                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function CYCOMA04

Local aArea := GetArea(), oDlg, oGetFiltro, _cFiltro := SPACE(10)

ChkTemplate("LOT")

DEFINE MSDIALOG oDlg TITLE "Escolha a Visualizacao do Custo" From 05,10 To 20,70 OF oMainWnd

@020,05 BUTTON "Por &Empreendimento" 	SIZE 60,12 ACTION T_CstEmpreend(_cFiltro) PIXEL
@035,05 BUTTON "Por &Etapa" 			SIZE 60,12 ACTION T_CstEtapa(_cFiltro) PIXEL
@050,05 BUTTON "Por &Lote" 				SIZE 60,12 ACTION T_CstLote(_cFiltro) PIXEL
@065,05 BUTTON "Por &Data" 				SIZE 60,12 ACTION T_CstData(_cFiltro) PIXEL
@080,05 BUTTON "Por &Produto" 			SIZE 60,12 ACTION T_CstProduto(_cFiltro) PIXEL
 
@20,115 SAY "Filtro" SIZE 30,08 OF oDlg PIXEL
@20,135 MSGET oGetFiltro VAR _cFiltro SIZE 80,08 OF oDlg PIXEL 
	
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nopca:=1,If(.T.,oDlg:End(),nOpca :=0)},{||oDlg:End()}) CENTER
	
Return                                                           

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
CUSTO POR EMPREENDIMENTO
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Template Function CstEmpreend(_cFiltro)
Local aArea     := GetArea(), oDlg2, aVetor := {}, oListParc
Local lIsOracle := "ORACLE" $ TCGetDB()

_cQry := "SELECT ZB.LFB_PROJET, SUM(ZB.LFB_CUSTO) CUSTO"
_cQry += " FROM " + RetSqlName("LFB") + " ZB"
_cQry += " WHERE ZB.D_E_L_E_T_ <> '*' AND ZB.LFB_FILIAL = '" + xFilial("LFB") + "'"   
If lIsOracle
	_cQry += " AND LENGTH(TRIM(ZB.LFB_PROJET)) = 1"
Else
	_cQry += " AND LEN(RTRIM(ZB.LFB_PROJET)) = 1"
EndIf
_cQry += " GROUP BY ZB.LFB_PROJET" 

_cQry := ChangeQuery(_cQry)

dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB2", .F., .T.)                                
TRB2->(DbGoTop())                        

While !TRB2->(Eof())

	Aadd(aVetor,{		TRB2->LFB_PROJET,;
						TRB2->CUSTO})
		
	TRB2->(DbSkip())
End

TRB2->(DbCloseArea())	

if len(aVetor) > 0               
	DEFINE MSDIALOG oDlg2 TITLE "Custo Sintetico Por Empreendimento" From 05,10 To 32,95 OF oMainWnd

	@014,005 LISTBOX oListParc FIELDS HEADER 	"Empreend.",;
												"Custo" SIZE 325,162 OF oDlg2 PIXEL

	oListParc:SetArray( aVetor )
	oListParc:bLine := {||{aVetor[oListParc:nAt,1],;
				Transform(	aVetor[oListParc:nAt,2],"@e 9,999,999.99")}}


	ACTIVATE MSDIALOG oDlg2 ON INIT EnchoiceBar(oDlg2,{||nopca:=1,If(.T.,oDlg2:End(),nOpca :=0)},{||oDlg2:End()}) CENTER
Else
   	Aviso("Custos", "Nao foi encontrato nenhum registro de custos!", {"Ok"} )
EndIf

RestArea(aArea)

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
CUSTO POR ETAPA
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Template Function CstEtapa(_cFiltro)
Local aArea     := GetArea(), oDlg2, aVetor := {}, oListParc
Local lIsOracle := "ORACLE" $ TCGetDB()

_cQry := "SELECT ZB.LFB_PROJET, SUM(ZB.LFB_CUSTO) CUSTO"
_cQry += " FROM " + RetSqlName("LFB") + " ZB"
_cQry += " WHERE ZB.D_E_L_E_T_ <> '*' AND ZB.LFB_FILIAL = '" + xFilial("LFB") + "'"   
If lIsOracle
	_cQry += " AND LENGTH(TRIM(ZB.LFB_PROJET)) = 2"
Else
	_cQry += " AND LEN(RTRIM(ZB.LFB_PROJET)) = 2"
EndIf
_cQry += " GROUP BY ZB.LFB_PROJET" 

_cQry := ChangeQuery(_cQry)
dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB2", .F., .T.)                                
TRB2->(DbGoTop())                        

While !TRB2->(Eof())

	Aadd(aVetor,{		TRB2->LFB_PROJET,;
						TRB2->CUSTO})
		
	TRB2->(DbSkip())
End

TRB2->(DbCloseArea())	

if len(aVetor) > 0               
	DEFINE MSDIALOG oDlg2 TITLE "Custo Sintetico Por Etapa" From 05,10 To 32,95 OF oMainWnd

	@014,005 LISTBOX oListParc FIELDS HEADER 	"Etapa",;
												"Custo" SIZE 325,162 OF oDlg2 PIXEL

	oListParc:SetArray( aVetor )
	oListParc:bLine := {||{aVetor[oListParc:nAt,1],;
				Transform(	aVetor[oListParc:nAt,2],"@e 9,999,999.99")}}


	ACTIVATE MSDIALOG oDlg2 ON INIT EnchoiceBar(oDlg2,{||nopca:=1,If(.T.,oDlg2:End(),nOpca :=0)},{||oDlg2:End()}) CENTER
Else
   	Aviso("Custos", "Nao foi encontrato nenhum registro de custos!", {"Ok"} )
EndIf

RestArea(aArea)

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
CUSTO POR LOTE
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Template Function CstLote(_cFiltro)
Local aArea := GetArea(), oDlg2, aVetor := {}, oListParc

_cQry := "SELECT ZB.LFB_PROJET, SUM(ZB.LFB_CUSTO) CUSTO"
_cQry += " FROM " + RetSqlName("LFB") + " ZB"
_cQry += " WHERE ZB.D_E_L_E_T_ <> '*' AND ZB.LFB_FILIAL = '" + xFilial("LFB") + "'"   
if Len(alltrim(_cFiltro)) > 0 
	_cQry += " AND ZB.LFB_PROJET LIKE '" + _cFiltro + "'"
EndIf
_cQry += " GROUP BY ZB.LFB_PROJET" 
_cQry += " ORDER BY ZB.LFB_PROJET"

_cQry := ChangeQuery(_cQry)
dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB2", .F., .T.)                                
TRB2->(DbGoTop())                        

While !TRB2->(Eof())

	Aadd(aVetor,{		IIF(len(alltrim(TRB2->LFB_PROJET))=1,alltrim(TRB2->LFB_PROJET),""),;
						IIF(len(alltrim(TRB2->LFB_PROJET))=2,alltrim(TRB2->LFB_PROJET),""),;
						IIF(len(alltrim(TRB2->LFB_PROJET))>2,alltrim(TRB2->LFB_PROJET),""),;
						TRB2->CUSTO})
		
	TRB2->(DbSkip())
End

TRB2->(DbCloseArea())	

if len(aVetor) > 0               
	DEFINE MSDIALOG oDlg2 TITLE "Custo Sintetico Por Lote" From 05,10 To 32,95 OF oMainWnd

	@014,005 LISTBOX oListParc FIELDS HEADER 	"Empreend.",;
												"    Etapa",;
												"     Lote",;
												"Custo" SIZE 325,162 OF oDlg2 PIXEL

	oListParc:SetArray( aVetor )
	oListParc:bLine := {||{aVetor[oListParc:nAt,1],;
							aVetor[oListParc:nAt,2],;                                 
						    aVetor[oListParc:nAt,3],;	
				Transform(	aVetor[oListParc:nAt,4],"@e 9,999,999.99")}}


	ACTIVATE MSDIALOG oDlg2 ON INIT EnchoiceBar(oDlg2,{||nopca:=1,If(.T.,oDlg2:End(),nOpca :=0)},{||oDlg2:End()}) CENTER
Else
   	Aviso("Custos", "Nao foi encontrato nenhum registro de custos!", {"Ok"} )
EndIf

RestArea(aArea)

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
CUSTO POR DATA
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Template Function CstData(_cFiltro)
Local aArea := GetArea(), oDlg2, aVetor := {}, oListParc

_cQry := "SELECT ZB.LFB_PROJET, ZB.LFB_EMISSA, SUM(ZB.LFB_CUSTO) CUSTO"
_cQry += " FROM " + RetSqlName("LFB") + " ZB"
_cQry += " WHERE ZB.D_E_L_E_T_ <> '*' AND ZB.LFB_FILIAL = '" + xFilial("LFB") + "'"   
if Len(alltrim(_cFiltro)) > 0 
	_cQry += " AND ZB.LFB_PROJET LIKE '" + _cFiltro + "'"
EndIf
_cQry += " GROUP BY ZB.LFB_PROJET, ZB.LFB_EMISSA" 
_cQry += " ORDER BY ZB.LFB_PROJET, ZB.LFB_EMISSA"

_cQry := ChangeQuery(_cQry)
dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB2", .F., .T.)                                

TRB2->(DbGoTop())                        

While !TRB2->(Eof())

	Aadd(aVetor,{		IIF(len(alltrim(TRB2->LFB_PROJET))=1,alltrim(TRB2->LFB_PROJET),""),;
						IIF(len(alltrim(TRB2->LFB_PROJET))=2,alltrim(TRB2->LFB_PROJET),""),;
						IIF(len(alltrim(TRB2->LFB_PROJET))>2,alltrim(TRB2->LFB_PROJET),""),;
						STOD(TRB2->LFB_EMISSA),;
						TRB2->CUSTO})
		
	TRB2->(DbSkip())
End

TRB2->(DbCloseArea())	

if len(aVetor) > 0               
	DEFINE MSDIALOG oDlg2 TITLE "Custo Sintetico Por Data" From 05,10 To 32,95 OF oMainWnd

	@014,005 LISTBOX oListParc FIELDS HEADER 	"Empreend.",;
												"    Etapa",;
												"     Lote",;
												"Data",;
												"Custo" SIZE 325,162 OF oDlg2 PIXEL

	oListParc:SetArray( aVetor )
	oListParc:bLine := {||{aVetor[oListParc:nAt,1],;
							aVetor[oListParc:nAt,2],;                                 
						    aVetor[oListParc:nAt,3],;	
						    aVetor[oListParc:nAt,4],;	
				Transform(	aVetor[oListParc:nAt,5],"@e 9,999,999.99")}}


	ACTIVATE MSDIALOG oDlg2 ON INIT EnchoiceBar(oDlg2,{||nopca:=1,If(.T.,oDlg2:End(),nOpca :=0)},{||oDlg2:End()}) CENTER
Else
   	Aviso("Custos", "Nao foi encontrato nenhum registro de custos!", {"Ok"} )
EndIf

RestArea(aArea)

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
CUSTO POR PRODUTO
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Template Function CstProduto(_cFiltro)
Local aArea := GetArea(), oDlg2, aVetor := {}, oListParc

_cQry := "SELECT ZB.LFB_PROJET, ZB.LFB_PRODUT, SUM(ZB.LFB_CUSTO) CUSTO"
_cQry += " FROM " + RetSqlName("LFB") + " ZB"
_cQry += " WHERE ZB.D_E_L_E_T_ <> '*' AND ZB.LFB_FILIAL = '" + xFilial("LFB") + "'"   
if Len(alltrim(_cFiltro)) > 0 
	_cQry += " AND ZB.LFB_PROJET LIKE '" + _cFiltro + "'"
EndIf
_cQry += " GROUP BY ZB.LFB_PROJET, ZB.LFB_PRODUT" 
_cQry += " ORDER BY ZB.LFB_PROJET, ZB.LFB_PRODUT" 

_cQry := ChangeQuery(_cQry)
dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB2", .F., .T.)                                

TRB2->(DbGoTop())                        

While !TRB2->(Eof())

	Aadd(aVetor,{		IIF(len(alltrim(TRB2->LFB_PROJET))=1,alltrim(TRB2->LFB_PROJET),""),;
						IIF(len(alltrim(TRB2->LFB_PROJET))=2,alltrim(TRB2->LFB_PROJET),""),;
						IIF(len(alltrim(TRB2->LFB_PROJET))>2,alltrim(TRB2->LFB_PROJET),""),;
						TRB2->LFB_PRODUT,;
						TRB2->CUSTO})
		
	TRB2->(DbSkip())
End

TRB2->(DbCloseArea())	

if len(aVetor) > 0               
	DEFINE MSDIALOG oDlg2 TITLE "Custo Sintetico Por Produto" From 05,10 To 32,95 OF oMainWnd

	@014,005 LISTBOX oListParc FIELDS HEADER 	"Empreend.",;
												"    Etapa",;
												"     Lote",;
												"Produto",;
												"Custo" SIZE 325,162 OF oDlg2 PIXEL

	oListParc:SetArray( aVetor )
	oListParc:bLine := {||{aVetor[oListParc:nAt,1],;
							aVetor[oListParc:nAt,2],;                                 
						    aVetor[oListParc:nAt,3],;	
						    aVetor[oListParc:nAt,4],;	
				Transform(	aVetor[oListParc:nAt,5],"@e 9,999,999.99")}}


	ACTIVATE MSDIALOG oDlg2 ON INIT EnchoiceBar(oDlg2,{||nopca:=1,If(.T.,oDlg2:End(),nOpca :=0)},{||oDlg2:End()}) CENTER
Else
   	Aviso("Custos", "Nao foi encontrato nenhum registro de custos!", {"Ok"} )
EndIf

RestArea(aArea)

Return NIL