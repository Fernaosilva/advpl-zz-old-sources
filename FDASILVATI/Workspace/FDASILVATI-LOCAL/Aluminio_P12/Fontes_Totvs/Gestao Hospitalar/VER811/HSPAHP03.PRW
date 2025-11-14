#INCLUDE "HSPAHP03.ch"
#include "protheus.CH"
#include "colors.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHP03  º Autor ³ Rogerio Faro       º Data ³  19/11/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Alta de Internacao                                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAHP03() 
 Private cFiltro
 Private cIDMaq := HS_NUMID(2, "C:\") // Retorna o Numero de Serie do Volume do Drive C
 Private cCCuInt := HS_RetCCM(cIdMaq) // Retorna o Centro de Custo que a Maquina esta localizada 
 Private aCores   := {{"GAV->GAV_TIPO=='3'",'BR_VERDE'   }, ;	   
                      {"GAV->GAV_TIPO=='2'",'BR_AMARELO' }, ;	
                      {"GAV->GAV_TIPO=='1'",'BR_AZUL'    }, ;
                      {"GAV->GAV_TIPO=='4'",'BR_VERMELHO'}, ;
                      {"GAV->GAV_TIPO=='0'",'BR_CINZA'   }}

 aRotina := {{OemtoAnsi(STR0001),"axPesqui"    , 0, 1}, ; //"Pesquisar" //"Pesquisar"
             {OemtoAnsi(STR0002),"HSAHP31(4)"  , 0, 1}, ; //"Alta" //"Alta"
             {OemtoAnsi(STR0003),"HS_LEGENDA()", 0, 1}}   //"Legenda"
            
 cCadastro := OemToAnsi(STR0004) //"Alta de Internacao"

 Private AHEADER  := {}, ACOLS := {}   

 nUsado    := 2

 dbSelectArea("GAV")
 Dbgotop()
 cFiltro := "GAV->GAV_REGATE # 'DESATI' .And. GAV->GAV_REGATE # '" + Replicate("Z", Len(GAV->GAV_REGATE)) + "' .And. "

 If !Empty(AllTrim(cCCUInt))
  cFiltro  += "!EMPTY(GAV->GAV_REGATE) .AND. GAV_CODCCU $ '" + cCCuInt + "'"
 Else
  cFiltro  += "!EMPTY(GAV->GAV_REGATE)"
 EndIf 
                                                      
 HS_AtvFilt("GAV", cFiltro)

 mBrowse(06, 01, 22, 75, "GAV",,,,,, aCores)
 
 HS_DtvFilt("GAV")
Return

Function HSAHP31(nOpcOrig)
 Local lRet := .T.
 Local cAlias := Alias()

 DbSelectArea("GAV")    
 If nOpcOrig == 0 // Quando Alta Automatica vindo da Consulta ou Exame - Atendimento Rapido GAV e GAD ja posicionado
  DbSetOrder(2)
  DbSeek(xFilial("GAV") + GAD->GAD_REGATE)
 EndIf
 
 If Empty(GAV->GAV_REGATE)
  MsgStop(STR0006,STR0007) //"Este Leito está Vazio..."###"Atenção"
  Return .F.
 EndIf	  

 If GetMV("MV_USAGUIA") // Se Utiliza Controle de Guias só permite a alta se todas as guias estiverem com GC9_STATUS = 1-Entregue
  If HS_VerGuia(GAV->GAV_REGATE)
   Return(.F.)
  EndIf  
 EndIf

 dbSelectArea("GAD")  
 DBSetOrder(1)
 
 IF DBSeek(xfilial("GAD")+GAV->GAV_REGATE)
  cRegAte := GAD->GAD_REGATE
  M->GAV_NOMPAC	:= GAD->GAD_NOME    
  M->GAV_QUARTO	:= GAD->GAD_QUAINT
  M->GAV_LEITO 	:= GAD->GAD_LEIINT
  M->GAV_CODCCU	:= GAD->GAD_CCUINT
  M->GAD_DATATE	:= GAD->GAD_DATATE
		M->GAD_HORATE	:=	GAD->GAD_HORATE
		M->GAD_ATENDI	:= GAD->GAD_ATENDI
		M->GAD_CIDALT	:= GAD->GAD_CIDALT
		M->GAD_CIDCMP	:= GAD->GAD_CIDCMP
 Else
  cRegAte := Space(06)
  M->GAV_NOMPAC	:= space(45)    
  M->GAV_QUARTO	:= Space(03)
  M->GAV_LEITO		:= Space(03)
  M->GAV_CODCCU	:= space(09) 
		M->GAD_HORATE	:= space(05)
		M->GAD_ATENDI	:= " "
		M->GAD_CIDALT	:= Space(Len(GAD->GAD_CIDALT))
		M->GAD_CIDCMP	:= Space(Len(GAD->GAD_CIDCMP))
 ENDIF
 
 If !Empty(M->GAD_CIDALT)
 	M->GAD_DESCID := Posicione("GAS",1,xFilial("GAS") + M->GAD_CIDALT, "GAS_PATOLO")
 Else
 	M->GAD_DESCID := Space(30)
 Endif

 M->DESCCU := HS_RDescCC(GAV->GAV_CODCCU)

 dbSelectArea("GAV") 
 M->GAD_REGATE := GAV->GAV_REGATE 
 M->GAD_DATALT := Date()
 M->GAD_HORALT := Time()
 M->GAD_TPALTA := SPACE(02)
 M->GAD_DESALT := SPACE(30)
 
 Private aTELA[0][0],aGETS[0]                  
 Private AHEADER  := {}, ACOLS := {}
 Private cFieldOk := cTudOk := cLinOk := "Allwaystrue()"
 nOpca := 0

 DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0004) From 9,14 to 25,93	of oMainWnd	 //"Alta de Internacao"
	
 @ 022,008 Say OemToAnsi(STR0008) Size 40,0  PIXEL COLOR CLR_BLUE OF oDlg //"Nro Registro"
 @ 022,053 MSGet o01 var cRegAte Picture "@!" Size 45,9 PIXEL COLOR CLR_BLACK OF oDlg When .f.
 
 @ 033,008 Say OemToAnsi(STR0009) Size 40,0 PIXEL COLOR CLR_BLUE OF oDlg //"Nome"
 @ 033,053 MSGet o02 var M->GAV_NOMPAC Picture "@!" Size 130,7 PIXEL COLOR CLR_BLACK OF oDlg When .f.

 @ 044,008 Say OemToAnsi(STR0010) Size 40,0 PIXEL COLOR CLR_BLUE OF oDlg //"Quarto/Local"
 @ 044,053 MSGet o03 var M->GAV_QUARTO Picture "@!" Size 45,9 PIXEL COLOR CLR_BLACK OF oDlg When .f.
 @ 044,167 Say OemToAnsi(STR0011)  Size 40,0 PIXEL COLOR CLR_BLUE OF oDlg //"Leito"
 @ 044,205 MSGet o04 var M->GAV_LEITO Picture "@!" Size 45,9 PIXEL COLOR CLR_BLACK OF oDlg When .f.
 
 @ 055,008 Say OemToAnsi(STR0012) Size 40,0 PIXEL COLOR CLR_BLUE OF oDlg //"Setor"
 @ 055,053 MSGet o05 var M->GAV_CODCCU Picture "@!" Size 45,9 PIXEL COLOR CLR_BLACK OF oDlg When .f.
 @ 055,167 Say OemToAnsi(STR0013) Size 40,0 PIXEL COLOR CLR_BLUE OF oDlg //"Descr.Setor"
 @ 055,205 MSGet o06 var M->DESCCU Picture "@!" Size 100,7 PIXEL COLOR CLR_BLACK OF oDlg When .f.
 
 @ 070,009 Say OemToAnsi(STR0014) Size 100,7 PIXEL COLOR CLR_RED OF oDlg //"Informe a Alta do Paciente"
 
 @ 080,010 SAY OemToAnsi(STR0015) Size 40,0 PIXEL COLOR CLR_BLUE OF oDlg //"Data Alta"
 @ 080,053 MSGet o07 var M->GAD_DATALT Picture "@D" Valid HS_Gets(01) Size 45,9 PIXEL COLOR CLR_BLACK OF oDlg
 @ 080,167 Say OemToAnsi(STR0016) Size 34,7 PIXEL COLOR CLR_BLACK OF oDlg //"Hora Alta"
 @ 080,205 MSGet o08 var M->GAD_HORALT Picture "99:99" Valid HS_Gets(02) size 45,9 PIXEL COLOR CLR_BLACK OF oDlg

 @ 090,010 SAY OemToAnsi(STR0017) Size 40,0 PIXEL COLOR CLR_BLUE OF oDlg //"Tipo Alta"
 @ 090,053 MSGet o09 var M->GAD_TPALTA F3 "T0" Picture "@!" Valid HS_Gets(03) Size 45,9 PIXEL COLOR CLR_BLACK OF oDlg
 @ 090,167 Say OemToAnsi(STR0018) Size 40,0 PIXEL COLOR CLR_BLACK OF oDlg //"Desc.Alta"
 @ 090,205 MSGet o10 var M->GAD_DESALT size 100,7 PIXEL COLOR CLR_BLACK OF oDlg when .f.

