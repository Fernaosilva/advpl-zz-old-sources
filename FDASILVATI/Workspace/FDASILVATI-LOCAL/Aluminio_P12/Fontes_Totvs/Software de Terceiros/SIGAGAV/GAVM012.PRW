#include "GAVM012.CH"
#include "PROTHEUS.CH"

#define _LIDLG		aSize[ 7 ]
#define _CIDLG		0
#define _LFDLG		aSize[ 6 ]
#define _CFDLG		aSize[ 5 ]

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³GAVM012   ºAutor  ³Alexandre Bueno     º Data ³  21/10/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Manutenção de Rateio de Apontamentos                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GAVM012                        

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aHeader 
Private aCols                                                     
Private aRecnos                                                   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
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
Private cTitulo := STR0007 // "Manutenção de Rateio de Apontamentos"

Private cCadastro := STR0001  // "Rateio de Apontamentos"								

Private aRotina := MenuDef()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o tamanho dos DIALOG's padrões para todas as opções   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aSize := MsAdvSize( .T. , SetMDIChild() )  // Define e utilização de janela padrão Microsiga
Private oFontArial

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o programa esta sendo executado pelo             ³
//³ modulo SIGAGAV(65) ou pelo modulo SIGAFIN(06)                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !AmIIn(65) .and. !AmIIn(06)
// if ! AmIIn(65)
	Return .F.
endif


DEFINE FONT oFontArial NAME "Arial" BOLD SIZE 15,0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbselectarea("FT5")
dbsetorder(1)
mBrowse(,,,,"FT5")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a Integridade dos Dados                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RETURN NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³GVM012VIS ºAutor  ³Alexandre B. Silva  º Data ³  21/09/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Visualizacao do Rateio de Apontamentos de um Assunto       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GVM012Vis                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM012Vis(cAlias,nReg,nOpc)

Local aTemp
Local nOpcA     := 0

Private oEncFT5
Private oGetFS5
Private oDlgFT5     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o aHeader para GetDados                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTemp 	:= GAVMAHEAD( "FS5", { "FS5_CODIGO" } )
aHeader := aTemp[ 1 ]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando aCols - FS5                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTemp := GAVMACOLS( "FS5", aHeader, nOpc, 1, xFilial("FS5") + FT5->FT5_CODIGO, ;
					{ || FS5->FS5_FILIAL == xFilial("FS5") .and. ;
						 FS5->FS5_CODIGO == FT5->FT5_CODIGO} )
aCols := aTemp[ 1 ]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia para processamento dos Gets          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlgFT5 TITLE cTitulo FROM _LIDLG, _CIDLG TO _LFDLG, _CFDLG of oMainWnd PIXEL

If SetMdiChild() //Tema MDIP10 montar a tela com os valores 13,1,120,250                                          
	oEncFT5 := Msmget():New( "FT5" , nReg, nOpc,,,,,{13,1,120,250},,,,, oDlgFT5)
Else
	oEncFT5 := Msmget():New( "FT5" , nReg, nOpc,,,,,,,,,, oDlgFT5)
EndIf
	
oGetFS5 := MsGetDados():New( 1, 1, 1, 316, nOpc, "AllWaysTrue()","AllWaysTrue()",, .F.,,,, 9999,,,,,oDlgFT5)

AlignObject( oDlgFT5, { oEncFT5:oBox, oGetFS5:oBrowse }, 1, 2, {130,150} )

ACTIVATE MSDIALOG oDlgFT5 ON INIT EnchoiceBar( oDlgFT5, { || nOpcA := 1, If( oGetFS5:TudoOk(), oDlgFT5:End(), nOpcA := 0) },	;
					   									{ || oDlgFT5:End() } )

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³GVM012INC ºAutor  ³Alexandre B. Silva  º Data ³  21/09/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Inclusao de Rateio de Apontamentos de um Assunto           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GVM012Inc                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM012Inc(cAlias,nReg,nOpc)

Local aTemp
Local nOpcA     := 0
Local aCposAlt
Local nSaveSX8  := GetSX8Len()
Local aPages 	:= {}
Local aTitles 	:= {STR0019} // "Perc. Rateado"   

Private oDlgFT5
Private aTela 	:= {}
Private aGets 	:= {}
Private oEncFT5
Private oGetFS5
Private oFolder
Private nTotPercH := 0
Private oTotPercH 
Private nTotPercD := 0
Private oTotPercD 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Variaveis de Memoria da Enchoice                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegToMemory("FT5",.T.,,.T.)
aCposAlt := { "FT5_CONTRO", "FT5_ASSUNO","FT5_DESCRI","FT5_TPRAT","FT5_TPCALC", "FT5_TPCALD" }	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o aHeader para GetDados                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTemp 	:= GAVMAHEAD( "FS5", { "FS5_CODIGO" } )
aHeader := aTemp[ 1 ]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando aCols - FS5                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTemp := GAVMACOLS( "FS5", aHeader, nOpc, 1, xFilial("FS5") + FT5->FT5_CODIGO,      			;
					{ || FS5->FS5_FILIAL == xFilial("FS5") .and.                                ;
						 FS5->FS5_CODIGO == FT5->FT5_CODIGO} )
