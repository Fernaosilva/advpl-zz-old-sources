#Include "FiveWin.ch"
#Include "Folder.ch"
#Include "Kexa730.ch"
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KEXA730  ³ Autor ³ Mauricio              ³ Data ³ 25.05.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Configurador de Etiquetas                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ KEXA730()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function KEXA730()

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Define Variaveis                                            ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local bExec
Local oDlg

Private nOpcf   :=1
Private aCabec  :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
Private aDetail :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
Private aTrail  :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
Private aImpr   :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
Private cFile   :=""
Private cType   :=""
Private nBcoHdl :=0
Private aI      := {}

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Arquivo de Conf. Nota   ³
³       Fiscal            ³
³                         ³
³ Memoria de Calculo      ³     
³ Registro 1 - USUARIOS   ³     
³ - Identif    CHR(n)   1 ³
³ - Descricao do Campo 25 ³     
³ - Posicao Inical      3 ³       
³ - Posicao Final       3 ³     
³ - Tamanho             3 ³     
³ - Campo/Conteudo     80 ³	  
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    

ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿     
³Identificadores          ³     
³ CHR(1)   - Cabecalho    ³
³ CHR(2)   - Detalhe      ³
³ CHR(3)   - Rodape       ³
³ CHR(5)   - Parametros   ³     
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Padrao para Parametros
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aI,{OemToAnsi(STR0032),Space(03),Space(03),Space(03),Space(80)})		//"Quant. de Carreiras"
AADD(aI,{OemToAnsi(STR0033),Space(03),Space(03),Space(03),Space(80)})		//"Caracters por Linha      "
AADD(aI,{OemToAnsi(STR0034),Space(03),Space(03),Space(03),Space(80)})		//"Quantidade de Linhas     "
AADD(aI,{OemToAnsi(STR0035),Space(03),Space(03),Space(03),Space(80)})		//"Espacamento Horizontal   "
AADD(aI,{OemToAnsi(STR0036),Space(03),Space(03),Space(03),Space(80)})		//"Espacamento Vertical     "

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Recupera o desenho padrao de atualizacoes                   ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg FROM  94,1 TO 243,293 TITLE OemToAnsi(STR0001) PIXEL //"Configurador de Nota Fiscal"
                                                                 	
@ 10,17 Say OemToAnsi(STR0002) SIZE 150,7 OF oDlg PIXEL  // "Estrutura‡„o dos arquivos de LayOut utilizados"
@ 18,40 Say OemToAnsi(STR0003) SIZE 100,7 OF oDlg PIXEL  // "na Emissao da Nota Fiscal"

@ 45, 007 Button OemToAnsi(STR0004) SIZE 33, 11 OF oDlg PIXEL   Action(nOpcf:=1,TypeFile(),ChangeFile()   ,If(!Empty(cFile),EditCNAB(oDlg),nOpcf:=0))        Font oDlg:oFont // "Novo"
@ 45, 040 Button OemToAnsi(STR0005) SIZE 33, 11 OF oDlg PIXEL   Action(nOpcf:=2,TypeFile(),ChangeFile()   ,If(!Empty(cFile),RestFile(oDlg),nOpcf:=0))        Font oDlg:oFont // "Restaura"
@ 45, 073 Button OemToAnsi(STR0006) SIZE 33, 11 OF oDlg PIXEL   Action(nOpcf:=3,TypeFile(),ChangeFile()   ,If(!Empty(cFile),RestFile(oDlg,.T.),nOpcf:=0))   Font oDlg:oFont // "Excluir"
@ 45, 106 Button OemToAnsi(STR0007) SIZE 33, 11 OF oDlg PIXEL   Action(nopcf:=4,oDlg:End())                                                                 		Font oDlg:oFont // "Cancelar"

ACTIVATE MSDIALOG oDlg CENTERED

Return
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ChangeFile³ Autor ³ Marcos Patricio       ³ Data ³ 05.02.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Escolhe arquivo ou cria arquivo para padroniza‡Æo CNAB     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ChangeFile()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATCONF                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
Last change:  CIA   5 Feb 96    9:44 am
*/
Static Function ChangeFile()

Local cFileChg
Local cCheck
Local cBack     := cFile

If Empty(cType)
   cType    :=Iif(nOpcf==1,OemToAnsi(STR0008)+'SIGA.ETQ',OemToAnsi(STR0008)+'*.ETQ') // "Saida | "	### "Saida | "
Endif

cFileChg    :=cGetFile(cType, OemToAnsi(OemToAnsi(STR0009))) // "Selecione arquivo"

If  Empty(cFileChg)
	cFile:=""
	Return
Endif

If  "."$cFileChg
	cFileChg := Substr(cFileChg,1,rat(".", cFileChg)-1)
Endif

cFileChg    := alltrim(cFileChg)
cFile       := Alltrim(cFileChg+Right(cType,4))

If  nOpcf == 1
	If  File(cFile)
		cFile:=""
		Help(" ",1,"AX014EXIST")
		Return
	Endif
Else
	cType := OemToAnsi(STR0008)+cFile	// "Etiquetas | "
Endif

Return
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³EditCNAB  ³ Autor ³ Marcos Patricio       ³ Data ³ 05.02.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Edita LayOut do arquivo CNAB                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³EditCnab(oDlg,cFile)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³oDlg     - Objeto pai da janela                             ³±±
±±³          ³cFile    - Arquivo a ser Criado/Editado                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATCONF                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
Last change:  CIA   5 Feb 96    9:44 am
*/
Static Function EditCNAB(oDlg,lDele)

