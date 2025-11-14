#INCLUDE "HSPAHA95.ch"
#include "protheus.CH"
#include "colors.CH"
/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥HSPAHA95  ∫ Autor ≥ Marcelo Jose       ∫ Data ≥  03/05/05   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ RELACIONAMENTO PRONTUARIO x ENDERECOS                      ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ Administracao Hospitalar                                   ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±≥         ATUALIZACOES SOFRIDAS DESDE A CONSTRUÄAO INICIAL.             ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Programador   ≥ Data   ≥ BOPS ≥  Motivo da Alteracao                   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Marcelo jose  ≥16/02/06≥xxxxxx≥ inclusao da rotina GERMUL - geracao de ≥±±
±±≥              ≥        ≥      ≥ enderecos multi-prontuarios.           ≥±±
±±≥              ≥        ≥      ≥                                        ≥±±
±±≥Antonio Carlos≥26/05/06≥      ≥ Status Endereco Ocupado p/Multi-pront. ≥±±
±±≥              ≥        ≥      ≥ Pasta/Terminacoes na Inclusao          ≥±± 
±±≥Antonio Carlos≥01/06/06≥      ≥ Na Alteracao nao deixar utilizar um    ≥±±
±±≥              ≥        ≥      ≥ enderecamento q esteja ocupado         ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
FUNCTION HSPAHA95()

Private oListB, oMarcaT , oDlg, oSay1, oSay2, oSay0
Private cAliasA95 := "QRYA95"
Private cAlias95A := "QRY95A"
Private cDescEnd  := ""
Private cEndereco := Space( (TamSx3("GSB_CODEND")[1]) )
Private oTik      := LoadBitmap(GetResources(), "LBTIK")
Private oNo       := LoadBitmap(GetResources(), "LBNO")
Private aCGSB     := {}
Private cCadastro := STR0001 //"Relacionamento de Prontuario x Enderecos"
Private cDelFunc  := ".T."   // Validacao para a exclusao. Pode-se utilizar ExecBlock
Private cString   := "GSB"  
Private cPerg     := "HSPA95" 
Private cGsDCtrl  := ""
Private cGsDTipo  := ""
Private aRot1     := {{STR0024,"HSPAHRDD()"  , 0, 3},;  //"Atendimento"
                      {STR0014 ,"HSPAHRC3()"  , 0, 3}}  //"Prontuario"
                       
Private aRotina   := { {STR0002,"AxPesqui"   ,0, 1} ,; //"Pesquisar"
                       {STR0003,"AxVisual"   ,0, 2} ,; //"Visualizar"
                       {STR0004,"HS_A95"     ,0, 3} ,; //"Incluir"
                       {STR0005,"HS_A95"   ,0, 4} ,; //"Alterar"
                       {STR0006,"HS_A95"     ,0, 5} ,; //"Excluir"
                       {STR0007,"HS_GerEnd"  ,0, 4} ,; //"Gerar Endereco" 
                       {"Multi-Pront","HS_GerMul"  ,0, 4} ,; 
                       {STR0025,"HS_ETQSAME()",0, 3} ,;                        //"Etiqueta"
                       {STR0008,aRot1 ,0, 6}  } //"Extrato"
dbSelectArea("GSB")
dbSetOrder(1)

dbSelectArea(cString)
mBrowse( 6,1,22,75,cString)

Return(Nil)

/************************************* validacao de inclusao ****************************************************/
Function HS_A95(cAlias, nReg, nOpc)
 Local nOpcA := 0
 
 Private cDelFunc := "HS_VEA95()"

 If nOpc == 3
  nOpcA := axInclui("GSB",, 3,,,, "HS_VIA95()") 
 ElseIf nOpc == 4
  nOpcA := axAltera("GSB", nReg, nOpc,,,,,"HS_VAA95()")
 ElseIf nOpc == 5
  nOpcA := axDeleta("GSB", nReg, nOpc)
 EndIf                            
 
Return(nOpcA)

