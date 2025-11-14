#INCLUDE "HSPAHA32.CH"
#INCLUDE "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHA32  º Autor ³ Manoel Filho       º Data ³  04/12/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ CADASTRO DE PRESTADORES                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAHA32()

 Private cCadastro := OemToAnsi(STR0001) //"Cadastro de Prestador"
 Private aRotina := {	{OemToAnsi(STR0002),	"AxPesqui", 		0, 1},; //"Pesquisar"
	 																				{OemToAnsi(STR0003),	"HS_A32ROTI",	0, 2},; //"Visualizar"
	 																				{OemToAnsi(STR0004),	"HS_A32ROTI",	0, 3},; //"Incluir"
	 																				{OemToAnsi(STR0005),	"HS_A32ROTI",	0, 4},; //"Alterar"
	 																				{OemToAnsi(STR0006),	"HS_A32ROTI",	0, 5},; //"Excluir"
	 																				{OemToAnsi(STR0007),	"HS_A32VLRP",	0, 4},; //"Vlr Plantão"
	 																				{OemToAnsi("GRAVA GD7"),	"HS_GRVGD7",	0,	3}} 
						
	 																				//{OemToAnsi(STR0008),	"HS_A32PGTM",	0,	2}} 	//"Pgto Mínimo"
						

 DbSelectArea("GAZ")
 DbSetOrder(1)

 mBrowse(6, 1, 22, 75, "GAZ")

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³HS_A32ROTI³ Autor ³ Robson Ramiro A.Olivei³ Data ³ 12.04.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cadastro de prestadores                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HS_A32ROTI(cAlias, nReg, nOpc)
 Local oDlg			:= NIL
 Local lOk 			:= .F.
 Local nCont		:= 0
 Local bCampo	:= {|nCPO| Field(nCPO)}

 Private aTela := {}
 Private aGets := {}
 
 DbSelectArea("GAZ")
 RegToMemory("GAZ", (nOpc == 3))
 
 aSize := MsAdvSize(.T.)
 aObjects := {}	
 AAdd( aObjects, { 100, 100, .T., .T. } )	
  
 aInfo  := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
 aPObjs := MsObjSize( aInfo, aObjects, .T. )
 
 DEFINE MSDIALOG oDlg TITLE cCadastro FROM aSize[7],0 TO aSize[6],aSize[5] OF oMainWnd Pixel
 						
 Enchoice("GAZ", nReg, nOpc,,,,, {aPObjs[1, 1], aPObjs[1, 2], aPObjs[1, 3], aPObjs[1, 4]},,,,,, oDlg)
 
 
 ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,	{||lOk := Obrigatorio(aGets, aTela), IIf(lOk, oDlg:End(),)},;
 																																																										{||oDlg:End()} )
 
If lOk .and. (nOpc == 3 .or. nOpc == 4)

	Begin Transaction

	If ALTERA
		RecLock("GAZ", .F.)
	Else	                   
		RecLock("GAZ", .T.)
	Endif

	For nCont := 1 To FCount()
		If "FILIAL"$Field(nCont)
			FieldPut(nCont, xFilial("GAZ"))
		Else
			FieldPut(nCont, M->&(EVAL(bCampo,nCont)))
		Endif
	Next nCont

	GAZ->GAZ_LOGARQ := HS_LOGARQ()

	MsUnLock()
	
	End Transaction

Endif

If nOpc == 5 .and. lOk
 
 DbSelectArea("GAY")
	DbSetOrder(7)//GAY/7
	If !DbSeek(xFilial("GAY") + M->GAZ_CODPRE) //nao tem nos credenciamentos
 	DbSelectArea("GA7")
	 DbSetOrder(8)//GA7/8
 	If !DbSeek(xFilial("GA7") + M->GAZ_CODPRE) //nao tem nos procedimentos
   //Deleta
 	 DbSelectArea("GEF")
 	 DbSetOrder(1)
 	 DbSeek(xFilial("GEF") + M->GAZ_CODPRE)
   
 	 Begin Transaction
 	 
 	 Do While !Eof() .and.  GEF->(GEF_FILIAL + GEF_CODPRE) == xFilial("GEF") + M->GAZ_CODPRE
 	 	RecLock("GEF", .F.)
 	 	DbDelete()
 	 	MsUnLock()
 
 	 	DbSkip()
  	Enddo
 
  	RecLock("GAZ", .F.)
  	DbDelete()
  	MsUnLock()
  
  	End Transaction
  Else
   HS_MsgInf(STR0013, STR0012, STR0006) //"Existe credenciamento cadastrado para este prestador. Exclusão não permitida!"###"Atenção"###"Excluir"
  Endif
 Else                                                                                                                                
  HS_MsgInf(STR0011, STR0012, STR0006) //"Existe esse prestador no Credenciamento. Impossivel Exclui-lo!"###"Atenção"###"Excluir"
 EndIf 
