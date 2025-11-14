#INCLUDE "BPM015.CH"
#INCLUDE "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ   F
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ BPM015   ³ Autor ³ Aline Correa do Vale  ³ Data ³29.01.2007  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cadastro de Formularios                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
Function BPM015()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private oPermForm
Private oAcesForm
Private cCadastro := OemToAnsi(STR0001) //Formularios"
Private aRotina	:= {}

//Realiza ajustes no SX3
//Ver fonte BPMXFUN
 BPMFixSX3()

oPermForm := BPMPermForms():New()
oAcesForm := BPMAcesForm():New()
If oPermForm:PermVisualizacao() .Or. oPermForm:PermAlteracao()
	Aadd(aRotina,{OemToAnsi(STR0002),"AxPesqui"  , 0, 1, 0, .F.})		//"Pesquisar"
	Aadd(aRotina,{OemToAnsi(STR0003),"B015AltExc", 0, 2, 0, .T.})		//"Visualizar"
Endif
If oPermForm:PermInclusao()
	Aadd(aRotina,{OemToAnsi(STR0004),"B015Inclui", 0, 3, 0, nil})		//"Incluir"
Endif
If oPermForm:PermAlteracao() .And. oPermForm:PermVisualizacao()
	Aadd(aRotina,{OemToAnsi(STR0005),"B015AltExc", 0, 4, 0, nil})		//"Alterar"
Endif
If oPermForm:PermExclusao()
	Aadd(aRotina,{OemToAnsi(STR0006),"B015AltExc", 0, 5, 0, nil})		//"Excluir"
Endif
If oPermForm:PermCopia() .And. oPermForm:PermVisualizacao()
	Aadd(aRotina,{OemToAnsi(STR0018),"B015AltExc", 0, 6, 0, nil})		//"Copiar"
Endif
If oPermForm:PermVisualizacao()
	Aadd(aRotina,{OemToAnsi(STR0007),"B015Montar", 0, 7, 0, nil})		//"Montar"
	Aadd(aRotina,{"Preview html"    ,"B015Montar", 0, 8, 0, nil})		//"Preview Html"
Endif
If oPermForm:PermVisualizacao() .Or. oPermForm:PermAlteracao()
	Aadd(aRotina,{"Permissão","B015Permis"  , 0, 3, 0, .F.})
Endif

mBrowse(6, 1, 22, 75, "IPB")
oPermForm:Free()
oAcesForm:Free()
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³B015Permis³ Autor ³ Marcello              ³ Data ³03.10.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de Tratamento das permissoes aos formularios         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias do arquivo                                     ³±±
±±³          ³ExpN2: Registro do Arquivo                                  ³±±
±±³          ³ExpN3: Opcao da MBrowse                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function B015VerPerm()
Local lRet := .F.

lRet := oAcesForm:VerPermForm(IPB->IPB_CODIGO,__cUserID)
If !lRet
	MsgAlert(STR0021 + " " + Alltrim(IPB->IPB_NOME) + ".",STR0020)		//"Operacao permitida somente a usuarios com acesso ao formulario
Endif
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³B015Permis³ Autor ³ Marcello              ³ Data ³03.10.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de Tratamento das permissoes aos formularios         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias do arquivo                                     ³±±
±±³          ³ExpN2: Registro do Arquivo                                  ³±±
±±³          ³ExpN3: Opcao da MBrowse                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function B015Permis(cAlias,nReg,nOpc)
If B015VerPerm()
	oAcesForm:PermForms(IPB->IPB_CODIGO,.F.,.T.)
	If !(oAcesForm:VerPermForm(IPB->IPB_CODIGO,__cUserID))
		If MsgYesNo(STR0019,STR0020)		//"A permissao a este formulario para o usuário atual foi retirada. Este formulario nao mais lhe estara disponivel. Deseja restaurar a permissao"  "BPM - Acesso"
			oAcesForm:IncPermForm(IPB->IPB_CODIGO,__cUserID)
		Endif
	Endif
Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³B015Inclui³ Autor ³ Aline Correa do Vale  ³ Data ³29.01.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de Tratamento da Inclusao                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias do arquivo                                     ³±±
±±³          ³ExpN2: Registro do Arquivo                                  ³±±
±±³          ³ExpN3: Opcao da MBrowse                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function B015Inclui(cAlias,nReg,nOpc)

Local aSize      := MsAdvSize()
Local oGetDad1
Local oGetDad2
Local oGetDad3
Local cCpo       := ""
Local aPosObj    := {}
Local aObjects   := {}
Local aArea      := GetArea()
Local aTitles    := {OemToAnsi(STR0011),OemToAnsi(STR0008),OemToAnsi(STR0009),OemToAnsi(STR0010)} //'Propriedades/Cabeçalho/Itens/Rodapé
Local cOldFilter := ''
Local nPosDoc	 := 0
Local nX         := 0
Local nY         := 0
Local nOpcA      := 0
Local nOpcX      := 0
Local nSaveSX8   := GetSX8Len()
Local oDlg
Local aCpos      := {}
Local aAlter1    := {}
Local aAlter2    := {}
Local aAlter3    := {}

Local aHeader    := {}
Local aCols      := {}
Local aHeader1   := {}
Local aCols1     := {}
Local aHeader2   := {}
Local aCols2     := {}
Local aHeader3   := {}
Local aCols3     := {}
Local oFolder

Local oPnlBtn
Local oBtnEnc
Local oBtnGrv

Private aTELA[0][0],aGETS[0]


nOpcX := aRotina[nOpc,4]

dbSelectArea('IPB')
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpa algum filtro do IPB                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('IPB')
cOldFilter := dbFilter()
dbClearFilter()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem da Variaveis de Memoria                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 To FCount()
	cCpo := AllTrim(FieldName(nX))
	M->&(cCpo) := CriaVar(cCpo)
	Aadd(aCpos,cCpo)
Next nX
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem do aHeader e aCols (1) usando a Funcao FillGetDados  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
MsSeek("IPC")
While ( !Eof() .And. SX3->X3_ARQUIVO == "IPC" )
	If ( X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL ) .and. AllTrim(SX3->X3_CAMPO) != "IPC_CODIGO"
		Aadd(aHeader,{ TRIM(X3Titulo()),;
			TRIM(SX3->X3_CAMPO),;
			SX3->X3_PICTURE,;
			SX3->X3_TAMANHO,;
			SX3->X3_DECIMAL,;
			SX3->X3_VALID ,;
			SX3->X3_USADO,;
			SX3->X3_TIPO,;
			SX3->X3_F3,;
			SX3->X3_CONTEXT,;
			SX3->X3_CBOX,;
			SX3->X3_RELACAO } )
	EndIf
	If AllTrim(SX3->X3_CAMPO) != "IPC_CODIGO/IPC_ITEM"
		Aadd(aAlter1,AllTrim(SX3->X3_CAMPO))
	EndIf
	dbSelectArea("SX3")
	dbSkip()
EndDo

dbSelectArea("IPC")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Sintaxe da FillGetDados(nOpcX,Alias,nOrdem,cSeek,bSeekWhile,uSeekFor,aNoFields,aYesFields,lOnlyYes,cQuery,bMontCols,lEmpty,aHeaderAux,aColsAux,bAfterCols,bBeforeCols,bAfterHeader,cAliasQry |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FillGetDados(nOpcX,"IPC",1,,,,{'IPC_CODIGO'}/*aNoFields*/,,,,,.T.,,,,,)
//aCols[1][aScan(aHeader,{|x| Trim(x[2])=="IPC_ITEM"})] := StrZero(1,Len(IPC->IPC_ITEM))

aHeader1 := aClone(aHeader)
aCols1   := aClone(aCols)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem do aHeader e aCols (2) usando a Funcao FillGetDados  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeader:= {}
aCols  := {}

dbSelectArea("SX3")
dbSetOrder(1)
MsSeek("IPD")
While ( !Eof() .And. SX3->X3_ARQUIVO == "IPD" )
	If ( X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL ) .and. AllTrim(SX3->X3_CAMPO) != "IPD_CODIGO"
		Aadd(aHeader,{ TRIM(X3Titulo()),;
			TRIM(SX3->X3_CAMPO),;
			SX3->X3_PICTURE,;
			SX3->X3_TAMANHO,;
			SX3->X3_DECIMAL,;
			SX3->X3_VALID ,;
			SX3->X3_USADO,;
			SX3->X3_TIPO,;
			SX3->X3_F3,;
			SX3->X3_CONTEXT,;
			SX3->X3_CBOX,;
			SX3->X3_RELACAO } )
	EndIf
	If AllTrim(SX3->X3_CAMPO) != "IPD_CODIGO"
		Aadd(aAlter2,AllTrim(SX3->X3_CAMPO))
	EndIf
	dbSelectArea("SX3")
	dbSkip()
EndDo

dbSelectArea("IPD")
dbSetOrder(1)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Sintaxe da FillGetDados(nOpcX,Alias,nOrdem,cSeek,bSeekWhile,uSeekFor,aNoFields,aYesFields,lOnlyYes,cQuery,bMontCols,lEmpty,aHeaderAux,aColsAux,bAfterCols,bBeforeCols,bAfterHeader,cAliasQry |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FillGetDados(nOpcX,"IPD",1,,,,{'IPD_CODIGO'},,,,,.T.,,,,,)
//aCols[1][aScan(aHeader,{|x| Trim(x[2])=="IPD_ORDEM"})] := StrZero(1,Len(IPD->IPD_ORDEM))

aHeader2  := aClone(aHeader)
aCols2    := aClone(aCols)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem do aHeader e aCols (3) usando a Funcao FillGetDados  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeader:= {}
aCols  := {}

dbSelectArea("SX3")
dbSetOrder(1)
MsSeek("IPE")
While ( !Eof() .And. SX3->X3_ARQUIVO == "IPE" )
	If ( X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL ) .and. AllTrim(SX3->X3_CAMPO) != "IPE_CODIGO"
		Aadd(aHeader,{ TRIM(X3Titulo()),;
			TRIM(SX3->X3_CAMPO),;
			SX3->X3_PICTURE,;
			SX3->X3_TAMANHO,;
			SX3->X3_DECIMAL,;
			SX3->X3_VALID ,;
			SX3->X3_USADO,;
			SX3->X3_TIPO,;
			SX3->X3_F3,;
			SX3->X3_CONTEXT,;
			SX3->X3_CBOX,;
			SX3->X3_RELACAO } )
	EndIf
	If AllTrim(SX3->X3_CAMPO) != "IPE_CODIGO"
		Aadd(aAlter3,AllTrim(SX3->X3_CAMPO))
	EndIf
	dbSelectArea("SX3")
	dbSkip()
EndDo
dbSelectArea("IPE")
dbSetOrder(1)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Sintaxe da FillGetDados(nOpcX,Alias,nOrdem,cSeek,bSeekWhile,uSeekFor,aNoFields,aYesFields,lOnlyYes,cQuery,bMontCols,lEmpty,aHeaderAux,aColsAux,bAfterCols,bBeforeCols,bAfterHeader,cAliasQry |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FillGetDados(nOpcX,"IPE",1,,,,{'IPE_CODIGO'},,,,,.T.,,,,,)
//aCols[1][aScan(aHeader,{|x| Trim(x[2])=="IPE_ORDEM"})] := StrZero(1,Len(IPE->IPE_ORDEM))

aHeader3  := aClone(aHeader)
aCols3    := aClone(aCols)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a tela principal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aObjects := {}
aAdd( aObjects, { 300,300, .t., .t. } )

aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )

DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],00 To aSize[6],aSize[5] OF oMainWnd PIXEL
/*Enchoice ( < cAlias > , [ nReg ] , < nOpc > , [ aCRA ] , [ cLetras ] , [ cTexto ] , [ aAcho ] , [ aPos ] , [ aCpos ] ,
 [ nModelo ] , [ nColMens ] , [ cMensagem ] , [ cTudoOk ] , [ oWnd ] , [ lF3 ] , [ lMemoria ] , [ lColumn ] , [ caTela ] , [ lNoFolder ] , [ lProperty ] ) --> Nil
  [<oFolder> := ] TFolder():New( <nRow>, <nCol>,;
             [\{<cPrompt>\}], \{<cDlgName1> [,<cDlgNameN>]\},;
             <oWnd>, <nOption>, <nClrFore>, <nClrBack>, <.lPixel.>,;
             <.lDesign.>, <nWidth>, <nHeight>, <cMsg> )
*/	
//	oFolder 1:= TFolder():New(aPosObj[3,1],aPosObj[3,2],aTitles,{'','',''},oDlg,,,,.T.,.F.,aPosObj[3,4]-aPosObj[3,2],aPosObj[3,3]-aPosObj[3,1])
//oFolder := TFolder():New(20,3,aTitles,{'','',''},oDlg,,,,.T.,.F.,aPosObj[3,4]-aPosObj[3,2],aPosObj[3,3]-aPosObj[3,1])	

oPnlBtn := BPMBarBtn():New(oDlg,"T")
oBtnEnc := oPnlBtn:AddBtn(STR0022,STR0023,{||(nOpcA:=2,oDlg:End())})		//"Encerrar","Encerrar esta operacao"
oBtnGrv := oPnlBtn:AddBtn(STR0024,STR0025,{|| If(Obrigatorio(aGets,aTela) .And. B015TudOk(nOpcx),(nOpcA:=1,oDlg:End()),nOpcA:=0)})		//"Gravar","Grava os dados do novo formulario"

oFolder := TFolder():New(0,0,aTitles,{'','','',''},oDlg,,,,.T.,.F.)	
oFolder:align:= CONTROL_ALIGN_ALLCLIENT
    
EnChoice( cAlias ,nReg, nOpcx, , , , , APOSOBJ[1], aCpos , nOpcx,,,,oFolder:aDialogs[1])
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define as posicoes da Getdados a partir do folder    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aHeader  := aClone(aHeader3)
aCols    := aClone(aCols3)

//oGetDad3 := MSGetDados():New(0,0,aPosObj[1][3],aPosObj[1][4],nOpcx,'B015LOk2','B015TOk2','',.T.,aAlter,,.T.,900,'B015COK',,,,oFolder:aDialogs[4])
oGetDad3 := MsNewGetDados():New(0,0,aPosObj[1][3],aPosObj[1][4],GD_INSERT+GD_DELETE+GD_UPDATE,"AllwaysTrue()","AllwaysTrue()",'+IPE_ORDEM',aAlter3,,,,,,oFolder:aDialogs[4],aHeader3,aCols3)
oGetDad3 :oBrowse:lDisablePaint := .T.
oGetDad3:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
oGetDad3:lF3Header = .T.

aHeader  := aClone(aHeader2)
aCols    := aClone(aCols2)
//oGetDad2 := MSGetDados():New(0,0,aPosObj[1][3],aPosObj[1][4],nOpcx,'B015LOk2','B015TOk2','+IPD_ORDEM',.T.,aAlter,,.T.,900,'B015COK',,,,oFolder:aDialogs[3])
//MsNewGetDados():New(nSuperior,nEsquerda,nInferior,nDireita,nOperacao,cLinhaOk,cTudoOk,cIniCpos,aAlter,nFreeze,nMax,cCampoOk,cSuperApagar,cApagaOk,oWnd,aHeader,aCols)
//	oBrw := MsNewGetDados():New(0,0,100,100,If(::cAcao$"1,2",GD_INSERT+GD_DELETE+GD_UPDATE,),"AllwaysTrue()","AllwaysTrue()","+IP7_ITEM",aCposAlt,,,,,,oWindow,aHeadIP7,aColsIP7)

oGetDad2 := MsNewGetDados():New(0,0,aPosObj[1][3],aPosObj[1][4],GD_INSERT+GD_DELETE+GD_UPDATE,"AllwaysTrue()","AllwaysTrue()",'+IPD_ORDEM',aAlter2,,,,,,oFolder:aDialogs[3],aHeader2,aCols2)
oGetDad2 :oBrowse:lDisablePaint := .T.
oGetDad2:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
oGetDad2:lF3Header = .T.
oGetDad2:ForceRefresh()

aHeader  := aClone(aHeader1)
aCols    := aClone(aCols1)
oGetDad1 := MsNewGetDados():New(0,0,aPosObj[1][3],aPosObj[1][4],GD_INSERT+GD_DELETE+GD_UPDATE,"AllwaysTrue()","AllwaysTrue()",'+IPC_ITEM',aAlter1,,,,,,oFolder:aDialogs[2],aHeader1,aCols1)
//oGetDad1 := MSGetDados():New(0,0,aPosObj[1][3],aPosObj[1][4],nOpcx,'B015LOk1','B015TOk1','+IPC_ITEM',.T.,,,.T.,900,'B015COK',,,,oFolder:aDialogs[2])
oGetDad1 :oBrowse:lDisablePaint := .T.
oGetDad1:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
oGetDad1:ForceRefresh()

oFolder:bSetOption:={|nAtu| B015Fld(nAtu,oFolder:nOption,oFolder,{oGetDad1,oGetDad2,oGetDad3})}

ACTIVATE MSDIALOG oDlg

If nOpcA == 1
	Begin Transaction    
	 	B015Grv(1,{oGetDad1,oGetDad2,oGetDad3})
		EvalTrigger()
	End Transaction
Else
    While ( GetSX8Len() > nSaveSX8 )
		RollBackSX8()
	EndDo
EndIf
MsUnLockAll()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna o filtro original                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cOldFilter)
	dbSelectArea(cAlias)
	Set Filter To &cOldFilter