/*************************************  validacao de alteracao ****************************************************/
Function HS_VAA95()                          

 Local lRet := .T. 
 dbSelectArea("GSD")
 dbSetOrder(1)
 If DBSeek(xFilial("GSD") + M->GSB_CODEND)
  IF GSD->GSD_STATUS == "1"
   HS_MsgInf(STR0030, STR0010, "AlteraÁ„o n„o permitida")//"Endereco Ocupado...Operacao cancelada."###"Atencao"###
   lRet := .F.
  Else
   RecLock("GSD", .F.)             
   GSD->GSD_STATUS := "1"   // Na Alteracao do (Prontuario X Endereco) O status do Enderecamento sera Ocupado 
   MsUnLock()                 

   If !DBSeek(xFilial("GSB") + GSB->GSB_CODEND)
    If DBSeek(xFilial("GSD") + GSB->GSB_CODEND)
     RecLock("GSD", .F.)             
     GSD->GSD_STATUS := "0"   // Na Alteracao do (Prontuario x Endereco) O status do enderecamento sera Livre qdo nao estiver sendo usado
                              // por nenhum outro (Prontuario x Endereco)  
     MsUnLock()                 
    EndIf
   EndIf
  EndIf
 EndIf
Return( lRet )  


/*************************************  validacao de inclusao  ****************************************************/
Function HS_VIA95()
 Local lRet := .T., cAliasOld := Alias() 
 
 dbSelectArea("GSD")
 dbSetOrder(1)
 If DBSeek(xFilial("GSD") + M->GSB_CODEND )

  DbSelectArea(cAliasOld)

  IF GSD->GSD_STATUS == "1"
   HS_MsgInf(STR0030, STR0010, STR0031)//"Endereco Ocupado...Operacao cancelada."###"Atencao"###"Inclus„o n„o Permitida"
   lRet := .F.
  Else
   If DBSeek(xFilial("GSB") + M->GSB_REGGER + M->GSB_CODEND)
    HS_MsgInf(STR0011, STR0010, STR0031) //"Relacionamento Prontuario x Endereco ja existente..."###"Atencao"###"Inclus„o n„o Permitida"
    lRet := .F.
   Else
    dbSelectArea("GSD")
    dbSetOrder(1)    
    RecLock("GSD", .F.)             
    GSD->GSD_STATUS := "1"   // Na Inclusao do (prontuarioxendereco) O status do endereco sera ocupado p/(multi-prontuario/pasta/terminacao)
    MsUnLock()                 
    DbSelectArea(cAliasOld)
   EndIf
  EndIf
 EndIf 
Return( lRet )  

/**************************************   validacao de exclusao   **********************************************/
Function HS_VEA95()
 Local lRet := .T., cAliasOld := Alias()
 
 dbSelectArea("GSA")
 dbSetOrder(3)
 
 If DBSeek(xFilial("GSA") + " " + GSB->GSB_REGGER + GSB->GSB_CODEND ) .Or.;
  DBSeek(xFilial("GSA") + "0" + GSB->GSB_REGGER + GSB->GSB_CODEND ) .Or.;
  DBSeek(xFilial("GSA") + "1" + GSB->GSB_REGGER + GSB->GSB_CODEND ) .Or.;
  DBSeek(xFilial("GSA") + "2" + GSB->GSB_REGGER + GSB->GSB_CODEND )
  HS_MsgInf(STR0009, STR0010, STR0032) //"Existe movimentacao para este relacionamento. Nao pode excluir."###"Atencao""Exclus„o n„o Permitida"
  lRet := .F.
 EndIf  

 If lRet
  dbSelectArea("GSD")
  dbSetOrder(1)
  If DBSeek(xFilial("GSD") + GSB->GSB_CODEND )
   RecLock("GSD", .F.)             
   GSD->GSD_STATUS := "0"      
   MsUnLock()                   
  EndIf 
  DbSelectArea(cAliasOld)
 EndIf
  
