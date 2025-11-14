#INCLUDE "HSPAHM30.CH"
#INCLUDE "PROTHEUS.CH"
/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥HSPAHM30  ∫ Autor ≥ MARCELO JOSE       ∫ Data ≥  13/01/05   ∫±±
±±∫          |Alteracao ∫ Autor | MARIO ARIZONO      ∫ Data |  26/09/05   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ POSTO DE ENFERMAGEM                                        ∫±±
±±∫          ≥Alteracao feita no dia 26/09: Retir. func. geraX1 e         ∫±±
±±∫          |validacao do campo Tipo de alta como obrigatorio.           ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP6 IDE                                                    ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±± 
±±≥         ATUALIZACOES SOFRIDAS DESDE A CONSTRUÄAO INICIAL.             ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Programador ≥ Data   ≥ BOPS ≥  Motivo da Alteracao                     ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥MARIO ARIZON|26/09/05≥XXXXXX≥                                          ≥±±
±±≥MARCELO JOSE≥24/02/06≥XXXXXX≥ ALTARACOES PARA INCLUSAO DO CAMPO OBTDOC ≥±±
±±≥            |        ≥      ≥                                          ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
 Function HSPAHM30()
 Local bKeyF12   := SetKey(VK_F12, {|| FS_FilM30(.T.) } )
 Private cFilM30 := ""
 Private cPerg1      := "HSPM30"
 Private cPerg2      := "HSPTRA"
 Private cSetPerg    := "  "
 Private lFilGm1     := .T.  /* SELECIONA FUNCIONARIO QUE PODE ENTRAR NO SETOR */
 Private cGcsTipLoc  := "38" /* SELECIONA SETOR DE ENFERMAGEM E CIRURGICO      */
 Private cGcsCodLoc  := ""
 PRIVATE cGcyAtendi  := "0"
 Private cCadastro   := STR0001 //"MOVIMENTACAO DO POSTO DE ENFERMAGEM"
 Private aRotina     := { {STR0002,"axPesqui"   , 0, 1},; //"Pesquisar"
                          {STR0003,"HS_M30ALT('GAV', GAV->(RecNo()), 2)", 0, 4},; //"Alta"
                          {STR0004,"HS_M30SAI"  , 0, 3},; //"Saida"
                          {STR0005,"HS_M30LIB"  , 0, 3},; //"Libera Leito"
                          {STR0006,"HS_M30TRA"  , 0, 3},; //"Transferencia"
                          {STR0045,"HS_M30DES"  , 0, 4},;  //"Despesas"
                          {STR0009,"HS_M30CAL"  , 0, 3},; //"Cancela Alta"
                          {STR0010,"HS_M30CSA"  , 0, 3},; //"Cancela Saida"
                          {STR0043,"HSPAHM33"   , 0, 4},; //"Dieta do Paciente"
                          {STR0053,"HS_RNaM30"  , 0, 2},; //"RN"  
                          {STR0055,"HS_PESMED"  , 0, 1},; //"Profissional"
                          {STR0050,"HS_RELM30"  , 0, 2},; //"Docs/Relat."	 
                          {STR0011,"HS_LegPos()", 0, 1}} //"Legenda"
                          
 Private cDelFunc    := ".T." /* Validacao para a exclusao. Pode-se utilizar ExecBlock */
 
 aCor   := {{"GAV->GAV_STATUS == '0' .Or. GAV->GAV_STATUS == ' ' " , "BR_VERDE"   },;
            {"GAV->GAV_STATUS == '2'"                              , "BR_AMARELO"},;
            {"GAV->GAV_STATUS == '1'"                              , "BR_MARROM"  },;
            {"GAV->GAV_STATUS == '3'"                              , "BR_BRANCO"  },;
            {"GAV->GAV_STATUS == '4'"                              , "BR_PRETO"   },;
            {"GAV->GAV_STATUS == '5'"                              , "BR_CINZA"  }}
          
 DbSelectArea("GAV")
 DbSetOrder(1)
 If FS_FilM30(.F.)
  mBrowse(6, 1, 22, 75, "GAV",,,,,, aCor,,,,,,,, cFilM30)
 Endif 
 
