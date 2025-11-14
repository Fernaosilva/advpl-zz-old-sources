#include "protheus.ch" 
#include "ACAA905.CH"
  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ ACAA905  ณ Autor ณ Denis D. Almeida      ณ Data ณ 30/10/05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Cadastro de Familias.   	                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ Void                                                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SIGAGE                                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณ BOPS ณ  Motivo da Alteracao                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑ             ณ        ณ      ณ                                          ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/

Function ACAA905()

Private aRotina   := MenuDef() //Implementa menu funcional
Private aMemos 	  := 	{	{ "JHO_MEMO1", "JHO_OBS" } }

Private aHeader 	:= {}
Private aCols 		:= {}
Private aColsF1		:= {}
Private aColsF2		:= {}
Private aHeaderF1	:= {}
Private aHeaderF2	:= {}
Private oGetF1
Private oGetF2
Private oFolder
Private oEnch

Private nLinhaF1	:= 1
Private nLinhaF2	:= 1
Private nEstou 		:= 1

Private cCadastro 	:= STR0006 //"Cadastro de familias"
Private aSize	  	:= MsAdvSize(,.F.,430)
Private aObjects  	:= {}
Private aPosObj   	:= {}
Private aSizeAut  	:= MsAdvSize() // devolve o tamanho da tela atualmente no micro do usuario

AjustaSx()

dbSelectArea("JHP")
dbSelectArea("JHQ")
dbSelectArea("JHO")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCarrega definicoes de objetos para calculo automatico         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAdd( aObjects, { 100, 035, .T., .T. })
aAdd( aObjects, { 100, 125, .T., .T. })

aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects, .T. )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Endereca a funcao de BROWSE     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
mBrowse( 6, 1,22,75,"JHO")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณACA905Mntณ Autor ณ Denis D. Almeida       ณ Data ณ31.10.2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Efetua Manuten็๕es necessแrias na Tela de                  ณฑฑ
ฑฑณ          ณ Cadastro de Famํlias                                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ ACAA905Mnt(ExpC1,ExpN1,ExpN2)                              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpC1 = Alias do arquivo                                   ณฑฑ
ฑฑณ          ณ ExpN1 = Numero do registro                                 ณฑฑ
ฑฑณ          ณ ExpN2 = Opcao selecionada                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณ BOPS ณ  Motivo da Alteracao                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ            ณ        ณ      ณ                                          ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ*/

Function ACA905Mnt(cAlias, nReg, nOpc)
Local oDlg 		                        			// Janela de dados
Local aAreaAnt  := GetArea()						// Salva ambiente
Local cCodFam   := ""
Local nOpcA     := 0  								// Recebe o valor de saida da DIALOG - Quando "1"
Local aDadosJHO := {}                               // operacao foi confirmada
Local aDadosJHP := {}
Local aDadosJHQ := {}
Local aTitles   := {}
Local nX        := 0
Local bOk
Local bCancel
Local aButtons  := {}

