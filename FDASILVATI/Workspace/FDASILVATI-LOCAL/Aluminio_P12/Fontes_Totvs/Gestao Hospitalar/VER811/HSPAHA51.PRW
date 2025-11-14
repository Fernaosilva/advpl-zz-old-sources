#INCLUDE "HSPAHA51.ch"
#include "hspaha51.ch"
#include "protheus.CH"
#include "colors.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHA51  º Autor ³ Jose Orfeu         º Data ³  04/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cadastro de Lotes de Faturamento                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAHA51()
 Private cCadastro :=  STR0001 //"Cadastro de Lotes de Faturamento"
 Private aRot1     := {{OemToAnsi(STR0002), "HS_DocA51(1)", 0, 2}, ; //"Capa Fatura"
                       {OemToAnsi(STR0003), "HS_DocA51(2)", 0, 2}, ; //"Descritivo"
                       {OemToAnsi(STR0004), "HS_DocA51(3)", 0, 2}}   //"Ambos"
 
 Private aRotina   := {{OemToAnsi(STR0005), "axPesqui" , 0, 1}, ; //"Pesquisar"
	                      {OemToAnsi(STR0006), "HS_MntA51", 0, 2}, ; //"Visualizar"
                		     {OemToAnsi(STR0007), "HS_MntA51", 0, 3}, ; //"Incluir"
		                     {OemToAnsi(STR0008), "HS_MntA51", 0, 4}, ; //"Alterar"
		                     {OemToAnsi(STR0009), "HS_MntA51", 0, 5}, ; //"Excluir"
		                     {OemToAnsi(STR0015), "HS_RevA51", 0, 4}, ; //"Revalorizar"
                       {OemToAnsi(STR0010), aRot1      , 0, 4}}   //"Doctos"

 DBSelectArea("GAT")
 DBSetOrder(1)
 mBrowse(06, 01, 22, 75, "GAT")
Return(Nil)

Function HS_MntA51(cAliasA51, nRegA51, nOpcA51)
 Local nOpcDlg := 0
 Local aSize   := {}, aObjects := {}, aInfo := {}, aPObjs := {}

 Private oEnGAT
 Private aTela := {}, aGets := {}
 
 aSize 			:= MsAdvSize(.T.)
 aObjects := {}	
 AAdd( aObjects, { 100, 100, .T., .T. } )	
 
 aInfo  := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
 aPObjs := MsObjSize( aInfo, aObjects, .T. )

 RegToMemory("GAT", IIf(aRotina[nOpcA51, 4] == 3, .T., .F.))      
 
 DEFINE MSDIALOG oDlg TITLE OemToAnsi(cCadastro) From aSize[7], 000 To aSize[6], aSize[5] Of oMainWnd Pixel
  oEnGAT := MsMGet():New("GAT", nRegA51, nOpcA51,,,,, aPObjs[1],, 2)                          
  oEnGAT:oBox:align := CONTROL_ALIGN_ALLCLIENT
 ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {|| nOpcDlg := 1, IIf(Obrigatorio(aGets, aTela), oDlg:End(), nOpcDlg := 0)}, ;
                                                  {|| nOpcDlg := 0, oDlg:End()})

 If nOpcDlg == 0 // cancelou?
  While __lSx8
   RollBackSxe()
  End        
 ElseIf aRotina[nOpcA51, 4] # 2 // nao eh pesquisa?
  FS_GravaGAT(nOpcA51)
	EndIf

Return(Nil)

