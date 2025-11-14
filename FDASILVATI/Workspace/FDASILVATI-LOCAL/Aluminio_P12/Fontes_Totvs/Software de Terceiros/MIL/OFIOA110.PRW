///////////////
// VERSAO 14 //
///////////////

#INCLUDE "OFIOA110.CH"
#INCLUDE "PROTHEUS.CH" 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OFIOA110 ³ Autor ³  Fabio                ³ Data ³ 06/08/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Campanha/Pendencia tecnica                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico  (Modelo3)                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION OFIOA110
                    
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VOP_CHAINI") .and. Alltrim(SX3->X3_F3) <> "V15"
	RecLock("SX3",.f.)
		SX3->X3_F3 := "V15"
	MsUnLock()
EndIf	
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VOP_CHAFIN") .and. Alltrim(SX3->X3_F3) <> "V15"
	RecLock("SX3",.f.)
		SX3->X3_F3 := "V15"
	MsUnLock()
EndIf	

PRIVATE aMemos := {{"VOP_ASSMEM","VOP_ASSCAM"}}
PRIVATE aRotina := MenuDef()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cCadastro := OemToAnsi(STR0006) //"Campanha/Pendencia Tecnica"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
mBrowse( 6, 1,22,75,"VOP")

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ OF110    ºAutor  ³Fabio               º Data ³  08/25/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Monta tela                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Oficina                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OF110(cAlias, nReg, nOpc,cTexto)

Local aObjects := {} , aPosObj := {} , aInfo := {} 
Local aSizeAut := MsAdvSize(.T.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)

Local bCampo   := { |nCPO| Field(nCPO) }
Local nOpca := 0
Local cTitulo ,oDlg1 ,cAliasEnchoice , cAliasGetD , cLinOk , cTudOk , cFieldOk , nCntFor := 0 , _ni := 0 , nUsado := 0
Local nPosRec := 0
Private aMemos := {{"VOP_ASSMEM","VOP_ASSCAM"}} , aCpoEnchoice  :={}
Private aTELA[0][0],aGETS[0], nLenaCols:=0
Private oGetDados

aObjects := {}
AAdd( aObjects, { 1 , 50 , .t. , .t. } )
AAdd( aObjects, { 1 , 50 , .t. , .t. } )

aInfo := {aSizeAut[1] , aSizeAut[2] , aSizeAut[3] , aSizeAut[4] , 2 , 2 }
aPosObj := MsObjSize (aInfo, aObjects,.F.)    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria variaveis M->????? da Enchoice                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegToMemory("VOP",.t.)

aCpoEnchoice  :={}
DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("VOP")
While !Eof().and.(x3_arquivo=="VOP")
   If X3USO(x3_usado).and.cNivel>=x3_nivel.And.!(Alltrim(x3_campo) $ [VOP_NUMINT])
      AADD(aCpoEnchoice,x3_campo)
   Endif
   &("M->"+x3_campo) := CriaVar(x3_campo)
   dbSkip()
End

&("M->"+x3_campo) := CriaVar("VOP_NUMINT")

If !(Inclui)
   DbSelectArea("VOP")
   For nCntFor := 1 TO FCount()
      M->&(EVAL(bCampo,nCntFor)) := FieldGet(nCntFor)
   Next
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Opcoes de acesso para a Modelo 3                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
   Case nOpc == 3 && Incluir
        nOpcE:=3
        nOpcG:=3
        Inclui:=.t.
        Altera:=.f.
   Case nOpc == 4 && Alterar
        nOpcE :=4
        nOpcG :=4
        Altera:= .t.
        Inclui:= .f.
   Case nOpc == 2 && Visualizar
        nOpcE:=2
        nOpcG:=2
   Otherwise      && Excluir
        nOpcE:=5
        nOpcG:=5
EndCase

If nOpc == 4
	if ! EMPTY(M->VOP_CODMAR)
		dbSelectArea("VE1")
		dbSetOrder(1)
		DbSeek(xFilial("VE1")+M->VOP_CODMAR)
	EndIf
	//Alert('posicionar na marca se estiver preenchida')
EndIf

