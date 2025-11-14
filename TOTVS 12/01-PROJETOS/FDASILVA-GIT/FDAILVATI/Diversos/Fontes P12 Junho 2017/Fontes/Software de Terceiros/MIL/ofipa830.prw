#include "Protheus.ch"
#include "Ofipa830.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³OFIPA830  ³ Autor ³ Andre                 ³ Data ³ 30/01/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Cadastro das Formas de Desconto Permitidas                  |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Siga Veiculos                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIPA830

Private cCadastro := OemToAnsi(STR0001)                      //###"Formas de Descontos"
Private aRotina := MenuDef()

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VEM_NOMCLI")
	RecLock("SX3",.F.)
  	SX3->X3_INIBRW  := 'Posicione("SA1",1,xFilial("SA1")+VEM->VEM_CODCLI+VEM->VEM_LOJA,"A1_NOME")'
  	SX3->X3_VISUAL  := 'V'
  	SX3->X3_CONTEXT := 'V'
  	SX3->X3_RELACAO := 'If(!INCLUI,Posicione("SA1",1,xFilial("SA1")+VEM->VEM_CODCLI+VEM->VEM_LOJA,"A1_NOME"),"")'
  	MsUnLock()
EndIf

mBrowse( 6, 1,22,75,"VEM")

Return


Function OFI830(cAlias,nReg,nOpc)

Local cTitle := STR0001 //###"Formas de Descontos"
Local aTitles:= {STR0007,STR0008,STR0009,STR0010,STR0011,STR0012} //###"1-Promocao"###"2-CAI"###"3-Grupo Peca"###"4-Grupo Desconto"###"5-Clas.Financ"###"6-Modelo Veiculo"
Local bCampo := { |nCPO| Field(nCPO) }
Local nAba   := 0
Local nCntFor:= 0
Local i      := 0
Local _ni    := 0

Private aTELA[0][0],aGETS[0]
Private oMsGet1, oMsGet2, oMsGet3, oMsGet4, oMsGet5, oMsGet6, oFolder
Private aHeader
Private aCols, nOpcX := nOpc
Private n1 := n2 := n3 := n4 := n5 := 1
Private cGruite  := Space(4)
Private aHeader1 := {}
Private aHeader2 := {}
Private aHeader3 := {}
Private aHeader4 := {}
Private aHeader5 := {}
Private aCols1   := {}
Private aCols2   := {}
Private aCols3   := {}
Private aCols4   := {}
Private aCols5   := {}

//--------------------------------------------------------------//
// Opcoes de acesso para a Modelo 3                             //
//--------------------------------------------------------------//
Do Case
	Case nOpc == 3 && Incluir
		nOpcE:=3
		nOpcG:=3
	Case nOpc == 4 && Alterar
		nOpcE:=4
		nOpcG:=4
	Case nOpc == 2 && Visualizar
		nOpcE:=2
		nOpcG:=2
	Otherwise
		nOpcE:=5
		nOpcG:=5
EndCase

RegToMemory("VEM",.t.)
aCpoEnchoice := {}
DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("VEM")
While !Eof().and.(x3_arquivo=="VEM")
	If X3USO(x3_usado).and.cNivel>=x3_nivel
		AADD(aCpoEnchoice,x3_campo)
	Endif
	&("M->"+Alltrim(x3_campo) ) := CriaVar(x3_campo)
	DbSkip()
End
If !(Inclui)
	DbSelectArea("VEM")
	For nCntFor := 1 TO FCount()
		M->&(EVAL(bCampo,nCntFor)) := FieldGet(nCntFor)
	Next
Endif

nUsado1  := 0
nUsado2  := 0
nUsado3  := 0
nUsado4  := 0
nUsado5  := 0

