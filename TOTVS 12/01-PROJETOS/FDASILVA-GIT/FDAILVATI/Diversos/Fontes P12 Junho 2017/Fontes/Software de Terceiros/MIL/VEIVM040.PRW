// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 32     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#include "VEIVM040.CH"
#include "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ VEIVM040 ³ Autor ³  Manoel               ³ Data ³ 25/06/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Despesas/Receitas com o Veiculo                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nOpcao  = nOpc (Visualizar/Alterar)                        ³±±
±±³          ³ cChaInt = Chassi Interno do Veiculo                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Veiculos  (Modelo3)                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VEIVM040(nOpcao,cChaInt,cNumTra,cFilEnt,cTraCpa)
Local nOpcVM040 := 2 // Visualizar
Private aRotina := MenuDef()
Private cVarFilEnt := ""
Private cCadastro := OemToAnsi(STR0006) && Lancto de Despesas/Receitas com Veiculos //"Lancto de Despesas com o Veiculo"
Default nOpcao  := 0
Default cChaInt := ""
Default cNumTra := ""
Default cFilEnt := ""
Default cTraCpa := ""
VAI->(Dbsetorder(4))
VAI->(DbSeek(xFilial("VAI")+__cUserID))
cTransacao := cNumTra
cFEntrada  := cFilEnt
cTCompra   := cTraCpa

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcao == 0
	DbSelectArea("VV1")
	DbSetOrder(2)
	mBrowse( 6, 1,22,75,"VV1")
Else // Chama automaticamente o ALTERAR/VISUALIZAR do Lancamento de DESPESAS/RECEITAS do Veiculo
	If Type("Inclui") == "U"
		Inclui := ( nOpcao == 3 ) // Variavel utilizada na funcao VM040()
	EndIf
	// ( Incluir ou Alterar ) e Usuario tem permissao para Incluir/Alterar as Despesas/Receitas
	If ( nOpcao == 3 .or. nOpcao == 4 ) .and. VAI->VAI_DESREC == "1"
		nOpcVM040 := 4 // Alterar
	EndIf
	DbSelectArea("VV1")
	DbSetOrder(1)
	If DbSeek(xFilial("VV1")+cChaInt)
		VM040("VV1",VV1->(RECNO()),nOpcVM040) // Alterar
	EndIf
	//
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ VEIVM040 ³ Autor ³  Manoel               ³ Data ³ 25/06/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Despesas c/Veiculos                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                                 
Function VM040(cAlias,nReg,nOpc)
//variaveis controle de janela
Local aObjects := {} , aPosObj := {} , aPosObjApon := {} , aInfo := {} 
Local aSizeAut := MsAdvSize(.T.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
Local nCntSiz := 0    
Local nOpcRadio := 1
//Local nTam := 0
//
Local bCampo   := { |nCPO| Field(nCPO) }
Local nCntFor, _ni
Private aHeadDesp := {}; aHeadRece := {};aColsDesp := {}; aColsRece := {}; aHeader := {}; aCols := {}
Private M->VVD_TIPOPE := ""
Private lAbortPrint := .f.
Private cParPrg     := "3"
Private cTipFat     := "0"
Private cTipSai     := "0"              
Private aTela[0][0], aGets[0]
Private laColsR     := .f.
Private laColsD     := .f.
Private lMSHelpAuto := .f., lMsFinalAuto := .f.
Private lMsErroAuto := .f.
Private oGetDesp
Private oGetRece

nOpcx := nOpc

If nOpc == 3 .or. nOpc == 4 // Incluir ou Alterar
	If VAI->(FieldPos("VAI_DESREC")) <> 0
		If VAI->VAI_DESREC <> "1"
			MsgStop(STR0015,STR0011) // Usuario sem permissao! / Atencao
			Return()
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PE inicial ( manipula o nOpc da rotina de despesa/receita )      ³
//³ 0 - nao executa rotina de despesa/receita                        ³
//³ 2 - visualiza registros de despesa/receita                       ³
//³ 3 - inclui registros de despesa/receita                          ³
//³ 4 - altera registros de despesa/receita                          ³
//³ 5 - exclui registros de despesa/receita                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("VM040INI")
	nOpc := ExecBlock("VM040INI",.f.,.f., { nOpc } )
	If nOpc == 0 // Se retornar 0, nao executa rotina
		Return()
	EndIf
EndIf

nOpcE := 2
if nOpc == 3
	nOpcG := 3
Elseif nOpc == 4
	nOpcG := 3
Elseif nOpc == 2
	nOpcG := 2
Else
	nOpcG := 5
Endif

aColsDesp:={}
aColsRece:={}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria variaveis M->????? da Enchoice                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

if FM_PILHA("VEIXA018")
   inclui := .f.
Endif   
if !inclui 
	RegToMemory("VV1",.T.)
Endif

aCpoEnchoice  :={}

DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("VV1")
While !Eof().and.(x3_arquivo=="VV1")
	If X3USO(x3_usado).and.x3_nivel>0 .and. Alltrim(X3_Campo) $ "VV1_CHASSI#VV1_CODMAR#VV1_MODVEI#VV1_DESMOD#VV1_CORVEI#VV1_DESCOR#VV1_PLAVEI"
		AADD(aCpoEnchoice,x3_campo)
	Endif
	if inclui
		wVar := "M->"+x3_campo
		&wVar:= CriaVar(x3_campo)
	Endif
	DbSkip()
End
DbSelectArea("VV1")
For nCntFor := 1 TO FCount()
	M->&(EVAL(bCampo,nCntFor)) := FieldGet(nCntFor)
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria aHeader e aCols da GetDados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nUsadoD:=0
nUsadoR:=0
DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("VVD")
aHeadDesp:={}
aHeadRece:={}
While !Eof().And.(x3_arquivo=="VVD")
	
	If X3USO(x3_usado).And.cNivel>=x3_nivel .And. !(Alltrim(x3_campo) $ [VVD_CHAINT/VVD_TRACPA/VVD_CODCLI/VVD_NOMCLI/VVD_TIPOPE]) .and. Alltrim(x3_campo) # "VVD_LOJACL"
		nUsadoD:=nUsadoD+1
		Aadd(aHeadDesp,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal,x3_valid,;
		x3_usado, x3_tipo, x3_arquivo, x3_context, x3_Relacao, x3_reserv } )
		//      if inclui
		wVar  := "M->"+x3_campo
		&wVar := CriaVar(x3_campo)
		//      Endif
	Endif
	
	If X3USO(x3_usado).And.cNivel>=x3_nivel .And. !(Alltrim(x3_campo) $ [VVD_CHAINT/VVD_TRACPA/VVD_CODFOR/VVD_LOJA/VVD_NOMFOR/VVD_TIPOPE])
		nUsadoR:=nUsadoR+1
		Aadd(aHeadRece,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal,x3_valid,;
		x3_usado, x3_tipo, x3_arquivo, x3_context, x3_Relacao, x3_reserv } )
		if inclui .or. altera
			wVar  := "M->"+x3_campo
			&wVar := CriaVar(x3_campo)
		Endif
	Endif
	
	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSkip()
End              

cVarFilEnt := M->VV1_FILENT
if Empty(cVarFilEnt)
	cVarFilEnt := xFilial("VVD")
Endif

if nOpc <> 2
	nOpcRadio := 2
Else
	if !Empty(cTransacao) .and. !Empty(cFEntrada) .and. !Empty(cTCompra)
		nOpcRadio := 3
	Endif
Endif
FS_FILTRO(nOpcRadio)

if nOpc == 3     
	dbSelectArea("VVD")
	dbSetOrder(1)
	if dbSeek(cVarFilEnt+M->VV1_TRACPA+M->VV1_CHAINT)
		nOpc := 4
		nOpcG := 4
		nOpcE := 2
	Endif
Endif

aColsCompD := aClone(aColsDesp)
aColsCompR := aClone(aColsRece)