//VVR_FILIAL+VVR_CODMAR+VVR_GRUMOD                                                                                                                                

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria aHeader e aCols da GetDados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nUsado:=0
dbSelectArea("SX3")
dbSeek("VOU")
aHeader:={}
While !Eof().And.(x3_arquivo=="VOU")
   If X3USO(x3_usado).And.cNivel>=x3_nivel.And.!(Alltrim(x3_campo) $ [VOU_NUMINT])
      nUsado:=nUsado+1
      Aadd(aHeader,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
         x3_tamanho, x3_decimal,x3_valid,;
         x3_usado, x3_tipo, x3_arquivo, x3_context, x3_relacao, x3_reserv } )
      &("M->"+x3_campo) := CriaVar(x3_campo)
   Endif
   dbSkip()
End

// Inclui coluna de registro atraves de funcao generica
dbSelectArea("VOU")
ADHeadRec("VOU",aHeader)
// Posicao do registro
nPosRec:=Len(aHeader)
nUsado :=Len(aHeader)

dbSelectArea("VOU")
dbSetOrder(1)
dbSeek(xFilial("VOU")+M->VOP_NUMINT)

If nOpc == 3 .Or. !(Found())
   aCols:={Array(nUsado+1)}
   aCols[1,nUsado+1]:=.F.
   For _ni:=1 to nUsado
		If IsHeadRec(aHeader[_ni,2])
			aCols[Len(aCols),_ni] := 0
		ElseIf IsHeadAlias(aHeader[_ni,2])
			aCols[Len(aCols),_ni] := "VOU"
		Else	
			aCols[1,_ni]:=CriaVar(aHeader[_ni,2])
		EndIf	
   Next
Else
   aCols:={}
   While !Eof() .And. VOU->VOU_FILIAL == xFilial("VOU") .And. M->VOP_NUMINT == VOU_NUMINT
       AADD(aCols,Array(nUsado+1))
       For _ni:=1 to nUsado
			If IsHeadRec(aHeader[_ni,2])
				aCols[Len(aCols),_ni] := VOU->(RecNo())
			ElseIf IsHeadAlias(aHeader[_ni,2])
				aCols[Len(aCols),_ni] := "VOU"
			Else
				aCols[Len(aCols),_ni]:=If(aHeader[_ni,10] # "V",FieldGet(FieldPos(aHeader[_ni,2])),CriaVar(aHeader[_ni,2]))
			EndIf
       Next
       aCols[Len(aCols),nUsado+1]:=.F.
       dbSkip()
   End
   nLenaCols:=Len(aCols)
Endif

If Len(aCols)>0
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Executa a Modelo 3                                           ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cTitulo       :=STR0006
	If cTexto<>Nil .and. ValType(cTexto) == "C"
		cTitulo := cTexto
	Endif
   cAliasEnchoice := "VOP"
   cAliasGetD     := "VOU"
   cLinOk         := "If(FS_LOA110(nOpcG),FG_OBRIGAT(),.f.)"
   cTudOk         := "OA110OK()"
   cFieldOk       := "FG_MEMVAR()"
                    
	DEFINE MSDIALOG oDlg1 From aSizeAut[7],000 to aSizeAut[6],aSizeAut[5] TITLE cTitulo OF oMainWnd PIXEL
		EnChoice(cAliasEnchoice,nReg,nOpc,,,,aCpoEnchoice,{aPosObj[1,1],aPosObj[1,2],aPosObj[1,3],aPosObj[1,4]},,3,,,,,,.F.)
//		If nOpc == 3
//			oGetDados := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],2,cLinOk,cTudOk,"",.f.,,,,,cFieldOk)
//		Else
			oGetDados := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,cLinOk,cTudOk,"",If(nOpc > 2 .and. nOpc < 5,.t.,.f.),,,,,cFieldOk)
