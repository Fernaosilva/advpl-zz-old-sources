// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 16     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#INCLUDE "ofioa090.ch"
#INCLUDE "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OFIOA090 ³ Autor ³  Andre/Emilton        ³ Data ³ 23/07/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ TIPOS DE TEMPO                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico  (Modelo3)                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIOA090
Private aRotina   := MenuDef()
Private cCadastro := OemToAnsi(STR0006) //"Tipos de Tempo"
Private cTipAva   := "234"
Private lExistVZF := .f.
Private lVZFDatVig := .f.
Private cGruIte   := Space(TamSX3("BM_GRUPO")[1])
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Rafael Goncalves  10/12/09³
//³FNC - 29448-2009          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FS_ORDX3()
//
DbSelectArea("SX2")
If DbSeek("VZF")
	lExistVZF := .t.
	lVZFDatVig := (VZF->(FieldPos("VZF_DATVIG")) <> 0)
EndIf
DbSelectArea("VOI")
mBrowse( 6, 1,22,75,"VOI")
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TIPTMP    ºAutor  ³Fabio               º Data ³  08/24/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta tela                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Oficina                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TIPTMP(cAlias, nReg, nOpc)
Local bCampo   := { |nCPO| Field(nCPO) }
Local nCntFor := 0 , _ni := 0
Local cTitulo, cAliasEnchoice , cAliasGetD , cTudOk , cFieldOk ,nUsado := 0, nGetCria:=0
Local nPosRecH := nPosRecG := nPosRecC := nPosRecT := nPosRecD := 0
Local aObjects := {} , aPosObj := {} , aInfo := {} , aSizeAut := MsAdvSize() // Variaveis para posicionamento de Tela

Private nPosRecV := 0
Private aTELA[0][0],aGETS[0] , cLinOk
Private aCpoEnchoice  :={}
Private cGruFor := "04"  // Filtro para o arquivo VEG - Formulas de Veiculos
Private aCols:={},aHeader:={},aColsHis:={},aHeaderHis:={},aColsGru:={},aHeaderGru:={},aColsCon:={},aHeaderCon:={},aColsTSrv:={},aHeaderTSrv:={},aColsDepto:={},aHeaderDepto:={},aColsVCli:={},aHeaderVCli:={},;
nLenHis :=0,nLenGru :=0,nLenCon :=0,nLenTSrv:=0,nLenDepto:=0,nLenVCli:=0
Private aSetFIni := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria variaveis M->????? da Enchoice                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegToMemory("VOI",.f.)
DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("VOI")
While !Eof().and.(x3_arquivo=="VOI")
	If X3USO(x3_usado).and.cNivel >= x3_nivel .AND. !X3_CAMPO $ "VOI_HORVIG"
		AADD(aCpoEnchoice,x3_campo)
	Endif
	&("M->"+x3_campo) := CriaVar(x3_campo)
	dbSkip()
End
If !(Inclui)
	DbSelectArea("VOI")
	For nCntFor := 1 TO FCount()
		M->&(EVAL(bCampo,nCntFor)) := FieldGet(nCntFor)
	Next
	
	If VOI->(FieldPos("VOI_GRUITE")) <> 0
		cGruIte := M->VOI_GRUITE
	EndIf
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Opcoes de acesso para a Modelo 3                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 3
	nOpcE:=3
	nOpcG:=3
ElseIf nOpc == 4
	nOpcE:=4
	nOpcG:=4
elseif nOpc == 2
	nOpcE:=2
	nOpcG:=2
else
	nOpcE:=5
	nOpcG:=5
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria aHeader e aCols da GetDados Historico                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
DbSetOrder(1)
dbSeek("VOJ")
While !Eof().And.(x3_arquivo=="VOJ")
	
	If X3USO(x3_usado).And.cNivel>=x3_nivel .and. !( Alltrim(X3_CAMPO) $ [VOJ_TIPTEM/VOJ_HORVIG] )
		Aadd(aHeaderHis,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal,x3_valid,;
		x3_usado, x3_tipo, x3_arquivo, x3_context, x3_relacao, x3_reserv } )
		
		&("M->"+x3_campo) := CriaVar(x3_campo)
		
	Endif
	
	dbSkip()
	
End

// Inclui coluna de registro atraves de funcao generica
dbSelectArea("VOJ")
ADHeadRec("VOJ",aHeaderHis)
// Posicao do registro
nPosRecH:=Len(aHeaderHis)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria aHeader e aCols da GetDados Grupo de Pecas              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSeek("VOV")
While !Eof().And.(x3_arquivo=="VOV")
	
	If X3USO(x3_usado).And.cNivel>=x3_nivel .And. !(Alltrim(X3_CAMPO) $ [VOV_TIPTEM/VOV_DESTTE])
		Aadd(aHeaderGru,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal,x3_valid,;
		x3_usado, x3_tipo, x3_arquivo, x3_context, x3_relacao, x3_reserv } )
		
		&("M->"+x3_campo) := CriaVar(x3_campo)
		
	Endif
	
	dbSkip()
	
End

// Inclui coluna de registro atraves de funcao generica
dbSelectArea("VOV")
ADHeadRec("VOV",aHeaderGru)
// Posicao do registro
nPosRecG:=Len(aHeaderGru)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria aHeader e aCols da GetDados Consultor                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSeek("VOW")
While !Eof().And.(x3_arquivo=="VOW")
	
	If X3USO(x3_usado).And.cNivel>=x3_nivel  .And.!(Alltrim(x3_campo) $ [VOW_TIPTEM/VOW_DESCRI])
		Aadd(aHeaderCon,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal,x3_valid,;
		x3_usado, x3_tipo, x3_arquivo, x3_context, x3_relacao, x3_reserv } )
		
		&("M->"+x3_campo) := CriaVar(x3_campo)
		
	Endif
	
	dbSkip()
	
End

// Inclui coluna de registro atraves de funcao generica
dbSelectArea("VOW")
ADHeadRec("VOW",aHeaderCon)
// Posicao do registro
nPosRecC:=Len(aHeaderCon)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria aHeader e aCols da GetDados Tipo de Servico             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSeek("VOX")
While !Eof().And.(x3_arquivo=="VOX")
	
	If X3USO(x3_usado).And.cNivel>=x3_nivel  .And.!(Alltrim(x3_campo) $ [VOX_TIPTEM/VOX_DESTTE])
		Aadd(aHeaderTSrv,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal,x3_valid,;
		x3_usado, x3_tipo, x3_arquivo, x3_context, x3_relacao, x3_reserv } )
		
		&("M->"+x3_campo) := CriaVar(x3_campo)
		
	Endif
	
	dbSkip()
	
End

// Inclui coluna de registro atraves de funcao generica
dbSelectArea("VOX")
ADHeadRec("VOX",aHeaderTSrv)
// Posicao do registro
nPosRecT:=Len(aHeaderTSrv)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria aHeader e aCols da GetDados Departamento Garantia       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSeek("VGD")
While !Eof().And.(x3_arquivo=="VGD")
	
	If X3USO(x3_usado).And.cNivel>=x3_nivel  .And.!(Alltrim(x3_campo) $ [VGD_TIPTEM])
		Aadd(aHeaderDepto,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal,x3_valid,;
		x3_usado, x3_tipo, x3_arquivo, x3_context, x3_relacao, x3_reserv } )
	Endif
	
	&("M->"+x3_campo) := CriaVar(x3_campo)
	
	dbSkip()
	