For i:=1 to 5
	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek("VEN")
	While !Eof().And.(x3_arquivo=="VEN")
		If X3USO(x3_usado).And.cNivel>=x3_nivel
			if i == 1     //VEN_GRUITE + VEN_CODITE
				if Alltrim(X3_CAMPO) $ [VEN_CENCUS/VEN_CODMAR/VEN_CODCAI/VEN_GRUPEC/VEN_GRUDES/VEN_CLAFIN/VEN_MODVEI]
					DbSkip()
					Loop
				Endif
			Elseif i == 2 //VEN_CODCAI
				if Alltrim(X3_CAMPO) $ [VEN_CENCUS/VEN_CODMAR/VEN_GRUPEC/VEN_GRUDES/VEN_CLAFIN/VEN_GRUITE/VEN_CODITE/VEN_MODVEI/VEN_QTDITE/VEN_PERQTD/VEN_ITEDES/VEN_ITEPER/VEN_PROMOCAO/VEN_GRUKIT/VEN_CODKIT]
					DbSkip()
					Loop
				Endif
			Elseif i == 3 //VEN_GRUPEC
				if Alltrim(X3_CAMPO) $ [VEN_CENCUS/VEN_CODMAR/VEN_CODCAI/VEN_GRUDES/VEN_CLAFIN/VEN_GRUITE/VEN_CODITE/VEN_MODVEI/VEN_QTDITE/VEN_PERQTD/VEN_ITEDES/VEN_ITEPER/VEN_PROMOCAO/VEN_GRUKIT/VEN_CODKIT]
					DbSkip()
					Loop
				Endif
			Elseif i == 4 //VEN_GRUDES
				if Alltrim(X3_CAMPO) $ [VEN_CENCUS/VEN_CODMAR/VEN_CODCAI/VEN_GRUPEC/VEN_CLAFIN/VEN_GRUITE/VEN_CODITE/VEN_MODVEI/VEN_QTDITE/VEN_PERQTD/VEN_ITEDES/VEN_ITEPER/VEN_PROMOCAO/VEN_GRUKIT/VEN_CODKIT]
					DbSkip()
					Loop
				Endif
			Elseif i == 5 //VEN_CLAFIN
				if Alltrim(X3_CAMPO) $ [VEN_CENCUS/VEN_CODMAR/VEN_CODCAI/VEN_GRUPEC/VEN_GRUDES/VEN_GRUITE/VEN_CODITE/VEN_MODVEI/VEN_QTDITE/VEN_PERQTD/VEN_ITEDES/VEN_ITEPER/VEN_PROMOCAO/VEN_GRUKIT/VEN_CODKIT]
					DbSkip()
					Loop
				Endif
			Endif
			
			Aadd(&("aHeader"+Str(i,1)),{ TRIM(X3Titulo()), x3_campo, x3_picture,;
			x3_tamanho, x3_decimal,x3_valid,;
			x3_usado, x3_tipo, x3_arquivo, x3_context, x3_relacao, x3_reserv } )
			
			&("M->"+x3_campo) := CriaVar(x3_campo)
			&("nUsado"+str(i,1)) := &("nUsado"+str(i,1)) + 1
			
			wVar := "M->"+x3_campo
			&wVar := CriaVar(x3_campo)
			
		Endif
		DbSkip()
	Enddo
Next

// Inclui coluna de registro atraves de funcao generica
dbSelectArea("VEN")
ADHeadRec("VEN",aHeader1)
ADHeadRec("VEN",aHeader2)
ADHeadRec("VEN",aHeader3)
ADHeadRec("VEN",aHeader4)
ADHeadRec("VEN",aHeader5)

aCols1 := {}
aCols2 := {}
aCols3 := {}
aCols4 := {}
aCols5 := {}

For i:=1 to 5 // 6
	nUsado := &("nUsado"+str(i,1))
	aHeader:= &("aHeader"+str(i,1))
	&("aCols"+Str(i,1)) :={Array( Len(&( "aHeader"+Str(i,1) )) +1)}
	&("aCols"+Str(i,1))[1, Len(&( "aHeader"+Str(i,1) )) +1]:=.F.
	For _ni:=1 to Len(&( "aHeader"+Str(i,1) ))

		&& verifica se e a coluna de controle do walk-thru
		If IsHeadRec( &( "aHeader"+Str(i,1) )[_ni,2] )
			&("aCols"+Str(i,1))[Len( &("aCols"+Str(i,1)) ),_ni] := 0
		ElseIf IsHeadAlias( &( "aHeader"+Str(i,1) )[_ni,2] )
			&("aCols"+Str(i,1))[Len( &("aCols"+Str(i,1)) ),_ni] := "VEN"
		Else
		
			&("aCols"+Str(i,1))[1,_ni] := CriaVar( &( "aHeader"+Str(i,1) )[_ni,2] )
			
		EndIf	
		
	Next
Next