aAdd( aTitles, STR0007 ) // Cadastro de Membros
aAdd( aTitles, STR0008 ) // Cadastro de Veํculos
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Definicao de variaveis Privates   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Private nUsado := 0
Private nCnt   := 0
Private aTela[0][0]
Private aGets[0]
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRetorna Valores vindos do tipo de a็ใo efetuada pelo usuแrioณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
lVisual 	:= (nOpc == 2)
lInclui		:= (nOpc == 3)
lAltera		:= (nOpc == 4)
lExclui 	:= (nOpc == 5)
nEstou 		:= 1
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInicializacao das variaveis para o gerenciamento das getdados ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aHeader 	:= {}
aCols 		:= {}
aColsF1		:= {}
aColsF2		:= {}
aHeaderF1	:= {}
aHeaderF2	:= {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAlimenta as variaveis de memoria da enchoice                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("JHO")
While !Eof() .And. (X3_ARQUIVO == "JHO")
	If X3Uso(SX3->X3_USADO) .And. (cNivel >= SX3->X3_NIVEL)
		If lInclui
			if AllTrim(SX3->X3_CAMPO) == "JHO_CODFAM" // tratamento para respeitar o codigo de incri็ใo
				cCodFam := CriaVar("JHO_CODFAM")
				if Empty( cCodFam ) .or. JHO->( dbSeek(xFilial("JHO") + cCodFam) )
					nSaveSX8 := GetSX8Len()
					cCodFam := GetSXENum("JHO","JHO_CODFAM")
					
					while JHO->( dbSeek(xFilial("JHO") + cCodFam) )
						nSaveSX8 := GetSX8Len()
						cCodFam := GetSXENum("JHO","JHO_CODFAM")
					end
				endIf
				M->&(SX3->X3_CAMPO) := cCodFam
			else
				M->&(SX3->X3_CAMPO) := CriaVar(SX3->X3_CAMPO)
			endif
			aAdd(aDadosJHO, { SX3->X3_CAMPO,if(alltrim(SX3->X3_CAMPO) == "JHO_CODFAM", cCodFam,CriaVar(SX3->X3_CAMPO)), SX3->X3_CONTEXT } )
		Else
			dbSelectArea("JHO")
			M->&(SX3->X3_CAMPO) := FieldGet( FieldPos(SX3->X3_CAMPO) )
			aAdd(aDadosJHO, { SX3->X3_CAMPO, FieldGet( FieldPos(SX3->X3_CAMPO) ), SX3->X3_CONTEXT } )
			dbSelectArea("SX3")
		Endif
	Endif
	dbSkip()
Enddo
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAlimenta o aCols e aHeader do Folder de "Cadastro de Membros"   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SX3")
dbSeek("JHP")
While !Eof() .And. (X3_ARQUIVO == "JHP")
	If (X3Uso(X3_USADO)) .And. (cNivel >= X3_NIVEL)
		aAdd( aHeaderF1, {	Alltrim(X3Titulo()),;
		X3_CAMPO,;
		X3_PICTURE,;
		X3_TAMANHO,;
		X3_DECIMAL,;
		X3_VALID,;
		X3_USADO,;
		X3_TIPO,;
		X3_ARQUIVO,;
		X3_CONTEXT } )
		
		aAdd( aDadosJHP, { X3_CAMPO, X3_CONTEXT } )
	Endif
	dbSkip()
Enddo
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFaz alimenta็ใo pr้via do aCols no caso de altera็๕esณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("JHP")
dbSetOrder(1)
If !lInclui
	dbSeek(xFilial("JHP")+M->JHO_CODFAM)
	While !Eof() .And. xFilial("JHP")+M->JHO_CODFAM == JHP->JHP_FILIAL+JHP->JHP_CODFAM
		aAdd( aColsF1, Array(Len(aHeaderF1)+1))
		For nX := 1 to Len(aHeaderF1)
			if aHeaderF1[nX,10] <> "V"
				aColsF1[Len(aColsF1)][nX] := FieldGet( FieldPos(aHeaderF1[nX,2]) )
			else
				aColsF1[Len(aColsF1)][nX] := CriaVar(aHeaderF1[nX,2])
			endif
		Next nX
		aColsF1[Len(aColsF1)][Len(aHeaderF1)+1] := .F.
		dbSkip()
	Enddo
Endif
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณEfetua carga do campo Itemณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lInclui .or. Empty(aColsF1)
	aColsF1 := Array(1,Len(aHeaderF1)+1)
	For nX:=1 to Len(aHeaderF1)
		If Alltrim(aHeaderF1[nX][2]) == "JHP_ITEM"
			aColsF1[1][nX] := StrZero(1,TamSX3("JHP_ITEM")[1] )
		Else		
			aColsF1[1][nX] := CriaVar(aHeaderF1[nX][2])
		Endif
	Next nX
	aColsF1[1][Len(aHeaderF1)+1] := .F.
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAlimenta o aCols e aHeader do Folder de "Familias X Veํculos   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SX3")
dbSeek("JHQ")
While !Eof() .And. (X3_ARQUIVO == "JHQ")
	If (X3Uso(X3_USADO)) .And. (cNivel >= X3_NIVEL)
		aAdd( aHeaderF2, { Alltrim(X3Titulo()),;
		X3_CAMPO,;
		X3_PICTURE,;
		X3_TAMANHO,;
		X3_DECIMAL,;
		X3_VALID,;
		X3_USADO,;
		X3_TIPO,;
		X3_ARQUIVO,;
		X3_CONTEXT } )
		
		aAdd( aDadosJHQ, { X3_CAMPO, X3_CONTEXT } )
	Endif
	dbSkip()