If Len(aHeadDesp) > 0 .and. Len(aHeadRece) > 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa a Modelo 3                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cTitulo       :=OemToAnsi(STR0006) //"Lancto de Despesas com o Veiculo"
	cAliasEnchoice:="VV1"
	cAlias        :="VVD"
	cLinOk        :="FG_OBRIGAT() .And. FS_VExpCpg()"
	cTudOk        :="FS_VExpCpg() .And. FG_OBRIGAT() .And.  AllwaysTrue()"
	cFieldOk      :="FG_MEMVAR() .AND. FS_VALCAMPOS()" 
	nLinhas       := 99
	nOpca         := 0
	n             := 1 
	
	// Configura os tamanhos dos objetos
	aObjects := {}
	AAdd( aObjects, { 5, 54, .T. , .F. } )  	//Label Superior
	AAdd( aObjects, { 1, 10, .T. , .T. } )  	//list box 

	// Fator de reducao de 0.8
	for nCntSiz := 1 to Len(aSizeAut)
		aSizeAut[nCntSiz] := INT(aSizeAut[nCntSiz] * 0.8)
	next   
	aInfo := {aSizeAut[1] , aSizeAut[2] , aSizeAut[3] , aSizeAut[4] , 2 , 2 }
	aPosObj := MsObjSize (aInfo, aObjects,.F.)    
	
	
	DEFINE MSDIALOG oDlg TITLE cTitulo From aSizeAut[7],000 TO aSizeAut[6],aSizeAut[5] of oMainWnd PIXEL
	
	if nOpc <> 2
		EnChoice(cAliasEnchoice,nReg,nOpcE,,,,aCpoEnchoice,{aPosObj[1,1]+3,aPosObj[1,2]+1,aPosObj[1,3],aPosObj[1,4]},,3,,,,,,.F.,,,.t.)
	Else		
		@ aPosObj[1,1]+3, aPosObj[1,2] TO aPosObj[1,3],aPosObj[1,2]+129 LABEL "" OF oDlg PIXEL

		if !Empty(cTransacao) .and. !Empty(cFEntrada) .and. !Empty(cTCompra)    
			nOpcRadio := 3
			@ aPosObj[1,1]+9,aPosObj[1,2]+3 RADIO oRadio VAR nOpcRadio 3D SIZE 120,10 PROMPT STR0016,STR0017,STR0018+"("+cTransacao+")" OF oDlg PIXEL ON CHANGE FS_FILTRO(nOpcRadio)
		Else
			@ aPosObj[1,1]+9,aPosObj[1,2]+3 RADIO oRadio VAR nOpcRadio 3D SIZE 120,10 PROMPT STR0016,STR0017 OF oDlg PIXEL ON CHANGE FS_FILTRO(nOpcRadio)
		Endif
		EnChoice(cAliasEnchoice,nReg,nOpcE,,,,aCpoEnchoice,{aPosObj[1,1]+3,aPosObj[1,2]+130,aPosObj[1,3],aPosObj[1,4]},,3,,,,,,.F.,,,.t.)
	Endif
	
	SetEnch("")   
	
	@ aPosObj[2,1],aPosObj[2,2] FOLDER oFolder SIZE aPosObj[2,4]-aPosObj[2,2],aPosObj[2,3]-aPosObj[2,1] OF oDlg PROMPTS STR0007,STR0008 PIXEL //"Despesas"###"Receitas"
	
	//Abas do Folder
	FG_INIFOLDER("oFolder")                                                                               
	FS_ABA(1)
  	oGetDesp  := MsGetDados():New(001,001,aPosObj[2,3]-aPosObj[1,3]-15,aPosObj[2,4]-4,nOpcG,cLinOk,cTudOk,"",.T.,,,,nLinhas,cFieldOk,,,,oFolder:aDialogs[1])

	FS_ABA(2)
	oGetRece  := MsGetDados():New(001,001,aPosObj[2,3]-aPosObj[1,3]-15,aPosObj[2,4]-4,nOpcG,cLinOk,cTudOk,"",.T.,,,,nLinhas,cFieldOk,,,,oFolder:aDialogs[2])
	
	oFolder:bSetOption := {|| FS_SETOPT(oFolder:nOption) }
	oFolder:bChange    := {|| FS_ABA(oFolder:nOption) }
    oGetDesp:oBrowse:bDelete    := {|| fs_delete()}
	ACTIVATE MSDIALOG oDlg ON INIT ( EnchoiceBar(oDlg,{ || FS_SETOPT(oFolder:nOption),IIf(FS_VExpCpg().and.VM040TudOK(),Processa({|| FS_GrvVM040(), oDlg:End()}),.F.)},{|| oDlg:End() }), FS_ABA(1)) CENTER 
	
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FS_GrvVM040³ Autor ³  Manoel               ³ Data ³ 25/06/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao de Gravacao                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Veiculos                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_GrvVM040()
Local cQAlias     := "SQLALIAS"
Local cQuery      := ""
Local nRecVVA     := 0
Local lRet        := .t.
Local lDifD       := .f.
Local lDifR       := .f.
Local j, i , y
Local aAuxRetorno := {}
Local nDCliAtu    := 0
Local nRCliAtu    := 0
Local cVVAFil     := ""
FS_SETOPT(oFolder:nOption)

ProcRegua(3)
lMsHelpAuto := .T.

Begin Transaction

if Len(aColsCompD) < Len(aColsDesp)
	lDifD := .t.
Else
	For i = 1 to Len(aColsDesp)
		For j = 1 to Len(aHeadDesp)+1
			If aColsDesp[i,j] != aColsCompD[i,j]
				lDifD := .t.
				j := Len(aHeadDesp)+1
			Endif
		Next
	Next
Endif

if Len(aColsCompR) < Len(aColsRece)
	lDifR := .t.
Else
	For i = 1 to Len(aColsRece)
		For j = 1 to Len(aHeadRece)+1
			If aColsRece[i,j] != aColsCompR[i,j]
				lDifR := .t.
				j := Len(aHeadRece)+1
			Endif
		Next
	Next
Endif

If nOpcG # 2 .and. lDifD
	
	ContasPagar()
	
	IncProc(STR0009) //"Atualizando Dados de Despesas"
	If lAbortPrint
		If MsgYesNo(OemToAnsi(STR0010),OemToAnsi(STR0011)) //"Tem certeza que deseja abortar esta operacao ?"###"Atencao"
			Help("  ",1,"M160PROABO")
			lRet := .f.
			DisarmTransaction()
			Break
		Else
			lAbortPrint := .F.
		EndIf
	EndIf
	
	//		Alteracao nova - 05/08/2008
	For i:=1 to len(aColsDesp)
		If aColsDesp[i,FG_POSVAR("VVD_VALOR","aHeadDesp")] == 0 .or. Empty(aColsDesp[i,FG_POSVAR("VVD_CODIGO","aHeadDesp")])
			loop
		Endif

		cVarFilEnt := M->VV1_FILENT
		if Empty(cVarFilEnt)
			cVarFilEnt := xFilial("VVD")
		Endif

		cSQL := "SELECT R_E_C_N_O_ RECVVD"
		cSQL +=  " FROM " + RetSQLName("VVD") + " VVD "
		cSQL += " WHERE VVD.VVD_FILIAL = '" + cVarFilEnt + "'"
		cSQL +=   " AND VVD.VVD_TRACPA = '"+M->VV1_TRACPA+"'"
		cSQL +=   " AND VVD.VVD_CHAINT = '"+M->VV1_CHAINT+"'"
		cSQL +=   " AND VVD.VVD_TIPOPE = '0'"
		cSQL +=   " AND VVD.VVD_CODIGO = '"+aColsDesp[i,FG_POSVAR("VVD_CODIGO",'aHeadDesp')]+"'"
		cSQL +=   " AND VVD.VVD_DATADR = '"+dtos(aColsDesp[i,FG_POSVAR("VVD_DATADR",'aHeadDesp')])+"'"
		cSQL +=   " AND VVD.VVD_NUMOSV = '"+aColsDesp[i,FG_POSVAR("VVD_NUMOSV",'aHeadDesp')]+"'"
		cSQL +=   " AND VVD.D_E_L_E_T_ = ' '"
		
		nRecNo := FM_SQL(cSQL)      
		if nRecNo == 0 
			wProcura := .f.
		Else
			wProcura := .t.
			VVD->(DbGoto(nRecNo))
		Endif

		If nOpcG == 3 .or. nOpcg == 4
			If aColsDesp[i,len(aColsDesp[i])] .And. wProcura
				RecLock("VVD",.F.,.T.)
				DbDelete()
				MsUnlock()
				WriteSx2("VVD")
			Else
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//| PE antes da gravação da VVD	para despesa                         |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ExistBlock("VM040AGD")
					aAuxRetorno := ExecBlock("VM040AGD",.f.,.f., { aHeadDesp,aColsDesp } )
					If ValType(aAuxRetorno) == "A"
 						aHeadDesp 	:= aClone(aAuxRetorno[1])
 						aColsDesp 	:= aClone(aAuxRetorno[2])
						aAuxRetorno := {}
					Endif
				EndIf                      
				
				nValDesp := 0 
				For y:=1 to len(aColsDesp)
					if aColsDesp[y,FG_POSVAR("VVD_CODIGO",'aHeadDesp')] == aColsDesp[i,FG_POSVAR("VVD_CODIGO",'aHeadDesp')] .and. dtos(aColsDesp[y,FG_POSVAR("VVD_DATADR",'aHeadDesp')]) == dtos(aColsDesp[i,FG_POSVAR("VVD_DATADR",'aHeadDesp')]) .and. aColsDesp[y,FG_POSVAR("VVD_NUMOSV",'aHeadDesp')] == aColsDesp[i,FG_POSVAR("VVD_NUMOSV",'aHeadDesp')] 
						nValDesp += aColsDesp[y,FG_POSVAR("VVD_VALOR",'aHeadDesp')] 
					Endif					
				Next
				
				RecLock("VVD",If(wProcura,.F.,.T.))
				FG_GRAVAR("VVD",aColsDesp,aHeadDesp,i)
				VVD->VVD_TIPOPE := "0"
				cVarFilEnt := VV1->VV1_FILENT
				if Empty(cVarFilEnt)
					cVarFilEnt := xFilial("VVD")
				Endif
				VVD->VVD_FILIAL := cVarFilEnt
				VVD->VVD_CHAINT := VV1->VV1_CHAINT
				VVD->VVD_TRACPA := VV1->VV1_TRACPA
				VVD->VVD_VALOR  := nValDesp
				If FG_POSVAR("VVD_EXPCPG","aHeadDesp") > 0
					VVD->VVD_EXPCPG := aColsDesp[i,FG_POSVAR("VVD_EXPCPG","aHeadDesp")] //'1'
				EndIf
				MsUnlock()
			Endif
		Endif
	Next

EndIf

If nOpcG # 2 .and. lDifR
	
	ContasReceber()
	
	IncProc(STR0012) //"Atualizando Dados de Receitas"
	If lAbortPrint
		If MsgYesNo(OemToAnsi(STR0010),OemToAnsi(STR0011)) //"Tem certeza que deseja abortar esta operacao ?"###"Atencao"
			Help("  ",1,"M160PROABO")
			lRet := .f.
			DisarmTransaction()
			Break
		Else
			lAbortPrint := .F.
		EndIf
	EndIf
	
	For i:=1 to len(aColsRece)
		If aColsRece[i,FG_POSVAR("VVD_VALOR","aHeadRece")] == 0 .or. Empty(aColsRece[i,FG_POSVAR("VVD_CODIGO","aHeadRece")])
			loop
		Endif
		cVarFilEnt := VV1->VV1_FILENT
		if Empty(cVarFilEnt)
			cVarFilEnt := xFilial("VVD")
		Endif

		cSQL := "SELECT R_E_C_N_O_ RECVVD"
		cSQL +=  " FROM " + RetSQLName("VVD") + " VVD "
		cSQL += " WHERE VVD.VVD_FILIAL = '" + cVarFilEnt + "'"
		cSQL +=   " AND VVD.VVD_TRACPA = '"+M->VV1_TRACPA+"'"
		cSQL +=   " AND VVD.VVD_CHAINT = '"+M->VV1_CHAINT+"'"
		cSQL +=   " AND VVD.VVD_TIPOPE = '1'"
		cSQL +=   " AND VVD.VVD_CODIGO = '"+aColsRece[i,FG_POSVAR("VVD_CODIGO",'aHeadDesp')]+"'"
		cSQL +=   " AND VVD.VVD_DATADR = '"+dtos(aColsRece[i,FG_POSVAR("VVD_DATADR",'aHeadDesp')])+"'"
		cSQL +=   " AND VVD.VVD_NUMOSV = '"+aColsRece[i,FG_POSVAR("VVD_NUMOSV",'aHeadDesp')]+"'"
		cSQL +=   " AND VVD.D_E_L_E_T_ = ' '"
		
		nRecNo := FM_SQL(cSQL)      
		if nRecNo == 0 
			wProcura := .f.
		Else
			wProcura := .t.
			VVD->(DbGoto(nRecNo))
		Endif


		If nOpcG == 3 .or. nOpcg == 4
			If aColsRece[i,len(aColsRece[i])] .And. wProcura
				RecLock("VVD",.F.,.T.)
				dbdelete()
				MsUnlock()
				WriteSx2("VVD")
			Else

				nValRece := 0 
				For y:=1 to len(aColsRece)
					if aColsRece[y,FG_POSVAR("VVD_CODIGO",'aHeadRece')] == aColsRece[i,FG_POSVAR("VVD_CODIGO",'aHeadRece')] .and. dtos(aColsRece[y,FG_POSVAR("VVD_DATADR",'aHeadRece')]) == dtos(aColsRece[i,FG_POSVAR("VVD_DATADR",'aHeadRece')])
						nValRece += aColsRece[y,FG_POSVAR("VVD_VALOR",'aHeadRece')] 
					Endif					
				Next

				RecLock("VVD",If(wProcura,.F.,.T.))
				FG_GRAVAR("VVD",aColsRece,aHeadRece,i)
				VVD->VVD_TIPOPE := "1"
				VVD->VVD_FILIAL := cVarFilEnt
				VVD->VVD_CHAINT := VV1->VV1_CHAINT
				VVD->VVD_TRACPA := VV1->VV1_TRACPA
				VVD->VVD_VALOR  := nValRece
				If FG_POSVAR("VVD_EXPCPG","aHeadRece") > 0
					VVD->VVD_EXPCPG := aColsRece[i,FG_POSVAR("VVD_EXPCPG","aHeadRece")]//'1'
				EndIf
				MsUnlock()
			Endif
		Endif
	Next