EndIf

RestArea(aArea)

Return(.T.)  
   



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³B015AltExc³ Autor ³ Aline Correa do Vale  ³ Data ³01.02.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de Tratamento da Visualizacao / Alteracao / Exclusao ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias do arquivo                                     ³±±
±±³          ³ExpN2: Registro do Arquivo                                  ³±±
±±³          ³ExpN3: Opcao da MBrowse                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function B015AltExc(cAlias,nReg,nOpc)

Local aArea      := GetArea()
Local aPosObj    := {}
Local aObjects   := {}
Local aSize      := MsAdvSize()
Local oGetDad1
Local oGetDad2
Local oGetDad3
Local aRecIPC	 := {}
Local aRecIPD	 := {}
Local aRecIPE	 := {}
Local cOldFilter := ""

Local nPosDoc	 := 0
Local nX         := 0
Local nOpcX      := 0

Local aTitles    := {OemToAnsi(STR0011),OemToAnsi(STR0008),OemToAnsi(STR0009),OemToAnsi(STR0010)} //'Propriedades/Cabeçalho/Itens/Rodapé
Local lRet       := .T.
Local lQuery     := .F.
Local cQuery     := ""
Local nUsado     := 0
Local nCntFor    := 0
Local nOpcA      := 0
Local nRecIPC	 := 0
Local oDlg
Local aCpos      := {}
Local aAlter1  := {}
Local aAlter2  := {}
Local aAlter3  := {}

Local aHeader  := {}
Local aCols    := {}
Local aHeader1 := {}
Local aCols1   := {}
Local aHeader2 := {}
Local aCols2   := {}
Local aHeader3 := {}
Local aCols3   := {}
Local oFolder

Local oPnlBtn
Local oBtnEnc
Local oBtnGrv
       

Private aTELA[0][0],aGETS[0]

If !B015VerPerm()
	Return
Endif

nOpcX := aRotina[nOpc,4]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpa algum filtro do IPB                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOldFilter := IPB->( dbFilter() )
IPB->( dbClearFilter() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem da Variaveis de Memoria                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("IPB")
dbSetOrder(1)

For nCntFor := 1 To FCount()
	M->&(FieldName(nCntFor)) := FieldGet(nCntFor)
	Aadd(aCpos,FieldName(nCntFor))
Next nCntFor

if (aRotina[nOpcx,4]==6) //Copia
	M->IPB_CODIGO := space(len(M->IPB_CODIGO))
endif

dbSelectArea("SX3")
dbSetOrder(1)

MsSeek("IPC")
While ( !Eof() .And. SX3->X3_ARQUIVO == "IPC" )
	If ( X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL ) .and. AllTrim(SX3->X3_CAMPO) != "IPC_CODIGO"
		Aadd(aHeader,{ TRIM(X3Titulo()),;
			TRIM(SX3->X3_CAMPO),;
			SX3->X3_PICTURE,;
			SX3->X3_TAMANHO,;
			SX3->X3_DECIMAL,;
			SX3->X3_VALID ,;
			SX3->X3_USADO,;
			SX3->X3_TIPO,;
			SX3->X3_F3,;
			SX3->X3_CONTEXT,;
			SX3->X3_CBOX,;
			SX3->X3_RELACAO } )
	EndIf
	If AllTrim(SX3->X3_CAMPO) != "IPC_CODIGO"
		Aadd(aAlter1,AllTrim(SX3->X3_CAMPO))
	EndIf
	dbSelectArea("SX3")
	dbSkip()
EndDo

dbSelectArea("IPC")
dbSetOrder(1)
dbSeek(xFilial("IPC")+IPB->IPB_CODIGO,.t.)
nRecIPC := Recno()

#IFDEF TOP
	If ( TcSrvType()!="AS/400" )
		lQuery := .T.
		cQuery := "SELECT IPC.*,IPC.R_E_C_N_O_ IPCRECNO "
		cQuery += "FROM "+RetSqlName("IPC")+" IPC "
		cQuery += "WHERE IPC.IPC_FILIAL='"+xFilial("IPC")+"' AND "
		cQuery +=       "IPC.IPC_CODIGO='"+IPB->IPB_CODIGO+"' AND "
		cQuery +=       "IPC.D_E_L_E_T_<>'*' "
		cQuery += "ORDER BY "+SqlOrder(IPC->(IndexKey()))

		cQuery := ChangeQuery(cQuery)

		IPC->( dbCloseArea() )
	EndIf
#ENDIF
		IPC->(MsSeek(xFilial("IPD")+IPB->IPB_CODIGO,.t.))

While xFilial("IPC")+IPB->IPB_CODIGO==IPC_FILIAL+IPC_CODIGO .And. !Eof()
	aadd(aCols,Array(Len(aHeader)+1))
	For nCntFor	:= 1 To Len(aHeader)
        If IsHeadRec(aHeader[nCntFor][2])
		    aCols[Len(aCols)][nCntFor] := IIf(lQuery , IPCRECNO , IPC->(Recno()) )
        ElseIf IsHeadAlias(aHeader[nCntFor][2])
		    aCols[Len(aCols)][nCntFor] := "IPC"
		ElseIf ( aHeader[nCntFor][10] != "V" )
			aCols[Len(aCols)][nCntFor] := FieldGet(FieldPos(aHeader[nCntFor][2]))
		Else
			aCols[Len(aCols)][nCntFor] := CriaVar(aHeader[nCntFor][2])
		EndIf
	Next nCntFor
	aCols[Len(aCols)][Len(aHeader)+1] := .F.
	Aadd(aRecIPC,SuperRecno())
	dbSelectArea("IPC")
	dbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem do aHeader e aCols (1) usando a Funcao FillGetDados  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//cSeek  := xFilial("IPC")+IPB->IPB_CODIGO
//cWhile := "IPC->IPC_FILIAL+IPC->IPC_CODIGO"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Sintaxe da FillGetDados(nOpcX,Alias,nOrdem,cSeek,bSeekWhile,uSeekFor,aNoFields,aYesFields,lOnlyYes,cQuery,bMontCols,lEmpty,aHeaderAux,aColsAux,bAfterCols,bBeforeCols,bAfterHeader,cAliasQry |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//FillGetDados(nOpcX,"IPC",1,cSeek,{|| &cWhile },,{'IPC_CODIGO'},,,cQuery,,,,,,,,"IPC")
If ( lQuery )
	dbSelectArea("IPC")
	dbCloseArea()
	ChkFile("IPC",.F.)
EndIf

dbSelectArea("IPC")
dbSetOrder(1)
IPC->(dbGoto(nRecIPC))
For nX := 1 To Len(aHeader)
	If AllTrim(aHeader[nX,2]) != "IPC_CODIGO" .and. AllTrim(aHeader[nX,2]) != "IPC_ITEM"
		Aadd(aAlter1,AllTrim(aHeader[nX,2]))
	EndIf
Next nX

aHeader1 := aClone(aHeader)
aCols1   := aClone(aCols)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem do aHeader e aCols (2)                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeader:= {}
aCols  := {}

dbSelectArea("SX3")
dbSetOrder(1)
MsSeek("IPD")
While ( !Eof() .And. SX3->X3_ARQUIVO == "IPD" )
	If ( X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL ) .and. AllTrim(SX3->X3_CAMPO) != "IPD_CODIGO"
		Aadd(aHeader,{ TRIM(X3Titulo()),;
			TRIM(SX3->X3_CAMPO),;
			SX3->X3_PICTURE,;
			SX3->X3_TAMANHO,;
			SX3->X3_DECIMAL,;
			SX3->X3_VALID ,;
			SX3->X3_USADO,;
			SX3->X3_TIPO,;
			SX3->X3_F3,;
			SX3->X3_CONTEXT,;
			SX3->X3_CBOX,;
			SX3->X3_RELACAO } )
	EndIf
	If AllTrim(SX3->X3_CAMPO) != "IPD_CODIGO"
		Aadd(aAlter2,AllTrim(SX3->X3_CAMPO))
	EndIf
	dbSelectArea("SX3")
	dbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona os campos de Alias e Recno da tabela para WalkThru   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ADHeadRec("IPD",aHeader)

dbSelectArea("IPD")
dbSetOrder(1)
#IFDEF TOP
	If ( TcSrvType()!="AS/400" )
		lQuery := .T.
		cQuery := "SELECT IPD.*,IPD.R_E_C_N_O_ IPDRECNO "
		cQuery += "FROM "+RetSqlName("IPD")+" IPD "
		cQuery += "WHERE IPD.IPD_FILIAL='"+xFilial("IPD")+"' AND "
		cQuery +=       "IPD.IPD_CODIGO='"+IPB->IPB_CODIGO+"' AND "
		cQuery +=       "IPD.D_E_L_E_T_<>'*' "
		cQuery += "ORDER BY "+SqlOrder(IPD->(IndexKey()))

		cQuery := ChangeQuery(cQuery)
		IPD->( dbCloseArea() )

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"IPD",.T.,.T.)
		For nCntFor := 1 To Len(aHeader)
			If aHeader[nCntFor,8] <> "C" .And. aHeader[nCntFor,10] <> "V"
				TcSetField("IPD",AllTrim(aHeader[nCntFor][2]),aHeader[nCntFor,8],aHeader[nCntFor,4],aHeader[nCntFor,5])
			EndIf 	
		Next nCntFor
	Else
#ENDIF
		IPD->(MsSeek(xFilial("IPD")+IPB->IPB_CODIGO,.t.))
#IFDEF TOP
	EndIf
#ENDIF

