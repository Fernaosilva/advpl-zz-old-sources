#INCLUDE "HSPAHM50.ch"
#include "protheus.CH"
#Include "topconn.CH"   
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHMXX  º Autor ³Alessandro Freire   º Data ³  24/02/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Faz a atribuicão das guias com seus respectivos lotes      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar (Agenda Ambulatorial)             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function HSPAHM50()
 Local bKeyF12 := SetKey(VK_F12, {|| IIf(Type("__cFilM50")=="U", FS_FilM50(.T.), .T.)})
 Local aCposMB := {}

 Private cCadastro	 := STR0001 //"Atribuição de Lotes"
 Private cFilM50    := ""
 Private aGets[0], aTela[0][0]
 
 Private aCores		:= {{"GCZ->GCZ_STATUS == '2'"	, 'BR_VERDE'	  }, ;
                     {"GCZ->GCZ_STATUS == '3'"	, 'BR_VERMELHO'}}

 Private aRot1		:= {{STR0072, "HS_M50VG", 0, 2}, ; //"Guia"
                    {STR0073, "HS_M50VL", 0, 2}}   //"Lote"
								
 Private aRot2		:= {{STR0058,"HS_M50Atri()"  , 0, 4}, ; //"Atribuir Lote"
                    {STR0074,"HS_M50Retira()", 0, 4}}   //"Retirar Lote"
                      
 Private aRot3  := {{STR0085,"HS_DocsFat(1)", 0, 2},; //"Capa Fatura"
                    {STR0086,"HS_DocsFat(2)", 0, 2},; //"Descritivo"
                    {STR0053,"HS_DocsFat(3)", 0, 2}}  //"Ambos"

 Private __aMarkBrow := {}
 Private nTpAtend    := 0
 Private cCodConv    := Space(Len(GA9->GA9_CODCON))
 Private cGATCodCon  := ""  //Utilizada na funcao de filtro da GAT (HS_FilLote)
 Private cGATNrFatu  := Space(Len(GAT->GAT_NRFATU))  //Utilizada na funcao de filtro da GAT (HS_FilLote)
	
	Private cGcmCodCon := "" // Utilizada na funcao de filtro da GCM (HS_FilPla)
								
 #IFNDEF AP710
	 Private aRotina	:= {{STR0002,"AxPesqui"    , 0, 1},;   //"Pesquisar"
                      {STR0075,aRot1         , 0, 2},;   //"Visualizar"
                      {STR0073,aRot2         , 0, 4},;   //"Lote"
                      {STR0060,"HS_m50Desp()", 0, 4},;   //"Despesas"
                      {STR0078,"HS_M50Ext"   , 0, 2},;   //"Extrato"
                      {STR0084,aRot3         , 0, 4},;   //"Doctos"                         
                      {STR0054,"HS_m50Leg()"	, 0, 3} }   //"Legenda"
 #ELSE
 	Private aRotina	:= {{STR0002, "AxPesqui"     , 0, 1}, ;  //"Pesquisar"
                      {STR0075, ""             , 0, 2}, ;  //"Visualizar"
                      {STR0073, ""             , 0, 4}, ;  //"Lote"
                      {STR0060, "HS_m50Desp()" , 0, 4}, ;  //"Despesas"
                      {STR0054, "HS_m50Leg()"  , 0, 3}}    //"Legenda"
            									
	 MBrMenu(2, {STR0072, STR0073}, {"HS_M50VG"       , "HS_M50VL"})       //"Guia"###"Lote"
	 MBrMenu(3, {STR0058, STR0074}, {"HS_M50Atri()", "HS_M50Retira()"})    //"Atribuir Lote"###"Retirar Lote"
 #ENDIF
 
 aAdd(aCposMB, { "GCZ_IDMARC",, "", "" })
 aAdd(aCposMB, { "GCZ_DATATE",, HS_CfgSx3("GCZ_DATATE")[SX3->(FieldPos("X3_TITULO"))], '@D' })
 aAdd(aCposMB, { "GCZ_NOME  ",, HS_CfgSx3("GCZ_NOME  ")[SX3->(FieldPos("X3_TITULO"))], '@!' })

 DbSelectArea("SX3")
 DbSetOrder(1)
 DbSeek("GCZ")
 While !Eof() .And. SX3->X3_ARQUIVO == "GCZ"
  If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL .And. SX3->X3_BROWSE == "S" .And. SX3->X3_CONTEXT <> "V" .And. ;
     aScan(aCposMB, {| aVet | SX3->X3_CAMPO == aVet[1]}) == 0
   aAdd(aCposMB, { SX3->X3_CAMPO,, SX3->X3_TITULO, SX3->X3_PICTURE })
  EndIf
 
  DbSkip()
 End

 dbSelectArea("GCZ")
 dbSetOrder(1)

 If Type("__cFilM50") <> "U" .Or. FS_FilM50(.F.)
  If Type("__cFilM50") <> "U"
	  cCodConv 			:= __cCodConv
   cFilM50 := __cFilM50
  Endif 
  MarkBrowse("GCZ", "GCZ_IDMARC",, aCposMB, .F., GetMark(), "HS_MMarkB(@__aMarkBrow, cFilM50)",,,,, {|| oMB := GetMarkBrow(), oMB:bMark := {|| HS_BMark(@__aMarkBrow)} }, cFilM50, .T., aCores)
 EndIf
 
 SetKey(VK_F12, bKeyF12)
