#INCLUDE "HSPAHA58.ch"
#include "protheus.CH"
#include "dbtree.ch"
#INCLUDE "TopConn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHSPAHA58  บ Autor ณ Manoel             บ Data ณ  12/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ CADASTRO DE PACIENTES                                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function HSPAHA58()
 Private aRotina := {	{OemtoAnsi(STR0002), "axPesqui"    , 0, 1}, ; //"Pesquisar"
                     	{OemtoAnsi(STR0003), "HS_A58"	     , 0, 2}, ; //"Visualizar"
 					 															{OemtoAnsi(STR0004), "HS_A58"	     , 0, 3}, ; //"Incluir"
 					 															{OemtoAnsi(STR0005), "HS_A58"	     , 0, 4}, ; //"Alterar"
 					 															{OemtoAnsi(STR0006), "HS_A58"	     , 0, 5}, ; //"Excluir" 
                     	{OemtoAnsi(STR0021), "HS_ETQPACI()", 0, 3}, ; //"Etiqueta"
 					 															{OemtoAnsi(STR0015), "HS_A58EXT"	  , 0, 2}, ; //"Extrato"
                     	{OemtoAnsi(STR0032), "HS_PESQGD4"  , 0, 1} }  //"Carterinha"
 
 mBrowse(06, 01, 22, 75, "GBH")