@ 100,010 Say OemToAnsi(STR0030) Size 40,0 PIXEL COLOR CLR_BLUE //"Cid da Alta"
@ 100,053 MSGet o11 var M->GAD_CIDALT F3 "GAS" Picture "@!" Valid HS_Gets(4) size 45,9 PIXEL COLOR CLR_BLACK
@ 100,100 MSGet o12 var M->GAD_DESCID size 206,7 PIXEL COLOR CLR_BLACK When .F.

@ 110,010 Say OemToAnsi(STR0031) Size 44,0 PIXEL COLOR CLR_BLUE //"Cid Complementar"
@ 110,053 MSGet o13 var M->GAD_CIDCMP size 200,7 PIXEL COLOR CLR_BLACK
	
 ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnChoiceBar(oDlg, {||IF(FS_VALTUDO(), nOpca := 1, .F.), IF(nOpca == 1, oDlg:End(), .F.)}, {|| oDlg:End()})
 If nOpca == 1  
  Begin Transaction
   FS_GRAVALT(nOpcOrig)
   /*
    Incluido por Rogerio Faro em 20/04/2004
    Verifica se o tipo de alta é administrativa, se sim, gera um novo Atendimento para o paciente
   */
   If M->GAD_TPALTA == Alltrim(GetMV("MV_ALTAADM"))
    HS_DtvFilt("GAV")
    Processa({|| FS_NovoAte(3)})
    HS_AtvFilt("GAV", cFiltro)
   Endif
   
   If M->GAD_ATENDI == "6" // Recem-nascido, grava dados da alta do GB2.
    DbSelectArea("GB2")
    DbSetOrder(1)
    If DbSeek(xFilial("GB2") + GAD->GAD_REGATE)
     RecLock("GB2", .F.)
      GB2->GB2_DATALT := GAD->GAD_DATALT
      GB2->GB2_HORALT := GAD->GAD_HORALT
      GB2->GB2_TPALTA := GAD->GAD_TPALTA
     MsUnLock()
    EndIf
   EndIf
  End Transaction
 Else
  lRet := .F. 
 Endif   