Local oDlgLayOut
local oGetH
Local oGetD
Local oGetT
Local oLbCabec
Local oLbDetail
Local oLbTrail
Local oLbImpr
Local oBarCabec
Local oBarDetail
Local oBarTrail
Local oBarImpr
Local nControl   := 0
Local aTitles    := {}
Local aPages     := {}
Local nCabec     := 0
Local nDetail    := 0
Local nTrail     := 0
Local nImpr      := 0
Local lConfigma  := .T.
Local cTamCols	 := ""
Local i          := 0

lDele   :=IIF(lDele==NIL,.F.,lDele)

If nOpcf == 1 
   aImpr := Aclone(aI)
Endif

AADD(aTitles,OemToAnsi(STR0011))  // "Cabecalho"
AADD(aPages,"HEADER")
nControl++
nCabec := nControl

AADD(aTitles,OemToAnsi(STR0045))  // "Detelhe"
AADD(aPages,"DETAIL")
nControl++
nDetail := nControl

AADD(aTitles,OemToAnsi(STR0047))  // "Rodape"
AADD(aPages,"TRAIL")
nControl++
nTrail := nControl

AADD(aTitles,OemToAnsi(STR0042))  // "Parametros"
AADD(aPages,"IMPR")
nControl++
nImpr := nControl

SETAPILHA()

DEFINE MSDIALOG oDlgLayOut TITLE OemToAnsi(STR0012)+Space(05)+cFile ;  // "Layout da N.F."   ###  "Saida"   ### "Entrada"
FROM 8.0,0 to 34.5,81 OF oMainWnd

oFolder := TFolder():New(.5,.2,aTitles, aPages,oDlgLayOut,,,, .F., .F.,315,170,)

For i:= 1 to Len(oFolder:aDialogs)
	oFolder:aDialogs[i]:oFont := oDlgLayOut:oFont
Next

oFolder:aPrompts[1] := OemToAnsi(STR0013) // "&Cabecalho"
oFolder:aPrompts[2] := OemToAnsi(STR0046) // "&Detalhe"
oFolder:aPrompts[3] := OemToAnsi(STR0048) // "&Rodape"
oFolder:aPrompts[4] := OemToAnsi(STR0038) // "&Parametros"

PUBLIC nLastKey := 0

DEFINE SBUTTON FROM 180,255.5 TYPE 1 ENABLE OF oDlgLayOut ACTION (If(lConfirma:=If(lDele,DeleFile(),If(ValLinha(),SaveFile(),.f.)),oDlgLayout:End(),NIL))
DEFINE SBUTTON FROM 180,285.5 TYPE 2 ENABLE OF oDlgLayOut ACTION (oDlgLayOut:End())
             
// Header
#IFNDEF PROTHEUS
	@ 1,.2 LISTBOX oLbCabec FIELDS HEADER	 OemToAnsi(STR0014),; // "Descricao"
														OemToAnsi(STR0015),;	//"Linha"
														OemToAnsi(STR0016),;	//"Coluna"
														OemToAnsi(STR0017),;	//"Tamanho"
														OemToAnsi(STR0018);  // "Conteudo"
	COLSIZES 90,60,60,60,60 ;
	SIZE 307,140 OF oFolder:aDialogs[nCabec]  ;
	ON DBLCLICK (LinOut(oLbCabec:nAt,"H",.F.),oLbCabec:Refresh()) // Edi‡Æo

#ELSE
	@ 1,.2 LISTBOX oLbCabec FIELDS HEADER	 OemToAnsi(STR0014),; // "Descricao"
														OemToAnsi(STR0015),;	//"Linha"
														OemToAnsi(STR0016),;	//"Coluna"
														OemToAnsi(STR0017),;	//"Tamanho"
														OemToAnsi(STR0018);  // "Conteudo"
	COLSIZES 50,30,30,30,30 ;
	SIZE 307,140 OF oFolder:aDialogs[nCabec]  ;
	ON DBLCLICK (LinOut(oLbCabec:nAt,"H",.F.),oLbCabec:Refresh()) // Edi‡Æo
#ENDIF


oLbCabec:SetArray(aCabec)
oLbCabec:bLine   := { || { aCabec[oLbCabec:nAt,1] ,;
								 	 aCabec[oLbCabec:nAt,2] ,;
									 aCabec[oLbCabec:nAt,3] ,;
									 aCabec[oLbCabec:nAt,4] ,;
									 aCabec[oLbCabec:nAt,5] } } 
									 
// Detalhe
#IFNDEF PROTHEUS
	@ 1,.2 LISTBOX oLbDetail FIELDS HEADER 	OemToAnsi(STR0014),; // "Descricao"
											OemToAnsi(STR0015),;	//"Linha"
											OemToAnsi(STR0016),;	//"Coluna"
											OemToAnsi(STR0017),;	//"Tamanho"
											OemToAnsi(STR0018);  // "Conteudo"
	COLSIZES 90,60,60,60,60;
	SIZE 307,140 OF oFolder:aDialogs[nDetail] ;
	ON DBLCLICK (LinOut(oLbDetail:nAt,"D",.F.),oLbDetail:Refresh()) // Edi‡Æo
#ELSE
	@ 1,.2 LISTBOX oLbDetail FIELDS HEADER 	OemToAnsi(STR0014),; // "Descricao"
														OemToAnsi(STR0015),;	//"Linha"
														OemToAnsi(STR0016),;	//"Coluna"
														OemToAnsi(STR0017),;	//"Tamanho"
														OemToAnsi(STR0018);  // "Conteudo"
	COLSIZES 50,30,30,30,30;
	SIZE 307,140 OF oFolder:aDialogs[nDetail] ;
	ON DBLCLICK (LinOut(oLbDetail:nAt,"D",.F.),oLbDetail:Refresh()) // Edi‡Æo
#ENDIF

oLbDetail:SetArray(aDetail)
oLbDetail:bLine   := { || {        aDetail[oLbDetail:nAt,1] ,;
            						aDetail[oLbDetail:nAt,2] ,;
									aDetail[oLbDetail:nAt,3] ,;
									aDetail[oLbDetail:nAt,4] ,;
									aDetail[oLbDetail:nAt,5] } }