Return( lRet )
/************************************ GERA  ENDERECO PARA OS PRONTUARIOS ******************************************/
Function HS_GerEnd(cAlias, nReg, nOpc) 

 Local nGDOpc   := GD_INSERT + GD_UPDATE + GD_DELETE
 Local cCodPac  := ""
 Local cListB   := " "
 Local cArqOld  := ""
 Local nOpcA    := 0
 Local aSize    := {}
 Local aObjects := {}
 Local cCampo   := Space(100), oCbx, aCbx := {}, aSix := {}, cOrd := "", oBigGet
 Private oEnder, oDescri
 Private cCodEnd  := CriaVar("GSD_CODEND")
 Private cDesEnd  := SPACE(LEN(GSD->GSD_DESEND)) 
 Private aCodEnd  := HS_CfgSx3("GSB_CODEND")
 Private cEndTip  := "", cEndCod := ""

 Processa({||FS_MontMat()})
 
 If EMPTY(aCGSB)
 	HS_MsgInf(STR0012, STR0010, STR0033)  //"Nao encontrou Prontuarios sem Endereco..."###"Atencao"###"GeraÁ„o de EndereÁo para os Prontuarios"
  Return(Nil)
 EndIf      
 
 //Preenche a chave da pesquisa no Combo
 aAdd(aSix, {STR0014, "1"}) //"Prontuario"
 aAdd(aCbx, STR0014) //"Prontuario"

 aSize    := MsAdvSize(.T.) 
 AAdd( aObjects, { 100, 015, .T., .T., .T. } ) 
 AAdd( aObjects, { 100, 072, .T., .T. } )	
 AAdd( aObjects, { 100, 013, .T., .T., .T. } )	
 aInfo    := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
 aPObjs    := MsObjSize( aInfo, aObjects, .T. )
 
 DEFINE MSDIALOG oDlg FROM 0,0 TO 400,945 PIXEL TITLE STR0013 //"GERACAO DE ENDERECOS" 
  oPEnd	:=	tPanel():New(aPObjs[1, 1], aPObjs[1, 2],, oDlg,,,,,, aPObjs[1, 3], aPObjs[1, 4])
  oPEnd:Align := CONTROL_ALIGN_TOP
  oSay1        := tSay():New(23,10,{|| STR0020 },oDlg,,,,,,.T.,,,130,10)  //"Escolha um Endereco para a Selecao ..: "
  oSay0        := tSay():New(36,43,{|| STR0021 },oDlg,,,,,,.T.,,,130,10)  //"Descricao do Endereco ..: "
  @ 020, 110 MsGet oEnder VAR cCodEnd VALID FS_VldEnd(cCodEnd, @cDesEnd) F3 aCodEnd[SX3->(FieldPos("X3_F3"))] Picture aCodEnd[SX3->(FieldPos("X3_PICTURE"))] OF oDlg Pixel
	 @ 035, 110 MsGet oDescri VAR cDesEnd OF oDlg Pixel
		oDescri:lReadOnly := .T.

  @ aPObjs[2,1]+40,aPObjs[2,2] LISTBOX oListB VAR cListB FIELDS HEADER " ",STR0014,STR0015,STR0016,STR0017; //"Prontuario"###"Paciente"###"Endereco"###"Descricao"
   SIZE 505,245  OF oDlg PIXEL ON DBLCLICK(FS_Marc(oListB, aCGSB))
  oListB:SetArray( aCGSB )                                    
  oListB:bLine := {|| { IIf( !aCGSB[oListB:nAt, 1], oNo, oTik),aCGSB[oListB:nAt, 2], aCGSB[oListB:nAt, 3], aCGSB[oListB:nAt, 4], aCGSB[oListB:nAt, 5]/*, aCGSB[oListB:nAt, 6], aCGSB[oListB:nAt, 7], aCGSB[oListB:nAt, 8]*/}}
  olistB:Align := CONTROL_ALIGN_ALLCLIENT
  oMarcaT      := { {"checked", {|| FS_Mtodos(oListB,aCGSB) }, STR0018, STR0019} }  //"Marca/Desmarca Todos ou Inverte selecao"###"Selecao"
  
  oPPesq	:=	tPanel():New(aPObjs[3, 1], aPObjs[3, 2],, oDlg,,,,,, aPObjs[3, 3], aPObjs[3, 4])
  oPPesq:Align := CONTROL_ALIGN_BOTTOM
  
  @ 002, 000 COMBOBOX oCBX VAR cOrd ITEMS aCbx SIZE 206,3 PIXEL OF oPPesq
  @ 014, 000 MSGET oBigGet VAR cCampo SIZE 206,8 PIXEL OF oPPesq
  DEFINE SBUTTON FROM 002, 210 TYPE 1 OF oPPesq ENABLE ACTION (FS_SeekItem("GBH", cCampo, oCbx, aSix))
  
 ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {|| nOpcA := 1, oDlg:End()  }, {|| nOpcA := 0, oDlg:End() },,oMarcaT)

 If nOpcA == 1
  Begin Transaction 
  Processa( {||  FS_GraEnd() } )
  End Transaction
 EndIf