EndIf

Return Nil
 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³HS_A32PGTM³ Autor ³ Robson Ramiro A.Olivei³ Data ³ 11.04.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cadastra o piso dos prestadores                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HS_A32PGTM(Void)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Void                   							                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ HSP                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HS_A32PGTM(cAlias, nReg, nOpc)
 Local nGDOpc 		:= (GD_INSERT + GD_UPDATE + GD_DELETE)
 Local lOk						:= .F.
 Local nPosDel		:= 0
 Local nIt						:= 0
 Local nCpo					:= 0  
 Local aSize    := {},  aObjects := {},  aInfo, aPObjs
 
 Private oDlg								:= Nil
 Private oGetGEF					:= Nil
 Private aHeadGEF := {}
 Private aColsGEF := {}
 Private nUsadGEF := 0
 Private nGEF_CODLOC := 0
 Private nGEF_VALTET := 0
 Private nGEF_VLMIND := 0
 
 DbSelectArea("GAZ")
            
 RegToMemory("GAZ", .F.)
 RegToMemory("GEF", .F.)
 
 DbSelectArea("GEF")
 DbSetOrder(1)
 DbSeek(xFilial("GEF") + M->GAZ_CODPRE)
  
 HS_BDados("GEF", @aHeadGEF, @aColsGEF, @nUsadGEF, 1, M->GAZ_CODPRE, "'" + M->GAZ_CODPRE + "' == GEF->GEF_CODPRE")
 nGEF_CODLOC := aScan(aHeadGEF, {|x| AllTrim(x[2]) == "GEF_CODLOC" })
 nGEF_DATVIG := aScan(aHeadGEF, {|x| AllTrim(x[2]) == "GEF_DATVIG" })
 nGEF_VALTET := aScan(aHeadGEF, {|x| AllTrim(x[2]) == "GEF_VALTET" })
 nGEF_VLMIND := aScan(aHeadGEF, {|x| AllTrim(x[2]) == "GEF_VLMIND" })
 
 nPosDel	:= Len(aHeadGEF) + 1
 
 aSize    := MsAdvSize(.T.) 
 AAdd( aObjects, {100, 50, .T., .T. } ) 
 AAdd( aObjects, {100, 50, .T., .T. } ) 
 aInfo    := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
 aPObj    := MsObjSize( aInfo, aObjects, .T. )
 
 DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0007) FROM aSize[7],0 TO aSize[6],aSize[5] OF oMainWnd PIXEL //"Pgto. Minimo dos Prestadores"
 
  Enchoice("GAZ", nReg, nOpc,,,,, { aPObj[1,1], aPObj[1,2], aPObj[1,3], aPObj[1,4] },,,,,, oDlg)
 
  oGetGEF := MsNewGetDados():New(aPObj[2,1], aPObj[2,2], aPObj[2,3], aPObj[2,4], nGDOpc, "HS_A32LiOk",,,,,,,,, oDlg, aHeadGEF, aColsGEF)
 
 ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,	{|| (lOk := oGetGEF:TudoOk(), aColsGEF := aClone(oGetGEF:aCols)), Iif(lOk, oDlg:End(), )},; 
 																																																										{|| oDlg:End()})
 
 If lOk
 
 	Begin Transaction
 
 	DbSelectArea("GEF")
 	DbSetOrder(1)
 
 	For nIt := 1 To Len(aColsGEF)
 	
 		If !aColsGEF[nIt, nPosDel]  // Verifica se o item foi deletado
 
 			If DbSeek(xFilial("GEF") + M->GAZ_CODPRE + aColsGEF[nIt, nGEF_CODLOC] + DTOS(aColsGEF[nIt, nGEF_DATVIG]))
 				RecLock("GEF",.F.)
 			Else
 				RecLock("GEF",.T.)
 			Endif
 		
 			For nCpo := 1 To Len(aHeadGEF)
 				If aHeadGEF[nCpo, 10] <> "V"
   			GEF->(FieldPut(FieldPos(Trim(aHeadGEF[nCpo, 2])), aColsGEF[nIt, nCpo]))
 				Endif
 			Next nCpo
 
 			GEF->GEF_FILIAL	:= xFilial("GEF")
 			GEF->GEF_CODPRE	:= M->GAZ_CODPRE
 			GEF->GEF_LOGARQ	:= HS_LOGARQ()
 
 			MsUnLock()
 		Else 
 			If DbSeek(xFilial("GEF") + M->GAZ_CODPRE + aColsGEF[nIt, nGEF_CODLOC])
 				RecLock("GEF", .F.)
 				DbDelete()
 				MsUnLock()
 			Endif
 
 		Endif
 
 	Next nIt
  
 	End Transaction
 
 Endif
 