Return(NIL)

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Legenda da movimentacao                                                 ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Function HS_LegPos()
 BrwLegenda(cCadastro, STR0011, {{"BR_VERDE"   , STR0012}   ,; //"LEGENDA"###"Leito Livre"
                                 {"BR_AMARELO", STR0013} ,; //"Com Alta"
                                 {"BR_BRANCO"  , STR0014} ,; //"Limpeza"
                                 {"BR_PRETO"   , STR0015} ,; //"Interditado"
                                 {"BR_CINZA"   , STR0016} ,; //"Uso Reservado"
                                 {"BR_MARROM"  , STR0017}})  //"Ocupado"
                     			  
 Return(.T.)
/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±      MOVIMENTACAO DE ALTA                                               ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
FUNCTION HS_M30ALT(cAlias, nReg, nOpc, aCposBrw, lAuto, cRegAte, lVldLeito)
 Local oDlgAlt
 Local lOk 	    := .F.
 Local aArea    := GetArea()
 Local nOpcA    := 0
 Local aCposEsc := {"GCY_DATALT","GCY_HORALT","GCY_TPALTA","GCY_DESALT","GCY_CIDALT","GCY_DESCID","GCY_CIDCMP","GCY_DESCMP",;
                    "GCY_CDESTI", "GCY_DDESTI","GCY_CRMALT","GCY_MEDALT","GCY_OBSALT","GCY_OBTDOC"}
                    
 Local lRN      := (GAV->GAV_RESERV $ '012345')
 
 Default lAuto     := .F.
 Default cRegAte   := ""                               
 Default lVldLeito := .T.
 Private aTela := {}, aGets := {} 

 If !lAuto .Or. Empty(cRegAte)
  If GAV->GAV_STATUS != "1"
   If GAV->GAV_STATUS == "2"
   	HS_MsgInf(STR0018,STR0019,STR0058) //"Paciente ja Esta de Alta...Operacao Cancelada."###"Atencao" //"MOVIMENTACAO DE ALTA"
   Else	
   	HS_MsgInf(STR0020,STR0019,STR0058) //"Movimentacao de Alta Invalida...Operacao Cancelada."###"Atencao" //"MOVIMENTACAO DE ALTA"
   EndIf	
   Return(Nil)
  Endif
 EndIF     
 
 
 DbSelectArea("GCY")
 DbSetOrder(1)
 DbSeek(xFilial("GCY") + IIf(!lAuto .Or. Empty(cRegAte), GAV->GAV_REGATE, cRegAte)) 
 
 If GCY->GCY_TPALTA == "99"
  HS_MsgInf(STR0054,STR0019,STR0058) //"Paciente nao pode receber alta pois o atendimento foi cancelado"###"Atencao" //"MOVIMENTACAO DE ALTA"
  Return(Nil)
 EndIf 
  
 DbSelectArea("GAI")
 DbSetOrder (2)
 DbSeek (xFilial("GAI")+GCY->GCY_REGATE)
 
 While !EOF() .AND. GAI->GAI_FILIAL == xFilial("GCY") .AND. GAI->GAI_REGATE == GCY->GCY_REGATE
  If GAI->GAI_FLGATE $ '01'
   HS_MsgInf(STR0052,STR0019,STR0058) // "Paciente nao pode receber alta pois possui solicitacoes em aberto" ,###"Atencao" //"MOVIMENTACAO DE ALTA"
   Return(Nil)
  Endif
  Dbskip()
 End  
 	
 RegToMemory("GCY",(nOpc == 3))
 M->GCY_DATALT := DDATABASE
 M->GCY_HORALT := TIME()
 M->GCY_CRMALT := GCY->GCY_CODCRM 
 M->GCY_MEDALT := Posicione("SRA",11,xFilial("SRA")+M->GCY_CRMALT,"RA_NOME")

 DEFINE MSDIALOG oDlgAlt TITLE Alltrim(GAV->GAV_NOME) FROM 120,000 TO 450,700 OF oMainWnd PIXEL

 Enchoice("GCY",,nOpc, , , ,aCposEsc ,{14,03,160,350},,,,,,,,,,,.T.)


 ACTIVATE MSDIALOG oDlgAlt CENTERED ON INIT EnchoiceBar(oDlgAlt, {||nOpcA:=1,IIF(Obrigatorio(aGets,aTela).AND. FS_VldLeito(lVldLeito, lRN),;
                                                                     oDlgAlt:End(),nOpcA:=0)},;
                                                                 {||oDlgAlt:End() } )
 
 RestArea(aArea)
