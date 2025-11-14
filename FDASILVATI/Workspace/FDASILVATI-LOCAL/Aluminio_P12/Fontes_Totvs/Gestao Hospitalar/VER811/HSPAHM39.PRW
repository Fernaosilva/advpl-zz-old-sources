#INCLUDE "HSPAHM39.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	   ณ HSPAHM39 ณ Autor ณ Paulo Emidio de Barrosณ data ณ 02/12/04 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Agenda Cirurgica                                           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso		     ณ Gestao Hospitalar                            												  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HSPAHM39()            

 Local bKeyF12 := SetKey(VK_F12, {|| FS_FilM39(.T.)})

 Private cCadastro  := OemToAnsi(STR0001) //"Agenda Cir๚rgica"
 Private lFilGm1    := .T.   
 Private cGcsTipLoc := "6"
 Private cGcsCodLoc := ""
 Private cGD4RegGer := Space(Len(GD4->GD4_REGGER))        //Campo utilizado na consulta padrao GD4
 Private cFilM39    := ""
 
 Private aCorM39 := {{"GMJ->GMJ_STATUS == '0'", "BR_VERDE"   }, ; //Horario Livre
                     {"GMJ->GMJ_STATUS == '1'", "BR_VERMELHO"}, ; //Horario Ocupado
                     {"GMJ->GMJ_STATUS == '2'", "BR_AMARELO" }, ; //Horario Bloqueado
                     {"GMJ->GMJ_STATUS == '3'", "BR_PINK"    }}   //Horario Atendido

 Private aRotina := {{OemToAnsi(STR0037), "AxPesqui"       , 0, 1}, ; //"Pesquisar"
                     {OemToAnsi(STR0002), "HS_M39Atu"      , 0, 3}, ; //"&Agendar"
                     {OemToAnsi(STR0003), "HS_M39Atu"      , 0, 4}, ; //"&Cancelar"
                     {OemToAnsi(STR0004), "HS_M39Atu"      , 0, 4}, ; //"&Transferir"
                     {OemToAnsi(STR0005), "HS_M39Atu"      , 0, 4}, ; //"A&lterar"
                     {OemToAnsi(STR0006), "HS_EXTM39"      , 0, 2}, ; //"&Extrato"
                     {OemToAnsi(STR0007), "HS_ConsAge('C')", 0, 1}, ; //"C&onsultar"
                     {OemToAnsi(STR0067), "HS_M39Atu"      , 0, 4}, ; //"Realoca็ใo"
                     {OemToAnsi(STR0068), "HS_M39Atu"      , 0, 4}, ; //"Pr้-&Interna็ใo"
                     {OemToAnsi(STR0008), "HS_M39Leg"      , 0, 3}, ; //"L&egenda"
                     {OemToAnsi(STR0019), "HS_PesqEqp"     , 0, 3}, ;  //"Equipamentos"
                     {OemtoAnsi(STR0088), "HS_RelM39"      , 0, 2}}    //"Docs/Relat."
     
 If FS_FilM39(.F.)
		mBrowse(06, 01, 22, 75, "GMJ",,,,,, aCorM39,,,,,,,, cFilM39)
	EndIf 

 SetKey(VK_F12, bKeyF12)
 
Return(Nil)                                 

Static Function FS_FilM39(lSetFilter)

 Local lRet     := .F.
 Local oObjMBrw := GetObjBrow()

 If (lRet := Pergunte("HSPM39"))
  cFilM39 := "GMJ_FILIAL = '" + xFilial("GMJ") + "' AND GMJ_DATAGE >= '" + DToS(dDataBase) + "' AND "
 	cFilM39 += "GMJ_STATUS = '1' AND GMJ_CODAGE = GMJ_SEQAGE"
  If lSetFilter
   MsgRun(STR0035, STR0036, {|| SetMBTopFilter("GMJ", cFilM39), oObjMBrw:GoTop(), oObjMBrw:Refresh()}) //"Selecionando os Agendamentos..."###"Aguarde..."
  EndIf
  cGcsCodLoc := MV_PAR01  //Setor selecionado 
 EndIf

 DbSelectArea("GMJ")
 