Return .T.
 
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ HS_A32LiOk ³ Autor ³ Robson Ramiro A. Olive³ Data ³ 12.04.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida linha                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HS_A32LiOk                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Void                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSP                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function HS_A32LiOk
 Local lReturn := .T.
 Local nCont   := 0
 Local nPosDel	:= Len(aHeadGEF) + 1
 Local nForGEF := 0

 If !oGetGEF:aCols[oGetGEF:nAt, nPosDel] // Linha nao deletada

 	aEval(oGetGEF:aCols, {|x| Iif(!x[nPosDel] .and. x[nGEF_CODLOC] == oGetGEF:aCols[oGetGEF:nAt, nGEF_CODLOC] .and. x[nGEF_DATVIG] == oGetGEF:aCols[oGetGEF:nAt, nGEF_DATVIG], nCont++, nCont)})
 
 	If nCont > 1
 		HS_MsgInf(STR0009, STR0012, STR0008) //"O valor mínimo informado já está cadastrado para este setor/vigência"##"Atenção"##"Pagto Mínimo"
 		lReturn := .F.
 	
 	ElseIf oGetGEF:aCols[oGetGEF:nAt, nGEF_VALTET] == 0 .and. oGetGEF:aCols[oGetGEF:nAt, nGEF_VLMIND] == 0
 	 HS_MsgInf(STR0010, STR0012, STR0008) //"Por favor, informe o valor mínimo"##"Atenção"##"Atenção"###"Pagto Mínimo"
 	 lReturn := .F.
 	
 	Endif 
 
 Endif
 
Return lReturn 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³          ºAutor  ³MARCELO JOSE        º Data ³  30/05/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  RELACIONA PRESTADOR COM VALOR DO PLANTAO                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function HS_A32VLRP()
 Local nOpcA    := 0 , nGDOpc  := GD_INSERT + GD_UPDATE + GD_DELETE
 Local nCntFor  := 1 , aCpoEnc := {	"GAZ_FANPRE"}
 Local aSize    := {},  aObjects := {},  aInfo := {}, aPObjs := ()

 Private aTela  := {}, aGets   := {}, nOpcE := 0, nOpcG := 0, pForACols := 0
 Private aCGEU	 := {}, aHGEU   := {}, nUGEU := 0, nLGEU := 0, oGEU
 	
	RegToMemory("GAZ", .F.)

 Inclui := .F.
 HS_BDados("GEU", @aHGEU, @aCGEU, @nUGEU, 1, M->GAZ_CODPRE, "'" + M->GAZ_CODPRE + "' == GEU->GEU_CODPRE" )
 nGEU_CodCtt := aScan(aHGEU, {| aVet | aVet[2] == "GEU_CODCTT"})

 Inclui := .T.
 DbSelectArea("GAZ")
 nOpcA := 0 
 
 aSize    := MsAdvSize(.T.) 
 AAdd( aObjects, {100, 30, .T., .T. } ) 
 AAdd( aObjects, {100, 70, .T., .T. } ) 
 aInfo    := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
 aPObj    := MsObjSize( aInfo, aObjects, .T. )
 
 DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 TO aSize[6],aSize[5]	PIXEL of oMainWnd
  
  EnChoice("GAZ", , 1,,,,aCpoEnc, { aPObj[1,1], aPObj[1,2], aPObj[1,3], aPObj[1,4] },, 3,,,,,, .F.,,,.T.)

  oGEU := MsNewGetDados():New( aPObj[2,1], aPObj[2,2], aPObj[2,3], aPObj[2,4], nGDOpc,,,,,,,,,, oDlg, aHGEU, aCGEU)
  oGEU:oBrowse:align := CONTROL_ALIGN_BOTTOM
 ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {|| nOpcA := 1, IIf(oGEU:TudoOk() .And. Obrigatorio(aGets, aTela), oDlg:End(), nOpcA := 0) } , ;
                                                           {|| nOpcA := 0, oDlg:End()})
            
 If nOpcA == 1
  Begin Transaction 
   FS_GrvA32()
  End Transaction
 EndIf