Endif

If nOpcG == 3 .or. nOpcg == 4
    //
	cVarFilEnt := VV1->VV1_FILENT
	if Empty(cVarFilEnt)
		cVarFilEnt := xFilial("VVD")
	Endif
	nDCliAtu := FM_SQL("SELECT SUM(VVD_VALOR) FROM "+RetSQLName("VVD")+" WHERE VVD_FILIAL='"+cVarFilEnt+"' AND VVD_TRACPA='"+VV1->VV1_TRACPA+"' AND VVD_CHAINT='"+VV1->VV1_CHAINT+"' AND VVD_TIPOPE='0' AND D_E_L_E_T_=' '")
	nRCliAtu := FM_SQL("SELECT SUM(VVD_VALOR) FROM "+RetSQLName("VVD")+" WHERE VVD_FILIAL='"+cVarFilEnt+"' AND VVD_TRACPA='"+VV1->VV1_TRACPA+"' AND VVD_CHAINT='"+VV1->VV1_CHAINT+"' AND VVD_TIPOPE='1' AND D_E_L_E_T_=' '")
	//
	DbSelectArea("VVA")
	DbSetOrder(1)
	nRecVVA := VVA->(RecNo())
	////////////////////////////////////////
	// Levanta todas as Filiais do VVA    //
	////////////////////////////////////////
	cVVAFil := ""
	cQuery  := "SELECT DISTINCT VVA_FILIAL FROM "+RetSQLName("VVA")+" WHERE D_E_L_E_T_=' '"
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlias , .F., .T. )
	While !( cQAlias )->( Eof() )
		cVVAFil += "'"+( cQAlias )->( VVA_FILIAL )+"',"
		( cQAlias )->( dbSkip() )
	EndDo
	( cQAlias )->( dbCloseArea() )
	cVVAFil := IIf(!Empty(cVVAFil),left(cVVAFil,len(cVVAFil)-1),"'"+xFilial("VVA")+"'")
	//
	cQuery := "SELECT VVA.R_E_C_N_O_ RECVVA FROM "+RetSqlName("VVA")+" VVA "
	cQuery += "WHERE VVA.VVA_FILIAL IN ("+cVVAFil+") AND VVA.VVA_CHAINT='"+VV1->VV1_CHAINT+"' AND "
	cQuery += "VVA.VVA_FILENT='"+cVarFilEnt+"' AND VVA.VVA_TRACPA='"+VV1->VV1_TRACPA+"' AND VVA.D_E_L_E_T_=' '"
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlias , .F., .T. )
	Do While !( cQAlias )->( Eof() )
		DbSelectArea("VVA")
		DbGoTo(( cQAlias )->( RECVVA ))
		RecLock("VVA",.f.)
			VVA->VVA_DESVEI := nDCliAtu
			VVA->VVA_RECVEI := nRCliAtu
			VVA->VVA_TOTDES := VVA->VVA_DESVEI+VVA->VVA_DESCLI+VVA->VVA_SEGVIA+VVA->VVA_VALASS+VVA->VVA_VALREV+VVA->VVA_ASSIMP+VVA->VVA_DESFIX
			VVA->VVA_LUCLQ1 := VVA->VVA_LUCBRU-VVA->VVA_JUREST-VVA->VVA_ACESSO-VVA->VVA_VDESCO-VVA->VVA_DESCLI-VVA->VVA_SEGVIA-VVA->VVA_VALASS-VVA->VVA_VALREV-VVA->VVA_DESVEI-VVA->VVA_ASSIMP-VVA->VVA_COMVDE-VVA->VVA_COMGER-VVA->VVA_COMPAT
			VVA->VVA_LUCLQ2 := VVA->VVA_LUCLQ1-VVA->VVA_DESFIX+(VVA->VVA_REDCUS+VVA->VVA_RECVEI-VVA->VVA_DSPFIN)
		MsUnlock()
		( cQAlias )->( DbSkip() )
	EndDo
	( cQAlias )->( dbCloseArea() )
	//
	DbSelectArea("VVA")
	If nRecVVA > 0
		DbGoTo(nRecVVA)
	EndIf
	//

Elseif nOpcG == 5
	if (Len(aColsDesp) > 1) .or. (Len(aColsDesp) == 1 .and. !Empty(aColsDesp[1,FG_POSVAR("VVD_DATADR","aHeadDesp")]))
		For i = 1 to Len(aColsDesp)
			If aColsDesp[i,FG_POSVAR("VVD_EXPCPG","aHeadDesp")] == "1"
				aVetDesp := {}
				aAdd(aVetDesp,{"E2_FILIAL"   ,xFilial("SE2"),nil}) 
				aAdd(aVetDesp,{"E2_PREFIXO"  ,aColsDesp[i,FG_POSVAR("VVD_SERNFI","aHeadDesp")],nil}) // C3
				aAdd(aVetDesp,{"E2_NUM"      ,aColsDesp[i,FG_POSVAR("VVD_NUMTIT","aHeadDesp")],nil}) // C6
				aAdd(aVetDesp,{"E2_TIPO"     ,aColsDesp[i,FG_POSVAR("VVD_TIPTIT","aHeadDesp")],nil}) // C3
				aAdd(aVetDesp,{"E2_NATUREZ"  ,aColsDesp[i,FG_POSVAR("VVD_NATURE","aHeadDesp")],nil}) // C10
				aAdd(aVetDesp,{"E2_PARCELA"  ,aColsDesp[i,FG_POSVAR("VVD_NUMPAR","aHeadDesp")],nil})   
				aAdd(aVetDesp,{"E2_FORNECE"  ,aColsDesp[i,FG_POSVAR("VVD_CODFOR","aHeadDesp")],nil}) // C6
				aAdd(aVetDesp,{"E2_LOJA"     ,aColsDesp[i,FG_POSVAR("VVD_LOJA"  ,"aHeadDesp")],nil}) // C2
				aAdd(aVetDesp,{"E2_EMISSAO"  ,aColsDesp[i,FG_POSVAR("VVD_DATADR","aHeadDesp")],nil}) // D8
				aAdd(aVetDesp,{"E2_VENCTO"   ,aColsDesp[i,FG_POSVAR("VVD_DATVEN","aHeadDesp")],nil}) // D8
				aAdd(aVetDesp,{"E2_VALOR"    ,aColsDesp[i,FG_POSVAR("VVD_VALOR" ,"aHeadDesp")],nil}) // N17 2
				aAdd(aVetDesp,{"E2_VLCRUZ"   ,aColsDesp[i,FG_POSVAR("VVD_VALOR" ,"aHeadDesp")],nil}) // N17 2   //Incluido pelo Alfredo
				If Len(aVetDesp) > 0 
					pergunte("FIN050",.F.)
					MSExecAuto({|x,y,z| FINA050(x,y,z)},aVetDesp,,5)
					if LMsErroAuto
						Help(" ",1,"ERROGERACP") // Erro na Geracao do Contas a Pagar
						DisarmTransaction()
						Break
					Endif 
				Endif	
	      Endif
		Next	    
	Endif
	if (Len(aColsRece) > 1) .or. (Len(aColsRece) == 1 .and. !Empty(aColsRece[1,FG_POSVAR("VVD_DATADR","aHeadDesp")]))
		For i = 1 to Len(aColsRece)  
			If aColsRece[i,FG_POSVAR("VVD_EXPCPG","aHeadRece")] == "1"
				aTitulo := {}
				aAdd(aTitulo,{"E1_PREFIXO",aColsRece[i,FG_POSVAR("VVD_SERNFI","aHeadRece")],nil})
				aadd(aTitulo,{"E1_NUM"    ,aColsRece[i,FG_POSVAR("VVD_NUMTIT","aHeadRece")],nil})
				aadd(aTitulo,{"E1_PARCELA",aColsRece[i,FG_POSVAR("VVD_NUMPAR","aHeadRece")],nil})
				aadd(aTitulo,{"E1_TIPO"   ,aColsRece[i,FG_POSVAR("VVD_TIPTIT","aHeadRece")],nil})
				aadd(aTitulo,{"E1_NATUREZ",aColsRece[i,FG_POSVAR("VVD_NATURE","aHeadRece")],nil})
				aadd(aTitulo,{"E1_CLIENTE",aColsRece[i,FG_POSVAR("VVD_CODCLI","aHeadRece")],nil})
				aadd(aTitulo,{"E1_LOJA"   ,aColsRece[i,FG_POSVAR("VVD_LOJACL","aHeadRece")],nil})
				aadd(aTitulo,{"E1_EMISSAO",aColsRece[i,FG_POSVAR("VVD_DATADR","aHeadRece")],nil})
				aadd(aTitulo,{"E1_VENCTO" ,aColsRece[i,FG_POSVAR("VVD_DATVEN","aHeadRece")],nil})
				aadd(aTitulo,{"E1_VENCREA",aColsRece[i,FG_POSVAR("VVD_DATVEN","aHeadRece")],nil})
				aadd(aTitulo,{"E1_VALOR"  ,aColsRece[i,FG_POSVAR("VVD_VALOR" ,"aHeadRece")],nil})
			
				If Len(aTitulo) > 0
					pergunte("FIN040",.F.)
					MSExecAuto({|x,y| FINA040(x,y)},aTitulo,5)
					If lMsErroAuto
						DisarmTransaction()
						Break
					EndIf 
				EndIf
			Endif	
		Next
	Endif
	DbSelectArea("VVD")
	DbSetOrder(1)
	DbSeek(cVarFilEnt+M->VV1_TRACPA+M->VV1_CHAINT)
	While !eof() .and. VVD->VVD_FILIAL==cVarFilEnt .and. VVD->VVD_TRACPA==M->VV1_TRACPA .and. VVD->VVD_CHAINT==M->VV1_CHAINT
		RecLock("VVD",.F.,.T.)
		DbDelete()
		MsUnlock()
		WriteSx2("VVD")
		dbSelectArea("VVD")
		dbSkip()
	Enddo	