if !Inclui
	DbSelectArea("VEN")
	DbSetOrder(1)
	DbSeek( xFilial("VEN") + M->VEM_CODMAR + M->VEM_CENCUS )
	While !Eof() .And. VEN->VEN_FILIAL == xFilial("VEN") .And. VEN->VEN_CODMAR == M->VEM_CODMAR .And. VEN->VEN_CENCUS == M->VEM_CENCUS
		For i:=1 to 5 // 6
			if i == 1
				if Empty(VEN->VEN_GRUITE) .or. Empty(VEN->VEN_CODITE)
					Loop
				Endif
			Elseif i == 2
				if Empty(VEN->VEN_CODCAI)
					Loop
				Endif
			Elseif i == 3
				if Empty(VEN->VEN_GRUPEC)
					Loop
				Endif
			Elseif i == 4
				if Empty(VEN->VEN_GRUDES)
					Loop
				Endif
			Elseif i == 5
				if Empty(VEN->VEN_CLAFIN)
					DbSelectArea("VEN")   // <<--
					DbSkip()              // <<--
					Loop
				Endif
			Endif
			
			if !Empty(&("aCols"+str(i,1))[1,1])
				AADD(&("aCols"+str(i,1)),Array(Len(&("aHeader"+str(i,1)))+1))
			Endif
			
			For _ni:=1 to Len(&("aHeader"+str(i,1)))

				&& verifica se e a coluna de controle do walk-thru
				If IsHeadRec( &( "aHeader"+Str(i,1) )[_ni,2] )
					&("aCols"+Str(i,1))[Len( &("aCols"+Str(i,1)) ),_ni] := VEN->(Recno())
				ElseIf IsHeadAlias( &( "aHeader"+Str(i,1) )[_ni,2] )
					&("aCols"+Str(i,1))[Len( &("aCols"+Str(i,1)) ),_ni] := "VEN"
				Else
	
					&("aCols"+str(i,1))[Len(&("aCols"+str(i,1))),_ni]:=If(&("aHeader"+str(i,1))[_ni,10] # "V",FieldGet(FieldPos(&("aHeader"+str(i,1))[_ni,2])),CriaVar(&("aHeader"+str(i,1))[_ni,2]))

				EndIf   

			Next
			
			&("aCols"+str(i,1))[Len(&("aCols"+str(i,1))),Len(&("aHeader"+str(i,1)))+1]:=.F.
			
			if i == 5 // 6
				DbSelectArea("VEN")
				DbSkip()
			Endif
		Next
	EndDo
Endif

cLinOk   := "FG_OBRIGAT() .and. PA830LINOK()"
cTudOk   := "PA830TUDOK"
cFieldOk := "FG_MEMVAR(), FS_VERITE(), FG_VALIDA(,,'cGruite := M->VEN_GRUITE')"

DbSelectArea("VEM")
nOpca := 0
DEFINE MSDIALOG oDialog FROM 000,000 TO 035,123 TITLE cTitle OF oMainWnd
 
aSvtela  := {{},{},{},{},{},{},{},{}}
aSvGets  := {{},{},{},{},{},{},{},{}}

EnChoice("VEM",0,nOpcE,,,,aCpoEnchoice,{10,1,170,480},, 3,,,,,,.F.,,"aSvTela[1]")

@ 120,001 FOLDER oFolder SIZE 480,170 OF oDialog PROMPTS aTitles[1],aTitles[2],aTitles[3],aTitles[4],aTitles[5] PIXEL // ,aTitles[6] PIXEL
FG_INIFOLDER("oFolder")

oFolder:bChange    := {||  FS_ABA2() }   				// Executa na mudanca da aba
oFolder:bSetOption := {|x| FS_VALLIN830() }            // Validacao na saida da aba

DbSelectArea("VEN")
aHeader := aClone(aHeader1)
aCols   := aClone(aCols1)
oMsGet1 := MsGetDados():New(01,1,125,475,nOpcG,cLinOk,cTudOk,"",.T.,,,,,cFieldOk,,,,oFolder:aDialogs[1])
oMsGet1:oBrowse:bEditCol   := {|| FG_MEMVAR(), cGruIte := M->VEN_GRUITE}
oMsGet1:oBrowse:bGotFocus  := {|| aHeader  := aClone(aHeader1), aCols  := aClone(aCols1), n  := n1 }
oMsGet1:oBrowse:bLostFocus := {|| aHeader1 := aClone(aHeader) , aCols1 := aClone(aCols) , n1 := n }
If nOpcX == 2 .or. nOpcX == 5
  oMsGet1:oBrowse:bDelete := {|| .T.}
Endif  
aHeader := aClone(aHeader2)
aCols   := aClone(aCols2)
oMsGet2 := MsGetDados():New(01,1,125,475,nOpcG,cLinOk,cTudOk,"",.T.,,,,,cFieldOk,,,,oFolder:aDialogs[2])
oMsGet2:oBrowse:bEditCol   := {|| FG_MEMVAR() }
oMsGet2:oBrowse:bGotFocus  := {|| aHeader  := aClone(aHeader2), aCols  := aClone(aCols2), n  := n2 }
oMsGet2:oBrowse:bLostFocus := {|| aHeader2 := aClone(aHeader) , aCols2 := aClone(aCols) , n2 := n }
If nOpcX == 2 .or. nOpcX == 5
  oMsGet2:oBrowse:bDelete := {|| .T.}
Endif  

aHeader := aClone(aHeader3)
aCols   := aClone(aCols3)
oMsGet3 := MsGetDados():New(01,1,125,475,nOpcG,cLinOk,cTudOk,"",.T.,,,,,cFieldOk,,,,oFolder:aDialogs[3])
oMsGet3:oBrowse:bEditCol   := {|| FG_MEMVAR() }
oMsGet3:oBrowse:bGotFocus  := {|| aHeader  := aClone(aHeader3), aCols  := aClone(aCols3), n  := n3 }
oMsGet3:oBrowse:bLostFocus := {|| aHeader3 := aClone(aHeader) , aCols3 := aClone(aCols) , n3 := n }
If nOpcX == 2 .or. nOpcX == 5
  oMsGet3:oBrowse:bDelete := {|| .T.}
Endif  

aHeader := aClone(aHeader4)
aCols   := aClone(aCols4)
oMsGet4 := MsGetDados():New(01,1,125,475,nOpcG,cLinOk,cTudOk,"",.T.,,,,,cFieldOk,,,,oFolder:aDialogs[4])
oMsGet4:oBrowse:bEditCol   := {|| FG_MEMVAR() }
oMsGet4:oBrowse:bGotFocus  := {|| aHeader  := aClone(aHeader4), aCols  := aClone(aCols4), n  := n4 }
oMsGet4:oBrowse:bLostFocus := {|| aHeader4 := aClone(aHeader) , aCols4 := aClone(aCols) , n4 := n }
If nOpcX == 2 .or. nOpcX == 5
  oMsGet4:oBrowse:bDelete := {|| .T.}
Endif  

aHeader := aClone(aHeader5)
aCols   := aClone(aCols5)
oMsGet5 := MsGetDados():New(01,1,125,475,nOpcG,cLinOk,cTudOk,"",.T.,,,,,cFieldOk,,,,oFolder:aDialogs[5])
oMsGet5:oBrowse:bEditCol   := {|| FG_MEMVAR() }
oMsGet5:oBrowse:bGotFocus  := {|| aHeader  := aClone(aHeader5), aCols  := aClone(aCols5), n  := n5 }
oMsGet5:oBrowse:bLostFocus := {|| aHeader5 := aClone(aHeader) , aCols5 := aClone(aCols) , n5 := n }
If nOpcX == 2 .or. nOpcX == 5
  oMsGet5:oBrowse:bDelete := {|| .T.}
Endif  

aSvTela[1] := aClone(aTela)
aSvGets[1] := aClone(aGets)

aHeader := aClone(aHeader1)
aCols   := aClone(aCols1)

ACTIVATE MSDIALOG oDialog ON INIT (EnchoiceBar(oDialog,{|| nOpca := 1,nAba := oFolder:nOption,If(Obrigatorio(aGets,aTela) .and. PA830TUDOK(),oDialog:End(),nOpca := 0)},{|| nOpca := 2,oDialog:End()}))

if nOpca == 1
	Do Case
		Case nOpc == 3 .or. nOpc == 4
			FS_GRAVAPAG()
		Case nOpc == 5
			FS_EXCLUPAG()
	EndCase

Endif

Return

/////////////////////
Function FS_ABA2()

if oFolder:nOption == 1
	n       := oMSGet1:oBrowse:nAt
	oMsGet1:oBrowse:SetFocus()
	oMSGet1:oBrowse:Refresh()
Elseif oFolder:nOption == 2
	n       := oMSGet2:oBrowse:nAt
	oMsGet2:oBrowse:SetFocus()
	oMSGet2:oBrowse:Refresh()
Elseif oFolder:nOption == 3
	n       := oMSGet3:oBrowse:nAt
	oMsGet3:oBrowse:SetFocus()
	oMSGet3:oBrowse:Refresh()
Elseif oFolder:nOption == 4
	n       := oMSGet4:oBrowse:nAt
	oMsGet4:oBrowse:SetFocus()
	oMSGet4:oBrowse:Refresh()
Elseif oFolder:nOption == 5
	n       := oMSGet5:oBrowse:nAt
	oMsGet5:oBrowse:SetFocus()
	oMSGet5:oBrowse:Refresh()
Endif

FG_MEMVAR()

Return

///////////////////////
Function FS_VALLIN830()

Local nLin := 0

For nLin := 1 to Len( aheader )
	
	If !Empty( aCols[n,nLin] )
		
		Return( FG_OBRIGAT() )
		
	EndIf
	
Next

Return( .t. )

//////////////////////
Function FS_GRAVAPAG()

Local cChave
Local nPosGruite 
Local nPosCodite 
Local nPosDatIni 
Local nPosDatFin 
Local nPosCodCai 
Local nPosGruPec 
Local nPosGruDes 
Local nPosClaFin 
Local nPosModVei 
Local lAchou := .f.
Local i := 0
Local x := 0

Begin Transaction

DbSelectArea("VEM")
DbSetOrder(1)
lAchou := DbSeek(xFilial("VEM")+M->VEM_CODMAR+M->VEM_CENCUS)
RecLock("VEM",!lAchou)
FG_GRAVAR("VEM")
VEM->VEM_FILIAL := xFilial("VEM")
VEM->VEM_CODMAR := M->VEM_CODMAR
VEM->VEM_CENCUS := M->VEM_CENCUS
MsUnlock()

DbSelectArea("VEN")
DbSetOrder(1)
For i:=1 to 5 // 6
   aHeader := Iif(i==1,aHeader1,IIf(i==2,aHeader2,IIf(i==3,aHeader3,IIf(i==4,aHeader4,IIf(i==5,aHeader5,aHeader6)))))
   aCols   := Iif(i==1,aCols1,IIf(i==2,aCols2,IIf(i==3,aCols3,IIf(i==4,aCols4,IIf(i==5,aCols5,aCols6)))))
   aSort(aCols,,,{|x,y| x[len(x)] > y[len(y)] })
	DbSetOrder(i+1)
	nPosGruite := Ascan(aHeader,{|x| Alltrim(Upper(x[2]))=="VEN_GRUITE"})
	nPosCodite := Ascan(aHeader,{|x| Alltrim(Upper(x[2]))=="VEN_CODITE"})
	nPosDatIni := Ascan(aHeader,{|x| Alltrim(Upper(x[2]))=="VEN_DATINI"})
	nPosDatFin := Ascan(aHeader,{|x| Alltrim(Upper(x[2]))=="VEN_DATFIN"})
	nPosCodCai := Ascan(aHeader,{|x| Alltrim(Upper(x[2]))=="VEN_CODCAI"})
	nPosGruPec := Ascan(aHeader,{|x| Alltrim(Upper(x[2]))=="VEN_GRUPEC"})
	nPosGruDes := Ascan(aHeader,{|x| Alltrim(Upper(x[2]))=="VEN_GRUDES"})
	nPosClaFin := Ascan(aHeader,{|x| Alltrim(Upper(x[2]))=="VEN_CLAFIN"})
	nPosModVei := Ascan(aHeader,{|x| Alltrim(Upper(x[2]))=="VEN_MODVEI"})	
	For x:=1 to len(aCols)
		
		cChave :=	Iif(i==1,aCols[x,nPosGruIte]+aCols[x,nPosCodIte],;
		Iif(i==2,aCols[x,nPosCodCai],;
		Iif(i==3,aCols[x,nPosGruPec],;
		Iif(i==4,aCols[x,nPosGruDes],;
		Iif(i==5,aCols[x,nPosClaFin],aCols[x,nPosModVei])))))
		
		if !aCols[x,len(aCols[x])] 
         If !Empty(cChave)			
				lAchou := DbSeek(xFilial("VEN")+M->VEM_CODMAR+M->VEM_CENCUS+cChave )
				RecLock("VEN",!lAchou)
				FG_GRAVAR( "VEN" , aCols, aHeader , x )
				VEN->VEN_CODMAR := M->VEM_CODMAR
				VEN->VEN_CENCUS := M->VEM_CENCUS
				MsUnlock()
			Endif		
		Else
         If !Empty(cChave)			
				If (DbSeek(xFilial("VEN")+M->VEM_CODMAR+M->VEM_CENCUS+cChave ))			
					RecLock("VEN",.F.)
					Dbdelete()
					Msunlock()
	   		Endif
			Endif			
		EndIf
		
	Next
Next
End Transaction

Return


//////////////////////
Function FS_EXCLUPAG()

if MsgYesNo(OemToAnsi(STR0013),OemToAnsi(STR0014)) //###"Confirma a exclusao dos parametros de desconto desta marca"###"Confirma?"
	
	DbSelectArea("VEM")
	DbSetOrder(1)
	lAchou := DbSeek(xFilial("VEM")+M->VEM_CODMAR+M->VEM_CENCUS)
	if lAchou
		//Exclui VEM
		RecLock("VEM",.f.,.t.)
		VEM->(DbDelete())
		MsUnlock()
		WriteSx2("VEM")
		//Exclui todos os VEN da Marca do VEM
		DbSelectArea("VEN")
		DbSetOrder(1)
		lAchou := DbSeek(xFilial("VEN")+M->VEM_CODMAR+M->VEM_CENCUS)
		if lAchou
			Do While !EOF() .and. xFilial("VEN") == VEN->VEN_FILIAL
				RecLock("VEN",.f.,.t.)
				VEN->(dbDelete())
				MsUnlock()
				WriteSx2("VEN")
				DbSkip()
			Enddo
		Endif
	Endif
	
Endif

Return


////////////////////
Function FS_VERITE()

Local lRet  := .t.
Local aArea := GetArea()
Local nSaldo:= 0

if ReadVar() == "M->VEN_ITEDES"
	DbSelectArea("SB1")
	DbSetOrder(7)
	if DbSeek(xFilial("SB1")+M->VEN_GRUITE+M->VEN_CODITE)
		nSaldo   := CalcEst(SB1->B1_COD,SB1->B1_LOCPAD,dDataBase+1)[1]
	Endif
	if M->VEN_ITEDES > nSaldo
		MsgInfo(STR0015+Transform(nSaldo,"999999")+" )",STR0016) //###"Quantidade de Itens e maior que o estoque atual...   ( "###"Atencao...!"
		M->VEN_ITEDES := aCols[n,FG_POSVAR("VEN_ITEDES","aHeader1")]
		lRet := .f.
	Endif
Endif

RestArea(aArea)

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PA830LINOKºAutor  ³Ricardo Farinelli   º Data ³  16/08/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua a validacao da linha digitada na getdados pelo usuario±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao de concessionarias                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PA830LINOK(nx,nFolder,ltudoOk)
Local lRet := .T.
Local cCaption := oFolder:aDialogs[oFolder:nOption]:cCaption
Local nPosGruite := Ascan(aHeader,{|x| Alltrim(Upper(x[2]))=="VEN_GRUITE"})
Local nPosCodite := Ascan(aHeader,{|x| Alltrim(Upper(x[2]))=="VEN_CODITE"})
Local nPosDatIni := Ascan(aHeader,{|x| Alltrim(Upper(x[2]))=="VEN_DATINI"})
Local nPosDatFin := Ascan(aHeader,{|x| Alltrim(Upper(x[2]))=="VEN_DATFIN"})
Local nPosCodCai := Ascan(aHeader,{|x| Alltrim(Upper(x[2]))=="VEN_CODCAI"})
Local nPosGruPec := Ascan(aHeader,{|x| Alltrim(Upper(x[2]))=="VEN_GRUPEC"})
Local nPosGruDes := Ascan(aHeader,{|x| Alltrim(Upper(x[2]))=="VEN_GRUDES"})
Local nPosClaFin := Ascan(aHeader,{|x| Alltrim(Upper(x[2]))=="VEN_CLAFIN"})
Local nPosModVei := Ascan(aHeader,{|x| Alltrim(Upper(x[2]))=="VEN_MODVEI"})
Local dDataIni,dDataFin,cContido := ""
Local nWnk      := 0, cChave := ""
Local lVazio    := .F.
Local wnk       := 0
Local nwnk2     := 0
Default lTudoOk := .F.
Default nFolder := oFolder:nOption
Default nx      := n

If nOpcX==2 .or. nOpcX==5
	Return (.T.)
Endif

// se estiver deletado
If aCols[nx,Len(aCols[nx])]
	Return .T.
Endif
// se contiver apenas um elemento, podera gravar sem informar a getdados
If Len(aCols)==1
	For wnk := 1 To Len(aCols[1])
		lVazio := Empty(aCols[1,wnk])
		If !lVazio
			Exit
		Endif
	Next
	If lVazio .and. lTudoOk
		Return .T.
	Endif
Endif

If ( ( nFolder == 1 .And. ( !Empty(aCols[nx,nPosGruIte]) .Or. !Empty(aCols[nx,nPosCodIte]) ) ) ;
	.Or. ( nFolder == 2 .And. !Empty(aCols[nx,nPosCodCai]) ) ;
	.Or. ( nFolder == 3 .And. !Empty(aCols[nx,nPosGruPec]) ) ;
	.Or. ( nFolder == 4 .And. !Empty(aCols[nx,nPosGruDes]) ) ;
	.Or. ( nFolder == 5 .And. !Empty(aCols[nx,nPosClaFin]) ) ) 

	If nPosDatIni > 0 .and. nPosDatFin > 0 
	
		// Validacao independente da folder
		If Empty(aCols[nx,nPosDatIni]) .or. Empty(aCols[nx,nPosDatFin])
			Help(" ",1,"OBRIGAT",,STR0017+cCaption,3,1) // "Pasta: "
			Return .F.
		Endif
		If aCols[nx,nPosDatIni] > aCols[nx,nPosDatFin]
			Help(" ",1,"DATAMENOR",,STR0017+cCaption+" "+;  //" Pasta: "
			Iif(nFolder==1,aCols[nx,nPosGruIte]+"/"+aCols[nx,nPosCodIte],;
			Iif(nFolder==2,aCols[nx,nPosCodCai],;
			Iif(nFolder==3,aCols[nx,nPosGruPec],;
			Iif(nFolder==4,aCols[nx,nPosGruDes],;
			Iif(nFolder==5,aCols[nx,nPosClaFin],;
			aCols[nx,nPosModVei]))))),3,1)
			Return .F.
		Endif
		// itens duplicados
		For nwnk := 1 to Len(aCols)
			If aCols[nwnk,Len(aCols[nwnk])]
				Loop
			Endif
			cChave := Iif(nFolder==1,aCols[nwnk,nPosGruIte]+aCols[nwnk,nPosCodIte],;
			Iif(nFolder==2,aCols[nwnk,nPosCodCai],;
			Iif(nFolder==3,aCols[nwnk,nPosGruPec],;
			Iif(nFolder==4,aCols[nwnk,nPosGruDes],;
			Iif(nFolder==5,aCols[nwnk,nPosClaFin],aCols[nwnk,nPosModVei])))))
			dDataIni:=aCols[nwnk,nPosDatIni]
			dDataFin:=aCols[nwnk,nPosDatFin]
			For nwnk2 := 1 to Len(aCols)
				If cChave==	Iif(nFolder==1,aCols[nwnk2,nPosGruIte]+aCols[nwnk2,nPosCodIte],;
					Iif(nFolder==2,aCols[nwnk2,nPosCodCai],;
					Iif(nFolder==3,aCols[nwnk2,nPosGruPec],;
					Iif(nFolder==4,aCols[nwnk2,nPosGruDes],;
					Iif(nFolder==5,aCols[nwnk2,nPosClaFin],aCols[nwnk2,nPosModVei]))))) .and. ;
					nwnk<>nwnk2 .and. !aCols[nwnk2,Len(aCols[nwnk2])]
	  			   Help("  ",1,"JAGRAVADO",,STR0018+cCaption+" "+cChave,3,1)  //"Item Duplicado na Pasta: "
					Return .F.
				Endif
			Next
		Next
		
		If nFolder == 1
			// Valida o Grupo e Item e existencia dos mesmos
			If Empty(aCols[nx,nPosGruIte]) .or. Empty(aCols[nx,nPosCodIte])
				Help(" ",1,"OBRIGAT",,STR0017+cCaption,3,1) //" Pasta: "
				Return .F.
			Endif
			Sb1->(DbsetOrder(7))
			If !Sb1->(Dbseek(xFilial("SB1")+aCols[nx,nPosGruIte]+aCols[nx,nPosCodIte]))
				Help(" ",1,"REGNOIS",,STR0017+cCaption+STR0019+aCols[nx,nPosGruIte]+"/"+aCols[nx,nPosCodIte],3,1) //" Pasta: "###" Grupo/Item: "
				Return .F.
			Endif
		Elseif nFolder == 2
			// Valida o Cai
			If Empty(aCols[nx,nPosCodCai])
				Help(" ",1,"OBRIGAT",,STR0017+cCaption,3,1) //" Pasta: "
				Return .F.
			Endif
			Ve2->(DbsetOrder(1))
			If !Ve2->(Dbseek(xFilial("VE1")+M->VEM_CODMAR+aCols[nx,nPosCodCai]))
				Help(" ",1,"REGNOIS",,STR0017+cCaption+" "+aCols[nx,nPosCodCai],3,1) //" Pasta: "
				Return .F.
			Endif
		Elseif nFolder == 3
			// Valida o Grupo da Peca
			If Empty(aCols[nx,nPosGruPec])
				Help(" ",1,"OBRIGAT",,STR0017+cCaption,3,1) //" Pasta: "
				Return .F.
			Endif
			SBM->(DbsetOrder(1))
			If !SBM->(Dbseek(xFilial("SBM")+aCols[nx,nPosGruPec]))
				Help(" ",1,"REGNOIS",,STR0017+cCaption+STR0004+aCols[nx,nPosGruPec],3,1) //" Pasta: "
				Return .F.
			Endif
		Elseif nFolder == 4
			// Valida o Grupo de Desconto
			If Empty(aCols[nx,nPosGruDes])
				Help(" ",1,"OBRIGAT",,STR0017+cCaption,3,1) //" Pasta: "
				Return .F.
			Endif
			VE5->(DbsetOrder(1))
			If !VE5->(Dbseek(xFilial("VE5")+M->VEM_CODMAR+aCols[nx,nPosGruDes]))
				Help(" ",1,"REGNOIS",,STR0017+cCaption+ STR0020+aCols[nx,nPosGruDes],3,1) //" Pasta: "###" Grupo Desconto:"
				Return .F.
			Endif
		Elseif nFolder == 5
			// Classificacao financeira
			If Empty(aCols[nx,nPosClaFin])
				Help(" ",1,"OBRIGAT",,STR0021+cCaption,3,1) //"Pasta: "
				Return .F.
			Endif
			VS2->(DbsetOrder(1))
			If !VS2->(Dbseek(xFilial("VS2")+aCols[nx,nPosClaFin]))
				Help(" ",1,"REGNOIS",,STR0021+cCaption+ STR0022+aCols[nx,nPosClaFis],3,1) //"Pasta: "###" Class.Financeira:"
				Return .F.
			Endif
		Endif
	Endif
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PA830TUDOKºAutor  ³Ricardo Farinelli   º Data ³  16/08/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua a validacao a getdados (as 6 !)                       ±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao de concessionarias                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PA830TUDOK()

Local nSoma
Local lRet := .T.
Local wnk  := 0, wnk2 := 0
Local n1_ := 0
Local n2_ := 0

cHeader  := "aHeader"+str(oFolder:nOption,1)
caCols   := "aCols"+str(oFolder:nOption,1)
&cHeader := aClone(aHeader)
&caCols  := aClone(aCols)

If nOpcX==2 .or. nOpcX==5
	Return (.T.)
Endif
If nOpcX == 3
	VEM->(DbsetOrder(1))
	If VEM->(Dbseek(xFilial("VEM")+M->VEM_CODMAR+M->VEM_CENCUS))
		Help(" ",1,"JAGRAVADO",,STR0024,3,1) //"Marca + Centro de Custo"
		Return .F.
	Endif
Endif

nSoma := 0        

For n1_ := 1 to 5 // 6      
    cHeader := "aHeader"+str(n1_,1)
    caCols  := "aCols"+str(n1_,1)
    aHeader := aClone(&cHeader)
    aCols   := aClone(&caCols)

    For n2_ := 1 to Len(aCols)
        if FG_POSVAR("VEN_PERDES") > 0
           nSoma += aCols[n2_,FG_POSVAR("VEN_PERDES")]
        Endif   
        
        if FG_POSVAR("VEN_ITEPER") > 0
           nSoma += aCols[n2_,FG_POSVAR("VEN_PERDES")]
        Endif   
    
        if FG_POSVAR("VEN_PERQTD") > 0
           nSoma += aCols[n2_,FG_POSVAR("VEN_PERDES")]
        Endif   

        if FG_POSVAR("VEN_VALPRO") > 0
           nSoma += aCols[n2_,FG_POSVAR("VEN_VALPRO")]
        Endif   
    Next
Next

if nSoma == 0
   MsgInfo(STR0028,STR0027)  //Nenhum desconto foi informado... # Atencao!
   cHeader := "aHeader"+str(oFolder:nOption,1)
   caCols  := "aCols"+str(oFolder:nOption,1)
   aHeader := aClone(&cHeader)
   aCols   := aClone(&caCols)
   FS_ABA2(oFolder:nOption)
   Return(.f.)
Endif   

For wnk := 1 To 5 // 6
   cHeader := "aHeader"+str(wnk,1)
   caCols  := "aCols"+str(wnk,1)
   aHeader := aClone(&cHeader)
   aCols   := aClone(&caCols)
 	For wnk2 := 1 to Len(aCols)
  		If !PA830LINOK(wnk2,wnk,.T.)
         cHeader := "aHeader"+str(oFolder:nOption,1)
         caCols  := "aCols"+str(oFolder:nOption,1)
         aHeader := aClone(&cHeader)
         aCols   := aClone(&caCols)
  		   FS_ABA2(oFolder:nOption)
			Return .f.
		Endif
	Next
Next

cHeader := "aHeader"+str(oFolder:nOption,1)
caCols  := "aCols"+str(oFolder:nOption,1)
aHeader := aClone(&cHeader)
aCols   := aClone(&caCols)
FS_ABA2(oFolder:nOption)

Return( lRet )


///////////////////////
Function FS_VALVEMORD()
            
Local cNumber, cLeter
Local lRet := .t.
Local i_x := 0
               
For i_x := 1 to len(alltrim(M->VEM_ORDPRI))
    cNumber := substr(alltrim(M->VEM_ORDPRI),i_x+1)
    cLeter  := substr(alltrim(M->VEM_ORDPRI),i_x,1)
    if cLeter $ "12345" // "123456"
       if cLeter $ cNumber
          MsgInfo(STR0025,STR0027)
          lRet := .f.
          Exit
       Endif
    Else
       if !Empty(M->VEM_ORDPRI)
          MsgInfo(STR0026,STR0027)
          lRet := .f.
          Exit
       Endif   
   Endif
Next

Return(lRet)

Static Function MenuDef()
Local aRotina := { { STR0002 , "axPesqui", 0 , 1},;      //Pesquisar
                      { STR0003, "OFI830"  , 0 , 2},;    //Visualizar
                      { STR0004   , "OFI830"  , 0 , 3},; //Incluir
                      { STR0005   , "OFI830"  , 0 , 4},; //Alterar
                      { STR0006   , "OFI830"  , 0 , 5}}  //Excluir
Return aRotina


Function PROMOKIT()

Local cGruKit := ""
Local cCodKit := ""
Local lRet := .f.
Local _ni, cont
Local aRet := {}
Private lJaPerg := .t.

aRet := OFIOC040(M->VEN_GRUITE,M->VEN_CODITE)
if (valtype(aRet) = "A") .and. (Len(aRet) > 0)
   cGruKit := M->VEN_GRUITE
   cCodKit := M->VEN_CODITE
   For cont:=1 to Len(aRet)
      if cont > 1
			AADD(aCols,Array(nUsado1+1))
		Endif	
		aCols[Len(aCols),nUsado1+1]:=.F.
		For _ni:=1 to nUsado1
			aCols[Len(aCols),_ni]:=CriaVar(aHeader1[_ni,2])
		Next

		SB1->(dbSetOrder(7))
		SB1->(dbSeek(xFilial("SB1")+aRet[cont,1]+aRet[cont,2]))
      n := Len(aCols)
      M->VEN_GRUITE := aRet[cont,1]
      M->VEN_CODITE := aRet[cont,2]
		aCols[Len(aCols),FG_POSVAR("VEN_GRUITE","aHeader1")] := aRet[cont,1]
		aCols[Len(aCols),FG_POSVAR("VEN_CODITE","aHeader1")] := aRet[cont,2]
		if FG_POSVAR("VEN_GRUKIT","aHeader1") > 0 
			aCols[Len(aCols),FG_POSVAR("VEN_GRUKIT","aHeader1")] := cGruKit
			aCols[Len(aCols),FG_POSVAR("VEN_CODKIT","aHeader1")] := cCodKit
		Endif	
		lRet := .t.
   Next	
Endif
dbSelectArea("VEN")

Return(lRet)