Return(nil)

Static Function FS_FilM50(lSetFilter)
 Local lRet := .F., oObjMBrw := GetMarkBrow()

While !lRet 
 If (lRet := Pergunte("HSM50A", .T.))
  
  // Validacao do Plano
  lRet := HS_VSUSCP(MV_PAR01, MV_PAR02)
  
  If lRet
	  
	  cCodConv 			:= MV_PAR01
	  nTpAtend 			:= MV_PAR08
	
		 FS_M50Cond()
		
		 If lSetFilter
		 	SetMBTopFilter("GCZ", cFilM50)
		 	DbSeek(xFilial("GCZ"))
			
			 oObjMBrw:oBrowse:GoTop()
			 oObjMBrw:oBrowse:Refresh()
		 EndIf

	 EndIf
 Else
	 cGATCodCon := cCodConv
 	Return(.F.)
 EndIf
EndDo

//_cFilLote := "GAT->GAT_NRFATU == '" + Space(Len(GAT->GAT_NRFATU)) + "' .AND. GAT->GAT_CODCON == '" + cCodConv + "' "
  cGATCodCon := cCodConv
Return(lRet)

****************************************************************************************************
Function HS_m50atri()

 Local nI			      := 1
 Local oDlg		     := nil
 Local cNovLot    := SPACE(LEN(GAT->GAT_NUMLOT))
 Local nOpca		    := 0
 Local aProcessa  := {}
 Local cMsgErro   := ""
 Local aArea      := GetArea()
 Local nGuiaAtu   := 0
 Local nGuiaTot   := Len(__aMarkBrow)
 Local cMV_ATESUS := GetMv("MV_ATESUS",,"N")
 
 Local cCodBPA  := Iif(cMV_ATESUS == "S" ,GetMv("MV_PSUSBPA"), "")
 Local cCodPAC  := Iif(cMV_ATESUS == "S" ,GetMv("MV_PSUSPAC"), "")
 Local cCodAIH  := Iif(cMV_ATESUS == "S" ,GetMv("MV_PSUSAIH"), "")
 
 If cMV_ATESUS == "S" .And. !FS_VldGSUS(__aMarkBrow, cCodBPA, cCodPAC, cCodAIH)
  RestArea(aArea)
  Return()
 EndIf

 DEFINE MSDIALOG oDlg TITLE OemToAnsi("") From 09, 14 to 15, 93	Of oMainWnd
  @ 22, 008 Say STR0026 Size 60,0 PIXEL COLOR CLR_BLUE OF oDlg //"Selecione o Lote"
  @ 22, 065 MSGet o09 var cNovLot Picture "@!" F3 "GAT" Valid HFM050VLOT(cNovLot) Size  45,9 PIXEL COLOR CLR_BLACK OF oDlg
 ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnChoiceBar(oDlg, {|| nOpcA := 1, oDlg:End()}, {|| nOpca := 0, oDlg:End()})

 If nOpca == 0
 	Return(nil)
 EndIf
     
 dbSelectArea("GAT")
 dbSetOrder(2)
 dbSeek(xFilial("GAT") + cCodConv + cNovLot)
 
 ProcRegua(nGuiaTot)

 For nGuiaAtu := 1 To nGuiaTot
  
  If Alias() <> "GCZ"
   DBSelectArea("GCZ")
  EndIf
  
  If IndexOrd() <> 1
   DbSetOrder(1)
  EndIf

  DBSeek(xFilial("GCZ") + __aMarkBrow[nGuiaAtu][1])
  
  IncProc(STR0087 + GCZ->GCZ_NRSEQG + STR0088 + cNovLot + STR0089)//"Aguarde, atribuindo a guia ["###"] ao lote ["###"]"
 
  If GCZ->GCZ_STATUS <> "2"
   cMsgErro += "NRSEQG - " + GCZ->GCZ_NRSEQG 
   cMsgErro += STR0090 + Chr(10)//" Somente as guias com status 2(Faturamento) podem ser atribuidas a um lote "
  
  	DbSkip()
  	Loop
  EndIf
		
	 // Se ja tem um lote atribuido, não pode alterar
	 If ! Empty(GCZ->GCZ_NRLOTE)                                                                                   
	  cMsgErro += "NRSEQG - " + GCZ->GCZ_NRSEQG + Chr(10)
   cMsgErro += STR0091 + Chr(10)//"Esta guia já possui lote atribuido "
   
	 	dbSkip()
	 	Loop
	 EndIf
	 
	 If GCZ->GCZ_CODCON != GAT->GAT_CODCON
	  cMsgErro += "NRSEQG - " + GCZ->GCZ_NRSEQG + Chr(10)
   cMsgErro += STR0092 + GAT->GAT_CODCON + STR0093 + Chr(10)//"Esta guia nao pertence ao convenio ["###"] do lote"
	 
	 	dbSkip()
	 	Loop
	 EndIf
	 
	 aProcessa := HS_P12SEL("F")//Verifica se existe alguma despesa de Mat/Med - Tax/Dia - Procedto zerada referente a esta Guia.
	 
 	If !aProcessa[1] .Or. !aProcessa[2] .Or. !aProcessa[3] .Or. aProcessa[4] == 0
 		cMsgErro += "NRSEQG - " + ' ' + GCZ->GCZ_NRSEQG + Chr(10)
	 	If !aProcessa[1]
	 		cMsgErro += STR0094 + Chr(10)//"Guia Não Faturada, existem despesas de Mat/Med Com o Valor Zerado"
	 	EndIf	          
	 	If !aProcessa[2]
	 		cMsgErro += STR0095 + Chr(10)//"Guia Não Faturada, existe despesa de Tax/Dia Com o Valor Zerado"
	 	EndIf	          
  	If !aProcessa[3]
	 		cMsgErro += STR0096 + Chr(10)//"Guia Não Faturada, existe despesa de Procedto Com o Valor Zerado"
	 	EndIf 	 	       
	 	If aProcessa[4] == 0
	 	 cMsgErro += STR0097 + Chr(10)//"Não foi encontrada nenhuma despesa lançada na guia"
	 	EndIf
	 	
	 	DbSkip()
	 	Loop
	 EndIf
	 
	 // Se o plano de saude for diferente, nao pode atribuir lote
	 If ! Empty(GAT->GAT_CODPLA) .and. GAT->GAT_CODPLA != GCZ->GCZ_CODPLA                                    
	  cMsgErro += "NRSEQG - " + GCZ->GCZ_NRSEQG + Chr(10)
   cMsgErro += STR0098 + GAT->GAT_CODPLA + STR0099 + Chr(10)//"Esta guia nao pertence ao plano ["###"] do lote"
	 
	 	dbSkip()
	 	Loop
	 EndIf
	 
	 // Se foi selecionado um lote ambulatorial e foi parametrizado que a guia eh de internacao
	 // nao atribui lote
	 If GAT->GAT_TIPATE $ "123" .and. nTpAtend == 1
 	 cMsgErro += "NRSEQG - " + GCZ->GCZ_NRSEQG + Chr(10)
   cMsgErro += STR0100 + Chr(10)//"Lotes dos tipos (1, 2, ou 3) não podem ser usados para guias de internação"
	 
	 	dbSkip()
	 	Loop
	 Endif
	
	 // Se foi selecionado um lote de internacao e foi parametrizado que a guia eh ambulatorial
	 // nao atribui lote
	 If GAT->GAT_TIPATE == "0" .and. nTpAtend == 2                                                                 
	  cMsgErro += "NRSEQG - " + GCZ->GCZ_NRSEQG + Chr(10)
   cMsgErro += STR0101 + Chr(10)//"Lotes de internação nao podem ser usados para guias ambulatoriais"
   
		 dbSkip()
		 Loop
	 Endif
	 
	 // Se a guia tiver pendencia (GEZ)
	 DbSelectArea("GEZ")
	 DbSetOrder(3) //GEZ_FILIAL+GEZ_NRSEQG+GEZ_ATIVO
	 If DbSeek(xFilial("GEZ") + GCZ->GCZ_NRSEQG + "1")
	  cMsgErro += "NRSEQG - " + GCZ->GCZ_NRSEQG + Chr(10)
	  cMsgErro += STR0102 + Chr(10)//"Guia apresenta pendencias"
	  
	  DbSelectArea("GCZ")
	  dbSkip()
		 Loop
	 EndIf
	 
	 DbSelectArea("GCZ")
	 
	 // Verifica se a quantidade de itens ultrapassa o limite maximo informado no cadastro de lote
	 If GAT->GAT_LIMITE > 0 .and. GAT->GAT_ITENS >= GAT->GAT_LIMITE
	  HS_MsgInf(STR0079+GAT->GAT_NUMLOT+STR0080+AllTrim(Str(GAT->GAT_LIMITE))+STR0081, STR0064, STR0104) //"O Lote "###" ultrapassou o limite de "###" guias."###"Atencao"###"Validação do Lote"
	  Exit
	 EndIf
	 
	 DbSelectArea("GAT")
	 RecLock("GAT",.F.)
	  GAT->GAT_ITENS		:= GAT->GAT_ITENS + 1
	 MsUnlock()
  
  DbSelectArea("GCZ")
	 RecLock("GCZ",.F.)
	  GCZ->GCZ_NRLOTE	:= cNovLot
	  GCZ->GCZ_STATUS	:= "3" // Com Lote
	 MsUnlock()
	 	 
	Next
 
 If !Empty(cMsgErro)
	 HS_MsgInf(cMsgErro, STR0064, STR0001)//"Atenção"###"Atribuição de lotes"
	Else
	 HS_MMarkB(@__aMarkBrow, IIf(FunName() == "HSPAHP12", cFilP12, cFilM50), .T.)
 EndIf
 
 RestArea(aArea)