While xFilial("IPD")+IPB->IPB_CODIGO==IPD_FILIAL+IPD_CODIGO .And. !Eof()
	aadd(aCols,Array(Len(aHeader)+1))
	For nCntFor	:= 1 To Len(aHeader)
       If IsHeadRec(aHeader[nCntFor][2])
		    aCols[Len(aCols)][nCntFor] := IIf(lQuery , IPDRECNO , IPD->(Recno()) )
       ElseIf IsHeadAlias(aHeader[nCntFor][2])
		    aCols[Len(aCols)][nCntFor] := "IPD"
		ElseIf ( aHeader[nCntFor][10] != "V" )
			aCols[Len(aCols)][nCntFor] := FieldGet(FieldPos(aHeader[nCntFor][2]))
		Else
			aCols[Len(aCols)][nCntFor] := CriaVar(aHeader[nCntFor][2])
		EndIf
	Next nCntFor
	aCols[Len(aCols)][Len(aHeader)+1] := .F.
	Aadd(aRecIPD,SuperRecno())
	dbSelectArea("IPD")
	dbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Sintaxe da FillGetDados(nOpcX,Alias,nOrdem,cSeek,bSeekWhile,uSeekFor,aNoFields,aYesFields,lOnlyYes,cQuery,bMontCols,lEmpty,aHeaderAux,aColsAux,bAfterCols,bBeforeCols,bAfterHeader,cAliasQry |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//cSeek  := xFilial("IPD")+IPB->IPB_CODIGO
//cWhile := "IPD->IPD_FILIAL+IPD->IPD_CODIGO"
//FillGetDados(nOpcX,"IPD",1,cSeek,{|| &cWhile },,{'IPD_CODIGO'},,,cQuery,,,,,,,,"IPD")

For nX := 1 To Len(aHeader)
	If AllTrim(aHeader[nX,2]) != "IPD_CODIGO"
		Aadd(aAlter2,AllTrim(aHeader[nX,2]))
	EndIf
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Encerra a area de trabalho da query                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( lQuery )
	dbSelectArea("IPD")
	dbCloseArea()
	ChkFile("IPD",.F.)
	dbSelectArea("IPD")
EndIf

aHeader2 := aClone(aHeader)
aCols2   := aClone(aCols)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem do aHeader e aCols (3)                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeader:= {}
aCols  := {}

dbSelectArea("SX3")
dbSetOrder(1)
MsSeek("IPE")
While ( !Eof() .And. SX3->X3_ARQUIVO == "IPE" )
	If ( X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL ) .and. AllTrim(SX3->X3_CAMPO) != "IPE_CODIGO"
		Aadd(aHeader,{ TRIM(X3Titulo()),;
			TRIM(SX3->X3_CAMPO),;
			SX3->X3_PICTURE,;
			SX3->X3_TAMANHO,;
			SX3->X3_DECIMAL,;
			SX3->X3_VALID ,;
			SX3->X3_USADO,;
			SX3->X3_TIPO,;
			SX3->X3_F3,;
			SX3->X3_CONTEXT,;
			SX3->X3_CBOX,;
			SX3->X3_RELACAO } )
	EndIf
	If AllTrim(SX3->X3_CAMPO) != "IPE_CODIGO"
		Aadd(aAlter3,AllTrim(SX3->X3_CAMPO))
	EndIf
	dbSelectArea("SX3")
	dbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona os campos de Alias e Recno da tabela para WalkThru   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ADHeadRec("IPE",aHeader)

dbSelectArea("IPE")
dbSetOrder(1)
#IFDEF TOP
	If ( TcSrvType()!="AS/400" )
		lQuery := .T.
		cQuery := "SELECT IPE.*,IPE.R_E_C_N_O_ IPDRECNO "
		cQuery += "FROM "+RetSqlName("IPE")+" IPE "
		cQuery += "WHERE IPE.IPE_FILIAL='"+xFilial("IPE")+"' AND "
		cQuery +=       "IPE.IPE_CODIGO='"+IPB->IPB_CODIGO+"' AND "
		cQuery +=       "IPE.D_E_L_E_T_<>'*' "
		cQuery += "ORDER BY "+SqlOrder(IPE->(IndexKey()))

		cQuery := ChangeQuery(cQuery)
		IPE->( dbCloseArea() )

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"IPE",.T.,.T.)
		For nCntFor := 1 To Len(aHeader)
			If aHeader[nCntFor,8] <> "C" .And. aHeader[nCntFor,10] <> "V"
				TcSetField("IPE",AllTrim(aHeader[nCntFor][2]),aHeader[nCntFor,8],aHeader[nCntFor,4],aHeader[nCntFor,5])
			EndIf 	
		Next nCntFor
	Else
#ENDIF
		IPE->(MsSeek(xFilial("IPE")+IPB->IPB_CODIGO,.t.))
#IFDEF TOP
	EndIf
#ENDIF

While xFilial("IPE")+IPB->IPB_CODIGO==IPE_FILIAL+IPE_CODIGO .And. !Eof()
	aadd(aCols,Array(Len(aHeader)+1))
	For nCntFor	:= 1 To Len(aHeader)
		If IsHeadRec(aHeader[nCntFor][2])
		    aCols[Len(aCols)][nCntFor] := IIf(lQuery , IPERECNO , IPE->(Recno()) )
        ElseIf IsHeadAlias(aHeader[nCntFor][2])
		    aCols[Len(aCols)][nCntFor] := "IPE"
		ElseIf ( aHeader[nCntFor][10] != "V" )
			aCols[Len(aCols)][nCntFor] := FieldGet(FieldPos(aHeader[nCntFor][2]))
		Else
			aCols[Len(aCols)][nCntFor] := CriaVar(aHeader[nCntFor][2])
		EndIf
	Next nCntFor
	aCols[Len(aCols)][Len(aHeader)+1] := .F.
	Aadd(aRecIPE,SuperRecno())
	dbSelectArea("IPE")
	dbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Sintaxe da FillGetDados(nOpcX,Alias,nOrdem,cSeek,bSeekWhile,uSeekFor,aNoFields,aYesFields,lOnlyYes,cQuery,bMontCols,lEmpty,aHeaderAux,aColsAux,bAfterCols,bBeforeCols,bAfterHeader,cAliasQry |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//cSeek  := xFilial("IPE")+IPB->IPB_CODIGO
//cWhile := "IPE->IPE_FILIAL+IPE->IPE_CODIGO"
//FillGetDados(nOpcX,"IPE",1,cSeek,{|| &cWhile },,{'IPE_CODIGO'},,,cQuery,,,,,,,,"IPE")

For nX := 1 To Len(aHeader)
	If AllTrim(aHeader[nX,2]) != "IPE_CODIGO"
		Aadd(aAlter3,AllTrim(aHeader[nX,2]))
	EndIf
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Encerra a area de trabalho da query                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( lQuery )
	dbSelectArea("IPE")
	dbCloseArea()
	ChkFile("IPE",.F.)
	dbSelectArea("IPE")
EndIf

aHeader3 := aClone(aHeader)
aCols3   := aClone(aCols)

aHeader:= {}
aCols  := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se a execucao for manual, exibe interface³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aObjects := {}
aAdd( aObjects, { 300,300, .t., .t. } )

aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )

DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],00 To aSize[6],aSize[5] OF oMainWnd PIXEL
oPnlBtn := BPMBarBtn():New(oDlg,"T")
oBtnEnc := oPnlBtn:AddBtn(STR0022,STR0023,{||(nOpcA:=2,oDlg:End())})		//"Encerrar","Encerrar esta operacao"

//Verifica se é vizualização.
If ( !nOpcx == 2 )  
	oBtnGrv := oPnlBtn:AddBtn(     If(nOpcx==4,STR0024,If(nOpcx==5,STR0006,STR0018))   ,    If(nOpcx==4,STR0025,If(nOpcx==5,STR0026,STR0027))     ,       {|| If(Obrigatorio(aGets,aTela) .And. B015TudOk(nOpcx)         ,           (nOpcA:= 1,oDlg:End()),nOpcA:=0)})
EndIf

oFolder := TFolder():New(0,0,aTitles,{'','','',''},oDlg,,,,.T.,.F.)
oFolder:align:= CONTROL_ALIGN_ALLCLIENT

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define as posicoes da Getdados a partir do folder    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

EnChoice( cAlias ,nReg, nOpcx, , , , , APOSOBJ[1], aCpos , nOpcx,,,,oFolder:aDialogs[1])
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define as posicoes da Getdados a partir do folder    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//aHeader  := aClone(aHeader3)
//aCols    := aClone(aCols3)
oGetDad3 := MsNewGetDados():New(0,0,aPosObj[1][3],aPosObj[1][4],if(nOpcX==4,GD_INSERT+GD_DELETE+GD_UPDATE,),'B015LOk2','B015TOk2','+IPE_ORDEM',,,,,,,oFolder:aDialogs[4],aHeader3,aCols3)
oGetDad3 :oBrowse:lDisablePaint := .T.
oGetDad3:lF3Header = .T.
oGetDad3:ForceRefresh()

//aHeader  := aClone(aHeader2)
//aCols    := aClone(aCols2)
oGetDad2 := MsNewGetDados():New(0,0,aPosObj[1][3],aPosObj[1][4],if(nOpcX==4,GD_INSERT+GD_DELETE+GD_UPDATE,),'B015LOk2','B015TOk2','+IPD_ORDEM',,,,,,,oFolder:aDialogs[3],aHeader2,aCols2)
oGetDad2 :oBrowse:lDisablePaint := .T.
oGetDad2:lF3Header = .T.
oGetDad2:ForceRefresh()

//aHeader  := aClone(aHeader1)
//aCols    := aClone(aCols1)
oGetDad1 := MsNewGetDados():New(0,0,aPosObj[1][3],aPosObj[1][4],if(nOpcX==4,GD_INSERT+GD_DELETE+GD_UPDATE,),"AllwaysTrue()","AllwaysTrue()",'+IPC_ITEM',,,,,,,oFolder:aDialogs[2],aHeader1,aCols1)
oGetDad1 :oBrowse:lDisablePaint := .T.
oGetDad1:lF3Header = .T.
oGetDad1:ForceRefresh()

oFolder:bSetOption:={|nAtu| B015Fld(nAtu,oFolder:nOption,oFolder,{oGetDad1,oGetDad2,oGetDad3})}
ACTIVATE MSDIALOG oDlg //ON INIT ( EnchoiceBar(oDlg,{|| If(Obrigatorio(aGets,aTela) .And. B015TudOk(nOpcx) ,(nOpcA:= 1,oDlg:End()),nOpcA:=0) },{|| (nOpcA:= 2,oDlg:End())},,))

If nOpcA == 1
         
	If lRet
		If nOpcX == 5 // Exclusao
			B015Grv(3,{oGetDad1,oGetDad2,oGetDad3},aRecIPC,aRecIPD,aRecIPE)
		EndIf  
		
		If nOpcX == 6 // Copia
		 	B015Grv(1,{oGetDad1,oGetDad2,oGetDad3})
		EndIf 
		
		If nOpcX == 4 // Alteracao
			nPosDoc := aScan(aHeader,{|x| AllTrim(x[2])=="IPD_CODIGO"})
			If nPosDoc > 0
				If Val(aCols[1,nPosDoc]) > Len(aCols)
					aCols[Len(aCols)] := aClone(aCols)
				Else 
                    If Inclui
						aCols[Val(aCols[1,nPosDoc])] := aClone(aCols)
					Else	
						If (Val(aCols[1,nPosDoc]) == Len(aCols) .And. n < Len(aCols)) .Or. n < Len(aCols)
							aCols[n] := aClone(aCols)
						Else 
							aCols[Val(aCols[1,nPosDoc])] := aClone(aCols)
						Endif						
					Endif	
				Endif								
			Else
				aCols1 := aClone(aCols)
			EndIf
			B015Grv(2,{oGetDad1,oGetDad2,oGetDad3},aRecIPC,aRecIPD,aRecIPE)
		EndIf
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna o filtro original                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty( cOldFilter )
	dbSelectArea( cAlias )
	Set Filter To &cOldFilter
EndIf

RestArea(aArea)
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ B015Fld  ³ Autor ³ Aline Correa do Vale  ³ Data ³30.01.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de Tratamento dos Folders                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Folder de Destino                                    ³±±
±±³          ³ExpN2: Folder Atual                                         ³±±
±±³          ³ExpO3: Objeto do Folder                                     ³±±
±±³          ³ExpA4: Array com as getdados.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function B015Fld(nFldDst,nFldAtu,oFolder,aGetDad)