Endif

End Transaction

if lMsErroAuto
	MostraErro()
	lMSHelpAuto := .f.
	lMSErroAuto := .f.
	lRet := .f.
Endif

Return(lRet)

//////////////////////
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ContasPagar ³ Autor ³  Manoel               ³ Data ³ 25/06/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Contas a Pagar.                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ContasPagar()

Local lRet     := .t.
Local aVetDesp := {}
local i  
Local lExcluido := .f.
 

IncProc(STR0013) //"Gerando Contas a Pagar"
If lAbortPrint
	If MsgYesNo(OemToAnsi(STR0010),OemToAnsi(STR0011))
		Help("  ",1,"M160PROABO")
		lRet := .f.
		DisarmTransaction()
		Break
	Else
		lAbortPrint := .F.
	EndIf
EndIf

if nOpcG # 3
	DbSelectArea("VVD")
	If FG_POSVAR("VVD_EXPCPG","aHeadDesp") > 0
		For i:=1 to Len(aColsDesp)
			If aColsDesp[i,FG_POSVAR("VVD_EXPCPG","aHeadDesp")] == "1" .and. aColsDesp[i,len(aColsDesp[i])] // Deletar o registro no contas a pagar
				aVetDesp:={}
				cVarFilEnt := VV1->VV1_FILENT
				if Empty(cVarFilEnt)
					cVarFilEnt := xFilial("VVD")
				Endif
				lKey := VVD->(DbSeek(cVarFilEnt+VV1->VV1_TRACPA+VV1->VV1_CHAINT+"0"+aColsDesp[i,FG_POSVAR("VVD_CODIGO",'aHeadDesp')]+dtos(aColsDesp[i,FG_POSVAR("VVD_DATADR",'aHeadDesp')])))
				if lKey
					aAdd(aVetDesp,{"E2_FILIAL"   ,xFilial("SE2"),nil}) 
					aAdd(aVetDesp,{"E2_PREFIXO"  ,aColsDesp[i,FG_POSVAR("VVD_SERNFI","aHeadDesp")],nil}) // C3
					aAdd(aVetDesp,{"E2_NUM"      ,aColsDesp[i,FG_POSVAR("VVD_NUMTIT","aHeadDesp")],nil}) // C6
					aAdd(aVetDesp,{"E2_TIPO"     ,aColsDesp[i,FG_POSVAR("VVD_TIPTIT","aHeadDesp")],nil}) // C3
					aAdd(aVetDesp,{"E2_NATUREZ"  ,aColsDesp[i,FG_POSVAR("VVD_NATURE","aHeadDesp")],nil}) // C10
					aAdd(aVetDesp,{"E2_PARCELA"  ,aColsDesp[i,FG_POSVAR("VVD_NUMPAR","aHeadDesp")],nil})   
					aAdd(aVetDesp,{"E2_FORNECE"  ,aColsDesp[i,FG_POSVAR("VVD_CODFOR","aHeadDesp")],nil}) // C6
					aAdd(aVetDesp,{"E2_LOJA"     ,aColsDesp[i,FG_POSVAR("VVD_LOJA"  ,"aHeadDesp")],nil}) // C2
					aAdd(aVetDesp,{"E2_EMISSAO"  ,aColsDesp[i,FG_POSVAR("VVD_DATADR","aHeadDesp")],nil}) // D8
					aAdd(aVetDesp,{"E2_VENCTO"   ,aColsDesp[i,FG_POSVAR("VVD_DATVEN","aHeadDesp")],nil}) // D8
					aAdd(aVetDesp,{"E2_VALOR"    ,aColsDesp[i,FG_POSVAR("VVD_VALOR" ,"aHeadDesp")],nil}) // N17 2
					aAdd(aVetDesp,{"E2_VLCRUZ"   ,aColsDesp[i,FG_POSVAR("VVD_VALOR" ,"aHeadDesp")],nil}) // N17 2   //Incluido pelo Alfredo
					If Len(aVetDesp) > 0 
						pergunte("FIN050",.F.)
						MSExecAuto({|x,y,z| FINA050(x,y,z)},aVetDesp,,5)
						if LMsErroAuto
							Help(" ",1,"ERROGERACP") // Erro na Geracao do Contas a Pagar
							DisarmTransaction()
							Break
						Endif 
						lExcluido := .t.
					Endif
				Endif
			Endif
		Next
	Endif
Endif

DbSelectArea("VVD")
If FG_POSVAR("VVD_GERTIT","aHeadDesp") > 0
	For i:=1 to Len(aColsDesp)
		aVetDesp:={}
		if aColsDesp[i,len(aColsDesp[i])] .and. !lExcluido //aColsDesp Deletado     
 			if !Empty(aColsDesp[i,FG_POSVAR("VVD_SERNFI","aHeadDesp")]+aColsDesp[i,FG_POSVAR("VVD_NUMTIT","aHeadDesp")])
				dbSelectArea("SE2")
				dbSetOrder(1)
				if !dbSeek(xFilial("SE2")+aColsDesp[i,FG_POSVAR("VVD_SERNFI","aHeadDesp")]+aColsDesp[i,FG_POSVAR("VVD_NUMTIT","aHeadDesp")]+aColsDesp[i,FG_POSVAR("VVD_NUMPAR","aHeadDesp")]+;
								aColsDesp[i,FG_POSVAR("VVD_TIPTIT","aHeadDesp")]+aColsDesp[i,FG_POSVAR("VVD_CODFOR","aHeadDesp")]+aColsDesp[i,FG_POSVAR("VVD_LOJA"  ,"aHeadDesp")])
					Loop
				Endif
			Else
				Loop
			Endif		
			aAdd(aVetDesp,{"E2_FILIAL"   ,xFilial("SE2"),nil}) 
			aAdd(aVetDesp,{"E2_PREFIXO"  ,aColsDesp[i,FG_POSVAR("VVD_SERNFI","aHeadDesp")],nil}) // C3
			aAdd(aVetDesp,{"E2_NUM"      ,aColsDesp[i,FG_POSVAR("VVD_NUMTIT","aHeadDesp")],nil}) // C6
			aAdd(aVetDesp,{"E2_TIPO"     ,aColsDesp[i,FG_POSVAR("VVD_TIPTIT","aHeadDesp")],nil}) // C3
			aAdd(aVetDesp,{"E2_NATUREZ"  ,aColsDesp[i,FG_POSVAR("VVD_NATURE","aHeadDesp")],nil}) // C10
			aAdd(aVetDesp,{"E2_PARCELA"  ,aColsDesp[i,FG_POSVAR("VVD_NUMPAR","aHeadDesp")],nil})  
			aAdd(aVetDesp,{"E2_FORNECE"  ,aColsDesp[i,FG_POSVAR("VVD_CODFOR","aHeadDesp")],nil}) // C6
			aAdd(aVetDesp,{"E2_LOJA"     ,aColsDesp[i,FG_POSVAR("VVD_LOJA"  ,"aHeadDesp")],nil}) // C2
			aAdd(aVetDesp,{"E2_EMISSAO"  ,aColsDesp[i,FG_POSVAR("VVD_DATADR","aHeadDesp")],nil}) // D8
			aAdd(aVetDesp,{"E2_VENCTO"   ,aColsDesp[i,FG_POSVAR("VVD_DATVEN","aHeadDesp")],nil}) // D8
			aAdd(aVetDesp,{"E2_VALOR"    ,aColsDesp[i,FG_POSVAR("VVD_VALOR" ,"aHeadDesp")],nil}) // N17 2
			aAdd(aVetDesp,{"E2_VLCRUZ"   ,aColsDesp[i,FG_POSVAR("VVD_VALOR" ,"aHeadDesp")],nil}) // N17 2   //Incluido pelo Alfredo
			If Len(aVetDesp) > 0 
				pergunte("FIN050",.F.)
				MSExecAuto({|x,y,z| FINA050(x,y,z)},aVetDesp,,5)
				if LMsErroAuto
					Help(" ",1,"ERROGERACP") // Erro na Geracao do Contas a Pagar
					DisarmTransaction()
					Break
				Endif 
			Endif
			loop
		Endif	
		
		If aColsDesp[i,FG_POSVAR("VVD_GERTIT","aHeadDesp")] == "1" .and. aColsDesp[i,FG_POSVAR("VVD_EXPCPG","aHeadDesp")] <> "1"
			aAdd(aVetDesp,{"E2_PREFIXO"  ,aColsDesp[i,FG_POSVAR("VVD_SERNFI","aHeadDesp")],nil}) // C1
			aAdd(aVetDesp,{"E2_NUM"      ,aColsDesp[i,FG_POSVAR("VVD_NUMTIT","aHeadDesp")],nil}) // C6
			aAdd(aVetDesp,{"E2_TIPO"     ,aColsDesp[i,FG_POSVAR("VVD_TIPTIT","aHeadDesp")],nil}) // C3
			aAdd(aVetDesp,{"E2_NATUREZ"  ,aColsDesp[i,FG_POSVAR("VVD_NATURE","aHeadDesp")],nil}) // C10
			aAdd(aVetDesp,{"E2_PARCELA"  ,aColsDesp[i,FG_POSVAR("VVD_NUMPAR","aHeadDesp")],nil}) 
			aAdd(aVetDesp,{"E2_FORNECE"  ,aColsDesp[i,FG_POSVAR("VVD_CODFOR","aHeadDesp")],nil}) // C6
			aAdd(aVetDesp,{"E2_LOJA"     ,aColsDesp[i,FG_POSVAR("VVD_LOJA"  ,"aHeadDesp")],nil}) // C2
			aAdd(aVetDesp,{"E2_EMISSAO"  ,aColsDesp[i,FG_POSVAR("VVD_DATADR","aHeadDesp")],nil}) // D8
			aAdd(aVetDesp,{"E2_VENCTO"   ,aColsDesp[i,FG_POSVAR("VVD_DATVEN","aHeadDesp")],nil}) // D8
			aAdd(aVetDesp,{"E2_VALOR"    ,aColsDesp[i,FG_POSVAR("VVD_VALOR" ,"aHeadDesp")],nil}) // N17 2
			aAdd(aVetDesp,{"E2_VLCRUZ"   ,aColsDesp[i,FG_POSVAR("VVD_VALOR" ,"aHeadDesp")],nil}) // N17 2   //Incluido pelo Alfredo
			If Len(aVetDesp) > 0
				pergunte("FIN050",.F.)
				MSExecAuto({|x| FINA050(x)},aVetDesp)
				if LMsErroAuto
					Help(" ",1,"ERROGERACP") // Erro na Geracao do Contas a Pagar
					DisarmTransaction()
					Break
				Endif
				aColsDesp[i,FG_POSVAR("VVD_EXPCPG","aHeadDesp")] := "1"
			Endif
		Endif
	Next