//		EndIf
		oGetDados:oBrowse:bChange := {|| FG_AALTER("VOU",nLenaCols,oGetDados)}

	ACTIVATE MSDIALOG oDlg1 ON INIT EnchoiceBar(oDlg1,{|| if(FS_OA110GRA(nOpc),oDlg1:End(), .f. ) },{|| oDlg1:End() }, ,)

Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OA110Repl  ºAutor  ³Vinicius Gati      º Data ³  08/25/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Druplica para aproveitar cadastro                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OA110Repl()
	Local aVOP  := {}
	Local aVOUs := {}
	Local aVOUF := {} // campos
	Local nIdx  := 1
	Local nIdx2 := 1
	Local cOriCod := VOP->VOP_NUMINT

	if !MsgYesNo(STR0016 /*"Tem certeza que deseja replicar o registro?"*/, STR0015 /*"Atenção"*/)
		return
	endif 
	//
	if FM_SQL(" SELECT count(*) from "+RetSqlName('VOP')+" where VOP_NUMINT = '"+cOriCod+"' AND D_E_L_E_T_ = ' ' ") <= 0
		Alert( STR0019 /*"Registro não cadastrado no Banco de dados, salve o registro primeiro."*/, STR0015 /*Atenção*/)
		return
	endif
	
	BEGIN TRANSACTION

		dbSelectArea("SX3")
		SX3->(dbSetOrder(1))
		SX3->(dbSeek("VOP"))
		aHeader:={}
		While !SX3->(Eof()).And.(SX3->X3_ARQUIVO=="VOP")
			If SX3->X3_CONTEXT != "V" .AND. SX3->X3_CAMPO != "VOP_NUMINT"
				AADD(aVOP, { SX3->X3_CAMPO, VOP->&(SX3->X3_CAMPO) } )
			Endif
			SX3->(dbSkip())
		End
	
		// Duplicando VOP
		RecLock("VOP", .T.)
		VOP->VOP_NUMINT := GetSXENum("VOP","VOP_NUMINT")
		ConfirmSX8()
		For nIdx := 1 to LEN(aVOP)
			VOP->&(aVOP[nIdx,1]) := aVOP[nIdx,2]
		Next
		VOP->(MsUnlock())
	
		// fazer para VOUS
		dbSelectArea("VOU")
		VOU->( dbSetOrder(1) )
		VOU->( dbSeek(xFilial('VOU')+cOriCod) )
		While !VOU->(Eof()) .And. VOU->VOU_NUMINT == cOriCod .AND. VOU->VOU_FILIAL == xFilial("VOU")
			SX3->(dbSeek("VOU"))         
			aVOUF := {}
			While !SX3->(Eof()).And.(SX3->X3_ARQUIVO=="VOU")
				If SX3->X3_CONTEXT != "V" .AND. SX3->X3_CAMPO != "VOU_NUMINT"
					AADD(aVOUF, { SX3->X3_CAMPO, VOU->&(SX3->X3_CAMPO) })
				Endif
				SX3->(dbSkip())
			End		
			AADD(aVOUs, aVOUF)
			VOU->(dbSkip())
		End // while

		//Duplicando VOU
		For nIdx := 1 to Len(aVOUs)
			aVOU := aVOUs[nIdx]
			
			RecLock("VOU", .T.)
			For nIdx2 := 1 to LEN(aVOU)
				VOU->&(aVOU[nIdx2,1]) := aVOU[nIdx2,2]
			Next
			VOU->VOU_NUMINT := VOP->VOP_NUMINT
			VOU->(MsUnlock())
		Next
		//
	END TRANSACTION
	//
	MSGINFO(STR0018 /*"Replicado com sucesso, código: "*/ + VOP->VOP_NUMINT)
	//
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OFIOA110  ºAutor  ³Microsiga           º Data ³  08/25/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_OA110GRA(nOpc)
Local aCadVOP := {}
Local cQuery  := ""
Local cQAlSQL := "ALIASSQL"
Local aVV1    := {}
Local nOpcao  := 1
Local ni      := 0
Local lRet    := .t. 
Local i       := 0 
Local aObjects := {} , aPos := {} , aInfo := {} 
Local aSizeAut := MsAdvSize(.T.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
// inicio crm
Local cCrmVei := ""
// fim crm
Private lMsHelpAuto := .t., lMsFinalAuto := .f.
Private oVerd := LoadBitmap( GetResources() , "BR_VERDE" )	// Selecionado
Private oVerm := LoadBitmap( GetResources() , "BR_VERMELHO" )	// Nao Selecionado

If Empty(M->VOP_CODMAR) .and. M->VOP_TIPPEN == "1"
	MsgStop(STR0008,STR0007) // Impossivel continuar! Favor informar a Marca para a Campanha Tecnica. / Atencao
	Return .f.
EndIf

lMsHelpAuto := .f.
For ni :=1 to Len(aCpoEnchoice)
	If X3Obrigat(aCpoEnchoice[ni]) .and. Empty(&("M->"+aCpoEnchoice[ni]))
		Help(" ",1,"OBRIGAT2",,AllTrim(RetTitle(aCpoEnchoice[ni])) + " (" + aCpoEnchoice[ni] + ")" ,4,1)
		Return .f.
	EndIf
Next
lMsHelpAuto := .t.

If Inclui

	aObjects := {}
	AAdd( aObjects, { 1 , 18 , .t. , .f. } )
	AAdd( aObjects, { 1 , 50 , .t. , .t. } )
	
	aInfo := {aSizeAut[1] , aSizeAut[2] , aSizeAut[3] , aSizeAut[4] , 2 , 2 }
	aPos := MsObjSize (aInfo, aObjects,.F.)    

	If !Empty(M->VOP_CHAINI) .or. !Empty(M->VOP_CHAFIN)

		cQuery := "SELECT VV1.VV1_CHASSI , VV1.VV1_CODMAR , VV1.VV1_MODVEI , VV2.VV2_DESMOD FROM "+RetSqlName("VV1")+" VV1 , "+RetSqlName("VV2")+" VV2 WHERE "
		cQuery += "VV1.VV1_FILIAL='"+xFilial("VV1")+"' AND "
		If !Empty(M->VOP_CODMAR)
			cQuery += "VV1.VV1_CODMAR='"+M->VOP_CODMAR+"' AND "
		EndIf
		cQuery += "VV1.VV1_CHASSI>='"+M->VOP_CHAINI+"' AND VV1.VV1_CHASSI<='"+(M->VOP_CHAFIN)+"' AND "
		If !Empty(M->VOP_MODINI) .or. !Empty(M->VOP_MODFIN)
			cQuery += "VV1.VV1_MODVEI>='"+M->VOP_MODINI+"' AND VV1.VV1_MODVEI<='"+(M->VOP_MODFIN)+"' AND "
		EndIf
		If !Empty(M->VOP_GMDINI) .or. !Empty(M->VOP_GMDFIN)
			cQuery += "VV1.VV1_MODVEI>='"+M->VOP_GMDINI+"' AND VV1.VV1_MODVEI<='"+(M->VOP_GMDFIN)+"' AND "
		EndIf
		cQuery += "VV1.D_E_L_E_T_=' ' AND VV2.VV2_FILIAL='"+xFilial("VV2")+"' AND VV2.VV2_CODMAR=VV1.VV1_CODMAR AND VV2.VV2_MODVEI=VV1.VV1_MODVEI AND VV2.D_E_L_E_T_=' ' ORDER BY VV1.VV1_CHASSI"
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlSQL , .F., .T. )
		If !( cQAlSQL )->( Eof() )
			While !( cQAlSQL )->( Eof() )
				aAdd(aVV1,{ .t. , Alltrim(( cQAlSQL )->( VV1_CHASSI )) , ( cQAlSQL )->( VV1_CODMAR )+" "+( cQAlSQL )->( VV1_MODVEI )+" "+( cQAlSQL )->( VV2_DESMOD ) })
				( cQAlSQL )->( DbSkip() )
			EndDo
			nOpcao := 0
			If len(aVV1) > 0
				DEFINE MSDIALOG oConsVeic FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] TITLE STR0009 OF oMainWnd PIXEL                     // Faixa de Chassi - Veiculos Cadastrados
					@ aPos[1,1]+005,aPos[1,2]+005 SAY STR0010 SIZE 350,10 OF oConsVeic PIXEL COLOR CLR_BLACK                               // Selecione os Veiculos desejados...
					@ aPos[1,1]+005,aPos[1,4]-180 BITMAP oxVerd RESOURCE "BR_VERDE" OF oConsVeic NOBORDER SIZE 10,10 when .f. PIXEL
					@ aPos[1,1]+005,aPos[1,4]-170 SAY STR0011 SIZE 50,10 OF oConsVeic PIXEL COLOR CLR_BLACK                                // selecionados 
					@ aPos[1,1]+005,aPos[1,4]-090 BITMAP oxVerm RESOURCE "BR_VERMELHO" OF oConsVeic NOBORDER SIZE 10,10 when .f. PIXEL
					@ aPos[1,1]+005,aPos[1,4]-080 SAY STR0012 SIZE 50,10 OF oConsVeic PIXEL COLOR CLR_BLACK                                //nao selecionados
					@ aPos[2,1],aPos[2,2]+001 LISTBOX oLbVeic FIELDS HEADER "",STR0013,STR0014 COLSIZES 10,50,180 SIZE aPos[2,4]-3,aPos[2,3]-aPos[2,1] OF oConsVeic PIXEL ON DBLCLICK ( aVV1[oLbVeic:nAt,1] := !aVV1[oLbVeic:nAt,1] )  //Chassi / Veiculo
					oLbVeic:SetArray(aVV1)
					oLbVeic:bLine := { || { IIf(aVV1[oLbVeic:nAt,1],oVerd,oVerm) , aVV1[oLbVeic:nAt,2] , aVV1[oLbVeic:nAt,3] }}
				ACTIVATE MSDIALOG oConsVeic ON INIT EnchoiceBar(oConsVeic,{ || nOpcao := 1 , oConsVeic:End() }, { || oConsVeic:End() })
			EndIf
		EndIf
		( cQAlSQL )->( DbCloseArea() )
		DbSelectArea("VOP")
		If nOpcao == 0	
			Return(.f.)
		Else
			aAdd(aCadVOP,{M->VOP_CHAINI,""}) // Chassi Inicial 
			For ni := 1 to len(aVV1)
				If !(aVV1[ni,1])
					// Gravar ate chassi anterior ao nao selecionado
					aCadVOP[len(aCadVOP),2] := left(aVV1[ni,2],len(aVV1[ni,2])-6)+strzero(val(right(aVV1[ni,2],6))-1,6)
					// Gravar novo registro no Vetor
					aAdd(aCadVOP,{left(aVV1[ni,2],len(aVV1[ni,2])-6)+strzero(val(right(aVV1[ni,2],6))+1,6),M->VOP_CHAFIN})
				EndIf
			Next
			aCadVOP[len(aCadVOP),2] := M->VOP_CHAFIN // Chassi Final
		EndIf
    Else
    	aAdd(aCadVOP,{M->VOP_CHAINI,M->VOP_CHAFIN})
    EndIf
