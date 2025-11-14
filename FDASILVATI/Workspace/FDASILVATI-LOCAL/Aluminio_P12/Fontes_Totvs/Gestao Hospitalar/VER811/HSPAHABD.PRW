#INCLUDE "HSPAHABD.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "HSPAHABD.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ HSPAHABD ³ Autor ³ Robson Ramiro A. Olive³ Data ³ 09.05.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cadastro Grupo de Equipamentos                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HSPAHABD(void)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ HSP                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlterações³ L.Gustavo Caloi 28/03/06 -> Padronização da HS_MsgInf()    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function HSPAHABD()
 Private aRotina :=	{{OemToAnsi(STR0001), "AxPesqui"  ,	0,	1}, ; //"Pesquisar"
 																				{OemToAnsi(STR0002), "HS_ABDRoti",	0,	2}, ; //"Visualizar"
 																				{OemToAnsi(STR0003), "HS_ABDRoti",	0,	3}, ; //"Incluir"
 																				{OemToAnsi(STR0004), "HS_ABDRoti",	0,	4}, ; //"Alterar"
 																				{OemToAnsi(STR0005), "HS_ABDRoti",	0,	5}} //"Excluir"

 Private cCadastro := OemToAnsi(STR0006) //"Equipamentos"

 DbSelectArea("GF9")
 DbSetOrder(1)

 mBrowse(06, 01, 22, 75, "GF9")
Return(Nil)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ HS_ABDRoti ³ Autor ³ Robson Ramiro A.Olivei³ Data ³09.05.05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao para Manutencao dos Dados                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void HS_ABDRoti(ExpC1,ExpN1,ExpN2)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                     ³±±
±±³          ³ ExpN1 = Numero do registro                                   ³±±
±±³          ³ ExpN2 = Numero da opcao                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSPAHABD                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function HS_ABDRoti(cAliasABD, nRegABD, nOpcABD)
 Local oDlg, nOpcDlg := 0
 Local nGDOpc	:= IIf(StrZero(aRotina[nOpcABD, 4], 2) $ "03/04", (GD_INSERT + GD_UPDATE + GD_DELETE), 0)
 
 Local oEnGf9, aHGer := {}, aCGer := {}, nUGer := 0

 Private oGdGer, nGerIteGrp := 0, nGerCodEqp := 0

 Private aGets	:= {}
 Private aTela := {}

 RegToMemory("GF9", (aRotina[nOpcABD, 4] == 3))

 HS_BDados("GER", @aHGER, @aCGER, @nUGER, 1, M->GF9_CODGRP, IIf(aRotina[nOpcABD, 4] # 3, "GER->GER_CODGRP == '" + M->GF9_CODGRP + "'", Nil))

 nGerIteGrp := aScan(aHGER, {| aVet | aVet[2] == "GER_ITEGRP"})
 nGerCodEqp := aScan(aHGER, {| aVet | aVet[2] == "GER_CODEQP"})
 
 If aRotina[nOpcABD, 4] == 3
  aCGER[1, nGerIteGrp] := Soma1(aCGER[1, nGerIteGrp], Len(aCGER[1, nGerIteGrp]))
 EndIf

 aSize := MsAdvSize(.T.)
 aObjects := {}	
 AAdd( aObjects, { 100, 030, .T., .T. } )	
 AAdd( aObjects, { 100, 070, .T., .T. } )	
  
 aInfo  := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
 aPObjs := MsObjSize( aInfo, aObjects, .T. )

 DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0007) FROM aSize[7],0 TO aSize[6]+25,aSize[5] OF oMainWnd PIXEL //"Grupo de Equipamentos"

  oEnGf9 := MsMGet():New("GF9", nRegABD, nOpcABD,,,,, aPObjs[1])
  oEnGf9:oBox:align := CONTROL_ALIGN_TOP

  oGDGer := MsNewGetDados():New(aPObjs[2, 1], aPObjs[2, 2], aPObjs[2, 3]+25, aPObjs[2, 4], nGDOpc,,,"+GER_ITEGRP",,,,,,,, aHGER, aCGER)
  oGDGer:oBrowse:align := CONTROL_ALIGN_ALLCLIENT                                                                                    
  oGDGer:cFieldOk := "HS_VldABD()"

 ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {|| nOpcDlg := 1, IIf(Obrigatorio(aGets, aTela) .And. oGDGER:TudoOk(), oDlg:End(), nOpcDlg := 0)}, ;
																																																		{|| nOpcDlg := 0, oDlg:End()})

 If nOpcDlg == 1
 	FS_ABDGrav(nOpcABD, nUGer)
 	
 	While __lSx8
   ConfirmSx8()
  End
 Else
  While __lSx8
   RollBackSxe()
  End	
 Endif
