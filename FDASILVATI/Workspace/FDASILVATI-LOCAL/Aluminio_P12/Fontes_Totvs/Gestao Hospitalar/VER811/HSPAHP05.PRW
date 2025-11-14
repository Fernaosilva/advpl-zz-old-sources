#INCLUDE "HSPAHP05.ch"
#include "protheus.CH"
#include "colors.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHP05  º Autor ³ Manoel Filho       º Data ³  18/01/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Alteração de Dados e Fechamento de Boletim                 ¹±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAHP05() 

cAlias := "GAD"
nOpcg  := 4
aRotina := {	{OemtoAnsi(STR0001),	"HS_PESQ()",		0,	1},;	//"Pesquisar"
           		{OemtoAnsi(STR0002),	"HS_P05(4)",		0,	4},;	//"Alterar"
          			{OemtoAnsi(STR0041),	"HS_P05Lege",	0,	6}}		//"Legenda"

cCadastro := OemToAnsi(STR0003) //"Alteração de Dados e Fechamento de Boletim"
lSai  := .F.   
nOpca := 0

SetPrvt("nOpc,nOpcg,aVetTipD","nLinhas")

Private AHEADER  := {}, ACOLS := {}

DbSelectArea("GAD")

mBrowse( 6, 1,22,75,"GAD",,'GAD_FECBOL == "1" ')

Return NIL


//******************************
Function HS_P05(cAlias,nReg,nOpc)

Local bCampo  	:= { |nCPO| Field(nCPO) }
Local nCntFor 	:= 0, _ni:= 0
Local lRet					:= .T.
Local oDlg					:= NIL
Local aCposVis :=	{}
Local aCposAlt	:=	{}

aGets := {}  // matriz que contem os campos que vao receber digitacao na enchoice
aTela := {}  // matriz que contem os campos que vao aparecer na enchoice

SetPrvt("wVar")
Private aTELA[0][0],aGETS[0] 
Private AHEADER := {}, ACOLS := {}
Private cTudOK  := cFieldOk := "Allwaystrue()"
Private cLinOk  := "HS_LINOK()"
Private lBolFec
Private lAteRpd
Private lWhenIn

aRotina := {	{OemtoAnsi(""),	"", 0 , 1},; 
           		{OemtoAnsi(""),	"", 0 , 2},;
           		{OemtoAnsi(""),	"", 0 , 3},;
           		{OemtoAnsi(""),	"", 0 , 4,2},;
           		{OemtoAnsi(""),	"", 0 , 5,1}} 

lAteRpd  := GAD->GAD_ATERPD == "1"   // Vars private necessarias para o valid.
lBolFec  := GAD->GAD_FECBOL == "1"
lWhenInt	:= GAD->GAD_ATENDI == "0"
RegToMemory("GAD", .F.)

DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("GAX03")
nUsado := 2
nOpc   := 4
nOpcG  := 4   
Altera := .T.
Inclui := .F.
Aadd(aHeader,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
x3_tamanho, x3_decimal,x3_valid,;
x3_usado, x3_tipo, x3_arquivo, x3_context, x3_Relacao, x3_reserv } )
wVar  := "M->"+x3_campo
&wVar := CriaVar(x3_campo)

DbGoTop()
DbSeek("GAX04")
Aadd(aHeader,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
x3_tamanho, x3_decimal,x3_valid,;
x3_usado, x3_tipo, x3_arquivo, x3_context, x3_Relacao, x3_reserv } )
wVar  := "M->"+x3_campo
&wVar := CriaVar(x3_campo)

DbSelectArea("GAX")
DbGotop()
DbSeek(xFilial("GAX")+M->GAD_REGATE)
aCols := {}
IF FOUND()
   For nCntFor := 1 TO FCount()
       M->&(EVAL(bCampo,nCntFor)) := FieldGet(nCntFor)
   Next          
   While !eof() .and. GAX->GAX_REGATE == M->GAD_REGATE
         AADD(aCols,Array(nUsado+1))
         For _ni:=1 to 1
             aCols[Len(aCols),_ni] := FieldGet(FieldPos(aHeader[_ni,2]))
             &("M->"+fieldname(FieldPos(aHeader[_ni,2])))   := FieldGet(FieldPos(aHeader[_ni,2]))
         Next                      
         DbSelectArea("GAR")
         DbSeek(xFilial("GAR")+GAX->GAX_CODAIH)  
         aCols[Len(aCols),nUsado]:= GAR->GAR_DESC
         aCols[Len(aCols),nUsado+1]:=.F.
         DbSelectArea("GAX")
         dbSkip()
    Enddo
  Else
    DbSelectArea("GAX")
    aCols:={Array(nUsado+1)}
    aCols[1,nUsado+1]:=.F.
    For _ni:=1 to nUsado
        aCols[1,_ni]:=CriaVar(aHeader[_ni,2])
    Next
Endif    

aCposVis := {	"GAD_REGATE",;
														"GAD_NOME",;
														"GAD_DATATE",;
														"GAD_HORATE",;
														"GAD_CODCLI",;
														"GAD_CODESP",;
														"GAD_NOMESP",;
														"GAD_CODCRM",;
														"GAD_NOMMED",;
														"GAD_REINTE",;
														"GAD_DATALT",;
														"GAD_HORALT",;
														"GAD_TPALTA",;
														"GAD_DESALT",;
														"GAD_CIDALT",;
														"GAD_DESCID",;
														"GAD_CIDCMP",;
														"GAD_FECBOL" }