Return(Nil)
/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± FUNCAO VALIDA LEITO                                                     ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function FS_VldLeito(lVldLeito, lRN)
 Local   lRet := .T., cPar := AllTrim(GetMv("MV_TPALTA")) 
 Default lRN  := .F.
 
 If Empty(M->GCY_TPALTA)
  HS_MsgInf(STR0051,STR0019,STR0059)  //"Por favor, informe o tipo da alta"//###"Atencao" //"VALIDA LEITO"
  Return(.F.)
 Else

		If M->GCY_TPALTA $ cPar /* alta por obito */
   If Empty(M->GCY_OBTDOC)
    HS_MsgInf(STR0060, STR0019,STR0059) //###"Atencao"   //"Para o Tipo de Alta Obito o Campo No. Doc Obito tem que ser preenchido obrigatoriamente..."###"VALIDA LEITO"
    Return(.F.)   
   EndIf 
  EndIf
  
 Endif 

 Begin Transaction
  
  If !lRN
   DbSelectArea("GCY")
   DbSetOrder(1)
   RecLock("GCY", .F.)
    GCY->GCY_CDESTI := M->GCY_CDESTI
    GCY->GCY_CRMALT := M->GCY_CRMALT
   MsUnLock()
  Endif 
  
  If lVldLeito
   lRet := HS_GrvMovH(GAV->GAV_REGATE, GAV->GAV_CODLOC, GAV->GAV_QUARTO, GAV->GAV_LEITO, "1", M->GCY_DATALT, M->GCY_HORALT, M->GCY_TPALTA, M->GCY_CIDALT, M->GCY_CIDCMP,,,lRN, GAV->GAV_RESERV)
   If M->GCY_ATENDI == "2" //Pronto Atendimento - Da Saida e Libera Leito
    lRet := HS_GrvMovH(GAV->GAV_REGATE, GAV->GAV_CODLOC, GAV->GAV_QUARTO, GAV->GAV_LEITO, "2", M->GCY_DATALT, M->GCY_HORALT,,,,,,lRN, GAV->GAV_RESERV)
    lRet := HS_GrvMovH("", GAV->GAV_CODLOC, GAV->GAV_QUARTO, GAV->GAV_LEITO, "3", M->GCY_DATALT, M->GCY_HORALT,,,,,,lRN, GAV->GAV_RESERV)
    lRet := HS_GrvMovH("", GAV->GAV_CODLOC, GAV->GAV_QUARTO, GAV->GAV_LEITO, "4", M->GCY_DATALT, M->GCY_HORALT,,,,,,lRN, GAV->GAV_RESERV)
    lRet := HS_GrvMovH("", GAV->GAV_CODLOC, GAV->GAV_QUARTO, GAV->GAV_LEITO, "5", M->GCY_DATALT, M->GCY_HORALT,,,,,,lRN, GAV->GAV_RESERV)
   EndIf 
  Else
   HS_GrvAlta(M->GCY_REGATE, M->GCY_TPALTA, M->GCY_DATALT, M->GCY_HORALT, M->GCY_CIDALT, M->GCY_CIDCMP,, lRN, GAV->GAV_RESERV)
  EndIf 
  
  DbSelectArea("GCZ")
  DbSetOrder(2)
  DbSeek(xFilial("GCZ") + GCY->GCY_REGATE)
  While !Eof() .And. GCZ->GCZ_FILIAL == xFilial("GCZ") .And. GCZ->GCZ_REGATE == GCY->GCY_REGATE
   If GCZ->GCZ_STATUS == "0" .And. Empty(GCZ->GCZ_DCPARF)
    RecLock("GCZ", .F.)
     GCZ->GCZ_DCPARF := M->GCY_DATALT
    MsUnLock()
   Endif
   DbSkip()
  End
  
  If lRet .And. Type("__cFExAlta") <> "U"  //Funcao Extra da Alta
   lRet := &(__cFExAlta)
  Endif 
  
 End Transaction
 