// Atualizacao do registro
Static Function FS_GravaGAT(nOpcA51)

	// nao eh inclusao e o registro nao esta posicionado 
 If aRotina[nOpcA51, 4] # 3 .And. GAT->GAT_NUMLOT # M->GAT_NUMLOT
  dbSelectArea("GAT")  
  dbSetOrder(1)
  DbSeek(xFilial("GAT") + M->GAT_NUMLOT) 
 ElseIf aRotina[nOpcA51, 4] == 3
	 M->GAT_NUMLOT := HS_VSxeNum("GAT", "M->GAT_NUMLOT", 1) // valida o codigo 
 EndIf 

 Begin Transaction
  If aRotina[nOpcA51, 4] # 5 // nao eh exclusao?
   RecLock("GAT", aRotina[nOpcA51, 4] == 3) // inclcui e trava o registro (apenas na inclusao)
    HS_GrvCpo("GAT")
  	 GAT->GAT_LOGARQ := HS_LOGARQ()
   MsUnlock()
   ConfirmSx8()
  Else //exclusao   
   HS_ExcA51()
		EndIf	
 End Transaction 

Return()

/*********************************************************************************************************/
// Funcao de Exclusao
Function HS_ExcA51()
 Local lRet := .T.
 DbSelectArea("GCZ")
 DbSetOrder(8)
 If DbSeek(xFilial("GCZ") + GAT->GAT_NUMLOT)
  HS_MsgInf(STR0011, STR0012, STR0001)  //"Lote não pode ser excluido, ja existem contas relacionadas a ele"###"Atencao"###"Cadastro de Lotes de Faturamento"
  lRet := .F.
 Endif
 DbSelectAre("GAT")
Return(lRet)                     

/*********************************************************************************************************/
Function HS_VldA51(nCpo)
 Local lRet := .T.
 
 If nCpo == 1 // GAT_CODCON
  DbSelectArea("GA9")
  DbSetOrder(1)
  lRet := DbSeek(xFilial("GA9") + M->GAT_CODCON)
  If lRet
   M->GAT_NOMCON := GA9->GA9_NOME
  Else                           
   HS_MsgInf(STR0013, STR0012, STR0001)  //"Convenio não encontrado"###"Atencao"###"Cadastro de Lotes de Faturamento"
  EndIf                
 ElseIf nCpo == 2 // GAT_CODPLA 
  DbSelectArea("GCM")
  DbSetOrder(1)
  If !Empty(M->GAT_CODPLA) .And. !DbSeek(xFilial("GCM") + M->GAT_CODCON + M->GAT_CODPLA)
   lRet := .F.
   HS_MsgInf(STR0014 + M->GAT_CODCON, STR0012, STR0001)   //"Plano invalido para o convenio "###"Atencao"###"Cadastro de Lotes de Faturamento"
  Else
   M->GAT_DESPLA := GCM->GCM_DESPLA
  EndIf 
 EndIf
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HS_RevA51 ºAutor  ³José Orfeu          º Data ³  11/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Revaloriza todas as guias atreladas ao lote selecionado    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/           
Function HS_RevA51()
 
 HS_HP12Rev(8, GAT->GAT_NUMLOT, "GCZ->GCZ_NRLOTE == '" + GAT->GAT_NUMLOT + "'", .T.)

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HS_DocA51º Autor  ³Daniel Peixoto      º Data ³  11/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Prepara as guias selecionadas para a impressao dos relato- º±±
±±º          ³ rios da capa da fatura (HSPAHRD3) e/ou descritiva da fatu- º±±
±±º          ³ ra (HSPAHRC6).                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function HS_DocA51(nOpc)
 Local aArea := GetArea()
 Private aGuias := {}
 
 DbSelectArea("GCZ")
 DbSeek(xFilial("GCZ"))
 While !Eof() .AND. GCZ->GCZ_FILIAL == xFilial("GCZ") 
  If GCZ->GCZ_NRLOTE == GAT->GAT_NUMLOT
   aAdd(aGuias, {GCZ->GCZ_NRSEQG, GCZ->GCZ_REGATE})
  EndIf 
 	DbSkip()
 EndDo
 
 If nOpc == 1 .or. nOpc == 3
  HSPAHRD3("HSPAHA51", aGuias)
 Endif
 If nOpc == 2 .or. nOpc == 3
  HSPAHRC6("HSPAHA51", aGuias)
 Endif
  
 RestArea(aArea)
Return()