aCols 	:= aTemp[ 1 ]
aRecnos := aTemp[ 2 ]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia para processamento dos Gets          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlgFT5 TITLE cTitulo FROM _LIDLG, _CIDLG TO _LFDLG, _CFDLG of oMainWnd PIXEL

If SetMdiChild() //Tema MDIP10 montar a tela com os valores 13,1,120,250                                                        
	oEncFT5 := Msmget():New( "FT5" , nReg, nOpc, NIL, NIL, NIL, NIL,{13,1,120,250}, aCposAlt,,,, oDlgFT5 )
Else
	oEncFT5 := Msmget():New( "FT5" , nReg, nOpc, NIL, NIL, NIL, NIL, NIL, aCposAlt,,,, oDlgFT5 )
EndIf

oGetFS5 := MsGetDados():New( 1, 1, 1, 316, nOpc, "GVM012LOK()", "GVM012TOK()",, .T.,,,, 9999,,"GVM012SDEL( oGetFS5 )",,"GVM012LDEL( oGetFS5 )",oDlgFT5)

oGetFS5:oBrowse:bSetGet := { || GVM012TOT() }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria folder para apresentacao do total rateado  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oFolder := TFolder():New(1,1,aTitles,aPages,oDlgFT5,,,, .T., .F.,1,316,)

@ 05,20 SAY STR0018 COLOR CLR_BLUE FONT oFontArial Of oFolder:aDialogs[1] PIXEL SIZE 30 ,9  // "Honorários:"
@ 05,60 SAY oTotPercH VAR nTotPercH Picture PesqPict('FS5','FS5_PERC') COLOR CLR_RED FONT oFontArial OF oFolder:aDialogs[1] PIXEL SIZE 40,09	

@ 20,20 SAY STR0041 COLOR CLR_BLUE FONT oFontArial Of oFolder:aDialogs[1] PIXEL SIZE 30 ,9  // "Despesas:"
@ 20,60 SAY oTotPercD VAR nTotPercD Picture PesqPict('FS5','FS5_PERC') COLOR CLR_RED FONT oFontArial OF oFolder:aDialogs[1] PIXEL SIZE 40,09	

AlignObject( oDlgFT5, { oEncFT5:oBox, oGetFS5:oBrowse,oFolder }, 1, 2, {130,150,100} )

