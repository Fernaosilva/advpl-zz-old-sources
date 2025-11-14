#Include "fileio.ch"
#Define Confirma 1
#Define Redigita 2
#Define Abandona 3              
#Include "PROTHEUS.CH"
#INCLUDE "GPEA600.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPEA600  ³ Autor ³ Kelly Soares          ³ Data ³ 08.11.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Controle da Ficha do Funcionario                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestao Publica                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Gustavo|10/01/07³Melhor³Inclusao da funcao MenuDef() para versao  ³±±
±±³			   ³	    ³      ³ 9.12.		                              ³±± 
±±³Francisco Jr|09/02/10³002446³Compatibilizar para Gestao Corporativa.   ³±±
±±³			   ³	    ³  2010³      		                              ³±± 
±±³Emerson Camp³22/11/10³025023|Ajuste para nova interface 11. Projeto    ³±± 
±±³            ³        ³  2010³versão 11.5                               ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GPEA600

LOCAL cFiltraSRA			//Variavel para filtro
LOCAL aIndexSRA	:= {}		//Variavel Para Filtro

Private bFiltraBrw := {|| Nil}		//Variavel para Filtro
//--Monta o Array com os Campos do sx3 e quando usado marca com x
Private aDicio  := {}          
Private aDicioT := {}			//Array contendo os campos do SX3
Private aDicioW	:= {} 			//Array auxiliar do aDicioT
Private nAgrup	:= 01
Private nCampo	:= 0

Private aGrupos := {}
Private aFotos	:= {}                      

// Arrays para Definicao dos campos a serem impressos no cabecalho
Private aLista1   := {}  // Cadastrais
Private aLista2   := {}  // Funcionais
Private aLista3   := {}  // No. Documentos
Private aListaX   := {}  // Campos Selecionados

// Iniciar os grupos com nomes padrao
aAdd(aDicioT, "Agrup " + "01 01" + Space(2) + OemToAnsi(STR0045) + Space(42-Len(STR0045)) + "SR8") // "Ausencias" 
aAdd(aDicioT, "Agrup " + "02 02" + Space(2) + OemToAnsi(STR0041) + Space(42-Len(STR0041)) + "SRF") // "Controle Dias de Direito"
aAdd(aDicioT, "Agrup " + "03 03" + Space(2) + OemToAnsi(STR0047) + Space(42-Len(STR0047)) + "RG1") // "Lanctos Fixos"
aAdd(aDicioT, "Agrup " + "04 04" + Space(2) + OemToAnsi(STR0046) + Space(42-Len(STR0046)) + "SRE") // "Transferencias"

