#include "Protheus.Ch"
#include "GCPA008.Ch"
//-- Diretivas para o vetor aVetCO3
#define PARMARCA	1
#define PARTIPO		2
#define PARPARTIC	3
#define PARLOJA		4
#define PARNOME		5
#define PARVLUNIT	6
#define PARRECNO	7
#define PARCLAANT	8
#define PARREVOGA	9
#define PARLANCE	10


/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥ GCPA008  ∫Autor  ≥ Totvs              ∫ Data ≥  01/04/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Funcao para escolha do fornecedor ganhador de cada         ∫±±
±±∫          ≥ produto do edital                                          ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ GCP - Gest„o de Compras Publicas                           ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/

Function GCPA008(aGanhadores,aFracassados,aRetx,lEnableSel,cNumPro,cCodEdt)
Local aHdCO2	:= {}
Local aVetCO2	:= {}
Local aVetAux	:= {}
Local aAlterCO2	:= {}
Local aHdCO3	:= {}
Local aAlterCO3	:= {}					//-- aalterco3 deve ficar em branco, pois nao pode editar as informacoes
Local cAcao		:= "1"
Local cObsSC	:= ""
Local oDlg
Local oFont1
Local oOk		:= LoadBitmap( GetResources(), "LBOK")   //CHECKED    
Local oNo		:= LoadBitmap( GetResources(), "LBNO") //UNCHECKED 

Local oObsSC

Local lGCPMkCO3	:= .T.
Local cAval		:= ""
Local aButtons	:= {}

//-- Controle de dimensoes de objetos
Local aSize			:= {}
Local aObjects		:= {}
Local aInfo			:= {}
Local aPosObj		:= {}

Private	aPosCpo	:= {}

Private oGetD
Private oGtDCO3
Private nRanking:= 0
Private aVetCO3	:= {}
Private aVenc	:= {}
Private lChkEdt	:= .F.
Private lAceita	:= .F.
Private cCodPro	:= ""
Private cLote	:= Space(Len(CO2->CO2_LOTE))


DEFAULT aGanhadores := {}
DEFAULT aFracassados:= {}
DEFAULT aRetx		:= {}
DEFAULT lEnableSel	:= .T.
DEFAULT cNumPro := Space(Len(CO1->CO1_NUMPRO))
DEFAULT cCodEdt := Space(Len(CO1->CO1_CODEDT)) 

If !CO1->CO1_REMAN
	AAdd(aAlterCO2,"CO2_FRACAS")
	AAdd(aAlterCO2,"CO2_OBS")
	lEnableSel := .F.
EndIf

If GCPChkCO2(@cNumPro,@cCodEdt,aHdCO2,aVetCO2,oNo,aGanhadores,aFracassados,aVetAux)

	If	CO1->CO1_AVAL$"2-3" .And. !CO1->CO1_REMAN .And.	GCP08MntV() 
		aAdd(aButtons,{"PRECO",{|| GCP08Vnc(),GCP08VlRea() },"Vlr.Unitario","Vlr.Unit"})
	EndIf

	//-- Calcula as dimensoes dos objetos
	aSize  := MsAdvSize(.T.)
	
	AAdd( aObjects ,{ 100 ,50 ,.T. ,.T. } )
	AAdd( aObjects ,{ 100 ,35 ,.T. ,.T. } )
	AAdd( aObjects ,{ 100 ,15 ,.T. ,.T. } )
	
	aInfo   := { aSize[1],aSize[2],aSize[3],aSize[4], 0, 0 }
	aPosObj := MsObjSize( aInfo, aObjects, .T. )
	
	aHdCO3 := GCPMontaHd("2")
	Inclui := .F.

	DEFINE MSDIALOG oDlg TITLE STR0007+" - "+STR0049+" "+cCodEdt+" - "+STR0048+" "+cNumPro FROM aSize[7],0 TO aSize[6],aSize[5] OF oDlg PIXEL		//"Escolha do ganhador"

		oGetD := MSNewGetDados():New(aPosObj[ 1, 1 ],aPosObj[ 1, 2 ],aPosObj[ 1, 3 ],aPosObj[ 1, 4 ],GD_UPDATE,"GCPA008LOK",,,aAlterCO2,000,999,,,,oDlg,aHdCO2,aVetAux)
		If	!lChkEdt .And. lEnableSel
			bLDblClick := oGetD:oBrowse:bLDblClick
			oGetD:oBrowse:bLDblClick := {|| GCPMkCO2(oOk,oNo,aVetCO2,aVetAux) }
		EndIf
		oGetD:oBrowse:bChange:={||GCPPartic(oNo,aFracassados,aVetCO2,aHdCO2,aHdCO3,@lGCPMkCO3,@cAval)}

		oGtDCO3 := MSNewGetDados():New(aPosObj[ 2, 1 ], aPosObj[ 2, 2 ],aPosObj[ 2, 3 ], aPosObj[ 2, 4 ],GD_UPDATE,"AllwaysTrue","AllwaysTrue",,aAlterCO3,000,999,"AllwaysTrue","AllwaysTrue",,oDlg,aHdCO3,aVetCO3)
		If	!lChkEdt .And. lGCPMkCO3
			bLDblClick := oGtDCO3:oBrowse:bLDblClick
			oGtDCO3:oBrowse:bLDblClick := {|| lGCPMkCO3:=.F., GCPMkCO3() }
		EndIf
		
		@ aPosObj[ 3, 1 ],aPosObj[ 3, 2 ] GET oObsSC VAR cObsSC MULTILINE TEXT FONT oFont1 SIZE aPosObj[ 3, 3 ],aPosObj[ 3, 4 ] PIXEL OF oDlg

	ACTIVATE MSDIALOG oDlg CENTER ON INIT EnchoiceBar(oDlg,{|| Iif(GCPA008TOK(),GCP08Ok("1",oDlg,aFracassados,aGanhadores,aVetCO2,aHdCO2,"1",lGCPMkCO3),.T.) },{|| cAcao:=Iif(lEnableSel,"2","1"), GCP08Ok(cAcao,oDlg,aFracassados,aGanhadores,aVetCO2,aHdCO2,"2",lGCPMkCO3) },,aButtons)


	If !lChkEdt
		If aScan(aFracassados,{|x| x[3] == .F.}) <= 0 .And. !Empty(aFracassados)
			aGanhadores:= {STR0034,aVenc,.F.} // "Ganhadores Revogados"
		Else
			aGanhadores := {If(aScan(aVenc,{|x| !Empty(x[3]) })>0,UPPER(STR0022),""),aVenc,.T.}		//"GANHADORES OK"
		EndIf
		If !Empty(aGanhadores[2])
			aGanhadores[2,1,8]:=cObsSC
		EndIf
	
		If Len(aRetx)>0
			aRetx[1] := aGanhadores[1]
		Endif	
	EndIf
			
EndIf	

Return(.T.) 


/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥  GCPA008 ∫Autor  ≥ Totvs              ∫ Data ≥  23/10/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Funcao para montar o cabeÁalho de itens do edital          ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ GCP - Gest„o de Compras Publicas                            ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function GCPMontaHd(cAcao,cAval)
Local aAHeader	:= {}
SX3->(DbSetOrder(2))

If	cAcao=="1"									//-- Motagem do cabecalho de itens do edital
	Aadd(aAHeader, {" ","MARCA","@BMP",2,0,".T." ,,"C","",,,})
	SX3->(DbSeek("CO2_FRACAS"))
	AAdd( aAHeader, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO} )
	If	cAval == "1"							//-- Por Item
		SX3->(DbSeek("CO2_ITEM"))
		AAdd( aAHeader, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO} )
		SX3->(DbSeek("CO2_CODPRO"))
		AAdd( aAHeader, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO} )
		SX3->(DbSeek("CO2_DESCR"))
		AAdd( aAHeader, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO} )
	ElseIf cAval == "2"							//-- Por Lote
		SX3->(DbSeek("CO2_LOTE"))
		AAdd( aAHeader, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO} )
	ElseIf cAval == "3"							//-- Por Edital
		SX3->(DbSeek("CO2_CODEDT"))
		AAdd( aAHeader, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO} )
	EndIf
	SX3->(DbSeek("CO2_QUANT"))
	AAdd( aAHeader, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO} )
	SX3->(DbSeek("C7_QUJE"))
	AAdd( aAHeader, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO} )
	SX3->(DbSeek("CNB_SLDREC"))
	AAdd( aAHeader, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO} )
	SX3->(DbSeek("CO2_OBS"))
	AAdd( aAHeader, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO} )
ElseIf cAcao=="2"								//-- Montagem do cabecalho de licitantes
	SX3->(DbSeek("CO3_RANK"))
	AAdd( aAHeader, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO} )
	AAdd( aAHeader, {"Tipo                ","TIPO","@!",20,0,".T.",,"C","",,,} )
	SX3->(DbSeek("CO3_CODIGO"))
	AAdd( aAHeader, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO} )
	SX3->(DbSeek("CO3_LOJA"))
	AAdd( aAHeader, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO} )
	SX3->(DbSeek("CO3_NOME"))
	AAdd( aAHeader, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO} )
	SX3->(DbSeek("CO3_VLUNIT"))
	AAdd( aAHeader, {STR0022,SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO} )		//"Ganhadores Ok"
	AAdd( aAHeader, {"Reg                 ","RECNO","@9",10,0,".T.",,"N","",,,} )
	SX3->(DbSeek("CO3_CLAANT"))
	AAdd( aAHeader, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO} )
	SX3->(DbSeek("CO3_REVOGA"))
	AAdd( aAHeader, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO} )
	SX3->(DbSeek("CO3_LANCE"))
	AAdd( aAHeader, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO} )
ElseIf cAcao=="3"								//-- Montagem do cabecalho para digitacao dos valores unitarios reais do licitante ganhador do Edital
	SX3->(DbSeek("CO2_ITEM"))
	AAdd( aAHeader, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO} )
	SX3->(DbSeek("CO2_CODPRO"))
	AAdd( aAHeader, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO} )
	SX3->(DbSeek("CO2_DESCR"))
	AAdd( aAHeader, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO} )
	SX3->(DbSeek("CO2_QUANT"))
	AAdd( aAHeader, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO} )
	SX3->(DbSeek("CO2_UM"))
	AAdd( aAHeader, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO} )
	SX3->(DbSeek("CO2_VLESTI"))
	AAdd( aAHeader, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO} )
	SX3->(DbSeek("CO3_VLUNIT"))
	AAdd( aAHeader, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,"GCP08VldVR()",SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO} )
	SX3->(DbSeek("D1_TOTAL"))
	AAdd( aAHeader, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,".T.",SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO} )
	SX3->(DbSeek("CO3_LOTE"))
	AAdd( aAHeader, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO} )
	AAdd( aAHeader, {"Reg                 ","RECNO","@9",10,0,".T.",,"N","",,,} )
	AAdd( aAHeader, {"                    ","ITCO2","@!",6,0,".T.",,"C","",,,} )
	SX3->(DbSeek("CO2_VLESTI"))
	AAdd( aAHeader, {"Lance","LANCE",SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO} )

EndIf
Return(aAHeader)




/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥  GCPA008 ∫Autor  ≥ Totvs              ∫ Data ≥  23/10/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Valida os itens do edital                                  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ GCP - Gest„o de Compras Publicas                           ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function GCPChkCO2(cNumPro,cCodEdt,aHdCO2,aVetCO2,oNo,aGanhadores,aFracassados,aVetAux)
Local aRet		:= {}
Local aGCP8GRID := {}
Local cAliasCO2	:= ""
Local cAval		:= ""
Local cDescProd	:= ""
Local cForMar	:= ""
Local cSeek		:= ""
Local lRet		:= .T.
Local lTemArray	:= .F.
Local lTemFrac	:= .F.
Local lGCP8GRID := .F.
Local lGCP8SELF := .T.
Local lGCP8SFOR := .T.
Local nQuant	:= 0
Local nSeek		:= 0
Local nSeek1	:= 0 
Local nCount	:= 0
Local nMarca	:= 0
Local lReman	:= .F.

If Empty(cNumPro)
	lChkEdt := .T.
	lRet := ParamBox({{1,STR0049,cCodEdt,"@!","","CO1","",60,.T.},;									//"Edital"
						{1,STR0048,cNumPro,"@!R XXXXXXXXXXX/XXXX","","","",60,.T.}},STR0007,aRet)	//"Processo"###"Escolha do Ganhador"					

	If	lRet
		cCodEdt := aRet[1]
		cNumPro := aRet[2]  
		CO1->(DbSetOrder(1))
		If	CO1->( ! DbSeek(xFilial("CO1")+cCodEdt+cNumPro) )

			lRet := .F.
		EndIf
	EndIf
EndIf