Enddo
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFaz alimenta็ใo pr้via do aCols no caso de altera็๕esณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("JHQ")
dbSetOrder(1)
If !lInclui
	dbSeek(xFilial("JHQ")+M->JHO_CODFAM)
	While !Eof() .And. xFilial("JHQ")+M->JHO_CODFAM == JHQ->JHQ_FILIAL+JHQ->JHQ_CODFAM
		aAdd( aColsF2, Array(Len(aHeaderF2)+1) )
		For nX := 1 To Len(aHeaderF2)
			if aHeaderF2[nX,10] <> "V"
				aColsF2[Len(aColsF2)][nX] := FieldGet( FieldPos(aHeaderF2[nX,2]) )
			else
				aColsF2[Len(aColsF2)][nX] := CriaVar(aHeaderF2[nX,2])
			endif
		Next nX
		aColsF2[Len(aColsF2)][Len(aHeaderF2)+1] := .F.
		dbSkip()
	Enddo
Endif
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณEfetua carga do campo Itemณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lInclui .or. Empty(aColsF2)
	aColsF2 := Array(1,Len(aHeaderF2)+1)
	For nX:=1 to Len(aHeaderF2)
		If Alltrim(aHeaderF2[nX][2]) == "JHQ_ITEM"
			aColsF2[1][nX] := StrZero(1, TamSX3("JHQ_ITEM")[1] )
		Else
			aColsF2[1][nX] := CriaVar(aHeaderF2[nX][2])
		Endif
	Next nX
	aColsF2[1][Len(aHeaderF2)+1] := .F.
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta tela de entrada                                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DEFINE MSDIALOG oDlg TITLE STR0006 FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] OF oMainWnd PIXEL

oEnch := MsMGet():New("JHO", nReg, nOpc, , , , , aPosObj[1], , 3, , , , , , .T. )
oFolder := TFolder():New(aPosObj[2,1],aPosObj[2,2],aTitles,{} ,oDlg,,,, .T., .F.,aPosObj[2,4]-aPosObj[2,2],aPosObj[2,3]-aPosObj[2,1],)

oFolder:bSetOption := ( {|nNewOption| Aca905Option( nNewOption ) })

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDados do primeiro folder - "Opcoes de Curso"    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aHeader := aClone(aHeaderF1)
aCols   := aClone(aColsF1)
oGetF1  := MsGetDados():New(2, 2, aPosObj[2,3]-aPosObj[2,1]-15, aPosObj[2,4]-7, nOpc, "Aca905LinOk(nEstou)", "AC905TudOk(nEstou)" , "+JHP_ITEM", .T., , , , , , , , , oFolder:aDialogs[1] )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDados do segundo folder - "Formas de Comunicacao"  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aHeader := aClone(aHeaderF2)
aCols   := aClone(aColsF2)

oGetF2  := MsGetDados():New(2, 2, aPosObj[2,3]-aPosObj[2,1]-15, aPosObj[2,4]-7, nOpc, "Aca905LinOk(nEstou)", "AC905TudOk(nEstou)" , "+JHQ_ITEM", .T., , , , , , , , , oFolder:aDialogs[2] )
oGetF2:oBrowse:lDisablePaint := .T.

aHeader := aClone(aHeaderF1)
aCols   := aClone(aColsF1)
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBlocos de codigo para a EnchoiceBarณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
bOk := {|| aEval(aDadosJHO, {|x| x[2] := M->&(x[1]), If(oFolder:nOption==1,aColsF1:=aClone(aCols),If(oFolder:nOption==2,aColsF2:=aClone(aCols),))}),;
IIf( Obrigatorio(aGets,aTela) .And. oGetF1:TudoOk() .And. oGetF2:TudoOk() ,(nOpcA:=1,oDlg:End()),nOpcA:=0) }

bOkExclui := { || If( Aca905Exc(), oDlg:End(), ) }
bCancel := {|| nOpcA:=0, oDlg:End() }

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg, If(nOpc==5,bOkExclui,bOk), bCancel, , aButtons )

IF nOpcA == 1 // Operacao de inclusao confirmada
	Begin Transaction
	Aca905Grava( nOpc, aDadosJHO, aDadosJHP, aDadosJHQ, aColsF1, aColsF2 )
	End Transaction
	
Else
	RollBackSX8()
Endif

RestArea(aAreaAnt)