Return(lRet)

//Valida Tudo
Static Function FS_VALTUDO()
 If Empty(M->GAD_DATALT)
  MsgStop(STR0019,STR0007) //"A Data da Alta é Obrigatória ! "###"Atenção"
  Return(.F.)
 EndIf
 If Empty(M->GAD_HORALT)
  MsgStop(STR0020,STR0007) //"O Horário da Alta é Obrigatório ! "###"Atenção"
  Return(.F.)
 EndIf
 If Empty(M->GAD_TPALTA)
  MsgStop(STR0021,STR0007) //"Tipo da Alta Invalido!"###"Atenção"
  Return(.F.)
 EndIf	
Return(.T.)

// Validacao dos Gets
///////////////////////////////
Static Function HS_Gets(nPar)
 If nPar == 01  //Data da Alta
  If Empty(M->GAD_DATALT)
     MsgStop(STR0019,STR0007) //"A Data da Alta é Obrigatória ! "###"Atenção"
   Return(.F.)
  ElseIf M->GAD_DATALT < M->GAD_DATATE
   MsgStop(STR0026+" : "+DtoC(M->GAD_DATATE),STR0007) //###"Atenção" //"Data de alta deve ser maior ou igual a data de Atendimento"
   Return(.F.)
  ElseIf M->GAD_DATALT > dDataBase
   MsgStop(STR0027,STR0007) //###"Atenção" //"Data de alta nao pode ser superior a data base do sistema!"
   Return(.F.)
  EndIf
 ElseIf nPar == 02 //Hora da Alta
  If Empty(M->GAD_HORALT)
   MsgStop(STR0020,STR0007) //"O Horário da Alta é Obrigatório ! "###"Atenção"
   Return .f.
  ElseIf M->GAD_DATATE == M->GAD_DATALT .And. M->GAD_HORALT <= M->GAD_HORATE
   MsgStop(STR0022,STR0007) //"Hora Inválida! "###"Atenção"
   Return(.F.)
  Else
   Return(.T.)
  EndIf
 ElseIf nPar == 03  //Tipo Da Alta
  If Empty(M->GAD_TPALTA)
   MsgStop(STR0021,STR0007) //"Tipo da Alta Invalido!"###"Atenção"
   Return(.F.)
  EndIf      
  
  If !HS_SeekRet("SX5","'T0'+M->GAD_TPALTA",1,.f.,"GAD_DESALT","X5_DESCRI")
   MsgStop(STR0021,STR0007) //"Tipo da Alta Invalido!"###"Atenção"
   Return(.F.)
  Endif
  If M->GAD_TPALTA=="99"
   MsgStop(STR0024,STR0007) //"Este tipo de alta somente deve ser utilizado em Cancelamento de Atendimento!"###"Atenção" //"Este tipo de alta somente deve ser utilizado em Cancelamento de Atendimento!"
   Return(.F.)
  Endif
  If M->GAD_TPALTA == Alltrim(GetMV("MV_ALTAADM")) .And. M->GAD_ATENDI <> "0"
   MsgStop(STR0029, STR0007) //"Atenção"  //"Alta administrativa somente e permitida para internacao"
   Return(.F.)
  Endif

	Elseif nPar == 4 //Cid da Alta
		If !Empty(M->GAD_CIDALT)
 		If !HS_SeekRet("GAS","M->GAD_CIDALT",1,.F.,"M->GAD_DESCID","GAS_PATOLO")
	 		MsgStop(STR0032, STR0007) //"CID Invalido!"###"Atenção"
				Return .F.
	 	Endif
		Endif

 Endif