Return(lRet)

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± LANCAMENTO DAS DESPESAS                                                 ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
FUNCTION HS_M30DES()
 DbSelectArea("GCY")
 DbSetOrder(1)
 If !dbSeek(xFilial("GCY") + GAV->GAV_REGATE)
	 HS_MsgInf(STR0046,STR0047,STR0061)  //"N„o h· registro de atendimento para esta guia. Chame o suporte."###"InconsistÍncia" //"Lancamento das Despesas"
 Else
 	HS_CtrlM24({GCY->GCY_ATENDI, GCY->GCY_REGATE, "P", 7, GAV->GAV_CODLOC, ""})
 EndIf

 DbSelectArea("GAV")
Return(nil)

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±      MOVIMENTACAO DE SAIDA                                              ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/ 
FUNCTION HS_M30SAI(cAlias,nReg,nOpc)

 IF GAV->GAV_STATUS != "2"
 	HS_MsgInf(STR0021,STR0019,STR0062) //"Opcao invalida...Operacao cancelada."###"Atencao" //"MOVIMENTACAO DE SAIDA"
 	Return(Nil)
 ENDIF

 If GAV->GAV_RESERV$"012345"
 	HS_MsgInf(STR0044,STR0019,STR0062) //"Operacao nao permitida para Recem Nascido !",###"Atencao" //"MOVIMENTACAO DE SAIDA"
 	Return Nil
 Endif

 If APMSGYESNO(STR0022+Alltrim(GAV->GAV_NOME)) //"Confirma a Saida do Paciente "
  Begin Transaction
   HS_GrvMovH(GAV->GAV_REGATE, GAV->GAV_CODLOC, GAV->GAV_QUARTO, GAV->GAV_LEITO, "2", dDataBase, Time())
  End Transaction
  
 Endif
Return(Nil)


/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±      CANCELAMENTO DA ALTA                                               ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
FUNCTION HS_M30CAL(cAlias,nReg,nOpc)
 Local cArqOld
  
 IF GAV->GAV_STATUS <> "2"
 	HS_MsgInf(STR0023,STR0019,STR0063) //"Leito Impossibilitado ...Operacao cancelada."###"Atencao" //"CANCELAMENTO DA ALTA"
 	Return(Nil)
 ENDIF

 IF APMSGYESNO(STR0024+Alltrim(GAV->GAV_NOME)) //"Confirma o Cancelamento da Alta ? "                                        
  Begin Transaction 
   cArqOld := Alias()
   DbSelectArea("GCY")
   DbSetOrder(1)
   If DbSeek(xFilial("GCY") + GAV->GAV_REGATE )
    RecLock("GCY", .F.)
     GCY->GCY_CDESTI := SPACE(TamSx3("GCY_CDESTI")[1])
     GCY->GCY_CRMALT := SPACE(TamSx3("GCY_CRMALT")[1])
     GCY->GCY_OBTDOC := SPACE(TamSx3("GCY_OBTDOC")[1])     
    MsUnLock()           
   EndIf
   DbSelectArea(cArqOld)
   HS_GrvMovH(GAV->GAV_REGATE, GAV->GAV_CODLOC, GAV->GAV_QUARTO, GAV->GAV_LEITO, "6", dDataBase, Time(), "", "", "", .F., .F.)
  End Transaction
  
 EndIf   
Return(Nil) 

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±      CANCELAMENTO DA SAIDA                                              ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
FUNCTION HS_M30CSA(Alias,nReg,nOpc)
 IF GAV->GAV_STATUS <> "3" .Or. Empty(GAV->GAV_REGATE)
 	HS_MsgInf(STR0023,STR0019,STR0064) //"Leito Impossibilitado ...Operacao cancelada."###"Atencao" //"CANCELAMENTO DA SAIDA"
 	Return(Nil)
 ENDIF
 
 IF APMSGYESNO(STR0025+Alltrim(GAV->GAV_NOME)) //"Confirma o Cancelamento da Saida ? "
  Begin Transaction
   HS_GrvMovH(GAV->GAV_REGATE, GAV->GAV_CODLOC, GAV->GAV_QUARTO, GAV->GAV_LEITO, "7", dDataBase, Time(),,,, .F., .F.)
  End Transaction
  
 EndIf   