Return(Nil)

/******************************************************************************************************************/
Static Function FS_GrvA32()
 Local   cAlias    := "GEU"
 Local   nOrd      := 1
 Local   cChave    := "M->GAZ_CODPRE+oGEU:aCols[pForaCols, nGEU_CodCtt]"
 Local   oGrv      := oGEU
 Local   nItem 				:= 0, cPref := cAlias + "->" + PrefixoCpo(cAlias)
 Local   cAliasOld := Alias(), lAchou := .F.
 Private pForaCols := 0
 
 For nItem := 1 To Len(oGrv:aCols)
  pForaCols := nItem
  DbSelectArea(cAlias)
  DbSetOrder(nOrd)
  lAchou := DbSeek(xFilial(cAlias) + &(cChave) )
  If ((!Inclui .And. !Altera) .Or. oGrv:aCols[nItem, Len(oGrv:aCols[nItem])]) .And. lAchou /* exclusao */
   RecLock(cAlias, .F., .T.)
   DbDelete()
   MsUnlock()
   WriteSx2(cAlias)
  Else                             
   If Inclui .Or. Altera
    If !oGrv:aCols[nItem, Len(oGrv:aCols[nItem])]
     RecLock(cAlias, !lAchou)
     HS_GRVCPO(cAlias, oGrv:aCols, oGrv:aHeader, nItem)
     &(cPref + "_FILIAL") := xFilial(cAlias)
     &(cPref + "_CODPRE") := M->GAZ_CODPRE
     &(cPref + "_LOGARQ") := HS_LogArq()
     MsUnlock()                  
    Endif 
   Endif
  EndIf 
 Next
 
 DbSelectArea(cAliasOld)
Return()
/*****************************************************************************************************************/
Function HS_VldHA32(cHora)
	Local lRet := .T.

	cHora := StrTran(cHora, ":", "") 
	If Empty(cHora)
		lRet := .F.
	Elseif !(SubStr(cHora, 3, 2) >= '00' .and. SubStr(cHora, 3, 2) <= '59')
		lRet := .F.
	ElseIf !(SubStr(cHora, 1, 2) >= '00' .and. SubStr(cHora, 1, 2) <= '23')
		lRet := .F.
	EndIf
Return(lRet)
/************************************************************************************************************/
Function HS_VLDA32(nOp)
 Local lRet := .F.
 /* IIF(Empty(M->GAZ_LOJA),.T.,ExistChav("SA2",M->GAZ_CODFOR+M->GAZ_LOJA,,"EXISTFOR"))
 If nOp == 1
  If Empty(M->GAZ_LOJA)
   lRet := .T.
  Else
   lRet := ExistChav("SA2",M->GAZ_CODFOR+M->GAZ_LOJA,,"EXISTFOR")
  EndIf 
 EndIf
 If lRet
  If !Empty(M->GAZ_CODFOR)
   lRet := HS_SeekRet("SA2","M->GAZ_CODFOR",1,.f.,"GAZ_NREDUZ","A2_NREDUZ")
  EndIf 
 EndIf  */
  lRet := HS_SeekRet("SA2","M->GAZ_CODFOR",1,.f.,"GAZ_NREDUZ","A2_NREDUZ")
Return(lRet)