If	lRet
	cAval	:= CO1->CO1_AVAL
	lReman	:= CO1->CO1_REMAN
	aHdCO2	:= GCPMontaHd("1",cAval)
	If	Len(aGanhadores)>0
		aVenc := aGanhadores[2]
		If	Len(aVenc) > 0
			lTemArray := .T.
		Else	
			lTemArray := .F.
		EndIf
	EndIf
	If	Len(aFracassados)>0 
		lTemFrac := .T.
	Else	
		lTemFrac := .F.
	Endif	

	aVetCO2   := {}
	cAliasCO2 := GetNextAlias()
	
	BeginSQL Alias cAliasCO2
	
	SELECT CO2.R_E_C_N_O_ RecCO2
		
	FROM %table:CO2% CO2
		
	WHERE CO2.CO2_FILIAL = %xfilial:CO2%
		AND CO2.CO2_CODEDT = %exp:cCodEdt%
		AND CO2.CO2_NUMPRO = %exp:cNumPro%
		AND CO2.%NotDel%
	ORDER BY %Order:CO2%
			
	EndSql
	
	While (cAliasCO2)->(!Eof())
		CO2->(DbGoTo((cAliasCO2)->RecCO2))
		nQuant	:= GCPSldItem()
		cCodPro := CO2->CO2_CODPRO
		
		If Existblock('GCP8SELF')  
			lGCP8SELF := Execblock("GCP8SELF",.F.,.F.)
			If ValType(lGCP8SELF) # "L"
				lGCP8SELF := .T.
			EndIf
		EndIf
	
		If lGCP8SELF .And. nQuant > 0 .Or. lChkEdt
			cDescProd := Posicione("SB1",1,xFilial("SB1")+cCodPro,"B1_DESC")
            
			If (lGCP8GRID := Existblock('GCP8GRID'))
				aGCP8GRID := Execblock("GCP8GRID",.F.,.F.,{NIL,cDescProd,STR0032,STR0033})
				If ValType(aGCP8GRID) == "A" .And. Len(aGCP8GRID) == 11
	            	aAdd(aVetCO2,aGCP8GRID)
				Else
	   				lGCP8GRID := .F.
				EndIf
			EndIf

			If !lGCP8GRID
		 		AAdd(aVetCO2, Array(11))
	
				nSeek := Len(aVetCO2)
				/*
				aVetCO2
				1 - marca
				2 -	revogado
				3 - item
				4 - produto
				5 - desc prod
				6 - quant
				7 - quje
				8 - saldo
				9 - lote
				10-	edital
				11- obs
				*/
				
				aVetCO2[nSeek,1]:= oNo
				aVetCO2[nSeek,2]:= CO2->CO2_FRACAS
				aVetCO2[nSeek,3]:= CO2->CO2_ITEM
				aVetCO2[nSeek,4]:= cCodPro
				aVetCO2[nSeek,5]:= cDescProd
				aVetCO2[nSeek,6]:= CO2->CO2_QUANT
				aVetCO2[nSeek,7]:= 0
				aVetCO2[nSeek,8]:= 0
				aVetCO2[nSeek,9]:= CO2->CO2_LOTE
				aVetCO2[nSeek,10]:= CO2->CO2_CODEDT
				aVetCO2[nSeek,11]:= CO2->CO2_OBS
			EndIf
			
			//-- Vetor auxiliar apresentado na getdados de itens do edital
			GCPVetAux("1",cAval,aVetAux,aVetCO2,nQuant,,aHdCO2)

			If	!lTemFrac
				AAdd(aFracassados, {CO2->CO2_ITEM, cCodPro, Iif(CO2->CO2_FRACAS=="S",.T.,.F.), Iif(CO2->CO2_FRACAS=="S",STR0032,STR0033)})// "Revogado","N„o Revogado"
			EndIf
			nSeek := AScan(aFracassados, {|x| x[1] == CO2->CO2_ITEM .And. x[2] == cCodPro })
			If	nSeek > 0
				aVetCO2[Len(aVetCO2),2]:=Iif(aFracassados[nSeek,3],"S","N")
			EndIf

			If	!lTemArray
				nCount  := 0
				cForMar := ""
				nMarca  := 0
				
				CO3->(DbSetOrder(1))

				cAliasCO3 := "GCP008SelFor"
			
				BeginSQL Alias cAliasCO3
			
				SELECT CO3.R_E_C_N_O_ RecCO3
				
				FROM %table:CO3% CO3
				
				WHERE CO3.CO3_FILIAL = %xfilial:CO3%
					AND CO3.CO3_CODEDT = %exp:cCodEdt%
					AND CO3.CO3_NUMPRO = %exp:cNumPro%
					AND CO3.CO3_CODPRO = %exp:cCodPro%
					AND CO3.CO3_REVOGA <> '1'
					AND CO3.%NotDel%
				ORDER BY %Order:CO3%
					
				EndSql
			
				While (cAliasCO3)->(!Eof())
					CO3->(DbGoTo((cAliasCO3)->RecCO3))
					
					If Existblock('GCP8SFOR')  
						lGCP8SFOR := Execblock("GCP8SFOR",.F.,.F.)
						If ValType(lGCP8SFOR) # "L"
							lGCP8SFOR := .T.
						EndIf
					EndIf
					
					If lGCP8SFOR
						nCount ++
						//-- Identifica o ganhador, portanto apenas o campo CO3_CLASS podera ser utilizado. Os processos de escolha do ganhador e qual o ganhador no remanescente utilizam essa verificacao.  
						//-- Se o campo CO3_CLASS estiver diferente de "1" quer dizer que o usuario nao confirmou a escolha do ganhador.
						If	CO3->CO3_CLASS == "1" .Or. (!lReman .And. CO3->CO3_RANK=="001")
							cForMar := CO3->CO3_TIPO+CO3->CO3_CODIGO+CO3->CO3_LOJA
							nMarca  := nCount
							Exit
						Endif
					EndIf
					
					(cAliasCO3)->(DbSkip())
				EndDo
				(cAliasCO3)->(DbCloseArea())
				
				AAdd(aVenc,{CO2->CO2_ITEM,;								//-- 01
							cCodPro,;									//-- 02
							cForMar,;									//-- 03
							nMarca,;									//-- 04
							aVetCO2[Len(aVetCO2),2],;					//-- 05
							CO2->CO2_LOTE,;								//-- 06 - Lote
							CO2->CO2_OBS,;								//-- 07 - Observacao
							"",;										//-- 08
							0,;											//-- 09 - Valor unitario real para editais com avaliacao por lote ou Global
							{},;										//-- 10 - No remanescente se o proximo ganhador nao aceitar as mesmas condicoes do ganhador anterior ele sera desclassificado
							CO2->CO2_QUANT})							//-- 11 - Saldo a receber		      
			EndIf
		EndIf
		(cAliasCO2)->(DbSkip())
	EndDo
		
	(cAliasCO2)->(DbCloseArea())

	lRet := !Empty(aVetCO2)

	If	lRet
		SC7->(DbSetOrder(2))	//--C7_FILIAL + C7_PRODUTO + C7_FORNECE + C7_LOJA + C7_NUM
		For nSeek := 1 To Len(aVenc)
			cSeek:=SC7->(xFilial("SC7"))+aVenc[nSeek,2]
			bWhile := {|| SC7->( !Eof() .And. SC7->C7_FILIAL + SC7->C7_PRODUTO == cSeek ) }

			If	SC7->(DbSeek(cSeek))
				While Eval(bWhile)
//SC7->C7_RESREM<>"S" .And. 
					If	SC7->C7_CODED+SC7->C7_NUMPR==cCodEdt+cNumPro
						nSeek1 := AScan(aVetCO2,{|x| x[4] + x[9] == SC7->C7_PRODUTO + aVenc[nSeek,6]})
						If	nSeek1 > 0
							aVetCO2[nSeek1,7] := aVetCO2[nSeek1,7] + SC7->C7_QUJE
						EndIf
						//-- Se nao efetuou a entrega total, abate a quantidade ja entregue (CO2_QUANT - C7_QUJE)
						//-- Se efetuou a entrega total avenc[nseek,11] devera permanecer com a quantidade original CO2_QUANT
						If	SC7->C7_QUJE<aVenc[nSeek,11]
							aVenc[nSeek,11]-=SC7->C7_QUJE
						EndIf

						If	cAval == "1"
							nSeek1 := AScan(aVetAux,{|x| x[4] == aVenc[nSeek,2] })
							If	nSeek1 > 0
								aVetAux[nSeek1,7] += SC7->C7_QUJE
								aVetAux[nSeek1,8] := Iif(aVetAux[nSeek1,6]>aVetAux[nSeek1,7],aVetAux[nSeek1,6]-aVetAux[nSeek1,7],0)
							EndIf
						ElseIf cAval == "2"
							nSeek1 := AScan(aVetAux,{|x| x[3] == aVenc[nSeek,6] })
							If	nSeek1 > 0
								aVetAux[nSeek1,5] += SC7->C7_QUJE
								aVetAux[nSeek1,6] := Iif(aVetAux[nSeek1,4]>aVetAux[nSeek1,5],aVetAux[nSeek1,4]-aVetAux[nSeek1,5],0)
							Else
							
							EndIf
						ElseIf cAval == "3"
							nSeek1 := AScan(aVetAux,{|x| x[3] == cCodEdt })
							If	nSeek1 > 0
								aVetAux[nSeek1,5] += SC7->C7_QUJE
								aVetAux[nSeek1,6] := Iif(aVetAux[nSeek1,4]>aVetAux[nSeek1,5],aVetAux[nSeek1,4]-aVetAux[nSeek1,5],0)
							EndIf
						EndIf
					EndIf
					SC7->(DbSkip())
				EndDo
			EndIf

			If	cAval=="2"
				For nSeek1 := 1 To Len(aVenc)
					//--distribui o vencedor para todos os lotes iguais
					If	aVenc[nSeek1,6]==aVenc[nSeek,6] .And. Empty(aVenc[nSeek1,3])
						aVenc[nSeek1,3]:=aVenc[nSeek,3]
						aVenc[nSeek1,4]:=aVenc[nSeek,4]
					EndIf
				Next
			EndIf

		Next
	EndIf

EndIf			 		 

If	!lRet
	Help(" ",1,"GCP08PROD")// "N„o h· produtos cadastrados para este edital."
EndIf

Return(lRet)

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥GCPPartic ∫Autor  ≥ Totvs              ∫ Data ≥  23/10/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Funcao para fazer a escolha do Licitante                   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ GCP - Gest„o de Compras Publicas                           ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function GCPPartic(oNo,aFracassados,aVetCO2,aHdCO2,aHdCO3,lGCPMkCO3,cAval)
Local cAliasCO3 := ""
Local cNumPro	:= CO1->CO1_NUMPRO
Local cCodEdt	:= CO1->CO1_CODEDT
Local cNome		:= ""
Local cTipo		:= ""
Local cTxtFor	:= STR0024 //"Fornecedor"
Local cTxtPFor	:= STR0025 //"Pre-Fornecedor"
Local lRev		:= (oGetD:aCols[oGetD:nAt,2]=="S")
Local lOrdVlr	:= .T.
Local lGCP8FORN := .T.
Local nSeek		:= 0
Local nSeek1	:= 0

aVetCO3	:= {}
cAval	:= CO1->CO1_AVAL

lGCPMkCO3 := GCP08MntV()

//-- Analisa todo o vetor classificando os revogados e nao revogados
GCPVetAux("2",cAval,oGetD:aCols,aVetCO2,,aFracassados,aHdCO2)

If	CO1->CO1_MODALI == "LL"
	cTxtFor  := STR0026 //"Cliente"
	cTxtPFor := STR0027 //"Pre-Cliente"
EndIf

cAliasCO3 := GetNextAlias()

If	cAval == "1"										//-- por item
	/*
	1 - marca
	2 - revogado
	3 - item
	4 - produto
	5 - desc prod
	6 - quant
	7 - quje
	8 - saldo
	9 - obs
	10- d_e_l_e_t_
	*/
	cCodPro := oGetD:aCols[oGetD:nAt,4]

	BeginSQL Alias cAliasCO3
						
	SELECT CO3.R_E_C_N_O_ RecCO3
							
	FROM %table:CO3% CO3
							
	WHERE CO3.CO3_FILIAL = %xfilial:CO3%
		AND CO3.CO3_CODEDT = %exp:cCodEdt%
		AND CO3.CO3_NUMPRO = %exp:cNumPro%
		AND CO3.CO3_CODPRO = %exp:cCodPro%
		AND CO3.%NotDel%
	ORDER BY %Order:CO3%
								
	EndSql
	
ElseIf cAval == "2"										//-- por lote
	/*
	1 - marca
	2 - revogado
	3 - <<<lote>>>
	4 - quant
	5 - quje
	6 - saldo
	7 - obs
	8 - d_e_l_e_t_
	*/
	cLote := oGetD:aCols[oGetD:nAt,3]

	BeginSQL Alias cAliasCO3
						
	SELECT CO3.R_E_C_N_O_ RecCO3
							
	FROM %table:CO3% CO3
							
	WHERE CO3.CO3_FILIAL = %xfilial:CO3%
		AND CO3.CO3_CODEDT = %exp:cCodEdt%
		AND CO3.CO3_NUMPRO = %exp:cNumPro%
		AND CO3.CO3_LOTE = %exp:cLote%
		AND CO3.%NotDel%
	ORDER BY %Order:CO3%
								
	EndSql
	