// Rodape
#IFNDEF PROTHEUS
	@ 1,.2 LISTBOX oLbTrail FIELDS HEADER 	OemToAnsi(STR0014),; // "Descricao"
											OemToAnsi(STR0015),;	//"Linha"
											OemToAnsi(STR0016),;	//"Coluna"
											OemToAnsi(STR0017),;	//"Tamanho"
											OemToAnsi(STR0018);  // "Conteudo"
	COLSIZES 90,60,60,60,60;
	SIZE 307,140 OF oFolder:aDialogs[nTrail] ;
	ON DBLCLICK (LinOut(oLbTrail:nAt,"R",.F.),oLbTrail:Refresh()) // Edi‡Æo
#ELSE
	@ 1,.2 LISTBOX oLbTrail FIELDS HEADER 	OemToAnsi(STR0014),; // "Descricao"
														OemToAnsi(STR0015),;	//"Linha"
														OemToAnsi(STR0016),;	//"Coluna"
														OemToAnsi(STR0017),;	//"Tamanho"
														OemToAnsi(STR0018);  // "Conteudo"
	COLSIZES 50,30,30,30,30;
	SIZE 307,140 OF oFolder:aDialogs[nTrail] ;
	ON DBLCLICK (LinOut(oLbTrail:nAt,"R",.F.),oLbTrail:Refresh()) // Edi‡Æo
#ENDIF

oLbTrail:SetArray(aTrail)
oLbTrail:bLine   := { || {         aTrail[oLbTrail:nAt,1] ,;
            					    aTrail[oLbTrail:nAt,2] ,;
									aTrail[oLbTrail:nAt,3] ,;
									aTrail[oLbTrail:nAt,4] ,;
									aTrail[oLbTrail:nAt,5] } }


// Parametros
#IFNDEF PROTHEUS
	@ 1,.2 LISTBOX oLbImpr FIELDS HEADER	OemToAnsi(STR0014),; // "Descricao"
														OemToAnsi(STR0015),;	//"Linha"
														OemToAnsi(STR0016),;	//"Coluna"
														OemToAnsi(STR0017),;	//"Tamanho"
														OemToAnsi(STR0018);  // "Conteudo"
	COLSIZES 90,60,60,60,60;
	SIZE 307,140 OF oFolder:aDialogs[nImpr] ;
	ON DBLCLICK (LinOut(oLbImpr:nAt,"I",.F.),oLbImpr:Refresh()) // Edi‡Æo
#ELSE
	@ 1,.2 LISTBOX oLbImpr FIELDS HEADER 	OemToAnsi(STR0014),; // "Descricao"
														OemToAnsi(STR0015),;	//"Linha"
														OemToAnsi(STR0016),;	//"Coluna"
														OemToAnsi(STR0017),;	//"Tamanho"
														OemToAnsi(STR0018);  // "Conteudo"
	COLSIZES 50,30,30,30,30;
	SIZE 307,140 OF oFolder:aDialogs[nImpr] ;
	ON DBLCLICK (LinOut(oLbImpr:nAt,"I",.F.),oLbImpr:Refresh()) // Edi‡Æo
#ENDIF

oLbImpr:SetArray(aImpr)
oLbImpr:bLine   := { || { aImpr[oLbImpr:nAt,1] ,;
									aImpr[oLbImpr:nAt,2] ,;
									aImpr[oLbImpr:nAt,3] ,;
									aImpr[oLbImpr:nAt,4] ,;
									aImpr[oLbImpr:nAt,5] } }

ACTIVATE DIALOG oDlgLayOut ON INIT(FldTools(oFolder,oLbCabec,oLbDetail,oLbTrail,oLbImpr,nCabec,nDetail,nTrail,nImpr))

SETAPILHA()
aCabec  :={}
aDetail :={}
aTrail  :={}
aImpr   :={}

aCabec  :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
aDetail :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
aTrail  :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
aImpr   :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ RestFile ³ Autor ³ Wagner Xavier         ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Restaura arquivos de Comunicacao Bancaria ja Configurados  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³RestFile(cFile,lDele)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cFile    - Arquivo a ser deletado                           ³±±
±±³          ³lDele    -                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RestFile(oDlg,lDele)

Local nTamArq
Local nBytes    :=0
Local xBuffer
Local lSave

lDele   :=IIF(lDele==NIL,.F.,lDele)

If !File(cFile)
	cFile:=""
	Help(" ",1,"AX014BCO")
	Return
Endif

nBcoHdl :=FOPEN(cFile,2+64)
nTamArq :=FSEEK(nBcoHdl,0,2)
FSEEK(nBcoHdl,0,0)

aCabec  :={}
aDetail :={}
aTrail :={}
aImpr   :={}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preenche os arrays de acordo com a Identificador             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While nBytes < nTamArq
	xBuffer := Space(117)
	FREAD(nBcoHdl,@xBuffer,117)
	If SubStr(xBuffer,1,1) == CHR(1)			//Preenche o cabecalho
		AADD(aCabec,{	SubStr(xBuffer,02,25) ,SubStr(xBuffer,27,03),;
							SubStr(xBuffer,30,03) ,SubStr(xBuffer,33,03),;
							SubStr(xBuffer,36,80 ) } )
	Elseif SubStr(xBuffer,1,1) == CHR(2)		//Preenche o Detalhe
		AADD(aDetail,{	SubStr(xBuffer,02,25) ,SubStr(xBuffer,27,03),;
							SubStr(xBuffer,30,03) ,SubStr(xBuffer,33,03),;
							SubStr(xBuffer,36,80) } )							
	Elseif SubStr(xBuffer,1,1) == CHR(3)		//Preenche o Rodape
		AADD(aTrail,{	SubStr(xBuffer,02,25) ,SubStr(xBuffer,27,03),;
							SubStr(xBuffer,30,03) ,SubStr(xBuffer,33,03),;
							SubStr(xBuffer,36,80) } )														
	Elseif SubStr(xBuffer,1,1) == CHR(5)		//Preenche os parametros para Impressao
		AADD(aImpr,{	SubStr(xBuffer,02,25) ,SubStr(xBuffer,27,03),;
							SubStr(xBuffer,30,03) ,SubStr(xBuffer,33,03),;
							SubStr(xBuffer,36,80) } )
	Endif
	nBytes += 117
