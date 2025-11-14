#INCLUDE "HSPAHM09.ch"
#include "protheus.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHM09  º Autor ³ José Orfeu         º      ³  26/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Confirmacao da Devolucao  (Armazem e Posto)                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAHM09()
 Local aCores := {{"GBD->GBD_FLGDEV == '0'", 'BR_VERDE'  },;
	                 {"GBD->GBD_FLGDEV == '1'", 'BR_AMARELO'},;
	                 {"GBD->GBD_FLGDEV == '2'", 'BR_VERMELHO'}}
	            					
 Private cCadastro := STR0001 //"Confirmação de devoluções"
 Private aRotina := {{OemtoAnsi(STR0002), "axPesqui" , 0, 1}, ;  //"Pesquisar"
                     {OemToAnsi(STR0003), "HS_CfmM09", 0, 2}, ;  //"Visualizar"
                   	 {OemToAnsi(STR0004), "HS_CfmM09", 0, 4}, ;  //"Confirmar" 
                   	 {OemtoAnsi(STR0015), "HS_RelM09", 0, 3}, ;  //"Reimpressao"
             	       {OemtoAnsi(STR0005), "HS_LegM09", 0, 1}}    //"Legenda"
 
 DbSelectArea("GBD")
 mBrowse(06, 01, 22, 75, "GBD",,,,,, aCores)
Return(Nil)

