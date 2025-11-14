#INCLUDE "HSPAHM01.ch"
#include "protheus.CH"
#include "colors.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHM01  º Autor ³ Manoel Filho       º Data ³  29/11/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Atendimento                                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAHM01(xAutoCab, xOpcAuto)
 //Local cSet := ""
 cAlias := "GAD"
 Define  FONT oFnt4 NAME "Arial" BOLD
 Private aMemos := {{"GAD_OBSMCV", "GAD_OBSCON"}} //	{"GAD_OBSMEM", "GAD_OBSERV"}, ;
                    
 Private lCtlTrf := .T.
 Private lM01Auto := (xAutoCab # Nil)
 Private aAutoCab := xAutoCab, nOpcAuto := xOpcAuto
 
 Default nOpcAuto := 3
 // setKey( VK_F4, { || winexec("calc") } )
 
 If !lM01Auto
  aRotina := {{OemtoAnsi(STR0001), "axPesqui"    , 0, 1   }, ; // "Pesquisar"
              {OemtoAnsi(STR0002), "HSPAHM1(,,2)", 0, 2   }, ; // "Consultar"
              {OemtoAnsi(STR0003), "HSPAHM1(,,3)", 0, 3   }, ; // "Incluir"  
              {OemtoAnsi(STR0004), "HSPAHM1(,,4)", 0, 4, 2}, ; // "Alterar"  
              {OemtoAnsi(STR0074), "HSPAHM1(,,5)", 0, 3   }, ; // "Tansfere" 
              {OemtoAnsi(STR0075), "HSM1_LEG()"  , 0, 1   }}   // "Legenda"  
 Else 
  aRotina := {{OemtoAnsi(STR0001), "axPesqui"  , 0, 1   }, ; // "Pesquisar"
              {OemtoAnsi(STR0002), "HSPAHM1"   , 0, 2   }, ; // "Consultar"
              {OemtoAnsi(STR0003), "HSPAHM1"   , 0, 3   }, ; // "Incluir"  
              {OemtoAnsi(STR0004), "HSPAHM1"   , 0, 4, 2}, ; // "Alterar"  
              {OemtoAnsi(STR0074), "HSPAHM1"   , 0, 3   }, ; // "Tansfere" 
              {OemtoAnsi(STR0075), "HSM1_LEG()", 0, 1   }}   // "Legenda"  
 EndIf              
   
 cCadastro  := OemToAnsi(STR0005) //"Atendimento"

 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 //³ Endereca a funcao de BROWSE                                  ³
 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                         
 If !lM01Auto
  aCor := {{"GAD->GAD_ATENDI == '6' .And. GAD->GAD_TPALTA # '99' .And.  Empty(GAD->GAD_TPALTA)"                              , "BR_LARANJA" }, ; //At. Recem-nascido
           {"GAD->GAD_ATENDI == '6' .And. GAD->GAD_TPALTA # '99' .And. !Empty(GAD->GAD_TPALTA)"                              , "BR_BRANCO"  }, ; //At. Recem-nascido com alta
           {"GAD->GAD_ATERPD == '0' .AND. GAD->GAD_TPALTA # '99' .AND. !EMPTY(GAD->GAD_TPALTA) .AND. !EMPTY(GAD->GAD_DATFEC)", "BR_VERMELHO"}, ; //At. Normal, Conta com Alta e Fechada
           {"GAD->GAD_ATERPD == '0' .AND. GAD->GAD_TPALTA # '99' .AND. !EMPTY(GAD->GAD_TPALTA) .AND.  EMPTY(GAD->GAD_DATFEC)", "BR_AMARELO" }, ; //At. Normal, Conta com Alta e não Fechada
           {"GAD->GAD_ATERPD == '0' .AND. GAD->GAD_TPALTA # '99' .AND.  EMPTY(GAD->GAD_TPALTA) .AND.  EMPTY(GAD->GAD_DATFEC)", "BR_VERDE"   }, ; //At. Normal, Conta Aberta
           {"GAD->GAD_ATERPD == '1' .AND. GAD->GAD_TPALTA # '99' .AND. !EMPTY(GAD->GAD_TPALTA) .AND. !EMPTY(GAD->GAD_DATFEC)", "BR_PRETO"   }, ; //At. Rapido, Conta com Alta e Fechada
           {"GAD->GAD_ATERPD == '1' .AND. GAD->GAD_TPALTA # '99' .AND. !EMPTY(GAD->GAD_TPALTA) .AND.  EMPTY(GAD->GAD_DATFEC)", "BR_MARROM"  }, ; //At. Rapido, Conta com Alta e não Fechada
           {"GAD->GAD_ATERPD == '1' .AND. GAD->GAD_TPALTA # '99' .AND.  EMPTY(GAD->GAD_TPALTA) .AND.  EMPTY(GAD->GAD_DATFEC)", "BR_AZUL"    }, ; //At. Rapido, Conta Aberta
           {"GAD->GAD_TPALTA == '99'"                                                                                        , "BR_CINZA"   }}   // Atendimento cancelado.
 EndIf
           
 DbSelectArea("GAD")
 If lM01Auto
  MsRotAuto(nOpcAuto, aAutoCab, cAlias)
 Else 
  DBGoTop()
  RetIndex()
  mBrowse(06, 01, 22, 75, "GAD",,/*"GAD_TPALTA"*/,,,,aCor)
 EndIf 
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHM011 º Autor ³ Manoel             º Data ³  29/11/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Atendimento                                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAHM1(cAliasM1, nRegM1, nOpcAte)
 Local bCampo := {|nCPO| Field(nCPO)}, oDlgM01
 Local nCntFor := 0, nCntFor1 := 0, _ni := 0, _no := 0, nField := 0
 Local nFGad := 0//, nSaveSX8 := GetSX8Len()
 Local aCorLeito := {{"Empty(GAV->GAV_REGATE)"                                            , 'BR_VERDE'   }, ;	    
                     {"!Empty(GAV->GAV_REGATE) .And. AllTrim(GAV->GAV_REGATE) #  'DESATI'", 'BR_VERMELHO'}, ;
                     {"!Empty(GAV->GAV_REGATE) .And. AllTrim(GAV->GAV_REGATE) == 'DESATI'", 'BR_CINZA'   }}
 
 // Transferencia de Atendimento rapido - lAteRpd Utilizado no campo X3_RELACAO do arquivo GAD
 Private lAteRpd := (nOpcAte == 5 .And. GAD->GAD_ATERPD == "1"), lBolFec := .F.
 Private cGbhDtNasc := CToD(""), cGbhSexo := ""
 Private cAlias := "GAD"
 Private aTELA[0][0], aGETS[0]
 Private aHeader   := {}, aCols    := {}
 Private AHEADPro  := {}, aColsPro := {}
 Private AHEADMov  := {}, aColsMov := {}
 Private AHEADInt  := {}, aColsInt := {}
 Private aHeadLei  := {}, aColsLei := {}
 Private cFieldOk  := cTudOk  := cLinOk  := "Allwaystrue()"
 Private cFieldOk1 := cTudOk1 := cLinOk1 := "Allwaystrue()"
 Private cFieldOk2 := cTudOk2 := cLinOk2 := "Allwaystrue()"
 Private lWhenInt  := .F., cOld_CodLoc := "", cOld_QuaInt := "",  cOld_LeiInt := ""
 Private cCCvSus := AllTrim(GetMV("MV_SIHSUS")) + "/" + AllTrim(GetMV("MV_SIASUS"))
 Private cHspPre := GetMv("MV_HSPPRE") // Codigo de Prestador do Hospital
 Private cGcsCodLoc := ""
                                       
 If !(Str(nOpcAte,1) $ "2/3") .And. GAD->GAD_TPALTA == "99" .And. !lM01Auto
  HS_MsgInf(STR0131, STR0007, STR0005) //"Atendimento cancelado"###"Atenção"###"Atendimento"### 
  Return(.T.)
 EndIf
 
 If !(Str(nOpcAte,1) $ "2/3") .And. GAD->GAD_ATENDI == "6" .And. !lM01Auto
  HS_MsgInf(STR0135, STR0007, STR0005) //"Atendimento de recem-nascido só pode ser alterado atraves da rotina de recem-nascido"###"Atenção"###"Atendimento"
  Return(.T.)
 EndIf
 
 If !lCtlTrf
  lCtlTrf := .T.
  Return(.T.)
 EndIf
 
 If nOpcAte == 5 .And. GAD->GAD_ATERPD <> "1" // 1=Sim para Atendimento Rapido
  If !lM01Auto
   HS_MsgInf(STR0077, STR0007, STR0005) //"Atendimento não pode ser transferido, opção disponivel para atendimento rápido !"###"Atenção"###"Atendimento"
  EndIf
  Return(.T.)
 EndIf 
   
 lAltGbh := .F. // Flag para controle de Alteracao no Cadastro de Dados do Paciente

 If lM01Auto
  nOpc   := nOpcAte
  cAlias := cAliasM1
  nReg   := nRegM1
 Else
  nReg   := GAD->(RecNo())
 EndIf 
 
 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 //³ Cria variaveis M->????? da Enchoice                          ³
 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 If !lM01Auto
  If Inclui
   nOpc := 3
  Else
   If Altera
    nOpc := 4
   Else
    nOpc := 2
   EndIf
  EndIf
 
  DbSelectArea("SX3")
  DbSetOrder(1)
  DbSeek("GAX03")
  nUsado := 0
  Aadd(aHeadPro,{TRIM(X3Titulo()), x3_campo, x3_picture,;
                 x3_tamanho, x3_decimal,x3_valid,;
                 x3_usado, x3_tipo, x3_arquivo, x3_context, x3_Relacao, x3_reserv } )
  wVar  := "M->"+x3_campo
  &wVar := CriaVar(x3_campo)
  
  DbSeek("GAR03")
  Aadd(aHeadPro, {TRIM(X3Titulo()), x3_campo, x3_picture,;
                  x3_tamanho, x3_decimal,x3_valid,;
                  x3_usado, x3_tipo, x3_arquivo, x3_context, x3_Relacao, x3_reserv } )
                  wVar  := "M->"+x3_campo
  &wVar  := CriaVar(x3_campo)
  nUsado := 2
  
  DbSelectArea("SX3")
  DbSetOrder(1)
  DbSeek("GB103")
  nUsado1 := 0
  While !eof() .and. x3_arquivo == "GB1"
   If Alltrim(x3_Campo) $ "GB1_HORAE#GB1_DATAE#GB1_QUARTO#GB1_LEITO#GB1_DATAS#GB1_HORAS#GB1_LOGENT#GB1_LOGSAI"
    nUsado1++
    Aadd(aHeadMov,{TRIM(X3Titulo()), x3_campo, x3_picture,;
  		          x3_tamanho, x3_decimal,x3_valid,;
                   x3_usado, x3_tipo, x3_arquivo, x3_context, x3_Relacao, x3_reserv})
    If !Alltrim(x3_Campo) $ "GB1_LOGENT#GB1_LOGSAI"
     wVar1  := "M->"+x3_campo
     &wVar1 := CriaVar(x3_campo)
    Endif
   Endif
   dbSkip()
  Enddo
  
  DbSelectArea("SX3")
  DbSetOrder(1)
  DbSeek("GBP")
  nUsado2 := 0
  While !eof() .and. x3_arquivo == "GBP"
   If X3USO(x3_usado) .And. cNivel >= SX3->X3_NIVEL
    nUsado2++
    Aadd(aHeadInt,{TRIM(X3Titulo()), x3_campo, x3_picture,;
                   x3_tamanho, x3_decimal,x3_valid,;
                   x3_usado, x3_tipo, x3_arquivo, x3_context, x3_Relacao, x3_reserv } )
   Endif
   dbSkip()
  Enddo
        
  aCpoEnchoice := {}
  aCpoEnc1     := {}
  aCpoEnc2     := {}
  aCpoEnc3     := {}
  aCpoEnc5     := {}
  nOpce        := nOpc 
   
  DbSelectArea("SX3")
  DbSeek("GAD")
  While !Eof().and.(x3_arquivo=="GAD")
   If X3USO(x3_usado).and. cNivel >= SX3->X3_NIVEL
    wVar := "M->"+x3_campo
    AADD(aCpoEnchoice,x3_campo)
    If x3_folder == "1"
     AADD(aCpoEnc1,x3_campo)
    ElseIf x3_folder == "2"
     AADD(aCpoEnc2,x3_campo)
    ElseIf x3_folder == "3"
     AADD(aCpoEnc3,x3_campo)
    ElseIf x3_folder == "5"
     AADD(aCpoEnc5,x3_campo)
    Endif
    
    &wVar := CriaVar(x3_campo)
   EndIf 
   dbSkip()
  EndDo
 
  DbSelectArea(cAlias)
  DbSetOrder(1)

  SetPrvt("nOpc,aVetTipD,aVetDR")
  SetPrvt("nLinhas,nTotDesp,nTotRece,nTotGer")
  lBolFec := .f.

  If !Inclui
   DbSelectArea("GAD")
   For nCntFor := 1 TO FCount()
    M->&(EVAL(bCampo,nCntFor)) := FieldGet(nCntFor)
   Next
   M->GAD_REGATE := GAD->GAD_REGATE
   If M->GAD_ATENDI == '0'
    lWhenInt := .T.
   EndIf
  
   DbSelectArea("GAX")
   DbSetOrder(1)
   DbSeek(xFilial("GAX")+M->GAD_REGATE)
   aColsPro := {}
   IF FOUND()
    For nCntFor := 1 TO FCount()
     M->&(EVAL(bCampo,nCntFor)) := FieldGet(nCntFor)
    Next
    While !eof() .and. GAX->GAX_REGATE == M->GAD_REGATE
     AADD(aColsPro,Array(nUsado+1))
     For _ni := 1 to 1
      aColsPro[Len(aColsPro),_ni] := FieldGet(FieldPos(aHeadPro[_ni,2]))
      &("M->"+fieldname(FieldPos(aHeadPro[_ni,2])))   := FieldGet(FieldPos(aHeadPro[_ni,2]))
     Next
     DbSelectArea("GAR")
     DbSeek(xFilial("GAR")+GAX->GAX_CODAIH)
     aColsPro[Len(aColsPro),nUsado]:= GAR->GAR_DESC
     aColsPro[Len(aColsPro),nUsado+1]:=.F.
     DbSelectArea("GAX")
     dbSkip()
    Enddo
   Else
    DbSelectArea("GAX")
    aColsPro:={Array(nUsado+1)}
    aColsPro[1,nUsado+1]:=.F.
    For _ni:=1 to nUsado
     aColsPro[1,_ni]:=CriaVar(aHeadPro[_ni,2])
    Next
   EndIf 
     
   DbSelectArea("GB1")
   DbSetOrder(1)
   DbSeek(xFilial("GB1")+M->GAD_REGATE)
   aColsMov := {}
   IF FOUND()
    For nCntFor1 := 1 TO FCount()
     M->&(EVAL(bCampo,nCntFor1)) := FieldGet(nCntFor1)
    Next
    While !eof() .and. GB1->GB1_REGATE == M->GAD_REGATE
     AADD(aColsMov,Array(nUsado1+1))
     For _no := 1 to nUsado1
      aColsMov[Len(aColsMov),_no] := FieldGet(FieldPos(aHeadMov[_no,2]))
      &("M->" + fieldname(FieldPos(aHeadMov[_no,2]))) := FieldGet(FieldPos(aHeadMov[_no,2]))
     Next
     aColsMov[Len(aColsMov),nUsado1+1]:=.F.
     dbSkip()
    Enddo
   Else
    DbSelectArea("GB1")
    aColsMov:={Array(nUsado1+1)}
    aColsMov[1,nUsado1+1]:=.F.
    For _no:=1 to nUsado1
     If !aHeadMov[_no,2] $ "GB1_LOGSAI#GB1_LOGENT"
      aColsMov[1,_no]:=CriaVar(aHeadMov[_no,2])
     Else
      aColsMov[1,_no]:=Space(40)
     Endif
    Next
   Endif
     	
   DbSelectArea("GBP")
   DBSetOrder(2)
   DbSeek(xFilial("GBP")+M->GAD_REGATE)
   aColsInt := {}
   IF FOUND()
    While !Eof() .And. GBP->GBP_REGATE == M->GAD_REGATE
     aAdd(aColsInt, Array(nUsado2 + 1))
     
     For nField := 1 to nUsado2
      aColsInt[Len(aColsInt), nField] := If(aHeadInt[nField, 10] # "V", FieldGet(FieldPos(aHeadInt[nField, 2])), CriaVar(aHeadInt[nField, 2]))
     Next          
                                
     aColsInt[Len(aColsInt), nUsado2 + 1] := .F.
     DbSkip()
    Enddo
   Else
    DbSelectArea("GBP")
    aColsInt := {Array(nUsado2 + 1)}
    aColsInt[1, nUsado2 + 1] := .F.      
    For nField := 1 to nUsado2
     aColsInt[1, nField] := CriaVar(aHeadInt[nField, 2])
    Next                                 
    If GAD->GAD_REGATE # M->GAD_REGATE
     DbSelectArea("GAD")
     DbSetOrder(1)
     DbSeek(xFilial("GAD") + M->GAD_REGATE)
    EndIf 
   EndIf 
     
   If GAD->GAD_FECBOL == "1" .and. nOpc <> 2 // Flag de Fechamento do Boletim
    HS_MsgInf(STR0006,STR0007,STR0005) //"Boletim Fechado, Alguns Dados Não Poderão Ser Alterados..."###"Atenção"
    lBolFec := .t.
   Endif
  
   DbSelectArea("GAD")
  Else 
   If nOpcAte == 5
    DbSelectArea("GAD")
    For nCntFor := 1 TO FCount()
     If AllTrim(FieldName(nCntFor)) <> "GAD_REGATE"
      M->&(EVAL(bCampo,nCntFor)) := FieldGet(nCntFor)
     EndIf 
    Next
   Else 
    M->GAD_DTNASC := cToD("")
    M->GAD_SEXO   := Space(1)
   EndIf 
   
   aColsPro:={Array(nUsado+1)}
   aColsPro[1,nUsado+1]:=.F.
   DbSelectArea("GAX")
   For _ni:=1 to nUsado
    aColsPro[1,_ni]:=CriaVar(aHeadPro[_ni,2])
   Next
  	
   aColsMov:={Array(nUsado1+1)}
   aColsMov[1,nUsado1+1]:=.F.
   DbSelectArea("GB1")
   For _no:=1 to nUsado1
    //If !Alltrim(aHeadMov[_no,2]) $ "GB1_LOGENT#GB1_LOGSAI"
    aColsMov[1,_no]:=CriaVar(aHeadMov[_no,2])
    //Endif
   Next
  
   aColsInt := {Array(nUsado2 + 1)}
   aColsInt[1,nUsado2+1]:=.F.
   DbSelectArea("GBP")
   For _no:=1 to nUsado2
    aColsInt[1,_no]:=CriaVar(aHeadInt[_no,2])
   Next
  Endif
  
  DbSelectArea("SRA")
  DBSetOrder(11)
  DBSeek(XFILIAL("SRA")+M->GAD_CODCRM)
  IF FOUND()
   M->GAD_NOMMED := SRA->RA_NOME
  ENDIF
  DbSelectArea("GAD")

  nOpcao  := nOpc
  nOpca   := 0
  
  cGcsCodLoc := M->GAD_CODLOC
  cGcyAtendi := IIf(M->GAD_ATENDI $ "0/6", "0", IIf(M->GAD_ATENDI $ "1/3", "1", "2"))
  cGcsTipLoc := IIf(cGcyAtendi == "0", "34", cGcyAtendi)
  cGbhDtNasc := M->GAD_DTNASC
  cGbhSexo   := M->GAD_SEXO
    
  If nOpcAte == 5 // Se For Transferencia de atendimento
   M->GAD_QUAINT := Space(Len(GAD->GAD_QUAINT))
   M->GAD_LEIINT := Space(Len(GAD->GAD_LEIINT))         
   M->GAD_DATATE := DDATABASE
  EndIf
 EndIf 
 
 lSai    := .T.
  
 While lSai
  If !lM01Auto
   DEFINE MSDIALOG oDlgM01 TITLE OemToAnsi(STR0005) From 9,14 to 38,94	of oMainWnd //"Atendimento"
  
   cAliasEnchoice := "GAD"
   lGravou := .f.
   SetEnch("")
   @ 011,001 FOLDER oFolder SIZE 316,210 OF oDlgM01 PROMPTS STR0008,STR0009,STR0010,STR0011,STR0012,STR0013,STR0014,STR0079,STR0081 PIXEL //"Dados Gerais"###"Quarto/Local"###"Internação"###"Procedimentos/CID"###"Alta"###"Movimentacoes de Leitos"###"Interconsultas"###"Pacientes"###"Mapa de Leitos"
  	
   Private aSvAtela   := {{},{},{},{},{},{},{},{}}
   Private aSvAGets   := {{},{},{},{},{},{},{},{}}
 	
   aGets := {}
   aTela := {}
   cAliasEnchoice := "GAD"
   oMnu1:= MsMGet():New("GAD" ,nReg ,nOpcao,,,,aCpoEnc1,{1,1,195,315},aCpoEnc1,2,,,,oFolder:aDialogs[1],,,.F.,"aSvATela[1]",.t.)
     	
   aTela := {}
   aGets := {}
   oMnu2:= MsMGet():New("GAD" ,nReg ,nOpcao,,,,aCpoEnc2,{1,1,195,315},aCpoEnc2,2,,,,oFolder:aDialogs[2],,,.F.,"aSvATela[2]",.t.)
   aSvATela[2] := aClone(aTela)
   aSvAGets[2] := aClone(aGets)

   aTela := {}
   aGets := {}
   oMnu3:= MsMGet():New("GAD" ,nReg ,nOpcao,,,,aCpoEnc3,{1,1,195,315},aCpoEnc3,2,,,,oFolder:aDialogs[3],,,.F.,"aSvATela[3]",.t.)
   aSvATela[3] := aClone(aTela)
   aSvAGets[3] := aClone(aGets)
 	
   oMnu4 := MsNewGetDados():New(1, 1, 195, 314, 2, cLinOk, cTudOk,/*inicpos*/,/*aalter*/,/*freeze*/,200,cFieldOk,/*superdel*/,/*delok*/,oFolder:aDialogs[4],aHeadPro,aColsPro)
   oMnu4:LUPDATE := .F.
   
   aTela := {}
   aGets := {}
   oMnu5:= MsMGet():New("GAD" ,nReg ,nOpcao,,,,aCpoEnc5,{1,1,195,315},aCpoEnc5,2,,,,oFolder:aDialogs[5],,,.F.,"aSvATela[5]",.t.)
   aSvATela[5] := aClone(aTela)
   aSvAGets[5] := aClone(aGets)
 	
   oMnu6 := MsNewGetDados():New( 1, 1,195,314,2,cLinOk,cTudOk,/*inicpos*/,/*aalter*/,/*freeze*/,200,cFieldOk,/*superdel*/,/*delok*/,oFolder:aDialogs[6],aHeadMov,aColsMov)
   oMnu6:LUPDATE := .F.
 	
   oMnu7 := MsNewGetDados():New( 1, 1,195,314,2,cLinOk,cTudOk,/*inicpos*/,/*aalter*/,/*freeze*/,200,cFieldOk,/*superdel*/,/*delok*/,oFolder:aDialogs[7],aHeadInt,aColsInt)
   oMnu7:LUPDATE := .F.
   
   oBrwPac := HS_MBrow(oFolder:aDialogs[8],"GBH",{000, 000, 314, 170})
   oBrwPac:BLDBLCLICK := {|| FS_RetPac()}
   
   oBrwLei := HS_MBrow(oFolder:aDialogs[9],"GAV",{000, 000, 314, 170},,,, aCorLeito)
       
   lGravou := .f.	
    	                                                                                                                                                                                      
   ACTIVATE MSDIALOG oDlgM01 CENTERED ON INIT (EnChoiceBar(oDlgM01, {||IIf(HS_VldM01(), oDlgM01:End(), .F.), FS_SETOPT(oFolder:nOption), lSai := .F.}, {||lSai := .F., oDlgM01:End()}))
  Else          
   lGravou := .F.
   lSai    := .F.
   HS_VldM01()
  EndIf
  	
  If lGravou
   If Subs(GAD->GAD_ATENDI,1,1) $ "0/6" // Internacao ou Recem-Nascido
 	  IF Inclui .And. !lM01Auto
   	 HSPAHR01(GAD->GAD_REGATE)
	   Endif
   Else
	   If Inclui .And. !lM01Auto
     // Tela que confirma os Impressos a Serem Emitidos Apos o Atendimento Ambulatorial
	    HSPAHR01(GAD->GAD_REGATE)
	   Endif
	
   	If Inclui .And. M->GAD_ATERPD == "1" // 1=Sim para Atendimento rapido                         
	    If M->GAD_ATENDI $ "134" //1=Consulta,3=Retorno,4=Procedimento
	     If !EMPTY(M->GAD_QUAINT) //  Só da alta se o leito estiver ocupado
       //No caso de atendimento rapido para consulta da alta logo após a confirmação do atendimento
 	     While !HSAHP31(0) /// nOpcOrig == 0 para alta automatica
 	      // Fica no lopping ate que o usuário confirme a alta
	      EndDo               
	   
	      RecLock("GAD", .F.)
	       // QUANDO CONSULTA FECHA CONTA AUTOMATICAMENTO
        GAD->GAD_DATFEC := dDataBase
       MsUnlock()
	     Else
	      RecLock("GAD", .F.)
	       GAD->GAD_DATALT := M->GAD_DATATE
        GAD->GAD_HORALT := M->GAD_HORATE
        GAD->GAD_TPALTA := "XX" // INDICA QUE O ATENDIMENTO NAO FAZ MOVIMENTACAO DE LEITO E NÃO GERA FATURAMENTO
        // QUANDO CONSULTA FECHA CONTA AUTOMATICAMENTO
        GAD->GAD_DATFEC := dDataBase
       MsUnlock()
      EndIf 
	     
   	  // EMITE RECIBO DE ATENDIMENTO SOMENTE PARA CONSULTAS
	     If M->GAD_ATENDI $ "14"
       DbSelectArea("GA9")
       DBSetOrder(1)
       DbSeek(xFilial("GA9") + M->GAD_CODCON)
       If HS_RCfgCP(GAD->GAD_CODCON, GAD->GAD_CODPLA, "_TIPCON") == "1" // Somente para atendimentos particulares
        If !lM01Auto
         HS_IntLoja(M->GAD_REGATE) // Gera integração com o SigaLoja
        EndIf 
       EndIf
	     EndIf 
	    EndIf 
	   EndIf
   Endif
  Else
   While __lSx8
    RollBackSx8()
   End
  Endif
  
  HS_RETLEI()
  
  If nOpcAte == 5 // Se for Transferencia de atendimento sai do looping
   lSai    := .F. //Exit
   lCtlTrf := .F. //Força retorno ao grid de atendimento
  EndIf  
 ENDDO
Return(.T.)

/////////////////////////////
Function HS_VldM01()
 Local lRet := .T.
 Local lHSCFGM01 := ExistBlock("HSCFGM01")
 Local lHSGCFM01 := ExistBlock("HSGCFM01")
 Local nHdlAte, cLog := "", nSeqGao := ""
 Local cMVHspLog := GetMV("MV_HSPLOG",, "0")
 
 lM01Auto := IIf(Type("lM01Auto") == "U", .F., lM01Auto)

 If Empty(M->GAD_REGGER)
  If !lM01Auto
   HS_MsgInf(STR0027,STR0007,STR0005) //"O Campo R.G. Paciente (Pasta 1) é obrigatório. Favor Informá-lo!"###"Atenção"###"Atendimento"###
  EndIf 
  Return(.F.)
 EndIf
 
 If Empty(M->GAD_NOMRES)
  If !lM01Auto
   HS_MsgInf(STR0028,STR0007,STR0005) //"O Campo Responsável (Pasta 1) é obrigatório. Favor Informá-lo!"###"Atenção"###"Atendimento"###
  EndIf 
  Return(.F.)
 EndIf
 
 If Empty(M->GAD_CODLOC)
  If !lM01Auto
   HS_MsgInf(STR0029,STR0007,STR0005) //"O Campo Código Local (Pasta 2) é obrigatório. Favor Informá-lo!"###"Atenção"###"Atendimento"###
  EndIf 
  Return(.F.)
 EndIf
 
 If Empty(M->GAD_CODCON)
  If !lM01Auto
   HS_MsgInf(STR0030,STR0007,STR0005) //"O Campo Convênio (Pasta 1) é obrigatório. Favor Informá-lo!"###"Atenção"###"Atendimento"###
  EndIf 
  Return(.F.)
 EndIf        
 
 If Empty(M->GAD_CODPLA)
  If !lM01Auto
   HS_MsgInf(STR0104,STR0007,STR0005) //"O Campo Plano do Convenio (Pasta 1) é obrigatório. Favor Informá-lo!"###"Atenção"###"Atendimento"###
  EndIf 
  Return(.F.)
 EndIf
 
 If M->GAD_ACITRA == "1"
  If Empty(M->GAD_CODEMP)
   If !lM01Auto
    HS_MsgInf(STR0032,STR0007,STR0005) //"O Campo Código Empresa (Pasta 1) é obrigatório quando há Acidente de Trabalho. Favor Informá-lo!"###"Atenção"###"Atendimento"###
   EndIf 
   Return(.F.)
  EndIf
 EndIf
 
 If Empty(M->GAD_CODCLI)
  If !lM01Auto
   HS_MsgInf(STR0033,STR0007,STR0005) //"O Campo Código Clínica (Pasta 1) é obrigatório. Favor Informá-lo!"###"Atenção"###"Atendimento"###
  EndIf 
  Return(.F.)
 EndIf
 
 If Empty(M->GAD_CODESP)
  If !lM01Auto
   HS_MsgInf(STR0034,STR0007,STR0005) //"O Campo Especialidade (Pasta 1) é obrigatório. Favor Informá-lo!"###"Atenção"###"Atendimento"###
  EndIf 
  Return(.F.)
 EndIf
 
 If Empty(M->GAD_CODCRM)
  If !lM01Auto
   HS_MsgInf(STR0035,STR0007,STR0005) //"O Campo CRM Médico. (Pasta 1) é obrigatório. Favor Informá-lo!"###"Atenção"###"Atendimento"###
  EndIF 
  Return(.F.)
 EndIf
 
 If M->GAD_DATATE == Ctod("")
  If !lM01Auto
   HS_MsgInf(STR0036,STR0007,STR0005) //"O Campo Data Atend. (Pasta 1) é obrigatório. Favor Informá-lo!"###"Atenção"###"Atendimento"###
  EndIf 
  Return(.F.)
 Else          
  If M->GAD_ATENDI == "3" // Se For Retorno de atendimento verifica data de atendimento
   If !HS_GetM01(10)
    Return(.F.)
   EndIf 
  EndIf 
 EndIf

 If Empty(M->GAD_HORATE)
  If !lM01Auto
   HS_MsgInf(STR0037,STR0007,STR0005) //"O Campo Hora Atend. (Pasta 1) é obrigatório. Favor Informá-lo!"###"Atenção"###"Atendimento"###
  EndIf 
  Return(.F.)
 EndIf
 
 If Empty(M->GAD_CCUINT)
  If !lM01Auto
   HS_MsgInf(STR0038,STR0007,STR0005) //"O Campo Setor (Pasta 2) é obrigatório. Favor Informá-lo!"###"Atenção"###"Atendimento"###
  EndIf 
  Return(.F.)
 EndIf
 
 If (M->GAD_ATERPD == "0" .And. Empty(M->GAD_QUAINT)) .Or. ;
    (M->GAD_ATERPD == "1" .And. Empty(M->GAD_QUAINT) .And. !(M->GAD_ATENDI $ IIf(!HS_IsCOrc(), "134", "1234"))) // Só valida se não for Atendimento rapido ou não for 1-consulta, 2-Exame, 3-Retorno ou 4-Procedimento
  If !lM01Auto
   HS_MsgInf(STR0039,STR0007,STR0005) //"O Campo Quarto (Pasta 2) é obrigatório. Favor Informá-lo!"###"Atenção"###"Atendimento"###
  EndIf 
  Return(.F.)
 EndIf

 If SubStr(M->GAD_ATENDI,1,1) == "0" // Internação
  If Empty(M->GAD_TIPINT)
   If !lM01Auto
    HS_MsgInf(STR0040,STR0007,STR0005) //"O Campo Tipo (Pasta 3) é obrigatório. Favor Informá-lo!"###"Atenção"###"Atendimento"###
   EndIf 
   Return(.F.)
  EndIf

  If Empty(M->GAD_TIPACO)
   If !lM01Auto
    HS_MsgInf(STR0041,STR0007,STR0005) //"O Campo Acomodação (Pasta 3) é obrigatório. Favor Informá-lo!"###"Atenção"###"Atendimento"###
   EndIf 
   Return(.F.)
  EndIf
  
  If Empty(M->GAD_CODDIA)
   If !lM01Auto
    HS_MsgInf(STR0042,STR0007,STR0005) //"O Campo  Diária (Pasta 3) é obrigatório. Favor Informá-lo!"###"Atenção"###"Atendimento"###
   EndIf 
   Return(.F.)
  EndIf
 EndIf
        
 If !HS_IsCOrc()
  cLog := ""
 
  If lHSCFGM01
   lRet := Execblock("HSCFGM01", .F., .F.,Nil)
   cLog += "Exec PE HSCFGM01"
  Else
   lRet := .T.
  Endif
   
  If lRet
   Begin Transaction
   
    cLog += " Ini Trans"
	 		
	 		lGravou := HS_M01GRV(@cLog)
	 	                      
    cLog += " Fim Trans"
	  End Transaction
  EndIf
   
  If Inclui .And. lGravou .And. M->GAD_ATENDI == "1" .And. HS_RCfgCP(M->GAD_CODCON, M->GAD_CODPLA, "_GERCON") == '1' // Consulta
    
   HS_LDManut("P", 3, 3, {{"CODPRO", GetMv("MV_CONSULT"), .T.}, ;
                          {"QTDPRO", 1                  , .F.}, ;
                          {"DATDES", M->GAD_DATATE      , .F.}, ;
                          {"CODCRM", M->GAD_CODCRM      , .T.}}, .T., @nSeqGao, .T., {"VALDES"})
                          
   cLog += " GerCon GAO " + nSeqGao
  EndIf

  If lHSGCFM01 .And. lRet .And. lGravou
	 	Execblock("HSGCFM01", .F., .F., Nil)
	 	
	 	cLog += " Exec PE HSGCFM01"
  Endif                       
 
  // Grava Log de inclusão e alteração dos atendimentos
  If cMVHspLog == "1"
   nHdlAte := fOpen("HSPAHM01.LOG", 1)
   If nHdlAte == -1
    nHdlAte := fCreate("HSPAHM01.LOG", 0) 
   EndIf               
   
   cLog += " " + STR0127 + M->GAD_REGGER + STR0128 + DToC(M->GAD_DATATE) + STR0129 + M->GAD_HORATE + STR0130 + M->GAD_ATENDI + Chr(13) + Chr(10) //"RegGer "###" Data "###" Hora "###" Tipo "
   fSeek(nHdlAte, 0, 2)
   fWrite(nHdlAte, cLog, Len(cLog)) 
   fClose(nHdlAte)
  EndIf
 EndIf 
Return .T.

// Funcao de Gravacao
/////////////////////////////
Static Function HS_M01Grv(cLog)
 Local nTent := 0, cMay
 
 If Altera
  DbSelectArea("GAD")
  DbSetOrder(1)
  If DbSeek(xFilial("GAD") + M->GAD_REGATE)           
   cLog += " " + M->GAD_REGATE + STR0118 //" Alt OK"
  Else
   cLog += " " + M->GAD_REGATE + STR0119 //" Alt ER"
  EndIf 
 EndIf
 
 If Inclui                                  
  cLog += " " + STR0120 + M->GAD_REGATE //"Inc com "
  If Empty(M->GAD_REGATE)
   M->GAD_REGATE := GetSXENum("GAD","GAD_REGATE",,1)
   ConfirmSx8()
  EndIf

  cMay := Alltrim(xFilial("GAD")) + M->GAD_REGATE
  FreeUsedCode()
 
  nTent := 0  
  GAD->(DbSetOrder(1))
  While GAD->(dbSeek(xFilial("GAD") + M->GAD_REGATE)) .Or. !MayIUseCode(cMay)
			If ++nTent > 100
				Final(STR0112) //"Problemas de integridade com os arquivos SXE e SXF informe ao administrador do sistema."
			Endif
			ConfirmSx8()
			M->GAD_REGATE := GetSXENum("GAD","GAD_REGATE",,1)
	  FreeUsedCode()
			cMay := Alltrim(xFilial("GAD")) + M->GAD_REGATE
	 Enddo
	 
	 ConfirmSx8()
	 
	 cLog += STR0121 + M->GAD_REGATE //" grv com "
 
	 dbSelectArea("GAV")
  dbSetOrder(1)
  If dbSeek(xFilial("GAV") + M->GAD_CODLOC + M->GAD_QUAINT + M->GAD_LEIINT)
 		RecLock("GAV",.F.)
    GAV->GAV_REGATE := M->GAD_REGATE
    GAV->GAV_NOME   := M->GAD_NOME
   MsUnlock()
  EndIf
  
  cLog += STR0122 + M->GAD_CODLOC + "/" + M->GAD_QUAINT + "/" + M->GAD_LEIINT //" Quarto/CC/Leito "
 EndIf
                                 
 // Inicio de gravação do atendimento
  If Inclui .Or. Altera
   RecLock("GAD", Inclui)
    M->GAD_FILIAL := xFilial("GAD")
    M->GAD_LOGARQ := HS_LogArq()
    M->GAD_ATENDE := SubStr(cUsuario, 7, 15)
    If Inclui
     M->GAD_DTLCUD := date()
     M->GAD_EXCLUI := "0"
     M->GAD_DATTRA := CTOD(" ")   
     M->GAD_DATREC := CTOD(" ")
     M->GAD_DATFEC := Ctod("")
     M->GAD_DATFAT := Ctod("")
     M->GAD_DATALT := Ctod("")
     M->GAD_TPALTA := Space(2)
    EndIf
    HS_GRVCPO("GAD")
   MsUnlock()
   
   cLog += STR0123 + M->GAD_ATENDE //" Usuario "
	 
   If Inclui
    If !Empty(M->GAD_QUAINT) //Grava Movimentação de Leito...
     DbSelectArea("GB1")
     RecLock("GB1",.T.)
      GB1->GB1_FILIAL := xFilial("GB1")
      GB1->GB1_REGATE := M->GAD_REGATE
      GB1->GB1_CODLOC := M->GAD_CODLOC
      GB1->GB1_QUARTO := M->GAD_QUAINT
      GB1->GB1_LEITO  := M->GAD_LEIINT
      GB1->GB1_DATAE  := DATE()
      GB1->GB1_HORAE  := TIME()
      GB1->GB1_LOGENT := HS_LogArq()
     MsUnlock()
     
     cLog += STR0124 + "-" + M->GAD_REGATE //" Mov.Leito "
    Endif
     
    If M->GAD_ATENDI == "0" // Internacao
     // Posiciona no Convenio
   	 If HS_SeekRet("GA9","M->GAD_CODCON",1,.f.,,,,,.t.)
	     // Posiciona no Leito
	     HS_SeekRet("GAV","M->GAD_REGATE",2,.f.,,,,,.t.)
	 			
	     // Lancamento da Taxa de Internacao
	     If HS_RCfgCP(M->GAD_CODCON, M->GAD_CODPLA, "_TXAINT") == "1"
	      // Busca no SX6 o Codigo da Taxa Padrao de Internacao
	      cTxaInt := GetMv("MV_TXAINT")
	 				
	      If HS_SeekRet("GAB","cTxaInt+M->GAD_CODCON+M->GAD_CODPLA",1,.f.,,,,,.t.)
	       DbSelectArea("GAL")
	       M->GAL_SEQDES := GetSXENum("GAL","GAL_SEQDES",,5)
	       ConfirmSx8()
	       DbSelectArea("GAL")
	    
	       RecLock("GAL",.T.)
	        GAL->GAL_FILIAL  := xFilial("GAL")
	        GAL->GAL_REGATE  := M->GAD_REGATE
	        GAL->GAL_CODCCU  := M->GAD_CCUINT
	        GAL->GAL_SEQDES  := M->GAL_SEQDES
	        GAL->GAL_CODTAX  := cTxaInt
	        GAL->GAL_QTDTAX  := 1
	        GAL->GAL_DATTAX  := M->GAD_DATATE
	        GAL->GAL_VALTAX  := GAB->GAB_VALVTX
	        GAL->GAL_CODPRE  := cHspPre
	        GAL->GAL_PCUTAX  := GAB->GAB_VALCTX
	        GAL->GAL_FLGDCI  := "0"
	        GAL->GAL_DSPBER  := If(GAV->GAV_TIPO="0","1","0")
	        GAL->GAL_GLOTAX  := "0"
	        GAL->GAL_CODCCI  := HS_CentLuc(M->GAD_CODCON, M->GAD_CCUINT)
	        GAL->GAL_LOGARQ  := HS_LogArq()
	       MsUnlock()
	       
	       cLog += STR0125 + M->GAL_SEQDES //" Taxa Int "
	      EndIf
      EndIf
	 			
	     // Lancamento da Diaria
	     If HS_SeekRet("GAB","M->GAD_CODDIA+M->GAD_CODCON+M->GAD_CODPLA",1,.f.,,,,,.t.)
	      DbSelectArea("GAL")
	      M->GAL_SEQDES := GetSXENum("GAL","GAL_SEQDES",,5)
	      ConfirmSx8()
   
	      RecLock("GAL",.T.)
	      GAL->GAL_FILIAL  := xFilial("GAL")
	      GAL->GAL_REGATE  := M->GAD_REGATE
	      GAL->GAL_CODCCU  := M->GAD_CCUINT
	      GAL->GAL_SEQDES  := M->GAL_SEQDES
	      GAL->GAL_CODTAX  := M->GAD_CODDIA
	      GAL->GAL_QTDTAX  := 1
	      GAL->GAL_DATTAX  := M->GAD_DATATE
	      GAL->GAL_VALTAX  := GAB->GAB_VALVTX
	      GAL->GAL_CODPRE  := cHspPre
	      GAL->GAL_PCUTAX  := GAB->GAB_VALCTX
	      GAL->GAL_FLGDCI  := "0"
	      GAL->GAL_DSPBER  := If(GAV->GAV_TIPO="0","1","0")
	      GAL->GAL_GLOTAX  := "0"
	      GAL->GAL_CODCCI  := HS_CentLuc(M->GAD_CODCON, M->GAD_CCUINT)
	      GAL->GAL_LOGARQ  := HS_LogArq()
	      MsUnlock()
	      
	      cLog += STR0126 + M->GAL_SEQDES //" Diaria "
	     EndIf
     EndIf
    Endif
   Endif
  Endif
 // final de gravação do atendimento 
Return(.T.)

///////////////////////////////
Static Function FS_SETOPT(nAba,lVz)
 If nAba == 4
  //if lVz
  aColsPro := Aclone(aCols)
  //Else
  // aColsMov   := Aclone( aCols )
  //Endif
 ElseIf nAba == 6
  aColsMov := Aclone(aCols)
 ElseIf nAba == 7
  aColsInt := Aclone(aCols)
 EndIf
Return(.T.)

// Validacao dos Gets
///////////////////////////////
Function HS_GetM01(nPar)
 Local nRegGAD := 0
 Local nIndGAD := 0
 Local cAlias  := Alias()
 Local lRetOk  := .F.
 Local lHSVPAM01 := ExistBlock("HSVPAM01")
 Local cGa9_TabPro := ""
 Local cSexoQuarto := ""
 
 If nPar == 0 // Data de Nascimento
  cGbhDtNasc := M->GAD_DTNASC
 Elseif nPar == 1 // Sexo
  cGbhSexo := M->GAD_SEXO
 Elseif nPar == 2 // Validacao do Campo Nome
  If Empty(M->GAD_NOME)
   HS_MsgInf(STR0049,STR0007,STR0005) //"O Nome do Paciente é Obrigatorio!"###"Atenção"###"Atendimento"###
   Return .f.
  Else
   dbSelectArea("GBH")
   DbSetOrder(1)
   If DbSeek(xFilial("GBH")+GAD->GAD_REGGER)
	   If SUBSTR(M->GAD_ATENDI,1,1) <> '6' // Nao for Recem-Nascido
	    If Alltrim(GBH->GBH_NOME) <> Alltrim(M->GAD_NOME)
	     HS_MsgInf(STR0107, STR0007, STR0005) //"O nome do paciente esta diferente do cadastro"###"Atenção"###"Atendimento"###
      Return .f.
	    Endif
	   Endif
   Endif
   dbSelectArea("GAD")
  Endif
 Elseif nPar == 3 // Nome do Responsalvel
  If SUBSTR(M->GAD_ATENDI,1,1)<>"6"
   If Empty(M->GAD_NOMRES)
	   M->GAD_NOMRES := M->GAD_NOME
	   o06:Refresh()
   Endif
  ELSE
   If Empty(M->GAD_NOMRES)
	   M->GAD_NOMRES := M->GAD_NOME
	   o06:Refresh()
   Endif
  Endif	
 Elseif nPar == 4  //Local de Atendimento
  If !HS_SeekRet("GCS","M->GAD_CODLOC",1,.f.,{"GAD_NOMLOC", "GAD_CCUINT"},{"GCS_NOMLOC", "GCS_CODCCU"},,,.t.)
   HS_MsgInf(STR0050,STR0007,STR0005) //"Local de Atendimento Invalido!"###"Atenção"###"Atendimento"###
   Return .f.
  Endif
  M->GAD_DESCCU := HS_RDescCC(M->GAD_CCUINT)
  cGcsCodLoc    := M->GAD_CODLOC
 Elseif nPar == 5  //Convenio
  If !HS_SeekRet("GA9","M->GAD_CODCON",1,.f.,"GAD_NOMCON","GA9_NREDUZ",,,.t.)
   HS_MsgInf(STR0051,STR0007,STR0005) //"Convenio Invalido!"###"Atenção"###"Atendimento"###
   Return .f.
  Else
   If Inclui
    If GA9->GA9_STATUS == "0"
	    HS_MsgInf(STR0052,STR0007,STR0005) //"Convenio Desativado. Acione o Suporte Microsiga!"###"Atenção"###"Atendimento"###
	    Return .f.
	   Endif
   Endif
   
   M->GAD_OBSCON := GA9->GA9_OBSERV //M->GAD_OBSCON := 'MSMM(GA9->GA9_OBSMEM,TamSx3("GA9_OBSERV")[1]'
  Endif
 Elseif nPar == 6  //Codigo da Empresa
  if SUBSTR(M->GAD_ACITRA,1,1)<>'1'
   If !Empty(M->GAD_CODEMP)
    If !HS_SeekRet("GAE","M->GAD_CODEMP",1,.f.,"GAD_EMPRES","GAE_NOME",,,.t.)
	    HS_MsgInf(STR0053,STR0007,STR0005) //"Empresa Invalida!"###"Atenção"###"Atendimento"###
	    Return .f.
	   Endif
   Endif
  Endif
 Elseif nPar == 7  //Codigo da Especialidade
  if !HS_SeekRet("SX5","'EM'+M->GAD_CODESP",1,.f.,"GAD_NOMESP","X5_DESCRI")
   HS_MsgInf(STR0054,STR0007,STR0005) //"Especialidade Invalida!"###"Atenção"###"Atendimento"###
   Return .f.
  Endif
 Elseif nPar == 8  //CRM do Médico
  If !HS_SeekRet("SRA","M->GAD_CODCRM",11,.f.,"GAD_NOMMED","RA_NOME",,,.t.)
   HS_MsgInf(STR0055,STR0007,STR0005) //"CRM Invalido!"###"Atenção"###"Atendimento"###
   Return .f.
  Endif
 Elseif nPar == 9  //Alteração do RGP
  IF Empty(M->GAD_REGGER)
	  HS_MsgInf(STR0056,STR0007,STR0005) //"O Nº de Registro Geral do Paciente é Obrigatório !"###"Atenção"###"Atendimento"###
	  Return .f.
  Else 
   DbSelectArea("GBH")
   DbSetOrder(1)
   if !DbSeek(xFilial("GBH")+M->GAD_REGGER)
	   HS_MsgInf(STR0057,STR0007,STR0005) //"RGP Invalido!"###"Atenção"###"Atendimento"###
	   Return .f.
   Else
    if substr(M->GAD_ATENDI,1,1)<>"6" 
     M->GAD_NOME   := GBH->GBH_NOME
	    If Inclui
	     M->GAD_NOMRES := GBH->GBH_NOME
	     M->GAD_TITCON := GBH->GBH_NOME
	    Endif   
   	Else	
     M->GAD_NOME := STR0108+GBH->GBH_NOME  //"RN DE "
    EndIf
   Endif        
    
   M->GAD_CLIFAT := GBH->GBH_CODCLI
   M->GAD_LOJA   := GBH->GBH_LOJA
   
   If lHSVPAM01
    lRet := Execblock("HSVPAM01",.f.,.f.,Nil)
    Return(lRet)
   Endif         
  Endif
 Elseif nPar == 10 //Data do Atendimento
  If Empty(M->GAD_DATATE)
   If !lM01Auto
    HS_MsgInf(STR0058,STR0007,STR0005) //"A Data do Atendimento é Obrigatória ! "###"Atenção"###"Atendimento"###
   EndIf 
   Return .f.
  EndIf
  
  If M->GAD_ATENDI == "3" // Retorno - Verifica validade do retorno
   DbSelectArea("GA9")
   DbSetOrder(1)
   DbSeek(xFilial("GA9") + M->GAD_CODCON)

   DbSelectArea("GAD")
   nRegGAD := RecNo()
   nIndGAD := IndexOrd()
   DbSetOrder(2)
   DbSeek(xFilial("GAD") + M->GAD_REGGER)
   lRetOk := .F.
   While !Eof() .And. GAD->GAD_FILIAL == xFilial("GAD") .And. GAD->GAD_REGGER == M->GAD_REGGER
    If (GAD->GAD_ATENDI ==           "1") .And. ; // Só são validos atendimento 1-Consulta
       (GAD->GAD_CODCRM == M->GAD_CODCRM) .And. ; // para o mesmo médico
       (GAD->GAD_CODCON == M->GAD_CODCON) .And. ; // para o mesmo convenio
       ((M->GAD_DATATE - GAD->GAD_DATATE) <= HS_RCfgCP(M->GAD_CODCON, M->GAD_CODPLA, "_NDIASR")) // Se a data do atendimento for menor ou igual ao maximo permitido pelo convenio
     lRetOk := .T.                  
     Exit
    EndIf
    DbSkip()
    Loop
   EndDo
   DbSetOrder(nIndGad)
   DbGoTo(nRegGAD)
   DbSelectArea(cAlias)        
   If !lRetOk
    If !lM01Auto
     HS_MsgInf(STR0078, STR0007, STR0005) //"Retorno não permitido, prazo maximo para retorno excedido"###"Atenção"###"Atendimento"###
    EndIf 
   EndIf
   Return(lRetOk)
  EndIf
 Elseif nPar == 11 //Hora do Atendimento
  if Empty(M->GAD_HORATE)
   HS_MsgInf(STR0059,STR0007,STR0005) //"O Horário do Atendimento é Obrigatória ! "###"Atenção"###"Atendimento"###
   Return .f.
  Elseif substr(M->GAD_HORATE,1,2) < '00' .OR. SUBSTR(M->GAD_HORATE,1,2) > '23' //ALTERADO POR MARCOTULL
   HS_MsgInf(STR0060,STR0007,STR0005) //"Hora Inválida! "###"Atenção"###"Atendimento"###
   Return .f.
  Elseif substr(M->GAD_HORATE,4,2) < '00' .OR. SUBSTR(M->GAD_HORATE,4,2) > '59'
   HS_MsgInf(STR0061,STR0007,STR0005) //"Minutos Inválidos ! "###"Atenção"###"Atendimento"###
   Return .f.
  endif
 Elseif nPar == 12  //Centro de Custo
  M->GAD_DESCCU := HS_RDescCC(M->GAD_CCUINT)
  if Empty(AllTrim(M->GAD_DESCCU)) .or. Vazio()
			HS_MsgInf(STR0062,STR0007,STR0005) //"Este Centro de Custo Não é Válido! "###"Atenção"###"Atendimento"###
   Return .f.
  EndIf
 Elseif nPar == 13  //Quarto
  If (Empty(M->GAD_QUAINT) .And. !Empty(cOld_QuaInt)) .Or. ;
     (!Empty(M->GAD_QUAINT) .And. !Empty(cOld_QuaInt) .And. (M->GAD_CODLOC # cOld_CodLoc .Or. M->GAD_QUAINT # cOld_QuaInt .Or. M->GAD_LEIINT # cOld_LeiInt))
   If HS_SeekRet("GAV","cOld_CodLoc + cOld_QuaInt + cOld_LeiInt", 1, .F.,,,,, .T.) .And. ;
      GAV->GAV_REGATE == Replicate("Z", Len(GAV->GAV_REGATE))
    DbSelectArea("GAV")
	   RecLock("GAV", .F.)
	    GAV->GAV_REGATE := Space(Len(GAV->GAV_REGATE))
	    GAV->GAV_NOME   := Space(Len(GAV->GAV_NOME  ))
	   MsUnlock()
	   DbSelectArea("GAD")
   Endif
  Endif
  
  If Vazio()
   M->GAD_LEIINT := Space(Len(GAD->GAD_LEIINT))
   Return(.T.)
  EndIf 
  
  If !HS_SeekRet("GAV","M->GAD_CODLOC+M->GAD_QUAINT+M->GAD_LEIINT", 1, .F.,,,,, .T.)
   HS_MsgInf(STR0063,STR0007,STR0005) //"Este Quarto Não é Válido! "###"Atenção"###"Atendimento"
   Return(.F.)
  Else
   If !Empty(GAV->GAV_REGATE) .And. !(GAV->GAV_REGATE == Replicate("Z", Len(GAV->GAV_REGATE))) .And. GAV->GAV_REGATE # M->GAD_REGATE
	   HS_MsgInf(STR0064,STR0007,STR0005) //"Quarto Ocupado!"###"Atenção"###"Atendimento"
	   Return .f.
   Endif
		 cSexoQuarto := HS_Sexo_Quarto(M->GAD_CODLOC, M->GAD_QUAINT)
   If !Empty(cSexoQuarto) .And. cSexoQuarto != "2" .And. cSexoQuarto != Posicione("GBH", 1, xFilial("GBH") + M->GAD_REGGER, "GBH_SEXO")
    HS_MsgInf(STR0109+X3COMBO("GAV_SEXO",cSexoQuarto)+" !",STR0007,STR0005) //"Quarto inválido - já ocupado por paciente de sexo "###"Atenção"###"Continuar"###"Cancelar"###"Atendimento"
    Return .f.
   Else
    DbSelectArea("GAV")
    RecLock("GAV",.f.)
    GAV->GAV_REGATE := Replicate("Z", Len(GAV->GAV_REGATE)) //M->GAD_REGATE
    GAV->GAV_NOME   := STR0113 + M->GAD_NOME //"Criando atdto do pac. "
    MsUnlock()
    DbSelectArea("GAD")         
    cOld_CodLoc := M->GAD_CODLOC 
    cOld_QuaInt := M->GAD_QUAINT
    cOld_LeiInt := M->GAD_LEIINT
   EndIf 
  Endif
 Elseif nPar == 14  //Tipo de Acomodação
  if !HS_SeekRet("SX5","'TL'+M->GAD_TIPACO",1,.f.,"GAD_DESTPA","X5_DESCRI",,,.t.)
   HS_MsgInf(STR0065,STR0007,STR0005) //"Este Tipo de Acomodação Não é Válido!"###"Atenção"###"Atendimento"
   Return .f.
  Endif
 Elseif nPar == 15  //Diárias do Convênio              
  If !HS_SeekRet("GAB", "M->GAD_CODDIA+M->GAD_CODCON+M->GAD_CODPLA", 1, .F.,,,,, .T.) .Or. Vazio()
   HS_MsgInf(STR0066,STR0007,STR0005) //"Este Código de Diária Não é Válido!"###"Atenção"###"Atendimento"
   Return .f.
  Else
   HS_SeekRet("GAA","M->GAD_CODDIA",1,.f.,"GAD_DESTXD","GAA_DESC",,,.t.)
   DbSelectArea("GAA")
  Endif
 Elseif nPar == 16 // Plano do Convenio
  If !HS_SeekRet("GCM", "M->GAD_CODCON + M->GAD_CODPLA", 1, .F., "GAD_DESPLA", "GCM_DESPLA")
   HS_MsgInf(STR0114, STR0007,STR0005) //"Atenção" //"Plano inválido"###"Atendimento"
   Return .f.
  Else
   M->GAD_TABPRO := HS_RCfgCP(M->GAD_CODCON, M->GAD_CODPLA, "_TABPRO", M->GAD_DATATE)
   M->GAD_DESTPR := Posicione("SX5", 1, xFilial("SX5") + M->GAD_TABPRO, "X5_DESCRI")
  EndIf
 Elseif nPar == 17 // Padrão de Conforto
  M->GAD_ACITRA := SUBSTR(M->GAD_ACITRA,1,1)
 Elseif nPar == 18 // Código da Clínica
  M->GAD_CODCLI := SUBSTR(M->GAD_CODCLI,1,1)
 Elseif nPar == 19 // Tipo de Atendimento
  M->GAD_ATENDI := SUBSTR(M->GAD_ATENDI,1,1)
  
  If M->GAD_ATENDI $ '06'
   lWhenInt := .t.
  Else
   lWhenInt := .f.
  EndIf
  
  If M->GAD_ATERPD == "1" /*Atendimento Rapido*/ .And. M->GAD_ATENDI == "0"
   HS_MsgInf(STR0076, STR0007, STR0005) //"Para atendimento rapido não é permitido internação"###"Atenção"###"Atendimento"
   Return(.F.)
  EndIf
  
  cGcyAtendi := IIf(M->GAD_ATENDI $ "0/6", "0", IIf(M->GAD_ATENDI $ "1/3", "1", "2"))
  cGcsTipLoc := IIf(cGcyAtendi == "0", "34", cGcyAtendi)
 Elseif nPar == 20 // Tipo de Internação
  M->GAD_TIPINT := SUBSTR(M->GAD_TIPINT,1,1)
 Elseif nPar == 21 // Reinternação
  M->GAD_REINTE := SUBSTR(M->GAD_REINTE,1,1)
 Elseif nPar == 23  //Tipo de Alta
  if !HS_SeekRet("SX5","'T0'+M->GAD_TPALTA",1,.f.,"GAD_DESALT","X5_DESCRI",,,.t.)
   HS_MsgInf(STR0070,STR0007,STR0005) //"Tipo de Alta Invalido!"###"Atenção"###"Atendimento"
   Return .f.
  Endif
 ElseIf nPar == 24 // Atendimento Rapido
  If M->GAD_ATERPD == "1"
   M->GAD_ATENDI := "1"
  EndIf
 ElseIf nPar == 25 // Tabela de procedimento
  If !HS_SeekRet("SX5", "'TP' + M->GAD_TABPRO", 1, .F., "GAD_DESTPR", "X5_DESCRI")
   HS_MsgInf(STR0115, STR0007,STR0005) //"Atenção" //"Tabela de procedimento não cadastrada"###"Atendimento"
   Return .f.                                                   
  Else
   cGa9_TabPro := HS_RCfgCP(M->GAD_CODCON, M->GAD_CODPLA, "_TABPRO", M->GAD_DATATE)
   If (cGa9_TabPro # M->GAD_TABPRO) .And. !HS_SeekRet("GC6", "M->GAD_CODCON + M->GAD_TABPRO", 1, .F.)
    HS_MsgInf(STR0116 + M->GAD_TABPRO + STR0117 + M->GAD_CODCON, STR0007,STR0005) //"Atenção" //"Tabela de procedimento "###" não pode ser usada com o convenio "###"Atendimento"
    Return .f.                                                   
   EndIf
  EndIf 
 Endif
Return(.t.)

Function HS_RETLEI()
 If Inclui          
  If (HS_SeekRet("GAV","cOld_CodLoc + cOld_QuaInt + cOld_LeiInt"      , 1, .F.,,,,, .T.) .And. GAV->GAV_REGATE == Replicate("Z", Len(GAV->GAV_REGATE))) .Or. ;
     (HS_SeekRet("GAV","M->GAD_CODLOC + M->GAD_QUAINT + M->GAD_LEIINT", 1, .F.,,,,, .T.) .And. GAV->GAV_REGATE == Replicate("Z", Len(GAV->GAV_REGATE)))
   DbSelectArea("GAV")
   RecLock("GAV",.f.)
    GAV->GAV_REGATE := Space(Len(GAV->GAV_REGATE))
    GAV->GAV_NOME   := Space(Len(GAV->GAV_NOME  ))
    GAV->GAV_OBSERV := Space(Len(GAV->GAV_OBSERV))
    GAV->GAV_LOGARQ := Space(Len(GAV->GAV_LOGARQ))
   MsUnlock()
  Endif
 Endif
Return(Nil)
         
Function HSM1_LEG()
 Local lHsM1Leg := ExistBlock("HSM01LEG")
 Local aLegM01 := {} 
                                         
 aLegM01 := {{"BR_LARANJA" , STR0133}, ; //"At. Recem-nascido"
             {"BR_BRANCO"  , STR0134}, ; //"At. Recem-nascido c/ alta"
             {"BR_VERMELHO", STR0085}, ; //"At. Normal, Conta c/ Alta e Fechada"
             {"BR_AMARELO" , STR0086}, ; //"At. Normal, Conta c/ Alta e não Fechada"
             {"BR_VERDE"   , STR0087}, ; //"At. Normal, Conta Aberta"
             {"BR_PRETO"   , STR0088}, ; //"At. Rapido, Conta c/ Alta e Fechada"
             {"BR_MARROM"  , STR0089}, ; //"At. Rapido, Conta c/ Alta e não Fechada"
             {"BR_AZUL"    , STR0090}, ; //"At. Rapido, Conta Aberta"
             {"BR_CINZA"   , STR0131}}   //"Atendimento cancelado"
 
 If lHsM1Leg
  aLegM01 := Execblock("HSM01LEG", .F., .F., aLegM01)
 Endif       

 BrwLegenda(cCadastro, STR0075, aLegM01) //"Legenda"
Return(.T.)

Static Function FS_RetPac()      
 Local nGAD_REGGER := aScan(oMnu1:AGETS, {|aVet| "GAD_REGGER" $ aVet})
 oFolder:SetOption(1) // Atendimento
 M->GAD_DTNASC := GBH->GBH_DTNASC
 M->GAD_SEXO   := GBH->GBH_SEXO  
 If oMnu1:nCtrl == nGAD_REGGER // Se o campo GAD_REGGER estiver com o fóco
  M->GAD_REGGER := GBH->GBH_CODPAC
 EndIf
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ SENHA    º Autor ³  Suporte Rdmake    º Data ³  02/06/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Programa para valida‡Æo de senha quando do momento de fina-º±±
±±º          ³ lizar documentos                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAQDO                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HS_SENHA()
 Local cSenHsp := Space(6)
 Local cUsuHsp := Space(15)
 Local llPassW := .F.
 
 DEFINE MSDIALOG oDlgSenha TITLE STR0094 FROM 0,0 TO 120,320 PIXEL                             //"Senha"
  @ 010,002 Say OemToAnsi(STR0095) Size 050, 009 PIXEL COLOR CLR_BLUE //"Nome do Usuario: "
  @ 010,055 MSGet oEdit1 var cUsuHsp Size 100, 009 OF oDlgSenha PIXEL COLOR CLR_BLACK  
  @ 025,002 Say OemToAnsi(STR0096) Size 050, 009 PIXEL COLOR CLR_BLUE //"Senha do Usuario: "
  @ 025,055 MSGet oEdit2 var cSenHsp PASSWORD Size 100, 009 OF oDlgSenha PIXEL COLOR CLR_BLACK  
  oBtn1 := tButton():New(040, 55, STR0097, oDlgSenha, {|| QdoPsw(cUsuHsp, cSenHsp, @llPassW)}, 048, 014,,,, .T.)  // Encaixar //"Confirmar"
 ACTIVATE MSDIALOG oDlgSenha CENTERED
 
 PswOrder(2)
 PswSeek(SubStr(cUsuario,7, 15),.T.)
 PswName(cSenha)
Return(llPassW)

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³Valida a senha digitada                                              ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function QdoPsw(cUsuHsp, cSenHsp, llPassW)
 Local i := 0
 Local _daduser  :=_grupo:={}

 PswOrder(2)

 If PswSeek(cUsuHsp, .T.)
  _daduser := PswRet(1)
  _grupo := Array(len(_daduser[1,10]))
  PswOrder(1)
  For i := 1 to len(_daduser[1,10])
   If PswSeek(_daduser[1,10,i], .f.)
    _grupo[i] := PswRet(NIL)
    If AllTrim(_grupo[i,1,2]) == STR0098  //"Administradores"
     PswOrder(2)
     If PswSeek(cUsuHsp,.T.)
      If PswName(cSenHsp)
       llPassW := .T.
      Else
       HS_MsgInf(STR0099,STR0007,STR0094) //"A senha esta incorreta!"###"Atencao",###"Senha"
      EndIf
     EndIf
    Else
	   HS_MsgInf(STR0100,STR0007,STR0094) //"Este usuario nao tem permissao de administrador!"###"Atencao"###"Senha"
	 llPassW:=.F.
    EndIf                  
   Endif
  next                  
 Else
  HS_MsgInf(OemToAnsi(STR0101),OemToAnsi(STR0007),STR0094)   //"Usu rio nao cadastrado!"###"Atenção"###"Senha"
 Endif                                                               
 oDlgSenha:End()
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HS_REGGER º Autor ³ Rodrigo Xavier     º Data ³Outubro/2003 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica se o paciente nao esta internado.                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HS_REGGER()
 Local aArea := GetArea(), cMV_TALTABL := AllTrim(GetMV("MV_TALTABL")), cTPAtu := "", nRecAte := 0 
 Local aHeadOld := {}, aColsOld := {}, oDlgTA, nOpcTA := 1, lInter := .F.
 Local cAlias   := IIf(SubStr(FunName(), 1, 6) == "HSPM24", "GCY", "GAD")
 Local nOrdSAlt := IIf(SubStr(FunName(), 1, 6) == "HSPM24",     3,    25)
 Local cPArq := cAlias + "->" + PrefixoCpo(cAlias), cPMem := "M->" + PrefixoCpo(cAlias)
  
 If &(cPMem + "_ATENDI") # "6"
  DBSelectArea(cAlias)
  DBSetOrder(nOrdSAlt)
  If DBSeek(xFilial(cAlias) + &(cPMem +"_REGGER") + " ")
   While !Eof() .And. &(cPArq + "_REGGER") == &(cPMem + "_REGGER") .And. Empty(&(cPArq + "_DATALT"))
    If &(cPArq + "_ATENDI") # "6" // Internação recem-nascido
     lInter := .T.
     Exit
    EndIF   
    
    DbSkip()
   End   
   
   If lInter
    HS_MsgInf(STR0103,STR0007,STR0005) //"Este paciente so podera ser atendido apos ter recebido alta!"###"Atencao!"###"Atendimento"
    &(cPMem + "_NOME"  ) := Space(Len(&(cPArq + "_NOME"  )))
    &(cPMem + "_NOMRES") := Space(Len(&(cPArq + "_NOMRES")))
    If cAlias == "GAD"
     &(cPMem + "_TITCON") := Space(Len(&(cPArq + "_TITCON")))
     &(cPMem + "_CLIFAT") := Space(Len(&(cPArq + "_CLIFAT")))
    EndIf 
    restArea(aArea)
    Return(.F.)
   EndIf 
  EndIf           
 EndIf 
 
 If &(cPMem + "_ATENDI") $ "06" // Internação e RN
  If Type("aHeader") # "U" 
   aHeadOld := aClone(aHeader)
  EndIf
  
  If Type("aCols") # "U" 
   aColsOld := aClone(aCols)
  EndIf 
 
  aCols := {}                                                            
               
  DbSelectArea(cAlias)
  DbSetOrder(2)
  nRecAte := RecNo()
  While Len(cMV_TALTABL) > 0     
   cTPAtu := SubStr(cMV_TALTABL, 1, At("/", cMV_TALTABL))
   DbSeek(xFilial(cAlias) + &(cPMem + "_REGGER") + PadR(SubStr(cTPAtu, 1, Len(cTPAtu) - 1), Len(&(cPArq + "_TPALTA"))))
   If Found()
    aAdd(aCols, {&(cPArq + "_DATATE"), &(cPArq + "_REGATE"), Posicione("SX5", 1, xFilial("SX5") + "T0" + PadR(SubStr(cTPAtu, 1, Len(cTPAtu) - 1), Len(SX5->X5_CHAVE)), "X5_DESCRI"), .F.})
   EndIf
   cMV_TALTABL := StrTran(cMV_TALTABL, cTPAtu, "")
  EndDo
  DbGoTo(nRecAte)
 
  If Len(aCols) > 0
   aHeader := {}
   aAdd(aHeader, {STR0132, "dDatAte", "@D", 08, 0, ".F.", "", "D", "xxx", "V", "", ""}) //"Data"
   aAdd(aHeader, {STR0005, "nRegAte", "@!", 06, 0, ".F.", "", "C", "xxx", "V", "", ""}) //"Atendimento"###"Atendimento"
   aAdd(aHeader, {STR0105, "cDesAlt", "@!", 30, 0, ".F.", "", "C", "xxx", "V", "", ""}) //"Tipo de Alta"
    
   DEFINE MSDIALOG oDlgTA TITLE STR0106 FROM 0,0 TO 200,400 PIXEL //"Altas Indevidas"
    HS_MultiL(12, 0, 100, 200, .F., .F.,,,, oDlgTA)
   ACTIVATE MSDIALOG oDlgTA CENTERED ON INIT EnchoiceBar(oDlgTA, {|| nOpcTA := 1, oDlgTA:End()}, {|| nOpcTA := 0, oDlgTA:End()})
  EndIf
                           
  If Type("aHeader") # "U" 
   aHeader := aClone(aHeadOld)
  EndIf
  
  If Type("aCols") # "U"  
   aCols   := aClone(aColsOld)
  EndIf 
 EndIf
 restArea(aArea)
Return(IIf(nOpcTA == 1, .T., .F.))