Return(Nil)

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±      LIBERACAO DO LEITO                                                 ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
FUNCTION HS_M30LIB(cAlias,nReg,nOpc)
 Local lRN := (GAV->GAV_RESERV$"012345")
 If funname() == "HSPAHM30"
  IF GAV->GAV_STATUS == "0" .Or. GAV->GAV_STATUS == "1" .Or. GAV->GAV_STATUS == "2" .Or. GAV->GAV_STATUS == "4"
   IF GAV->GAV_STATUS == "0" .OR. GAV->GAV_STATUS == " "
    HS_MsgInf(STR0026,STR0019,STR0065) //"Leito JA Esta Liberado..."###"Atencao" //"LIBERACAO DO LEITO"
   ElseIf GAV->GAV_STATUS == "4"
    HS_MsgInf(STR0027,STR0019,STR0065) //"Leito Esta Interditado...Operacao cancelada."###"Atencao" //"LIBERACAO DO LEITO"
   Else
  	 HS_MsgInf(STR0029,STR0019,STR0065) //"Leito impossibilitado de Liberacao ...Operacao cancelada."###"Atencao" //"LIBERACAO DO LEITO"
   EndIf
 	 Return(Nil)
  ENDIF
 
  IF APMSGYESNO(STR0030) //"Confirma a Liberacao do Leito ?"  

   Begin Transaction
 
    HS_GrvMovH(GAV->GAV_REGATE, GAV->GAV_CODLOC, GAV->GAV_QUARTO, GAV->GAV_LEITO, "3", dDataBase, Time(),,,,,, lRN, GAV->GAV_RESERV)
    HS_GrvMovH("", GAV->GAV_CODLOC, GAV->GAV_QUARTO, GAV->GAV_LEITO, "4", dDataBase, Time(),,,,,, lRN, GAV->GAV_RESERV)
    HS_GrvMovH("", GAV->GAV_CODLOC, GAV->GAV_QUARTO, GAV->GAV_LEITO, "5", dDataBase, Time(),,,,,, lRN, GAV->GAV_RESERV)
   
   End Transaction   

   FS_DesMod(GAV->GAV_CODLOC, GAV->GAV_QUARTO,GAV->GAV_MODELO)//desfaz as modificacoes de leitos  
  
  
  EndIf   
 Else
  Begin Transaction
 
   HS_GrvMovH(GAV->GAV_REGATE, GAV->GAV_CODLOC, GAV->GAV_QUARTO, GAV->GAV_LEITO, "3", dDataBase, Time(),,,,,, lRN, GAV->GAV_RESERV)
   HS_GrvMovH("", GAV->GAV_CODLOC, GAV->GAV_QUARTO, GAV->GAV_LEITO, "4", dDataBase, Time(),,,,,, lRN, GAV->GAV_RESERV)
   HS_GrvMovH("", GAV->GAV_CODLOC, GAV->GAV_QUARTO, GAV->GAV_LEITO, "5", dDataBase, Time(),,,,,, lRN, GAV->GAV_RESERV)
   
  End Transaction   

  FS_DesMod(GAV->GAV_CODLOC, GAV->GAV_QUARTO,GAV->GAV_MODELO)//desfaz as modificacoes de leitos  
 Endif 
 