Local lRetorno:= (nFldAtu=1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua a Validacao da GetDados                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( nFldAtu > 1) // .and. aGetDad[nFldAtu-1]:TudoOk())
	lRetorno := .T.
	aGetDad[nFldAtu-1]:oBrowse:lDisablePaint := .T.
/*	Do Case
		Case ( nFldAtu == 4 )
			aCols3  := aClone(aCols)
		Case ( nFldAtu == 3 )
			aCols2  := aClone(aCols)
		Case ( nFldAtu == 2 )
			aCols1  := aClone(aCols)
	EndCase
*/	//nOri := aGetDad[nFldAtu-1]:oBrowse:nAt
endif
if ( nFldDst > 1 .and. lRetorno)
/*	Do Case
		Case ( nFldDst == 4 )
			aHeader	:= aClone(aHeader3)
			aCols := aClone(aCols3)
		Case ( nFldDst == 3 )
			aHeader	:= aClone(aHeader2)
			aCols := aClone(aCols2)
		Case ( nFldDst == 2 )
			aCols   := aClone(aCols1)
			aHeader := aClone(aHeader1)
	EndCase
*/	n := Max(aGetDad[nFldDst-1]:oBrowse:nAt,1)
	aGetDad[nFldDst-1]:oBrowse:lDisablePaint := .F.
	aGetDad[nFldDst-1]:oBrowse:Refresh(.T.)
endif

Return(lRetorno)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ B015LOk1 ³ Autor ³Aline Correa do Vale   ³ Data ³30.01.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de validacao da linha Ok                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function B015LOK1()

Local lRetorno:= .T.

Return lRetorno

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ B015LOk2 ³ Autor ³Aline Correa do Vale   ³ Data ³01.02.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de validacao da linha Ok                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: item do aCols (opcional)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function B015LOK2(nLin)
Local lRetorno:= .T. 

Return(lRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ B015TOk1 ³ Autor ³ Aline Correa do Vale  ³ Data ³30.01.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de validacao da Getdados                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function B015TOk1()

Local lRetorno:= .T.
return lRetorno

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ B015TOk2 ³ Autor ³ Aline Correa do Vale  ³ Data ³01.02.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de validacao da Getdados                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³05/01/2005³Norbert Waage  ³Incluido tratamento para exec. automatica   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function B015TOk2()
Local lRetorno:= .T.
return lRetorno

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ B015Grv  ³ Autor ³ Aline Correa do Vale  ³ Data ³02.02.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de Aviso de Recebimento de Carga                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1 -> Efetuado                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: [1] Inclusao                                         ³±±
±±³          ³       [2] Alteracao                                        ³±±
±±³          ³       [3] Exclusao                                         ³±±
±±³          ³ExpA1: Array com registros de Cabecalho de NF - IPC         ³±±
±±³          ³ExpA2: Array com registros de Itens de NF     - IPD         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function B015Grv(nOpc,aGetdados, aRecIPC, aRecIPD,aRecIPE)
Local nCntFor	 := 0
Local nCntFor2	 := 0
Local nUsado	 := 0
Local nDelet 	 := 0
Local nX         := 0
Local nY         := 0
Local aCols1	:= aGetDados[1]:aCols
Local aCols2	:= aGetDados[2]:aCols
Local aCols3	:= aGetDados[3]:aCols
Local aHeader1	:= aGetDados[1]:aHeader
Local aHeader2	:= aGetDados[2]:aHeader
Local aHeader3	:= aGetDados[3]:aHeader
Local nPosNome	:= 0

Do Case
	Case nOpc == 1		// Inclusao
		dbSelectArea("IPB")
		Reclock("IPB",.T.)
		For nCntFor := 1 To IPB->(FCount())
			If ( FieldName(nCntFor)!="IPB_FILIAL" )
				FieldPut(nCntFor,M->&(FieldName(nCntFor)))
			Else
				IPB->IPB_FILIAL := xFilial("IPB")
			EndIf
		Next nCntFor
		MsUnlock()
		dbSelectArea("IPC")
		nUsado := Len(aHeader1)
		nPosNome := aScan(aHeader1,{|x| Trim(x[2])=="IPC_NOME"})
		For nCntFor := 1 To Len(aCols1)
			If ( !aCols1[nCntFor][nUsado+1] ) .And. !empty(aCols1[nCntFor][nPosNome])
				Reclock("IPC",.T.)
				For nCntFor2 := 1 To nUsado
					If ( aHeader1[nCntFor2][10] != "V" )
						FieldPut(FieldPos(aHeader1[nCntFor2][2]),aCols1[nCntFor][nCntFor2])
					EndIf
				Next nCntFor2    
				
				IPC->IPC_FILIAL := xFilial("IPC")
				IPC->IPC_CODIGO := IPB->IPB_CODIGO
				MsUnlock()
			EndIf
		Next
		dbSelectArea("IPD")
		nUsado := Len(aHeader2)
		nPosNome := aScan(aHeader2,{|x| Trim(x[2])=="IPD_NOME"})
		For nCntFor := 1 To Len(aCols2)
			If ( !aCols2[nCntFor][nUsado+1] .and. !empty(aCols2[nCntFor][nPosNome]))
				Reclock("IPD",.T.)
				For nCntFor2 := 1 To nUsado
					If ( aHeader2[nCntFor2][10] != "V" )
						FieldPut(FieldPos(aHeader2[nCntFor2][2]),aCols2[nCntFor][nCntFor2])
					EndIf
				Next nCntFor2
				IPD->IPD_FILIAL := xFilial("IPD")
				IPD->IPD_CODIGO := IPB->IPB_CODIGO
				MsUnlock()
			EndIf
		Next
		dbSelectArea("IPE")
		nUsado := Len(aHeader3)
		nPosNome := aScan(aHeader3,{|x| Trim(x[2])=="IPE_NOME"})
		For nCntFor := 1 To Len(aCols3)
			If ( !aCols3[nCntFor][nUsado+1] .and. !empty(aCols3[nCntFor][nPosNome]) )
				Reclock("IPE",.T.)
				For nCntFor2 := 1 To nUsado
					If ( aHeader3[nCntFor2][10] != "V" )
						FieldPut(FieldPos(aHeader3[nCntFor2][2]),aCols3[nCntFor][nCntFor2])
					EndIf
				Next nCntFor2				
				

								
				IPE->IPE_FILIAL := xFilial("IPE")
				IPE->IPE_CODIGO := IPB->IPB_CODIGO
				MsUnlock()
			EndIf
		Next
		//define o acesso ao formulario
		oAcesForm:IncPermForm(IPB->IPB_CODIGO,__cUserID)
		oAcesForm:PermForms(IPB->IPB_CODIGO,.F.,.T.)
		If !(oAcesForm:VerPermForm(IPB->IPB_CODIGO,__cUserID))
			If MsgYesNo(STR0019,STR0020)
				oAcesForm:IncPermForm(IPB->IPB_CODIGO,__cUserID)
			Endif
		Endif
	Case nOpc == 2		//Alteracao
		dbSelectArea("IPE")
		For nX := 1 To Len(aRecIPE)
			dbGoto(aRecIPE[nX])
			Reclock("IPE",.F.,.T.)
			dbDelete()
			MsUnlock()
		Next nX

		dbSelectArea("IPD")
		For nX := 1 To Len(aRecIPD)
			dbGoto(aRecIPD[nX])
			Reclock("IPD",.F.,.T.)
			dbDelete()
			MsUnlock()
		Next nX
		
		dbSelectArea("IPC")
		For nX := 1 To Len(aRecIPC)
			dbGoto(aRecIPC[nX])
			Reclock("IPC",.F.,.T.)
			dbDelete()
			MsUnlock()
		Next nX

/*		dbSelectArea("IPC")
		cQuery := "UPDATE IPC"+FullName(
		'SET D_E_L_E_T_
		lQuery := .T.
		cQuery := "UPDATE IPC.*,IPC.R_E_C_N_O_ IPCRECNO "
		cQuery += "FROM "+RetSqlName("IPC")+" IPC "
		cQuery += "WHERE IPC.IPC_FILIAL='"+xFilial("IPC")+"' AND "
		cQuery +=       "IPC.IPC_CODIGO='"+IPB->IPB_CODIGO+"' AND "
		cQuery +=       "IPC.D_E_L_E_T_<>'*' "
		cQuery += "ORDER BY "+SqlOrder(IPC->(IndexKey()))

		cQuery := ChangeQuery(cQuery)

  */
		dbSelectArea("IPB")
		Reclock("IPB",.F.)
		For nCntFor := 1 To IPB->(FCount())
			If ( FieldName(nCntFor)!="IPB_FILIAL" )
				FieldPut(nCntFor,M->&(FieldName(nCntFor)))
			Else
				IPB->IPB_FILIAL := xFilial("IPB")
			EndIf
		Next nCntFor
		MsUnlock()
		dbSelectArea("IPC")
		nUsado := Len(aHeader1)
		nPosNome := aScan(aHeader1,{|x| Trim(x[2])=="IPC_NOME"})
		For nCntFor := 1 To Len(aCols1)
			If ( !aCols1[nCntFor][nUsado+1] ) .And. !empty(aCols1[nCntFor][nPosNome])
				Reclock("IPC",.T.)
				For nCntFor2 := 1 To nUsado
					If ( aHeader1[nCntFor2][10] != "V" )
						FieldPut(FieldPos(aHeader1[nCntFor2][2]),aCols1[nCntFor][nCntFor2])
					EndIf
				Next nCntFor2
				                  

				
				IPC->IPC_FILIAL := xFilial("IPC")
				IPC->IPC_CODIGO := IPB->IPB_CODIGO
				IPC->IPC_ITEM   := StrZero(Val(IPC->IPC_ITEM) - nDelet,Len(IPC->IPC_ITEM))  //renumerar qdo deletar NFs
				MsUnlock()
			Else
				nDelet ++
			EndIf
		Next
		nDelet := 0
		dbSelectArea("IPD")
		nUsado := Len(aHeader2)
		nPosNome := aScan(aHeader2,{|x| Trim(x[2])=="IPD_NOME"})
		For nCntFor := 1 To Len(aCols2)
			If ( !aCols2[nCntFor][Len(aHeader2)+1] .and. !empty(aCols2[nCntFor][nPosNome]))
				Reclock("IPD",.T.)
				For nCntFor2 := 1 To nUsado
					If ( aHeader2[nCntFor2][10] != "V" )
						FieldPut(FieldPos(aHeader2[nCntFor2][2]),aCols2[nCntFor][nCntFor2])
					EndIf
				Next nCntFor2
				IPD->IPD_FILIAL := xFilial("IPD")
				IPD->IPD_CODIGO := IPB->IPB_CODIGO
				MsUnlock()
			Else
				nDelet ++
			EndIf
		Next
		dbSelectArea("IPE")
		nUsado := Len(aHeader3)
		nPosNome := aScan(aHeader3,{|x| Trim(x[2])=="IPE_NOME"})
		For nCntFor := 1 To Len(aCols3)
			If ( !aCols3[nCntFor][Len(aHeader3)+1] .and. !empty(aCols3[nCntFor][nPosNome]))
				Reclock("IPE",.T.)
				For nCntFor2 := 1 To nUsado
					If ( aHeader3[nCntFor2][10] != "V" )
						FieldPut(FieldPos(aHeader3[nCntFor2][2]),aCols3[nCntFor][nCntFor2])
					EndIf
				Next nCntFor2

				IPE->IPE_FILIAL := xFilial("IPE")
				IPE->IPE_CODIGO := IPB->IPB_CODIGO
				MsUnlock()
			Else
				nDelet ++
			EndIf
		Next
	Case nOpc == 3		//Exclusao
		If oAcesForm:ExclForm(IPB->IPB_CODIGO)
			dbSelectArea("IPE")
			For nX := 1 To Len(aRecIPE)
				dbGoto(aRecIPE[nX])
				Reclock("IPE",.F.,.T.)
				dbDelete()
				MsUnlock()
			Next nX

			dbSelectArea("IPD")
			For nX := 1 To Len(aRecIPD)
				dbGoto(aRecIPD[nX])
				Reclock("IPD",.F.,.T.)
				dbDelete()
				MsUnlock()
			Next nX

			dbSelectArea("IPC")
			For nX := 1 To Len(aRecIPC)
				dbGoto(aRecIPC[nX])
				Reclock("IPC",.F.,.T.)
				dbDelete()
				MsUnlock()
			Next nX
			Reclock("IPB",.F.,.T.)
			dbDelete()
			MsUnlock()
		Endif
EndCase

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±³Fun‡„o    ³B015TudOk ³ Autor ³Aline Correa do Vale³ Data ³ 01.02.2007  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida a digitacao do Cabecalho                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function B015TudOk(nOpcx)

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SuperRecnoºAutor  ³Microsiga           º Data ³  30/01/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o Recno do arquivo corrente                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SuperRecno()

Local nRet := Recno()

#IFDEF TOP
	If !(TcSrvType()=='AS/400') .And. FieldPos('R_E_C_N_O_') > 0
		nRet := R_E_C_N_O_
	EndIf	
#ENDIF
	
Return nRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³B015MontarºAutor  ³Aline Correa do Valeº Data ³  05/02/2007 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Funcao de Montagem e Visualizacao do Formulario			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³True se clicou no Confirma e gravou tudo, False se cancelou º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1: Codigo do formulario a ser gravado					  º±±
±±º          ³ExcC2: Codigo do processo em execucao						  º±±
±±º          ³ExcC3: Codigo da versao do processo em execucao			  º±±
±±º          ³ExcC4: Codigo da atividade do processo em execucao		  º±±
±±º          ³ExpC5: Sequencia da atividade em execucao					  º±±
±±º          ³ExpC6: Chave unica de execucao do processo				  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function B015Montar(cAlias,nReg,nOpc)
                                                                        
local cFormulario := IPB->IPB_CODIGO
local cProcesso := ""
local cVersao := ""
local cAtividade := ""
local cSequencia := ""
local cId := ""
local cBrowser
local cURL
local nOpcX :=0

If !B015VerPerm()
	Return
Endif

nOpcX := aRotina[nOpc,4]

if (nOpcx==7)
	B015Mostrar(cProcesso, cVersao, {cAtividade, cSequencia, cId, cFormulario},,.T. )
elseif (nOpcx==8)

	if empty( cBrowser := allTrim( lower( WFGetMV( "MV_WFBROWS", "iexplore.exe" ) ) ) )
		cBrowser := "iexplore.exe"
	endIf

	if empty( cURL := allTrim( lower( WFGetMV( "MV_WFBRWSR", "http://localhost/" ) ) ) )
		cURL := "http://localhost/"
	endIf
	
	if !( left( cURL, 7 ) == "http://" )
		cURL := "http://" + cURL
	endIf
	
	if !( right( cURL, 1 ) $ "/\" )
		cURL += "/"
	endIf
	
	cURL += "sigabpm.apw?formid=" + cFormulario
	
//	winexec( cBrowser + " " + cURL )
	ShellExecute( "open", cURL, "", "", 5 )
//	B015Html(cProcesso,cVersao,{cAtividade,cSequencia,cId,cFormulario})
endif

return

/****************************************************************************/
/*se carregar dados de uma atividade anterior (Referencia)
aReferencia[1] cAtividade
aReferencia[2] cSequencia
aReferencia[3] cId
aReferencia[4] cFormulario

//Dados que serao gravados no IPF, IPG, IPH
aForm[1] Atividade
aForm[2] Sequencia
aForm[3] Id do processo
aForm[4] Formulario
*/

Function B015Mostrar(cProcesso, cVersao, aForm, aRefer, lPreview )
Local aArea      := GetArea()
Local aPosObj    := {}
Local aObjects   := {}
Local aSize      := {}
Local oGetDad1
Local oScrCab, oScrRod

Local cAtividade := aForm[1]
Local cSequencia := aForm[2]
Local cId 		:= aForm[3]
Local cFormulario := aForm[4]
Local nG		:= 0
Local nLin		:= 0
Local lQuery     := .F.
Local cQuery     := ""
Local nCntFor    := 0
Local nRecIPC	  := 0
Local oDlg
Local aCpos      := {}

Local aHeader  := {}
Local aCols    := {}
Local aHeader2 := {}
Local aCols2   := {}
Local cChave, cItem := ""
Local oFormulario := BpmForm():New()
Local lRetorno := nil
Local nSize :=  150

Default aRefer := {}
Default lPreview := .F.  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpa algum filtro do IPB                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IPB->( dbClearFilter() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem da Variaveis de Memoria                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("IPB")
dbSetOrder(1)
if (valtype(cFormuLario)=="C")
	IPB->(msSeek(xFilial("IPB")+cFormulario))
endif

For nCntFor := 1 To FCount()
	M->&(FieldName(nCntFor)) := FieldGet(nCntFor)
	Aadd(aCpos,FieldName(nCntFor))
Next nCntFor

dbSelectArea("IPC")
dbSetOrder(1)
dbSeek(xFilial("IPC")+IPB->IPB_CODIGO,.t.)
nRecIPC := Recno()

#IFDEF TOP
	If ( TcSrvType()!="AS/400" )
		lQuery := .T.
		cQuery := "SELECT IPC.*,IPC.R_E_C_N_O_ IPCRECNO "
		cQuery += "FROM "+RetSqlName("IPC")+" IPC "
		cQuery += "WHERE IPC.IPC_FILIAL='"+xFilial("IPC")+"' AND "
		cQuery +=       "IPC.IPC_CODIGO='"+IPB->IPB_CODIGO+"' AND "
		cQuery +=       "IPC.D_E_L_E_T_<>'*' "
		cQuery += "ORDER BY IPC_ORDEM"

		cQuery := ChangeQuery(cQuery)
		IPC->( dbCloseArea() )
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"IPC",.T.,.T.)
	Else
#ENDIF
		IPC->(MsSeek(xFilial("IPC")+IPB->IPB_CODIGO,.t.))
#IFDEF TOP
	EndIf
#ENDIF

While xFilial("IPC")+IPB->IPB_CODIGO == IPC_FILIAL+IPC_CODIGO .And. !Eof()
	aAdd(oFormulario:aProps,{IPC_ORDEM, IPC_NOME, IPC_TIPO, IPC_TAM, IPC_DEC, IPC_OBJ, IPC_CBOX, IPC_VAR, IPC_VALID, IPC_VISIV, IPC_KEY, IPC_EDIT, IPC_INIT, IPC_PICT, IPC_DESC })
	if (len(aRefer)>0) //Dados de referencia, ja digitados em outro formulario, ou em outra atividade
		dbSelectArea("IPF")
		dbSetorder(2)
		if (dbSeek(xFilial("IPF")+aRefer[4]+cProcesso+cVersao+aRefer[1]+aRefer[2]+aRefer[3]+IPC->IPC_NOME))
			
			If !(IPC -> IPC_TIPO == '5')
				oFormulario:aProps[len(oFormulario:aProps)][13] := 'xBIConvTo("'+if( IPC->IPC_TIPO ='1',"C",(if(IPC->IPC_TIPO ='2',"N",if(IPC->IPC_TIPO='3',"L","D"))))+'","' + Alltrim(IPF->IPF_VALOR) + '")'
			Else
				oFormulario:aProps[len(oFormulario:aProps)][13] := 'MSMM("' + AllTrim(IPF->IPF_VALOR) + '")'		       
			EndIf			
		Endif
		
	endif
	dbSelectArea("IPC")
	dbSkip()
EndDo
 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Montagem do aHeader e aCols (1) usando a Funcao FillGetDados  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( lQuery )
	dbSelectArea("IPC")
	dbCloseArea()
	ChkFile("IPC",.F.)
EndIf

dbSelectArea("IPC")
dbSetOrder(1)
IPC->(dbGoto(nRecIPC))

dbSelectArea("IPD")
dbSetOrder(1)
#IFDEF TOP
	If ( TcSrvType()!="AS/400" )
		lQuery := .T.
		cQuery := "SELECT IPD.*,IPD.R_E_C_N_O_ IPDRECNO "
		cQuery += "FROM "+RetSqlName("IPD")+" IPD "
		cQuery += "WHERE IPD.IPD_FILIAL='"+xFilial("IPD")+"' AND "
		cQuery +=       "IPD.IPD_CODIGO='"+IPB->IPB_CODIGO+"' AND "
		cQuery +=       "IPD.D_E_L_E_T_<>'*' "
		cQuery += "ORDER BY IPD_ORDEM"

		cQuery := ChangeQuery(cQuery)
		IPD->( dbCloseArea() )

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"IPD",.T.,.T.)
		For nCntFor := 1 To Len(aHeader)
			If aHeader[nCntFor,8] <> "C" .And. aHeader[nCntFor,10] <> "V"
				TcSetField("IPD",AllTrim(aHeader[nCntFor][2]),aHeader[nCntFor,8],aHeader[nCntFor,4],aHeader[nCntFor,5])
			EndIf 	
		Next nCntFor
	Else
#ENDIF
		IPD->(MsSeek(xFilial("IPD")+IPB->IPB_CODIGO,.t.))
#IFDEF TOP
	EndIf
#ENDIF

aHeader:= {}   


While xFilial("IPD")+IPB->IPB_CODIGO==IPD_FILIAL+IPD_CODIGO .And. !Eof()

	cPicture := IPD->IPD_PICT   
	
	if (empty(cPicture) .And. (IPD->IPD_TIPO == '2'))
		 nTamanho := IPD->IPD_TAM
		 if (IPD->IPD_DEC > 0)
		 	nTamanho -= IPD->IPD_DEC + 1  		 
		 	cPicture := repl("9", nTamanho) + '.' + repl("9",IPD->IPD_DEC) 
		 else
		 	cPicture :=	repl("9", nTamanho)	 
		 endIf	                               
	EndIf
	
	Aadd(aHeader,{ TRIM(IPD->IPD_DESC),;
		TRIM(IPD->IPD_NOME),;
		cPicture,;
		IPD->IPD_TAM,;
		IPD->IPD_DEC,;
		if(IPD->IPD_EDIT='2','.f.',IPD->IPD_VALID),;
		,;  //x3_usado
		if(IPD->IPD_TIPO="1","C", if(IPD->IPD_TIPO="2","N",if(IPD->IPD_TIPO="4","D","L"))),;
		,; //	SX3->X3_F3,;
		,; //	SX3->X3_CONTEXT,;
		IPD->IPD_CBOX,; //	SX3->X3_CBOX,;
		IPD->IPD_INIT}) //	SX3->X3_RELACAO } )
	dbSelectArea("IPD")
	dbSkip()
EndDo

if (len(aRefer)>0)
	dbSelectArea("IPG")
	dbSetorder(2)
	cItem := "001"
	dbSeek(xFilial("IPG")+aRefer[4]+cProcesso+cVersao+aRefer[1]+aRefer[2]+aRefer[3]+cItem,.t.)
	cChave := xFilial("IPG")+aRefer[4]+cProcesso+cVersao+aRefer[1]+aRefer[2]+aRefer[3]
	while(cChave+cItem = IPG_FILIAL+IPG_CODFOR+IPG_PROC+IPG_VRPROC+IPG_ATIVID+IPG_SEQ+IPG_ID+IPG_ITEM .and. !eof())
		aadd(aCols,{})
		for ng:=1 to len(aHeader)
			if (dbSeek(xFilial("IPG")+aRefer[4]+cProcesso+cVersao+aRefer[1]+aRefer[2]+aRefer[3]+cItem+aHeader[ng][2]))
				aadd(aCols[len(aCols)],xBIConvTo(aHeader[ng][8],alltrim(IPG->IPG_VALOR)))
			else
				aadd(aCols[len(aCols)],xBIConvTo(aHeader[ng][8],transf(space(aHeader[ng][4]),aHeader[ng][3])))
			endif
		next
		aadd(aCols[len(aCols)],.f.)

		cItem := strzero(val(cItem)+1,len(IPG_ITEM))
		dbSeek(xFilial("IPG")+aRefer[4]+cProcesso+cVersao+aRefer[1]+aRefer[2]+aRefer[3]+cItem,.t.)
		cItem := IPG_ITEM
	enddo
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Encerra a area de trabalho da query                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( lQuery )
	dbSelectArea("IPD")
	dbCloseArea()
	ChkFile("IPD",.F.)
	dbSelectArea("IPD")
EndIf

aHeader2 := aClone(aHeader)
aCols2   := aClone(aCols)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem do aHeader e aCols (3)                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeader:= {}
aCols  := {}

dbSelectArea("SX3")
dbSetOrder(1)
MsSeek("IPE")
While ( !Eof() .And. SX3->X3_ARQUIVO == "IPE" )
	If ( X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL ) .and. AllTrim(SX3->X3_CAMPO) != "IPE_CODIGO"
		Aadd(aHeader,{ TRIM(X3Titulo()),;
			TRIM(SX3->X3_CAMPO),;
			SX3->X3_PICTURE,;
			SX3->X3_TAMANHO,;
			SX3->X3_DECIMAL,;
			SX3->X3_VALID ,;
			SX3->X3_USADO,;
			SX3->X3_TIPO,;
			SX3->X3_F3,;
			SX3->X3_CONTEXT,;
			SX3->X3_CBOX,;
			SX3->X3_RELACAO } )
	EndIf
	dbSelectArea("SX3")
	dbSkip()
EndDo

dbSelectArea("IPE")
dbSetOrder(1)
#IFDEF TOP
	If ( TcSrvType()!="AS/400" )
		lQuery := .T.
		cQuery := "SELECT IPE.*,IPE.R_E_C_N_O_ IPDRECNO "
		cQuery += "FROM "+RetSqlName("IPE")+" IPE "
		cQuery += "WHERE IPE.IPE_FILIAL='"+xFilial("IPE")+"' AND "
		cQuery +=       "IPE.IPE_CODIGO='"+IPB->IPB_CODIGO+"' AND "
		cQuery +=       "IPE.D_E_L_E_T_<>'*' "
		cQuery += "ORDER BY IPE_ORDEM"

		cQuery := ChangeQuery(cQuery)
		IPE->( dbCloseArea() )

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"IPE",.T.,.T.)
		For nCntFor := 1 To Len(aHeader)
			If aHeader[nCntFor,8] <> "C" .And. aHeader[nCntFor,10] <> "V"
				
				TcSetField("IPE",AllTrim(aHeader[nCntFor][2]),aHeader[nCntFor,8],aHeader[nCntFor,4],aHeader[nCntFor,5])
						
			EndIf 	
		Next nCntFor
	Else

#ENDIF
		IPE->(MsSeek(xFilial("IPE")+IPB->IPB_CODIGO,.t.))
#IFDEF TOP
	EndIf
#ENDIF

While xFilial("IPE")+IPB->IPB_CODIGO==IPE_FILIAL+IPE_CODIGO .And. !Eof()
	aAdd(oFormulario:aRodape,{IPE_ORDEM, IPE_NOME, IPE_TIPO, IPE_TAM, IPE_DEC, IPE_OBJ, IPE_CBOX, IPE_VAR, IPE_VALID, IPE_VISIV, IPE_KEY, IPE_EDIT, IPE_INIT, IPE_PICT, IPE_DESC })
	if (len(aRefer)>0)
		dbSelectArea("IPH")
		dbSetorder(2)
		if (dbSeek(xFilial("IPH")+aRefer[4]+cProcesso+cVersao+aRefer[1]+aRefer[2]+aRefer[3]+IPE->IPE_NOME))
			If !(IPE->IPE_TIPO ='5')		     
		        oFormulario:aRodape[len(oFormulario:aRodape)][13] := 'xBIConvTo("'+if(IPE->IPE_TIPO ='1',"C",(if(IPE->IPE_TIPO ='2',"N",if(IPE->IPE_TIPO ='3',"L","D"))))+'","' + alltrim(IPH->IPH_VALOR) +'")'
		    Else
		    	oFormulario:aRodape[len(oFormulario:aRodape)][13] :=  'MSMM(alltrim("' + IPH->IPH_VALOR + '"))'
		    EndIf
		endif
	endif
	dbSelectArea("IPE")
	dbSkip()
EndDo
if (IPB->IPB_OBS)
	aAdd(oFormulario:aRodape,{len(oFormulario:aRodape)+1,"IPH_OBS","1"/*"C"*/, 140, 0, "G", "", "", "", "1", "2", "1", "", "",STR0016 })
	if (len(aRefer)>0)
		dbSelectArea("IPH")
		dbSetorder(2)
		if (dbSeek(xFilial("IPH")+aRefer[4]+cProcesso+cVersao+aRefer[1]+aRefer[2]+aRefer[3]+"IPH_OBS"))
			oFormulario:aRodape[len(oFormulario:aRodape)][13] := 'xBIConvTo("C","'+alltrim(IPH->IPH_VALOR)+'")'
		endif
	endif
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Encerra a area de trabalho da query                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( lQuery )
	dbSelectArea("IPE")
	dbCloseArea()
	ChkFile("IPE",.F.)
	dbSelectArea("IPE")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Execucao da funcao de preenchimento do usuario ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if (!empty(IPB->IPB_PREENC) .and. ExistBlock(IPB->IPB_PREENC))
	aCols2 := ExecBlock(IPB->IPB_PREENC,.F.,.F.,{oFormulario,@aHeader2,@aCols2})
	
	For nCntFor := 1 to len(aCols2)
		//Verfica se o valor de todos os campos foi passado no array de retorno da função de preenchimento.
		If ( len(aCols2[nCntFor]) == len(aHeader2) )                                                       
			//Acrescenta o idenficador de item ativo ao array. 
			aAdd(aCols2[nCntFor], .F.)	
		Else 
			Alert(STR0028) /*"Ocorreu um erro no preenchimento automático dos itens do formulário"*/				
			aCols2 := {}				 
			exit
		EndIf 
	Next nCntFor  

Endif     

aSize := MsAdvSize()
aObjects := {}
AAdd( aObjects, {   0, 100, .t., .t. } )
AAdd( aObjects, { 100, 100, .t., .t. } )
AAdd( aObjects, { 100, 015, .t., .f. } )
aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )
aPosGet := MsObjGetPos(aSize[3]-aSize[1],315,{{003,033,160,200,240,263}} )