Return (Nil)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAca905LinOkบAutor ณDenis D. Almeida    บ Data ณ  01/11/05   บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a validacao da digitacao dos dados do aCols.            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณAca905LinOk ( nExpN1, nExpN2)                               บฑฑ
ฑฑบ          ณ              nExpN1 - Numero do folder onde esta a aCols   บฑฑ
ฑฑบ          ณ              nExpN2 - Numero do novo folder selecionado    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณLogico                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa905                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Aca905LinOk( nFolder, nNewFolder )

Local lRet 				:= .T.
Local nA             := 0
Local nB             := 0
Local nQtdeCur       := 0
Local nPosJHP_NOM	 := aScan(aHeaderF1,{|x| Alltrim(x[2])=="JHP_NOMMEM" } )
Local nPosJHQ_COD 	 := aScan(aHeaderF2,{|x| Alltrim(x[2])=="JHQ_PLACA" } )

If nFolder == 1 .And. nEstou == 1
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica se o elemento atual esta em branco.                  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If Empty( aCols[n][nPosJHP_NOM] ) .And. !aCols[n][Len(aHeaderF1)+1]
		Aviso(STR0009, STR0010, {"OK"})
		lRet := .F.
	Endif
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ                        										  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	For nB := 1 To Len(aCols)
		If !aCols[nB][Len(aHeaderF1)+1]
			nQtdeCur := nQtdeCur + 1
		EndIf
	Next nB
	
Endif

if !Empty( aCols[n][nPosJHQ_COD] )
	If nFolder == 2 .And. nEstou == 2
		If Empty( aCols[n][nPosJHQ_COD] ) .And. !aCols[n][Len(aHeaderF2)+1]
			Help("",1,"ACAA905_05")
			lRet := .F.
		Endif
	Endif
endif

If nFolder == 1 .And. nNewFolder <> Nil
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica se o elemento atual esta em branco.                  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lRet
		lRet := .F.
		
		For nA := 1 To Len(aCols)
			If !Empty( aCols[nA][nPosJHP_NOM] ) .And. !aCols[nA][Len(aHeaderF1)+1]
				lRet := .T.
				Exit
			EndIf
		Next nA
		
		If !lRet
			Help("",1,"ACAA905_04")
		EndIf
	EndIf
EndIf

Return lRet




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC905TudOk บAutor ณDenis D. Almeida    บ Data ณ  01/11/05   บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a validacao da tela                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณLogico                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa905                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC905TudOk( )
Local lRet		 := .T.
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAca905OptionบAutorณDenis D. Almeida    บ Data ณ  04/11/05   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica a mudanca dos folders para identificar qual aCols  บฑฑ
ฑฑบ          ณdeve ser utilizado                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Aca905Option( nNewOption )
Local lRet := .T.
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se eh ou nao possivel trocar de folder. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If oFolder:nOption == 1 .Or. oFolder:nOption == 2
	If ! Aca905LinOk(oFolder:nOption, nNewOption)
		lRet := .F.
	Endif
Endif

If lRet
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณDesabilita os controles ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If oFolder:nOption == 1
		aColsF1 	:= aClone(aCols)
		aHeaderF1 	:= aClone(aHeader)
		nLinhaF1	:= n
		oGetF1:oBrowse:lDisablePaint := .T.
	ElseIf oFolder:nOption == 2
		aColsF2 	:= aClone(aCols)
		aHeaderF2 	:= aClone(aHeader)
		nLinhaF2 	:= n
		oGetF2:oBrowse:lDisablePaint := .T.
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณHabilita os controles  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If nNewOption == 1
		aCols 		:= aClone(aColsF1)
		aHeader 	:= aClone(aHeaderF1)
		n 			:= nLinhaF1
		oGetF1:oBrowse:lDisablePaint := .F.
		oGetF1:ForceRefresh()
	ElseIf nNewOption == 2
		aCols 		:= aClone(aColsF2)
		aHeader		:= aClone(aHeaderF2)
		n 			:= nLinhaF2
		oGetF2:oBrowse:lDisablePaint := .F.
		oGetF2:ForceRefresh()
	Endif
	nEstou := nNewOption
Endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAca905Exc บAutor  ณDenis D. Almeida    บ Data ณ  02/11/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a exclusao do cadastro de Familias X Membros X Veiculos.บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestใo Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Aca905Exc
Local lRet     := .T.
Local cArqTrb  := CriaTrab(,.F.)
Local cQuery   := ""
Local nInd     := 0

JA2->( dbSetOrder(1) )