Return(Nil) 
/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±      TRANSFERENCIA DE LEITO                                             ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
FUNCTION HS_M30TRA(cAlias,nReg,nOpc)
 Local cOldQuarto := "", cOldSetor := "", cOldLeito  := "", cOldRegAte := ""
 Local lLeito     := .F., lCenCir  := .F.
 Local aArea      := GetArea()
 
 If FunName() <> "HSPAHM30"
  If HS_M24CCEs(GCY->GCY_CODLOC) == 'B'
   DbSelectArea("GAV")
   DbSetOrder(1)
   DbSeek(xFilial("GAV")+GCY->GCY_CODLOC+GCY->GCY_QUAINT+GCY->GCY_LEIINT)  //GAV_FILIAL+GAV_CODLOC+GAV_QUARTO+GAV_LEITO
  Else
   HS_MsgInf(STR0057, STR0019, STR0049) //"Paciente so pode ser transferido se setor for do tipo espera"###"Atencao" //"TRANSFERENCIA DE LEITO"
   Return(Nil)
  Endif  
 Endif 

 IF GAV->GAV_STATUS != "1"
  IF GAV->GAV_STATUS == "0" .OR. GAV->GAV_STATUS == " "
   HS_MsgInf(STR0031,STR0019,STR0049) //"Leito Esta Vago...Operacao cancelada."###"Atencao" //"TRANSFERENCIA DE LEITO"
  ElseIf GAV->GAV_STATUS == "4"
   HS_MsgInf(STR0027,STR0019,STR0049) //"Leito Esta Interditado...Operacao cancelada."###"Atencao" //"TRANSFERENCIA DE LEITO"
  ElseIf GAV->GAV_STATUS == "5"
   HS_MsgInf(STR0028,STR0019,STR0049)  //"Leito Esta Reservado...Operacao cancelada."###"Atencao" //"TRANSFERENCIA DE LEITO"
  ElseIf GAV->GAV_STATUS == "2"
   HS_MsgInf(STR0032,STR0019,STR0049) //"Leito Esta de Alta...Operacao cancelada."###"Atencao" //"TRANSFERENCIA DE LEITO"
  Else
  	HS_MsgInf(STR0033,STR0019,STR0049) //"Leito impossibilitado de Transferencia...Operacao cancelada."###"Atencao" //"TRANSFERENCIA DE LEITO"
  EndIf 
  
 	Return(Nil)
 ENDIF

	If GAV->GAV_RESERV $ "012345"
		HS_MsgInf(STR0044, STR0019, STR0049) //"Operacao nao permitida para Recem Nascido !" //"TRANSFERENCIA DE LEITO"

		Return(Nil)
	Endif

 cOldQuarto := GAV->GAV_QUARTO
 cOldSetor  := GAV->GAV_CODLOC
 cOldLeito  := GAV->GAV_LEITO
 cOldRegAte := GAV->GAV_REGATE
 

 If !Pergunte("HSPTRA",.T.)
 	return(NIL)
 EndIf
 
 IF APMSGYESNO(STR0034) /*INICIA TRANSFERENCIA*/ //"Confirma a Transferencia de Leito ?"
    
  DbSelectArea("GAV")
  DbSetOrder(1)
  lLeito := DbSeek(xFilial("GAV") + MV_PAR01 + MV_PAR02 + MV_PAR03 )
  IF GAV->GAV_STATUS != "0"
  	HS_MsgInf(STR0035,STR0019,STR0049) //"Novo Leito Impossibilitado de Transferencia...Operacao cancelada."###"Atencao" //"TRANSFERENCIA DE LEITO"
   
   Return(Nil)
 	EndIf 
 
  If lLeito 
   Begin Transaction
 
    RecLock("GAV", .F.)
     GAV->GAV_REGATE := cOldRegAte
    MsUnLock()
   
    If GAV->GAV_TIPO == "2"
     lCenCir := .T. /* leito de centro cirurgico */
    Endif 
  
    DbSelectArea("GAV")
    DbSetOrder(1)
    If DbSeek(xFilial("GAV") + cOldSetor + cOldQuarto + cOldLeito )
                
     IF lCenCir /*SE O NOVO LEITO FOR NO CENTRO CIRURGICO*/
      RecLock("GAV", .F.)
       GAV->GAV_RESERV := "Y"
       GAV->GAV_OBSERV := STR0048 //"LEITO OCUPADO"
       GAV->GAV_STATUS := "5"
      MsUnlock()
     Else /*se o novo leito nao for o centro cirurgico */
      HS_GrvMovH(cOldRegAte, cOldSetor, cOldQuarto, cOldLeito,  "8", dDataBase, Time() ) /*TRANSFERENCIA*/
      If funname() <> "HSPAHM30"
       HS_M30LIB(cAlias,nReg,nOpc)
      Endif
      //HS_GrvMovH(cOldRegAte, cOldSetor, cOldQuarto, cOldLeito,  "2", dDataBase, Time() ) /*SAIDA      */
     EndIf  /* se leito eh centro cirurgico*/
  
    EndIf
  
    HS_GrvMovH(cOldRegAte, MV_PAR01, MV_PAR02, MV_PAR03, "0", dDataBase, Time() ) /*INTERNACAO NO NOVO LEITO*/
   
   End Transaction
  EndIf /*lLeito*/
 EndIf /*yesno*/
 
 RestArea(aArea)