Function HS_CfmM09(cAliasM09, nRegM09, nOpcM09)
 Local aSize    := {}, aObjects := {}, aInfo := {}, aPObjs := {}       
 Local oEnGbd, oDlgM09, nOpcDlg := 0, aHGbe := {}, aCGbe := {}
 Local nGDOpc := 0
 Local aMLocksSb2 := {}, aMLocksSb3 := {}, nItens := 0

 Private cCusMed := GetMv("MV_CUSMED"), aRegSD3 := {}, nUGbe := 0
 Private oGDGbe, __fVMatMed := "HS_M09VGbe(M->GBE_PRODEV)"
 Private nGbeIteDev := 0, nGbeSolici := 0, nGbeIteSol := 0, nGbeQConfi := 0, nGbeQtdADv := 0, nGbeQtdDev := 0
 Private nGbeProDev := 0, nGbeSeqDes := 0
 
 If     nOpcM09 == 3 .And. GBD->GBD_FLGDEV == "2" // Confirmação de devolução // Confirmação total
  HS_MsgInf(STR0007, STR0006, STR0016) //###"A solicitação selecionada foi totalmente atendida"###"Atencao" //"Confirmacao da Devolucao"
  Return(Nil)
 EndIf 
 
 RegToMemory("GBD", aRotina[nOpcM09, 4] == 3)
              
 DbSelectArea("GBD")
 If !Empty(M->GBD_REGATE)
  DbSelectArea("GCY")
  DbSetOrder(1)
  DbSeek(xFilial("GCY") + M->GBD_REGATE)
  DbSelectArea("GBD")
  
  If GCY->GCY_TPALTA == "99"
   HS_MsgInf(STR0008, STR0006 , STR0016) //"Atendimento ja foi cancelado" //"Confirmacao da Devolucao"
   Return(.T.)
  EndIf 
 EndIf 
                         
 HS_BDados("GBE", @aHGbe, @aCGbe, @nUGbe, 1, M->GBD_NUMDEV, "GBE->GBE_NUMDEV == '" + M->GBD_NUMDEV + "'")
 
 nGbeIteDev := aScan(aHGbe, {|aVet| AllTrim(aVet[2]) == "GBE_ITEDEV"})
 nGbeSolici := aScan(aHGbe, {|aVet| AllTrim(aVet[2]) == "GBE_SOLICI"})
 nGbeIteSol := aScan(aHGbe, {|aVet| AllTrim(aVet[2]) == "GBE_ITESOL"})
 nGbeQConfi := aScan(aHGbe, {|aVet| AllTrim(aVet[2]) == "GBE_QCONFI"})
 nGbeQtdADv := aScan(aHGbe, {|aVet| AllTrim(aVet[2]) == "GBE_QTDADV"})
 nGbeQtdDev := aScan(aHGbe, {|aVet| AllTrim(aVet[2]) == "GBE_QTDDEV"})
 nGbeProDev := aScan(aHGbe, {|aVet| AllTrim(aVet[2]) == "GBE_PRODEV"})
 nGbeSeqDes := aScan(aHGbe, {|aVet| AllTrim(aVet[2]) == "GBE_SEQDES"})
 
 aSize := MsAdvSize(.T.)
 aObjects := {}	
 AAdd( aObjects, { 100, 040, .T., .T. } )	
 AAdd( aObjects, { 100, 060, .T., .T. } )	
 
 aInfo  := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
 aPObjs := MsObjSize( aInfo, aObjects, .T. )
  
 DEFINE MSDIALOG oDlgM09 TITLE cCadastro From aSize[7], 000 To aSize[6], aSize[5]	Of oMainWnd Pixel
  oEnGbd := MsMGet():New("GBD", nRegM09, nOpcM09,,,,, aPObjs[1],, 2)
  oEnGbd:oBox:align := CONTROL_ALIGN_TOP
  
  oGDGbe := MsNewGetDados():New(aPObjs[2, 1]+05, aPObjs[2, 2], aPObjs[2, 3]+10, aPObjs[2, 4], nGDOpc,,,,,, Len(aCGbe),,,,, aHGbe, aCGbe)
  oGDGbe:oBrowse:align := CONTROL_ALIGN_ALLCLIENT           	                        
 ACTIVATE MSDIALOG oDlgM09 ON INIT EnchoiceBar(oDlgM09, {|| nOpcDlg := 1, oDlgM09:End()}, ;
                                                        {|| nOpcDlg := 0, oDlgM09:End()})
 
 If nOpcDlg == 1
  aSort(oGDGbe:aCols,,, {| X, Y| X[nGbeProDev] < Y[nGbeProDev]})
                                                                            
  For nItens := 1 To Len(oGDGbe:aCols)  
   If aScan(aMLocksSb2, oGDGbe:aCols[nItens, nGbeProDev] + GAI->GAI_ALMORI) == 0
    aAdd(aMLocksSb2, oGDGbe:aCols[nItens, nGbeProDev] + GAI->GAI_ALMORI)
   EndIf
   
   If aScan(aMLocksSb3, oGDGbe:aCols[nItens, nGbeProDev]) == 0 
    aAdd(aMLocksSb3, oGDGbe:aCols[nItens, nGbeProDev])
   EndIf
  Next
   
  If MultLock("SB2", aMLocksSb2, 1) .And. MultLock("SB3", aMLocksSb3, 1)
 
   Begin Transaction
    If nOpcM09 <> 2 // Confirma Devolução
     FS_GrvM09()
    EndIf 
   End Transaction
   
   HSPAHR04(M->GBD_NUMDEV,M->GBD_CODLOC)
   
  EndIf 
 Endif
Return(Nil)    

