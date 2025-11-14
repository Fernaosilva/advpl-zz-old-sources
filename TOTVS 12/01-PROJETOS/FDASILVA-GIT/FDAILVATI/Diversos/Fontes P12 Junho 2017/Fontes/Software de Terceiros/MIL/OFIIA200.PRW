// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 14     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#INCLUDE "ofiia200.ch"
#Include "Folder.ch"
#Include "Fileio.ch"
#include "tbiconn.ch"
#include "Protheus.ch"

Static aImprime      := {}
Static lMostraFiltro := .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OFIIA200 ³ Autor ³  Renata               ³ Data ³ 27/03/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Interpretacao arquvivos textos (tranmsissao/recepcao)      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Integracao                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIIA200(nProcessoP,cMarcaP,cAssuntoP,cCondMarcP,cNomeArquP,cEmpresaP,cFilialP,lImprime)

Local cIndVO6, cChave, cCond
Local ix1 := 0 , aAltSx1 := {}
Private aRotina := MenuDef()
Private lAuto := .f.	, lImpressao:=.f.
Private nProcesso:="",cMarca:="",cAssunto:="",cCondMarc:="",cNomeArqu:="",cEmpr:="",cFil:=""

Default cCondMarcP := ".T."
Default lImprime   := .f.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro := OemToAnsi(STR0003)               //"Interpretacao Layout's" //"Interpretacao de Layout's"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*
If ExistBlock("VWIA200")      // VW
	ExecBlock("VWIA200",.f.,.f.,{})
	Return
ElseIf ExistBlock("GMIA200")  // GM
	ExecBlock("GMIA200",.f.,.f.,{})
	Return
ElseIf ExistBlock("FIIA200")	// Fiat
	ExecBlock("FIIA200",.f.,.f.,{})
	Return
ElseIf ExistBlock("FOIA200")  // Ford
	ExecBlock("FOIA200",.f.,.f.,{})
	Return
ElseIf ExistBlock("HOIA200")  // Honda
	ExecBlock("HOIA200",.f.,.f.,{})
	Return
EndIf
*/
If nProcessoP # NIL .Or. cMarcaP # NIL .Or. cAssuntoP # NIL
	
	If ValType(nProcessoP) == "A"  && No processo WorkFlow o parameto e passado como vetor
		If Len(nProcessoP) >= 1
			nProcesso:=nProcessoP[1]
		EndIf
		If Len(nProcessoP) >= 2
			cMarca:=nProcessoP[2]
		EndIf
		If Len(nProcessoP) >= 3
			cAssunto:=nProcessoP[3]
		EndIf
		If Len(nProcessoP) >= 4
			cCondMarc:=nProcessoP[4]
		Else
			cCondMarc:=".T."
		EndIf
		If Len(nProcessoP) >= 5
			cNomeArqu:=nProcessoP[5]
		EndIf
		If Len(nProcessoP) >= 6
			cEmpr:=nProcessoP[6]
		EndIf
		If Len(nProcessoP) >= 7
			cFil:=nProcessoP[7]
		EndIf
		
		nModulo := 11
		cModulo := "OFI"
		__cInternet := 'AUTOMATICO'
		
		If Type("cArqTab")=="U"
			cArqTab:=""
		EndIf
		
		cFOPENed := ""
		
		dDataBase:= Date()
		
		FS_OPENARQ()
		
	Else
		
		nProcesso  :=nProcessoP
		cMarca     :=cMarcaP
		cAssunto   :=cAssuntoP
		cCondMarc  :=cCondMarcP
		cNomeArqu  :=cNomeArquP
		
	EndIf
	
	lAuto      := .t.
	lImpressao := lImprime
	lMsHelpAuto:=.t.
	lMsErroAuto:=.f.
	
EndIf

If lAuto
	aAltSx1  := { {"01",Str(nProcesso,1),"","","","","","","","","","","","","","",""},;
	{"02",cMarca    ,"","","","","","","","","","","","","","",""}}
	FG_AltSx1("INTVH6","A",aAltSx1)
EndIf

DbSelectArea("VH0")
DbSelectArea("VH1")
DbSelectArea("VH2")
DbSelectArea("VH3")
DbSelectArea("VH4")
DbSelectArea("VH5")
DbSelectArea("VH6")
DbSelectArea("VH7")

DbSelectArea("VH6")
DbSetOrder(1)

If lAuto
	Pergunte("INTVH6", .F. )
	MV_PAR01 := nProcesso
	MV_PAR02 := cMarca
Else
	If !Pergunte("INTVH6", .T. )
		Return
	EndIf
EndIf

Private cCodMar  := MV_PAR02
Private nQtd     := 0
Private cIte     := ""
Private cBase    := ""
Private oLbox
Private oOk      := LoadBitmap( GetResources(), "LBOK" )
Private oNo      := LoadBitmap( GetResources(), "LBNO" )
Private oVerde   := LoadBitmap( GetResources(), "BR_VERDE" )
Private oVermelho:= LoadBitmap( GetResources(), "BR_VERMELHO" )
Private oAmarelo := LoadBitmap( GetResources(), "BR_AMARELO" )
Private oTik     := LoadBitmap( GetResources(), "LBTIK" )
Private bBlock     := ErrorBlock()
Private bErro      := ErrorBlock( { |e| lMsErroAuto := !ChekBug( e ) } )
Private lMsErroAuto := .f.

If MV_PAR01 == 2  && Exportacao
	
	aRotina := { { STR0001  ,"axPesqui", 0 , 1},; 					//Pesquisar
	{ STR0002 ,"Processa({|| IA200()})"    , 0 , 4 },; //Interpretar
	{ STR0014 ,"FS_HIA200"   , 0 , 3   }}  			//Interpretar
	
	//                 { "Check Arq" ,"CHKTXT"   , 0 , 3   }}  //Interpretar //"Interpretar"
EndIf

dbSelectArea("VH6")
cIndex  := CriaTrab(nil,.f.)
cChave  := IndexKey()
cCond   := 'VH6_ORIGEM=="'+str(MV_PAR01,1)+'" .and. VH6_CODMAR=="'+cCodMar+'" .and. FS_IA200FIL()'

IndRegua("VH6",cIndex,cChave,,cCond,STR0008) //"Aguarde, filtrando registros..."

If lAuto
	
	If MV_PAR01 == 2  && Exportacao
		DbSelectArea("VH6")
		DbSetOrder(1)
		If DbSeek(xFilial("VH6") + cCodMar + cAssunto )
			IA200()
		EndIf
	Else
		FS_IMPARQ()
	EndIf
	
Else
	If MV_PAR01 == 2
		mBrowse( 6, 1,22,75,"VH6")
	Else
		FS_IMPARQ()
	EndIf
EndIf

ErrorBlock(bBlock)

dbSelectArea("VH6")
Set Filter to
RetIndex()
DbsetOrder(1)
#IFNDEF TOP
	If File(cIndex+OrdBagExt())
		fErase(cIndex+OrdBagExt())
	EndIf
#EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_IMPARQ ºAutor  ³Fabio               º Data ³  04/04/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Importa arquivos de integracao                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_IMPARQ()

Local lInverte := .F. , nRadio := 1

Private aArqImp := {} , aSegImp := {} , aLinhaNIdent := {} , nOpca := 0 , lAtualizar:=.t.
Private oFolder1 , oFolder2 , oAtualizar , oImpressao , cIndexVIM
Private cMarcaBrow    := GetMark()
Private cMsgLog := ""

lMostraFiltro := .t.
aImprime      := {}

If !lAuto
	lImpressao:=.f.
EndIf

FG_SEEK("VE4","cCodMar",1,.f.)

&& Filtra arquivo de controle de importacao
dbSelectArea("VIM")
cIndexVIM  := CriaTrab(nil,.f.)
FS_FILARQIMP(.f.)

&& Adiciona arquivo a partir da configuracao do VH2
FS_ADDVH2()

If Len(aArqImp) == 0
	Aadd( aArqImp , {.f.,"",0,Ctod("  /  /  "),0,0,.f.} )
EndIf

If Len(aSegImp) == 0
	Aadd(aSegImp,{ 0 , "1" , "1" , Space(10) , Space(03) , Space(06) , Space(10) , Space(40) , 0 , Space(40) , .f., "" })
EndIf

If Len(aLinhaNIdent) == 0
	Aadd(aLinhaNIdent,{ 0 , Space(01) })
EndIf

If !lAuto
	
	DEFINE MSDIALOG oDlg TITLE OemtoAnsi(STR0004) FROM  08.1,10.6 TO 30.4,90.3 OF oMainWnd && ARQUIVOS PARA IMPORTACAO //"Arquivos para Importacao"
	
	@ 001,001 FOLDER oFolder1 SIZE 312,149 OF oDlg PROMPTS STR0015,STR0016,STR0017 PIXEL
	
	@ 001,.1 LISTBOX oBoxArquivos FIELDS HEADER OemToAnsi(""),;
	OemToAnsi(STR0005),;  && "Nome do Arquivo"
	OemtoAnsi(STR0011),;  && "Tamanho"
	OemtoAnsi(STR0006),;  && "Data"
	OemToAnsi(STR0007);   && "Hora"
	COLSIZES 10,100,45,35,30;
	SIZE 308,115 OF oFolder1:aDialogs[1] PIXEL ON DBLCLICK ( aArqImp[oBoxArquivos:nAt,1] := !aArqImp[oBoxArquivos:nAt,1] , FS_MUDAFLAG(oBoxArquivos:nAt,aArqImp[oBoxArquivos:nAt,1],aArqImp[oBoxArquivos:nAt,2],"1",,.t.) )
	//	            SIZE 308,115 OF oFolder1:aDialogs[1] PIXEL ON DBLCLICK ( aArqImp[oBoxArquivos:nAt,1] := !aArqImp[oBoxArquivos:nAt,1] , FS_MUDAFLAG(oBoxArquivos:nAt,aArqImp[oBoxArquivos:nAt,1],aArqImp[oBoxArquivos:nAt,2],"1"), (If( Ascan(aSegImp,{|x| x[4]==aArqImp[oBoxArquivos:nAt,02] .And. x[2] $ "2/3" }) == 0 ,.t.,aArqImp[oBoxArquivos:nAt,1] := .f.)) )
	
	oBoxArquivos:SetArray(aArqImp)
	oBoxArquivos:bLine := { || { if(aArqImp[oBoxArquivos:nAt,01] == .f.,oNo,oTik) ,;
	aArqImp[oBoxArquivos:nAt,02] ,;
	aArqImp[oBoxArquivos:nAt,03] ,;
	aArqImp[oBoxArquivos:nAt,04] ,;
	aArqImp[oBoxArquivos:nAt,05] }}
	
	DEFINE SBUTTON FROM 120,278 TYPE 14 ACTION FS_LOCARQ() ENABLE OF oFolder1:aDialogs[1]
	
	oGetArqImp := MsSelect():New("VIM","VIM_OK","VIM_STATUS=='0'",,@lInverte,@cMarcaBrow,{001,003,115,308},,,oFolder1:aDialogs[2])
	
	oGetArqImp:oBrowse:BlDblClick := {|| FS_FLAGGETDB() }
	oGetArqImp:oBrowse:aColumns[2]:bData := {|| IF(VIM->VIM_STATUS=="1",oVermelho,IF(VIM->VIM_STATUS=="2",oAmarelo,oVerde)) }
	oGetArqImp:oBrowse:aColumns[3]:bData := {|| OEMTOANSI( IF(Empty(VIM->VIM_SEGMEN),VIM->VIM_ARQANT,SPACE(LEN(VIM->VIM_ARQANT))) ) }
	
	@ 117,001 RADIO oRadio VAR nRadio PROMPT STR0018,STR0019 3D OF oFolder1:aDialogs[2] PIXEL SIZE 075,10
	oRadio:bChange:={|| FS_FILARQIMP(.f.,nRadio) }
	
	DEFINE SBUTTON FROM 120,278 TYPE 5  ACTION (BrwLegenda(STR0020,STR0021,{	{"BR_VERMELHO" ,STR0022},;
	{"BR_AMARELO"  ,STR0023},;
	{"BR_VERDE"    ,STR0024}	} ) ) ENABLE ONSTOP STR0021 OF oFolder1:aDialogs[2]
	
	DEFINE SBUTTON FROM 120,238 TYPE 17 ACTION FS_FILARQIMP() ENABLE OF oFolder1:aDialogs[2]
	
	@ 000,001 FOLDER oFolder2 SIZE 312,135 OF oFolder1:aDialogs[3] PROMPTS STR0025,STR0026 PIXEL
	
	@ 001,.1 LISTBOX oBoxSegmento FIELDS HEADER OemToAnsi(""),;
	OemToAnsi(STR0027),;
	OemToAnsi(STR0028),;
	OemToAnsi(STR0029),;
	OemtoAnsi(STR0030),;
	OemtoAnsi(STR0031);
	COLSIZES 10,10,80,30,30,100;
	SIZE 308,102 OF oFolder2:aDialogs[1] PIXEL ON DBLCLICK FS_FLAGSEG(oBoxSegmento:nAt,,aSegImp[oBoxSegmento:nAt,11],aSegImp[oBoxSegmento:nAt,12])
	
	oBoxSegmento:SetArray(aSegImp)
	oBoxSegmento:bLine := { || { if(aSegImp[oBoxSegmento:nAt,02] == "3",oVerde,if(aSegImp[oBoxSegmento:nAt,02] == "2",oAmarelo,oNo)) ,;
	iif(aSegImp[oBoxSegmento:nAt,03] == "3",oVerde,if(aSegImp[oBoxSegmento:nAt,03] == "2",oAmarelo,oVermelho)) ,;
	aSegImp[oBoxSegmento:nAt,04] ,;
	aSegImp[oBoxSegmento:nAt,06] ,;
	aSegImp[oBoxSegmento:nAt,07] ,;
	aSegImp[oBoxSegmento:nAt,08] }}
	
	DEFINE SBUTTON FROM 108,276 TYPE 5  ACTION (BrwLegenda(STR0020,STR0021,{	{"BR_VERMELHO" ,STR0022},;
	{"BR_AMARELO"  ,STR0023},;
	{"BR_VERDE"    ,STR0024}	} ) ) ENABLE ONSTOP STR0021 OF oFolder2:aDialogs[1]
	
	@ 001,.1 LISTBOX oBoxNSegmento FIELDS HEADER OemToAnsi(STR0032),;
	OemToAnsi(STR0033);
	SIZE 308,130 OF oFolder2:aDialogs[2] PIXEL
	
	oBoxNSegmento:SetArray(aLinhaNIdent)
	oBoxNSegmento:bLine := { || { StrZero( aLinhaNIdent[oBoxNSegmento:nAt,01] , 7 ) ,;
	aLinhaNIdent[oBoxNSegmento:nAt,02]	}}
	
	@ 152, 005 CHECKBOX oAtualizar VAR lAtualizar PROMPT STR0034 ;
	OF oDlg ;
	SIZE 40,10 PIXEL
	@ 152, 050 CHECKBOX oImpressao VAR lImpressao PROMPT STR0035 ;
	OF oDlg ;
	SIZE 40,10 PIXEL
	
	DEFINE SBUTTON FROM 152,240 TYPE 1 ACTION (nOpca := 1,oDlg:End()) ENABLE ONSTOP STR0012 OF oDlg
	DEFINE SBUTTON FROM 152,280 TYPE 2 ACTION (nOpca := 0,oDlg:End()) ENABLE OF oDlg
	
	ACTIVATE MSDIALOG oDlg
	
Else
	nOpca := 1
EndIf

If nOpca == 1
	
	If lAuto
		FS_GRAVARET()
	Else
		Processa({|| FS_GRAVARET()})
		
		If !Empty(cMsgLog)
			
			DEFINE MSDIALOG oDlgLog TITLE OemtoAnsi(STR0096) FROM  08.1,10.6 TO 30.4,80.3 OF oMainWnd
			
			@ 001,001 GET oMsgLog VAR cMsgLog OF oDlgLog MEMO SIZE 273,140 PIXEL READONLY MEMO
			
			DEFINE SBUTTON FROM 152,200 TYPE 6 ACTION FS_IMPLOG()   ENABLE OF oDlgLog
			DEFINE SBUTTON FROM 152,240 TYPE 1 ACTION oDlgLog:End() ENABLE OF oDlgLog
			
			ACTIVATE MSDIALOG oDlgLog CENTER
			
		EndIf
	EndIf
	
Else
	aArqImp := {}
EndIf

dbSelectArea("VIM")
Set Filter to
RetIndex()
DbsetOrder(1)
#IFNDEF TOP
	If File(cIndexVIM+OrdBagExt())
		fErase(cIndexVIM+OrdBagExt())
	EndIf
#EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FS_MUDAFLG³ Autor ³  Renata               ³ Data ³ 27/03/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Interpretacao arquvivos textos (tranmsissao/recepcao)      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Integracao                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FS_MUDAFLAG(nLin,lFlag,cNomeArq,cVetor,cNomeAnt,lChkVazio)

Local nPosSeg := 0 , nCount:=0 , aArea := {}, lSomaUm := .t., lMarcaArq := .t.
Private aConteudo := {}

Default cNomeAnt := cNomeArq
Default lChkVazio:= .f.

If ( lChkVazio .And. Empty(aArqImp[nLin,3]) )
	MsgStop(STR0097+aArqImp[nLin,2]+STR0098,STR0044)
	aArqImp[nLin,1] := .f.
	Return
EndIf

//If Len(aSegImp) == 0 .Or. ( nPosSeg := Ascan(aSegImp , {|x| x[1] == nLin .And. x[3] == cVetor } ) ) == 0
If Len(aSegImp) == 0 .Or. ( nPosSeg := Ascan(aSegImp , {|x| x[1] == nLin } ) ) == 0
	
	If lFlag
		
		&& Levanta segmentos do arquivo
		If lAuto
			FS_LEVSEG(cNomeArq,cNomeAnt)
		Else
			Processa({|| FS_LEVSEG(cNomeArq,cNomeAnt)})
		EndIf
		
		For nCount:=1 to Len(aConteudo)
			
			Aadd( aSegImp , { nLin , aConteudo[nCount,1] , "1" , If(nCount==1,cNomeArq,Space(10)) , aConteudo[nCount,2], aConteudo[nCount,3], aConteudo[nCount,4], aConteudo[nCount,5], aConteudo[nCount,6], aConteudo[nCount,7], aConteudo[nCount,8], aConteudo[nCount,9] } )
			
		Next
		
		lSomaUm := .f.
		
	EndIf
	
EndIf

aArea := sGetArea(aArea , "VIM")

For nCount:=1 to Len(aSegImp)
	
	If aSegImp[nCount,1] == nLin
		
		DbSelectArea("VIM")
		DbSetOrder(3)
		If DbSeek( xFilial("VIM") + MV_PAR02 + cNomeAnt +Space(Len(VIM->VIM_ARQANT)-Len(cNomeAnt)) + aSegImp[nCount,7] )
			
			If aArqImp[nLin,1] .And. !lAuto .And. !MsgYesNo(STR0097+cNomeAnt+STR0099,STR0044)
				aArqImp[nLin,1] := .f.
				Return
			EndIf
			
			aSegImp[nCount,3]	:= "1"
			//			aSegImp[nCount,3]	:= VIM->VIM_STATUS
			aSegImp[nCount,2]	:= VIM->VIM_STATUS
			lSomaUm := .t.
			
		EndIf
		
		&& Marca flag
		If lSomaUm
			FS_FLAGSEG(nCount,lFlag,aSegImp[nCount,11],aSegImp[nCount,12])
		EndIf
		
	EndIf
	
	If aSegImp[nCount,2] $ "2/3"
		lMarcaArq := .f.
	EndIf
	
Next

If lMarcaArq
	aArqImp[nLin,1] := .f.
EndIf

sRestArea(aArea)

If !lAuto .and. Type("oBoxSegmento") # "U"
	
	oBoxSegmento:SetArray(aSegImp)
	oBoxSegmento:bLine := { || { if(aSegImp[oBoxSegmento:nAt,02] == "3",oVerde,if(aSegImp[oBoxSegmento:nAt,02] == "2",oAmarelo,oNo)) ,;
	iif(aSegImp[oBoxSegmento:nAt,03] == "3",oVerde,if(aSegImp[oBoxSegmento:nAt,03] == "2",oAmarelo,oVermelho)) ,;
	aSegImp[oBoxSegmento:nAt,04] ,;
	aSegImp[oBoxSegmento:nAt,06] ,;
	aSegImp[oBoxSegmento:nAt,07] ,;
	aSegImp[oBoxSegmento:nAt,08] }}
	
	oBoxSegmento:Refresh()
	
EndIf

If !lAuto .and. Type("oBoxNSegmento") # "U"
	
	oBoxNSegmento:SetArray(aLinhaNIdent)
	oBoxNSegmento:bLine := { || { StrZero( aLinhaNIdent[oBoxNSegmento:nAt,01] , 7 ) ,;
	aLinhaNIdent[oBoxNSegmento:nAt,02]	}}
	
	oBoxNSegmento:Refresh()
	
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_FLAGSEGºAutor  ³Fabio               º Data ³  10/27/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Muda o flag do segmento                                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_FLAGSEG(nLinVet,lFlag,lMsg,cMsg)

Default cMsg := STR0100

If ValType(lMsg) # "U"
	If !lMsg
		MsgStop(cMsg,STR0044)
		Return
	EndIf
EndIf

If lFlag # NIL .And. !lFlag
	
	aSegImp[nLinVet,02] := "1"
	
Else
	
	If   aSegImp[nLinVet,02] $ "1" .And. aSegImp[nLinVet,03] <= "2"
		aSegImp[nLinVet,02] := "2"
	ElseIf aSegImp[nLinVet,02] $ "1/2" .And. !Empty(aSegImp[nLinVet,10])
		aSegImp[nLinVet,02] := "3"
	ElseIf lFlag == NIL
		aSegImp[nLinVet,02] := "1"
	EndIf
	
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_FLAGGETºAutor  ³Fabio               º Data ³  12/16/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Flag do getdb                                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_FLAGGETDB()

Local cPatch , cArquivo , nPosReg := 0

Private cNome := VIM->VIM_ARQANT

cArquivo := VIM->VIM_ARQNOV