If lRet
	if JA2->( FieldPos("JA2_CODFAM") ) > 0
		cQuery := "Select Count(*) QUANT "
		cQuery += "  From " + RetSqlName("JA2") + " JA2 "
		cQuery += " Where JA2_FILIAL  = '" + xFilial("JA2")  + "' "
		cQuery += "   and JA2_CODFAM  = '" + M->JHO_CODFAM + "' "
		cQuery += "   and D_E_L_E_T_ <> '*' "
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
		TCSetField( cArqTrb, "QUANT", "N", 10, 0 )
		lRet := ( cArqTrb )->QUANT == 0
		( cArqTrb )->( dbCloseArea() )
		dbSelectArea("JA2")
		
		If !lRet
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณO cadastro de Famํlias nใo pode ser exluํdo pois encontra-se atrelado a um ou mais Alunosณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			Aviso(STR0009, STR0013, {"OK"})
		Endif
	endif
Endif

lRet := AC905TudOk()

if lRet
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณOrdem das Tabelasณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JHO->( dbSetOrder(1) )   // Cadastro de Famํlias
	JHQ->( dbSetOrder(1) )   // Cadastro de Familias X Veํculos
	JHP->( dbSetOrder(1) )   // Cadastro de Familias X Membros
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณDแ inํcio a Transa็ใo no Databaseณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Begin Transaction
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExclui Familia                      ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if JHO->( dbSeek(xFilial("JHO")+M->JHO_CODFAM) )
		JHO->( RecLock("JHO",.F.) )
		If Type("aMemos") == "A"
			For nInd := 1 To Len(aMemos)
				JHO->( MSMM(&(aMemos[nInd][1]),,,,2) )
			Next
		EndIf
		JHO->( dbDelete() )
		JHO->( MsUnlock() )
	endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExclui Familias x Membros           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JHP->( dbSeek(xFilial("JHP")+M->JHO_CODFAM) )
	While JHP->( !Eof() ) .And. JHP->( JHP_FILIAL+JHP_CODFAM ) == xFilial("JHP")+M->JHO_CODFAM
		RecLock("JHP",.F.)
		JHP->( dbDelete() )
		JHP->( MsUnlock() )
		JHP->( dbSkip() )
	End
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExclui Familias x Veํculos          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JHQ->( dbSeek(xFilial("JHQ")+M->JHO_CODFAM) )
	While JHQ->( !Eof() ) .And. JHQ->( JHQ_FILIAL+JHQ_CODFAM ) == xFilial("JHQ")+M->JHO_CODFAM
		RecLock("JHQ",.F.)
		JHQ->( dbDelete() )
		JHQ->( MsUnlock() )
		JHQ->( dbSkip() )
	End
	
	End Transaction
	
endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAca905GravaบAutor ณDenis D. Almeida    บ Data ณ  02/11/05   บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a gravacao dos dados da Famํlia X Membros X Veํculos    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestใo Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Aca905Grava( nOpc, aDadosJHO, aDadosJHP, aDadosJHQ, aColsF1, aColsF2 )
Local cRet          := "" // retorno do numero do boleto criptografado ( uso web )
Local cCodMem 		:= CriaVar("JHO_CODFAM")
Local cItem 		:= Repl("0",TamSx3("JHP_ITEM")[1])
Local cItem2 		:= Repl("0",TamSx3("JHQ_ITEM")[1])
Local nX            := 0
Local lWeb          := IsBlind()   // Verifica se chamada veio da Web
Local lRet          := .T.
Local cMemo         := ""

Local nPosItem 		:= 0
Local nPosItem2 	:= 0
Local nPosNomMem	:= 0
Local nPosParent    := 0
Local nPosPercen    := 0
Local nPosPlaca     := 0
Local nPosCor       := 0
Local nPosAno       := 0
Local nPosMarca     := 0
Local nPosTipo      := 0

Local cCodMem1      := ""
Local lSeek
Local nY            := 0
Local nInd          := 0

Local lAC905Grv		:= ExistBlock("AC905Grv")