ElseIf	cAval == "3"									//-- por edital
	/*
	1 - marca
	2 - revogado
	3 - <<<edital>>>
	4 - quant
	5 - quje
	6 - saldo
	7 - obs
	8 - d_e_l_e_t_
	*/
	BeginSQL Alias cAliasCO3
					
	SELECT CO3.R_E_C_N_O_ RecCO3
							
	FROM %table:CO3% CO3
							
	WHERE CO3.CO3_FILIAL = %xfilial:CO3%
		AND CO3.CO3_CODEDT = %exp:cCodEdt%
		AND CO3.CO3_NUMPRO = %exp:cNumPro%
		AND CO3.%NotDel%
	ORDER BY %Order:CO3%
								
	EndSql

EndIf
					
While (cAliasCO3)->(!Eof())
	CO3->(DbGoTo((cAliasCO3)->RecCO3))
		
	If Existblock('GCP8FORN')  
		lGCP8FORN := Execblock("GCP8FORN",.F.,.F.)
		If ValType(lGCP8FORN) # "L"
			lGCP8FORN := .T.
		EndIf
	EndIf

	If lGCP8FORN

		nSeek1 := AScan(aVenc,{|x| x[6] + x[2] == CO3->CO3_LOTE + CO3->CO3_CODPRO })

		If	(nSeek:=AScan(aVetCO3,{|x| x[PARPARTIC]+x[PARLOJA]==CO3->CO3_CODIGO+CO3->CO3_LOJA}))==0

			If	CO3->CO3_TIPO=="1"
				cNome := Posicione("CO6",1,xFilial("CO6")+CO3->CO3_CODIGO+CO3->CO3_LOJA,"CO6_NOME")
				cTipo := cTxtPFor
			Else
				If	CO1->CO1_MODALI == "LL"
					cNome := Posicione("SA1",1,xFilial("SA1")+CO3->CO3_CODIGO+CO3->CO3_LOJA,"A1_NOME")				
				Else
					cNome := Posicione("SA2",1,xFilial("SA2")+CO3->CO3_CODIGO+CO3->CO3_LOJA,"A2_NOME")
				EndIf
				cTipo := cTxtFor
			EndIf
				
	 		AAdd(aVetCO3, Array(Len(aHdCO3)+1))
		
			nSeek	:= Len(aVetCO3)
			If	!Empty(CO3->CO3_RANK)
				lOrdVlr := .F.
			EndIf 
		
			aVetCO3[nSeek,PARMARCA]	:= Iif(Empty(CO3->CO3_RANK).Or. lRev,Replicate("9",Len(CO3->CO3_RANK)),CO3->CO3_RANK)					//-- 01 - Ranking
			aVetCO3[nSeek,PARTIPO]	:= PadR(cTipo,20)																				//-- 02 - Tipo do participante (fornecedor/cliente)
			aVetCO3[nSeek,PARPARTIC]:= CO3->CO3_CODIGO																				//-- 03 - Codigo do participante
			aVetCO3[nSeek,PARLOJA]	:= CO3->CO3_LOJA																				//-- 04 - Loja do participante
			aVetCO3[nSeek,PARNOME]	:= cNome																						//-- 05 - Nome do participante
			//-- Recebimentos parciais atualizam a posicao 7 do vetor avetco2. Quantidade a receber
			If	(cAval=="2" .Or. cAval=="3") .And. CO3->CO3_REVOGA<>"1" .And. (CO3->CO3_CLASS=="1" .Or. CO3->CO3_CLAANT=="1")
				aVetCO3[nSeek,PARVLUNIT]:= aVenc[nSeek1,11]*CO3->CO3_VLUNIT															//-- 06 - Saldo a receber
			Else
				aVetCO3[nSeek,PARVLUNIT]:= CO3->CO3_VLUNIT																			//-- 06 - Saldo a receber
			EndIf
			aVetCO3[nSeek,PARRECNO]	:= (cAliasCO3)->RecCO3																			//-- 07 - Nro. registro tabela CO3
			aVetCO3[nSeek,PARCLAANT]:= CO3->CO3_CLAANT																				//-- 08 - Classificacao do participante
			If	CO3->CO3_REVOGA=="1"
				aVetCO3[nSeek,PARREVOGA]:= CO3->CO3_REVOGA																			//-- 09 - Participante revogado
			EndIf
			If	CO3->CO3_LANCE>0
				aVetCO3[nSeek,PARLANCE]:= CO3->CO3_LANCE																			//-- 10 - Historico do lance
			EndIf
			aVetCO3[nSeek,Len(aHdCO3)+1]:= .F.																						//-- 11 - Linha ativa ou deletada
		
		Else
			If	(cAval=="2" .Or. cAval=="3") .And. CO3->CO3_REVOGA<>"1" .And. (CO3->CO3_CLASS=="1" .Or. CO3->CO3_CLAANT=="1")
				aVetCO3[nSeek,PARVLUNIT] += aVenc[nSeek1,11]*CO3->CO3_VLUNIT														//-- 06 - Saldo a receber 
			EndIf
			If	CO3->CO3_REVOGA=="1"
				aVetCO3[nSeek,PARREVOGA]:=CO3->CO3_REVOGA																			//-- 09 - Participante revogado
			EndIf
			If	CO3->CO3_LANCE>0
				aVetCO3[nSeek,PARLANCE]:= CO3->CO3_LANCE																			//-- 10 - Historico do lance
			EndIf			
		EndIf
	EndIf

	(cAliasCO3)->(DbSkip())
EndDo
(cAliasCO3)->(DbCloseArea())

If	Empty(aVetCO3)
	AAdd(aVetCO3, Array(Len(aHdCO3)+1))
	aVetCO3[1,PARMARCA]	:= ""
	aVetCO3[1,PARTIPO]	:= ""
	aVetCO3[1,PARPARTIC]:= ""
	aVetCO3[1,PARLOJA]	:= ""
	aVetCO3[1,PARNOME]	:= ""
	aVetCO3[1,PARVLUNIT]:= 0
	aVetCO3[1,PARRECNO]	:= 0
	aVetCO3[1,PARCLAANT]:= ""
	aVetCO3[1,PARREVOGA]:= ""
	aVetCO3[1,Len(aHdCO3)+1]:= .F.
EndIf
If	lOrdVlr
	If	CO1->CO1_MODALI == "LL"
		ASort(aVetCO3,,,{|x,y|x[PARVLUNIT] > y[PARVLUNIT]})
	Else
		ASort(aVetCO3,,,{|x,y|x[PARVLUNIT] < y[PARVLUNIT]})
	EndIf
Else
	ASort(aVetCO3,,,{|x,y|x[PARMARCA] < y[PARMARCA]})
EndIf

oGtDCO3:SetArray(aVetCO3)
oGtDCO3:Refresh()

Return .T.

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥  GCPA008 ∫Autor  ≥ Totvs              ∫ Data ≥  23/10/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Funcao para marcar os itens                                ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ GCP - Gest„o de Compras Publicas                           ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function GCPMkCO2(oOk,oNo,aVetCO2,aVetAux)
Local cAval := CO1->CO1_AVAL

If	oGetD:aCols[oGetD:nAt,1]:CNAME == "LBNO"
	oGetD:aCols[oGetD:nAt,1]:= oOk
	aVetCO2[oGetD:nAt,1]:= oOk
	aVetAux[oGetD:nAt,1]:= oOk
Else        
	oGetD:aCols[oGetD:nAt,1]:= oNo
	aVetCO2[oGetD:nAt,1]:= oNo
	aVetAux[oGetD:nAt,1]:= oNo

	GCPaVenc("2",cAval,Iif(cAval=="1",oGetD:aCols[oGetD:nAt,4],""),Iif(cAval=="2",oGetD:aCols[oGetD:nAt,3],""))

EndIf
	
oGetD:Refresh()

Return NIL
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥  GCPA008 ∫Autor  ≥ Totvs              ∫ Data ≥  23/10/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Funcao para marcar os participantes                        ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ GCP - Gest„o de Compras Publicas                           ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function GCPMkCO3()

Local aRevoga	:= {}
Local cAliasCO3 := ""
Local cCodEdt	:= CO1->CO1_CODEDT
Local cNumPro	:= CO1->CO1_NUMPRO
Local cAval		:= CO1->CO1_AVAL
Local cTipo		:= ""
Local cPartic	:= ""
Local cLoja		:= ""
Local lAllRevoga:= .T.
Local lMarca	:= .F.
Local lReman	:= CO1->CO1_REMAN
Local lGCPMkCO3	:= .T.
Local nPosSel	:= 0
Local nSeek		:= 0
Local nVlrUni	:= 0

lAceita := .F.

If	lReman
	lGCPMkCO3 := (oGetD:aCols[oGetD:nAt,1]:CNAME=="LBOK")
Else
	lGCPMkCO3 := GCP08MntV()
EndIf

