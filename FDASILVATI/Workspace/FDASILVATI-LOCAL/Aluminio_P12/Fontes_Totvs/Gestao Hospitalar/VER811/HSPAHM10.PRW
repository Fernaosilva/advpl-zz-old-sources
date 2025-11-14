#INCLUDE "HSPAHM10.ch"
#include "protheus.CH"
#include "colors.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHM10  º Autor ³ Manoel             º Data ³  17/04/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Devolucoes (Armazem)		                                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAHM10()                        
 Local _ni := 0
 Private bCampo   := { |nCPO| Field(nCPO) }
 Define  FONT oFont NAME "Arial" BOLD
 nReg := 0
 aGets := {}  // matriz que contem os campos que vao receber digitacao na enchoice
 aTela := {}  // matriz que contem os campos que vao aparecer na enchoice
 SetPrvt("wVar")
 Private aTELA[0][0],aGETS[0], oCodBar
 Private AHEADER := {}, ACOLS := {}
 cSavI := 0
 SetPrvt("AROTINA,CCADASTRO,CALIAS")
 SetPrvt("NOPCE,NOPCG,NUSADO")
 SetPrvt("CTITULO,CALIASENCHOICE,CLINOK,CTUDOK,CFIELDOK")
 SetPrvt("NREG,NOPC")
   
 cIDMaq := HS_NUMID(2, "C:\") // Retorna o Numero de Serie do Volume do Drive C
 If cIdMaq == "ERRO"
  Return(Nil)
 EndIf 

 nOpcE  := 4
 nOpcG  := 4
 Inclui := .f.
 Altera := .t.
 
 aRotina := {{"", '', 0, 1},;    && Pesquisar
             {"", '', 0, 2},;    && Visualizar
             {"", '', 0, 3},;    && Incluir
             {"", '', 0, 4, 2},; && Alterar
             {"", '', 0, 5, 1} } && Excluir

 aCols     := {}
 aHeader   := {}
 nUsado    :=0
 aVoltaCpo := {}
 DbSelectArea("SX3")
 DbSetOrder(1)
 DbSeek("GBD")
 While !Eof().and.(x3_arquivo=="GBD")
  If Alltrim(X3_Campo) == "GBD_NUMDEV"
   Inclui := .t.
  Else
   Inclui := .f.
  Endif
  wVar := "M->"+x3_campo
  &wVar:= CriaVar(x3_campo) // executa x3_relacao
	
  DbSkip()
 End

 Inclui := .f.
 Altera := .t.

 nUsado   :=0
 dbSelectArea("SX3")
 dbSeek("GBE")
 While !Eof().And.(x3_arquivo=="GBE")
  If Alltrim(x3_campo) $ "GBE_PRODEV#GBE_DESPRO#GBE_QTDDEV#GBE_SEQDES"
   nUsado:=nUsado+1
   aAdd(aHeader, {TRIM(X3Titulo()), x3_campo, x3_picture,;
		          x3_tamanho, x3_decimal,x3_valid,;
		          x3_usado, x3_tipo, x3_arquivo, x3_context, x3_Relacao, x3_reserv } )
   wVar := "M->"+x3_campo
   &wVar:= CriaVar(x3_campo) // executa x3_relacao
  Endif
	
  DbSkip()
 Enddo
 
 nGbe_ProDev := aScan(aHeader, {| aVet | aVet[2] == "GBE_PRODEV"})
 nGbe_DesPro := aScan(aHeader, {| aVet | aVet[2] == "GBE_DESPRO"})
 nGbe_QtdDev := aScan(aHeader, {| aVet | aVet[2] == "GBE_QTDDEV"})
 nGbe_SeqDes := aScan(aHeader, {| aVet | aVet[2] == "GBE_SEQDES"})
                   
 aCols := {Array(nUsado + 1)}
 aCols[01, nUsado + 1] := .F.
 For _ni := 1 to nUsado
  If !aHeader[_ni,2] == "GBE_DESPRO"
   aCols[01, _ni] := CriaVar(aHeader[_ni, 02])
  Endif   
 Next

 cAlmCtl := GetMv("MV_ALMCTL") // Codigo do Almoxarifado Central do Hospital

 If Len(aHeader) > 0
  cTitulo       := OemToAnsi(STR0001) //"Devolucoes (Almoxarifado)"
  cAliasEnchoice:= "GBD"
  cAliasGetd    := "GBE"
  cAlias        := "GBE"
  cLinOk        := "AllwaysTrue()"
  cTudOk        := "AllwaysTrue()"
  cFieldOk      := "AllwaysTrue()"
  M->GBD_CODBAR := Space(40)
  M->GBD_DATSOL := dDataBase
  M->GBD_REGATE := Space(06)
  M->GBD_NOMPAC := Space(35)
  M->GBD_CODCCU := Space(09)
  M->GBD_DESCCU := Space(30)
  M->GBD_ALMORI := Space(02)
  M->GBD_DESALM := Space(30)
  M->GBD_QTDADE := 1
  M->GBD_DSPBER := STR0002 //"0=Não"
  M->GBD_DSPCIR := STR0002 //"0=Não"
  aDspBer       := {STR0002,STR0003} //"0=Não"###"1=Sim"
  aDspCir       := {STR0002,STR0003} //"0=Não"###"1=Sim"
	
  aLbx          := {{.f.,"","",0,0}}
  nOpcaP := 0
	
  DEFINE MSDIALOG oDlg TITLE cTitulo From 9,0 to 42,80	of oMainWnd
   @ 015,008 Say OemToAnsi(STR0004) SIZE 60,0  PIXEL COLOR CLR_BLUE OF oDlg  //"Nro Devolucao"
   @ 015,065 MSGet o01 var M->GBD_NUMDEV Picture "@!" SIZE  29,9 PIXEL COLOR CLR_BLACK OF oDlg when .f.
	
   @ 029,008 Say OemToAnsi(STR0005) SIZE 60,0  PIXEL COLOR CLR_BLUE OF oDlg //"Almoxarifado"
   @ 029,065 MSGet o03 var M->GBD_ALMORI Picture "@!" Valid HS_Valid(1) F3 "AL" SIZE  29,9 PIXEL COLOR CLR_BLACK OF oDlg
   @ 029,106 MSGet o04 var M->GBD_DESALM Picture "@!" SIZE  160,9 PIXEL COLOR CLR_BLACK OF oDlg when .f.

   @ 043,008 Say OemToAnsi(STR0007) SIZE 60,0  PIXEL COLOR CLR_BLUE OF oDlg //"Nro Atendimento"
   @ 043,065 MSGet o01 var M->GBD_REGATE Picture "@!" F3 "ZVR" Valid HS_Valid(2) SIZE  29,9 PIXEL COLOR CLR_BLACK OF oDlg
   @ 043,106 MSGet o01 var M->GBD_NOMPAC Picture "@!" SIZE  155,9 PIXEL COLOR CLR_BLACK OF oDlg when .f.
	
   @ 058,008 Say OemToAnsi(STR0006) SIZE 60,0  PIXEL COLOR CLR_BLUE OF oDlg //"Centro de Custo"
   @ 058,065 MSGet o01 var M->GBD_CODCCU Picture "@!" When .F. Valid HS_Valid(5) F3 "CTT" SIZE  29,9 PIXEL COLOR CLR_BLACK OF oDlg
   @ 058,106 MSGet o01 var M->GBD_DESCCU Picture "@!" SIZE  155,9 PIXEL COLOR CLR_BLACK OF oDlg when .f.
	
   @ 072,008 Say OemToAnsi(STR0008) SIZE 60,0  PIXEL COLOR CLR_BLUE OF oDlg FONT oFont //"Despesa de Bercario"
   @ 072,067 MSCOMBOBOX o05 VAR M->GBD_DSPBER SIZE 29,50 COLOR CLR_BLACK ITEMS aDspBer OF oDlg PIXEL
	
   @ 072,106 Say OemToAnsi(STR0009) SIZE 60,0  PIXEL COLOR CLR_BLUE OF oDlg FONT oFont //"Despesa Cirurgica"
   @ 072,159 MSCOMBOBOX o06 VAR M->GBD_DSPCIR SIZE 29,50 COLOR CLR_BLACK ITEMS aDspCir OF oDlg PIXEL
	
   @ 086,008 Say OemToAnsi(STR0010) SIZE 60,0  PIXEL COLOR CLR_BLUE OF oDlg //"Data da Solicitacao"
   @ 086,065 MSGet o01 var M->GBD_DATSOL Picture "@!" Valid HS_Valid(3) SIZE  38,9 PIXEL COLOR CLR_BLACK OF oDlg
	
   @ 100,002 TO 126,315 LABEL OemtoAnsi(STR0011) OF oDlg PIXEL //"Informe os Produtos"
	
   @ 112,004 Say OemToAnsi(STR0030) Size 62,9 OF oDlg PIXEL COLOR CLR_BLUE FONT oFont //"Quantidade"
   @ 112,053 MSGet oQtdade var M->GBD_QTDADE Picture "@E 999,999.9999" Size 43,9 OF oDlg PIXEL COLOR CLR_BLACK
   
   @ 112,100 Say OemToAnsi(STR0012) SIZE 62,9 OF oDlg PIXEL COLOR CLR_BLUE FONT oFont //"Codigo de Barras"
   @ 112,150 MSGet oCodBar var M->GBD_CODBAR Valid HS_Valid(4) SIZE 60,9 OF oDlg PIXEL COLOR CLR_BLACK
	
   oGetDados  := MsGetDados():New(127, 001, 250, 315, 002, cLinOk, cTudOk, "", .T.,,,,, cFieldOk,,,, oDlg)
   oGetDados:oBrowse:bChange := {|| HSLmpM10D()}
	
   oCodBar:SetFocus()
  ACTIVATE MSDIALOG oDlg CENTERED ON INIT (EnchoiceBar(oDlg,{|| If(oGetDados:TudoOk().And.obrigatorio(aGets,aTela),oDlg:End(),.f.),nOpcaP := 1},{|| oDlg:End() }))
 Endif

 If nOpcaP == 1
  If !(type("aCols[1," +AllTrim(Str(nGbe_ProDev)) + "]") == "U" .or. Empty(aCols[1,nGbe_ProDev]))
   GrvHSP10()               
   // Programa que Imprime Produtos Devolvidos
   HSPAHR04(GBD->GBD_NUMDEV)
  Else
   HS_MsgInf(STR0013,STR0014,STR0001) //"Não nenhum Ítem foi Devolvido! Devolucao Inválida!"###"Atenção"###"Devolucoes (Almoxarifado)"
   Return
  Endif
 EndIf
Return

//////////////////////////
Static Function GrvHSP10()
 Local i := 0, j := 0
 aColsS := {}
 If Len(aCols) > 0
  aColsS := aClone(aCols)
 Endif

 cCodTes       := ""
 aProDev       := {}
 DbSelectArea("GAK")
 For i:=1 to len(aCols)
  If !aCols[i,len(aCols[i])]
   DbSelectArea("GAK")
   If HS_SeekRet("GAK","aCols[" + AllTrim(Str(i)) + ", " + AllTrim(Str(nGbe_SeqDes)) + "]",6,.f.)
	RecLock("GAK",.F.)
	If aCols[i,nGbe_QtdDev] == GAK->GAK_QTDMAT
	 GAK->GAK_QTDMAT  := 0
	 GAK->GAK_GLOMAT  := "3"
	Else
	 GAK->GAK_QTDMAT  := GAK->GAK_QTDMAT-aCols[i,nGbe_QtdDev]
	Endif
	GAK->GAK_LOGARQ  := subs(cUsuario,7,15)+" - "+strzero(day(dDataBase),2)+"/"+Strzero(month(dDataBase),2)+"/"+str(year(dDataBase),4)+" - "+time()+"h"
	MsUnlock()
	aAdd(aProDev,{aCols[i,nGbe_ProDev],GAK->GAK_SOLICI})
	
	DbSelectArea("GAJ")
    DbSetOrder(1)
    If DbSeek(xFilial("GAJ") + PadR(AllTrim(GAK->GAK_SOLICI), Len(GAJ->GAJ_SOLICI)) + PadR(AllTrim(GAK->GAK_CODMAT), Len(GAJ->GAJ_PROSOL)))
     RecLock("GAJ", .F.)
     GAJ->GAJ_DEVPOS := GAJ->GAJ_DEVPOS + aCols[i, nGbe_QtdDev]
     MsUnLock()
    EndIf
   Endif
  Endif
 Next
 
 aCols := {}
 For j := 1 to Len(aColsS)
  If !aColsS[j,len(aColsS[j])]
   nPos := Ascan(aCols,{|x| Alltrim(x[nGbe_ProDev]) == Alltrim(aColsS[j,nGbe_ProDev])})
   If nPos > 0
    aCols[nPos,nGbe_QtdDev] := aCols[nPos,nGbe_QtdDev] + aColsS[j,nGbe_QtdDev]
   Else
	aAdd(aCols,aClone(aColsS[1]))
	aCols[Len(aCols),1] := aColsS[j,nGbe_ProDev]
	aCols[Len(aCols),2] := aColsS[j,nGbe_DesPro]
	aCols[Len(aCols),3] := aColsS[j,nGbe_QtdDev]
	aCols[Len(aCols),4] := aColsS[j,nGbe_SeqDes]
	aCols[Len(aCols),nUsado+1] := aColsS[j,nUsado+1]
   Endif
  Endif
 Next

 For i := 1 to len(aCols)
  nPos := Ascan(aProDev,{|x| AllTrim(x[nGbe_ProDev]) == Alltrim(aCols[i,nGbe_ProDev])})

  M->GBD_FLGDEV := "0" // Atendimento Total
	
  DbSelectArea("GBE")
  RecLock("GBE",.T.)
  GBE->GBE_FILIAL  := xFilial("GBE")
  GBE->GBE_NUMDEV  := M->GBD_NUMDEV
  GBE->GBE_SOLICI  := aProDev[nPos,2]//GAK->GAK_SOLICI
  GBE->GBE_SEQDES  := aCols[i,nGbe_SeqDes]
  GBE->GBE_DATSOL  := M->GBD_DATSOL
  GBE->GBE_PRODEV  := aCols[i,nGbe_ProDev]
  GBE->GBE_QTDADV  := aCols[i,nGbe_QtdDev]
  GBE->GBE_QTDDEV  := aCols[i,nGbe_QtdDev]
  GBE->GBE_LOGDEV  := subs(cUsuario,7,15)+" - "+strzero(day(dDataBase),2)+"/"+Strzero(month(dDataBase),2)+"/"+str(year(dDataBase),4)+" - "+time()+"h"
  MsUnlock()
	
  DbSelectArea("GAJ")
  DbSetOrder(1)
  DbSeek(xFilial("GAJ") + PadR(AllTrim(aProDev[nPos,2]), Len(GAJ->GAJ_SOLICI)) + PadR(AllTrim(aCols[i,nGbe_ProDev]), Len(GAJ->GAJ_PROSOL)))	
  HS_MovEst("E", aCols[i, nGbe_ProDev], aCols[i, nGbe_QtdDev], M->GBD_ALMORI, STR0015 + M->GBD_NUMDEV, M->GBD_CODCCU, "", GAJ->GAJ_NUMLOT, GAJ->GAJ_LOTECT, GAJ->GAJ_DTVALI)
 Next

 DbselectArea("GBD")
 RecLock("GBD", .T.)
 HS_GRVCPO("GBD")
 GBD->GBD_FILIAL := xFilial("GBD")
 GBD->GBD_FLGDEV := "0"
 GBD->GBD_DATDEV := dDataBase
 MsUnLock()
 ConfirmSX8()
Return(.T.)


/////////////////////////
Static Function HS_Valid(cVar)
 Local cSavAlias := alias()
 Local i := 0
 
 If cVar == 1 // Almoxarifado
  If !HS_SeekRet("SX5","'AL'+M->GBD_ALMORI",1,.f.,,,.t.) .and. !Empty(M->GBD_ALMORI)
   HS_MsgInf(STR0016,STR0014,STR0001) //"Código de Almoxarifado Inválido!"###"Atenção"###"Devolucoes (Almoxarifado)"
   DbSelectArea(cSavAlias)
   Return(.F.)
  Endif

  DBSelectArea("GC1")
  DBSetOrder(1)
  If !DBSeek(xFilial("GC1")+cIDMAQ)
   HS_MsgInf(STR0031,STR0014,STR0001) //"O Volume Serial desta Máquina não está cadastrado! Deste modo não é possível verificar os Armazens Autorizados para Solicitação!"###"Atenção"###"Devolucoes (Almoxarifado)"
   DbSelectArea(cSavAlias)
   Return(.F.)
  Else
   cArmAut := Alltrim(GC1->GC1_ARMREQ)
   If !At(M->GBD_ALMORI,cArmAut) > 0
   HS_MsgInf(STR0032,STR0014,STR0001) //"Código de Armazém não autorizado para Solicitações através desta Máquina!"###"Atenção""Devolucoes (Almoxarifado)"
	DbSelectArea(cSavAlias)
   Return(.F.)
   Endif
  Endif

  If !Empty(M->GBD_ALMORI)
   M->GBD_DESALM := SX5->X5_DESCRI
  Else
   M->GBD_DESALM := Space(55)
  Endif
 ElseIf cVar == 2 // Registro de Atendimento
  DbSelectArea("GAD")
  If !DbSeek(xFilial("GAD")+M->GBD_REGATE)
   HS_MsgInf(STR0017,STR0014,STR0001) //"Registro de Atendimento Inválido!"###"Atenção"###"Devolucoes (Almoxarifado)"
   DbSelectArea(cSavAlias)
   Return(.F.)
  Endif
	
  If GAD->GAD_DATFAT <> cTod("")
   cDatFat := Subs(Dtos(GAD->GAD_DATFAT),7,2) + "/" + Subs(Dtos(GAD->GAD_DATFAT),5,2) + "/" + Subs(Dtos(GAD->GAD_DATFAT),1,4)
   HS_MsgInf(STR0018 + cDatFat + STR0019,STR0014,STR0001) //"Esta conta foi Faturada no dia "###". Não é permitida a Devolução!"###"Atenção"###"Devolucoes (Almoxarifado)"
   DbSelectArea(cSavAlias)
   Return(.F.)
  Endif
	
  If GAD->GAD_DATFEC # cTod("")
   cDatFec := Subs(Dtos(GAD->GAD_DATFEC),7,2) + "/" + Subs(Dtos(GAD->GAD_DATFEC),5,2) + "/" + Subs(Dtos(GAD->GAD_DATFEC),1,4)
   HS_MsgInf(STR0020 + cDatFec + STR0019,STR0014,STR0001) //"Esta conta já foi Fechada no dia "###". Não é permitida a Devolução!"###"Atenção"###"Devolucoes (Almoxarifado)"
   DbSelectArea(cSavAlias)
   Return(.F.)
  Endif
		
  M->GBD_NOMPAC := GAD->GAD_NOME
  M->GBD_CODCCU := GAD->GAD_CCUINT
  M->GBD_DESCCU := HS_RDescCC(M->GBD_CODCCU)
 ElseIf cVar == 3 // Data da Solicitacao
  If M->GBD_DATSOL > date()
   HS_MsgInf(STR0021,STR0014,STR0001) //"Data Inválida para Devolução!"###"Atenção"###"Devolucoes (Almoxarifado)"
   DbSelectArea(cSavAlias)
   Return(.F.)
  Endif
	
  If !HS_SeekRet("GAI","M->GBD_REGATE+Dtos(M->GBD_DATSOL)",2,.f.)
   HS_MsgInf(STR0029,STR0014,STR0001) //"Não existe solicitação nesta data para este Paciente!""###"Atenção"###"Devolucoes (Almoxarifado)"
   DbSelectArea(cSavAlias)
   Return(.F.)
  Endif
 ElseIf cVar == 4 // Codigo de Barras do Produto
  If Empty(M->GBD_CODBAR)
   DbSelectArea(cSavAlias)
   Return(.T.)
  Endif
	
  IF SUBSTR(M->GBD_CODBAR,1,3)=="170"
   HS_MsgInf(STR0022,STR0014,STR0001) //"UCC-128: Identificador de Aplicação (AI) inválido"###"Atenção"###"Devolucoes (Almoxarifado)"
   DbSelectArea(cSavAlias)
   Return(.F.)
  ENDIF
	
  IF SUBSTR(M->GBD_CODBAR,1,3)=="010"
   M->GBD_CODBAR := SUBSTR(M->GBD_CODBAR,4,13)
  ELSE
   M->GBD_CODBAR := SUBSTR(M->GBD_CODBAR,1,13)
  ENDIF

  If !HS_SeekRet("SB1","M->GBD_CODBAR",5,.f.)
   If !HS_SeekRet("GAP","M->GBD_CODBAR",1,.f.)
    HS_MsgInf(STR0023,STR0014,STR0001) //"Não existe produto com este Código de Barras!"###"Atenção"###"Devolucoes (Almoxarifado)"
	DbSelectArea(cSavAlias)
    Return(.F.)
   Else
    DbSelectArea("SB1")
	DbSetOrder(1)
	If !DbSeek(xFilial("SB1")+GAP->GAP_CODIGO)
     HS_MsgInf(STR0023,STR0014,STR0001) //"Não existe produto com este Código de Barras!"###"Atenção"###"Devolucoes (Almoxarifado)"
     DbSelectArea(cSavAlias)
     Return(.F.)
	Endif
   Endif
  Endif
	
  HS_SeekRet("GBI","SB1->B1_COD",1,.f.)
	
  If GBI->GBI_PRODES == "0"
   HS_MsgInf(STR0024+Alltrim(SB1->B1_COD)+"-"+Alltrim(SB1->B1_DESC)+STR0025,STR0014,STR0001) //"O Produto: "###" está Desativado! Impossível Devolvê-lo!"###"Devolucoes (Almoxarifado)"
   DbSelectArea(cSavAlias)
   Return(.F.)
  Endif
	
  ///////////////////////////////////
  DbSelectArea("GAK")
  DbSetOrder(1)
	
  lAchou    := .f.
  nQtd      := 0
	
  If !DbSeek(xFilial("GAK") + M->GBD_REGATE + Substr(M->GBD_DSPCIR, 1, 1) + Dtos(M->GBD_DATSOL))
   HS_MsgInf(STR0026,STR0014,STR0001) //"Não existem ítens lançados para este Paciente nesta Data!"###"Atenção"###"Devolucoes (Almoxarifado)"
   DbSelectArea(cSavAlias)
   Return(.F.)
  Else
   While !Eof() .And. GAK->GAK_FILIAL + GAK->GAK_REGATE + GAK->GAK_FLGDCI           + Dtos(GAK->GAK_DATMAT) == ;
			          xFilial("GAK")  + M->GBD_REGATE   + Substr(M->GBD_DSPCIR,1,1) + Dtos(M->GBD_DATSOL)
	If Alltrim(GAK->GAK_CODMAT) <> Alltrim(SB1->B1_COD)
     DbSkip()
	 Loop
	Else
	 If !GAK->GAK_GLOMAT $ "0/2" .or. EMPTY(GAK->GAK_SOLICI)
	  DbSkip()
	  Loop
	 Endif
	 
	 nPos := Ascan(aCols,{|x| Alltrim(x[nGbe_ProDev]) == Alltrim(SB1->B1_COD)})
	 If nPos > 0
	  nQtdaCols := 0
	  For i = 1 to len(aCols)
	   If Alltrim(aCols[i,nGbe_ProDev]) == Alltrim(SB1->B1_COD)
	    nQtdaCols := nQtdaCols + aCols[i,nGbe_QtdDev]
	   Endif
	  Next
	  
      If (nQtdaCols+1) > GAK->GAK_QTDMAT+nQtd
	   nQtd := nQtd + GAK->GAK_QTDMAT
	   dbSkip()
	   loop
	  Endif
	 Endif
	 
     lAchou := .t.
	 exit
	Endif
   Enddo
  Endif
	
  If !lAchou
   HS_MsgInf(STR0027,STR0014,STR0001) //"Este Produto não existe como Despesa para este Paciente nesta Data ou não há mais Quantidade a ser Devolvida!"###"Atenção"###"Devolucoes (Almoxarifado)"
   DbSelectArea(cSavAlias)
   Return(.F.)
  Else
   cSeqDes := GAK->GAK_SEQDES
   nQtdade := GAK->GAK_QTDMAT
   nRecno  := recno()
  Endif
	
  nPos := Ascan(aCols,{|x| Alltrim(x[nGbe_ProDev])+x[nGbe_SeqDes] == Alltrim(SB1->B1_COD)+cSeqDes})
  If !nPos > 0
   If Alltrim(aCols[1,nGbe_ProDev]) == ""
	aCols := {}
	aCols := {Array(nUsado+1)}
	aCols[1,nGbe_ProDev] := SB1->B1_COD
	aCols[1,nGbe_DesPro] := SB1->B1_DESC
	aCols[1,nGbe_QtdDev] := M->GBD_QTDADE
	aCols[1,nGbe_SeqDes] := cSeqDes
	aCols[Len(aCols),nUsado+1]:=.F.
   Else
    aAdd(aCols,aClone(aCols[1]))
	aCols[Len(aCols),nGbe_ProDev] := SB1->B1_COD
	aCols[Len(aCols),nGbe_DesPro] := SB1->B1_DESC
	aCols[Len(aCols),nGbe_QtdDev] := M->GBD_QTDADE
	aCols[Len(aCols),nGbe_SeqDev] := cSeqDes
   Endif
  Else
   aCols[nPos,nGbe_QtdDev] := aCols[nPos,nGbe_QtdDev] + M->GBD_QTDADE
  Endif
	
  M->GBD_CODBAR := Space(17)
  oGetDados:oBrowse:Refresh()
  DbSelectArea(cSavAlias)
  Return(.F.)
 ElseIf cVar == 5 // Centro de Custo
  M->GBD_DESCCU := HS_RDescCC(M->GBD_CODCCU)
  If Empty(AllTrim(M->GBD_DESCCU))
   HS_MsgInf(STR0028,STR0014,STR0001) //"Centro de Custo Inválido!"###"Atenção"###"Devolucoes (Almoxarifado)"
   DbSelectArea(cSavAlias)
   Return(.F.)
  Endif
 Endif
Return(.T.)

//Função de Validação de Linhas da GetDados de Procedimentos
Function HSLmpM10D()
 If Empty(AllTrim(aCols[n, nGbe_ProDev]))
  aCols[n,nGbe_DesPro] := Space(45)
  M->GBE_DESPRO        := Space(45)
  oGetDados:oBrowse:Refresh()
 Endif
Return(.T.)