Return(Nil)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FS_ABDGrav³ Autor ³ Robson Ramiro A Olivei³ Data ³ 09.05.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Programa de Gravacao dos equipamentos                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FS_ABDGrav(ExpC1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Exp1N = Opcao                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ HSPAHABD                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FS_ABDGrav(nOpcABD, nUGer)
 Local nForItens	:= 0, lFoundGf9 := .F., lFoundGer := .F.

 If aRotina[nOpcABD, 4] <> 2
	 Begin Transaction
	  DbSelectArea("GF9")
	  DbSetOrder(1)         
	  
	  If aRotina[nOpcABD, 4] == 3 // Incluisão
    M->GF9_CODGRP := HS_VSxeNum("GF9", "M->GF9_CODGRP", 1)
   Else
    lFoundGf9 := DbSeek(xFilial("GF9") + M->GF9_CODGRP)
   EndIf
	  
	  If aRotina[nOpcABD, 4] <> 5
    RecLock("GF9", !lFoundGf9)
	    HS_GRVCPO("GF9")
	    GF9->GF9_FILIAL := xFilial("GF9")
	    GF9->GF9_LOGARQ := HS_LogArq()
	   MsUnLock()

  	 For nForItens := 1 To Len(oGDGer:aCols)
	   	If !oGDGer:aCols[nForItens, nUGer + 1]
 		  	DbSelectArea("GER")
 		  	DbSetOrder(1)
 		  	lFoundGer := DbSeek(xFilial("GER") + M->GF9_CODGRP + oGDGer:aCols[nForItens, nGerIteGrp])
	    	RecLock("GER", !lFoundGer)
    	 	HS_GRVCPO("GER", oGDGer:aCols, oGDGer:aHeader, nForItens)
    			GER->GER_FILIAL := xFilial("GER")
			    GER->GER_CODGRP := M->GF9_CODGRP
    			GER->GER_LOGARQ := HS_LogArq()
  	 		MsUnlock()
  	 	Else
  	 	 DbSelectArea("GER")
 		  	DbSetOrder(1)
 		  	If DbSeek(xFilial("GER") + M->GF9_CODGRP + oGDGer:aCols[nForItens, nGerIteGrp])
 	    	RecLock("GER", .F.)
 	    	 DbDelete()
   	 		MsUnlock()
   	 		WriteSx2("GER")
  	   Endif	
 	   Endif
  	 Next
  	Else 
  	 If lFoundGf9
  	  RecLock("GF9", .F.)
	     DbDelete()
	    MsUnLock() 
	    WriteSx2("GF9")
	   EndIf 

  	 For nForItens := 1 To Len(oGDGer:aCols)
		  	DbSelectArea("GER")
		  	DbSetOrder(1)
		  	If DbSeek(xFilial("GER") + M->GF9_CODGRP + oGDGer:aCols[nForItens, nGerIteGrp])
	    	RecLock("GER", .F.)
	    	 DbDelete()
  	 		MsUnlock()
  	 		WriteSx2("GER")
 	   Endif
  	 Next
  	EndIf 
	 End Transaction
 EndIf
 
 DbSelectArea("GF9")    
Return(Nil)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³HS_ABDLiOk³ Autor ³ Robson Ramiro A. Olive³ Data ³ 09.05.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consistencia para mudanca/inclusao de linhas               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HS_ABDLiOk                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Void                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSPAHABD                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function HS_VldABD()
 Local lRetorno	:= .T., nPosACols := 0

 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 //³ verifica se ha itens duplicados  ³
 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 
 If ReadVar() == "M->GER_CODEQP"

	 If ((nPosACols := aScan(oGDGer:aCols, {| aVet | aVet[nGERCODEQP] == M->GER_CODEQP})) > 0) .And. (nPosACols <> oGDGer:nAt)
	 	HS_MsgInf(STR0008, STR0009, STR0010) //"Informacao ja cadastrada!"###"Atenção"###"Consistencia para mudança/inclusão"
	 	lRetorno := .F.
	 Endif
  
 Endif
Return(lRetorno)