If	AScan(aVetCO3,{|x| !Empty(x[3]) .And. !Empty(x[4]) .And. !Empty(x[6]) }) > 0 .And. lGCPMkCO3

	If	lReman
		/*
		Os procedimentos para a convocaÁ„o dos remanescentes
		
		Lei 8.666 - Art. 64
		Paragrafo 2o.  … facultado ‡ AdministraÁ„o, quando o convocado n„o assinar o termo de contrato ou n„o aceitar ou retirar o 
		instrumento equivalente no prazo e condiÁıes estabelecidos, convocar os licitantes remanescentes, na ordem de classificaÁ„o, para 
		fazÍ-lo em igual prazo e nas mesmas condiÁıes propostas pelo primeiro classificado, inclusive quanto aos preÁos atualizados de 
		conformidade com o ato convocatÛrio, ou revogar a licitaÁ„o independentemente da cominaÁ„o prevista no art. 81 desta Lei.
		
		- - -

		Lei 10.520 - Art. 4
		XVI - se a oferta n„o for aceit·vel ou se o licitante desatender ‡s exigÍncias habilitatÛrias, 
		o pregoeiro examinar· as ofertas subseq¸entes e a qualificaÁ„o dos licitantes, na ordem de classificaÁ„o, 
		e assim sucessivamente, atÈ a apuraÁ„o de uma que atenda ao edital, sendo o respectivo licitante declarado vencedor.

		- - -

		Entretanto, caso a administraÁ„o decida pela convocaÁ„o do prÛximo
		classificado, conceder-lhe-· o mesmo prazo atribuÌdo ao licitante
		vencedor para firmar o instrumento em idÍntica condiÁ„o da proposta vencedora.
		
		A fase do inc. II do art. 40 da Lei 8.666 terminar· quando um dos remanescentes
		aceitar a contrataÁ„o ou nenhum deles concordar. Nesse ˙ltimo caso, renova-se
		para a AdministraÁ„o a oportunidade de ponderar sobre a oportunidade e
		conveniÍncia de revogar a licitaÁ„o.
		*/
		//-- Obtem o proximo licitante (nao podera ser escolhido pelo usuario)
		For nSeek := 1 To Len(oGtDCO3:aCols)
			//-- Valor do ganhador	
			If	(oGtDCO3:aCols[nSeek,PARMARCA] == PadL("1",TamSX3("CO3_RANK")[1],"0"))
				nVlrUni := oGtDCO3:aCols[nSeek,PARVLUNIT]
			EndIf

			nPosSel := nSeek
			If	(!oGtDCO3:aCols[nSeek,PARCLAANT]=="1" .And. oGtDCO3:aCols[nSeek,PARREVOGA]<>"1")

				If	!(CO1->CO1_MODALI=="LL") .And. nVlrUni < oGtDCO3:aCols[nPosSel,PARVLUNIT]
					//-- Lei 8.666 - Art. 64
					//-- Lei 10.520 - Art. 4
					lAceita := MsgYesNo(STR0050+"R$ "+AllTrim(Transform(nVlrUni,PesqPict("CO3","CO3_VLUNIT")))+STR0051,STR0022+": "+AllTrim(oGtDCO3:aCols[nPosSel,PARNOME]))		//"Aceita o fornecimento pelo valor de "##" assumido pelo ganhador anterior ?"##"ConfirmaÁ„o"
		
					If	lAceita
						lAllRevoga := .F.
						Exit
					Else
						aVetCO3[nSeek,PARREVOGA]:="1"
						oGtDCO3:aCols[nSeek,PARREVOGA]:="1"
						oGtDCO3:Refresh()
						AAdd(aRevoga,oGtDCO3:aCols[nSeek,PARPARTIC]+oGtDCO3:aCols[nSeek,PARLOJA])
					EndIf
		
				Else
					lAllRevoga := .F.
					Exit
				EndIf

			EndIf
		Next

	Else
				
		nPosSel := 1

		If	nRanking==Len(oGtDCO3:aCols)
			nRanking := 0
		EndIf
		//-- Ranking
		oGtDCO3:aCols[oGtDCO3:nAt,PARMARCA]:=StrZero(++nRanking,Len(CO3->CO3_RANK))
	
		ASort(oGtDCO3:aCols,,,{|x,y|x[PARMARCA] < y[PARMARCA]})
	
		aVetCO3 := AClone(oGtDCO3:aCols)
		oGtDCO3:Refresh()

	EndIf

	If	( ( lReman .And. !lAllRevoga ) .Or. nRanking == 1)

		cTipo	:= Iif(oGtDCO3:aCols[nPosSel,PARTIPO]==PadR(STR0024,20) .Or. oGtDCO3:aCols[nPosSel,PARTIPO]==PadR(STR0026,20) ,"2","1")
		cPartic	:= oGtDCO3:aCols[nPosSel,PARPARTIC]
		cLoja	:= oGtDCO3:aCols[nPosSel,PARLOJA]

		cAliasCO3 := GetNextAlias()
		
		If	cAval == "1"										//-- por item
	
			BeginSQL Alias cAliasCO3
							
			SELECT CO3.R_E_C_N_O_ RecCO3
							
			FROM %table:CO3% CO3
							
			WHERE CO3.CO3_FILIAL = %xfilial:CO3% 
				AND CO3.CO3_CODEDT = %exp:cCodEdt%
				AND CO3.CO3_NUMPRO = %exp:cNumPro%
				AND CO3.CO3_CODPRO = %exp:cCodPro% 
				AND CO3.CO3_TIPO   = %exp:cTipo%
				AND CO3.CO3_CODIGO = %exp:cPartic%
				AND CO3.CO3_LOJA   = %exp:cLoja%
				AND CO3.CO3_REVOGA <> '1'
				AND CO3.%NotDel%
			ORDER BY %Order:CO3%
								
			EndSql

		ElseIf cAval == "2"										//-- por lote

			BeginSQL Alias cAliasCO3
						
			SELECT CO3.R_E_C_N_O_ RecCO3
							
			FROM %table:CO3% CO3
							
			WHERE CO3.CO3_FILIAL = %xfilial:CO3%
				AND CO3.CO3_CODEDT = %exp:cCodEdt%
				AND CO3.CO3_NUMPRO = %exp:cNumPro%
				AND CO3.CO3_LOTE = %exp:cLote%
				AND CO3.CO3_TIPO   = %exp:cTipo%
				AND CO3.CO3_CODIGO = %exp:cPartic%
				AND CO3.CO3_LOJA   = %exp:cLoja%
				AND CO3.CO3_REVOGA <> '1'
				AND CO3.%NotDel%
			ORDER BY %Order:CO3%
								
			EndSql

		ElseIf	cAval == "3"									//-- por edital

			BeginSQL Alias cAliasCO3
						
			SELECT CO3.R_E_C_N_O_ RecCO3
							
			FROM %table:CO3% CO3
							
			WHERE CO3.CO3_FILIAL = %xfilial:CO3%
				AND CO3.CO3_CODEDT = %exp:cCodEdt%
				AND CO3.CO3_NUMPRO = %exp:cNumPro%
				AND CO3.CO3_TIPO   = %exp:cTipo%
				AND CO3.CO3_CODIGO = %exp:cPartic%
				AND CO3.CO3_LOJA   = %exp:cLoja%
				AND CO3.CO3_REVOGA <> '1'
				AND CO3.%NotDel%
			ORDER BY %Order:CO3%
								
			EndSql

		EndIf

		While (cAliasCO3)->(!Eof())
			CO3->(DbGoTo((cAliasCO3)->RecCO3))

			If	CO3->CO3_CLAANT == "1"
				If	CO1->CO1_MODALI == "LL"
					If	CO3->CO3_TIPO == "1"
						MSGINFO(STR0035)				//"Todos os produtos foram revogados, cancelando o edital, Confirma operaÁ„o?"
					Else
						MSGINFO(STR0036)				//"Cliente deve ser alterado devido ao processo de Remanescente."
					EndIf
				Else
					If	CO3->CO3_TIPO == "1"
						MSGINFO(STR0037)				//"PrÈ-Fornecedor deve ser alterado devido ao processo de Remanescente."
					Else
						MSGINFO(STR0038)				//"Fornecedor deve ser alterado devido ao processo de Remanescente."
					EndIf
				EndIf			
				lMarca := .F.
				Exit
			Else
				lMarca := .T.
			EndIf

			(cAliasCO3)->(DbSkip())
		EndDo
		(cAliasCO3)->(DbCloseArea())

		If	lMarca

			GCPaVenc("1",cAval,oGtDCO3:aCols[nPosSel,PARTIPO],cPartic,cLoja,nPosSel,0,aRevoga)


		EndIf

	EndIf

EndIf

Return NIL
/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥  GCPA008 ∫Autor  ≥ Totvs              ∫ Data ≥  23/10/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Funcao para montar vetor auxiliar apresentado no getdados  ∫±±
±±∫Descricao ≥ de itens do edital                                         ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ GCP - Gest„o de Compras Publicas                           ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function GCPVetAux(cAcao,cAval,aVetAux,aVetCO2,nQuant,aFracassados,aHdCO2)
Local nSeek		:= 0
Local nSeek1	:= 0
Local nSeek2	:= 0
Local nSeek3	:= 0
Local oNo		:= LoadBitmap( GetResources(), "LBNO") //UNCHECKED 

If	cAcao == "1"													//-- Vetor auxiliar apresentado no getdados de itens do edital

	If	cAval == "1"												//-- Por Item
		/*
		1 - marca
		2 - revogado
		3 - item
		4 - <<<produto>>>
		5 - desc prod
		6 - quant
		7 - quje
		8 - saldo
		9 - obs
		10- d_e_l_e_t_
		*/
 		AAdd(aVetAux, Array(Len(aHdCO2)+1))
		nSeek := Len(aVetAux)
		aVetAux[nSeek,1]:= oNo
		aVetAux[nSeek,2]:= CO2->CO2_FRACAS
		aVetAux[nSeek,3]:= CO2->CO2_ITEM
		aVetAux[nSeek,4]:= CO2->CO2_CODPRO
		aVetAux[nSeek,5]:= Posicione("SB1",1,xFilial("SB1")+CO2->CO2_CODPRO,"B1_DESC")
		aVetAux[nSeek,6]:= CO2->CO2_QUANT
		aVetAux[nSeek,7]:= 0
		aVetAux[nSeek,8]:= CO2->CO2_QUANT
		aVetAux[nSeek,9]:= CO2->CO2_OBS
		aVetAux[nSeek,Len(aHdCO2)+1]:= .F.

	ElseIf cAval == "2"												//-- Por Lote
		/*
		1 - marca
		2 - revogado
		3 - <<<lote>>>
		4 - quant
		5 - quje
		6 - saldo
		7 - obs
		8 - d_e_l_e_t_
		*/

		nSeek := AScan(aVetAux,{|x| x[3]==CO2->CO2_LOTE })
		If	nSeek > 0
			aVetAux[nSeek,4]+= CO2->CO2_QUANT						//-- Qtde original
			aVetAux[nSeek,5]+= 0									//-- Qtde entregue
			aVetAux[nSeek,6]+= CO2->CO2_QUANT						//-- Saldo
		Else
			AAdd(aVetAux, Array(Len(aHdCO2)+1))
			nSeek := Len(aVetAux)
			aVetAux[nSeek,1]:= oNo									//-- Marca
			aVetAux[nSeek,2]:= CO2->CO2_FRACAS						//-- Revogado
			aVetAux[nSeek,3]:= CO2->CO2_LOTE						//-- Lote
			aVetAux[nSeek,4]:= CO2->CO2_QUANT						//-- Qtde original
			aVetAux[nSeek,5]:= 0									//-- Qtde entregue
			aVetAux[nSeek,6]:= CO2->CO2_QUANT						//-- Saldo
			aVetAux[nSeek,7]:= CO2->CO2_OBS
			aVetAux[nSeek,Len(aHdCO2)+1]:= .F.								//-- Deletado
		EndIf
	ElseIf cAval == "3"												//-- Por Edital
		/*
		1 - marca
		2 - revogado
		3 - <<<edital>>>
		4 - quant
		5 - quje
		6 - saldo
		7 - obs
		8 - d_e_l_e_t_
		*/
		nSeek := AScan(aVetAux,{|x| x[3]==CO2->CO2_CODEDT })
		If	nSeek > 0
			aVetAux[nSeek,4]+= CO2->CO2_QUANT						//-- Qtde original
			aVetAux[nSeek,5]+= 0									//-- Qtde entregue
			aVetAux[nSeek,6]+= CO2->CO2_QUANT						//-- Saldo
		Else
			AAdd(aVetAux, Array(Len(aHdCO2)+1))
			nSeek := Len(aVetAux)
			aVetAux[nSeek,1]:= oNo									//-- Marca
			aVetAux[nSeek,2]:= CO2->CO2_FRACAS						//-- Revogado
			aVetAux[nSeek,3]:= CO2->CO2_CODEDT						//-- Edital
			aVetAux[nSeek,4]:= CO2->CO2_QUANT						//-- Qtde original
			aVetAux[nSeek,5]:= 0									//-- Qtde entregue
			aVetAux[nSeek,6]:= CO2->CO2_QUANT						//-- Saldo
			aVetAux[nSeek,7]:= CO2->CO2_OBS
			aVetAux[nSeek,Len(aHdCO2)+1]:= .F.								//-- Deletado
		EndIf
	EndIf

ElseIf cAcao == "2"													//-- Atualiza os vetores avenc e afracassados conforme itens selecionados no getdados de itens do edital

	If	cAval == "1"												//-- por item
		/*
		1 - marca
		2 - revogado
		3 - item
		4 - <<<produto>>>
		5 - desc prod
		6 - quant
		7 - quje
		8 - saldo
		9 - obs
		10- d_e_l_e_t_

		aVetCO2
		1 - marca
		2 -	revogado
		3 - item
		4 - produto
		5 - desc prod
		6 - quant
		7 - quje
		8 - saldo
		9 - <<<lote>>>
		10-	edt
		11- obs
		*/
		For nSeek := 1 To Len(aVetAux)
			
			cCodPro := aVetAux[nSeek,4]
			
			nSeek1 := AScan(aVenc,{|x| x[2]==cCodPro })
			nSeek2 := AScan(aFracassados,{|x| x[1]==aVetAux[nSeek,3] .And. x[2]==cCodPro }) 	
			aVetCO2[nSeek,2]:=aVetAux[nSeek,2]
			aVetCO2[nSeek,11]:=aVetAux[nSeek,9]
			aVenc[nSeek1,7] := aVetAux[nSeek,9]
			If	aVetAux[nSeek,2]=="S"
				aVenc[nSeek1,3] := ""
				aVenc[nSeek1,4] := 0
				aVenc[nSeek1,5] := "S"
				aFracassados[nSeek2,3] := .T.
				aFracassados[nSeek2,4] := STR0032	//"Revogado"
			Else
				aVenc[nSeek1,5] := "N"
				aFracassados[nSeek2,3] := .F.
				aFracassados[nSeek2,4] := STR0033	//"N„o Revogado"
			EndIf			
		
		Next

	ElseIf cAval == "2"												//-- por lote
		/*
		aVetAux
		1 - marca
		2 - revogado
		3 - <<<lote>>>
		4 - quant
		5 - quje
		6 - saldo
		7 - obs
		8 - d_e_l_e_t_

		aVetCO2
		1 - marca
		2 -	revogado
		3 - item
		4 - produto
		5 - desc prod
		6 - quant
		7 - quje
		8 - saldo
		9 - <<<lote>>>
		10-	edt
		11- obs
		*/
		For nSeek := 1 To Len(aVetAux)
			For nSeek1 := 1 To Len(aVetCO2)							//-- produtos do lote
				If	aVetCO2[nSeek1,9]==aVetAux[nSeek,3]		//-- lote

					cCodPro := aVetCO2[nSeek1,4]

					nSeek2 := AScan(aVenc,{|x| x[2]==cCodPro })
					nSeek3 := AScan(aFracassados,{|x| x[1]==aVetCO2[nSeek1,3] .And. x[2]==cCodPro }) 	
					aVetCO2[nSeek1,2]:=aVetAux[nSeek,2]
					aVetCO2[nSeek1,11]:=aVetAux[nSeek,7]
					aVenc[nSeek2,7] := aVetAux[nSeek,7]
				
					If	aVetAux[nSeek,2]=="S"
						aVenc[nSeek2,3] := ""
						aVenc[nSeek2,4] := 0
						aVenc[nSeek2,5] := "S"
						aFracassados[nSeek3,3] := .T.
						aFracassados[nSeek3,4] := STR0032			//"Revogado"
					Else
						aVenc[nSeek2,5] := "N"
						aFracassados[nSeek3,3] := .F.
						aFracassados[nSeek3,4] := STR0033			//"N„o Revogado"
					EndIf			

				EndIf
			Next
		Next

	ElseIf cAval == "3"												//-- por edital
		/*
		aVetAux
		1 - marca
		2 - revogado
		3 - <<<edital>>>
		4 - quant
		5 - quje
		6 - saldo
		7 - obs
		8 - d_e_l_e_t_

		aVetCO2
		1 - marca
		2 -	revogado
		3 - item
		4 - produto
		5 - desc prod
		6 - quant
		7 - quje
		8 - saldo
		9 - lote
		10-	<<<edital>>>
		11- obs
		*/
		For nSeek := 1 To Len(aVetAux)
			For nSeek1 := 1 To Len(aVetCO2)

				cCodPro := aVetCO2[nSeek1,4]

				nSeek2 := AScan(aVenc,{|x| x[2]==cCodPro })
				nSeek3 := AScan(aFracassados,{|x| x[1]==aVetCO2[nSeek1,3] .And. x[2]==cCodPro }) 	
				aVetCO2[nSeek1,2]:=aVetAux[nSeek,2]
				aVetCO2[nSeek1,11]:=aVetAux[nSeek,7]
				aVenc[nSeek2,7] := aVetAux[nSeek,7]

				If	aVetAux[nSeek,2]=="S"
					aVenc[nSeek2,3] := ""
					aVenc[nSeek2,4] := 0
					aVenc[nSeek2,5] := "S"
					aFracassados[nSeek3,3] := .T.
					aFracassados[nSeek3,4] := STR0032			//"Revogado"
				Else
					aVenc[nSeek2,5] := "N"
					aFracassados[nSeek3,3] := .F.
					aFracassados[nSeek3,4] := STR0033			//"N„o Revogado"
				EndIf			

			Next
		Next

	EndIf	