//DEFINE MSDIALOG oDlg TITLE IPB->IPB_NOME From aSize[7],00 To aSize[6],aSize[5] OF oMainWnd PIXEL
DEFINE MSDIALOG oDlg TITLE AllTrim(IPB->IPB_NOME) From aSize[7],00 To aSize[6],aSize[5] OF oMainWnd PIXEL
nCntFor := 1

oScrCab := TScrollBox():New(oDlg,00,00,170,200,.T.,.F.,.T.)
oScrCab:Align := CONTROL_ALIGN_TOP
oScrCab:nHeight := 150

nLin := 1
For nG := 1 To Len(oFormulario:aProps)
	nLin := oFormulario:AdicProp(nG,nLin,oScrCab,oFormulario:oFtArial8,oFormulario:oFtArial8B)
Next
oDlgAtiva := oScrCab

//MsNewGetDados():New(nSuperior,nEsquerda,nInferior,nDireita,nOperacao,cLinhaOk,cTudoOk,cIniCpos,aAlter,nFreeze,nMax,cCampoOk,cSuperApagar,cApagaOk,oWnd,aHeader,aCols)
if (len(aHeader2)>0 .and. !empty(aheader[1][1]))
	oGetDad1 := MsNewGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],GD_INSERT+GD_DELETE+GD_UPDATE,'AllwaysTrue()','AllwaysTrue()',,,,ipb->ipb_linhas,,,,oDlg,aHeader2,aCols2)
	oGetDad1:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	oGetDad1:ForceRefresh()
	nSize += oGetDad1:oBrowse:nHeight
//else
//	oGetDad1 := MsNewGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],GD_INSERT+GD_DELETE+GD_UPDATE,'AllwaysTrue()','AllwaysTrue()',,,,,,,,oDlg,aHeader2,aCols2)
endif

oPnlBtn := BPMBarBtn():New(oDlg,"B")