Static Function FS_GrvM09()
 Local nForDev := 0, nTQtdDev := 0, nTQtdADv := 0
 
 For nForDev := 1 To Len(oGDGbe:aCols)                  
  If oGDGbe:aCols[nForDev, nGbeQConfi] > 0    
   DbSelectArea("GBE")
   DbSetOrder(1)
   If DbSeek(xFilial("GBE") + M->GBD_NUMDEV + oGDGbe:aCols[nForDev, nGbeIteDev])
    RecLock("GBE", .F.)
     GBE->GBE_QTDDEV := oGDGbe:aCols[nForDev, nGbeQtdDev]
     GBE->GBE_LOGDEV := HS_LogArq()
    MsUnLock()                     
   EndIf 
   
   DbSelectArea("GAJ")
   DbSetOrder(1)
   If DbSeek(xFilial("GAJ") + oGDGbe:aCols[nForDev, nGbeSolici] + oGDGbe:aCols[nForDev, nGbeIteSol])
    RecLock("GAJ", .F.)
     GAJ->GAJ_QTDDEV += oGDGbe:aCols[nForDev, nGbeQConfi]
    MsUnLock()
   Endif
   
   DbSelectArea("GD5")
   DbSetOrder(1)
   If DbSeek(xFilial("GD5") + oGDGbe:aCols[nForDev, nGbeSeqDes])
 	  RecLock("GD5", .F., .F.)
     If oGDGbe:aCols[nForDev, nGbeQConfi] == GD5->GD5_QTDDES
      DbDelete()
    	Else
      GD5->GD5_QTDDES -= oGDGbe:aCols[nForDev, nGbeQConfi]
     EndIf
 	  MsUnlock()
   EndIf                                                                                    
   
   DbSelectArea("GAI")
   DbSetOrder(1)
   DbSeek(xFilial("GAI") + oGDGbe:aCols[nForDev, nGbeSolici])
   
   DbSelectArea("GCS")
   DbSetOrder(1)
   DbSeek(xFilial("GCS") + GAI->GAI_CODLOC)
   
   HS_MovEst("E", oGDGbe:aCols[nForDev, nGbeProDev], oGDGbe:aCols[nForDev, nGbeQConfi], GAI->GAI_ALMORI, cUserName, GCS->GCS_CODCCU, GBD->GBD_NUMDEV, GAJ->GAJ_NUMLOT, GAJ->GAJ_LOTECT, GAJ->GAJ_DTVALI)
  EndIf 
  
  nTQtdDev += oGDGbe:aCols[nForDev, nGbeQtdDev]
  nTQtdADv += oGDGbe:aCols[nForDev, nGbeQtdADv]
 Next
 
 DbSelectArea("GBD") 
 DbSetOrder(1)
 If DbSeek(xFilial("GBD") + M->GBD_NUMDEV)  
  RecLock("GBD", .F.)
   If nTQtdDev == 0
    GBD->GBD_FLGDEV := "0" // Não confirmada
   ElseIf nTQtdDev > 0 .And. nTQtdDev < nTQtdADv
    GBD->GBD_FLGDEV := "1" // Confirmada parcial
   Else   
    GBD->GBD_FLGDEV := "2" // Confirmada total
   EndIf
  MsUnLock()
 Endif   
Return(Nil)

Function HS_VldM09()
 Local lRet     := .T.
  
 If     ReadVar() == "M->GBD_QCONFI"
  If !(lRet := !(M->GBD_QCONFI <= 0))
   HS_MsgInf(STR0009, STR0006, STR0016) //###"Quantidade invalida"###"Atencao" //"Confirmacao da Devolucao"
  Endif 
 EndIf
  
Return(lRet)                                              

Function HS_M09VGbe()
 Local nPosGD := 0
 
 If     (nPosGD := aScan(oGDGbe:aCols, {| aVet | aVet[nGbeProDev] == M->GBE_PRODEV})) == 0
  HS_MsgInf(STR0010, STR0006, STR0016) //"Produto nao encontrado na solicitaçao"###"Atencao" //"Confirmacao da Devolucao"
 ElseIf M->GBD_QCONFI > (oGDGbe:aCols[nPosGD, nGbeQtdADv] - oGDGbe:aCols[nPosGD, nGbeQtdDev])
  HS_MsgInf(STR0011, STR0006, STR0016)  //"Quantida informada e maior que a quantidade a ser devolvida"###"Atencao" //"Confirmacao da Devolucao"
 ElseIf FS_VALDAT(nPosGD)
  oGDGbe:aCols[nPosGD, nGbeQConfi] += M->GBD_QCONFI
  oGDGbe:aCols[nPosGD, nGbeQtdDev] += M->GBD_QCONFI
    
  If oGDGbe:aCols[nPosGD, nGbeQtdADv] == oGDGbe:aCols[nPosGD, nGbeQtdDev]
   oGDGbe:aCols[nPosGD, nUGbe + 1] := .T.
  EndIf
   
  M->GBD_CBMATM := Space(len(M->GBD_CBMATM))
  M->GBD_CBLOTE := Space(len(M->GBD_CBLOTE))
                                             
  oGDGbe:oBrowse:nAt := nPosGD
  oGDGbe:oBrowse:Refresh()
 EndIf