EndIf
Return NIL

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥  GCPA008 ∫Autor  ≥ Totvs              ∫ Data ≥  23/10/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Funcao para validar Ok                                     ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ GCP - Gest„o de Compras Publicas                           ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function GCP08Ok(cAcao,oDlg,aFracassados,aGanhadores,aVetCO2,aHdCO2,cEvento,lGCPMkCO3)
Local cAval		:= CO1->CO1_AVAL
Local cTxtFor	:= Iif(CO1->CO1_MODALI=="LL",STR0026,STR0024) //"Clientes"##"Fornecedores"
Local cSeek		:= ""
Local cLte		:= ""				
Local cMsgAux	:= ""

Local lFalta	:= .F.
Local nSeek		:= 0      

If	lChkEdt
	oDlg:End()
	Return(.T.)	
EndIf

If	cAcao == "1"
	//-- Analisa todo o vetor classificando os revogados e nao revogados
	GCPVetAux("2",cAval,oGetD:aCols,aVetCO2,,aFracassados,aHdCO2)
	If	! CO1->CO1_REMAN
		//-- quando nao for remanescente a rotina obriga informar ganhadores para todos os produtos
		//-- quando for remanescente sera gerado apenas os produtos marcados.
		lFalta	:= .F.
		For nSeek := 1 To Len(aVenc)
			//-- avaliacao por lote
			If	cAval=="2"
				If	!(cLte==aVenc[nSeek,6])
					cLte:=aVenc[nSeek,6]
					If	aVenc[nSeek,4]==0 .And. aVenc[nSeek,5]=="N"
						cMsgAux:=STR0028						//"N„o foram informados ganhadores para todos os produtos"
						lFalta := .T.
						Exit
					EndIf
				EndIf
				If	lGCPMkCO3
					If	aVenc[nSeek,9]<=0 .And. aVenc[nSeek,5]=="N"
						cMsgAux:=STR0060+AllTrim(aVenc[nSeek,2])+" "+STR0047+": "+cLte	//"N„o foi informado o valor unit·rio para o produto "
						lFalta:=.T.
						Exit
					EndIf
				EndIf
			Else
				If	aVenc[nSeek,4]==0 .And. aVenc[nSeek,5]=="N"
					cMsgAux:=STR0028							//"N„o foram informados ganhadores para todos os produtos"
					lFalta := .T.
					Exit
				EndIf
			EndIf
		Next
	EndIf
	If	lFalta .Or. cEvento=="2"
		//-- Selecionou o botao confirmar
		If	cEvento=="1"
			If	MsgYesNo(cMsgAux+". Sair mesmo assim?",STR0029)				//##"ConfirmaÁ„o"
				aVenc := {}
				aFracassados := {}
				oDlg:End()
			EndIf				
		//-- Selecionou o botao cancelar
		ElseIf	cEvento=="2"
			If	MsgYesNo("As informaÁıes digitadas ser„o perdidas. Sair mesmo assim?",STR0029)		//##"ConfirmaÁ„o"
				aVenc := {}
				aFracassados := {}
				oDlg:End()
			EndIf	
		EndIf
	ElseIf AScan(aFracassados,{|x| x[3]==.F. }) <= 0 .And. !Empty(aFracassados)
		If	MsgYesNo(STR0035,STR0029)//"Todos os produtos foram revogados, cancelando o edital, Confirma operaÁ„o?"##"ConfirmaÁ„o"
			aVenc := {}
			aFracassados := {}
			oDlg:End()
		EndIf
	Else
		oDlg:End()
	EndIf
ElseIf cAcao == "2"
	lFalta	:= .T.
	aGanhadores := {}
	For nSeek := 1 To Len(aVenc)
		If	aVenc[nSeek,4]<>0 .Or. AScan(aFracassados,{|x| x[3]==.T. }) > 0
			lFalta := .F.
			Exit
		EndIf
	Next
	If	! lFalta
		If	MsgYesNo(STR0030+ cTxtFor + STR0031,STR0029)//"Existem "##" selecionados. Sair mesmo assim e cancelar as seleÁıes?"
			aVenc := {}
			aFracassados := {}
			
			CO2->(DbSetOrder(2))
			If	CO2->(DbSeek(cSeek:=xFilial("CO2")+CO1->CO1_CODEDT+CO1->CO1_NUMPRO))
				While CO2->( !Eof() .And. CO2->CO2_FILIAL+CO2->CO2_CODEDT+CO2->CO2_NUMPRO == cSeek )
					RecLock("CO2",.F.)
					CO2->CO2_FRACAS := "N"
					MsUnlock()
					CO2->(DbSkip())
				EndDo
				CO3->(DbSetOrder(1))
				If	CO3->(DbSeek(cSeek:=xFilial("CO3")+CO1->CO1_CODEDT+CO1->CO1_NUMPRO))
					While CO3->( !Eof() .And. CO3->CO3_FILIAL+CO3->CO3_CODEDT+CO3->CO3_NUMPRO == cSeek )
						If	CO3->CO3_REVOGA <> '1'
							If	!(CO3->CO3_CLAANT == "1")
								RecLock("CO3",.F.)
								CO3->CO3_CLASS := "X"
								MsUnlock()
							EndIf
						EndIf
						CO3->(DbSkip())
					EndDo
				EndIf
			EndIf
			oDlg:End()
		EndIf
	Else
		aVenc := {}
		aFracassados := {}
		oDlg:End()
	EndIf  
EndIf

Return(.T.)
//-------------------------------------------------------------------
/*{Protheus.doc} GCPA008LOK
Validacoes da linha do grid de produtos do Edital

@author Alex Egydio
@since 04/04/2013
@version P11.80
*/
//-------------------------------------------------------------------
Function GCPA008LOk()
Local lRet:=.F.
nRanking:=0
If	CO1->CO1_REMAN
	If	oGetD:aCols[oGetD:nAt,1]:CNAME=="LBOK"
		GCPMkCO3()
		lRet:=GCPOkCO3()
	Else
		lRet:=.T.
	EndIf
Else
 	lRet:=GCPOkCO3()
EndIf
Return(lRet)
//-------------------------------------------------------------------
/*{Protheus.doc} GCPA008TOK
Validacoes gerais do grid de produtos do Edital

@author Alex Egydio
@since 04/04/2013
@version P11.80
*/
//-------------------------------------------------------------------
Function GCPA008TOk()
Local lRet:=.F.
lRet:=GCPA008LOk()
Return(lRet)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥  GCPA008 ∫Autor  ≥ Totvs              ∫ Data ≥  23/10/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Funcao para validar o rancking dos participantes           ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ GCP - Gest„o de Compras Publicas                           ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function GCPOkCO3()
Local lRet		:= .T.
Local cAval		:= CO1->CO1_AVAL
Local cModali	:= CO1->CO1_MODALI
Local lReman	:= CO1->CO1_REMAN
Local nSeek		:= 0
Local n1Cnt		:= 0
Local nPosVenc	:= 0
Local nVlrVenc	:= 0
Local cGanhaObs := ""
Local cSeek		:= ""
Local cObs		:= ""
Local nTamObs	:= Len(cObs)
Local oDlg      := Nil
Local oFont1                              
Local cAcao		:= 1
Local nMelhorVlr:= Iif(cModali=="LL",0,9999999999)
Local nPosVAnt	:= 0 
Local lGCPMkCO3	:= .T.
Local lJustif	:= .T.	//-- Apresenta tela de justificativa
Local lInfVlRea := .F.
Local nPos		:= 0
Local nPosAVenc	:= 0

If lChkEdt
	Return(lRet)
EndIf

lGCPMkCO3 := GCP08MntV()

Define Font oFont1 Name "Consolas" Size 07,17  

For nSeek := 1 To Len(aVetCO3)
	//-- Participantes que nao aceitaram as mesmas condicoes do vencedor no remanescente, posteriormente serao gravados com CO3_REVOGA = 1
	If	aVetCO3[nSeek,PARREVOGA]=="1"
		Loop
	EndIf

	//-- Ganhador + Produto
	If	cAval=="1"
		nPos := ASCan(aVenc,{|x|Subs(x[3],2,Len(x[3]))+x[2]==aVetCO3[nSeek,PARPARTIC]+aVetCO3[nSeek,PARLOJA]+cCodPro}) 
		If nPos > 0
			nPosAVenc:= nPos
			nPosVenc := nSeek
			//-- Valor do licitante vencedor
			nVlrVenc := aVetCO3[nSeek,PARVLUNIT]
		EndIf
	Else
	//-- Ganhador + Lote
		nPos := ASCan(aVenc,{|x|Subs(x[3],2,Len(x[3]))+x[6]==aVetCO3[nSeek,PARPARTIC]+aVetCO3[nSeek,PARLOJA]+cLote}) 
		If nPos > 0
			nPosAVenc:= nPos
			nPosVenc := nSeek
			//-- Valor do licitante vencedor
			nVlrVenc := aVetCO3[nSeek,PARVLUNIT]
		EndIf
	EndIf
	
	If	!lReman .And. nPosVenc > 0 .And. aVetCO3[nSeek,PARMARCA]==StrZero(1,Len(CO3->CO3_RANK))
		If !(nPosVenc==nSeek)
			Help("",1,"GCPA00801",,STR0041,4,1)   // "Informe apenas um ganhador"
			lRet := .F.
			Exit
		EndIf
	EndIf
	For n1Cnt := 1 To Len(aVetCO3)
		//-- deixou o vetor com sequencia duplicada
		If	!GCP08Revg() .And. aVetCO3[nSeek,PARMARCA]==aVetCO3[n1Cnt,PARMARCA] .And. !(nSeek==n1Cnt)
			Help("",1,"GCPA00802",,STR0042,4,1) //"Informe a ordem de classificaÁ„o para todos os participantes"
			lRet := .F.
			Exit
		EndIf
	Next
	If !lRet
		Exit
	EndIf
	If	lAceita
		//-- Obtem o vencedor anterior
		If	aVetCO3[nSeek,PARCLAANT]=="1"
			nPosVAnt := nSeek
		EndIf
	EndIf
	
	If	!GCP08Revg() .And. aVetCO3[nSeek,PARMARCA]==Replicate("9",Len(CO3->CO3_RANK))
		Help("",1,"GCPA00803",,STR0042,4,1) //"Informe a ordem de classificaÁ„o para todos os participantes"
		lRet := .F.
		Exit
	EndIf
	
	If	cModali == "LL"
		//-- Maior valor entre os licitantes
		nMelhorVlr := Max(nMelhorVlr,aVetCO3[nSeek,PARVLUNIT])
	Else
		//-- Menor valor entre os licitantes
		nMelhorVlr := Min(nMelhorVlr,aVetCO3[nSeek,PARVLUNIT])
	EndIf
Next

If	!GCP08Revg() .And. lRet .And. Empty(nPosVenc)
	Help("",1,"GCPA00804",,"Ganhador n„o Informado!",4,1)
	lRet := .F.
EndIf