if (Len(oFormulario:aRodape) > 0) //.and. !empty(oFormulario:aRodape[1][1])) //.or. len(aHeader2)>0)
	oScrRod := TScrollBox():New(oDlg,00,00,170,200,.T.,.F.,.T.)
	oScrRod:Align := CONTROL_ALIGN_BOTTOM
	oScrRod:nHeight := 150 
	
	nLin := 1
	For nG := 1 To Len(oFormulario:aRodape)
		nLin := oFormulario:AdicProp(nG,nLin,oScrRod,oFormulario:oFtArial8,oFormulario:oFtArial8B,.t.)
	Next
	oDlgAtiva := oScrRod 
	nSize += 200
else
	oDlgAtiva := oDlg
endif
nLin := nLin+30

if (IPB->IPB_APROV .and. len(aCols2)>0) //digitacao dos dados para posterior aprovacao
//	@ nLin, 300 BUTTON oBtnReprovar PROMPT "Bco de conhecimento" SIZE 50,10 ACTION { || MsDocCall() } OF oScrRod PIXEL		//Bco de conhecimento
	If lPreview
		oBtnAprovar  := oPnlBtn:AddBtn(STR0012,"",{|| lRetorno:=nil,oDlg:end() })		//Aprovar
		oBtnReprovar := oPnlBtn:AddBtn(STR0013,"",{|| lRetorno:=nil,oDlg:end() })		//Reprovar
					
	 	//	if (IPB->IPB_DOCS)
	 	//		oBtnAnx := oPnlBtn:AddBtn(STR0017,"",{|| })
	 	//	Endif
	    	
		oBtnCancela  := oPnlBtn:AddBtn(STR0015,"",{|| lRetorno:=nil,oDlg:end() })
	Else
		oBtnAprovar  := oPnlBtn:AddBtn(STR0012,"",{|| lRetorno:=.t., oDlg:end() })		//Aprovar
		oBtnReprovar := oPnlBtn:AddBtn(STR0013,"",{|| lRetorno:=.f., oDlg:end() })		//Reprovar
	   
		//if (IPB->IPB_DOCS)
		//	if (type("aRotina")=="A")
		//		oBtnAnx := oPnlBtn:AddBtn(STR0017,"",{|| MsDocument("IPF",IPF->(recno()),1)})
		//	else
		//		oBtnAnx := oPnlBtn:AddBtn(STR0014,"",{|| cCadastro := "BPM - " + STR0017,aRotina := {{"","MsDocument",0,4}},MsDocument("IPF",IPF->(recno()),1)})
		//	endif			
		//endif    
			
		oBtnCancela  := oPnlBtn:AddBtn(STR0015,"",{|| lRetorno:=nil,oDlg:end() })
	Endif
else
	If lPreview
		oBtnConfirma := oPnlBtn:AddBtn(STR0014,"",{|| lRetorno:=nil,oDlg:end()})
		oBtnCancela  := oPnlBtn:AddBtn(STR0015,"",{|| lRetorno:=nil,oDlg:end()}) 
		
		//if (IPB->IPB_DOCS)
		//	oBtnAnx := oPnlBtn:AddBtn(STR0017,"",{|| })
		//Endif
		
	Else
		oBtnConfirma := oPnlBtn:AddBtn(STR0014,"",{|| lRetorno:=lValida(oFormulario),if(lRetorno,oDlg:end(),nil) })
		oBtnCancela  := oPnlBtn:AddBtn(STR0015,"",{|| lRetorno:=nil,oDlg:end() })
		
		//if (IPB->IPB_DOCS)
		//	if (type("aRotina")=="A")
		//		oBtnAnx := oPnlBtn:AddBtn(STR0017,"",{|| MsDocument("IPF",IPF->(recno()),1)})	//anexos
		//   	Else
		//   		oBtnAnx := oPnlBtn:AddBtn(STR0017,"",{|| cCadastro := "BPM - " + STR0017,aRotina := {{"","MsDocument",0,4}},MsDocument("IPF",IPF->(recno()),1)})
		//   	Endif
		//Endif
		
	Endif
endif

ACTIVATE MSDIALOG oDlg
If !lPreview
	if (lRetorno <> nil)  // .and. lRetorno) //inicio da gravação dos dados digitados
		if (oGetDad1 <> nil) //possui itens
			for ng:=1 to len(oGetDad1:aCols)
				if!(oGetDad1:aCols[ng][len(oGetDad1:aCols[ng])])
					for ncntfor:=1 to (len(oGetDad1:aCols[ng])-1)
						if (valtype(oGetDad1:aCols[ng,nCntFor])=="C")
							aadd(oFormulario:aItens,{oGetDad1:aHeader[ncntfor][2],oGetDad1:aCols[ng,nCntFor],ng,"C"})
						elseif (valtype(oGetDad1:aCols[ng,nCntFor])=="D")
							aadd(oFormulario:aItens,{oGetDad1:aHeader[ncntfor][2],dTos(oGetDad1:aCols[ng,nCntFor]),ng,"D"})
						elseif (valtype(oGetDad1:aCols[ng,nCntFor])=="L")
							aadd(oFormulario:aItens,{oGetDad1:aHeader[ncntfor][2],Alltrim(Str(oGetDad1:aCols[ng,nCntFor])),ng,"L"})
						else //numerico
							aadd(oFormulario:aItens,{oGetDad1:aHeader[ncntfor][2],Str(oGetDad1:aCols[ng,nCntFor],oGetDad1:aHeader[nCntFor][4],oGetDad1:aHeader[nCntfor][5]),ng,"N"})
						endif
					next
				endif
			next
		endif
		
		if !empty(IPB->IPB_OK)
			oFormulario:ExecFunc(IPB->IPB_OK)
		endif
		b015Gravar(cFormulario,cProcesso,cVersao,cAtividade,cSequencia,cId,oFormulario)
	endif
Else
	lRetorno := Nil
Endif
RestArea(aArea)
Return(lRetorno) //nil=Cancelou //.t.=aprovou ou confirmou//.f.=rejeitou

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ B015Html ³ Autor ³ Aline Correa do Vale  ³ Data ³05.03.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de Montagem e Visualizacao do Formulario html        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias do arquivo                                     ³±±
±±³          ³ExpN2: Registro do Arquivo                                  ³±±
±±³          ³ExpN3: Opcao da MBrowse                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function B015Html( cProcesso, cVersao, aForm, aRefer )
//cFormulario,cProcesso,cVersao,cAtividade,cSequencia,cId)
Local aArea      := GetArea()
Local aPosObj    := {}
Local aObjects   := {}
Local aSize      := {}
Local oGetDad1
Local oScrCab, oScrRod
Local cAtividade := aForm[1]
Local cSequencia := aForm[2]
Local cId 		 := aForm[3]
Local cFormulario:= aForm[4]

Local nX		:= 0
Local nG		:= 0
Local nLin		:= 0
Local lRet		:= .T.
Local lQuery	:= .F.
Local cQuery	:= ""
Local nCntFor	:= 0
Local nRecIPC	:= 0
Local aCpos		:= {}

Local aHeader  := {}
Local aCols    := {}
Local aHeader1 := {}
Local aCols1   := {}
Local aHeader2 := {}
Local aCols2   := {}
Local aHeader3 := {}
Local aCols3   := {}
Local oFormulario := BpmForm():New()
Local cHtmlFile := ""
local oDlgHtml, oTIBrowser, oBtnNav, oBtnPrint, oBtnHome
Local cTempForm := "FORM15_" + IPB->IPB_CODIGO + ".html"

If !B015VerPerm()
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpa algum filtro do IPB                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IPB->( dbClearFilter() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem da Variaveis de Memoria                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("IPB")
dbSetOrder(1)
if (valtype(cFormulario)=="C")
	IPB->(msSeek(xFilial("IPB")+cFormulario))
endif

For nCntFor := 1 To FCount()
	M->&(FieldName(nCntFor)) := FieldGet(nCntFor)
	Aadd(aCpos,FieldName(nCntFor))
Next nCntFor

dbSelectArea("IPC")
dbSetOrder(1)
dbSeek(xFilial("IPC")+IPB->IPB_CODIGO,.t.)
nRecIPC := Recno()

#IFDEF TOP
	If ( TcSrvType()!="AS/400" )
		lQuery := .T.
		cQuery := "SELECT IPC.*,IPC.R_E_C_N_O_ IPCRECNO "
		cQuery += "FROM "+RetSqlName("IPC")+" IPC "
		cQuery += "WHERE IPC.IPC_FILIAL='"+xFilial("IPC")+"' AND "
		cQuery +=       "IPC.IPC_CODIGO='"+IPB->IPB_CODIGO+"' AND "
		cQuery +=       "IPC.D_E_L_E_T_<>'*' "
		cQuery += "ORDER BY "+SqlOrder(IPC->(IndexKey()))

		cQuery := ChangeQuery(cQuery)

		IPC->( dbCloseArea() )
	EndIf
#ENDIF
		IPC->(MsSeek(xFilial("IPC")+IPB->IPB_CODIGO,.t.))

//cprocesso:="A"


While xFilial("IPC")+IPB->IPB_CODIGO==IPC_FILIAL+IPC_CODIGO .And. !Eof()
	aAdd(oFormulario:aProps,{IPC_ORDEM, IPC_NOME, IPC_TIPO, IPC_TAM, IPC_DEC, IPC_OBJ, IPC_CBOX, IPC_VAR, IPC_VALID, IPC_VISIV, IPC_KEY, IPC_EDIT, IPC_INIT, IPC_PICT, IPC_DESC })
	if !empty(cProcesso+cVersao+cAtividade+cSequencia+cId)
		dbSelectArea("IPF")
		dbSetorder(2)
		if (dbSeek(xFilial("IPF")+cFormulario+cProcesso+cVersao+cAtividade+cSequencia+cId+IPC->IPC_NOME))
			oFormulario:aProps[len(oFormulario:aProps)][13] := 'xBIConvTo("'+if(IPC->IPC_TIPO='1',"C",(if(IPC->IPC_TIPO='2',"N",if(IPC->IPC_TIPO='3',"L","D"))))+'","'+alltrim(IPF->IPF_VALOR)+'")'
		endif
	endif
	dbSelectArea("IPC")
	dbSkip()
EndDo    



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem do aHeader e aCols (1) usando a Funcao FillGetDados  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( lQuery )
	dbSelectArea("IPC")
	dbCloseArea()
	ChkFile("IPC",.F.)
EndIf

dbSelectArea("IPC")
dbSetOrder(1)
IPC->(dbGoto(nRecIPC))

dbSelectArea("IPD")
dbSetOrder(1)
#IFDEF TOP
	If ( TcSrvType()!="AS/400" )
		lQuery := .T.
		cQuery := "SELECT IPD.*,IPD.R_E_C_N_O_ IPDRECNO "
		cQuery += "FROM "+RetSqlName("IPD")+" IPD "
		cQuery += "WHERE IPD.IPD_FILIAL='"+xFilial("IPD")+"' AND "
		cQuery +=       "IPD.IPD_CODIGO='"+IPB->IPB_CODIGO+"' AND "
		cQuery +=       "IPD.D_E_L_E_T_<>'*' "
		cQuery += "ORDER BY "+SqlOrder(IPD->(IndexKey()))

		cQuery := ChangeQuery(cQuery)
		IPD->( dbCloseArea() )

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"IPD",.T.,.T.)
		For nCntFor := 1 To Len(aHeader)
			If aHeader[nCntFor,8] <> "C" .And. aHeader[nCntFor,10] <> "V"
				TcSetField("IPD",AllTrim(aHeader[nCntFor][2]),aHeader[nCntFor,8],aHeader[nCntFor,4],aHeader[nCntFor,5])
			EndIf 	
		Next nCntFor
	Else
#ENDIF
		IPD->(MsSeek(xFilial("IPD")+IPB->IPB_CODIGO,.t.))
#IFDEF TOP
	EndIf
#ENDIF

aHeader:= {}
While xFilial("IPD")+IPB->IPB_CODIGO==IPD_FILIAL+IPD_CODIGO .And. !Eof()
	Aadd(aHeader,{ TRIM(IPD->IPD_DESC),;
		TRIM(IPD->IPD_NOME),;
		IPD->IPD_PICT,;
		IPD->IPD_TAM,;
		IPD->IPD_DEC,;
		IPD->IPD_VALID,;
		,;
		if(IPD->IPD_TIPO="1","C", if(IPD->IPD_TIPO="2","N",if(IPD->IPD_TIPO="4","D","L")))})
	dbSelectArea("IPD")
	dbSkip()
EndDo

if !empty(cProcesso+cVersao+cAtividade+cSequencia+cId)
	dbSelectArea("IPG")
	dbSetorder(2)
	cItem := "01"
	dbSeek(xFilial("IPG")+cFormulario+cProcesso+cVersao+cAtividade+cSequencia+cId+cItem,.t.)
	cChave := xFilial("IPG")+cFormulario+cProcesso+cVersao+cAtividade+cSequencia+cId
	while(cChave+cItem = IPG_FILIAL+IPG_CODFOR+IPG_PROC+IPG_VRPROC+IPG_ATIVID+IPG_SEQ+IPG_ID+IPG_ITEM .and. !eof())
		aadd(aCols,{})
		for ng:=1 to len(aHeader)
			if (dbSeek(xFilial("IPG")+cFormulario+cProcesso+cVersao+cAtividade+cSequencia+cId+cItem+aHeader[ng][2]))
				aadd(aCols[len(aCols)],xBIConvTo(aHeader[ng][8],alltrim(IPG->IPG_VALOR)))
			endif
		next
		aadd(aCols[len(aCols)],.f.)
		dbSkip()
		cItem := IPG_ITEM
	enddo
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Encerra a area de trabalho da query                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( lQuery )
	dbSelectArea("IPD")
	dbCloseArea()
	ChkFile("IPD",.F.)
	dbSelectArea("IPD")
EndIf

aHeader2 := aClone(aHeader)
aCols2   := aClone(aCols)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem do aHeader e aCols (3)                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeader:= {}
aCols  := {}

dbSelectArea("SX3")
dbSetOrder(1)
MsSeek("IPE")
While ( !Eof() .And. SX3->X3_ARQUIVO == "IPE" )
	If ( X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL ) .and. AllTrim(SX3->X3_CAMPO) != "IPE_CODIGO"
		Aadd(aHeader,{ TRIM(X3Titulo()),;
			TRIM(SX3->X3_CAMPO),;
			SX3->X3_PICTURE,;
			SX3->X3_TAMANHO,;
			SX3->X3_DECIMAL,;
			SX3->X3_VALID ,;
			SX3->X3_USADO,;
			SX3->X3_TIPO,;
			SX3->X3_F3,;
			SX3->X3_CONTEXT,;
			SX3->X3_CBOX,;
			SX3->X3_RELACAO } )
	EndIf
	dbSelectArea("SX3")
	dbSkip()