Return(.F.)

Function HS_LegM09()
 BrwLegenda(STR0001, STR0005, {{"BR_VERDE"   , STR0012}, ; //"Confirmação de devoluções"###"Legenda"###"Não confirmada"
                               {"BR_AMARELO" , STR0013}, ; //"Confirmação parcial"
                               {"BR_VERMELHO", STR0014}})  //"Confirmação total"
Return(.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Funcao que fara a chamada da Rotina de Impressao devolucao  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Function HS_RelM09() 

  HSPAHR04(GBD->GBD_NUMDEV,GBD->GBD_CODLOC)

Return()

Static Function FS_VALDAT(nPosGd) 
 Local cMovAlta := GetNewPar("MV_DEVALTA","S")
 Local dMvUlmes := GETMV("MV_ULMES")
 Local lRet     := .T.
 Local aArea    := GetArea()
 Local dDatDev := dDatabase
 Local cHorDev := Time()
  
  DbSelectArea("GCY")
  DbSetOrder(1)// filial+ regate
  DbSeek(xFilial("GCY")+ M->GBD_REGATE)
  
  DbSelectArea("GD5")
  DbSetOrder(1)
  If DbSeek(xFilial("GD5")+ oGDGbe:aCols[nPosGD, nGbeSeqDes])
   
   DbSelectArea("GCZ")
   DbSetOrder(2) //filial+regate
   If DbSeek(xFilial("GCZ")+ GCY->GCY_REGATE + "0"+ GD5->GD5_NRSEQG) 
    If !EMPTY(GCY->GCY_TPALTA)
     If cMovAlta == "N"
      HS_MsgInf(STR0017, STR0006, STR0016) //"O atendimento já está em alta"##"Atencao"##"Confirmação da Devolução"
      lRet:=.F.
     Else
      If !Empty(GCY->GCY_DATALT) .And. dDatDev == GCY->GCY_DATALT .And. cHorDev > GCY->GCY_HORALT
       cHorDev := GCY->GCY_HORALT   
      Endif
     Endif  
    Endif
    If !(lRet := !(dDatDev <  GCY->GCY_DATATE .Or. (dDatDev == GCY->GCY_DATATE .And. cHorDev < GCY->GCY_HORATE)))
     HS_MsgInf(STR0018,STR0006,STR0019) //"A data da devolução não pode ser anterior a data do atendimento"###"Atencao"##"Inconsistência de data/ hora"
    ElseIf !(lRet := !(dDatDev > dDataBase .Or. (dDatDev == dDataBase .And. cHorDev > Time())))
     HS_MsgInf(STR0020, STR0006, STR0019)  //"A data da devolução não pode ser posterior a data corrente"###"Atencao"##"Inconsistência de data/ hora"
    ElseIf !Empty(dMvUlmes) .AND. !(lRet := !(!(dDatDev > dMvUlmes)))
     HS_MsgInf(STR0021,STR0006,STR0022) //"A Data da devolução é menor ou igual ao último fechamento de estoque, não será possível efetuar o lançamento."###"Atencao"##"Data Fecham."
    ElseIf !Empty(GCY->GCY_DATALT) .And. !(lRet := !(dDatDev > GCY->GCY_DATALT .Or. (dDatDev == GCY->GCY_DATALT .And. cHorDev > GCY->GCY_HORALT)))
     HS_MsgInf(STR0023, STR0006,STR0019) //"A data da movimentação não pode ser posterior a data da alta"###"Atencao"##"Inconsistência de data/ hora"
    EndIf 
   Else
    HS_MsgInf(STR0024,STR0006,STR0025) //"Não existe nenhuma guia em aberto para este atendimento"###"Atencao"##"Inconsistência do status da guia"
    lRet := .F.
   Endif
  Endif 
 RestArea(aArea)         

Return(lRet)