If	lGCPMkCO3
	If	lRet 
		//-- Nao ha justificativa para o remanescente, pois, o proximo ganhador eh obrigado a assumir as mesmas condicoes do 
		//-- primeiro colocado ou sera revogado. 
		lJustif := (!lReman)
		//-- Avaliacao por Lote
		If	(cAval=="2" .Or. cAval=="3") 
			//-- Posiciona no vencedor
			CO3->(DbGoTo(aVetCO3[Iif(nPosVAnt > 0,nPosVAnt,nPosVenc),PARRECNO]))
			//-- Solicita que os valores unitarios reais dos itens do Lote sejam informados.
			lInfVlRea:=.F.
			For nSeek := 1 To Len(aVenc)
				If	aVenc[nSeek,9]<=0 .And. aVenc[nSeek,6]==CO3->CO3_LOTE
					lInfVlRea:=.T.
				EndIf
			Next
			If	lInfVlRea
				lRet := GCP08VlRea()
			Else
				lJustif:=.F.
			EndIf
			If	lAceita
				//-- Posiciona no vencedor
				CO3->(DbGoTo(aVetCO3[nPosVenc,PARRECNO]))
			EndIf
		EndIf

		If	lJustif .And. lRet
			//-- Procedimento e Julgamento
			//-- Lei 8.666/1993 - Art.45, paragrafo 1o
			//-- Lei 10.520/2002 - Art.4, Inciso X e XVII
			If	cModali == "LL"
				If	nVlrVenc < nMelhorVlr
					lRet := .F.
				EndIf
			Else
				If nVlrVenc > nMelhorVlr .And. cModali <> "CS"   
					cObs := STR0039 + ALLTRIM(aVetCO3[nPosVenc,5])+STR0040+CRLF //"O " ##" foi o ganhador, pois:"
					If Empty(SUBSTRING(cObs, len(cObs)+1, len(cObs)+15))   
						Define MsDialog oDlg Title STR0043 From 0,0 To 190,400 Of oDlg Pixel //"Justificativa da Escolha do Licitante"
						@ 06,06 To 80,195 LABEL STR0044 OF oDlg PIXEL //" Informe o Motivo da escolha do licitante de maior valor"
						@ 15,09 Get oObs  Var cObs Multiline Text Font oFont1 Size 183 ,60 Valid GCPJus(cObs,nTamObs) Pixel Of oDlg
						ACTIVATE MSDIALOG oDlg CENTER ON INIT EnchoiceBar(oDlg,{|| GCP08Ok("3",,,,,,,,,cObs) , oDlg:End()},{|| oDlg:End()})
						If Empty(CO3->CO3_OBS)
							lRet:= .F.
						EndIf
					EndIf
				//-- Caso tenha refeito o ranckig, utilizando o menor valor como ganhador, dever· zerar o campo observacao
				ElseIf !Empty(CO3->CO3_OBS)
					dbSelectArea("CO3")
					dbSetOrder(2)
					If	CO3->(DbSeek(cSeek:=xFilial("CO3")+CO2->CO2_CODEDT+CO2->CO2_NUMPRO+cLote))
						While CO3->( !Eof() .And. CO3->CO3_FILIAL+CO3->CO3_CODEDT+CO3->CO3_NUMPRO+CO3->CO3_LOTE == cSeek) //CO2->CO2_FILIAL+CO2->CO2_CODEDT+CO2->CO2_NUMPRO+CO2->CO2_LOTE )    
							RecLock("CO3",.F.)
					  		CO3->CO3_OBS := ""
							MsUnlock()
							CO3->(DbSkip())
						EndDo              
					EndIf
				EndIf
			EndIf 
		
			If	!lRet
				Help("",1,"GCPA00805",,STR0052+CRLF+STR0053+CRLF+STR0054,4,1)	//"Lei 8.666/1993 - Art.45"##"Lei 10.520/2002 - Art.4, Inciso X e XVII"##"O licitante vencedor foi selecionado, porem ha licitantes com melhor oferta e por isso dever· justificar a escolha do licitante de maior valor."
			EndIf

		EndIf

	EndIf
	
	If	lRet
		CO3->(DbSetOrder(1))
		For nSeek := 1 To Len(aVetCO3)
			If	aVetCO3[nSeek,PARREVOGA]=="1"
				Loop
			EndIf
			CO3->(DbGoTo(aVetCO3[nSeek,PARRECNO]))
			RecLock("CO3",.F.)
			CO3->CO3_RANK := aVetCO3[nSeek,PARMARCA]
			MsUnLock()
		Next
	ElseIf nPosAVenc > 0
		aVenc[nPosAVenc,3]:=" "
		aVenc[nPosAVenc,4]:=0
		aVenc[nPosAVenc,10]:={}
	EndIf	
EndIf
Return(lRet)

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥  GCPA008 ∫Autor  ≥ Totvs              ∫ Data ≥  23/10/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Funcao para verificar o saldo dos itens                    ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ GCP - Gest„o de Compras Publicas                           ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Function GCPSldItem(cAcao,aSldItem)
Local aAreaAnt:= GetArea()
Local aAreaSC7:= {}
Local cQuery  := ""
Local cCodEdt := ""
Local cNumPr  := ""
Local cCdProd := ""
Local nRet    := 0

Default cAcao := "1"
Default aSldItem := {}

If	cAcao == "1"
	nRet := CO2->CO2_QUANT
	If (CO1->CO1_REMAN .And. (CO1->CO1_MODALI<>"CC" .Or. (CO1->CO1_MODALI=="CC" .And. CO1->CO1_PASSO<>"20")))
		cQuery += "SELECT "
		
		If CO1->CO1_COPC == "P"
			cQuery += "DISTINCT SC7.C7_CODED,SC7.C7_NUMPR,SC7.C7_RESREM,SC7.C7_PRODUTO,SC7.C7_QUANT QUANT,SC7.C7_QUJE QUJE "
		ElseIf CO1->CO1_COPC == "F"
			cQuery += "SUM(SC6.C6_QTDVEN - SC6.C6_QTDENT) AS SLDREM "
		ElseIf CO1->CO1_COPC == "C"
			cQuery += "MAX(CNB.CNB_SLDREC) AS SLDREM "
		EndIf
		
		cQuery += "FROM " +RetSqlName("CO3") +" CO3 "
		
		Do Case
		Case CO1->CO1_COPC == "P"
			cQuery += "JOIN " +RetSQLName("SC7") + " SC7 ON SC7.D_E_L_E_T_ <> '*' AND "
			If SC7->(FieldPos("C7_FISCORI")) == 0
				cQuery += "SC7.C7_FILIAL = '" +xFilial("SC7") +"' AND "
			Else
				cQuery += "CASE SC7.C7_FISCORI WHEN '" +Space(FWSizeFilial()) +"' THEN SC7.C7_FILIAL "
				cQuery += "ELSE SC7.C7_FISCORI END = '" +xFilial("SC7") +"' AND "
			EndIf
			cQuery += "SC7.C7_CODED = '" +CO1->CO1_CODEDT +"' AND SC7.C7_NUMPR = '" +CO1->CO1_NUMPRO +"' AND "
			cQuery += "SC7.C7_RESREM <> 'S' AND SC7.C7_PRODUTO = CO3.CO3_CODPRO"	
		Case CO1->CO1_COPC == "F"
			cQuery += "JOIN " +RetSQLName("SC5") + " SC5 ON SC5.D_E_L_E_T_ <> '*' AND SC5.C5_FILIAL = '" +xFilial("SC5") +"' AND "
			cQuery += "SC5.C5_CODED = '" +CO1->CO1_CODEDT +"' AND SC5.C5_NUMPR = '" +CO1->CO1_NUMPRO +"' AND "
			cQuery += "SC5.C5_RESREM <> 'S' "
			
			cQuery += "JOIN " +RetSQLName("SC6") + " SC6 ON SC6.D_E_L_E_T_ <> '*' AND SC6.C6_FILIAL = '" +xFilial("SC6") +"' AND "
			cQuery += "SC6.C6_NUM = SC5.C5_NUM AND SC6.C6_PRODUTO = CO3.CO3_CODPRO "
		Case CO1->CO1_COPC == "C"
			cQuery += "JOIN " +RetSQLName("CN9") + " CN9 ON CN9.D_E_L_E_T_ <> '*' AND "
			If CN9->(FieldPos("CN9_FILORI")) == 0
				cQuery += "CN9.CN9_FILIAL = '" +xFilial("CN9") +"' AND "
			Else
				cQuery += "CN9.CN9_FILORI = '" +xFilial("CN9") +"' AND "
			EndIf
			cQuery += "CN9.CN9_CODED = '" +CO1->CO1_CODEDT +"' AND CN9.CN9_NUMPR = '" +CO1->CO1_NUMPRO +"' AND "
			cQuery += "CN9.CN9_REVATU = '" +Space(TamSX3("CN9_REVATU")[1]) +"' AND CN9.CN9_RESREM <> 'S' "
			
			cQuery += "JOIN " +RetSQLName("CNB") + " CNB ON CNB.D_E_L_E_T_ <> '*' AND "
			If CNB->(FieldPos("CNB_FILORI")) == 0
				cQuery += "CNB.CNB_FILIAL = '" +xFilial("CNB") +"' AND "
			Else
				cQuery += "CNB.CNB_FILORI = '" +xFilial("CNB") +"' AND "
			EndIf
			cQuery += "CNB.CNB_CONTRA = CN9.CN9_NUMERO AND CNB.CNB_REVISA = CN9.CN9_REVISA AND CNB.CNB_PRODUT = CO3.CO3_CODPRO "
		EndCase
		
		cQuery += "WHERE CO3.D_E_L_E_T_ <> '*' AND CO3.CO3_FILIAL = '" +xFilial("CO3") +"' AND "
		cQuery += "CO3.CO3_CODEDT = '" +CO1->CO1_CODEDT +"' AND CO3.CO3_NUMPRO = '" +CO1->CO1_NUMPRO +"' AND "
		cQuery += "CO3.CO3_REVOGA <> '1' AND "
		If	( CO1->CO1_MODALI $ "IN" )
			cQuery += "CO3.CO3_CLASS = 'X' AND CO3.CO3_CLAANT = ' ' AND CO3.CO3_CODPRO = '" +CO2->CO2_CODPRO +"'"
		Else
			//-- Aqui tenho duas etapas, a primeira eh a Escolha do ganhador quando estou no passo 07...
			If	AllTrim(CO1->CO1_PASSO)=="07" .Or. (CO1->CO1_MODALI=="CV" .And. CO1->CO1_PASSO=="20") .Or.;
			 	(CO1->CO1_MODALI=="DL" .And. CO1->CO1_TIPO=="DV" .And. CO1->CO1_PASSO=="20") .Or.;
			 	(CO1->CO1_MODALI=="DL" .And. CO1->CO1_TIPO=="DE" .And. CO1->CO1_PASSO=="36") .Or.;
			 	(CO1->CO1_MODALI=="DL" .And. CO1->CO1_TIPO=="AA" .And. CO1->CO1_PASSO=="36") .Or.;
			 	(CO1->CO1_MODALI=="DL" .And. CO1->CO1_TIPO=="DR" .And. CO1->CO1_PASSO=="32")
				cQuery += "CO3.CO3_CLASS = 'X' AND CO3.CO3_CLAANT = ' ' AND CO3.CO3_CODPRO = '" +CO2->CO2_CODPRO +"'"
			Else
				//-- ... a segunda eh para a rotina buscar o ganhador ja informado, quando estou no passo 11.
				//-- Quando remanescente e a modalidade for Pregao, buscar o fornecedor que ja foi informado no passo 07.
				cQuery += "CO3.CO3_CLASS = '1' AND CO3.CO3_CLAANT = '1' AND CO3.CO3_CODPRO = '" +CO2->CO2_CODPRO +"'"
			EndIf
		EndIf
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SLDREM")
		
		If	CO1->CO1_COPC == "P"
			nRet := SLDREM->QUANT - SLDREM->QUJE
		ElseIf CO1->CO1_COPC == "F"
			nRet := SLDREM->SLDREM
		ElseIf CO1->CO1_COPC == "C"
			nRet := SLDREM->SLDREM
		EndIf
		
		SLDREM->(dbCloseArea())
	EndIf