Return(Nil)

****************************************************************************************************
FUNCTION HS_m50retira(aItensMar, oMbGCZ)
 Local aArea := GetArea()
 Local nGuiaAtu := 0
 Local nGuiaTot := Len(__aMarkBrow)

 If ! MsgYesNo(STR0063, STR0064) //"Confirma a retirada do lote dos itens marcados?"###"Atenção"
 	Return(nil)
 EndIf
 
 For nGuiaAtu := 1 To nGuiaTot
  
  If Alias() <> "GCZ"
   DBSelectArea("GCZ")
  EndIf
  
  If IndexOrd() <> 1 
   DBSetOrder(1)
  EndIf
   
  DBSeek(xFilial("GCZ") + __aMarkBrow[nGuiaAtu][1])

  If GCZ->GCZ_STATUS <> "3"
  	DbSkip()
  	Loop
  EndIf
	
	 DBSelectArea("GAT")
		DBSetOrder(2)
		DBSeek(xFilial("GAT") + GCZ->GCZ_CODCON + GCZ->GCZ_NRLOTE)
		
	 IF GAT->GAT_ITENS > 0
	 	RecLock("GAT",.F.)
	  	GAT->GAT_ITENS		:= GAT->GAT_ITENS - 1
	 	MsUnlock()
	 EndIf
		
	 RecLock("GCZ",.F.)
	  GCZ->GCZ_NRLOTE	:= Space(Len(GCZ->GCZ_NRLOTE))
	  GCZ->GCZ_STATUS	:= "2"
	 MsUnlock()
		
	Next

 HS_MMarkB(@__aMarkBrow, IIf(FunName() == "HSPAHP12", cFilP12, cFilM50), .T.)

 RestArea(aArea)
