#include "KEXA190.ch"
#include "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ KEXA190	³ Autor ³ Ronaldo Ricardo       ³ Data ³ 03/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Cadastro de Rolos 							              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 	 					                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteracao ³ Fabio Fongaro - 29/05/2003                                 ³±±
±±³          ³ - Corrigir a validacao para exclusao de rolos              ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXA190()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro
Private aRotina

Private _cFec := "F"
Private _cEst := "E"

// Para checar se deve excluir o registro e necessario declarar a variavel cDelFun que pode
// ser .T.  ,   .F.    ou ExecBlock()
Private cDelFunc := 'ExecBlock("Excl190")'

cCadastro := OemToAnsi(STR0001)		//"Cadastro de Rolos"

aRotina := {{OemToAnsi(STR0002) ,"AxPesqui" , 0, 1},;		//"Pesquisar"
				{ OemToAnsi(STR0003) ,"AxVisual" , 0, 2},;		//"Visualizar"
				{ OemToAnsi(STR0004) ,"AxInclui" , 0, 3},;		//"Incluir"
				{ OemToAnsi(STR0005) ,"AxAltera" , 0, 4},;		//"Alterar"
				{ OemToAnsi(STR0006) ,"AxDeleta" , 0, 5},;		//"Excluir"
				{ OemToAnsi(STR0007) ,"KFechaRolo(_cFec)" , 0, 3},;	//"Fechamento"
				{ OemToAnsi(STR0008) ,"KFechaRolo(_cEst)" , 0, 3}}	//"Estor&no"

dbSelectArea("PD7")
mBrowse( 6,1,22,75,"PD7",,"PD7->PD7_DTFECH # CTOD('  /  /  ')",,)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ KEXA190	³ Autor ³ Ronaldo Ricardo       ³ Data ³ 03/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Cadastro de Rolos 									              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 									                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KFechaRolo(_cPar)

Local _aArea := GetArea()

Private _aSays    := {}
Private _aButtons := {}
Private _nOpcA    := 0
Private cPerg  	:= "KEXA19"

// Validando os parametros no SX1
ValidPerg()
Pergunte(cPerg,.F.)

If _cPar == "F"

	// Chamada do processamento
	AAdd(_aSays,STR0009)		//"Esta rotina ira executar o fechamento do rolo, nao permitindo"
	AAdd(_aSays,STR0010)		//"que ele possa mais ser utilizado."

	AAdd(_aButtons,{ 5,.T.,{|o| Pergunte(cPerg,.T.) }} )
	AAdd(_aButtons,{ 1,.T.,{|o| _nOpca:= 1, o:oWnd:End() }} )
	AAdd(_aButtons,{ 2,.T.,{|o| o:oWnd:End() }} )

	FormBatch(STR0011,_aSays,_aButtons,,190,395 )  		//"Fechamento do Rolo"
	
Else

	// Chamada do processamento
	AAdd(_aSays,STR0012)		//"Esta rotina ira executar o estorno do rolo que estava fechado,"
	AAdd(_aSays,STR0013)		//"liberando-o novamente para uso."

	AAdd(_aButtons,{ 5,.T.,{|o| Pergunte(cPerg,.T.) }} )
	AAdd(_aButtons,{ 1,.T.,{|o| _nOpca:= 1, o:oWnd:End() }} )
	AAdd(_aButtons,{ 2,.T.,{|o| o:oWnd:End() }} )

	FormBatch(STR0014,_aSays,_aButtons,,190,395 )  		//"Estorno de fechamento do Rolo"

EndIf
   
If _nOpcA == 1 .And. _cPar == "F"
	If MsgYesNo(STR0015+Alltrim(mv_par01)+" ? ")		//"Confirma o fechamento do rolo numero : "
		If DbSeek(xFilial("PD7")+mv_par01)
			If Empty(PD7->PD7_DTFECH)
				RecLock("PD7",.F.)
				PD7->PD7_DTFECH := dDataBase
				MsUnlock()
				MsgBox(STR0016+Alltrim(mv_par01), STR0017)		//"Foi fechado o rolo numero : "  ### "Fechamento"
				BxRolo(PD7->PD7_CODIGO,"F")
			Else
				MsgBox(STR0018+Alltrim(mv_par01)+STR0019,STR0020)	//"O rolo numero : "  ### " ja esta fechado!" ### "Verifique!"
			EndIf
		EndIf
	EndIf