aCposAlt := {	"GAD_FECBOL" }

DbSelectArea("GAD")

DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0010) From 9,14 to 34,93	of oMainWnd	 //"Fechamento de Boletim"

@ 011,000 FOLDER oFolder SIZE 313,178 OF oDlg PROMPTS STR0011,STR0012 PIXEL //"Dados Gerais"###"Procedimentos"
	
&& Abas do Folder
INIFOLDER("oFolder")

FS_ABA(1)

Enchoice("GAD",nReg,nOpc, , , , aCposVis,{00,00,166,310}, aCposAlt, , , , , oFolder:aDialogs[1], , , , ,.T.)

FS_ABA(2)
	
oGetDados:=MsGetDados():New(00,00,166,310,nOpcG,cLinOk,cTudOk,"",.T.,,,,,cFieldOk,,,,oFolder:aDialogs[2])   
oGetDados:oBrowse:bChange := {|| HS_LmpP5() }
	
oFolder:bSetOption := {|| FS_SETOPT(oFolder:nOption) }
oFolder:bChange    := {|| FS_ABA(oFolder:nOption) }
		

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,	{|| nOpca := FS_VLDP05(), Iif(nOpca == 1, oDlg:End(),)},; 
																																																										{|| oDlg:End(), FS_ABA(1) })
    
If nOpca == 1
	If ExistBlock("HSCFGP05")
		lRet := Execblock("HSCFGP05", .F., .F.,Nil)
	Endif

	If lRet
 	FS_GRAVAL()
 Endif

	If ExistBlock("HSGCFP05")
		Execblock("HSGCFP05", .F., .F.,Nil)
	Endif

Endif   

Return 

/**************************/
Static Function FS_GRAVAL()

Local i 					:= 0
Local bCampo	:= { |nCPO| Field(nCPO) }

DbSelectArea("GAD")

Begin Transaction

RecLock("GAD",.F.)
For i := 1 To FCount()

	If "FILIAL"$Field(i)
		FieldPut(i,xFilial("GAD"))
	Else
		FieldPut(i,M->&(EVAL(bCampo,i)))
	Endif

Next i
MsUnlock()

For i:=1 to len(aCols)
	dbselectArea("GAX")
	wProcura := dbseek(xFilial("GAX")+M->GAD_REGATE+aCols[i,1])
	If aCols[i,len(aCols[i])] .And. wProcura // exclusao
		RecLock("GAX",.F.,.T.)
		dbdelete()
		MsUnlock()
		WriteSx2("GAX")
	Else
		If !aCols[i,len(aCols[i])] .and. Alltrim(aCols[i,1]) <> ""
			RecLock("GAX",If(wProcura,.F.,.T.))
			GAX->GAX_FILIAL := xFilial("GAX")
			GAX->GAX_REGATE := M->GAD_REGATE
			GAX->GAX_CODAIH := aCols[i,1]
			MsUnlock()
		Endif
	Endif
Next

End Transaction

Return .T.
                                          
Static Function INIFOLDER(oObj)

Local i:=0 , nOpcA := Len(&(oObj):aDialogs)

For i:=1 to nOpcA
	DEFINE SBUTTON  FROM 1000,1000 TYPE 13 ACTION .t.  ENABLE OF &(oObj):aDialogs[i]
Next

Return

////////////////////////////
Static Function FS_ABA(nAba,lVz)
//aHeader := {}
If nAba == 1
	
EndIf    
Return

///////////////////////////////
Static Function FS_SETOPT(nAba,lVz)

If nAba == 1
	
	if lVz
		//      aColsPropr   := Aclone( aCols )
	Else
		//      aColsTotal   := Aclone( aCols )
	Endif
	
Else
	
	//   aColsPropr   := Aclone( aCols )
	
EndIf


//Função de Validação de Linhas da GetDados de Procedimentos
Function HS_LINOK()
Local lOk := 0
for lOk := 1 to Len(aCols)
    if empty(alltrim(aCols[lOk,1])) .and. !aCols[lOk,len(aCols[lOk])]
       Return .f.
    Endif
Next
Return .t.

//Função de Validação de Linhas da GetDados de Procedimentos
Function HS_LmpP5()
if empty(alltrim(aCols[n,1]))
   aCols[n,2]  := Space(45)
   M->GAX_DESC := Space(45)        
   oGetDados:oBrowse:Refresh()
endif
Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 		³FS_VLDP05 ³ Autor ³ Robson Ramiro A Olivei³ Data ³ 06/12/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida os dados da rotina                              		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	  ³ FS_VLDP05                                           					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	   	 ³ P05                                          												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FS_VLDP05

Local nRetorno := 1

If M->GAD_FECBOL == "1" .and. Empty(M->GAD_TPALTA)
	nRetorno := 0
	MsgStop(STR0042) //"Nao e possivel fechar o boletim para um paciente sem alta !"
Endif

Return nRetorno

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³HS_P05Lege ³ Autor ³ Robson Ramiro A.Olive³ Data ³ 06.12.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria uma janela contendo a legenda da mBrowse              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ P05                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function HS_P05Lege

Local aLegenda := {	{	'ENABLE',		OemtoAnsi(STR0043) } ,;			//"Boletim Aberto"
																				{	'DISABLE',	OemtoAnsi(STR0044) } } 			//"Boletim Fechado"

BrwLegenda(cCadastro,OemToAnsi(STR0041),aLegenda) //"Legenda"

Return .T.