EndDo

dbSelectArea("IPE")
dbSetOrder(1)
#IFDEF TOP
	If ( TcSrvType()!="AS/400" )
		lQuery := .T.
		cQuery := "SELECT IPE.*,IPE.R_E_C_N_O_ IPDRECNO "
		cQuery += "FROM "+RetSqlName("IPE")+" IPE "
		cQuery += "WHERE IPE.IPE_FILIAL='"+xFilial("IPE")+"' AND "
		cQuery +=       "IPE.IPE_CODIGO='"+IPB->IPB_CODIGO+"' AND "
		cQuery +=       "IPE.D_E_L_E_T_<>'*' "
		cQuery += "ORDER BY "+SqlOrder(IPE->(IndexKey()))

		cQuery := ChangeQuery(cQuery)
		IPE->( dbCloseArea() )

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"IPE",.T.,.T.)
		For nCntFor := 1 To Len(aHeader)
			If aHeader[nCntFor,8] <> "C" .And. aHeader[nCntFor,10] <> "V"
				TcSetField("IPE",AllTrim(aHeader[nCntFor][2]),aHeader[nCntFor,8],aHeader[nCntFor,4],aHeader[nCntFor,5])
			EndIf 	
		Next nCntFor
	Else
#ENDIF
		IPE->(MsSeek(xFilial("IPE")+IPB->IPB_CODIGO,.t.))
#IFDEF TOP
	EndIf
#ENDIF

While xFilial("IPE")+IPB->IPB_CODIGO==IPE_FILIAL+IPE_CODIGO .And. !Eof()
	aAdd(oFormulario:aRodape,{IPE_ORDEM, IPE_NOME, IPE_TIPO, IPE_TAM, IPE_DEC, IPE_OBJ, IPE_CBOX, IPE_VAR, IPE_VALID, IPE_VISIV, IPE_KEY, IPE_EDIT, IPE_INIT, IPE_PICT })
	if !empty(cProcesso+cVersao+cAtividade+cSequencia+cId)
		dbSelectArea("IPH")
		dbSetorder(2)
		if (dbSeek(xFilial("IPH")+cFormulario+cProcesso+cVersao+cAtividade+cSequencia+cId+IPE->IPE_NOME))
			oFormulario:aRodape[len(oFormulario:aRodape)][13] := 'xBIConvTo("'+if(IPE->IPE_TIPO='1',"C",(if(IPE->IPE_TIPO='2',"N",if(IPE->IPE_TIPO='3',"L","D"))))+'","'+alltrim(IPH->IPH_VALOR)+'")'
		endif
	endif
	dbSelectArea("IPE")
	dbSkip()
EndDo
if (IPB->IPB_OBS)
	aAdd(oFormulario:aRodape,{len(oFormulario:aRodape)+1,"IPH_OBS","1"/*"C"*/, 249, 0, "G", "", "cObs", "", "1", "2", "1", "", "" })
	if !empty(cProcesso+cVersao+cAtividade+cSequencia+cId)
		dbSelectArea("IPH")
		dbSetorder(2)
		if (dbSeek(xFilial("IPH")+cFormulario+cProcesso+cVersao+cAtividade+cSequencia+cId+"IPH_OBS"))
			oFormulario:aRodape[len(oFormulario:aRodape)][13] := 'xBIConvTo("C","'+alltrim(IPH->IPH_VALOR)+'")'
		endif
	endif
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Encerra a area de trabalho da query                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( lQuery )
	dbSelectArea("IPE")
	dbCloseArea()
	ChkFile("IPE",.F.)
	dbSelectArea("IPE")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Execucao da funcao de preenchimento do usuario ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if (!empty(IPB->IPB_PREENC) .and. ExistBlock(IPB->IPB_PREENC))
	ExecBlock(IPB->IPB_PREENC,.F.,.F.,{oFormulario,@aHeader2,@aCols2})
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se a execucao for manual, exibe interface³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize := MsAdvSize()
aObjects := {}
AAdd( aObjects, {   0, 100, .t., .t. } )
AAdd( aObjects, { 100, 100, .t., .t. } )
AAdd( aObjects, { 100, 015, .t., .f. } )
aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )
aPosGet := MsObjGetPos(aSize[3]-aSize[1],315,{{003,033,160,200,240,263}} )

//***************** Inicio do Html ***********************
	// Montagem do cabeçalho do html
	//oHtmFile := TBIFileIO():New(cTempForm)
	cHtmlFile += ('<html>')+CRLF
	cHtmlFile += ('<head>')+CRLF
	cHtmlFile += ('<title>'+M->IPB_NOME+'</title>')+CRLF
	cHtmlFile += ('<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">')+CRLF
	cHtmlFile += ('</head>')+CRLF
	cHtmlFile += ('<body>')+CRLF
	cHtmlFile += ('<table width="100%" border="0" cellspacing="0" cellpadding="0">')+CRLF
	cHtmlFile += ('<tr>')+CRLF
	cHtmlFile += ('<td width="150"><img src="lgrl01.bmp"></td>')+CRLF
	cHtmlFile += ('<td>')+CRLF
	cHtmlFile += ('<table width="100%" border="0" cellspacing="0" cellpadding="0">')+CRLF
	cHtmlFile += ('<tr><td align="center"><font size="4" face="Verdana, Arial, Helvetica, sans-serif">Organização</font></td></tr>')+CRLF
	cHtmlFile += ('<tr><td align="center"><font size="5" face="Verdana, Arial, Helvetica, sans-serif">' + cBIStr(IPB->IPB_DESCR) + '</font></td></tr>')+CRLF
	cHtmlFile += ('</table>')+CRLF
	cHtmlFile += ('</td>')+CRLF
	cHtmlFile += ('<td width="150" align="right" valign="top"><font size="2" face="Verdana, Arial, Helvetica, sans-serif">Emissão: ' + dtoc(dDatabase) + '</font></td>')+CRLF
	cHtmlFile += ('</tr>')+CRLF
	cHtmlFile += ('</table>')+CRLF                                                       
	cHtmlFile += ('<table width="100%" border="0" cellspacing="0" cellpadding="0">')+CRLF
	cHtmlFile += ('<tr><td><font size="2" face="Verdana, Arial, Helvetica, sans-serif">&nbsp;</font></td></tr>')+CRLF
	cHtmlFile += ('<tr><td>&nbsp;</td></tr>')+CRLF
	cHtmlFile += ('</table>')+CRLF
	
	cHtmlFile += ('<table width="100%" border="1" cellpadding="0" cellspacing="0" bordercolor="#FFFFFF">')+CRLF
	//While xFilial("IPC")+IPB->IPB_CODIGO==IPC_FILIAL+IPC_CODIGO .And. !Eof()
	nX := 1
	while nX <= len(oFormulario:aProps)
		// Monta cabeçalho da perspectiva
		
		cHtmlFile += ('<tr>')+CRLF
		//aAdd(oFormulario:aProps,{IPC_ORDEM, IPC_NOME, IPC_TIPO, IPC_TAM, IPC_DEC, IPC_OBJ, IPC_CBOX, IPC_VAR, IPC_VALID, IPC_VISIV, IPC_KEY, IPC_EDIT, IPC_INIT, IPC_PICT,IPC_DESC })
	    oFormulario:aProps[nx,8] = if(!empty(oFormulario:aProps[nx,13]),&(oFormulario:aProps[nx,13]),oFormulario:aProps[nx,8])
		if (len(oFormulario:aProps)>nX+2)
			cHtmlFile += ('<td width="33%" bgcolor="#ACA6D2" align="center"><strong><font size="2" face="Verdana, Arial, Helvetica, sans-serif">'+oFormulario:aProps[nx][2]+'</font></strong></td>')+CRLF
			cHtmlFile += ('<td width="33%" bgcolor="#ACA6D2" align="center"><input name="'+alltrim(oFormulario:aProps[nx][13])+'" type="text" class="combo" value="'+alltrim(oFormulario:aProps[nx][8])+'" maxlength="'+alltrim(Str(oFormulario:aProps[nx][4]))+'"></td>')+CRLF
			nX ++
			oFormulario:aProps[nx,8] = if(!empty(oFormulario:aProps[nx,13]),&(oFormulario:aProps[nx,13]),oFormulario:aProps[nx,8])
			cHtmlFile += ('<td width="33%" bgcolor="#ACA6D2" align="center"><strong><font size="2" face="Verdana, Arial, Helvetica, sans-serif">'+cBIStr(oFormulario:aProps[nx][8])+'</font></strong></td>')+CRLF
			cHtmlFile += ('<td width="33%" bgcolor="#ACA6D2" align="center"><input name="'+alltrim(oFormulario:aProps[nx][8])+'" type="text" class="combo" value="" onKeyPress="return letternumber(event)" maxlength="'+alltrim(Str(oFormulario:aProps[nx][4]))+'"></td>')+CRLF
			nX ++
		    oFormulario:aProps[nx,8] = if(!empty(oFormulario:aProps[nx,13]),&(oFormulario:aProps[nx,13]),oFormulario:aProps[nx,8])
			cHtmlFile += ('<td width="33%" bgcolor="#ACA6D2" align="center"><strong><font size="2" face="Verdana, Arial, Helvetica, sans-serif">'+cBIStr(oFormulario:aProps[nx][8])+'</font></strong></td>')+CRLF
			cHtmlFile += ('<td width="33%" bgcolor="#ACA6D2" align="center"><input name="'+alltrim(oFormulario:aProps[nx][8])+'" type="text" class="combo" value="" onKeyPress="return letternumber(event)" maxlength="'+alltrim(Str(oFormulario:aProps[nx][4]))+'"></td>')+CRLF
		elseif (len(oFormulario:aProps)>nX+1)
			cHtmlFile += ('<td width="50%" bgcolor="#ACA6D2" align="center"><strong><font size="2" face="Verdana, Arial, Helvetica, sans-serif">'+cBIStr(oFormulario:aProps[nx][8])+'</font></strong></td>')+CRLF
			cHtmlFile += ('<td width="50%" bgcolor="#ACA6D2" align="center"><input name="'+alltrim(oFormulario:aProps[nx][8])+'" type="text" class="combo" value="" onKeyPress="return letternumber(event)" maxlength="'+alltrim(Str(oFormulario:aProps[nx][4]))+'"></td>')+CRLF
			nX ++
		    oFormulario:aProps[nx,8] = if(!empty(oFormulario:aProps[nx,13]),&(oFormulario:aProps[nx,13]),oFormulario:aProps[nx,8])
			cHtmlFile += ('<td width="50%" bgcolor="#ACA6D2" align="center"><strong><font size="2" face="Verdana, Arial, Helvetica, sans-serif">'+cBIStr(oFormulario:aProps[nx][8])+'</font></strong></td>')+CRLF
			cHtmlFile += ('<td width="50%" bgcolor="#ACA6D2" align="center"><input name="'+alltrim(oFormulario:aProps[nx][8])+'" type="text" class="combo" value="" onKeyPress="return letternumber(event)" maxlength="'+alltrim(Str(oFormulario:aProps[nx][4]))+'"></td>')+CRLF
		else
		    oFormulario:aProps[nx,8] = if(!empty(oFormulario:aProps[nx,13]),&(oFormulario:aProps[nx,13]),oFormulario:aProps[nx,8])
			cHtmlFile += ('<td" bgcolor="#ACA6D2" align="center"><strong><font size="2" face="Verdana, Arial, Helvetica, sans-serif">'+cBIStr(oFormulario:aProps[nx][8])+'</font></strong></td>')+CRLF
			cHtmlFile += ('<td" bgcolor="#ACA6D2" align="center"><input name="'+alltrim(oFormulario:aProps[nx][8])+'" type="text" class="combo" value="" onKeyPress="return letternumber(event)" maxlength="'+alltrim(Str(oFormulario:aProps[nx][4]))+'"></td>')+CRLF
		endif
		cHtmlFile += ('</tr>')+CRLF

		nX ++
	EndDo

	cHtmlFile += ('</table>')+CRLF

	// ********************* IPD - linhas (getdados)
	cHtmlFile += ('<table width="100%" border="1" cellpadding="0" cellspacing="0" bordercolor="#FFFFFF">')+CRLF
		
	cHtmlFile += ('<tr>')+CRLF
	//aAdd(oFormulario:aProps,{IPC_ORDEM, IPC_NOME, IPC_TIPO, IPC_TAM, IPC_DEC, IPC_OBJ, IPC_CBOX, IPC_VAR, IPC_VALID, IPC_VISIV, IPC_KEY, IPC_EDIT, IPC_INIT, IPC_PICT })
	for nX := 1 to len(aHeader2)
		cHtmlFile += ('<td bgcolor="#ACA6D2" align="center"><strong><font size="2" face="Verdana, Arial, Helvetica, sans-serif">'+aHeader2[nX][2]+'</font></strong></td>')+CRLF
	next
	cHtmlFile += ('</tr>')+CRLF
	for nG := 1 to IPB->IPB_LINHAS
		cHtmlFile += ('<tr>')+CRLF
		for nX := 1 to len(aHeader2)
			cHtmlFile += ('<td bgcolor="#ACA6D2" align="center"><input name="'+alltrim(aHeader2[nx][2])+'" type="text" class="combo" value="" onKeyPress="return letternumber(event)" maxlength="'+alltrim(Str(aHeader2[nx][4]))+'"></td>')+CRLF
		next
		cHtmlFile += ('</tr>')+CRLF
	next
	cHtmlFile += ('</table>')+CRLF                          

	// cria linha em branco 
	cHtmlFile += ('<tr>')+CRLF
	cHtmlFile += ('<td colspan="4">&nbsp;</td>')+CRLF
	cHtmlFile += ('</tr>')+CRLF

	//Rodapé
	cHtmlFile += ('<table width="100%" border="1" cellpadding="0" cellspacing="0" bordercolor="#FFFFFF">')+CRLF
	//While xFilial("IPC")+IPB->IPB_CODIGO==IPC_FILIAL+IPC_CODIGO .And. !Eof()
	nX := 1
	while nX <= len(oFormulario:aRodape)
		// Monta cabeçalho da perspectiva
		
		cHtmlFile += ('<tr>')+CRLF
		if (len(oFormulario:aRodape)>2)
			cHtmlFile += ('<td width="33%" bgcolor="#ACA6D2" align="center"><strong><font size="2" face="Verdana, Arial, Helvetica, sans-serif">'+oFormulario:aRodape[nx][2]+'</font></strong></td>')+CRLF
			cHtmlFile += ('<td width="33%" bgcolor="#ACA6D2" align="center"><input name="'+alltrim(oFormulario:aRodape[nx][8])+'" type="text" class="combo" value="'+cBIStr(oFormulario:aRodape[nx][8])+'" onKeyPress="return letternumber(event)" maxlength="'+alltrim(Str(oFormulario:aRodape[nx][4]))+'"></td>')+CRLF
		else
			cHtmlFile += ('<td bgcolor="#ACA6D2" align="center"><strong><font size="2" face="Verdana, Arial, Helvetica, sans-serif">'+oFormulario:aRodape[nx][2]+'</font></strong></td>')+CRLF
			cHtmlFile += ('<td bgcolor="#ACA6D2" align="center"><input name="'+alltrim(oFormulario:aRodape[nx][8])+'" type="text" class="combo" value="" onKeyPress="return letternumber(event)" maxlength="'+alltrim(Str(oFormulario:aRodape[nx][4]))+'"></td>')+CRLF
		endif
		cHtmlFile += ('</tr>')+CRLF

		nX ++
	EndDo

	cHtmlFile += ('</table>')+CRLF
	cHtmlFile += ('</body>')+CRLF
	nHandle := fcreate(cTempForm)
	if (nHandle>0)
		fwrite(nHandle, @cHtmlFile)
		fclose(nHandle)
	endif
	//Faz a copia do relatorio para o diretorio de Spool
	//oHtmFile:lCopyFile(cTempForm)
	
	//oHtmFile:lClose()

