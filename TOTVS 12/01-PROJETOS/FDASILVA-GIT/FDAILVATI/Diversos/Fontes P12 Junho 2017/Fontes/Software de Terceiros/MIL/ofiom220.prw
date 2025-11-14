// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 42     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼
#include "Protheus.ch"
#include "Ofiom220.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ OFIOM220 ³ Autor ³ Andre                 ³ Data ³ 23/10/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cancelamento da Venda de Pecas                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIOM220
Local cFiltro   := ""

Private aRotina := MenuDef()
Private cCadastro := STR0025  //Cancelamento de Nota Fiscal de Venda

DbSelectArea("SF2")
DbSetOrder(1)


cFiltro := " F2_PREFORI = '"+GetNewPar("MV_PREFBAL","BAL")+"'" // Filtra a nota fiscal de pecas

mBrowse( 6, 1,22,75,"SF2",,,,,,,,,,,,,,cFiltro)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ExcNota  ³ Autor ³ Mil                   ³ Data ³ 23/10/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Excluir/Cancelamento Venda                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ExcNota()

Local bCampo   := { |nCPO| Field(nCPO) }
Local aPages:= {}, aVar:={}
Local nPar
Local i := 0
Local _ni := 0
Local cont
Private cPrefix := iif(VS1->VS1_SERNFI <> GetNewPar("MV_SERCUP","CUP"),&(GetNewPar("MV_1DUPREF","cSerie")),GetNewPar("MV_SERCUP","CUP"))

//If Substr(GetMv("MV_LOJAVEI",,"NNN"),1,1) == "S"	//Integrado com o Sigaloja ?
If VS1->VS1_CFNF == "2"	//Integrado com o Sigaloja ?
	MsgInfo(STR0026,STR0020)// Esta rotina so e utilizada qdo nao ha Integracao com o LOJA... ##Atencao
	Return .f.
Endif

Private aNewBot := {{"RELATORIO","Mc090Cons(1,aPedidos)",STR0006}} //Consulta Pedido

For i:=1 to Len(aNewBot)
	Private cFunc&(alltrim(Str(i))) := aNewBot[i,2]
Next
Private aPedidos := {}
Private cFcBot
Private cCodVen
Private cNumPed := ""
Private cNota   := ""
Private cSerie  := ""
Private oLbEntIte
Private aTELA[0][0], aGETS[0], aHeader[0]
Private cTipoNF := "B"
Private nTotDes     := 0
Private nTotOrc     := 0
Private nTotPec     := 0
Private nTotSrv     := 0
Private nC          := 1
Private nNF         := 1
Private lPri        := .t.
Private aCabPV      := {}
Private aItePV      := {}
Private lAbortPrint := .f.
Private lMsHelpAuto := .t.
Private lMsErroAuto := .f. //Se retornar .t. deu erro
Private cPrefNF     := &(GetNewPar("MV_1DUPREF","cSerie"))
cPrefNF := cPrefNF+space(TamSx3("E1_PREFIXO")[1]-Len(cPrefNF))

aRotina := { { " " ," " , 0, 1},;      		//Pesquisar
{ " " ," " , 0, 2},;      	//Visualizar
{ " " ," " , 0, 3},;      	//Incluir
{ " " ," " , 0, 4},;   	//Alterar
{ " " ," " , 0, 5} }   	//Excluir

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Opcoes de acesso para a Modelo 3                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cTitulo        := STR0007 //Consulta Nota Fiscal
cAliasEnchoice := "SF2"
cLinOk         := "AllwaysTrue()"
cTudoOk        := "AllwaysTrue()"
cFieldOk       := "FG_MEMVAR()"
nOpc :=2
nOpcE:=2
nOpcG:=2
nOpca:=0
lRefresh := .t.
Inclui   := .f.
lVirtual := .f.
nLinhas  := 99

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posciona no Arquivo de Orcamento                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("VS1")
DbSetOrder(3)
DbSeek(xFilial("VS1")+SF2->F2_DOC+SF2->F2_SERIE)  

if VS1->VS1_TIPORC == "3"
   MsgStop(STR0032) // Esta Nota Fiscal é de Transferência, portanto deve ser cancelada através da rotina de Transferências de Peças (OFIOM430).
   Return(.f.)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posciona no Tipos de Condicao de Pagamento                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SE4")
DbSeek(xFilial("SE4")+SF2->F2_COND)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posciona no cliente                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SA1")
DbSeek(xFilial("SA1")+SF2->F2_CLIENTE+SF2->F2_LOJA)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria variaveis M->????? da Enchoice                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegToMemory("SF2",.T.)
aCpoEnchoice  :={}
DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("SF2")
While !Eof().and.(x3_arquivo=="SF2")
	If X3USO(x3_usado).and.x3_nivel > 0
		AADD(aCpoEnchoice,x3_campo)
	EndIf
	wVar := "M->"+x3_campo
	&wVar:= CriaVar(x3_campo)
	dbSkip()
EndDo