Return(Nil)       
/************************************ GERA  ENDERECO PARA OS MULTI-PRONTUARIOS ************************************/
Function HS_GerMul(cAlias, nReg, nOpc) 

 Local nGDOpc   := GD_INSERT + GD_UPDATE + GD_DELETE
 Local cCodPac  := ""
 Local cListB   := " "
 Local cArqOld  := ""
 Local nOpcA    := 0
 Local aSize    := {}
 Local aObjects := {}
 Local cCampo   := Space(100), oCbx, aCbx := {}, aSix := {}, cOrd := "", oBigGet
 Private oEnder, oDescri
 Private cCodEnd  := CriaVar("GSD_CODEND")
 Private cDesEnd  := SPACE(LEN(GSD->GSD_DESEND)) 
 Private aCodEnd  := HS_CfgSx3("GSB_CODEND")
 Private cEndTip  := "", cEndCod := ""
 
 GeraSX1( cPerg )
 If !Pergunte(cPerg,.T.)
 	return( Nil )
 EndIf         

 Processa({||FS_MontMul()})
 
 If EMPTY(aCGSB)
 	HS_MsgInf(STR0034, STR0010, STR0035)  //"Nao encontrou Prontuarios sem Endereco..."###"Atencao"###"GeraÁ„o de EndereÁo para os Multi-prontuarios"
  Return(Nil)
 EndIf      
 
 //Preenche a chave da pesquisa no Combo
 aAdd(aSix, {STR0014, "1"}) //"Prontuario"
 aAdd(aCbx, STR0014) //"Prontuario"

 aSize    := MsAdvSize(.T.) 
 AAdd( aObjects, { 100, 015, .T., .T., .T. } ) 
 AAdd( aObjects, { 100, 070, .T., .T. } )	
 AAdd( aObjects, { 100, 015, .T., .T., .T. } )	
 aInfo    := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
 aPObjs    := MsObjSize( aInfo, aObjects, .T. )

 cGsDCtrl := "0" //Filtra os enderecos multi-prontuarios Ativos
 cGsDTipo := STR(MV_PAR05,1,0) // Filtra enderecos ambulatorio , PA, Internacao
 
 DEFINE MSDIALOG oDlg FROM 0,0 TO 400,945 PIXEL TITLE "GERACAO DE ENDERECOS MULTI-PRONTUARIOS"
  oPEnd	:=	tPanel():New(aPObjs[1, 1], aPObjs[1, 2],, oDlg,,,,,, aPObjs[1, 3], aPObjs[1, 4])
  oPEnd:Align := CONTROL_ALIGN_TOP
  oSay1        := tSay():New(23,10,{|| "Escolha um Endereco Multi-Prontuario: " },oDlg,,,,,,.T.,,,130,10)  
  oSay0        := tSay():New(36,43,{|| STR0021 },oDlg,,,,,,.T.,,,130,10)  //"Descricao do Endereco ..: "
  @ 020, 110 MsGet oEnder VAR cCodEnd VALID FS_VldEnd(cCodEnd, @cDesEnd) F3 aCodEnd[SX3->(FieldPos("X3_F3"))] Picture aCodEnd[SX3->(FieldPos("X3_PICTURE"))] OF oDlg Pixel
	 @ 035, 110 MsGet oDescri VAR cDesEnd OF oDlg Pixel
		oDescri:lReadOnly := .T.

  @ aPObjs[2,1]+40,aPObjs[2,2] LISTBOX oListB VAR cListB FIELDS HEADER " ",STR0014,STR0015,STR0016,STR0017; //"Prontuario"###"Paciente"###"Endereco"###"Descricao"
   SIZE 505,245  OF oDlg PIXEL ON DBLCLICK(FS_Marc(oListB, aCGSB))
  oListB:SetArray( aCGSB )                                    
  oListB:bLine := {|| { IIf( !aCGSB[oListB:nAt, 1], oNo, oTik),aCGSB[oListB:nAt, 2], aCGSB[oListB:nAt, 3], aCGSB[oListB:nAt, 4], aCGSB[oListB:nAt, 5]/*, aCGSB[oListB:nAt, 6], aCGSB[oListB:nAt, 7], aCGSB[oListB:nAt, 8]*/}}
  olistB:Align := CONTROL_ALIGN_ALLCLIENT
  oMarcaT      := { {"checked", {|| FS_Mtodos(oListB,aCGSB) }, STR0018, STR0019} }  //"Marca/Desmarca Todos ou Inverte selecao"###"Selecao"
  
  oPPesq	:=	tPanel():New(aPObjs[3, 1], aPObjs[3, 2],, oDlg,,,,,, aPObjs[3, 3], aPObjs[3, 4])
  oPPesq:Align := CONTROL_ALIGN_BOTTOM

 ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {|| nOpcA := 1, oDlg:End()  }, {|| nOpcA := 0, oDlg:End() },,oMarcaT)

 If nOpcA == 1
  Begin Transaction 
  Processa( {||  FS_GraEnd() } )
  End Transaction
 EndIf
 
 cGsDCtrl := ""
 cGsDTipo := ""
 