Enddo
IF  Len(aCabec)==0 .And. Len(aImpr) == 0 .and. Len(aDetail) == 0 .and. Len(aTrail) == 0 
	Help(" ",1,"AX014BCO")
	Return
ENDIF

If Empty(aCabec)
	aCabec  :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
Endif

If Empty(aDetail)
	aDetail  :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
Endif

If Empty(aTrail)
	aTrail  :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
Endif

If Empty(aImpr)
	aImpr   :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
Endif

EditCNAB(oDlg,lDele)

FCLOSE(nBcoHdl)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SaveFile ³ Autor ³ Wagner Xavier         ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Salva arquivos de Comunicacao Bancaria ja Configurados     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³SaveFle(cFile)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cFile    - Arquivo a ser Criado/Editado                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATCONF                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SaveFile()

LOCAL cReg1
Local i
Local lCreat    :=.F.
Local cRegA
Local cFileback :=cFile

IF nOpcf == 2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Escolhe o nome do Arquivo a ser salvo                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ChangeFile() 
	If Empty(cFile)
		Return .F.
	Endif
	
	If cFile#cFileBack .AND. File(cFile)
		If !MsgYesNo(OemToAnsi(STR0019),OemToAnsi(STR0010)) // "Arquivo LayOut j  existe grava por cima"   ###  "LayOut Nota Fiscal"
			cFile   :=""
			Return .F.
		Endif
	Endif
Else
	If !MsgYesNo(OemToAnsi(STR0020),OemToAnsi(STR0014)) // "Confirma Grava‡Æo do arquivo LayOut"   ###   "LayOut Nota Fiscal"
		Return .F.
	Endif
EndIF

fClose(nBcoHdl)
nBcoHdl:=MSFCREATE(cFile,0)

FSEEK(nBcoHdl,0,0)

//Grava conforme a ordem de chamada da funcao
x014Form(aImpr   ,5)		//Parametros
x014Form(aCabec  ,1)		//Cabecalho
x014Form(aDetail ,2)		//Detalhe
x014Form(aTrail  ,3)		//Detalhe

FCLOSE(nBcoHdl)

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ DeleFile ³ Autor ³ Wagner Xavier         ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Deleta   arquivos de Comunicacao Bancaria ja Configurados  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DeleFile()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function DeleFile()

If Len(aCabec) > 0
	If MsgYesNo(OemToAnsi(STR0021),OemToAnsi(STR0010)) // "Deleta arquivo LayOut"  ###  "LayOut Nota Fiscal"
		FCLOSE(nBcoHdl)
		FERASE(cFile)
	Endif
Endif

Return .T.
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LinOut    ³ Autor ³ Marcos Patricio       ³ Data ³ 05.02.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Acepta linha do LayOut                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LiOut(nItem,Folder,lProcess)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nItem    - Item do array                                   ³±±
±±³          ³ Folder   - Folder Focado                                   ³±±
±±³          ³ lProcess - Processo InclusÆo ou Altera‡Æo                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATCONF                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
Last change:  CIA   5 Feb 96    9:44 am
*/
Static Function  LinOut(nItem,Folder,lProcess)

Local nOpca     :=0
Local cPosBco   :=Space(25)
Local cPosIni   :=Space(03)
Local cPosFin   :=Space(03)
Local cLenDec   :=Space(03)
Local cConteudo :=Space(80)
Local oDlg

If nOpcf==3		
	Return
Endif

If !lProcess
	If Folder=="H"			//Cabecalho
		IF Len(aCabec)==1 .AND. (Empty(aCabec[1,1]) .AND. Empty(aCabec[1,2]) .AND. Empty(aCabec[1,3]))
			MsgStop(OemToAnsi(STR0022),OemToAnsi(STR0010))  // "Nao h  dados para altera‡ao"  ###  "LayOut Nota Fiscal"
			Return
		Else
			cPosBco    :=OemToAnsi(aCabec[nItem,1])
			cPosIni    :=aCabec[nItem,2]
			cPosFin    :=aCabec[nItem,3]
			cLenDec    :=aCabec[nItem,4]
			cConteudo  :=OemToAnsi(aCabec[nItem,5])
		Endif
	Elseif Folder =="D"			//Detalhe
		IF Len(aDetail)==1 .AND. (Empty(aDetail[1,1]) .AND. Empty(aDetail[1,2]) .AND. Empty(aDetail[1,3]) )
			MsgStop(OemToAnsi(STR0022),OemToAnsi(STR0010))  // "Nao h  dados para altera‡ao"  ###  "LayOut Nota Fiscal"
			Return
		Else
			cPosBco    :=OemToAnsi(aDetail[nItem,1])
			cPosIni    :=aDetail[nItem,2]
			cPosFin    :=aDetail[nItem,3]
			cLenDec    :=aDetail[nItem,4]
			cConteudo  :=OemToAnsi(aDetail[nItem,5])
		Endif		
	Elseif Folder =="R"			//Rodape
		IF Len(aTrail)==1 .AND. (Empty(aTrail[1,1]) .AND. Empty(aTrail[1,2]) .AND. Empty(aTrail[1,3]) )
			MsgStop(OemToAnsi(STR0022),OemToAnsi(STR0010))  // "Nao h  dados para altera‡ao"  ###  "LayOut Nota Fiscal"
			Return
		Else
			cPosBco    :=OemToAnsi(aTrail[nItem,1])
			cPosIni    :=aTrail[nItem,2]
			cPosFin    :=aTrail[nItem,3]
			cLenDec    :=aTrail[nItem,4]
			cConteudo  :=OemToAnsi(aTrail[nItem,5])
		Endif				
	ElseIf Folder == "I" 	//Parametros para Impressao
		IF Len(aImpr)==1 .AND. (Empty(aImpr[1,1]) .AND. Empty(aImpr[1,2]) .AND. Empty(aImpr[1,3]) )
			MsgStop(OemToAnsi(STR0022),OemToAnsi(STR0010))  // "Nao h  dados para altera‡ao"  ###  "LayOut Nota Fiscal"
			Return
		Else
			cPosBco    :=OemToAnsi(aImpr[nItem,1])
			cPosIni    :=aImpr[nItem,2]
			cPosFin    :=aImpr[nItem,3]
			cLenDec    :=aImpr[nItem,4]
			cConteudo  :=OemToAnsi(aImpr[nItem,5])
		Endif
	Endif