if !lWeb
	nPosItem 		:= aScan( aHeaderF1, { |x| Alltrim(x[2])=="JHP_ITEM" } )
	nPosItem2		:= aScan( aHeaderF2, { |x| Alltrim(x[2])=="JHQ_ITEM" } )
	// JHP
	nPosNomMem	    := aScan( aHeaderF1, { |x| Alltrim(x[2])=="JHP_NOMMEM" } )
	nPosPai		    := aScan( aHeaderF1, { |x| Alltrim(x[2])=="JHP_ITPAI" } )
	nPosMae		    := aScan( aHeaderF1, { |x| Alltrim(x[2])=="JHP_ITMAE" } )
	// JHQ
	nPosPlaca       := aScan( aHeaderF2, { |x| Alltrim(x[2])=="JHQ_PLACA" } )
	nPosCor         := aScan( aHeaderF2, { |x| Alltrim(x[2])=="JHQ_COR" } )
	nPosAno         := aScan( aHeaderF2, { |x| Alltrim(x[2])=="JHQ_ANO" } )
	nPosModelo      := aScan( aHeaderF2, { |x| Alltrim(x[2])=="JHQ_MODELO" } )
	
	If !(lInclui .Or. lAltera .Or. lExclui)
		Return .T.
	Endif
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณFaz a gravacao do JHO - Cadastro de Familias   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JHO->( dbSetOrder(1) )
	If JHO->( dbSeek(xFilial("JHO")+M->JHO_CODFAM) )
		RecLock("JHO", .F.)
	else
		RecLock("JHO", .T.)
		JHO->JHO_FILIAL 	:= xFilial("JHO")
	endif
	
	For nX := 1 To Len(aDadosJHO)
		If Trim(aDadosJHO[nX][1]) == "JHO_CODFAM"
			cCodMem := aDadosJHO[nX][2]
		Endif
		If aDadosJHO[nX][3] <> "V"
			JHO->( FieldPut( FieldPos(aDadosJHO[nX][1]), aDadosJHO[nX][2] ) )
		Endif
	Next nX
	
	If Type("aMemos") == "A"
		For nInd := 1 To Len(aMemos)
			cMemo := aMemos[nInd][2]
			If	nOpc == 3		//Inclusao
				JHO->( MSMM(,TamSx3(aMemos[nInd][2])[1],,&cMemo,1,,,"JHO",aMemos[nInd][1]) )
			Else
				JHO->( MSMM(&(aMemos[nInd,1]),TamSx3(aMemos[nInd][2])[1],,&cMemo,1,,,"JHO",aMemos[nInd][1]) )
			EndIf
		Next
	EndIf
	
	JHO->( msUnlock() )
	
	JHP->( dbSetOrder(1) )
	For nX := 1 to Len(aColsF1)
		If aColsF1[nX][Len(aColsF1[nX])]
			If dbSeek(xFilial("JHP")+M->JHO_CODFAM+aColsF1[nX][nPosItem])
				RecLock("JHP",.F.)
				JHP->( dbDelete() )
				JHP->( MsUnlock() )
			Endif
		Else
			if JHP->( dbSeek(xFilial("JHP")+M->JHO_CODFAM+aColsF1[nX][nPosItem] ) )
				Reclock( "JHP", .F. )
			else
				Reclock( "JHP", .T. )
				JHP->JHP_FILIAL := xFilial( "JHP" )
				JHP->JHP_CODFAM := JHO->JHO_CODFAM
				JHP->JHP_ITEM := aColsF1[nX][nPosItem]
			endif
			
			for nY := 1 to len( aHeaderF1 )
				if aHeaderF1[nY,10] <> "V"
					JHP->( FieldPut( FieldPos( aHeaderF1[nY,2] ), aColsF1[nX,nY] ) )
				endif
			next nY
			JHP->( MsUnlock() )
		endif
	next nX
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณFaz a gravacao do JHQ - Familias x Veํculos               ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JHQ->( dbSetOrder(1) )
	For nX := 1 to Len(aColsF2)
		If aColsF2[nX][Len(aColsF2[nX])]
			If JHQ->( dbSeek(xFilial("JHQ")+M->JHO_CODFAM+aColsF2[nX][nPosItem2]) )
				RecLock("JHQ",.F.)
				JHQ->( dbDelete() )
				JHQ->( MsUnlock() )
			Endif
		else
			if JHQ->( dbSeek(xFilial("JHQ")+M->JHO_CODFAM+aColsF2[nX][nPosItem2]) )
				RecLock("JHQ",.F.)
			else
				RecLock("JHQ",.T.)
				JHQ->JHQ_FILIAL := xFilial("JHQ")
				JHQ->JHQ_CODFAM := JHO->JHO_CODFAM
				JHQ->JHQ_ITEM 	:= aColsF2[nX][nPosItem2]
			endif

			for nY := 1 to len( aHeaderF2 )
				if aHeaderF2[nY,10] <> "V"
					JHQ->( FieldPut( FieldPos( aHeaderF2[nY,2] ), aColsF2[nX,nY] ) )
				endif
			next nY
			JHQ->( MsUnlock() )
		Endif
	Next nX