Return(Nil)                                           

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ HS_A58   บ Autor ณ Cibele Peria       บ Data ณ  16/12/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Tratamento das Funcoes                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_A58(cAlias,nReg,nOpc)
 Local nOpcA := 0, nGDOpc := IIf(nOpc == 2 .Or. nOpc == 5, 0, GD_INSERT + GD_UPDATE + GD_DELETE), oDlgA58
 Local oFolder, nRecnoGd4, lAchouGd4:= .F., oEnchoice
 Local aButtons	:= 	{{"MAQFOTO", {|| HS_CapFoto(xFilial("GBH") + M->GBH_CODPAC, oEnchoice, "M->GBH_BITMAP")}, OemToAnsi( STR0045 ), OemToAnsi( STR0046 )}} //"Obtem Foto <F4>..."###"Foto"
 Local bKeyf4 :=	SetKey(VK_F4, {|| HS_CapFoto(xFilial("GBH") + M->GBH_CODPAC, oEnchoice, "M->GBH_BITMAP")})
 
 Private aTela := {}, aGets := {}
 Private aCGD4 := {}, aHGD4 := {}, nUGD4 := 0, nLGD4 := 0
 Private aHGF1 := {}, aCGF1 := {}, nUGF1 := 0, nLGF1 := 0, oGF1 
 Private aHGFD := {}, aCGFD := {}, nUGFD := 0, nLGFD := 0, oGFD
 Private oGD4, nGD4_CODPLA := 0, nGD4_MATRIC := 0, nGD4_DTVALI := 0
 Private aItensMar := {}
 Private lEdtCodLoc := INCLUI .and. (FunName() == "HSPAHA58") //Campo lEdtCodLoc usado no dicionario (X3_WHEN) do campo GBH_CODLOC

	Private cGBH_CEP 				:= ""
	Private cGBH_END 				:= ""
	Private cGBH_NUM 				:= ""
	Private cGBH_MUN 				:= ""
	Private cGBH_EST 				:= ""
	Private cGBH_TEL 				:= ""
	Private cGBH_BAIRRO  := ""
	Private cGBH_COMPLE 	:= ""
 Private cGFVPlano    := ""
   
	RegToMemory("GBH",(nOpc == 3)) // Gera variavies de memoria para o GBH
	
	If Type("cAgdNomPac") <> "U" .And. (nOpc == 3 .Or. FunName() == "HSPAHM39")
	 M->GBH_NOME := cAgdNomPac
	EndIf
	
	If Type("cAgdTelPac") <> "U" .And. (nOpc == 3 .Or. FunName() == "HSPAHM39")
  M->GBH_TEL := cAgdTelPac
 EndIf 
 
 If Type("cOrcSexo") <> "U" .And. (nOpc == 3 .Or. FunName() $ "HSPM24AA/HSPM24AI")
  M->GBH_SEXO := cOrcSexo
 EndIf 
 
 If Type("cOrcDtNasc") <> "U" .And. (nOpc == 3 .Or. FunName() $ "HSPM24AA/HSPM24AI")
  M->GBH_DTNASC := cOrcDtNasc
  M->GBH_IDADE  := HS_A58AGE()
 EndIf 
 
 nLGD4 := HS_BDados("GD4", @aHGD4, @aCGD4, @nUGD4, 1, M->GBH_CODPAC, IIf(nOpc # 3, "'" + M->GBH_CODPAC + "' == GD4->GD4_REGGER", Nil), , , , , "GD4_IDPADR", ,"GD4_IDPADR", "IIf(GD4->GD4_IDPADR =='1','LBTIK','LBNO')")
 nGD4_CODPLA := aScan(aHGD4, {| aVet | aVet[2] == "GD4_CODPLA"})
 nGD4_DESPLA := aScan(aHGD4, {| aVet | aVet[2] == "GD4_DESPLA"})
 nGD4_MATRIC := aScan(aHGD4, {| aVet | aVet[2] == "GD4_MATRIC"})
 nGD4_IDPADR := aScan(aHGD4, {| aVet | aVet[2] == "GD4_IDPADR"}) 
 nGD4_DTVALI := aScan(aHGD4, {| aVet | aVet[2] == "GD4_DTVALI"})
 
 If Type("cOrcCodPla") <> "U" .And. (nOpc == 3 .Or. FunName() $ "HSPM24AA/HSPM24AI")
  aCGD4[1,  nGD4_CODPLA] := cOrcCodPla
  aCGD4[1,  nGD4_DESPLA] := HS_IniPadR("GCM", 2, cOrcCodPla, "GCM_DESPLA",, .F.)
 EndIf 
 
 HS_BDados("GF1", @aHGF1, @aCGF1, @nUGF1, 1, M->GBH_CODPAC, "'" + M->GBH_CODPAC + "' == GF1->GF1_REGGER" )
 nGF1_SeqFon := aScan(aHGF1, {| aVet | aVet[2] == "GF1_SEQFON"})
 nOpcA   := 0                                                                    
 
 HS_BDados("GFD", @aHGFD, @aCGFD, @nUGFD, 1, M->GBH_CODPAC, IIf(nOpc # 3, "'" + M->GBH_CODPAC + "' == GFD->GFD_REGGER", Nil), , , , , "GFD_IDPADR", ,"GFD_IDPADR", "IIf(GFD->GFD_IDPADR =='1','LBTIK','LBNO')") 
 nGFD_SeqRes := aScan(aHGFD, {| aVet | aVet[2] == "GFD_SEQRES"})
 nGFD_Nome   := aScan(aHGFD, {| aVet | aVet[2] == "GFD_NOME  "})
 nGFD_IDPadr := aScan(aHGFD, {| aVet | aVet[2] == "GFD_IDPADR"})
 nGFD_Idade  := aScan(aHGFD, {| aVet | aVet[2] == "GFD_IDADE "})                   
 nGFD_Cep    := aScan(aHGFD, {| aVet | aVet[2] == "GFD_CEP   "})                   
 nGFD_Est    := aScan(aHGFD, {| aVet | aVet[2] == "GFD_EST   "})                   
 nGFD_Mun    := aScan(aHGFD, {| aVet | aVet[2] == "GFD_MUN   "})                   
 nGFD_Num    := aScan(aHGFD, {| aVet | aVet[2] == "GFD_NUM   "})                   
 nGFD_Bairro := aScan(aHGFD, {| aVet | aVet[2] == "GFD_BAIRRO"})                   
 nGFD_End    := aScan(aHGFD, {| aVet | aVet[2] == "GFD_END   "})                   
 nGFD_Tel    := aScan(aHGFD, {| aVet | aVet[2] == "GFD_TEL   "})
 nGFD_Com    := aScan(aHGFD, {| aVet | aVet[2] == "GFD_COMPLE"})                    
 nGFD_CodNac := aScan(aHGFD, {| aVet | aVet[2] == "GFD_CODNAC"})                    

 aSize := MsAdvSize(.T.)
 aObjects := {}	
 AAdd( aObjects, { 100, 070, .T., .T. } )	
 AAdd( aObjects, { 100, 030, .T., .T.,.T. } )	
 
 aInfo  := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
 aPObjs := MsObjSize( aInfo, aObjects, .T. )

 aObjects := {}	
 AAdd( aObjects, { 100, 100, .T., .T. } )	
 
 aInfo := { aPObjs[2, 1], aPObjs[2, 2], aPObjs[2, 3], aPObjs[2, 4], 0, 0 }
 aPGDs := MsObjSize( aInfo, aObjects, .T. )   
 
 DEFINE MSDIALOG oDlgA58 TITLE OemToAnsi(STR0001) From aSize[7],0 TO aSize[6], aSize[5]	PIXEL of oMainWnd//"Cadastro de Paciente" 
 
  oEnchoice:=MsMGet():New("GBH", nReg, nOpc,,,,, aPObjs[1],,,,,,oDlgA58)
  oEnchoice:oBox:Align := CONTROL_ALIGN_ALLCLIENT
  
  /* Preenche as variaveis utilizadas na funcao FS_EndGFD com o valor do campo antes de ser alterado, ou seja, assim que ele recebe o focus */
		oEnchoice:AENTRYCTRLS[aScan(oEnchoice:aGets, {| aVet | "GBH_CEP" 				$ aVet})]:BGOTFOCUS := {||	cGBH_CEP 					:= M->GBH_CEP,;
																																																																																																			cGBH_END 					:= M->GBH_END,; 
																																																																																																			cGBH_MUN 					:= M->GBH_MUN,;
																																																																																																			cGBH_EST 					:= M->GBH_EST,;
																																																																																																			cGBH_BAIRRO 		:= M->GBH_BAIRRO}
		oEnchoice:AENTRYCTRLS[aScan(oEnchoice:aGets, {| aVet | "GBH_END" 				$ aVet})]:BGOTFOCUS := {|| cGBH_END 					:= M->GBH_END} 
		oEnchoice:AENTRYCTRLS[aScan(oEnchoice:aGets, {| aVet | "GBH_NUM" 				$ aVet})]:BGOTFOCUS := {|| cGBH_NUM 					:= M->GBH_NUM} 
		oEnchoice:AENTRYCTRLS[aScan(oEnchoice:aGets, {| aVet | "GBH_MUN" 				$ aVet})]:BGOTFOCUS := {|| cGBH_MUN 					:= M->GBH_MUN} 
		oEnchoice:AENTRYCTRLS[aScan(oEnchoice:aGets, {| aVet | "GBH_EST" 				$ aVet})]:BGOTFOCUS := {|| cGBH_EST 					:= M->GBH_EST} 
		oEnchoice:AENTRYCTRLS[aScan(oEnchoice:aGets, {| aVet | "GBH_TEL" 				$ aVet})]:BGOTFOCUS := {|| cGBH_TEL 					:= M->GBH_TEL} 
		oEnchoice:AENTRYCTRLS[aScan(oEnchoice:aGets, {| aVet | "GBH_BAIRRO" 	$ aVet})]:BGOTFOCUS := {|| cGBH_BAIRRO 		:= M->GBH_BAIRRO} 
		oEnchoice:AENTRYCTRLS[aScan(oEnchoice:aGets, {| aVet | "GBH_COMPLE" 	$ aVet})]:BGOTFOCUS := {|| cGBH_COMPLE 		:= M->GBH_COMPLE} 
  
  @ aPObjs[2, 1], aPObjs[2, 2] FOLDER oFolder SIZE aPObjs[2, 3], aPObjs[2, 4] Pixel OF oDlgA58 Prompts STR0022, STR0023, STR0024 //"Planos"###"Telefones"###"Responsavel"
  oFolder:Align := CONTROL_ALIGN_BOTTOM
  
  oGD4 := MsNewGetDados():New(aPGDs[1, 1], aPGDs[1, 2], aPGDs[1, 3], aPGDs[1, 4], nGDOpc,,,,,,,,,, oFolder:aDialogs[1], aHGD4, aCGD4)
  oGD4:oBrowse:align:= CONTROL_ALIGN_ALLCLIENT
 
  oGF1 := MsNewGetDados():New(aPGDs[1, 1], aPGDs[1, 2], aPGDs[1, 3], aPGDs[1, 4], nGDOpc,,,,,,,,,, oFolder:aDialogs[2], aHGF1, aCGF1)
  oGF1:oBrowse:align:=CONTROL_ALIGN_ALLCLIENT   

  oGFD := MsNewGetDados():New(aPGDs[1, 1], aPGDs[1, 2], aPGDs[1, 3], aPGDs[1, 4], nGDOpc,,,,,,,,,, oFolder:aDialogs[3], aHGFD, aCGFD)
  oGFD:oBrowse:align:=CONTROL_ALIGN_ALLCLIENT   
  oGFD:oBrowse:BlDblClick := {|| FS_ResDbC(oGFD:oBrowse:nAt)}                  
  oGFD:oBrowse:BADD       := {|| FS_NovLinR()}                              
  oGFD:oBrowse:bDelete    := {|| IIf(FS_VldDel("GFD"), oGFD:DELLINE(), .F.)}      
  
  oGD4:oBrowse:BlDblClick := {|| FS_DblClk(oGD4:oBrowse:nAt)}
  oGD4:cFieldOk           := "HS_DuplA58()"
  oGD4:bLinhaOK           := {|| FS_PlanoOK() }
  oGD4:oBrowse:BADD       := {|| FS_NovLin()}                                    
  oGD4:oBrowse:bDelete    := {|| IIf(FS_VldDel("GD4"), oGD4:DELLINE(), .F.)}
  oGD4:bChange            := {|| FS_SetaPla() }
 ACTIVATE MSDIALOG oDlgA58 ON INIT EnchoiceBar(oDlgA58, {|| nOpcA := 1, IIF(Obrigatorio(aGets, aTela) .And. FS_VldOkCPF() .and. FS_TudoOK(oGD4, nGD4_CODPLA) .and. FS_TudoOK(oGFD, nGFD_Nome), oDlgA58:End(), nOpcA := 0)}, ;
                                                        {|| nOpcA := 0, oDlgA58:End()},, aButtons)

 If (nOpcA == 1) .And. (nOpc # 2)

  Begin Transaction
   If Type("cAgdNomPac") <> "U" .And. (FunName() == "HSPAHM39")
	   cAgdNomPac := M->GBH_NOME
	  EndIf
	 
	  If Type("cAgdTelPac") <> "U" .And. (FunName() == "HSPAHM39")
	   cAgdTelPac := M->GBH_TEL
	  EndIf     
	 
	  If Type("cAgdRegGer") <> "U" .And. (FunName() == "HSPAHM39")
	   cAgdRegGer := M->GBH_CODPAC
	  EndIf     
	  
   FS_GrvA58(nOpc)
   FS_GrvGF1()
   FS_GrvGFD()   
   
   nRecnoGd4 := GD4->(Recno())
   DbSelectArea("GD4")
   DbSetOrder(2) //GD4_FILIAL+GD4_REGGER+GD4_IDPADR
   If DbSeek(xFilial("GD4")+ M->GBH_CODPAC + "1")
    lAchouGd4 :=.T.
   EndIf
	                       
 
	  If Type("cAgdCodPla") <> "U" .And. (FunName() == "HSPAHM39") .And. lAchouGd4   
     cAgdCodPla := GD4->GD4_CODPLA
   EndIf
   
   If Type("cAgdMatric") <> "U" .And. (FunName() == "HSPAHM39") .And. lAchouGd4   
     cAgdMatric := GD4->GD4_MATRIC
   EndIf 
   
   DbGoto(nRecnoGd4)
	 
  End Transaction 
  
  While __lSx8
   ConfirmSx8()
  EndDo  
 Else
  While __lSx8
   RollBackSx8()
  EndDo            
 EndIf 
 
 SetKey(VK_F4, bKeyf4)
Return(nOpcA == 1)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GrvA58 บ Autor ณ Cibele Peria       บ Data ณ  16/12/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina de atualizacao                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_GrvA58(nOpc)
 Local lRet := .T., wProcura := .F., lAchou := .F., nForACols := 0
 Local nForDel := 0
 
 If nOpc # 2 // nao for consulta    
  
  CursorWait()
  
		If Inclui
  	M->GBH_CODPAC := HS_VSxeNum("GBH", "M->GBH_CODPAC", 1)
  Endif

  DbSelectArea("GBH")
  DBSetOrder(1)								// GBH_FILIAL + GBH_CODPAC
  wProcura := dbseek(xFilial("GBH") + M->GBH_CODPAC)
  If Inclui .Or. Altera
   If lRet := HS_IncSa1(nOpc)
    RecLock("GBH", nOpc == 3)
     HS_GRVCPO("GBH")
     GBH->GBH_LOGARQ := HS_LogArq()     
    MsUnlock() 

    If !( len(oGD4:aCols) == 1 .And. Empty(oGD4:aCols[1,nGD4_CODPLA]) )  
  	 	For nForACols := 1 To Len(oGD4:aCols)
    		DbSelectArea("GD4")
      DbSetOrder(1)
      lAchou := DbSeek(xFilial("GD4") + GBH->GBH_CODPAC + oGD4:aCols[nForACols, nGD4_CODPLA] )
      If oGD4:aCols[nForACols, nUGD4+1] .And. lAchou        // exclusao
 	     RecLock("GD4", .F., .T.)
        DbDelete()
       MsUnlock()
      Else
       If !oGD4:aCols[nForACols, nUGD4+1]
        RecLock("GD4", !lAchou)
        HS_GRVCPO("GD4", oGD4:aCols, oGD4:aHeader, nForACols)
         GD4_FILIAL := xFilial("GD4")
         GD4_IDPADR := IIf(oGD4:aCols[nForACols,nGD4_IDPADR] == "LBNO","0","1")
         GD4_REGGER := GBH->GBH_CODPAC
      			GD4_CODCON := Posicione("GCM", 2, xFilial("GCM") + oGD4:aCols[nForACols, nGD4_CODPLA], "GCM_CODCON")
         GD4_LOGARQ := HS_LogArq()
        MsUnlock()                  
       Endif 
      Endif 
     Next   
    Endif
   EndIf 

   If nOpc == 4
    dbSelectArea("GCY")
    dbSetOrder(2)
    IF dbseek(xFilial("GBH") + M->GBH_CODPAC)
     While GCY->GCY_REGGER == M->GBH_CODPAC
      RecLock("GCY", .F.)
       GCY->GCY_SEXO := GBH->GBH_SEXO
      MsUnlock()                  
      dbSkip()
     Enddo 
    EndIf 

    dbSelectArea("GO0")
    dbSetOrder(5)
    IF dbseek(xFilial("GBH") + M->GBH_CODPAC)
     While GO0->GO0_REGGER == M->GBH_CODPAC
      RecLock("GO0", .F.) 
       GO0->GO0_SEXO := GBH->GBH_SEXO
      MsUnlock()
      dbSkip()                 
     Enddo 
    EndIf 
   EndIf
   
  Else  // exclusao
   If lRet := HS_IncSa1(nOpc)
    If wProcura
     If !( len(oGD4:aCols) == 1 .And. Empty(oGD4:aCols[1,nGD4_CODPLA]) ) 
      For nForDel := 1 To Len(oGD4:aCols)
       DbSelectArea("GD4")
       DbSetOrder(1)
       If DbSeek(xFilial("GD4") + GBH->GBH_CODPAC + oGD4:aCols[nForDel,nGD4_CODPLA])
        RecLock("GD4", .F., .T.)
         DbDelete()
        MsUnlock()
       Endif
      Next
     Endif 
     DbSelectArea("GBH")
     RecLock("GBH", .F., .T.)
     	DBDelete()
     MsUnlock()
    Endif 
   Endif 
  Endif
  
  CursorArrow()

 EndIf              
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_VldA58 บ Autor ณ Cibele Peria       บ Data ณ  16/12/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Validacao dos edicao dos campos                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HS_VldA58()
 Local   lRet   := .T.
 Local aAreaOld := GetArea()
 Local nCont    := 0
  
 If ReadVar() == "M->GBH_CODLOC"
  DbSelectArea("GCS")
  DbSetOrder(1)
  If DbSeek(xFilial("GCS") + M->GBH_CODLOC) 
   M->GBH_NOMLOC := GCS->GCS_NOMLOC //GDFieldPut("GBH_NOMLOC", GCS->GCS_NOMLOC)
  Else
   HS_MsgInf(STR0016, STR0008, STR0031) //###"Setor invalido"###"Verifique"###"Valida็ใo da digita็ใo"
  Endif
 ElseIf ReadVar() == "M->GBH_DTNASC"
  If M->GBH_DTNASC > dDataBase
   HS_MsgInf(STR0029, STR0010, STR0031) //"Data de Nascimento invalida (maior que a data atual)!"###"Aten็ใo"###"Valida็ใo da digita็ใo"
   lRet := .F.
  Else 
   M->GBH_IDADE := HS_A58AGE()
  Endif 
  
 ElseIf ReadVar() == "M->GD4_CODPLA"
  DbSelectArea("GCM")
  DbSetOrder(2)																//GCM_FILIAL + GCM_CODPLA
  lRet := DbSeek(xFilial("GCM") + M->GD4_CODPLA) 
  If lRet
   DbSelectArea("GA9")
   DbSetOrder(1)
   If Dbseek(xFilial("GA9") + GCM->GCM_CODCON) 
    If GA9->GA9_TIPCON == "1"
     oGD4:aCols[oGD4:oBrowse:nAT,nGD4_DTVALI]:= ctod(str(day(ddatabase) )+"/"+ str(month(ddatabase)) + "/" + (str(year(ddatabase)+100)))
    Else
     oGD4:aCols[oGD4:oBrowse:nAT,nGD4_DTVALI]:= CTOD("  /  /  ")
    Endif
   Endif
  Endif   				
  GDFieldPut("GD4_DESPLA", GCM->GCM_DESPLA)
  If !lRet
   HS_MsgInf(STR0007, STR0008, STR0031) //"Plano invalido"###"Verifique"###"Valida็ใo da digita็ใo"
 	Endif   
   
 ElseIf ReadVar() == "M->GD4_IDPADR"
  M->GD4_IDPADR := IIF(M->GD4_IDPADR == "LBTIK","LBTIK","LBNO")
 ElseIf ReadVar() == "M->GFD_IDPADR"
  M->GFD_IDPADR := IIF(M->GFD_IDPADR == "LBTIK","LBTIK","LBNO")  
 
 ElseIf ReadVar() == "M->GFD_DTNASC" /* Data de nascimento do Responsavel */
	 
		cIdade := HS_AGEGER(M->GFD_DTNASC) 
		If Val(SubStr(cIdade, 1, 3)) < 18
			HS_MsgInf(STR0034, STR0010, STR0031) //"O Responsแvel deve ser maior de idade."###"Aten็ใo"###"Valida็ใo da digita็ใo"
			lRet := .F.
		Else
			oGFD:aCols[oGFD:oBrowse:nAT,nGFD_IDADE] := cIdade
		EndIf
	  
 ElseIf ReadVar() == "M->GD4_IDEATI"
  If M->GD4_IDEATI == "0" .and. oGD4:aCols[oGD4:oBrowse:nAT,nGD4_IDPADR] == "LBTIK"
   HS_MsgInf(STR0013, STR0010, STR0031) //"Plano padrao nao pode ser desativado. Selecione outro plano padrao antes de desativar o atual.""###"Atencao"###"Valida็ใo da digita็ใo"
   lRet := .f.
  Endif
  
 ElseIf ReadVar() == "M->GD4_SQCATP"
  If !(lRet := HS_SeekRet("GFV", "oGD4:aCols[oGD4:oBrowse:nAT,nGD4_CODPLA] + M->GD4_SQCATP", 1, .F., "GD4_NMCATP", "GFV_NOMCAT",,, .T.))
   HS_MsgInf(STR0039 + oGD4:aCols[oGD4:oBrowse:nAT,nGD4_CODPLA] + STR0040,STR0010,STR0041) //"Categoria do Plano ["###"] nใo encontrada"###"Aten็ใo"###"Valida็ใo da Categoria"
  Endif 

 ElseIf 	Readvar() == "M->GBH_CEP" .Or. Readvar() == "M->GBH_TEL" .Or. Readvar() == "M->GBH_END" .Or. Readvar() == "M->GBH_NUM" .Or. ;
         Readvar() == "M->GBH_MUN" .Or. Readvar() == "M->GBH_BAIRRO" .OR. Readvar() == "M->GBH_COMPLE" .OR. Readvar() == "M->GBH_EST"
  FS_EndGFD() //Sugere endereco do paciente para o responsavel caso ele seja menor de idade.
  
  If Readvar() == "M->GBH_CEP" .And. GBH->GBH_CEP <> M->GBH_CEP
   M->GBH_NUM := Space(Len(GBH->GBH_NUM))
  EndIf 
  
 ElseIf Readvar() == "M->GBH_CODEMP"	/* Codigo da Empresa */
 	If !Empty(M->GBH_CODEMP)
 		If Empty(M->GBH_DESEMP := HS_IniPadr( "GAE", 1, M->GBH_CODEMP, "GAE_NOME",, .F.))
 			HS_MsgInf(STR0033, STR0010, STR0031) //"Empresa nใo Cadastrada."###"Aten็ใo"###"Valida็ใo da digita็ใo"
 			lRet := .F.
 		EndIf
 	Else
			M->GBH_DESEMP := "" 	
 	EndIf
 
 ElseIf Readvar() == "M->GFD_NOME"	/* Nome do Responsavel */
 	If !Empty(M->GFD_NOME)
   FS_EndGFD(oGFD:oBrowse:nAt)
 	EndIf
 
 ElseIf Readvar() == "M->GBH_CODNAC"
  HS_SeekRet("SX5","'34'+M->GBH_CODNAC",1,.F.,"GBH_DESNAC","X5_DESCRI")
 
 ElseIf Readvar() == "M->GBH_NOME"
  If SUBSTR(M->GBH_NOME, 1, 1) == " "
   HS_MsgInf(STR0047, STR0010, STR0031) //"Caraceter(es) iniciais em branco"###"Aten็ใo"###"Valida็ใo da digita็ใo"
   lRet := .F.
  EndIf
  
  If lRet
   For nCont := 1 to Len(Alltrim(M->GBH_NOME))
    If !(lRet := SUBSTR(M->GBH_NOME , nCont, 1) $ "ABCDEFGHIJKLMNOPQRSTUVWXYZ'- ")
     HS_MsgInf(STR0048 + SUBSTR(M->GBH_NOME , nCont, 1) + " ]", STR0010, STR0031) //"Caracter invแlido [ "###"Aten็ใo"###"Valida็ใo da digita็ใo"
     Exit
    EndIf 
   Next
  EndIf
  
 Endif
 
 RestArea(aAreaOld)
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_IncSa1 บ Autor ณ                    บ Data ณ             บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HS_IncSa1(nOpc)
 Local nOpcAuto := nOpc, aCliente := {}
 Local  aAreaOld := GetArea()
 Local lRet   := .F.
 
 Private lMsHelpAuto := .T.
 Private lMsErroAuto := .F.                
 
 If nOpcAuto == 5 // Exclusใo       
  If !FS_VldExc()
   RestArea(aAreaOld)
   Return(.F.)
  EndIf
 EndIf 
 
 If nOpcAuto == 3 
  M->GBH_CODCLI := HS_VSxeNum("SA1", "M->A1_COD", 1)
  M->GBH_LOJA := IIf(Empty(M->GBH_LOJA), '01', M->GBH_LOJA)
 EndIf 
 
 aCliente := {{"A1_FILIAL", xFilial("SA1"), NIL}, ;
              {"A1_NREDUZ", M->GBH_NOME   , NIL}, ;
              {"A1_TIPO"  , "F"           , NIL}, ;
              {"A1_COD"   , M->GBH_CODCLI , NIL}, ;
              {"A1_LOJA"  , M->GBH_LOJA   , NIL}, ;
              {"A1_CLICNV", "0"           , NIL}, ;
              {"A1_NOME"  , M->GBH_NOME   , NIL}, ;
              {"A1_DTNASC", M->GBH_DTNASC , NIL}, ;
              {"A1_END"   , AllTrim(M->GBH_END) +", " + AllTrim(M->GBH_NUM), NIL}, ;
              {"A1_MUN"   , M->GBH_MUN    , NIL}, ;
              {"A1_EST"   , M->GBH_EST    , NIL}, ;
              {"A1_BAIRRO", M->GBH_BAIRRO , NIL}, ;
              {"A1_CEP"   , M->GBH_CEP    , NIL}, ;
              {"A1_TEL"   , M->GBH_TEL    , NIL}, ;
              {"A1_PESSOA", "F"           , NIL}, ;
              {"A1_CGC"   , M->GBH_CPF    , NIL}, ;
              {"A1_RG"    , M->GBH_RG     , NIL}}
              
 Begin Transaction             
  MSExecAuto({|X, Y| Mata030(X, Y)}, aCliente, nOpcAuto)
  If lMsErroAuto
   If nOpcAuto == 3
    RollBackSx8()
   EndIf
   DisarmTransaction()
  EndIf
  
  If lMsErroAuto
   Mostraerro()
   lRet := .F.
  Else
   If nOpcAuto == 3
    ConfirmSx8()
   EndIf

   M->GBH_CODCLI := SA1->A1_COD
   M->GBH_LOJA   := SA1->A1_LOJA

   If GBH->GBH_NOME <> M->GBH_NOME
    DbSelectArea("GCY")
    DbSetOrder(2)
    DbSeek(xFilial("GCY") + M->GBH_CODPAC)
    While !Eof() .And. GCY->GCY_REGGER == M->GBH_CODPAC
     RecLock("GCY", .F.)
      GCY->GCY_NOME := M->GBH_NOME
     MsUnLock()
    DbSkip()
    End
   
    DbSelectArea("GCZ")
    DbSetOrder(11)
    DbSeek(xFilial("GCZ") + M->GBH_CODPAC)
    While !Eof() .And. GCZ->GCZ_REGGER == M->GBH_CODPAC
     RecLock("GCZ", .F.)
      GCZ->GCZ_NOME := M->GBH_NOME
     MsUnLock()
     DbSkip()  

    //Replica altera็ใo no nome do Paciente para todas tabelas afins.
    TcSqlExec("UPDATE " + RetSqlName("GBY") + " SET GBY_NOMPAC = '" + M->GBH_NOME + "' WHERE GBY_REGATE IN (SELECT GCY_REGATE FROM " + RetSqlName("GCY") + " WHERE GCY_REGGER = '" + M->GBH_CODPAC + "') AND GBY_FILIAL = '" + xFilial("GBY") + "' AND D_E_L_E_T_ <> '*'")
    TcSqlExec("UPDATE " + RetSqlName("GM8") + " SET GM8_NOMPAC = '" + M->GBH_NOME + "' WHERE GM8_REGGER = '" + M->GBH_CODPAC + "' AND GM8_FILIAL = '" + xFilial("GM8") + "' AND D_E_L_E_T_ <> '*'")
    TcSqlExec("UPDATE " + RetSqlName("GM9") + " SET GM9_NOMPAC = '" + M->GBH_NOME + "' WHERE GM9_REGGER = '" + M->GBH_CODPAC + "' AND GM9_FILIAL = '" + xFilial("GM9") + "' AND D_E_L_E_T_ <> '*'")
    TcSqlExec("UPDATE " + RetSqlName("GMA") + " SET GMA_NOMPAC = '" + M->GBH_NOME + "' WHERE GMA_REGGER = '" + M->GBH_CODPAC + "' AND GMA_FILIAL = '" + xFilial("GMA") + "' AND D_E_L_E_T_ <> '*'")
    TcSqlExec("UPDATE " + RetSqlName("GMJ") + " SET GMJ_NOMPAC = '" + M->GBH_NOME + "' WHERE GMJ_REGGER = '" + M->GBH_CODPAC + "' AND GMJ_FILIAL = '" + xFilial("GMJ") + "' AND D_E_L_E_T_ <> '*'")
    TcSqlExec("UPDATE " + RetSqlName("GML") + " SET GML_NOMPAC = '" + M->GBH_NOME + "' WHERE GML_REGGER = '" + M->GBH_CODPAC + "' AND GML_FILIAL = '" + xFilial("GML") + "' AND D_E_L_E_T_ <> '*'")
    TcSqlExec("UPDATE " + RetSqlName("GMM") + " SET GMM_NOMPAC = '" + M->GBH_NOME + "' WHERE GMM_REGGER = '" + M->GBH_CODPAC + "' AND GMM_FILIAL = '" + xFilial("GMM") + "' AND D_E_L_E_T_ <> '*'")
    TcSqlExec("UPDATE " + RetSqlName("GSE") + " SET GSE_NOMPAC = '" + M->GBH_NOME + "' WHERE GSE_REGGER = '" + M->GBH_CODPAC + "' AND GSE_FILIAL = '" + xFilial("GSE") + "' AND D_E_L_E_T_ <> '*'")
    TcSqlExec("UPDATE " + RetSqlName("GSA") + " SET GSA_NOMPAC = '" + M->GBH_NOME + "' WHERE GSA_REGGER = '" + M->GBH_CODPAC + "' AND GSA_FILIAL = '" + xFilial("GSA") + "' AND D_E_L_E_T_ <> '*'")	
    TcSqlExec("UPDATE " + RetSqlName("GO0") + " SET GO0_NOMPAC = '" + M->GBH_NOME + "' WHERE GO0_REGGER = '" + M->GBH_CODPAC + "' AND GO0_FILIAL = '" + xFilial("GO0") + "' AND D_E_L_E_T_ <> '*'")
    TcSqlExec("UPDATE " + RetSqlName("GB2") + " SET GB2_NOME = 'RN " + M->GBH_NOME + "' WHERE GB2_REGATE IN (SELECT GCY_REGATE FROM " + RetSqlName("GCY") + " WHERE GCY_REGGER = '" + M->GBH_CODPAC + "') AND GB2_FILIAL = '" + xFilial("GB2") + "' AND D_E_L_E_T_ <> '*'")
    TcSqlExec("UPDATE " + RetSqlName("GAI") + " SET GAI_NOMPAC = '" + M->GBH_NOME + "' WHERE GAI_FILIAL = '" + xFilial("GAI") + "' AND D_E_L_E_T_ <> '*' AND GAI_REGATE IN (SELECT GCY_REGATE FROM " + RetSqlName("GCY") + " WHERE GCY_REGGER = '" + M->GBH_CODPAC + "') AND SUBSTRING(GAI_NOMPAC, 1, 3) <> 'RN '")
    TcSqlExec("UPDATE " + RetSqlName("GAI") + " SET GAI_NOMPAC = 'RN " + M->GBH_NOME + "' WHERE GAI_FILIAL = '" + xFilial("GAI") + "' AND D_E_L_E_T_ <> '*' AND GAI_REGATE IN (SELECT GCY_REGATE FROM " + RetSqlName("GCY") + " WHERE GCY_REGGER = '" + M->GBH_CODPAC + "') AND SUBSTRING(GAI_NOMPAC, 1, 3) = 'RN '")    
    TcSqlExec("UPDATE " + RetSqlName("GAV") + " SET GAV_NOME = '" + M->GBH_NOME + "' WHERE GAV_FILIAL = '" + xFilial("GAV") + "' AND D_E_L_E_T_ <> '*' AND GAV_REGGER = '" + M->GBH_CODPAC + "' AND SUBSTRING(GAV_NOME, 1, 3) <> 'RN '")
    TcSqlExec("UPDATE " + RetSqlName("GAV") + " SET GAV_NOME = 'RN " + M->GBH_NOME + "' WHERE GAV_FILIAL = '" + xFilial("GAV") + "' AND D_E_L_E_T_ <> '*' AND GAV_REGGER = '" + M->GBH_CODPAC + "' AND SUBSTRING(GAV_NOME, 1, 3) = 'RN '")    
    TcSqlExec("UPDATE " + RetSqlName("GD4") + " SET GD4_NOMTIT = '" + M->GBH_NOME + "' WHERE GD4_REGGER = '" + M->GBH_CODPAC + "' AND GD4_NOMTIT = (SELECT GBH_NOME FROM "+ RetSqlName("GBH") +" WHERE GBH_CODPAC = '"+ M->GBH_CODPAC +"') AND GD4_FILIAL = '" + xFilial("GD4") + "' AND D_E_L_E_T_ <> '*'")

    End       
   EndIf
   lRet := .T.
  EndIf 

 End Transaction 

 RestArea(aAreaOld)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_VldExc บAutor  ณLuiz Pereira S. Jr. บ Data ณ  26/05/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz as validacoes de exclusao de prontuario.                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FS_VldExc()
 Local aArea := GetArea()
 Local lRet   := .T.    

 DbSelectArea("GCY")
 DbSetOrder(2)
 If DbSeek(xFilial("GCY") + M->GBH_CODPAC)
  HS_MsgInf(STR0011, STR0010, STR0006) //"Exclusao nao permitida. Paciente com Atendimento"###"Atencao"###"Excluir"
  Return(.F.)
 Else
  DbSelectArea("GM8")
  DbSetOrder(10) // GM8_FILIAL+GM8_REGGER+GM8_CODPRO+DTOS(GM8_DATAGE)+GM8_STATUS
  DbSeek(xFilial("GM8") + M->GBH_CODPAC)
  While xFilial("GM8") == GM8->GM8_FILIAL .And. M->GBH_CODPAC == GM8->GM8_REGGER .And. lRet
   If GM8->GM8_DATAGE >=dDatabase .And. GM8->GM8_STATUS $ "1#3#4#5"
    HS_MsgInf(STR0035, STR0010, STR0006) //"Exclusใo nใo permitida. Paciente com agenda ambulatorial marcada"###"Atencao"###"Excluir"
    RestArea(aArea)
    Return(.F.)
   EndIf  
   DbSkip()
  End
  
  DbSelectArea("GMJ")
  DbSetOrder(5) //GMJ_FILIAL+GMJ_REGGER+DTOS(GMJ_DATAGE)+GMJ_CODPRO
  If DbSeek(xFilial("GMJ") + M->GBH_CODPAC)
   HS_MsgInf(STR0036, STR0010, STR0006) //"Exclusใo nใo permitida. Paciente com reserva cir๚rgica"###"Atencao"###"Excluir"
   RestArea(aArea)
   Return(.F.)
  EndIf
 EndIf
 
 RestArea(aArea)
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_TudoOK บ Autor ณ Cibele Peria       บ Data ณ  17/12/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verificacao de validade da confirmacao de atualizacao      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_TudoOK(oOK,nPos)
 Local lRet := .T., nForACols := 0, lAchou := .F.
 
 If !(lRet := Len(oOK:aCols) == 1 .And. Empty(oOK:aCols[1,nPos])) .And. (lRet := oOk:TudoOK())

  For nForaCols := 1 to len(oOK:aCols)
   If oOK:aCols[nForACols,IIF(oOK = oGD4,nGD4_IDPADR, nGFD_IDPADR)] == "LBTIK"
    lAchou := .T.
    Exit
   Endif
  Next

  If !lAchou
   If oOK == oGD4
    HS_MsgInf(STR0012, STR0010, STR0001) //"Por favor, marque o plano padrao do paciente!"###"Atencao"###"Cadastro de pacientes"
   ElseIf oOk == oGFD
    HS_MsgInf(STR0025, STR0010, STR0001) //"Por favor, marque o responsavel padrao do paciente!"###"Atencao"###"Cadastro de pacientes"
   EndIf
   lRet := .F.
  Endif

 Endif

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FS_MPlan บ Autor ณ Cibele Peria       บ Data ณ  21/12/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Marca/Desmarca plano padrao do paciente                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_DblClk(nMar)
 Local nForACols := 0
                         
 If oGD4:aHeader[oGD4:oBrowse:nColPos, 2] == "GD4_IDPADR" .and. !oGD4:aCols[nMar,nUGD4+1]
  If oGD4:aCols[nMar,nGD4_IDPadr] == "LBNO"
   oGD4:aCols[nMar,nGD4_IDPadr] := "LBTIK"
   For nForACols := 1 to len(oGD4:aCols)
    If oGD4:aCols[nForACols,nGD4_IDPadr] == "LBTIK" .And. nForACols <> nMar
     oGD4:aCols[nForACols,nGD4_IDPadr] := "LBNO"
     Exit
    Endif 
   Next
  Endif
 Else
  oGD4:EDITCELL( oGD4:OBROWSE, oGD4:oBrowse:nAt, oGD4:oBrowse:nColPos )
 EndIf
 oGD4:oBrowse:Refresh()   
 
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FS_NovLinบ Autor ณ Cibele Peria       บ Data ณ  29/12/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Gera nova linha no browse                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_NovLin()
 oGD4:lChgField := .F.
 oGD4:AddLine()
 oGD4:aCols[len(oGD4:aCols), nGd4_IdPadr] := IIF(len(oGD4:aCols) == 1, "LBTIK", "LBNO") //Se primeira ocorrencia, gera marcado
Return   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FS_NovLinRบ Autor ณ Daniel Peixoto    บ Data ณ  20/09/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Gera nova linha no browse                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_NovLinR()
 oGFD:lChgField := .F.
 oGFD:AddLine()
 oGFD:aCols[len(oGFD:aCols), nGfd_IdPadr] := IIF(len(oGFD:aCols) == 1, "LBTIK", "LBNO") //Se primeira ocorrencia, gera marcado
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FS_VldDelบ Autor ณ Cibele Peria       บ Data ณ  11/01/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Valida exclusao de uma linha                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_VldDel(Alias)
 Local lRet := .T.
 
 If Alias == "GD4"
  If oGD4:aCols[oGD4:oBrowse:nAt,nGD4_IDPadr] == "LBTIK" 
   HS_MsgInf(STR0014, STR0010, STR0006) //"Plano padrao nao pode ser excluido. Selecione outro plano padrao antes de excluir o atual."###"Atencao"###"Excluir"
   lRet := .F.
  ElseIf !oGD4:aCols[oGD4:oBrowse:nAt,nUGD4+1]
   DbSelectArea("GCZ")
   DbSetOrder(13)
   If DbSeek(xFilial("GCZ") +  oGD4:aCols[oGD4:oBrowse:nAt,nGD4_CodPla] + M->GBH_CODPAC)
    HS_MsgInf(STR0019, STR0010, STR0001) //"Plano ja utilizado em atendimento do paciente. Exclusao nao permitida!"###"Atencao"###"Cadastro de pacientes"
    lRet := .F.
   Endif 
  Endif 
 
 ElseIf Alias == "GFD"
	 If oGFD:aCols[oGFD:oBrowse:nAt,nGFD_IDPadr] == "LBTIK" 
   HS_MsgInf(STR0026, STR0010, STR0001) //"Responsavel padrao nao pode ser excluido. Selecione outro responsavel padrao antes de excluir o atual"###"Atencao"###"Cadastro de pacientes"
   lRet := .F.
  EndIf
 
 EndIf
 
Return(lRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณHS_A58EXT ณ Autor ณ Robson Ramiro A. Oliveณ Data ณ 17.03.05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณ Extrato do paciente                                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ HS_M39EXT                                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SIGAHSP                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_A58EXT(cAlias, nReg, nOpc)

HS_EXTM24C(GBH->GBH_CODPAC, "P", nOpc)

Return Nil    
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณHS_GrvGF1 ณ Autor ณ MARCELO JOSE          ณ Data ณ 13.06.05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณ GRAVA ARQUIVO DE TELEFONES DO PACIENTE NEWGETDADOS FOLDER 2ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SIGAHSP                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_GrvGF1()
 Local   nItem 				:= 0
 Local   cAliasOld := Alias(), lAchou := .F.
 
 For nItem := 1 To Len(oGF1:aCols)
  DbSelectArea("GF1")
  DbSetOrder(1)
  lAchou := !Empty(oGF1:aCols[nItem, nGF1_SeqFon]) .And. DbSeek(xFilial("GF1") + M->GBH_CODPAC + oGF1:aCols[nItem, nGF1_SeqFon])
  If oGF1:aCols[nItem, Len(oGF1:aCols[nItem])] .And. lAchou /* exclusao */
   RecLock("GF1", .F., .T.)
   DbDelete()
   MsUnlock()
   WriteSx2("GF1")
  Else   
   If !lAchou
    M->GF1_SEQFON := HS_VSxeNum("GF1", "M->GF1_SEQFON", 1)                          
   Else
    M->GF1_SEQFON := oGF1:aCols[nItem, nGF1_SeqFon]
   EndIf
    
   RecLock("GF1", !lAchou)
    HS_GRVCPO("GF1", oGF1:aCols, oGF1:aHeader, nItem)
    GF1->GF1_FILIAL := xFilial("GF1")
    GF1->GF1_SEQFON := M->GF1_SEQFON
    GF1->GF1_REGGER := M->GBH_CODPAC
    GF1->GF1_LOGARQ := HS_LogArq()
   MsUnlock()                  
  EndIf 
 Next
 
 DbSelectArea(cAliasOld)
Return() 
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑ      chama etiqueta da DO CADASTRO DE PACIENTE                          ฑฑ
ฑฑ      MARCELO JOSE                                       30/08/2005      ฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
//*** ATENCAO ESTA ETIQUETA EH PARA OS GBH - CADASTRO DE PACIENTES
FUNCTION HS_ETQPACI()
 Local cNomeEtq := ALLTRIM(GETMV("MV_ETIQPAC"))
 IF !Empty(cNomeEtq)
  /* 1o. parametro nome da etiqueta*/
  /* 2o. parametro matriz com: 1=qtde de cada etiq. parametro pergunta de/ate */
  HSPAHR71(cNomeEtq,{1,GBH->GBH_CODPAC,GBH->GBH_CODPAC} )
 Else 
  HS_MsgInf(STR0027, STR0010, STR0001)   //"O nome da etiqueta NAO esta informado no parametro MV_ETIQPAC...Operacao cancelada."###"Atencao"###"Cadastro de pacientes"
 EndIf
Return(Nil)                             

// Calculo da idade do paciente
Function HS_A58Age(dNasc)
 Local aAge := "", cRetAge := ""

 Default dNasc := M->GBH_DTNASC
 
 aAge    := HS_DIFDATA(dNasc, DDATABASE)
 
 cRetAge := Str(aAge[1], 3, 0) + STR0028 + Str(aAge[2], 2, 0) + "m" + Str(aAge[3], 2, 0) + "d"

Return(cRetAge)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_DuplA58บ Autor ณ Cibele Peria       บ Data ณ  01/09/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Valida o duplicidade de ocorrencia nas getdados            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_DuplA58()
 Local nPosDupl := 0
 Local lRet     := .T.
 
 If Empty(&(ReadVar()))
  Return(.T.)
 Endif 
 
 If ReadVar() == "M->GD4_CODPLA"
  If (nPosDupl := aScan(oGD4:aCols, {| aVet | aVet[nGD4_CODPLA] == M->GD4_CODPLA}) ) <> oGD4:nAt .and. nPosDupl <> 0
 		HS_MsgInf(STR0020 + ALLTRIM(STR(nPosDupl)) + ".", STR0010, STR0001) //"Informacao ja cadastrada. Por favor, verifique a linha "###"Atencao"###"Cadastro de pacientes"
 		lRet := .F.
	 Endif
	 cGFVPlano := M->GD4_CODPLA
 Endif	 

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณHS_GrvGFD ณ Autor ณ MARCELO JOSE          ณ Data ณ 16.09.05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณ GRAVA ARQUIVO DE RESPONSAVEIS DO PACIENTE  FOLDER 3        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SIGAHSP                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_GrvGFD()
 Local   nItem 				:= 0
 Local   cAliasOld := Alias(), lAchou := .F.
 
 For nItem := 1 To Len(oGFD:aCols)
  DbSelectArea("GFD")
  DbSetOrder(1)
  lAchou := !Empty(oGFD:aCols[nItem, nGFD_SeqRes]) .And. DbSeek(xFilial("GFD") + oGFD:aCols[nItem, nGFD_SeqRes])
  If oGFD:aCols[nItem, Len(oGFD:aCols[nItem])] .And. lAchou /* exclusao */
   RecLock("GFD", .F., .T.)
   DbDelete()
   MsUnlock()
   WriteSx2("GFD")
  Else   
   If !Empty(oGFD:aCols[nItem, nGFD_Nome])
    If !lAchou
    	M->GFD_SEQRES := HS_VSxeNum("GFD", "M->GFD_SEQRES", 1)                          
    Else
     M->GFD_SEQRES := oGFD:aCols[nItem, nGFD_SEQRES]
    EndIf	
    
    RecLock("GFD", !lAchou)
     HS_GRVCPO("GFD", oGFD:aCols, oGFD:aHeader, nItem)
     GFD->GFD_FILIAL := xFilial("GFD")
     GFD->GFD_IDPADR := IIf(oGFD:aCols[nItem,nGFD_IDPADR] == "LBNO","0","1")
     GFD->GFD_SEQRES := M->GFD_SEQRES
     GFD->GFD_REGGER := M->GBH_CODPAC
     GFD->GFD_LOGARQ := HS_LogArq()
    MsUnlock()                  
   EndIf
  EndIf 
 Next
 
 DbSelectArea(cAliasOld)
Return() 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FS_ResDbc บ Autor ณ Cibele Peria       บ Data ณ  21/12/04  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Marca/Desmarca Responsavel pelo paciente                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_ResDbC(nMar)
 Local nForACols := 0
                         
 If oGFD:aHeader[oGFD:oBrowse:nColPos, 2] == "GFD_IDPADR" .and. !oGFD:aCols[nMar,nUGFD+1]
  If oGFD:aCols[nMar,nGFD_IDPadr] == "LBNO"
   oGFD:aCols[nMar,nGFD_IDPadr] := "LBTIK"
   For nForACols := 1 to len(oGFD:aCols)
    If oGFD:aCols[nForACols,nGFD_IDPadr] == "LBTIK" .And. nForACols <> nMar
     oGFD:aCols[nForACols,nGFD_IDPadr] := "LBNO"
     Exit
    Endif 
   Next
  Endif
 Else
  oGFD:EDITCELL( oGFD:OBROWSE, oGFD:oBrowse:nAt, oGFD:oBrowse:nColPos )
 EndIf
 oGFD:oBrowse:Refresh()   
 
Return()         

Function FS_RetCpos(cAlias)
Local lRet := .F.
 
 lRet := HS_SeekRet("GAM","M->"+cAlias+"_CEP",3,.F.,{cAlias+"_MUN",cAlias+"_EST",cAlias+"_END",cAlias+"_BAIRRO"},{"GAM_MUNICI","GAM_EST","GAM_END","GAM_BAIRRO"})  

Return(lRet)

/*/
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_PlanoOKบ Autor ณ Cibele Peria       บ Data ณ  03/01/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Consiste se a digitacao do plano foi OK.                   บฑฑ
ฑฑบ          ณ Se o convenio do plano informado nao for do tipo particu - บฑฑ
ฑฑบ          ณ lar, a digitacao do codigo da carteirinha (matricula) eh   บฑฑ
ฑฑบ          ณ obrigatoria.                                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_PlanoOK()
 Local aArea := GetArea()
 Local lRet := .T.

 If Empty(oGD4:aCols[oGD4:oBrowse:nAt, nGD4_MATRIC])
  DbSelectArea("GCM")
  DbSetOrder(2)
  DbSeek(xFilial("GCM") + oGD4:aCols[oGD4:oBrowse:nAt, nGD4_CODPLA])
  
  DbSelectArea("GA9")
  DbSetOrder(1)
  DbSeek(xFilial("GA9") + GCM->GCM_CODCON)
  
  If GA9->GA9_TIPCON == "0" //Convenio nao particular
   HS_MsgInf(STR0030, STR0010, STR0001) //"Por favor, informe o numero do carteirinha do paciente!"###"Atencao"###"Cadastro de pacientes"
   lRet := .F.
  Endif
 Endif
 
 RestArea(aArea)
   
Return(lRet)

/*/
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_DTVALI บ Autor ณ MARIO ARIZONO      บ Data ณ  11/01/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ VALIDA DATA DE VALIDADE DE ACORDO COM O TIPO DE CONVENIO.  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_DTVALI()
 Local lRet := .T.
 Local aArea := GetArea()
  
  If !EMPTY(oGD4:aCols[oGD4:oBrowse:nAT,nGD4_CODPLA])
   DbSelectArea("GCM")
   DbSetOrder(2)																//GCM_FILIAL + GCM_CODPLA
  If DbSeek(xFilial("GCM") + oGD4:aCols[oGD4:oBrowse:nAT,nGD4_CODPLA]) 
   DbSelectArea("GA9")
   DbSetOrder(1)             //GA9_FILIAL + GA9_CODCON
   If Dbseek(xFilial("GA9") + GCM->GCM_CODCON) 
    If GA9->GA9_TIPCON == "1" 
     lRet := .F.
    Endif
   Endif
  Endif
 Endif
  RestArea(aArea)   
  
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_EndGFD บAutor  ณEduardo Alves       บ Data ณ  05/22/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณConfere se o Paciente e menor de idade, em caso positivo,   บฑฑ
ฑฑบ          ณPreenche o endereco do responsavel igual do paciente.       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GH                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_EndGFD(nLinG)
	If VAL(SUBSTR(M->GBH_IDADE,1,3)) <= 18
 	If nLinG # Nil 	/* Processado quando Digitado o nome do Responsavel */
 		oGFD:aCols[nLinG,nGFD_End]   := M->GBH_END
 		oGFD:aCols[nLinG,nGFD_Tel]   := M->GBH_TEL
 		oGFD:aCols[nLinG,nGFD_Cep]   := M->GBH_CEP
 		oGFD:aCols[nLinG,nGFD_Mun]   := M->GBH_MUN
 		oGFD:aCols[nLinG,nGFD_Num]   := M->GBH_NUM
 		oGFD:aCols[nLinG,nGFD_Bairro]:= M->GBH_BAIRRO
 		oGFD:aCols[nLinG,nGFD_Est]   := M->GBH_EST 
 		oGFD:aCols[nLinG,nGFD_Com]   := M->GBH_COMPLE

 	Else 									/* Processado quando Alterado o endereco do Paciente */
 		
 		/* Verifica se o Endereco do Responsaval e igual ao do paciente, se for ele altera conforme o do paciente, caso contrario fica do mesmo jeito */
 		For nLinG := 1 To Len(oGFD:aCols)
	 		oGFD:aCols[nLinG,nGFD_End]   := IIf(oGFD:aCols[nLinG,nGFD_End] 			== cGBH_END 				.Or. Empty(oGFD:aCols[nLinG,nGFD_End]), 			M->GBH_END, 				oGFD:aCols[nLinG,nGFD_End])
 			oGFD:aCols[nLinG,nGFD_Tel]   := IIf(oGFD:aCols[nLinG,nGFD_Tel] 			== cGBH_TEL 				.Or. Empty(oGFD:aCols[nLinG,nGFD_Tel]), 			M->GBH_TEL, 				oGFD:aCols[nLinG,nGFD_Tel])
 			oGFD:aCols[nLinG,nGFD_Cep]   := IIf(oGFD:aCols[nLinG,nGFD_Cep] 			== cGBH_CEP 				.Or. Empty(oGFD:aCols[nLinG,nGFD_Cep]), 			M->GBH_CEP, 				oGFD:aCols[nLinG,nGFD_Cep])
 			oGFD:aCols[nLinG,nGFD_Mun]   := IIf(oGFD:aCols[nLinG,nGFD_Mun] 			== cGBH_MUN 				.Or. Empty(oGFD:aCols[nLinG,nGFD_Mun]), 			M->GBH_MUN, 				oGFD:aCols[nLinG,nGFD_Mun])
 			oGFD:aCols[nLinG,nGFD_Num]   := IIf(oGFD:aCols[nLinG,nGFD_Num]	 		== cGBH_NUM 				.Or. Empty(oGFD:aCols[nLinG,nGFD_Num]), 			M->GBH_NUM, 				oGFD:aCols[nLinG,nGFD_Num])
 			oGFD:aCols[nLinG,nGFD_Bairro]:= IIf(oGFD:aCols[nLinG,nGFD_Bairro]	== cGBH_BAIRRO 	.Or. Empty(oGFD:aCols[nLinG,nGFD_Bairro]),	M->GBH_BAIRRO, 	oGFD:aCols[nLinG,nGFD_Bairro])
 			oGFD:aCols[nLinG,nGFD_Est]   := IIf(oGFD:aCols[nLinG,nGFD_Est]	 		== cGBH_EST 				.Or. Empty(oGFD:aCols[nLinG,nGFD_Est]), 			M->GBH_EST,					oGFD:aCols[nLinG,nGFD_Est])
 			oGFD:aCols[nLinG,nGFD_Com]   := IIf(oGFD:aCols[nLinG,nGFD_Com] 			== cGBH_COMPLE 	.Or. Empty(oGFD:aCols[nLinG,nGFD_Com]), 			M->GBH_COMPLE,	 oGFD:aCols[nLinG,nGFD_Com])
 		Next nLinG
 		
 	EndIf
 	oGFD:oBrowse:Refresh()
	EndIf
Return

Static Function FS_SetaPla()

 cGFVPlano := oGD4:aCols[oGD4:oBrowse:nAt, nGD4_CODPLA]

Return(Nil)

Static Function FS_VldOkCPF()
Local aAreaOld := GetArea()
Local lRet := .T.

 If Inclui
  If !(lRet := FS_VldCPF(M->GBH_CPF))
   HS_MsgInf(STR0042, STR0010,STR0043) //"Nใo ้ possํvel cadastrar o cliente. Jแ existe cliente cadastrado com o CPF informado."###"Aten็ใo"###"Cadastro de Cliente"
  Else
    If !Empty(M->GBH_RG)
     DbSelectArea("GBH")  //Verifica na Inclusao se ja existe cadastro com o mesmo Nr. RG+Data de Nascimento
     DbSetOrder(4)
     If dbseek(xFilial("GBH") + M->GBH_RG + DTOS(M->GBH_DTNASC))
      If !MsgYesNo(STR0017 + GBH->GBH_CODPAC + "-" + AllTrim(GBH->GBH_NOME) + " " + STR0018)//"Ja existe Cadastro com o mesmo RG e Data de Nascimento com o Codigo Paciente: "###"  Deseja Continuar?"
       lRet := .F.
      EndIf
     EndIf 
    EndIf
   EndIf
  
 ElseIf Altera
  If !(lRet := FS_VldCPF(M->GBH_CPF, M->GBH_CODCLI, .T.))
   HS_MsgInf(STR0044, STR0010,STR0043) //"Nใo ้ possํvel alterar o cliente. Jแ existe cliente cadastrado com o CPF informado."###"Aten็ใo"###"Cadastro de Cliente"
  EndIf
 EndIf

 RestArea(aAreaOld)

Return(lRet)

Static Function FS_VldCPF(cCPF, cCodCli, lAltera) 
Local aAreaOld := GetArea()
Local lRet := .T.

Default lAltera := .F.

 If !EMPTY(cCPF) 
  DbSelectArea("SA1")
  DbSetOrder(3)//A1_CGC
  If DbSeek(xFilial("SA1") + cCPF) .And. IIF(lAltera, SA1->A1_COD <> cCodCli, .T.) 
   lRet := .F.
  EndIf       
 EndIf 
                           
RestArea(aAreaOld)

Return(lRet)