Else
   	aAdd(aCadVOP,{M->VOP_CHAINI,M->VOP_CHAFIN})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executar processamento                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc # 2
   
	// inicio CRM
	cCrmVei := ""
	If Substr(GetMv("MV_CRMVEI",,"NN"),1,2)=="SS"
	 	 If FG_PESQTAB("VOU_CRMOK") .and. Pergunte("CRMVEI",.T.)
	 	  	cCrmVei	:= MV_PAR01  			
	   Endif 
	Endif
	// final CRM
	
	Begin Transaction
	
		For ni := 1 to len(aCadVOP)
	
			If Inclui
				M->VOP_NUMINT := "INCLUIR" // Quando Incluir criar novo registro
			EndIf

	      DbSelectArea("VOP")
	      DbSetOrder(1)
	      DbSeek(xFilial("VOP")+M->VOP_NUMINT)
	                                  
	      && Grava arquivo pai
	      If Inclui .or. Altera
	
	         If !RecLock("VOP", !Found() )
	            Help("  ",1,"REGNLOCK")
	            lRet := .f.
	            DisarmTransaction()
	            Break               
	         EndIf
	         
	         If Inclui
	            M->VOP_NUMINT := GetSXENum("VOP","VOP_NUMINT")
	            ConfirmSX8()
	         EndIf
	         
	         M->VOP_CHAINI := aCadVOP[ni,1] // Chassi Inicial 
	         M->VOP_CHAFIN := aCadVOP[ni,2] // Chassi Final
	         
	         FG_GRAVAR("VOP")
	         cVar := aMemos[1][2]
	         MSMM(,TamSx3("VOP_ASSCAM")[1],,&cVar,1,,,"VOP","VOP_ASSMEM")
	         MsUnlock()
	                         
	      EndIf

	      && grava arquivo filho
	      For i:=1 to len(aCols)
	
			 if Empty(aCols[I,FG_POSVAR("VOU_CHASSI")])
			 	loop
			 endif
			 
	         DbSelectArea("VOU")                                        
	         DbSetOrder(1)
	         DbSeek(xFilial("VOU")+M->VOP_NUMINT+aCols[I,FG_POSVAR("VOU_CHASSI")])
	         
	         If (Inclui .or. Altera) .And. !aCols[i,len(aCols[i])]

	            if !Empty(aCols[I,FG_POSVAR("VOU_CHASSI")])
		            If !RecLock("VOU", !Found() )
		               Help("  ",1,"REGNLOCK")
		               lRet := .f.
		               DisarmTransaction()
		               Break               
		            EndIf
		            
		            FG_GRAVAR("VOU",aCols,aHeader,i)
		            VOU->VOU_FILIAL := xFilial("VOU")
		            VOU->VOU_NUMINT := M->VOP_NUMINT
		            If Inclui
		               VOU->VOU_NUMOSV := ""
		            EndIf
					VV1->(DbsetOrder(2))
					If Inclui .and. !Empty(cCrmVei) .and. Empty(VOU->VOU_CRMOK) .and. ;
						VV1->(Dbseek(xFilial("VV1")+VOU->VOU_CHASSI)) .and.;
						!Empty(VV1->(VV1_PROATU+VV1_LJPATU))
						 If FS_GRVREGRA(cCrmVei,VV1->VV1_PROATU+VV1->VV1_LJPATU,2)	
							 VOU->VOU_CRMOK := "S"	
						 Else
		                lRet := .f.
		                DisarmTransaction()
		                Break
						 Endif	 
					Endif
		
	
	            	MsUnlock()
	             Endif
	         ElseIf Found() .And. nLenaCols >= i
	            
	            && Deleta
	            If !RecLock("VOU",.F.,.T.)
	               Help("  ",1,"REGNLOCK")
	               lRet := .f.
	               DisarmTransaction()
	               Break               
	            EndIf
	            
	            dbdelete()
	            MsUnlock()               
	            WriteSx2("VOU")
	
	         EndIf
	      
	      Next                  
	      
	      && Exclui arquivo pai   
	      DbSelectArea("VOP")
	      
	      If !(Inclui .or. Altera) .And. Found()
	                                   
        	 && Deleta
    	     If !RecLock("VOP",.F.,.T.)
	            Help("  ",1,"REGNLOCK")
    	        lRet := .f.
        	    DisarmTransaction()
	            Break               
    	     EndIf
	         
        	 dbdelete()
	         MsUnlock()
	         WriteSx2("VOP")
	
	      EndIf
	
		Next
		
	End Transaction