dbSelectArea("SF2")
For cont := 1 TO FCount()
	M->&(EVAL(bCampo,cont)) := FieldGet(cont)
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o aCols Pecas                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nUsadoNF:=0
dbSelectArea("SX3")
dbSeek("SD2")
aHeaderNF:={}
While !Eof().And.(x3_arquivo=="SD2")
	If X3USO(x3_usado) // .and. ( AllTrim(SX3->X3_CAMPO) $ "D2_ITEM#D2_COD#D2_QUANT#D2_PRCVEN#D2_TOTAL#D2_TES#D2_PEDIDO#" )
		nUsadoNF++
		Aadd(aHeaderNF,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal,x3_valid,;
		x3_usado, x3_tipo, x3_arquivo, x3_context, x3_relacao, x3_reserv } )
		wVar := "M->"+x3_campo
		&wVar := CriaVar(x3_campo)
	EndIf
	dbSkip()
EndDo

aColsNF := {}
DbSelectArea("SD2")
dbSetOrder(3)
DbSeek( xFilial("SD2") + SF2->F2_DOC + SF2->F2_SERIE )
While !eof() .and. xFilial("SD2")== SD2->D2_FILIAL .and. SD2->D2_DOC == SF2->F2_DOC .and. SD2->D2_SERIE == SF2->F2_SERIE
	AADD(aColsNF,Array(nUsadoNF+1))
	For _ni:=1 to nUsadoNF
		aColsNF[Len(aColsNF),_ni]:=If(aHeaderNF[_ni,10] # "V",FieldGet(FieldPos(aHeaderNF[_ni,2])),CriaVar(aHeaderNF[_ni,2]))
	Next
	If aScan(aPedidos,SD2->D2_PEDIDO) = 0
		aAdd(aPedidos,SD2->D2_PEDIDO)
	EndIf
	aColsNF[Len(aColsNF),nUsadoNF+1]:=.F.
	cNumPed := SD2->D2_PEDIDO
	dbSkip()
EndDo

If Len(aColsNF) == 0
	aColsNF:={Array(nUsadoNF+1)}
	aColsNF[1,nUsadoNF+1]:=.F.
	For _ni:=1 to nUsadoNF
		aColsNF[1,_ni]:=CriaVar(aHeaderNF[_ni,2])
	Next
EndIf

Private oOk := LoadBitmap( GetResources(), "LBTIK" )
Private oNo := LoadBitmap( GetResources(), "LBNO" )

nTotPec := SF2->F2_VALBRUT+SF2->F2_DESCONT
nTotDes := SF2->F2_DESCONT
nTotOrc := SF2->F2_VALBRUT

cNota  := SF2->F2_DOC
cSerie := SF2->F2_SERIE

aEntrada := {}
aDescEnt := {}
aIteParc := {}

DbSelectArea("SE1")
//DbSeek(xFilial("SE1")+SF2->F2_PREFIXO+cNota)
DbSeek(xFilial("SE1")+cPrefNF+cNota)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o aCols e aHeader da Condicao de Pagamento             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nUsadoC:=0
DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("VS9")
aHeaderC:={}
While !Eof().And.(x3_arquivo=="VS9")
	If X3USO(x3_usado) .AND. cNivel >= x3_nivel .And. ( Trim(SX3->X3_CAMPO) $ "VS9_TIPPAG#VS9_DESPAG#VS9_DATPAG#VS9_VALPAG#VS9_REFPAG#VS9_OBSERV#VS9_SEQUEN")
		nUsadoC++
		Aadd(aHeaderC,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal,x3_valid,;
		x3_usado, x3_tipo, x3_arquivo, x3_context, x3_relacao, x3_reserv } )
		wVar := "M->"+x3_campo
		&wVar := CriaVar(x3_campo)
	EndIf
	dbSkip()
EndDo