endif

If lAC905Grv
	ExecBlock("AC905Grv",.F.,.F., {nOpc})
EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC905Pais บAutor  ณRafael Rodrigues    บ Data ณ  11/29/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida os membros PAI e MAE                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC905Pais()
Local nPos	:= aScan( aCols, {|x| x[GDFieldPos("JHP_ITEM")] == &(ReadVar()) } )
Local lRet	:= .T.

if nPos == 0
	Aviso( STR0009, "Membro nใo encontrado na famํlia. Digite um identificado de membro vแlido.", {"Ok"} )
	lRet := .F.
elseif nPos == n
	Aviso( STR0009, "O membro nใo pode ser parente de si pr๓prio. Indique um membro vแlido.", {"Ok"} )
	lRet := .F.
endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC905PlacaบAutor  ณRafael Rodrigues    บ Data ณ  11/29/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida placas repetidas                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC905Placa()
Local nPos	:= aScan( aCols, {|x| x[GDFieldPos("JHQ_PLACA")] == &(ReadVar()) } )
Local lRet	:= .T.

if nPos > 0 .and. nPos <> n
	lRet := .F.
elseif nPos == n .and. n < len( aCols )
	nPos := aScan( aCols, {|x| x[GDFieldPos("JHQ_PLACA")] == &(ReadVar()) }, n+1 )
	if nPos > 0
		lRet := .F.
	endif
endif

if !lRet	
	Aviso( STR0009, "Esta placa jแ se encontra cadastrada para esta famํlia.", {"Ok"} )
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAjustaSX  บAutor  ณViviane Miam        บ Data ณ 04/10/2006  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao que limpa o X3_RELACAO, no campo JHO_CODFAM, criado บฑฑ
ฑฑบ          ณ pelo update updge02, indevidamente.                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA905                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaSX()

SX3->( dbSetOrder(2) )

  
if SX3->( dbseek("JHP_DTNASC")) .and. (Alltrim(SX3->X3_RELACAO) <> 'CTOD(" ")' ) 

	RecLock("SX3",.F.)
	SX3->X3_RELACAO	:= 'CTOD(" ")'
	SX3->( msUnlock() )

EndIf
//limpar o campo x3_relacao que foi com valor indevidamente no update
if SX3->( dbSeek("JHO_CODFAM") .and. Upper(Alltrim(X3_RELACAO)) <> "")
	RecLock("SX3",.F.)
	SX3->X3_RELACAO	:= ""
	SX3->( msUnlock() )
Endif

Return Nil
                                                   
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ MenuDEF  บ Autor ณKaren Honda         บ Data ณ05/05/2009   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Implementa menu funcional                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Menus                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MenuDef()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define Array contendo as Rotinas a executar do programa               ณ
//ณ ----------- Elementos contidos por dimensao ------------              ณ
//ณ 1. Nome a aparecer no cabecalho                                       ณ
//ณ 2. Nome da Rotina associada                                           ณ
//ณ 3. Usado pela rotina                                                  ณ
//ณ 4. Tipo de Transao a ser efetuada                                   ณ
//ณ    1 - Pesquisa e Posiciona em um Banco de Dados                      ณ
//ณ    2 - Simplesmente Mostra os Campos                                  ณ
//ณ    3 - Inclui registros no Bancos de Dados                            ณ
//ณ    4 - Altera o registro corrente                                     ณ
//ณ    5 - Remove o registro corrente do Banco de Dados                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local  aRotina	  	:= 	{ 	{ STR0001, "axPesqui" 	, 0, 1},; 		 //"Pesquisar"
							{ STR0002, "ACA905Mnt"	, 0, 2},;	 	 //"Visualizar"
							{ STR0003, "ACA905Mnt"	, 0, 3},; 		 //"Incluir"
							{ STR0004, "ACA905Mnt"	, 0, 4},; 		 //"Alterar"
							{ STR0005, "ACA905Mnt"	, 0, 5}} 		 //"Excluir"

Return aRotina