Endif

DEFINE MSDIALOG oDlg FROM  15,6 TO 196,366 TITLE OemToAnsi(STR0010) PIXEL // "LayOut Nota Fiscal"

@ -2, 2 TO 74, 179 OF oDlg  PIXEL

@ 08,05 SAY     OemToAnsi(STR0014)      SIZE 31, 07 OF oDlg PIXEL // "Descricao"
@ 07,53 MSGET   cPosBco Picture "@X"    When IIF(Folder=="I",.F.,.T.) SIZE 70, 10 OF oDlg PIXEL

@ 21,05 SAY     OemToAnsi(STR0015) 	    SIZE 46, 07 OF oDlg PIXEL // "Linha"
@ 20,53 MSGET   cPosIni  Picture "999"  When IIF(Folder=="I",.F.,.T.) Valid ChkLi014(cPosIni,cPosFin,nItem,Folder,lProcess) SIZE 21, 10 OF oDlg PIXEL	

@ 34,05 SAY     OemToAnsi(STR0016)   	SIZE 41, 07 OF oDlg PIXEL // "Coluna"
@ 33,53 MSGET   cPosFin  Picture "999"  When IIF(Folder=="I",.F.,.T.) Valid ChkCo014(cPosIni,cPosFin,nItem,Folder,lProcess) .And. Val(cPosFin) >= 0  SIZE 21, 10 OF oDlg PIXEL		

@ 47,05 SAY     OemToAnsi(STR0017)   	SIZE 028,07 OF oDlg PIXEL // "Tamanho"
@ 46,53 MSGET   cLenDec  Picture "999"  When IIF(Folder=="I",.T.,.T.) Valid Val(cLenDec) >= 0 SIZE 011,10 OF oDlg PIXEL

@ 60,05 SAY     OemToAnsi(STR0018)   	SIZE 031,07 OF oDlg PIXEL // "Conte£do"
@ 59,53 MSGET   cConteudo               When IIF(Folder=="I",.F.,.T.) SIZE 123,10 OF oDlg PIXEL		


DEFINE SBUTTON FROM 77,124 TYPE 1 ENABLE OF oDlg ACTION ( TypeFile(),  nOpca:=1, if(ValTudo(cPosIni,cPosFin,cLenDec,cConteudo,nItem,Folder,lProcess),oDlg:End(),nOpca:= 0)  )
DEFINE SBUTTON FROM 77,152 TYPE 2 ENABLE OF oDlg ACTION oDlg:End()

ACTIVATE MSDIALOG oDlg CENTERED

If  nOpca == 1
	If  lProcess		
		If Folder=="H"
			IF Len(aCabec)==1 .AND. ( Empty(aCabec[1,1]) .AND. Empty(aCabec[1,2]) .AND. Empty(aCabec[1,3]) )
				aCabec[1]   :={cPosBco,cPosIni,cPosFin,cLenDec,cConteudo}
			Else
				Aadd(aCabec,{cPosBco,cPosIni,cPosFin,cLenDec,cConteudo} )
			Endif
		ElseIf Folder == "I"
			IF Len(aImpr)==1 .AND. ( Empty(aImpr[1,1]) .AND. Empty(aImpr[1,2]) .AND. Empty(aImpr[1,3]) )
				aImpr[1]   :={cPosBco,cPosIni,cPosFin,cLenDec,cConteudo}
			Else
				Aadd(aImpr,{cPosBco,cPosIni,cPosFin,cLenDec,cConteudo} )
			Endif			
		ElseIf Folder == "D"
			IF Len(aDetail)==1 .AND. ( Empty(aDetail[1,1]) .AND. Empty(aDetail[1,2]) .AND. Empty(aDetail[1,3]) )
				aDetail[1]   :={cPosBco,cPosIni,cPosFin,cLenDec,cConteudo}
			Else
				Aadd(aDetail,{cPosBco,cPosIni,cPosFin,cLenDec,cConteudo} )
			Endif		
		ElseIf Folder == "R"
			IF Len(aTrail)==1 .AND. ( Empty(aTrail[1,1]) .AND. Empty(aTrail[1,2]) .AND. Empty(aTrail[1,3]) )
				aTrail[1]   :={cPosBco,cPosIni,cPosFin,cLenDec,cConteudo}
			Else
				Aadd(aTrail,{cPosBco,cPosIni,cPosFin,cLenDec,cConteudo} )
			Endif					
    	Endif
	Else
		If Folder=="H"
			aCabec[nItem]  :={cPosBco,cPosIni,cPosFin,cLenDec,cConteudo}
		ElseIf Folder == "I"
			aImpr[nItem]   :={cPosBco,cPosIni,cPosFin,cLenDec,cConteudo}
		ElseIf Folder == "D"
			aDetail[nItem] :={cPosBco,cPosIni,cPosFin,cLenDec,cConteudo}			
		ElseIf Folder == "R"
			aTrail[nItem] :={cPosBco,cPosIni,cPosFin,cLenDec,cConteudo}						
		Endif
	Endif