Return(Nil)      
/*************************************** SELECIONA PACIENTES SEM ENDERECOS  ***************************************/
Static Function FS_MontMat()
 Local bWhile    := {||!Eof()}     
 Local bAdiciona :={||IncProc(STR0022+(cAliasA95)->GBH_CODPAC),   AADD(aCGSB,{ .F.,(cAliasA95)->GBH_CODPAC ,(cAliasA95)->GBH_NOME ,"",""} ),   DbSkip() } //"Prontuario No. => "
 aCGSB     := {}
 	#IFDEF TOP

  If TcSrvType() != "AS/400" 
   cQuery := "SELECT "
	  cQuery += "GBH.GBH_CODPAC GBH_CODPAC, "
	  cQuery += "GBH.GBH_NOME GBH_NOME "
	  cQuery += "FROM "+RetSqlName("GBH") + " GBH " 
	  cQuery += "WHERE "
	  cQuery += "GBH.GBH_FILIAL =  '" + xFilial( "GBH" ) + "' AND "
   cQuery += "GBH.D_E_L_E_T_ <> '*' "
   cQuery += "AND NOT EXISTS "
   cQuery += "(SELECT GSB_REGGER FROM " + RetSqlName("GSB") + " WHERE GSB_FILIAL = '" + xFilial("GSB") + "'"
   cQuery += " AND GBH_CODPAC = GSB_REGGER)" 
   cQuery += "ORDER BY GBH_NOME"
   cQuery := ChangeQuery(cQuery)
	  dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasA95,.F.,.F.)
	  DbSelectArea(cAliasA95)
   ProcRegua(500)
   dBGotop()
   While (cAliasA95)->(Eval(bWhile))

    Eval(bAdiciona)

   EndDo
   DbSelectArea(cAliasA95)
 	 dbCloseArea()
  EndIf 
	#ENDIF

 dbSelectArea("GSB")
 dbSetOrder(1)