Return(nil)

****************************************************************************************************
* Faz a atribuicao das despesas
****************************************************************************************************
FUNCTION HS_m50desp()
 Local aArea	:= GetArea()

 DbSelectArea("GCY")
 DbSetOrder(1)
 If !dbSeek(xFilial("GCY") + GCZ->GCZ_REGATE)
	 HS_MsgInf(STR0076, STR0077, STR0103) //"Não há registro de atendimento para esta guia. Chame o suporte."###"Inconsistência"###"Atribuição da(s) Despesa(s)"
 Else
 	HS_CtrlM24({GCY->GCY_ATENDI, GCY->GCY_REGATE, "F", 7, GCY->GCY_CODLOC, GCZ->GCZ_NRSEQG})
 EndIf

 RestArea(aArea)
Return(nil)

****************************************************************************************************
* Esta rotina valida o lote digitado verificando se o convenio esta correto, se o lote nao foi faturado
* e se deve atribuir lote mesmo que as datas estejam fora do informado nos parametros
****************************************************************************************************
STATIC FUNCTION HFM050VLOT(cNovLot)

 Local aArea		:= GetArea()
 Local lRet		:= .t.

 dbSelectArea("GAT")
 dbSetOrder(2)
 If ! dbSeek(xFilial("GAT") + cCodConv + cNovLot)
	 HS_MsgInf( STR0065 + cNovLot + STR0066 + cCodConv, STR0064, STR0104 ) //"Não Existe o lote "###" para o convênio "###"Atencao"###"Validação do Lote"
	 lRet	:= .f.
 EndIf

 If lRet .And. ( !Empty(GAT->GAT_DTFTLT) .Or. !Empty(GAT->GAT_NRFATU) )
 	HS_MsgInf(STR0067, STR0064, STR0104) //"Este lote já foi faturado e não aceita novas atualizações"###"Atencao"###"Validação do Lote"
 	lRet := .f.
 EndIf

 If GAT->GAT_MATMED == "0"  .And. lRet
  GD5->(DbSetOrder(2))
  If GD5->(DbSeek(xFilial("GD5") + GCZ->GCZ_NRSEQG))
  	HS_MsgInf(STR0082, STR0064, STR0104) //"Este Lote nao aceita despesas de Medicamentos e Materiais."###"Atencao"###"Validação do Lote"   
  	lRet := .F.
  EndIf
 EndIf 
 	
 If GAT->GAT_TAXDIA == "0"  .And. lRet
  GD6->(DbSetOrder(2))
  If GD6->(DbSeek(xFilial("GD6") + GCZ->GCZ_NRSEQG))
  	HS_MsgInf(STR0083, STR0064, STR0104) //"Este Lote nao aceita despesas de Taxas e Diarias."###"Atencao"###"Validação do Lote"
  	lRet := .F.
  EndIf
 EndIf 

 RestArea(aArea)