Endif

Return
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ LinDel   ³ Autor ³ Marcos Patricio       ³ Data ³ 05.02.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Deleta linha do LayOut                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LiDel(nItem,Folder,oLbCabec,oLbProd,oLbRodape)             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nItem        - Item do array                               ³±±
±±³          ³ Folder       - Pasta Focada                                ³±±
±±³          ³ oLbCabec     - Objeto ListBox do Cabec                     ³±±
±±³          ³ oLbProd      - Objeto ListBox do Prod                      ³±±
±±³          ³ oLbRodape    - Objeto ListBox do Rodape                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATCONF                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
Last change:  CIA   5 Feb 96    9:44 am
*/
Static Function LinDel(nItem,Folder,oLbCabec,oLbDetail,oLbTrail,oLbImpr)

If  nOpcf==3
	Return
Endif

If  Folder=="H"
	IF  Len(aCabec)==1 .AND. (Empty(aCabec[1,1]) .AND. Empty(aCabec[1,2]) .AND. Empty(aCabec[1,3]))
		MsgStop(OemToAnsi(STR0023),OemToAnsi(STR0010)) // "Nao h  dados para dele‡ao"  ### "LayOut Nota Fiscal"
		Return
	Else
		If  MsgYesNo(OemToAnsi(STR0024),OemToAnsi(STR0010)) // "Confirma dele‡ao"  ###  "LayOut Nota Fiscal"
			ADEL(aCabec,nItem)
			ASIZE(aCabec,Len(aCabec)-1)
		Endif
	Endif
	If  Len(aCabec) == 0
		aCabec :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
	Endif
	oLbCabec:SetArray(aCabec)
	oLbCabec:bLine   := { || { aCabec[oLbCabec:nAt,1] ,;
	aCabec[oLbCabec:nAt,2] ,;
	aCabec[oLbCabec:nAt,3] ,;
	aCabec[oLbCabec:nAt,4] ,;
	aCabec[oLbCabec:nAt,5] } }
	oLbCabec:Refresh(.f.)
	
ElseIf Folder == "I"
	IF  Len(aImpr)==1 .AND. (Empty(aImpr[1,1]) .AND.  Empty(aImpr[1,2])) 
		MsgStop(OemToAnsi(STR0023),OemToAnsi(STR0010)) // "Nao h  dados para dele‡ao"  ###   "LayOut Nota Fiscal"
		Return
	Else
		If  MsgYesNo(OemToAnsi(STR0024),OemToAnsi(STR0010)) // "Confirma dele‡ao"  ###  "LayOut Nota Fiscal"
			ADEL(aImpr,nItem)
			ASIZE(aImpr,Len(aImpr)-1)
		Endif
	Endif
	If  Len(aImpr) == 0
		aImpr :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
	Endif
	oLbImpr:SetArray(aImpr)
	oLbImpr:bLine   := { || { aImpr[oLbImpr:nAt,1] ,;
	aImpr[oLbImpr:nAt,2] ,;
	aImpr[oLbImpr:nAt,3] ,;
	aImpr[oLbImpr:nAt,4] ,;
	aImpr[oLbImpr:nAt,5] } }
	oLbImpr:Refresh(.f.)
	
ElseIf Folder == "D"
	IF  Len(aDetail)==1 .AND. (Empty(aDetail[1,1]) .AND.  Empty(aDetail[1,2])) //.AND. Empty(aDetail[1,3]) )
		MsgStop(OemToAnsi(STR0023),OemToAnsi(STR0010)) // "Nao h  dados para dele‡ao"  ###   "LayOut Nota Fiscal"
		Return
	Else
		If  MsgYesNo(OemToAnsi(STR0024),OemToAnsi(STR0010)) // "Confirma dele‡ao"  ###  "LayOut Nota Fiscal"
			ADEL(aDetail,nItem)
			ASIZE(aDetail,Len(aDetail)-1)
		Endif
	Endif
	If  Len(aDetail) == 0
		aDetail :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
	Endif
	oLbDetail:SetArray(aDetail)
	oLbDetail:bLine   := { || { aDetail[oLbDetail:nAt,1] ,;
	aDetail[oLbDetail:nAt,2] ,;
	aDetail[oLbDetail:nAt,3] ,;
	aDetail[oLbDetail:nAt,4] ,;
	aDetail[oLbDetail:nAt,5] } }
	oLbDetail:Refresh(.f.)	
	
ElseIf Folder == "R"
	IF  Len(aTrail)==1 .AND. (Empty(aTrail[1,1]) .AND.  Empty(aTrail[1,2])) 
		MsgStop(OemToAnsi(STR0023),OemToAnsi(STR0010)) // "Nao h  dados para dele‡ao"  ###   "LayOut Nota Fiscal"
		Return
	Else
		If  MsgYesNo(OemToAnsi(STR0024),OemToAnsi(STR0010)) // "Confirma dele‡ao"  ###  "LayOut Nota Fiscal"
			ADEL(aTrail,nItem)
			ASIZE(aTrail,Len(aTrail)-1)
		Endif
	Endif
	If  Len(aTrail) == 0
		aTrail :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
	Endif
	oLbTrail:SetArray(aTrail)
	oLbTrail:bLine   := { || { aTrail[oLbTrail:nAt,1] ,;
	aTrail[oLbTrail:nAt,2] ,;
	aTrail[oLbTrail:nAt,3] ,;
	aTrail[oLbTrail:nAt,4] ,;
	aTrail[oLbTrail:nAt,5] } }
	oLbTrail:Refresh(.f.)	
	