EndIf                      
            
If !lRet 
   MostraErro()
EndIf
lMsHelpAuto := .f. 


Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_LOA110 ºAutor  ³Fabio               º Data ³  10/06/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida registro duplicado                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Oficina                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                    
Function FS_LOA110(nOpc)

Local nValLin:=0

FG_MEMVAR()
        
If !aCols[n,Len(aCols[n])]   

	If nOpc==3 .And. !ExistChav("VOU",M->VOP_NUMINT+M->VOU_CHASSI)
	
		Return(.f.)     
	
	EndIf
	
	For nValLin:=1 to Len(aCols)
	    
		If !aCols[nValLin,Len(aCols[nValLin])] .And. aCols[nValLin,FG_POSVAR("VOU_CHASSI")] == M->VOU_CHASSI .and. nValLin#n
           
			Help("  ",1,"EXISTCHAV")
			Return(.f.)

		EndIf
	                           
	Next          

EndIf

Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³ OA110OK    ³ Autor ³  Ednilson           ³ Data ³ 24/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Funcao para o TudoOk                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function OA110OK()

Local lRet := .t.

If M->VOP_DATCAM > M->VOP_DATVEN
   	Help(" ",1,"A110DATCAM")
   	lRet := .f.
EndIf

Return lRet

Static Function MenuDef()
Local aRotina := { { STR0001 ,"axPesqui", 0 , 1},;   //Pesquisar
                     { STR0002 ,"OF110", 0 , 2},;    //Visualizar
                     { STR0003 ,"OF110", 0 , 3},;    //Incluir
                     { STR0004 ,"OF110", 0 , 4},;    //Alterar
                     { STR0005 ,"OF110", 0 , 5},;    //Excluir
                     { STR0017 ,"OA110Repl", 0 , 5}} //Replicar
Return aRotina