//******************* Fim do Html ************************
//
cTempForm := getsrvprofstring("ROOTPATH","")+getsrvprofstring("STARTPATH","")+"\"+cTempForm
DEFINE MSDIALOG oDlgHtml FROM aSize[7],0 TO aSize[6],aSize[5] OF oMainWnd PIXEL TITLE "Teste TIBrowser"
oTIBrowser:= TIBrowser():New( 0,0, 320, 460, cTempForm, oDlgHtml )
//oTIBrowser:= TIBrowser():New( 10,10, 320, 460, "http://www.google.com", oDlgHtml )
//@ 10, 160 BUTTON oBtnNav PROMPT "Ir para Microsiga" SIZE 50,10 ACTION oTIBrowser:Navigate("http://www.microsiga.com.br") OF oDlgHtml PIXEL
//@ 20, 160 BUTTON oBtnPrint PROMPT "Imprimir" SIZE 50,10 ACTION oTIBrowser:Print() OF oDlgHtml PIXEL
//@ 30, 160 BUTTON oBtnHome PROMPT "Home" SIZE 50,10 ACTION oTIBrowser:GoHome() OF oDlgHtml PIXEL
oTIBrowser:align:= CONTROL_ALIGN_ALLCLIENT
ACTIVATE MSDIALOG oDlgHtml CENTERED

//ferase(cTempForm)
RestArea(aArea)
Return(.T.)

/***************************************************************
** Autor * Aline Corrêa do Vale            * 13/03/2007  **
** Objetivo: Validar cabeçalho e rodapé do formulário **
** Parametros aPropriedades                                   **
** 1=ORDEM, 2=NOME, 3=TIPO, 4=TAM, 5=DEC, 6=OBJ, 7=CBOX, 8=VAR, 9=VALID, 10=VISIV, 11=KEY, 12=EDIT, 13=INIT, 14=PICT
****************************************************************
*/
function lValida(oFormulario,nPos,lRodape)
local lRetorno := .t.
local ni := 0
local cVar
local cValida := "" 

local bErro := ErrorBlock({|e| lRetorno:=.f., ErroExec15(e,alltrim(oFormulario:aProps[ni][2]))})

begin sequence
	//aAdd(oFormulario:aProps,{IPC_ORDEM, IPC_NOME, IPC_TIPO, IPC_TAM, IPC_DEC, IPC_OBJ, IPC_CBOX, IPC_VAR, IPC_VALID, IPC_VISIV, IPC_KEY, IPC_EDIT, IPC_INIT, IPC_PICT })
	for ni:=1 to len(oFormulario:aProps)
		cValida := alltrim(oFormulario:aProps[ni][9])
		cvar := oFormulario:aProps[ni][2]
		if !(empty(cValida))
		  	&(cVar) := oFormulario:aProps[ni][8]
			if ("!VAZIO()" $ upper(cValida))
				if (empty(oFormulario:aProps[ni][8]))
					MsgStop("O campo " + AllTrim(oFormulario:aProps[ni][2]) + " deve ser preenchido.")
					lRetorno := .f.
					exit
				endif
			endif
			if ("POSITIVO()" $ upper(cValida))
				if (oFormulario:aProps[ni][8]) < 0
					MsgStop("O campo " + AllTrim(oFormulario:aProps[ni][2]) + " deve ser positivo.")
					lRetorno := .f.
					exit
				endif
			endif
			if upper(cValida)<>"!VAZIO()" .and. upper(cValida)<>"POSITIVO()"
				if (!&(cValida))
					lRetorno := .f.
					MsgStop("O campo " + AllTrim(oFormulario:aProps[ni][2]) + " deve ter "+cValida)
					exit
				endif
			endif
		endif
	next
end sequence

bErro := ErrorBlock({|e| lRetorno:=.f., ErroExec15(e,alltrim(oFormulario:aRodape[ni][2]))})
begin sequence	
	for ni:=1 to len(oFormulario:aRodape)
		cValida := alltrim(oFormulario:aRodape[ni][9])
		if !(empty(cValida))
			if ("!VAZIO()" $ upper(cValida))
				if (empty(oFormulario:aRodape[ni][8]))
					MsgStop("O campo " + AllTrim(oFormulario:aRodape[ni][2]) + " deve ser preenchido.")
					lRetorno := .f.
					exit
				endif
			endif
			if ("POSITIVO()" $ upper(cValida))
				if (oFormulario:aRodape[ni][8]) < 0
					MsgStop("O campo " + AllTrim(oFormulario:aRodape[ni][2]) + " deve ser positivo.")
					lRetorno := .f.
					exit
				endif
			endif
			if upper(cValida)<>"!VAZIO()" .and. upper(cValida)<>"POSITIVO()"
				if (!&(cValida))
					lRetorno := .f.
					MsgStop("O campo " + AllTrim(oFormulario:aProps[ni][2]) + " deve ter "+cValida)
					exit
				endif
			endif
		endif
	next
end sequence
ErrorBlock(bErro)   	
return(lRetorno)

Function ErroExec15(e, cCampo)
	Local nErro := 0
	
	nErro := e:gencode
	If nErro > 0
		MsgStop(AllTrim(e:description),"Campo "+cCampo)
		break
	Endif
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³B015GravarºAutor  ³Aline Correa do Valeº Data ³ 14/03/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Funcao de Gravacao dos dados digitados no Formulario		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³True se gravou tudo, False se abortou a gravacao			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1: Codigo do formulario a ser gravado					  º±±
±±º          ³ExpC2: Codigo do processo em execucao						  º±±
±±º          ³ExpC3: Codigo da versao do processo em execucao			  º±±
±±º          ³ExpC4: Codigo da atividade do processo em execucao		  º±±
±±º          ³ExpC5: Sequencia da atividade em execucao					  º±±
±±º          ³ExpC6: Chave unica de execucao do processo				  º±±
±±º          ³ExpO7: Objeto Formulario com os valores digitados			  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function B015Gravar(cFormulario,cProcesso,cVersao,cAtividade,cSequencia,cId,oFormulario)
Local aArea		:= GetArea()
Local lRetorno	:= .f.
Local ni		:= 0
Local cValor 	:= ""

default cFormulario := ""
default cProcesso := ""
default cVersao := ""
default cAtividade := ""
default cSequencia := ""
default cID := ""

begin transaction
if !empty(cProcesso+cVersao+cAtividade+cSequencia+cId)
	for ni:=1 to len(oFormulario:aProps)
		dbSelectArea("IPF")
		dbSetOrder(2)
		if (dbSeek(xFilial("IPF")+cFormulario+cProcesso+cVersao+cAtividade+cSequencia+cId+oFormulario:aProps[ni,2]))
			Reclock("IPF",.f.)
		else
			Reclock("IPF",.t.)
		endif
		IPF_FILIAL	:= xFilial("IPF")
		IPF_CODFOR	:= cFormulario
		IPF_PROC	:= cProcesso
		IPF_VRPROC	:= cVersao
		IPF_ATIVID	:= cAtividade
		IPF_SEQ		:= cSequencia
		IPF_ID		:= cId
		IPF_NOME	:= oFormulario:aProps[ni,2]
		if (oFormulario:aProps[ni,3]="1")
			IPF_VALOR	:= oFormulario:aProps[ni,8]
		elseif (oFormulario:aProps[ni,3]="2") //numerico
			IPF_VALOR	:= Str(val(oFormulario:aProps[ni,8]),oFormulario:aProps[ni,4],oFormulario:aProps[ni,5])
		elseif (oFormulario:aProps[ni,3]="3") //logico
			IPF_VALOR	:= xBIConvTo("C",oFormulario:aProps[ni,8])
		elseif (oFormulario:aProps[ni,3]="4") //data
			IPF_VALOR	:= dtos(oFormulario:aProps[ni,8])		
		elseif (oFormulario:aProps[ni,3]="5") //memo		   
			cValor := oFormulario:aProps[ni,8]       
			gravaMemo (cValor, "IPF", "IPF_VALOR")
		else //logico
			IPF_VALOR	:= Alltrim(Str(oFormulario:aProps[ni,8]))
		endif
		msUnlock()
		lRetorno := .t.
	next
	for ni:=1 to len(oFormulario:aItens)
		dbSelectArea("IPG")
		dbSetOrder(2)
		if (dbSeek(xFilial("IPG")+cFormulario+cProcesso+cVersao+cAtividade+cSequencia+cId+StrZero(oFormulario:aItens[ni,3],len(IPG_ITEM))+oFormulario:aItens[ni,1]))
			Reclock("IPG",.f.)
		else
			Reclock("IPG",.t.)
		endif
		IPG_FILIAL	:= xFilial("IPG")
		IPG_CODFOR	:= cFormulario
		IPG_PROC	:= cProcesso
		IPG_VRPROC	:= cVersao
		IPG_ATIVID	:= cAtividade
		IPG_SEQ		:= cSequencia
		IPG_ID		:= cId
		IPG_NOME	:= oFormulario:aItens[ni,1]
		IPG_VALOR	:= oFormulario:aItens[ni,2]
		IPG_ITEM	:= StrZero(oFormulario:aItens[ni,3],len(IPG_ITEM))
		msUnlock()
	next

	for ni:=1 to len(oFormulario:aRodape)
		dbSelectArea("IPH")
		dbSetOrder(2)
		if (dbSeek(xFilial("IPH")+cFormulario+cProcesso+cVersao+cAtividade+cSequencia+cId+oFormulario:aRodape[ni,2]))
			Reclock("IPH",.f.)
		else
			Reclock("IPH",.t.)
		endif
		IPH_FILIAL	:= xFilial("IPH")
		IPH_CODFOR	:= cFormulario
		IPH_PROC	:= cProcesso
		IPH_VRPROC	:= cVersao
		IPH_ATIVID	:= cAtividade
		IPH_SEQ		:= cSequencia
		IPH_ID		:= cId
		IPH_NOME	:= oFormulario:aRodape[ni,2]
		if (oFormulario:aRodape[ni,3]="1")
			IPH_VALOR	:= oFormulario:aRodape[ni,8]		
		elseif (oFormulario:aRodape[ni,3]="2") //numerico
		    IPH_VALOR	:=  Str(Val(oFormulario:aRodape[ni,8]),oFormulario:aRodape[ni,4], IIf( ValType ( oFormulario:aRodape[ni,5])== 'C',;
		    																				   Val( oFormulario:aRodape[ni,5]),;
		    																				        oFormulario:aRodape[ni,5]))
		elseif (oFormulario:aRodape[ni,3]="3") //logico
			IPF_VALOR	:= xBIConvTo("C",oFormulario:aRodape[ni,8])
		elseif (oFormulario:aRodape[ni,3]="4") //data
			IPH_VALOR	:= dtos(oFormulario:aRodape[ni,8])	 		
		elseif (oFormulario:aRodape[ni,3]= "5") //memo					
			cValor := oFormulario:aRodape[ni,8]        
			gravaMemo (cValor, "IPH", "IPH_VALOR")
		else //logico
			IPH_VALOR	:= Alltrim(Str(oFormulario:aRodape[ni,8]))
		endif

		msUnlock()
	next
endif
end transaction

restArea(aArea)
return lRetorno
    

/* 
cValor 	: Valor que será gravado no campo memo
cAlias  : Alias da tabela no qual o campo memo será gravado
cCpo	: Campo que receberá o key do memo gravado na tabela SYP
*/

Function gravaMemo (cValor, cAlias, cCpo)
	MSMM(,,,cValor,1,,,cAlias,cCpo)
Return


Function getMemo(cCpo)
	Local cRet := ""
	cRet := MSMM( AllTrim(cCpo) )
Return cRet

/* 
cChave : opcional, chave de busca do IPH
cProp  : propriedade que se quer obter o valor, exemplo: APROVADO
oAtivid: instancia da atividade
*/

function getValForm(cChave, cProp, oAtivid)
local cRetorno := ''
local aArea := getArea()

default cChave := ''
default cProp := ''

if (empty(cChave) .and. oAtivid <> nil)
	cChave :=	oAtivid:getShape():getFormID() + ;  //nao
				oAtivid:getProcModel():getID() + ;
				oAtivid:getProcModel():getVersion() +;
				oAtivid:getID() +;
				oAtivid:getSequence() +;
				oAtivid:getProcess():getID()
endif

dbSelectArea("IPH")
dbsetorder(2)
if (!empty(cChave))
	//exemplo getValForm(cFormulario+cProcesso+cVersao+cAtividade+cSequencia+cId+oFormulario:aRodape[ni,2],"APROVADO")
	if (IPH->(dbSeek(xFilial("IPH")+cChave+cProp)))
		cRetorno := alltrim(IPH->IPH_VALOR)
	endif
endif

restarea(aArea)
return cRetorno                                    