/*/
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Acerta o Dicionario de Dados do SRA para uso no Pyme		   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
IF FindFunction( "Pyme_Dic_Ajust" )
	Pyme_Dic_Ajust( "SRA" , .F. )
EndIf

dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("SRA")
While ! Eof() .And. SX3->X3_ARQUIVO = 'SRA'
	uCampo := SX3->X3_CAMPO
	If (__lPyme	.and. SX3->X3_PYME="N" ) 
		SX3->(dbSkip())
		loop
	Endif
	nCampo := nCampo + 1
		
	// Considerar campos das pastas 1, 2 e 3.
	If (SX3->X3_FOLDER $ "123") .AND. !(SX3->X3_VISUAL == "V") .AND. !(SX3->X3_CONTEXT == "V")
		 
	    If cPaisLoc == "BRA"
	    	If X3USO(SX3->X3_USADO)
				If (Upper(AllTrim(X3Titulo())) == Upper(STR0036)) .or. (Upper(AllTrim(X3Titulo())) == Upper(STR0037))
					Aadd(aDicioT," "+X3Titulo()+Space(12)+SX3->X3_FOLDER+CHR(179)+"[ ]"+ Space(5) + SX3->X3_CAMPO+Space(3)+STRZERO(SX3->X3_tamanho,3)+STRZERO(SX3->X3_DECIMAL,2)+ strzero(nAgrup,2)+ Strzero(nCampo,3) )
				Else
					Aadd(aDicioT,X3Titulo()+Space(13)+SX3->X3_FOLDER+CHR(179)+"[ ]"+ Space(5) + SX3->X3_CAMPO+Space(3)+STRZERO(SX3->X3_tamanho,3)+STRZERO(SX3->X3_DECIMAL,2)+ strzero(nAgrup,2)+ Strzero(nCampo,3) )
				Endif
			Endif
		Else
			If X3USO(SX3->X3_USADO) .Or. !Empty(Substr(X3RESERV(SX3->X3_RESERV),8,1))
				If (Upper(AllTrim(X3Titulo())) == Upper(STR0036)) .or. (Upper(AllTrim(X3Titulo())) == Upper(STR0037))
					Aadd(aDicioT," "+X3Titulo()+Space(12)+SX3->X3_FOLDER+CHR(179)+"[ ]"+  Space(5) + SX3->X3_CAMPO+Space(3)+STRZERO(SX3->X3_tamanho,3)+STRZERO(SX3->X3_DECIMAL,2)+ strzero(nAgrup,2)+ Strzero(nCampo,3) )
				Else
					Aadd(aDicioT,+X3Titulo()+Space(13)+SX3->X3_FOLDER+CHR(179)+"[ ]"+  Space(5) + SX3->X3_CAMPO+Space(3)+STRZERO(SX3->X3_tamanho,3)+STRZERO(SX3->X3_DECIMAL,2)+ strzero(nAgrup,2)+ Strzero(nCampo,3) )
				Endif
			Endif
		EndIf
		
	Endif	
	dbSkip()
Enddo

Private aRotina := MenuDef() // ajuste para versao 9.12 - chamada da funcao MenuDef() que contem aRotina														}

cCadastro := OemToAnsi(STR0008)  //"Ficha do Funcionario"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o Arquivo Esta Vazio                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !ChkVazio("SRA")
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa o filtro utilizando a funcao FilBrowse                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFiltraRh := CHKRH("GPEA600","SRA","1")
bFiltraBrw 	:= {|| FilBrowse("SRA",@aIndexSRA,@cFiltraRH) }
Eval(bFiltraBrw)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SRA")
mBrowse( 6, 1,22,75,"SRA",,,,,,fCriaCor() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleta o filtro utilizando a funcao FilBrowse                     	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
EndFilBrw("SRA",aIndexSra)

Return


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Gp600Config   ³ Autor ³ Kelly Soares     ³ Data ³08.11.05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Apresenta tela para escolha dos campos que serao impressos ³±±
±±³          ³ no cabecalho da ficha.							          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpea600GP                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Gp600Config()

Local bSet15
Local bSet24 
Local oDlg
Local oBtn1
Local oBtn2
Local oBtn3
Local oBtn4
Local aButtons := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaração de arrays para dimensionar tela		                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}
Local aGDCoord		:= {}

Private nTotal := 0

Private oBVerde := LoadBitmap( GetResources(), "BR_VERDE" )
Private oBCinza := LoadBitmap( GetResources(), "BR_CINZA" )
Private oFont1
Private oFont2
Private oAcima
Private oAbaixo
Private oLbx1
Private oLbx2
Private cLbx1
Private cLbx2          
Private oPastas
Private cPastas

Private aPastas := {OemToAnsi(STR0038),; // "1 - CADASTRAIS"
					OemToAnsi(STR0039),; // "2 - FUNCIONAIS" 
					OemToAnsi(STR0040)}  // "3 - No. DOCUMENTOS"                                                       

// Carregar dados do arquivo FCH
Gp600CarregaFCH()
      
// Monta os ListBox
fMontaLbx(aDicioW)

aAdd(aButtons, { Nil , { || aCopyTab := fCopia(),SetKey( VK_F4 , bCopy ) }  , OemToAnsi(STR0018) } ) 
aAdd(aButtons, { Nil , { || fColar( aCopyTab,.T. ),SetKey( VK_F5 , bPaste ) }  , OemToAnsi(STR0019) } ) 
aAdd(aButtons, { Nil , {|| fGrupos(aGrupos)}  , OemToAnsi(STR0049) } ) 

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdvSize		:= MsAdvSize()
aAdvSize[5]	:=	(aAdvSize[5]/100) * 70	//horizontal
aAdvSize[6]	:=  (aAdvSize[6]/100) * 90	//Vertical
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }					 
aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
aObjSize	:= MsObjSize( aInfoAdvSize , aObjCoords )
aGdCoord	:= { (aObjSize[1,1]+3), (aObjSize[1,2]+5), (((aObjSize[1,3])/100)*45), (((aObjSize[1,4])/100)*65) }	//1,3 Vertical /1,4 Horizontal

DEFINE FONT oFont1  NAME "Arial"        SIZE 7,16 BOLD
DEFINE FONT oFont2  NAME "Arial"		SIZE 0,-11

DEFINE MSDIALOG oDlg FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5]  TITLE OemToAnsi(STR0009) PIXEL //##"Selecao de campos para o cabecalho da ficha"   10,30,400,585

@aGdCoord[1],aGdCoord[2] GROUP oGroup TO (((aObjSize[1,3])/100)*16),(aGdCoord[4]/2)-15 OF oDlg PIXEL //15,5,32,125
@aGdCoord[1],(aGdCoord[4]/2)+15 GROUP oGroup TO (((aObjSize[1,3])/100)*16),aGdCoord[4] OF oDlg PIXEL //15,150,32,270
@aGdCoord[1]+6,(aGdCoord[4]/100)*15 SAY OemToAnsi(STR0010) SIZE 120,07 PIXEL FONT oFont1 COLOR CLR_BLUE //##"Campos Disponiveis"20,30
@aGdCoord[1]+6,(aGdCoord[4]/100)*67 SAY OemToAnsi(STR0011) SIZE 120,07 PIXEL FONT oFont1 COLOR CLR_BLUE //##"Campos Selecionados"20,180

@aGdCoord[1]+45,aGdCoord[2] LISTBOX oLbx1 VAR cLbx1 FIELDS HEADER  Space(2),"" ; 
		 COLSIZES GetTextWidth(0,"X"),;
		         GetTextWidth(0,Replicate("X",26)),;
		SIZE (aGdCoord[4]/2)-15,aGdCoord[3] OF oDlg PIXEL 
		oLbx1:LHSCROLL	:= .F.
		oLbx1:LVSCROLL	:= .T.
		oLbx1:nFreeze	:= 1             
		oLbx1:nAt		:= 1
		oLbx1:bLine:= { || {oBVerde , If(len(&("aLista"+cPastas))>0,&("aLista"+cPastas)[oLbx1:nAt][1],) } }		

@aGdCoord[1]+45,(aGdCoord[4]/2)+15 LISTBOX oLbx2 VAR cLbx2 FIELDS HEADER Space(2),"" ; 
		COLSIZES GetTextWidth(0,"X"),;
		         GetTextWidth(0,Replicate("X",26)),;
		SIZE aGdCoord[4]/2,aGdCoord[3] OF oDlg PIXEL
		oLbx2:SetArray(aListaX)
		oLbx2:LHSCROLL	:= .F.
		oLbx2:LVSCROLL	:= .T.
		oLbx2:nFreeze	:= 1
		oLbx2:nAt		:= 1
		oLbx2:bLine:= { || {If((Upper(AllTrim(aListaX[oLbx2:nAt][1])) == Upper(AllTrim(STR0036))) .or. (Upper(AllTrim(aListaX[oLbx2:nAt][1])) == Upper(AllTrim(STR0037))) ,oBCinza,oBVerde) , If(len(aListaX)>0,aListaX[oLbx2:nAt][1],) } }		

@aGdCoord[1]+30,aGdCoord[2] MSCOMBOBOX oPastas		VAR cPastas		ITEMS aPastas	SIZE 105,015  OF oDlg PIXEL ;
        ON CHANGE ( fTrocaLbx(SubStr(cPastas,1,1)) )
		oPastas:Setitems(aPastas)
		oPastas:Refresh()

@ aGdCoord[1]+105,aGdCoord[4]-15 BTNBMP oBtn1 RESOURCE "NEXT"   SIZE 25,25 DESIGN ACTION fMoveItem(1,.T.,oLbx1:nAt,SubStr(cPastas,1,1)) OF oDlg PIXEL
oBtn1:CTOOLTIP := STR0012 //##"Mover o campo selecionado"
@ aGdCoord[1]+125,aGdCoord[4]-15 BTNBMP oBtn2 RESOURCE "PGNEXT" SIZE 25,25 DESIGN ACTION fMoveItem(1,.F.,oLbx1:nAt,SubStr(cPastas,1,1)) OF oDlg PIXEL
oBtn2:CTOOLTIP := STR0013 //##"Mover todos os campos"
@ aGdCoord[1]+155,aGdCoord[4]-15 BTNBMP oBtn3 RESOURCE "PREV"   SIZE 25,25 DESIGN ACTION fMoveItem(2,.T.,oLbx2:nAt,SubStr(cPastas,1,1)) OF oDlg PIXEL
oBtn3:CTOOLTIP := STR0014 //##"Remover o campo selecionado"
@ aGdCoord[1]+175,aGdCoord[4]-15 BTNBMP oBtn4 RESOURCE "PGPREV" SIZE 25,25 DESIGN ACTION fMoveItem(2,.F.,oLbx2:nAt,SubStr(cPastas,1,1)) OF oDlg PIXEL
oBtn4:CTOOLTIP := STR0015 //##"Remover todos os campos"
nOpca := 0

@ aGdCoord[1]+30,(aGdCoord[4]/2)+15  BUTTON oAcima 		PROMPT STR0016	SIZE 58,11	OF oDlg	PIXEL ACTION fMoveCimaBaixo(1,oLbx2:nAt,@oLbx2,@aListaX) FONT oFont2	//"Mover Acima"
@ aGdCoord[1]+30,(aGdCoord[4]/2)+75  BUTTON oAbaixo		PROMPT STR0017	SIZE 58,11	OF oDlg	PIXEL ACTION fMoveCimaBaixo(2,oLbx2:nAt,@oLbx2,@aListaX) FONT oFont2	//"Mover Abaixo"

bSet15 := {||nopca:=1,oDlg:End()}
bSet24 := {||oDlg:End()}

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg , bSet15 , bSet24 , Nil , aButtons ) CENTERED

If nOpca == Confirma
	Gp600AtualizaFCH()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a integridade da janela                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAlias := "SRA"
dbSelectArea(cAlias)

Return .F.


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Gp600CarregaFCH ³Autor³Kelly Soares      ³ Data ³08.11.05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza a array de campos de acordo com o arquivo FCH     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpea600GP                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Gp600CarregaFCH()

Local cFile1  	:= "FICHAGSP.FCH"
Local aDicFch 	:= {}
Local cDet 		:= ""
Local n
Local nTamArq
Local nBuffer
Local nHdl
Local nContador := 0    
Local nAgrupa   := 0
Local cBuffer

aGrupos := {}
aDicioW := {}

If !File("FICHAGSP.FCH")

	nHdl := MSFCREATE(cFile1,FC_NORMAL)
	If nHdl == -1   .or. fError() # 0 
		Help(" ",1,"SAVECONS")
	Else    
		For n := 1 to Len(aDicioT)
			If Left(aDicioT[n],5) == "Agrup"
				aAdd(aGrupos,aDicioT[n])
				cDet := aDicioT[n] + Chr(13) + Chr(10)
				fWrite(nHdl,cDet,Len(cDet))	
			Else
				nTotal := Len(aDicioT[n])
				If (Substr(aDicioT[n],29,1) == "X") .or. ;
				   (Upper(AllTrim(Substr(aDicioT[n],1,25))) == Upper(AllTrim(STR0036))) .or. ; // nome
	               (Upper(AllTrim(Substr(aDicioT[n],1,25))) == Upper(AllTrim(STR0037)))		  // matricula
					nContador := nContador + 1
					aAdd(aDicioW,Substr(aDicioT[n],1,27) + "[X] " + StrZero(nContador,3) + Substr(aDicioT[n],35,nTotal-34))
					cDet := aDicioW[nContador] + Chr(13) + Chr(10)
				Else 
					cDet := aDicioT[n] + Chr(13) + Chr(10)
					aAdd(aDicioW,aDicioT[n])					
				Endif
				fWrite(nHdl,cDet,Len(cDet))	
			Endif
		Next

	EndIf  

Else

	//Abertura e gravacao (FO_READWRITE) e compartilhamento (FO_SHARED)
	nHdl  := Fopen(cfile1,2+64)	

	If nHdl <= 0
		return .f. 
	EndIf
	
	cString	:= FReadStr(nHdl,60)
	nBuffer	:= 60
	
	nTamArq := fSeek(nHdl,0,2)
	fSeek(nHdl,0,0)
	nFor := nTamArq / nBuffer
	cBuffer	:= space(nBuffer)
	FRead(nHdl,@cBuffer,nBuffer)
	
	For n=1 to nFor
		Aadd(aDicFch,cBuffer)
		cBuffer	:= space(nBuffer)
		FRead(nHdl,@cBuffer,nBuffer)
	Next n
        
	aSort(aDicioT,,,{|x,y| Substr(x,50,1) < Substr(y,50,1) } )
	
	For n:= 1 to Len(aDicioT)
		If Left(aDicioT[n],5) == "Agrup"
			aAdd(aGrupos,Left(aDicFch[n],58))
		Else
			nPos := Ascan(aDicFch,{ |x| Subs(x,36,10)=Subs(aDicioT[n],36,10) })
			If nPos > 0
				If (Upper(AllTrim(Substr(aDicioT[n],1,25))) == Upper(AllTrim(STR0036))) .or. ; //nome
	               (Upper(AllTrim(Substr(aDicioT[n],1,25))) == Upper(AllTrim(STR0037)))		 // matricula
					aDicioT[n] := Subs(ADicioT[n],1,28)+'X]'+Subs(aDicFch[nPos],31,5)+Subs(aDicioT[n],36,18)+Subs(aDicioT[n],54,2)+Subs(aDicioT[n],56,3)				//mantem a ordem do SX3 para ser alterada pelo usuario
				Else
					aDicioT[n] := Subs(ADicioT[n],1,28)+Subs(aDicFch[nPos],29,1)+']'+Subs(aDicFch[nPos],31,5)+Subs(aDicioT[n],36,18)+Subs(aDicioT[n],54,2)+Subs(aDicioT[n],56,3)				//mantem a ordem do SX3 para ser alterada pelo usuario
				Endif
				aAdd(aDicioW,aDicioT[n])		
			Endif
		Endif
	Next n

Endif
FClose(nHdl) //Fecha o arquivo e grava no disco

aSort(aDicioT,,,{|x,y| Substr(x,1,25) < Substr(y,1,25) } )

Return Nil


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fMontaLbx    ³ Autor ³ Kelly Soares    ³ Data ³ 17.11.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que efetua a montagem dos listbox                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Gp600Config                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fMontaLbx(aArray)

Local nX
Local nPos := 0
Local aAux := aArray

aLista1   := {}  
aLista2   := {}  
aLista3   := {}  
aListaX   := {} 

// Marca "X" no Nome
nPos := Ascan(aArray,{ |x| AllTrim(Upper(Subs(x,1,25))) == Upper(AllTrim(STR0036)) })
If nPos > 0
	aArray[nPos]:=SubStr(aArray[nPos],1,28) + "X" + SubStr(aArray[nPos],30,len(aArray[nPos])-29)
	aAdd(aListaX,{UPPER(SubStr(aArray[nPos],1,25)),SubStr(aArray[nPos],26,1)})
Endif

// Marca "X" na Matricula
nPos := Ascan(aArray,{ |x| AllTrim(Upper(Subs(x,1,25))) == Upper(AllTrim(STR0037)) })
If nPos > 0
	aArray[nPos]:=SubStr(aArray[nPos],1,28) + "X" + SubStr(aArray[nPos],30,len(aArray[nPos])-29)
	aAdd(aListaX,{UPPER(SubStr(aArray[nPos],1,25)),SubStr(aArray[nPos],26,1)})
Endif

aSort(aArray,,,{|x,y| Substr(x,29,1)+Substr(x,32,3) < Substr(y,29,1)+Substr(y,32,3)}) // Pastas

nPos := Ascan(aArray,{ |x| Substr(x,29,1) == "X" })
If nPos > 0
	While (nPos<=len(aArray)) .and. (Substr(aArray[nPos],29,1) == "X")
		If !(Upper(AllTrim(Substr(aArray[nPos],1,25))) == Upper(AllTrim(STR0036))) .and. ; // nome
           !(Upper(AllTrim(Substr(aArray[nPos],1,25))) == Upper(AllTrim(STR0037)))        // matricula	
			aAdd( aListaX , { UPPER(SubStr(aArray[nPos],1,25)) , SubStr(aArray[nPos],26,1) } )					       	
		Endif
		nPos += 1	
	Enddo		
Endif

aSort(aAux,,,{|x,y| Substr(x,26,1) < Substr(y,26,1)}) // Pastas

For nX := 1 to Len(aAux)

	If !(Substr(aAux[nX],29,1) == "X") .and. ;
	   !(Upper(AllTrim(Substr(aAux[nX],1,25))) == Upper(AllTrim(STR0036))) .and. ; // nome
       !(Upper(AllTrim(Substr(aAux[nX],1,25))) == Upper(AllTrim(STR0037)))        // matricula	
		aAdd( &("aLista"+ Substr(aAux[nX],26,1)) , { UPPER(SubStr(aAux[nX],1,25)) , Substr(aAux[nX],26,1) } )		
	Endif							

Next nX

For nX := 1 to 3
	aSort(&("aLista"+Str(nX,1)),,,{|x,y| x[1] < y[1] })
Next nX

Return


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fTrocaLbx    ³ Autor ³ Kelly Soares    ³ Data ³ 17.11.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza o listbox1 de acordo com a escolha do combo.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Gp600Config                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fTrocaLbx(cOpcao)

aSort(&("aLista"+cOpcao),,,{|x,y| x[1] < y[1] }) // Pastas

oLbx1:SetArray(&("aLista"+cOpcao))
oLbx1:bLine:= { || {oBVerde , If(len(&("aLista"+cOpcao))>0,&("aLista"+cOpcao)[oLbx1:nAt][1],) } }
oLbx1:Refresh(.T.)

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp600Ficha  ³ Autor ³ Mauro Sergio        ³ Data ³ 23.04.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Visualizacao dos campos configurados para o cabecalho 	  ³±±
±±³			 ³ (Dados Cadastrais)         							      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEA600GP                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
FUNCTION gp600Ficha(cAlias,nReg,nOpc,aAcho,aCpos,nColMens,cMensagem,cTudoOk)

Local cFile1	:= "FICHAGSP.FCH"
LOCAL LVar01  	:= 1
Local nOpcA		:= 0
Local cCpoFil	:= ""
Local nSavRec := RecNo()

Local aAdvSize	:= {}
Local aInfoAdvSize:= {}
Local aObjCoords	:= {}
Local aObjSize	:= {} 

PRIVATE uCampo
PRIVATE aTELA[0][0],aGETS[0]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se esta' alterando um registro da mesma filial               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCpoFil := Subs(cAlias,2,2)+"_FILIAL"
IF TYPE(cCpoFil) != "U"
	If &cCpoFil != cFilial
		Help(" ",1,"A000FI")
		Return 3
	EndIf
ENDIF

Gp600CarregaFCH()

//--Monta o array com os campos do SRA que aparecem na ficha
aAcho := {}
Aeval(aDicioT,{|x| If(Substr(x,29,1)== "X", Aadd(aAcho, Subs(x,36,10)  ),"") }) 
//--Inclusao do campo para nao apresentar automaticamente os campos de usuario.
Aadd(aAcho, "NOUSER    " ) 

If Len(aAcho) = 0
	Return
Endif


//If !SoftLock(cAlias)
//    Return 3
//Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva a integridade dos campos de Bancos de Dados            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("SRA")
While ( !Eof() .And. SX3->X3_ARQUIVO == "SRA" )
	uCampo := SX3->X3_CAMPO
	IF ( SX3->X3_CONTEXT == "V" )
		M->&(uCampo) := CriaVar(SX3->X3_CAMPO)
	Else
		M->&(uCampo) := SRA->( FieldGet(FieldPos(uCampo)) )
	EndIf
	dbSelectArea("SX3")
	dbSkip()
EndDo


SET CENTURY ON

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia para processamento dos Gets                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdvSize		:= MsAdvSize()
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 } 
aAdd( aObjCoords , { 015 , 000 , .T. , .T. } )
aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )

DEFINE MSDIALOG oDlg TITLE OemToAnsi( cCadastro ) From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL 
nReg :=IIF(nReg==NIL,RecNo(),nReg) 
If nColMens != nil 
	nOpcA:=EnChoice( cAlias, nReg, 2, ,"CRA","",aAcho,aObjSize[1],aCpos,,nColMens,cMensagem)
Else
	nOpcA:=EnChoice( cAlias, nReg, 2, ,"CRA","",aAcho,aObjSize[1],aCpos)
Endif
nOpca := 3

ACTIVATE MSDIALOG oDlg  ON INIT FGPchoiceBar(oDlg,{|| nOpca := 1,oDlg:End(),.F. },{|| nOpca := 3,oDlg:End()}) 

If nTData == 8
	SET CENTURY OFF
Else
	SET CENTURY ON
Endif

dbSelectArea("SRA")
dbGoTo(nSavRec)
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FchoiceBar³ Autor ³ ARy Medeiros          ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Enchoicebar da tela de Definicoes.                   	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FGPchoiceBar(oDlg,bOk,bCancel)

Local bCopy			:= { || NIL }			//-- Botao Copiar
Local bPaste		:= { || NIL }			//-- Botao Colar 
Local aCopyTab	:= {}

Local oBar, bSet15, bSet24, lOk, oBtOk, oBtCan
Local oBtCop, oBtPas, oBtCalc, oBtPrn, oBtSpo,oBtHlp,oBtFoto,oBtAgrup

Local lVolta :=.f.

DEFINE BUTTONBAR oBar SIZE 25,25 3D TOP OF oDlg

bCopy		:= { || aCopyTab := fCopia() }
bPaste		:= { || fColar( aCopyTab,.T. ) }

DEFINE BUTTON oBtCop 	RESOURCE "S4WB005N"  	OF oBar GROUP 	ACTION Eval( bCopy )														TOOLTIP OemToAnsi(STR0018)	// "Copiar"
SetKey( VK_F4 , bCopy )                                                                                                                                                                  
oBtCop:cTitle := STR0018 // "Copiar"

DEFINE BUTTON oBtPas 	RESOURCE "S4WB007N"  	OF oBar GROUP 	ACTION Eval( bPaste )														TOOLTIP OemToAnsi(STR0019)	// "Colar"
SetKey( VK_F5 , bPaste )                                                                                                                                                                
oBtPas:cTitle := STR0019 //"Colar"

DEFINE BUTTON oBtCalc	RESOURCE "S4WB008N"		OF oBar GROUP	ACTION Calculadora()											   			TOOLTIP OemToAnsi(STR0021)	//"Calculadora..."
oBtCalc:cTitle := STR0020 //"Calc."

DEFINE BUTTON oBtPrn	RESOURCE "S4WB010N"		OF oBar 		ACTION OurSpool()															TOOLTIP OemToAnsi(STR0023)	//"Gerenciador de Impressao"
oBtPrn:cTitle := STR0022 //"Spool"

DEFINE BUTTON oBtHlp	RESOURCE "S4WB016N"		OF oBar GROUP 	ACTION HelProg()															TOOLTIP OemToAnsi(STR0025)	//"Help de Programa"
oBtHlp:cTitle := STR0024 //"Ajuda"

DEFINE BUTTON oBtFoto	RESOURCE "MAQFOTO" 		OF oBar GROUP	ACTION GPEFOTOGP()		TOOLTIP OeMToAnsi(STR0026)	//"Foto"
oBtFoto:cTitle := STR0026 //"Foto"

DEFINE BUTTON oBtOk 	RESOURCE STR0027 		OF oBar GROUP ACTION ( lLoop:=lVolta,lOk:=Eval(bOk)) TOOLTIP STR0027  //"OK""
SetKEY(15,oBtOk:bAction)
oBtOk:cTitle:= STR0027 //"OK"

DEFINE BUTTON oBtCan 	RESOURCE STR0028		OF oBar ACTION ( lLoop:=.f.,Eval(bCancel),ButtonOff(bSet15,bSet24,.T.)) TOOLTIP STR0029  //"CANCEL""
SetKEY(24,oBtCan:bAction)
oBtCan:cTitle:= STR0029 //"Cancelar"

oDlg:bSet15 := oBtOk:bAction
oDlg:bSet24 := oBtCan:bAction
oBar:bRClicked := {|| AllwaysTrue()}

Return nil


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fGrChoBar³ Autor ³ Kelly Soares          ³ Data ³ 18/11/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Enchoicebar da tela de Grupos.                       	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fGrChoBar(oDlg,bOk,bCancel)

Local bCopy			:= { || NIL }			//-- Botao Copiar
Local bPaste		:= { || NIL }			//-- Botao Colar 
Local aCopyTab	:= {}

Local oBar, bSet15, bSet24, lOk, oBtOk, oBtCan
Local oBtCop, oBtPas, oBtCalc, oBtPrn, oBtSpo,oBtHlp,oBtAgrup

Local lVolta :=.f.

DEFINE BUTTONBAR oBar SIZE 25,25 3D TOP OF oDlg

bCopy		:= { || aCopyTab := fCopia() }
bPaste		:= { || fColar( aCopyTab,.T. ) }

DEFINE BUTTON oBtCop 	RESOURCE "S4WB005N"  	OF oBar GROUP 	ACTION Eval( bCopy )														TOOLTIP OemToAnsi(STR0018)	// "Copiar"
SetKey( VK_F4 , bCopy )                                                                                                                                                                  
oBtCop:cTitle := STR0018 // "Copiar"

DEFINE BUTTON oBtPas 	RESOURCE "S4WB007N"  	OF oBar GROUP 	ACTION Eval( bPaste )														TOOLTIP OemToAnsi(STR0019)	// "Colar"
SetKey( VK_F5 , bPaste )                                                                                                                                                                
oBtPas:cTitle := STR0019 //"Colar"

DEFINE BUTTON oBtCalc	RESOURCE "S4WB008N"		OF oBar GROUP	ACTION Calculadora()											   			TOOLTIP OemToAnsi(STR0021)	//"Calculadora..."
oBtCalc:cTitle := STR0020 //"Calc."

DEFINE BUTTON oBtPrn	RESOURCE "S4WB010N"		OF oBar 		ACTION OurSpool()															TOOLTIP OemToAnsi(STR0023)	//"Gerenciador de Impressao"
oBtPrn:cTitle := STR0022 //"Spool"

DEFINE BUTTON oBtHlp	RESOURCE "S4WB016N"		OF oBar GROUP 	ACTION HelProg()															TOOLTIP OemToAnsi(STR0025)	//"Help de Programa"
oBtHlp:cTitle := STR0024 //"Ajuda"

DEFINE BUTTON oBtAgrup	RESOURCE "S4WB005N" 	OF oBar			ACTION fGrupos(aGrupos)					                     		TOOLTIP OemToAnsi(STR0050)	//"Alterar nomes dos grupos"
oBtAgrup:cTitle:= STR0049 //"Grupos"

DEFINE BUTTON oBtOk 	RESOURCE STR0027 		OF oBar GROUP ACTION ( lLoop:=lVolta,lOk:=Eval(bOk)) TOOLTIP STR0027  //"OK""
SetKEY(15,oBtOk:bAction)
oBtOk:cTitle:= STR0027 //"OK"

DEFINE BUTTON oBtCan 	RESOURCE STR0028		OF oBar ACTION ( lLoop:=.f.,Eval(bCancel),ButtonOff(bSet15,bSet24,.T.)) TOOLTIP STR0029  //"CANCEL""
SetKEY(24,oBtCan:bAction)
oBtCan:cTitle:= STR0029 //"Cancelar"

oDlg:bSet15 := oBtOk:bAction
oDlg:bSet24 := oBtCan:bAction
oBar:bRClicked := {|| AllwaysTrue()}

Return nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fGrupos() º Autor ³ Kelly Soares       º Data ³  18/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Permite a alteracao dos nomes dos grupos:				  º±±
±±º          ³ 1 - Controle Dias de Direito                               º±±
±±º          ³ 2 - Ausencias                                              º±±
±±º          ³ 3 - Transferencias                                         º±±
±±º          ³ 4 - Lanctos Fixos                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gp600Config                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fGrupos(aArray)

Local nX
Local nPos
Local cTitulo := ""
Local oFont1
Local oFont2
Local oDlg
Local oGroup
Local oGru
Local oBtn1
Local oBtn2
Local oBtn3
Local oCima
Local oBaixo

Local oOk
Local oNo

Local bSet15
Local bSet24

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaração de arrays para dimensionar tela		                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}
Local aGDCoord		:= {}

Private cDescr	  := space(20)
Private aGru	:= {}
Private aGruAux := {}

aSort(aArray,,,{|x,y| Substr(x,10,2) < Substr(y,10,2) } )

For nX := 1 to len(aArray)
	aAdd(aGruAux, {Substr(aArray[nX],14,30),Substr(aArray[nX],10,2),Right(aArray[nX],3)})
Next nX              

aGru := aGruAux

oOk := LoadBitmap( GetResources(), "Enable" )
oNo := LoadBitmap( GetResources(), "LBNO" )

	cTitulo := oEmToAnsi(STR0049)
		
	DEFINE FONT oFont1  NAME "Arial" BOLD	
	DEFINE FONT oFont2  NAME "Arial" SIZE 0,-13
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta as Dimensoes dos Objetos         					   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdvSize		:= MsAdvSize()
	aAdvSize[5]	:=	(aAdvSize[5]/100) * 55	//horizontal
	aAdvSize[6]	:=  (aAdvSize[6]/100) * 50	//Vertical
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }					 
	aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
	aObjSize	:= MsObjSize( aInfoAdvSize , aObjCoords )
	aGdCoord	:= { (aObjSize[1,1]+3), (aObjSize[1,2]+5), (((aObjSize[1,3])/100)*35), (((aObjSize[1,4])/100)*40) }	//1,3 Vertical /1,4 Horizontal
	
	DEFINE MSDIALOG oDlg FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] TITLE cTitulo PIXEL
	
	bSet15 := {|| fAtualizaGru(aGruAux) , oGru:Refresh() , oDlg:End()}
	bSet24 := {|| oGru:Refresh() , oDlg:End()}
	
	@ aGdCoord[1],aGdCoord[2] LISTBOX oGru		FIELDS HEADER ""	SIZE aGdCoord[4],aGdCoord[3] OF oDlg PIXEL FONT oFont2
		oGru:SetArray(aGru)
		oGru:LHSCROLL	:= .F.
		oGru:LVSCROLL	:= .T.
		oGru:bLine := { || { OemToAnsi(aGru[oGru:nAt][1]) } }
		oGru:Refresh()

		DEFINE SBUTTON oBtn1 FROM aGdCoord[3],aGdCoord[4]+15 TYPE 11 ENABLE OF oDlg PIXEL ACTION ( fEdiGrupo(@oGru,@aGruAux,oGru:nAT) , oGru:Refresh() )
		//DEFINE SBUTTON oBtn2 FROM 070,065 TYPE  1 ENABLE OF oDlg PIXEL ACTION ( fAtualizaGru(aGruAux) , oGru:Refresh() , oDlg:End() )
		//DEFINE SBUTTON oBtn3 FROM 070,095 TYPE  2 ENABLE OF oDlg PIXEL ACTION ( oGru:Refresh() , oDlg:End() )

		@ aGdCoord[1],aGdCoord[4]+15  BUTTON oCima 		PROMPT STR0016	SIZE 40,14	OF oDlg	PIXEL ACTION fMoveCimaBaixo(1,oGru:nAt,@oGru,@aGruAux)	//"Mover Acima"
		@ aGdCoord[1]+25,aGdCoord[4]+15  BUTTON oBaixo		PROMPT STR0017	SIZE 40,14	OF oDlg	PIXEL ACTION fMoveCimaBaixo(2,oGru:nAt,@oGru,@aGruAux) //"Mover Abaixo"

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg , bSet15 , bSet24 , Nil , Nil ) CENTERED
 	
	
	SETAPILHA()     

Return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fEdiGrupo ºAutor  ³kelly Soares        º Data ³  18/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Alterar o nome do grupo.                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³fGrupos                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fEdiGrupo(oGrAux,aLbx,nPosicao)

Local oDlg
Local nOpt1                      
Local oGroup
Local oFont1
Local oBtn

Local bSet15
Local bSet24

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaração de arrays para dimensionar tela		                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}
Local aGDCoord		:= {}

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdvSize		:= MsAdvSize()
aAdvSize[5]	:=	(aAdvSize[5]/100) * 55	//horizontal
aAdvSize[6]	:=  (aAdvSize[6]/100) * 40	//Vertical
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }					 
aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
aObjSize	:= MsObjSize( aInfoAdvSize , aObjCoords )
aGdCoord	:= { (aObjSize[1,1]+3), (aObjSize[1,2]+5), (((aObjSize[1,3])/100)*30), (((aObjSize[1,4])/100)*50) }	//1,3 Vertical /1,4 Horizontal

cDescr	:= space(30)

oOk := LoadBitmap( GetResources(), "Enable" )
oNo := LoadBitmap( GetResources(), "LBNO" )
	
	cTitulo := oEmToAnsi(STR0051)

	DEFINE FONT oFont1  NAME "Arial" BOLD
	
	DEFINE MSDIALOG oDlg FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] TITLE cTitulo PIXEL		
        bSet15  := {|| If(FGrupoValido(cDescr,aLbx,nPosicao),oDlg:End(),)}
        bSet24	:= {|| oDlg:End()}
		@ aGdCoord[1],aGdCoord[2]  GROUP oGroup TO aGdCoord[3],aGdCoord[4] OF oDlg  PIXEL COLOR CLR_BLUE
				   oGroup:SetFont(oFont1)

		@ aGdCoord[1]+5,aGdCoord[2]+5    say  OemtoAnsi(STR0052)		SIZE 65,17 OF oDlg PIXEL FONT oFont1
		@ aGdCoord[1]+5,aGdCoord[2]+35   Say  aLbx[nPosicao][1]			SIZE 100,07 OF oDlg PIXEL FONT oFont1 
		
		@ aGdCoord[1]+20,aGdCoord[2]+5   say  OemtoAnsi(STR0053)  		SIZE 65,17 OF oDlg PIXEL FONT oFont1
		@ aGdCoord[1]+20,aGdCoord[2]+35   GET  cDescr		      		SIZE 100,07 of oDlg PIXEL
			    
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg , bSet15 , bSet24 , Nil , Nil ) CENTERED
	    
Return


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fGrupoValido   ³ Autor ³ Kelly                 ³ Data ³ 21.11.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida o grupo informado na alteracao.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ fEdiGrupo()                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
                                                                 
Function fGrupoValido(cGrupo,aLbx1,nPosicao1)

Local lOk := .T.

If Len(AllTrim(cGrupo)) = 0
	lOk := .F.
	AVISO(OemToAnsi(STR0054),OemToAnsi(STR0055),{'OK'},,STR0054)  //"Atencao" ### "Nome do Grupo nao pode ficar em branco."
Else
	aLbx1[nPosicao1][1] := cGrupo
Endif	
	
Return lOk


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fGrupos() º Autor ³ Kelly Soares       º Data ³  18/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Permite a alteracao dos nomes dos grupos:				  º±±
±±º          ³ 1 - Controle Dias de Direito                               º±±
±±º          ³ 2 - Ausencias                                              º±±
±±º          ³ 3 - Transferencias                                         º±±
±±º          ³ 4 - Lanctos Fixos                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gp600Config                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fAtualizaGru(aAtuGru)

Local nX        
Local nHdl     
Local nPos
Local cFile := "FICHAGSP.FCH"  
Local cDet  := ""

// Atualiza a Array
For nX := 1 to Len(aAtuGru)
	nPos := Ascan( aGrupos, { |x| Substr(x,7,2) == aAtuGru[nX][2] } )	
	If nPos > 0
		aGrupos[nPos] := Substr(aGrupos[nPos],1,9) + StrZero(nX,2) +  Space(2) + aAtuGru[nX][1] + Space(12) + aAtuGru[nX][3]
	Endif
Next nX

// Atualiza o arquivo
If !File("FICHAGSP.FCH")
	nHdl := MSFCREATE(cFile,FC_NORMAL)
	If nHdl == -1   .or. fError() # 0 
		Help(" ",1,"SAVECONS")
	Endif
Else
	nHdl  := Fopen(cFile,2+64)	
Endif                     

For nX := 1 to Len(aGrupos)
	cDet := aGrupos[nX] + Chr(13) + Chr(10)
	fWrite(nHdl,cDet,Len(cDet))	
Next nX

FClose(nHdl)

Return


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ButtonOff  | Autor ³                     ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpea600                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ButtonOff(bSet15,bSet24,lOk)
DEFAULT lOk := .t.
IF lOk
	SetKey(15,bSet15)
	SetKey(24,bSet24)
EndIf

Return .T.



*******************
FUNCTION GPEFOTOGP()
*******************
Local oDlgF
Local oBmp

DEFINE MSDIALOG oDlgF FROM 12,40 TO 23,57 TITLE STR0026  //"Foto"  

@ 00,00 REPOSITORY oBmp OF ODLGF SIZE 60,73 

ACTIVATE MSDIALOG oDlgF ON INIT (oBmp:lStretch := .T.,ShowBitmap(oBmp,SRA->RA_BITMAP))

Return


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fMoveItem ³ Autor ³ Kelly Soares          ³ Data ³ 10.11.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Move itens de um Listbox para o outro.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nLBx        - Indica o LisBox origem                       ³±±
±±³          ³ lSoUmCampo  - Indica se dever move um campo ou todos       ³±±
±±³          ³ nPosLbx     - Posicao do elemento que sera movido       	  ³±±
±±³          ³ cOpcao      - Item selecionado no Combobox		       	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Gp600Config                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fMoveItem(nLbx,lSoUmCampo,nPosLbx,cOpcao)

Local nX, nQtdDel, nPos
Local aLbxOrig  := If(nLbx == 1, &("aLista"+cOpcao), aListaX)
Local aLbxDest  := If(nLbx == 1, aListaX, &("aLista"+cOpcao))
Local cCampo 	:= 	""
Local nQtde := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna caso esteja tentando mover de uma ListBox vazia		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aLbxOrig) = 0
	Return .T.
EndIf

cCampo := aLbxOrig[nPosLbx][1]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclui na ListBox destino e exclui da origem                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lSoUmCampo
	If !((Upper(AllTrim(aLbxOrig[nPosLbx][1])) == Upper(AllTrim(STR0036))) .or. ;  // nome
	     (Upper(AllTrim(aLbxOrig[nPosLbx][1])) == Upper(AllTrim(STR0037))))        // matricula	
		If nLbx == 2
			Aadd(&("aLista"+aLbxOrig[nPosLbx][2]), { aLbxOrig[nPosLbx][1] , aLbxOrig[nPosLbx][2] } )
		Else
			Aadd(aLbxDest, { aLbxOrig[nPosLbx][1] , aLbxOrig[nPosLbx][2] } )
		Endif
		Adel(aLbxOrig,nPosLbx)
		ASize(aLbxOrig,Len(aLbxOrig)-1)			
	Endif
Else
	nQtde := 0
	For nX := 1 To Len(aLbxOrig)	
		If !((Upper(AllTrim(aLbxOrig[nx][1])) == Upper(AllTrim(STR0036))) .or. ;  // nome
             (Upper(AllTrim(aLbxOrig[nx][1])) == Upper(AllTrim(STR0037))))        // matricula	
			If nLbx == 2
				Aadd(&("aLista"+aLbxOrig[nX][2]), { aLbxOrig[nX][1] , aLbxOrig[nX][2] } )
            Else
				Aadd(aLbxDest, { aLbxOrig[nX][1] , aLbxOrig[nX][2] } )
            Endif
			aLbxOrig[nX][1] := Space(25)
			nQtde += 1
		Endif
	Next nX        
	aSort(aLbxOrig,,,{|x,y| x[1] > y[1] })
	ASize(aLbxOrig,Len(aLbxOrig)-nQtde)
EndIf
If nLbx == 1
	aSort(aLbxOrig,,,{|x,y| x[1] < y[1] })
Else
	aSort(aLbxDest,,,{|x,y| x[1] < y[1] })
Endif

If lSoUmCampo
	// Posicionar Origem
	nPos := Ascan(aLbxOrig, { |x| x[1] == cCampo })
	If nPos > 0
		If(nLbx == 1, oLbx1:nAt := nPos, oLbx2:nAt := nPos)
		If(nLbx == 1, oLbx1:nRowPos := nPos, oLbx2:nRowPos := nPos)
	EndIf
	// Posicionar Destino
	nPos := Ascan(aLbxDest, { |x| x[1] == cCampo })
	If nPos > 0
		If(nLbx == 1, oLbx2:nAt := nPos, oLbx1:nAt := nPos)
		If(nLbx == 1, oLbx2:nRowPos := nPos, oLbx1:nRowPos := nPos)
	EndIf
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna o conteudo original das ListBox                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//&("aLista"+cOpcao) := If(nLbx == 1, aLbxOrig, aLbxDest)
//aListaX := If(nLbx == 1, aLbxDest, aLbxOrig)

oLbx1:SetArray(&("aLista"+cOpcao))
oLbx1:bLine:= { || {oBVerde , If(len(&("aLista"+cOpcao))>0,&("aLista"+cOpcao)[oLbx1:nAt][1],) } }
oLbx1:Refresh(.T.)

oLbx2:SetArray(aListaX)
oLbx2:bLine:= { || {If((Upper(AllTrim(aListaX[oLbx2:nAt][1])) == Upper(AllTrim(STR0036))) .or. (Upper(AllTrim(aListaX[oLbx2:nAt][1])) == Upper(AllTrim(STR0037))) ,oBCinza,oBVerde) , If(len(aListaX)>0,aListaX[oLbx2:nAt][1],) } }
oLbx2:Refresh(.T.)

Return .T.
            	
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fMoveCimaBaixo ³ Autor ³ Kelly Soares     ³ Data ³ 10.11.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Move itens para cima ou para baixo.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nOpcao	- 1-Para Cima/2-Para Baixo   	                  ³±±
±±³          ³ nPos		- Posicao do item no Listbox.   			      ³±±
±±³          ³ oLbx		- Objeto								       	  ³±±
±±³          ³ aLbx		- Array									       	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Gp600Config                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fMoveCimaBaixo(nOpcao,nPos,oLbx,aLbx)

Local cAux	:= ""
Local nElem := Len( aLbx )

IF nOpcao == 1		//Para cima
	IF   (nPos # 1) .and. ;
 	    !(Upper(AllTrim(aLbx[nPos-1][1])) == Upper(STR0036)) .and. ;
 	    !(Upper(AllTrim(aLbx[nPos-1][1])) == Upper(STR0037)) .and. ;
	    !(Upper(AllTrim(aLbx[nPos][1])) == Upper(STR0036)) .and. ;
	    !(Upper(AllTrim(aLbx[nPos][1])) == Upper(STR0037))                                                 
		cAux := aLbx[ nPos ]
		aLbx[ nPos ]		:=  aLbx[ nPos - 1 ]
		aLbx[ nPos - 1 ] 	:=  cAux
		oLbx:nAt			:=  nPos - 1
	EndIF
ElseIF nOpcao == 2	//Para Baixo
	IF (nPos # nElem) .and. ;
	  !(Upper(AllTrim(aLbx[nPos][1])) == Upper(STR0036)) .and. ;
	  !(Upper(AllTrim(aLbx[nPos][1])) == Upper(STR0037))                                                 
		cAux := aLbx[ nPos ]
		aLbx[ nPos ]	 	:=  aLbx[ nPos + 1 ]
		aLbx[ nPos + 1 ]	:=  cAux
		oLbx:nAt			:=  nPos + 1
	EndIF
Endif

oLbx:Refresh()

Return .T.


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Gp600AtualizaFCH  ³Autor³Kelly Soares    ³ Data ³10.11.05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza o arquivo FCH de acordo com a array de campos.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpea600                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Gp600AtualizaFCH()

Local cFile1  	:= "FICHAGSP.FCH"
Local cDet 		:= ""
Local nPos		:= 0
Local n
Local nHdl
Local cMarca	:= " "
Local cSeq		:= Space(3)

If !File("FICHAGSP.FCH")
	nHdl := MSFCREATE(cFile,FC_NORMAL)
	If nHdl == -1   .or. fError() # 0 
		Help(" ",1,"SAVECONS")
	Endif
Else
	nHdl  := Fopen(cfile1,2+64)	
Endif                     

aDicioT := {}

For n := 1 to Len(aGrupos)
	aAdd(aDicioT,aGrupos[n])
   	cDet := aGrupos[n] + CHR(13) + CHR(10)
	fWrite(nHdl,cDet,Len(cDet))		
Next n

aSort(aDicioW,,,{|x,y| x < y } )

For n := 1 to Len(aDicioW)
	nTotal := Len(aDicioW[n])
	nPos := Ascan(aListaX, {|x| Upper(AllTrim(x[1])) == Upper(AllTrim(SubStr(aDicioW[n],1,25))) } )
	If nPos > 0
		cMarca	:= "X"
		cSeq	:= StrZero(nPos,3)
	Else
		cMarca	:= " "
		cSeq	:= Space(3)		
	Endif			
	aAdd(aDicioT, Substr(aDicioW[n],1,28) + cMarca + Substr(aDicioW[n],30,2) + cSeq + Substr(aDicioW[n],35,nTotal-34))
	cDet := Substr(aDicioW[n],1,28) + cMarca + Substr(aDicioW[n],30,2) + cSeq + Substr(aDicioW[n],35,nTotal-34) + Chr(13) + Chr(10)
	fWrite(nHdl,cDet,Len(cDet))	
Next n

FClose(nHdl)    //Fecha arq.binario e grava no disco   

Return Nil


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fFilCampos  ³ Autor ³ Kelly Soares      ³ Data ³ 17.11.05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Filtra os campos do listbox de acordo com a opcao do combo.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cOpcao: "1" : Cadastrais                                   ³±±
±±³          ³         "2" : Funcionais                                   ³±±
±±³          ³         "3" : No. Documentos                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpea600Config                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fFilCampos(cOpcao)

Local nX
Local nQtde := 0
Local nPos  := 0

For nX := 1 to len(aDicioT)
	If SubStr(aDicioT[nX],26,1) # cOpcao
		nPos := Ascan(aLbx1, { |x| x[1] == SubStr(aDicioT[nX],1,25) })
        If nPos > 0
			aLbx1[nX][1] := Space(25)
			nQtde += 1
		Endif
	Endif
Next nX                  
aSort(aLbx1,,,{|x,y| x[1] > y[1] })
aSize(aLbx1,len(aLbx1)-nQtde)

aSort(aLbx1,,,{|x,y| x[1] < y[1] })

oLbx1:Refresh(.T.)

Return


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Imprimir600   ³ Autor ³ Kelly Soares     ³ Data ³11.11.05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime a Ficha do Funcionario de acordo com a definicao	  ³±±
±±³          ³ dos campos.							  					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpea600                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Imprimir600()
                 
LOCAL n
LOCAL cDesc1	:=	UPPER(OEMTOANSI(STR0030))	//"Ficha do Funcionario"
LOCAL cDesc2 	:=	OEMTOANSI(STR0031)			//"Ser  impresso de acordo com os parametros solicitados pelo"
LOCAL cDesc3 	:=	OEMTOANSI(STR0032)			//"usuario."
LOCAL cString	:=	"SRA"						// alias do arquivo principal (Base)

PRIVATE cSize		:= "P"
PRIVATE CONTFL:=1
PRIVATE aReturn := { STR0033, 1,STR0034, 2, 2, 1, "",1 }  //"Zebrado"###"Administra‡„o"
PRIVATE aLinha  := { },nLastKey := 0
PRIVATE cPerg   :="GPA600"
PRIVATE aOrd	:=	{}
PRIVATE nOrdem            
Private nlinMax	:= 2700
Private nColMax := 2350
Private nColBox := 2200
Private lFirst	:= .T.
PRIVATE aInfo	:=	{}
      
PRIVATE Titulo  := OEMTOANSI(STR0035)  //"FICHA DO FUNCIONARIO"
PRIVATE wCabec0 := 9
PRIVATE wCabec1:=""
PRIVATE wCabec2:=""
PRIVATE wCabec3:=""
PRIVATE wCabec4:=""
PRIVATE wCabec5:=""
PRIVATE wCabec6:=""
PRIVATE wCabec7:=""
PRIVATE wCabec8:=""
PRIVATE wCabec9:=""
PRIVATE LI       := 0
PRIVATE nChar	 := 15
PRIVATE nTam	 := 80
Private cPict1   :=	If (MsDecimais(1)==2,"@E 99,999,999,999.99",TM(99999999999,17,MsDecimais(1)))  // "@E 99,999,999,999.99

Private oPrint
Private oFont07,oFont08,oFont08n, oFont10, oFont15, oFont10n, oFont21, oFont12,oFont12n,oFont16

Private FilDe, FilAte, CCDe, CCAte, MatDe, MatAte, PCateg, PReg, PGrupos
Private aRegs := {}

//--Altera o Set Epch para 1910
nEpoca := SET( 5,1910)   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01        //  Filial De                                ³
//³ mv_par02        //  Filial Ate                               ³
//³ mv_par03        //  Centro de Custo De                       ³
//³ mv_par04        //  Centro de Custo Ate                      ³
//³ mv_par05        //  Matricula De                             ³
//³ mv_par06        //  Matricula Ate                            ³
//³ mv_par07        //  Categorias                               ³
//³ mv_par08        //  Regime                                   ³
//³ mv_par09        //  Grupos                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


pergunte(cPerg,.F.)

wnrel:="GPEA600"    				
wnrel:=SetPrint(cString,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,cSize)

nOrdem   := aReturn[8]

FilDe	:= mv_par01
FilAte	:= mv_par02
CCDe	:= mv_par03
CCAte	:= mv_par04
MatDe	:= mv_par05
MatAte	:= mv_par06
PCateg	:= mv_par07
PReg	:= mv_par08
PGrupos	:= mv_par09

If	nLastKey = 27
	Return
Endif

SetDefault(aReturn,cString)
     
oPrint:=TMSPrinter():New(STR0008) 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se ha impressora ativa conectada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! oPrint:IsPrinterActive() 
	oPrint:Setup()							//-- Escolhe a impressora	
	If ! oPrint:IsPrinterActive()	
		Help(" ",1,"NOPRINTGRA")			//-- Nao foi encontrada configuracao de impressora. ##Certifique-se de que as configurações da impressora estão corretas ou se há alguma impressora conectada.
		Return(Nil)
	Endif
Endif
oPrint:SetPortrait()		//Modo retrato 
oPrint:StartPage() 			//Inicia uma nova pagina 

oFont07	:= TFont():New("Courier New",07,07,,.F.,,,,.T.,.F.) 
oFont08n:= TFont():New("Arial",08,08,,.T.,,,,.T.,.F.)  
oFont08 := TFont():New("Arial",08,08,,.F.,,,,.T.,.F.) 
oFont10	:= TFont():New("Arial",10,10,,.F.,,,,.T.,.F.) 
//oFont10n:= TFont():New("Courier New",10,10,,.T.,,,,.T.,.F.) 
oFont10n:= TFont():New("Arial",10,10,,.T.,,,,.T.,.F.) 
oFont12	:= TFont():New("Arial",12,12,,.F.,,,,.T.,.F.) 
oFont12n:= TFont():New("Arial",12,12,,.T.,,,,.T.,.F.)			//Negrito
oFont15	:= TFont():New("Courier New",15,15,,.F.,,,,.T.,.F.) 
oFont21 := TFont():New("Courier New",21,21,,.F.,,,,.T.,.T.) 
oFont16	:= TFont():New("Arial",16,16,,.T.,,,,.T.,.F.) 

RptStatus({|lEnd| GR600Imp(@lEnd,WnRel)},Titulo)

oPrint:Preview()  		// Visualiza antes de imprimir

//-- Apaga BMP Foto do Diretorio
For n:=1 to Len(aFotos)
	IF File(aFotos[n])
		fErase( aFotos[n])
	Endif	
next n	

//--Retornar Set Epoch Padrao
SET(5,nEpoca)

Return
            

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GR600Imp  ³ Autor ³ Kelly Soares          ³ Data ³ 11.11.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Imprime as fichas.					                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Imprimir                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function GR600Imp(lEnd,WnRel)

Local nX
Local nY
Local nW
Local nZ
Local nPos  := 0
Local cInicio, cFim
Local cDet := ""
Local nTot	 := 0
Local cAto	 := ""
Local cMemo  := ""  
Local nTag	 := 0
Local nHdl      
Local nCabLin

Private lPrim
Private aSubCab := {}

nLin 	:= 0 
nColuna	:= 050

dbSelectArea( "SRA" )
dbGoTop()
dbSetOrder(1)
dbSeek(FilDe + MatDe,.T.)
cInicio  := "SRA->RA_FILIAL + SRA->RA_MAT"
cFim     := FilAte + MatAte

// Carregar dados do arquivo FCH
Gp600CarregaFCH()
aSort(aDicioT,,,{|x,y| Substr(x,29,1)+Substr(x,32,3) < Substr(y,29,1)+Substr(y,32,3) } )	
        
SetRegua(SRA->(RecCount()))

While !EOF() .And. &cInicio <= cFim
	
	IncRegua()

    If lEnd
        @Prow()+1,0 PSAY cCancel
        Exit
    Endif
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Consiste Parametrizacao do Intervalo de Impressao            ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If (SRA->RA_MAT < MatDe)      .Or.  (SRA->RA_MAT > MatAte)  .Or. ;
       (SRA->RA_CC < CcDe)        .Or.  (SRA->RA_CC > CcAte)    .Or. ;
      !(SRA->RA_CATFUNC $ PCateg)  .Or. !(SRA->RA_REGIME $ PReg)
		dbSelectArea( "SRA" )
		dbSkip()
		Loop
    Endif  
    
	fInfo(@aInfo,SRA->RA_FILIAL)
	                  	
	nLin := 0	 
	lPrim   := .T.
	
	If nTag > 0
		lFirst	:= .T.
		oPrint:EndPage() 		// Finaliza a pagina
	Endif

/*	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta e imprime o cabecalho.				                             ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/

	wCabec1 := oEmToAnsi(STR0056) + ":" + Space(3) + SRA->RA_MAT + "  -  " + SRA->RA_NOME

	wCabec2 :=  aInfo[3]												//Razao Social
	wCabec3	:=  STR0061 + aInfo[1]  									//Filial
	wCabec4 :=  AllTrim(aInfo[4]) + " - " + AllTrim(aInfo[13])			//Endereco 
	wCabec5 :=  AllTrim(aInfo[5]) + " - " + AllTrim(aInfo[6])			//Municipio / Estado
	wCabec6	:=  STR0057  + Transform(aInfo[7],"@R #####-###")           //CEP
	wCabec7 :=  STR0058  + Transform(aInfo[8],"@R ##.###.###/####-##")  //CGC
	wCabec8	:=  STR0059  + aInfo[16]									//CNAE
	wCabec9	:=  STR0060  + aInfo[19]	 								//Cod.Munic.:"

	SX3->(dbSelectArea("SX3"))
	SX3->(dbSetOrder(2))
	
    MontaSubCabec()
    
	aSort(aGrupos,,,{|x,y| Substr(x,10,2) < Substr(y,10,2) } )    
              	     
	For nW := 1 to Len(aGrupos)	
	
		If Substr(aGrupos[nW],10,2) $ PGrupos
						
			If Right(aGrupos[nW],3) == "RG1"
				ImpDados( Right(aGrupos[nW],3) , 6 , AllTrim(Substr(aGrupos[nW],14,30)) , .T. , )		
			Elseif Right(aGrupos[nW],3) == "SRE"
				ImpDados( Right(aGrupos[nW],3) , 4 , AllTrim(Substr(aGrupos[nW],14,30)) ,,.T. , "D" )
			Else
				ImpDados( Right(aGrupos[nW],3) , 3 , AllTrim(Substr(aGrupos[nW],14,30)) )
			Endif
			
		Endif
							
	Next nW

	nTag += 1
	
	dbSelectArea( "SRA" )
	dBSkip()
	
Enddo

oPrint:EndPage()

SET DEVICE TO SCREEN

MS_FLUSH()

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ImpDados ³ Autor ³ Kelly Soares          ³ Data ³ 18.11.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime os registros do Alias passado como parametro.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GR600Imp                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function ImpDados(cAlias,nOrdem,cString,lInteiro,lEmpresa,cSufixo)

Local nLinhasMemo
Local nBegin        
Local nTag 		:= 0
Local cAuxDet	:= ""
Local cDet	 	:= ""
Local cPrefixo

DEFAULT lInteiro := .F.
DEFAULT lEmpresa := .F.
DEFAULT cSufixo  := ""

cPrefixo := If( lInteiro, (cAlias + "->" + cAlias) , (cAlias + "->" + Right(cAlias,2)) )
 
dbSelectArea(cAlias)
dbSetOrder(nOrdem)
If lEmpresa
	dbSeek(CEMPANT + SRA->RA_FILIAL + SRA->RA_MAT)
Else
	dbSeek(SRA->RA_FILIAL + SRA->RA_MAT)
Endif

While !Eof() .and. ( & (cPrefixo + "_MAT" + cSufixo) == SRA->RA_MAT )
	
	If lPrim
		ImprG(" ","C",,,nColuna,,nLin,oFont10,.T.)
		lPrim := .F.
	Endif
		
	If nlin + 120 > nLinMax
		nLin  := 0
		oPrint:EndPage() 		// Finaliza a pagina
		ImprG(" ","C",,,nColuna,,nLin,oFont10)
	Endif

	If nTag = 0

		cTit := oEmToAnsi(cString)

		nCol := int( ( nColBox - ( Len(cTit) * 100 / 7) )) /2
		oPrint:Line(nLin,40,nLin, nColMax)
		nLin += 20
		oPrint:say(nlin,nCol,cTit,oFont12n)
		nLin  += 60
		oPrint:Line(nLin,40,nLin, nColMax)
		nLin += 20

	Endif
	
	nColuna := 100

	ntag := 1
			
	RE5->(dbSelectArea("RE5")) // Cadastro de Tipos
	RE5->(dbSetOrder(1))

	RE5->(dbSeek( xFilial() + "S002" + &( cPrefixo + "_TPDATO" ))) // Tipo de Ato
	cAto := ALLTRIM(RE5->RE5_DESCR)

	RE5->(dbSeek( xFilial() + "S001" + &( cPrefixo + "_TPBLEG"))) // Tipo de Base Legal
	cBLeg := ALLTRIM(RE5->RE5_DESCR)

	cDet := DTOC(&( cPrefixo + "_DTBLEG")) + Space(3) + " - "
	ImprG(cDet,"C",,,nColuna,.F.,nLin,oFont10n)
	
	cDet := cAto + Space(3) + " - " + Space(3) + cBLeg + Space(3) + &( cPrefixo + "_NRBLEG")	
	ImprG(cDet,"C",,,nColuna+200,,nLin,oFont10n)

	cDet := ""
	ImprG(cDet,"C",,,nColuna,,nLin,oFont10n)	
				
	RG0->(dbSelectArea("RG0")) // Cadastro de Bases Legais
	RG0->(dbSetOrder(1))
	RG0->(dbSeek(xFilial("RG0") + &( cPrefixo + "_NRBLEG") + &( cPrefixo + "_TPBLEG")))

	cAuxDet	:= MSMM(RG0->RG0_CMEMO,,,,,,,,,"RE6")
	nLinhasMemo	:= MLCount(cAuxDet,80)

	If nLinhasMemo > 0
		For nBegin := 1 To nLinhasMemo
			cDet := Memoline(cAuxDet,80,nBegin,,.T.)
			If nlin + 80 > nLinMax
				nLin  := 0
				oPrint:EndPage() 		// Finaliza a pagina
				ImprG(" ","C",,,300,,nLin,oFont10)				
			Endif
			ImprG(cDet,"C",,,300,,nLin,oFont10)
		Next nBegin
		nLin += 40
		nColuna := 100
		cDet := ""
	Endif
								
	dbSelectArea(cAlias)

	cAuxDet	:= MSMM( &( cPrefixo + "_CMEMO"),,,,,,,,,"RE6")
	nLinhasMemo	:= MLCount(cAuxDet,80)

	If nLinhasMemo > 0
		For nBegin := 1 To nLinhasMemo
			cDet := Memoline(cAuxDet,80,nBegin,,.T.)
			If nlin + 80 > nLinMax
				nLin  := 0
				oPrint:EndPage() 		// Finaliza a pagina
				ImprG(" ","C",,,300,,nLin,oFont10)
			Endif
			ImprG(cDet,"C",,,300,,nLin,oFont10)
		Next nBegin
		nLin += 40
		nColuna := 100
		cDet := ""
	Endif

	dbSkip()		

Enddo        

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fRegime     ³ Autor: Kelly Soares        ³ Data ³ 16.11.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Selecionar regime do funcionario.						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function fRegime(l1Elem,lTipoRet)

Local cTitulo:= STR0042
Local MvPar, MvRetor
Local MvParDef:= ""

Local nX
Local aRegime	:={ "1 - " + STR0043,;
					 "2 - " + STR0044 }

l1Elem := If (l1Elem = Nil , .F. , .T.)

DEFAULT lTipoRet := .T.

IF lTipoRet
	MvPar:=&(Alltrim(ReadVar()))		 // Carrega Nome da Variavel do Get em Questao
	mvRet:=Alltrim(ReadVar())			 // Iguala Nome da Variavel ao Nome variavel de Retorno
EndIF

MvParDef := "12"

IF lTipoRet
	
	IF f_Opcoes(@MvPar,cTitulo,aRegime,MvParDef,12,49,l1Elem,1,2)
		&MvRet := mvpar
	EndIF	

EndIF

Return( IF( lTipoRet , .T. , MvParDef ) )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fImpGrupos  ³ Autor: Kelly Soares        ³ Data ³ 24.11.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Selecionar os grupos a serem impressos na ficha do func.	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function fImpGrupos(l1Elem,lTipoRet)

Local cFile := "FICHAGSP.FCH"
Local cTitulo:= STR0049
Local cBuffer
Local cString
Local nBuffer
Local nFor
Local nHdl
Local nX, nY
Local aFicha := {}

Local MvPar, MvRetor
Local MvParDef:= ""

l1Elem := If (l1Elem = Nil , .F. , .T.)

DEFAULT lTipoRet := .T.

IF lTipoRet
	MvPar:=&(Alltrim(ReadVar()))		 // Carrega Nome da Variavel do Get em Questao
	mvRet:=Alltrim(ReadVar())			 // Iguala Nome da Variavel ao Nome variavel de Retorno
EndIF

mvRetor := ""

aGrupos := {}

// Carrega os grupos
If !File("FICHAGSP.FCH")

	nHdl := MSFCREATE(cFile,FC_NORMAL)
	If nHdl == -1   .or. fError() # 0 
		Help(" ",1,"SAVECONS")
	Endif
	
	aAdd(aGrupos, "Agrup " + "01 01" + Space(3) + OemToAnsi(STR0045) + Space(42-Len(STR0045)) + "SR8") // "Ausencias" 
	aAdd(aGrupos, "Agrup " + "02 02" + Space(3) + OemToAnsi(STR0041) + Space(42-Len(STR0041)) + "SRF") // "Controle Dias de Direito"
	aAdd(aGrupos, "Agrup " + "03 03" + Space(3) + OemToAnsi(STR0047) + Space(42-Len(STR0047)) + "RG1") // "Lanctos Fixos"
	aAdd(aGrupos, "Agrup " + "04 04" + Space(3) + OemToAnsi(STR0046) + Space(42-Len(STR0046)) + "SRE") // "Transferencias"	
	
Else

	nHdl  := Fopen(cFile,2+64)	

	If nHdl <= 0
		return .f. 
	EndIf
		
	cString	:= FReadStr(nHdl,60)
	nBuffer	:= 60
	
	nTamArq := fSeek(nHdl,0,2)
	fSeek(nHdl,0,0)
	nFor := nTamArq / nBuffer
	cBuffer	:= space(nBuffer)
	FRead(nHdl,@cBuffer,nBuffer)
		
	For nX := 1 to nFor
		Aadd(aFicha,cBuffer)
		cBuffer	:= space(nBuffer)
		FRead(nHdl,@cBuffer,nBuffer)
	Next nX
	        
	aSort(aFicha,,,{|x,y| Substr(x,50,1) < Substr(y,50,1) } )
		
	nX := 1
	While nX <= Len(aFicha)
		If Left(aFicha[nX],5) == "Agrup"
			aAdd(aGrupos,Substr(aFicha[nX],10,2) + " - " + Substr(aFicha[nX],14,30))
			MvParDef += Substr(aFicha[nX],10,2)
		Endif 	                    
		nX ++	
	Enddo

Endif

aSort(aGrupos,,,{|x,y| Substr(x,1,2) < Substr(y,1,2) } )

IF lTipoRet
	
	IF f_Opcoes(@MvPar,cTitulo,aGrupos,MvParDef,12,49,l1Elem,2,10)

		For nY := 1 To Len( mVpar ) Step 2
			IF ( SubStr( mVpar , nY , 2 ) # "**" )
				mvRetor += SubStr( mVpar , nY , 2 )
			Endif
		Next nY	
		&MvRet := Alltrim(Mvretor)
	Endif
	
EndIF

Return( IF( lTipoRet , .T. , MvParDef ) )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ImprG     ºAutor  ³Microsiga           º Data ³  18/02/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao Grafica                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GR600Imp                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImprG( cDetalhe , cFimFolha , nReg , cRoda , nColun , lSalta , nLinha , oFont , lImpCab)

Local aCabec := {}
Local cDetCab:= ""
Local cWCabec:= ""
Local nCb	 := 0
Local nLargura := IF(cSize=="P",2250,IF(cSize=="G",2300,2500))

Static lPerg 

m_pag		:= ContFl
cFimFolha	:= IF( cFimFolha		== NIL							  		, ""		, cFimFolha	)
cDetalhe	:= IF( cDetalhe			== NIL							  		, ""		, cDetalhe	)
wCabec0 	:= IF( Type("wCabec0")	== "U"							  		, 0			, wCabec0	)
wCabec1 	:= IF( Type("wCabec1")	== "U"							  		, ""		, wCabec1	)
wCabec2 	:= IF( Type("wCabec2")	== "U"							  		, ""		, wCabec2	)
nReg		:= IF( nReg				== NIL							  		, 0.00		, nReg		)
wnRel		:= IF( Type("wnRel")	== "U" .and. Type("nomeprog") != "U"	, nomeprog	, wnRel		)
nColun 		:= IF( nColun			== NIL							  		, 0			, nColun	)
nLinha		:= IF( nLinha			== NIL							  		, 0			, nLinha	)
lSalta		:= IF( lSalta 			== NIL							  		, .T. 		, lSalta	)
lImpCab		:= IF( lImpCab 			== NIL							  		, .F. 		, lImpCab	)

IF Upper(cFimFolha) $ "FP" .or. nLinha >= nLinMax
	IF nLinha != 0.00
		IF Upper(cFimFolha) $ "F" .or. cRoda != NIL
			IF nReg == 0.00 .or. cRoda == NIL
				fRodaPe( 0.00 , ""    , cSize)
			Else
				fRodaPe( nReg , cRoda , cSize)
			EndIF
		EndIF
		nLinha := 0.00
	EndIF
	IF Upper(cFimFolha) $ "FP"
		Return( NIL )
	EndIF
EndIF

IF (nLinha == 0.00) .or. (lImpCab)
	oPrint:StartPage() 			
	SendCab1(nLargura,nLinha, 40)	
	For nCb := 1 to wCabec0
		IF Type((cWCabec := "wCabec"+Alltrim(Str(nCb)))) != "U"
			cDetCab := &(cWCabec)
			aAdd(aCabec,cDetCab)
		EndIF
	Next nCb
	nlinha:=CabecGraf( Titulo , wnrel , cSize , aCabec , aSubCab , lPerg )
	ContFl++
EndIF                         

//-- Imprime detalhe 
oPrint:say(nLinha,nColun,cDetalhe,oFont)

IF lSalta
	nLinha += 40
Endif

nLin	:= nLinha
nColuna	:= nColun

Return nlin


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SendCab1  ºAutor  ³Microsiga           º Data ³  18/02/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SendCab1(nSpace,nLinha, nColun)

Local cDetCab 	:= ""
Local nEspaco 	:= 0
Local cFileLogo	:= ""

//-- Carrega Logotipo para impressao 
  fCarLogo(@cFileLogo) 

// Nome da Empresa / Pagina  / Logotipo
oPrint:Line(020,nColun-20,020,nColMax)
If File(cFilelogo)
	oPrint:SayBitmap(045,50, cFileLogo,400,090) // Tem que estar abaixo do RootPath
Endif	
cDetCab 	:=  STR0063 +" " + TRANSFORM(m_pag,'999999')
oPrint:say(100, 1950  ,cDetCab,oFont10)

// Versão     
cDetCab := "SIGA /"+wnrel+"/v."+cVersao+"  "
oPrint:say(150,nColun -10 ,cDetCab,oFont10)

//-- Titulo 
cDetCab := Trim(Titulo)
nEspaco	:= (nColMax - Len(AllTrim(Titulo)) *100 / 6 ) / 2
oPrint:say(150, nEspaco , cDetCab, oFont12n)

cDetCab :=  STR0065 +" "+ DTOC(dDataBase)
oPrint:say(150,1950,cDetCab,oFont10)


// Hora da emissão / Data Emissao
cDetCab := STR0064+" "+time()
oPrint:say(200,nColun-10,cDetCab,oFont10)

cDetCab := STR0066+" "+DToC(MsDate())
oPrint:say(200,1950,cDetCab,oFont10)

oPrint:Line(280,nColun-20,280,nColMax)

Return  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fcarLogo  ºAutor  ³RH - Natie          º Data ³  02/18/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fCarLogo(cLogo)
Local  cStartPath:= GetSrvProfString("Startpath","")

cLogo	:= cStartPath + "LGRL"+SM0->M0_CODIGO+SM0->M0_CODFIL+".BMP" // Empresa+Filial
//-- Logotipo da Empresa
If !File( cLogo )
	cLogo := cStartPath + "LGRL"+SM0->M0_CODIGO+".BMP" // Empresa
Endif

Return cLogo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fFoto     ºAutor  ³RH - Natie          º Data ³  02/18/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime a foto do funcionario.                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fFoto(nLin,nCol)

Local lFile		
Local cBmpPict	:= ""
Local cPath		:= GetSrvProfString("Startpath","")
Local oDlg8
Local oBmp
Local cSAlias := Alias()
Local nSRecno := RecNo()
Local nSOrdem := IndexOrd()

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Carrega a Foto do Funcionario								   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cBmpPict := Upper( AllTrim( SRA->RA_BITMAP)) 
cPathPict 	:= ( cPath + cBmpPict+".BMP" ) 

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Para impressao da foto eh necessario abrir um dialogo para   ³
³ extracao da foto do repositorio.No entanto na impressao,nao  |
³ ha a necessidade de visualiza-lo( o dialogo).Por esta razao  ³
³ ele sera montado nestas coordenadas fora da Tela             ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
DEFINE MSDIALOG oDlg8   FROM -1000000,-4000000 TO -10000000,-8000000  PIXEL 
@ -10000000, -1000000000000 REPOSITORY oBmp SIZE -6000000000, -7000000000 OF oDlg8  
	oBmp:LoadBmp(cBmpPict)
	
	//-- Box com  Foto 
	oPrint:Box( nLin,nCol,nLin+500, nCol+420 )
	IF !Empty( cBmpPict := Upper( AllTrim( SRA->RA_BITMAP ) ) )
		IF !File( cPathPict)
			lFile:=oBmp:Extract(cBmpPict  ,cPathPict,.F.)
			If lFile 
				oPrint:SayBitmap(nLin,nCol,cPathPict,nCol+340,nlin+60)
			Endif	
		Else
			oPrint:SayBitmap(nLin,nCol,cPathPict,nCol+340,nLin+60)
		EndIF
	EndIF
	aAdd(aFotos,cPathPict)
ACTIVATE MSDIALOG oDlg8 ON INIT (oBmp:lStretch := .T., oDlg8:End())

dbselectarea(cSAlias)
dbsetorder(nSOrdem)
dbgoto(nSRecno)

Return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CabecGraf ºAutor  ³Microsiga - Natie   º Data ³  12/18/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao do cabecalho - dados da empresa.                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static FUNCTION CabecGraf(cTitulo,cNomPrg,nTamanho,aCustomText,aSubCabecalho,lPerg)

Local nX
Local nCol
Local nLargura     
Local nTaman := nTam1 := nTam2 := nTamTot := 0 
Local cTit := ""

Default aCustomText := Nil // Parâmetro que se passado suprime o texto padrao desta função por outro customizado

nlargura:= IF(nTamanho=="P",2250,IF(nTamanho=="G",2300,2500))
cTitulo :=Iif(TYPE("NewHead")!="U",NewHead,cTitulo)
cNomPrg := Alltrim(cNomPrg)
	
If lFirst
	
	If  Len(aCustomText) >0	
                 
		nLin 	:= 410
		nColuna	:= 100
		
		oPrint:Box( nLin, 40, nLinMax, 2350 )
		
		nLin += 30

	   	//Verifica foto do funcionario
		fFoto(nLin,80)

		nLin += 50
		nColuna	:= 570
		
		// Imprime os dados da empresa + nome e matricula do funcionario		
		oPrint:Line(nLin,nColuna-10,nLin+60,nColuna-10)				//1a Vertical
		oPrint:Line(nLin,nColuna+1160,nLin+60,nColuna+1160)			//2a Vertical 
		oPrint:Line(nLin+60,nColuna-10,nlin+60,nColuna+1160)		//Horizontal
		oPrint:say (nLin+10,nColuna+30,aCustomText[2],oFont10)		//Empresa
		nColuna += 1190

		oPrint:Line(nLin,nColuna-10,nLin+60,nColuna-10)				//1a Vertical
		oPrint:Line(nLin,nColuna+510,nLin+60,nColuna+510)			//2a Vertical 
		oPrint:Line(nLin+60,nColuna-10,nlin+60,nColuna+510)			//Horizontal
		oPrint:say (nLin+10,nColuna+30,aCustomText[3],oFont10)		//Filial
		nLin +=90	                 
		nColuna -= 1190
	
		oPrint:Line(nlin,nColuna-10,nlin+60, nColuna-10)			//1a Vertical
		oPrint:Line(nlin,nColuna+1700,nLin+60, nColuna+1700)		//2a Vertical
		oPrint:Line(nlin+60,nColuna-10,nlin+60, nColuna+1700)		//Horizontal
		oPrint:say (nLin+10,nColuna+30,aCustomText[4],oFont10)      //Endereco
		nLin +=90			  
		
		oPrint:Line(nlin,nColuna-10,nlin+60,nColuna-10)				//1a Vertical
		oPrint:Line(nlin,nColuna+1160,nlin+60,nColuna+1160)			//2a Vertical
		oPrint:Line(nlin+60,nColuna-10,nlin+60,nColuna+1160)		//Horizontal
		oPrint:say (nLin+10,nColuna+30,aCustomText[5],oFont10)      //Municipio
		nColuna += 1190
		
		oPrint:Line(nlin,nColuna-10,nlin+60,nColuna-10)				//1a Vertical
		oPrint:Line(nlin,nColuna+510,nlin+60,nColuna+510)			//2a Vertical
		oPrint:Line(nlin+60,nColuna-10,nlin+60,nColuna+510)			//Horizontal
		oPrint:say (nLin+10,nColuna+30,aCustomText[6],oFont10)      //Cep
		nLin +=90
		nColuna -= 1190
	
		oPrint:Line(nlin,nColuna-10,nlin+60,nColuna-10)				//1a Vertical
		oPrint:Line(nlin,nColuna+600,nLin+60,nColuna+600)			//2a Vertical
		oPrint:Line(nlin+60,nColuna-10,nlin+60,nColuna+600)			//Horizontal
		oPrint:say (nLin+10,nColuna+30,aCustomText[7],oFont10)      //CGC
		nColuna += 630
		
		oPrint:Line(nlin,nColuna-10,nlin+60,nColuna-10)				//1a Vertical
		oPrint:Line(nlin,nColuna+530,nlin+60,nColuna+530)			//2a Vertical
		oPrint:Line(nlin+60,nColuna-10,nlin+60,nColuna+530)			//Horizontal       
		oPrint:say (nLin+10,nColuna+30,aCustomText[8],oFont10)   	//CNAE
		nColuna += 560
			
		oPrint:Line(nlin,nColuna-10,nlin+60,nColuna-10)				//1a Vertical
		oPrint:Line(nlin,nColuna+510,nlin+60,nColuna+510)			//2a Vertical
		oPrint:Line(nlin+60,nColuna-10,nlin+60,nColuna+510)			//Horizontal
		oPrint:say(nLin,nColuna+30,aCustomText[9],oFont10)			//Cod.Municipio
		nLin += 110
		nColuna -= 1190
		
		oPrint:Line(nLin,nColuna-10,nLin+60,nColuna-10)				//1a Vertical
		oPrint:Line(nLin,nColuna+240,nLin+60,nColuna+240)			//2a Vertical 
		oPrint:Line(nLin+60,nColuna-10,nlin+60,nColuna+240)			//Horizontal
		oPrint:say (nLin-30,nColuna+10,STR0037,oFont08n)        	//Matricula
		oPrint:say (nLin+10,nColuna+30,SRA->RA_MAT,oFont12n)
		nColuna += 270		

		oPrint:Line(nLin,nColuna-10,nLin+60,nColuna-10)				//1a Vertical
		oPrint:Line(nLin,nColuna+1430,nLin+60,nColuna+1430)			//2a Vertical 
		oPrint:Line(nLin+60,nColuna-10,nlin+60,nColuna+1430)		//Horizontal
		oPrint:say (nLin-30,nColuna+10,STR0036,oFont08n)			//Nome
		oPrint:say (nLin+10,nColuna+30,SRA->RA_NOME,oFont12n)	
		nLin += 120	                 
		
    Endif
    
	cTit := Upper(STR0062)

	nCol := int( ( nColBox - ( Len(cTit) * 100 / 7) )) /2
	oPrint:Line(nLin,40,nLin, nColMax)
	nLin += 30
	oPrint:say(nlin,nCol,cTit,oFont10n)
	nLin  += 60
	oPrint:Line(nLin,40,nLin, nColMax)
	nLin += 40
		
	nColuna	:= 100

	// Imprime os campos escolhidos pelo usuario
	If Len(aSubCabecalho) > 0
	
			nX := 1
			
			While nX <= Len(aSubCabecalho)
									
				nTam1	:= ( Len(aSubCabecalho[nX,1]) * 100)/ 8
				nTam2 	:= ( Len(aSubCabecalho[nX,2]) * 100)/ 5
				nTaman	:= If( nTam1 > nTam2,nTam1,nTam2)+ 120
		    
				IF (nColuna+nTaman) >= nColMax
					nLin 	+= 120
					nColuna := 100
				Endif	
                                  
			    nTamTot	:= nColuna + nTaman 
			    If nTamTot > nColMax 
			    	nTamTot	:= nColMax - 10
			    Endif	

				oPrint:Line(nLin+20,nColuna ,nLin+090 ,nColuna)		//1a vertical
				oPrint:Line(nLin+20,nTamTot ,nLin + 090,nTamTot) 	 	//2a vertical
				oPrint:Line(nLin+090,nColuna,nlin + 090,nTamTot)		//horizontal
		
				ImprG(aSubCabecalho[nX,1],"C",,,nColuna +10,.f.,nlin,oFont08n)					//Cabecalho campo
				ImprG(aSubCabecalho[nX,2],"C",,,nColuna +10,.f.,nLin+40,oFont10)					//Detalhe campo
				nLin 	-= 40
				nColuna	+= Int(nTaman)+ 40
		
				nX ++

			Enddo			
			
			nLin  	+= 100 
			nColuna	:= 100

			If nlin > nLinMax
				nLin  := 0
				oPrint:EndPage() 		// Finaliza a pagina
				ImprG(" ","C",,,nColuna,,nLin,oFont10)
			Endif
								
	Endif

	lfirst	:= .F. 

Else

	nLin 	:= 410
	nColuna	:= 100
		
	oPrint:Box( nLin, 40, nLinMax, 2350 )

	oPrint:Line(nLin,nColuna+220,nLin+100,nColuna+220)				
	
	nLin += 30

	oPrint:say (nLin-30,nColuna+10,STR0037,oFont08n)        	//Matricula
	oPrint:say (nLin+10,nColuna+30,SRA->RA_MAT,oFont12n)

	oPrint:say (nLin-30,nColuna+280,STR0036,oFont08n)			//Nome
	oPrint:say (nLin+10,nColuna+300,SRA->RA_NOME,oFont12n)	
	
	nLin += 60

	oPrint:Line(nLin+10,40,nlin+10,nColMax)

	nLin += 50	                 

Endif            

m_pag++

Return nLin


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MontaSubCabec ºAutor  ³Kelly Soares           º Data ³  24.11.05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³carrega a array do subcabecalho - campos escolhidos pelo usuario . º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        		 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MontaSubCabec()

Local nX
Local nCont := 0
Local cCampo:= ""

	aSubCab := {}
	For nX := 1 to len(aDicioT)
		If (Substr(aDicioT[nX],29,1) == "X") .AND. ;
           !(UPPER(ALLTRIM(Substr(aDicioT[nX],1,25))) == UPPER(ALLTRIM(STR0036))) .AND. ;
           !(UPPER(ALLTRIM(Substr(aDicioT[nX],1,25))) == UPPER(ALLTRIM(STR0037)))
			nCont += 1
			cCampo := Upper(AllTrim(Substr(aDicioT[nX],36,10)))
			SX3->(dbSeek(cCampo))
			If (SX3->X3_TIPO == "N")
				aAdd(aSubCab, { Upper(AllTrim(Substr(aDicioT[nX],1,25))) + ":" , AllTrim(Str(&("SRA->"+cCampo),,SX3->X3_DECIMAL)) } )
			ElseIf (SX3->X3_TIPO == "D")
				aAdd(aSubCab, { Upper(AllTrim(Substr(aDicioT[nX],1,25))) + ":" , AllTrim(DtoC(&("SRA->"+cCampo))) } )				
			Else
				aAdd(aSubCab, { Upper(AllTrim(Substr(aDicioT[nX],1,25))) + ":" , AllTrim(&("SRA->"+cCampo)) } )
			Endif
		Endif			
	Next nX                       

Return

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ MenuDef		³Autor³  Luiz Gustavo     ³ Data ³10/01/2007³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Isola opcoes de menu para que as opcoes da rotina possam    ³
³          ³ser lidas pelas bibliotecas Framework da Versao 9.12 .      ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA600                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/   

Static Function MenuDef()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aRotina :=     {	{ OemTOAnsi(STR0004) , "PesqBrw"     , 0 , 1, ,.F.},;//"Pesquisar"
						{ OemTOAnsi(STR0005) , "gp600Config" , 0 , 3},;      //"Definicoes"
						{ OemTOAnsi(STR0006) , "gp600Ficha"  , 0 , 4},;      //"Ficha"
						{ OemTOAnsi(STR0007) , "Imprimir600"    , 0 , 3}}    //"Impress„o"

Return aRotina