Return(Nil)
/*************************************** SELECIONA PACIENTES SEM ENDERECOS  ***************************************/
Static Function FS_MontMul()
 Local bWhile    := {||!Eof()}     
 Local bAdiciona :={||IncProc(STR0022+(cAlias95A)->GCY_REGGER),   AADD(aCGSB,{ .F.,(cAlias95A)->GCY_REGGER ,(cAlias95A)->GCY_NOME ,"",""} ),   DbSkip() } //"Prontuario No. => "
 aCGSB     := {}
 	#IFDEF TOP

  If TcSrvType() != "AS/400" 
   cQuery := "SELECT DISTINCT "
	  cQuery += "GCY.GCY_FILIAL, GCY.GCY_REGGER GCY_REGGER, "
	  cQuery += "GCY.GCY_NOME GCY_NOME "
	  cQuery += "FROM "+RetSqlName("GCY") + " GCY " 
	  cQuery += "WHERE "
	  cQuery += "GCY.GCY_FILIAL =  '" + xFilial( "GCY" ) + "' AND "
   cQuery += "GCY.D_E_L_E_T_ <> '*' "
   cQuery += "AND NOT EXISTS "
   cQuery += "(SELECT GSB_REGGER FROM " + RetSqlName("GSB") + " WHERE GSB_FILIAL = '" + xFilial("GSB") + "'"
   cQuery += " AND GCY_REGGER = GSB_REGGER)" 

   If !Empty(MV_PAR01) .AND. !Empty(MV_PAR02)
    cQuery += " AND GCY.GCY_DATATE BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02) + "'"
	  EndIf
   If !Empty(MV_PAR03)
    cQuery += " AND GCY.GCY_LOCATE = '" + MV_PAR03 + "'"
	 	EndIf
	 	If !Empty(MV_PAR04)
    cQuery += " AND GCY.GCY_CODCRM = '" + MV_PAR04 + "'"
	 	EndIf
   If MV_PAR05 == 1
 	  cQuery += " AND GCY.GCY_ATENDI = '1'"
 	 ElseIf MV_PAR05 == 2
 	  cQuery += " AND GCY.GCY_ATENDI = '2'"
   ElseIf MV_PAR05 == 3
 	  cQuery += " AND GCY.GCY_ATENDI = '0'"
   EndIf

   cQuery += " ORDER BY GCY_FILIAL, GCY_NOME"
   cQuery := ChangeQuery(cQuery)
	  dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias95A,.F.,.F.)
	  DbSelectArea(cAlias95A)
   ProcRegua(1000)
   dBGotop()
   While (cAlias95A)->(Eval(bWhile))

    Eval(bAdiciona)

   EndDo
   DbSelectArea(cAlias95A)
 	 dbCloseArea()
  EndIf 
	#ENDIF

 dbSelectArea("GSB")
 dbSetOrder(1)

Return(Nil)
/*******************************************  MARCA LINHAS NO BROWSE  *********************************************/
Static Function FS_Marc(oListB, aCGSB)
 Local bMarque := {||aCGSB[oListB:nAt, 1] := !aCGSB[oListB:nAt, 1], oListB:Refresh()}
 
 If cEndCod <> aCGSB[oListB:nAt, 2]
  If !FS_CheckE(oListB, aCGSB)
   Return(Nil)
  EndIf
 EndIf
 
 If Len(aCGSB) > 0
  If !Empty(aCGSB[oListB:nAt,2])
   Eval ( bMarque )
   cEndCod := aCGSB[oListB:nAt, 2]
  EndIf 
 EndIf 

Return(Nil) 
/********************************************* MARCA TODOS NO BROWSE  ********************************************/
Static Function FS_Mtodos(oListB,aCGSB)
 Local nCtaMarca, bMarque:={|| oListB:nAt := nCtaMarca, aCGSB[oListB:nAt, 1] := !aCGSB[oListB:nAt, 1]}, bRestObj:={||oListB:Refresh(),oListB:nAt := 1}
 
 If Empty(cEndTip)
  HS_MsgInf("Endereco Nao selecionado...", "Atencao...", "Selecao" ) 
  Return(Nil)
 Else
  If cEndTip <> "0" //se nao for multi-prontuario nao pode selecionar mais de um prontuario para o mesmo endereco
   HS_MsgInf("Endereco nao pode conter mais de um prontuario...", "Atencao...", "Selecao" ) 
   Return(Nil)
  EndIf
 EndIf
 
 For nCtaMarca := 1 to Len(aCGSB)
  Eval ( bMarque )  
 Next
 Eval ( bRestObj)