aColsC := {}
DbSelectarea("VS9")
DbSetOrder(1)
If DbSeek(xFilial("VS9")+VS1->VS1_NUMORC+" ")
	nPar := 1
	Do While !Eof() .and. xFilial("VS9") == VS9->VS9_FILIAL .and. alltrim(VS9->VS9_NUMIDE) == alltrim(VS1->VS1_NUMORC) .and. VS9->VS9_TIPOPE == " "
		lOk := .f.
		DbSelectArea("SE1")
		//		If DbSeek(xFilial("SE1")+SF2->F2_PREFIXO+cNota+Str(nPar,1)+VSE->VSE_TIPPAG)
		If	DbSeek(xFilial("SE1")+cPrefNF+cNota+Str(nPar,1)+VSE->VSE_TIPPAG)
			If Empty(SE1->E1_BAIXA)
				lOk := .f.
			Else
				lOk := .t.
			EndIf
		EndIf
		DbSelectArea("VS9")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta o aCols da Entrada                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AADD(aColsC,Array(nUsadoC+1))
		aColsC[Len(aColsC),Len(aColsC[Len(aColsC)])] := lOk
		For _ni:=1 to nUsadoC
			aColsC[Len(aColsC),_ni]:=If(aHeaderC[_ni,10] # "V",FieldGet(FieldPos(aHeaderC[_ni,2])),CriaVar(aHeaderC[_ni,2]))
		Next
		nPar++
		DbSkip()
	Enddo
EndIf

If Len(aColsC) == 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o aCols da Entrada                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aColsC:={Array(nUsadoC+1)}
	aColsC[1,nUsadoC+1]:=.F.
	For _ni:=1 to nUsadoC
		aColsC[1,_ni]:=CriaVar(aHeaderC[_ni,2])
	Next
	AADD(aDescEnt,{"",0})
Else
	If FG_POSVAR("VS9_TIPPAG","aHeaderC") # 0 .And. FG_POSVAR("VS9_SEQUEN","aHeaderC") # 0
		
		DbSelectArea("VSE")
		DbSetOrder(1)
		If DbSeek(xFilial("VSE")+"OR"+VS1->VS1_NUMORC+cTipoNF+aColsC[1,FG_POSVAR("VS9_TIPPAG","aHeaderC")]+aColsC[1,FG_POSVAR("VS9_SEQUEN","aHeaderC")])
			Do While !Eof() .and. alltrim(VSE->VSE_NUMIDE) == "OR"+VS1->VS1_NUMORC .and. VSE->VSE_TIPOPE == cTipoNF .and. VSE->VSE_TIPPAG == aColsC[1,FG_POSVAR("VS9_TIPPAG","aHeaderC")] .and. VSE->VSE_SEQUEN == aColsC[1,FG_POSVAR("VS9_SEQUEN","aHeaderC")]
				aadd(aDescEnt,{VSE->VSE_DESCCP,VSE->VSE_VALDIG})
				DbSkip()
			Enddo
		EndIf
		
	EndIf
EndIf

DbSelectArea("SE1")
If cTipoNF == "V"
	DbSelectArea("VV0")
	DbSetOrder(4)
	DbSeek(xFilial("VV0")+SF2->F2_DOC+SF2->F2_SERIE)
	DbSelectArea("SE1")
	DbSeek(xFilial("SE1")+SF2->F2_PREFIXO+VV0->VV0_NUMTRA)
Else
	//	DbSeek(xFilial("SE1")+SF2->F2_PREFIXO+cNota)
	DbSeek(xFilial("SE1")+cPrefNF+cNota)
EndIf

//Do While !EOF() .and. E1_PREFIXO == SF2->F2_PREFIXO .and. E1_NUM == cNota
Do While !EOF() .and. E1_PREFIXO == cPrefNF .and. E1_NUM == cNota
	if E1_PREFORI != GetNewPar("MV_PREFBAL","BAL")
		DbSkip()
		loop
	endif
	If alltrim(SE1->E1_TIPO) == "DP"
		aadd(aIteParc,{E1_VENCREA,E1_VALOR})
	EndIf
	DbSkip()
Enddo

If Len(aIteParc) == 0
	aadd(aIteParc,{cTod(""),0})
EndIf

If Len(aDescEnt) == 0
	aadd(aDescEnt,{"",""})
EndIf

Private aTitles  := {OemToAnsi(STR0008),OemToAnsi(STR0009)} //Venda###Pagamento
Private oFolder

DEFINE MSDIALOG oDlg FROM 000,000 TO 034,080 TITLE cTitulo OF oMainWnd

@ 013,001 FOLDER oFolder SIZE 316,195 OF oDlg PROMPTS aTitles[1],aTitles[2] PIXEL

// Pagina 1

@ 216,002 Say OemToAnsi(STR0010) SIZE 40,08 OF oDlg PIXEL COLOR CLR_BLUE //Cliente:
@ 216,025 Say SA1->A1_NOME SIZE 55,08 OF oDlg PIXEL COLOR CLR_BLUE

@ 216,120 Say OemToAnsi(STR0011) SIZE 40,08 OF oDlg PIXEL COLOR CLR_BLUE //Condicao:
@ 216,145 Say SE4->E4_DESCRI SIZE 55,08 OF oDlg PIXEL COLOR CLR_BLUE

Zero()                                                //{001,002,082,312}        // alterada posicao da enchoice para evidar o problema da rolagem
// ultrapassar invadindo a getdados - Antonio - FNC 23372 - 30/09/09
oGetMGet:= MsMGet():New("SF2",0,nOpcE,,,,aCpoEnchoice,{001,002,082,307},,2,,,,oFolder:aDialogs[1],,.T.,.F.)

@ 226,002 Say OemToAnsi(STR0012)    SIZE 40,08 OF oDlg PIXEL COLOR CLR_BLUE //Itens
@ 226,042 msget oTotPec VAR nTotPec Picture "999,999.99" SIZE 40,08 OF oDlg PIXEL COLOR CLR_BLACK when .f.
@ 226,121 Say OemToAnsi(STR0013) SIZE 50,08 OF oDlg PIXEL COLOR CLR_BLUE //Desconto
@ 226,152 msget oTotDes VAR nTotDes Picture "999,999.99" SIZE 50,08 OF oDlg PIXEL COLOR CLR_BLACK when .f.
@ 226,235 Say OemToAnsi(STR0014)    SIZE 50,08 OF oDlg PIXEL COLOR CLR_BLUE //Total
@ 226,263 msget oTotOrc VAR nTotOrc Picture "999,999.99" SIZE 50,08 OF oDlg PIXEL COLOR CLR_BLACK when .f.

aHeader  := aClone(aHeaderNF)
aCols    := aClone(aColsNF)                       //084,002,180,312             // idem acima - antonio
oGetPecas                       := MsGetDados():New(084,002,180,307,nOpcG,cLinOk,cTudoOk,"",.T.,,,,nLinhas,cFieldOk,,,,oFolder:aDialogs[1])
oGetPecas:oBrowse:default()
oGetPecas:oBrowse:bGotFocus     := {|| aHeader := aClone(aHeaderNF),aCols := aClone(aColsNF),n := nNF, oGetPecas:oBrowse:SetFocus()}
oGetPecas:oBrowse:bLostFocus    := {|| aHeaderNF:= aClone(aHeader), aColsNF:= aClone(aCols), nNF:= n }

// Pagina 2

aHeader  := aClone(aHeaderC)
aCols    := aClone(aColsC)
oEntrada                       := MsGetDados():New(001,001,089,312,nOpcG,cLinOk,cTudoOk,"",.T.,,,,nLinhas,cFieldOk,,,,oFolder:aDialogs[2])
oEntrada:oBrowse:default()
oEntrada:oBrowse:bChange       := {|| FS_MUDATP(n,cTipoNF) }
oEntrada:oBrowse:bEditCol      := {|| .t. }
oEntrada:oBrowse:bDelete       := {|| .t. }
oEntrada:oBrowse:bGotFocus     := {|| aHeader := aClone(aHeaderC),aCols := aClone(aColsC),n := nC, oEntrada:oBrowse:SetFocus()}
oEntrada:oBrowse:bLostFocus    := {|| aHeaderC:= aClone(aHeader), aColsC:= aClone(aCols), nC:= n }

@ 092,001 LISTBOX oLbEntIte FIELDS HEADER OemToAnsi(STR0015),; //Descricao
OemToAnsi(STR0016); //Valor
COLSIZES 60,100 ;
SIZE 200,088 OF oFolder:aDialogs[2] PIXEL

oLbEntIte:SetArray(aDescEnt)
oLbEntIte:bLine := { || { aDescEnt[oLbEntIte:nAt,1] ,;
aDescEnt[oLbEntIte:nAt,2] }}

@ 092,203 LISTBOX oLbParc FIELDS HEADER  OemToAnsi(STR0017),OemToAnsi(STR0018); //Data###Valor
COLSIZES 40,50;
SIZE 110,088 OF oFolder:aDialogs[2] PIXEL

oLbParc:SetArray(aIteParc)
oLbParc:bLine := { || { dToc(aIteParc[oLbParc:nAt,1]),;
Transform(aIteParc[oLbParc:nAt,2],"999,999,999.99")}}

ACTIVATE MSDIALOG oDlg CENTER ON INIT (EnchoiceBar(oDlg,{|| nOpca := 1, oDlg:End()},{|| nOpca := 2,oDlg:End()}) )

If nOpca == 1
	Processa( {|| FS_CANCELA() } )
EndIf

Return


/////////////////////
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FS_CANCELA³ Autor ³ Andre                 ³ Data ³ 23/10/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cancelamento da Venda de Pecas                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_CANCELA()

Local i           := 0
Local aRegSD2     := {}
Local aRegSE1     := {}
Local aRegSE2     := {}
Local cPrefix     := &(GetNewPar("MV_1DUPREF","cSerie"))
Local lCupom      := VS1->VS1_SERNFI == GetNewPar("MV_SERCUP","CUP")
Local cont        := 0
Local lNFeCancel  := SuperGetMV('MV_CANCNFE',.F.,.F.) .AND. SF2->(FieldPos("F2_STATUS")) > 0
Local lRet		   := .t.

if Alltrim(cPrefix) == ""
	cPrefix := iif(VS1->VS1_SERNFI <> GetNewPar("MV_SERCUP","CUP"),VS1->VS1_SERNFI,GetNewPar("MV_SERCUP","CUP"))
Endif

DbSelectArea("SE1")
DBSetOrder(1)
//If SE1->(DBSeek(xFilial('SE1')+cPrefix+cNota))
If SE1->(DBSeek(xFilial('SE1')+cPrefix+space(TamSx3("E1_PREFIXO")[1]-Len(cPrefix))+cNota))
	While !Eof() .and. SE1->E1_FILIAL == xFilial('SE1') .and. SE1->E1_PREFIXO == cPrefix+space(TamSx3("E1_PREFIXO")[1]-Len(cPrefix)) .and. SE1->E1_NUM == cNota
		if VS1->VS1_SERNFI <> GetNewPar("MV_SERCUP","CUP") .and. SE1->E1_PREFORI != GetNewPar("MV_PREFBAL","BAL")
			DBSkip()
			loop
		endif
		If !Empty(SE1->E1_BAIXA) .or. SE1->E1_SALDO != SE1->E1_VALOR
			MsgInfo(STR0019,STR0020) //Ha titulos baixados referentes a esta Venda..###Atencao
			Return(.f.)
		EndIf
		DbSelectArea("SE1")
		DbSkip()
	Enddo
EndIf

if ( ExistBlock("OFM220AT") )
	lRet := ExecBlock("OFM220AT",.f.,.f.)
	if !lRet
		Return(.f.)
	Endif
EndIf


// Transmite o Cancelamento para o SEFAZ automaticamente
If lNFeCancel
	If !FGX_STATF2("D",VS1->VS1_SERNFI,VS1->VS1_NUMNFI,VS1->VS1_CLIFAT,VS1->VS1_LOJA,"S") // verifica se NF foi Deletada
	
		dbSelectArea("SF2")
		dbSetOrder(1)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o estorno do documento de saída pode ser feito     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If MaCanDelF2("SF2",SF2->(RecNo()),@aRegSD2,@aRegSE1,@aRegSE2)
			/*Alias da Tabela SF2,Recno do SF2, Array com os registro do SD2, Array com os registro do SE1, Array com os registro do SE2 ) */
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Estorna o documento de saida                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			PERGUNTE("MTA521",.f.)
			If !SF2->(MaDelNFS(aRegSD2,aRegSE1,aRegSE2,(mv_par01 == 1), (mv_par02 == 1), (mv_par03 == 1), (mv_par04 == 1)))
				lMsErroAuto:= .T.
			Endif
		Else
			lMsErroAuto:= .T.
		EndIf
		
		If lMsErroAuto
			Return(.f.)
		EndIf
		
		If !FGX_STATF2("V",VS1->VS1_SERNFI,VS1->VS1_NUMNFI,VS1->VS1_CLIFAT,VS1->VS1_LOJA,"S") /// Verifica STATUS da NF no SEFAZ
			Return .f.
		EndIf
	Endif
EndIf

Begin Transaction

if ( ExistBlock("OFM220IN") )
	lRet := ExecBlock("OFM220IN",.f.,.f.)
	if !lRet
		DisarmTransaction()
		Break
		Return(.f.)
	Endif
EndIf

If !lNFeCancel
	
	dbSelectArea("SF2")
	dbSetOrder(1)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o estorno do documento de saída pode ser feito     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If MaCanDelF2("SF2",SF2->(RecNo()),@aRegSD2,@aRegSE1,@aRegSE2)
		/*Alias da Tabela SF2,Recno do SF2, Array com os registro do SD2, Array com os registro do SE1, Array com os registro do SE2 ) */
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estorna o documento de saida                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PERGUNTE("MTA521",.f.)
		SF2->(MaDelNFS(aRegSD2,aRegSE1,aRegSE2,(mv_par01 == 1), (mv_par02 == 1), (mv_par03 == 1), (mv_par04 == 1)))
	Else
		//Nao pode ser excluida.
		lMsErroAuto:= .T.
	EndIf
	
	If lMsErroAuto
		DisarmTransaction()
		Break
	EndIf

Endif

//Exclui Pedido
ProcRegua(1)
IncProc(STR0023) //Cancelando Pedido...
If lAbortPrint
	DisarmTransaction()
	Break
Else
	lAbortPrint := .F.
EndIf

lMsErroAuto := .f.

dbSelectArea("SC5")
dbSetOrder(1)
if dbSeek(xFilial("SC5")+cNumPed)
	aMata410Cab   := {{"C5_NUM"      , cNumPed,Nil}}   //Numero do pedido SC5
	aMata410Itens := {{"C6_NUM"      , cNumPed,Nil}}   //Numero do Pedido SC6
	
	//Exclui Pedido
	SC9->(dbSetOrder(1))
	SC9->(dbSeek(xFilial("SC9")+cNumPed))
	While !SC9->(Eof()) .And. xFilial('SC9') == SC9->C9_FILIAL .and. cNumPed == SC9->C9_PEDIDO
		SC9->(a460Estorna())
		SC9->(dbSkip())
	EndDo
	
	MSExecAuto({|x,y,z|Mata410(x,y,z)},aMata410Cab,{aMata410Itens},5)
Endif

If lMsErroAuto == .t.
	DisarmTransaction()
	Break
EndIf

// Inicio do Cancelamento dos Titulos a Receber
If Empty(VS1->VS1_CTCDCI)
	aParcelas := {}
	DbSelectArea("SE1")
	SE1->(DBSetOrder(1))
	If SE1->(DBSeek(xFilial('SE1')+cPrefix+space(TamSx3("E1_PREFIXO")[1]-Len(cPrefix))+cNota))
		while ! Eof() .and. SE1->E1_FILIAL == xFilial('SE1') .and. SE1->E1_PREFIXO == cPrefix+space(TamSx3("E1_PREFIXO")[1]-Len(cPrefix)) .and. SE1->E1_NUM == cNota
			if VS1->VS1_SERNFI <> GetNewPar("MV_SERCUP","CUP") .and. SE1->E1_PREFORI != GetNewPar("MV_PREFBAL","BAL")
				DBSkip()
				loop
			endif
			AADD(aParcelas,{ {"E1_PREFIXO",E1_PREFIXO,nil},{"E1_NUM",E1_NUM,nil},{"E1_PARCELA",E1_PARCELA,nil},;
			{"E1_TIPO",E1_TIPO,nil},{"E1_NATUREZA",E1_NATUREZA,nil},{"E1_CLIENTE",E1_CLIENTE,nil},;
			{"E1_LOJA",E1_LOJA,nil},{"E1_EMISSAO",E1_EMISSAO,nil},{"E1_VENCTO",E1_VENCTO,nil},;
			{"E1_VENCREA",E1_VENCREA,nil},{"E1_VALOR",E1_VALOR,nil} })
			
			DbSelectArea("SE1")
			DbSkip()
		Enddo
		
		ProcRegua(1)
		IncProc(STR0024) //Excluindo Titulos...
		If lAbortPrint
			DisarmTransaction()
			Break
		Else
			lAbortPrint := .F.
		EndIf
		pergunte("FIN040",.F.)
		For i = 1 to len(aParcelas)
			MSExecAuto({|x,y| FINA040(x,y)},aParcelas[i],5)
			If  LMsErroAuto
				MostraErro()
				DisarmTransaction()
				Break
			EndIf
		Next
		
		DbSelectArea("VSE")
		DbSetOrder(1)
		If DbSeek( xFilial("VSE") + "OR"+VS1->VS1_NUMORC + ' B' )
			while !eof() .and. xFilial("VSE") == VSE->VSE_FILIAL .and. VSE->VSE_NUMIDE+VSE->VSE_TIPOPE == "OR"+VS1->VS1_NUMORC+" B"
				If !RecLock("VSE",.f.,.t.)
					DisarmTransaction()
					Break
				EndIf
				DbDelete()
				MsUnlock()
				WriteSx2("VSE")
				DbSkip()
			Enddo
		EndIf
	EndIf
Else
	//Exclui Financiamento CDCI
	ExTitCDCI(VS1->VS1_CTCDCI)
	ExContCDCI(VS1->VS1_CTCDCI)
EndIf

cRecno := AllTrim(VS1->VS1_TITNCC)
cStr   := AllTrim(VS1->VS1_TITNCC)
nTot   := 0
if Len(AllTrim(VS1->VS1_TITNCC)) > 0
	For cont := 1 to Len(AllTrim(VS1->VS1_TITNCC))
		if substr(cStr,cont,1) == "/"
			nTot++
		Endif
	Next
	if nTot == 0
		nTot := 1
	Endif
Endif

For cont := 1 to nTot
	
	cRecno := substr(cStr,1,AT("/",cStr)-1)
	cStr   := substr(cStr,AT("/",cStr)+1)
	dbSelectArea("SE1")
	dbGoto(val(cRecno))
	
	aBaixa  := {{"E1_PREFIXO"  ,SE1->E1_PREFIXO ,Nil},;
	{"E1_NUM"	   ,SE1->E1_NUM                  ,Nil},;
	{"E1_PARCELA"  ,SE1->E1_PARCELA              ,Nil},;
	{"E1_TIPO"	   ,"NCC"                        ,Nil},;
	{"AUTMOTBX"	   ,"NOR"                        ,Nil},;
	{"AUTDTBAIXA"  ,dDataBase                    ,Nil},;
	{"AUTDTCREDITO",dDataBase                    ,Nil}}
	
	lMSHelpAuto := .f.
	lMsErroAuto := .f.
	MSExecAuto({|x,y| FINA070(x,y)},aBaixa,5)
	If lMsErroAuto
		lRet := .F.
		lError := .T.
		DisarmTransaction()
		MostraErro()
		Break
	EndIf
Next

//////////////////////////////////////////////////
// EXCLUIR ARQUIVOS ( VEC / VSG ) e ALTERAR VS1 //
//////////////////////////////////////////////////
FS_EXCLUIR(cNota,cSerie,1) // 1=Voltar Orcamento para Aberto
//////////////////////////////////////////////////

if lCupom
	//Imprime o cancelamento do Cupom Fiscal
	iRetorno   := 0
	cRetorno	  := ' '
	_lRetBema 	:= .T.
	_cPorta     := GetMv("MV_PORTFIS")
	_cImpressora:= GetMv("MV_IMPFIS")
	_nDesconto	:=	0
	_nTotal   	:=	0
	_nTotDesc 	:=	0
	_aIcms    	:=	{}
	_nRet		 	:=	""
	If Type("nHdlECF") == "U" .Or. nHdlEcf == -1
		//If !Type("nHdlECF") == "U" .Or. nHdlEcf <> -1
		Public nhdlecf
		nhdlecf := IFAbrir( _cImpressora,_cPorta )
	EndIf
	iRet := IFStatus( nhdlecf, '5', @cRetorno )
	//if iRet = 7
	iRet := IFCancCup( nhdlecf )
	Inkey(8)   // dá um tempo para a impressora fazer a impressao do cancelamento
	//Endif
Endif

if ( ExistBlock("OFM220FN") )
	lRet := ExecBlock("OFM220FN",.f.,.f.)
	if !lRet
		DisarmTransaction()
		Break
	Endif
EndIf

End Transaction

If lMsErroAuto
	MostraErro()
EndIf

//Executa RdMake da Ordem de Cancelamento
if ExistBlock("ORDCANC")
	ExecBlock("ORDCANC",.f.,.f.)
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FS_EXCLUIR³ Autor ³ Andre                 ³ Data ³ 23/10/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ EXCLUIR ARQUIVOS ( VEC / VSG ) e ALTERAR VS1               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_EXCLUIR(cNota,cSerie,nTp)
Local lStatusVS1S  := .f. // variavel nao estava declarada e esta dentro de um if ocasionando erro qdo entrava neste if
Local lVoltaStatus := .f.

Local lVS3IMPRES := VS3->(FieldPos("VS3_IMPRES")) > 0

conout("OFIOM220 - FS_EXCLUIR - 01  "+Dtoc(dDataBase)+" - "+Time())

Default cNota  := ""
Default cSerie := ""
if VS1->(FieldPos("VS1_STATUS")) > 0
	lStatusVS1S := .t.
endif
If !Empty(cNota+cSerie)
	conout("OFIOM220 - FS_EXCLUIR - 02  "+Dtoc(dDataBase)+" - "+Time())
	DbSelectArea("VS1")
	DbSetOrder(3)
	DbSeek(xFilial("VS1")+cNota+cSerie)
	DbSelectArea("VEC")
	DbSetOrder(4)
	If DbSeek(xFilial("VEC")+cNota+cSerie)
		conout("OFIOM220 - FS_EXCLUIR - 03  "+Dtoc(dDataBase)+" - "+Time())
		while VEC->VEC_FILIAL+VEC->VEC_NUMNFI+VEC->VEC_SERNFI == xFilial("VEC")+cNota+cSerie .and. !Eof()
			if !RecLock("VEC",.f.,.t.)
				DisarmTransaction()
				lErro := .t.
				Break
			Endif
			conout("OFIOM220 - FS_EXCLUIR - 04  "+Dtoc(dDataBase)+" - "+Time())
			DbDelete()
			MsUnlock()
			WriteSx2("VEC")
			DbSkip()
		Enddo
	Endif
EndIf
conout("OFIOM220 - FS_EXCLUIR - 05  "+Dtoc(dDataBase)+" - "+Time())
lVoltaStatus := !Empty(VS1->VS1_NUMNFI+VS1->VS1_SERNFI)
DbSelectArea("VS1")
DbSetOrder(3)
if Alltrim(cNota+cSerie) != ""
	conout("OFIOM220 - FS_EXCLUIR - 06  "+Dtoc(dDataBase)+" - "+Time())
	while DbSeek(xFilial("VS1")+cNota+cSerie)
		conout("OFIOM220 - FS_EXCLUIR - LIMPEZA DOS CAMPOS DO VS1 - EXECAUTO LOJA701:  "+Dtoc(dDataBase)+" - "+Time())
		RecLock("VS1",.f.)
		VS1->VS1_NUMPED := ""
		VS1->VS1_NUMLIB := ""
		VS1->VS1_NUMNFI := ""
		VS1->VS1_SERNFI := ""
		VS1->VS1_CTCDCI := ""
		if lStatusVS1S
			If nTp == 1 // 1=Voltar Orcamento para Aberto
				VS1->VS1_STATUS := "0"
			EndIf
		endif
		MsUnlock()
		if lStatusVS1S .and. nTp == 1 .and. VS3->(FieldPos("VS3_RESERV")) > 0
			DBSelectArea("VS3")
			dbSetOrder(1)
			dbSeek(xFilial("VS3")+VS1->VS1_NUMORC)
			While !eof() .and. VS3->VS3_FILIAL == xFilial("VS3").and. VS3->VS3_NUMORC == VS1->VS1_NUMORC
				RecLock("VS3",.f.)
				VS3_RESERV := '0'
				If lVS3IMPRES
					VS3->VS3_IMPRES := "0"
				EndIf
				VS3->VS3_QTDCON := 0
				VS3->VS3_QTDRES := 0
				VS3->VS3_DOCSDB := ""
				msunlock()
				DBSkip()
			enddo
			DBSelectArea("VS1")
		endif							
	enddo
endif
If FindFunction("OX001CEV")
	OX001CEV("D",VS1->VS1_NUMORC) // Deletar CEV gerado na Finalizacao do Orcamento que continua em aberto
EndIf
if lStatusVS1S
	If FindFunction("FM_GerLog")
		//grava log das alteracoes das fases do orcamento
		FM_GerLog("F",VS1->VS1_NUMORC)
	EndIF
EndIf

// Exclusao das comissoes
DbSelectArea("VSG")
DbSetOrder(1)
If DbSeek(xFilial("VSG")+VS1->VS1_NUMORC+"P"+VS1->VS1_CODVEN)
	while !eof() .and. VSG->VSG_NOSNUM == VS1->VS1_NUMORC .and. VSG->VSG_TIPCOM == "P" .and. VSG->VSG_CODVEN == VS1->VS1_CODVEN
		RecLock("VSG",.f.,.t.)
		dbDelete()
		MsUnlock()
		writeSx2("VSG")
		dbSkip()
	enddo
EndIf

Return()

/////////////////////////////////////

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FS_MUDATP ³ Autor ³ Andre                 ³ Data ³ 23/10/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica tipo de pagto						              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_MUDATP(nLin)

If lPri == .t.
	lPri := .f.
	Return
EndIf

DbSelectArea("VSE")
DbGotop()
DbSeek(xFilial("VSE")+VS1->VS1_NUMPED+"    B"+aEntrada[nLin,2])

aDescEnt := {}

While !EOF() .and. (xFilial("VSE") == VSE->VSE_FILIAL)
	
	DbSkip(5)
	
	DbSelectArea("VSA")
	DbGotop()
	DbSeek(xFilial("VSA")+VSE->VSE_TIPPAG)
	
	DbSelectArea("VSE")
	
	While !EOF() .and. (xFilial("VSE") == VSE->VSE_FILIAL)
		If Alltrim(VSE->VSE_NUMIDE) != "OR"+VS1->VS1_NUMORC
			Exit
		EndIf
		If VSE->VSE_TIPPAG == VSA->VSA_TIPPAG
			aadd(aDescEnt,{VSE->VSE_DESCCP,Transform(VSE->VSE_VALDIG,VSE->VSE_PICTCP)})
		Else
			Exit
		EndIf
		DbSkip()
	EndDo
	
Enddo

If Len(aDescEnt) == 0
	AADD(aDescEnt,{"",0})
EndIf

oLbEntIte:SetArray(aDescEnt)
oLbEntIte:bLine := { || { aDescEnt[oLbEntIte:nAt,1] ,;
aDescEnt[oLbEntIte:nAt,2] }}

oLbEntIte:Refresh()

Return .t.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MenuDef   ³ Autor ³ Andre                 ³ Data ³ 23/10/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Menu											              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()
Local aRotina := {{STR0001,"AxPesqui"  ,0,1},; 					//"Pesquisar"
{STR0002  ,"ExcNota" ,0,2}} 		//"Excluir"

Return aRotina


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³OM220CANC º Autor ³ Andre Luis Almeida º Data ³  11/01/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Cancela Orcamento, atraves do Nro do Orcamento no Loja     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso      ³ Loja -> Orcamento                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OM220CANC(cOrcLoja,cNota)
Local bCampo  := { |nCPO| Field(nCPO) }
Local nCntFor := 0
Local nCntFor2 := 0
Local cQuery  := ""
Local cAlCANC := "SQL_CANCEL"
Local nRecVS1 := 0
//Local lLimpOrcLj := .f.
Default cOrcLoja := ""
Default cNota := ""

conout("OM220CANC INICIO ")

If !Empty(cOrcLoja)
	conout("OM220CANC cOrcLoja:"+cOrcLoja)
	cQuery := "SELECT VS1.R_E_C_N_O_ AS VS1REC FROM "+RetSQLName("VS1")+" VS1 WHERE "
	cQuery += "VS1.VS1_FILIAL='"+xFilial("VS1")+"' AND VS1.VS1_PESQLJ='"+cOrcLoja+"' AND VS1.D_E_L_E_T_=' '"
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cAlCANC , .F., .T. )
	aRecsVs1 := {}
	WHILE !(( cAlCANC )->( Eof() ))
		aAdd(aRecsVs1,	( cAlCANC )->( VS1REC))
		( cAlCANC )->( DBSkip() )
	enddo
	( cAlCANC )->( DbCloseArea() )
	for nCntFor2 = 1 to Len(aRecsVS1)
		DbSelectArea("VS1")
		DbSetOrder(1)
		DbGoTo( aRecsVS1[nCntFor2] )
		For nCntFor := 1 TO FCount()
			&( "M->"+EVAL(bCampo,nCntFor) ) := FieldGet(nCntFor)
		Next
		//		If Empty(VS1->VS1_NUMNFI+VS1->VS1_SERNFI)
		//			lLimpOrcLj := .t.
		//		EndIf
		conout("OM220CANC FS_EXCLUIR ")
		FS_EXCLUIR(VS1->VS1_NUMNFI,VS1->VS1_SERNFI,2) // 2=Nao voltar Orcamento para Aberto
		If Empty(cNota) //lLimpOrcLj // Limpar Nro do Orcamento do Loja no Orcamento Fases
			DbSelectArea("VS1")
			DbSetOrder(1)
			DbGoTo( aRecsVS1[nCntFor2] )
			RecLock("VS1",.f.)