Endif

Return
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ TypeFile ³ Autor ³ Marcos Patricio       ³ Data ³ 05.02.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Seta o tipo de arqruivo em uso                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TypeFile()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATCONF                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
Last change:  CIA   5 Feb 96    9:44 am
*/
Static Function TypeFile()

cType    :=Iif(nOpcf==1,OemToAnsi(STR0008)+'SIGA.ETQ',OemToAnsi(STR0008)+'*.ETQ') // "Saida | "  ###   "Saida | "

Return Nil
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FldTools ³ Autor ³ Marcos Patricio                 ³ Data ³ 05.02.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Barra de botäes das pastas                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FldTools(oFld,oLbCabec,oLbProd,oLbRodape,nCabec)   		³±±                                       
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oFld         - Objeto do Folder                                      ³±±
±±³          ³ oLbCabec    - Objeto ListBox do Cabec                              	³±±
±±³          ³ oLbProd    - Objeto ListBox do Prod                              		³±±
±±³          ³ oLbRodape     - Objeto ListBox do Rodape                             ³±±
±±³          ³ nCabec      - Referencia da pasta do Objeto Folder                  	³±±
±±³          ³ nProd      - Referencia da pasta do Objeto Folder                  	³±±
±±³          ³ nRodape       - Referencia da pasta do Objeto Folder                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATCONF                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static FUNCTION FldTools(oFld,oLbCabec,oLbDetail,oLbTrail,oLbImpr,nCabec,nDetail,nTrail,nImpr)

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ As barras de botäes utilizados nos folders tˆm que ser dife-³
// ³ devido ao tratamento PIXEL feito no Protheus                ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFNDEF PROTHEUS
	@ .1,02 BUTTON OemToAnsi(STR0025) SIZE 50,20 OF oFld:aDialogs[nCabec] ACTION (LinOut(oLbCabec:nAt,"H",.T.),oLbCabec:Refresh())  //"Incluir"
	@ .1,15 BUTTON OemToAnsi(STR0026) SIZE 50,20 OF oFld:aDialogs[nCabec] ACTION (LinDel(oLbCabec:nAt,"H",oLbCabec),oLbCabec:Refresh())  //"Excluir"
	@ .1,28 BUTTON OemToAnsi(STR0027) SIZE 50,20 OF oFld:aDialogs[nCabec] ACTION (LinOut(oLbCabec:nAt,"H",.F.),oLbCabec:Refresh()) //"Editar"

	@ .1,02 BUTTON OemToAnsi(STR0025) SIZE 50,20 OF oFld:aDialogs[nDetail] ACTION (LinOut(oLbDetail:nAt,"D",.T.),oLbDetail:Refresh())  //"Incluir"
	@ .1,15 BUTTON OemToAnsi(STR0026) SIZE 50,20 OF oFld:aDialogs[nDetail] ACTION (LinDel(oLbDetail:nAt,"D",oLbCabec,oLbDetail),oLbDetail:Refresh())  //"Excluir"
	@ .1,28 BUTTON OemToAnsi(STR0027) SIZE 50,20 OF oFld:aDialogs[nDetail] ACTION (LinOut(oLbDetail:nAt,"D",.F.),oLbDetail:Refresh()) //"Editar"

	@ .1,02 BUTTON OemToAnsi(STR0025) SIZE 50,20 OF oFld:aDialogs[nTrail] ACTION (LinOut(oLbTrail:nAt,"R",.T.),oLbTrail:Refresh())  //"Incluir"
	@ .1,15 BUTTON OemToAnsi(STR0026) SIZE 50,20 OF oFld:aDialogs[nTrail] ACTION (LinDel(oLbTrail:nAt,"R",oLbTrail),oLbCabec,oLbDetail,oLbTrail:Refresh())  //"Excluir"
	@ .1,28 BUTTON OemToAnsi(STR0027) SIZE 50,20 OF oFld:aDialogs[nTrail] ACTION (LinOut(oLbTrail:nAt,"R",.F.),oLbTrail:Refresh()) //"Editar"

	@ .1,28 BUTTON OemToAnsi(STR0027) SIZE 50,20 OF oFld:aDialogs[nImpr] ACTION (LinOut(oLbImpr:nAt,"I",.F.),oLbImpr:Refresh()) //"Editar"
	