ACTIVATE MSDIALOG oDlgFT5 ON INIT EnchoiceBar( oDlgFT5, { || nOpcA := 1, If( oGetFS5:TudoOk() .and. Obrigatorio(aGets,aTela), oDlgFT5:End(), nOpcA := 0 ) },	;
					   									{ || oDlgFT5:End() } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Confirmou a Gravação                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpca == 1

	Begin Transaction
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava tabelas                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		GavGrvEnc( "FT5", nOpc )
		GVM012GRV( nOpc, aRecnos )
		
		While GetSX8Len() > nSaveSx8
			ConfirmSX8()
		EndDo	
	End Transaction

Else

	While GetSX8Len() > nSaveSx8
		RollBackSx8()
	EndDo
	
EndIf

Return NIL 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³GVM012ALT ºAutor  ³Alexandre B. Silva  º Data ³  21/09/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Alteracao de Rateio de Apontamentos de um Assunto          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GVM012Alt                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM012Alt(cAlias,nReg,nOpc)

Local aTemp
Local nOpcA    	:= 0
Local aCposAlt
Local aPages   	:= {}
Local aTitles  	:= {STR0019} // "Perc. Rateado"
Local nDelete  	:=  0
Local nPosPerc 	:=  0
Local nPosTpApo := 0

Private aTela 	:= {}
Private aGets 	:= {}
Private oEncFT5
Private oGetFS5
Private oDlgFT5
Private nTotPercH := 0
Private oTotPercH     
Private nTotPercD := 0
Private oTotPercD 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Variaveis de Memoria da Enchoice                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegToMemory("FT5")
aCposAlt := { "FT5_CONTRO","FT5_ASSUNO","FT5_DESCRI","FT5_TPRAT","FT5_TPCALC", "FT5_TPCALD" }	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o aHeader para GetDados                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTemp 	:= GAVMAHEAD( "FS5", { "FS5_CODIGO" } )
aHeader := aTemp[ 1 ]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando aCols - FS5                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTemp := GAVMACOLS( "FS5", aHeader, nOpc, 1, xFilial("FS5") + FT5->FT5_CODIGO,      			;
					{ || FS5->FS5_FILIAL == xFilial("FS5") .and.                                ;
						 FS5->FS5_CODIGO == FT5->FT5_CODIGO} )
aCols 	:= aTemp[ 1 ]
aRecnos := aTemp[ 2 ]

// Atualiza a variavel de controle de percetual rateado
nDelete  := Len(aHeader)+1

nPosPerc := GDFieldPos("FS5_PERC")
nPosTpApo := GDFieldPos("FS5_TPAPON")

aEval(aCols, {|x| if(!x[nDelete],;
								(nTotPercH+=If(x[nPosTpApo]$'1|3',x[nPosPerc],0),;
								nTotPercD+=If(x[nPosTpApo]$'2|3',x[nPosPerc],0)),;
							nil)})


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia para processamento dos Gets          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlgFT5 TITLE cTitulo FROM _LIDLG, _CIDLG TO _LFDLG, _CFDLG of oMainWnd PIXEL

If SetMdiChild() //Tema MDIP10 montar a tela com os valores 13,1,120,250
	oEncFT5 := Msmget():New( "FT5" , nReg, nOpc, NIL, NIL, NIL, NIL,{13,1,120,250}, aCposAlt,,,, oDlgFT5 )
Else	
	oEncFT5 := Msmget():New( "FT5" , nReg, nOpc, NIL, NIL, NIL, NIL, NIL, aCposAlt,,,, oDlgFT5 )
EndIf

oGetFS5 := MsGetDados():New( 1, 1, 1, 316, nOpc, "GVM012LOK()", "GVM012TOK()",, .T.,,,, 9999,,"GVM012SDEL( oGetFS5 )",,"GVM012LDEL( oGetFS5 )",oDlgFT5)

oGetFS5:oBrowse:bSetGet := {|| GVM012TOT() }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria folder para apresentacao do total rateado  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oFolder := TFolder():New(1,1,aTitles,aPages,oDlgFT5,,,, .T., .F.,1,316,)

@ 05,20 SAY STR0018 COLOR CLR_BLUE FONT oFontArial Of oFolder:aDialogs[1] PIXEL SIZE 30 ,9  // "Honorários :"
@ 05,60 SAY oTotPercH VAR nTotPercH Picture PesqPict('FS5','FS5_PERC') COLOR CLR_RED FONT oFontArial OF oFolder:aDialogs[1] PIXEL SIZE 40,09	

@ 20,20 SAY STR0041 COLOR CLR_BLUE FONT oFontArial Of oFolder:aDialogs[1] PIXEL SIZE 30 ,9  // "Despesas:"
@ 20,60 SAY oTotPercD VAR nTotPercD Picture PesqPict('FS5','FS5_PERC') COLOR CLR_RED FONT oFontArial OF oFolder:aDialogs[1] PIXEL SIZE 40,09	

//AlignObject( oDlgFT5, { oEncFT5:oBox, oGetFS5:oBrowse }, 1, 2, {130,150} )
AlignObject( oDlgFT5, { oEncFT5:oBox, oGetFS5:oBrowse,oFolder }, 1, 2, {130,150,100} )

ACTIVATE MSDIALOG oDlgFT5 ON INIT EnchoiceBar( oDlgFT5, { || nOpcA := 1, If( oGetFS5:TudoOk().and.Obrigatorio(aGets,aTela), oDlgFT5:End(), nOpcA := 0 ) },	;
					   									{ || oDlgFT5:End() })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Confirmou a Gravação                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if nOpca == 1

	Begin Transaction
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava tabelas                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		GavGrvEnc( "FT5", nOpc )
		GVM012GRV( nOpc, aRecnos )
		
	End Transaction

endif

Return NIL 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³GVM012EXC ºAutor  ³Alexandre B. Silva  º Data ³  21/09/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exclusao  de Rateio de Apontamentos de um Assunto          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GVM012Exc                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM012Exc(cAlias,nReg,nOpc)

Local aTemp		:= {}
Local nOpcA		:= 0
Local aCposAlt	:= {}
Local aArea		:= GetArea()
Local aAreaFSL	:= FSL->(GetArea())
Local aAreaFSI	:= FSI->(GetArea())

Private oEncFT5
Private oGetFS5
Private oDlgFT5

DbSelectArea("FSL") // Apontamento de Horas
FSL->(DbOrderNickName('FSL_ASSUNT')) //Filial + Assunto + Contrato + Timekeeper
If DbSeek(xFilial("FSL")+FT5->FT5_ASSUNO)

	While !Eof() .and. FT5->FT5_ASSUNO == FSL->FSL_ASSUNT
		
		If !Empty(FSL->FSL_RATEIO).And. FSL->FSL_RATEIO == FT5->FT5_CODIGO
			MsgStop(STR0045)  //"Existem Rateios Para Esse Cadastro. Favor Reverter o Rateio Para Exclusão."
			Return Nil
	    EndIf
	
	DbSkip()
	EndDo

EndIf

RestArea( aAreaFSL )

DbSelectArea("FSI") // Apontamento de Despesas
FSI->(DbOrderNickName('FSI_ASSUNT')) //Filial + Assunto + Timekeeper + Tipo de Despesa
If DbSeek(xFilial("FSI")+FT5->FT5_ASSUNO)

   	While !Eof() .and. FT5->FT5_ASSUNO == FSI->FSI_ASSUNT

		If !Empty(FSI->FSI_RATEIO).And. FSI->FSI_RATEIO == FT5->FT5_CODIGO
			MsgStop(STR0045) //"Existem Rateios Para Esse Cadastro. Favor Reverter o Rateio Para Exclusão."
			Return Nil
		EndIf
	
	DbSkip()
	EndDo

EndIf 

RestArea( aAreaFSI )
RestArea( aArea )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Variaveis de Memoria da Enchoice                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegToMemory("FT5")
aCposAlt := { "FT5_CONTRO","FT5_ASSUNO","FT5_DESCRI","FT5_TPRAT" }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o aHeader para GetDados                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTemp 	:= GAVMAHEAD( "FS5", { "FS5_CODIGO" } )
aHeader := aTemp[ 1 ]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando aCols - FS5                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTemp := GAVMACOLS( "FS5", aHeader, nOpc, 1, xFilial("FS5") + FT5->FT5_CODIGO,;
					{ || FS5->FS5_FILIAL == xFilial("FS5") .and. ;
						 FS5->FS5_CODIGO == FT5->FT5_CODIGO} )
aCols 	:= aTemp[ 1 ]
aRecnos := aTemp[ 2 ]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia para processamento dos Gets          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlgFT5 TITLE cTitulo FROM _LIDLG, _CIDLG TO _LFDLG, _CFDLG of oMainWnd PIXEL
              
If SetMdiChild() //Tema MDIP10 montar a tela com os valores 13,1,120,250
	oEncFT5 := Msmget():New( "FT5" , nReg, nOpc, NIL, NIL, NIL, NIL,{13,1,120,250}, aCposAlt,,,, oDlgFT5 )
Else	
	oEncFT5 := Msmget():New( "FT5" , nReg, nOpc, NIL, NIL, NIL, NIL, NIL, aCposAlt,,,, oDlgFT5 )
EndIf

oGetFS5 := MsGetDados():New( 1, 1, 1, 316, nOpc, "AllwaysTrue", "AllwaysTrue",, .T.,,,, 9999,,,,,oDlgFT5)

AlignObject( oDlgFT5, { oEncFT5:oBox, oGetFS5:oBrowse }, 1, 2, {130,150} )

ACTIVATE MSDIALOG oDlgFT5 ON INIT EnchoiceBar( oDlgFT5, { || nOpcA := 1, If( oGetFS5:TudoOk(), oDlgFT5:End(), nOpcA := 0 ) },	;
					   									{ || oDlgFT5:End() })


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Confirmou a Gravação                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if nOpca == 1

	Begin Transaction
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava tabelas (ordem inversa para integridade referencial)   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		GVM012GRV( nOpc, aRecnos )
		GavGrvEnc( "FT5", nOpc )		
		
	End Transaction

endif

Return NIL 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM012LOK ³ Autor ³ Alexandre Bueno       ³ Data ³ 19/10/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao individual das linhas do acols                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVM012LOK ()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM012LOK

Local lRet 			:= .T.
Local nPosAssunt	:=	GDFieldPos("FS5_ASSUND")
Local nPosPerc		:=	GDFieldPos("FS5_PERC")  
Local nPosTpApo		:= GDFieldPos("FS5_TPAPON")
Local cAssunto		:= GDFieldGet("FS5_ASSUND")
Local nDelete		:= len(aHeader)+1
Local xi 			:= 0                                 
Local aArea			:= BMKArea("FSB,FSC")
Local cMensagem		:= ""

FSB->(DbOrderNickName("FSB_CODIGO"))
FSC->(DbOrderNickName("FSC_CODIGO"))

aEval( aCols, { | _Col | if(!aTail(_Col) .and. _Col[nPosAssunt]==cAssunto,xi++,nil)} )

If xi > 1

	cMensagem := STR0011 // "Código de Assunto já consta deste Rateio"		

Else
	
	FSB->(DbGoTo(GavRecAssu(cAssunto)[1]))
	FSC->(DbSeek(xFilial("FSC")+FSB->FSB_CONTRA))
	
	If FSC->FSC_STATUS == "4" // Contrato Encerrado
	
		cMensagem := STR0021 // "O Assunto não pode receber rateio pois o Contrato ao qual pertence está encerrado."
		
	Else

		nTotPercH :=0
		nTotPercD := 0
		
		aEval(aCols, {|x| if(!aTail(x),;
										(nTotPercH+=If(x[nPosTpApo]$'1|3',x[nPosPerc],0),;
										nTotPercD+=If(x[nPosTpApo]$'2|3',x[nPosPerc],0)),;
									nil)})

		If nTotPercH > 100                      
		
			cMensagem := STR0014 // "O percentual total de Honorários não pode ser maior que 100%."
		
		Elseif nTotPercD > 100
		
			cMensagem := STR0043 // "O percentual total de Despesas não pode ser maior que 100%."

		EndIf

	EndIf
	
EndIf

If !Empty(cMensagem)

	MsgStop(cMensagem)
	lRet := .F.
	
EndIf

BMKArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM012TOK ³ Autor ³ Alexandre Bueno       ³ Data ³ 19/10/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao geral das linhas do acols                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVM012TOK ()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM012TOK

Local lRet			:= .T.
Local cMensagem 	:= ""
Local nQtdeRat		:= 0
Local nQtdeAssO		:= 0
Local nPosAssD		:= GDFieldPos("FS5_ASSUND")

If nTotPercH == 0.00 .And. nTotPercD == 0.00

	cMensagem := STR0044 // "O Total Geral do Rateio não pode ser nulo"

ElseIf nTotPercH != 0.00 .And. nTotPercH != 100.00

	cMensagem := STR0015 // "O Total do Rateio de Honorários não perfaz 100%"

ElseIf nTotPercD != 0.00 .And. nTotPercD != 100.00

	cMensagem := STR0042 // "O Total do Rateio de Despesas não perfaz 100%"

Else

	aEval(aCols,{ | _Col | If(!aTail(_Col),(nQtdeRat++,If(_Col[nPosAssD] == M->FT5_ASSUNO,nQtdeAssO++,Nil)),Nil) } )

	If nQtdeRat != 0 .and. nQtdeRat == nQtdeAssO
	
		cMensagem := STR0017 // "Não é permitido ratear um assunto apenas para ele mesmo."
		
	EndIf

Endif

If !Empty(cMensagem)

	MsgStop(cMensagem)
	lRet := .F.
	
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM012SDEL³ Autor ³ Alexandre Bueno       ³ Data ³ 19/10/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Deleção de várias linhas do acols de uma só vez             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVM012SDEL(oObjGet) - Objeto da da Getdados                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM012SDEL( oObjGet )

Local lRet := .T.
Local nDel := Len(aHeader) + 1

aeval( aCols, { |x| x[ nDel ] := !x[ nDel ] } )
oObjGet:ForceRefresh()

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM012LDEL³ Autor ³ Alexandre Bueno       ³ Data ³ 19/10/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validação da deleção da linha do acosl                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVM012LDEL(oObjGet) - Objeto da da Getdados                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM012LDEL( oObjGet )

Local lRet := .T.

GVM012TOT()

Return lRet             

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM012Tot ³ Autor ³ Alexandre B. Silva    ³ Data ³ 05/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualizacao do totalizador de percentual rateado            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVM012Tot( )                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function GVM012TOT
                                                            
Local nDelete  	:= Len(aHeader)+1
Local nPosPerc 	:= GDFieldPos("FS5_PERC")
Local nPosTpApo := GDFieldPos("FS5_TPAPON")

If ReadVar() == "M->FS5_PERC" .Or. ReadVar() == "M->FS5_TPAPON" 
	
	nTotPercH := 0
	nTotPercD := 0
	aEval(aCols, {|x| if(!x[nDelete],;
									(nTotPercH+=If(x[nPosTpApo]$'1|3',x[nPosPerc],0),;
									nTotPercD+=If(x[nPosTpApo]$'2|3',x[nPosPerc],0)),;
								nil)})
								
	oTotPercH:Refresh()
	oTotPercD:Refresh()
	
EndIf

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM012Grv ³ Autor ³ Alexandre B. Silva    ³ Data ³ 21/10/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gravação das tabelas                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVM012Grv( nOpc )                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM012Grv(nOpc,aRecnos)
                    
Local nLenAcols := len( aCols )
Local nLenAhead := len( aHeader )
Local nLenRecno
Local lIncAlt
Local nPosField
Local nLoop1, nLoop2

#define _X3CAMPO		2
#define _X3CONTEXTO		10
#define _LINEDELETE 	nLenAhead + 1

Default aRecnos := {}
nLenRecno 		:= len( aRecnos )

FS5->( Dbsetorder( 1 ) )

if ! nOpc==5 //Exclusao
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Percorre o array ACOLS linha a linha                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	for nLoop1 := 1 to nLenACols                                        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ -Seta o flag de reclock para INCLUSAO                        ³
		//³ -Se for ALTERACAO posiciona  no reg. e muda o flag           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lIncAlt := .T.
		if nOpc==4 //Alteracao
			if nLoop1 <= nLenRecno
				FS5->( Dbgoto( aRecnos[nLoop1] ) )
				lIncAlt := .F.
			endif
		endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a linha foi deletetada (INCLUSAO e ALTERACAO)    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if ! aCols[nLoop1][_LINEDELETE]

		    FS5->( Reclock("FS5", lIncAlt) )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Percorre o array AHEADER campo a campo                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			for nLoop2 := 1 to nLenAhead

				if ! aHeader[nLoop2][_X3CONTEXTO] == "V"

					nPosField := FS5->( FieldPos( alltrim( aHeader[nLoop2][_X3CAMPO] ) ) )
					if ! nPosField == 0
						FS5->( FieldPut( nPosField, aCols[nLoop1][nLoop2] ) )
					endif
				
				endif
				
			next nLoop2
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava os campos CHAVE da tabela (ALTERACAO e INCLUSAO)       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
			FS5->FS5_FILIAL := xFilial("FS5")
			FS5->FS5_CODIGO := M->FT5_CODIGO
									
		else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Deleta o regitro individual (linha). Apenas ALTERACAO        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
			if ! lIncALt
				FS5->( Reclock("FS5", lIncAlt) )
				FS5->( Dbdelete() )	
			endif
			
		endif

		FS5->( Msunlock() )

	next nLoop1
	
else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta os regitros                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	for nLoop1 := 1 to nLenRecno
		FS5->( Dbgoto( aRecnos[ nLoop1 ] ) )
		FS5->( Reclock("FS5", .F.) )
		FS5->( Dbdelete() )	
		FS5->( Msunlock() )
	next nLoop1
	
endif
    
Return NIL              

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM012VInc³ Autor ³ Alexandre B. Silva    ³ Data ³ 16/12/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validação dos campos de contrato e assunto originais        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVM012VInc(cChave)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM012 e X3_VALID do campo FT5_ASSUNO                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM012VInc(cAssunto,cTpRat)

Local lRet 	:= .T.
Local aArea := BMKArea("FT5,FSB")

DEFAULT cTpRat := '1'

FSB->(DbOrderNickName("FSB_CODIGO"))
FT5->(DbOrderNickName("FT5_CONTRO"))

FSB->(DbSeek(xFilial("FSB")+cAssunto))

If FSB->FSB_STATUS == "5" // Assunto Encerrado

	MsgStop(STR0020) // "Assunto Encerrado. Não poderá ser utilizado para rateio."
	lRet := .F.

ElseIf cTpRat == '1' .And. FT5->(DbSeek(xFilial("FT5")+FSB->FSB_CONTRA+FSB->FSB_CODIGO+cTpRat))

	Help(" ",1,"JAGRAVADO")
	lRet := .F.
	
EndIf	

BMKArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³GVM012RAT ºAutor  ³Alexandre B. Silva  º Data ³  14/02/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rateio de apontamentos em aberto, ainda nao rateados       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GVM012Rat                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM012Rat(cAlias,nReg,nOpc)

Local lContinua		:= .F.
Local aRecsApon		:= {}
Local nQtdApon		:= 0
Local nQtdApPF		:= 0
Local cPerg			:= 'GVM12A'

If Pergunte(cPerg,.T.)

	nQtdApon := Len(aRecsApon := GVM12ApRat(@nQtdApPF,nOpc,mv_par01,mv_par02))
	
	Do Case
	
		// Sem apontamentos em aberto e sem apontamentos em pre-fatura
		Case nQtdApon == 0 .And. nQtdApPF == 0 
			
			MsgStop(STR0023) // "Não existem apontamentos para este rateio."
			
		// Sem apontamentos em aberto mas com apontamentos em pre-fatura
		Case nQtdApon == 0 .And. nQtdApPF > 0
		
			MsgStop(STR0024 + AllTrim(Str(nQtdApPF)) + STR0025 +; // "Todos os "###" apontamentos para este rateio estão em Pré-Faturas."
						If(nOpc==6,STR0026,STR0033)) // "Não será possível aplicar o rateio." // "Não será possível efetuar a reversão."
			
		// Somente com apontamentos em aberto
		Case nQtdApon > 0 .And. nQtdApPF == 0
		
			lContinua := MsgNoYes(If(nOpc == 6, STR0027, STR0034) + AllTrim(Str(nQtdApon)) + STR0028)//"Confirma o rateio para "###" apontamentos em aberto?"
																																		//"Confirma a rerversão para "
		// Com apontamentos em aberto e com apontamentos em pre-faturas
		Case nQtdApon > 0 .And. nQtdApPF > 0
		
			lContinua := MsgNoYes(STR0029 + AllTrim(Str(nQtdApPF)) + STR0030 + CRLF + ;//"Existem "###" apontamentos em Pré-Faturas."
											If(nOpc == 6,STR0027, STR0034)  + AllTrim(Str(nQtdApon)) + STR0028)//"Confirma o rateio para "###" apontamentos em aberto?"
																																		// //"Confirma a rerversão para "
	
	EndCase
		    
	If lContinua
	
		If nOpc == 6 // Rateio
		
			// Rateia os apontamentos
			MsAguarde( { || aEval(aRecsApon,{ | _aRec | GavRatApon(_aRec[1],Nil,.F.,FT5->FT5_CODIGO,_aRec[2]) } ) },;
								 STR0031 ) // "Aguarde... Rateando os apontamentos..."
			MsgAlert(STR0032)   // "Apontamentos rateados com êxito."
	
		Else // Reversao
		
				// reverte a os apontamentos
			Processa( { || GVM12Reve(aRecsApon) }, STR0035,STR0036 ) // "Aguarde..." "Revertendo os rateios..."
			MsgAlert(STR0037)   // "Rateios revertidos com êxito."
		
		EndIf
	
	EndIf

EndIf // Pergunte(cPerg,.T.)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³GVM12ApRatºAutor  ³Alexandre B. Silva  º Data ³  14/02/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Busca os recnos dos apontamentos em aberto e faz a contagemº±±
±±º          ³ dos que estao em pre-faturas                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GVM12ApRat(nQtdApPF)                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GVM12ApRat(nQtdApPF,nOpc,dDataDe,dDataAte)

Local aRet 		 := {}
Local aArea 	 := GetArea()
Local cQuery 	 := ""
Local cAliasQry  := GetNextAlias()
Local lRecursivo := GetNewPar("MV_GAVRTRC","2") == "1" // Se tem recursividade, por default nao

// Traz recnos dos apontamentos em aberto
cQuery := " Select 'FSL' ALIASAPO, R_E_C_N_O_ NUMREC "
cQuery += "   From " + RetSqlName("FSL") + " FSL "
cQuery += "  Where FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "
cQuery += "    And FSL.FSL_CONTRA = '" + FT5->FT5_CONTRO + "' "
cQuery += "    And FSL.FSL_ASSUNT = '" + FT5->FT5_ASSUNO + "' "
cQuery += "    And FSL.FSL_IDPFAT = ' ' "
cQuery += "   And FSL.FSL_DATA Between '" + dtos(dDataDe) + "' And '" + dtos(dDataAte) + "' "

If nOpc == 6 // Rateio

	cQuery += "    And FSL.FSL_APPRIM = '2' "
	If !lRecursivo // Se nao tiver recursividade, nao rateia novamente filhos de rateio
		cQuery += "   And FSL.FSL_STATUS <> '2' "
	EndIf

Else // Reversao

	cQuery += "    And FSL.FSL_APPRIM = '1' "
	cQuery += "    And FSL.FSL_RATEIO = '" + FT5->FT5_CODIGO + "' "
	
EndIf

cQuery += "    And FSL.D_E_L_E_T_ = ' ' "

cQuery += " Union "
cQuery += " Select 'FSI' ALIASAPO, R_E_C_N_O_ NUMREC "
cQuery += "   From " + RetSqlName("FSI") + " FSI "
cQuery += "  Where FSI.FSI_FILIAL = '" + xFilial("FSI") + "' "
cQuery += "    And FSI.FSI_CONTRA = '" + FT5->FT5_CONTRO + "' "
cQuery += "    And FSI.FSI_ASSUNT = '" + FT5->FT5_ASSUNO + "' "
cQuery += "    And FSI.FSI_IDPFAT = ' ' "
cQuery += "   And FSI.FSI_DATA Between '" + dtos(dDataDe) + "' And '" + dtos(dDataAte) + "' "

If nOpc == 6 // Rateio

	cQuery += "    And FSI.FSI_APPRIM = '2' "
	If !lRecursivo // Se nao tiver recursividade, nao rateia novamente filhos de rateio
		cQuery += "   And FSI.FSI_STATUS <> '2' "
	EndIf

Else // Reversao

	cQuery += "    And FSI.FSI_APPRIM = '1' "
	cQuery += "    And FSI.FSI_RATEIO = '" + FT5->FT5_CODIGO + "' "
	
EndIf

cQuery += "    And FSI.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

If Select(cAliasQry) > 0
	(cAliasQry)->(DbCloseArea())
EndIf

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)