Return(Nil)  
/********************************************* MARCA TODOS NO BROWSE  ********************************************/
Static Function FS_CheckE(oListB,aCGSB)
 Local nCtaMarca :=0 , nCtaFor:= 1, lRet := .T.

 If cEndTip == "0" //se for multi-prontuario pode selecionar mais de um prontuario para o mesmo endereco
  Return(lRet)
 EndIf

 For nCtaFor := 1 to Len(aCGSB)
  If aCGSB[nCtaFor, 1]  
   nCtaMarca++
  EndIf
 Next
 If nCtaMarca >= 1
  lRet :=.F.
  HS_MsgInf("Endereco nao pode conter mais de um prontuario...", "Atencao...", "Selecao" ) 
 EndIf 
Return(lRet)  
/******************************************* SELECIONA O ENDERECO PARA INCLUSAO  **********************************/
Static Function FS_VldEnd(cCodigo, cDescEnd)
Local lRet := .T.
Local aArea := GetArea()

 If Empty(cCodigo)
 	HS_MsgInf(STR0027, STR0028, STR0019) //"Codigo do Endereco Invalido"###"Atencao..."###"Selecao"
 	RestArea(aArea)
 	Return(.F.)
 EndIf 	

 cDescEnd := POSICIONE("GSD", 1, XFilial("GSD") + cCodigo, "GSD_DESEND")
 cEndTip  := GSD->GSD_ENDTIP

 If Empty(cDescEnd)
  HS_MsgInf(STR0029, STR0028, STR0019) //"Codigo do Endereco Nao Encontrado"###"Atencao..."###"Selecao"
  lRet := .F. 
 EndIf

 If lRet
  oEnder:Disable()
 EndIf 

Return(lRet)              

/******************************************** GRAVA AS SELECOES DE PACIENTES COM ENDERECO *************************/
Static Function FS_GraEnd()
 Local nCtafor := 1
 If !Empty(cCodEnd)
  If Len(aCGSB) > 0

   dbSelectArea("GSB")
   dbSetOrder(1)
   ProcRegua(Len(aCGSB))

   For nCtaFor := 1 to Len(aCGSB)

    If aCGSB[nCtaFor,1]  
    
     DbSelectArea("GSD")
     DbSetOrder(1)
     If DbSeek(xFilial("GSD") + cCodEnd )

      If GSD->GSD_STATUS == "0"
       RecLock("GSD", .F.)             
       If Empty(GSD->GSD_TIPEND)
        //GSD->GSD_TIPEND := IIF(GCS->GCS_TIPLOC=="0","3",IIF(GCS->GCS_TIPLOC=="1","1",IIF(GCS->GCS_TIPLOC=="2","2","")))
       EndIf 
       If cEndTip == "2"
        GSD->GSD_TERMIN := SUBS(aCGSB[nCtaFor,2],6,1)
       EndIf
       GSD->GSD_STATUS := "1"  
       MsUnLock()     
    
       dbSelectArea("GSB")
       dbSetOrder(1)    
       If !DBSeek(xFilial("GSB") + aCGSB[nCtaFor,2] + cCodEnd )
        IncProc("Prontuario => "+aCGSB[nCtaFor,2] )
        RecLock("GSB", .T.)             
        GSB->GSB_REGGER := aCGSB[nCtaFor,2]
        GSB->GSB_NOMPAC := POSICIONE("GBH", 1, XFilial("GBH") + aCGSB[nCtaFor,2], "GBH_NOME")
        GSB->GSB_CODEND := cCodEnd  
        GSB->GSB_DESEND := cDesEnd   
        GSB->GSB_LOGARQ := HS_LOGARQ()
        GSB->GSB_EATIVO := "0"      
        MsUnLock()
       EndIf 
      EndIf
     EndIf
    EndIf
   Next
  EndIf
 Else
 	HS_MsgInf(STR0023, STR0010, STR0036)  //"NAO Foi Escolhido Endereco...Operacao cancelada."###"Atencao"###"SeleÁ„o de Paciente(s)"
 EndIf