//-- Executado pela funcao A103TemBlq
//-- Obtem a quantidade ja entregue de todos os pedidos de compras do Edital.
ElseIf cAcao == "2"
	aAreaSC7 := SC7->(GetArea())
	If	SC7->(FieldPos("C7_CODED"))>0 .And. !Empty(SC7->C7_CODED)
		cCodEdt	:= SC7->C7_CODED
		cNumPr	:= SC7->C7_NUMPR
		cCdProd := SC7->C7_PRODUTO  

		CO1->(DbSetOrder(1))
		If	CO1->(DbSeek(xFilial("CO1")+cCodEdt+cNumPr)) .And. CO1->CO1_REMAN
			
			BeginSQL Alias "SLDREM"
			
			SELECT SUM(SC7.C7_QUJE) nQuJE, SUM(SC7.C7_QTDACLA) nQaCl
			
			FROM %table:SC7% SC7
			
			WHERE SC7.C7_FILIAL = %xfilial:SC7%
				AND SC7.C7_CODED = %exp:cCodEdt%
				AND SC7.C7_NUMPR = %exp:cNumPr%
				AND SC7.C7_PRODUTO = %exp:cCdProd%
				AND SC7.%NotDel%
			
			EndSql
			aSldItem := {0,0,0}
			aSldItem[1] := SLDREM->nQuJE
			aSldItem[2] := SLDREM->nQaCl
			
			SLDREM->(DbCloseArea())
			
			aSldItem[3] := SomaCO2("2",cCodEdt,cNumPr,cCdProd)
			
		EndIf
	EndIf
	RestArea(aAreaSC7)

ElseIf	cAcao == "3"

	aAreaSC7 := SC7->(GetArea())
	cCodEdt	:= aSldItem[1]
	cNumPr	:= aSldItem[2]
	cCdProd := aSldItem[3]
	aSldItem := {0,0,0}

	If	SC7->(FieldPos("C7_CODED"))>0 .And. !Empty(SC7->C7_CODED)
		BeginSQL Alias "SLDREM"

		SELECT SC7.C7_QUJE nQuJE
		
		FROM %table:SC7% SC7
		
		WHERE SC7.C7_FILIAL = %xfilial:SC7%
			AND SC7.C7_CODED = %exp:cCodEdt%
			AND SC7.C7_NUMPR = %exp:cNumPr%
			AND SC7.C7_PRODUTO = %exp:cCdProd%
			AND SC7.%NotDel%

		EndSql
		If	SLDREM->(!Eof())
			aSldItem := {SLDREM->nQuJE,0,0}
		EndIf
		SLDREM->(DbCloseArea())
	EndIf
	RestArea(aAreaSC7)

EndIf
RestArea(aAreaAnt)	
Return nRet

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥  GCPA008 ∫Autor  ≥ Totvs              ∫ Data ≥  23/10/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Funcao para gravaÁ„o                                       ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ GCP - Gest„o de Compras Publicas                           ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Function GCP08Grava(aGanhadores)

Local nX		:= 0
Local cItem     := ""
Local cCodPro   := ""
Local cTipo     := ""
Local cFornec   := ""
Local cLoja     := ""
Local cGanha    := ""
Local aGanha    := {}
Local aAliasAnt := GetArea()
Local lGCP8GRVA := Existblock ('GCP8GRVA')
Local lReman	:= .F.
Local nSeek		:= 0 

If Len(aGanhadores) == 0
	Return(.F.)
Endif
	
aGanha := aGanhadores[2]
         
For nX:=1 To Len(aGanha)
               
	cItem     := aGanha[nX,1]
	cCodPro   := aGanha[nX,2]
	cGanha    := aGanha[nX,3]
	cFracassa := aGanha[nX,5]
	cFracassa := IIF(Empty(cFracassa),"N",cFracassa)

	cTipo   := Substr(cGanha,1,1)
	cFornec := Substr(cGanha,2,TamSX3("CO3_CODIGO")[1])
	cLoja   := Substr(cGanha,2+TamSX3("CO3_CODIGO")[1],TamSX3("CO3_LOJA")[1])
	lReman	:= (CO1->CO1_REMAN .And. !Empty(cFornec) .And. !Empty(cLoja))

                                      
 	dbSelectArea("CO2")
	dbSetOrder(2)
	If dbSeek(xFilial("CO2")+CO1->CO1_CODEDT+CO1->CO1_NUMPRO+cItem)
		RecLock("CO2", .F.)
		CO2->CO2_FRACAS := cFracassa
		CO2->CO2_REMAN	:= lReman
		CO2->CO2_OBS	:= aGanha[nX,7]
		MsUnlock()
	EndIf
	
	dbSelectArea("CO3")
	dbSetOrder(1)
	
    //-- apaga os marcados anteriormente
	dbSeek(xFilial("CO3")+CO1->CO1_CODEDT+CO1->CO1_NUMPRO+cCodPro)
	While !Eof() .And. CO3->(CO3_FILIAL+CO3_CODEDT+CO3_NUMPRO+CO3_CODPRO) == xFilial("CO3")+CO1->CO1_CODEDT+CO1->CO1_NUMPRO+cCodPro
		If CO3->CO3_CODIGO+CO3->CO3_LOJA==cFornec+cLoja .And. CO3->CO3_CLASS == "1"
			RecLock("CO3",.F.)
			CO3->CO3_CLASS := "X"
			MsUnlock()
		Endif
		dbSkip()
	Enddo
				
	If cFracassa == "N" .And. !Empty(cFornec) .And. !Empty(cLoja)
	    //-- marca novamente de acordo com o que foi marcado na tela
		CO3->(DbSetOrder(1))
		If	CO3->(DbSeek(xFilial("CO3")+CO1->CO1_CODEDT+CO1->CO1_NUMPRO+cCodPro+cTipo+cFornec+cLoja))
		
			If lGCP8GRVA          
				Execblock( "GCP8GRVA", .F., .F., {xFilial("CO3"),CO1->CO1_CODEDT,CO1->CO1_NUMPRO,cCodPro,cTipo,cFornec,cLoja}  )
			EndIf
		
			If	CO3->( ! Eof() )
				RecLock("CO3",.F.)
				CO3->CO3_CLASS := "1"
				CO3->CO3_CLAANT := "1"
				If	aGanha[nX,9]>0
					CO3->CO3_VLUNIT := aGanha[nX,9]
				EndIf
				MsUnlock()
			EndIf

			For nSeek := 1 To Len(aGanha[nX,10])
				If	CO3->(DbSeek(xFilial("CO3")+CO1->CO1_CODEDT+CO1->CO1_NUMPRO+cCodPro+cTipo+aGanha[nX,10,nSeek]))
					RecLock("CO3",.F.)
					CO3->CO3_CLASS := " "
					CO3->CO3_CLAANT:= "1"
					CO3->CO3_REVOGA:= "1"
					MsUnlock()
				EndIf
			Next


		EndIf
	EndIf
	
Next nX                     

RestArea(aAliasAnt)

Return(.T.)


/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥  GCPA008 ∫Autor  ≥ Totvs              ∫ Data ≥  23/10/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Funcao para validar todos os vencedores informados         ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ GCP - Gest„o de Compras Publicas                           ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Function GCPChkCO3(cAcao,cCodEdt,cNumPro,cPrdEdt,cModali,aRet)
Local cTxtFor	:= STR0024 //"Fornecedor"
Local cTxtPFor	:= STR0025 //"Pre-Fornecedor"
Local lRet		:= .T.
DEFAULT cPrdEdt:= ""
DEFAULT cModali	:= ""
DEFAULT aRet	:= {}

//-- Posiciona CO3
If	cAcao=="1"
	CO3->(DbSetOrder(1))
	lRet := CO3->(DbSeek(xFilial("CO3")+cCodEdt+cNumPro+cPrdEdt))
//-- Retorna informacoes cadastrais do licitante
ElseIf cAcao=="2"
	If	CO3->CO3_TIPO=="1"
		cNome := Posicione("CO6",1,xFilial("CO6")+CO3->CO3_CODIGO+CO3->CO3_LOJA,"CO6_NOME")
		cTipo := cTxtPFor
	Else
		If	cModali == "LL"
			cNome := Posicione("SA1",1,xFilial("SA1")+CO3->CO3_CODIGO+CO3->CO3_LOJA,"A1_NOME")				
		Else
			SA2->(DbSetOrder(1))
			SA2->(MsSeek(xFilial("SA2")+CO3->CO3_CODIGO+CO3->CO3_LOJA))
			AAdd(aRet,SA2->A2_NOME)
			AAdd(aRet,SA2->A2_CGC)
			AAdd(aRet,SA2->A2_END)
			AAdd(aRet,SA2->A2_NR_END)
			AAdd(aRet,SA2->A2_BAIRRO)
			AAdd(aRet,SA2->A2_MUN)
			AAdd(aRet,SA2->A2_EST)
			AAdd(aRet,SA2->A2_CEP)
			AAdd(aRet,SA2->A2_DDD)
			AAdd(aRet,SA2->A2_TEL)
			AAdd(aRet,SA2->A2_EMAIL)
		EndIf
		cTipo := cTxtFor
	EndIf
//-- Verifica se o licitante ganhador foi informado
ElseIf cAcao=="3"
	lRet := .F.
	CO3->(DbSetOrder(1))
	CO3->(DbSeek(xFilial("CO3")+cCodEdt+cNumPro))
	While CO3->(!Eof() .And. CO3->CO3_FILIAL+CO3->CO3_CODEDT+CO3->CO3_NUMPRO==xFilial("CO3")+cCodEdt+cNumPro)
		If	CO3->CO3_CLASS == "1"
			lRet := .T.
			Exit
		EndIf
		CO3->(DbSkip())
	EndDo
EndIf

Return(lRet)



/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥  GCPA008 ∫Autor  ≥ Totvs              ∫ Data ≥  23/10/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Funcao para gravaÁ„o do historico                          ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ GCP - Gest„o de Compras Publicas                           ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Function GCPChkCO7(cAcao,cCodEdt,cNumPro,cMovRef,cMovAtu,aGrvCO1,aGrvCO7)
Local lRet	:= .F.
Local cSeqRef	:= ""
Local cSeqAtu	:= ""
Local dDtPubl	:= CO1->CO1_DTPUBL
DEFAULT cMovRef := PadR("PB",Len(CO7->CO7_MOVATU))
DEFAULT cMovAtu := CO1->CO1_ETAPA
DEFAULT aGrvCO1 := {}
DEFAULT aGrvCO7	:= {}


If	cAcao == "1"
	//-- Observa as etapas anteriores a etapa atual, para saber se a etapa de publicacao ja foi executada.
	lRet := .F.
	CO7->(DbSetOrder(1))
	If	CO7->(DbSeek(xFilial("CO7")+cCodEdt+cNumPro))
		While CO7->(!Eof() .And. CO7->CO7_FILIAL + CO7->CO7_CODEDT + CO7->CO7_NUMPRO == xFilial("CO7")+cCodEdt+cNumPro)
			If	CO7->CO7_MOVATU==cMovRef .And. Empty(aGrvCO1)
				cSeqRef := CO7->CO7_SEQ
				If	Empty(dDtPubl) .And. CO1->CO1_MODALI == "DL" .And. CO7->CO7_MOVATU=="PB"
					dDtPubl:=CO7->CO7_DTMOV
				EndIf

				aGrvCO1 := {{"CO1_ETAPA",cMovRef},;
							{"CO1_PASSO",CO7->CO7_PASATU},;
							{"CO1_DTPUBL",CToD("")}}
			
				aGrvCO7 := {{"CO7_CODEDT", CO7->CO7_CODEDT},;
							{"CO7_NUMPRO", CO7->CO7_NUMPRO},;
							{"CO7_VERSAO", CO7->CO7_VERSAO},;
							{"CO7_DTMOV" , dDataBase},;
							{"CO7_HRMOV" , Time()},;
							{"CO7_CODUSU", Upper(Alltrim(Substr(cUsuario,7,15)))},;
							{"CO7_MOVATU", CO7->CO7_MOVATU},;
							{"CO7_DESATU", Tabela("LE",CO7->CO7_MOVATU,.F.)},;
							{"CO7_ACAO"  , "" },;
							{"CO7_PASATU", CO7->CO7_PASATU}}
			EndIf
			If	CO7->CO7_MOVATU==cMovAtu
				cSeqAtu := CO7->CO7_SEQ
			EndIf
			CO7->(DbSkip())
		EndDo 
		//-- A etapa de publicacao eh considerada como executada quando a data de publicacao estiver preenchida.
		If	!Empty(cSeqRef) .And. !Empty(cSeqAtu) .And. Iif(AllTrim(cMovRef)=="PB",Iif(!Empty(dDtPubl),.T.,.F.),.T.)
			lRet := (cSeqAtu >= cSeqRef)
		EndIf
	EndIf
EndIf

Return(lRet)


/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥  GCPA008 ∫Autor  ≥ Totvs              ∫ Data ≥  23/10/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Funcao para tipo de analise da licitaÁ„o                   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ GCP - Gest„o de Compras Publicas                           ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Function GCPaVenc(cAcao,cAval,cParTipo,cPartic,cLoja,nPosSel,nVlrUni,aRevoga)
Local bCondic := {|| .T. }
Local nSeek   := 0
DEFAULT aRevoga := {}
If	cAval == "1"											//-- Por item
	bCondic := {|| aVenc[nSeek,2]==cCodPro }
ElseIf cAval == "2"											//-- Por lote
	bCondic := {|| aVenc[nSeek,6]==cLote }
ElseIf cAval == "3"											//-- Por Edital
	bCondic := {|| .T. }