#ELSE
	@ .8,02 BUTTON OemToAnsi(STR0025) SIZE 25,10 PIXEL OF oFld:aDialogs[nCabec] ACTION (LinOut(oLbCabec:nAt,"H",.T.),oLbCabec:Refresh())  //"Incluir"
	@ .8,28 BUTTON OemToAnsi(STR0026) SIZE 25,10 PIXEL OF oFld:aDialogs[nCabec] ACTION (LinDel(oLbCabec:nAt,"H",oLbCabec),oLbCabec:Refresh())  //"Excluir"
	@ .8,54 BUTTON OemToAnsi(STR0027) SIZE 25,10 PIXEL OF oFld:aDialogs[nCabec] ACTION (LinOut(oLbCabec:nAt,"H",.F.),oLbCabec:Refresh()) //"Editar"

	@ .8,02 BUTTON OemToAnsi(STR0025) SIZE 25,10 PIXEL OF oFld:aDialogs[nDetail] ACTION (LinOut(oLbDetail:nAt,"D",.T.),oLbDetail:Refresh())  //"Incluir"
	@ .8,28 BUTTON OemToAnsi(STR0026) SIZE 25,10 PIXEL OF oFld:aDialogs[nDetail] ACTION (LinDel(oLbDetail:nAt,"D",oLbCabec,oLbDetail),oLbDetail:Refresh())  //"Excluir"
	@ .8,54 BUTTON OemToAnsi(STR0027) SIZE 25,10 PIXEL OF oFld:aDialogs[nDetail] ACTION (LinOut(oLbDetail:nAt,"D",.F.),oLbDetail:Refresh()) //"Editar"

	@ .8,02 BUTTON OemToAnsi(STR0025) SIZE 25,10 PIXEL OF oFld:aDialogs[nTrail] ACTION (LinOut(oLbTrail:nAt,"R",.T.),oLbTrail:Refresh())  //"Incluir"
	@ .8,28 BUTTON OemToAnsi(STR0026) SIZE 25,10 PIXEL OF oFld:aDialogs[nTrail] ACTION (LinDel(oLbTrail:nAt,"R",oLbCabec,oLbDetail,oLbTrail),oLbTrail:Refresh())  //"Excluir"
	@ .8,54 BUTTON OemToAnsi(STR0027) SIZE 25,10 PIXEL OF oFld:aDialogs[nTrail] ACTION (LinOut(oLbTrail:nAt,"R",.F.),oLbTrail:Refresh()) //"Editar"

	@ .8,54 BUTTON OemToAnsi(STR0027) SIZE 25,10 PIXEL OF oFld:aDialogs[nImpr] ACTION (LinOut(oLbImpr:nAt,"I",.F.),oLbImpr:Refresh()) //"Editar"

#ENDIF
    
RETURN NIL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ X014Form ³ Autor ³ Wagner Xavier         ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava um Array no Novo Arquivo de Comunicao Bancaria       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static FuncTion x014Form(aComun,nIdent)

Local i
Local cReg1
Local cRegA

For i:=1 To Len(aComun)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a linha esta em branco                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cReg1:= aComun[i][1]+aComun[i][2]+;
		aComun[i][3]+aComun[i][4]+aComun[i][5]
	IF !Empty(cReg1)
		cRegA:= CHR(nIdent)+cReg1
		FWRITE(nBcoHdl,cRegA+CHR(13)+CHR(10),117)   //grava nova linha
	EndIF
Next i

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ChkLi014 ³ Autor ³ Ronaldo Ricardo       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de validacao da posicao Linha                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static FuncTion ChkLi014(cPosI,cPosF,nItem,Folder,lProcess)

LOCAL lRet      := .F.
Local cPosChk   := "000"

If lProcess
	If Folder =="H"
		cPosChk := If(Len(aCabec)==1,"000",	aCabec[Len(aCabec),2])
	ElseIf Folder == "D"
		cPosChk :=	If(Len(aDetail)==1,"000", aDetail[Len(aDetail),2])
	ElseIf Folder == "R"
		cPosChk :=	If(Len(aTrail)==1,"000",  aTrail[Len(aTrail),2])		
	ElseIf Folder == "I"
		lRet := .T.	
		Return(lRet)		
	EndIf
EndIf

If Val(cPosI) >= Val(cPosChk)
	lRet := .T.
EndIf

if  !lRet
	MsgStop(OemToAnsi(STR0029),OemToAnsi(STR0010)) // "Linha Invalida!"  ###  "LayOut Nota Fiscal"
endif

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ChkCo014 ³ Autor ³ Ronaldo Ricardo       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de validacao da posicao Coluna                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static FuncTion ChkCo014(cPosI,cPosF,nItem,Folder,lProcess)

LOCAL lRet      := .F.
Local cPosChk   := "000"
Local cPosAnt   := "000"

If lProcess
	If Folder =="H"
		cPosChk :=	StrZero(Val(aCabec[Len(aCabec),3])+Val(aCabec[Len(aCabec),4]),3)
		cPosAnt := aCabec[Len(aCabec),2]
	ElseIf Folder =="D"
		cPosChk :=	StrZero(Val(aDetail[Len(aDetail),3])+Val(aDetail[Len(aDetail),4]),3)
		cPosAnt := aDetail[Len(aDetail),2]		
	ElseIf Folder =="R"
		cPosChk :=	StrZero(Val(aTrail[Len(aTrail),3])+Val(aTrail[Len(aTrail),4]),3)
		cPosAnt := aTrail[Len(aTrail),2]				
	ElseIf Folder == "I"
		lRet := .T.	
		Return(lRet)
	EndIf
EndIf

If Val(cPosF) >= Val(cPosChk)  .Or. Val(cPosI) > Val(cPosAnt)
	lRet := .T.
EndIf

if  !lRet
	MsgStop(OemToAnsi(STR0030),OemToAnsi(STR0010)) // "Coluna Invalida!"  ###  "LayOut Nota Fiscal"
endif

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ValLinha  ³ Autor ³ Ronaldo Ricardo       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para validar o parametro tamanho da Nota Fiscal.    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ValLinha()

Local lRet := .T.

//Parametro que define o tamanho da nota fiscal em linhas
If Empty(aImpr[1,4]) .or. Empty(aImpr[2,4]) .or. Empty(aImpr[3,4]) .or. Empty(aImpr[4,4]) .or. Empty(aImpr[5,4])
	MsgStop(OemToAnsi(STR0044),OemToAnsi(STR0010)) 
	lRet := .F.
EndIf

Return(lRet)

*******************
Static Function ValTudo(cPosIni,cPosFim,cLenDec,cConteudo,nItem,Folder,lProcess)

Local lRet := .T.

If Folder <> "I"
   If Val(cPosIni) <= 0 .And. Val(cPosFim) <= 0 .And. Val(cLenDec) <= 0
      MsgStop(OemToAnsi(STR0043),OemToAnsi(STR0010)) 	//"Existem dados incompletos. Verifique!"  ###  "LayOut Nota Fiscal"				
      lRet := .F.	
   EndIf
Endif	

Return(lRet)