Endif

Return(lRet)

////////////////////////
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ContasReceber³ Autor ³  Manoel               ³ Data ³ 25/06/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Contas a Receber.                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßÜßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ContasReceber()

Local lRet    := .t.
Local aTitulo := {}
Local i 
Local lExcluido := .f.

IncProc(STR0014) //"Gerando Contas a Receber"
If lAbortPrint
	If MsgYesNo(OemToAnsi(STR0010),OemToAnsi(STR0011)) //"Tem certeza que deseja abortar esta operacao ?"###"Atencao"
		Help("  ",1,"M160PROABO")
		lRet := .f.
		DisarmTransaction()
		Break
	Else
		lAbortPrint := .F.
	EndIf
EndIf

if nOpcG # 3
	DbSelectArea("VVD")
	If FG_POSVAR("VVD_EXPCPG","aHeadRece") > 0
		For i:=1 to Len(aColsRece)  
			if aColsRece[i,Len(aColsRece[i])]
				Loop
			Endif	
			If aColsRece[i,FG_POSVAR("VVD_EXPCPG","aHeadRece")] == "1" .and. aColsRece[i,len(aColsRece[i])]
				aTitulo:={}
				cVarFilEnt := VV1->VV1_FILENT
				if Empty(cVarFilEnt)
					cVarFilEnt := xFilial("VVD")
				Endif
				lKey := VVD->(DbSeek(cVarFilEnt+VV1->VV1_TRACPA+VV1->VV1_CHAINT+"1"+aColsRece[i,FG_POSVAR("VVD_CODIGO")]+dtos(aColsRece[i,FG_POSVAR("VVD_DATADR")])))
				if lKey
					aAdd(aTitulo,{"E1_PREFIXO",aColsRece[i,FG_POSVAR("VVD_SERNFI","aHeadRece")],nil})
					aadd(aTitulo,{"E1_NUM"    ,aColsRece[i,FG_POSVAR("VVD_NUMTIT","aHeadRece")],nil})
					aadd(aTitulo,{"E1_PARCELA",aColsRece[i,FG_POSVAR("VVD_NUMPAR","aHeadRece")],nil})
					aadd(aTitulo,{"E1_TIPO"   ,aColsRece[i,FG_POSVAR("VVD_TIPTIT","aHeadRece")],nil})
					aadd(aTitulo,{"E1_NATUREZ",aColsRece[i,FG_POSVAR("VVD_NATURE","aHeadRece")],nil})
					aadd(aTitulo,{"E1_CLIENTE",aColsRece[i,FG_POSVAR("VVD_CODCLI","aHeadRece")],nil})
					aadd(aTitulo,{"E1_LOJA"   ,aColsRece[i,FG_POSVAR("VVD_LOJACL","aHeadRece")],nil})
					aadd(aTitulo,{"E1_EMISSAO",aColsRece[i,FG_POSVAR("VVD_DATADR","aHeadRece")],nil})
					aadd(aTitulo,{"E1_VENCTO" ,aColsRece[i,FG_POSVAR("VVD_DATVEN","aHeadRece")],nil})
					aadd(aTitulo,{"E1_VENCREA",aColsRece[i,FG_POSVAR("VVD_DATVEN","aHeadRece")],nil})
					aadd(aTitulo,{"E1_VALOR"  ,aColsRece[i,FG_POSVAR("VVD_VALOR" ,"aHeadRece")],nil})
					
					If Len(aTitulo) > 0
						pergunte("FIN040",.F.)
						MSExecAuto({|x,y| FINA040(x,y)},aTitulo,5)
						If lMsErroAuto
							DisarmTransaction()
							Break
						EndIf 
						lExcluido := .t.
					EndIf
				Endif
			Endif
		Next
	Endif
Endif

DbSelectArea("VVD")
If FG_POSVAR("VVD_EXPCPG","aHeadRece") > 0
	For i:=1 to Len(aColsRece)
		aTitulo:={}
		if aColsRece[i,len(aColsRece[i])] .and. !lExcluido //aColsRece Deletado   
 			if !Empty(aColsRece[i,FG_POSVAR("VVD_SERNFI","aHeadDesp")]+aColsRece[i,FG_POSVAR("VVD_NUMTIT","aHeadDesp")])
				dbSelectArea("SE1")
				dbSetOrder(2)
				if !dbSeek(xFilial("SE1")+aColsRece[i,FG_POSVAR("VVD_CODCLI","aHeadRece")]+aColsRece[i,FG_POSVAR("VVD_LOJACL","aHeadRece")]+aColsRece[i,FG_POSVAR("VVD_SERNFI","aHeadRece")]+;
						aColsRece[i,FG_POSVAR("VVD_NUMTIT","aHeadRece")]+aColsRece[i,FG_POSVAR("VVD_NUMPAR","aHeadRece")]+aColsRece[i,FG_POSVAR("VVD_TIPTIT","aHeadRece")])
					Loop
				Endif
			Else
				Loop
			Endif		
			aAdd(aTitulo,{"E1_PREFIXO",aColsRece[i,FG_POSVAR("VVD_SERNFI","aHeadRece")],nil})
			aadd(aTitulo,{"E1_NUM"    ,aColsRece[i,FG_POSVAR("VVD_NUMTIT","aHeadRece")],nil})
			aadd(aTitulo,{"E1_PARCELA",aColsRece[i,FG_POSVAR("VVD_NUMPAR","aHeadRece")],nil})
			aadd(aTitulo,{"E1_TIPO"   ,aColsRece[i,FG_POSVAR("VVD_TIPTIT","aHeadRece")],nil})
			aadd(aTitulo,{"E1_NATUREZ",aColsRece[i,FG_POSVAR("VVD_NATURE","aHeadRece")],nil})
			aadd(aTitulo,{"E1_CLIENTE",aColsRece[i,FG_POSVAR("VVD_CODCLI","aHeadRece")],nil})
			aadd(aTitulo,{"E1_LOJA"   ,aColsRece[i,FG_POSVAR("VVD_LOJACL","aHeadRece")],nil})
			aadd(aTitulo,{"E1_EMISSAO",aColsRece[i,FG_POSVAR("VVD_DATADR","aHeadRece")],nil})
			aadd(aTitulo,{"E1_VENCTO" ,aColsRece[i,FG_POSVAR("VVD_DATVEN","aHeadRece")],nil})
			aadd(aTitulo,{"E1_VENCREA",aColsRece[i,FG_POSVAR("VVD_DATVEN","aHeadRece")],nil})
			aadd(aTitulo,{"E1_VALOR"  ,aColsRece[i,FG_POSVAR("VVD_VALOR" ,"aHeadRece")],nil})
			
			If Len(aTitulo) > 0
				pergunte("FIN040",.F.)
				MSExecAuto({|x,y| FINA040(x,y)},aTitulo,5)
				If lMsErroAuto
					DisarmTransaction()
					Break
				EndIf
			EndIf
			loop
		Endif
		If aColsRece[i,FG_POSVAR("VVD_GERTIT","aHeadRece")] == "1" .and. aColsRece[i,FG_POSVAR("VVD_EXPCPG","aHeadRece")] <> "1"
			aadd(aTitulo,{"E1_PREFIXO" ,aColsRece[i,FG_POSVAR("VVD_SERNFI","aHeadRece")],nil})
			aadd(aTitulo,{"E1_NUM"	   ,aColsRece[i,FG_POSVAR("VVD_NUMTIT","aHeadRece")],nil})
			aadd(aTitulo,{"E1_PARCELA" ,aColsRece[i,FG_POSVAR("VVD_NUMPAR","aHeadRece")],nil})
			aadd(aTitulo,{"E1_TIPO"    ,aColsRece[i,FG_POSVAR("VVD_TIPTIT","aHeadRece")],nil})
			aadd(aTitulo,{"E1_NATUREZ" ,aColsRece[i,FG_POSVAR("VVD_NATURE","aHeadRece")],nil})
			aadd(aTitulo,{"E1_CLIENTE" ,aColsRece[i,FG_POSVAR("VVD_CODCLI","aHeadRece")],nil})
			aadd(aTitulo,{"E1_LOJA"	   ,aColsRece[i,FG_POSVAR("VVD_LOJACL","aHeadRece")],nil})
			aadd(aTitulo,{"E1_EMISSAO" ,aColsRece[i,FG_POSVAR("VVD_DATADR","aHeadRece")],nil})
			aadd(aTitulo,{"E1_VENCTO"  ,aColsRece[i,FG_POSVAR("VVD_DATVEN","aHeadRece")],nil})
			aadd(aTitulo,{"E1_VENCREA" ,aColsRece[i,FG_POSVAR("VVD_DATVEN","aHeadRece")],nil})
			aadd(aTitulo,{"E1_VALOR"   ,aColsRece[i,FG_POSVAR("VVD_VALOR" ,"aHeadRece")],nil}) 
			aadd(aTitulo,{"E1_ORIGEM"  , "MATA460"              					    ,nil})
			
			If Len(aTitulo) > 0
				pergunte("FIN040",.F.)
				MSExecAuto({|x| FINA040(x)},aTitulo)
				If lMsErroAuto
					DisarmTransaction()
					Break
				EndIf
			EndIf
			aColsRece[i,FG_POSVAR("VVD_EXPCPG","aHeadRece")] := "1"
		EndIf
	Next