End

// Inclui coluna de registro atraves de funcao generica
dbSelectArea("VGD")
ADHeadRec("VGD",aHeaderDepto)
// Posicao do registro
nPosRecD:=Len(aHeaderDepto)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria aHeader e aCols da GetDados valor da hora cliente       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lExistVZF
	dbSelectArea("SX3")
	dbSeek("VZF")
	While !Eof().And.(x3_arquivo=="VZF")
		If X3USO(x3_usado).And.cNivel>=x3_nivel  .And.!(Alltrim(x3_campo) $ [VZF_TIPTEM])
			Aadd(aHeaderVCli,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
			x3_tamanho, x3_decimal,x3_valid,;
			x3_usado, x3_tipo, x3_arquivo, x3_context, x3_relacao, x3_reserv } )
		Endif
		&("M->"+x3_campo) := CriaVar(x3_campo)
		dbSkip()
	End
	// Inclui coluna de registro atraves de funcao generica
	dbSelectArea("VZF")
	ADHeadRec("VZF",aHeaderVCli)
	// Posicao do registro
	nPosRecV:=Len(aHeaderVCli)
EndIf

aColsHis  :={}
aColsGru  :={}
aColsCon  :={}
aColsTSrv :={}
aColsDepto:={}
aColsVCli :={}

&& Historico
dbSelectArea("VOJ")
dbSetOrder(1)
dbSeek( xFilial("VOJ") + M->VOI_TIPTEM )