ElseIf _nOpcA == 1 .And. _cPar == "E"
	If MsgYesNo(STR0021+Alltrim(mv_par01)+" ? ")	//"Confirma o estorno do fechamento do rolo numero : "
		If DbSeek(xFilial("PD7")+mv_par01)
			If !Empty(PD7->PD7_DTFECH)
				RecLock("PD7",.F.)
				PD7->PD7_DTFECH := CtoD("  /  /  ")
				MsUnlock()
				MsgBox(STR0022+Alltrim(mv_par01), STR0023)		//"Foi estornado o fechamento do rolo numero : " ### "Estorno"
				BxRolo(PD7->PD7_CODIGO,"E")
			Else
				MsgBox(STR0018+Alltrim(mv_par01)+STR0024+CHR(13)+;		//"O rolo numero : " ### " nao esta fechado!"
				STR0025,STR0020)		//"Portanto nao pode ser estornado." ### "Verifique!"
			EndIf
		EndIf
	EndIf
Endif

RestArea(_aArea)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VALIDPERG ³ Autor ³  Marcos Farineli      ³ Data ³ 18/07/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica as perguntas incluindo-as caso nao existam        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico - KLOJ02                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ValidPerg()
         
Local i , j 

sAlias := Alias()
DbSelectArea("SX1")
DbSetOrder(1)
cPerg := PADR(cPerg,6)
aRegs:={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05/f3
AAdd(aRegs,{cPerg,"01",STR0026,STR0026,STR0026,"mv_ch1","C",10,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","K19","",""})	//"Numero do Rolo"

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
         If j <= Len(aRegs[i])		
				FieldPut(j,aRegs[i,j])
			EndIf
		Next
		MsUnlock()
		dbCommit()
	Endif
Next
DbSelectArea(sAlias)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ KEXA190	³ Autor ³ Ronaldo Ricardo       ³ Data ³ 03/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Cadastro de Rolos 									              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 									                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function BxRolo(cRolo,_cTipo)

Local _nQuant := 0,_cLocal := "01"

If _cTipo == "F"
	_nQuant := -1
Else
	_nQuant := 1
EndIf

DbSelectArea("SB1")
DbSetOrder(1)
DbSeek(xFilial("SB1")+cRolo)
If !Empty(SB1->B1_LOCPAD)
	_cLocal := SB1->B1_LOCPAD
EndIf	

DbSelectArea("SG1")
DbSetOrder(1)
If !DbSeek(xFilial("SG1")+cRolo)
	DbSelectArea("SG1")
	DbSetOrder(2)
	If !DbSeek(xFilial("SG1")+cRolo)
		// Busca saldo do componente
		DbSelectArea("SB2")
		DbSetOrder(1)
		If  DbSeek(xFilial("SB2")+cRolo) 
			RecLock("SB2",.f.)
			SB2->B2_QATU 	:= SB2->B2_QATU + _nQuant
			SB2->B2_VATU1 	:= (SB2->B2_CM1 * _nQuant)+ SB2->B2_VATU1
			MsUnlock()
		Else
			CriaSB2(cRolo,_cLocal)
			RecLock("SB2",.f.)
			SB2->B2_QATU  := SB2->B2_QATU + _nQuant
			SB2->B2_VATU1 := (SB2->B2_CM1 * _nQuant)+ SB2->B2_VATU1 
			MsUnlock()
		EndIf 
		//Executa funcao de baixa do estoque se nao estiver em uma estrutura
		SD3Estoq(cRolo,_nQuant)
	EndIf
EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ KEXA190	³ Autor ³ Ronaldo Ricardo       ³ Data ³ 03/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Cadastro de Rolos 									              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 									                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Excl190()

Local aArea := GetArea()

DbSelectArea("PA2")
DbSetOrder(5)
If DbSeek(xFilial("PA2")+PD7->PD7_NUMERO)
	MsgBox(STR0027+CHR(13)+STR0020,STR0000)	//"Existem movimentacoes para este rolo." ### "Verifique!" ### "Atencao!"
	Return(.F.)
EndIf

DbSelectArea("PA8")
DbSetOrder(3)
If DbSeek(xFilial("PA8")+PD7->PD7_NUMERO)
	MsgBox(STR0027+CHR(13)+STR0020,STR0000)	//"Existem movimentacoes para este rolo." ### "Verifique!" ### "Atencao!"
	Return(.F.)
EndIf

RestArea(aArea)

Return(.T.)