EndIf
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AtraCols040  ³ Autor ³  Manoel               ³ Data ³ 25/06/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Tratamento do aCols.                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßÜßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function  AtraCols040()

Local lRet := .t.

// Atribui valor nas descricoes de Despesas e Nomes de Fornecedores
If Readvar() == "M->VVD_CODIGO"
	FG_Seek("VV5","M->VVD_TIPOPE+M->VVD_CODIGO",1,.f.)
	acols[n,FG_POSVAR("VVD_DESCRI")] := VV5->VV5_DESCRI
	VVD->(DbSetOrder(1))
	cVarFilEnt := M->VV1_FILENT
	if Empty(cVarFilEnt)
		cVarFilEnt := xFilial("VVD")
	Endif
	If Empty(M->VVD_CODIGO)
		lRet := .f.
	Else
		lRet := .t.
	Endif
ElseIf readvar() == "M->VVD_NUMNFI"
	aCols[n,FG_POSVAR("VVD_NUMTIT")] := M->VVD_NUMNFI
Else   //M->VVD_LOJA ou VVD_LOJACL
	if M->VVD_TIPOPE == "0"
		acols[n,FG_POSVAR("VVD_NOMFOR")] := SA2->A2_NREDUZ
	Else
		acols[n,FG_POSVAR("VVD_NOMCLI")] := SA1->A1_NREDUZ
	Endif
Endif

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_ABA    ºAutor  ³Fabio               º Data ³  08/10/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Controla abas                                               º±±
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
	
	aheader := Aclone( aHeadDesp )
	aCols   := Aclone( aColsDesp )
	
	If Type("oGetDesp") # "U" .And. Type("oGetRece") # "U"
		oGetRece:oBrowse:Disable()
		oGetDesp:oBrowse:Enable()
		n := oGetDesp:oBrowse:nAt
		oGetDesp:oBrowse:Refresh()
	EndIf
	
	M->VVD_TIPOPE := "0"
	
Else
	
	aheader := Aclone( aHeadRece )
	aCols   := Aclone( aColsRece )
	
	If Type("oGetDesp") # "U" .And. Type("oGetRece") # "U"
		oGetDesp:oBrowse:Disable()
		oGetRece:oBrowse:Enable()
		n := oGetRece:oBrowse:nAt
		oGetRece:oBrowse:Refresh()
	EndIf
	
	M->VVD_TIPOPE := "1"
	
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_SETOPT ºAutor  ³Manoel              º Data ³  10/01/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida mudanca de aba                                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Sigavei                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_SETOPT(nAba)

//Local nColuna := 0

&& Verifica caso tenha sido digitado algum conteudo na linha se todo os campos obrigatorios foram informados
//For nColuna := 1 to Len(aHeader)

//    If !Empty(aCols[n,nColuna])
//       If !FG_OBRIGAT()
//          Return(.f.)
//       Else
//          Exit
//       EndIf
//    EndIf

//Next

If nAba == 1
	
	aHeadDesp   := Aclone( aHeader )
	aColsDesp   := Aclone( aCols )
	
Else
	
	aHeadRece := Aclone( aHeader )
	aColsRece   := Aclone( aCols )
	
EndIf

Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VM040LINOKºAutor  ³Ricardo Farinelli   º Data ³  11/28/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida a linha digitada                                     º±±
±±ºParametros³lLinok - se foi chamado pelo linok                          º±±
±±º          ³nx     - linha atual do acols a                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao de Concessionarias                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function VM040LINOK(lLInok,nx)
Local nwnk := 0
Default nx := n
Default lLinok := .F.
n := nx

If aCols[n,len(acols[n])] .or. (nOpcX == 2 .or. nOpcX == 5) .or. (Len(aCols) == 1 .and. !lLinok)
	Return (.T.)
Endif

For nwnk := 1 To Len(aCols)
	If aCols[nwnk,Len(aCols[nwnk])]
		Loop
	Endif
	If !FG_OBRIGAT()
		Return .F.
	Endif
Next

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VM040TUDOKºAutor  ³Ricardo Farinelli   º Data ³  11/28/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida a tela digitada                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VM040TUDOK()
Local nwnk, nwnk2

For nwnk := 1 To 2
	oFolder:nOption := nwnk
	For nwnk2 :=1 to Len(aCols)
		If !VM040LINOK(,nwnk2)
			Return .F.
		Endif
	Next
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PE Tudo Ok ( validacao no Tudo OK da janela )                    ³
//³ .T. - continua gravacao das despesas/receitas                    ³
//³ .F. - cancela gravacao das despesas/receitas                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("VM040TOK")
	Return ( ExecBlock("VM040TOK",.f.,.f., { aClone(aCols) } ) )
EndIf
//

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MenuDef  ºAutor  ³Ricardo Farinelli   º Data ³  11/28/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Menu aRotina                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()
Local aRotina := {{ OemToAnsi(STR0001) ,"axPesqui", 0 , 1},;   	// Pesquisar
{ OemToAnsi(STR0002) ,"Vm040", 0 , 2},;    // Visualizar
{ OemToAnsi(STR0003) ,"Vm040", 0 , 3},;    // Incluir
{ OemToAnsi(STR0004) ,"Vm040", 0 , 4},;   	// Alterar
{ OemToAnsi(STR0005) ,"Vm040", 0 , 5},;   	// Excluir
{ OemToAnsi("Despesa Veiculos") ,"VEIVA690", 0 , 5} }   	//Despesa Veiculos
Return aRotina




/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AltOrdVVD³ Autor ³ Antonio Carlos (Boby) ³ Data ³ 04/11/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Alterar Ordem dos Campos SX3 da tabela VVD                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Siga Veiculos                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Static Function AltOrdVVD()

Local aArea := GetArea()

SX3->(DbSetOrder(2))
If SX3->(MsSeek("VVD_DATADR"))
	RecLock("SX3",.F.)
	replace X3_ORDEM With '06'
	MsUnlock()
EndIf

If SX3->(MsSeek("VVD_DATVEN"))
	RecLock("SX3",.F.)
	SX3->X3_ORDEM := '07'
	MsUnlock()
EndIf

If SX3->(MsSeek("VVD_CODIGO"))
	RecLock("SX3",.F.)
	SX3->X3_ORDEM := '08'
	MsUnlock()
EndIf

If SX3->(MsSeek("VVD_DESCRI"))
	RecLock("SX3",.F.)
	SX3->X3_ORDEM := '09'
	MsUnlock()
EndIf

If SX3->(MsSeek("VVD_VALOR"))
	RecLock("SX3",.F.)
	SX3->X3_ORDEM := '10'
	MsUnlock()
EndIf

If SX3->(MsSeek("VVD_EXPCPG"))
	RecLock("SX3",.F.)
	SX3->X3_ORDEM   := '11'
	SX3->X3_TITULO  := 'Exp p/Financ'
	SX3->X3_DESCRIC := 'Exporta para Financeiro'
	SX3->X3_CBOX    := '0=Nao;1=Sim'
	SX3->X3_CBOXSPA := '0=No;1=Si'
	SX3->X3_CBOXENG := '0=No;1=Yes'
	SX3->X3_RELACAO := '"0"'
	MsUnlock()
EndIf

If SX3->(MsSeek("VVD_ATUCUS"))
	RecLock("SX3",.F.)
	SX3->X3_ORDEM := '12'
	MsUnlock()
EndIf

If SX3->(MsSeek("VVD_GERTIT"))
	RecLock("SX3",.F.)
	SX3->X3_ORDEM := '13'
	MsUnlock()
EndIf

If SX3->(MsSeek("VVD_NUMOSV"))
	RecLock("SX3",.F.)
	SX3->X3_ORDEM := '14'
	MsUnlock()
EndIf

If SX3->(MsSeek("VVD_CODFOR"))
	RecLock("SX3",.F.)
	SX3->X3_ORDEM := '15'
	MsUnlock()
EndIf

If SX3->(MsSeek("VVD_LOJA"))
	RecLock("SX3",.F.)
	SX3->X3_ORDEM := '16'
	MsUnlock()
EndIf

If SX3->(MsSeek("VVD_NOMFOR"))
	RecLock("SX3",.F.)
	SX3->X3_ORDEM := '17'
	MsUnlock()
EndIf

If SX3->(MsSeek("VVD_CODCLI"))
	RecLock("SX3",.F.)
	SX3->X3_ORDEM := '18'
	MsUnlock()
EndIf

If SX3->(MsSeek("VVD_LOJACL"))
	RecLock("SX3",.F.)
	SX3->X3_ORDEM := '19'
	MsUnlock()
EndIf

If SX3->(MsSeek("VVD_NOMCLI"))
	RecLock("SX3",.F.)
	SX3->X3_ORDEM := '20'
	MsUnlock()
EndIf

If SX3->(MsSeek("VVD_SERNFI"))
	RecLock("SX3",.F.)
	SX3->X3_ORDEM := '21'
	MsUnlock()
EndIf

If SX3->(MsSeek("VVD_NUMNFI"))
	RecLock("SX3",.F.)
	SX3->X3_ORDEM := '22'
	MsUnlock()
EndIf

If SX3->(MsSeek("VVD_NUMTIT"))
	RecLock("SX3",.F.)
	SX3->X3_ORDEM := '23'
	SX3->X3_RESERV := X3_RESERNAO  	
	MsUnlock()
EndIf

If SX3->(MsSeek("VVD_TIPTIT"))
	RecLock("SX3",.F.)
	SX3->X3_ORDEM := '24'
	SX3->X3_RESERV := X3_RESERNAO  	
	MsUnlock()
EndIf