TcSetField(cAliasQry,"NUMREC","N",12,0)

(cAliasQry)->(DbGoTop())

(cAliasQry)->(DbEval( { || aAdd(aRet,{(cAliasQry)->NUMREC,(cAliasQry)->ALIASAPO }) } ))

(cAliasQry)->(DbCloseArea())

// Traz quantidade de apontamentos em pre-faturas
cQuery := " Select Count(*) QUANT "
cQuery += "   From " + RetSqlName("FSL") + " FSL "
cQuery += "  Where FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "
cQuery += "    And FSL.FSL_CONTRA = '" + FT5->FT5_CONTRO + "' "
cQuery += "    And FSL.FSL_ASSUNT = '" + FT5->FT5_ASSUNO + "' "
cQuery += "    And FSL.FSL_IDPFAT != ' ' "
cQuery += "   And FSL.FSL_DATA Between '" + dtos(dDataDe) + "' And '" + dtos(dDataAte) + "' "

If nOpc == 6

	cQuery += "    And FSL.FSL_APPRIM = '2' "

Else

	cQuery += "    And FSL.FSL_APPRIM = '1' "
	cQuery += "    And FSL.FSL_RATEIO = '" + FT5->FT5_CODIGO + "' "

EndIf

cQuery += "    And FSL.D_E_L_E_T_ = ' ' "
cQuery += " Union "
cQuery := " Select Count(*) QUANT "
cQuery += "   From " + RetSqlName("FSI") + " FSI "
cQuery += "  Where FSI.FSI_FILIAL = '" + xFilial("FSI") + "' "
cQuery += "    And FSI.FSI_CONTRA = '" + FT5->FT5_CONTRO + "' "
cQuery += "    And FSI.FSI_ASSUNT = '" + FT5->FT5_ASSUNO + "' "
cQuery += "    And FSI.FSI_IDPFAT != ' ' "
cQuery += "   And FSI.FSI_DATA Between '" + dtos(dDataDe) + "' And '" + dtos(dDataAte) + "' "