While !eof() .And. VOJ->VOJ_FILIAL == xFilial("VOJ") .And. VOJ->VOJ_TIPTEM == M->VOI_TIPTEM
	AADD(aColsHis,Array(Len(aHeaderHis)+1))
	For _ni:=1 to Len(aHeaderHis)
		If IsHeadRec(aHeaderHis[_ni,2])
			aColsHis[Len(aColsHis),_ni] := VOJ->(RecNo())
		ElseIf IsHeadAlias(aHeaderHis[_ni,2])
			aColsHis[Len(aColsHis),_ni] := "VOJ"
		Else
			aColsHis[Len(aColsHis),_ni]:=If(aHeaderHis[_ni,10] # "V",FieldGet(FieldPos(aHeaderHis[_ni,2])),CriaVar(aHeaderHis[_ni,2]))
		EndIf
	Next
	aColsHis[Len(aColsHis),Len(aHeaderHis)+1]:=.F.
	dbSkip()
End

// Grupo
dbSelectArea("VOV")
dbSetOrder(2)
dbSeek( xFilial("VOV") + M->VOI_TIPTEM )

While !eof() .And. VOV->VOV_FILIAL == xFilial("VOV") .and. VOV->VOV_TIPTEM == M->VOI_TIPTEM
	AADD(aColsGru,Array(Len(aHeaderGru)+1))
	For _ni:=1 to Len(aHeaderGru)
		If IsHeadRec(aHeaderGru[_ni,2])
			aColsGru[Len(aColsGru),_ni] := VOV->(RecNo())
		ElseIf IsHeadAlias(aHeaderGru[_ni,2])
			aColsGru[Len(aColsGru),_ni] := "VOV"
		Else
			aColsGru[Len(aColsGru),_ni]:=If(aHeaderGru[_ni,10] # "V",FieldGet(FieldPos(aHeaderGru[_ni,2])),CriaVar(aHeaderGru[_ni,2]))
		EndIf
	Next
	aColsGru[Len(aColsGru),Len(aHeaderGru)+1]:=.F.
	dbSkip()
End

// Consultor
dbSelectArea("VOW")
dbSetOrder(2)
dbSeek(xFilial()+ M->VOI_TIPTEM )

While !eof() .and. VOW->VOW_FILIAL == xFilial("VOW") .and. VOW->VOW_TIPTEM == M->VOI_TIPTEM
	AADD(aColsCon,Array(Len(aHeaderCon)+1))
	For _ni:=1 to Len(aHeaderCon)
		If IsHeadRec(aHeaderCon[_ni,2])
			aColsCon[Len(aColsCon),_ni] := VOW->(RecNo())
		ElseIf IsHeadAlias(aHeaderCon[_ni,2])
			aColsCon[Len(aColsCon),_ni] := "VOW"
		Else
			aColsCon[Len(aColsCon),_ni]:= If(aHeaderCon[_ni,10] # "V",FieldGet(FieldPos(aHeaderCon[_ni,2])),CriaVar(aHeaderCon[_ni,2]))
		EndIf
	Next
	aColsCon[Len(aColsCon),Len(aHeaderCon)+1]:=.F.
	dbSkip()
enddo

// Tipo de Servico
dbSelectArea("VOX")
dbSetOrder(2)
dbSeek(xFilial()+ M->VOI_TIPTEM )

While !eof() .and. VOX->VOX_FILIAL == xFilial("VOX") .and. VOX->VOX_TIPTEM == M->VOI_TIPTEM
	AADD(aColsTSrv,Array(Len(aHeaderTSrv)+1))
	For _ni:=1 to Len(aHeaderTSrv)
		If IsHeadRec(aHeaderTSrv[_ni,2])
			aColsTSrv[Len(aColsTSrv),_ni] := VOX->(RecNo())
		ElseIf IsHeadAlias(aHeaderTSrv[_ni,2])
			aColsTSrv[Len(aColsTSrv),_ni] := "VOX"
		Else
			aColsTSrv[Len(aColsTSrv),_ni]:= If(aHeaderTSrv[_ni,10] # "V",FieldGet(FieldPos(aHeaderTSrv[_ni,2])),CriaVar(aHeaderTSrv[_ni,2]))
		EndIf
	Next
	aColsTSrv[Len(aColsTSrv),Len(aHeaderTSrv)+1]:=.F.
	dbSkip()
enddo

&& Departamento Garantia
dbSelectArea("VGD")
dbSetOrder(1)
dbSeek(xFilial()+ M->VOI_TIPTEM )

While !eof() .and. VGD->VGD_FILIAL == xFilial("VGD") .and. VGD->VGD_TIPTEM == M->VOI_TIPTEM
	AADD(aColsDepto,Array(Len(aHeaderDepto)+1))
	For _ni:=1 to Len(aHeaderDepto)
		If IsHeadRec(aHeaderDepto[_ni,2])
			aColsDepto[Len(aColsDepto),_ni] := VGD->(RecNo())
		ElseIf IsHeadAlias(aHeaderDepto[_ni,2])
			aColsDepto[Len(aColsDepto),_ni] := "VGD"
		Else
			aColsDepto[Len(aColsDepto),_ni]:= If(aHeaderDepto[_ni,10] # "V",FieldGet(FieldPos(aHeaderDepto[_ni,2])),CriaVar(aHeaderDepto[_ni,2]))
		EndIf
	Next
	aColsDepto[Len(aColsDepto),Len(aHeaderDepto)+1]:=.F.
	dbSkip()
enddo

&& Departamento valor por cliente
If lExistVZF
	dbSelectArea("VZF")
	dbSetOrder(1)
	dbSeek(xFilial()+ M->VOI_TIPTEM )
	While !eof() .and. VZF->VZF_FILIAL == xFilial("VZF") .and. VZF->VZF_TIPTEM == M->VOI_TIPTEM
		AADD(aColsVCli,Array(Len(aHeaderVCli)+1))
		For _ni:=1 to Len(aHeaderVCli)
			If IsHeadRec(aHeaderVCli[_ni,2])
				aColsVCli[Len(aColsVCli),_ni] := VZF->(RecNo())
			ElseIf IsHeadAlias(aHeaderVCli[_ni,2])
				aColsVCli[Len(aColsVCli),_ni] := "VZF"
			Else
				aColsVCli[Len(aColsVCli),_ni]:= If(aHeaderVCli[_ni,10] # "V",FieldGet(FieldPos(aHeaderVCli[_ni,2])),CriaVar(aHeaderVCli[_ni,2]))
			EndIf
		Next
		aColsVCli[Len(aColsVCli),Len(aHeaderVCli)+1]:=.F.
		dbSkip()
	enddo
EndIf
nLenHis  :=Len(aColsHis)
nLenGru  :=Len(aColsGru)
nLenCon  :=Len(aColsCon)
nLenTSrv :=Len(aColsTSrv)
nLenDepto:=Len(aColsDepto)
nLenVCli :=Len(aColsVCli)

// Historico
If Len( aColsHis ) == 0
	
	aColsHis:={Array(Len(aHeaderHis)+1)}
	aColsHis[1,Len(aHeaderHis)+1]:=.F.
	For _ni:=1 to Len(aHeaderHis)
		If IsHeadRec(aHeaderHis[_ni,2])
			aColsHis[Len(aColsHis),_ni] := 0
		ElseIf IsHeadAlias(aHeaderHis[_ni,2])
			aColsHis[Len(aColsHis),_ni] := "VOJ"
		Else
			aColsHis[1,_ni]:=CriaVar(aHeaderHis[_ni,2])
		EndIf
	Next
	
EndIf

// Grupo
If Len( aColsGru ) == 0
	
	aColsGru:={Array(Len(aHeaderGru)+1)}
	aColsGru[1,Len(aHeaderGru)+1]:=.F.
	For _ni:=1 to Len(aHeaderGru)
		If IsHeadRec(aHeaderGru[_ni,2])
			aColsGru[Len(aColsGru),_ni] := 0
		ElseIf IsHeadAlias(aHeaderGru[_ni,2])
			aColsGru[Len(aColsGru),_ni] := "VOV"
		Else
			aColsGru[1,_ni]:=CriaVar(aHeaderGru[_ni,2])
		EndIf
	Next
	
EndIf

// Consultor
If Len( aColsCon ) == 0
	
	aColsCon:={Array(Len(aHeaderCon)+1)}
	aColsCon[1,Len(aHeaderCon)+1]:=.F.
	For _ni:=1 to Len(aHeaderCon)
		If IsHeadRec(aHeaderCon[_ni,2])
			aColsCon[Len(aColsCon),_ni] := 0
		ElseIf IsHeadAlias(aHeaderCon[_ni,2])
			aColsCon[Len(aColsCon),_ni] := "VOW"
		Else
			aColsCon[1,_ni]:=CriaVar(aHeaderCon[_ni,2])
		EndIf
	Next
	
EndIf

// Tipo de Servico
If Len( aColsTSrv ) == 0
	
	aColsTSrv:={Array(Len(aHeaderTSrv)+1)}
	aColsTSrv[1,Len(aHeaderTSrv)+1]:=.F.
	For _ni:=1 to Len(aHeaderTSrv)
		If IsHeadRec(aHeaderTSrv[_ni,2])
			aColsTSrv[Len(aColsTSrv),_ni] := 0
		ElseIf IsHeadAlias(aHeaderTSrv[_ni,2])
			aColsTSrv[Len(aColsTSrv),_ni] := "VOX"
		Else
			aColsTSrv[1,_ni]:=CriaVar(aHeaderTSrv[_ni,2])
		EndIf
	Next
	
EndIf

&& Departamento Garantia
If Len( aColsDepto ) == 0
	
	aColsDepto:={Array(Len(aHeaderDepto)+1)}
	aColsDepto[1,Len(aHeaderDepto)+1]:=.F.
	For _ni:=1 to Len(aHeaderDepto)
		If IsHeadRec(aHeaderDepto[_ni,2])
			aColsDepto[Len(aColsDepto),_ni] := 0
		ElseIf IsHeadAlias(aHeaderDepto[_ni,2])
			aColsDepto[Len(aColsDepto),_ni] := "VGD"
		Else
			aColsDepto[1,_ni]:=CriaVar(aHeaderDepto[_ni,2])
		EndIf
	Next
	
EndIf

If lExistVZF
	&& Valor da hora por cliente
	If Len( aColsVCli ) == 0
		aColsVCli:={Array(Len(aHeaderVCli)+1)}
		aColsVCli[1,Len(aHeaderVCli)+1]:=.F.
		For _ni:=1 to Len(aHeaderVCli)
			If IsHeadRec(aHeaderVCli[_ni,2])
				aColsVCli[Len(aColsVCli),_ni] := 0
			ElseIf IsHeadAlias(aHeaderVCli[_ni,2])
				aColsVCli[Len(aColsVCli),_ni] := "VZF"
			Else
				aColsVCli[1,_ni]:=CriaVar(aHeaderVCli[_ni,2])
			EndIf
		Next
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa a Modelo 3                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTitulo       :=STR0006
cAliasEnchoice:="VOI"
cAliasGetD    :="VOJ"
cLinOk        :="IIf(FS_VAL090(nOpcG),FG_OBRIGAT(),.f.)"
cTudOk        :="FS_SETOPTION()"
cFieldOk      :="FG_MemVar()"

DbSelectArea("VOI")

// Configura os tamanhos dos objetos
aObjects := {}
AAdd( aObjects, { 315, 050, .T., .T. } ) // Enchoice
AAdd( aObjects, { 315, 050, .T., .T. } ) // Folder
aInfo := {aSizeAut[1] , aSizeAut[2] , aSizeAut[3] , aSizeAut[4] , 2 , 2 }
aPosObj := MsObjSize (aInfo, aObjects, .t.)

DEFINE MSDIALOG oDlg1 TITLE cTitulo From aSizeAut[7],000 TO aSizeAut[6],aSizeAut[5] of oMainWnd PIXEL

oGetMGet:= MsMGet():New(cAliasEnchoice,0,nOpcE,,,,aCpoEnchoice,aPosObj[1],,3,,,oDlg1,,,.T.,.F.,)

SetEnch("")

oFolder := TFolder():New(aPosObj[2,1], aPosObj[2,2], {STR0007,STR0008,STR0009,STR0010,STR0014,IIf(lExistVZF,STR0015,"")}, {STR0007,STR0008,STR0009,STR0010,STR0014,IIf(lExistVZF,STR0015,"")}, oDlg1, , , , .t. , , aPosObj[2,4], aPosObj[2,3]-aPosObj[2,1] )

&& Verifica qual aheader tem mais colunas e seta o folder
Aadd(aSetFIni, { Len(aHeaderHis)  , 1 } )
Aadd(aSetFIni, { Len(aHeaderGru)  , 2 } )
Aadd(aSetFIni, { Len(aHeaderCon)  , 3 } )
Aadd(aSetFIni, { Len(aHeaderTSrv) , 4 } )
Aadd(aSetFIni, { Len(aHeaderDepto), 5 } )
If lExistVZF
	Aadd(aSetFIni, { Len(aHeaderVCli) , 6 } )
Else
	oFolder:adialogs[6]:lreadonly:=.t.	// Retirada a aba do VZF 29/07/2008 - Andre Luis Almeida //
	oFolder:adialogs[6]:lactive:=.f.	// Retirada a aba do VZF 29/07/2008 - Andre Luis Almeida //
EndIf
aSort(aSetFIni,,,{|x,y| x[1] < y[1]})

&& Inicializa o aheader que tiver mais colunas por ultimo.
For nGetCria:=1 to Len(aSetFIni)
	
	If aSetFIni[nGetCria,2] == 1
		
		FS_ABA(1)
		dbSelectArea("VOJ")
		oGetHis := MsGetDados():New(01,1,70,344,nOpcG,cLinOk,cTudOk,"",If(nOpcG > 2 .and. nOpcG < 5,.T.,.F.),,,,,cFieldOk,,,,oFolder:aDialogs[1])
		oGetHis:oBrowse:bChange := {|| FG_AALTER("VOJ",nLenHis,oGetHis) }
		oGetHis:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		
	ElseIf aSetFIni[nGetCria,2] == 2
		
		FS_ABA(2)
		dbSelectArea("VOV")
		oGetGru := MsGetDados():New(01,1,70,344,nOpcG,cLinOk,cTudOk,"",If(nOpcG > 2 .and. nOpcG < 5,.T.,.F.),,,,,cFieldOk,,,,oFolder:aDialogs[2])
		oGetGru:oBrowse:bChange := {|| FG_AALTER("VOV",nLenGru,oGetGru) }
		oGetGru:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		
	ElseIf aSetFIni[nGetCria,2] == 3
		
		FS_ABA(3)
		dbSelectArea("VOW")
		oGetCon := MsGetDados():New(01,1,70,344,nOpcG,cLinOk,cTudOk,"",If(nOpcG > 2 .and. nOpcG < 5,.T.,.F.),,,,,cFieldOk,,,,oFolder:aDialogs[3])
		oGetCon:oBrowse:bChange := {|| FS_LIMPCPO() .AND. FG_AALTER("VOW",nLenCon,oGetCon)  }     
		
		oGetCon:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		
	ElseIf aSetFIni[nGetCria,2] == 4
		
		FS_ABA(4)
		dbSelectArea("VOX")
		oGetTSrv := MsGetDados():New(01,1,70,344,nOpcG,cLinOk,cTudOk,"",If(nOpcG > 2 .and. nOpcG < 5,.T.,.F.),,,,,cFieldOk,,,,oFolder:aDialogs[4])
		oGetTSrv:oBrowse:bChange := {|| FG_AALTER("VOX",nLenTSrv,oGetTSrv) }
		oGetTSrv:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		
	ElseIf aSetFIni[nGetCria,2] == 5
		
		FS_ABA(5)
		dbSelectArea("VGD")
		oGetDepto := MsGetDados():New(01,1,70,344,nOpcG,cLinOk,cTudOk,"",If(nOpcG > 2 .and. nOpcG < 5,.T.,.F.),,,,,cFieldOk,,,,oFolder:aDialogs[5])
		oGetDepto:oBrowse:bChange := {|| FG_AALTER("VGD",nLenDepto,oGetDepto) }
		oGetDepto:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		
	ElseIf aSetFIni[nGetCria,2] == 6
		
		If lExistVZF
			FS_ABA(6)
			dbSelectArea("VZF")
			oGetVCli := MsGetDados():New(01,1,70,344,nOpcG,cLinOk,cTudOk,"",If(nOpcG > 2 .and. nOpcG < 5,.T.,.F.),,,,,cFieldOk,,,,oFolder:aDialogs[6])
			oGetVCli:oBrowse:bChange := {|| FG_AALTER("VZF",nLenVCli,oGetVCli) }
			oGetVCli:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		EndIf
		
	EndIf
	
Next

oFolder:bSetOption := {|| FS_SETOPTION(oFolder:nOption) }
oFolder:bChange    := {|| FS_ABA(oFolder:nOption) }

dbSelectArea("VOJ")

ACTIVATE MSDIALOG oDlg1 ON INIT ( EnchoiceBar(oDlg1,{|| if(obrigatorio(aGets,aTela).and.FS_SETOPTION().And.FS_OA090GRA(nOpc),oDlg1:End(),.f.) },{|| oDlg1:End() }) , oFolder:nOption := aSetFIni[Len(aSetFIni),2] )

DbSelectArea("VOI")
DbSetOrder(1)
DbSeek( xFilial() + M->VOI_TIPTEM )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_ABA    ºAutor  ³Fabio               º Data ³  08/10/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Controla abas                                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Oficina                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_ABA(nAba)

aCols   := {}
aHeader := {}

If nAba == 1
	
	aheader := Aclone( aHeaderHis )
	aCols   := Aclone( aColsHis )
	
	If Type("oGetHis") # "U" .And. Type("oGetGru") # "U" .And. Type("oGetCon") # "U" .And. Type("oGetTSrv") # "U" .And. Type("oGetVCli") # "U"
		oGetHis:oBrowse:Enable()
		oGetGru:oBrowse:Disable()
		oGetCon:oBrowse:Disable()
		oGetTSrv:oBrowse:Disable()
		oGetDepto:oBrowse:Disable()
		oGetVCli:oBrowse:Disable()
		n := oGetHis:oBrowse:nAt
		FG_AALTER("VOJ",nLenHis,oGetHis)
		oGetHis:oBrowse:Refresh()
	EndIf
	
ElseIf nAba == 2
	
	aheader := Aclone( aHeaderGru )
	aCols   := Aclone( aColsGru )
	
	If Type("oGetHis") # "U" .And. Type("oGetGru") # "U" .And. Type("oGetCon") # "U" .And. Type("oGetTSrv") # "U" .And. Type("oGetVCli") # "U"
		oGetHis:oBrowse:Disable()
		oGetGru:oBrowse:Enable()
		oGetCon:oBrowse:Disable()
		oGetTSrv:oBrowse:Disable()
		oGetDepto:oBrowse:Disable()
		oGetVCli:oBrowse:Disable()
		n := oGetGru:oBrowse:nAt
		FG_AALTER("VOV",nLenGru,oGetGru)
		oGetGru:oBrowse:Refresh()
	EndIf
	
ElseIf nAba == 3
	
	aheader := Aclone( aHeaderCon )
	aCols   := Aclone( aColsCon )
	
	If Type("oGetHis") # "U" .And. Type("oGetGru") # "U" .And. Type("oGetCon") # "U" .And. Type("oGetTSrv") # "U" .And. Type("oGetVCli") # "U"
		oGetHis:oBrowse:Disable()
		oGetGru:oBrowse:Disable()
		oGetCon:oBrowse:Enable()
		oGetTSrv:oBrowse:Disable()
		oGetDepto:oBrowse:Disable()
		oGetVCli:oBrowse:Disable()
		n := oGetCon:oBrowse:nAt
		FG_AALTER("VOW",nLenCon,oGetCon)
		oGetCon:oBrowse:Refresh()
	EndIf
	
ElseIf nAba == 4
	
	aheader := Aclone( aHeaderTSrv )
	aCols   := Aclone( aColsTSrv )
	
	If Type("oGetHis") # "U" .And. Type("oGetGru") # "U" .And. Type("oGetCon") # "U" .And. Type("oGetTSrv") # "U" .And. Type("oGetVCli") # "U"
		oGetHis:oBrowse:Disable()
		oGetGru:oBrowse:Disable()
		oGetCon:oBrowse:Disable()
		oGetTSrv:oBrowse:Enable()
		oGetDepto:oBrowse:Disable()
		oGetVCli:oBrowse:Disable()
		n := oGetTSrv:oBrowse:nAt
		FG_AALTER("VOX",nLenTSrv,oGetTSrv)
		oGetTSrv:oBrowse:Refresh()
	EndIf
	
ElseIf nAba == 5
	
	aheader := Aclone( aHeaderDepto )
	aCols   := Aclone( aColsDepto )
	
	If Type("oGetHis") # "U" .And. Type("oGetGru") # "U" .And. Type("oGetCon") # "U" .And. Type("oGetTSrv") # "U" .And. Type("oGetDepto") # "U" .And. Type("oGetVCli") # "U"
		oGetHis:oBrowse:Disable()
		oGetGru:oBrowse:Disable()
		oGetCon:oBrowse:Disable()
		oGetTSrv:oBrowse:Disable()
		oGetDepto:oBrowse:Enable()
		oGetVCli:oBrowse:Disable()
		n := oGetDepto:oBrowse:nAt
		FG_AALTER("VGD",nLenDepto,oGetDepto)
		oGetDepto:oBrowse:Refresh()
	EndIf
	
Else
	
	If lExistVZF
		aheader := Aclone( aHeaderVCli )
		aCols   := Aclone( aColsVCli )
		If Type("oGetHis") # "U" .And. Type("oGetGru") # "U" .And. Type("oGetCon") # "U" .And. Type("oGetTSrv") # "U" .And. Type("oGetDepto") # "U" .And. Type("oGetVCli") # "U" .And. Type("oGetVCli") # "U"
			oGetHis:oBrowse:Disable()
			oGetGru:oBrowse:Disable()
			oGetCon:oBrowse:Disable()
			oGetTSrv:oBrowse:Disable()
			oGetDepto:oBrowse:Disable()
			oGetVCli:oBrowse:Enable()
			n := oGetVCli:oBrowse:nAt
			FG_AALTER("VZF",nLenVCli,oGetVCli)
			oGetVCli:oBrowse:Refresh()
		EndIf
	EndIf
	
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_SETOPTIºAutor  ³Valdir              º Data ³  17/10/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida mudanca de aba                                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Oficina                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_SETOPTION(nAba)

Local nColuna := 0
Default nAba := oFolder:nOption
&& Verifica caso tenha sido digitado algum conteudo na linha se todo os campos obrigatorios foram informados
For nColuna := 1 to Len(aHeader)

	If !Empty(aCols[n,nColuna]) .and. !("_WT"$aHeader[nColuna,2])
		
		If !FG_OBRIGAT()
			Return(.f.)
		Else
			Exit
		EndIf
		
	EndIf
	
Next

If nAba == 1
	aHeaderHis := Aclone( aHeader )
	aColsHis   := Aclone( aCols )
ElseIf nAba == 2
	aheaderGru := Aclone( aHeader )
	aColsGru   := Aclone( aCols )
ElseIf nAba == 3
	aheaderCon := Aclone( aHeader )
	aColsCon   := Aclone( aCols )
	
ElseIf nAba == 4
	
	aheaderTSrv := Aclone( aHeader )
	aColsTSrv   := Aclone( aCols )
	
ElseIf nAba == 5
	
	aheaderDepto := Aclone( aHeader )
	aColsDepto   := Aclone( aCols )
	
Else
	
	aheaderVCli := Aclone( aHeader )
	aColsVCli   := Aclone( aCols )
	
EndIf

Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_OA090GRºAutor  ³Fabio               º Data ³  08/24/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava tipo de Tempo                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Oficina                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_OA090GRA(nOpc)
Local lRetorno := .f.
Private lMsHelpAuto , lMsErroAuto ,lMsFinalAuto := .f.

If !FS_VALGRAOA090( nOpc , .t. )
	
	Return( .f. )
	
EndIf

lMsHelpAuto := .t.
lMsErroAuto := .f.

Begin Transaction

lRetorno := FS_VALGRAOA090( nOpc )

End Transaction

If !lRetorno
	MostraErro()
EndIf
lMsHelpAuto := .f.


Return( lRetorno )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_VALGRAOA090ºAutor  ³Fabio               º Data ³  08/24/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida gravacao                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Oficina                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_VALGRAOA090( nOpc , lValid )

Local lRet := .t. , i := 0 , aVetValid := {}
Private lMsHelpAuto

lValid := If( lValid == NIL , .f. , lValid )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executar processamento                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc # 2
	
	If !FS_SETOPTION(oFolder:nOption)
		
		Return(.f.)
		
	EndIf
	
	If !lValid
		lMsHelpAuto := .t.
	EndIf
	DbSelectArea("VOI")
	DbSetOrder(1)
	DbSeek( xFilial() + M->VOI_TIPTEM )
	
	// Grava arquivo pai
	If nOpc == 3 .or. nOpc == 4
		
		If !lValid
			
			DbSelectArea("VOI")
			
			If !RecLock("VOI", !Found() )
				Help("  ",1,"REGNLOCK")
				lRet := .f.
				DisarmTransaction()
				Break
			EndIf
			
			FG_GRAVAR("VOI")
			MsUnlock()
			
		EndIf
		
	EndIf
	
	// grava arquivo filho Historico
	If !lValid
		
		For i:=1 to len(aColsHis)
			
			DbSelectArea("VOJ")
			DbSetOrder(1)
//			DbSeek(xFilial("VOJ")+VOI->VOI_TIPTEM+dtos(aColsHis[I,FG_POSVAR("VOJ_DATVIG","aHeaderHis")])+aColsHis[I,FG_POSVAR("VOJ_HORVIG","aHeaderHis")])
			DbSeek(xFilial("VOJ")+VOI->VOI_TIPTEM+dtos(aColsHis[I,FG_POSVAR("VOJ_DATVIG","aHeaderHis")]) )
			
			If (nOpc == 3 .or. nOpc == 4) .And. !aColsHis[i,len(aColsHis[i])] .and. !Empty(aColsHis[I,FG_POSVAR("VOJ_DATVIG","aHeaderHis")])
				
				dbSelectArea("VOJ")
				If !RecLock("VOJ", !Found() )
					Help("  ",1,"REGNLOCK")
					lRet := .f.
					DisarmTransaction()
					Break
				EndIf
				
				FG_GRAVAR("VOJ",aColsHis,aHeaderHis,i)
				VOJ->VOJ_FILIAL := xFilial("VOJ")
				VOJ->VOJ_TIPTEM := M->VOI_TIPTEM
				MsUnlock()
				
				DbSelectArea("VOI")
				If !RecLock("VOI",.F.)
					Help("  ",1,"REGNLOCK")
					lRet := .f.
					DisarmTransaction()
					Break
				EndIf
				
				VOI->VOI_FILIAL := xFilial("VOI")
				VOI->VOI_DATVIG := aColsHis[I,FG_POSVAR("VOJ_DATVIG","aHeaderHis")]
//				VOI->VOI_HORVIG := aColsHis[I,FG_POSVAR("VOJ_HORVIG","aHeaderHis")]
				VOI->VOI_VALHOR := aColsHis[I,FG_POSVAR("VOJ_VALHOR","aHeaderHis")]
				MsUnlock()
				
			ElseIf Found() .and. nLenHis>=i
				
				// Deleta
				If !RecLock("VOJ",.F.,.T.)
					Help("  ",1,"REGNLOCK")
					lRet := .f.
					DisarmTransaction()
					Break
				EndIf
				
				dbdelete()
				MsUnlock()
				WriteSx2("VOJ")
				
			EndIf
			
		Next
		
		// grava arquivo filho Grupo
		For i:=1 to len(aColsGru)
			
			DbSelectArea("VOV")
			DbSetOrder(2)
			DbSeek( xFilial("VOV") + VOI->VOI_TIPTEM + aColsGru[i, FG_POSVAR("VOV_GRUITE","aHeaderGru") ])
			
			If (nOpc == 3 .or. nOpc == 4) .And. !aColsGru[i,len(aColsGru[i])] .and. !Empty(aColsGru[i, FG_POSVAR("VOV_GRUITE","aHeaderGru")])
				
				dbSelectArea("VOV")
				If !RecLock("VOV", !Found() )
					Help("  ",1,"REGNLOCK")
					lRet := .f.
					DisarmTransaction()
					Break
				EndIf
				
				FG_GRAVAR("VOV",aColsGru,aHeaderGru,i)
				VOV->VOV_FILIAL := xFilial("VOV")
				VOV->VOV_TIPTEM := M->VOI_TIPTEM
				MsUnlock()
				
			ElseIf Found() .and. nLenGru>=i
				
				// Deleta
				If !RecLock("VOV",.F.,.T.)
					Help("  ",1,"REGNLOCK")
					lRet := .f.
					DisarmTransaction()
					Break
				EndIf
				
				dbdelete()
				MsUnlock()
				WriteSx2("VOV")
				
			EndIf
			
		Next
		
		// grava arquivo filho Consultor
		For i:=1 to len(aColsCon)
			
			DbSelectArea("VOW")
			DbSetOrder(2)
			DbSeek( xFilial("VOW") + VOI->VOI_TIPTEM + aColsCon[I,FG_POSVAR("VOW_CODPRO","aHeaderCon")]  )
			
			If (nOpc == 3 .or. nOpc == 4) .And. !aColsCon[i,len(aColsCon[i])] .and. !Empty(aColsCon[I,FG_POSVAR("VOW_CODPRO","aHeaderCon")])
				
				dbSelectArea("VOW")
				If !RecLock("VOW", !Found() )
					Help("  ",1,"REGNLOCK")
					lRet := .f.
					DisarmTransaction()
					Break
				EndIf
				
				FG_GRAVAR("VOW",aColsCon,aHeaderCon,i)
				VOW->VOW_FILIAL := xFilial("VOW")
				VOW->VOW_TIPTEM := M->VOI_TIPTEM
				MsUnlock()
				
			ElseIf Found() .and. nLenCon>=i
				
				// Deleta
				If !RecLock("VOW",.F.,.T.)
					Help("  ",1,"REGNLOCK")
					lRet := .f.
					DisarmTransaction()
					Break
				EndIf
				
				dbdelete()
				MsUnlock()
				WriteSx2("VOW")
				
			EndIf
			
		Next
		
		// grava arquivo filho Consultor
		For i:=1 to len(aColsTSrv)
			
			DbSelectArea("VOX")
			DbSetOrder(2)
			DbSeek( xFilial("VOX") + VOI->VOI_TIPTEM + aColsTSrv[I,FG_POSVAR("VOX_TIPSER","aHeaderTSrv")]  )
			
			If (nOpc == 3 .or. nOpc == 4) .And. !aColsTSrv[i,len(aColsTSrv[i])] .and. !Empty(aColsTSrv[I,FG_POSVAR("VOX_TIPSER","aHeaderTSrv")])
				
				dbSelectArea("VOX")
				If !RecLock("VOX", !Found() )
					Help("  ",1,"REGNLOCK")
					lRet := .f.
					DisarmTransaction()
					Break
				EndIf
				
				FG_GRAVAR("VOX",aColsTSrv,aHeaderTSrv,i)
				VOX->VOX_FILIAL := xFilial("VOX")
				VOX->VOX_TIPTEM := M->VOI_TIPTEM
				MsUnlock()
				
			ElseIf Found() .and. nLenTSrv>=i
				
				// Deleta
				If !RecLock("VOX",.F.,.T.)
					Help("  ",1,"REGNLOCK")
					lRet := .f.
					DisarmTransaction()
					Break
				EndIf
				
				dbdelete()
				MsUnlock()
				WriteSx2("VOX")
				
			EndIf
			
		Next
		
		&& grava arquivo filho Departamento
		For i:=1 to len(aColsDepto)
			
			DbSelectArea("VGD")
			DbSetOrder(1)
			DbSeek( xFilial("VGD") + VOI->VOI_TIPTEM + aColsDepto[I,FG_POSVAR("VGD_DEPGAR","aHeaderDepto")] + aColsDepto[I,FG_POSVAR("VGD_TIPOPE","aHeaderDepto")] )
			
			If (nOpc == 3 .or. nOpc == 4) .And. !aColsDepto[i,len(aColsDepto[i])]
				
				dbSelectArea("VGD")
				If !RecLock("VGD", !Found() )
					Help("  ",1,"REGNLOCK")
					lRet := .f.
					DisarmTransaction()
					Break
				EndIf
				
				FG_GRAVAR("VGD",aColsDepto,aHeaderDepto,i)
				VGD->VGD_FILIAL := xFilial("VGD")
				VGD->VGD_TIPTEM := M->VOI_TIPTEM
				MsUnlock()
				
			ElseIf Found() .and. nLenDepto>=i
				
				&& Deleta
				If !RecLock("VGD",.F.,.T.)
					Help("  ",1,"REGNLOCK")
					lRet := .f.
					DisarmTransaction()
					Break
				EndIf
				
				dbdelete()
				MsUnlock()
				WriteSx2("VGD")
				
			EndIf
			
		Next
		
		If lExistVZF
			// Mante forma de gravacao antes da criacao do campo VZF_DATVIG
			If !lVZFDatVig
				&& grava arquivo filho Valor de hora por cliente
				For i:=1 to len(aColsVCli)
					DbSelectArea("VZF")
					DbSetOrder(1)
					DbSeek( xFilial("VZF") + VOI->VOI_TIPTEM + aColsVCli[I,FG_POSVAR("VZF_TIPSER","aHeaderVCli")] + aColsVCli[I,FG_POSVAR("VZF_CODCLI","aHeaderVCli")] + aColsVCli[I,FG_POSVAR("VZF_LOJCLI","aHeaderVCli")] )
					If (nOpc == 3 .or. nOpc == 4) .And. !aColsVCli[i,len(aColsVCli[i])]
						dbSelectArea("VZF")
						If !RecLock("VZF", !Found() )
							Help("  ",1,"REGNLOCK")
							lRet := .f.
							DisarmTransaction()
							Break
						EndIf
						FG_GRAVAR("VZF",aColsVCli,aHeaderVCli,i)
						VZF->VZF_FILIAL := xFilial("VZF")
						VZF->VZF_TIPTEM := M->VOI_TIPTEM
						MsUnlock()
					ElseIf Found() .and. nLenVCli>=i
						&& Deleta
						If !RecLock("VZF",.F.,.T.)
							Help("  ",1,"REGNLOCK")
							lRet := .f.
							DisarmTransaction()
							Break
						EndIf
						dbdelete()
						MsUnlock()
					EndIf
				Next
			Else
				// Grava arquivo de valor de hora por cliente/tipo de servico 
				If (nOpc == 3 .or. nOpc == 4)
				
					dbSelectArea("VZF")
					For i := 1 to Len(aColsVCli)
					
						// Registro foi deletado ...
						If aColsVCli[i,Len(aColsVCli[1])] .and. aColsVCli[i,nPosRecV] <> 0
							VZF->(dbGoTo(aColsVCli[i,nPosRecV]))
							If !RecLock("VZF",.F.,.T.)
								Help("  ",1,"REGNLOCK")
								lRet := .f.
								DisarmTransaction()
								Break
							EndIf
							VZF->(dbdelete())
							VZF->(MsUnlock())
						EndIf
						//
						
						If !aColsVCli[i,Len(aColsVCli[i])]
						
							// Linha em Branco ...
							If Empty(aColsVCli[I,FG_POSVAR("VZF_TIPSER","aHeaderVCli")]) .AND. Empty(aColsVCli[I,FG_POSVAR("VZF_CODCLI","aHeaderVCli")])
								Loop
							EndIf
							//
							
							// Registro alterado ...
							If aColsVCli[i,nPosRecV] <> 0
								VZF->(dbGoTo(aColsVCli[i,nPosRecV]))
								If !RecLock("VZF",.F.,.T.)
									Help("  ",1,"REGNLOCK")
									lRet := .f.
									DisarmTransaction()
									Break
								EndIf
							// Registro Novo ...
							Else
								RecLock("VZF",.t.)
								VZF->VZF_FILIAL := xFilial("VZF")
								VZF->VZF_TIPTEM := M->VOI_TIPTEM
							EndIf
							//
							FG_GRAVAR("VZF",aColsVCli,aHeaderVCli,i)
						EndIf
						
					Next i
				EndIf
			EndIf
		EndIf
		
	EndIf
	
	&& exclui arquivo pai
	DbSelectArea("VOI")
	
	If !(nOpc == 3 .or. nOpc == 4) .And. Found()
		
		If lValid
			
			aVetValid := {}
			Aadd(aVetValid, { "VE4" , "VE4_TEMINT" , VOI->VOI_TIPTEM  , NIL } )
			Aadd(aVetValid, { "VE6" , "VE6_TIPTEM" , VOI->VOI_TIPTEM  , NIL } )
			Aadd(aVetValid, { "VEK" , "VEK_TIPTEM" , VOI->VOI_TIPTEM  , NIL } )
			Aadd(aVetValid, { "VFB" , "VFB_TIPTEM" , VOI->VOI_TIPTEM  , NIL } )
			Aadd(aVetValid, { "VO3" , 4 , VOI->VOI_TIPTEM  , NIL } )
			Aadd(aVetValid, { "VO4" , 6 , VOI->VOI_TIPTEM  , NIL } )
			//         Aadd(aVetValid, { "VOV" , "VOV_TIPTEM" , VOI->VOI_TIPTEM  , NIL } )
			//         Aadd(aVetValid, { "VOW" , "VOW_TIPTEM" , VOI->VOI_TIPTEM  , NIL } )
			//         Aadd(aVetValid, { "VOX" , "VOX_TIPTEM" , VOI->VOI_TIPTEM  , NIL } )
			Aadd(aVetValid, { "VS1" , "VS1_TIPTEM" , VOI->VOI_TIPTEM  , NIL } )
			Aadd(aVetValid, { "VSL" , "VSL_TIPTEM" , VOI->VOI_TIPTEM  , NIL } )
			
			If !FG_DELETA(aVetValid)
				Return .f.
			EndIf
			
		Else
			
			// Deleta
			If !RecLock("VOI",.F.,.T.)
				Help("  ",1,"REGNLOCK")
				lRet := .f.
				DisarmTransaction()
				Break
			EndIf
			
			dbdelete()
			MsUnlock()
			WriteSx2("VOI")
			
		EndIf
		
	EndIf
	
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FS_VAL090³ Autor ³  Fabio                ³ Data ³ 07/11/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Oficina                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function FS_VAL090(nOpc)

Local nValLin:=0 , cArq:="" , cCpoChv:="", bChvAcols := ""

FG_MEMVAR()

If !aCols[n,Len(aCols[n])]
	
	If oFolder:nOption == 1
		
//		cArq	   :="VOJ"
//		cCpoChv  :="Dtos(M->VOJ_DATVIG)+M->VOJ_HORVIG"
//		bChvAcols:= {|| Dtos(aCols[nValLin,FG_POSVAR("VOJ_DATVIG")])+aCols[nValLin,FG_POSVAR("VOJ_HORVIG")] }
		cArq	   :="VOJ"
		cCpoChv  :="Dtos(M->VOJ_DATVIG)"
		bChvAcols:= {|| Dtos(aCols[nValLin,FG_POSVAR("VOJ_DATVIG")] ) }
		
	ElseIf oFolder:nOption == 2
		
		cArq	   :="VOV"
		cCpoChv  :="M->VOV_GRUITE"
		bChvAcols:= {|| aCols[nValLin,FG_POSVAR("VOV_GRUITE")] }
		
	ElseIf oFolder:nOption == 3
		
		cArq	   :="VOW"
		cCpoChv  :="M->VOW_CODPRO"
		bChvAcols:= {|| aCols[nValLin,FG_POSVAR("VOW_CODPRO")] }
		
	ElseIf oFolder:nOption == 4
		
		cArq	   :="VOX"
		cCpoChv  :="M->VOX_TIPSER"
		bChvAcols:= {|| aCols[nValLin,FG_POSVAR("VOX_TIPSER")] }
		
	ElseIf oFolder:nOption == 5
		
		cArq	   :="VGD"
		cCpoChv  :="M->VGD_DEPGAR+M->VGD_TIPOPE"
		bChvAcols:= {|| aCols[nValLin,FG_POSVAR("VGD_DEPGAR")]+aCols[nValLin,FG_POSVAR("VGD_TIPOPE")] }
		
	ElseIf oFolder:nOption == 6
		
		If lExistVZF
			If !lVZFDatVig
				cArq	   :="VZF"
				cCpoChv  :="M->VZF_TIPSER+M->VZF_CODCLI+M->VZF_LOJCLI"
				bChvAcols:= {|| aCols[nValLin,FG_POSVAR("VZF_TIPSER")]+aCols[nValLin,FG_POSVAR("VZF_CODCLI")]+aCols[nValLin,FG_POSVAR("VZF_LOJCLI")] }
			Else
				cArq	   :="VZF"
				cCpoChv  :="DtoS(M->VZF_DATVIG)+M->VZF_TIPSER+M->VZF_CODCLI+M->VZF_LOJCLI"
				bChvAcols:= {|| DtoS(aCols[nValLin,FG_POSVAR("VZF_DATVIG")])+aCols[nValLin,FG_POSVAR("VZF_TIPSER")]+aCols[nValLin,FG_POSVAR("VZF_CODCLI")]+aCols[nValLin,FG_POSVAR("VZF_LOJCLI")] }
			EndIf
		EndIf
		
	EndIf
	
	If nOpc==3 .And. !ExistChav(cArq,M->VOI_TIPTEM+&(cCpoChv))
		
		Return(.f.)
		
	EndIf
	
	For nValLin:=1 to Len(aCols)
		
		If !aCols[nValLin,Len(aCols[nValLin])] .and. nValLin#n ;
			.And. Eval(bChvAcols) == &(cCpoChv)
			
			Help("  ",1,"EXISTCHAV")
			Return(.f.)
			
		EndIf
		
		If oFolder:nOption==1 .and. nValLin<n .and. n>nLenHis ;
			.and. Dtos(M->VOJ_DATVIG) <= Dtos(aCols[nValLin,FG_POSVAR("VOJ_DATVIG")])
			
			Help("  ",1,"INFDATFUT")
			Return(.f.)
			
		EndIf
		
	Next
	
EndIf

Return( .t. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_TIPSEG ºAutor  ³Fabio               º Data ³  07/16/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida tempo de franquia                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Oficina                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_TIPSEG( lMensagem )
Local aArea := {} , cSele := Alias()

Default lMensagem := .t.

aArea := sGetArea(aArea , Alias())

If lMensagem
	
	DbSelectArea("VOI")
	DbSetOrder(1)
	If !DbSeek( xFilial("VOI") + M->VOI_TIPFRA )
		
		Help("  ",1,"REGNOIS" )
		
		// Volta posicoes originais
		sRestArea(aArea)
		DbSelectArea(cSele)
		
		Return( .f. )
		
	EndIf
	
EndIf

If VOI->VOI_SEGURO # "2"
	
	// Volta posicoes originais
	sRestArea(aArea)
	DbSelectArea(cSele)
	
	Return( .f. )
	
EndIf

// Volta posicoes originais
sRestArea(aArea)
DbSelectArea(cSele)

Return( .t. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MenuDef		ºAutor  ³Fabio               º Data ³  08/24/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Menu				                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Oficina                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()
Local aRotina := { { STR0001 ,"AxPesqui", 0 , 1} ,;  		//Pesquisar
{ STR0002 ,"TIPTMP", 0 , 2},; 	//Visualizar
{ STR0003 ,"TIPTMP", 0 , 3},; 	//Incluir
{ STR0004 ,"TIPTMP", 0 , 4} ,; 	//Alterar
{ STR0005 ,"TIPTMP", 0 , 5} }  	//Excluir
Return aRotina

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FS_ORDX3 ³ Autor ³Rafael Goncalves       ³ Data ³10/12/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para alterar a ordem do campo VOI_SITTPO            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_ORDX3()

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VOI_SITTPO")
	If alltrim(SX3->X3_ORDEM) == '22'
		RecLock("SX3",.f.)
		SX3->X3_ORDEM := '20'
		MsUnLock()
	EndIf
EndIF
If DbSeek("VOI_DEPINT")
	If alltrim(SX3->X3_ORDEM) == '20'
		RecLock("SX3",.f.)
		SX3->X3_ORDEM := '22'
		MsUnLock()
	EndIf
EndIF

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ OA090VLDGR ³ Autor ³ Rubens Takahashi    ³ Data ³10/12/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para atualizar VAR utilizada na Consulta Padrao     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OA090VLDGR()
cGruIte := M->VOI_GRUITE
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OA090PCLI ³ Autor ³ Thiago			    ³ Data ³25/04/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para posicinar no cliente.					      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OA090PCLI(cReadVar)

Default cReadVar := ReadVar()

SA1->(dbSetOrder(1))
If !lVZFDatVig
	SA1->(dbSeek(xFilial("SA1")+M->VZF_CODCLI+aCols[N,FG_POSVAR("VZF_LOJCLI","aHeader")]))
	M->VZF_NOMCLI := SA1->A1_NOME
	aCols[N,FG_POSVAR("VZF_NOMCLI","aHeader")] := M->VZF_NOMCLI
Else
	SA1->(dbSetOrder(1))
	Do Case
	Case cReadVar == "M->VZF_CODCLI"
		If !SA1->(dbSeek(xFilial("SA1")+M->VZF_CODCLI))
			Return .f.
		EndIf
		aCols[n, FG_POSVAR("VZF_LOJCLI","aHeader")] := M->VZF_LOJCLI := Space(TamSX3("VZF_LOJCLI")[1])
		aCols[n, FG_POSVAR("VZF_NOMCLI","aHeader")] := M->VZF_NOMCLI := Space(TamSX3("VZF_NOMCLI")[1])
	Case cReadVar == "M->VZF_LOJCLI"
		If !SA1->(dbSeek(xFilial("SA1")+M->VZF_CODCLI+M->VZF_LOJCLI))
			Return .f.
		EndIf
		aCols[n, FG_POSVAR("VZF_NOMCLI","aHeader")] := M->VZF_NOMCLI := SA1->A1_NOME
	EndCase
EndIf
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OA090FDEM ³ Autor ³ Thiago			    ³ Data ³25/04/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao de funcionario demitidos.					      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OA090FDEM()                                          
dbSelectArea("VAI")
dbSetOrder(1)
dbSeek(xFilial("VAI")+M->VOW_CODPRO)
if !Empty(VAI->VAI_DATDEM)
	MsgInfo(STR0016,STR0017)
    Return(.f.)
Endif

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FS_LIMPCPO ³ Autor ³ Thiago			   		 ³ Data ³17/05/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Limpo descricao do acols quandadmino o codigo nao estiver preenchido.³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_LIMPCPO()

if Altera       
	if FG_POSVAR("VOW_CODPRO","aHeader") > 0
		if Empty(aCols[n,FG_POSVAR("VOW_CODPRO","aHeader")]) .and. !Empty(aCols[n,FG_POSVAR("VOW_NOMPRO","aHeader")])
			aCols[n,FG_POSVAR("VOW_NOMPRO","aHeader")] := ""
		Endif
	Endif		
	oGetCon:oBrowse:Refresh()
Endif
	
Return(.t.)