If SX3->(MsSeek("VVD_NATURE"))
	RecLock("SX3",.F.)
	SX3->X3_ORDEM  := '25'  
	SX3->X3_RESERV := X3_RESERNAO  	
	MsUnlock()
EndIf

RestArea(aArea)

Return

*/

/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FS_VExpCpg³ Autor ³ Antonio Carlos (Boby) ³ Data ³ 01/02/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verificar Campo Obrigatorio qdo muda de linha quando campo ³±±
±±³          ³ ExpCPG for igual a Sim                                     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Siga Veiculos                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function FS_VExpCpg()

Local aArea := GetArea()         
Local lRet  := .T.
Local nI    := 0


IF	M->VVD_TIPOPE == "1"         //Receitas
	
	For nI:=1 to Len(aColsRece)  
		if aColsRece[nI,Len(aColsRece[nI])]
			Loop
		Endif	
		If ni <> n
			If aColsRece[nI,FG_POSVAR("VVD_GERTIT","aHeadRece")] == "1" .and. aColsRece[nI,FG_POSVAR("VVD_EXPCPG","aHeadRece")] <> "1"
				If Empty(aColsRece[nI,FG_POSVAR("VVD_NUMTIT")])
					Help(" ",1,"OBRIGAT2",,RetTitle("VVD_NUMTIT"),4,1 )
					lRet  := .F.
					Exit
				EndIf
				
				If Empty(aColsRece[nI,FG_POSVAR("VVD_NUMNFI")]+aColsRece[nI,FG_POSVAR("VVD_SERNFI")])
					Help(" ",1,"OBRIGAT2",,RetTitle("VVD_NUMNFI")+RetTitle("VVD_SERNFI"),4,1 )
					lRet  := .F.
					Exit
				EndIf
				
				If Empty(aColsRece[nI,FG_POSVAR("VVD_CODCLI")]+aColsRece[nI,FG_POSVAR("VVD_LOJACL")])
					Help(" ",1,"OBRIGAT2",,RetTitle("VVD_CODCLI")+RetTitle("VVD_LOJACL"),4,1 )
					lRet  := .F.
					Exit
				EndIf
				
				If	Empty(aColsRece[nI,FG_POSVAR("VVD_TIPTIT")])
					Help(" ",1,"OBRIGAT2",,RetTitle("VVD_TIPTIT"),4,1 )
					lRet  := .F.
					Exit
				EndIf
				
				If	Empty(aColsRece[nI,FG_POSVAR("VVD_NATURE")])
					Help(" ",1,"OBRIGAT2",,RetTitle("VVD_NATURE"),4,1 )
					lRet  := .F.
					Exit
				EndIf
				
				If	aColsRece[nI,FG_POSVAR("VVD_VALOR")] == 0
					Help(" ",1,"OBRIGAT2",,RetTitle("VVD_VALOR"),4,1 )
					lRet  := .F.
					Exit
				EndIf
			EndIf
		Else
			If M->VVD_GERTIT == "1" .and. M->VVD_EXPCPG <> "1"
				If Empty(M->VVD_NUMTIT)
					Help(" ",1,"OBRIGAT2",,RetTitle("VVD_NUMTIT"),4,1 )
					lRet  := .F.
					Exit
				EndIf
				
				If Empty(M->VVD_NUMNFI+M->VVD_SERNFI)
					Help(" ",1,"OBRIGAT2",,RetTitle("VVD_NUMNFI")+RetTitle("VVD_SERNFI"),4,1 )
					lRet  := .F.
					Exit
				EndIf
				
				If Empty(M->VVD_CODCLI+M->VVD_LOJACL)
					Help(" ",1,"OBRIGAT2",,RetTitle("VVD_CODCLI")+RetTitle("VVD_LOJACL"),4,1 )
					lRet  := .F.
					Exit
				EndIf
				
				If	Empty(M->VVD_TIPTIT)
					Help(" ",1,"OBRIGAT2",,RetTitle("VVD_TIPTIT"),4,1 )
					lRet  := .F.
					Exit
				EndIf
				
				If	Empty(M->VVD_NATURE)
					Help(" ",1,"OBRIGAT2",,RetTitle("VVD_NATURE"),4,1 )
					lRet  := .F.
					Exit
				EndIf
			
				If M->VVD_VALOR == 0
					Help(" ",1,"OBRIGAT2",,RetTitle("VVD_VALOR"),4,1 )
					lRet  := .F.
					Exit
				EndIf
			Else
				if !Empty(M->VVD_DATADR)
					If Empty(M->VVD_DATVEN)
						Help(" ",1,"OBRIGAT2",,RetTitle("VVD_DATVEN"),4,1 )
						lRet  := .F.
						Exit
					EndIf
					If Empty(M->VVD_CODIGO)
						Help(" ",1,"OBRIGAT2",,RetTitle("VVD_CODIGO"),4,1 )
						lRet  := .F.
						Exit
					EndIf
					If M->VVD_VALOR == 0
						Help(" ",1,"OBRIGAT2",,RetTitle("VVD_VALOR"),4,1 )
						lRet  := .F.
						Exit
					EndIf
			   Endif
			Endif
		Endif
	Next
	
ELSE
	
	For nI:=1 to Len(aColsDesp)
		if aColsDesp[nI,Len(aColsDesp[nI])]
			Loop
		Endif	
		If ni <> n
			If aColsDesp[nI,FG_POSVAR("VVD_GERTIT","aHeadDesp")] == "1" .and. aColsDesp[nI,FG_POSVAR("VVD_EXPCPG","aHeadDesp")] <> "1"
				If Empty(aColsDesp[nI,FG_POSVAR("VVD_NUMTIT")])
					Help(" ",1,"OBRIGAT2",,RetTitle("VVD_NUMTIT"),4,1 )
					lRet  := .F.
					Exit
				EndIf
			
				If Empty(aColsDesp[nI,FG_POSVAR("VVD_NUMNFI")]+aColsDesp[nI,FG_POSVAR("VVD_SERNFI")])
					Help(" ",1,"OBRIGAT2",,RetTitle("VVD_NUMNFI")+RetTitle("VVD_SERNFI"),4,1 )
					lRet  := .F.
					Exit
				EndIf
			
				If	Empty(aColsDesp[nI,FG_POSVAR("VVD_CODFOR")]+aColsDesp[nI,FG_POSVAR("VVD_LOJA")])
					Help(" ",1,"OBRIGAT2",,RetTitle("VVD_CODFOR")+RetTitle("VVD_LOJA"),4,1 )
					lRet  := .F.
					Exit
				EndIf
			
				If	Empty(aColsDesp[nI,FG_POSVAR("VVD_TIPTIT")])
					Help(" ",1,"OBRIGAT2",,RetTitle("VVD_TIPTIT"),4,1 )
					lRet  := .F.
					Exit
				EndIf
			
				If	Empty(aColsDesp[nI,FG_POSVAR("VVD_NATURE")])
					Help(" ",1,"OBRIGAT2",,RetTitle("VVD_NATURE"),4,1 )
					lRet  := .F.
					Exit
				EndIf
			
				If aColsDesp[nI,FG_POSVAR("VVD_VALOR")] == 0
					Help(" ",1,"OBRIGAT2",,RetTitle("VVD_VALOR"),4,1 )
					lRet  := .F.
					Exit
				EndIf
			EndIf
		Else
			If M->VVD_GERTIT == "1" .and. M->VVD_EXPCPG <> "1"
				If Empty(M->VVD_NUMTIT)
					Help(" ",1,"OBRIGAT2",,RetTitle("VVD_NUMTIT"),4,1 )
					lRet  := .F.
					Exit
				EndIf
			
				If Empty(M->VVD_NUMNFI+M->VVD_SERNFI)
					Help(" ",1,"OBRIGAT2",,RetTitle("VVD_NUMNFI")+RetTitle("VVD_SERNFI"),4,1 )
					lRet  := .F.
					Exit
				EndIf
			
				If	Empty(M->VVD_CODFOR+M->VVD_LOJA)
					Help(" ",1,"OBRIGAT2",,RetTitle("VVD_CODFOR")+RetTitle("VVD_LOJA"),4,1 )
					lRet  := .F.
					Exit
				EndIf
				
				If	Empty(M->VVD_TIPTIT)
					Help(" ",1,"OBRIGAT2",,RetTitle("VVD_TIPTIT"),4,1 )
					lRet  := .F.
					Exit
				EndIf
			
				If	Empty(M->VVD_NATURE)
					Help(" ",1,"OBRIGAT2",,RetTitle("VVD_NATURE"),4,1 )
					lRet  := .F.
					Exit
				EndIf
			
				If M->VVD_VALOR == 0
					Help(" ",1,"OBRIGAT2",,RetTitle("VVD_VALOR"),4,1 )
					lRet  := .F.
					Exit
				EndIf
			Else
				if !Empty(M->VVD_DATADR)
					If Empty(M->VVD_DATVEN)
						Help(" ",1,"OBRIGAT2",,RetTitle("VVD_DATVEN"),4,1 )
						lRet  := .F.
						Exit
					EndIf
					If Empty(M->VVD_CODIGO)
						Help(" ",1,"OBRIGAT2",,RetTitle("VVD_CODIGO"),4,1 )
						lRet  := .F.
						Exit
					EndIf
					If M->VVD_VALOR == 0
						Help(" ",1,"OBRIGAT2",,RetTitle("VVD_VALOR"),4,1 )
						lRet  := .F.
						Exit
					EndIf
			   Endif
			EndIf
		Endif
	Next
	
EndIf
	
RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FS_VALCAMPOS ³ Autor ³  Manoel               ³ Data ³ 25/06/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao de campos.                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßÜßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_VALCAMPOS()
if !Empty(aCols[n,fg_posvar("VVD_CODVRE","aHeader")])
   Return(.f.)
Endif   

Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FS_DELETE    ³ Autor ³  Manoel               ³ Data ³ 25/06/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Delete. 					                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßÜßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_DELETE()

if !Empty(aCols[n,fg_posvar("VVD_CODVRE","aHeader")]) 
   aCols[n,Len(aCols[n])] := .f.
Else
   if aCols[n,Len(aCols[n])] == .f.
      aCols[n,Len(aCols[n])] := .t.   
   Else
      aCols[n,Len(aCols[n])] := .f.   
   Endif