Return(lRet)

****************************************************************************************************
STATIC FUNCTION FS_M50Cond()
 cFilM50		:= "GCZ_STATUS IN ('2', '3') AND GCZ_CANCEL <> '1' "

 IF ! Empty(cCodConv)
	 cFilM50		+= " AND GCZ_CODCON = '" + cCodConv + "'"
 EndIf

 If ! Empty(mv_par02)
	 cFilM50	+= " AND GCZ_CODPLA = '" + MV_PAR02 + "'"
 EndIf

 If !Empty(MV_PAR03)
  cFilM50	+= " AND GCZ_NRGUIA >= '"  + MV_PAR03 + "'"
 EndIf 
 
 If !Empty(MV_PAR04)
  cFilM50	+= " AND GCZ_NRGUIA <= '"  + MV_PAR04 + "'"
 EndIf
 
 If !Empty(MV_PAR05)
	 cFilM50 += " AND GCY_CODLOC = '" + MV_PAR05 + "'"
 EndIf
                            
 If !Empty(MV_PAR06)
  cFilM50	+= " AND GCZ_DATATE >= '" + DToS(MV_PAR06) + "'"
 EndIf
 
 If !Empty(MV_PAR07)
  cFilM50	+= " AND GCZ_DATATE <= '" + DToS(MV_PAR07) + "'"
 EndIf

 If     nTpAtend == 1 // Internacao
	 cFilM50 += " AND GCZ_ATENDI = '0'"
 ElseIf nTpAtend == 2 // ambulatorio
	 cFilM50 += " AND GCZ_ATENDI IN ('1', '2')"
 EndIf
 
 If !Empty(MV_PAR09)
	 cFilM50 += " And GCZ_CODTPG = '" + MV_PAR09 + "'"
 EndIf         
Return(Nil)

****************************************************************************************************
*********************************************************************************************
Function HS_M50Leg()
 BrwLegenda(cCadastro, STR0054, {{'BR_VERDE'		 , STR0070}, ; //"Legenda"###"Guias sem lote"
                                 {'BR_VERMELHO', STR0071}})  //"Guias com lote"
Return(.T.)

****************************************************************************************************
FUNCTION HS_M50VG()
 AxVisual("GCZ",GCZ->(Recno()),2)
Return(nil)

****************************************************************************************************
FUNCTION HS_M50VL()

 If Empty(GCZ->GCZ_NRLOTE)
	 HS_MsgInf(STR0012, STR0077, STR0104) //"Esta guia não está associada a nenhum lote."###"Inconsistência"###"Validação do Lote"
	 Return(nil)
 EndIf

 GAT->(dbSetOrder(2))
 GAT->(dbSeek(xFilial("GAT") + GCZ->GCZ_CODCON + GCZ->GCZ_NRLOTE) )

 AxVisual("GAT",GAT->(Recno()), 2)