Return(.T.)
      
Static Function FS_GRAVALT(nOpcOrig)
 // Grava Movimentação de Leitos
 DbSelectArea("GB1") 
 DBSetOrder(2)
 If Dbseek(xfilial("GB1")+cRegAte+M->GAV_CODCCU+M->GAV_QUARTO+M->GAV_LEITO)
  While !eof() .And. GB1->GB1_FILIAL + GB1->GB1_REGATE + GB1->GB1_CCUSTO + GB1->GB1_QUARTO + GB1->GB1_LEITO == ;
                     xFilial("GB1")  + cRegAte         + M->GAV_CODCCU   + M->GAV_QUARTO   + M->GAV_LEITO
   If GB1->GB1_DATAS == Ctod("")
    RecLock("GB1",.F.)
    	GB1->GB1_DATAS   := DATE()
    	GB1->GB1_HORAS   := TIME()
    	GB1->GB1_LOGSAI  := HS_LogArq()
   	MsUnlock()             
    Exit
   Endif
   DbSkip()
  EndDo
 Endif

 //Limpando o Leito que o Paciente Estava...
 DbSelectArea("GAV")
 RecLock("GAV",.f.)
 GAV->GAV_REGATE  := SPACE(Len(GAV->GAV_REGATE))
 GAV->GAV_NOME    := SPACE(Len(GAV->GAV_NOME  ))
 GAV->GAV_OBSERV  := SPACE(Len(GAV->GAV_OBSERV))
 MsUnlock()         
   
 //Atualizando o Cadastro de Atendimento...
 DbSelectArea("GAD")
 RecLock("GAD",.f.)
  GAD->GAD_DATALT	:= M->GAD_DATALT
  GAD->GAD_HORALT	:= M->GAD_HORALT
  GAD->GAD_TPALTA	:= M->GAD_TPALTA
		GAD->GAD_CIDALT	:= M->GAD_CIDALT
		GAD->GAD_CIDCMP	:= M->GAD_CIDCMP
  GAD->GAD_LOGALT	:= HS_LogArq()
 MsUnlock()        
	
 DbSelectArea("GAV")    
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_NovoAteº Autor ³ Rogerio Faro       º Data ³ Abril/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao que Replica atendimento no caso de                  º±±
±±º          ³ Alta Administrativa                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestão Hospitalar                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                                   
Static Function FS_NovoAte(nOpc)
 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 //³ Definicao das variaveis locais.                                       ³
 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 Local aCabAte := {}
 Local nFGadA := 1, nFGadT := GAD->(FCount())
 Local cFieldM := "", cFieldA := ""
 Local dDataAlta := M->GAD_DATALT, cMay, nTent := 0
 Private lBolFec      := .F.
 Private lAteRpd      := .F.
 Private lWhenInt     := .F.
 Private cSexo        := "" 
 Private cQuaint      := ""
 Private lMsErroAuto  := .F.
 Private lMsHelpAuto  := .T.  
 Private cOld_CCuInt  := "", cOld_QuaInt := "",  cOld_LeiInt := ""
 Private Inclui       := .T.
 
 IncProc(STR0025)  //"Replicando Atendimento ..."

 DbSelectArea("GAD")
 For nFGadA := 1 To nFGadT
  cFieldM := "M->" + Field(nFGadA) 
  If Field(nFGadA) == "GAD_FILIAL"
   aAdd(aCabAte, {"GAD_FILIAL", xFilial("GAD"), Nil})
  ElseIf Field(nFGadA) == "GAD_LOGARQ"
   aAdd(aCabAte, {"GAD_LOGARQ", HS_LogArq(), Nil}) 
  ElseIf Field(nFGadA) == "GAD_REGATE"
   M->GAD_REGATE := GetSxeNum("GAD", "GAD_REGATE",, 1)
	  ConfirmSx8()
   aAdd(aCabAte, {"GAD_REGATE", M->GAD_REGATE, Nil})
  ElseIf ALLTRIM(Field(nFGadA)) $ "GAD_TPALTA/GAD_CIDALTA/GAD_HORALT/GAD_NUML0T/GAD_CIDCMP/GAD_NRNOTA/GAD_FECBOL/GAD_NUMCXA/GAD_NRORES/GAD_SERIE/GAD_TITULO/GAD_NRCTRL"
   &(cFieldM) := Space(Len(Field(nFGadA)))
   aAdd(aCabAte, {Field(nFGadA), Space(Len(Field(nFGadA))), Nil}) 
  ElseIf ALLTRIM(Field(nFGadA)) $ "GAD_DATALT/GAD_DATFEC/GAD_DTLCUD/GAD_DATFAT/GAD_ENTLAU/GAD_DATTRA/GAD_DATREC"
   &(cFieldM) := CToD("")
   aAdd(aCabAte, {Field(nFGadA), cTod(""), Nil}) 
  ElseIf ALLTRIM(Field(nFGadA)) $ "GAD_VLRREC/GAD_VALCNT"
   &(cFieldM) := 0
   aAdd(aCabAte, {Field(nFGadA), 0, Nil}) 
  ElseIf ALLTRIM(Field(nFGadA)) $ "GAD_DATATE/GAD_DATSTA"
   &(cFieldM) := dDataAlta+1
   aAdd(aCabAte, {Field(nFGadA), dDataAlta+1, Nil}) 
  ElseIf ALLTRIM(Field(nFGadA)) == "GAD_HORATE"
   &(cFieldM) := "00:01"
   aAdd(aCabAte, {Field(nFGadA), "00:01", Nil}) 
  ElseIf ALLTRIM(Field(nFGadA)) == "GAD_STATUS"
   &(cFieldM) := "0"
   aAdd(aCabAte, {Field(nFGadA), "0", Nil}) 
  ElseIf ALLTRIM(Field(nFGadA)) == "GAD_REGANT"
   IF Empty(GAD->GAD_REGANT)                   
    &(cFieldM) := GAD->GAD_REGATE
    aAdd(aCabAte, {Field(nFGadA), GAD->GAD_REGATE, Nil}) 
   Else                          
    &(cFieldM) := GAD->GAD_REGANT
    aAdd(aCabAte, {Field(nFGadA), GAD->GAD_REGANT, Nil}) 
   EndIf
  Else
   cFieldA    := "GAD->" + Field(nFGadA)
   If Type(cFieldA) # "U"
    &(cFieldM) := &(cFieldA)
    aAdd(aCabAte, {SubStr(cFieldA, 6), &(cFieldM), Nil})
   EndIf 
  EndIf 
 Next

 dbSelectArea("GBH")
 DbSetOrder(1)
 If DbSeek(xFilial("GBH")+GAD->GAD_REGGER)
  M->GAD_SEXO   := GBH->GBH_SEXO
  M->GAD_DTNASC := GBH->GBH_DTNASC
 Endif
     
 FG_X3Ord("C",, aCabAte)
  
 MSExecAuto({|x, y| HSPAHM01(x, y)}, aCabAte, nOpc)
 
 If lMsErroAuto
  MostraErro()                  
 EndIf   
Return(!lMsErroAuto)