Return(Nil)        
/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±      chama etiqueta do SPP                                              ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
FUNCTION HS_ETQSAME()
 Local cNomeEtq := ALLTRIM(GETMV("MV_ETIQSAM"))
 IF !Empty(cNomeEtq)
  /* 1o. parametro nome da etiqueta*/
  /* 2o. parametro matriz com: 1=qtde de cada etiq. parametro pergunta de/ate */
  HSPAHR71(cNomeEtq,{1,GSB->GSB_REGGER,GSB->GSB_REGGER} )
 Else 
  HS_MsgInf(STR0026, STR0010, STR0037)   //"O nome da etiqueta NAO esta informado no parametro MV_ETIQSAM...Operacao cancelada."###"Atencao"###"Chama etiqueta do SPP"
 EndIf
Return(Nil)
/********************************************************************************************************/
Static Function FS_SeekItem(cAlias, cCampo, oCbx, aSix)
 Local cAliasOld := Alias(), nPos := 0

 DbSelectArea(cAlias)
 DbSetOrder(Val(aSix[oCbx:nAt][2]))
 DbSeek(xFilial(cAlias) + RTrim(cCampo))
 
 nPos := aScan(oListB:aArray, {| aVet | aVet[2] == GBH->GBH_CODPAC})
 
 oListB:nAt := IIf(nPos > 0, nPos, oListB:nAt)
 If nPos > 0 
  FS_Marc(oListB, aCGSB)
 EndIf 
 oListB:Refresh()      
 
 DbSelectArea(cAliasOld)

Return(.T.)  

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± FUNCAO GERASX1() PADRAO    AUTOR: MARCELO JOSE        DATA: 16/01/2006  ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function GeraSX1(cPerg) 
Local aHelpPor := {}
Local aHelpSpa := {}
Local aHelpEng := {}
Local aPergs   := {}
Local _sAlias := Alias()

DbSelectArea("SX1")
If MsSeek(cPerg) // Se encontrar a pergunta retorna, pois ja foi criada.
	DbSelectArea(_sAlias)
	Return
Endif

aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
AADD(aHelpPor,"DATA do Atendimento inicial       ")
AADD(aHelpSpa,"                                  ")
AADD(aHelpEng,"                                  ")
AADD(aPergs,{"Data de","Data de","Data de","mv_ch1","D",08,0,1,"G","","mv_par01","","","","","","",;
"","","","","","","","","","","","","","","","","","","","N","","",;
 aHelpPor,aHelpEng,aHelpSpa})

aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
AADD(aHelpPor,"DATA do Atendimento Final         ")
AADD(aHelpSpa,"                                  ")
AADD(aHelpEng,"                                  ")
AADD(aPergs,{"Data ate","Data ate","Data ate","mv_ch2","D",08,0,1,"G","","mv_par02","","","","","","",;
"","","","","","","","","","","","","","","","","","","","N","","",;
 aHelpPor,aHelpEng,aHelpSpa})

aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
AADD(aHelpPor,"Setor de Atendimento              ")
AADD(aHelpSpa,"                                  ")
AADD(aHelpEng,"                                  ")
AADD(aPergs,{"Setor","Setor","Setor","mv_ch3","C",02,0,1,"G","","mv_par03","","","","","","",;
"","","","","","","","","","","","","","","","","","","GCS","N","","",;
 aHelpPor,aHelpEng,aHelpSpa})

aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
AADD(aHelpPor,"Medico do Atendimento             ")
AADD(aHelpSpa,"                                  ")
AADD(aHelpEng,"                                  ")
AADD(aPergs,{"Medico","Medico","Medico","mv_ch4","C",06,0,1,"G","","mv_par04","","","","","","",;
"","","","","","","","","","","","","","","","","","","MED","N","","",;
 aHelpPor,aHelpEng,aHelpSpa})

aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
AADD(aHelpPor,"Tipo de Endereco                  ")
AADD(aHelpSpa,"                                  ")
AADD(aHelpEng,"                                  ")
AADD(aPergs,{"Tipo Ender","Tipo Ender","Tipo Ender","mv_ch5","C",01,0,1,"C","","mv_par05","Ambulatorio","","","","","Pronto atendimento",;
"","","","","Internacao","","","","","","","","","","","","","","MED","N","","",;
 aHelpPor,aHelpEng,aHelpSpa})

AjustaSx1(cPerg, aPergs)
DbSelectArea(_sAlias)
Return (nil)