EndIf	

If	cAcao=="1"
	For nSeek := 1 To Len(aVenc)
		If	Eval(bCondic) 
			aVenc[nSeek,3] := If("Pre-"$cParTipo,"1","2")+cPartic+cLoja
			aVenc[nSeek,4] := nPosSel
			aVenc[nSeek,9] := nVlrUni
			aVenc[nSeek,10]:= aClone(aRevoga)
		EndIf		
	Next
ElseIf cAcao=="2"
	For nSeek := 1 To Len(aVenc)
		If	Eval(bCondic) 
			aVenc[nSeek,3] := ""
			aVenc[nSeek,4] := 0
			aVenc[nSeek,9] := 0
			aVenc[nSeek,10]:= {}

		EndIf		
	Next
EndIf
Return
                                                 
/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥  GCPJus  ∫Autor  ≥    Eduardo Dias    ∫ Data ≥  23/10/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Funcao para informar a justificativa da escolha do ganhador∫±±
±±∫          ≥ de maior valor.                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ GCP008                                                     ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Function GCPJus(cObs,nTamObs)
Local aAreaCO3 := CO3->(GetArea())
Local LRet	:= .T.                              
Local cSeek	:= ""   
Local cLte := CO3->CO3_LOTE
                
If Vazio(SUBSTRING(cObs, nTamObs+1, nTamObs+1))
//	MsgAlert(STR0045)  //"O Motivo È obrigatÛrio."
	Help("",1,"GCPA00806",,STR0055+CRLF+STR0056+CRLF+STR0057,4,1)	//"Lei 8.666/1993 - Art.45"##"Lei 10.520/2002 - Art.4, Inciso X e XVII"##"… obrigatÛrio justificar a escolha do licitante de maior valor."
	lRet := .F.
ElseIf len(SUBSTRING(cObs, nTamObs+1, len(cObs)+15)) < 5
	MsgAlert(STR0046) //"O Motivo informado È muito curto."
	lRet := .F.			
Else                  
	Do Case
	Case CO1->CO1_AVAL == "1" 
		RecLock("CO3",.F.)
  		CO3->CO3_OBS := cObs
		MsUnlock()
	Case CO1->CO1_AVAL == "2" 
		dbSelectArea("CO3")
		dbSetOrder(2)
		If	CO3->(DbSeek(cSeek:=xFilial("CO3")+CO2->CO2_CODEDT+CO2->CO2_NUMPRO+cLte))
			While CO3->( !Eof() .And. CO3->CO3_FILIAL+CO3->CO3_CODEDT+CO3->CO3_NUMPRO+CO3->CO3_LOTE == cSeek)
				RecLock("CO3",.F.)
		  		CO3->CO3_OBS := cObs
				MsUnlock()
				CO3->(DbSkip())
			EndDo              
		EndIf
	Case CO1->CO1_AVAL == "3"
		dbSelectArea("CO3")
		dbSetOrder(2)
		If	CO3->(DbSeek(cSeek:=xFilial("CO3")+CO2->CO2_CODEDT+CO2->CO2_NUMPRO))
			While CO3->( !Eof() .And. CO3->CO3_FILIAL+CO3->CO3_CODEDT+CO3->CO3_NUMPRO == cSeek) 
				RecLock("CO3",.F.)
		  		CO3->CO3_OBS := cObs
				MsUnlock()
				CO3->(DbSkip())
			EndDo
		EndIf	
	EndCase
EndIf
RestArea(aAreaCO3)
Return(lRet)
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥GCP08VlRea≥ Autor ≥ Alex Egydio           ≥ Data ≥20.02.2013≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Solicita o Valor Unitario Real para os Produtos do lote    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ ExpA1 - Informacoes do licitante vencedor                  ≥±±
±±≥          ≥                                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function GCP08VlRea()
Local aHdVR   := {}
Local aVetVR  := {}
Local aAlter  := {}
Local cAval   := CO1->CO1_AVAL
Local cCodEdt := CO3->CO3_CODEDT
Local cNumPro := CO3->CO3_NUMPRO
Local cLte    := CO3->CO3_LOTE
Local cForCli := CO3->CO3_CODIGO
Local cLoja   := CO3->CO3_LOJA
Local cCdProd := ""
Local cAliasVR:= ""
Local lReman  := CO1->CO1_REMAN
Local nSeek   := 0
Local nSeek1  := 0
Local nVlrTot := 0
Local oDlgVR
Local oGetVR
Local lRet    := .T.

SaveInter()

aHdVR := GCPMontaHd("3")
AAdd(aAlter,"CO3_VLUNIT")

cAliasVR := GetNextAlias()

BeginSQL Alias cAliasVR
						
SELECT CO3.R_E_C_N_O_ RecCO3
							
FROM %table:CO3% CO3
							
WHERE CO3.CO3_FILIAL = %xfilial:CO3%
	AND CO3.CO3_CODEDT = %exp:cCodEdt%
	AND CO3.CO3_NUMPRO = %exp:cNumPro%
	AND CO3.CO3_LOTE   = %exp:cLte%
	AND CO3.CO3_CODIGO = %exp:cForCli%
	AND CO3.CO3_LOJA   = %exp:cLoja%
	AND CO3.CO3_REVOGA <> '1'
	AND CO3.%NotDel%
ORDER BY %Order:CO3%
								
EndSql


While (cAliasVR)->(!Eof())
	CO3->(DbGoTo((cAliasVR)->RecCO3))

	cCdProd := CO3->CO3_CODPRO

	CO2->(DbSetOrder(1))
	CO2->(DbSeek(xFilial("CO2")+cCodEdt+cNumPro+cCdProd))

	SB1->(DbSetOrder(1))
	SB1->(DbSeek(xFilial("SB1")+cCdProd))

	nSeek1 := AScan(aVenc,{|x| x[2] + x[6] == cCdProd + cLte })

	AAdd(aVetVR, Array(Len(aHdVR)+1))
	nSeek := Len(aVetVR)

	aVetVR[nSeek,1] := StrZero(nSeek,Len(CO2->CO2_ITEM)) //-- Item 
	aVetVR[nSeek,2] := cCdProd				//-- Produto 
	aVetVR[nSeek,3] := SB1->B1_DESC			//-- Descr.Produto 
	aVetVR[nSeek,4] := aVenc[nSeek1,11]     //-- Quantidade 
	aVetVR[nSeek,5] := SB1->B1_UM			//-- Unidade de Medida 
	//-- Quando for remanescente e o proximo ganhador aceitar o fornecimento pelo valor assumido pelo Primeiro colocado, esse valor se torna o estimado.
	//-- Nos casos que nao sao remanescente o valor estimado sera o informado no CO2_VLESTI.
	aVetVR[nSeek,6] := Iif(lReman,CO3->CO3_VLUNIT,CO2->CO2_VLESTI)		//-- Valor Unitario Estimado para o Produto

	If	nSeek1>0 .And. aVenc[nSeek1,9]>0
		aVetVR[nSeek,7] := aVenc[nSeek1,9]					//-- Valor Unitario Real Informado pelo Licitante Ganhador do Edital 
		aVetVR[nSeek,8] := aVetVR[nSeek,4]*aVenc[nSeek1,9]	//-- Valor Total do Produto 
	Else
		aVetVR[nSeek,7] := 0					//-- Valor Unitario Real Informado pelo Licitante Ganhador do Edital 
		aVetVR[nSeek,8] := 0					//-- Valor Total do Produto 
	EndIf

	aVetVR[nSeek,9] := cLte				//-- Lote
	aVetVR[nSeek,10]:= (cAliasVR)->RecCO3	//-- Registro do CO3
	aVetVR[nSeek,11]:= CO2->CO2_ITEM		//-- Item do Edital
	aVetVR[nSeek,12]:= CO3->CO3_LANCE		//-- Lance	   

	aVetVR[nSeek,Len(aHdVR)+1]:= .F.

	(cAliasVR)->(DbSkip())
EndDo
(cAliasVR)->(DbCloseArea())

DEFINE MSDIALOG oDlgVR TITLE STR0059 +" "+ Iif(cAval=="2",STR0047+": "+cLte,"")+" "+Iif(lReman,"",cForCli+" "+cLoja) FROM 0,0 TO 400,532 OF oDlgVR PIXEL	//"Informe o Valor Unitario Real para os Produtos"
		
		
oGetVR := MSNewGetDados():New(15,20,140,255,GD_UPDATE,"AllwaysTrue","AllwaysTrue",,aAlter,000,999,"AllwaysTrue","AllwaysTrue",,oDlgVR,aHdVR,aVetVR)
		
ACTIVATE MSDIALOG oDlgVR CENTER ON INIT EnchoiceBar(oDlgVR,{|| Iif(GCP08VldVR("2",oGetVR,lReman),oDlgVR:End(),"") },{|| oDlgVR:End() })

RestInter()

Return(lRet)
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥GCP08VldVR≥ Autor ≥ Alex Egydio           ≥ Data ≥20.02.2013≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Validacao do valor unitario real, digitado na getdados     ≥±±
±±≥          ≥ oGetVR no campo fixo CO3_VLUNIT                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥                                                            ≥±±
±±≥          ≥                                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function GCP08VldVR(cAcao,oGetVR,lReman)
Local lRet	:= .F.
Local nSeek	:= 0
Local nSeek1:= 0
Local nVlrTot:= 0
DEFAULT cAcao := "1"

If	cAcao=="1"
	//-- Funcao de validacao do valor unitario real do produto do lote do ganhador do edital, essa funcao eh executada no valid do campo CO3_VLUNIT na
	//-- getdados da funcao GCP08VlRea
	lRet := Positivo()
	If	lRet
		If	CO1->CO1_MODALI=="LL"
			lRet := M->CO3_VLUNIT >= aCols[n,6]
		Else
			lRet := M->CO3_VLUNIT <= aCols[n,6]
		EndIf
		If	!lRet
			Help("",1,"GCPA00810",,STR0062+Iif(CO1->CO1_MODALI=="LL",STR0063,STR0064)+STR0065+"R$ "+Transform(aCols[n,6],PesqPict("CO2","CO2_VLESTI")),2,1)	//"Informe um valor "##"Maior"##"Menor"##" ou igual a "
		EndIf
	EndIf
	If	lRet
		aCols[n,8]:=M->CO3_VLUNIT*aCols[n,4]
	EndIf
ElseIf cAcao=="2"
	lRet := .T.
	For nSeek := 1 To Len(oGetVR:aCols)
		nSeek1:=AScan(aVenc,{|x|x[1]+x[2]+x[6] == oGetVR:aCols[nSeek,11]+oGetVR:aCols[nSeek,2]+oGetVR:aCols[nSeek,9]})
		nVlrTot += oGetVR:aCols[nSeek,8]
	
		If	nSeek1 > 0
			If	!lAceita .And. nVlrTot > oGetVR:aCols[nSeek,12]
			    Help("",1,"GCPA00811",,"Total informado esta maior que o Lance de "+Transform(oGetVR:aCols[nSeek,12],PesqPict("CO2","CO2_VLESTI")),2,1)
				lRet := .F.
			    Exit
			Else
				aVenc[nSeek1,9]:=oGetVR:aCols[nSeek,7]
			EndIf
		
			If	oGetVR:aCols[nSeek,7] <= 0
				Help("",1,"GCPA00808",,STR0060+AllTrim(oGetVR:aCols[nSeek,2]),2,1)	//"N„o foi informado o valor unit·rio para o produto "
				lRet := .F.
				Exit
			EndIf
		EndIf
	Next
	
EndIf
Return(lRet)
//-------------------------------------------------------------------
/*{Protheus.doc} GCP08Vnc
Posiciona no ganhador do edital

@author Alex Egydio
@since 29/05/2013
@version P11.80
*/
//-------------------------------------------------------------------
Function GCP08Vnc()

CO3->(DbGoTo(aVetCO3[1,PARRECNO]))

Return
//-------------------------------------------------------------------
/*{Protheus.doc} GCP08MntV
Visualiza ou Processa a tela de escolha do ganhador

@author Alex Egydio
@since 29/05/2013
@version P11.80
*/
//-------------------------------------------------------------------
Static Function GCP08MntV()
Local lRet := .T.
If	CO1->CO1_MODALI $ "CC,CV"
	lRet := !(CO1->CO1_PASSO=="22")
Else
	lRet := !(CO1->CO1_PASSO=="11")
EndIf

If	lRet .And. Type("oGetD")=="O"
	//-- Verifica se o item do edital foi revogado
	lRet := !GCP08Revg()
EndIf

Return(lRet)


//-------------------------------------------------------------------
/*{Protheus.doc} GCP08Revg
Verifica se o item do edital foi revogado(CO2_FRACAS)

@author Alex Egydio
@since 11/06/2013
@version P11.80
*/
//-------------------------------------------------------------------
Function GCP08Revg()
//-- Item revogado
Return( oGetD:aCols[oGetD:nAt,2]=="S" )