Return(Nil)       
/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±      FILTRO DA TECLA F12                                                ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function FS_FilM30(lSetFilter)
 Local oObjMBrw     := ""
 Local lRet         := .T.
 
 Default lSetFilter := .T.
 
 oObjMBrw           := IIf(lSetFilter, GetObjBrow(), Nil) 

 If (lRet := Pergunte(cPerg1,.T.))
  cSetPerg := mv_par01
 
  cFilM30 := "GAV_FILIAL = '" + xFilial("GAV") + "' "
  cFilM30 += "AND GAV_CODLOC = '" + cSetPerg + "' "
  cFilM30 += "AND GAV_STATUS IN ('1', '2', '3', '5')"
 Endif

 If lSetFilter .And. lRet
  SetMBTopFilter("GAV", cFilM30)
  oObjMBrw:GoTop()
  oObjMBrw:Refresh()
 EndIf
Return(lRet)                           

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±      CHAMA ROTINA PARA IMPRIMIR AS FICHAS DE ATENDIMENTO                ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Function HS_RelM30(cAlias, nReg, nOpc)  
 GDN->(dbSetOrder(1))
 If GDN->(DbSeek(xFilial("GDN") + GAV->GAV_CODLOC))
  HSPAHP44(.F.,GAV->GAV_CODLOC)
 EndIf 
Return

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥HS_RNaM30 ∫ Autor ≥ Cibele Peria       ∫ Data ≥  20/10/05   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Chama cadastro de RN para o atendimento                    ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Function HS_RNaM30(cAlias, nReg, nOpc)
 Local aArea := GetArea()
 
 DbSelectArea("GCY")
 DbSetOrder(1)
 DbSeek(xFilial("GCY") + GAV->GAV_REGATE)
 
 HS_RNaM24("GCY", RecNo(), nOpc)
 
 RestArea(aArea)
Return()

Static Function FS_DesMod(cSetor, cQuarto, cModelo)

DbSelectArea("GFM")
DbSetOrder(2)

If DbSeek(xFilial("GFM") + cSetor + cQuarto)
 DbSelectArea("GFL")
 DbSetOrder(1)
 DbSeek(xFilial("GFL") + GFM->GFM_CODREG) 
 While GFL->GFL_FILIAL == xFilial("GFL") .And. GFL->GFL_TPDEST <> cModelo //busca a regra que tem o tipo destino = modelo do quarto q foi liberado
  DBSkip()
 EndDo 
 If GFL->GFL_DESAUT == "1"
  HS_A19MOD(cSetor, GFL->GFL_CODREG, cQuarto, .T.) 
 EndIf 
EndIf 

Return()        

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥HS_PESMED ∫ Autor | MARIO ARIZONO      ∫ Data |  17/01/06   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Funcao para pesquisa por profissionais.                    ∫±±
±±∫          ≥                                                            ∫±±
±±∫          |                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP6 IDE                                                    ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/

FUNCTION HS_PESMED()
 Local oSRA, oDlg
 Local nOpcA := 0
 

 aSize := MsAdvSize(.T.)
  
 DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0056)From aSize[7],0 TO aSize[6], aSize[5]	PIXEL of oMainWnd  //"Profissionais"
  
  oSRA := HS_MBrow(oDlg, "SRA", {aSize[7], 001, aSize[3], aSize[4]-22},,,,,,,,,,.T.,,)
  oSRA:BlDblClick := {|| HS_MntA24("SRA", SRA->(Recno()), 1)}
 ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar (oDlg, {|| nOpcA := 1,;         
                                                      oDlg:End()}, ;  
                                                   {|| nOpcA := 0, oDlg:End()})

Return()