//			VS1->VS1_PESQLJ := ""
			conout("OM220CANC STATUS ")
			If VS1->VS1_STATUS == "X" // Faturado
				VS1->VS1_STATUS := "F" // Liberado para Faturamento
			EndIf
			MsUnLock()
			// -----------------------------------------------
			// Gravação do STATUS DA RESERVA no VS1 (VS1_STARES)
			// -----------------------------------------------
			if VS1->(FieldPos("VS1_STARES")) > 0 
				cAliasLD := GetNextAlias()
				cQuery := "SELECT R_E_C_N_O_ RECVS1 FROM "+RetSqlName("VS1")
				cQuery += " WHERE VS1_FILIAL ='"+xFilial("VS1")+"'"
				cQuery += " AND VS1_PESQLJ ='"+SL1->L1_NUM+"' AND D_E_L_E_T_ =  ' '"
			
				dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cAliasLD, .F., .T. )
				//
				while !((cAliasLD)->(eof()))
					DBSelectArea("VS1")
					DBGoTo((cAliasLD)->(RECVS1))
		
					lTemResS := .f.
					lNTemRes := .f.
				
					DBSelectArea("VS3")
					DBSetOrder(1)
					DBSeek(xFilial("VS3")+ VS1->VS1_NUMORC)
					//
					cFaseOrc := OI001GETFASE(__cUserId,2)
					nPosR := At("R",cFaseOrc)
					//
					DBSelectArea("VS3")
					while !eof() .and. xFilial("VS3") + VS1->VS1_NUMORC == VS3->VS3_FILIAL + VS3->VS3_NUMORC
						if 	Alltrim(VS3->VS3_RESERV) == "1"
							lTemResS := .t.
						else
							lNTemRes := .t.
						endif
						DBSkip()
					enddo
					reclock("VS1",.f.)
					if nPosR > 0 
						VS1->VS1_STARES := "1"
					elseif lTemResS .and. lNTemRes
						VS1->VS1_STARES := "2"
					elseif lTemResS .and. !lNTemRes
						VS1->VS1_STARES := "1"
					else
						VS1->VS1_STARES := "3"
					endif      
					VS1->VS1_PESQLJ := ""

					msunlock()
					(cAliasLD)->(DBSKip())
				enddo
				(cAliasLD)->(DBCloseArea())			
			endif
			// -----------------------------------------------
			// Gravação do STATUS DA RESERVA no VS1 (VS1_STARES)
			// -----------------------------------------------
		EndIf

	next
EndIf
Return(.t.)