Return(lRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao	   ณ HS_M39Atuณ Autor ณPaulo Emidio de Barros ณ Data ณ02/12/2004ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณ Agendamento Cirurgico   					                        				  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe	  ณ HS_M39Atu(EXPC1,EXPN1,EXPN2)							                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ EXPC1 = Alias do arquivo									                          ณฑฑ
ฑฑณ			       ณ EXPN1 = Numero do registro 								                        ณฑฑ
ฑฑณ			       ณ EXPN2 = Opcao selecionada								                          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		    ณ HS_M39Atu 												                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/                                                                 
Function HS_M39Atu(cAliasM39, nRegM39, nOpcM39)

 Local aSize := {}, aObjs := {}, aInfo := {}, aPAux := {}, aPObj := {}, aPEnc := {}, aPGet := {}, aPMem := {}
 Local aTitulos := {}, aPaginas  := {}, aAgeMar := {}, aAgeLock := {}
 Local cMsgAge := " ", lHelp := .F., nOpcAgd := 0
 Local aHeadGEA := {}, aColsGEA := {}
 Local aHeadGEB := {}, aColsGEB := {}
 Local aHeadGET := {}, aColsGET := {}
 Local aHeadGMJ := {}, aColsGMJ := {}
 Local aHeadTrf := {}, aColsTrf := {}
 Local aButtons := {{'S4WB011N', {|| HS_ConsAge("C")}, STR0077},;  // "Consulta"
                     {'CONTAINR', {|| HS_PesqEqp()}  , "Equipto."}}
 Local nGDOpc :=	IIF(StrZero(nOpcM39, 2) $ "02/05/09", (GD_INSERT + GD_UPDATE + GD_DELETE), 0) 
 Local oDlgAgd, oEncGmj, oFolder, oGetGEB, oFont
 Local oPanCal, cPerg := "HSM39R"
 
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Campos que deverao ser editados na Enchoice					             ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 Local aCpoAlt := {"GMJ_FILAGE", "GMJ_REGGER", "GMJ_MATRIC", "GMJ_NOMPAC", "GMJ_TELPAC", "GMJ_CODPRO", "GMJ_DESPRO", "GMJ_CODPLA", "GMJ_DESPLA", ; 
                   "GMJ_CODCRM", "GMJ_NOMCRM", "GMJ_OBSERV", "GMJ_CODPAT", "GMJ_PATOLO", "GMJ_DIAGNO", "GMJ_USAUTI", "GMJ_HEMODE", "GMJ_TOPOGR", "GMJ_TEMPRO", ;
                   "GMJ_SQCATP", "GMJ_DSCATP", "GMJ_DATINT", "GMJ_IDADE ", "GMJ_PESO  " }

 Local aCpoEnc    := {}
 Local aCpoVisGeb := {}, aCpoVisGea := {}
 
 HS_CposUsu(@aCpoAlt, "GMJ")        
 aCpoEnc := aClone(aCpoAlt) 
 
 If GMJ->(FieldPos("GMJ_USAEQP")) > 0 
  aAdd(aCpoAlt, "GMJ_USAEQP")
  aAdd(aCpoEnc, "GMJ_USAEQP")
 EndIf

 //Exibe o motivo somente nas opcoes: Cancelar e Transferir
 If (nOpcM39 == 3 .Or. nOpcM39 == 4)  
	 aAdd(aCpoEnc, "GMJ_MOTIVO")
	 aAdd(aCpoEnc, "GMJ_DESMOT")
	 aAdd(aCpoEnc, "GMJ_ORICAN")
 EndIf
 
 If nOpcM39 == 9
  aAdd(aCpoEnc, "GMJ_NRGUIA")
  aAdd(aCpoEnc, "GMJ_NRSEN1")
  aAdd(aCpoEnc, "GMJ_NRSEN2")
  aAdd(aCpoEnc, "GMJ_NRSEN3")
  aAdd(aCpoEnc, "GMJ_QTDIAS") 
 EndIf
 
 Private aHeadGMR := {}, aColsGMR := {}                         
 Private oCalSala, oGetGET, oGetGEA, oGetGMJ, oGetTrf, oGetGMR, oGetTrab, aHeadTrab :={}, aColsTrab :={}
 Private oGetGE9, aHeadGE9 := {}, aColsGE9	:= {}, lMontaEqp := (nOpcM39 == 2), lAgendar := (nOpcM39 == 2)
 Private nGe9Item   := 0, nGe9CodCrm := 0, nGe9NomMed := 0, nGe9TipAtm := 0, nGe9DesAto := 0
 Private nGeaCodPro	:= 0, nGeaItem   := 0, nUGEA := 0
 Private nGebCodMat	:= 0, nGebItem   := 0
 Private nGetCodPro := 0, nGetCodGrp := 0, nGetCodEqp := 0, nGetIteAge := 0, nGetDesGrp := 0, nGetDesEqp := 0
 Private nGetDatAge := 0, nGetHorAge := 0, nGetDatFin := 0, nGetHoraFi := 0
 Private nGmrCodGrp := 0, nGmrItem   := 0 
 Private cObsPlano  := "", cObsProc  := "", cObsProf := ""
 Private oObsPlano, oObsProc, oObsProf 
 Private aGets := {}, aTela := {}, aAgeGrv := {}, aAgeTrfCan := {}
 
 //Variaveis utilizadas nos filtros
 Private cGbjCodEsp := Space(Len(GBJ->GBJ_ESPEC1)), cTmpCodEsp := Space(Len(GBJ->GBJ_ESPEC1)) //Campo utilizado na consulta padrao MED
 Private cGavTipo   := "2"
 Private cGczCodPla := Space(Len(GCZ->GCZ_CODPLA))
 Private cGm7OriCan := Space(Len(GM7->GM7_ORICAN)) //Origem do Cancelamento 
 Private cGr1Tipo   := "0"                         //Materias especiais
 Private cGbhCodPac := Space(Len(GBH->GBH_CODPAC)) // Variavel que recebe o retorno da consulta padrใo GH1 (Pacientes)
 Private cGfvPlano  := ""
 Private lRemaneja  := IIF(nOpcM39 == 8, .T., .F.), cSetorDe := "", cSetorAte := ""  // flag de remanejamento/realocacao
 Private lPreInt    := IIF(nOpcM39 == 9, .T., .F.) // Flag de Pre Internacao
 Private lEqpCCusto := IIF(AllTrim(GetMV("MV_EQPCCUS")) == "S", .T., .F.)
 
 If lPreInt
  Private cAgdNomPac, cAgdTelPac, cAgdRegGer := "", cAgdCodPla := "", cAgdMatric := ""
 EndIf
 
 DEFINE FONT oFont NAME "Arial" SIZE 10, 20 BOLD                       
 
 If lRemaneja        
  cGcsTipLoc := "4"

  If !Pergunte(cPerg, .T.)
   Return()
  EndIf
  cGcsTipLoc := "6"
  
  M->GMJ_FILAGE := MV_PAR01
  cSetorDe :=MV_PAR02
  
 EndIf
 
 If (nOpcM39 == 3 .Or. nOpcM39 == 4 .Or. nOpcM39 == 5 .Or. lPreInt) //Cancelar; Transferir; Alterar
  If GMJ->GMJ_STATUS == "3" //Horario Atendido
  	cMsgAge := STR0009 //"O horแrio selecionado jแ foi atendido."
	  lHelp   := .T.
  Else
	  cMsgAge := STR0010 + aRotina[nOpcM39, 01] + STR0011 //"Nใo serแ possํvel "###" o horแrio selecionado na Agenda"
	  lHelp   := GMJ->GMJ_STATUS <> "1"
	
	  If (lHelp := GMJ->GMJ_DATAGE < dDataBase)
		  cMsgAge += STR0012 //", com Data retroativa"
	  ElseIf (lHelp := (GMJ->GMJ_DATAGE == dDataBase) .And. (GMJ->GMJ_HORAGE < SubStr(Time(), 01, 05)))
		  cMsgAge += STR0013 //", pois o horแrio jแ foi expirado."
	  EndIf
  EndIf 	
  If lHelp
 	 HS_MsgInf(cMsgAge, STR0033, STR0001) //"Aten็ใo"###"Agenda Cir๚rgica"
 	 Return(Nil)	
  EndIf
 EndIf
 
 If (nOpcM39 == 3) //Cancelar
 	aCpoAlt := {"GMJ_MOTIVO", "GMJ_ORICAN", "GMJ_OBSERV"}

 ElseIf (nOpcM39 == 4) //Transferir
 	aCpoAlt := {"GMJ_FILAGE", "GMJ_CODPLA", "GMJ_DESPLA", "GMJ_CODCRM", "GMJ_NOMCRM", ;
	           		"GMJ_OBSERV", "GMJ_MOTIVO", "GMJ_ORICAN"}
 
 ElseIf (nOpcM39 == 5) //Alterar
	 aCpoAlt := {"GMJ_NOMPAC", "GMJ_MATRIC", "GMJ_TELPAC", "GMJ_OBSERV", "GMJ_CODPAT", "GMJ_DIAGNO", "GMJ_USAUTI", "GMJ_HEMODE", ;
              "GMJ_TOPOGR", "GMJ_PESO  "}
              
 ElseIf lPreInt
  aCpoAlt := {"GMJ_NRGUIA", "GMJ_NRSEN1", "GMJ_NRSEN2", "GMJ_NRSEN3", "GMJ_QTDIAS"}
 EndIf

 //Define as Opcoes no Folder
 If lPreInt
  aTitulos := {STR0014, STR0015 ,STR0016, STR0017, STR0018, STR0019, STR0069} //"&Atendimento"###"&Observa็๕es"###"&Equipe M้dica"###"&Procedimentos"###"&Materiais Especiais"###"&Equipamentos"###"&Equipamentos M้dico"

  aPaginas := {STR0020, STR0021, STR0022, STR0023, STR0024, STR0025, STR0038} //"ATENDIMENTO"###"OBSERVAวีES"###"EQUIPE MษDICA"###"PROCEDIMENTOS"###"MATERIAS ESPECIAIS"###"EQUIPAMENTOS"###"EQUIPAMENTOS MษDICO"
 
 ElseIf lRemaneja
  aTitulos := {STR0014} //"&Atendimento"
  
  aPaginas := {STR0020} //"ATENDIMENTO"
  
 Else 
  aTitulos := {STR0014, STR0015 ,STR0016, STR0017, STR0018, STR0019, STR0069} //"&Atendimento"###"&Observa็๕es"###"&Equipe M้dica"###"&Procedimentos"###"&Materiais Especiais"###"&Equipamentos"###"&Equipamentos M้dico"

  aPaginas := {STR0020, STR0021, STR0022, STR0023, STR0024, STR0025, STR0038} //"ATENDIMENTO"###"OBSERVAวีES"###"EQUIPE MษDICA"###"PROCEDIMENTOS"###"MATERIAS ESPECIAIS"###"EQUIPAMENTOS"###"EQUIPAMENTOS MษDICO"

 // Cria as variaveis para edicao na enchoice  
 EndIf                       
 
 RegToMemory("GMJ", nOpcM39 == 2 .Or. lRemaneja)
 
 If !(StrZero(nOpcM39, 2) $ "02") // Agendar
  aAgeGrv    := FS_BCodAge(M->GMJ_CODAGE)
  aAgeTrfCan := aClone(aAgeGrv)
 EndIf      	                          
 
 If nOpcM39 == 4 // 4-Transferencia
  HS_BDados("GMJ", @aHeadTrf, @aColsTrf,, 8,, "GMJ->GMJ_SEQAGE == '" + M->GMJ_CODAGE + "' .AND. GMJ->GMJ_SEQAGE == GMJ->GMJ_CODAGE ")
 EndIf
 
 DbSelectArea("GMJ")
 FS_ConSala(@aHeadGMJ, @aColsGMJ)
 
 If !lRemaneja

  HS_BDados("GE9", @aHeadGE9, @aColsGE9,, 1,, IIF(!Empty(M->GMJ_CODAGE), "GE9->GE9_CODAGE == '" + M->GMJ_CODAGE + "'", Nil))

  nGe9Item   := aScan(aHeadGE9, {| aVet | aVet[2] == "GE9_ITEM  "})
  nGe9CodCrm := aScan(aHeadGE9, {| aVet | aVet[2] == "GE9_CODCRM"})
  nGe9NomMed := aScan(aHeadGE9, {| aVet | aVet[2] == "GE9_NOMMED"})
  nGe9TipAtm := aScan(aHeadGE9, {| aVet | aVet[2] == "GE9_TIPATM"})
  nGe9DesAto := aScan(aHeadGE9, {| aVet | aVet[2] == "GE9_DESATO"})
  
  If Empty(aColsGE9[1, nGe9Item])
   aColsGE9[1, nGe9Item] := StrZero(1, Len(GE9->GE9_ITEM))
  EndIf
  
  If lPreInt 
   aCpoVisGea:= {"GEA_ITEM  ", "GEA_CODPRO", "GEA_DESCPR"}
   aCpoVisGeb:= {"GEB_ITEM  ", "GEB_CODMAT", "GEB_DESCMA", "GEB_QTDMAT"}
  Else
   aCpoVisGea:= {"GEA_ITEM  ", "GEA_DESCPR", "GEA_AUTORI"}
   aCpoVisGeb:= {"GEB_ITEM  ", "GEB_DESCMA", "GEB_QTDAUT"}
  EndIf
  
  
  HS_BDados("GEA", @aHeadGEA, @aColsGEA, @nUGEA, 1,, IIF(!Empty(M->GMJ_CODAGE), "GEA->GEA_CODAGE == '" + M->GMJ_CODAGE + "'", Nil),,,,,,,,,,,,,,,,,,,aCpoVisGea,)
 
  nGeaItem   := aScan(aHeadGEA, {| aVet | aVet[2] == "GEA_ITEM  "})
  nGeaCodPro	:= aScan(aHeadGEA, {| aVet | aVet[2] == "GEA_CODPRO"})
                                                          
  If Empty(aColsGEA[1, nGeaItem])
   aColsGEA[1, nGeaItem] := StrZero(1, Len(GEA->GEA_ITEM))
  EndIf 
  
  HS_BDados("GEB", @aHeadGEB, @aColsGEB,, 1,, IIF(!Empty(M->GMJ_CODAGE), "GEB->GEB_CODAGE == '" + M->GMJ_CODAGE + "'", Nil),,,,,,,,,,,,,,,,,,,aCpoVisGeb,)
  
  nGebItem   := aScan(aHeadGEB, {| aVet | aVet[2] == "GEB_ITEM  "})
  nGebCodMat	:= aScan(aHeadGEB, {| aVet | aVet[2] == "GEB_CODMAT"}) 
                                                          
  If Empty(aColsGEB[1, nGebItem])
   aColsGEB[1, nGebItem] := StrZero(1, Len(GEB->GEB_ITEM))
  EndIf 
  
  HS_BDados("GET", @aHeadGET, @aColsGET,, 1,, IIF(!Empty(M->GMJ_CODAGE), "GET->GET_CODAGE == '" + M->GMJ_CODAGE + "'", Nil))
  
  nGetIteAge := aScan(aHeadGET, {| aVet | aVet[2] == "GET_ITEAGE"})
  nGetCodPro := aScan(aHeadGET, {| aVet | aVet[2] == "GET_CODPRO"})
  nGetCodGrp	:= aScan(aHeadGET, {| aVet | aVet[2] == "GET_CODGRP"})
  nGetDesGrp := aScan(aHeadGET, {| aVet | aVet[2] == "GET_DESGRP"})
  nGetCodEqp	:= aScan(aHeadGET, {| aVet | aVet[2] == "GET_CODEQP"})
  nGetDesEqp := aScan(aHeadGET, {| aVet | aVet[2] == "GET_DESEQP"})
  nGetDatAge := aScan(aHeadGET, {| aVet | aVet[2] == "GET_DATAGE"})
  nGetHorAge := aScan(aHeadGET, {| aVet | aVet[2] == "GET_HORAGE"})
  nGetDatFin := aScan(aHeadGET, {| aVet | aVet[2] == "GET_DATFIN"})
  nGetHoraFi := aScan(aHeadGET, {| aVet | aVet[2] == "GET_HORAFI"})
  
  If Empty(aColsGET[1, nGetIteAge])
   aColsGET[1, nGetIteAge] := StrZero(1, Len(GET->GET_ITEAGE))
  EndIf 
 
  HS_BDados("GMR", @aHeadGMR, @aColsGMR,, 1,, IIF(!Empty(M->GMJ_CODAGE), "GMR->GMR_CODAGE == '" + M->GMJ_CODAGE + "'", Nil))
 
  nGmrItem   := aScan(aHeadGMR, {| aVet | aVet[2] == "GMR_ITEM  "})
  nGmrCodGrp	:= aScan(aHeadGMR, {| aVet | aVet[2] == "GMR_CODGRP"}) 
                                                         
  If Empty(aColsGMR[1, nGebItem])
   aColsGMR[1, nGmrItem] := StrZero(1, Len(GMR->GMR_ITEM))
  EndIf 
 Else 
  HS_BDados("GMJ", @aHeadTrab, @aColsTrab,, 8,,)
 
  aColsTrab :={}

  AADD(aColsTrab, Array(Len(aHeadTrab) + 1))
  aColsTrab[Len(aColsTrab), Len(aHeadTrab) + 1] := .F.
  
 EndIf
               
 aSize := MsAdvSize()
 
 aObjs := {{100, 050, .T., .T.}, ;
           {100, 050, .T., .T., .T.}}
 
 aInfo := {aSize[1], aSize[2], aSize[3], aSize[4], 0, 0}
 aPObj := MsObjSize(aInfo, aObjs, .T.)                     
  
 aObjs := {{065, 100, .T., .T.}, ;
           {035, 100, .T., .T., .T.}}

 aInfo := {aPObj[1, 2], aPObj[1, 1], aPObj[1, 4], aPObj[1, 3], 0, 0}
 aPEnc := MsObjSize(aInfo, aObjs, .T., .T.)
  
 aObjs := {{100, 050, .T., .T.}, ;
           {100, 050, .T., .T.}}

 aInfo := {aSize[1], aSize[2], aSize[3], aSize[4], 0, 0}
 aPAux := MsObjSize(aInfo, aObjs, .T.)  
 
 aObjs := {{033, 100, .T., .T., .T.}, ;
           {033, 100, .T., .T., .T.}, ;	
           {033, 100, .T., .T., .T.}}

 aInfo := {aPAux[2, 2], 0, aPAux[2, 4], aPAux[2, 3] - aPAux[2, 1], 0, 0}
 aPMem := MsObjSize(aInfo, aObjs, .T., .T.)
 
 aObjs := {{100, 100, .T., .T.}}

 aInfo := {aPAux[2, 2], 0, aPAux[2, 4], aPAux[2, 3] - aPAux[2, 1], 0, 0}
 aPGet := MsObjSize(aInfo, aObjs, .T., .F.)
 
 DEFINE MSDIALOG oDlgAgd TITLE OemToAnsi(cCadastro) From aSize[7], 000 To aSize[6], aSize[5] Of GetWndDefault() PIXEL
  If !lRemaneja
   oEncGmj := MsMGet():New(cAliasM39, nRegM39, nOpcM39,,,, aCpoEnc, aPEnc[1], aCpoAlt, 3,,,, oDlgAgd,, .T.,,,,,, .T.)
   oEncGmj:oBox:Align := CONTROL_ALIGN_ALLCLIENT
  Else
   oGetTrab := MsNewGetDados():New(aPEnc[1, 1], aPEnc[1, 2], aPEnc[1, 3], aPEnc[1, 4], 0,,,,,,,,,, oDlgAgd, aHeadTrab, aColsTrab)
   oGetTrab:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
  EndIf

  oFolder := TFolder():New(aPObj[2, 1], aPObj[2, 2], aTitulos, aPaginas, oDlgAgd,,,, .T., .F., aPObj[2, 3], aPObj[2, 4])			
  oFolder:Align := CONTROL_ALIGN_BOTTOM
  
  // Disponibilidade
  oGetGMJ := MsNewGetDados():New(aPGet[1, 1], aPGet[1, 2], aPGet[1, 3], aPGet[1, 4], 0,,,,,,,,,, oFolder:aDialogs[01], aHeadGMJ, aColsGMJ)
  oGetGMJ:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
  oGetGMJ:oBrowse:BlDblClick := {|| IIF(StrZero(nOpcM39, 2) $ "03/05" .And. !lPreInt, Nil, FS_SALESCO(@aAgeMar, @aAgeLock, nOpcM39))}
  
  oPanCal	:=	tPanel():New(aPEnc[2, 1], aPEnc[2, 2],, oDlgAgd,,,,,, aPEnc[2, 3], aPEnc[2, 4])
  oPanCal:Align := CONTROL_ALIGN_RIGHT
   
  oCalSala := MsCalend():New(02, 02, oPanCal)
  oCalSala:ALIGN      := CONTROL_ALIGN_ALLCLIENT
  oCalSala:dDiaAtu    := IIF(nOpcM39 == 2 .Or. lRemaneja, dDataBase, M->GMJ_DATAGE) // 2-Agendar
  oCalSala:bChangeMes := {|| IIF ((nOpcM39 != 4 .And. !lRemaneja), {FS_MontEst(@oGetTrf:aCols, @oGetTrf:aHeader), oGetTrf:oBrowse:Refresh()}, .T.),;
                             FS_MudaMes(M->GMJ_CODCRM, M->GMJ_CODPLA, M->GMJ_CODPRO), ;
                             FS_BrwSalas(M->GMJ_CODPRO, M->GMJ_CODCRM, M->GMJ_CODPLA)}
  oCalSala:bChange    := {|| IIF ((nOpcM39 != 4 .And. !lRemaneja), {FS_MontEst(@oGetTrf:aCols, @oGetTrf:aHeader), oGetTrf:oBrowse:Refresh()}, .T.),;
                             FS_BrwSalas(M->GMJ_CODPRO, M->GMJ_CODCRM, M->GMJ_CODPLA)}

  If StrZero(nOpcM39, 2) $ "03/05" .Or. lPreInt
   oCalSala:Disable()
  EndIf                                                
  
  // Horarios a transferir 
  If nOpcM39 == 4
   oGetTrf := MsNewGetDados():New(080, 02, 150, 170, 0,,,,,,,,,, oPanCal, aHeadTrf, aColsTrf)
   oGetTrf:oBrowse:Align := CONTROL_ALIGN_BOTTOM
  ElseIf !lRemaneja 
   FS_MontEst(@aColsTrf, @aHeadTrf)
   oGetTrf := MsNewGetDados():New(080, 02, 150, 170, 0,,,,,,,,,, oPanCal, aHeadTrf, aColsTrf)
   oGetTrf:oBrowse:Align := CONTROL_ALIGN_BOTTOM
  EndIf
                                                  
  //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  //ณ Edicao das Observacoes: Plano/Procedimento/Profissional		    ณ
  //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
  If !lRemaneja
   oPanPla	:=	tPanel():New(aPMem[1, 1], aPMem[1, 2], STR0028, oFolder:aDialogs[02], oFont, .F.,,,, aPMem[1, 3], aPMem[1, 4], .T., .T.) //"Plano"
   oPanPla:Align := CONTROL_ALIGN_LEFT
  
   @ aPMem[1, 1] + 15, aPMem[1, 2] Get oObsPlano Var cObsPlano MEMO SIZE aPMem[1, 3], aPMem[1, 4]-25 Of oPanPla Pixel
   oObsPlano:lReadOnly := .T.
   oObsPlano:Align := CONTROL_ALIGN_BOTTOM

   oPanPro	:=	tPanel():New(aPMem[2, 1], aPMem[2, 2], STR0029, oFolder:aDialogs[02], oFont, .F.,,,, aPMem[2, 3], aPMem[2, 4], .T., .T.) //"Procedimento"
   oPanPro:Align := CONTROL_ALIGN_ALLCLIENT
  
   @ aPMem[1, 1]+15, aPMem[1, 2] Get oObsProc Var cObsProc  MEMO SIZE aPMem[2, 3], aPMem[2, 4]-25 Of oPanPro Pixel      
   oObsProc:lReadOnly := .T.
   oObsProc:Align := CONTROL_ALIGN_BOTTOM

   oPanMed	:=	tPanel():New(aPMem[3, 1], aPMem[3, 2], STR0039, oFolder:aDialogs[02], oFont, .F.,,,, aPMem[3, 3], aPMem[3, 4], .T., .T.) //"M้dico"
   oPanMed:Align := CONTROL_ALIGN_RIGHT 
  
   @ aPMem[1, 1] + 15, aPMem[1, 2] Get oObsProf Var cObsProf  MEMO SIZE aPMem[3, 3], aPMem[3, 4]-25 Of oPanMed Pixel 
   oObsProf:lReadOnly := .T.              
   oObsProf:Align := CONTROL_ALIGN_BOTTOM
                                                                        
   // Equipe m้dica
   oGetGE9 := MsNewGetDados():New(aPGet[1, 1], aPGet[1, 2], aPGet[1, 3], aPGet[1, 4], IIF(!lPreInt, nGDOpc, Nil),,, "+GE9_ITEM",,,,,,, oFolder:aDialogs[3], aHeadGE9, aColsGE9)
   oGetGE9:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
   oGetGE9:oBrowse:bGotFocus  :={ || cTmpCodEsp := cGbjCodEsp, cGbjCodEsp := Space(Len(GBJ->GBJ_ESPEC1)) }
   oGetGE9:oBrowse:bLostFocus :={ || cGbjCodEsp := cTmpCodEsp }
   oGetGE9:bLinhaOk := {|| HS_DuplAC(oGetGE9:oBrowse:nAt, oGetGE9:aCols, {nGe9CodCrm})}
  
   // Procedimentos especiais
   oGetGEA := MsNewGetDados():New(aPGet[1, 1], aPGet[1, 2], aPGet[1, 3], aPGet[1, 4], nGDOpc,,,"+GEA_ITEM",,,,,,, oFolder:aDialogs[4], aHeadGEA, aColsGEA)
   oGetGEA:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
   oGetGEA:bLinhaOk := {|| HS_DuplAC(oGetGEA:oBrowse:nAt, oGetGEA:aCols, {nGeaCodPro})}
   oGetGEA:cFieldOk := "HS_BEqpAge('Vld')"
   oGetGEA:oBrowse:bdelete  := {|| oGetGEA:DelLine(), HS_BEqpAge(), FS_MudaMes(M->GMJ_CODCRM, M->GMJ_CODPLA, M->GMJ_CODPRO), ;
                                    FS_BrwSalas(M->GMJ_CODPRO, M->GMJ_CODCRM, M->GMJ_CODPLA)}
   
   // Materiais especiais
   oGetGEB := MsNewGetDados():New(aPGet[1, 1], aPGet[1, 2], aPGet[1, 3], aPGet[1, 4], nGDOpc,,,"+GEB_ITEM",,,,,,, oFolder:aDialogs[5], aHeadGEB, aColsGEB)
   oGetGEB:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
   oGetGEB:bLinhaOk := {|| HS_DuplAC(oGetGEB:oBrowse:nAt, oGetGEB:aCols, {nGebCodMat})}
  
   // Equipamentos
   oGetGET := MsNewGetDados():New(aPGet[1, 1], aPGet[1, 2], aPGet[1, 3], aPGet[1, 4], IIF(StrZero(nOpcM39,2) $ "02/05", nGDOpc, 0),,,"+GET_ITEAGE",,,,,,, oFolder:aDialogs[6], aHeadGET, aColsGET)
   oGetGET:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT                                      
   oGetGET:oBrowse:bdelete  := {|| Iif(FS_DelGET(nOpcM39), oGetGET:DelLine(), .F.)}
   
   // Equipamentos do Medico
   oGetGMR := MsNewGetDados():New(aPGet[1, 1], aPGet[1, 2], aPGet[1, 3], aPGet[1, 4], IIF(!lPreInt, nGDOpc, Nil),,, "+GMR_ITEM",,,,,,, oFolder:aDialogs[7], aHeadGMR, aColsGMR)
   oGetGMR:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
   oGetGMR:bLinhaOk := {|| HS_DuplAC(oGetGMR:oBrowse:nAt, oGetGMR:aCols, {nGmrCodGrp})}
   oGetGMR:oBrowse:bdelete  := {|| oGetGMR:DelLine(),;
                                    FS_BrwSalas(M->GMJ_CODPRO, M->GMJ_CODCRM, M->GMJ_CODPLA)}
   oGetGMR:oBrowse:beditcol := {|| FS_BrwSalas(M->GMJ_CODPRO, M->GMJ_CODCRM, M->GMJ_CODPLA)}
   
  EndIf
  
  If nOpcM39 <> 2 
   FS_MudaMes(M->GMJ_CODCRM, M->GMJ_CODPLA, M->GMJ_CODPRO)
   FS_BrwSalas(M->GMJ_CODPRO, M->GMJ_CODCRM, M->GMJ_CODPLA)
  EndIf 
  
  oDlgAgd:bStart := { || FS_IniObs(), IIF(lPreInt, {FS_IniPrIn(),oEncGMJ:Refresh()}, Nil)} 
           
 ACTIVATE MSDIALOG oDlgAgd ON INIT EnchoiceBar(oDlgAgd, {|| nOpcAgd := 1, IIF(Obrigatorio(aGets, aTela) .And. IIF(nOpcM39 == 2, HS_BEqpAge("Ok"), HS_M39VTrf(nOpcM39, aAgeMar)) , oDlgAgd:End(), nOpcAgd := 0)}, ;
                                                        {|| oDlgAgd:End(), nOpcAgd := 0},, aButtons)
                                                                                                              
 If nOpcAgd == 1 .And. !lRemaneja
 
  Begin Transaction
   // Grava agenda cirurgica
   FS_GrvM39(nOpcM39, oGetGe9, oGetGea, oGetGeb, oGetGet)
   
  End Transaction
  
  While __lSx8
   ConfirmSx8()
  End  
  
 Else
 
  While __lSx8
   RollBackSxe()
  End
  
 EndIf
 If nOpcM39 == 2 .And. nOpcAgd == 1 
  Hs_RelM39()
 Endif 
Return(NIL)                        

Static Function FS_GrvM39(nOpcM39, oGetGe9, oGetGea, oGetGeb, oGetGet)

 Local nForAge := 0, cStatus := "", cSeqAge := "", aArea := GetArea(), aAreaGMJ := {}
 Local dDataIn := CToD(""), cHoraIn := "", dDataFi := CToD(""), cHoraFi := "" 
 Local nGmjCrm:=0, nGmjTempro:=0, lFlagMed:=.F.
 
 If nOpcM39 == 4 .Or. lRemaneja

  If !lRemaneja
   nGmjCrm := aScan(oGetTrf:aHeader, {| aVet | aVet[2] == "GMJ_CODCRM"})          
  
   //faz a a verificacao se e o mesmo medico.....    
   If oGetTrf:aCols[1][nGmjCrm] <> M->GMJ_CODCRM // Se modificou o m้dico... irแ gravar no GE9
    lFlagMed:=.T.
   EndIf
  Else
   nGmjCrm  := aScan(oGetTrab:aHeader, {| aVet | aVet[2] == "GMJ_CODCRM"})
   aAreaAux := GetArea()
    DbSelectArea("GMJ")
    DbSetOrder(1) // GMJ_FILIAL + GMJ_CODAGE
    DbSeek(xFilial("GMJ") + aAgeTrfCan[1])
    RegToMemory("GMJ", .F.)
   RestArea(aAreaAux)
  EndIf
 
  //Equipe m้dica
  FS_GrTrM39("GE9", 1, aAgeGrv[1], aAgeTrfCan[1], IIF(lRemaneja, oGetTrab:aCols[1][nGmjCrm], oGetTrf:aCols[1][nGmjCrm])) 
  
  // Procedimentos especiais
  FS_GrTrM39("GEA", 1, aAgeGrv[1], aAgeTrfCan[1], IIF(lRemaneja, oGetTrab:aCols[1][nGmjCrm], oGetTrf:aCols[1][nGmjCrm])) 
  
  // Materiais especiais
  FS_GrTrM39("GEB", 1, aAgeGrv[1], aAgeTrfCan[1], IIF(lRemaneja, oGetTrab:aCols[1][nGmjCrm], oGetTrf:aCols[1][nGmjCrm])) 
  
  aAreaGMJ := GetArea()
  DbSelectArea("GMJ")
  DbSetOrder(1) //GMJ_FILIAL + GMJ_CODAGE
  DbSeek(xFilial("GMJ") + aAgeGrv[1]) // Posiciona no ultimo horario selecionado da agenda.
  dDataFi := GMJ->GMJ_DATAGE
  dDataIn := GMJ->GMJ_DATAGE
  cHoraIn := GMJ->GMJ_HORAGE
  cHoraFi := HS_TotHoras(cHoraIn, HS_IniPadr("GMJ", 1, aAgeTrfCan[1], "GMJ_TEMPRO"))
  RestArea(aAreaGMJ)
   
  // Equipamentos
  FS_GrTrM39("GET", 1, aAgeGrv[1], aAgeTrfCan[1], IIF(lRemaneja, oGetTrab:aCols[1][nGmjCrm], oGetTrf:aCols[1][nGmjCrm]), dDataIn, cHoraIn, dDataFi, cHoraFi) 
  
  // Equipamentos do Medico
  FS_GrTrM39("GMR", 1, aAgeGrv[1], aAgeTrfCan[1], IIF(lRemaneja, oGetTrab:aCols[1][nGmjCrm], oGetTrf:aCols[1][nGmjCrm])) 
  
 EndIf
 
 If StrZero(nOpcM39, 2) $ "03/04" .Or. lRemaneja //Cancelamento/Transferencia/Remanejamento
  If HS_IniPadr("GM7", 1, M->GMJ_MOTIVO, "GM7_IDEBLO",, .F.) == "2" //Libera
   cStatus := "2"
  Else           
   cStatus := "0"
  EndIf
  
  If nOpcM39 == 3
   // Limpa tudo.....
   FS_LogLimp(cStatus, aAgeTrfCan, "GML") //Grava log , limpa os dados e altera o status do horario

   //Equipe m้dica
   FS_LimpCan("GE9", 1, aAgeTrfCan[1]) // Limpa....
   
   // Procedimentos especiais
   FS_LimpCan("GEA", 1, aAgeTrfCan[1]) // Limpa....
   
   // Materiais especiais
   FS_LimpCan("GEB", 1, aAgeTrfCan[1]) // Limpa....
   
   // Equipamentos
   FS_LimpCan("GET", 1, aAgeTrfCan[1]) // Limpa.... 
   
   // Equipamentos do Medico
   FS_LimpCan("GMR", 1, aAgeTrfCan[1]) // Limpa.... 
      
  Else 
   FS_LogLimp(cStatus, aAgeTrfCan, "GMM") //Grava log , limpa os dados e altera o status do horario
  EndIf
  
 EndIf
 
 If nOpcM39 <> 3
  
  DbSelectArea("GMJ")
  DbSetOrder(1) //GMJ_FILIAL + GMJ_CODAGE
  DbSeek(xFilial("GMJ") + aAgeGrv[Len(aAgeGrv)]) // Posiciona no ultimo horario selecionado da agenda.
  dDataFi := GMJ->GMJ_DATAGE
                       
  For nForAge := 1 To Len(aAgeGrv)
  
   DbSeek(xFilial("GMJ") + aAgeGrv[nForAge])
   cStatus := IIF(StrZero(nOpcM39, 2) $ "02/04" .Or. lRemaneja, "1", GMJ->GMJ_STATUS)                        
   cSeqAge := IIF(nForAge == 1, GMJ->GMJ_CODAGE, cSeqAge)
   dDataIn := IIF(nForAge == 1, GMJ->GMJ_DATAGE, dDataIn)
   cHoraIn := IIF(nForAge == 1, GMJ->GMJ_HORAGE, cHoraIn)
   cHoraFi := IIF(nForAge == 1, HS_TotHoras(GMJ->GMJ_HORAGE, M->GMJ_TEMPRO), cHoraFi)
  
   RecLock("GMJ", .F.)
    GMJ->GMJ_HORAFI := cHoraFi
    GMJ->GMJ_REGGER := M->GMJ_REGGER
    GMJ->GMJ_NOMPAC := M->GMJ_NOMPAC
    GMJ->GMJ_MATRIC := M->GMJ_MATRIC
    GMJ->GMJ_TELPAC := M->GMJ_TELPAC
    GMJ->GMJ_CODPLA := M->GMJ_CODPLA
    GMJ->GMJ_SQCATP := M->GMJ_SQCATP
    GMJ->GMJ_CODPRO := M->GMJ_CODPRO
    GMJ->GMJ_CODCRM := M->GMJ_CODCRM
    GMJ->GMJ_STATUS := cStatus
    GMJ->GMJ_CODCON := HS_IniPadr("GCM", 2, M->GMJ_CODPLA, "GCM_CODCON",, .F.)
    GMJ->GMJ_CODUSU := SubStr(cUsuario, 07, 15)
    GMJ->GMJ_USAUTI := M->GMJ_USAUTI
    GMJ->GMJ_HEMODE := M->GMJ_HEMODE
    GMJ->GMJ_TOPOGR := M->GMJ_TOPOGR
    GMJ->GMJ_TEMPRO := M->GMJ_TEMPRO
    GMJ->GMJ_CODPAT := M->GMJ_CODPAT
    GMJ->GMJ_DIAGNO := M->GMJ_DIAGNO    
    GMJ->GMJ_DATINT := M->GMJ_DATINT
    GMJ->GMJ_OBSERV := M->GMJ_OBSERV
    GMJ->GMJ_SEQAGE := cSeqAge
    GMJ->GMJ_IDADE  := M->GMJ_IDADE
    GMJ->GMJ_PESO   := M->GMJ_PESO
    GMJ->GMJ_DATCAD := dDatabase
    GMJ->GMJ_HORCAD := Time()
    If GMJ->(FieldPos("GMJ_USAEQP")) > 0     
     GMJ->GMJ_USAEQP := M->GMJ_USAEQP
    EndIf
    If lPreInt
     GMJ->GMJ_NRGUIA := M->GMJ_NRGUIA
     GMJ->GMJ_NRSEN1 := M->GMJ_NRSEN1
     GMJ->GMJ_NRSEN2 := M->GMJ_NRSEN2
     GMJ->GMJ_NRSEN3 := M->GMJ_NRSEN3
     GMJ->GMJ_QTDIAS := M->GMJ_QTDIAS
     GMJ->GMJ_LOGPIN := HS_LogArq()
    EndIf
   MsUnLock()
  
   UnLockByName("M39GMJ" + aAgeGrv[nForAge], .T., .T., .F.)
  
  Next 
 EndIf
 
 If lFlagMed .Or. StrZero(nOpcM39, 2) $ "02/05" 
  // Grava equipe m้dica
  FS_GrvGD("GE9", 1, oGetGe9:aHeader, oGetGe9:aCols, cSeqAge, nGe9Item, nGe9CodCrm)
 EndIf
  
 If StrZero(nOpcM39, 2) $ "02/05" .Or. lPreInt
  // Procedimentos especiais
  FS_GrvGD("GEA", 1, oGetGea:aHeader, oGetGea:aCols, cSeqAge, nGeaItem, nGeaCodPro)
   
  // Materiais especiais
  FS_GrvGD("GEB", 1, oGetGeb:aHeader, oGetGeb:aCols, cSeqAge, nGebItem, nGebCodMat)
  
  // Equipamentos
  FS_GrvGD("GET", 1, oGetGet:aHeader, oGetGet:aCols, cSeqAge, nGetIteAge, nGetCodEqp, dDataIn, cHoraIn, dDataFi, cHoraFi)
  
  // Equipamentos do Medico
  FS_GrvGD("GMR", 1, oGetGmr:aHeader, oGetGmr:aCols, cSeqAge, nGmrItem, nGmrCodGrp)
  
 EndIf
               
 RestArea(aArea)         
 
 //Refresh no Browse
 DbSelectArea("GMJ")
 If nOpcM39 == 3
  DbGotop()
 Else
  DbSetOrder(1) // GMJ_FILIAL + GMJ_CODAGE
  DbSeek(xFilial("GMJ") + aAgeGrv[1])
 EndIf

Return(cSeqAge)


Static Function FS_GrvGD(cAlias, nOrdem, aHGrv, aCGrv, cSeqAge, nGDSeek, nGDEmpty, dDataIn, cHoraIn, dDataFi, cHoraFi)

 Local nFGrv := 0, lFound := .F.
 Local cPGrv :=  cAlias + "->" + PrefixoCpo(cAlias)
 Local nUGrv := Len(aHGrv) + 1  
 Local aArea := GetArea()
 Local cTempoA := ""

 For nFGrv := 1 To Len(aCGrv)
  
  If !Empty(aCGrv[nFGrv, nGDEmpty])
  
   DbSelectArea(cAlias)
   DbSetOrder(nOrdem)
   lFound := DbSeek(xFilial(cAlias) + cSeqAge + aCGrv[nFGrv, nGdSeek])
                         
   If !aCGrv[nFGrv, nUGrv]
   
    RecLock(cAlias, !lFound)
     HS_GRVCPO(cAlias, aCGrv, aHGrv, nFGrv)
     &(cPGrv + "_FILIAL") := xFilial(cAlias)
     &(cPGrv + "_CODAGE") := cSeqAge
     &(cPGrv + "_LOGARQ") := HS_LogArq()
     
     If cAlias == "GET"
      cTempoA := HS_IniPadr("GF9", 1, aCGrv[nFGrv, nGetCodGrp], "GF9_TEMPOA",, .F.)
      
      GET->GET_DATAGE := dDataIn
      GET->GET_HORAGE := HS_TotHoras(cHoraIn, cTempoA, "-")
      GET->GET_DATFIN := dDataFi
      GET->GET_HORAFI := HS_TotHoras(cHoraFi, cTempoA)
     EndIf
    MsUnlock()
   Else   
    If lFound
     RecLock(cAlias, .F., .F.)
      DbDelete()
     MsUnLock() 
     WriteSx2(cAlias)
    EndIf 
   EndIf   
  Endif 
 Next 
 
 RestArea(aArea)
Return(Nil)          


Static Function FS_GrTrM39(cAlias, nOrdem, cCodAgeAtu, cCodAgeAnt, cCodCrmAnt, dDataIn, cHoraIn, dDataFi, cHoraFi)

 Local aArea := GetArea()
 Local cPGrv :=  cAlias + "->" + PrefixoCpo(cAlias)
																																							
 If cAlias == "GE9" //Atualiza os campos da GE9
  DbSelectArea(cAlias)
  DbSetOrder(nOrdem)
  While DbSeek(xFilial(cAlias) + aAgeTrfCan[1])
   RecLock(cAlias, .F.)
    If M->GMJ_CODCRM == cCodCrmAnt // Nao modificou o medico durante a transferencia....
     &(cPGrv + "_CODAGE"):= cCodAgeAtu
    Else // Se ele mudou o medico.. apaga os registros do GE9
     DbDelete()
    EndIf
   MsUnlock() 
  End
 Else
  DbSelectArea(cAlias)
  DbSetOrder(nOrdem)
  While DbSeek(xFilial(cAlias) + aAgeTrfCan[1])
   RecLock(cAlias, .F.)
    &(cPGrv + "_CODAGE") := cCodAgeAtu
    If cAlias == "GET"
      cTempoA := HS_IniPadr("GF9", 1, GET->GET_CODGRP, "GF9_TEMPOA",, .F.)      
      GET->GET_DATAGE := dDataIn
      GET->GET_HORAGE := HS_TotHoras(cHoraIn, cTempoA, "-")
      GET->GET_DATFIN := dDataFi
      GET->GET_HORAFI := HS_TotHoras(cHoraFi, cTempoA)
     EndIf
   MsUnlock() 
   DbSkip()
  EndDo
 EndIf
 
 RestArea(aArea) 
 
Return()  


Static Function FS_LimpCan(cAlias, nOrdem, aCodAgeAnt) 
 
 Local aArea := GetArea()

 DbSelectArea(cAlias)
 DbSetOrder(nOrdem)
 While DbSeek(xFilial(cAlias) + aCodAgeAnt)
  RecLock(cAlias, .F.)
    DbDelete()
  MsUnlock() 
 EndDo
 
 RestArea(aArea)
 
Return()


Static Function FS_LogLimp(cStatus, aAgeTrfCan, cAliasLog)

 Local aArea := GetArea()
 Local nForAge, nField
 
 If cAliasLog == "GMM" .And. GMM->(FieldPos("GMM_SEQREG")) > 0
  M->GMM_SEQREG := HS_VSxeNum("GMM", "M->GMM_SEQREG", 4) 
  ConfirmSX8()  
      
 ElseIf cAliasLog == "GML" .And. GML->(FieldPos("GML_SEQREG")) > 0
  M->GML_SEQREG := HS_VSxeNum("GML", "M->GML_SEQREG", 4) 
  ConfirmSX8()  
 EndIf

 DbSelectArea("GMJ")
 DbSetOrder(1) //GMJ_FILIAL + GMJ_CODAGE  
 For nForAge := 1 To Len(aAgeTrfCan)
  If DbSeek(xFilial("GMJ") + aAgeTrfCan[nForAge])
   DbSelectArea(cAliasLog)

   RecLock(cAliasLog, .T.)
   For nField := 1 To FCount()             
   
    If SubStr(FieldName(nField), 4, 7) == "_FILIAL"                       
  
     FieldPut(FieldPos(FieldName(nField)), xFilial(cAliasLog))
  
    ElseIf SubStr(FieldName(nField), 4, 7) == "_LOGARQ"       
  
     FieldPut(FieldPos(FieldName(nField)), HS_LogArq())
  
    Else
    
     cCpoGmj := "GMJ" + SubStr(FieldName(nField), 4, 7)
    
     If GMJ->(FieldPos(cCpoGmj)) > 0
      FieldPut(FieldPos(FieldName(nField)), GMJ->(FieldGet(FieldPos(cCpoGmj))))
     EndIf 

    EndIf
   
   Next     
  
   If cAliasLog == "GMM"
    GMM->GMM_USUCAD := GMJ->GMJ_CODUSU 
    GMM->GMM_CODCAN := M->GMJ_MOTIVO
    GMM->GMM_DATCAN := dDataBase
 	  GMM->GMM_HORCAN := SubStr(Time(), 1, 5)
 	  GMM->GMM_USUCAN := SubStr(cUsuario, 7, 15)
		  GMM->GMM_NOVAGE := aAgeGrv[1]
		  If GMM->(FieldPos("GMM_SEQREG")) > 0
		   GMM->GMM_SEQREG := M->GMM_SEQREG
		  EndIf
	  Else
	   GML->GML_USUCAD := GMJ->GMJ_CODUSU
    GML->GML_CODCAN := M->GMJ_MOTIVO
    GML->GML_DATCAN := dDataBase
    GML->GML_HORCAN := SubStr(Time(), 1, 5)
    GML->GML_USUCAN := SubStr(cUsuario, 7, 15)
    If GML->(FieldPos("GML_SEQREG")) > 0
		   GML->GML_SEQREG := M->GML_SEQREG
    EndIf
   EndIf

   MsUnLock()
   
   RecLock("GMJ", .F.)
    GMJ->GMJ_STATUS := cStatus
    GMJ->GMJ_HORAFI := ""
    GMJ->GMJ_REGGER := ""
    GMJ->GMJ_NOMPAC := ""
    GMJ->GMJ_MATRIC := ""
    GMJ->GMJ_TELPAC := ""
    GMJ->GMJ_CODPLA := ""
    GMJ->GMJ_SQCATP := ""
    GMJ->GMJ_CODPRO := ""
    GMJ->GMJ_CODCRM := ""
    GMJ->GMJ_CODCON := ""
    GMJ->GMJ_CODUSU := ""
    GMJ->GMJ_USAUTI := ""
    GMJ->GMJ_HEMODE := ""
    GMJ->GMJ_TOPOGR := ""
    GMJ->GMJ_TEMPRO := ""
    GMJ->GMJ_CODPAT := ""
    GMJ->GMJ_DATINT := CToD("")
    GMJ->GMJ_ORICAN := ""
    GMJ->GMJ_MOTIVO := ""
    GMJ->GMJ_REGATE := ""
    GMJ->GMJ_SEQAGE := ""
    GMJ->GMJ_CRMPRI := ""
    GMJ->GMJ_IDADE  := ""
    GMJ->GMJ_PESO   := 0
    GMJ->GMJ_OK     := ""
   MsUnlock()
  EndIf
 Next
 
 RestArea(aArea)

Return() 


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao  	 ณHS_M38Leg ณ Autor ณ  Jos้ Orfeu           ณ Data ณ26/09/2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณ Define as Legendas utilizadas no Agendamento               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso    		 ณ HSPAHM39                                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_M39Leg()

 Local aLegenda := {{"BR_VERMELHO", OemToAnsi(STR0026)}, ; //"Ocupado"
                    {"BR_AMARELO" , OemToAnsi(STR0030)}, ; //"Bloqueado"
                    {"BR_VERDE"   , OemToAnsi(STR0027)}, ; //"Livre"
                    {"BR_PINK"    , OemToAnsi(STR0031)}}   //"Atendido"

 BrwLegenda(cCadastro, STR0032, aLegenda) //"Agendamento"
 
Return(Nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao	   ณHS_ConSalaณ Autor ณ Robson Ramiro Oliveiraณ Data ณ 29.04.05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณ Cria uma consulta para sala e horario disponivel           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		    ณ HSP                                         													  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_ConSala(aHeadGMJ, aColsGMJ)

 Local nTamSet := 0, nCont := 0, nQtdHDis := 100
 
 DbSelectArea("SX3")
 DbSetOrder(2)
 DbSeek("GMJ_CODLOC")
 nTamSet	:= SX3->X3_TAMANHO
 
 DbSeek("GMJ_QUARTO")
 nTamSet += SX3->X3_TAMANHO + 05
 
 aAdd(aHeadGMJ,	{STR0070, STR0034, SX3->X3_PICTURE, nTamSet, SX3->X3_DECIMAL, SX3->X3_VALID, SX3->X3_USADO, SX3->X3_TIPO, "", SX3->X3_CONTEXT, SX3->X3_CBOX, "", ""}) //"SETOR/SALA"###"SALA"
 		                
 DbSeek("GMJ_HORAGE")
  
 For nCont := 1 To nQtdHDis
  aAdd(aHeadGMJ,	{"", STR0071 + StrZero(nCont, 3), "@BMP", 3, SX3->X3_DECIMAL, SX3->X3_VALID, SX3->X3_USADO, SX3->X3_TIPO, "", SX3->X3_CONTEXT, SX3->X3_CBOX, "", ""}) //"LEGENDA"
	 aAdd(aHeadGMJ,	{IIF(nCont == 1, STR0072, ""), STR0073 + StrZero(nCont, 3), SX3->X3_PICTURE, SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_VALID, SX3->X3_USADO, SX3->X3_TIPO, "", SX3->X3_CONTEXT, SX3->X3_CBOX, "", ""}) //"HORมRIOS"###"HORมRIO"
 Next nCont		                

Return(.T.)         


Static Function FS_BrwSalas(cCodPro, cCodCrm, cCodPla)
 Local cQuery := "", nCols	:= 0, nCont	:= 0, cSala	:= "", nQtdHDis := 100, nUsadGMJ := Len(oGetGmj:aHeader) + 1, aArea := GetArea()
 Local aCposGea := {}
 
 If oCalSala:dDiaAtu < dDataBase
  oCalSala:dDiaAtu := dDataBase
 EndIf
 
 oCalSala:Refresh()
 
 If (Empty(cCodPro) .Or. Empty(cCodCrm) .Or. Empty(cCodPla)) .And. !lRemaneja
  RestArea(aArea)
  Return(.T.)
 EndIf
  
 CursorWait()
 
 M->GMJ_DATINT := oCalSala:dDiaAtu // Luiz - 13/01/06
  
 oGetGmj:aCols := {}
 
 If Type("M->GEA_CODPRO") <> "U"
  AADD(aCposGea, PADR(M->GEA_CODPRO, Len(GEA->GEA_CODPRO)))                       
 EndIf 
 For nCont := 1 To Len(oGetGEA:aCols)
  If !EMPTY(oGetGEA:aCols[nCont, nGeaCodPro]) .And. !oGetGEA:aCols[nCont, nUGEA + 1] .And. IIF(Type("M->GEA_CODPRO") <> "U", nCont <> oGetGEA:oBrowse:nAt, .T.)
   AADD(aCposGea, PADR(oGetGEA:aCols[nCont, nGeaCodPro], Len(GEA->GEA_CODPRO)))                       
  EndIf 
 Next
 
 cQuery := "SELECT GMJ.GMJ_CODAGE, GMJ.GMJ_QUARTO, GMJ.GMJ_HORAGE, GMJ.GMJ_CODCRM, GMJ.GMJ_STATUS, GMJ.GMJ_CODLOC, GMD.GMD_INTMAR "
 cQuery += "FROM " + RetSqlName("GMJ") + " GMJ "
 If !lRemaneja
  cQuery += "LEFT JOIN " + RetSqlName("GAV") + " GAV ON (GAV.GAV_FILIAL = '" + xFilial("GAV") + "' AND GAV.D_E_L_E_T_ <> '*' AND GAV.GAV_CODLOC = GMJ.GMJ_CODLOC AND GAV.GAV_QUARTO = GMJ.GMJ_QUARTO AND GAV.GAV_TIPO = '2') "
  cQuery += "LEFT JOIN " + RetSqlName("GMH") + " GMH ON (GMH.GMH_FILIAL = '" + xFilial("GMH") + "' AND GMH.D_E_L_E_T_ <> '*' AND GMH.GMH_CODDIS = GMJ.GMJ_CODDIS AND GMH.GMH_CODPLA = '" + cCodPla + "') "
	 cQuery += "JOIN " + RetSqlName("GMI") + " GMI ON GMI.GMI_FILIAL = '" + xFilial("GMI") + "' AND GMI.D_E_L_E_T_ <> '*' AND GMI.GMI_CODDIS = GMJ.GMJ_CODDIS AND GMI.GMI_CODPRO = '" + cCodPro + "' "
	 For nCont := 1 To Len(aCposGea)
	  cQuery += " AND EXISTS (SELECT GMI.GMI_CODPRO 
 		cQuery += "             FROM " + RetSqlName("GMI") + " GMI "
	 	cQuery += "				         WHERE	GMI.GMI_CODDIS = GMJ.GMJ_CODDIS AND GMI.GMI_CODPRO = '" + aCposGea[nCont] + "') "
	 Next
	EndIf
	cQuery += "LEFT JOIN " + RetSqlName("GMD") + " GMD ON (GMD.GMD_FILIAL = '" + xFilial("GMD") + "' AND GMD.D_E_L_E_T_ <> '*' AND GMJ.GMJ_CODDIS = GMD.GMD_CODDIS) "
 cQuery += "WHERE GMJ.D_E_L_E_T_ <> '*' AND GMJ.GMJ_FILIAL = '" + xFilial("GMJ") + "' AND GMJ.GMJ_FILAGE = '" + M->GMJ_FILAGE + "' AND GMJ.GMJ_DATAGE = '" + DtoS(oCalSala:dDiaAtu) + "' AND " 
 
 If oCalSala:dDiaAtu  == dDataBase
 	cQuery +=	"GMJ.GMJ_HORAGE >= '" + Time() + "' AND "
 EndIf
 
 If lRemaneja                  
 
  cQuery += "GMJ.GMJ_STATUS IN ('0','1') AND GMJ.GMJ_CODLOC = '" + cSetorDe + "' "
 Else
  cQuery += "((GMJ.GMJ_STATUS = '1' AND GMJ.GMJ_CODCRM = '" + cCodCrm + "') OR (GMJ.GMJ_STATUS = '0' AND GMJ.GMJ_CRMPRI IN ('" + cCodCrm + "', '" + CriaVar("GMJ_CODCRM", .F.) + "' ) )) "
 EndIf
 
 cQuery += "ORDER BY GMJ.GMJ_CODLOC, GMJ.GMJ_QUARTO, GMJ.GMJ_HORAGE "
 
 cQuery := ChangeQuery(cQuery)
 
 DbUseArea(.T.,"TOPCONN", TcGenQry(,,cQuery), "TMPHOR", .F., .F.)
  
 DbSelectArea("TMPHOR")
 DbGoTop()
  
 nCont := 0
 cSala	:= ""
 
 If lRemaneja
  CursorWait()
 EndIf
  
 Do While !Eof()

	 If cSala <> TMPHOR->GMJ_CODLOC + TMPHOR->GMJ_QUARTO

		 nCont := 1
		 cSala := TMPHOR->GMJ_CODLOC + TMPHOR->GMJ_QUARTO

		 oGetGmj:AddLine(.F., .F.)
   oGetGmj:lNewLine := .F.    

		 oGetGmj:aCols[Len(oGetGmj:aCols), nUsadGMJ]	 := .F.
		 oGetGmj:aCols[Len(oGetGmj:aCols), nCont   ]	 := TMPHOR->GMJ_CODLOC + "-" + TMPHOR->GMJ_QUARTO

		 Do While !Eof() .And. cSala == TMPHOR->GMJ_CODLOC + TMPHOR->GMJ_QUARTO
		  If !lRemaneja
		   If TMPHOR->GMJ_CODCRM == cCodCrm .And. TMPHOR->GMJ_STATUS == "1" .Or. ;
		    FS_DispEqp(oCalSala:dDiaAtu, TMPHOR->GMJ_HORAGE, cCodPro, TMPHOR->GMD_INTMAR, TMPHOR->GMJ_CODLOC)

 		   nCont++									                         

 		 	 If aScan(aAgeTrfCan, TMPHOR->GMJ_CODAGE) > 0
 		 	  oGetGmj:aCols[Len(oGetGmj:aCols), nCont] := "BR_AZUL"
 		 	 ElseIf aScan(aAgeGrv, TMPHOR->GMJ_CODAGE) > 0
 		 	  oGetGmj:aCols[Len(oGetGmj:aCols), nCont] := "BR_AMARELO"
 		 	 Else
	 	 	  oGetGmj:aCols[Len(oGetGmj:aCols), nCont] := IIF(!Empty(TMPHOR->GMJ_CODCRM), "BR_VERMELHO", "BR_VERDE")
	 	 	 EndIf 

		  	 nCont++
		  	 oGetGmj:aCols[Len(oGetGmj:aCols), nCont] := TMPHOR->GMJ_HORAGE

     EndIf
    Else
     nCont++									                          	
 			 oGetGmj:aCols[Len(oGetGmj:aCols), nCont] := IIF(!Empty(TMPHOR->GMJ_CODCRM), "BR_VERMELHO", "BR_VERDE")
		 	 nCont++
		 	 oGetGmj:aCols[Len(oGetGmj:aCols), nCont] := TMPHOR->GMJ_HORAGE
    EndIf
		  DbSkip()
    
		 EndDo
  EndIf

 EndDo  
 
 If lRemaneja
	 CursorArrow()
	EndIf

 DbSelectArea("TMPHOR")
 DbCloseArea()

 If Len(oGetGmj:aCols) == 0
 	oGetGmj:AddLine(.F., .F.)
  oGetGmj:lNewLine := .F.    

 	nCols := 0
		oGetGmj:aCols[Len(oGetGmj:aCols), 1] := Space(Len(GMJ->GMJ_CODLOC)) + " - " + Space(Len(GMJ->GMJ_QUARTO))                                      
		For nCont := 1 To nQtdHDis                                                       
		 nCols++
		 oGetGmj:aCols[Len(oGetGmj:aCols), nCols] := ""                                                   
		 
		 nCols++
		 oGetGmj:aCols[Len(oGetGmj:aCols), nCols] := Space(Len(GMJ->GMJ_CODLOC)) + " - " + Space(Len(GMJ->GMJ_QUARTO))                                      
	 Next nCont
	 oGetGmj:aCols[Len(oGetGmj:aCols), nUsadGMJ]	:= .F.
 EndIf      
                                                                                                
 oGetGmj:oBrowse:Refresh()
 
 CursorArrow()
 
 RestArea(aArea)
 
Return(.T.)


Static Function FS_MudaMes(cCodCrm, cCodPla, cCodPro)

 Local cSql := "", aArea := GetArea()
 Local dInicio, dFinal
 Local aCposGea := {}, nCont := 0
 
 dInicio := FirstDay(oCalSala:dDiaAtu)
 dFinal  := LastDay(oCalSala:dDiaAtu)
 
 dInicio := IIF(dInicio < dDataBase, dDataBase, dInicio) 
 dFinal  := LastDay(dInicio)
 
 oCalSala:Refresh()
 
 If (Empty(cCodPro) .Or. Empty(cCodCrm) .Or. Empty(cCodPla)) .And. !lRemaneja
  RestArea(aArea)
  Return(.T.)
 EndIf
 
 CursorWait()            
 
 If Type("M->GEA_CODPRO") <> "U"
  AADD(aCposGea, PADR(M->GEA_CODPRO, Len(GEA->GEA_CODPRO)))                       
 EndIf 
 For nCont := 1 To Len(oGetGEA:aCols)
  If !EMPTY(oGetGEA:aCols[nCont, nGeaCodPro]) .And. !oGetGEA:aCols[nCont, nUGEA + 1] .And. IIF(Type("M->GEA_CODPRO") <> "U", nCont <> oGetGEA:oBrowse:nAt, .T.)
   AADD(aCposGea, PADR(oGetGEA:aCols[nCont, nGeaCodPro], Len(GEA->GEA_CODPRO)))                       
  EndIf 
 Next

 cSql := "SELECT GMJ.GMJ_DATAGE, COUNT(*) AS NVAGAS "
 cSql += "FROM " + RetSqlName("GMJ") + " GMJ "
 cSql += "LEFT JOIN " + RetSqlName("GAV") + " GAV ON (GAV.GAV_FILIAL = '" + xFilial("GAV") + "' AND GAV.D_E_L_E_T_ <> '*' AND GMJ.GMJ_CODLOC = GAV.GAV_CODLOC AND GMJ.GMJ_QUARTO = GAV.GAV_QUARTO AND GAV.GAV_TIPO = '2') "
 cSql += "LEFT JOIN " + RetSqlName("GMH") + " GMH ON (GMH.GMH_FILIAL = '" + xFilial("GMH") + "' AND GMH.D_E_L_E_T_ <> '*' AND GMJ.GMJ_CODDIS = GMH.GMH_CODDIS AND GMH.GMH_CODPLA = '" + cCodPla + "') "
	cSql += "JOIN " + RetSqlName("GMI") + " GMI ON GMI.GMI_FILIAL = '" + xFilial("GMI") + "' AND GMI.D_E_L_E_T_ <> '*' AND GMJ.GMJ_CODDIS = GMI.GMI_CODDIS AND GMI.GMI_CODPRO = '" + cCodPro + "' "
 For nCont := 1 To Len(aCposGea)
  cSql += " AND EXISTS (SELECT GMI.GMI_CODPRO 
		cSql += "             FROM " + RetSqlName("GMI") + " GMI "
 	cSql += "				         WHERE	GMI.GMI_CODDIS = GMJ.GMJ_CODDIS AND GMI.GMI_CODPRO = '" + aCposGea[nCont] + "') "
 Next
 cSql += "WHERE (GMJ.D_E_L_E_T_ <> '*' AND GMJ.GMJ_FILIAL = '" + xFilial( "GMJ") + "' AND GMJ.GMJ_FILAGE = '" + M->GMJ_FILAGE + "') AND "
 If dDataBase == dInicio
	 cSql += "((GMJ.GMJ_DATAGE = '" + DtoS(dInicio) + "' AND GMJ.GMJ_HORAGE >= '" + Time() + "') OR (GMJ.GMJ_DATAGE BETWEEN '" + DtoS(dInicio + 1) + "' AND '" + DToS(dFinal) + "')) AND "
	Else
	 cSql += "(GMJ.GMJ_DATAGE BETWEEN '" + DtoS(dInicio) + "' AND '" + DToS(dFinal) + "') AND "
	EndIf 
	cSql += "((GMJ.GMJ_STATUS = '0' AND GMJ.GMJ_CRMPRI IN ('" + cCodCrm + "', '" + CriaVar("GMJ_CODCRM", .F.) + "' )) OR (GMJ.GMJ_STATUS = '1' AND GMJ.GMJ_CODCRM = '" + cCodCrm + "')) "
 cSql += "GROUP BY GMJ.GMJ_DATAGE "  					    
 cSql += "ORDER BY GMJ.GMJ_DATAGE"
 
 cSql := ChangeQuery(cSql)
 
 DbUseArea(.T., "TOPCONN", TcGenQry(,, cSql), "TMPCAL", .F., .F.)
 TCSetField("TMPCAL", "GMJ_DATAGE", "D", 8, 0)

 DbSelectArea("TMPCAL")
 While !Eof()
  If HS_IsFreeDay(TMPCAL->GMJ_DATAGE)
   oCalSala:AddRestri(Day(TMPCAL->GMJ_DATAGE), CLR_RED, CLR_RED)
  Else
   oCalSala:AddRestri(Day(TMPCAL->GMJ_DATAGE), CLR_GREEN, CLR_GREEN)
  EndIf 
 
  DbSkip()
 EndDo                                                             
                     
 DbGoTop()
                                          
 If !lAgendar .And. SubStr(DToS(dInicio), 1, 6) == SubStr(DToS(M->GMJ_DATAGE), 1, 6)
  oCalSala:dDiaAtu := M->GMJ_DATAGE
 Else
  oCalSala:dDiaAtu := IIF(Empty(TMPCAL->GMJ_DATAGE), dInicio, TMPCAL->GMJ_DATAGE)
 EndIf 
 oCalSala:Refresh()
 
 DbSelectArea("TMPCAL")
 DbCloseArea()
 
 CursorArrow()
 
 RestArea(aArea)
 
Return(Nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao	   ณFS_SALESCOณ Autor ณ Robson Ramiro Oliveiraณ Data ณ 29.04.05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณ Cria uma consulta para sala e horario disponivel           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		    ณ HSP                                         													  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_SALESCO(aAgeMar, aAgeLock, nOpcM39)

 Local cHorMax := "", aArea := GetArea(), nMarcAnt := 0
 Local cTmpCodLoc := SubStr(oGetGMJ:aCols[oGetGMJ:oBrowse:nAt, 1], 1, At("-", oGetGMJ:aCols[oGetGMJ:oBrowse:nAt, 1]) - 1) 
 Local cSqlVld:="", cQuarto :="", cHora :=""
         
 If Len(oGetGMJ:aCols) > 0 .And. !lPreint
 
	 If oGetGMJ:oBrowse:nColPos > 1 .And. oGetGMJ:aCols[oGetGMJ:oBrowse:nAt, oGetGMJ:oBrowse:nColPos - 1] $ "BR_VERDE/BR_AMARELO" ;
     .And. FS_VldDbCl(cTmpCodLoc, nOpcM39) .And. FS_VldAge()
   
   If !lRemaneja
    M->GMJ_CODLOC := cTmpCodLoc
		  M->GMJ_QUARTO := SubStr(oGetGMJ:aCols[oGetGMJ:oBrowse:nAt, 1], At("-", oGetGMJ:aCols[oGetGMJ:oBrowse:nAt, 1]) + 1, Len(GMJ->GMJ_QUARTO))
		  M->GMJ_DATAGE := oCalSala:dDiaAtu
		  M->GMJ_HORAGE := oGetGmj:aCols[oGetGMJ:oBrowse:nAt, oGetGMJ:oBrowse:nColPos]
		 
		  DbSelectArea("GMJ") 		 
		  DbSetOrder(4) // GMJ_FILIAL + GMJ_FILAGE + GMJ_CODLOC + GMJ_QUARTO + GMJ_DATAGE + GMJ_HORAGE + GMJ_STATUS
		  DbSeek(xFilial("GMJ") + M->GMJ_FILAGE + M->GMJ_CODLOC + M->GMJ_QUARTO + DTOS(M->GMJ_DATAGE) + M->GMJ_HORAGE)
		 		 
		  cHorMax := HS_TotHoras(oGetGmj:aCols[oGetGMJ:oBrowse:nAt, oGetGMJ:oBrowse:nColPos], M->GMJ_TEMPRO)
		 
		  // Verifica se o registro nใo esta em uso em uma outra reserva que ainda nao foi confirmada.
    While !Eof() .And. GMJ->GMJ_FILAGE == M->GMJ_FILAGE .And. GMJ->GMJ_CODLOC == M->GMJ_CODLOC .And. GMJ->GMJ_QUARTO == M->GMJ_QUARTO .And. ;
		                     GMJ->GMJ_DATAGE == M->GMJ_DATAGE .And. GMJ->GMJ_HORAGE >= M->GMJ_HORAGE .And. GMJ->GMJ_HORAGE  < cHorMax
		                    
     If !LockByName("M39GMJ" + GMJ->GMJ_CODAGE, .T., .T., .F.)
			   HS_MsgInf(STR0040, STR0033, STR0001) //"O horแrio selecionado estแ em uso por outro usuแrio."###"Aten็ใo"###"Agenda Cir๚rgica"
			   Return(.F.)            
			  EndIf
		    
		   DbSkip()
		  EndDo
      
		  For nMarcAnt := 1 To Len(aAgeMar)
     oGetGMJ:aCols[aAgeMar[nMarcAnt][1], aAgeMar[nMarcAnt][2]] := "BR_VERDE"
     UnLockByName("M39GMJ" + aAgeLock[nMarcAnt], .T., .T., .F.)
    Next                                                                                                         
   
    DbSeek(xFilial("GMJ") + M->GMJ_FILAGE + M->GMJ_CODLOC + M->GMJ_QUARTO + DTOS(M->GMJ_DATAGE) + M->GMJ_HORAGE)
		  
		  aAgeGrv   := {}
		  aAgeMar   := {}
		  aAgeLock  := {}
		  
		  nMarcAnt := oGetGMJ:oBrowse:nColPos - 1
		  While !Eof() .And. GMJ->GMJ_FILAGE == M->GMJ_FILAGE .And. GMJ->GMJ_CODLOC == M->GMJ_CODLOC .And. GMJ->GMJ_QUARTO == M->GMJ_QUARTO .And. ;
		                      GMJ->GMJ_DATAGE == M->GMJ_DATAGE .And. GMJ->GMJ_HORAGE >= M->GMJ_HORAGE .And. GMJ->GMJ_HORAGE  < cHorMax
    
		   aAdd(aAgeGrv, GMJ->GMJ_CODAGE)
		   
		   oGetGmj:aCols[oGetGMJ:oBrowse:nAt, nMarcAnt] := "BR_AMARELO"
		 		    	  
		   aAdd(aAgeMar, {oGetGMJ:oBrowse:nAt, nMarcAnt})
		  
		   aAdd(aAgeLock, GMJ->GMJ_CODAGE)
		    
		   nMarcAnt += 2                           
		   
		   DbSkip()
		  EndDo
		  
		  HS_BEqpAge()
			
			ElseIf Len(oGetTrab:aCols) > 0
			
 			cQuarto := SubStr(oGetGMJ:aCols[oGetGMJ:oBrowse:nAt, 1], At("-", oGetGMJ:aCols[oGetGMJ:oBrowse:nAt, 1]) + 1, Len(GMJ->GMJ_QUARTO))
		  cHora   := oGetGmj:aCols[oGetGMJ:oBrowse:nAt, oGetGMJ:oBrowse:nColPos]
		 
		  DbSelectArea("GMJ") 		 
		  DbSetOrder(4) // GMJ_FILIAL + GMJ_FILAGE + GMJ_CODLOC + GMJ_QUARTO + GMJ_DATAGE + GMJ_HORAGE + GMJ_STATUS
		  DbSeek(xFilial("GMJ") + M->GMJ_FILAGE + cTmpCodLoc + cQuarto + DTOS(oCalSala:dDiaAtu) + cHora)

		  cHorMax := HS_TotHoras(oGetGmj:aCols[oGetGMJ:oBrowse:nAt, oGetGMJ:oBrowse:nColPos], M->GMJ_TEMPRO)
		  
		  // Verifica se o registro nใo esta em uso em uma outra reserva que ainda nao foi confirmada.
    While !Eof() .And. GMJ->GMJ_FILAGE == M->GMJ_FILAGE .And. GMJ->GMJ_CODLOC == cTmpCodLoc .And. GMJ->GMJ_QUARTO == cQuarto .And. ;
		                      GMJ->GMJ_DATAGE == oCalSala:dDiaAtu .And. GMJ->GMJ_HORAGE >= cHora .And. GMJ->GMJ_HORAGE  < cHorMax

     If !LockByName("M39GMJ" + GMJ->GMJ_CODAGE, .T., .T., .F.)
			   HS_MsgInf(STR0040, STR0033, STR0001) //"O horแrio selecionado estแ em uso por outro usuแrio."###"Aten็ใo"###"Agenda Cir๚rgica"
			   aAgeGrv :={}
			   Return(.F.)            
			  EndIf
		    
		   DbSkip()
		  EndDo
		  
		  DbSeek(xFilial("GMJ") + M->GMJ_FILAGE + cTmpCodLoc + cQuarto + DTOS(oCalSala:dDiaAtu) + cHora)
		  
		  aAgeGrv  := {}
		  aAgeMar  := {}
		  aAgeLock := {}
		  
		  nMarcAnt := oGetGMJ:oBrowse:nColPos - 1
		  While !Eof() .And. GMJ->GMJ_FILAGE == M->GMJ_FILAGE .And. GMJ->GMJ_CODLOC == cTmpCodLoc .And. GMJ->GMJ_QUARTO == cQuarto .And. ;
		                      GMJ->GMJ_DATAGE == oCalSala:dDiaAtu .And. GMJ->GMJ_HORAGE >= cHora .And. GMJ->GMJ_HORAGE < cHorMax
    
		   aAdd(aAgeGrv, GMJ->GMJ_CODAGE)
		   
		   aAdd(aAgeMar, {oGetGMJ:oBrowse:nAt, nMarcAnt})
		  
		   aAdd(aAgeLock, GMJ->GMJ_CODAGE)
		    
		   nMarcAnt += 2                           
		   
		   DbSkip()
		  EndDo 
			  
		  Begin Transaction
   
     // Grava agenda cirurgica
     FS_GrvM39(nOpcM39)
   
    End Transaction
  
    While __lSx8
     ConfirmSx8()
    End  
		  
		  //Remontar horarios se for na realocacao...              
    If lRemaneja
     oGetTrab:aCols := {}
     oGetTrab:oBrowse:Refresh()
     FS_BrwSalas(M->GMJ_CODPRO, M->GMJ_CODCRM, M->GMJ_CODPLA)
     oGetGmj:oBrowse:Refresh()
    EndIf 	  
			
			EndIf 
			
			oGetGmj:oBrowse:Refresh()
			
		ElseIf oGetGMJ:oBrowse:nColPos > 1 .And. oGetGMJ:aCols[oGetGMJ:oBrowse:nAt, oGetGMJ:oBrowse:nColPos - 1] $ "BR_VERMELHO" ;
		       .And. lRemaneja
		
		 M->GMJ_CODLOC := cTmpCodLoc
		 M->GMJ_QUARTO := SubStr(oGetGMJ:aCols[oGetGMJ:oBrowse:nAt, 1], At("-", oGetGMJ:aCols[oGetGMJ:oBrowse:nAt, 1]) + 1, Len(GMJ->GMJ_QUARTO))
		 M->GMJ_DATAGE := oCalSala:dDiaAtu
		 M->GMJ_HORAGE := oGetGmj:aCols[oGetGMJ:oBrowse:nAt, oGetGMJ:oBrowse:nColPos]
		 
		 DbSelectArea("GMJ")		 
		 DbSetOrder(4) // GMJ_FILIAL + GMJ_FILAGE + GMJ_CODLOC + GMJ_QUARTO + GMJ_DATAGE + GMJ_HORAGE + GMJ_STATUS
		 DbSeek(xFilial("GMJ") + M->GMJ_FILAGE + M->GMJ_CODLOC + M->GMJ_QUARTO + DTOS(M->GMJ_DATAGE) + M->GMJ_HORAGE)
	  M->GMJ_CODAGE := GMJ->GMJ_SEQAGE
	  M->GMJ_TEMPRO := GMJ->GMJ_TEMPRO
	  M->GMJ_USAUTI := GMJ->GMJ_USAUTI
		
		 cSqlVld:= "SELECT GMJ.GMJ_DATAGE, GMJ.GMJ_HORAGE "
   cSqlVld+= "FROM " + RetSqlName("GMJ") + " GMJ "
   cSqlVld+= "WHERE GMJ.D_E_L_E_T_ <> '*' AND GMJ.GMJ_FILIAL ='" + xFilial("GMJ") + "' AND "
   cSqlVld+=       "GMJ.GMJ_CODAGE = '" + M->GMJ_CODAGE + "'  AND GMJ.GMJ_CODAGE = GMJ.GMJ_SEQAGE "
                         
   cSqlVld := ChangeQuery(cSqlVld)
   DbUseArea(.T., "TOPCONN", TcGenQry(,, cSqlVld), "TMPVLD", .F., .F.)
   
   DbSelectArea("TMPVLD")
   DbGoTop()
   If TMPVLD->GMJ_HORAGE >= Time() .Or. TMPVLD->GMJ_DATAGE > DTOS(dDatabase)
    oGetTrab:aHeader := {}
    oGetTrab:aCols   := {}
    HS_BDados("GMJ", @oGetTrab:aHeader, @oGetTrab:aCols,, 8,,"GMJ->GMJ_SEQAGE == '" + M->GMJ_CODAGE + "'")
    oGetTrab:oBrowse:Refresh()
    aAgeTrfCan := FS_BCodAge(M->GMJ_CODAGE)
    aAgeGrv    := aClone(aAgeTrfCan)
   Else
    HS_MsgInf(STR0041, STR0033, STR0001) //"Nใo serแ possํvel transferir o horแrio escolhido na agenda, pois o horแrio jแ foi expirado."###"Aten็ใo"###"Agenda Cir๚rgica"
   EndIf
		 
		 DbSelectArea("TMPVLD")
		 DbCloseArea()		
		
		EndIf
		
 EndIf
      
 RestArea(aArea)                                            	
 
Return(.T.)


//  cCpoVld  => Campo que esta sendo validado no momento
//  lVldFora => Quando a funcao e chamada de dentro do fonte .T. = Nao valida PLano
//                                                           .F. = Valida Plano
Function HS_VldM39(cCpoVld,lVldFora)

 Local lRet     := .T. , lPlaPad := .F.
 Local aAreaGMJ :={}
 Local rLstMed  := ""
 Local cHoraFi  := HS_TotHoras(M->GMJ_HORAGE, M->GMJ_TEMPRO)
 
 Default cCpoVld  := ReadVar()
 Default lVldFora := .F.

 // Valida็๕es do prontuแrio do paciente                     
 If cCpoVld == "M->GMJ_REGGER"      
  If !Empty(M->GMJ_REGGER)
   If !lVldFora
    // Valida cadastro de pacientes
    If !(lRet := HS_SeekRet("GBH", "M->GMJ_REGGER", 1, .F., {"GMJ_TELPAC", "GMJ_NOMPAC"}, {"GBH_TEL", "GBH_NOME"},,, .T.))
     HS_MsgInf(STR0042 + AllTrim(M->GMJ_REGGER) + STR0043, STR0033, STR0075) //"Prontuแrio ["###"], nใo encontrado."###"Aten็ใo"###"Valida็๕es do prontuแrio do paciente."
     
    // Valida plano principal do paciente 
    ElseIf !(lPlaPad := HS_SeekRet("GD4", "M->GMJ_REGGER + '1'", 2, .F., {"GMJ_CODPLA", "GMJ_MATRIC"}, {"GD4_CODPLA", "GD4_MATRIC"},,, .T.))
     HS_MsgInf(STR0044 + AllTrim(M->GMJ_REGGER) + "]", STR0033, STR0075) //"Nใo foi possํvel identificar o plano principal do prontuแrio ["###"Aten็ใo"###"Valida็๕es do prontuแrio do paciente."
    
    // Valida cadastro de planos 
    EndIf
    If lPlaPad .And. !(lRet := HS_SeekRet("GCM", "M->GMJ_CODPLA", 2, .F., "GMJ_DESPLA", "GCM_DESPLA",,, .T.))
     HS_MsgInf(STR0045 + AllTrim(M->GMJ_CODPLA) + STR0046 + AllTrim(M->GMJ_REGGER) + STR0047, STR0033, STR0075) //"O plano ["###"] do prontuแrio ["###"], nใo foi encontrado no Cadastro de Planos"###"Aten็ใo"###"Valida็๕es do prontuแrio do paciente."
			 EndIf
			 
			 If lRet
     M->GMJ_CODPRO:= Space(Len(GMJ->GMJ_CODPRO))
    EndIf 
			EndIf
			 // Validacao de prontuarios com agendas de um mesmo procedimento em determinado dia	
   If !Empty(M->GMJ_REGGER) .And. !Empty(M->GMJ_CODPRO) .And. !Empty(oCalSala:dDiaAtu)
    aAreaGMJ := GetArea()
    DbSelectArea("GMJ")
    DbSetOrder(5) // GMJ_FILIAL + GMJ_REGGER + DTOS(GMJ_DATAGE) + GMJ_CODPRO
    If DbSeek(xFilial("GMJ") + M->GMJ_REGGER + DTOS(oCalSala:dDiaAtu) + M->GMJ_CODPRO)
     lRet := .F.
     HS_MsgInf(STR0048 + AllTrim(M->GMJ_REGGER) + STR0049 + AllTrim(M->GMJ_CODPRO) + STR0050 , STR0033, STR0075) //"O prontuแrio ["###"] jแ possui agendamento para o procedimento ["###"] nesta data."###"Aten็ใo"###"Valida็๕es do prontuแrio do paciente."
    EndIf
    
    If lRet
     DbSelectArea("GMJ")
     DbSetOrder(7) // GMJ_FILIAL+GMJ_REGGER+GMJ_CODPRO+DTOS(GMJ_DATAGE)+GMJ_STATUS
     If DbSeek(xFilial("GMJ") + M->GMJ_REGGER + M->GMJ_CODPRO)
      HS_MsgInf(STR0048 + AllTrim(M->GMJ_REGGER) + STR0049 + AllTrim(M->GMJ_CODPRO) + "] !" , STR0033, STR0075) //"O prontuแrio ["###"] jแ possui agendamento para este procedimento ["###"Aten็ใo"###"Valida็๕es do prontuแrio do paciente."
     EndIf    
    EndIf

    RestArea(aAreaGMJ)
    
   EndIf
   
	  If lRet
    M->GMJ_IDADE := StrZero(HS_DifData(GBH->GBH_DTNASC, dDataBase)[1], 3)
   EndIf           
	 EndIf
	 
	 If lRet := HS_VldPac(M->GMJ_REGGER)
   M->GMJ_SQCATP := GD4->GD4_SQCATP
   M->GMJ_DSCATP := HS_IniPadr("GFV", 1, GD4->GD4_CODPLA + GD4->GD4_SQCATP, "GFV_NOMCAT",, .F.)
  Else
   Return(.F.)
  EndIf  
	 
	 cGfvPlano  := M->GMJ_CODPLA
	 cGD4RegGer := IIF(lRet, M->GMJ_REGGER, Space(Len(M->GMJ_REGGER)))
  cGczCodPla := IIF(lRet, M->GMJ_CODPLA, Space(Len(M->GMJ_CODPLA)))
	
	// Valida็ใo do nome do paciente 
	ElseIf cCpoVld == "M->GMJ_NOMPAC"
	 
	 // Valida cadastro de pacientes                                                                                               
	 If !Empty(cGbhCodPac)
   M->GMJ_REGGER := cGbhCodPac
   lRet := HS_VldM39("M->GMJ_REGGER")
  EndIf
	
	// Valida็ใo da matricula
	ElseIf cCpoVld == "M->GMJ_MATRIC"
	
	 lRet := HS_VMatPla(M->GMJ_MATRIC, M->GMJ_CODPLA)
	 
	ElseIf cCpoVld == "M->GMJ_SQCATP"
 	
 	If !(lRet := HS_SeekRet("GFV","M->GMJ_CODPLA + M->GMJ_SQCATP", 1, .F., "GMJ_DSCATP", "GFV_NOMCAT",,, .T.))
   HS_MsgInf(STR0086, STR0033, STR0075) //"Categoria nใo encontrada."###"Aten็ใo"###"Valida็๕es do prontuแrio do paciente."
   lRet := .F.
  ElseIf GFV->GFV_STATUS == "0"
   HS_MsgInf(STR0087, STR0033, STR0075) //"Categoria inativa para o plano."###"Aten็ใo"###"Valida็๕es do prontuแrio do paciente."
   lRet := .F.
  EndIf
	
	// Validacao do codigo do plano do paciente
	ElseIf cCpoVld == "M->GMJ_CODPLA"
	 
	 // Valida cadastro de plano
	 If !(lRet := HS_SeekRet("GCM", "M->GMJ_CODPLA", 2, .F., {"GMJ_DESPLA", "GMJ_CODCON"}, {"GCM_DESPLA", "GCM_CODCON"},,, .T.))
   HS_MsgInf(STR0051 + AllTrim(M->GMJ_CODPLA) + STR0043, STR0033, STR0075) //"Plano ["###"], nใo encontrado."###"Aten็ใo"###"Valida็๕es do prontuแrio do paciente."
    
  // Valida cadastro de convenio
  ElseIf !(lRet := HS_SeekRet("GA9", "M->GMJ_CODCON", 1, .F.,,,,, .T.))
   HS_MsgInf(STR0052 + AllTrim(M->GMJ_CODCON) + STR0043, STR0033, STR0075) //"Conv๊nio ["###"], nใo encontrado."###"Aten็ใo"###"Valida็๕es do prontuแrio do paciente."
   
  // Valida planos nao permitidos no setor 
  ElseIf !(lRet := !HS_SeekRet("GM0", "cGcsCodLoc+M->GMJ_CODPLA", 1, .F.,,,,, .T.))
   HS_MsgInf(STR0051 + AllTrim(M->GMJ_CODPLA) + STR0053 + cGcsCodLoc + "]", STR0033, STR0075) //"Plano ["###"], nใo permitido no setor ["###"Aten็ใo"###"Valida็๕es do prontuแrio do paciente."      
  EndIf
  
  If lRet .And. (lRet := HS_VMatPla(M->GMJ_MATRIC, M->GMJ_CODPLA))
   If lRet := HS_VldPac(M->GMJ_REGGER, M->GMJ_CODPLA)
    M->GMJ_SQCATP := GD4->GD4_SQCATP
    M->GMJ_DSCATP := HS_IniPadr("GFV", 1, GD4->GD4_CODPLA + GD4->GD4_SQCATP, "GFV_NOMCAT",, .F.)
   Else
    Return(.F.)
   EndIf  
	 
 	 cGfvPlano  := M->GMJ_CODPLA      
   cObsPlano  := IIF(lRet, GA9->GA9_OBSERV, "") // Observacao do Plano
   cGczCodPla := IIF(lRet, M->GMJ_CODPLA  , Space(Len(M->GMJ_CODPLA))) // Codigo do plano
   
  EndIf 
  	 	 
	// Valida็ใo do codigo do procedimento 
 ElseIf cCpoVld == "M->GMJ_CODPRO"  
  
  // Valida cadastro de procedimentos
  If !(lRet := HS_SeekRet("GA7", "M->GMJ_CODPRO", 1, .F., {"GMJ_DESPRO", "GMJ_TEMPRO"}, {"GA7_DESC", "GA7_TEMPRO"},,, .T.))
   HS_MsgInf(STR0054 + AllTrim(M->GMJ_CODPRO) + STR0043, STR0033, STR0075) //"Procedimento ["###"], nใo encontrado."###"Aten็ใo"###"Valida็๕es do prontuแrio do paciente."
   
  // Valida procedimentos permitidos no setor 
	 ElseIf !(lRet := HS_SeekRet("GM2", "cGcsCodLoc + M->GMJ_CODPRO", 1, .F.,,,,, .T.))
	  HS_MsgInf(STR0054 + AllTrim(M->GMJ_CODPRO) + STR0053 + cGcsCodLoc + "]", STR0033, STR0075) //"Procedimento ["###"], nใo permitido no setor ["###"Aten็ใo"###"Valida็๕es do prontuแrio do paciente."
	 Else //Valida o Procedimento de acordo com a Idade/Sexo)
 	 DbSelectArea("GBH")
	  DbSetORder(1) // GBH_FLIAL + GBH_CODPAC
	  If DBSeek(xFilial("GBH") + M->GMJ_REGGER)
    lRet := HS_VldISPr(M->GMJ_CODPRO, GBH->GBH_DTNASC, GBH->GBH_SEXO) 
   EndIf
	 EndIf
	 
	 IIF(lRet, lRet:=HS_VldM39("M->GMJ_REGGER",.T.) , Nil)
	 
	 If lRet .And. lAgendar
   aAgeGrv    := {}
   aAgeTrfCan := {}
	 Endif
	 
	 cObsProc   := IIF(lRet, GA7->GA7_OBSERV, "") //Observacao do Procedimento
 	cGbjCodEsp := IIF(lRet, GA7->GA7_CODESP, Space(Len(GA7->GA7_CODESP))) //Especialidade do Procedimento 
 	
	// Valida็ใo do codigo do m้dico (CRM) 
	ElseIf cCpoVld == "M->GMJ_CODCRM"                                                     
	
 	// Valida cadastro de m้dicos GBJ
  If     !(lRet := HS_SeekRet("GBJ", "M->GMJ_CODCRM", 1, .F.,,,,, .T.))
   HS_MsgInf("(GBJ) " + STR0055 + AllTrim(M->GMJ_CODCRM) + STR0043, STR0033, STR0075) //"M้dico ["###"], nใo encontrado."###"Aten็ใo"###"Valida็๕es do prontuแrio do paciente."
	                                        	 
	 // Valida cadastro de profissionais SRA
	 ElseIf !(lRet := HS_SeekRet("SRA", "M->GMJ_CODCRM", 11, .F., "GMJ_NOMCRM", "RA_NOME",,, .T.))
	  HS_MsgInf("(SRA) " + STR0055 + AllTrim(M->GMJ_CODCRM) + STR0043, STR0033, STR0075) //"M้dico ["###"], nใo encontrado."###"Aten็ใo"###"Valida็๕es do prontuแrio do paciente."
	 	     
	 // Verifica se o m้dico esta habilitado para agenda cirurgica
	 ElseIf !(lRet := GBJ->GBJ_IDAGEN $ "12") // 1-Agenda Cirurgica 2-Ambas              
 	 HS_MsgInf("(GBJ) " + STR0055 + AllTrim(M->GMJ_CODCRM) + STR0056, STR0033, STR0075) //"M้dico ["###"], nใo permitido na Agenda Cir๚rgica."###"Aten็ใo"###"Valida็๕es do prontuแrio do paciente."
 	 
 	// Valida se a especialidade do m้dico ้ compativel com a especialidade do procedimento
  ElseIf !(lRet := cGbjCodEsp $ (rLstMed := HS_REspMed(M->GMJ_CODCRM)))
   HS_MsgInf("(GBJ) " + STR0057 + rLstMed + "] " + ; //"Especialidade ["
             STR0058 + AllTrim(M->GMJ_CODCRM) + STR0059 + AllTrim(M->GMJ_CODPRO) + "] " + ; //"do m้dico ["###"], nใo ้ permitida para a execu็ใo do procedimento ["
             STR0060 + cGbjCodEsp + "]", STR0033, STR0075) //"da especialidade ["###"Aten็ใo"###"Valida็๕es do prontuแrio do paciente."
	 EndIf
	 
	 cObsProf := IIF(lRet, GBJ->GBJ_OBSERV, "") //Observacao do Profissional 	
	  
	 // No caso de inclusใo da agenda executa fun็ใo de montagem de equipe
	 If lRet .And. lMontaEqp
   FS_EqpMed(M->GMJ_CODCRM)
	 EndIf
	    
	ElseIf cCpoVld == "M->GMJ_USAUTI" .And. !Empty(GMJ->GMJ_CODLOC) .And. M->GMJ_USAUTI = '1'
	 lRet :=	FS_VldDbCl(GMJ->GMJ_CODLOC, 5, .F.)
	 
	ElseIf cCpoVld == "M->GMJ_ORICAN"
	 cGm7OriCan := M->GMJ_ORICAN
	 
	ElseIf cCpoVld == "M->GMJ_USAEQP"
	 If M->GMJ_USAEQP == "1"
// 	 FS_Eqpto(M->GMJ_CODPRO, .T. )
 	Else
// 	 FS_Eqpto(M->GMJ_CODPRO, .F. )
 	EndIf
 ElseIf cCpoVld == "M->GMJ_CODPAT"
  If !(lRet := HS_SeekRet("GAS", "M->GMJ_CODPAT", 1, .F., "GMJ_PATOLO", "GAS_PATOLO"))
   HS_MsgInf(STR0079, STR0033, STR0075) //"Patologia nใo cadastrada."###"Aten็ใo"###"Valida็๕es do prontuแrio do paciente."
  EndIf
  
 ElseIf cCpoVld == "M->GEA_CODPRO" 
  If !(lRet := HS_SeekRet("GA7", "M->GEA_CODPRO", 1, .F., "GEA_DESCPR", "GA7_DESC"))
   HS_MsgInf(STR0054 + AllTrim(M->GEA_CODPRO) + STR0043, STR0033, STR0075) //"Procedimento ["###"], nใo encontrado."###"Aten็ใo"###"Valida็๕es do prontuแrio do paciente."
  Else //Valida o Procedimento de acordo com a Idade/Sexo)
 	 DbSelectArea("GBH")
	  DbSetORder(1) // GBH_FILIAL + GBH_CODPAC
	  If DBSeek(xFilial("GBH") + M->GMJ_REGGER)
    lRet := HS_VldISPr(M->GEA_CODPRO, GBH->GBH_DTNASC, GBH->GBH_SEXO) 
   EndIf
   If lRet .And. M->GMJ_CODPRO == M->GEA_CODPRO
    HS_MsgInf(STR0080, STR0033, STR0075) //"Procedimento especial nใo pode ser igual ao procedimento principal."###"Aten็ใo"###"Valida็๕es do prontuแrio do paciente."
    lRet := .F.
   EndIf
  EndIf

 ElseIf cCpoVld == "M->GET_CODEQP"
  If !(lRet := HS_SeekRet("ST9","M->GET_CODEQP", 1, .F., "GET_DESEQP", "T9_NOME"))
   HS_MsgInf(STR0081, STR0033, STR0082) //"Equipamento nใo encontrado."###"Aten็ใo"###"Valida็ใo de Equipamentos"
  Else                            
   If lRet := FS_VldDisp(cCpoVld) // Valida disponibilidade do equipamento
    HS_SeekRet("GER", "M->GET_CODEQP", 2, .F.,"GET_CODGRP", "GER_CODGRP" )
    HS_SeekRet("GF9", "M->GET_CODGRP", 1, .F.,"GET_DESGRP", "GF9_DESGRP")
    oGetGET:aCols[oGetGET:nAt, nGetDatAge] := IIF(!Empty(M->GMJ_DATAGE), M->GMJ_DATAGE, dDataBase)
    oGetGET:aCols[oGetGET:nAt, nGetDatFin] := IIF(!Empty(M->GMJ_DATAGE), M->GMJ_DATAGE, dDataBase)
    oGetGET:aCols[oGetGET:nAt, nGetHorAge] := HS_TotHoras(M->GMJ_HORAGE, GF9->GF9_TEMPOA, "-")
    oGetGET:aCols[oGetGET:nAt, nGetHoraFi] := HS_TotHoras(cHoraFi, GF9->GF9_TEMPOA)
   EndIf
  EndIf
  
 ElseIf cCpoVld == "M->GET_CODGRP"
  If !(lRet := HS_SeekRet("GF9", "M->GET_CODGRP", 1, .F., "GET_DESGRP", "GF9_DESGRP"))
   HS_MsgInf(STR0083, STR0033, STR0082) //"Grupo de equipamentos nใo encontrado."###"Aten็ใo"###"Valida็ใo de Equipamentos"
  Else
   If (lRet := FS_VldDisp(cCpoVld))
    oGetGET:aCols[oGetGET:nAt, nGetDatAge] := IIF(!Empty(M->GMJ_DATAGE), M->GMJ_DATAGE, dDataBase)
    oGetGET:aCols[oGetGET:nAt, nGetDatFin] := IIF(!Empty(M->GMJ_DATAGE), M->GMJ_DATAGE, dDataBase)
    oGetGET:aCols[oGetGET:nAt, nGetHorAge] := HS_TotHoras(M->GMJ_HORAGE, GF9->GF9_TEMPOA, "-")
    oGetGET:aCols[oGetGET:nAt, nGetHoraFi] := HS_TotHoras(cHoraFi, GF9->GF9_TEMPOA)
   EndIf
  EndIf
 ElseIf cCpoVld == "M->GE9_CODCRM"
  If !(lRet := HS_SeekRet("SRA","M->GE9_CODCRM",11,.f.,"GE9_NOMMED","RA_NOME"))
   HS_MsgInf("(GBJ) " + STR0055 + AllTrim(M->GMJ_CODCRM) + STR0043, STR0033, STR0089) //"M้dico ["###"], nใo encontrado."###"Aten็ใo"###"Valida็๕es da Equipe Medica"
  EndIf                                    
  
 ElseIf cCpoVld == "M->GE9_TIPATM"
  If !(lRet := HS_SeekRet("GMC","M->GE9_TIPATM",1,.F.,"GE9_DESATO","GMC_DESATO"))
   HS_MsgInf("(GMC) " + STR0090 + AllTrim(M->GE9_TIPATM) + STR0091, STR0033, STR0089) //"M้dico ["###"], nใo encontrado."###"Aten็ใo"###"Valida็๕es da Equipe Medica"
  EndIf 
 EndIf 
 
 // Executa montagem de horarios disponiveis levando em considera็ใo a disponibilidade das sala e a disponibilidade dos equepamentos
 If lRet .And. ReadVar() $ "M->GMJ_CODCRM/M->GMJ_CODPLA/M->GMJ_CODPRO/M->GMJ_USAEQP/M->GEA_CODPRO" .And. !Empty(M->GMJ_CODCRM) .And. !Empty(M->GMJ_CODPLA) .And. !Empty(M->GMJ_CODPRO)

  If lAgendar // limpa o que ja estava marcado
   aAgeGrv    := {}
   aAgeTrfCan := {}
	 EndIf
 
  FS_MudaMes(M->GMJ_CODCRM, M->GMJ_CODPLA, M->GMJ_CODPRO)
  
 EndIf
 
Return(lRet)


Static Function FS_DelGET(nOpc)

 Local lRet := .T.
 
 If (nOpc <> 5) // Alterar
  If !Empty(oGetGET:aCols[oGetGET:nAt, nGetCodPro])
   If nOpc == 2
    HS_MsgInf(STR0084, STR0033, STR0082) //"Para excluir equipamentos relacionados a equipamentos salve a reserva e depois use a op็ใo Alterar."###"Aten็ใo"###"Valida็ใo de Equipamentos"
   EndIf
   lRet := .F.
  EndIf
 EndIf
 
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_VldDispบAutor  ณLuiz Pereira S. Jr. บ Data ณ  27/06/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida a disponibilidade de um determinado equipamento.    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cCampo - No caso de chamada atraves de uma validacao de    บฑฑ
ฑฑบ          ณ          campo, indica qual campo fez a chamada            บฑฑ
ฑฑบ          ณ cEqpto - No caso da chamada ser da montagem da getdados de บฑฑ
ฑฑบ          ณ          equipamentos, indica o equipamento a ser validado บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FS_VldDisp(cCampo, cEqpto)

 Local aArea := GetArea()
 Local lRet := .T.
 Local cSql := ""
 
 Default cCampo := ""
 Default cEqpto := ""
  
 cSql := "SELECT GER_CODGRP "
 cSql += "FROM " + RetSqlName("GER") + " " 
 cSql += "WHERE GER_FILIAL = '" + xFilial("GER") + "' AND D_E_L_E_T_ <> '*' AND "
 If cCampo == "M->GET_CODEQP"
  cSql += "GER_CODEQP = '" + M->GET_CODEQP + "' AND "
 ElseIf cCampo == "M->GET_CODGRP"
  cSql += "GER_CODGRP = '" + M->GET_CODGRP + "' AND "
 ElseIf !Empty(cEqpto)
  cSql += "GER_CODEQP = '" + cEqpto + "' AND "
 EndIf
 cSql +=    "GER_CODEQP IN ( "
 cSql +=       "SELECT ST9.T9_CODBEM "
 cSql +=       "FROM " + RetSqlName("ST9") + " ST9 "
 cSql +=       "WHERE ST9.T9_SITBEM = 'A' AND ST9.D_E_L_E_T_ <> '*' AND ST9.T9_FILIAL = '" + xFilial("ST9") + "') AND "
 cSql +=    "GER_CODEQP NOT IN ( "
 cSql +=       "SELECT GER.GER_CODEQP "
 cSql +=       "FROM " + RetSqlName("GER") + " GER "
 cSql +=         "JOIN GFA010 GFA ON GFA.GFA_FILIAL = '" + xFilial("GER") + "' AND GFA.D_E_L_E_T_ <> '*' AND "
 cSql +=                            "GFA.GFA_CODPRO = '" + M->GMJ_CODPRO + "' AND GFA.GFA_CODGRP = GER.GER_CODGRP "
 cSql +=       "WHERE GER.GER_FILIAL = '  ' AND GER.D_E_L_E_T_ <> '*') AND "
 cSql +=    "GER_CODEQP NOT IN (
 cSql +=       "SELECT STJ.TJ_CODBEM "
 cSql +=       "FROM " + RetSqlName("STJ") + " STJ "
 cSql +=       "WHERE STJ.D_E_L_E_T_ <> '*' AND STJ.TJ_FILIAL = '" + xFilial("GER") + "' AND STJ.TJ_SITUACA = 'A' AND "
 cSql +=             "STJ.TJ_TERMINO = 'N' AND STJ.TJ_DTMPINI <= '" + DTOS(oCalSala:dDiaAtu) + "' AND "
 cSql +=             "STJ.TJ_HOMPINI <= '" + M->GMJ_HORAGE + "' AND "
 cSql +=             "STJ.TJ_DTMPFIM >= '" + DTOS(oCalSala:dDiaAtu) + "' AND "
 cSql +=             "STJ.TJ_HOMPFIM >= '" + M->GMJ_HORAGE + "' AND STJ.TJ_TIPOOS = 'B') AND "
 cSql +=    "GER_CODEQP NOT IN (
 cSql +=       "SELECT GET.GET_CODEQP "
 cSql +=       "FROM " + RetSqlName("GET") + " GET "
 cSql +=       "WHERE GET.D_E_L_E_T_ <> '*' AND GET.GET_FILIAL = '" + xFilial("GET") + "' AND "
 cSql +=             "GET.GET_CODAGE <>	'" + M->GMJ_CODAGE + "' AND GET.GET_DATAGE = '" + DTOS(oCalSala:dDiaAtu) + "' AND "
 cSql +=             "GET.GET_HORAGE <= '" + M->GMJ_HORAGE + "' AND GET.GET_HORAFI >= '" + M->GMJ_HORAGE + "' ) "
	
	cSql := ChangeQuery(cSql)
 
 DbUseArea(.T., "TOPCONN", TcGenQry(,, cSql), "TMPDSP", .F., .F.)
 
 DbSelectArea("TMPDSP")
 DbGotop()
 
 If Eof()// Se naum achou o equipamento eh porque naum esta disponivel
  If Empty(cEqpto)
   HS_MsgInf(STR0085, STR0033, STR0082) //"Nใo foi encontrada disponibilidade para o equipamento."###"Aten็ใo"###"Valida็๕es de equipamentos"
  EndIf
  lRet := .F.
 EndIf
 
 DbSelectArea("TMPDSP")
 DbCloseArea()
 
 RestArea(aArea)
 
Return(lRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณFS_EqpMed ณ Autor ณ Jos้ Orfeu            ณ Data ณ 28.09.05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณ Busca equipe medica e inclui na cirurgia                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ M39                                                        ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_EqpMed(cCodCrm)

 Local cSqlEqp  := "", nMedEqp := 0
 Local aArea    := GetArea()      
 Local nUsadGE9	:= Len(oGetGe9:aHeader) + 1
 
 DBSelectArea("GME")
 DbSetOrder(2) // GME_FILIAL + GME_CODCRM
 If DBSeek(xfilial("GME") + cCodCrm)
  
  cSqlEqp := "SELECT GMF.GMF_CODCRM, SRA.RA_NOME, GMF.GMF_CODATO, GMC.GMC_DESATO "
  cSqlEqp += "FROM " + RetSqlName("GMF") + " GMF "
  cSqlEqp += "JOIN " + RetSqlName("SRA") + " SRA ON SRA.RA_FILIAL  = '" + xFilial("SRA") + "' AND SRA.D_E_L_E_T_ <> '*' AND GMF.GMF_CODCRM = SRA.RA_CODIGO  "
		cSqlEqp +=	"JOIN " + RetSqlName("GMC") + " GMC ON GMC.GMC_FILIAL = '" + xFilial("SRA") + "' AND GMC.D_E_L_E_T_ <> '*' AND GMF.GMF_CODATO = GMC.GMC_CODATO "
  cSqlEqp += "WHERE GMF.GMF_FILIAL = '" + xFilial("SRA") + "' AND GMF.D_E_L_E_T_ <> '*' AND GMF.GMF_CODEQP = '" + GME->GME_CODEQP + "'"
  cSqlEqp += "ORDER BY " + SqlOrder(GMF->(IndexKey(1)))
  
  cSqlEqp := ChangeQuery(cSqlEqp)
 
  DbUseArea(.T., "TOPCONN", TcGenQry(,, cSqlEqp), "TMPEQP", .F., .F.)
   
  oGetGe9:aCols := {}
  
  While !Eof()
   nMedEqp++
     
   oGetGe9:AddLine(.F., .F.)
   oGetGe9:lNewLine := .F.    
 
   oGetGe9:aCols[nMedEqp, nGe9Item  ] := StrZero(nMedEqp, Len(GE9->GE9_ITEM))
   oGetGe9:aCols[nMedEqp, nGe9CodCrm] := TMPEQP->GMF_CODCRM
   oGetGe9:aCols[nMedEqp, nGe9NomMed] := TMPEQP->RA_NOME
   oGetGe9:aCols[nMedEqp, nGe9TipAtm] := TMPEQP->GMF_CODATO
   oGetGe9:aCols[nMedEqp, nGe9DesAto] := TMPEQP->GMC_DESATO
   oGetGe9:aCols[nMedEqp, nUsadGE9  ] := .F.
 
   DbSkip()  
  EndDo
  
  oGetGe9:oBrowse:Refresh()
  
  DbSelectArea("TMPEQP")
  DbCloseArea()
 EndIf                           
  
 RestArea(aArea)
 
Return(Nil)


Static Function FS_VldAge()

 Local nQtdInt := 0, nQtdCnt := 0, nColPos := oGetGMJ:oBrowse:nColPos
 Local cHorMax := "", lRet   := .T., aArea := GetArea()
 Local cCodLoc :="", cQuarto := "", dDatAge, cHoraAge :=""
 
 cCodLoc  := SubStr(oGetGMJ:aCols[oGetGMJ:oBrowse:nAt, 1], 1, At("-", oGetGMJ:aCols[oGetGMJ:oBrowse:nAt, 1]) - 1)
 cQuarto  := SubStr(oGetGMJ:aCols[oGetGMJ:oBrowse:nAt, 1], At("-", oGetGMJ:aCols[oGetGMJ:oBrowse:nAt, 1]) + 1, Len(GMJ->GMJ_QUARTO))
 dDatAge  := oCalSala:dDiaAtu
 cHoraAge := oGetGmj:aCols[oGetGMJ:oBrowse:nAt, oGetGMJ:oBrowse:nColPos]                                
 
 If !lRemaneja
  M->GMJ_CODLOC := SubStr(oGetGMJ:aCols[oGetGMJ:oBrowse:nAt, 1], 1, At("-", oGetGMJ:aCols[oGetGMJ:oBrowse:nAt, 1]) - 1)
  M->GMJ_QUARTO := SubStr(oGetGMJ:aCols[oGetGMJ:oBrowse:nAt, 1], At("-", oGetGMJ:aCols[oGetGMJ:oBrowse:nAt, 1]) + 1, Len(GMJ->GMJ_QUARTO))
  M->GMJ_DATAGE := oCalSala:dDiaAtu
  M->GMJ_HORAGE := oGetGmj:aCols[oGetGMJ:oBrowse:nAt, oGetGMJ:oBrowse:nColPos]
 EndIf
   
 DbSelectArea("GMJ")
 DbSetOrder(4) // GMJ_FILIAL + GMJ_FILAGE + GMJ_CODLOC + GMJ_QUARTO + GMJ_DATAGE + GMJ_HORAGE + GMJ_STATUS
 DbSeek(xFilial("GMJ") + M->GMJ_FILAGE + cCodLoc + cQuarto + DTOS(dDatAge) + cHoraAge)

 DbSelectArea("GMD")
 DbSetOrder(1) // GMD_FILIAL + GMD_CODDIS              
 DbSeek(xFilial("GMD") + GMJ->GMJ_CODDIS)

 nQtdInt := HS_HTOM(M->GMJ_TEMPRO) / HS_HTOM(GMD->GMD_INTMAR)

 DbSelectArea("GMJ")

 cHorMax := HS_TotHoras(oGetGmj:aCols[oGetGMJ:oBrowse:nAt, nColPos], M->GMJ_TEMPRO)

 While !Eof() .And. GMJ->GMJ_FILAGE == M->GMJ_FILAGE .And. GMJ->GMJ_CODLOC == cCodLoc .And. GMJ->GMJ_QUARTO == cQuarto .And. ;
                    GMJ->GMJ_DATAGE == dDatAge .And. GMJ->GMJ_HORAGE >= cHoraAge .And. GMJ->GMJ_HORAGE  < cHorMax .And. lRet

  If lRet := GMJ->GMJ_STATUS == "0" .And. oGetGmj:aCols[oGetGMJ:oBrowse:nAt, nColPos] == GMJ->GMJ_HORAGE
   nQtdCnt++
  EndIf 

  nColPos += 2

  DbSkip()
 EndDo

 If !(lRet := nQtdCnt == nQtdInt)
  HS_MsgInf(STR0061 + M->GMJ_TEMPRO + "]", STR0033, STR0076) //"Intervalo insuficiente para agendar uma cirurgia com dura็ใo de ["###"Aten็ใo"###"Busca equipe m้dica e inclui na cirurgia."
 EndIf

 RestArea(aArea)
                                             	
Return(lRet)


Static Function FS_BCodAge(cCodAge)

 Local aArea    := GetArea()         
 Local aRCodAge := {}
 
 DbSelectArea("GMJ")
 DbSetOrder(8) // GMJ_FILIAL + GMJ_SEQAGE + GMJ_CODAGE
 DbSeek(xFilial("GMJ") + cCodAge)
 
 While !Eof() .And. GMJ->GMJ_FILIAL == xFilial("GMJ") .And. GMJ->GMJ_SEQAGE == cCodAge
 
  aAdd(aRCodAge, GMJ->GMJ_CODAGE)
    
  DbSkip()
  
 EndDo

 RestArea(aArea)
 
Return(aRCodAge)


Static Function FS_DispEqp(dData, cHora, cCodPro, cIntMar, cCodLoc)
 Local cSqlEqp := "", cGeaProc := "", cEqptoMed := "", cInSql := "", lRet := .T., aArea := GetArea()
 Local cCodCCu := HS_IniPadr("GCS", 1, cCodLoc, "GCS_CODCCU",, .F.)
 Local cDatHorI := DToS(dData) + cHora
 Local cDatHorF := DToS(dData) + HS_TotHoras(cHora, cIntMar)
 Local nItens   := 0
   
 If GMJ->(FieldPos("GMJ_USAEQP")) > 0 
  If M->GMJ_USAEQP == "0" // Caso nao utiliza equipamentos nao precisa se preocupar com
   RestArea(aArea)        // a disponibilidade do equipamento. 
   Return(.T.)            
  EndIf
 EndIf
 
 cEqptoMed := FS_RetIn(@nItens, oGetGMR:aCols, Len(oGetGMR:aHeader), nGmrCodGrp)
 
 If nItens >1
  cEqptoMed := HS_InSql(cEqptoMed, Len(GMR->GMR_CODGRP))
 ElseIf !Empty(cEqptoMed)
  cEqptoMed :="'" + cEqptoMed +"'"
 EndIf
 
 nItens := 0
 
 cGeaProc  := FS_RetIn(@nItens, oGetGEA:aCols, Len(oGetGEA:aHeader), nGeaCodPro)
 
 If nItens >1
  cGeaProc := HS_InSql(cGeaProc, Len(GFA->GFA_CODPRO))
 ElseIf !Empty(cGeaProc)
  cGeaProc := "'" + cGeaProc + "'"
 EndIf
 
 cCodPro := IIF(!Empty(cGeaProc), cGeaProc + ",", "") + "'" + cCodPro + "'"
     
 cSqlEqp := "SELECT GFA.GFA_CODGRP, COUNT(GER.GER_CODEQP) NQTDGER, COUNT(ST9.T9_CODBEM) NQTDST9, COUNT(GET.GET_CODEQP) NQTDGET, COUNT(STJ.TJ_CODBEM) NQTDSTJ "
 cSqlEqp += "FROM " + RetSqlName("GFA") + " GFA "
 cSqlEqp +=      "JOIN " + RetSqlName("GER") + " GER ON (GER.GER_FILIAL = '" + xFilial("GER") + "' AND GER.D_E_L_E_T_ <> '*' AND GER.GER_CODGRP = GFA.GFA_CODGRP ) "
 cSqlEqp += "LEFT JOIN " + RetSqlName("ST9") + " ST9 ON (ST9.T9_FILIAL = '" + xFilial("ST9") + "' AND ST9.D_E_L_E_T_ <> '*' AND ST9.T9_CODBEM = GER.GER_CODEQP AND ST9.T9_SITBEM <> 'A' "
 If lEqpCCusto
  cSqlEqp +=       "AND ST9.T9_CCUSTO = '" + cCodCCu + "' "
 EndIf
 cSqlEqp +=       ") "
 cSqlEqp += "LEFT JOIN " + RetSqlName("STJ") + " STJ ON (STJ.TJ_FILIAL = '" + xFilial("STJ") + "' AND STJ.D_E_L_E_T_ <> '*' AND STJ.TJ_CODBEM = GER.GER_CODEQP AND STJ.TJ_SITUACA = 'A' AND STJ.TJ_TERMINO = 'N' AND STJ.TJ_TIPOOS = 'B') "
 cSqlEqp +=	"	AND (STJ.TJ_DTMPINI||STJ.TJ_HOMPINI < '" + cDatHorF + "' AND STJ.TJ_DTMPFIM||STJ.TJ_HOMPFIM > '" + cDatHorI + "') "
	cSqlEqp += "LEFT JOIN " + RetSqlName("GET") + " GET ON (GET.GET_FILIAL = '" + xFilial("GET") + "' AND GET.D_E_L_E_T_ <> '*' AND GET.GET_CODGRP = GER.GER_CODGRP AND GET.GET_CODEQP = GER.GER_CODEQP AND GET.GET_CODAGE <>	'" + M->GMJ_CODAGE + "') "
	cSqlEqp +=	"	AND (GET.GET_DATAGE||GET.GET_HORAGE < '" + cDatHorF + "' AND GET.GET_DATFIN||GET.GET_HORAFI > '" + cDatHorI + "') "
 cSqlEqp += "WHERE GFA.GFA_FILIAL = '" + xFilial("GFA") + "' AND GFA.D_E_L_E_T_ <> '*' AND GFA.GFA_CODPRO IN (" + cCodPro + ") "
 If !Empty(AllTrim(cInSql))
  cSqlEqp += " AND GFA.GFA_CODGRP NOT IN (" + cEqptoMed + ") "   //DESCONSIDERA EQUIPAMENTOS DO MEDICO
 EndIf

 cSqlEqp += "GROUP BY GFA.GFA_CODGRP "
 cSqlEqp += "HAVING (COUNT(GER.GER_CODEQP) = COUNT(ST9.T9_CODBEM)) OR (COUNT(GER.GER_CODEQP) = (COUNT(STJ.TJ_CODBEM) + COUNT(GET.GET_CODEQP))) "

	cSqlEqp := ChangeQuery(cSqlEqp)

 DbUseArea(.T., "TOPCONN", TcGenQry(,, cSqlEqp), "TMPEQP", .F., .F.)

 DbSelectArea("TMPEQP")

 lRet := Eof() // Caso nao encontre registro o horแrio esta liberado para os equipamentos do procedimento.

 DbCloseArea()

 RestArea(aArea)
 
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_RetIn  บAutor  ณLuiz Pereira S. Jr. บ Data ณ  20/06/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna todos os itens de alguma coluna de um aCols em uma  บฑฑ
ฑฑบ          ณstring que sera usada com o "IN" de uma consulta.           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ nContItens - Retorna a quantidade de itens do aCols        บฑฑ
ฑฑบ          ณ aCols - Vetor aCols que sera verificado                    บฑฑ
ฑฑบ          ณ nHeader - Numero de Colunas no aHeader                     บฑฑ
ฑฑบ          ณ nPos - Coluna que sera verificada pela rotina              บฑฑ
ฑฑบ          ณ nAt - Linha em que se encontra o foco                      บฑฑ
ฑฑบ          ณ cChamada - Indica de onde a rotina foi chamada             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FS_RetIn(nContItens, aCols, nHeader, nPos, nAt, cChamada)

 Local nFor := 0
 Local cItens     := ""
 
 Default cChamada := ""
 Default nAt      := 0
 
 nContItens := 0
 
 If !Empty(aCols[1, nPos])
 
  For nFor := 1 To Len(aCols)
   If !aCols[nFor, nHeader + 1]
    If !Empty(cItens)
     cItens += "/"
    EndIf
    If nAt == nFor .And. AllTrim(cChamada) == "Vld"
     cItens += &(ReadVar())
    Else
     cItens += aCols[nFor, nPos]
    EndIf
    nContItens++
   EndIf
  Next
  
 EndIf

Return(cItens)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_BEqpAgeบAutor  ณLuiz Pereira S. Jr. บ Data ณ  27/06/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a montagem da getdados de equipamentos e validacao de   บฑฑ
ฑฑบ          ณdisponibilidade dos equipamentos                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ lOk - Indica se a rotina foi chamada do botao OK           บฑฑ
ฑฑบ          ณ lValid - Indica se a rotina foi chama                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function HS_BEqpAge(cChamada)

 Local cSqlEqp  := "", lRet := .T., nQtdEqp := 0, nEqpAge := 0, aArea := GetArea()
 Local cCodCCu  := HS_IniPadr("GCS", 1, M->GMJ_CODLOC, "GCS_CODCCU",, .F.)
 Local cDatHorI := DToS(M->GMJ_DATAGE) + M->GMJ_HORAGE
 Local cHoraFi  := HS_TotHoras(M->GMJ_HORAGE, M->GMJ_TEMPRO)
 Local cDatHorF := DToS(M->GMJ_DATAGE) + cHoraFi
 Local nUsadGET := Len(oGetGET:aHeader) + 1
 Local nItens   := 0, cEqptoMed := "", cGeaProc := "", cCodPro := ""
 Local nFor     := 0, nContEqp  := 0
 Local aGetAux  := {}, aGetDef  := 0

 Default cChamada := ""

 If Empty(aAgeGrv)
  If Alltrim(cChamada) == "Ok"
   HS_MsgInf(STR0078, STR0033, STR0001) // "Escolha o horแrio para agendamento."###"Aten็ใo"###"Agenda Cir๚gica"
   Return(.F.) 
  ElseIf Alltrim(cChamada) == "Vld"
   Return(.T.) 
  EndIf
  Return(.F.)
 EndIf

 If GMJ->(FieldPos("GMJ_USAEQP")) > 0
  If M->GMJ_USAEQP == "0" // Caso nao utiliza equipamentos nao precisa se preocupar com
   RestArea(aArea)        // a disponibilidade do equipamento. 
   Return(.T.)            
  EndIf
 EndIf

 cEqptoMed := FS_RetIn(@nItens, oGetGMR:aCols, Len(oGetGMR:aHeader), nGmrCodGrp, oGetGMR:nAt, cChamada)
 
 If nItens >1
  cEqptoMed := HS_InSql(cEqptoMed, Len(GMR->GMR_CODGRP))
 ElseIf !Empty(cEqptoMed)
  cEqptoMed := "'" + cEqptoMed + "'"
 EndIf
 
 nItens   := 0
 
 cGeaProc := FS_RetIn(@nItens, oGetGEA:aCols, Len(oGetGEA:aHeader), nGeaCodPro, oGetGMR:nAt, cChamada)
 
 If nItens > 1
  cGeaProc := HS_InSql(cGeaProc, Len(GFA->GFA_CODPRO))
 ElseIf !Empty(cGeaProc)
  cGeaProc := "'" + cGeaProc + "'"
 EndIf
 
 cCodPro := IIF(!Empty(cGeaProc), cGeaProc + ",", "") + "'" + M->GMJ_CODPRO + "'"

 // Verifica quantos equipamentos o procedimento precisa para ser executado.
 cSqlEqp := "SELECT COUNT(*) NQTDEQP FROM " + RetSqlName("GFA") + " WHERE GFA_FILIAL = '" + xFilial("GFA") + "' AND D_E_L_E_T_ <> '*' AND GFA_CODPRO IN (" + cCodPro + ") AND GFA_CODGRP <> '" + Space(Len(GFA->GFA_CODGRP)) + "'"
 If !Empty(AllTrim(cEqptoMed))
  cSqlEqp += " AND GFA_CODGRP NOT IN (" + cEqptoMed + ") " // DESCONSIDERA EQUIPAMENTOS DO MEDICO
 EndIf

 cSqlEqp := ChangeQuery(cSqlEqp)

 DbUseArea(.T., "TOPCONN", TcGenQry(,, cSqlEqp), "TMPEQP", .F., .F.)

 nQtdEqp := TMPEQP->NQTDEQP

 DbCloseArea()

 // Procura equipamentos disponiveis
 cSqlEqp := "SELECT GFA.GFA_CODGRP, GFA.GFA_CODPRO, MIN(GF9.GF9_TEMPOA) GF9_TEMPOA, MIN(GER.GER_CODEQP) GER_CODEQP "
 cSqlEqp += "FROM " + RetSqlName("GFA") + " GFA "
 cSqlEqp += "JOIN " + RetSqlName("GF9") + " GF9 ON GF9.GF9_FILIAL = '" + xFilial("GF9") + "' AND GF9.D_E_L_E_T_ <> '*' AND GF9.GF9_CODGRP = GFA.GFA_CODGRP "
 cSqlEqp += "JOIN " + RetSqlName("GER") + " GER ON GER.GER_FILIAL = '" + xFilial("GER") + "' AND GER.D_E_L_E_T_ <> '*' AND GER.GER_CODGRP = GFA.GFA_CODGRP "
 cSqlEqp += "JOIN " + RetSqlName("ST9") + " ST9 ON ST9.T9_FILIAL = '" + xFilial("ST9") + "' AND ST9.D_E_L_E_T_ <> '*' AND ST9.T9_CODBEM = GER.GER_CODEQP AND ST9.T9_SITBEM = 'A' "
 If lEqpCCusto
  cSqlEqp +=       "AND ST9.T9_CCUSTO = '" + cCodCCu + "' "
 EndIf
 cSqlEqp += "WHERE GFA.GFA_FILIAL = '" + xFilial("GFA") + "' AND GFA.D_E_L_E_T_ <> '*' AND GFA.GFA_CODPRO IN (" + cCodPro + ") "
 If !Empty(AllTrim(cEqptoMed))
	 cSqlEqp += " AND GFA.GFA_CODGRP NOT IN (" + cEqptoMed + ") " // DESCONSIDERA EQUIPAMENTO DO MEDICO
	EndIf
	cSqlEqp += " AND GER.GER_CODEQP NOT IN (SELECT GET.GET_CODEQP FROM " + RetSqlName("GET") + " GET "
	cSqlEqp +=                             "WHERE GET.GET_FILIAL = '" + xFilial("GET") + "' AND GET.D_E_L_E_T_ <> '*' AND "
	cSqlEqp +=                             "GET.GET_CODGRP = GER.GER_CODGRP AND GET.GET_CODEQP = GER.GER_CODEQP AND GET.GET_CODAGE <>	'" + M->GMJ_CODAGE + "' AND "
	cSqlEqp +=	                            "(GET.GET_DATAGE||GET.GET_HORAGE < '" + cDatHorF + "' AND GET.GET_DATFIN||GET.GET_HORAFI > '" + cDatHorI + "')) "
 cSqlEqp += " AND GER.GER_CODEQP NOT IN (SELECT STJ.TJ_CODBEM FROM " + RetSqlName("STJ") + " STJ "
 cSqlEqp +=                             "WHERE STJ.TJ_FILIAL = '" + xFilial("STJ") + "' AND STJ.D_E_L_E_T_ <> '*' AND STJ.TJ_CODBEM = GER.GER_CODEQP AND "
	cSqlEqp +=                             "STJ.TJ_SITUACA = 'A' AND STJ.TJ_TERMINO = 'N' AND STJ.TJ_TIPOOS = 'B' AND "
	cSqlEqp +=	                            "(STJ.TJ_DTMPINI||STJ.TJ_HOMPINI < '" + cDatHorF + "' AND STJ.TJ_DTMPFIM||STJ.TJ_HOMPFIM > '" + cDatHorI + "')) "
	cSqlEqp += "GROUP BY GFA.GFA_CODGRP, GFA.GFA_CODPRO "
	cSqlEqp += "ORDER BY GFA.GFA_CODPRO

	cSqlEqp := ChangeQuery(cSqlEqp)

 DbUseArea(.T., "TOPCONN", TcGenQry(,, cSqlEqp), "TMPEQP", .F., .F.)
 
 aGetAux := {} //Array que guardara os equipamentos inseridos manualmente
                    
 For nFor := 1 To Len(oGetGET:aCols)
  If Empty(oGetGET:aCols[nFor, nGetCodPro]) .And.; // Procedimento estah em branco
    !Empty(oGetGET:aCols[nFor, nGetCodEqp]) .And.; // Codigo do equipamento preenchido
    !oGetGET:aCols[nFor, nUsadGET]            //  Linha nao esta deletada
 
   aAdd(aGetAux, oGetGET:aCols[nFor])
   aGetAux[Len(aGetAux), nGetIteAge] := StrZero(Len(aGetAux), Len(GET->GET_ITEAGE))
  EndIf
 Next
 
 oGetGET:aCols := {}
 aGetDef       := {} // Vetor que guardara equipamentos inseridos manualmente e que estao disponiveis
 
 //Verificar disponibilidade dos equipamentos inseridos manualmente
 For nFor := 1 To Len(aGetAux)
  If FS_VldDisp("", aGetAux[nFor, nGetCodEqp])
   aAdd(aGetDef, aGetAux[nFor])
   aGetDef[Len(aGetDef), nGetIteAge] := StrZero(Len(aGetDef), Len(GET->GET_ITEAGE))
  EndIf
 Next
            
 oGetGET:aCols := aClone(aGetDef)
 nEqpAge       := Len(oGetGET:aCols)
 
 DbSelectArea("TMPEQP")
 
 If Eof()
  oGetGET:AddLine(.F., .F.)
  oGetGET:lNewLine := .F.
 EndIf
 
 nContEqp := 0 
 
 While !Eof()                               
  
  nEqpAge++
  nContEqp++
  
  oGetGET:AddLine(.F., .F.)
  oGetGET:lNewLine := .F.    

  oGetGET:aCols[nEqpAge, nGetIteAge] := StrZero(nEqpAge, Len(GET->GET_ITEAGE))
  ogetGET:aCols[nEqpAge, nGetCodPro] := TMPEQP->GFA_CODPRO
  oGetGET:aCols[nEqpAge, nGetCodGrp] := TMPEQP->GFA_CODGRP
  oGetGET:aCols[nEqpAge, nGetDesGrp] := HS_IniPadr("GF9", 1, TMPEQP->GFA_CODGRP, "GF9_DESGRP",, .F.)
  oGetGET:aCols[nEqpAge, nGetCodEqp] := TMPEQP->GER_CODEQP
  oGetGET:aCols[nEqpAge, nGetDesEqp] := HS_IniPadr("ST9", 1, TMPEQP->GER_CODEQP, "T9_NOME",, .F.)
  oGetGET:aCols[nEqpAge, nGetDatAge] := M->GMJ_DATAGE
  oGetGET:aCols[nEqpAge, nGetHorAge] := HS_TotHoras(M->GMJ_HORAGE, TMPEQP->GF9_TEMPOA, "-")
  oGetGET:aCols[nEqpAge, nGetDatFin] := M->GMJ_DATAGE
  oGetGET:aCols[nEqpAge, nGetHoraFi] := HS_TotHoras(cHoraFi, TMPEQP->GF9_TEMPOA)
  oGetGET:aCols[nEqpAge, nUsadGET  ] := .F.

  DbSkip()
 EndDo        

 oGetGet:oBrowse:Refresh()

 If !(lRet := (nQtdEqp == nContEqp .And. Len(aGetAux) == Len(aGetDef)))
  HS_MsgInf(STR0062, STR0033, STR0076) //"Nใo foi encontrada disponibilidade para todos os equipamentos necessแrios para execu็ใo da cirurgia."###"Aten็ใo"###"Busca equipe m้dica e inclui na cirurgia."
 EndIf

 DbCloseArea()

 RestArea(aArea)
 
Return(lRet)


//Faz validacoes para aprovar ou nao o duplo clique no horario....
Static Function FS_VldDbCl(cTmpCodLoc, nOpcM39, lVldTemp) // lVldTemp - Se utilizara validacao do tempo da cirurgia

 Local lRet:=.T.
 Local cSql:= "", cQry := ""
 Local nCirSemana := 0
 Local aArea := GetArea()
 
 Default lVldTemp := .T.
 
 cSql := "SELECT GMJ.GMJ_DATAGE , COUNT(*) NDIASEMANA "
 cSql += "FROM " + RetSqlName("GMJ") + " GMJ "
 cSql += "WHERE GMJ.GMJ_FILIAL = '" + xFilial("GMJ") + "' AND GMJ.D_E_L_E_T_ <> '*' AND GMJ.GMJ_DATAGE = '" + Dtos(oCalSala:dDiaAtu) + "' AND "
 cSql += "GMJ.GMJ_STATUS IN ('1','3') AND GMJ.GMJ_CODLOC = '" + cTmpCodLoc + "' AND GMJ_CODAGE = GMJ_SEQAGE "
 cQry := cSql + "AND GMJ.GMJ_USAUTI = '1' AND GMJ_CODAGE <> '" + M->GMJ_CODAGE + "' "
 cQry += "GROUP BY GMJ.GMJ_DATAGE"
 cSql += "GROUP BY GMJ.GMJ_DATAGE"
 
 If nOpcM39 == 2 .Or. (nOpcM39 == 4 .And. GMJ->GMJ_DATAGE <> oCalSala:dDiaAtu)
  lRet:=HS_VldM39("M->GMJ_REGGER", .T.)
 EndIf
 If Empty(M->GMJ_TEMPRO) .And. lRet .And. !lRemaneja .And. lVldTemp
  HS_MsgInf(STR0063, STR0033, STR0001)  //"Por favor preencha o campo 'Dura็ใo'"###"Aten็ใo"###"Agenda Cir๚rgica"
  lRet := .F.
                                         // SE FOR TRANSFERENCIA PARA DATA DIFERENTE DA ATUAL....
 ElseIf ((!(StrZero(nOpcM39, 2) $ "03/04/05") .And. !lRemaneja ) .Or. (nOpcM39 == 4 .And. GMJ->GMJ_DATAGE <> oCalSala:dDiaAtu);
                                                                   .Or. ( lRemaneja   .And. M->GMJ_DATAGE <> oCalSala:dDiaAtu));
                                                                   .And. lRet
  cSql := ChangeQuery(cSql)  
  DbUseArea(.T., "TOPCONN", TcGenQry(,, cSql), "TMPQTD", .F., .F.)

  //valida numero de agendas na data - dia da semana GMN_NUMCIR 
  If (nCirSemana := HS_IniPadr("GMN" , 1 , cTmpCodLoc + AllTrim(Str(DOW(oCalSala:dDiaAtu))) , "GMN_NUMCIR" ,  ,  .F.)) > 0 ;
     .And. TMPQTD->(!Eof()) .And. (TMPQTD->NDIASEMANA >= nCirSemana)
   HS_MsgInf(STR0064 + cTmpCodLoc + "]", STR0033, STR0001) //"O n๚mero de agendamentos por dia da semana foi excedido para o setor ["###"Aten็ใo"###"Agenda Cir๚gica"
   lRet := .F.
  EndIf      
  TMPQTD->(DbCloseArea())
 EndIf
 
 If lRet
  cQry := ChangeQuery(cQry)
  DbUseArea(.T., "TOPCONN", TcGenQry(,, cQry), "TMPUTI", .F., .F.)
  // abaixo compara se a quantidade de UTI's agendadas e maior do que o permitido para o setor...  
  If M->GMJ_USAUTI == '1' .And. TMPUTI->(!Eof()) .And. (TMPUTI->NDIASEMANA >= HS_IniPadr("GCS" , 1 , cTmpCodLoc , "GCS_NUMUTI" ,  ,  .F.));
     .And. lRet
   HS_MsgInf(STR0065 + cTmpCodLoc + "]", STR0033, STR0001) //"O n๚mero de agendamentos UTI por dia foi excedido para o setor ["###"Aten็ใo"###"Agenda Cir๚gica"
   lRet:=.F.
  EndIf 
  TMPUTI->(DbCloseArea())
 EndIf
 
 If !lRet .And. lRemaneja
  oGetTrab:aCols:={}
  oGetTrab:oBrowse:Refresh()
 EndIf
 
 RestArea(aArea)

Return(lRet)                


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_MontEstบAutor  ณLuiz Pereira S. Jr. บ Data ณ  31/03/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo utilizada para montar a getdados que mostra as est   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FS_MontEst(aCols, aHeader)   
 
 Local aArea  := GetArea()
 Local cSql   := ""
 Local nUsado := 0, nSetor := 0, nAgendado := 0, nCancelado := 0 , nPos := 0
 Local aAux   := {}, nFor := 0
 
 If oCalSala:dDiaAtu < dDataBase
  oCalSala:dDiaAtu := dDataBase
 EndIf

 oCalSala:Refresh()
  
 aCols   := {}
 aHeader := {}
	           
	nUsado := 0
	Aadd(aHeader, {"Setor", "cSetor" , "@!", 23, 0, ".F." ,"" ,"C", "xxx", "V","" , ""})
	nSetor := nUsado++  
 
 Aadd(aHeader, { "Agendado","cAgenda" , "", 6, 0, ".F." ,"" ,"N", "xxx", "V","" , "" } )
	nAgendado := nUsado++
	
	Aadd(aHeader, {"Cancelado","cCancela", "", 6, 0,".F.",""	, "N", "xxx", "V" ,"" , ""})
	nCancelado := nUsado++
	
	cSql:= "SELECT GMJ.GMJ_CODLOC, GCS.GCS_NOMLOC, COUNT(*) SOMA "
 cSql+= "FROM " + RetSqlName("GMJ") + " GMJ "
 cSql+= "LEFT JOIN " + RetSqlName("GCS") + " GCS ON GCS.GCS_FILIAL = '" + xFilial("GCS") + "' "
 cSql+=                                 "AND GCS.D_E_L_E_T_ <> '*' AND GCS.GCS_CODLOC = GMJ.GMJ_CODLOC "
 cSql+= "WHERE GMJ.GMJ_FILIAL = '" + xFilial("GMJ") + " ' AND GMJ.D_E_L_E_T_ <> '*' AND "
 cSql+=       "GMJ.GMJ_DATAGE = '" + DTOS(oCalSala:dDiaAtu) + "' AND GMJ.GMJ_STATUS = '1' AND GMJ.GMJ_SEQAGE = GMJ.GMJ_CODAGE "
 cSql+= "GROUP BY GMJ.GMJ_CODLOC, GCS.GCS_NOMLOC"
 
 cSql :=  ChangeQuery(cSql)

 TCQUERY cSql NEW ALIAS "QRY"
 DbSelectArea("QRY")
 DbGoTop()
 
 While !Eof()
  AADD(aAux, {QRY->GMJ_CODLOC, QRY->GCS_NOMLOC, QRY->SOMA, 0, })
  DbSkip()
 EndDo
 
 DbSelectArea("QRY")
 DbCloseArea()
 
 cSql := "SELECT GML.GML_CODLOC, GCS.GCS_NOMLOC, COUNT(*) SOMA"
 cSql += "FROM " + RetSqlName("GML") + " GML "
 cSql += "LEFT JOIN " + RetSqlName("GCS") + " GCS ON GCS.GCS_FILIAL = '" + xFilial("GCS") + "' AND GCS.D_E_L_E_T_ <> '*'  AND GCS.GCS_CODLOC = GML.GML_CODLOC "
 cSql += "WHERE GML.GML_FILIAL = '" + xFilial("GML") + "' AND GML.D_E_L_E_T_ <> '*' AND GML.GML_DATAGE ='" + DTOS(oCalSala:dDiaAtu) + "' AND GML.GML_SEQAGE = GML.GML_CODAGE "
 cSql += "GROUP BY GML.GML_CODLOC, GCS.GCS_NOMLOC "
 
 cSql :=  ChangeQuery(cSql)

 TCQUERY cSql NEW ALIAS "QRY"
 DbSelectArea("QRY")
 DbGoTop()   
 
 While !Eof()
  nPos := aScan(aAux, { |x| x[1]== QRY->GML_CODLOC})
  If nPos == 0
   AADD(aAux, {QRY->GML_CODLOC, QRY->GCS_NOMLOC, 0, QRY->SOMA, })
  Else
   aAux[nPos, 4] := QRY->SOMA
  EndIf
  
  DbSkip()
 EndDo

 DbSelectArea("QRY")
 DbCloseArea()
 
 For nFor := 1 To Len(aAux)
  aAdd(aCols, {aAux[nFor, 1] + "-" + aAux[nFor, 2], aAux[nFor, 3], aAux[nFor, 4],.F.}) 
 Next
 
 RestArea(aArea)
 
Return(Nil)


/********************************************************************************************************/
Function HS_VlM39Co(cCpoVld)

 Local lRet := .T.
 
 Default cCpoVld := ReadVar()

 If cCpoVld == "MV_PAR07" .And. !Empty(MV_PAR07) // CRM do medico
  lRet := ExistCpo("GBJ", MV_PAR07, 1)
 ElseIf cCpoVld == "MV_PAR08" .And. !Empty(MV_PAR08) // Do Paciente
  lRet := ExistCpo("GBH", MV_PAR08, 1)
 ElseIf cCpoVld == "MV_PAR09" .And. !Empty(MV_PAR09) // Ate Paciente
  lRet := ExistCpo("GBH", MV_PAR09, 1)
 ElseIf cCpoVld == "MV_PAR10" .And. !Empty(MV_PAR10) // Codigo do Procedimento
  lRet := ExistCpo("GA7", MV_PAR10, 1)
 ElseIf cCpoVld == "MV_PAR11" .And. !Empty(MV_PAR11)// Codigo do Plano
  lRet := ExistCpo("GCM", MV_PAR11, 2)
 ElseIf cCpoVld == "MV_PAR12" .And. !Empty(MV_PAR12)  // Codigo do Usuario
  If !Empty(MV_PAR12)
   PswOrder(2)  // Nome do usuario (tam=15)
   If !PswSeek(MV_PAR12, .T.)
    HS_MsgInf(STR0074 + MV_PAR11 + STR0066 , STR0033, STR0001) //"Usuแrio "###" nใo encontrado."###"Aten็ใo"###"Agenda Cir๚gica"
    lRet := .F.
   Else
		  lRet := .T.
	  EndIf		 
	 Else
		 lRet := .T.
	 EndIf		
 EndIf 
 
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_IniPrInบAutor  ณLuiz Pereira S. Jr. บ Data ณ  22/02/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณChamada para a funcao de cadastro de pacientes.             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ HSPAHM39  - Agenda Cirurgica                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function  FS_IniPrIn()

 Local aArea := GetArea()
 
 cAgdNomPac := M->GMJ_NOMPAC 
 cAgdTelPac := M->GMJ_TELPAC
 DbSelectArea("GBH")
 If !Empty(M->GMJ_REGGER)
  DbSetOrder(1) //GBH_FILIAL + GBH_CODPAC
  If DbSeek(xFilial("GBH") + M->GMJ_REGGER)
   HS_A58("GBH", GBH->(Recno()), 4) // 4 - Alteracao
  EndIf
 Else
  Inclui := .T.
  Altera := .F.
  HS_A58("GBH", 0, 3) // 3 - Inclusao
  Altera := .T.
  Inclui := .F.
 EndIf

 If Type("cAgdNomPac") <> "U"
  M->GMJ_NOMPAC := cAgdNomPac
 EndIf

 If Type("cAgdTelPac") <> "U"
  M->GMJ_TELPAC := cAgdTelPac
 EndIf

 If Type("cAgdRegGer") <> "U"
  M->GMJ_REGGER := cAgdRegGer
 EndIf

 If Type("cAgdCodPla") <> "U"
  M->GMJ_CODPLA := cAgdCodPla
  M->GMJ_DESPLA := HS_IniPadr("GCM", 2, M->GMJ_CODPLA, "GCM_DESPLA",, .F.)
 EndIf
  
 If Type("cAgdMatric") <> "U"
  M->GMJ_MATRIC := cAgdMatric
 EndIf
 
 RestArea(aArea)
 
Return()


Function HS_EXTM39(cAliasM39, nRegM39, nOpcM39)

 HS_EXTM24C(GMJ->GMJ_REGGER, "P", nOpcM39)

Return(Nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_PesqEqpบAutor  ณLuiz Pereira S. Jr. บ Data ณ  03/05/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณDisponibiliza a opcao de pesquisa de equipamentos na reser- บฑฑ
ฑฑบ          ณva cirurgica.                                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function HS_PesqEqp()

 Local oDlg     := Nil
 Local nPosIni  := 11
 Local aSize    := {}, aObjects  := {}, aInfo  :={}, aPobjs :={}
 Local aHGMJ    := {}, aCGMJ     := {}, nUGMJ  := 0
 Local cSetorDe := "", cSetorAte := "", dDataDe := CTOD("  /  /  "), dDataAte := CTOD("  /  /  ")
 Local cEqpDe   := "", cEqpAte   := "", cGrpDe  := "", cGrpAte := ""
 Local cOrderBy := "", cGroupBy  := "", cLstCpo := ""
 Local cPerg    := "HSM39E" 
 Local oGetGMJ 

 cGcsTipLoc := "4"
 If !Pergunte(cPerg, .T.)
  cGcsTipLoc := "6"
  Return()
 EndIf
 cGcsTipLoc := "6"
 
 cSetorDe  := MV_PAR01
 cSetorAte := MV_PAR02
 dDataDe   := MV_PAR03 
 dDataAte  := MV_PAR04
 cEqpDe    := MV_PAR05
 cEqpAte   := MV_PAR06
 cGrpDe    := MV_PAR07
 cGrpAte   := MV_PAR08

 aSize := MsAdvSize(.T.)
 aObjects := {}	                           
 
 AAdd(aObjects, { 100, 100, .T., .T. })	
 
 aInfo  := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
 aPObjs := MsObjSize(aInfo, aObjects, .T.)
 
 cLstCpo  := "GMJ_FILAGE/GMJ_QUARTO/GMJ_DATAGE/GMJ_HORAGE/GMJ_HORAFI/GMJ_REGGER/GMJ_MATRIC/GMJ_NOMPAC/GMJ_CODPRO" + ;
            "/GMJ_DESPRO/GMJ_CODCRM/GMJ_NOMCRM/GMJ_CODPLA/GMJ_DESPLA/GMJ_DATCAD/GMJ_HORCAD/GMJ_CODUSU/GMJ_QUARTO"
 
 cCond  := " GMJ->GMJ_STATUS == '1' AND GMJ->GMJ_SEQAGE == GMJ->GMJ_CODAGE "
 IF !Empty(MV_PAR03) .Or. !Empty(MV_PAR04)
  cCond += " AND GMJ->GMJ_DATAGE >= '" + DTOS(MV_PAR03) + "' AND GMJ->GMJ_DATAGE <= '" + DTOS(MV_PAR04) + "' "
 EndIf
 
 IF !Empty(MV_PAR01) .Or. !Empty(MV_PAR02)
  cCond += " AND GMJ->GMJ_CODLOC >= '" + MV_PAR01 + "' AND GMJ->GMJ_CODLOC <= '" + MV_PAR02 + "' "
 EndIf
 
 aJoin :=  {{     " JOIN " + RetSqlName("GET") + " GET ", " " , "GET.GET_FILIAL = '" + xFilial("GET") + "' AND GET.D_E_L_E_T_ <> '*' AND GET.GET_CODAGE = GMJ.GMJ_CODAGE AND GET.GET_CODGRP BETWEEN '" + cGrpDe + "' AND '" + cGrpAte + "' ", " "}} 
 aAdd(aJoin,{" LEFT JOIN " + RetSqlName("GF9") + " GF9 ", " " , "GF9.GF9_FILIAL = '" + xFilial("GF9") + "' AND GF9.D_E_L_E_T_ <> '*' AND GF9.GF9_CODGRP = GET.GET_CODGRP ", " "})
 aAdd(aJoin,{     " JOIN " + RetSqlName("GER") + " GER ", " " , "GER.GER_FILIAL = '" + xFilial("GER") + "' AND GER.D_E_L_E_T_ <> '*' AND GER.GER_CODGRP = GF9.GF9_CODGRP AND GER.GER_CODEQP BETWEEN '" + cEqpDe + "' AND '" + cEqpAte + "' ", " "})
 aAdd(aJoin,{" LEFT JOIN " + RetSqlName("ST9") + " ST9 ", " " ,  "ST9.T9_FILIAL = '" + xFilial("ST9") + "' AND ST9.D_E_L_E_T_ <> '*' AND ST9.T9_CODBEM = GER.GER_CODEQP ", " "})

 aAdd(aJoin,{" LEFT JOIN " + RetSqlName("GCM") + " GCM ", "GCM.GCM_DESPLA" , "GCM.GCM_FILIAL = '" + xFilial("GCM") + "' AND GCM.D_E_L_E_T_ <> '*' AND GCM.GCM_CODPLA = GMJ.GMJ_CODPLA ", "GMJ_DESPLA"})
 aAdd(aJoin,{" LEFT JOIN " + RetSqlName("GA7") + " GA7 ", "GA7.GA7_DESC"   , "GA7.GA7_FILIAL = '" + xFilial("GA7") + "' AND GA7.D_E_L_E_T_ <> '*' AND GA7.GA7_CODPRO = GMJ.GMJ_CODPRO ", "GMJ_DESPRO"})
 aAdd(aJoin,{" LEFT JOIN " + RetSqlName("SRA") + " SRA ", "SRA.RA_NOME"    , "SRA.RA_FILIAL  = '" + xFilial("SRA") + "' AND SRA.D_E_L_E_T_ <> '*' AND SRA.RA_CODIGO  = GMJ.GMJ_CODCRM ", "GMJ_NOMCRM"})
 aAdd(aJoin,{" LEFT JOIN " + RetSqlName("GMD") + " GMD ", "GMD.GMD_DESDIS" , "GMD.GMD_FILIAL = '" + xFilial("GMD") + "' AND GMD.D_E_L_E_T_ <> '*' AND GMD.GMD_CODDIS = GMJ.GMJ_CODDIS ", "GMJ_DESDIS"})
 
 cOrderBy  := "GMJ.GMJ_DATAGE, GMJ.GMJ_HORAGE"
 
 cGroupBy  := "GMJ.GMJ_FILAGE, GMJ.GMJ_QUARTO, GMJ.GMJ_DATAGE, GMJ.GMJ_HORAGE, GET.GET_HORAFI, GMJ.GMJ_REGGER, GMJ.GMJ_MATRIC, GMJ.GMJ_NOMPAC, GMJ.GMJ_CODPRO, " + ;
              "GMJ.GMJ_CODCRM, GMJ.GMJ_CODPLA, GMJ.GMJ_DATCAD, GMJ.GMJ_HORCAD, GMJ.GMJ_CODUSU, GMJ.GMJ_QUARTO"
              
 cCpoGrpBy := "GMJ.GMJ_FILAGE, GMJ.GMJ_QUARTO, GMJ.GMJ_DATAGE, GMJ.GMJ_HORAGE, GET.GET_HORAFI GMJ_HORAFI, GMJ.GMJ_REGGER, GMJ.GMJ_MATRIC, GMJ.GMJ_NOMPAC, GMJ.GMJ_CODPRO, " + ;
              "GMJ.GMJ_CODCRM, GMJ.GMJ_CODPLA, GMJ.GMJ_DATCAD, GMJ.GMJ_HORCAD, GMJ.GMJ_CODUSU, GMJ.GMJ_QUARTO, MAX(GCM.GCM_DESPLA) GMJ_DESPLA, MAX(GA7.GA7_DESC) GMJ_DESPRO, MAX(SRA.RA_NOME) GMJ_NOMCRM, MAX(GMD.GMD_DESDIS) GMJ_DESDIS"
 
 HS_BDados("GMJ", @aHGMJ, @aCGMJ, @nUGMJ, 1,, cCond,,, cLstCpo,,,,,,.T.,,, .T.,cCpoGrpBy,cGroupBy,, aJoin,, cOrderBy)
 
 DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0019) From aSize[7], 000 To aSize[6], aSize[5] Of GetWndDefault() PIXEL // "&Equipamentos"
  
  oGetGMJ := MsNewGetDados():New(aPobjs[1, 1], aPobjs[1, 2], aPobjs[1, 3], aPobjs[1, 4], 0,,,,,,,,,, oDlg, aHGMJ, aCGMJ)
  oGetGMJ:oBrowse:Align := CONTROL_ALIGN_BOTTOM
  
 ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg, {||oDlg:End()}, {||oDlg:End()})
 
Return(.F.)


Static Function FS_IniObs()
                
 If !lRemaneja .And. !lAgendar
  cObsPlano := HS_IniPadr("GA9",1, M->GMJ_CODCON, "GA9_OBSERV") 
  cObsProc  := HS_IniPadr("GA7",1, M->GMJ_CODPRO, "GA7_OBSERV")
  cObsProf  := HS_IniPadr("GBJ",1, M->GMJ_CODCRM, "GBJ_OBSERV")
  
  oObsPlano:Refresh()
  oObsProc:Refresh()
  oObsProf:Refresh()
 EndIf

Return()     


// Valida se o usuario escolheu um novo horario de agendamento
Static Function HS_M39VTrf(nOpcM39, aAgeMar)

 Local lRet := .T.
 
 If nOpcM39 == 4 .And. Empty(aAgeMar)
  HS_MsgInf("Escolha o novo horแrio para a reserva!", STR0033, STR0001) //"Aten็ใo"###"Agenda Cir๚gica"
  lRet := .F.
 EndIf
 
Return(lRet)                      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_RelM39 บAutor  ณMario Arizono       บ Data ณ  24/11/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao que mostra as fichas do setor correspondente.        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function HS_RelM39(cAlias, nReg, nOpc)  
 GDN->(dbSetOrder(1))
 If GDN->(DbSeek(xFilial("GDN") + cGcsCodLoc))
  HSPAHP44(.F., cGcsCodLoc)
 EndIf 
 
Return