If nOpc == 6

	cQuery += "    And FSI.FSI_APPRIM = '2' "

Else

	cQuery += "    And FSI.FSI_APPRIM = '1' "
	cQuery += "    And FSI.FSI_RATEIO = '" + FT5->FT5_CODIGO + "' "

EndIf

cQuery += "    And FSI.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)

TcSetField(cAliasQry,"QUANT","N",12,0)

nQtdApPF := (cAliasQry)->QUANT
(cAliasQry)->(DbSkip())
nQtdApPF += (cAliasQry)->QUANT

(cAliasQry)->(DbCloseArea())

RestArea(aArea)

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³GVM12Reve ºAutor  ³Alexandre B. Silva  º Data ³  12/03/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Faz a reversao de rateio de apontamentos                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GVM12Reve(aRecsApo)                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GVM12Reve(aRecsApo)

Local cQuery 	:= ""
Local cAliasQry := GetNextAlias()
Local aArea 	:= GetArea()
Local nLoop		:= 0
Local nLenRec	:= Len(aRecsApo)
Local cAlias	:= ''
Local nRecno	:= 0

ProcRegua(nLenRec * 2)

If Select(cAliasQry) > 0
	(cAliasQry)->(DbCloseArea())
EndIf

For nLoop := 1 To nLenRec

	nRecno := aRecsApo[nLoop][1]
	cAlias := aRecsApo[nLoop][2]

	Begin Transaction

		(cAlias)->(DbGoTo(nRecno))
	
		IncProc(STR0038) // "Revertendo rateios..."
	
		cQuery := "Select R_E_C_N_O_ NUMREC "
		cQuery += "  From " + RetSqlName(cAlias) + " " 
		cQuery += " Where " + cAlias + "_FILIAL = '" + xFilial(cAlias) + "' "
		cQuery += "   And " + cAlias + "_IDPAI = '" + (cAlias)->&(cAlias+'_MSIDEN') + "' "
		cQuery += "   And " + cAlias + "_STATUS = '2' " 
		cQuery += "   And D_E_L_E_T_ = ' ' "
		
		cQuery := ChangeQuery(cQuery)
		
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)
		
		TcSetField(cAliasQry,"NUMREC","N",12,0)
		
		(cAliasQry)->(DbGoTop())
		
		If !(cAliasQry)->(Eof())
		
			While !(cAliasQry)->(Eof())
			
				(cAlias)->(DbGoTo((cAliasQry)->NUMREC))

				// Trata campos memo
				MSMM( (cAlias)->&(cAlias+"_CODRAT"),,,,2,,,,,"FTZ" ) // Apaga memo 
				MSMM( (cAlias)->&(cAlias+"_CODRLI"),,,,2,,,,,"FTZ" ) // Apaga memo 

				(cAlias)->(RecLock(cAlias,.F.))
				(cAlias)->(DbDelete())
				(cAlias)->(MsUnlock())
				
				(cAliasQry)->(DbSkip())
				
			EndDo
			
		EndIf
		
		(cAliasQry)->(DbCloseArea())
	
		(cAlias)->(DbGoTo(nRecno))
		
		IncProc(STR0039) // "Revertendo retificações automáticas..."
	
		cQuery := "Select R_E_C_N_O_ NUMREC "
		cQuery += "  From " + RetSqlName("FS8") + " FS8 "
		cQuery += " Where FS8_FILIAL = '" + xFilial("FS8") + "' "
		cQuery += "   And FS8_ALIAS = '" + cAlias + "' "
		cQuery += "   And FS8_IDPAI = '" + (cAlias)->&(cAlias+'_MSIDEN') + "' "
		cQuery += "   And FS8_CODCRI = '014' " 
		cQuery += "   And D_E_L_E_T_ = ' ' "
		
		cQuery := ChangeQuery(cQuery)
		
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)
		
		TcSetField(cAliasQry,"NUMREC","N",12,0)
		
		(cAliasQry)->(DbGoTop())
		
		If !(cAliasQry)->(Eof())
		
			While !(cAliasQry)->(Eof())
			
				FS8->(DbGoTo((cAliasQry)->NUMREC))
				FS8->(RecLock("FS8",.F.))
				FS8->(DbDelete())
				FS8->(MsUnlock())
				
				(cAliasQry)->(DbSkip())
				
			EndDo
			
		EndIf
		
		(cAliasQry)->(DbCloseArea())
		
		(cAlias)->(DbGoTo(nRecno))
		(cAlias)->(RecLock(cAlias,.F.))
		(cAlias)->&(cAlias+'_SALDO')  := If(cAlias=='FSL',FSL->FSL_HRCENT,FSI->FSI_QUANT)
		(cAlias)->&(cAlias+'_APPRIM') := '2'
		(cAlias)->&(cAlias+'_RATEIO') := ' '
		(cAlias)->&(cAlias+'_TIPRAT') := ' '
		(cAlias)->(MsUnlock())
		
	End Transaction

Next nLoop

RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MenuDef    | Autor ³ Alexandre B. Silva  ³ Data ³14/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Menu funcional                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MenuDef                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM009                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MenuDef

Local aRotina := 	{ 	{ STR0002, "AxPesqui",    0,	1    },;		// "Pesquisar"
						{ STR0003, "GVM012Vis",   0,	2    },;		// "Visualizar"
						{ STR0004, "GVM012Inc",   0,	3,	 },;		// "Incluir"
						{ STR0005, "GVM012Alt",   0,	4,	 },;		// "Alterar"
						{ STR0006, "GVM012Exc",   0,	5,	 },;		// "Excluir"					
						{ STR0022, "GVM012Rat",   0,	4,	0, .F. },;	// "Ratear"
						{ STR0040, "GVM012Rat",   0, 	4,  0, .F. } }		//	"Reverter"

Return(aRotina)