cPatch   := Substr(cArquivo,1,Rat("\",cArquivo))
cArquivo := Alltrim(Substr(cArquivo,Rat("\",cArquivo)+1))

If !File(cPatch+cArquivo)
	
	MSGSTOP(STR0036 + cPatch + cArquivo )
	Return
	
EndIf

FS_ADDARQ( cPatch , cArquivo ,.T.,.T.,.T.)

If ( Len(aArqImp) # 0 .And. (nPosReg := Ascan(aArqImp, {|x| x[2] == cPatch+cArquivo } )) # 0 )
	
	DbSelectArea("VIM")
	RecLock("VIM",.F.)
	VIM->VIM_OK := If(VIM->VIM_OK # cMarcaBrow,cMarcaBrow,Space(Len(VIM->VIM_OK)))
	MsUnLock()
	
	aArqImp[nPosReg,1] := (VIM->VIM_OK == cMarcaBrow)
	
	FS_MUDAFLAG(nPosReg,aArqImp[nPosReg,1],aArqImp[nPosReg,2],"1",VIM->VIM_ARQANT)
	
EndIf

oGetArqImp:oBrowse:Refresh()
oBoxArquivos:Refresh()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_FILARQIºAutor  ³Fabio               º Data ³  12/12/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Filtra arquivo importado                                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_FILARQIMP(lTela,nRadio,cTipOpe)

Local cRet := "" , cChaveVIM := "" , cCondVIM := "" , nIndVIM := 0, nRecnoVIM := 0

Default lTela   := .t.
Default nRadio  := 0
Default cTipOpe := "1"

DbSelectArea("VIM")
nRecnoVIM := Recno()

If lTela
	
	// Constroi a Expressao para o Filtro.
	cRet := BuildExpr()
	
EndIf

DbSelectArea("VIM")
RetIndex()
DbSetOrder(3)
cChaveVIM  := IndexKey()
cCondVIM   := "VIM_TIPPRO == '"+cTipOpe+"'"

If nRadio == 2
	cCondVIM += " .And. Empty(VIM_SEGMEN)"
EndIf

If !Empty(cRet)
	cCondVIM += " .And. " + cRet
EndIf

IndRegua("VIM",cIndexVIM,cChaveVIM,,cCondVIM,STR0008) //"Aguarde, filtrando registros..."

DbSelectArea("VIM")
nIndVIM := RetIndex("VIM")
#IFNDEF TOP
	dbSetIndex(cIndexVIM+ordBagExt())
#ENDIF
dbSetOrder(nIndVIM+1)

If ( lTela	.Or. !Empty(nRadio) )
	VIM->(DbGoTo(nRecnoVIM))
	oGetArqImp:oBrowse:Refresh()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ IA200    ³ Autor ³ Renata                ³ Data ³ 10/03/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao que interpreta atraves dos arquivos VH0/VH1/VH2/VH3 ³±±
±±³          ³ os layout's de transmissao e recepcao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ INTEGRACAO                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function IA200()

Local lRet := .t. , cChKeyP := "" , cChKeyF := "" , lChkMarca:=.t. , cChave:=""
Local	nStrIni := 0 , nStrFin := 0 , aColunas := {} , lMarcar := .f.
Local lFimHeader   := .f. , lFimTrailler := .t. , nItens1:=0 , nItens2:=0
Local nOcorrencia:=0 , nQtdLinOcor:=0 , 	nQtdRegProc:=0, xContMacro
Local nCol := 0, nPosChv := 0, lArrayVazio := .f.

Private aItem := {} , cArqPai := "" , cArqFil := "" , nTotReg := 1 , cNomArq := "", cNomNew := "" , cDirect := "" , nNroPer := 1
Private oOk := LoadBitmap( GetResources(), "LBTIK" )
Private oNo := LoadBitmap( GetResources(), "LBNO" )
Private oLbItem, aNovoItem := {}

lMostraFiltro := .t.
aImprime      := {}

If !lAuto
	lImpressao:=.f.
EndIf

If MV_PAR01 == 2  //Exportacao
	
	FG_SEEK("VH2","VH6->VH6_CODMAR+VH6->VH6_CODOPE",1,.F.)  //cab do agrupamento
	
	cArqPai := VH2->VH2_ARQPAI
	cArqFil := VH2->VH2_ARQFIL
	nTotReg := 1
	cNomArq := ""
	cDirect := ""
	nNroPer := 1
	
	FG_SEEK("VH3","VH6->VH6_CODMAR+VH6->VH6_CODOPE",1,.F.)  //agrupamento
	
	If !lAuto
		ProcRegua( &(cArqPai)->(RecCount()) )
	EndIf
	
	&& macro padrao
	Eval( &( "{||" + VH2->VH2_CAMMAC + "}" ) )
	
	&& Monta chave de ligacao com o arquivo Filho
	If !Empty(cArqFil)
		
		DbSelectArea(cArqFil)
		cChave  := alltrim(IndexKey())
		
		&& Monta chave de ligacao com o arquivo Filho
		DbSelectArea(cArqPai)
		cChKeyP := ""
		cChKeyF := ""
		For nStrIni := 1 To Len(cChave)
			For nStrFin := nStrIni To Len(cChave)+1
				
				If FieldPos(PrefixoCpo(cArqPai)+Substr(cChave,nStrIni,nStrFin-nStrIni)) # 0
					
					If Rat("+",Substr(cChave,1,nStrIni)) # 0
						cChKeyP += Substr(cChave, Rat("+",Substr(cChave,1,nStrIni)) , (nStrIni-Len(PrefixoCpo(cArqPai)))-Rat("+",Substr(cChave,1,nStrIni)) )
						cChKeyF += Substr(cChave, Rat("+",Substr(cChave,1,nStrIni)) , (nStrIni-Len(PrefixoCpo(cArqPai)))-Rat("+",Substr(cChave,1,nStrIni)) )
					EndIf
					
					cChKeyP += cArqPai+"->"+PrefixoCpo(cArqPai)+Substr(cChave,nStrIni,nStrFin-nStrIni)
					cChKeyF += cArqFil+"->"+PrefixoCpo(cArqFil)+Substr(cChave,nStrIni,nStrFin-nStrIni)
					
					cChKeyP += Substr(cChave+"+", nStrFin , At("+",Substr(cChave+"+",nStrFin))-1 )
					cChKeyF += Substr(cChave+"+", nStrFin , At("+",Substr(cChave+"+",nStrFin))-1 )
					
					nStrIni := nStrFin
					Exit
					
				EndIf
			Next
		Next
		
	EndIf
	
	dbSelectArea("SX3")
	dbSetOrder(1)
	dbSeek(cArqPai)
	aColunas:={}
	Aadd(aColunas,{{".f.",""}})
	Aadd(aColunas,{""})
	Aadd(aColunas,"{ || { If(aItem[oLbItem:nAt,1],oOk,oNo) ,")
	While !Eof().And.(x3_arquivo==cArqPai)
		If X3USO(x3_usado).And.cNivel>=x3_nivel .And. SX3->X3_CONTEXT # "V"
			Aadd(aColunas[1], { x3_campo , x3_picture } )
			Aadd(aColunas[2], TRIM(X3Titulo()) )
			aColunas[3] += "Transform(aItem[oLbItem:nAt,"+StrZero(Len(aColunas[1]),3)+"],'"+Alltrim(x3_picture)+"'),"
		EndIf
		dbSkip()
	End
	aColunas[3] := Substr(aColunas[3],1,Len(aColunas[3])-1)+" }}"   && Tira a Ultima Virgula
	
	aItem := {}
	lChkMarca := ( &(cArqPai+"->(FieldPos('"+PrefixoCpo(cArqPai)+"_CODMAR'))") # 0 )
	DbSelectArea(cArqPai)
	DbSeek( xFilial(cArqPai) + If( lChkMarca , VH6->VH6_CODMAR , "" ) )
	Do While !Eof() .And. xFilial() + If( lChkMarca , VH6->VH6_CODMAR , "" ) == &( cArqPai + "->" + PrefixoCpo(cArqPai) + "_FILIAL"+ If( lChkMarca , "+" + cArqPai + "->" + PrefixoCpo(cArqPai) + "_CODMAR" , "") )
		
		If !lAuto
			IncProc(OemtoAnsi(STR0037))
		EndIf
		
		If Empty(VH6->VH6_FILTRO) .Or. &(VH6->VH6_FILTRO)  && Filtro do parametro
			
			Aadd( aItem	, Array(Len(aColunas[1])+2) )
			For nCol := 1 To Len(aColunas[1])
				
				DbSelectArea(cArqPai)
				
				aItem[Len(aItem),nCol]	:= &(aColunas[1,nCol,1])
				
			Next
			
			If lAuto .And. &(cCondMarc)
				aItem[Len(aItem),1]	:= .t.
			EndIf
			
			aItem[Len(aItem),Len(aColunas[1])+1] := {}
			aItem[Len(aItem),Len(aColunas[1])+2] := {}
			
			If !Empty(cArqFil)
				
				DbSelectArea(cArqFil)
				DbSeek( &( cChKeyP ) )
				Do While !Eof() .And. &( cChKeyF ) == &( cChKeyP )
					
					Aadd( aItem[Len(aItem),Len(aColunas[1])+2] , { &(cArqPai)->(RecNo()) , &(cArqFil)->(RecNo()) , .t. } )
					
					DbSelectArea(cArqFil)
					DbSkip()
					
				EndDo
				
			EndIf
			
			If Len(aItem[Len(aItem),Len(aColunas[1])+2]) == 0
				Aadd( aItem[Len(aItem),Len(aColunas[1])+2] , { &(cArqPai)->(RecNo()) , 0 , .t. } )
			EndIf
			
		EndIf
		
		DbSelectArea(cArqPai)
		DbSkip()
		
	EndDo
	
	&& Monta registro em branco para o inclui
	If !Empty(cArqPai)
		
		aNovoItem := {}
		Aadd( aNovoItem	, Array(Len(aColunas[1])+2) )
		For nCol := 1 To Len(aColunas[1])
			
			DbSelectArea(cArqPai)
			If ValType(&(aColunas[1,nCol,1])) == "L"
				aNovoItem[Len(aNovoItem),nCol]	:= .f.
			ElseIf ValType(&(aColunas[1,nCol,1])) == "D"
				aNovoItem[Len(aNovoItem),nCol]	:= Ctod("  /  /  ")
			ElseIf ValType(&(aColunas[1,nCol,1])) == "N"
				aNovoItem[Len(aNovoItem),nCol]	:= 0
			Else
				aNovoItem[Len(aNovoItem),nCol]	:= Space(Len(&(aColunas[1,nCol,1])))
			EndIf
			
		Next
		
		aNovoItem[Len(aNovoItem),Len(aColunas[1])+1] := {}
		aNovoItem[Len(aNovoItem),Len(aColunas[1])+2] := {}
		
		If !Empty(cArqFil)
			
			Aadd( aNovoItem[Len(aNovoItem),Len(aColunas[1])+2] , { 0 , 0 , .t. } )
			
		EndIf
		
		If Len(aNovoItem[Len(aNovoItem),Len(aColunas[1])+2]) == 0
			Aadd( aNovoItem[Len(aNovoItem),Len(aColunas[1])+2] , { 0 , 0 , .t. } )
		EndIf
		
	EndIf
	
	If Len(aItem) == 0 .And. !lAuto
		Aadd( aItem, aClone(aNovoItem[1]) )
		//lArrayVazio := .t.
	EndIf
	
	lMarcar := .F.
	nOpca   := 0
	If Len(aItem) # 0
		
		If ( Empty(VH6->VH6_PERGUN) .Or. Alltrim(VH6->VH6_PERGUN) == "0" )
			FS_TIK(.T.)
		EndIf
		
		If !lAuto .And. ( !Empty(VH6->VH6_PERGUN) .And. Alltrim(VH6->VH6_PERGUN) # "0" )
			
			DEFINE MSDIALOG oDlg TITLE STR0038 From 7,08 to 24,88      of oMainWnd
			
			@ 001, 006 CHECKBOX oRItems VAR lMarcar PROMPT STR0039 ;
			OF oDlg ;
			ON CLICK If( lArrayVazio, .f. , ( FS_TIK(lMarcar) , oLbItem:SetFocus() , oLbItem:Refresh() ) ) ;
			SIZE 40,10 PIXEL
			
			@ 001, 056 CHECKBOX oImpressao VAR lImpressao PROMPT STR0040 ;
			OF oDlg ;
			SIZE 40,10 PIXEL
			
			@ 12,001 LISTBOX oLbItem FIELDS HEADER  OemToAnsi("") ;
			SIZE 316,093 OF oDlg ON DBLCLICK If( lArrayVazio, .f. , ( aItem[oLbItem:nAt,1] := !aItem[oLbItem:nAt,1] ) ) PIXEL
			
			oLbItem:aHeaders := aColunas[2]
			
			oLbItem:SetArray(aItem)
			oLbItem:bLine := &(aColunas[3])
			
			DEFINE SBUTTON FROM 112,160 TYPE 4  ACTION FS_ALTVET(3,oLbItem:nAt) ENABLE OF oDlg
			DEFINE SBUTTON FROM 112,200 TYPE 11 ACTION FS_ALTVET(4,oLbItem:nAt) ENABLE OF oDlg
			DEFINE SBUTTON FROM 112,240 TYPE 1  ACTION (nOpca := 1,oDlg:End()) ENABLE ONSTOP STR0041 OF oDlg
			DEFINE SBUTTON FROM 112,280 TYPE 2  ACTION (nOpca := 0,oDlg:End()) ENABLE OF oDlg
			
			ACTIVATE MSDIALOG oDlg CENTER
			
		Else
			nOpca := 1
		EndIf
		
	EndIf
	
	If nOpca # 1
		
		Return
		
	EndIf
	
	lRet := FS_GERATXT()
	
	//   Help("  ",1,"ARQGERADO")//arquivo gerado
	//	If !lAuto
	//	   MSGSTOP("arquivo gerado")
	//	EndIf
	
	If !lImpressao
		MSGSTOP(STR0042)
	Else
		If MsgYesno(STR0043,STR0044)
			FS_EDISETPRT()
		EndIf
	EndIf
	
EndIf

If !lRet
	
	MostraErro()
	
EndIf

return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FS_GERATXT³ Autor ³  Renata               ³ Data ³ 27/03/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Interpretacao arquvivos textos (tranmsissao/recepcao)      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Integracao                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FS_GERATXT(lGeraTxt,nLinVet)

Local lRet := .t., aTotRegistros := {}, aChvPesq := {} , aChvRPesq := {}
Local aVetNome:={},aVetTam:={},aVetData:={},aVetHora:={}
Local nItens1:=0,nItens2:=0,nPosChv:=0,nPosAlt:=0,cBarra := "\"

Default lGeraTxt := .t.
Default nLinVet  := 0

If !lAuto
	ProcRegua( Len(aItem) )
EndIf

If lGeraTxt
	
	cDirect := &(alltrim(VH2->VH2_DIRECT))
	cNomArq := cDirect + &(alltrim(VH2->VH2_NOMARQ))
	
	if File(cNomArq)
		if Aviso(STR0044,STR0101,{STR0102,STR0103}) == 2
			lRet := .f.
			Return .f.
		Endif
	Endif
	
	Outputfile := FCREATE(cNomArq,0)
	If FERROR() != 0 .And. OutputFile < 0
		cMsg := OemToAnsi(STR0009) + STR(fError(),2) //"Erro na abertura do arquivo de exportacao: "
		MSGSTOP(cMsg)
		lRet := .f.
		Return .f.
	EndIf
	
	&& Monta caminho caso esteja usando o sistema operacional linux
	If At("/",VH2->VH2_DIRECT) # 0
		cBarra := "/"
	EndIf
	
	&& monta nome novo para o arquivo txt
	cNomNew := cDirect + "SALVA" + cBarra
	
	If ( GetNewPar("MV_IA200MN","S")	== "N" )  // Muda o nome do arquivo apos move-lo. N-Nao S-Sim
		
		cNomNew += Substr(cNomArq, ( Rat( cBarra ,cNomArq) + 1 ) )
		
	Else
		
		aDir( cNomNew+"*.*" ,aVetNome,aVetTam,aVetData,aVetHora)
		
		If Len(aVetNome) # 0
			Asort(aVetNome)
			cNomNew += Soma1( Right(aVetNome[Len(aVetNome)],8) ,8 )
		Else
			cNomNew += "00000001"
		EndIf
		
	EndIf
	
EndIf

&& Interpreta assunto
lFimHeader   := .f.
lFimTrailler := .t.

For nItens1:=1 to Len(aItem)
	
	If !lAuto
		IncProc(OemtoAnsi(STR0037))
	EndIf
	
	If ( ( Empty(nLinVet) .And. aItem[nItens1,1] ) .Or. ( !Empty(nLinVet) .And. nLinVet == nItens1 ) )
		
		aItem[nItens1,1] := .f.
		
		If Ascan(aItem,{|x| x[1] == .t. }) == 0
			lFimTrailler := .f.
		EndIf
		
		DbSelectArea("VH3")
		DbSetOrder(1)
		DbSeek( xFilial("VH3")+VH6->VH6_CODMAR+VH6->VH6_CODOPE)
		Do While !Eof() .and. VH3->VH3_CODPAR == VH6->VH6_CODOPE .And. VH3->VH3_FILIAL == xFilial("VH3")
			
			nOcorrencia:=0
			nQtdLinOcor:=1
			nQtdRegProc:=0
			
			&& Salva registro do assunto para reposicionamento
			DbSelectArea("VH3")
			If VH3->VH3_QTDEXE=="1"
				If VH3->VH3_TIPREG=="1"
					If lFimHeader
						DbSkip()
						Loop
					EndIf
				ElseIf VH3->VH3_TIPREG=="4"
					If lFimTrailler
						DbSkip()
						Loop
					EndIf
				EndIf
			EndIf
			
			&& Levanta a Quantidade de registro validos que serao processados
			For nItens2:=1 to If(VH3->VH3_QTDEXE=="1" , 1 , Len(aItem[nItens1,Len(aItem[nItens1])]) )
				
				If !Empty(cArqPai)
					&(cArqPai)->(DbGoTo( aItem[nItens1,Len(aItem[nItens1]),nItens2,1] ))
				EndIf
				
				If !Empty(cArqFil)
					&(cArqFil)->(DbGoTo( aItem[nItens1,Len(aItem[nItens1]),nItens2,2] ))
				EndIf
				
				DbSelectArea("VH0")
				DbSetOrder(1)
				DbSeek( xFilial("VH0")+VH3->VH3_CODMAR+VH3->VH3_CODGRU)
				
				If ( Empty(VH0->VH0_REGRA1) .Or. !Eval( &( "{||" + VH0->VH0_REGRA1 + "}") ) )
					nQtdRegProc += 1
				EndIf
				
			Next
			
			&& Inicializa o processo que geracao da linha no arquivo texto
			For nItens2:=1 to If(VH3->VH3_QTDEXE=="1" , 1 , Len(aItem[nItens1,Len(aItem[nItens1])]) )
				
				If aItem[nItens1,Len(aItem[nItens1]),nItens2,3] && Se nao foi excluido faz o processamento
					
					If !Empty(cArqPai)
						&(cArqPai)->(DbGoTo( aItem[nItens1,Len(aItem[nItens1]),nItens2,1] ))
					EndIf
					
					If !Empty(cArqFil)
						&(cArqFil)->(DbGoTo( aItem[nItens1,Len(aItem[nItens1]),nItens2,2] ))
					EndIf
					
					cLinha    := ""
					
					DbSelectArea("VH0")
					DbSetOrder(1)
					DbSeek( xFilial("VH0")+VH3->VH3_CODMAR+VH3->VH3_CODGRU)
					
					Eval( &( "{||" + VH0->VH0_REGRA2 + "}" ) )
					
					DbSelectArea("VH1")
					DbSetOrder(1)
					DbSeek( xFilial("VH1")+VH3->VH3_CODMAR+VH3->VH3_CODGRU)
					
					If ( Empty(VH0->VH0_REGRA1) .Or. !Eval( &( "{||" + VH0->VH0_REGRA1 + "}") ) )
						
						If ( !Empty(VH0->VH0_PFINAL) .And. ( Len(aTotRegistros) == 0 .Or. Ascan(aTotRegistros,{|x| x[1] == VH0->VH0_PFINAL }) == 0 ) )
							Aadd(aTotRegistros,{ VH0->VH0_PFINAL, "", 0 })
						EndIf
						
						nOcorrencia++
						
						aChvPesq := {}
						
						If nOcorrencia == 1
							aChvRPesq := {}
						EndIf
						
						&& Interpreta layout cadastrado
						nPreBlc   :=0
						cLenStrRep:=""
						DbSelectArea("VH1")
						Do While !Eof() .and. VH1->VH1_CODGRU == VH3->VH3_CODGRU .And. VH1->VH1_FILIAL == xFilial("VH1")
							
							If (( Empty(VH0->VH0_BLCLIN) .Or. nPreBlc++ >= VH0->VH0_PREBLC ) ;
								.And. ( Empty(VH0->VH0_BLCLIN) .Or. nPreBlc <= VH0->VH0_PREBLC+VH0->VH0_ITEBLC )) ;
								.Or. ( nOcorrencia == 1 .And. ( nPreBlc <= VH0->VH0_PREBLC+VH0->VH0_ITEBLC ) ) ;
								.Or. ( (nOcorrencia >= VH0->VH0_BLCLIN .Or. (((nQtdLinOcor-1)*VH0->VH0_BLCLIN)+nOcorrencia)>=nQtdRegProc ) .And. (nPreBlc > VH0->VH0_PREBLC+VH0->VH0_ITEBLC) )
								
								nStrLinha := Len(cLinha)
								&& complementa com espaco em branco quando tem repeticao
								If cLenStrRep#"" .And. !Empty(VH0->VH0_BLCLIN) .And. nOcorrencia < VH0->VH0_BLCLIN ;
									.And. nPreBlc > VH0->VH0_PREBLC+VH0->VH0_ITEBLC .And. nItens2 >= nQtdRegProc
									
									cLinha += Replicate( cLenStrRep , (VH0->VH0_BLCLIN-nOcorrencia) )
									cLenStrRep:=""
									
								EndIf
								
								&& adiciona conteudo para gravacao da linha
								If Len( aItem[nItens1,Len(aItem[nItens1])-1] ) # 0 ;
									.And. ( ( nPosAlt    := Ascan( aItem[nItens1,Len(aItem[nItens1])-1] , {|x| x[1] == VH0->(Recno()) .And. x[2] == VH1->(Recno()) .And. x[3] == nItens1 .And. x[4] == nItens2 } ) ) # 0 )
									
									xContMacro := aItem[nItens1,Len(aItem[nItens1])-1,nPosAlt,13]
									
								Else
									
									xContMacro := Eval( &( "{||" + VH1->VH1_FUNEXP + "}" ) )
									If !lGeraTxt
										Aadd( aItem[nItens1,Len(aItem[nItens1])-1] , { VH0->(Recno()), VH1->(Recno()), nItens1, nItens2, VH0->VH0_SEGMEN, VH0->VH0_NOMGRU, VH0->VH0_TIPTEL, VH1->VH1_DESCAM, VH1->VH1_TIPREG, VH1->VH1_TAMCAM, VH1->VH1_PICCAM, VH1->VH1_ALTCPO, xContMacro , nOcorrencia } )
									EndIf
									
								EndIf
								
								cLinha := cLinha + xContMacro
								
								&& Imprime
								If lGeraTxt
									FS_EDIVETIMP( VH0->VH0_SEGMEN , VH0->VH0_NOMGRU , StrZero(nItens1,15)+StrZero(nItens2,15) , , , VH1->VH1_DESCAM , xContMacro , VH1->VH1_TAMCAM , VH1->VH1_IMPCPO )
								EndIf
								
								&& Monta vetor para identificar a chave para pesquisa
								If !Empty( VH1->VH1_CPOCHV )
									
									If nOcorrencia == 1 .And. nPreBlc <= VH0->VH0_PREBLC
										Aadd( aChvRPesq , { VH1->VH1_CPOCHV , xContMacro , VH1->VH1_DESCAM } )
									Else
										Aadd( aChvPesq , { VH1->VH1_CPOCHV , xContMacro , VH1->VH1_DESCAM } )
									EndIf
									
								EndIf
								
								If lMsErroAuto
									Exit
								EndIf
								
								&& Levanta o tamanho da linha de repeticao para complementa espacos restante na linha
								If !Empty(VH0->VH0_BLCLIN) .And. ( nPreBlc > VH0->VH0_PREBLC .And. nPreBlc <= VH0->VH0_PREBLC+VH0->VH0_ITEBLC)
									If VH1->VH1_TIPREG == "1"
										cLenStrRep += Space( Len(cLinha)-nStrLinha )
									Else
										cLenStrRep += StrZero( 0 , Len(cLinha)-nStrLinha )
									EndIf
								EndIf
								
							EndIf
							
							If lMsErroAuto .Or. ( !Empty(VH0->VH0_TAMLIN) .And. Len(cLinha) >= VH0->VH0_TAMLIN )
								cLinha := Substr(cLinha,1,VH0->VH0_TAMLIN)+Chr(10)+Substr(cLinha,VH0->VH0_TAMLIN+1)
								Exit
							EndIf
							
							DbSelectArea("VH1")
							DbSkip()
							
						EndDo
						
						&& Grava linha no arquivo texto
						If !Empty(clinha)
							
							If lGeraTxt
								
								fwrite(outputfile,clinha)
								
								&& Grava VIM
								For nPosChv := 1 To  Len(aChvRPesq)
									Aadd( aChvPesq, aChvRPesq[nPosChv] )
								Next
								
								FS_GRVVIM(aChvPesq,cNomArq,cNomNew, VH0->VH0_SEGMEN ,"3","2",.t.,.t.,.t.)
								
							EndIf
							cLinha    := ""
							
							If nOcorrencia >= VH0->VH0_BLCLIN
								nOcorrencia:=0
								nQtdLinOcor++
							EndIf
							
						EndIf
						
					EndIf
					
					&& Apaga registro
					If lGeraTxt
						If VH6->VH6_ZERARQ = "1"
							
							If !Empty(cArqPai) .And. !Empty(aItem[nItens1,Len(aItem[nItens1]),nItens2,1])
								If RecLock(cArqPai,.F.,.T.)
									dbdelete()
									MsUnlock()
									WriteSx2(cArqPai)
								EndIf
							EndIf
							
							If !Empty(cArqFil) .And. !Empty(aItem[nItens1,Len(aItem[nItens1]),nItens2,2])
								If RecLock(cArqFil,.F.,.T.)
									dbdelete()
									MsUnlock()
									WriteSx2(cArqFil)
								EndIf
							EndIf
							
						EndIf
					EndIf
					
					If lMsErroAuto
						Exit
					EndIf
					
				EndIf
				
			Next
			
			If lMsErroAuto
				Exit
			EndIf
			
			DbSelectArea("VH3")
			DbSkip()
			
		EndDo
		
		lFimHeader   := .T.
		
	EndIf
	
	If lMsErroAuto
		Exit
	EndIf
	
Next

If lGeraTxt
	
	fclose(Outputfile)
	
	If !lMsErroAuto
		
		Copy File &cNomArq to (cNomNew)
		
		&& Monta vetor para importacao automatica
		If Len(aTotRegistros) # 0
			
			For nPosAlt := 1 to Len(aTotRegistros)
				
				&( aTotRegistros[nPosAlt,1] )
				
			Next
			
		EndIf
		
	EndIf
	
EndIf

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FS_GRAVARET| Autor ³  Renata              ³ Data ³ 27/03/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Funcao que interpreta os arquivos textos de retorno e grava |±±
±±³          ³nos respectivos arquivos de integracao                      |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FS_GRAVARET()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Integracao                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_GRAVARET()

Local nRegGrava := 0 , lGrvNRep := .t. , aChvPesq := {}
Local aVetRep := {} , aVetNRep:={} , aContrInc := {}
Local nTransaction:=0 , nRegTrans:=1
Local cChvVH0:="" , lMacroInic := .f. , cArqNew := "" , cArqOld := ""
Local aVetNome:={},aVetTam:={},aVetData:={},aVetHora:={},aTotRegistros := {}
Local z:=0, nReg:=0,nReg1:=0, cBarra := "\"
Local ofT	:= fT():New()

Private cRecep := "" , lGrvJImp := .t.,lGrvJOfic :=.t., cStatusSeg := "1", aRegistros := {}, cFuncFim := ""
Private cNome := ""

If !lAuto
	ProcRegua(len(aArqImp))
EndIf

lMsErroAuto := .f.

For z := 1 to len(aArqImp)
	
	if aArqImp[z,01]
		
		aTotRegistros := {}
		
		cNome   := alltrim(aArqImp[z,02])
		
		&& Monta caminho caso esteja usando o sistema operacional linux
		If At("/",cNome) # 0
			cBarra := "/"
		EndIf
		
		&& Monta nome do arquivo de salva
		cArqOld := cNome
		cArqNew := Substr(cArqOld,1,Rat( cBarra ,cArqOld)) + "SALVA" + cBarra
		
		If ( GetNewPar("MV_IA200MN","S")	== "N" )  // Muda o nome do arquivo apos move-lo. N-Nao S-Sim
			
			cArqNew += Substr(cArqOld, ( Rat( cBarra ,cArqOld) + 1 ) )
			
		Else
			
			aDir( cArqNew+"*.*" ,aVetNome,aVetTam,aVetData,aVetHora)
			
			If Len(aVetNome) # 0
				Asort(aVetNome)
				cArqNew += Soma1( Right(aVetNome[Len(aVetNome)],8) ,8 )
			Else
				cArqNew += "00000001"
			EndIf
			
		EndIf
		
		If aArqImp[z,07]
			
			DbSelectArea("VIM")
			DbSetOrder(4)
			If DbSeek( xFilial("VIM") + MV_PAR02 + cNome )
				cArqOld := Alltrim(VIM->VIM_ARQANT)
				cArqNew := Alltrim(VIM->VIM_ARQNOV)
			EndIf
			
		EndIf
		
		If !file(cNome)
			Help("  ",1,"ARQNAOEXI")  && O arquivo ou o diretorio escolhido nao existe
			Exit
		EndIf
		
		ofT:ft_fuse(cNome)
		
		nTransaction:=0
		nRegTrans   :=1
		ofT:FT_FGotop()
		
		/*      Do While !ft_feof()
		
		&& Posiciona o ultimo registro importado
		If nRegTrans < FG_TRANSACTION("OFIIA200",alltrim(aArqImp[z,02]),0,nRegTrans,ft_feof())
		nRegTrans++
		ft_fskip()
		Loop
		EndIf
		
		nTransaction:=0
		Begin Transaction
		
		While FG_TRANSACTION("OFIIA200",alltrim(aArqImp[z,02]),++nTransaction,++nRegTrans,ft_feof(),"L") .And. !ft_feof()
		*/
		Begin Transaction
		
		Do While !ofT:FT_feof()
			
			++nRegTrans
			
			aVetRep   := {}
			aVetNRep  := {}
			cRecep    := ""
			
			cRecep := ofT:FT_freadln()
			
			lMacroInic := !( cChvVH0 $ cRecep )
			
			cChvVH0 := ""
			If FS_POSVH2(cRecep,z)   && Posiciona e valida o segmento marcado
				cChvVH0 := FS_IDESEG()
			EndIf
			
			If !Empty(cChvVH0)
				
				If lMacroInic
					&& macro padrao
					Eval( &( "{||" + VH2->VH2_CAMMAC + "}" ) )
				EndIf
				
				DbSelectArea("VH0")
				DbSetOrder(2)
				
				If DbSeek( xFilial("VH0") + Left(cChvVH0+Space(10),10) + cCodMar ) .And. ( Empty(VH0->VH0_REGRA1) .Or. !&(VH0->VH0_REGRA1) )
					
					If !empty(VH0->VH0_REGRA2)
						&(VH0->VH0_REGRA2)
					EndIf
					
					DbSelectArea("VH1")
					DbSetOrder(1)
					DbSeek( xFilial("VH1") + VH0->VH0_CODMAR + VH0->VH0_CODGRU )
					
					While !Eof() .And. VH0->VH0_CODMAR+VH0->VH0_CODGRU == VH1->VH1_CODMAR+VH1->VH1_CODGRU .And. VH1->VH1_FILIAL == xFilial("VH1")
						
						//	                  If !Empty(VH1->VH1_CAMPOR)
						
						DbSelectArea("VH7")
						DbSetOrder(1)
						DbSeek(xFilial("VH7")+VH1->VH1_ALIASR)
						
						If !empty(VH1->VH1_ALIASR)
							DbSelectArea(VH1->VH1_ALIASR)
						EndIf
						
						If VH1->VH1_CPOREP == "1"
							
							Aadd(aVetNRep , { VH1->VH1_ALIASR , If( VH7->(Found()).And.!empty(VH1->VH1_ALIASR)	, Val(VH7->VH7_ORDENS) , 0 ) , VH7->VH7_VALDUP ,;
							VH1->VH1_CAMPOR , &(VH1->VH1_FUNIMP) , .t. , VH1->VH1_CPOCHV , VH1->VH1_DESCAM , VH1->VH1_ORDCAM , VH1->VH1_TAMCAM , VH1->VH1_IMPCPO } )
							
						Else
							
							If ( Len(aVetRep)==0 .Or. ( !Empty(VH1->VH1_ALIASR) .And. !Empty(VH1->VH1_CAMPOR) .And. Ascan(aVetRep[Len(aVetRep)] , { |x| x[1]+x[4] == VH1->VH1_ALIASR+VH1->VH1_CAMPOR })#0 ) )
								Aadd(aVetRep , {} )
							EndIf
							
							Aadd(aVetRep[Len(aVetRep)] , { VH1->VH1_ALIASR , If( VH7->(Found()).And.!empty(VH1->VH1_ALIASR)	, Val(VH7->VH7_ORDENS) , 0 ) , VH7->VH7_VALDUP ,;
							VH1->VH1_CAMPOR , &(VH1->VH1_FUNIMP) , .t. , VH1->VH1_CPOCHV , VH1->VH1_DESCAM , VH1->VH1_ORDCAM , VH1->VH1_TAMCAM , VH1->VH1_IMPCPO })
							
						EndIf
						
						FS_VALCHAV( @aVetNRep , If( Len(aVetRep)#0 , @aVetRep[Len(aVetRep)] , NIL ) )
						
						//	                  EndIf
						
						If lMsErroAuto
							DisarmTransaction()
							Break
						EndIf
						
						DbSelectArea("VH1")
						DbSkip()
						
					Enddo
					
					nReg:=nReg1:=0
					
					For nReg:=1 to If( Len(aVetRep)#0 , Len(aVetRep) , 1 )
						
						aChvPesq := {}
						lGrvNRep := (Len(aVetRep)==0)
						aContrInc := {}
						nReg1     := 0
						FS_VALCHAV( @aVetNRep , If( Len(aVetRep)#0 , @aVetRep[nReg] , NIL ) , .T. )
						//								FS_VALCHAV( @aVetNRep , If( Len(aVetRep)#0 , @aVetRep[nReg] , NIL ) , NIL )
						
						Do While Len(aVetRep)#0 .And. ++nReg1 <= Len(aVetRep[nReg])
							
							If aVetRep[nReg,nReg1,6] .And. !Empty( aVetRep[nReg,nReg1,5] )
								//									If aVetRep[nReg,nReg1,6]
								
								If !Empty( aVetRep[nReg,nReg1,1] )
									
									DbSelectArea(aVetRep[nReg,nReg1,1])
									
								EndIf
								
								If Len(aContrInc) == 0 .Or. ( nRegGrava := Ascan(aContrInc,{|x| x[1] == aVetRep[nReg,nReg1,1] } ) ) == 0
									Aadd( aContrInc , { aVetRep[nReg,nReg1,1] , !Found() } )
									nRegGrava := Len(aContrInc)
								EndIf
								
								If !Empty( aVetRep[nReg,nReg1,1] ) .And. !Empty( aVetRep[nReg,nReg1,4] )
									
									lGrvNRep := .t.
									
									If lAtualizar .And. lGrvJImp
										
										RecLock( Alias() , aContrInc[nRegGrava,2] )
										
										&(Alias()+"->"+Alias()+"_"+"FILIAL")  := xFilial(Alias())
										&(Alias()+"->"+aVetRep[nReg,nReg1,4]) := aVetRep[nReg,nReg1,5]
										
										MsUnlock()
										
									EndIf
									
								EndIf
								
								If lAtualizar .And. lGrvJOfic
									If Len(aTotRegistros) == 0 .Or. Ascan(aTotRegistros,{|x| x[1]+x[2]+Str(x[3]) == cFuncFim+Alias()+Str(Recno()) }) == 0
										Aadd(aTotRegistros,{ cFuncFim, Alias(), Recno() })
									EndIf
								EndIf
								
								If !Empty( aVetRep[nReg,nReg1,7] )
									Aadd( aChvPesq , { aVetRep[nReg,nReg1,7] , aVetRep[nReg,nReg1,5] , aVetRep[nReg,nReg1,8] } )
								EndIf
								
								&& Imprime
								FS_EDIVETIMP( VH0->VH0_SEGMEN , VH0->VH0_NOMGRU , StrZero(nRegTrans,15)+StrZero(nReg,3) , aVetRep[nReg,nReg1,4] , aVetRep[nReg,nReg1,9] , aVetRep[nReg,nReg1,8] , aVetRep[nReg,nReg1,5] , aVetRep[nReg,nReg1,10] , aVetRep[nReg,nReg1,11] )
								
								aContrInc[nRegGrava,2] := .f.
								
							EndIf
							
							If lMsErroAuto
								DisarmTransaction()
								Break
							EndIf
							
						EndDo
						
						For nReg1:=1 to Len(aVetNRep)
							
							//										If aVetNRep[nReg1,6] .And. !Empty( aVetNRep[nReg1,5] )
							If aVetNRep[nReg1,6]
								
								If !Empty( aVetNRep[nReg1,1] )
									
									DbSelectArea(aVetNRep[nReg1,1])
									
								EndIf
								
								If Len(aContrInc) == 0 .Or. ( nRegGrava := Ascan(aContrInc,{|x| x[1] == aVetNRep[nReg1,1] } ) ) == 0
									Aadd( aContrInc , { aVetNRep[nReg1,1] , !Found() } )
									nRegGrava := Len(aContrInc)
								EndIf
								
								If lGrvNRep  && Caso nao tenha conteudo no campo de repticao nao grava o resto
									
									If !Empty( aVetNRep[nReg1,1] ) .And. !Empty( aVetNRep[nReg1,4] )
										
										If lAtualizar .And. lGrvJImp
											
											RecLock( Alias() , aContrInc[nRegGrava,2] )
											
											&(Alias()+"->"+Alias()+"_"+"FILIAL")  := xFilial(Alias())
											&(Alias()+"->"+aVetNRep[nReg1,4])     := aVetNRep[nReg1,5]
											
											MsUnlock()
											
										EndIf
										
									EndIf
									
									If lAtualizar .And. lGrvJOfic
										If Len(aTotRegistros) == 0 .Or. Ascan(aTotRegistros,{|x| x[1]+x[2]+Str(x[3]) == cFuncFim+Alias()+Str(Recno()) }) == 0
											Aadd(aTotRegistros,{ cFuncFim, Alias(), Recno() })
										EndIf
									EndIf
									
									If !Empty( aVetNRep[nReg1,7] )
										Aadd( aChvPesq , { aVetNRep[nReg1,7] , aVetNRep[nReg1,5]  , aVetNRep[nReg1,8] } )
									EndIf
									
									&& Imprime
									FS_EDIVETIMP( VH0->VH0_SEGMEN , VH0->VH0_NOMGRU , StrZero(nRegTrans,15)+Space(3) , aVetNRep[nReg1,4] , aVetNRep[nReg1,9] , aVetNRep[nReg1,8] , aVetNRep[nReg1,5] , aVetNRep[nReg1,10] , aVetNRep[nReg1,11] )
									
								EndIf
								
								aContrInc[nRegGrava,2] := .f.
								
							EndIf
							
							If lMsErroAuto
								DisarmTransaction()
								Break
							EndIf
							
						Next
						
						&& Grava VIM
						FS_GRVVIM(aChvPesq,cArqOld,cArqNew,cChvVH0,cStatusSeg,"1",lAtualizar,lGrvJImp,lGrvJOfic)
						
					Next
					
				EndIf
				
			EndIf
			
			ofT:FT_fskip()
			
			If lMsErroAuto
				Exit
			EndIf
			
		Enddo
		
		End Transaction
		
		/*         If lMsErroAuto
		Exit
		EndIf
		
		EndDo
		*/
		ofT:FT_fuse()
		
		If ( !lMsErroAuto .And. !aArqImp[z,07] )
			
			Copy File &cArqOld to (cArqNew)
			dele file(cArqOld)
			
		EndIf
		
		&& Monta vetor para importacao automatica
		If Len(aTotRegistros) # 0
			
			aRegistros := {}
			Asort(aTotRegistros,,,{|x,y| x[1]+x[2]+Str(x[3]) < y[1]+y[2]+Str(y[3]) } )
			For nReg := 1 to Len(aTotRegistros)
				
				Aadd( aRegistros, { aTotRegistros[nReg,2], aTotRegistros[nReg,3] })
				
				If ( nReg == Len(aTotRegistros) .Or. aTotRegistros[nReg,1] # aTotRegistros[nReg+1,1] )
					
					&( aTotRegistros[nReg,1] )
					
					aRegistros := {}
					
				EndIf
				
			Next
			
		EndIf
		
	EndIf
	
	If lMsErroAuto
		Exit
	EndIf
	
	If !lAuto
		IncProc(OemtoAnsi(STR0010))    //"Importando dados!!"
	EndIf
	
next

If !lMsErroAuto .And. !lAuto
	
	//	Help("  ",1,"OFIIA20001")//arquivo importados
	If !lImpressao
		MSGSTOP(STR0045)
	Else
		If MsgYesno(STR0046,STR0044)
			FS_EDISETPRT()
		EndIf
	EndIf
	
EndIf

return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Chekbug  ³ Autor ³  Renata               ³ Data ³ 27/03/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Tratamento para erros de macro                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Integracao                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Chekbug( e , cDadosErro )

Local cDadosOld := ""
Local lRet := .t. , cArquivos := "VH0/VH1/VH2/VH3/VH4/VH5/VH6/VH7"
Local  nArq1:=0 , nArq2:=0
Private nArq2M:=0
Private lMsHelpAuto := .t.

Default cDadosErro := ""

If e:gencode > 0
	
	cDadosOld  := cDadosErro
	cDadosErro := Chr(10) + e:Description
	cDadosErro +=  Chr(10) + Chr(10) + STR0104
	
	If !Empty(cDadosOld)
		cDadosErro += Chr(10) + Chr(10) + cDadosOld
	EndIf
	
	If Type("cRecep") # "U"
		cDadosErro += Chr(10) + Chr(10) + cRecep
	EndIf
	
	For nArq1:=1 to Len(cArquivos) Step 4
		
		DbSelectArea("SX2")
		DbSeek( Substr(cArquivos,nArq1,3) )
		
		cDadosErro += Chr(10) + Chr(10) + SX2->X2_CHAVE + "  " + SX2->X2_NOME + CHR(10) + CHR(10)
		
		DbSelectArea("SX3")
		DbSetOrder(2)
		
		DbSelectArea( Substr(cArquivos,nArq1,3) )
		
		For nArq2:=1 to FCount()
			
			nArq2M := nArq2
			
			SX3->( DbSeek( &( Substr(cArquivos,nArq1,3) + "->( FieldName(nArq2M))"  ) ) )
			
			cDadosErro += X3Titulo() + " : " + FS_TRANSF( FieldGet(nArq2) ) + CHR(10)
			
			DbSelectArea( Substr(cArquivos,nArq1,3) )
			
		Next
		
	Next
	
	HELP(" ",1,"ERR_MSG",,cDadosErro,4,1)
	lRet := .F.
	
	MostraErro()
	
Endif

lMsHelpAuto := .f.

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_POSVH2 ºAutor  ³Fabio               º Data ³  12/11/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Posiciona e valida o segmento marcado                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_POSVH2(cLinha,nPosArq)

Local nPosSeg := 0

lGrvJImp   := .f.
lGrvJOfic  := .f.
cStatusSeg := "1"
cFuncFim   := ""

If ( nPosSeg := Ascan(aSegImp , {|x| x[1] == nPosArq }) ) # 0
	
	For nPosSeg := nPosSeg to Len(aSegImp)
		
		If aSegImp[nPosSeg,1] == nPosArq .And. aSegImp[nPosSeg,2] $ "2/3"
			
			DbSelectArea("VH6")
			DbGoTo(aSegImp[nPosSeg,9])
			
			DbSelectArea("VH2")
			DbSetOrder(1)
			DbSeek(xFilial("VH2")+VH6->VH6_CODMAR+VH6->VH6_CODOPE)
			
			If Alltrim(aSegImp[nPosSeg,7]) == Alltrim(FS_IDESEG())
				
				lGrvJImp   := If( aSegImp[nPosSeg,2] $ "2/3" .And. aSegImp[nPosSeg,3] $ "1" , .t., .f. )
				lGrvJOfic  := If( aSegImp[nPosSeg,2] $ "3" .And. aSegImp[nPosSeg,3] $ "1/2" , .t., .f. )
				
				If lAtualizar .And. ( lGrvJImp .Or. lGrvJOfic )
					cStatusSeg := aSegImp[nPosSeg,2]
				Else
					cStatusSeg := aSegImp[nPosSeg,3]
				EndIf
				
				cFuncFim := aSegImp[nPosSeg,10]
				
				Return( .t. )
				
			EndIf
			
		EndIf
		
	Next
	
EndIf

Return( .f. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_VALCHAVºAutor  ³Microsiga           º Data ³  04/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Valida chave                                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_VALCHAV(aVetNRep,aVetRep,lPosiciona)

Local cAliasVal:="" , nIndice:=0 , cValDup:="" , nAlias:=0 , nVet:=0

Default aVetNRep := {{"",0,"","","",.f.}}
Default aVetRep  := {{"",0,"","","",.f.}}
Default lPosiciona := .f.

For nVet:=1 To 2
	
	For nAlias:=1 To Len( If(nVet==1,aVetNRep,aVetRep) )
		
		If nVet==1
			cAliasVal			  := aVetNRep[nAlias,1]
			nIndice 				  := aVetNRep[nAlias,2]
			cValDup 				  := aVetNRep[nAlias,3]
			aVetNRep[nAlias,6] := .t.
		Else
			cAliasVal 			  := aVetRep[nAlias,1]
			nIndice   			  := aVetRep[nAlias,2]
			cValDup   			  := aVetRep[nAlias,3]
			aVetRep[nAlias,6]  := .t.
		EndIf
		
		If ( !Empty( nIndice ) .Or. lPosiciona ) .And. !Empty(cAliasVal)
			
			DbSelectArea(cAliasVal)
			
			If DbSeek( FS_MONTACHAV( cAliasVal , If( !Empty( nIndice ) ,nIndice , IndexOrd() ) , @aVetNRep , @aVetRep ) )
				
				If cValDup # "0" .And. !Empty( nIndice )
					
					If nVet==1
						aVetNRep[nAlias,6] := .f.
					Else
						aVetRep[nAlias,6]  := .f.
					EndIf
					
				EndIf
				
			EndIf
			
		EndIf
		
	Next
	
Next

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_MONTACHºAutor  ³Fabio               º Data ³  05/06/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Monta chave para validar duplicidade                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Oficina                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_MONTACHAV( cAliasVal , nIndice , aVetNRep , aVetRep )

Local cValChav:="" , cIndexKey:="" , nIni:=0 , nFin:=0 , nCampo:=0

DbSelectArea( cAliasVal )

DbSetOrder( nIndice )
cValChav  := xFilial()
cIndexKey := Alltrim(IndexKey())+"+"

nIni := 1
Do While (nFin := At("+",Substr(cIndexKey,nIni))-1 ) > 0
	
	If Len(aVetNRep) # 0
		nCampo := Ascan( aVetNRep , {|x| Alltrim(x[4]) $ Substr(cIndexKey,nIni,nFin) })
	EndIf
	
	If !Empty(nCampo)
		
		cValChav += FS_TRANSF( aVetNRep[ nCampo , 5 ] )
		
	Else
		
		If Len(aVetRep) # 0
			nCampo := Ascan( aVetRep , {|x| Alltrim(x[4]) $ Substr(cIndexKey,nIni,nFin) })
		EndIf
		
		If !Empty(nCampo)
			cValChav += FS_TRANSF( aVetRep[ nCampo , 5 ] )
		EndIf
		
	EndIf
	
	nCampo:=0
	nIni += nFin + 1
	
EndDo

Return( cValChav )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FS_TRANSF ³ Autor ³  Renata               ³ Data ³ 27/03/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Interpretacao arquvivos textos (tranmsissao/recepcao)      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Integracao                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FS_TRANSF( xConteudo , cTipTrans )

Local cRetorno := ""

Default cTipTrans := "S"

If ValType(xConteudo) == "C"
	cRetorno := xConteudo
ElseIf ValType(xConteudo) == "N"
	cRetorno := Str( xConteudo )
ElseIf ValType(xConteudo) == "D"
	If cTipTrans == "C"
		cRetorno := Dtoc( xConteudo )
	Else
		cRetorno := Dtos( xConteudo )
	EndIf
EndIf

Return( cRetorno )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_TIK    ºAutor  ³Microsiga           º Data ³  04/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_TIK(lMarcar)

Local nLine:=0

For nLine:=1 to Len(aItem)
	aItem[nLine,1] := lMarcar
Next

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CHKTXT    ºAutor  ³Microsiga           º Data ³  02/06/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CHKTXT()

Local cArquivo:="" , aColunas := {} , lAaddVet := .f. , cPathArq:=""
Local Outputfile:="" , cQuebra:="" , lCriaTxt:=.t.
Local nOcorrencia:=0, n:=0

Private aConteudo := {} , aLinhaNIdent := {} , aCfg := {} , aArqImp:={} , oLbox1 , oFolder

If MV_PAR01 == 2
	
	&& Verifica de existe a configuracao
	If File("GARANTIA.TXT")
		
		if (nHandle:= FT_FUse( "GARANTIA.TXT" )) == -1
			Return
		EndIf
		
		FT_FGotop()
		While ! FT_FEof()
			
			cStr := FT_FReadLN()
			
			If "["+VH6->VH6_CODMAR+VH6->VH6_CODOPE $ cStr
				
				lCriaTxt := .f.
				Exit
				
			EndIf
			
			FT_FSkip()
		End
		FT_FUse()
		
	EndIf
	
	&& Cria arquivo txt caso nao exista a configuracao
	If lCriaTxt
		
		Outputfile := FCREATE("GARANTIA.TXT",0)
		
		fwrite( outputfile , "["+VH6->VH6_CODMAR+VH6->VH6_CODOPE+VH6->VH6_DESASS+"]"+Chr(10) )
		
		DbSelectArea("VH3")
		DbSetOrder(1)
		DbSeek( xFilial("VH3")+VH6->VH6_CODMAR+VH6->VH6_CODOPE )
		
		do while !eof() .and. VH3->VH3_CODPAR == VH6->VH6_CODOPE .And. VH3->VH3_FILIAL == xFilial("VH3")
			
			DbSelectArea("VH0")
			DbSetOrder(1)
			DbSeek( xFilial("VH0")+VH3->VH3_CODMAR+VH3->VH3_CODGRU )
			
			DbSelectArea("VH1")
			DbSetOrder(1)
			DbSeek( xFilial("VH1")+VH3->VH3_CODMAR+VH3->VH3_CODGRU )
			
			cQuebra := &(VH1->VH1_FUNEXP)
			nCol    := 1
			
			For nOcorrencia:=1 To VH0->VH0_BLCLIN
				
				nPreBlc := 0
				cStr    := ""
				
				DbSelectArea("VH1")
				DbSetOrder(1)
				DbSeek( xFilial("VH1")+VH3->VH3_CODMAR+VH3->VH3_CODGRU )
				
				Do While !Eof() .and. VH1->VH1_CODGRU == VH3->VH3_CODGRU .And. VH1->VH1_FILIAL == xFilial("VH1")
					
					nPreBlc++
					
					If (( Empty(VH0->VH0_BLCLIN) .Or. nPreBlc > VH0->VH0_PREBLC ) ;
						.And. ( Empty(VH0->VH0_BLCLIN) .Or. nPreBlc <= VH0->VH0_PREBLC+VH0->VH0_ITEBLC )) ;
						.Or. ( nOcorrencia == 1 .And. ( nPreBlc <= VH0->VH0_PREBLC ) ) ;
						.Or. ( nOcorrencia == VH0->VH0_BLCLIN .And. ( nPreBlc > VH0->VH0_PREBLC+VH0->VH0_ITEBLC ) )
						
						&& adiciona conteudo para gravacao da linha
						cStr += "*"+VH1->VH1_DESCAM + Space(6) + StrZero(nCol,3) + "," + StrZero((nCol+Val(VH1->VH1_TAMCAM))-1,3) + " " + cQuebra + Chr(10)
						nCol += Val(VH1->VH1_TAMCAM)
						
					EndIf
					
					dbselectArea("VH1")
					dbskip()
					
				EndDo
				
				fwrite(outputfile,cStr)
				
			Next
			
			fwrite( outputfile , Chr(10) )
			
			dbselectArea("VH3")
			DbSkip()
			
		EndDo
		
		fwrite( outputfile , "["+VH6->VH6_CODMAR+VH6->VH6_CODOPE+VH6->VH6_DESASS+"]"+Chr(10) )
		
		FClose(outputfile)
		
	EndIf
	
	&& Cria vertor com as configuracoes
	if (nHandle:= FT_FUse( "GARANTIA.TXT" )) == -1
		Return
	EndIf
	
	lCriaTxt := .f.
	FT_FGotop()
	While ! FT_FEof()
		
		cStr := FT_FReadLN()
		
		If "["+VH6->VH6_CODMAR+VH6->VH6_CODOPE $ cStr
			
			If lCriaTxt
				Exit
			EndIf
			
			lCriaTxt := .t.
			
		EndIf
		
		If "*" $ cStr .And. lCriaTxt
			
			Aadd(aCfg,{ Substr(cStr,31) , Substr(cStr,2,20) , Val(Substr(cStr,23,3)) , Val(Substr(cStr,27,3)) })
			
		EndIf
		
		FT_FSkip()
	End
	FT_FUse()
	
	DbSelectArea("VE4")
	DbSetOrder(1)
	DbSeek(xFilial("VE4")+VH6->VH6_CODMAR)
	
	DbSelectArea("VH2")
	DbSetOrder(1)
	DbSeek(xFilial("VH2")+VH6->VH6_CODMAR+VH6->VH6_CODOPE)
	
	cPathArq := "SERVIDOR"+If(Substr(&(alltrim(VH2->VH2_DIRECT)),1,1)#"\","\","") + &(alltrim(VH2->VH2_DIRECT))
	
	cArquivo := cGetFile(OemToAnsi(STR0047)+"(*."+VE4->VE4_ESTACA+") |*."+VE4->VE4_ESTACA+"|" , OemToAnsi(STR0048),0, cPathArq ,.T., ,.T., .T.)
	
	If !Empty(cArquivo)
		
		if (nHandle:= FT_FUse( cArquivo )) == -1
			Return
		EndIf
		
		FT_FGotop()
		While ! FT_FEof()
			
			lAaddVet := .t.
			
			cStr := FT_FReadLN()
			
			For n:=1 To Len(aCfg)
				
				If aCfg[n,1] $ cStr
					
					If lAaddVet
						Aadd(aConteudo,{ cStr , {} })
						lAaddVet := .f.
					EndIf
					
					Aadd(aConteudo[Len(aConteudo),2], { aCfg[n,2] , Substr(cStr,aCfg[n,3],( aCfg[n,4]+1)-aCfg[n,3] ) , StrZero(aCfg[n,3],3)+","+StrZero(aCfg[n,4],3) } )
					
				EndIf
				
			Next
			
			FT_FSkip()
		End
		FT_FUse()
		
	EndIf
	
	If Len(aConteudo) # 0
		
		Aadd( aColunas , "" )
		Aadd( aColunas , {} )
		
		aColunas[1]  := "{ || { Substr( aConteudo[oLbox:nAt,01] , 001 , 144 )"
		Aadd(aColunas[2] , STR0049+cArquivo )
		For n:=145 to Len(aConteudo[01,01]) Step 145
			aColunas[1] +=	",Substr( aConteudo[oLbox:nAt,01] , " + Alltrim(Str(n)) + ", 144 )"
			Aadd(aColunas[2] , STR0050+cArquivo )
		Next
		aColunas[1] += " } }"
		
		DEFINE MSDIALOG oDlg TITLE OemtoAnsi(STR0051) FROM  08.1,10.6 TO 34.4,100.3 OF oMainWnd && ARQUIVOS PARA IMPORTACAO //"Arquivos para Importacao"
		
		@ 001,.1 LISTBOX oLbox FIELDS HEADER OemtoAnsi("") ;
		SIZE 355,84 OF Odlg PIXEL ON CHANGE CHKBOX()
		
		oLbox:aHeaders := aColunas[2]
		
		oLbox:SetArray(aConteudo)
		oLbox:bLine := &( aColunas[1] )
		
		@ 90,.1 LISTBOX oLbox1 FIELDS HEADER OemToAnsi(STR0052),;
		OemToAnsi(STR0053),;
		OemToAnsi(STR0054);
		SIZE 355,84 OF Odlg PIXEL
		
		oLbox1:SetArray(aConteudo[oLbox:nAt,2])
		oLbox1:bLine := { || { aConteudo[oLbox:nAt,2,oLbox1:nAt,01] ,;
		aConteudo[oLbox:nAt,2,oLbox1:nAt,03] ,;
		aConteudo[oLbox:nAt,2,oLbox1:nAt,02]	}}
		
		DEFINE SBUTTON oBotOk FROM 180,305 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL
		
		ACTIVATE MSDIALOG oDlg
		
	EndIf
	
Else
	
	cArquivo := cGetFile(OemToAnsi(STR0055)+"(*.*) |*.*|" , OemToAnsi(STR0056),0, "SERVIDOR" ,.T., ,.T., .T.)
	
	aAdd(aArqImp,{ .f.,cArquivo,ctod("  /  /  "),0,0,.f. })
	
	&& Levanta segmentos do arquivo
	Processa({|| FS_LEVSEG(cArquivo) })
	
	If Len(aConteudo) == 0
		Aadd(aConteudo,{ "1" , Space(03) , Space(06) , Space(10) , Space(40) , 0 , Space(40) })
	EndIf
	
	If Len(aLinhaNIdent) == 0
		Aadd(aLinhaNIdent,{ 0 , Space(01) })
	EndIf
	
	DEFINE MSDIALOG oDlg TITLE OemtoAnsi(STR0057+cArquivo) FROM  08.1,10.6 TO 24.4,100.3 OF oMainWnd && ARQUIVOS PARA IMPORTACAO //"Arquivos para Importacao"
	
	@ 001,.1 FOLDER oFolder SIZE 355,110 OF oDlg PROMPTS STR0058,STR0059 PIXEL
	
	@ 001,.1 LISTBOX oLbox1 FIELDS HEADER OemToAnsi(STR0060),;
	OemToAnsi(STR0061),;
	OemToAnsi(STR0062),;
	OemToAnsi(STR0063);
	SIZE 353,080 OF oFolder:aDialogs[1] PIXEL
	
	oLbox1:SetArray(aConteudo)
	oLbox1:bLine := { || { aConteudo[oLbox1:nAt,02] ,;
	aConteudo[oLbox1:nAt,03] ,;
	aConteudo[oLbox1:nAt,04] ,;
	aConteudo[oLbox1:nAt,05]	}}
	
	@ 001,.1 LISTBOX oLbox2 FIELDS HEADER OemToAnsi(STR0064),;
	OemToAnsi(STR0065);
	SIZE 353,095 OF oFolder:aDialogs[2] PIXEL
	
	oLbox2:SetArray(aLinhaNIdent)
	oLbox2:bLine := { || { StrZero( aLinhaNIdent[oLbox2:nAt,01] , 7 ) ,;
	aLinhaNIdent[oLbox2:nAt,02]	}}
	
	DEFINE SBUTTON oBotimp  FROM 082,315 TYPE 6 ACTION FS_IMPIA200() ENABLE OF oFolder:aDialogs[1] PIXEL
	DEFINE SBUTTON oBotOk   FROM 112,316 TYPE 2 ACTION oDlg:End() ENABLE OF oDlg PIXEL
	
	ACTIVATE MSDIALOG oDlg CENTER
	
EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ CHKBOX   ³ Autor ³  Renata               ³ Data ³ 27/03/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Interpretacao arquvivos textos (tranmsissao/recepcao)      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Integracao                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function CHKBOX()

oLbox1:SetArray(aConteudo[oLbox:nAt,2])
oLbox1:bLine := { || { aConteudo[oLbox:nAt,2,oLbox1:nAt,01] ,;
aConteudo[oLbox:nAt,2,oLbox1:nAt,03] ,;
aConteudo[oLbox:nAt,2,oLbox1:nAt,02]	}}

oLbox1:SetFocus()
oLbox:SetFocus()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_LEVSEG ºAutor  ³Fabio               º Data ³  12/10/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Levanta segmentos do arquivo                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_LEVSEG( cNomePar, cNomeAnt )

Local nCountLine:=0, cSegImp := "", nPosSeg := 0
Private cNome := cNomePar, lMarcaTodos := NIL, lValidTodos := NIL, cMsgSeg := ""

If cNomeAnt # NIL
	cNome := cNomeAnt
EndIf

if (nHandle:= FT_FUse( cNomePar )) == -1
	Return
EndIf

If !lAuto
	ProcRegua(100000)
EndIf

nCountLine := 0
FT_FGotop()
While ! FT_FEof()
	
	cRecep := FT_FReadLN()
	nCountLine++
	
	If !lAuto
		IncProc(OemtoAnsi(STR0037+cNomePar+" "+Transform(nCountLine,"999999999999")))
	EndIf
	
	DbSelectArea("VH6")
	DbSetOrder(1)
	DbSeek(xFilial("VH6"))
	
	Do While !Eof() .And. VH6->VH6_FILIAL == xFilial("VH6")
		
		If VH6->VH6_ORIGEM == "1"
			
			DbSelectArea("VH2")
			DbSetOrder(1)
			DbSeek(xFilial("VH2")+VH6->VH6_CODMAR+VH6->VH6_CODOPE)
			
			&& Identifica o segmento
			cSegImp := FS_IDESEG()
			
			DbSelectArea("VH3")
			DbSetOrder(2)
			
			DbSelectArea("VH0")
			DbSetOrder(2)
			If !Empty(cSegImp) ;
				.And. DbSeek( xFilial("VH0") + Left(cSegImp+Space(10),10) + cCodMar) ;
				.And. VH3->(DbSeek( xFilial("VH3") + VH6->VH6_CODMAR + VH0->VH0_CODGRU )) .And. VH3->VH3_CODPAR == VH6->VH6_CODOPE
				
				If VH3->VH3_TIPREG $ "2/3"
					
					If Len(aConteudo) == 0 .Or. ( ( nPosSeg := Ascan(aConteudo,{|x| x[4] == VH0->VH0_SEGMEN }) ) == 0 )
						Aadd(aConteudo,{ VH0->VH0_CTDINI , VH0->VH0_CODMAR , VH0->VH0_CODGRU , VH0->VH0_SEGMEN , VH0->VH0_NOMGRU , VH6->(Recno()) , VH0->VH0_PFINAL , .t. , "" })
						nPosSeg := Len(aConteudo)
					EndIf
					
					If !Empty(VH0->VH0_VALTIK)
						If ( aConteudo[nPosSeg,8] .Or. ( lValidTodos # NIL .And. lValidTodos ))
							If lMarcaTodos == NIL
								aConteudo[nPosSeg,8] := &(VH0->VH0_VALTIK)
								aConteudo[nPosSeg,9] := cMsgSeg
								If !aConteudo[nPosSeg,8]
									aConteudo[nPosSeg,1] := "1"
								Else
									aConteudo[nPosSeg,1] := VH0->VH0_CTDINI
								EndIf
							EndIf
							If lMarcaTodos # NIL
								For nPosSeg := 1 to Len(aConteudo)
									aConteudo[nPosSeg,8] := lMarcaTodos
									aConteudo[nPosSeg,9] := cMsgSeg
									If !aConteudo[nPosSeg,8]
										aConteudo[nPosSeg,1] := "1"
									Else
										aConteudo[nPosSeg,1] := VH0->VH0_CTDINI
									EndIf
								Next
							EndIf
						EndIf
					EndIf
					
				EndIf
				
				Exit
				
			EndIf
			
		EndIf
		
		DbSelectArea("VH6")
		DbSkip()
		
	EndDo
	
	If !VH0->(Found()) .And. Type("aLinhaNIdent") # "U"
		Aadd(	aLinhaNIdent , { nCountLine , cRecep } )
	EndIf
	
	FT_FSkip()
End
FT_FUse()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_IMPIA20ºAutor  ³Fabio               º Data ³  06/20/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime objetos                                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_IMPIA200()

Local cDesc1		:=STR0066
Local cDesc2 		:=""
Local cDesc3 		:=""
Local cAlias		:="VH0"
Local nFor			:= 0

Private nLin := 0
Private m_Pag:= 1
Private aPag := 1
Private nIte := 1
Private aReturn := { STR0105, 1,STR0106, 2, 2, 1, "",1 } //Zebrado###Administracao
Private cTamanho:= "P"           // P/M/G
Private Limite  := 80           // 80/132/220
Private aOrdem  := {}           // Ordem do Relatorio
Private cTitulo := STR0067
Private cabec1  := ""
Private cabec2  := ""
Private cNomProg:= "OFIIA200"
Private cNomeRel:= "OFIIA200"
Private nLastKey:= 0
Private cPerg	 := nil

cNomeRel := SetPrint(cAlias,cNomeRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.f.,,,cTamanho)

If nLastKey == 27
	
	Return
	
Endif

SetDefault(aReturn,cAlias)

// Movimentos
cabec1   := oLbox1:aHeaders[01]+Space(01)+oLbox1:aHeaders[02]+Space(02)+oLbox1:aHeaders[03]+Space(03)+oLbox1:aHeaders[04]
cabec2   := ""

For nFor:=1 To Len(oLbox1:aArray)
	
	@ FS_CABoI200() , 00 PSay 	oLbox1:aArray[nFor,01] ;
	+Space(03)+ oLbox1:aArray[nFor,02] ;
	+Space(01)+ oLbox1:aArray[nFor,03] ;
	+Space(01)+ oLbox1:aArray[nFor,04]
Next

If aReturn[5] == 1
	
	OurSpool( cNomeRel )
	
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_CABoI20ºAutor  ³Fabio               º Data ³  06/13/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cabecalho                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Oficina                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_CABoI200()

Private cbTxt,cbCont,cString,Li,wnRel,nomeprog,tamanho,nCaracter

cbTxt    := Space(10)
cbCont   := 0
cString  := "VH0"
Li       := 80
wnRel    := "OFIIA200"

nomeprog	:="OFIIA200"
tamanho	:="P"
nCaracter:=15

If nLin == 0 .Or. nLin >= 63
	nLin := cabec(ctitulo,cabec1,cabec2,nomeprog,tamanho,nCaracter) + 1
Else
	nLin++
EndIf

Return( nLin )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_OPENARQºAutor  ³Fabio               º Data ³  02/15/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Abre arquivos do parametro                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_OPENARQ()

Local cOpenArq:= "'VH0'," , nOpem:=0
Local cStr:=""

DbCloseAll()
Prepare Environment Empresa cEmpr Filial cFil Tables 'VH0' Modulo "OFI"

if (nHandle:= FT_FUse( "SIGAOFI.MNU" )) == -1
	Return
endif

FT_FGotop()
While ! FT_FEof()
	
	cStr := FT_FReadLN()
	
	If Substr(cStr,31,1) == "T"
		For nOpem := 32 to 90 step 3
			If !Empty(Substr(cStr,nOpem,3)) .And. !( "." $ Substr(cStr,nOpem,3) );
				.And. At(Substr(cStr,nOpem,3),cOpenArq)==0 .And. At(Substr(cStr,nOpem,3),cFOPENed)==0;
				.And. SX2->(DbSeek(Substr(cStr,nOpem,3)))
				
				cOpenArq += "'"+Substr(cStr,nOpem,3)+"',"
				DbSelectArea(Substr(cStr,nOpem,3))
				
			EndIf
		Next
	EndIf
	
	FT_FSkip()
End
FT_FUse()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_LOCARQ ºAutor  ³Fabio               º Data ³  12/09/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_LOCARQ()

Local cMask := "" ,	cArquivo := "" , cPatch := ""

cMask := OemToAnsi(STR0068)+"(*.*) |*.*|"+OemToAnsi(STR0069)+"(*.*)|*.*|"

cArquivo := cGetFile(cMask,OemToAnsi(STR0070))

cPatch   := Substr(cArquivo,1,Rat("\",cArquivo))
cArquivo := Substr(cArquivo,Rat("\",cArquivo)+1)

FS_ADDARQ(cPatch,cArquivo,.T.,.F.)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_ADDVH2 ºAutor  ³Fabio               º Data ³  12/09/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_ADDVH2()

DbSelectArea("VH6")
DbSeek( xFilial("VH6") + MV_PAR02 )

Do While !Eof() .And.  VH6->VH6_FILIAL + VH6->VH6_CODMAR == xFilial("VH6") + MV_PAR02
	
	If VH6->VH6_ORIGEM == Str(MV_PAR01,1)
		
		DbSelectArea("VH2")
		DbSetOrder(1)
		If DbSeek(xFilial("VH2")+VH6->VH6_CODMAR+VH6->VH6_CODOPE)
			
			FS_ADDARQ( &( alltrim(VH2->VH2_DIRECT) ) , &( alltrim(VH2->VH2_NOMARQ) ) , .f. , .F. )
			
		EndIf
		
	EndIf
	
	DbSelectArea("VH6")
	DbSkip()
	
EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_ADDARQ ºAutor  ³Fabio               º Data ³  12/09/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Adiciona no vetor de importacao                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_ADDARQ(cPatch,cArquivo,lFlag,lJaImp,lMudaFlag)

Local aVetNome:={}, aVetTam:={}, aVetData:={}, aVetHora:={} , nAdd := 0

Default lMudaFlag := .t.

aDir( cPatch+cArquivo ,aVetNome,aVetTam,aVetData,aVetHora)

For nAdd := 1 to Len(aVetNome)
	
	If !Empty(aVetNome[nAdd]) .And. ( Len(aArqImp) == 0 .Or. Ascan(aArqImp, {|x| x[2] == cPatch+aVetNome[nAdd] } ) == 0 )
		
		If Len(aArqImp) == 0 .Or. !Empty(aArqImp[Len(aArqImp),2])
			Aadd( aArqImp , {.f.,"",0,Ctod("  /  /  "),0,0,.f.} )
		EndIf
		
		aArqImp[Len(aArqImp),1] := ( ( lAuto .And. cPatch+cNomeArqu == cPatch+aVetNome[nAdd] ) .Or. lFlag )
		aArqImp[Len(aArqImp),2] := cPatch+aVetNome[nAdd]
		aArqImp[Len(aArqImp),3] := aVetTam[nAdd]
		aArqImp[Len(aArqImp),4] := aVetData[nAdd]
		aArqImp[Len(aArqImp),5] := aVetHora[nAdd]
		aArqImp[Len(aArqImp),7] := lJaImp
		
		If lMudaFlag
			FS_MUDAFLAG(Len(aArqImp),aArqImp[Len(aArqImp),1],aArqImp[Len(aArqImp),2],"1")
		EndIf
		
	EndIf
	
Next

If Len(aArqImp) # 0 .And. !lAuto
	Asort(aArqImp,,,{|x,y| x[2] < y[2] } )
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_EDISETPºAutor  ³Microsiga           º Data ³  07/29/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_EDISETPRT()

Local cDesc1		:=STR0071 + If( MV_PAR01 == 1, STR0072, STR0073)
Local cDesc2 		:=""
Local cDesc3 		:=""
Local cAlias		:="VH0"

Private nLin := 1
Private m_Pag:= 1
Private aPag := 1
Private nIte := 1
Private aReturn := { STR0105, 1,STR0106, 2, 2, 1, "",1 }  //Zebrado  ##  Administracao
Private cTamanho:= "M"           // P/M/G
Private Limite  := 132           // 80/132/220
Private aOrdem  := {}           // Ordem do Relatorio
Private cTitulo := STR0074 + If( MV_PAR01 == 1, STR0075, STR0076)
Private cNomProg:= "OFIIA200"
Private cNomeRel:= "OFIIA200"
Private nLastKey:= 0
Private cPerg	 := nil

//If ( !lImpressao .Or. lAuto )
If !lImpressao
	Return
EndIf

cNomeRel := SetPrint(cAlias,cNomeRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.f.,,,cTamanho)

If nLastKey == 27
	
	Return
	
Endif

SetDefault(aReturn,cAlias)

RptStatus({|lEnd| FS_EDIIMP(@lEnd,cNomeRel,cAlias)},cTitulo)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_EDIIMP ºAutor  ³Microsiga           º Data ³  08/03/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_EDIIMP()

Local nImprime := 0, nLin := 0, nLenLinha := 0, cQbCab := ""
Local cNegrito:= "", cNaoNegrito:= ""

If aReturn[5] # 1
	cNegrito    := Chr(27)+"(s3B"
	cNaoNegrito := Chr(27)+"(s-3B"
EndIf

Set Printer to &cNomeRel
Set Printer On
Set Device  to Printer

&& Adequa a ordem do vetor para impressao
cQbCab := ""
For nImprime:=1 To Len(aImprime)
	
	If Empty( Substr(aImprime[nImprime,3],16,3) )
		
		If aImprime[nImprime,4] == cQbCab
			aImprime[nImprime,6] := "N"
		EndIf
		
		cQbCab  := aImprime[nImprime,4]
		
	EndIf
	
Next

If Len(aImprime) # 0
	If ( MV_PAR01 == 1 .And. VE4->VE4_TPRIMP == "1" .Or. MV_PAR01 == 2 .And. VE4->VE4_TPREXP == "1" )
		Asort(aImprime,,,{|x,y| x[1]+x[3]+x[6] < y[1]+y[3]+y[6] } )
	Else
		Asort(aImprime,,,{|x,y| x[3]+x[6] < y[3]+y[6] } )
	EndIf
EndIf

&& Imprime conteudo
cQbCab := ""
For nImprime:=1 To Len(aImprime)
	
	If ( nImprime == 1 .Or. aImprime[nImprime-1,1] # aImprime[nImprime,1] )
		
		If ( MV_PAR01 == 1 .And. VE4->VE4_TPRIMP == "1" .Or. MV_PAR01 == 2 .And. VE4->VE4_TPREXP == "1" )
			nLin := 0
		EndIf
		
		nLin++
		@ FS_CABI200(@nLin) , 0 pSay ""
		nLin++
		@ FS_CABI200(@nLin) , 0 pSay cNegrito+"<<< "+aImprime[nImprime,1]+ " " +aImprime[nImprime,2]+" >>>"+cNaoNegrito
		
	EndIf
	
	If aImprime[nImprime,6] == "I"
		
		If ( nImprime == 1 .Or. aImprime[nImprime,5] # cQbCab .Or. ( nLin <= 1 .Or. nLin >= 62 ) )
			
			nLin++
			@ FS_CABI200(@nLin) , 0 pSay aImprime[nImprime,5]
			nLin++
			@ FS_CABI200(@nLin) , 0 pSay Repl("-",Len(aImprime[nImprime,5]))
			
			cQbCab := aImprime[nImprime,5]
			
		EndIf
		
		nLin++
		@ FS_CABI200(@nLin) , 0 pSay aImprime[nImprime,4]
		
	EndIf
	
Next

Set Printer to
Set Device  to Screen

If aReturn[5] == 1
	
	OurSpool( cNomeRel )
	
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_EDIVETIºAutor  ³Fabio               º Data ³  07/29/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Vetor de impressa do EDI                                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_EDIVETIMP( cSegmento , cDescSeg , cProcesso , cCampo , cOrdem , cDescricao , xConteudo , cTamanho , cImpCpo )

Local lAddVet := .f.

//If ( ( !lImpressao .Or. lAuto ) .Or. cImpCpo # "1" )
If ( !lImpressao .Or. cImpCpo # "1" )
	Return
EndIf

xConteudo := FS_TRANSF( xConteudo , "C" )

If (Len(xConteudo) == 0 .Or. Len(xConteudo) < Val(cTamanho))
	xConteudo += Space( (Val(cTamanho) - Len(xConteudo)) )
EndIf

lAddVet := .f.
If Len(aImprime) == 0
	lAddVet := .t.
ElseIf ( Len(aImprime[Len(aImprime),4]+(xConteudo+Space(1) )) ) >= 130
	lAddVet := .t.
ElseIf ( aImprime[Len(aImprime),3] # cProcesso .Or. aImprime[Len(aImprime),1] # cSegmento )
	lAddVet := .t.
EndIf

&& Salva conteudo no vetor para impressao
If lAddVet
	
	Aadd( aImprime, { cSegmento , cDescSeg , cProcesso+StrZero(Len(aImprime)+1,10) , "" , "" , "I" } )
	
EndIf

If Len(xConteudo) > Len(cDescricao)
	cDescricao += Space( (Len(xConteudo) - Len(cDescricao)) )
EndIf

aImprime[Len(aImprime),4] += ( xConteudo+Space(1) )
aImprime[Len(aImprime),5] += ( Substr(cDescricao,1,Len(xConteudo))+Space(1) )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_ALTVET ºAutor  ³Fabio               º Data ³  10/14/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta vetor alterado para exportacao                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_ALTVET(nOpcAlt,nLinVet)

Local nItemAlt := 0 , nPasta := 0, nLinGet := 1, nCpoGrv := 0, aCpoArq := {}, lMostraTela := .f.

Private oFolderAlt , aPasta := {}, aHeaders := {}, aHeader := {}, aAltera := {}

aRotina := { { "" ,"" , 0 , 1},;
{ "" ,"" , 0 , 2},;
{ "" ,"" , 0 , 3},;
{ "" ,"" , 0 , 4},;
{ "" ,"" , 0 , 5},;
{ "" ,"" , 0 , 6}}

If nOpcAlt == 3
	Aadd( aItem, aClone(aNovoItem[1]) )
	oLbItem:nAt := nLinVet := Len(aItem)
EndIf

FS_GERATXT(.f.,nLinVet)

Aadd(aPasta,{})
Aadd(aPasta,{{},{},{}})
For nItemAlt := 1 to Len( aItem[nLinVet,Len(aItem[nLinVet])-1] )
	
	If aItem[nLinVet,Len(aItem[nLinVet])-1,nItemAlt,7] $ "1/2"
		
		If ( Len(aPasta[1])== 0 .Or. ( (nPasta:= Ascan( aPasta[1], aItem[nLinVet,Len(aItem[nLinVet])-1,nItemAlt,5] )) == 0 ) )
			
			Aadd(aPasta[1]  , aItem[nLinVet,Len(aItem[nLinVet])-1,nItemAlt,5] )
			Aadd(aPasta[2,1], Alltrim(aItem[nLinVet,Len(aItem[nLinVet])-1,nItemAlt,5]) +" - "+Alltrim(aItem[nLinVet,Len(aItem[nLinVet])-1,nItemAlt,6]) )
			Aadd(aPasta[2,2], {})
			Aadd(aPasta[2,3], {})
			
			nPasta := Len(aPasta[1])
			
		EndIf
		
		&& Enchoice
		If aItem[nLinVet,Len(aItem[nLinVet])-1,nItemAlt,7] == "1"
			Aadd(aPasta[2,2,nPasta], aClone( aItem[nLinVet,Len(aItem[nLinVet])-1,nItemAlt] ) )
		EndIf
		
		&& GetDados
		If aItem[nLinVet,Len(aItem[nLinVet])-1,nItemAlt,7] == "2"
			Aadd(aPasta[2,3,nPasta], aClone( aItem[nLinVet,Len(aItem[nLinVet])-1,nItemAlt] ) )
		EndIf
		
		lMostraTela := .t.
		
	EndIf
	
Next

If !lMostraTela
	MsgStop(If(nOpcAlt==3,STR0077,STR0078)+STR0079)
	Return
EndIf

DEFINE MSDIALOG oDlgAlt TITLE If(nOpcAlt==3,STR0080,STR0081) From 7,08 to 27,88      of oMainWnd

oFolderAlt := TFolder():New(000,000,aPasta[2,1],aPasta[2,1],oDlgAlt,,,,.F.,.F.,316,132)

For nItemAlt := 1 to Len(aPasta[2,1])
	
	If Len(aPasta[2,2,nItemAlt])	# 0
		
		@ 001,001 SCROLLBOX &("oScr"+StrZero(nItemAlt,5)) VERTICAL SIZE 117,312 OF oFolderAlt:aDialogs[nItemAlt] BORDER PIXEL
		
		nLinGet := 1
		For nPasta := 1 to Len(aPasta[2,2,nItemAlt])
			
			@ nLinGet,010 SAY &("oS"+StrZero(nItemAlt,2)+StrZero( aPasta[2,2,nItemAlt,nPasta,2] ,5)) Var "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx" OF &("oScr"+StrZero(nItemAlt,5)) PIXEL
			&("oS"+StrZero(nItemAlt,2)+StrZero(aPasta[2,2,nItemAlt,nPasta,2],5)):cCaption := aPasta[2,2,nItemAlt,nPasta,8]
			&("oS"+StrZero(nItemAlt,2)+StrZero(aPasta[2,2,nItemAlt,nPasta,2],5)):cTitle   := aPasta[2,2,nItemAlt,nPasta,8]
			
			cTeste := aPasta[2,2,nItemAlt,nPasta,13]
			&("cT"+StrZero(nItemAlt,2)+StrZero(aPasta[2,2,nItemAlt,nPasta,2],5)) := aPasta[2,2,nItemAlt,nPasta,13]
			@ nLinGet,053 MSGET &("oG"+StrZero(nItemAlt,2)+StrZero(aPasta[2,2,nItemAlt,nPasta,2],5)) Var cTeste OF &("oScr"+StrZero(nItemAlt,5)) PIXEL
			&("oG"+StrZero(nItemAlt,2)+StrZero(aPasta[2,2,nItemAlt,nPasta,2],5)):Buffer    := cTeste
			&("oG"+StrZero(nItemAlt,2)+StrZero(aPasta[2,2,nItemAlt,nPasta,2],5)):cText     := cTeste
			&("oG"+StrZero(nItemAlt,2)+StrZero(aPasta[2,2,nItemAlt,nPasta,2],5)):cReadVar  := "cT"+StrZero(nItemAlt,2)+StrZero(aPasta[2,2,nItemAlt,nPasta,2],5)
			&("oG"+StrZero(nItemAlt,2)+StrZero(aPasta[2,2,nItemAlt,nPasta,2],5)):bSetGet   := &( "{|U| If( PCount() == 0, cT"+StrZero(nItemAlt,2)+StrZero(aPasta[2,2,nItemAlt,nPasta,2],5)+", cT"+StrZero(nItemAlt,2)+StrZero(aPasta[2,2,nItemAlt,nPasta,2],5)+" := U ) }" )
			&("oG"+StrZero(nItemAlt,2)+StrZero(aPasta[2,2,nItemAlt,nPasta,2],5)):bWhen     := &( "{|| "+ If(aPasta[2,2,nItemAlt,nPasta,12]=="1",".t.",".f.")+" }" )
			&("oG"+StrZero(nItemAlt,2)+StrZero(aPasta[2,2,nItemAlt,nPasta,2],5)):oGet:Buffer  := cTeste
			&("oG"+StrZero(nItemAlt,2)+StrZero(aPasta[2,2,nItemAlt,nPasta,2],5)):oGet:cText   := cTeste
			&("oG"+StrZero(nItemAlt,2)+StrZero(aPasta[2,2,nItemAlt,nPasta,2],5)):oGet:cReadVar:= "cT"+StrZero(nItemAlt,2)+StrZero(aPasta[2,2,nItemAlt,nPasta,2],5)
			&("oG"+StrZero(nItemAlt,2)+StrZero(aPasta[2,2,nItemAlt,nPasta,2],5)):oGet:bSetGet := &( "{|U| If( PCount() == 0, cT"+StrZero(nItemAlt,2)+StrZero(aPasta[2,2,nItemAlt,nPasta,2],5)+", cT"+StrZero(nItemAlt,2)+StrZero(aPasta[2,2,nItemAlt,nPasta,2],5)+" := U ) }" )
			&("oG"+StrZero(nItemAlt,2)+StrZero(aPasta[2,2,nItemAlt,nPasta,2],5)):oGet:bWhen   := &( "{|| "+ If(aPasta[2,2,nItemAlt,nPasta,12]=="1",".t.",".f.")+" }" )
			
			nLinGet += 12
			
		Next
		
	EndIf
	
	Aadd(aHeaders,{})
	Aadd( aAltera,{})
	
	If Len(aPasta[2,3,nItemAlt]) # 0
		
		&& Monta campos do arquivo
		aCpoArq := {}
		For nPasta := 1 to Len(aPasta[2,3,nItemAlt])
			
			If aPasta[2,3,nItemAlt,nPasta,4] # aPasta[2,3,nItemAlt,1,4]
				Exit
			EndIf
			
			If aPasta[2,3,nItemAlt,nPasta,12] == "1" .And. Len(aPasta[2,3,nItemAlt,nPasta,13]) # 0
				Aadd( aAltera[Len(aAltera)] , "T"+StrZero(nItemAlt,2)+"_"+StrZero( aPasta[2,3,nItemAlt,nPasta,14] ,2)+StrZero( aPasta[2,3,nItemAlt,nPasta,2] ,4) )
			EndIf
			
			Aadd( aHeaders[Len(aHeaders)], { Trim(aPasta[2,3,nItemAlt,nPasta,8])	, "T"+StrZero(nItemAlt,2)+"_"+StrZero( aPasta[2,3,nItemAlt,nPasta,14] ,2)+StrZero( aPasta[2,3,nItemAlt,nPasta,2] ,4) , "@!" 						,	Len(aPasta[2,3,nItemAlt,nPasta,13]) , 0 , "" , "" , "C" , "T"+StrZero(nItemAlt,2) , If(aPasta[2,3,nItemAlt,nPasta,12]=="1","","V") } )
			
			Aadd(aCpoArq,{ "T"+StrZero(nItemAlt,2)+"_"+StrZero( aPasta[2,3,nItemAlt,nPasta,14] ,2)+StrZero( aPasta[2,3,nItemAlt,nPasta,2] ,4) , "C" , Len(aPasta[2,3,nItemAlt,nPasta,13]) , 0 })  && Campos do arquivo
			
			If Len(aPasta[2,3,nItemAlt,nPasta,13]) == 0
				aCpoArq[Len(aCpoArq),3] := 1
			EndIf
			
		Next
		Aadd(aCpoArq,{ "T"+StrZero(nItemAlt,2)+"_FLAG"   , "L" , 1  , 0 })  && Valida se esta excluido
		
		&& Monta arquivo de trabalho
		&("cArq"+StrZero(nItemAlt,2)) := CriaTrab(aCpoArq, .T.)   && Cria arquivo de trabalho
		
		DbUseArea( .T.,, &("cArq"+StrZero(nItemAlt,2)) , "T"+StrZero(nItemAlt,2), .f. , .f. )
		DbSelectArea("T"+StrZero(nItemAlt,2))
		
		For nPasta := 1 to Len(aPasta[2,3,nItemAlt])
			
			//			If nPasta == 1 .Or. aPasta[2,3,nItemAlt,nPasta-1,4] # aPasta[2,3,nItemAlt,nPasta,4]
			If nPasta == 1 .Or. ( aPasta[2,3,nItemAlt,nPasta-1,4] # aPasta[2,3,nItemAlt,nPasta,4] .And. aPasta[2,3,nItemAlt,nPasta,14] == 1 )
				RecLock("T"+StrZero(nItemAlt,2),.t.)
			EndIf
			
			&( "T"+StrZero(nItemAlt,2)+"_"+StrZero( aPasta[2,3,nItemAlt,nPasta,14] ,2)+StrZero( aPasta[2,3,nItemAlt,nPasta,2] ,4) ) := aPasta[2,3,nItemAlt,nPasta,13]
			
			//			If nPasta == Len(aPasta[2,3,nItemAlt]) .Or. aPasta[2,3,nItemAlt,nPasta+1,4] # aPasta[2,3,nItemAlt,nPasta,4]
			If nPasta == Len(aPasta[2,3,nItemAlt]) .Or. aPasta[2,3,nItemAlt,nPasta+1,4] == 1
				MsUnLock()
			EndIf
			
		Next
		
		&& Monta getdados
		DbSelectArea("T"+StrZero(nItemAlt,2))
		aHeader := aClone( aHeaders[nItemAlt] )
		&("oD"+StrZero(nItemAlt,5)) := MSGetDB():New(000, 003, 117 , 312, 4,"AllwaysTrue()","AllwaysTrue()",,.t.,aAltera[nItemAlt],,.t.,, Alias() ,,,,oFolderAlt:aDialogs[nItemAlt])
		&("oD"+StrZero(nItemAlt,5)):oBrowse:bGotFocus := {|| aHeader := aClone( aHeaders[oFolderAlt:nOption] ) , &("oD"+StrZero(oFolderAlt:nOption,5)):oBrowse:Refresh() }
		
	EndIf
	
Next

DEFINE SBUTTON FROM 137,240 TYPE 1 ACTION (FS_ATUVET(.t.,nLinVet),oDlgAlt:End()) ENABLE OF oDlgAlt
DEFINE SBUTTON FROM 137,280 TYPE 2 ACTION (FS_ATUVET(.f.,nLinVet),oDlgAlt:End()) ENABLE OF oDlgAlt

ACTIVATE MSDIALOG oDlgAlt CENTER

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_ATUVET ºAutor  ³Fabio               º Data ³  10/20/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza vetor                                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_ATUVET(lOperacao,nLinVet)

Local nItemVet := 0, nItemAlt := 0 , nPasta := 0, nFieldVet := 0, aSalvaVet := {}

Default lOperacao := .t.

If Len(aPasta[2,1]) # 0
	
	For nItemAlt := 1 to Len(aItem[nLinVet,Len(aItem[nLinVet])-1])
		
		If ( (nItemVet:= Ascan( aPasta[1], aItem[nLinVet,Len(aItem[nLinVet])-1,nItemAlt,5] )) == 0 )
			
			Aadd( aSalvaVet, aClone( aItem[nLinVet,Len(aItem[nLinVet])-1,nItemAlt] ) )
			
		Else
			
			If ( nItemAlt == Len(aItem[nLinVet,Len(aItem[nLinVet])-1]) .Or. aItem[nLinVet,Len(aItem[nLinVet])-1,nItemAlt,5] # aItem[nLinVet,Len(aItem[nLinVet])-1,nItemAlt+1,5] )
				
				If lOperacao
					
					If Len(aPasta[2,2,nItemVet]) # 0 ;
						.And. aPasta[2,2,nItemVet,1,5] == aItem[nLinVet,Len(aItem[nLinVet])-1,nItemAlt,5]
						
						For nPasta := 1 to Len(aPasta[2,2,nItemVet])
							
							Aadd( aSalvaVet , aClone( aPasta[2,2,nItemVet,nPasta] ) )
							
							aSalvaVet[Len(aSalvaVet),13] := &("cT"+StrZero(nItemVet,2)+StrZero(aPasta[2,2,nItemVet,nPasta,2],5))
							
						Next
						
					EndIf
					
					If Len(aPasta[2,3,nItemVet]) # 0 ;
						.And. aPasta[2,3,nItemVet,1,5] == aItem[nLinVet,Len(aItem[nLinVet])-1,nItemAlt,5]
						
						DbSelectArea("T"+StrZero(nItemVet,2))
						DbGoTop()
						Do While !Eof()
							
							If Recno() <= Len(aItem[nLinVet,Len(aItem[nLinVet])])
								aItem[nLinVet,Len(aItem[nLinVet]),Recno(),3] := !&(FieldName(FCount()))
							EndIf
							
							If !( &(FieldName(FCount())) ) && Verifica se o campo flag esta marcado como deletado
								
								For nPasta := 1 to (FCount()-1)
									
									//									nFieldVet :=
									
									Aadd( aSalvaVet , aClone( aPasta[2,3,nItemVet,nPasta] ) )
									
									aSalvaVet[Len(aSalvaVet), 4] := Recno()
									aSalvaVet[Len(aSalvaVet),13] := &( FieldName(nPasta) )
									
								Next
								
							EndIf
							
							DbSelectArea("T"+StrZero(nItemVet,2))
							DbSkip()
							
						EndDo
						
					EndIf
					
				EndIf
				
				If Len(aPasta[2,3,nItemVet]) # 0
					
					DbSelectArea("T"+StrZero(nItemVet,2))
					DbCloseArea()
					
					#IFNDEF TOP
						If File(&("cArq"+StrZero(nItemVet,2))+GetDBExtension())
							fErase(&("cArq"+StrZero(nItemVet,2))+GetDBExtension())
						Endif
					#ENDIF
					
				EndIf
				
			EndIf
			
		EndIf
		
	Next
	
	aItem[nLinVet,Len(aItem[nLinVet])-1] := aClone(aSalvaVet)
	
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_CABI200ºAutor  ³Fabio               º Data ³  06/13/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cabecalho                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Oficina                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_CABI200(nLin)

Private cTitulo , cabec1 , cabec2 , nomeprog , tamanho , nCaracter
Private cbTxt,cbCont,cString,Li,wnRel

VE1->(DbSetOrder(1))
VE1->(DbSeek( xFilial("VE1") + VE4->VE4_PREFAB ))

cbTxt    := Space(10)
cbCont   := 0
cString  := "VH0"
Li       := 132
wnRel    := "OFIIA200"
cTitulo  := STR0082 + Alltrim(VE1->VE1_DESMAR) +" "+ If( MV_PAR01 == 1, STR0083, STR0084)
cabec1   := ""
cabec2   := ""
nomeprog	:= "OFIIA200"
tamanho	:= "M"
nCaracter:= 15

If nLin <= 1 .Or. nLin >= 63
	nLin := cabec(ctitulo,cabec1,cabec2,nomeprog,tamanho,nCaracter) + 1
EndIf

Return(nLin)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FS_CKCHRSYP³ Autor ³  ANDRE               ³ Data ³ 29/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Checa os caracteres de final de linha e enter no memo       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³LAYOUT DE INTEGRACAO                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_CKCHRSYP()

Local i
Local x
Local cChr
Local cTxt

x    := Len(SYP->YP_TEXTO)
cTxt := SYP->YP_TEXTO
cChr := "\13\10"

if AT("\13\10",SYP->YP_TEXTO) <= 0
	For i := 1 to 5
		if substr(cTxt,x,i) == substr(cChr,1,i)
			cTxt := substr(cTxt,1,x-i)
			exit
		endif
		x -= 1
	Next
Else
	cTxt := LEFT(STUFF(SYP->YP_TEXTO,IF((NOBSFIN:=AT("\13\10",SYP->YP_TEXTO))<=0,80,NOBSFIN),6,SPACE(6)),80)
Endif

if Len(Alltrim(cTxt)) < 80
	cTxt := AllTrim(cTxt) + space(80-Len(Alltrim(cTxt)))
Endif

Return(cTxt)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    | LayOutTxt | Autor ³  ANDRE               ³ Data ³ 29/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Checa os caracteres de final de linha e enter no memo      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LAYOUT DE INTEGRACAO                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LayOutTxt(cArq)

Local cStr
Local cAssunto
Local aAreaVH0 := VV0->(GetArea("VH0"))
Local aAreaVH2 := VV2->(GetArea("VH2"))
Local aAreaVH6 := VV6->(GetArea("VH6"))
Local cSegImp  := ""
Local cNome    := cArq

ft_fuse(cArq)
ft_fgotop()
while !ft_feof()
	cRecep := ft_freadln()
	dbSelectArea("VH6")
	dbSetOrder(1)
	dbSeek(xFilial("VH6"))
	Do While !Eof() .And. VH6->VH6_FILIAL == xFilial("VH6")
		If VH6->VH6_ORIGEM == "1"
			dbSelectArea("VH2")
			dbSetOrder(1)
			dbSeek(xFilial("VH2")+VH6->VH6_CODMAR+VH6->VH6_CODOPE)
			
			cSegImp := FS_IDESEG()
			
			dbSelectArea("VH0")
			dbSetOrder(2)
			If !Empty(cSegImp) .and. dbSeek( xFilial("VH0") + Left(cSegImp+Space(10),10) + cCodMar )
				If Len(aConteudo) == 0 .Or. Ascan(aConteudo,{|x| x[1] == VH0->VH0_SEGMEN }) == 0
					Aadd(aConteudo,{ VH0->VH0_SEGMEN , alltrim(cRecep) })
				EndIf
				Exit
			EndIf
		Endif
		dbSelectArea("VH6")
		dbSkip()
	Enddo
	ft_fskip()
Enddo
ft_fuse()

If Len(aConteudo) == 0
	Aadd(aConteudo,{ Space(03) , Space(50) })
EndIf

RestArea(aAreaVH0)
RestArea(aAreaVH2)
RestArea(aAreaVH6)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_GRVVIM ºAutor  ³Fabio               º Data ³  11/23/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava arquivo de controle VIM                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_GRVVIM(aChvPesq,cArqOld,cArqNew,cChvVH0,cStatusSeg,cTipPro,lAtualizar,lGrvJImp,lGrvJOfic)

Local nReg1:=0, cChvPesq := "" , cCpoChv := "",cNumVIM := "", cStatusArq := "1"

Default cTipPro    := "1"
Default lAtualizar := .t.
Default lGrvJImp   := .t.
Default lGrvJOfic  := .t.

If Len(aChvPesq) # 0
	Asort(aChvPesq,,,{|x,y| x[1] < y[1] } )
EndIf

cChvPesq := ""
cCpoChv  := ""
For nReg1 := 1 To Len(aChvPesq)
	//	cChvPesq += aChvPesq[nReg1,2]
	cChvPesq += FS_TRANSF( aChvPesq[nReg1,2] , "C" )
	cCpoChv  += (Alltrim(aChvPesq[nReg1,3])+"+")
Next

DbSelectArea("VIM")
DbSetOrder(1)
DbGoBottom()

cNumVIM := Soma1(VIM->VIM_CODIGO,Len(VIM->VIM_CODIGO))

&& Cria Registro por arquivo+segmento
DbSelectArea("VIM")
DbSetOrder(3)
DbSeek( xFilial("VIM") + MV_PAR02 + cArqOld+Space(Len(VIM->VIM_ARQANT)-Len(cArqOld)) + cChvVH0+Space(Len(VIM->VIM_SEGMEN)-Len(cChvVH0)) + cChvPesq )

If ( !Found() .Or. lAtualizar .And. ( lGrvJImp .Or. lGrvJOfic ) )
	
	RecLock("VIM", !Found() )
	VIM->VIM_FILIAL := xFilial("VIM")
	VIM->VIM_TIPPRO := cTipPro
	VIM->VIM_CODIGO := cNumVIM
	VIM->VIM_CODMAR := MV_PAR02
	VIM->VIM_ARQANT := Upper(cArqOld+Space(Len(VIM->VIM_ARQANT)-Len(cArqOld)))
	VIM->VIM_ARQNOV := Upper(cArqNew)
	VIM->VIM_SEGMEN := cChvVH0+Space(Len(VIM->VIM_SEGMEN)-Len(cChvVH0))
	VIM->VIM_DATPRO := dDataBase
	VIM->VIM_USRPRO := __cUserID
	VIM->VIM_CHAPES := cChvPesq
	VIM->VIM_CPOCHV := cCpoChv
	VIM->VIM_STATUS := cStatusSeg
	MsUnLock()
	
EndIf

&& Cria Registro por arquivo
DbSelectArea("VIM")
DbSetOrder(3)
DbSeek( xFilial("VIM") + MV_PAR02 + cArqOld+Space(Len(VIM->VIM_ARQANT)-Len(cArqOld)) )

If ( ( !Found() .Or. !Empty(VIM->VIM_SEGMEN) ) .Or. lAtualizar .And. ( lGrvJImp .Or. lGrvJOfic ) )
	
	cStatusArq := "4"
	Do While !Eof() .And. VIM->VIM_FILIAL+VIM->VIM_CODMAR+VIM->VIM_ARQANT == xFilial("VIM") + MV_PAR02 + cArqOld+Space(Len(VIM->VIM_ARQANT)-Len(cArqOld))
		
		If !Empty(VIM->VIM_SEGMEN) .And. VIM->VIM_STATUS < cStatusArq
			cStatusArq := VIM->VIM_STATUS
		EndIf
		
		DbSkip()
		
	EndDo
	
	DbSeek( xFilial("VIM") + MV_PAR02 + cArqOld+Space(Len(VIM->VIM_ARQANT)-Len(cArqOld)) )
	RecLock("VIM", ( !Found() .Or. !Empty(VIM->VIM_SEGMEN) ) )
	VIM->VIM_FILIAL := xFilial("VIM")
	VIM->VIM_TIPPRO := cTipPro
	VIM->VIM_CODIGO := cNumVIM
	VIM->VIM_CODMAR := MV_PAR02
	VIM->VIM_ARQANT := cArqOld+Space(Len(VIM->VIM_ARQANT)-Len(cArqOld))
	VIM->VIM_ARQNOV := cArqNew
	//	      VIM->VIM_SEGMEN := cChvVH0+Space(Len(VIM->VIM_SEGMEN)-Len(cChvVH0))
	VIM->VIM_DATPRO := dDataBase
	VIM->VIM_USRPRO := __cUserID
	//	      VIM->VIM_CHAPES := cChvPesq
	//	      VIM->VIM_CPOCHV := cCpoChv
	VIM->VIM_STATUS := cStatusArq
	MsUnLock()
	
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_HIA200 ºAutor  ³Fabio               º Data ³  11/23/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Historico das exportacoes                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_HIA200()

Local lInverte := .F. , nRadio := 1

Private oFolder1 , aSegImp := {}
Private cMarcaBrow    := GetMark()

Aadd( aSegImp, {"","","",""} )

&& Filtra arquivo de controle de importacao
dbSelectArea("VIM")
cIndexVIM  := CriaTrab(nil,.f.)
FS_FILARQIMP(.f.,,"2")

DEFINE MSDIALOG oDlg TITLE OemtoAnsi(STR0085) FROM  08.1,10.6 TO 30.4,90.3 OF oMainWnd && ARQUIVOS PARA IMPORTACAO //"Arquivos para Importacao"

@ 001,001 FOLDER oFolder1 SIZE 312,149 OF oDlg PROMPTS STR0086,STR0087,STR0088 PIXEL

DbSelectArea("VIM")
oGetArqImp := MsSelect():New("VIM","VIM_OK",,,@lInverte,@cMarcaBrow,{001,003,115,308},,,oFolder1:aDialogs[1])
oGetArqImp:oBrowse:BlDblClick := {|| FS_FLAGHIA200() }
oGetArqImp:oBrowse:aColumns[2]:bData := {|| OEMTOANSI( IF(Empty(VIM->VIM_SEGMEN),VIM->VIM_ARQANT,SPACE(LEN(VIM->VIM_ARQANT))) ) }

@ 117,001 RADIO oRadio VAR nRadio PROMPT STR0089,STR0090 3D OF oFolder1:aDialogs[1] PIXEL SIZE 075,10
oRadio:bChange:={|| FS_FILARQIMP(.f.,nRadio,"2") }

DEFINE SBUTTON FROM 120,278 TYPE 17 ACTION FS_FILARQIMP(,,"2") ENABLE OF oFolder1:aDialogs[1]

@ 001,.1 LISTBOX oBoxSegmento FIELDS HEADER OemToAnsi(STR0091),;
OemToAnsi(STR0092),;
OemtoAnsi(STR0093),;
OemtoAnsi(STR0094);
COLSIZES 110,30,30,100;
SIZE 308,133 OF oFolder1:aDialogs[2] PIXEL

oBoxSegmento:SetArray(aSegImp)
oBoxSegmento:bLine := { || { 	aSegImp[oBoxSegmento:nAt,01] ,;
aSegImp[oBoxSegmento:nAt,02] ,;
aSegImp[oBoxSegmento:nAt,03] ,;
aSegImp[oBoxSegmento:nAt,04] }}

DEFINE SBUTTON FROM 152,280 TYPE 2 ACTION (nOpca := 0,oDlg:End()) ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg

dbSelectArea("VIM")
Set Filter to
RetIndex()
DbsetOrder(1)
#IFNDEF TOP
	If File(cIndexVIM+OrdBagExt())
		fErase(cIndexVIM+OrdBagExt())
	EndIf
#EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_FLAGHIAºAutor  ³Fabio               º Data ³  11/23/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Flag da msselect                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_FLAGHIA200()

Local cPatch , cArquivo , nPosReg := 0,nInd := 0, cStr := "", nLinGet := 1

cArquivo   := VIM->VIM_ARQNOV

If !File(cArquivo)
	
	MSGSTOP(STR0095 + cArquivo )
	Return
	
EndIf

DbSelectArea("VIM")
RecLock("VIM",.F.)
VIM->VIM_OK := If(VIM->VIM_OK # cMarcaBrow,cMarcaBrow,Space(Len(VIM->VIM_OK)))
MsUnLock()

aSegImp := {}
If VIM->VIM_OK == cMarcaBrow
	
	nPosReg := VIM->(RecNo())
	nInd    := VIM->(IndexOrd())
	
	DbSelectArea("VIM")
	DbSetOrder(4)
	DbSeek( xFilial("VIM") + MV_PAR02 + cArquivo )
	Do While !Eof() .And. VIM->VIM_FILIAL+VIM->VIM_CODMAR+VIM->VIM_ARQNOV == xFilial("VIM") + MV_PAR02 + cArquivo
		
		DbSelectArea("VH0")
		DbSetOrder(2)
		DbSeek( xFilial("VH0") + Left(VIM->VIM_SEGMEN+Space(10),10) + cCodMar )
		
		If ( Len(aSegImp) == 0 .Or. Ascan( aSegImp, {|x| x[3] == VH0->VH0_SEGMEN } ) == 0 )
			
			Aadd( aSegImp, {"" ,"" ,"" ,""} )
			
			If Len(aSegImp) == 1
				aSegImp[Len(aSegImp),1] := VIM->VIM_ARQANT
			EndIf
			aSegImp[Len(aSegImp),2] := VH0->VH0_CODGRU
			aSegImp[Len(aSegImp),3] := VH0->VH0_SEGMEN
			aSegImp[Len(aSegImp),4] := VH0->VH0_NOMGRU
			
		EndIf
		
		DbSelectArea("VIM")
		DbSkip()
		
	EndDo
	
	DbSelectArea("VIM")
	DbSetOrder(nInd)
	DbGoTo(nPosReg)
	
EndIf

If Len(aSegImp) == 0
	Aadd( aSegImp, {"","","",""} )
EndIf

oBoxSegmento:SetArray(aSegImp)
oBoxSegmento:bLine := { || { 	aSegImp[oBoxSegmento:nAt,01] ,;
aSegImp[oBoxSegmento:nAt,02] ,;
aSegImp[oBoxSegmento:nAt,03] ,;
aSegImp[oBoxSegmento:nAt,04] }}

@ 001,001 SCROLLBOX oObsScroll HORIZONTAL VERTICAL SIZE 133,308 OF oFolder1:aDialogs[3] BORDER PIXEL

If VIM->VIM_OK == cMarcaBrow
	
	If (nHandle:= FT_FUse( cArquivo )) == -1
		Return
	EndIf
	
	FT_FGotop()
	While ! FT_FEof()
		
		cStr := FT_FReadLN()
		
		@ nLinGet,001 SAY &("oS"+StrZero(nLinGet,5)) Var Repl("x",256) OF oObsScroll PIXEL
		&("oS"+StrZero(nLinGet,5)):cCaption := cStr
		&("oS"+StrZero(nLinGet,5)):cTitle   := cStr
		
		nLinGet += 06
		
		FT_FSkip()
	End
	FT_FUse()
	
EndIf

oGetArqImp:oBrowse:Refresh()
oBoxSegmento:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_PERG   ºAutor  ³Fabio               º Data ³  01/21/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Filtra utilizando a pergunte                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_PERG(cPergunte,cCondicao)

Local aSalva := {}, nSalva:=1, lRetPerg := .f.

&& Salva conteudo da pergunte
Do While Type("MV_PAR"+StrZero(nSalva,2)) # "U"
	Aadd(aSalva, &("MV_PAR"+StrZero(nSalva,2)) )
	nSalva++
EndDo

Pergunte(cPergunte, lMostraFiltro )

If &( cCondicao )
	lRetPerg := .t.
EndIf

&& Recupera conteudo da pergunte
For nSalva := 1 to Len(aSalva)
	&("MV_PAR"+StrZero(nSalva,2)) := aSalva[nSalva]
Next

lMostraFiltro := .f.

Return(lRetPerg)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_IDESEG ºAutor  ³Fabio               º Data ³  06/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Identifica o segmento                                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_IDESEG()

Local cSegImp := "", aArea := {}

&& Identifica o segmento
cSegImp := ""
If ( !Empty(VH2->VH2_CONSEG) .And. &(VH2->VH2_CONSEG) )
	
	aArea := sGetArea(aArea , Alias())
	aArea := sGetArea(aArea , "VH3")
	aArea := sGetArea(aArea , "VH0")
	
	DbSelectArea("VH3")
	DbSetOrder(1)
	DbSeek( xFilial("VH3") + VH6->VH6_CODMAR + VH2->VH2_CODPAR )
	
	Do While !VH3->(Eof()) .And. VH3->VH3_FILIAL + VH3->VH3_CODMAR + VH3->VH3_CODPAR == xFilial("VH3") + VH6->VH6_CODMAR + VH2->VH2_CODPAR
		
		DbSelectArea("VH0")
		DbSetOrder(1)
		DbSeek( xFilial("VH0") + VH6->VH6_CODMAR + VH3->VH3_CODGRU )
		
		If VH0->(Found());
			.And. ( Empty(VH2->VH2_TAMSEG) .Or. Alltrim(Substr(cRecep,VH2->VH2_POSSEG,VH2->VH2_TAMSEG)) == Alltrim(VH0->VH0_SEGMEN) )
			
			cSegImp := VH0->VH0_SEGMEN
			Exit
			
		EndIf
		
		DbSelectArea("VH3")
		DbSkip()
		
	EndDo
	
	sRestArea(aArea)
	
ElseIf ( Empty(VH2->VH2_CONSEG) .And. !Empty(VH2->VH2_TAMSEG) )
	
	cSegImp := SubStr(cRecep,VH2->VH2_POSSEG,VH2->VH2_TAMSEG)
	
EndIf

Return( cSegImp )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ MenuDef  ³ Autor ³  Renata               ³ Data ³ 27/03/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Interpretacao arquvivos textos (tranmsissao/recepcao)      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Integracao                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MenuDef()
Local aRotina := { { STR0001   ,"axPesqui", 0 , 1},; //Pesquisar
{ STR0012  ,"FS_IMPARQ" , 0 , 4},; //Importar
{ STR0013  ,"CHKTXT()"  , 0 , 3 }} //Interpretar
Return aRotina
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_IA200FIºAutor  ³Fabio               º Data ³  03/14/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Filtra Browse inicial                                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_IA200FIL()

If !Empty(VH6->VH6_FILBRO)
	
	If !( &( Alltrim(VH6->VH6_FILBRO) ) )
		Return(.f.)
	EndIf
	
EndIf

Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FS_SU1   ºAutor  ³Fabio               º Data ³  02/22/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida Itens Substituidos antes da importacao              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_SU1()

Local aArea := {}
Local cMsg := "", cSalvaAlias := Alias()

aArea := sGetArea(aArea , "SB1")
aArea := sGetArea(aArea , "VE4")

&& Verifica se o arquivo CP ja foi importado
If !FS_VLDIMP("SU","substituicao","CP","cadastro de pecas")
	
	sRestArea(aArea)
	DbSelectArea(cSalvaAlias)
	
	Return(.f.)
	
EndIf

&& Valida se o item que sera substituido ja esta cadastrado no cadastro de produtos
DbSelectArea("VE4")
DbSetOrder(1)
DbSeek( xFilial("VE4") + VH0->VH0_CODMAR )

DbSelectArea("SB1")
DbSetOrder(7)
If !DbSeek( xFilial("SB1") + VE4->VE4_GRUITE + Substr(cRecep,12,8) )
	
	cMsg := STR0107 +" "+ VE4->VE4_GRUITE +" "+ Substr(cRecep,1,8) +" "+ STR0108+" " + VE4->VE4_GRUITE +" "+ Substr(cRecep,12,8) +" "+ STR0109  //O item #  nao sera substituido ja que o item #  nao esta cadastrado no cadastro de produto!
	MsgStop(cMsg,STR0110) //Atencao!
	
EndIf

sRestArea(aArea)
DbSelectArea(cSalvaAlias)

Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FS_TD1 ³ Autor ³  Renata               ³ Data   ³ 27/03/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida Cadastro de servico antes da importacao             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Integracao                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Function FS_TD1(lMostraMsg)

Default lMostraMsg := .t.

&& Verifica se o campo foi informado
If ( !FS_TTO(STR0111          ,Substr(cRecep,1,1),,"C",.t.,,lMostraMsg) ;     && Tipo de registro
	.Or. !FS_TTO(STR0112      ,Substr(cRecep,2,5),,"C",.t.,,lMostraMsg) ;     && Codigo do Servico
	.Or. !FS_TTO(STR0113              ,Substr(cRecep,7,3),,"C",.f.,,lMostraMsg) ;     && Adicional
	.Or. !FS_TTO(STR0114            ,Substr(cRecep,10,1),,"C",.f.,,lMostraMsg) ;    && Autorizacao
	.Or. !FS_TTO(STR0115        ,Substr(cRecep,11,35),,"C",.t.,,lMostraMsg) ;   && Descr Abreviada
	.Or. !FS_TTO(STR0116         ,Substr(cRecep,46,100),,"C",.t.,,lMostraMsg) )  && Descr Completa
	
	/*	If lMostraMsg
	Return(.t.)
	Else
	Return(.f.)
	EndIf
	*/
	Return(.f.)
	
EndIf

If !( UPPER(SUBSTR(CRECEP,1,1)) $ "IAE" )
	
	If lMostraMsg
		cMsg := STR0117+ Chr(13)+Chr(10);  									//Tipo de registro invalido!
		+STR0118+" "+Substr(cRecep,1,1)+ Chr(13)+Chr(10)  	//Tipo de registro.:
		cMsgLog += cMsg
		MsgStop(cMsg,STR0110) //Atencao!
		//			lMarcaTodos := .f.
		//			cMsgSeg     := cMsg
		Return(.f.)
	Else
		sRestArea(aArea)
		DbSelectArea(cSalvaAlias)
		Return(.f.)
	EndIf
	
EndIf

Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FS_TT1   ³ Autor ³  Renata               ³ Data ³ 27/03/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida TMO antes da importacao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Integracao                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_TT1(lMostraMsg,cSeg1,cSeg2)

Local cMsg := "", cSalvaAlias := Alias()

Default lMostraMsg := .t.
Default cSeg1 := "TT"
Default cSeg2 := "TD"

&& Verifica se o arquivo CP ja foi importado
If !FS_VLDIMP(cSeg1,"TMO",cSeg2,STR0119)  			//cadastro de servicos
	
	Return(.f.)
	
EndIf

&& Verifica se o campo foi informado
If ( !FS_TTO(STR0111         ,Substr(cRecep,1,1),,"C",.t.,,lMostraMsg) ;     	&& Tipo de registro
	.Or. !FS_TTO(STR0112      ,Substr(cRecep,2,5),,"C",.t.,,lMostraMsg) ;     	&& Codigo do Servico
	.Or. !FS_TTO(STR0113      ,Substr(cRecep,7,3),,"C",.f.,,lMostraMsg) ;     	&& Adicional
	.Or. !FS_TTO(STR0120      ,Substr(cRecep,10,5),,"N",.t.,,lMostraMsg) ;    	&& Controle
	.Or. !FS_TTO(STR0121      ,Substr(cRecep,15,6),,"C",.t.,,lMostraMsg) ;    	&& Aplicacao
	.Or. !FS_TTO(STR0122      ,Substr(cRecep,21,6),,"C",.f.,,lMostraMsg) ;    	&& Modelo de engenharia
	.Or. !FS_TTO(STR0123      ,Substr(cRecep,27,80),,"C",.f.,,lMostraMsg) ;   	&& Detalhamento da engenharia
	.Or. !FS_TTO(STR0124      ,Substr(cRecep,107,4),,"N",.t.,,lMostraMsg) ;   	&& tempo atual
	.Or. !FS_TTO(STR0125      ,Substr(cRecep,111,4),,"N",.f.,,lMostraMsg) )   	&& Tempo anterior
	
	/*	If lMostraMsg
	Return(.t.)
	Else
	Return(.f.)
	EndIf
	*/
	Return(.f.)
	
EndIf

&& valida detalhe de engenharia
If !Empty(Substr(cRecep,27,3))
	DbSelectArea("VJ6")
	DbSetOrder(1)
	If !DbSeek( xFilial("VJ6") + Substr(cRecep,27,3) )
		
		cMsg := STR0126+" "+Substr(cRecep,27,3)+" "+ STR0127+ Chr(13)+Chr(10)  //O detalhe de Engenharia  # nao esta cadastrado!
		cMsgLog += cMsg
		//		MsgStop(cMsg,STR0110 //Atencao!
		
	EndIf
EndIf

&& valida se o servico esta cadastrado
If !Empty(Substr(cRecep,2,5))
	DbSelectArea("VO6")
	DbSetOrder(2)
	If !DbSeek( xFilial("VO6") + VE4->VE4_PREFAB + Substr(cRecep,2,5) )
		
		If lMostraMsg
			cMsg := STR0128+" "+Substr(cRecep,2,5)+" "+ STR0127+ Chr(13)+Chr(10) //O servico # nao esta cadastrado
			cMsgLog += cMsg
			//			MsgStop(cMsg,STR0110) //Atencao!
			Return(.f.)
		Else
			sRestArea(aArea)
			DbSelectArea(cSalvaAlias)
			Return(.f.)
		EndIf
		
	EndIf
EndIf

&& valida se o adicional exite
If !Empty(Substr(cRecep,7,3))
	DbSelectArea("VJ8")
	DbSetOrder(1)
	If !DbSeek( xFilial("VJ8") + VE4->VE4_PREFAB + Substr(cRecep,7,3) )
		
		cMsg := STR0129+" "+Substr(cRecep,7,3)+" "+ STR0127+ Chr(13)+Chr(10)  // O adicional ## nao esta cadastrado
		cMsgLog += cMsg
		
	EndIf
EndIf

If !( UPPER(SUBSTR(CRECEP,1,1)) $ "IAE" )
	
	If lMostraMsg
		cMsg := STR0117+ Chr(13)+Chr(10);  //Tipo de registro invalido!
		+STR0118+" "+Substr(cRecep,1,1)+ Chr(13)+Chr(10)  //Tipo de registro.:
		cMsgLog += cMsg
		MsgStop(cMsg,STR0110)//Atencao!
		//		lMarcaTodos := .f.
		//		cMsgSeg     := cMsg
		Return(.f.)
	Else
		sRestArea(aArea)
		DbSelectArea(cSalvaAlias)
		Return(.f.)
	EndIf
	
EndIf

DbSelectArea(cSalvaAlias)

Return(.t.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FS_SM1   ³ Autor ³  Renata               ³ Data ³ 27/03/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida MARCAS E MODELOS SIGA antes da importacao           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Integracao                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
&& 
Function FS_SM1()

Local aArea := {}
Local cMsg := "", cSalvaAlias := Alias()

&& Verifica se o campo foi informado
If ( !FS_TTO(STR0130              ,Substr(cRecep,2,4),,"N",.t.,.f.) ;     && Codigo da marca
	.Or. !FS_TTO(STR0131           ,Substr(cRecep,6,35),,"C",.t.,.f.) ;    && Descricao da marca
	.Or. !FS_TTO(STR0132           ,Substr(cRecep,41,4),,"N",.t.,.f.) ;    && Codigo do modelo
	.Or. !FS_TTO(STR0133           ,Substr(cRecep,45,35),,"C",.t.,.f.) )   && Descricao do modelo
	
	Return(.f.)
	
EndIf

aArea := sGetArea(aArea , "VJ7")

&& valida modelo de engenharia
If !Empty(Substr(cRecep,2,4)) .And. !Empty(Substr(cRecep,41,4))
	
	DbSelectArea("VJ7")
	DbSetOrder(1)
	If DbSeek( xFilial("VJ7") + Substr(cRecep,2,4) + Substr(cRecep,41,4) )
		
		cMsg := ""
		If VJ7->VJ7_DESMAR # Substr(cRecep,6,35)
			cMsg += STR0134+" "+VJ7->VJ7_DESMAR    +Chr(13)+Chr(10)  //Marca antiga.:
			cMsg += STR0135+" "+Substr(cRecep,6,35)+Chr(13)+Chr(10)  //Marca nova...:
		EndIf
		If VJ7->VJ7_DESMOD # Substr(cRecep,45,35)
			cMsg += STR0137+" "+VJ7->VJ7_DESMOD    +Chr(13)+Chr(10)  //Modelo antigo:
			cMsg += STR0138+" "+Substr(cRecep,45,35)+Chr(13)+Chr(10) //Modelo novo..:
		EndIf
		
		If !Empty(cMsg)
			cMsg := STR0136+" "+Chr(13)+Chr(10)+cMsg   //Descricao diferente da ja cadastrada!
			MsgStop(cMsg,STR0110) //Atencao!
		EndIf
		
	EndIf
	//	MsgStop(If(FOUND(),".T.",".F.")+xFilial("VJ7") + Substr(cRecep,2,4) + Substr(cRecep,41,4),"Atencao")
EndIf

sRestArea(aArea)
DbSelectArea(cSalvaAlias)

Return(.t.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FS_R11   ³ Autor ³  Renata               ³ Data ³ 27/03/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida Pedido automatico R1/R2 antes da importacao         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Integracao                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
&& Valida Pedido automatico R1/R2 antes da importacao
Function FS_R11()

Local aArea := {}
Local cMsg := "", cSalvaAlias := Alias()

&& Verifica se o campo foi informado
If ( !FS_TTO(STR0139              ,Substr(cRecep,1,8),,"C",.t.,.f.) ;     && Codigo da peca
	.Or. !FS_TTO(STR0140           ,Substr(cRecep,12,6),,"C",.t.,.f.) ;    && Nro pedido compra
	.Or. !FS_TTO(STR0141           ,Substr(cRecep,18,1),,"C",.t.,.f.) ;    && Ide Valor Quantidade
	.Or. !FS_TTO(STR0142           ,Substr(cRecep,19,7),,"N",.t.,.f.) )    && Quantidade
	
	Return(.f.)
	
EndIf

aArea := sGetArea(aArea , "SB1")

&& valida se a peca esta cadastrada
If !Empty(Substr(cRecep,1,8))
	DbSelectArea("SB1")
	DbSetOrder(7)
	If !DbSeek( xFilial("SB1") + VE4->VE4_GRUITE + Substr(cRecep,1,8) )
		
		If lMostraMsg
			cMsg := STR0107+" "+ Substr(cRecep,1,8)+" "+STR0127+ Chr(13)+Chr(10)  //O item #nao esta cadastrado!
			cMsgLog += cMsg
			MsgStop(cMsg,STR0110) //Atencao!
			lMarcaTodos := .f.
			cMsgSeg     := cMsg
			Return(.f.)
		Else
			sRestArea(aArea)
			DbSelectArea(cSalvaAlias)
			Return(.f.)
		EndIf
		
	EndIf
EndIf

&& verifica se veio o sinal + ou -
If !( Upper(Substr(cRecep,18,1)) $ "+-" )
	
	If lMostraMsg
		cMsg := STR0143+ Chr(13)+Chr(10);  									//Identificador de Valor Quantidade invalido!
		+STR0144+" "+Substr(cRecep,18,1)+ Chr(13)+Chr(10)  //Identificador Valor Quantidade.:
		cMsgLog += cMsg
		MsgStop(cMsg,STR0110) //Atencao!
		lMarcaTodos := .f.
		cMsgSeg     := cMsg
		Return(.f.)
	Else
		sRestArea(aArea)
		DbSelectArea(cSalvaAlias)
		Return(.f.)
	EndIf
	
EndIf

sRestArea(aArea)
DbSelectArea(cSalvaAlias)

Return(.t.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FS_AR1   ³ Autor ³  Renata               ³ Data ³ 27/03/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o campo foi informado                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Integracao                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_AR1()
If ( !FS_TTO(STR0145          ,Substr(cRecep,1,6),,"N",.t.,.f.) ;     	&& Numero da NF
	.Or. !FS_TTO(STR0146       ,Substr(cRecep,7,8),,"N",.t.,.f.) ;   		&& data envio
	.Or. !FS_TTO(STR0147       ,Substr(cRecep,15,6),,"N",.t.,.f.) ;   	&& Hora envio
	.Or. !FS_TTO(STR0148       ,Substr(cRecep,21,17),17,"C",.t.,.f.) ;   && Chassi
	.Or. !FS_TTO(STR0149       ,Substr(cRecep,38,2),,"C",.f.,.f.) ;      && Codigo do erro
	.Or. !FS_TTO(STR0150       ,Substr(cRecep,40,80),,"C",.f.,.f.) )   	&& Mensagem
	
	Return(.f.)
	
EndIf

Return(.t.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OFIIA200 ³ Autor ³  Renata               ³ Data ³ 27/03/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida retorno de veiculos antes da importacao             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Integracao                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_PV1(lMostraMsg)

Local aArea := {}, nOpcional := 98
Local cMsg := "", cSalvaAlias := Alias()

Default lMostraMsg := .t.

&& Verifica se o campo foi informado
If ( !FS_TTO(STR0151         ,Substr(cRecep,1,7),,"C",.t.,,lMostraMsg) ;     && Cod Pedido
	.Or. !FS_TTO(STR0152       ,Substr(cRecep,8,2),,"N",.t.,,lMostraMsg) ;   && Tipo Pedido
	.Or. !FS_TTO(STR0153        ,Substr(cRecep,10,3),,"N",.f.,,lMostraMsg) ;   && Prioridade
	.Or. !FS_TTO(STR0154    ,Substr(cRecep,13,8),,"C",.f.,,lMostraMsg) ;   && Ordem Producao
	.Or. !FS_TTO(STR0155            ,Substr(cRecep,21,6),,"C",.t.,,lMostraMsg) ;   && Modelo
	.Or. !FS_TTO(STR0148            ,Substr(cRecep,27,17),,"C",.f.,,lMostraMsg) ;   && Chassi
	.Or. !FS_TTO(STR0156            ,Substr(cRecep,44,10),,"C",.f.,,lMostraMsg) ;   && Cabina
	.Or. !FS_TTO(STR0157            ,Substr(cRecep,54,10),,"C",.f.,,lMostraMsg) ;   && Cambio
	.Or. !FS_TTO(STR0158       ,Substr(cRecep,64,20),,"C",.f.,,lMostraMsg) ;   && Diferencial
	.Or. !FS_TTO(STR0159             ,Substr(cRecep,84,10),,"C",.f.,,lMostraMsg) ;   && Motor
	.Or. !FS_TTO(STR0160       ,Substr(cRecep,94,2),,"N",.t.,,lMostraMsg) ;    && Cor Externa
	.Or. !FS_TTO(STR0161      ,Substr(cRecep,96,2),,"N",.t.,,lMostraMsg) ;    && Cor Interna
	.Or. !FS_TTO(STR0162+"1"        ,Substr(cRecep,98,3),,"C",.f.,,lMostraMsg) ;   && Opcionais1
	.Or. !FS_TTO(STR0162+"2"        ,Substr(cRecep,101,3),,"C",.f.,,lMostraMsg) ;   && Opcionais2
	.Or. !FS_TTO(STR0162+"3"        ,Substr(cRecep,104,3),,"C",.f.,,lMostraMsg) ;   && Opcionais3
	.Or. !FS_TTO(STR0162+"4"        ,Substr(cRecep,107,3),,"C",.f.,,lMostraMsg) ;   && Opcionais4
	.Or. !FS_TTO(STR0162+"5"        ,Substr(cRecep,110,3),,"C",.f.,,lMostraMsg) ;   && Opcionais5
	.Or. !FS_TTO(STR0162+"6"        ,Substr(cRecep,113,3),,"C",.f.,,lMostraMsg) ;   && Opcionais6
	.Or. !FS_TTO(STR0162+"7"        ,Substr(cRecep,116,3),,"C",.f.,,lMostraMsg) ;   && Opcionais7
	.Or. !FS_TTO(STR0162+"8"        ,Substr(cRecep,119,3),,"C",.f.,,lMostraMsg) ;   && Opcionais8
	.Or. !FS_TTO(STR0162+"9"        ,Substr(cRecep,122,3),,"C",.f.,,lMostraMsg) ;   && Opcionais9
	.Or. !FS_TTO(STR0162+"10"       ,Substr(cRecep,125,3),,"C",.f.,,lMostraMsg) ;   && Opcionais10
	.Or. !FS_TTO(STR0162+"11"       ,Substr(cRecep,128,3),,"C",.f.,,lMostraMsg) ;   && Opcionais11
	.Or. !FS_TTO(STR0162+"12"       ,Substr(cRecep,131,3),,"C",.f.,,lMostraMsg) ;   && Opcionais12
	.Or. !FS_TTO(STR0162+"13"       ,Substr(cRecep,134,3),,"C",.f.,,lMostraMsg) ;   && Opcionais13
	.Or. !FS_TTO(STR0162+"14"       ,Substr(cRecep,137,3),,"C",.f.,,lMostraMsg) ;   && Opcionais14
	.Or. !FS_TTO(STR0162+"15"       ,Substr(cRecep,140,3),,"C",.f.,,lMostraMsg) ;   && Opcionais15
	.Or. !FS_TTO(STR0162+"16"       ,Substr(cRecep,143,3),,"C",.f.,,lMostraMsg) ;   && Opcionais16
	.Or. !FS_TTO(STR0162+"17"       ,Substr(cRecep,146,3),,"C",.f.,,lMostraMsg) ;   && Opcionais17
	.Or. !FS_TTO(STR0162+"18"       ,Substr(cRecep,149,3),,"C",.f.,,lMostraMsg) ;   && Opcionais18
	.Or. !FS_TTO(STR0162+"19"       ,Substr(cRecep,152,3),,"C",.f.,,lMostraMsg) ;   && Opcionais19
	.Or. !FS_TTO(STR0162+"20"       ,Substr(cRecep,155,3),,"C",.f.,,lMostraMsg) ;   && Opcionais20
	.Or. !FS_TTO(STR0162+"21"       ,Substr(cRecep,158,3),,"C",.f.,,lMostraMsg) ;   && Opcionais21
	.Or. !FS_TTO(STR0162+"22"       ,Substr(cRecep,161,3),,"C",.f.,,lMostraMsg) ;   && Opcionais22
	.Or. !FS_TTO(STR0162+"23"       ,Substr(cRecep,164,3),,"C",.f.,,lMostraMsg) ;   && Opcionais23
	.Or. !FS_TTO(STR0162+"24"       ,Substr(cRecep,167,3),,"C",.f.,,lMostraMsg) ;   && Opcionais24
	.Or. !FS_TTO(STR0163         ,Substr(cRecep,170,8),,"N",.t.,,lMostraMsg) ;   && Dt pedido
	.Or. !FS_TTO(STR0164      ,Substr(cRecep,178,8),,"N",.f.,,lMostraMsg) ;   && Dt Provavel
	.Or. !FS_TTO(STR0165     ,Substr(cRecep,186,8),,"N",.f.,,lMostraMsg) ;   && Dt Programada
	.Or. !FS_TTO(STR0166      ,Substr(cRecep,194,8),,"N",.f.,,lMostraMsg) ;   && Dt Liberacao
	.Or. !FS_TTO(STR0167    ,Substr(cRecep,202,8),,"N",.f.,,lMostraMsg) ;   && Dt Faturamento
	.Or. !FS_TTO(STR0168      ,Substr(cRecep,210,8),,"N",.f.,,lMostraMsg) ;   && Dt Funilaria
	.Or. !FS_TTO(STR0169       ,Substr(cRecep,218,8),,"N",.f.,,lMostraMsg) ;   && Dt Montagem
	.Or. !FS_TTO(STR0170       ,Substr(cRecep,226,6),,"N",.f.,,lMostraMsg) ;   && Nota Fiscal
	.Or. !FS_TTO(STR0171         ,Substr(cRecep,232,10),,"C",.f.,,lMostraMsg) )  && Cod chave
	
	DbSelectArea(cSalvaAlias)
	If lMostraMsg
		Return(.t.)
	Else
		Return(.f.)
	EndIf
	
EndIf

aArea := sGetArea(aArea , "VJ1")
aArea := sGetArea(aArea , "VV2")
aArea := sGetArea(aArea , "VVM")

DbSelectArea("VJ1")
DbSetOrder(1)
If DbSeek( xFilial("VJ1") + VH0->VH0_CODMAR + Substr(cRecep,1,7) ) .And. Alltrim(VJ1->VJ1_MODVEI) # Alltrim(Substr(cRecep,21,6))
	
	If lMostraMsg
		cMsg := STR0172+" " + Substr(cRecep,1,7)+" "+STR0173+" "+Alltrim(VJ1->VJ1_MODVEI)+" "+STR0174+" "+Alltrim(Substr(cRecep,21,6))+"!"+Chr(13)+Chr(10) //O pedido # ja foi importado para o modelo # e sera alterado para o modelo
		cMsgLog += cMsg
		//		MsgStop(cMsg,STR0110) //Atencao!
	Else
		//		sRestArea(aArea)
		//		DbSelectArea(cSalvaAlias)
		//		Return(.f.)
	EndIf
	
EndIf

&& Valida o Modelo
DbSelectArea("VV2")
DbSetOrder(1)
If !DbSeek( xFilial("VV2") + VH0->VH0_CODMAR + Substr(cRecep,21,6) )
	
	If lMostraMsg
		cMsg := STR0155 +" " + Substr(cRecep,21,6) +" "+ STR0175 +Chr(13)+Chr(10) //Modelo # nao cadastrado
		cMsgLog += cMsg
		//		MsgStop(cMsg,STR0110) Atencao!
		//	lMarcaTodos := .f.
		//	cMsgSeg     := cMsg
		//	Return(.f.)
	Else
		//		sRestArea(aArea)
		//		DbSelectArea(cSalvaAlias)
		//		Return(.f.)
	EndIf
	
EndIf

&& Valida o Modelo+opcional
For nOpcional := 98 to 169 Step 3
	If Empty(Substr(cRecep,nOpcional,3))
		Exit
	EndIf
	DbSelectArea("VVM")
	DbSetOrder(1)
	If !DbSeek( xFilial("VVM") + VH0->VH0_CODMAR + Substr(cRecep,21,6) + Space(24) + VV2->VV2_SEGMOD + Substr(cRecep,nOpcional,3) )
		
		If lMostraMsg
			cMsg := STR0176+" "+ Substr(cRecep,nOpcional,3) +" "+ STR0177 +" "+ Substr(cRecep,21,6) +"!"+Chr(13)+Chr(10)//O opcional # nao esta cadastrado para o modelo
			cMsgLog += cMsg
			//			MsgStop(cMsg,STR0110) Atencao!
			//		lMarcaTodos := .f.
			//		cMsgSeg     := cMsg
			//		Return(.f.)
		Else
			//			sRestArea(aArea)
			//			DbSelectArea(cSalvaAlias)
			//			Return(.f.)
		EndIf
		
	EndIf
Next

sRestArea(aArea)
DbSelectArea(cSalvaAlias)

Return(.t.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OFIIA200 ³ Autor ³  Renata               ³ Data ³ 27/03/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida NF de entrada antes da importacao                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Integracao                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static nQtdIT := 0, nQtdNF := 0
Function FS_NP1()

Local cSalvaAlias := Alias()

&& Verifica se o campo foi informado
If Substr(cRecep,1,1) == "C"
	
	If ( !FS_TTO(STR0170         ,Substr(cRecep,2,7),,"C",.t.,.f.) ;     && Nota Fiscal
		.Or. !FS_TTO(STR0178      ,Substr(cRecep,9,4),,"C",.t.,.f.) ;    && Serie
		.Or. !FS_TTO(STR0179      ,Substr(cRecep,13,8),,"N",.t.,.f.) ;   && Dt Emissao
		.Or. !FS_TTO(STR0180      ,Substr(cRecep,21,13),,"N",.t.,.f.) ;   && Valor do produto
		.Or. !FS_TTO(STR0181      ,Substr(cRecep,34,13),,"N",.t.,.f.) ;   && Base ICMS
		.Or. !FS_TTO(STR0182      ,Substr(cRecep,47,13),,"N",.t.,.f.) ;   && Valor ICMS
		.Or. !FS_TTO(STR0183      ,Substr(cRecep,60,13),,"N",.f.,.f.) ;   && Valor IPI
		.Or. !FS_TTO(STR0184      ,Substr(cRecep,73,5),,"N",.t.,.f.) ;    && Total de Itens
		.Or. !FS_TTO(STR0185      ,Substr(cRecep,78,13),,"N",.f.,.f.) )   && Vlr desc NF
		
		DbSelectArea(cSalvaAlias)
		Return(.f.)
		
	EndIf
	
	nQtdNF := Val(Substr(cRecep,73,5))
	nQtdIT := 0
EndIf

If Substr(cRecep,1,1) == "I"
	
	If ( !FS_TTO(STR0170         ,Substr(cRecep,2,7),,"C",.t.,.f.) ;     && Nota Fiscal
		.Or. !FS_TTO(STR0178      ,Substr(cRecep,9,4),,"C",.t.,.f.) ;    	&& Serie
		.Or. !FS_TTO(STR0186      ,Substr(cRecep,13,8),,"C",.t.,.f.) ;   	&& Cod Item
		.Or. !FS_TTO(STR0187      ,Substr(cRecep,24,7),,"C",.t.,.t.) ;   	&& Pedido
		.Or. !FS_TTO(STR0188      ,Substr(cRecep,31,5),,"N",.t.,.f.) ;   	&& Quantidade
		.Or. !FS_TTO(STR0189      ,Substr(cRecep,36,13),,"N",.t.,.f.) ;   && Valor
		.Or. !FS_TTO(STR0183      ,Substr(cRecep,49,11),,"N",.f.,.f.) ;   && Valor IPI
		.Or. !FS_TTO(STR0190      ,Substr(cRecep,60,11),,"C",.f.,.f.) ;   && Item Subst
		.Or. !FS_TTO(STR0191      ,Substr(cRecep,71,10),,"C",.f.,.f.) )   && Caixa
		
		DbSelectArea(cSalvaAlias)
		Return(.f.)
		
	EndIf
	
	nQtdIT += 1
	
	lValidTodos := .t.
	cMsgSeg     := ""
	If nQtdIT # nQtdNF
		cMsgSeg     := STR0192 // Total de itens da NF nao e igual a quantidade de itens!
		Return(.f.)
	EndIf
	
EndIf

Return(.t.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OFIIA200 ³ Autor ³  Renata               ³ Data ³ 27/03/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida NF de Veiculos Novos antes da importacao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Integracao                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_NV1(lMostraMsg)

Local aArea := {}, nOpcional := 98
Local cMsg := "", cSalvaAlias := Alias()

Default lMostraMsg := .t.

&& Verifica se o campo foi informado
If ( !FS_TTO(STR0145         			,Substr(cRecep,1,6),,"N",.t.,,lMostraMsg) ;     && Numero da NF
	.Or. !FS_TTO(STR0178             ,Substr(cRecep,7,1),,"N",.t.,,lMostraMsg) ;     && Serie
	.Or. !FS_TTO(STR0193           	,Substr(cRecep,8,2),,"C",.t.,,lMostraMsg) ;     && Fabrica
	.Or. !FS_TTO(STR0179        		,Substr(cRecep,10,8),,"N",.t.,,lMostraMsg) ;    && Dt Emissao
	.Or. !FS_TTO(STR0194             ,Substr(cRecep,18,14),,"N",.t.,,lMostraMsg) ;   && CNPJ
	.Or. !FS_TTO(STR0187            	,Substr(cRecep,32,7),,"C",.t.,,lMostraMsg) ;    && Pedido
	.Or. !FS_TTO(STR0155            	,Substr(cRecep,39,6),,"C",.t.,,lMostraMsg) ;    && Modelo
	.Or. !FS_TTO(STR0195        		,Substr(cRecep,45,2),,"N",.f.,,lMostraMsg) ;    && Ano Modelo
	.Or. !FS_TTO(STR0196    			,Substr(cRecep,47,2),,"N",.f.,,lMostraMsg) ;    && Ano Fabricacao
	.Or. !FS_TTO(STR0148            	,Substr(cRecep,49,17),17,"C",.t.,,lMostraMsg) ; && Chassi
	.Or. !FS_TTO(STR0156            	,Substr(cRecep,66,10),,"C",.f.,,lMostraMsg) ;   && Cabina
	.Or. !FS_TTO(STR0157            	,Substr(cRecep,76,10),,"C",.t.,,lMostraMsg) ;   && Cambio
	.Or. !FS_TTO(STR0158       		,Substr(cRecep,86,20),,"C",.f.,,lMostraMsg) ;   && Diferencial
	.Or. !FS_TTO(STR0159             ,Substr(cRecep,106,10),,"C",.t.,,lMostraMsg) ;  && Motor
	.Or. !FS_TTO(STR0160       		,Substr(cRecep,116,48),,"C",.t.,,lMostraMsg) ;  && Cor Externa
	.Or. !FS_TTO(STR0161      			,Substr(cRecep,164,48),,"C",.t.,,lMostraMsg) ;  && Cor Interna
	.Or. !FS_TTO(STR0162+"1"        	,Substr(cRecep,212,3),,"C",.f.,,lMostraMsg) ;   && Opcionais1
	.Or. !FS_TTO(STR0162+"2"        	,Substr(cRecep,215,3),,"C",.f.,,lMostraMsg) ;   && Opcionais2
	.Or. !FS_TTO(STR0162+"3"        	,Substr(cRecep,218,3),,"C",.f.,,lMostraMsg) ;   && Opcionais3
	.Or. !FS_TTO(STR0162+"4"        	,Substr(cRecep,221,3),,"C",.f.,,lMostraMsg) ;   && Opcionais4
	.Or. !FS_TTO(STR0162+"5"        	,Substr(cRecep,224,3),,"C",.f.,,lMostraMsg) ;   && Opcionais5
	.Or. !FS_TTO(STR0162+"6"        	,Substr(cRecep,227,3),,"C",.f.,,lMostraMsg) ;   && Opcionais6
	.Or. !FS_TTO(STR0162+"7"        	,Substr(cRecep,230,3),,"C",.f.,,lMostraMsg) ;   && Opcionais7
	.Or. !FS_TTO(STR0162+"8"        	,Substr(cRecep,233,3),,"C",.f.,,lMostraMsg) ;   && Opcionais8
	.Or. !FS_TTO(STR0162+"9"        	,Substr(cRecep,236,3),,"C",.f.,,lMostraMsg) ;   && Opcionais9
	.Or. !FS_TTO(STR0162+"10"       	,Substr(cRecep,239,3),,"C",.f.,,lMostraMsg) ;   && Opcionais10
	.Or. !FS_TTO(STR0162+"11"       	,Substr(cRecep,242,3),,"C",.f.,,lMostraMsg) ;   && Opcionais11
	.Or. !FS_TTO(STR0162+"12"       	,Substr(cRecep,245,3),,"C",.f.,,lMostraMsg) ;   && Opcionais12
	.Or. !FS_TTO(STR0162+"13"       	,Substr(cRecep,248,3),,"C",.f.,,lMostraMsg) ;   && Opcionais13
	.Or. !FS_TTO(STR0162+"14"       	,Substr(cRecep,251,3),,"C",.f.,,lMostraMsg) ;   && Opcionais14
	.Or. !FS_TTO(STR0162+"15"       	,Substr(cRecep,254,3),,"C",.f.,,lMostraMsg) ;   && Opcionais15
	.Or. !FS_TTO(STR0162+"16"       	,Substr(cRecep,257,3),,"C",.f.,,lMostraMsg) ;   && Opcionais16
	.Or. !FS_TTO(STR0162+"17"       	,Substr(cRecep,260,3),,"C",.f.,,lMostraMsg) ;   && Opcionais17
	.Or. !FS_TTO(STR0162+"18"       	,Substr(cRecep,263,3),,"C",.f.,,lMostraMsg) ;   && Opcionais18
	.Or. !FS_TTO(STR0162+"19"       	,Substr(cRecep,266,3),,"C",.f.,,lMostraMsg) ;   && Opcionais19
	.Or. !FS_TTO(STR0162+"20"       	,Substr(cRecep,269,3),,"C",.f.,,lMostraMsg) ;   && Opcionais20
	.Or. !FS_TTO(STR0162+"21"       	,Substr(cRecep,272,3),,"C",.f.,,lMostraMsg) ;   && Opcionais21
	.Or. !FS_TTO(STR0162+"22"       	,Substr(cRecep,275,3),,"C",.f.,,lMostraMsg) ;   && Opcionais22
	.Or. !FS_TTO(STR0162+"23"       	,Substr(cRecep,278,3),,"C",.f.,,lMostraMsg) ;   && Opcionais23
	.Or. !FS_TTO(STR0162+"24"      	,Substr(cRecep,281,3),,"C",.f.,,lMostraMsg) ;   && Opcionais24
	.Or. !FS_TTO(STR0171         		,Substr(cRecep,284,10),,"C",.f.,,lMostraMsg) ;  && Cod Chave
	.Or. !FS_TTO(STR0197  				,Substr(cRecep,294,13),,"N",.t.,,lMostraMsg) ;  && Valor da mercadoria
	.Or. !FS_TTO(STR0181         		,Substr(cRecep,307,13),,"N",.t.,,lMostraMsg) ;  && Base ICMS
	.Or. !FS_TTO(STR0198            	,Substr(cRecep,320,5),,"N",.f.,,lMostraMsg) ;   && % ICMS
	.Or. !FS_TTO(STR0199             ,Substr(cRecep,325,13),,"N",.f.,,lMostraMsg) ;  && ICMS
	.Or. !FS_TTO(STR0200             ,Substr(cRecep,338,5),,"N",.f.,,lMostraMsg) ;   && % IPI
	.Or. !FS_TTO(STR0201             ,Substr(cRecep,343,13),,"N",.f.,,lMostraMsg) ;  && IPI
	.Or. !FS_TTO(STR0202      			,Substr(cRecep,356,13),,"N",.f.,,lMostraMsg) ;  && Base ICMS-ST
	.Or. !FS_TTO(STR0203           	,Substr(cRecep,369,13),,"N",.f.,,lMostraMsg) ;  && ICMS-ST
	.Or. !FS_TTO(STR0204       		,Substr(cRecep,395,13),,"N",.t.,,lMostraMsg) ;  && Total da NF
	.Or. !FS_TTO(STR0205    			,Substr(cRecep,408,13),,"N",.f.,,lMostraMsg) ;  && Desconto
	.Or. !FS_TTO(STR0206       		,Substr(cRecep,421,13),,"N",.f.,,lMostraMsg) ;  && Base PIS-ST
	.Or. !FS_TTO(STR0207            	,Substr(cRecep,434,13),,"N",.f.,,lMostraMsg) ;  && PIS-ST
	.Or. !FS_TTO(STR0208    			,Substr(cRecep,447,13),,"N",.f.,,lMostraMsg) ;  && Base COFINS-ST
	.Or. !FS_TTO(STR0209         		,Substr(cRecep,460,13),,"N",.f.,,lMostraMsg) ;  && COFINS-ST
	.Or. !FS_TTO(STR0210         		,Substr(cRecep,473,3),,"C",.t.,,lMostraMsg) ;   && Cond pagto
	.Or. !FS_TTO(STR0133      			,Substr(cRecep,476,400),,"C",.t.,,lMostraMsg) ; && Descr Modelo
	.Or. !FS_TTO(STR0211       		,Substr(cRecep,876,1),,"C",.f.,,lMostraMsg) )   && Tipo de plano
	//	.Or. !FS_TTO(STR0212            	,Substr(cRecep,382,13),,"N",.t.,,lMostraMsg) ;  && Seguro
	
	If lMostraMsg
		Return(.t.)
	Else
		Return(.f.)
	EndIf
	
EndIf

&& Valida o conteudo da serie
If Substr(cRecep,7,1) # "3"
	
	If lMostraMsg
		cMsg := STR0213+ Chr(13)+Chr(10);                //Serie invalida!
		+STR0214+" "+Substr(cRecep,1,6)+ Chr(13)+Chr(10);  //NF....:
		+STR0215+" "+Substr(cRecep,7,1)+ Chr(13)+Chr(10)   //Serie.:
		cMsgLog += cMsg
		MsgStop(cMsg,STR0110) //Atencao!
		//			lMarcaTodos := .f.
		//			cMsgSeg     := cMsg
		//			Return(.f.)
	Else
		sRestArea(aArea)
		DbSelectArea(cSalvaAlias)
		Return(.f.)
	EndIf
	
EndIf

&& Valida o conteudo do tipo de plano
If !( Upper(Substr(cRecep,876,1)) $ "CVF" )
	
	If lMostraMsg
		cMsg := STR0216+" "+ Chr(13)+Chr(10);                //Tipo de plano invalido!
		+STR0217+" "+Substr(cRecep,876,1)+ Chr(13)+Chr(10) //Tipo de plano.:
		cMsgLog += cMsg
		MsgStop(cMsg,STR0110) //Atencao!
		//			lMarcaTodos := .f.
		//			cMsgSeg     := cMsg
		//			Return(.f.)
	Else
		//		sRestArea(aArea)
		//		DbSelectArea(cSalvaAlias)
		//		Return(.f.)
	EndIf
	
EndIf

aArea := sGetArea(aArea , "VV2")
aArea := sGetArea(aArea , "VVM")

&& Valida o Modelo+opcional
DbSelectArea("VV2")
DbSetOrder(1)
DbSeek( xFilial("VV2") + VH0->VH0_CODMAR + Substr(cRecep,39,6) )
For nOpcional := 212 to 283 Step 3
	If Empty(Substr(cRecep,nOpcional,3))
		Exit
	EndIf
	DbSelectArea("VVM")
	DbSetOrder(1)
	If !DbSeek( xFilial("VVM") + VH0->VH0_CODMAR + Substr(cRecep,39,6) + Space(24) + VV2->VV2_SEGMOD + Substr(cRecep,nOpcional,3) )
		
		If lMostraMsg
			cMsg := STR0176 +" " + Substr(cRecep,nOpcional,3) +" "+ STR0177 +" "+Substr(cRecep,39,6) +"!"+Chr(13)+Chr(10)//O opcional # nao esta cadastrado para o modelo
			cMsgLog += cMsg
			//			MsgStop(cMsg,STR0110) //Atencao!
			//		lMarcaTodos := .f.
			//		cMsgSeg     := cMsg
			//		Return(.f.)
		Else
			//			sRestArea(aArea)
			//			DbSelectArea(cSalvaAlias)
			//			Return(.f.)
		EndIf
		
	EndIf
Next

sRestArea(aArea)
DbSelectArea(cSalvaAlias)

Return(.t.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OFIIA200 ³ Autor ³  Renata               ³ Data ³ 27/03/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida Vendas entre concessionarias antes da exportar      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Integracao                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_DD1()

Local cSalvaAlias := Alias()

//SF2->F2_EMISSAO==DDATABASE.AND.FG_SEEK("VVK","POSICIONE('SA1',1,XFILIAL('SA1')+SF2->(F2_CLIENTE+F2_LOJA))",2,.F.)

DbSelectArea("SF2")
DbSetOrder(1)
DbSeek( xFilial("SF2") + SD2->D2_DOC + SD2->D2_SERIE )

&& Envia somento NF do dia
If SF2->F2_EMISSAO # DDATABASE
	Return(.f.)
EndIf

&& Verifica se o TES nao e de transferencia
If SF4->(FieldPos("F4_OPEMOV")) # 0
	DbSelectArea("SF4")
	DbSetOrder(1)
	If !DbSeek( xFilial("SF4") + SD2->D2_TES ) .Or. Alltrim(SF4->F4_OPEMOV) # "05"  && Venda
		DbSelectArea(cSalvaAlias)
		Return(.f.)
	EndIf
EndIf

&& Verifica se o cliente e outra concessionaria
DbSelectArea("SA1")
DbSetOrder(1)
If !DbSeek( xFilial("SA1") + SF2->F2_CLIENTE + SF2->F2_LOJA )
	DbSelectArea(cSalvaAlias)
	Return(.f.)
EndIf


DbSelectArea("VVK")
DbSetOrder(2)
If !DbSeek( xFilial("VVK") + SA1->A1_CGC )
	DbSelectArea(cSalvaAlias)
	Return(.f.)
EndIf

&& Se o campo DN estiver vazio abre tela para digitacao
If Empty(VVK->VVK_CODCON)
	
	If !MsgYesNo(STR0218,STR0110) //Concessionaria sem o DN informado! Deseja informar o DN? # Atencao
		
		DbSelectArea(cSalvaAlias)
		Return(.f.)
		
	EndIf
	
	aRotOld := aClone(aRotina)
	aCampos := {}
	aRotina := { { STR0001   ,"AxPesqui", 0 , 1} ,;  && Pesquisar //"Pesquisar"
	{ STR0219 ,"OA720V", 0 , 2}    ,;  && Visualizar //"Visualizar"
	{ STR0080    ,"OA720I", 0 , 3}    ,;  && Incluir //"Incluir"
	{ STR0081    ,"OA720A", 0 , 4}}       && Alterar //"Alterar"
	
	DbSelectArea("SX3")
	DbSetOrder(1)
	dbseek("VVK")
	aCampos := {}
	
	do While !Eof() .and. x3_arquivo == "VVK"
		
		If X3USO(x3_usado).And.cNivel>=x3_nivel
			aadd(aCampos,x3_campo)
		EndIf
		
		DbSkip()
		
	EndDo
	
	DbSelectArea("VVK")
	If AxAltera(Alias(),Recno(),4,aCampos) # 1
		
		MsgStop(STR0220)  //Concessionaria sem o numero de DN! A venda nao sera transmitida!
		aRotina := aClone(aRotOld)
		DbSelectArea(cSalvaAlias)
		Return(.f.)
		
	EndIf
	aRotina := aClone(aRotOld)
	
EndIf

&& Verifica se o grupo do produto e original e se o tamanho e igual a 8.
DbSelectArea("SB1")
DbSetOrder(1)
DbSeek( xFilial("SB1") + SD2->D2_COD )
DbSelectArea("SBM")
DbSetOrder(1)
DbSeek( xFilial("SBM") + SB1->B1_GRUPO )
If ( SBM->BM_PROORI # "1" .Or. Len(Alltrim(SB1->B1_CODITE)) # 8 )
	DbSelectArea(cSalvaAlias)
	Return(.f.)
EndIf

&& Verifica se NF e de venda, tranferencia e outros nao pode.
DbSelectArea("SF4")
DbSetOrder(1)
DbSeek( xFilial("SF4") + SD2->D2_TES )
If ( SF4->(FieldPos("F4_OPEMOV")) == 0 .Or. SF4->F4_OPEMOV # "05" )
	DbSelectArea(cSalvaAlias)
	//	Return(.f.)
EndIf

DbSelectArea(cSalvaAlias)

Return(.t.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FS_VLDIMP³ Autor ³  Renata               ³ Data ³ 27/03/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida se o arquivo base ja foi importadado antes do       ³±±
±±³Descri‡„o ³ arquivos a ser processado.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Integracao                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
&& 
Function FS_VLDIMP(cSeg1,cDesc1,cSeg2,cDesc2)

Local aArea := {}, nAltIni := 1, nAltFin := 1
Local cCP := "", cMsg := "", cSalvaAlias := Alias()

Default cSeg1  := VH0->VH0_SEGMEN
Default cDesc1 := VH0->VH0_NOMSEG
Default cSeg2  := ""
Default cDesc2 := ""

aArea := sGetArea(aArea , "VIM")
aArea := sGetArea(aArea , "VE4")

&& Monta nome do arquivo CP para pesquisa.
Do While (nAltFin := At(cSeg1,Substr(cNome,nAltIni))) # 0
	cCP += ( Substr(cNome,nAltIni,(nAltFin-1)) + cSeg2 )
	nAltIni := ( Len(cCP) + 1 )
EndDo
cCP += Substr(cNome,nAltIni)

&& Verifica se o arquivo CP ja foi importado
DbSelectArea("VIM")
DbSetOrder(3)
If ( !DbSeek( xFilial("VIM") + VH0->VH0_CODMAR + cCP ) ;
	.And. !DbSeek( xFilial("VIM") + VH0->VH0_CODMAR + "\"+cCP ) )
	
	cMsg := STR0221 +" "+ cSeg2 + "("+ cDesc2 +") "+STR0222+Chr(13)+Chr(10) ;       //O segmento # nao foi importado!
	+ STR0221 +" " + cSeg1 + "("+ cDesc1 +") "+ STR0223 +" "+ cSeg2 + "("+ cDesc2 + ")!"+Chr(13)+Chr(10) ;  //O segmento # somente podera ser importado apos a importacao da atualizacao do
	+ STR0224 +" "+ cSeg2 +".: "	+ cCP  //Arquivo
	MsgStop(cMsg,STR0110) //Atencao!
	
	lMarcaTodos := .f.
	cMsgSeg     := cMsg
	sRestArea(aArea)
	DbSelectArea(cSalvaAlias)
	
	Return(.f.)
	
EndIf

sRestArea(aArea)
DbSelectArea(cSalvaAlias)

Return(.t.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FS_TTO   ³ Autor ³  Renata               ³ Data ³ 27/03/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida tipo, tamanho e se o campo e obrigatorio            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Integracao                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_TTO(cCampo,cConteudo,nTamanho,cTipo,lObrig,lMrcTodos,lMostraMsg)

Local cTipCon := "C", nTipCon := 0

Default cCampo := ""
Default lMostraMsg := .t.

If cTipo == "N"
	cTipCon := "N"
	For nTipCon := 1 to Len(cConteudo)
		If ( Asc(Substr(cConteudo,nTipCon,1)) < 48 .Or. Asc(Substr(cConteudo,nTipCon,1)) > 57 )
			cTipCon := "C"
			Exit
		EndIf
	Next
EndIf

&& Valida tamanho
If nTamanho # NIL
	
	If Len(Alltrim(cConteudo)) # nTamanho
		
		If lMostraMsg
			cMsg := STR0225+" "+Chr(13)+Chr(10);                  //Tamanho invalido!
			+STR0226+" "+cCampo+Chr(13)+Chr(10);  //Campo......:
			+STR0227+" "+cConteudo+Chr(13)+Chr(10)//Conteudo...:
			If Type("cMsgLog") # "U"
				cMsgLog += cMsg
			EndIf
			MsgStop(cMsg,STR0110) //Atencao!
			
			If lMrcTodos # NIL
				lMarcaTodos := lMrcTodos
				cMsgSeg     := cMsg
			EndIf
			
		EndIf
		
		Return(.f.)
		
	EndIf
	
EndIf

&& Valida tipo do conteudo-> Caracter, Numerico
If cTipo # NIL
	
	If cTipCon # cTipo
		
		If lMostraMsg
			cMsg := STR0225+" "+Chr(13)+Chr(10);								//Tamanho invalido!
			+STR0226+" "+cCampo+Chr(13)+Chr(10);		//Campo......:
			+STR0227+" "+cConteudo+Chr(13)+Chr(10)		//Conteudo...:
			If Type("cMsgLog") # "U"
				cMsgLog += cMsg
			EndIf
			MsgStop(cMsg,STR0110) //Atencao!
			
			If lMrcTodos # NIL
				lMarcaTodos := lMrcTodos
				cMsgSeg     := cMsg
			EndIf
			
		EndIf
		
		Return(.f.)
		
	EndIf
	
EndIf

&& Verifica se o conteudo e ou nao vazio
If lObrig # NIL
	
	If lObrig .And. ( cTipCon == "C" .And. Empty( cConteudo ) .Or. cTipCon == "N" .And. Empty( Val(cConteudo) ) )
		
		If lMostraMsg
			cMsg := STR0228+" "+Chr(13)+Chr(10);      			//Campo obrigatorio invalido!
			+STR0226+" "+cCampo+Chr(13)+Chr(10); 				//Campo......:
			+STR0227+" "+cConteudo+Chr(13)+Chr(10)				//Conteudo...:
			If Type("cMsgLog") # "U"
				cMsgLog += cMsg
			EndIf
			MsgStop(cMsg,STR0110) //Atencao!
			
			If lMrcTodos # NIL
				lMarcaTodos := lMrcTodos
				cMsgSeg     := cMsg
			EndIf
			
		EndIf
		
		Return(.f.)
		
	EndIf
	
EndIf

Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_IMPLOG ºAutor  ³Fabio               º Data ³  05/16/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime log final                                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_IMPLOG()

Local cDesc1		:=STR0150
Local cDesc2 		:=""
Local cDesc3 		:=""
Local cAlias		:="VH0"
Local nFor			:= 0
Local nFor1			:= 0

Private nLin := 0
Private m_Pag:= 1
Private aPag := 1
Private nIte := 1
Private aReturn := { STR0105, 1,STR0106, 2, 2, 1, "",1 } //Zebrado###Administracao
Private cTamanho:= "P"           // P/M/G
Private Limite  := 80           // 80/132/220
Private aOrdem  := {}           // Ordem do Relatorio
Private cTitulo := STR0229 //Impressao do log
Private cabec1  := STR0230 //Inconsistencias
Private cabec2  := ""
Private cNomProg:= "OFIIA200"
Private cNomeRel:= "IA200LOG"
Private nLastKey:= 0
//Private cPerg	 := ""

cNomeRel := SetPrint(cAlias,cNomeRel,,@cTitulo,cDesc1,cDesc2,cDesc3,.f.,,,cTamanho)

If nLastKey == 27
	
	Return
	
Endif

SetDefault(aReturn,cAlias)

nLin := cabec(ctitulo,cabec1,cabec2,cNomeRel,ctamanho,15) + 1

&& Trata variavel cMsgLog tirando o Chr(13)+Chr(10) para impressao.
For nFor := 1 to Len(cMsgLog)
	
	For nFor1 := nFor to Len(cMsgLog)
		
		If Substr( cMsgLog , nFor1, 2) == Chr(13)+Chr(10)
			
			@ nLin++ , 00 PSay Substr( cMsgLog , nFor, (nFor1-nFor) )
			
			Exit
			
		EndIf
		
	Next
	
	nFor += ( (nFor1-nFor) + 1 )
	
Next

//	@ nLin , 00 PSay cMsgLog

Eject

Set Printer to
Set Device  to Screen

MS_Flush()

If aReturn[5] == 1
	
	OurSpool( cNomeRel )
	
EndIf

Return
//////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////
/////C L A S S E S   E   T R A T A T I V A S   D E   T E R C E I R I O S//////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////
#IFNDEF _TRYEXCEPTION_CH

	#DEFINE _TRYEXCEPTION_CH

	/*/
		Autor:		Marinaldo de Jesus
		Data:		07/10/2009
		Descricao:	Comandos para Simular TRY & CATCH EXCEPTION em ADVPL

	/*/
	#DEFINE TRY_ELEMENTS			5

	#DEFINE TRY_ERROR_BLOCK			1
	#DEFINE TRY_SYSERROR_BLOCK		2
	#DEFINE TRY_INDEX				3
	#DEFINE TRY_OBJERROR			4
	#DEFINE TRY_ERROR_MESSAGE		5

	#XTRANSLATE	TRY EXCEPTION	=> TRYEXCEPTION
	#XTRANSLATE	CATCH EXCEPTION	=> CATCHEXCEPTION
	#XTRANSLATE	END TRY			=> ENDEXCEPTION
	#XTRANSLATE	ENDTRY			=> ENDEXCEPTION
	#XTRANSLATE	END EXCEPTION	=> ENDEXCEPTION

	#XCOMMAND TRYEXCEPTION  	=> ;
		IF( !( Type( "aTryException" ) == "A" ) .or. !( Type( "nTryException" ) == "N" ) , PutTryExceptionVars() , NIL ) ;;
		aAdd( aTryException , Array(TRY_ELEMENTS) ) ;;
		++nTryException ;;
		aTryException\[nTryException\]\[TRY_ERROR_BLOCK\]		:= ErrorBlock( \{ \|oError\| BREAK( @oError ) \} ) ;;
		aTryException\[nTryException\]\[TRY_SYSERROR_BLOCK\]	:= SysErrorBlock( \{ \|oError\| BREAK( @oError ) \} ) ;;
		aTryException\[nTryException\]\[TRY_INDEX\]	:= nTryException ;;
		ErrorBlock( \{ \|oError\| aTryException\[nTryException\]\[TRY_OBJERROR\] := oError , BREAK( @oError ) \} ) ;;
		SysErrorBlock( \{ \|oError\| aTryException\[nTryException\]\[TRY_OBJERROR\] := oError , BREAK( @oError ) \} ) ;;
		BEGIN SEQUENCE ;;
	
	#XCOMMAND TRYEXCEPTION USING <bError> [PARAMETERS <aParameters>] => ;
		IF( !( Type( "aTryException" ) == "A" ) .or. !( Type( "nTryException" ) == "N" ) , PutTryExceptionVars() , NIL ) ;;
		aAdd( aTryException , Array( TRY_ELEMENTS ) ) ;;
		++nTryException ;;
		aTryException\[nTryException\]\[TRY_ERROR_BLOCK\]		:= ErrorBlock( \{ \|oError\| BREAK( @oError ) \} ) ;;
		aTryException\[nTryException\]\[TRY_SYSERROR_BLOCK\]	:= SysErrorBlock( \{ \|oError\| BREAK( @oError ) \} ) ;;
		aTryException\[nTryException\]\[TRY_INDEX\]	:= nTryException ;;
		ErrorBlock( \{ \|oError\| aTryException\[nTryException\]\[TRY_OBJERROR\] := oError , Eval( <bError> , @oError , [@<aParameters>] ) \} ) ;;
		SysErrorBlock( \{ \|oError\| aTryException\[nTryException\]\[TRY_OBJERROR\] := oError , Eval( <bError> , @oError , [@<aParameters>] ) \} ) ;;
		BEGIN SEQUENCE ;;

	#XCOMMAND CATCHEXCEPTION	=>  ;
			aTryException\[nTryException\]\[TRY_ERROR_MESSAGE\] := CaptureError( .T. , @nTryException , @nTryException , 1 ) ;; 
			RECOVER ;;
	
	#XCOMMAND CATCHEXCEPTION USING <oException> => ;
		RECOVER ;;
		aTryException\[nTryException\]\[TRY_ERROR_MESSAGE\] := CaptureError( .T. , @nTryException , @nTryException , 1 ) ;; 
		<oException>	:= aTryException\[nTryException\]\[TRY_OBJERROR\] ;;
	
	#XCOMMAND ENDEXCEPTION		=> ;
		END SEQUENCE ;;
		IF ( ( Type( "aTryException" ) == "A" ) .and. ( Type( "nTryException" ) == "N" ) ) ;;
			IF ( ValType(aTryException\[nTryException\]\[TRY_ERROR_BLOCK\]) == "B" ) ;;
				ErrorBlock( aTryException\[nTryException\]\[TRY_ERROR_BLOCK\] ) ;;
			ENDIF ;;
			IF ( ValType(aTryException\[nTryException\]\[TRY_SYSERROR_BLOCK\]) == "B" ) ;;
				SysErrorBlock( aTryException\[nTryException\]\[TRY_SYSERROR_BLOCK\] ) ;;
			ENDIF ;;
			aDel( aTryException , nTryException ) ;;
			aSize( aTryException , --nTryException ) ;;
		ENDIF ;;

	#XCOMMAND ENDEXCEPTION NODELSTACKERROR		=> ;
		END SEQUENCE ;;
		IF ( ( Type( "aTryException" ) == "A" ) .and. ( Type( "nTryException" ) == "N" ) ) ;;
			IF ( ValType(aTryException\[nTryException\]\[TRY_ERROR_BLOCK\]) == "B" ) ;;
				ErrorBlock( aTryException\[nTryException\]\[TRY_ERROR_BLOCK\] ) ;;
			ENDIF ;;
			IF ( ValType(aTryException\[nTryException\]\[TRY_SYSERROR_BLOCK\]) == "B" ) ;;
				SysErrorBlock( aTryException\[nTryException\]\[TRY_SYSERROR_BLOCK\] ) ;;
			ENDIF ;;
			--nTryException ;;
		ENDIF ;;

	Static Function PutTryExceptionVars()
		Public aTryException	:= {}
		Public nTryException	:= 0
	Return( NIL )
	
	Static Function CaptureError( lObjError , nStart , nFinish , nStep )
		Local cError		:= ''
		Local lTryException	:= ( ( Type( 'aTryException' ) == 'A' ) .and. ( Type( 'nTryException' ) == 'N' ) )
		Local nError
		IF ( lTryException )
			lObjError	:= IF( ( lObjError == NIL ) , .F. , lObjError )
			nStart 		:= IF( ( nStart == NIL ) , 1 , nStart )
			nFinish		:= IF( ( nFinish == NIL ) , Len( aTryException ) , nFinish )
			nStep		:= IF( ( nStep == NIL ) , 1 , nStep )
			For nError := nStart To nFinish Step nStep
				IF ( lObjError )
					IF ( ValType( aTryException[nError][TRY_OBJERROR] ) == 'O' )
						cError	+= aTryException[nError][TRY_OBJERROR]:Description
						cError	+= aTryException[nError][TRY_OBJERROR]:ErrorStack
					EndIF
				Else
					IF ( ValType( aTryException[nError][TRY_ERROR_MESSAGE] ) == 'C' )
						cError += aTryException[nError][TRY_ERROR_MESSAGE]
					EndIF
				EndIF	
			Next nError
		EndIF
	Return( cError )

#ENDIF

/*/
	CLASS:		fT
	Autor:		Marinaldo de Jesus
	Data:		01/05/2011
	Descricao:	Alternativa aas funcoes tipo FT_F* devido as limitacoes apontadas em (http://tdn.totvs.com.br/kbm#9734)
	Sintaxe:	ft():New() : Objeto do Tipo fT
/*/
CLASS fT FROM LongClassName

	DATA aLines
	
	DATA cCRLF
	DATA cFile
	DATA cLine

	DATA cClassName

	DATA nRecno
	DATA nfHandle
	DATA nFileSize
	DATA nLastRecno
	DATA nBufferSize

	METHOD New()		CONSTRUCTOR
	METHOD ClassName()

	METHOD ft_fUse( cFile )
	METHOD ft_fOpen( cFile )
	METHOD ft_fClose()
	
	METHOD ft_fAlias()
	
	METHOD ft_fExists( cFile )
	
	METHOD ft_fRecno()
	METHOD ft_fSkip( nSkipper )
	METHOD ft_fGoTo( nGoTo )
	METHOD ft_fGoTop()
	METHOD ft_fGoBottom()
	METHOD ft_fLastRec()
	METHOD ft_fRecCount()

	METHOD ft_fEof()
	METHOD ft_fBof()

	METHOD ft_fReadLn()
	METHOD ft_fReadLine()
	
	METHOD ft_fError( cError )

	METHOD ft_fSetCRLF( cCRLF )
	METHOD ft_fSetBufferSize( nBufferSize )

END CLASS

User Function ft()
Return( NIL )

/*/
	METHOD:		New
	Autor:		Marinaldo de Jesus
	Data:		01/05/2011
	Descricao:	CONSTRUCTOR
	Sintaxe:	ft():New() : Object do Tipo fT				
/*/
METHOD New() CLASS fT

	Self:aLines			:= Array(0)	

	Self:cFile			:= ""
	Self:cLine			:= ""

	Self:cClassName		:= "FT"

	Self:nRecno			:= 0
	Self:nLastRecno		:= 0
	Self:nfHandle		:= -1
	Self:nFileSize		:= 0

	Self:ft_fSetCRLF()
	Self:ft_fSetBufferSize()

Return( Self )

/*/
	METHOD:		ClassName
	Autor:		Marinaldo de Jesus
	Data:		01/05/2011
	Descricao:	Retornar o Nome da Classe
	Sintaxe:	ft():ClassName() : Retorna o Nome da Classe
/*/
METHOD ClassName() CLASS fT
Return( Self:cClassName )

/*/
	METHOD:		ft_fUse
	Autor:		Marinaldo de Jesus
	Data:		01/05/2011
	Descricao:	Abrir o Arquivo Passado como Parametro
	Sintaxe:	ft():ft_fUse( cFile ) : nfHandle ( nfHandle > 0 True, False)
/*/
METHOD ft_fUse( cFile ) CLASS fT

	TRYEXCEPTION

		IF !( Self:ft_fExists( cFile ) )
			BREAK
		EndIF

		Self:ft_fOpen( cFile )
	
	CATCHEXCEPTION

		Self:ft_fClose()

	ENDEXCEPTION

Return( Self:nfHandle )

/*/
	METHOD:		ft_fOpen
	Autor:		Marinaldo de Jesus
	Data:		01/05/2011
	Descricao:	Abrir o Arquivo Passado como Parametro
	Sintaxe:	ft():ft_fOpen( cFile ) : nfHandle ( nfHandle > 0 True, False)
/*/
METHOD ft_fOpen( cFile ) CLASS fT

	TRYEXCEPTION

		IF !( Self:ft_fExists( cFile ) )
			BREAK
		EndIF

		Self:cFile		:= cFile
		Self:nfHandle	:= fOpen( Self:cFile , FO_READ )
		
		IF ( Self:nfHandle <= 0 )
			BREAK
		EndIF
		
		Self:nFileSize	:= fSeek( Self:nfHandle , 0 , FS_END )

		fSeek( Self:nfHandle , 0 , FS_SET )

		Self:nFileSize	:= ReadFile( @Self:aLines , @Self:nfHandle , @Self:nBufferSize , @Self:nFileSize , @Self:cCRLF )

		Self:ft_fGoTop()

	CATCHEXCEPTION
	
		Self:nfHandle := -1
	
	ENDEXCEPTION

Return( Self:nfHandle )

/*/
	Funcao:		ReadFile
	Autor:		Marinaldo de Jesus
	Data:		01/05/2011
	Descricao:	Percorre o Arquivo a ser lido e alimento o Array aLines
	Sintaxe:	ReadFile( aLines , nfHandle , nBufferSize , nFileSize , cCRLF ) : nLines Read
/*/
Static Function ReadFile( aLines , nfHandle , nBufferSize , nFileSize , cCRLF )
    
	Local cLine			:= ""
	Local cBuffer		:= ""

	Local nLines		:= 0
	Local nAtPlus		:= ( Len( cCRLF ) -1 )
	Local nBytesRead	:= 0

	While ( nBytesRead <= nFileSize )
		cBuffer 		+= fReadStr( @nfHandle , @nBufferSize )
		nBytesRead		+= nBufferSize
		While ( cCRLF $ cBuffer )
			++nLines
			cLine 		:= SubStr( cBuffer , 1 , ( AT( cCRLF , cBuffer ) + nAtPlus ) )
			cBuffer		:= SubStr( cBuffer , Len( cLine ) + 1 )
			cLine		:= StrTran( cLine , cCRLF , "" )
			aAdd( aLines , cLine )
			cLine		:= ""
		End While
	End While

	IF !Empty( cBuffer )
		++nLines
		aAdd( aLines , cBuffer )
		cBuffer	:= ""
	EndIF

Return( nLines )

/*/
	METHOD:		ft_fClose
	Autor:		Marinaldo de Jesus
	Data:		01/05/2011
	Descricao:	Fechar o Arquivo aberto pela ft_fOpen ou ft_fUse
	Sintaxe:	ft():ft_fClose() : NIL
/*/
METHOD ft_fClose() CLASS fT

	IF ( Self:nfHandle > 0 )
		fClose( Self:nfHandle )
	EndIF

	aSize( Self:aLines , 0 )

	Self:cFile			:= ""
	Self:cLine			:= ""

	Self:nRecno			:= 0
	Self:nfHandle		:= -1
	Self:nFileSize		:= 0
	Self:nLastRecno		:= 0

Return( NIL )

/*/
	METHOD:		ft_fAlias
	Autor:		Marinaldo de Jesus
	Data:		01/05/2011
	Descricao:	Retornar o Nome do Arquivo Atualmente Aberto
	Sintaxe:	ft():ft_fAlias() : cFile
/*/
METHOD ft_fAlias() CLASS fT
Return( Self:cFile )

/*/
	METHOD:		ft_fExists
	Autor:		Marinaldo de Jesus
	Data:		01/05/2011
	Descricao:	Verifica se o Arquivo Existe
	Sintaxe:	ft():ft_fExists( cFile ) : lExists
/*/
METHOD ft_fExists( cFile ) CLASS fT

	Local lExists

	TRYEXCEPTION

		IF Empty( cFile )
			BREAK
		EndIF

		lExists := File( cFile )

	CATCHEXCEPTION
	
		lExists := .F.

	ENDEXCEPTION

Return( lExists )

/*/
	METHOD:		ft_fRecno
	Autor:		Marinaldo de Jesus
	Data:		01/05/2011
	Descricao:	Retorna o Recno Atual
	Sintaxe:	ft():ft_fRecno() : nRecno
/*/
METHOD ft_fRecno() CLASS fT
Return( Self:nRecno )

/*/
	METHOD:		ft_fSkip
	Autor:		Marinaldo de Jesus
	Data:		01/05/2011
	Descricao:	Salta n Posicoes 
	Sintaxe:	ft():ft_fSkip( nSkipper ) : nRecno
/*/
METHOD ft_fSkip( nSkipper ) CLASS fT

	DEFAULT nSkipper	:= 1

	Self:nRecno	+= nSkipper

Return( Self:nRecno )

/*/
	METHOD:		ft_fGoTo
	Autor:		Marinaldo de Jesus
	Data:		01/05/2011
	Descricao:	Salta para o Registro informando em nGoto
	Sintaxe:	ft():ft_fGoTo( nGoTo ) : nRecno
/*/
METHOD ft_fGoTo( nGoTo ) CLASS fT

	Self:nRecno	:= nGoTo

Return( Self:nRecno )

/*/
	METHOD:		ft_fGoTop
	Autor:		Marinaldo de Jesus
	Data:		01/05/2011
	Descricao:	Salta para o Inicio do Arquivo
	Sintaxe:	ft():ft_fGoTo( nGoTo ) : nRecno
/*/
METHOD ft_fGoTop() CLASS fT
Return( Self:ft_fGoTo( 1 ) )

/*/
	METHOD:		ft_fGoBottom
	Autor:		Marinaldo de Jesus
	Data:		01/05/2011
	Descricao:	Salta para o Final do Arquivo
	Sintaxe:	ft():ft_fGoBottom() : nRecno
/*/
METHOD ft_fGoBottom() CLASS fT
Return( Self:ft_fGoTo( Self:nFileSize ) )

/*/
	METHOD:		ft_fLastRec
	Autor:		Marinaldo de Jesus
	Data:		01/05/2011
	Descricao:	Retorna o Numero de Registro do Arquivo
	Sintaxe:	ft():ft_fLastRec() : nRecCount
/*/
METHOD ft_fLastRec() CLASS fT
Return( Self:nFileSize )

/*/
	METHOD:		ft_fRecCount
	Autor:		Marinaldo de Jesus
	Data:		01/05/2011
	Descricao:	Retorna o Numero de Registro do Arquivo
	Sintaxe:	ft():ft_fRecCount() : nRecCount
/*/
METHOD ft_fRecCount() CLASS fT
Return( Self:nFileSize )

/*/
	METHOD:		ft_fEof
	Autor:		Marinaldo de Jesus
	Data:		01/05/2011
	Descricao:	Verifica se Atingiu o Final do Arquivo
	Sintaxe:	ft():ft_fEof() : lEof
/*/
METHOD ft_fEof() CLASS fT
Return( Self:nRecno > Self:nFileSize )

/*/
	METHOD:		ft_fBof
	Autor:		Marinaldo de Jesus
	Data:		01/05/2011
	Descricao:	Verifica se Atingiu o Inicio do Arquivo
	Sintaxe:	ft():ft_fBof() : lBof
/*/
METHOD ft_fBof() CLASS fT
Return( Self:nRecno < 1 )

/*/
	METHOD:		ft_fReadLine
	Autor:		Marinaldo de Jesus
	Data:		01/05/2011
	Descricao:	Le a Linha do Registro Atualmente Posicionado
	Sintaxe:	ft():ft_fReadLine() : cLine
/*/
METHOD ft_fReadLine() CLASS fT

	TRYEXCEPTION

		Self:nLastRecno	:= Self:nRecno
		Self:cLine		:= Self:aLines[ Self:nRecno ]

	CATCHEXCEPTION

		Self:cLine	:= ""

	ENDEXCEPTION

Return( Self:cLine )

/*/
	METHOD:		ft_fReadLn
	Autor:		Marinaldo de Jesus
	Data:		01/05/2011
	Descricao:	Le a Linha do Registro Atualmente Posicionado
	Sintaxe:	ft():ft_fReadLn() : cLine
/*/
METHOD ft_fReadLn() CLASS fT
Return( Self:ft_fReadLine() )

/*/
	METHOD:		ft_fError
	Autor:		Marinaldo de Jesus
	Data:		01/05/2011
	Descricao:	Retorna o Ultimo erro ocorrido
	Sintaxe:	ft():ft_fError( @cError ) : nDosError
/*/
METHOD ft_fError( cError ) CLASS fT
	cError	:= CaptureError()
Return( fError() )

/*/
	METHOD:		ft_fSetBufferSize
	Autor:		Marinaldo de Jesus
	Data:		01/05/2011
	Descricao:	Redefine nBufferSize
	Sintaxe:	ft():ft_fSetBufferSize( nBufferSize ) : nLastBufferSize
/*/
METHOD ft_fSetBufferSize( nBufferSize ) CLASS fT

	Local nLastBufferSize	:= Self:nBufferSize

	DEFAULT nBufferSize	:= 1024
	
	Self:nBufferSize	:= nBufferSize
	Self:nBufferSize	:= Max( Self:nBufferSize , 1 )

Return( nLastBufferSize )

/*/
	METHOD:		ft_fSetCRLF
	Autor:		Marinaldo de Jesus
	Data:		01/05/2011
	Descricao:	Redefine cCRLF
	Sintaxe:	ft():ft_fSetCRLF( cCRLF ) : nLastCRLF
/*/
METHOD ft_fSetCRLF( cCRLF ) CLASS fT

	Local cLastCRLF	:= Self:cCRLF
	
	DEFAULT cCRLF	:= CRLF
	
	Self:cCRLF		:= cCRLF

Return( cLastCRLF )