Return(nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³HS_M50EXT ³ Autor ³ Robson Ramiro A. Olive³ Data ³ 17.03.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Extrato do paciente                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HS_M50EXT                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAHSP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HS_M50EXT(cAlias, nReg, nOpc)

 HS_EXTM24C(GCZ->GCZ_REGGER, "P", nOpc)

Return(Nil)              

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³HS_FilM50 ³ Autor ³ Eduardo Alves         ³ Data ³ 10/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Preenche a variavel do filtro HS_FilPla da consulta padrao ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HS_FilM50                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAHSP - SX1 - HSM50A                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HS_FilM50()
	cGcmCodCon	:= MV_PAR01
Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_VLDGSUSºAutor  ³Luiz Pereira S. Jr. º Data ³  16/05/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Caso for guia do SUS deverá validar se os dados do SUS fo- º±±
±±º          ³ram preenchidos corretamente e inicializar os valores dos   º±±
±±º          ³campos na GD7/GE7.                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Eduardo Alves³06/06/06³XXXXXX³Validacao do Plano AIH.                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_VldGSUS(__aMarkBrow, cCodBPA, cCodPAC, cCodAIH)
 Local aArea    	:= GetArea()
 Local cAliasPr 	:="" , cPrefiPr :=""
 Local aRetPSus 	:= {}
 Local nMark    	:= 0
 Local cMsgErro 	:= ""
 Local lRet     	:= .T.
 Local aCpoVld 		:= {}, cCpoErro := ""
 Local nCount 			:= 0
 Local lParto				:= .F., nTot := 0

 Begin Transaction
  For nMark := 1 To Len(__aMarkBrow)
   
   //Posiciona no atendimento referente a guia
   DbSelectArea("GCZ")
   DbSetOrder(1) //GCZ_FILIAL+GCZ_REGATE
   DbSeek(xFilial("GCZ") + __aMarkBrow[nMark][1] )
   
   /* Inicio da Validacao do Plano AIH */
   If GCZ->GCZ_CODPLA == cCodAIH
   	
   	/* Posiciona GCY */
   	cPosGCY := HS_IniPadr("GCY", 1, GCZ->GCZ_REGATE, "GCY_REGATE",, .F.) 
				
    /* Verifica se o Atendimento e um parto */
   	cSql := " SELECT COUNT(*) TOTREG FROM " + RetSQLName("GE7") + " GE7" 
   	cSql += " WHERE GE7.GE7_FILIAL = '" + xFilial("GE7") + "'" 
   	cSql += "   AND GE7.D_E_L_E_T_ <> '*'"
				cSql += "   AND GE7.GE7_NRSEQG = '" + GCZ->GCZ_NRSEQG + "'"
   	cSql += "   AND GE7.GE7_CODPRT IN (" + HS_InSql(GetMV("MV_PRPARTO",,"")) + ")"
   	
   	cSql := ChangeQuery(cSql)
   	
   	TCQUERY cSql NEW ALIAS "GE7QRY"
   	lParto := IIf(!Empty(GE7QRY->TOTREG), .T., .F.)
   	
	   /* aCpoVld := { { [NOME DO CAMPO], {|| VALIDACAO}, [MENSAGEM] } } */
   	aCpoVld := {	{"GCZ_NRGUIA",	{|| Empty(GCZ->GCZ_NRGUIA)},	STR0109},; //"não pode ser vazio."
   														{"GAE_CGCEMP",	{|| IIf(GCY->GCY_ACITRA == "1", !CGC(Posicione("GAE",1, xFilial("GAE") + GCY->GCY_CODEMP, "GAE_CGCEMP"),, .F.), .F.)}, STR0110},; //"da empresa do paciente inválido."
   														{"GCZ_CMCAIH",	{|| Empty(GCZ->GCZ_CMCAIH)},	STR0109},; //"não pode ser vazio."
   														{"GCZ_IDGUIA",	{|| Empty(GCZ->GCZ_IDGUIA)},	STR0109},; //"não pode ser vazio."
   														{"GCZ_CDCBOR",	{|| IIf(GCY->GCY_ACITRA == "1", Empty(GCZ->GCZ_CDCBOR),.F.)},	STR0109},; //"não pode ser vazio."
   														{"GCZ_CDCCNA",	{|| IIf(GCY->GCY_ACITRA == "1", Empty(GCZ->GCZ_CDCCNA),.F.)},	STR0109},; //"não pode ser vazio."
																	{"GCZ_TPVINC",	{|| IIf(GCY->GCY_ACITRA == "1", Empty(GCZ->GCZ_TPVINC), .F.)}, STR0109},; //"não pode ser vazio."
																	{"GCZ_RNNVIV",	{|| IIf(lParto, Empty(GCZ->GCZ_RNNVIV), !Empty(GCZ->GCZ_RNNVIV))},IIf(lParto, STR0109, STR0111)},; //"não pode ser vazio."###"não pode ser preenchido, pois o atendimento não é parto."
																	{"GCZ_RNNOBI",	{|| IIf(lParto, Empty(GCZ->GCZ_RNNOBI), !Empty(GCZ->GCZ_RNNOBI))},IIf(lParto, STR0109, STR0111)},; //"não pode ser vazio."###"não pode ser preenchido, pois o atendimento não é parto."
																	{"GCZ_RNALTA",	{|| IIf(lParto, Empty(GCZ->GCZ_RNALTA), !Empty(GCZ->GCZ_RNALTA))},IIf(lParto, STR0109, STR0111)},; //"não pode ser vazio."###"não pode ser preenchido, pois o atendimento não é parto."
																	{"GCZ_RNTRAN",	{|| IIf(lParto, Empty(GCZ->GCZ_RNTRAN), !Empty(GCZ->GCZ_RNTRAN))},IIf(lParto, STR0109, STR0111)},; //"não pode ser vazio."###"não pode ser preenchido, pois o atendimento não é parto."
																	{"GCZ_RNOBIT",	{|| IIf(lParto, Empty(GCZ->GCZ_RNOBIT), !Empty(GCZ->GCZ_RNOBIT))},IIf(lParto, STR0109, STR0111)},; //"não pode ser vazio."###"não pode ser preenchido, pois o atendimento não é parto."
   														{"GCZ_DTADIA",	{|| IIf(GCZ->GCZ_DIASAC > 0, Empty(GCZ->GCZ_DTADIA), .F.)}, STR0112},; //"deve ser informada."
   														{"GCZ_CPFAUD",	{|| IIf(Empty(GCZ->GCZ_CPFAUD), .F., !CGC(GCZ->GCZ_CPFAUD,, .F.))}, STR0113},; //"inválido."
   														{"GCZ_MESINI",	{|| IIf(Empty(GCZ->GCZ_MESINI), .F., GCZ->GCZ_MESINI < 0 )}, STR0114},; //"não pode ser menor que Zero."
   														{"GCZ_MESANT",	{|| IIf(Empty(GCZ->GCZ_MESANT), .F., GCZ->GCZ_MESANT < 0 )}, STR0114},; //"não pode ser menor que Zero."
   														{"GCZ_MESALT",	{|| IIf(Empty(GCZ->GCZ_MESALT), .F., GCZ->GCZ_MESALT < 0 )}, STR0114},; //"não pode ser menor que Zero."
   														{"GCZ_IDAUTE",	{|| IIf(Empty(GCZ->GCZ_IDAUTE), .F., !(GCZ->GCZ_IDAUTE$"S/N"))}, STR0115},; //"deve ser preenchida com S/N."
   														{"GCZ_CPFGES",	{|| IIf(GCZ->GCZ_IDAUTE # "S", .F., !CGC(GCZ->GCZ_CPFGES,, .F.))}, STR0113},; //"inválido."
   														{"GCZ_DATAUT",	{|| IIf(GCZ->GCZ_IDAUTE # "S", .F., (GCZ->GCZ_DATAUT > dDataBase .Or. GCZ->GCZ_DATAUT < GCY->GCY_DATATE))}, STR0116},; //"não pode ser posterior a data atual nem anterior a data do atendimento."
   														{"GCZ_CODAUT",	{|| IIf(GCZ->GCZ_IDAUTE # "S", .F., Empty(GCZ->GCZ_CODAUT))}, STR0109}} //"não pode ser vazio."
   														
   	/* Concatena campos que estao inconsistentes */
   	For nCount := 1 To Len(aCpoVld)
   	 	If Eval(aCpoVld[nCount][2])
   		 	nTot++
   		 	cCpoErro += AllTrim(STR(nTot)) + " - " + AllTrim(RetTitle(aCpoVld[nCount][1])) + " " + aCpoVld[nCount][3] + Chr(10)
   	 	EndIf
   	Next nCount
    
    /* Preenche variavel com as mensagens de inconsistencias */
				If !Empty(cCpoErro)
    	cMsgErro += IIF(!EMPTY(cMsgErro), Chr(10), "") + STR0105 + GCZ->GCZ_NRSEQG + Chr(10) // "Seq Guia - "
    	cMsgErro += STR0117 + Chr(10) + cCpoErro //"Campos necessários para o faturamento do SUS não estão preenchidos corretamente :"
				EndIf
    
    nToT := 0
    cCpoErro	:= ""
    aCpoVld 	:= {}
    DbCloseArea()
    
   EndIf
   /* Final da Validacao do Plano AIH */
   
   cAliasPr := Iif(GCZ->GCZ_STATUS == "0", "GD7", "GE7")
   cPrefiPR := cAliasPr + "->" + cAliasPr
   
   //Posiciona a GD7/GE7
   DbSelectArea(cAliasPr)
   DbSetOrder(2) // GD7_FILIAL+GD7_NRSEQG+DTOS(GD7_DATDES)+GD7_HORDES ### GE7_FILIAL+GE7_NRSEQG+DTOS(GE7_DATDES)+GE7_HORDES
   DbSeek(xFilial(cAliasPr) + GCZ->GCZ_NRSEQG)                                                          
   // Varre todas as despesas (GD7/GE7) da guia 
   While xFilial(cAliasPr) ==  &(cPrefiPR + "_FILIAL") .And. GCZ->GCZ_NRSEQG == &(cPrefiPR + "_NRSEQG")
    aRetPSus := HS_IniPSUS(&(cPrefiPR + "_CODDES"))
    
    // Grava inicializadores dos campos (unicos)
    DbSelectArea(cAliasPr)
    RecLock(cAliasPr, .F.)
     If GCZ->GCZ_CODPLA == cCodBPA // Eh o convenio BPA do SUS
      If GCZ->GCZ_NRGUIA <> PadR("BPA" + &(cPrefiPR + "_NRSEQG"), Len(GCZ->GCZ_NRGUIA))
       cMsgErro += IIF(!EMPTY(cMsgErro), Chr(10), "") + STR0105 + GCZ->GCZ_NRSEQG // "Seq Guia - "
       cMsgErro += STR0106 // " Campos necessários para o faturamento do SUS não estão preenchidos "
       cMsgErro += STR0118 // "Numero da guia invalido"
      Endif

      &(cPrefiPR + "_CDAPRO") := Iif (Empty(&(cPrefiPR + "_CDAPRO")), aRetPsus[1][1], &(cPrefiPR + "_CDAPRO"))
      &(cPrefiPR + "_CDGATE") := Iif (Empty(&(cPrefiPR + "_CDGATE")), aRetPsus[2][1], &(cPrefiPR + "_CDGATE"))
      &(cPrefiPR + "_CDTATE") := Iif (Empty(&(cPrefiPR + "_CDTATE")), aRetPsus[3][1], &(cPrefiPR + "_CDTATE"))
      // Caso ainda ainda existam campos do SUS em branco vai para a critica

      If Empty(&(cPrefiPR + "_CDAPRO")) .Or. Empty(&(cPrefiPR + "_CDGATE")) .Or. ;
         Empty(&(cPrefiPR + "_CDTATE")) 
       cMsgErro += IIF(!EMPTY(cMsgErro), Chr(10), "") + STR0105 + GCZ->GCZ_NRSEQG // "Seq Guia - "
       cMsgErro += STR0106 // " Campos necessários para o faturamento do SUS não estão preenchidos "
       cMsgErro += STR0107 // "Ativ Prof./Grupo Atend./Tipo Atend./Faixa Etaria"       
      EndIf
     EndIf
     If GCZ->GCZ_CODPLA == cCodPAC  
      &(cPrefiPR + "_CDAPRO") := Iif (Empty(&(cPrefiPR + "_CDAPRO")), aRetPsus[1][1], &(cPrefiPR + "_CDAPRO"))
      // Caso ainda ainda existam campos do SUS em branco vai para a critica
      If  Empty(&(cPrefiPR + "_TPAPAC")) .Or. Empty(&(cPrefiPR + "_CMCPAC")) .Or. ;
         Empty(&(cPrefiPR + "_CDAPRO"))
       cMsgErro += IIF(!EMPTY(cMsgErro), Chr(10), "") + STR0105 + GCZ->GCZ_NRSEQG // "Seq Guia - "
       cMsgErro += STR0106 // " Campos necessários para o faturamento do SUS não estão preenchidos "
       cMsgErro += STR0108 //"Tipo APAC/Motivo Cobrança/Ativ Prof."
      EndIf
     EndIf
    MsUnlock()            
    
    DbSelectArea(cAliasPr)
    DbSkip()
   End 
  Next nMark
 End Transaction
 
 If !Empty(cMsgErro)
  HS_MsgInf(cMsgErro, STR0064, STR0001)
  RestArea(aArea) 
  Return(.F.)
 EndIf
 
 RestArea(aArea) 
Return(.T.)