Endif
oGetDesp:oBrowse:Refresh()

Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³VM040TIP	   ³ Autor ³  Thiago               ³ Data ³ 25/06/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao do campo tipo.                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßÜßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VM040TIP() 
Local cParcSE2 := 1
Local cParcSE1 := 1  
Local lAchou1 := .f.
Local lAchou2 := .f.
Local i := 0

IF	M->VVD_TIPOPE == "0"         //Receitas


	dbSelectArea("SE2")
	dbSetOrder(1)
	if dbSeek(xFilial("SE2")+M->VVD_SERNFI+M->VVD_NUMTIT)
       While !Eof() .and. xFilial("SE2") == SE2->E2_FILIAL .and. M->VVD_SERNFI+M->VVD_NUMTIT == SE2->E2_PREFIXO+SE2->E2_NUM
	      if M->VVD_TIPTIT <> SE2->E2_TIPO .or. M->VVD_CODFOR <> SE2->E2_FORNECE .or. M->VVD_LOJA <> SE2->E2_LOJA
	          dbSkip()  
	          Loop
	      Endif    
          cParcSE2 += 1    
          lAchou1 := .t.
          dbSelectArea("SE2")
          dbSkip()  
       Enddo   
	Endif 

	nPos := Ascan(aCols,{ |x| x[fg_posvar("VVD_SERNFI","aHeader")]+x[fg_posvar("VVD_NUMTIT","aHeader")]+x[fg_posvar("VVD_TIPTIT","aHeader")]+x[fg_posvar("VVD_CODFOR","aHeader")]+x[fg_posvar("VVD_LOJA","aHeader")] == M->VVD_SERNFI+M->VVD_NUMTIT+M->VVD_TIPTIT+M->VVD_CODFOR+M->VVD_LOJA})
    if nPos > 0 
       For i := 1 to Len(aCols) 
			if aCols[i,fg_posvar("VVD_EXPCPG","aHeader")] <> "1"
				nPos := Ascan(aCols,{ |x| x[fg_posvar("VVD_SERNFI","aHeader")]+x[fg_posvar("VVD_NUMTIT","aHeader")]+x[fg_posvar("VVD_TIPTIT","aHeader")]+Alltrim(x[fg_posvar("VVD_NUMPAR","aHeader")])+x[fg_posvar("VVD_CODFOR","aHeader")]+x[fg_posvar("VVD_LOJA","aHeader")] == M->VVD_SERNFI+M->VVD_NUMTIT+M->VVD_TIPTIT+Alltrim(str(cParcSE2))+M->VVD_CODFOR+M->VVD_LOJA})
				if !lAchou1 
					if nPos > 0 .and. nPos <> n
		    	        cParcSE2 += 1
					Else
		        	    Exit
					Endif
				Endif	
	       		lAchou1 := .f.
       		Endif
       Next
    Endif

	M->VVD_NUMPAR := Alltrim(str(cParcSE2))
	aCols[n,fg_posvar("VVD_NUMPAR","aHeader")] := M->VVD_NUMPAR         

Else
	dbSelectArea("SE1")
	dbSetOrder(2)
	if dbSeek(xFilial("SE1")+M->VVD_CODCLI+M->VVD_LOJACL+M->VVD_SERNFI+M->VVD_NUMTIT)
       While !Eof() .and. xFilial("SE1") == SE1->E1_FILIAL .and. M->VVD_CODCLI+M->VVD_LOJACL+M->VVD_SERNFI+M->VVD_NUMTIT == SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_PREFIXO+SE1->E1_NUM
          if M->VVD_TIPTIT <> SE1->E1_TIPO
    	      dbSkip()
         	  Loop                                 
          Endif 	  
          cParcSE1 += 1
          lAchou2 := .t.
          dbSelectArea("SE1")
          dbSkip()
       Enddo   
	Endif          
	
	nPos := Ascan(aCols,{ |x| x[fg_posvar("VVD_CODCLI","aHeader")]+x[fg_posvar("VVD_LOJACL","aHeader")]+x[fg_posvar("VVD_SERNFI","aHeader")]+x[fg_posvar("VVD_NUMTIT","aHeader")]+x[fg_posvar("VVD_TIPTIT","aHeader")] == M->VVD_CODCLI+M->VVD_LOJACL+M->VVD_SERNFI+M->VVD_NUMTIT+M->VVD_TIPTIT})
    if nPos > 0 
       For i := 1 to Len(aCols) 
			if aCols[i,fg_posvar("VVD_EXPCPG","aHeader")] <> "1"
				nPos := Ascan(aCols,{ |x| x[fg_posvar("VVD_CODCLI","aHeader")]+x[fg_posvar("VVD_LOJACL","aHeader")]+x[fg_posvar("VVD_SERNFI","aHeader")]+x[fg_posvar("VVD_NUMTIT","aHeader")]+Alltrim(x[fg_posvar("VVD_NUMPAR","aHeader")])+x[fg_posvar("VVD_TIPTIT","aHeader")] == M->VVD_CODCLI+M->VVD_LOJACL+M->VVD_SERNFI+M->VVD_NUMTIT+Alltrim(str(cParcSE1))+M->VVD_TIPTIT})
				if !lAchou2 
					if nPos > 0 .and. nPos <> n
		    	        cParcSE1 += 1
					Else
		        	    Exit
					Endif
				Endif	
	       		lAchou2 := .f.
       		Endif
       Next
    Endif

	M->VVD_NUMPAR := Alltrim(str(cParcSE1))
	aCols[n,fg_posvar("VVD_NUMPAR","aHeader")] := M->VVD_NUMPAR
Endif	

Return(.t.)
      
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FS_FILTRO	   ³ Autor ³  Thiago               ³ Data ³ 14/01/17 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Filtra Despesas/Receitas do Veiculo.                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßÜßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_FILTRO(nOpcRadio)
Local _ni := 0     
Local cAliasVVD := "SQLVVD"  

aColsDesp := {}
aColsRece := {}
cQuery := "SELECT VVD.R_E_C_N_O_ VVDRECNO , SA2.A2_NREDUZ , SA1.A1_NREDUZ "
cQuery += "FROM "
cQuery += RetSqlName( "VVD" ) + " VVD " 
cQuery += "LEFT JOIN "+RetSQLName("SA2")+" SA2 ON  SA2.A2_FILIAL  = '"+xFilial("SA2")+"' AND SA2.A2_COD = VVD.VVD_CODFOR AND SA2.A2_LOJA = VVD.VVD_LOJA   AND VVD.VVD_TIPOPE = '0' AND SA2.D_E_L_E_T_=' ' "
cQuery += "LEFT JOIN "+RetSQLName("SA1")+" SA1 ON  SA1.A1_FILIAL  = '"+xFilial("SA1")+"' AND SA1.A1_COD = VVD.VVD_CODCLI AND SA1.A1_LOJA = VVD.VVD_LOJACL AND VVD.VVD_TIPOPE <> '0' AND SA1.D_E_L_E_T_=' ' "
cQuery += "WHERE " 
if nOpcRadio == 1
	cQuery += "VVD.VVD_FILIAL='"+ cVarFilEnt+ "' AND VVD.VVD_CHAINT = '"+M->VV1_CHAINT+"' AND "
Elseif nOpcRadio == 2
	cQuery += "VVD.VVD_FILIAL='"+ cVarFilEnt+ "' AND VVD.VVD_TRACPA = '"+M->VV1_TRACPA+"' AND VVD.VVD_CHAINT = '"+M->VV1_CHAINT+"' AND "
Else
	cQuery += "VVD.VVD_FILIAL='"+ cFEntrada+ "' AND VVD.VVD_TRACPA = '"+cTCompra+"' AND VVD.VVD_CHAINT = '"+M->VV1_CHAINT+"' AND "
Endif	
cQuery += "VVD.D_E_L_E_T_=' '"                                             

dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasVVD, .T., .T. )

Do While !( cAliasVVD )->( Eof() )

	DbSelectArea("VVD")
	DBGoto(( cAliasVVD )->(VVDRECNO))


	if VVD->VVD_TIPOPE == "0" // Despesas
		laColsD := .t.
		AADD(aColsDesp,Array(nUsadoD+1))
		For _ni:=1 to nUsadoD
			aColsDesp[Len(aColsDesp),_ni]:=If(aHeadDesp[_ni,10] # "V",FieldGet(FieldPos(aHeadDesp[_ni,2])),CriaVar(aHeadDesp[_ni,2]))
		Next
		aColsDesp[Len(aColsDesp),nUsadoD+1]:=.F.
		aColsDesp[len(aColsDesp),FG_POSVAR("VVD_NOMFOR",'aHeadDesp')] := ( cAliasVVD )->A2_NREDUZ
	Else // VVD->VVD_TIPOPE == "1" // Receitas
		laColsR := .t.
		AADD(aColsRece,Array(nUsadoR+1))
		For _ni:=1 to nUsadoR
			aColsRece[Len(aColsRece),_ni]:=If(aHeadRece[_ni,10] # "V",FieldGet(FieldPos(aHeadRece[_ni,2])),CriaVar(aHeadRece[_ni,2]))
		Next
		aColsRece[Len(aColsRece),nUsadoR+1]:=.F.
		aColsRece[len(aColsRece),FG_POSVAR("VVD_NOMCLI",'aHeadRece')] := ( cAliasVVD )->A1_NREDUZ
	Endif  
	dbSelectArea(cAliasVVD)
	( cAliasVVD )->(DbSkip())
Enddo                    
( cAliasVVD )->(dbCloseArea())


if !laColsD
	aColsDesp:={Array(nUsadoD+1)}
	aColsDesp[1,nUsadoD+1]:=.F.
	For _ni:=1 to nUsadoD
		aColsDesp[1,_ni]:=CriaVar(aHeadDesp[_ni,2])
	Next
Endif

if !laColsR
	aColsRece:={Array(nUsadoR+1)}
	aColsRece[1,nUsadoR+1]:=.F.
	For _ni:=1 to nUsadoR
		aColsRece[1,_ni]:=CriaVar(aHeadRece[_ni,2])
	Next
Endif

if Type("oGetDesp") # "U" .And. Type("oGetRece") # "U"      
	oGetDesp:oBrowse:Refresh()
	oGetRece:oBrowse:Refresh()
Endif
      
if Type("oFolder:nOption") # "U" 
	FS_ABA(oFolder:nOption)
Else
	FS_ABA(1)
Endif	

Return