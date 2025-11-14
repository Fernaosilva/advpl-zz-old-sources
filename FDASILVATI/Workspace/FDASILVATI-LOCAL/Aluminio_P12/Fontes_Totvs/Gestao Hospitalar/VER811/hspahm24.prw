#INCLUDE "HSPAHM24.ch"
#include "protheus.ch"
#INCLUDE "TopConn.ch"

// Para chamar as rotinas do M24 de qualquer lugar do mÛdulo deve-se declarar a matriz aExecM24 :
// aExecM24[1] := "0" para internaÁ„o
//                "1" para ambulatorial                                                     
//                "2" para pronto atendimento                                                      
//                "3" para atendimento doacao
// aExecM24[2] := CÛdigo do registro de atendimento do paciente             
// aExecM24[3] := "P" para usar os arquivos do paciente GD5, GD6 e GD7 ou 
//                "F" para usar os arquivos do faturamento GE5, GE6 e G67 
// aExecM24[4] := PosiÁ„o do aRotina da funÁ„o a ser executada   
  
/******************************************************************************************************
Observacoes referentes as Tabelas GD5, GD6, GD7, GE5, GE6, GE7:
- Sempre que um campo for criado para alguma dessas tabelas, o mesmo devera ser criado para a tabela
  GG correspondente(GG5, GG6, GG7)
- Caso o campo nao tenha sido criado na GG a rotina do Faturamento por Pacote apresentara um erro, pois
  nao faz a validacao automatica da diferenca de campos entre essas tabelas.
******************************************************************************************************/
Function HS_CtrlM24(aExecM24)
 Local aArea := HS_SavArea({{Alias(), 0, 0}})
 
 If !Empty(aExecM24[2])
  DbSelectArea("GCY")
  DbSetOrder(1)
  DbSeek(xFilial("GCY") + aExecM24[2])
 EndIf
 
 If     aExecM24[1] == "0" // InternaÁ„o
  HSPM24AI(aExecM24)
 ElseIf aExecM24[1] == "1" // Ambulatorial
  HSPM24AA(aExecM24)
 ElseIf aExecM24[1] == "2" // Pronto Atendimento
  HSPM24PA(aExecM24)
 ElseIf aExecM24[1] == "3" // Atendimento de Doacao
  HSPM24AD(aExecM24)
 EndIf
 
 HS_ResArea(aArea)
Return(Nil)

Function HSPM24AI(aExecM24) // InternaÁ„o    

 Local aRotAge := {{OemtoAnsi(STR0008), "HS_AgeM24" , 0, 02}, ; //"Agenda Cir." 
                   {OemtoAnsi(STR0101),  'HS_ConsAge("C")', 0, 02}}  //"Cons. Agenda"
                   
 Local aRotM24 := {{OemtoAnsi(STR0001), "axPesqui" , 1, 01}, ; // 01 //"Pesquisar"
                   {OemtoAnsi(STR0002), "HS_RecM24", 2, 02}, ; // 02 //"Consultar"
                   {OemtoAnsi(STR0003), "HS_RecM24", 3, 03}, ; // 03 //"R.Cirurgica"
                   {OemtoAnsi(STR0004), "HS_RecM24", 4, 04}, ; // 04 //"Alterar"
                   {OemtoAnsi(STR0005), "HS_P36Can", 5, 02}, ; // 05 //"Cancelar"
                   {OemtoAnsi(STR0006), "HS_P36Ret", 6, 04}, ; // 06 //"Retornar"
                   {OemtoAnsi(STR0007), "HS_RecM24", 7, 04}, ; // 07 //"Guias"
                   {OemtoAnsi(STR0008),   aRotAge  , 8, 02}, ; // 08 //"Agenda Cir."
                   {OemtoAnsi(STR0009), "HS_RelM24", 9, 02}, ; // 09 //"Docs/Relat." 
                   {OemtoAnsi(STR0099), "HS_M30Tra", 10, 03}, ; // 10 // "Transfere"
                   {OemtoAnsi(STR0010), "HS_MdLM24", 11, 02}, ; // 11 //"Modif.Leito"
                   {OemtoAnsi(STR0102), "HS_PesMed", 12, 04}, ; // 12 //"Medico"
                   {OemtoAnsi(STR0012), "HS_RecM24", 13, 03}, ; // 13 //"Rec. Normal"
                   {OemtoAnsi(STR0013), "HS_RNaM24", 14, 02}, ; // 14 //"RN"
                   {OemtoAnsi(STR0014), "HS_ExtM24", 15, 02}, ; // 15 //"Extrato"
                   {OemtoAnsi(STR0103), "HS_GarM24", 16, 02}, ; // 16 //"Garantia"
                   {OemtoAnsi(STR0104), "HS_PacM24", 17, 04}, ; // 17 //"Paciente"
                   {OemtoAnsi(STR0015), "HS_LegM24", 18, 02}}  // 18 //"Legenda"

 Private cM24Par01 := ""
 Private cCadastro := STR0016 //"InternaÁ„o"
 Private cPergM24  := "HSPMAI"
 Private cAgdFilAge := ""
 Private cAgdCodAge := ""
             
 HSPAHM24("0", aRotM24, aExecM24)

Return(Nil)

Function HSPM24AA(aExecM24) // Ambulatorial                                

 Local aRotAlt := {{OemtoAnsi(STR0105), "HS_CAlM24" , 0, 01}, ; // 01 //"Cancela Alta"
                   {OemtoAnsi(STR0011), "HS_AltM24", 0, 04}} // 14 //"Alta"         
  
 Local aRotAge :=  {{OemtoAnsi(STR0018), "HS_AgeM24" , 0, 03}, ; 
                   {OemtoAnsi(STR0101),  'HS_ConsAge("A")', 0, 02}}  //"Cons. Agenda"

 Local aRotSol :=  {{OemtoAnsi(STR0020), "HS_SPrM24" , 0, 03}, ;  // 01 //Sol. Pront
                    {OemtoAnsi(STR0106), 'HS_MntM04("GAI", 0, 2)', 0, 03}} //02 //"Sol. Mat/Med"
                                     
 Local aRotM24 := {{OemtoAnsi(STR0001), "axPesqui" , 1, 01}, ; // 01 //"Pesquisar"
                   {OemtoAnsi(STR0002), "HS_RecM24", 2, 02}, ; // 02 //"Consultar"
                   {OemtoAnsi(STR0017), "HS_RecM24", 3, 03}, ; // 03 //"Recepcionar"
                   {OemtoAnsi(STR0004), "HS_RecM24", 4, 04}, ; // 04 //"Alterar"
                   {OemtoAnsi(STR0005), "HS_P36Can", 5, 02}, ; // 05 //"Cancelar"
                   {OemtoAnsi(STR0006), "HS_P36Ret", 6, 04}, ; // 06 //"Retornar"
                   {OemtoAnsi(STR0007), "HS_RecM24", 7, 04}, ; // 07 //"Guias"
                   {OemtoAnsi(STR0018),    aRotAge , 8, 03}, ; // 08 //"Agenda Amb."
                   {OemtoAnsi(STR0009), "HS_RelM24", 9, 02}, ; // 09 //"Docs/Relat."
                   {OemtoAnsi(STR0019), "HS_RecM24", 10, 03}, ; // 10 //"Transfere"
                   {OemtoAnsi(STR0107),     aRotSol, 11, 03}, ; // 11  //"Solicitar"
                   {OemtoAnsi(STR0021), "HS_ExaM24", 12, 02}, ; // 12 //"Res. Exames"
                   {OemtoAnsi(STR0022), "HS_RecM24", 13, 03}, ; // 13 //"Encaixe"
                   {OemtoAnsi(STR0011),   aRotAlt  , 14, 04}, ; // 14 //"Alta"                   
                   {OemtoAnsi(STR0014), "HS_ExtM24", 15, 02}, ; // 15 //"Extrato"
                   {OemtoAnsi(STR0103), "HS_GarM24", 16, 02}, ; // 16 //"Garantia"
                   {OemtoAnsi(STR0104), "HS_PacM24", 17, 04}, ; // 17 //"Paciente"
                   {OemtoAnsi(STR0015), "HS_LegM24", 18, 02}}   // 18 //"Legenda"

 Private cM24Par01 := ""
 Private cM24Par02 := CToD(" ")
 Private cM24Par03 := CToD(" ")

 Private cCadastro  := STR0023 //"Atendimento Ambulatorial"
 Private cPergM24   := "HSPMAA"
 Private cAgdFilAge := ""
 Private cAgdCodAge := ""
                   
 HSPAHM24("1", aRotM24, aExecM24)

Return(Nil)                                    

Function HSPM24PA(aExecM24) // Pronto Atendimento   

 Local aRotAlt := {{OemtoAnsi(STR0105), "HS_CAlM24" , 0, 01}, ; // 01 //"Cancela Alta"
                   {OemtoAnsi(STR0011), "HS_AltM24", 0, 04}} // 14 //"Alta"         
                   
 Local aRotAge :=  {{OemtoAnsi(STR0018), "HS_AgeM24" , 0, 03}, ; //"Agenda Amb." 
                   {OemtoAnsi(STR0101),  'HS_ConsAge("A")', 0, 02}}  //"Cons. Agenda"
 
 Local aRotSol :=  {{OemtoAnsi(STR0020), "HS_SPrM24" , 0, 03}, ;  // 01 //Sol. Pront
                    {OemtoAnsi(STR0106), 'HS_MntM04("GAI", 0, 2)', 0, 03}} //02 //"Sol. Mat/Med"
                                       
 Local aRotM24 := {{OemtoAnsi(STR0001), "axPesqui" , 1, 01}, ; // 01 //"Pesquisar"
                   {OemtoAnsi(STR0002), "HS_RecM24", 2, 02}, ; // 02 //"Consultar"
                   {OemtoAnsi(STR0017), "HS_RecM24", 3, 03}, ; // 03 //"Recepcionar"
                   {OemtoAnsi(STR0004), "HS_RecM24", 4, 04}, ; // 04 //"Alterar"
                   {OemtoAnsi(STR0005), "HS_P36Can", 5, 02}, ; // 05 //"Cancelar"
                   {OemtoAnsi(STR0006), "HS_P36Ret", 6, 04}, ; // 06 //"Retornar"
                   {OemtoAnsi(STR0007), "HS_RecM24", 7, 04}, ; // 07 //"Guias"
                   {OemtoAnsi(STR0018),   aRotAge  , 8, 03}, ; // 08 //"Agenda Amb."
                   {OemtoAnsi(STR0009), "HS_RelM24", 9, 02}, ; // 09 //"Docs/Relat."
                   {OemtoAnsi(STR0019), "HS_RecM24", 10, 03}, ; // 10 //"Transfere"
                   {OemtoAnsi(STR0107),     aRotSol, 11, 03}, ; // 11  //"Solicitar"
                   {OemtoAnsi(STR0021), "HS_ExaM24", 12, 02}, ; // 12 //"Res. Exames"
                   {OemtoAnsi(STR0011),     aRotAlt, 13, 04}, ; // 13 //"Alta"
                   {OemtoAnsi(STR0014), "HS_ExtM24", 14, 02}, ; // 14 //"Extrato"
                   {OemtoAnsi(STR0103), "HS_GarM24", 15, 02}, ; // 15 //"Garantia"
                   {OemtoAnsi(STR0104), "HS_PacM24", 16, 04}, ; // 16 //"Paciente"
                   {OemtoAnsi(STR0015), "HS_LegM24", 17, 02}}   // 17 //"Legenda"

 Private cM24Par01 := ""
 Private cM24Par02 := CToD(" ")
 Private cM24Par03 := CToD(" ")
 Private cAgdCodAge := ""
                   
 Private cCadastro := STR0024 //"Pronto Atendimento"
 Private cPergM24  := "HSPMPA"

 HSPAHM24("2", aRotM24, aExecM24)

Return(Nil)


Function HSPM24AD(aExecM24) // Doacao

 Local aRotAge :=  {{OemtoAnsi(STR0018), "HS_AgeM24" , 0, 03}, ; //"Agenda Amb."
                    {OemtoAnsi(STR0101), 'HS_ConsAge("A")', 0, 02}}  //"Cons. Agenda"
                    
 Local aRotAlt := {{OemtoAnsi(STR0005), "HS_CAlM24", 0, 01}, ; // 01 //"Cancelar"
                   {OemtoAnsi(STR0196), "HS_AltM24", 0, 04}}   // 14 //"Evas„o"                          

 Local aRotM24 := {{OemtoAnsi(STR0001), "axPesqui" , 1, 01}, ; // 01 //"Pesquisar"
                   {OemtoAnsi(STR0002), "HS_RecM24", 2, 02}, ; // 02 //"Consultar"
                   {OemtoAnsi(STR0017), "HS_RecM24", 3, 03}, ; // 03 //"Recepcionar"
	                  {OemtoAnsi(STR0004), "HS_RecM24", 4, 04}, ; // 04 //"Alterar"
                   {OemtoAnsi(STR0005), "HS_P36Can", 5, 02}, ; // 05 //"Cancelar"
                   {OemtoAnsi(STR0006), "HS_P36Ret", 6, 04}, ; // 06 //"Retornar" //{OemtoAnsi(STR0007), "HS_RecM24", 7, 04}, ; // 07 //"Guias"
                   {OemtoAnsi(STR0018),    aRotAge , 8, 03}, ; // 08 //"Agenda Amb."
                   {OemtoAnsi(STR0009), "HS_RelM24", 9, 02}, ; // 09 //"Docs/Relat."
                   {OemtoAnsi(STR0022), "HS_RecM24", 13, 03}, ; // 13 //"Encaixe"
                   {OemtoAnsi(STR0196), aRotAlt    , 14, 04}, ; // 14 //"Evas„o"                                      
                   {OemtoAnsi(STR0014), "HS_ExtM24", 15, 02}, ; // 15 //"Extrato"
                   {OemtoAnsi(STR0195), "HS_PacM24", 17, 04}, ; // 17 //"Doadores"
                   {OemtoAnsi(STR0194), "HS_LibCol", 18, 04}, ; // 18 //"Lib. Coleta" 
                   {OemtoAnsi(STR0193), "HS_TriM24", 19, 04}, ; // 19 //"PrÈ-triagem"
                   {OemtoAnsi(STR0015), "HS_LegM24", 20, 02}}   // 18 //"Legenda"

 Private cM24Par01 := ""
 Private cM24Par02 := CToD(" ")
 Private cM24Par03 := CToD(" ")

 Private cCadastro  := STR0150 //"Atendimento DoaÁ„o"
 Private cPergM24   := "HSPMAD"
 Private cAgdFilAge := ""
 Private cAgdCodAge := ""
                   
 HSPAHM24("3", aRotM24, aExecM24)

Return(Nil)                                    


Function HSPAHM24(cTipAte, aRotM24, aExecM24) //Inicio
 Local aCorM24 := {}/*, nLinha := 0*/
 Local bKeyF12 := SetKey(VK_F12, {|| FS_FilM24(cTipAte, .T.)})
 Local aVParam := {}
 
 Private lOrigemExt := .F.
 
 Private cAliasMM := IIf(aExecM24 == Nil .Or. aExecM24[3] == "P", "GD5", "GE5")
 Private cPrefiMM := IIf(aExecM24 == Nil .Or. aExecM24[3] == "P", "GD5->GD5", "GE5->GE5")
 Private cAliasTD := IIf(aExecM24 == Nil .Or. aExecM24[3] == "P", "GD6", "GE6")
 Private cPrefiTD := IIf(aExecM24 == Nil .Or. aExecM24[3] == "P", "GD6->GD6", "GE6->GE6")
 Private cAliasPR := IIf(aExecM24 == Nil .Or. aExecM24[3] == "P", "GD7", "GE7")
 Private cPrefiPR := IIf(aExecM24 == Nil .Or. aExecM24[3] == "P", "GD7->GD7", "GE7->GE7")
 
 Private aVarDef := {{"cGcsCodLoc"   , "GCS->GCS_CODLOC"}, ;
                     {"cGcsCodCCu"   , "GCS->GCS_CODCCU"}, ;
                     {"cGcsArmSet"   , "GCS->GCS_ARMSET"}, ;
                     {"cGcsArmFar"   , "GCS->GCS_ARMFAR"}, ;
                     {"M->GCY_NOMLOC", "GCS->GCS_NOMLOC"}}
 
 Private cFilM24 := "", lFilGm1 := .F. // Sera utilizada no filtro da consulta padr„o GCS
 Private cLctCodLoc := Space(Len(GCS->GCS_CODLOC))
 Private cLctNrSeqG := Space(Len(GCZ->GCZ_NRSEQG))
 Private cGcyRegGer := Space(Len(GCY->GCY_REGGER))
 Private cGbjCodEsp := Space(Len(GBJ->GBJ_ESPEC1))
 Private cGcuCodTpg := Space(Len(GCU->GCU_CODTPG))
 Private cGczCodPla := Space(Len(GCZ->GCZ_CODPLA))
 Private cGcsCodLoc := Space(Len(GCS->GCS_CODLOC))
 Private cGcsCodCCu := Space(Len(GCS->GCS_CODCCU))
 Private cGcsArmSet := Space(Len(SB2->B2_LOCAL)) // Sera utilizado dentro da funÁ„o de validaÁ„o do material e medicamento. HS_VMatMed()
 Private cGcsArmFar := Space(Len(SB2->B2_LOCAL)) // Verificar de onde irei pegar esse valor SB2->B2_LOCAL que identifica o armazem que
                                                 // sera movimentado o estoque.
 Private cGA7CodPro := Space(Len(GA7->GA7_CODPRO))                                                 
 
 Private __cFCdBKit := "HS_M24Kit()"                 // Sera utilizado dentro da funÁ„o de validaÁ„o do cÛdigo de barras do 
 Private __cFVPrPct := "HS_M24Pct()"
 Private __cFMntEqp := "HS_MntEqp(oGDPr, oGDTD)"
 
 Private __cRCodDes := "oGDMM:aCols[oGDMM:nAt, nMMCODDES]" // material e medicamento. HS_VCodBar()
 
 Private __cFAgdAmb := "HS_M24Agd()" 
 
 Private __MMQtdDe := CriaVar(PrefixoCpo(cAliasMM) + "_QTDDES")
                                                       
 Private __aRMatMed := {{"oGDMM:aCols[oGDMM:nAt, nMMDDESPE]", "06"}, ; // Sera utilizado dentro da funÁ„o de validaÁ„o
                        {"oGDMM:aCols[oGDMM:nAt, nMMCODPRO]", "09"}, ; // do material e medicamento. HS_VMatMed()
                        {"oGDMM:aCols[oGDMM:nAt, nMMDESPRO]", "10"}} 
 
 
 Private __aRTaxDia := {{"oGDTD:aCols[oGDTD:nAt, nTDDDESPE]", "06"}, ; // Sera utilizado dentro da funÁ„o de validaÁ„o da
                        {"oGDTD:aCols[oGDTD:nAt, nTDCODTXC]", "07"}, ; // taxa e diaria. HS_VTaxDia()
                        {"oGDTD:aCols[oGDTD:nAt, nTDDESTXC]", "08"}}
                                                             
 Private __aRProced := {{"oGDPR:aCols[oGDPR:nAt, nPRDDESPE]",     "06"}, ; // Sera utilizado dentro da funÁ„o de validaÁ„o do
                        {"oGDPR:aCols[oGDPR:nAt, nPRCODESP]",     "07"}, ; // procedimento. HS_VProced()
                        {"oGDPR:aCols[oGDPR:nAt, nPRNOMESP]",     "08"}, ; // 
                        {"oGDPR:aCols[oGDPR:nAt, nPRINCIDE]", "02, 16"}, ;
                        {"oGDPR:aCols[oGDPR:nAt, nPRCODPRT]", "02, 15"}, ;
                        {"oGDPR:aCols[oGDPR:nAt, nPRDESPRT]", "02, 18"}}
                        
 Private __aRLote   := {{"oGDMM:aCols[oGDMM:nAt, nMMNumLot]", "SB8->B8_NUMLOTE"}, ;
                        {"oGDMM:aCols[oGDMM:nAt, nMMLoteFo]", "SB8->B8_LOTEFOR"}, ;
                        {"oGDMM:aCols[oGDMM:nAt, nMMLoteCt]", "SB8->B8_LOTECTL"}, ;
                        {"oGDMM:aCols[oGDMM:nAt, nMMDtVali]", "SB8->B8_DTVALID"}}
                        
 Private __aRProSel := {{"oGDMM:aCols[oGDMM:nAt, nMMNumLot]", "Space(Len(SB8->B8_NUMLOTE))"}, ;
                        {"oGDMM:aCols[oGDMM:nAt, nMMLoteFo]", "Space(Len(SB8->B8_LOTEFOR))"}, ;
                        {"oGDMM:aCols[oGDMM:nAt, nMMLoteCt]", "Space(Len(SB8->B8_LOTECTL))"}, ;
                        {"oGDMM:aCols[oGDMM:nAt, nMMDtVali]", "CToD('')"                   }, ;
                        {"oGDMM:aCols[oGDMM:nAt, nMMProAlt]", "GBI->GBI_PRODUT"            }, ;
                        {"oGDMM:aCols[oGDMM:nAt, nMMDPrAlt]", "HS_IniPadr('SB1', 1, GBI->GBI_PRODUT, 'B1_DESC',,.F.)"}}
 
 Private cGcyAtendi := cTipAte //0-InternaÁ„o  1-Ambulatorial  2-Pronto Atendimento 3-Atendimento Doacao
 Private cGcsTipLoc := IIf(cTipAte == "0", "34B", IIF(cTipAte == "3", "C", cTipAte))
 Private aRotina    := aClone(aRotM24)                          
 
 Private lGd7SLaudo := .F. // Usado na entrada do campo GD7_SLAUDO
 Private lAltIncide := .T. // Usado na entrada do campo GD7_INCIDE e GE7_INCIDE
 
 Private __dDataVig := dDataBase
 Private __cHoraAtu := Time()     
 Private dDatMov    := ctod("  /  /  ")
 Private cHorMov    := ""
 Private nDiasRet   := 0
 Private __cCtrEst  := ""
 Private lAutoriz   := .F.  // variavel que armazena o resultado para validacao da autorizacao para doacao
 Private cUsu       := Space(Len(GCY->GCY_CODUSU)) 
	Private lGFR       := HS_LocTab("GFR", .F.)
 Private lIncPro    := .T.
 Private lOrc       := .F.
 Private cGO0NumOrc := ""
	
 Private cMV_AteSus 
 Private __cCodCon  := ""
 Private __cCodBPA  := ""
 Private __cCodPAC  := ""
 Private __cCodAIH  := ""
	
		// Verifica se o parametro MV_ATESUS esta setado para SIM, ou seja, o Hospital atende o Plano SUS
 cMV_AteSus  := GetMv("MV_ATESUS")
 If cMV_AteSus == "S" 
  aVParam     := {{"MV_PCONSUS", ""},{"MV_PSUSBPA", ""},{"MV_PSUSPAC", ""},{"MV_PSUSAIH", ""}}
  If !HS_VMVSUS(@aVParam)
	  Return()
	 Else
	  __cCodCon  := aVparam[1][2]
   __cCodBPA  := aVparam[2][2]
   __cCodPAC  := aVparam[3][2]
   __cCodAIH  := aVparam[4][2]
   aVparam := Nil
  EndIf
	EndIf
                                                               
 If aExecM24 <> Nil .And. aExecM24[3] == "F"
  aAdd(__aRMatMed, {"oGDMM:aCols[oGDMM:nAt, nMMVALDES]", "02"})
  aAdd(__aRMatMed, {"oGDMM:aCols[oGDMM:nAt, nMMPCUDES]", "03"})
  
  aAdd(__aRTaxDia, {"oGDTD:aCols[oGDTD:nAt, nTDVALDES]", "02"})
  aAdd(__aRTaxDia, {"oGDTD:aCols[oGDTD:nAt, nTDPCUDES]", "03"})
                                                      
  aAdd(__aRProced, {"oGDPR:aCols[oGDPR:nAt, nPRCOEFAM]", "02, 01, 02"})
  aAdd(__aRProced, {"oGDPR:aCols[oGDPR:nAt, nPRVALDES]", "02, 01, 01"})
  aAdd(__aRProced, {"oGDPR:aCols[oGDPR:nAt, nPRVFILME]", "02, 03"})
  aAdd(__aRProced, {"oGDPR:aCols[oGDPR:nAt, nPRVCUSOP]", "02, 02"})
  aAdd(__aRProced, {"oGDPR:aCols[oGDPR:nAt, nPRPCUDES]", "03"})
  aAdd(__aRProced, {"oGDPR:aCols[oGDPR:nAt, nPRURGDES]", "02, 14"})
  aAdd(__aRProced, {"oGDPR:aCols[oGDPR:nAt, nPRCOECHP]", "02, 10"})
  aAdd(__aRProced, {"oGDPR:aCols[oGDPR:nAt, nPRQTDCHP]", "02, 11"})
  aAdd(__aRProced, {"oGDPR:aCols[oGDPR:nAt, nPRPGTMED]", "09, 01"})
  aAdd(__aRProced, {"oGDPR:aCols[oGDPR:nAt, nPRCOECHM]", "02, 13"})
  aAdd(__aRProced, {"oGDPR:aCols[oGDPR:nAt, nPRREPAMB]", "02, 12"})
  Iif( cAliasPR <> "GD7", aAdd(__aRProced, {"oGDPR:aCols[oGDPR:nAt, nPRCOEDES]", "16, 02"}), Nil)
  aAdd(__aRProced, {"oGDPR:aCols[oGDPR:nAt, nPRVLRCOS]", "02, 24"})
  
 ElseIf  FunName() == "HSPAHP12"
  aAdd(__aRProced, {"oGDPR:aCols[oGDPR:nAt, nPRVALDES]", "02, 01, 01"})
  aAdd(__aRProced, {"oGDPR:aCols[oGDPR:nAt, nPRVFILME]", "02, 03"})
  aAdd(__aRProced, {"oGDPR:aCols[oGDPR:nAt, nPRPGTMED]", "09, 01"})
  Iif( cAliasPR <> "GD7", aAdd(__aRProced, {"oGDPR:aCols[oGDPR:nAt, nPRCOEDES]", "16, 02"}), Nil)
  
  If cMV_AteSus == "S"
   If GCZ->GCZ_CODPLA == __cCodBPA
    aAdd(__aRProced, {"oGDPR:aCols[oGDPR:nAt, nPRCDGATE]", "15, 02, 01"})
    aAdd(__aRProced, {"oGDPR:aCols[oGDPR:nAt, nPRDSGATE]", "15, 02, 02"})
    aAdd(__aRProced, {"oGDPR:aCols[oGDPR:nAt, nPRCDTATE]", "15, 03, 01"})
    aAdd(__aRProced, {"oGDPR:aCols[oGDPR:nAt, nPRDSTATE]", "15, 03, 02"})
   EndIf
   If GCZ->GCZ_CODPLA == __cCodBPA .Or. GCZ->GCZ_CODPLA == __cCodPAC
    aAdd(__aRProced, {"oGDPR:aCols[oGDPR:nAt, nPRCDAPRO]", "15, 01, 01"})
    aAdd(__aRProced, {"oGDPR:aCols[oGDPR:nAt, nPRDSAPRO]", "15, 01, 02"})
    aAdd(__aRProced, {"oGDPR:aCols[oGDPR:nAt, nPRCODCID]", "15, 04, 01"})
    aAdd(__aRProced, {"oGDPR:aCols[oGDPR:nAt, nPRDESCID]", "15, 04, 02"})
   EndIf
  EndIf
 EndIf

 // Serve para montar submenu no mbrowse
 //MBrMenu(<numero da linha do arotina>,<vetor com titulos>,<vetor com Action>)
   
 If cTipAte == "0" 
  aCorM24 := {{"GCY->GCY_TPALTA  # '99'  .AND.  EMPTY(GCY->GCY_TPALTA) .AND.   HS_M24CCEs(GCY->GCY_CODLOC) == '4'" , "BR_VERMELHO"},; //Admitido no C.C./C.O.
              {"GCY->GCY_TPALTA  # '99'  .AND.  !EMPTY(GCY->GCY_TPALTA)"                                           ,  "BR_AMARELO"},; //Alta Medica
              {"GCY->GCY_TPALTA  # '99'  .AND.  EMPTY(GCY->GCY_TPALTA) .AND. !(HS_M24CCEs(GCY->GCY_CODLOC) $ '4B')", "BR_VERDE"   },; //Recepcao 
              {"GCY->GCY_TPALTA  # '99'  .AND.  EMPTY(GCY->GCY_TPALTA) .AND.   HS_M24CCEs(GCY->GCY_CODLOC) == 'B'" , "BR_AZUL"    },; //Espera 
              {"GCY->GCY_TPALTA == '99'"                                                                           , "BR_CINZA"   }}  //Cancelado
 ElseIf cTipAte == "1"
  aCorM24 := {{"GCY->GCY_TPALTA  # '99'  .AND. !EMPTY(GCY->GCY_TPALTA)"                                            , "BR_AMARELO" },; //Alta Medica
              {"GCY->GCY_TPALTA  # '99'  .AND.  EMPTY(GCY->GCY_TPALTA)"                                            , "BR_VERDE"   },; //Recepcao 
              {"GCY->GCY_TPALTA == '99'"                                                                           , "BR_CINZA"   }}  //Cancelado  
 Else
  aCorM24 := {{"GCY->GCY_TPALTA  # '99'  .AND. !EMPTY(GCY->GCY_TPALTA)"                                            , "BR_AMARELO" },; //Alta Medica
              {"GCY->GCY_TPALTA  # '99'  .AND.  EMPTY(GCY->GCY_TPALTA)   .AND.  EMPTY(GCY->GCY_LEIINT)"            , "BR_VERDE"   },; //Recepcao
              {"GCY->GCY_TPALTA  # '99'  .AND.  EMPTY(GCY->GCY_TPALTA)   .AND. !EMPTY(GCY->GCY_LEIINT)"            , "BR_LARANJA" },; //Repouso
              {"GCY->GCY_TPALTA == '99'"                                                                           , "BR_CINZA"   }} //Cancelado  
 Endif                                   
 DbSelectArea("GCY")
 DbSetOrder(13) // GCY_FILIAL + GCY_LOCATE + GCY_DATSAI + GCY_DATATE
 
 If aExecM24 == Nil
  If FS_FilM24(cTipAte, .F.)
   mBrowse(06, 01, 22, 75, "GCY",,,,,, aCorM24,,,,,,,, cFilM24)
  EndIf 
 Else                      
  cLctCodLoc := aExecM24[5] // Codigo do Setor
  cLctNrSeqG := aExecM24[6] // Numero da guia
  lOrigemExt := .T.
  If cGcyAtendi <> "3"
   nLinha := aScan(aRotina, {|aVet| aVet[3] == aExecM24[4]})
   &(aRotina[nLinha, 2] + "('GCY', " + AllTrim(Str(GCY->(RecNo()))) + ", " + AllTrim(Str(nLinha)) + ")")
  Else
   HS_RecM24("GCY", AllTrim(Str(GCY->(RecNo()))), 7)
  EndIf 
 EndIf 
 
 SetKey(VK_F12, bKeyF12)
Return(Nil)                                                         

Function HS_RecM24(cAliasM24, nRegM24, nOpcM24)
 Local oDlgAten, nOpcAten := 0, lIncOld := Inclui
 Local nGDOpc := IIf(Inclui .Or. aRotina[nOpcM24, 3] == 7, GD_INSERT + GD_UPDATE + GD_DELETE, 0) // 7-Guias
 Local aBtnBar := {}, cOldRegAte := "", oBrwLei
 Local aCorLeito := aCores := {{"GAV->GAV_STATUS == '0' .Or. GAV->GAV_STATUS == ' ' " , "BR_VERDE"   },;
             																		{"GAV->GAV_STATUS == '2'"                              , "BR_VERMELHO"},;
             																		{"GAV->GAV_STATUS == '1'"                              , "BR_MARROM"  },;
													              				{"GAV->GAV_STATUS == '3'"                              , "BR_BRANCO"  },;
             																		{"GAV->GAV_STATUS == '4'"                              , "BR_PRETO"   },;
													             					{"GAV->GAV_STATUS == '5'"                              , "BR_CINZA"   }}
                     
 Local aCposAlt := {}, aCposObr := {}, aCposGcy := {}
 Local aSize := {}, aObjects := {}, aInfo := {}, aPFolder := {}, aPObjs := {}, aPMBrow := {}
 Local bKeyF4, bKeyF5, bKeyF7, bKeyF12 := SetKey(VK_F12, /*{|| }*/)
 Local nGuias := 0
 Local cGcyAtOrig := cGcyAtendi, cGcsTLOld := cGcsTipLoc

 Local aCpoAltMM := {}
 Local aCpoAltPR := {}
 Local aCpoAltPG := {}
 Local aCpoVisMM := {}, cCpoNaoMM := ""
 Local aCpoVisTD := {}, cCpoNaoTD := ""
 Local aCpoVisPR := {}, cCpoNaoPR := ""
 Local aConEst   := {}
 Local aAlterOld := {"GD5_QDEVOL"}, aAlterNew := {}, nFCpoAlt := 0 
 Local lFichas   := .F., cCondGcz := "", lAchou:= .T.
 Local aCBrwPac  := {"GAV_REGATE", "GAV_REGGER", "GAV_NOME  ", "GAV_DATATE", "GAV_HORATE", "GAV_CODCRM", ;
                     "GAV_MEDICO", "GAV_CODLOC", "GAV_NOMLOC", "GAV_QUARTO", "GAV_LEITO ", "GAV_SEXO  "}
                     
 Local oGDGb1, aHGb1 := {}, aCGb1 := {}
 Local aMLocksSb2 := {}, aMLocksSb3 := {}, nItens := 0, nForGuia := 0, nForMM := 0, nPosGD := 0, aCDesp := {}
 
 Local cMovest := UPPER(GetMv("MV_AUDMEST"))
 
 Local aHGCZ := {}, aCGCZ := {}
 Local aHMM  := {}, aCMM  := {}
 Local aHTD  := {}, aCTD  := {}
 Local aHPR  := {}, aCPR  := {}
 Local aHGE2 := {}, aCGE2 := {}
 Local aHGE3 := {}, aCGE3 := {}
 
 Local oPPesq, aOPesq := {}
 
 Private aHGE8 := {}, aCGE8 := {}
 Private aHGDD := {}, aCGDD := {}
 Private oGDGcz, oGDMM , oGDTD, oGDPR, oGDGDD, oGDGE2, oGDGE3, oGDGE8
 
 Private lAltCodLoc := IIf(cGcyAtendi == "0" .And. aRotina[nOpcM24, 4] == 3, .T., .F.)                    
                                              
 Private oFolAten, oFolDesp, oEncGcy, aGets := {}, aTela := {}
 Private aGetsGcy := {}, aTelaGcy := {}
 
 Private cGbhDtNasc := CToD(""), cGbhSexo := "", cGbhRg := "", cGbhRgOrg := ""
 Private cOldCodLoc := "", cOldQuaInt := "",  cOldLeiInt := "", cGavModelo := ""
 
 Private nGCZNRSEQG := 0, nGCZCODTPG := 0, nGCZDESTPG := 0, nGCZCODPLA := 0, nGCZDESPLA := 0, nGczCodCrm := 0, nGczNomMed := 0, nGczStatus := 0
 Private nGczSqCatP := 0, nGczDsCatP := 0
 Private nGCZNrGuia := 0, nGCZNrSen1 := 0, nGCZNrSen2 := 0, nGCZNrSen3 := 0, nGCZQtDias := 0, nGczIdGuia := 0
 
 Private nMMSeqDes := 0, nMMQtdDes := 0, nMMCODDES := 0, nMMDDESPE := 0, nMMNumLot := 0, nMMLoteFo := 0, ;
         nMMLoteCt := 0, nMMDtVali := 0, nMMProAlt := 0, nMMDPrAlt := 0, nMMCodPct := 0, nMMDesPct := 0, ;
         nMMCodKit := 0, nMMDesKit := 0, nMMQDevol := 0, nMMDatDes := 0, nMMHorDes := 0, nMMCodLoc := 0, ;
         nMMNomLoc := 0, nMMValDes := 0, nMMPCuDes := 0, nMMCodBar := 0, nMMStaReg := 0, nMMCodPro := 0, ;
         nMMDesPro := 0
         
 Private nTDSeqDes := 0, nTDQtdDes := 0, nTDCODDES := 0, nTDDDESPE := 0, nTDCodPct := 0, nTDDesPct := 0, ;
         nTDCodKit := 0, nTDDesKit := 0, nTDDatDes := 0, nTDHorDes := 0, nTDCodLoc := 0, nTDNomLoc := 0, ;
         nTDValDes := 0, nTDPCuDes := 0, nTDStaReg := 0, nTDCodTxc := 0, nTDDesTxc := 0
         
 Private nPRSeqDes := 0, nPRQTDDES := 0, nPRCODDES := 0, nPRDDESPE := 0, nPRCODESP := 0, nPRNOMESP := 0, ;
         nPRCODCRM := 0, nPRNomMed := 0, nPRCODATO := 0, nPRDesAto := 0, nPRCodPct := 0, nPRDesPct := 0, ;
         nPRCodKit := 0, nPRDesKit := 0, nPRDatDes := 0, nPRHorDes := 0, nPRCodLoc := 0, nPRNomLoc := 0, ;
         nPRSPrinc := 0, nPRCodVia := 0, nPRCOEFAM := 0, nPRVALDES := 0, nPRVFILME := 0, nPRVCUSOP := 0, ;
         nPRPCUDES := 0, nPRURGDES := 0, nPRCOECHP := 0, nPRQTDCHP := 0, nPRPGTMED := 0, nPRCOECHM := 0, ;
         nPRREPAMB := 0, nPRVALREP := 0, nPRSLaudo := 0, nPRCrmLau := 0, nPRNMeLau := 0, nPRINCIDE := 0, ;
         nPRCoeDes := 0, nPROriDes := 0, nPRStaReg := 0, nPRCodPrt := 0, nPRDesPrt := 0, nPRCdAPro := 0, ;
         nPRDsAPro := 0, nPRCdGAte := 0, nPRDsGAte := 0, nPRCdTAte := 0, nPRDsTAte := 0, nPRCodCid := 0, ;
         nPRDesCid := 0, nPrVlrCos := 0
         
 Private nGddCodTxd := 0, nGddPerg   := 0, nGddQtde   := 0, nGddDesc   := 0
 Private nGe2CodDes := 0, nGe2DDespe := 0, nGe2QtdSol := 0, nGe2QtdAut := 0, nGe2SeqDes := 0, nGe2StaReg := 0
 Private nGe3CodDes := 0, nGe3DDespe := 0, nGe3QtdSol := 0,nGe3SeqDes := 0, nGe3CodPrt := 0, nGe3StaReg := 0
 Private nGe8CodCrm := 0, nGe8NomMed := 0, nGe8SeqDes := 0, nGe8DatSol := 0, nGe8QtDias := 0, nGe8DatLib := 0, nGe8QtdLib := 0, nGe8DatVen := 0
 Private nGe8StaReg := 0
 
 Private aGczGd := {}, nAtAnt := 1, aPDesp := {}, cMvLocCont := AllTrim(GetMv("MV_LOCCONT"))
 
 Private cCamposNao := ""
 
 Private cGO0Status := ""
 Private cGO0Atendi := ""
 Private cGO0RegGer := ""
  
 If cGcyAtendi $ "0/1" .And. StrZero(nOpcM24, 2) $ "03/13"
  Aadd(aBtnBar	, {"SIMULACA",{|| FS_CopyOrc() },OemToAnsi(STR0187), OemToAnsi(STR0188)}) //"Gerar atendimento de um OrÁamento[F7]"###"OrÁamento"
  bKeyF7 := SetKey( VK_F7, { || FS_CopyOrc()} )
 EndIf
  
 If StrZero(nOpcM24, 2) $ IIf(cGcyAtendi == "0",  "04/07", "04/07/10") .And. GCY->GCY_TPALTA == "99"
  MsgStop(STR0098)  //"Atendimento cancelado n„o pode ser alterado!"
  Return(Nil)
 Endif
 
 If aRotina[nOpcM24, 3] == 10 .And. GCY->(Eof())
  Help("", 1, "ARQVAZIO")
  Return(Nil)
 EndIf
 
 If cGcyAtendi # "0" .Or. (cGcyAtendi == "0" .And. lOrigemExt)
  bKeyF4 := SetKey(VK_F4 , {|| HS_SelLote(IIf(!Empty(oGDMM:aCols[oGDMM:nAt, nMMProAlt]), oGDMM:aCols[oGDMM:nAt, nMMProAlt], oGDMM:aCols[oGDMM:nAt, nMMCodDes]), cGcsArmSet, oGDMM:aCols[oGDMM:nAt, nMMQtdDes],,FS_RetSet(cAliasMM, nMMSeqDes, nMMCodLoc, cLctCodLoc, oGDMM:oBrowse:nAt, oGDMM:aCols))})
  bKeyF5 := SetKey(VK_F5 , {|| HS_SelPAlt(oGDMM:aCols[oGDMM:nAt, nMMCodDes])})
 EndIf 
 
 If FunName() == "HSPAHM30" // se a rotina for chamada do posto de enfermagem seleciona campos para alterar
  aCpoAltMM := {"GE2_DATSOL","GE2_HORSOL","GE2_QTDSOL","GE2_CODDES","GE2_DDESPE"}
  aCpoAltPR := {"GE3_DATSOL","GE3_HORSOL","GE3_QTDSOL","GE3_CODDES","GE3_DDESPE"}
  aCpoAltPG := {"GE8_CODCRM","GE8_NOMMED","GE8_DATSOL","GE8_HORSOL","GE8_QTDIAS"}
 Else
  aCpoAltMM := Nil
  aCpoAltPR := Nil
  aCpoAltPG := Nil
 EndIf
   
 If FunName() <> "HSPAHP12" // Se nao for chamado da rotina de faturamento bloqueia alteracao dos campos
  aCpoVisMM := {cAliasMM + "_CODLOC", cAliasMM + "_HORDES", IIF(cGcyAtendi == "2", cAliasMM + "_DATDES", Nil)}
  aCpoVisTD := {cAliasTD + "_CODLOC", cAliasTD + "_HORDES", IIF(cGcyAtendi == "2", cAliasTD + "_DATDES", Nil)}
  aCpoVisPR := {cAliasPR + "_CODLOC", cAliasPR + "_HORDES", IIF(cGcyAtendi == "2", cAliasPR + "_DATDES", Nil)}
  cCpoNaoMM := cAliasMM + "_CODLOC/" + cAliasMM + "_NOMLOC"
  cCpoNaoTD := cAliasTD + "_CODLOC/" + cAliasTD + "_NOMLOC"
  
  cCpoNaoPR := cAliasPR + "_CODLOC/" + cAliasPR + "_NOMLOC/" + cAliasPR + "_VALDES/" + cAliasPR + "_VFILME/" + cAliasPR + "_PGTMED/" 
  cCpoNaoPR += cAliasPR + "_CGCFOR/" + cAliasPR + "_NNFFOR/" + cAliasPR + "_CDAPRO/" + cAliasPR + "_DSAPRO/"
  cCpoNaoPR += cAliasPR + "_CDGATE/" + cAliasPR + "_DSGATE/" + cAliasPR + "_CDTATE/" + cAliasPR + "_DSTATE/"
  cCpoNaoPR += cAliasPR + "_CODCID/" + cAliasPR + "_DESCID/" + cAliasPR + "_TPAPAC/" + cAliasPR + "_CMCPAC/" + cAliasPR + "_DMCPAC/"
 Else // Se for HSPAHP12
  If cGcyAtendi == "2"
   aCpoVisMM := { cAliasMM + "_HORDES", cAliasMM + "_DATDES"}
   aCpoVisTD := { cAliasTD + "_HORDES", cAliasTD + "_DATDES"}
   aCpoVisPR := { cAliasPR + "_HORDES", cAliasPR + "_DATDES"}
  Endif
  If cMV_AteSus == "S" // Atende SUS
   If GCZ->GCZ_CODPLA == __cCodBPA // BPA
    cCpoNaoPR := cAliasPR + "_TPAPAC/" + cAliasPR + "_CMCPAC/" + cAliasPR + "_DMCPAC/" + cAliasPR + "_CGCFOR/" + cAliasPR + "_NNFFOR/"
    cCpoNaoPr += cAliasPR + "_CODCID/" + cAliasPR + "_DESCID/"
   ElseIf GCZ->GCZ_CODPLA == __cCodPAC // APAC
    cCpoNaoPR := cAliasPR + "_CDGATE/" + cAliasPR + "_DSGATE/" + cAliasPR + "_CDTATE/" + cAliasPR + "_DSTATE/"
   Else// atende SUS mas nao eh APAC nem BPA
    cCpoNaoPR := cAliasPR + "_CGCFOR/" + cAliasPR + "_NNFFOR/" + cAliasPR + "_CDAPRO/" + cAliasPR + "_DSAPRO/" 
    cCpoNaoPR += cAliasPR + "_CDGATE/" + cAliasPR + "_DSGATE/" + cAliasPR + "_CDTATE/" + cAliasPR + "_DSTATE/"
    cCpoNaoPR += cAliasPR + "_CODCID/" + cAliasPR + "_DESCID/" + cAliasPR + "_TPAPAC/" + cAliasPR + "_CMCPAC/" + cAliasPR + "_DMCPAC/"
   EndIf
  Else // Nao atende SUS
   cCpoNaoPR := cAliasPR + "_CGCFOR/" + cAliasPR + "_NNFFOR/" + cAliasPR + "_CDAPRO/" + cAliasPR + "_DSAPRO/" 
   cCpoNaoPR += cAliasPR + "_CDGATE/" + cAliasPR + "_DSGATE/" + cAliasPR + "_CDTATE/" + cAliasPR + "_DSTATE/"
   cCpoNaoPR += cAliasPR + "_CODCID/" + cAliasPR + "_DESCID/" + cAliasPR + "_TPAPAC/" + cAliasPR + "_CMCPAC/" + cAliasPR + "_DMCPAC/"
  EndIf
 EndIf
  
 If aRotina[nOpcM24, 3] <> 4
  aSize := MsAdvSize(.T.)
  aObjects := {}	
  AAdd( aObjects, { 100, 100, .T., .T., .T. } )	

  aInfo    := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
  aPFolder := MsObjSize( aInfo, aObjects )
	                       
  aObjects := {}	
  AAdd( aObjects, { 100, 035, .T., .T. } )	
  AAdd( aObjects, { 100, 025, .T., .T. } )	
  AAdd( aObjects, { 100, 035, .T., .T., .T. } )	 
  AAdd( aObjects, { 100, 005, .T., .T., .T. } )	

  aInfo  := { aPFolder[1, 1], aPFolder[1, 2], aPFolder[1, 3], aPFolder[1, 4], 0, 0 }
  aPObjs := MsObjSize( aInfo, aObjects, .T. )
	
  aObjects := {}	
  AAdd( aObjects, { 100, 100, .T., .T. } )	  
	
  aInfo  := { 2, 2, aPObjs[3, 3], aPObjs[3, 4]-25, 0, 0 }
  aPDesp := MsObjSize( aInfo, aObjects )     
	
  aObjects := {}	
  AAdd( aObjects, { 100, 100, .T., .T. } )	
  
  aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ]-25, 0, 0 }
  aPMBrow := MsObjSize( aInfo, aObjects )
 Else                   
  aSize := MsAdvSize(.T.)
  aObjects := {}	
  AAdd( aObjects, { 100, 100, .T., .T., .T. } )	

  aInfo    := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
  aPFolder := MsObjSize( aInfo, aObjects )   
  
  aObjects := {}	
  AAdd( aObjects, { 100, 100, .T., .T.})	

  aInfo  := { aPFolder[1, 1], aPFolder[1, 2], aPFolder[1, 3], aPFolder[1, 4], 0, 0 }
  aPObjs := MsObjSize( aInfo, aObjects, .T. )
  
  aObjects := {}	
  AAdd( aObjects, { 100, 100, .T., .T. } )	
  
  aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ]-25, 0, 0 }
  aPMBrow := MsObjSize( aInfo, aObjects )
 
 EndIf 
  
 If aRotina[nOpcM24, 3] == 10 // 10-Transferencia do setor ambulatorial para o setor de internaÁ„o
  cGcsTipLoc := "34" // 3-Posto de enfermagem e 4-Centro Cirurgico
  cGcyAtOrig := cGcyAtendi
  cGcyAtendi := "0"
  Inclui     := .F.
  nGDOpc     := 0
 EndIf 

 RegToMemory("GCY", .F.)
 HS_CposGcy(nOpcM24, @aCposObr, @aCposGcy, @aCposAlt, (FunName() == "HSPAHP12" .And. M->GCY_TPALTA <> '99' .And. !Empty(M->GCY_DATALT)))
  
 cGcyRegGer := M->GCY_REGGER
 cGbhDtNasc := M->GCY_DTNASC
 cGbhSexo   := M->GCY_SEXO
 If cGcyAtendi == "3"     
  cGbhRG     := M->GCY_RG
  cGbhRgOrg  := M->GCY_ORGEMI
 EndIf
 
 If aRotina[nOpcM24, 3] == 10 // 10-Transferencia do setor ambulatorial para o setor de internaÁ„o
  M->GCY_DATATE := CriaVar("GCY_DATATE")
  M->GCY_HORATE := CriaVar("GCY_HORATE")
  M->GCY_ATORIG := cGcyAtOrig
  M->GCY_ATENDI := "0"
  Inclui        := lIncOld
 EndIf
  
 If aRotina[nOpcM24, 4] == 3
  If aRotina[nOpcM24, 3] == 10 // 10-Transferencia do setor ambulatorial para o setor de internaÁ„o
   lAltCodLoc    := .T.
   M->GCY_CLORIG := cM24Par01
   M->GCY_LOCATE := Space(Len(M->GCY_LOCATE))
   M->GCY_NLATEN := Space(Len(M->GCY_NLATEN))
   M->GCY_CODLOC := Space(len(M->GCY_CODLOC))
   M->GCY_NOMLOC := Space(Len(M->GCY_NOMLOC))
  Else             
   M->GCY_LOCATE := cM24Par01
   M->GCY_CODLOC := IIf(cGcyAtendi == "0", M->GCY_CODLOC, cM24Par01)
   M->GCY_NOMLOC := HS_IniPadr("GCS", 1, M->GCY_CODLOC, "GCS_NOMLOC",,.F.)
  EndIf
 EndIf
 
 HS_DefVar("GCS", 1, M->GCY_CODLOC, aVarDef)
 
 If !lOrigemExt
  cLctCodLoc := cGcsCodLoc
 EndIf 
 
 cOldRegAte := M->GCY_REGATE
             
 If aRotina[nOpcM24, 4] <> 3                               
  cCondGcz := "GCZ->GCZ_REGATE == '" + M->GCY_REGATE + "'"
           
  If FunName() == "HSPAHP12" // Auditoria de contas    
   cCondGcz += " .And. GCZ->GCZ_NRSEQG == '" + cLctNrSeqG + "'"
  Else          
   If aRotina[nOpcM24, 4] <> 2 //Consultar
    cCondGcz += " .And. GCZ->GCZ_STATUS == '0'"
   EndIf 
  EndIf 
 EndIf
 
 // Monta aHeader e aCols com informaÁıes do arquivo de GUIAS do atendimento                                                                
 cCamposNao := "GCZ_DATATE/GCZ_NOME  "
 If cGcyAtendi != "0" // 0-Internacao
  cCamposNao += "/GCZ_QTDIAS"
 EndIf 
 If FunName() <> "HSPAHP12" .Or. (FunName() == "HSPAHP12" .And. GCZ->GCZ_CODPLA <> __cCodAIH)
 	cCamposNao += "/GCZ_CMCAIH/GCZ_DMCAIH/GCZ_IDGUIA/GCZ_AIHANT/GCZ_AIHPOS/GCZ_CDCBOR/GCZ_DSCBOR" + ;
	 														"/GCZ_CDCCNA/GCZ_DESCNA/GCZ_TPVINC/GCZ_RNNVIV/GCZ_RNNOBI/GCZ_RNALTA/GCZ_RNTRAN/GCZ_RNOBIT" + ;
	 														"/GCZ_CPRAU1/GCZ_DPRAU1/GCZ_CPRAU2/GCZ_DPRAU2/GCZ_CPRAU3/GCZ_DPRAU3/GCZ_CPRAU4/GCZ_DPRAU4" + ;
	 														"/GCZ_CPRAU5/GCZ_DPRAU5/GCZ_DIASAC/GCZ_DTADIA/GCZ_CPFAUD/GCZ_MESINI/GCZ_MESANT/GCZ_MESALT" + ;
	 												 	"/GCZ_IDAUTE/GCZ_CPFGES/GCZ_DATAUT/GCZ_CODAUT"
 EndIf

 If FunName() <> "HSPAHP12" // Alteracao para nao permitir que sejam lancadas novas guias no atendimento
  If cGcyAtendi <> "0"   
   DbSelectArea("GCZ")
   DbSetOrder(2)
   DbSeek(xFilial("GCZ") + M->GCY_REGATE) // GCZ_FILIAL+GCZ_REGATE
   If aRotina[nOpcM24, 3] == 7    
    While GCZ->GCZ_REGATE == M->GCY_REGATE .AND. GCZ->GCZ_FILIAL == xFilial("GCZ") .AND. lAchou
     If GCZ->GCZ_STATUS <> "0"
      nGDOpc := IIf(Inclui .Or. aRotina[nOpcM24, 3] == 7, GD_UPDATE + GD_DELETE, 0)
      lAchou := .F.
     Endif
     DbSkip() 
    EndDo  
   Endif
  Else
   If !Empty(M->GCY_TPALTA)
    nGDOpc := 0
   Endif 
  Endif   
 Endif
 
 HS_BDados("GCZ", @aHGCZ, @aCGCZ,, 2, M->GCY_REGATE, IIf(Empty(cCondGcz), Nil, cCondGcz),,,,, cCamposNao)
  
 nGCZNRSEQG := aScan(aHGCZ, {|aVet| aVet[2] == "GCZ_NRSEQG"})
 nGCZCODTPG := aScan(aHGCZ, {|aVet| aVet[2] == "GCZ_CODTPG"})
 nGCZDESTPG := aScan(aHGCZ, {|aVet| aVet[2] == "GCZ_DESTPG"})
 nGCZCODPLA := aScan(aHGCZ, {|aVet| aVet[2] == "GCZ_CODPLA"})
 nGCZDESPLA := aScan(aHGCZ, {|aVet| aVet[2] == "GCZ_DESPLA"})
 nGCZCODCRM := aScan(aHGCZ, {|aVet| aVet[2] == "GCZ_CODCRM"})
 nGCZNOMMED := aScan(aHGCZ, {|aVet| aVet[2] == "GCZ_NOMMED"})
 nGczStatus := aScan(aHGCZ, {|aVet| aVet[2] == "GCZ_STATUS"})
 nGCZNrGuia := aScan(aHGCZ, {|aVet| aVet[2] == "GCZ_NRGUIA"})
 nGCZNrSen1 := aScan(aHGCZ, {|aVet| aVet[2] == "GCZ_NRSEN1"})
 nGCZNrSen2 := aScan(aHGCZ, {|aVet| aVet[2] == "GCZ_NRSEN2"})
 nGCZNrSen3 := aScan(aHGCZ, {|aVet| aVet[2] == "GCZ_NRSEN3"})
 nGCZQtDias := aScan(aHGCZ, {|aVet| aVet[2] == "GCZ_QTDIAS"})
 nGczSqCatP := aScan(aHGCZ, {|aVet| aVet[2] == "GCZ_SQCATP"})
 nGczDsCatP := aScan(aHGCZ, {|aVet| aVet[2] == "GCZ_DSCATP"}) 
 nGczIdGuia := aScan(aHGCZ, {|aVet| aVet[2] == "GCZ_IDGUIA"}) 
               
 If cGcyAtendi <> "1" // 1-Atendimento Ambulatorial
  // Monta aHeader e aCols com informaÁıes do arquivo de movimentaÁ„o de leito do atendimento
  HS_BDados("GB1", @aHGB1, @aCGB1,, 1, M->GCY_REGATE, "GB1->GB1_REGATE == '" + M->GCY_REGATE + "'")
 EndIf 
 
 If aRotina[nOpcM24, 4] == 3                                       
  If cGcyAtendi # "0" .Or. (cGcyAtendi == "0" .And. lOrigemExt) // 0-InternaÁ„o                                                
   // Monta aHeader e aCols com informaÁıes das despesas com materiais e medicamentos
   HS_BDados(cAliasMM, @aHMM, @aCMM,, 2,, Nil, .T.,,,, cCpoNaoMM,,,,,, .T.,,,, IIf(aRotina[nOpcM24, 3] == 7, IIf(cAliasMM == "GD5", {"GD5_QDEVOL"}, Nil), Nil),,,, aCpoVisMM)
  
   // Monta aHeader e aCols com informaÁıes das despesas com taxas e diarias
   HS_BDados(cAliasTD, @aHTD, @aCTD,, 2,, Nil, .T.,,,, cCpoNaoTD,,,,,, .T.,,,,,,,, aCpoVisTD)
  
   // Monta aHeader e aCols com informaÁıes das despesas com procedimentos
   HS_BDados(cAliasPR, @aHPR, @aCPR,, 2,, Nil, .T.,,,, cCpoNaoPR,,,,,, .T.,,,,,,,, aCpoVisPR)
  EndIf
  
  If cGcyAtendi == "0"
   // Monta aHeader e aCols com informaÁıes das autorizaÁıes de materiais e medicamentos especiais
   HS_BDados("GE2", @aHGE2, @aCGE2,, 2, "", Nil, .T.)
  
   // Monta aHeader e aCols com informaÁıes das autorizaÁıes de materiais e medicamentos especiais
   HS_BDados("GE3", @aHGE3, @aCGE3,, 2, "", Nil, .T.)
   
   // Monta aHeader e aCols com informaÁıes das autorizaÁıes de materiais e medicamentos especiais
   HS_BDados("GE8", @aHGE8, @aCGE8,, 2, "", Nil, .T.)
  EndIf 
 Else      
  For nGuias := 1 To Len(aCGcz)
   If cGcyAtendi # "0" .Or. (cGcyAtendi == "0" .And. lOrigemExt) // 0-InternaÁ„o
    aHMM := {}; aCMM := {}
    aHTD := {}; aCTD := {}
    aHPR := {}; aCPR := {}
   
    IF FunName() == "HSPAHP12" .And. cMV_AteSus == "S"
   	 HS_INIGSUS(cAliasPr,aCGcz[nGuias, nGczNrSeqG],	aCGcz[nGuias, nGczCodPla])
    Endif 
    // Monta aHeader e aCols com informaÁıes das despesas com materiais e medicamentos
    HS_BDados(cAliasMM, @aHMM, @aCMM,, 2,, cPrefiMM + "_NRSEQG == '" + aCGcz[nGuias, nGczNrSeqG] + IIf(FunName() == "HSPAHP12", "'", "' .And. " + cPrefiMM + "_CODLOC == '" + cLctCodloc + "'"), .T.,,,, cCpoNaoMM,,,,,, .T.,,,, IIf(aRotina[nOpcM24, 3] == 7, IIf(cAliasMM == "GD5", {"GD5_QDEVOL"}, Nil), Nil),,,, aCpoVisMM)
   
    // Monta aHeader e aCols com informaÁıes das despesas com taxas e diarias
    HS_BDados(cAliasTD, @aHTD, @aCTD,, 2,, cPrefiTD + "_NRSEQG == '" + aCGcz[nGuias, nGczNrSeqG] + IIf(FunName() == "HSPAHP12", "'", "' .And. " + cPrefiTD + "_CODLOC == '" + cLctCodloc + "'"), .T.,,,, cCpoNaoTD,,,,,, .T.,,,,,,,, aCpoVisTD)
    
    // Monta aHeader e aCols com informaÁıes das despesas com procedimentos                                                                                                                           
    HS_BDados(cAliasPR, @aHPR, @aCPR,, 2,, cPrefiPR + "_NRSEQG == '" + aCGcz[nGuias, nGczNrSeqG] + IIf(FunName() == "HSPAHP12", "'", "' .And. " + cPrefiPR + "_CODLOC == '" + cLctCodloc + "'"), .T.,,,, cCpoNaoPR,,,,,, .T.,,,,,,,, aCpoVisPR)
   EndIf
   
   If cGcyAtendi == "0"
    aHGE2 := {}; aCGE2 := {}
    aHGE3 := {}; aCGE3 := {}
    aHGE8 := {}; aCGE8 := {}
    
    // Monta aHeader e aCols com informaÁıes das autorizaÁıes de materiais e medicamentos especiais
    HS_BDados("GE2", @aHGE2, @aCGE2,, 2,, "GE2->GE2_NRSEQG == '" + aCGcz[nGuias, nGczNrSeqG] + "'", .T.)
  
    // Monta aHeader e aCols com informaÁıes das autorizaÁıes de materiais e medicamentos especiais
    HS_BDados("GE3", @aHGE3, @aCGE3,, 2,, "GE3->GE3_NRSEQG == '" + aCGcz[nGuias, nGczNrSeqG] + "'", .T.)
  
    // Monta aHeader e aCols com informaÁıes das autorizaÁıes de materiais e medicamentos especiais
    HS_BDados("GE8", @aHGE8, @aCGE8,, 2,, "GE8->GE8_NRSEQG == '" + aCGcz[nGuias, nGczNrSeqG] + "'", .T.)
   EndIf
   
   aAdd(aGczGd, {nGuias, {}, {}, {}, {}, {}, {}})
   
   If cGcyAtendi # "0" .Or. (cGcyAtendi == "0" .And. lOrigemExt) // 0-InternaÁ„o
    aGczGd[Len(aGczGd), 2] := aClone(aCMM)
    aGczGd[Len(aGczGd), 3] := aClone(aCTD)
    aGczGd[Len(aGczGd), 4] := aClone(aCPR)
   EndIf                                  
   
   If cGcyAtendi == "0"
    aGczGd[Len(aGczGd), 5] := aClone(aCGE2)
    aGczGd[Len(aGczGd), 6] := aClone(aCGE3)
    aGczGd[Len(aGczGd), 7] := aClone(aCGE8)
   EndIf 
  Next                       
  
  nAtAnt := Len(aGczGd)
 EndIf
 
 For nFCpoAlt := 1 To Len(aHMM)
  IF aHMM[nFCpoAlt, 14] == "A" .And. aScan(aAlterOld, aHMM[nFCpoAlt, 2]) == 0
   aAdd(aAlterNew, aHMM[nFCpoAlt, 2])
  EndIf 
 Next

 nMMStaReg := aScan(aHMM, {|aVet| aVet[2] ==                     "HSP_STAREG"})
 nMMQDevol := aScan(aHMM, {|aVet| aVet[2] == PrefixoCpo(cAliasMM) + "_QDEVOL"})
 nMMCodLoc := aScan(aHMM, {|aVet| aVet[2] == PrefixoCpo(cAliasMM) + "_CODLOC"})
 nMMNomLoc := aScan(aHMM, {|aVet| aVet[2] == PrefixoCpo(cAliasMM) + "_NOMLOC"})
 nMMDatDes := aScan(aHMM, {|aVet| aVet[2] == PrefixoCpo(cAliasMM) + "_DATDES"})
 nMMHorDes := aScan(aHMM, {|aVet| aVet[2] == PrefixoCpo(cAliasMM) + "_HORDES"})
 nMMSeqDes := aScan(aHMM, {|aVet| aVet[2] == PrefixoCpo(cAliasMM) + "_SEQDES"})
 nMMQtdDes := aScan(aHMM, {|aVet| aVet[2] == PrefixoCpo(cAliasMM) + "_QTDDES"})
 nMMCODDES := aScan(aHMM, {|aVet| aVet[2] == PrefixoCpo(cAliasMM) + "_CODDES"})
 nMMCODBAR := aScan(aHMM, {|aVet| aVet[2] == PrefixoCpo(cAliasMM) + "_CODBAR"}) 
 nMMDDESPE := aScan(aHMM, {|aVet| aVet[2] == PrefixoCpo(cAliasMM) + "_DDESPE"})
 nMMNumLot := aScan(aHMM, {|aVet| aVet[2] == PrefixoCpo(cAliasMM) + "_NUMLOT"})
 nMMLoteFo := aScan(aHMM, {|aVet| aVet[2] == PrefixoCpo(cAliasMM) + "_LOTEFO"})
 nMMLoteCt := aScan(aHMM, {|aVet| aVet[2] == PrefixoCpo(cAliasMM) + "_LOTECT"})
 nMMDtVali := aScan(aHMM, {|aVet| aVet[2] == PrefixoCpo(cAliasMM) + "_DTVALI"})              
 nMMProAlt := aScan(aHMM, {|aVet| aVet[2] == PrefixoCpo(cAliasMM) + "_PROALT"})
 nMMDPrAlt := aScan(aHMM, {|aVet| aVet[2] == PrefixoCpo(cAliasMM) + "_DPRALT"})
 nMMCodPct := aScan(aHMM, {|aVet| aVet[2] == PrefixoCpo(cAliasMM) + "_CODPCT"})
 nMMDesPct := aScan(aHMM, {|aVet| aVet[2] == PrefixoCpo(cAliasMM) + "_DESPCT"})
 nMMCodKit := aScan(aHMM, {|aVet| aVet[2] == PrefixoCpo(cAliasMM) + "_CODKIT"})
 nMMDesKit := aScan(aHMM, {|aVet| aVet[2] == PrefixoCpo(cAliasMM) + "_DESKIT"})
 nMMValDes := aScan(aHMM, {|aVet| aVet[2] == PrefixoCpo(cAliasMM) + "_VALDES"})
 nMMPCuDes := aScan(aHMM, {|aVet| aVet[2] == PrefixoCpo(cAliasMM) + "_PCUDES"})
 nMMCodPro := aScan(aHMM, {|aVet| aVet[2] == PrefixoCpo(cAliasMM) + "_CODPRO"})
 nMMDesPro := aScan(aHMM, {|aVet| aVet[2] == PrefixoCpo(cAliasMM) + "_DESPRO"})
                                                                               
 nTDStaReg := aScan(aHTD, {|aVet| aVet[2] ==                     "HSP_STAREG"})
 nTDCodLoc := aScan(aHTD, {|aVet| aVet[2] == PrefixoCpo(cAliasTD) + "_CODLOC"})
 nTDNomLoc := aScan(aHTD, {|aVet| aVet[2] == PrefixoCpo(cAliasTD) + "_NOMLOC"})
 nTDSeqDes := aScan(aHTD, {|aVet| aVet[2] == PrefixoCpo(cAliasTD) + "_SEQDES"})
 nTDDatDes := aScan(aHTD, {|aVet| aVet[2] == PrefixoCpo(cAliasTD) + "_DATDES"})
 nTDHorDes := aScan(aHTD, {|aVet| aVet[2] == PrefixoCpo(cAliasTD) + "_HORDES"})
 nTDQTDDES := aScan(aHTD, {|aVet| aVet[2] == PrefixoCpo(cAliasTD) + "_QTDDES"})
 nTDCODDES := aScan(aHTD, {|aVet| aVet[2] == PrefixoCpo(cAliasTD) + "_CODDES"})
 nTDDDESPE := aScan(aHTD, {|aVet| aVet[2] == PrefixoCpo(cAliasTD) + "_DDESPE"})
 nTDCodPct := aScan(aHTD, {|aVet| aVet[2] == PrefixoCpo(cAliasTD) + "_CODPCT"})
 nTDDesPct := aScan(aHTD, {|aVet| aVet[2] == PrefixoCpo(cAliasTD) + "_DESPCT"})
 nTDCodKit := aScan(aHTD, {|aVet| aVet[2] == PrefixoCpo(cAliasTD) + "_CODKIT"})
 nTDDesKit := aScan(aHTD, {|aVet| aVet[2] == PrefixoCpo(cAliasTD) + "_DESKIT"})
 nTDValDes := aScan(aHTD, {|aVet| aVet[2] == PrefixoCpo(cAliasTD) + "_VALDES"})
 nTDPCuDes := aScan(aHTD, {|aVet| aVet[2] == PrefixoCpo(cAliasTD) + "_PCUDES"})
 nTDCodTxc := aScan(aHTD, {|aVet| aVet[2] == PrefixoCpo(cAliasTD) + "_CODTXC"})
 nTDDesTxc := aScan(aHTD, {|aVet| aVet[2] == PrefixoCpo(cAliasTD) + "_DESTXC"}) 
    
 nPRStaReg := aScan(aHPR, {|aVet| aVet[2] ==                     "HSP_STAREG"})
 nPRCodLoc := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_CODLOC"})
 nPRNomLoc := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_NOMLOC"})
 nPRSeqDes := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_SEQDES"})
 nPRDatDes := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_DATDES"})
 nPRHorDes := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_HORDES"})
 nPRQTDDES := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_QTDDES"})
 nPRCODDES := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_CODDES"})                              
 nPRDDESPE := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_DDESPE"})
 nPRCODESP := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_CODESP"})
 nPRNOMESP := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_NOMESP"})
 nPRCODCRM := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_CODCRM"})
 nPRNOMMED := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_NOMMED"})
 nPRCODATO := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_CODATO"})
 nPRDESATO := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_DESATO"})
 nPRCodVia := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_CODVIA"})
 nPRCodPct := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_CODPCT"})
 nPRDesPct := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_DESPCT"})
 nPRCodKit := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_CODKIT"})
 nPRDesKit := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_DESKIT"})
 nPRSPrinc := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_SPRINC"})
 nPRCOEFAM := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_COEFAM"}) 
 nPRVALDES := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_VALDES"}) 
 nPRVFILME := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_VFILME"})
 nPRVCUSOP := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_VCUSOP"})
 nPRPCUDES := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_PCUDES"})
 nPRURGDES := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_URGDES"})
 nPRCOECHP := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_COECHP"})
 nPRQTDCHP := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_QTDCHP"})
 nPRPGTMED := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_PGTMED"})
 nPRCOECHM := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_COECHM"})
 nPRREPAMB := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_REPAMB"})
 nPRVALREP := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_VALREP"})
 nPRSLaudo := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_SLAUDO"})
 nPRCrmLau := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_CRMLAU"})
 nPRNMeLau := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_NMELAU"})
 nPRINCIDE := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_INCIDE"})
 nPRCoeDes := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_COEDES"})
 nPROriDes := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_ORIDES"}) 
 nPRCodPrt := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_CODPRT"}) 
 nPRDesPrt := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_DESPRT"}) 
 nPRVlrCos := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_VLRCOS"}) 
 If cMV_AteSus == "S"
  nPRCdAPro := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_CDAPRO"})
  nPRDsAPro := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_DSAPRO"})
  nPRCdGAte := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_CDGATE"})
  nPRDsGAte := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_DSGATE"})
  nPRCdTAte := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_CDTATE"})  
  nPRDsTAte := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_DSTATE"})
  nPRCodCid := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_CODCID"})
  nPRDesCid := aScan(aHPR, {|aVet| aVet[2] == PrefixoCpo(cAliasPR) + "_DESCID"})
 EndIf
                                                                               
 nGe2StaReg := aScan(aHGE2, {|aVet| aVet[2] == "HSP_STAREG"})
 nGe2CodDes := aScan(aHGE2, {|aVet| aVet[2] == "GE2_CODDES"})
 nGe2DDespe := aScan(aHGE2, {|aVet| aVet[2] == "GE2_DDESPE"}) 
 nGe2QtdAut := aScan(aHGE2, {|aVet| aVet[2] == "GE2_QTDAUT"})
 nGe2QtdSol := aScan(aHGE2, {|aVet| aVet[2] == "GE2_QTDSOL"})
 nGe2SeqDes := aScan(aHGE2, {|aVet| aVet[2] == "GE2_SEQDES"})
 
 nGe3StaReg := aScan(aHGE3, {|aVet| aVet[2] == "HSP_STAREG"})
 nGe3CodDes := aScan(aHGE3, {|aVet| aVet[2] == "GE3_CODDES"})
 nGe3DDespe := aScan(aHGE3, {|aVet| aVet[2] == "GE3_DDESPE"})
 nGe3CodPrt := aScan(aHGE3, {|aVet| aVet[2] == "GE3_CODPRT"})
 nGe3SeqDes := aScan(aHGE3, {|aVet| aVet[2] == "GE3_SEQDES"})
 
 nGe8StaReg := aScan(aHGE8, {|aVet| aVet[2] == "HSP_STAREG"})
 nGe8CodCrm := aScan(aHGE8, {|aVet| aVet[2] == "GE8_CODCRM"})
 nGe8NomMed := aScan(aHGE8, {|aVet| aVet[2] == "GE8_NOMMED"})
 nGe8SeqDes := aScan(aHGE8, {|aVet| aVet[2] == "GE8_SEQDES"})
 nGe8DatSol := aScan(aHGE8, {|aVet| aVet[2] == "GE8_DATSOL"})
 nGe8QtDias := aScan(aHGE8, {|aVet| aVet[2] == "GE8_QTDIAS"})
 nGe8DatLib := aScan(aHGE8, {|aVet| aVet[2] == "GE8_DATLIB"})
 nGe8QtdLib := aScan(aHGE8, {|aVet| aVet[2] == "GE8_QTDLIB"})
 nGe8DatVen := aScan(aHGE8, {|aVet| aVet[2] == "GE8_DATVEN"})
 
 If !Inclui
  HS_IniPadr("GCY", 1, cOldRegAte, "GCY_NOME",,.F.)
  cGavModelo := HS_IniPadr("GAV", 1, M->GCY_CODLOC + M->GCY_QUAINT + M->GCY_LEIINT, "GAV_MODELO",,.F.)
 EndIf
 
 If aRotina[nOpcM24, 3] == 7 // 7-Guias
  Inclui := .T.
 EndIf 
 
 Define MsDialog oDlgAten Title OemToAnsi(cCadastro) From aSize[7], 000 To aSize[6], aSize[5] Of oMainWnd PIXEL
  If cGcyAtendi == "1" .Or. cGcyAtendi == "3"// 1-Atendimento Ambulatorial ou 3-Atendimento Doacao
   @ aPFolder[1, 1], aPFolder[1, 2] FOLDER oFolAten SIZE aPFolder[1, 3], aPFolder[1, 4]+10 Pixel OF oDlgAten Prompts STR0025 //"&1-Dados Gerais"
  Else
   @ aPFolder[1, 1], aPFolder[1, 2] FOLDER oFolAten SIZE aPFolder[1, 3], aPFolder[1, 4]+10 Pixel OF oDlgAten Prompts STR0025, STR0026, STR0087 //"&1-Dados Gerais"###"&2-Mapa de leitos" //"MovimentaÁ„o de leito"
  EndIf 

  // Dados do atendimento
  aGets := {}
  aTela := {}
  oEncGcy := MsMGet():New("GCY", nRegM24, nOpcM24,,,, aCposGcy, IIF(aRotina[nOpcM24, 3] <> 4, {aPObjs[1, 1], aPObjs[1, 2]-10, aPObjs[1, 3], aPObjs[1, 4]-04}, {aPObjs[1, 1], aPObjs[1, 2], aPObjs[1, 3], aPObjs[1, 4]}), aCposAlt, 2,,,, oFolAten:aDialogs[1])
  oEncGcy:oBox:Align := CONTROL_ALIGN_TOP
  If aRotina[nOpcM24, 3] == 10 // 10-Transferencia do setor ambulatorial para o setor de internaÁ„o
   oEncGcy:AENTRYCTRLS[aScan(oEncGcy:aGets, {| aVet | "GCY_LOCATE" $ aVet})]:BGOTFOCUS := {|| HS_M24When("GCY_LOCATE")}
   oEncGcy:AENTRYCTRLS[aScan(oEncGcy:aGets, {| aVet | "GCY_CODLOC" $ aVet})]:BGOTFOCUS := {|| HS_M24When("GCY_CODLOC")}
  EndIf

  aGetsGcy := aClone(aGets)
  aTelaGcy := aClone(aTela)

  // Dados das Guias
  If aRotina[nOpcM24, 3] <> 4
   oGDGCZ := MsNewGetDados():New(aPObjs[2, 1]+2, aPObjs[2, 2]-09, aPObjs[2, 3]+2, aPObjs[2, 4]-04, nGDOpc,,,,,, 99999,,,, oFolAten:aDialogs[1], aHGCZ, aCGCZ)
   oGDGcz:oBrowse:Align := CONTROL_ALIGN_TOP
   oGDGCZ:bChange  	    := {|| FS_SACols(FunName() == "HSPAHP12")}
   oGDGCZ:bLinhaOk 	    := {|| FS_VACols()}
  
   If     cGcyAtendi == "0" // 0-InternaÁ„o        
    If lOrigemExt 
     @ aPObjs[3, 1]+04, aPObjs[3, 2]-09 FOLDER oFolDesp SIZE aPObjs[3, 3]+04, aPObjs[3, 4]-10 Pixel OF oFolAten:aDialogs[1] Prompts STR0027, STR0028, STR0029, STR0030, STR0031, STR0032, STR0033 //"&3-Procedimentos"###"&4-Materiais / Medicamentos"###"&5-Taxas / Diarias"###"&6-Despesas fixas"###"&7-Autorizacao de Mat/Med"###"&8-Autorizacao de procedimento"###"&9-Controle de guias"
    Else
     @ aPObjs[3, 1]+04, aPObjs[3, 2]-09 FOLDER oFolDesp SIZE aPObjs[3, 3]+04, aPObjs[3, 4]-10 Pixel OF oFolAten:aDialogs[1] Prompts STR0030, STR0031, STR0032, STR0033 //&6-Despesas fixas"###"&7-Autorizacao de Mat/Med"###"&8-Autorizacao de procedimento"###"&9-Controle de guias"
    EndIf 
   ElseIf cGcyAtendi == "1" // 1-Atendimento Ambulatorial
    @ aPObjs[3, 1]+04, aPObjs[3, 2]-09 FOLDER oFolDesp SIZE aPObjs[3, 3]+04, aPObjs[3, 4]-10 Pixel OF oFolAten:aDialogs[1] Prompts STR0027, STR0028, STR0029 //"&3-Procedimentos"###"&4-Materiais / Medicamentos"###"&5-Taxas / Diarias"
   ElseIf cGcyAtendi == "2" // 2-Pronto Atendimento
    @ aPObjs[3, 1]+04, aPObjs[3, 2]-09 FOLDER oFolDesp SIZE aPObjs[3, 3]+04, aPObjs[3, 4]-10 Pixel OF oFolAten:aDialogs[1] Prompts STR0027, STR0028, STR0029, STR0030 //"&3-Procedimentos"###"&4-Materiais / Medicamentos"###"&5-Taxas / Diarias"###"&6-Despesas fixas"
   ElseIf cGcyAtendi == "3" // 3-Atendimento Doacao
    @ aPObjs[3, 1]+04, aPObjs[3, 2]-09 FOLDER oFolDesp SIZE aPObjs[3, 3]+04, aPObjs[3, 4]-10 Pixel OF oFolAten:aDialogs[1] Prompts STR0027, STR0028, STR0029 //"&3-Procedimentos"###"&4-Materiais / Medicamentos"###"&5-Taxas / Diarias"   
   EndIF                                                                                         
   oFolDesp:Align := CONTROL_ALIGN_ALLCLIENT
 
   If aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&3-"}) > 0   
    aAdd(aOPesq, {"oGDPR", "03"})
    oGDPR := MsNewGetDados():New(aPDesp[1, 1], aPDesp[1, 2], aPDesp[1, 3], aPDesp[1, 4], nGDOpc,,,,, /*nFreeze*/, 99999,,,, oFolDesp:aDialogs[aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&3-"})], aHPR, aCPR)
    oGDPR:oBrowse:Align      := CONTROL_ALIGN_ALLCLIENT
    oGDPR:oBrowse:bLostFocus := {|| FS_PRLFoc()}
    oGDPR:oBrowse:bGotFocus  := {|| FS_PRGFoc(oGDPr)}
    oGDPR:bChange            := {|| FS_PRGFoc(oGDPr), FS_ChgGD(oGDPR, nPRCodLoc)}
   
    oGDPR:bLinhaOk           := {|| IIF(oGDPR:aCols[oGDPR:nAt, nPRStareg] <> "BR_VERDE",HS_VDatDes(oGDPR:aCols[oGDPR:nAt, nPRDatDes]),.T.) .And. FS_PRLiOk() .And. HS_SLaudo(.T.) .And. ;
                                    HS_VldPLS(HS_IniPadR("GD4", 1, M->GCY_REGGER + oGDGcz:aCols[oGDGcz:nAt, nGCZCODPLA], "GD4_MATRIC",, .F.), ;
                                             M->GCY_NOME, M->GCY_DTNASC, oGDGcz:aCols[oGDGcz:nAt, nGCZCODPLA], oGDPR:aCols[oGDPR:nAt, nPRCODDES], ; 
                                             oGDPR:aCols[oGDPR:nAt, nPRQtdDes], oGDPR:aCols[oGDPR:nAt, nPRDatDes], oGDPR:aCols[oGDPR:nAt, nPRHorDes], ;
                                             M->GCY_CIDINT, HS_IniPadR("GA7", 1, oGDPR:aCols[oGDPR:nAt, nPRCODDES], "GA7_CODESP",, .F.), ;
                                             oGDPR:aCols[oGDPR:nAt, nPRCodCRM], oGDPR:aCols[oGDPR:nAt, nPRCodCRM])}
                                             
    oGDPR:oBrowse:bAdd       := {|| HS_GDAtrib(oGDPR, {{nPRStaReg, "BR_VERMELHO"}}, 3)}
    oGDPR:cFieldOk           := "HS_VDatDes() .And. HS_PRFiOk() .And. HS_SLaudo(.F.) .And. HS_GDAtrib(oGDPR, {{nPRStaReg, 'BR_AMARELO', 'BR_VERDE'}}, 4)"
    oGDPR:oBrowse:bDelete    := {|| HS_GDAtrib(oGDPR, {{nPRStaReg, "BR_CINZA", "BR_VERDE"}}, 5), Iif(HS_DelInci(),{oGDPr:DelLine(),oGDPr:oBrowse:Refresh()},Nil)}
   EndIf
 
   If aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&4-"}) > 0
    aAdd(aOPesq, {"oGDMM", "04"})
    oGDMM := MsNewGetDados():New(aPDesp[1, 1], aPDesp[1, 2], aPDesp[1, 3], aPDesp[1, 4], nGDOpc,,,,, /*nFreeze*/, 99999,,,, oFolDesp:aDialogs[aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&4-"})], aHMM, aCMM)
    oGDMM:oBrowse:Align     := CONTROL_ALIGN_ALLCLIENT
    oGDMM:bChange           := {|| IIf(cAliasMM == "GD5" .And. aRotina[nOpcM24, 3] == 7, HS_CtrlBrw(oGDMM, nMMSeqDes, aAlterNew, aAlterOld), .T.), FS_ChgGD(oGDMM, nMMCodLoc),__cCtrEst := IIF(nMMCodLoc == 0,cLctCodLoc,oGDMM:aCols[oGDMM:nAt, nMMCodLoc])}
    oGDMM:bLinhaOk          := {|| IIF(oGDMM:aCols[oGDMM:nAt, nMMStareg] <> "BR_VERDE",IIF(cAliasMM == "GD5", HS_VldM24(,20,,,oGDMM:aCols[oGDMM:nAt, nMMDatDes]), HS_VDatDes(oGDMM:aCols[oGDMM:nAt, nMMDatDes])),.T.) .AND. HS_VQtdMM(oGDMM:aCols[oGDMM:nAt, nMMQtdDes])}
    oGDMM:oBrowse:bAdd      := {|| HS_GDAtrib(oGDMM, {{nMMStaReg, "BR_VERMELHO"}}, 3)}
    oGDMM:cFieldOk          := "IIF(cAliasMM == 'GD5', HS_VldM24(,20), HS_VDatDes()) .AND. HS_GDAtrib(oGDMM, {{nMMStaReg, 'BR_AMARELO', 'BR_VERDE'}}, 4)"
    oGDMM:oBrowse:bGotFocus := {|| IIf(cAliasMM == "GD5" .And. nOpcM24 == 7, HS_CtrlBrw(oGDMM, nMMSeqDes, aAlterNew, aAlterOld), .T.), __cCtrEst := IIF(nMMCodLoc == 0,cLctCodLoc,oGDMM:aCols[oGDMM:nAt, nMMCodLoc])}  
    oGDMM:oBrowse:beditcol  := {|| __cCtrEst := IIF(nMMCodLoc == 0,cLctCodLoc,oGDMM:aCols[oGDMM:nAt, nMMCodLoc])}
    If cAliasMM == "GE5"
     oGDMM:oBrowse:bDelete := {|| HS_GDAtrib(oGDMM, {{nMMStaReg, "BR_CINZA", "BR_VERDE"}}, 5), oGDMM:DelLine()}
    EndIf 
   EndIf
  
   If aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&5-"}) > 0  
    aAdd(aOPesq, {"oGDTD", "05"})
    oGDTD := MsNewGetDados():New(aPDesp[1, 1], aPDesp[1, 2], aPDesp[1, 3], aPDesp[1, 4], nGDOpc,,,,, /*nFreeze*/, 99999,,,, oFolDesp:aDialogs[aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&5-"})], aHTD, aCTD)
    oGDTD:oBrowse:Align   := CONTROL_ALIGN_ALLCLIENT
    oGDTD:bChange         := {|| FS_ChgGD(oGDTD, nTDCodLoc)}                                                
    oGDTD:bLinhaOk        := {|| IIF(oGDTD:aCols[oGDTD:nAt, nTDStareg] <> "BR_VERDE", HS_VDatDes(oGDTD:aCols[oGDTD:nAt, nTDDatDes]),.T.)}
    oGDTD:oBrowse:bAdd    := {|| HS_GDAtrib(oGDTD, {{nTDStaReg, "BR_VERMELHO"}}, 3)}
    oGDTD:cFieldOk        := "HS_VDatDes() .And. HS_GDAtrib(oGDTD, {{nTDStaReg, 'BR_AMARELO', 'BR_VERDE'}}, 4)"
    oGDTD:oBrowse:bDelete := {|| HS_GDAtrib(oGDTD, {{nTDStaReg, "BR_CINZA", "BR_VERDE"}}, 5), oGDTD:DelLine()}
   EndIf
  
   If aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&7-"}) > 0
    aAdd(aOPesq, {"oGDGe2", "07"})
    oGDGe2 := MsNewGetDados():New(aPDesp[1, 1], aPDesp[1, 2], aPDesp[1, 3], aPDesp[1, 4], nGDOpc,,,,aCpoAltMM, /*nFreeze*/, 99999,,,, oFolDesp:aDialogs[aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&7-"})], aHGe2, aCGe2)
    oGDGe2:oBrowse:Align   := CONTROL_ALIGN_ALLCLIENT
    oGDGe2:oBrowse:bAdd    := {|| HS_GDAtrib(oGDGe2, {{nGe2StaReg, "BR_VERMELHO"}}, 3)}
    oGDGe2:cFieldOk        := "HS_GDAtrib(oGDGe2, {{nGe2StaReg, 'BR_AMARELO', 'BR_VERDE'}}, 4)"
    oGDGe2:oBrowse:bDelete := {|| HS_GDAtrib(oGDGe2, {{nGe2StaReg, "BR_CINZA", "BR_VERDE"}}, 5), oGDGe2:DelLine()}
   EndIf 

   If aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&8-"}) > 0
    aAdd(aOPesq, {"oGDGe3", "08"})
    oGDGe3 := MsNewGetDados():New(aPDesp[1, 1], aPDesp[1, 2], aPDesp[1, 3], aPDesp[1, 4], nGDOpc,,,,aCpoAltPR, /*nFreeze*/, 99999,,,, oFolDesp:aDialogs[aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&8-"})], aHGe3, aCGe3)
    oGDGe3:oBrowse:Align   := CONTROL_ALIGN_ALLCLIENT
    oGDGe3:oBrowse:bAdd    := {|| HS_GDAtrib(oGDGe3, {{nGe3StaReg, "BR_VERMELHO"}}, 3)}
    oGDGe3:cFieldOk        := "HS_GDAtrib(oGDGe3, {{nGe3StaReg, 'BR_AMARELO', 'BR_VERDE'}}, 4)"
    oGDGe3:oBrowse:bDelete := {|| HS_GDAtrib(oGDGe3, {{nGe3StaReg, "BR_CINZA", "BR_VERDE"}}, 5), oGDGe3:DelLine()}
    If FunName() <> "HSPAHM30"
     oGDGe3:oBrowse:bgotfocus  := {|| HS_DefVar("GCS", 1, cM24Par01, aVarDef)} 
     oGDGe3:oBrowse:blostfocus := {|| HS_DefVar("GCS", 1, M->GCY_CODLOC, aVarDef)} 
    EndIf 
   EndIf 
 
   If aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&9-"}) > 0
    aAdd(aOPesq, {"oGDGe8", "09"})
    oGDGe8 := MsNewGetDados():New(aPDesp[1, 1], aPDesp[1, 2], aPDesp[1, 3], aPDesp[1, 4], nGDOpc,,,,aCpoAltPG, /*nFreeze*/, 99999,,,, oFolDesp:aDialogs[aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&9-"})], aHGe8, aCGe8)
    oGDGe8:oBrowse:Align   := CONTROL_ALIGN_ALLCLIENT
    oGDGe8:oBrowse:bAdd    := {|| HS_GDAtrib(oGDGe8, {{nGe8StaReg, "BR_VERMELHO"}}, 3)}
    oGDGe8:cFieldOk        := "HS_GDAtrib(oGDGe8, {{nGe8StaReg, 'BR_AMARELO', 'BR_VERDE'}}, 4)"
    oGDGe8:oBrowse:bDelete := {|| HS_GDAtrib(oGDGe8, {{nGe8StaReg, "BR_CINZA", "BR_VERDE"}}, 5), oGDGe8:DelLine()}
   EndIf

   // AmarraÁ„o plano x acomodaÁ„o
   If aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&6-"}) > 0 //cGcyAtendi # "1"
    aAdd(aOPesq, {"oGDGdd", "06"})
    If aRotina[nOpcM24, 4] <> 3
     cGczCodPla := aCGcz[1, nGczCodPla]
    EndIf
    // Despesas fixas
    FS_M24DF(IIf(aRotina[nOpcM24, 4] <> 3, cGavModelo, ""), .F., oGDGdd, aRotina[nOpcM24, 4] <> 3)
    oGDGdd := MsNewGetDados():New(aPDesp[1, 1], aPDesp[1, 2], aPDesp[1, 3], aPDesp[1, 4], 0,,,,,, Len(aCGdd),,,, oFolDesp:aDialogs[aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&6-"})], aHGDD, aCGDD)
    oGDGdd:oBrowse:Align      := CONTROL_ALIGN_ALLCLIENT
    oGDGdd:oBrowse:BlDblClick := {|| HS_MBDFixa(cGczCodPla, cGavModelo, oGDGdd, nGddCodTxd, nGddPerg)}
   EndIf
  EndIf  
  
  If cGcyAtendi # "1" .And. cGcyAtendi # "3"// 1-Atendimento Ambulatorial e 3-Atendimento Doacao
   // Mapa de Leitos
   oBrwLei := HS_MBrow(oFolAten:aDialogs[2], "GAV", {aPMBrow[1, 1]-10, aPMBrow[1, 2]+2, aPMBrow[1, 4]-6, aPMBrow[1, 3]-20},,,, aCorLeito,,,,,,,,, aCBrwPac)
  EndIf
  
  If cGcyAtendi <> "1" .And. cGcyAtendi <> "3"// 1-Atendimento Ambulatorial e 3-Atendimento Doacao
   // Dados da movimentaÁ„o de leito do atendimento
   oGDGb1 := MsNewGetDados():New(aPMBrow[1, 1]-10, aPMBrow[1, 2]+2, aPMBrow[1, 3]+9, aPMBrow[1, 4]-4, 0,,,,,, 99999,,,, oFolAten:aDialogs[3], aHGb1, aCGb1)
   oGDGb1:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
  EndIf                
  
  If aRotina[nOpcM24, 3] <> 4
   oPPesq	:=	tPanel():New(aPObjs[4, 1], aPObjs[4, 2],, oFolAten:aDialogs[1],,,,,, aPObjs[4, 3], aPObjs[4, 4])
   oPPesq:Align := CONTROL_ALIGN_BOTTOM  

   aSort(aOPesq,,, {| X, Y | X[2] < Y[2]})
   oFolDesp:bChange:= {|| HS_GDPesqu(,, &(aOPesq[oFolDesp:nOption, 1]), oPPesq, 001, .T.) }
  
   HS_GDPesqu(,, &(aOPesq[oFolDesp:nOption, 1]), oPPesq, 001, .T.)
  EndIf
  
   
 //ChkNewDay(@oDlgAten, .F., "HS_TesteDB"), ;
 Activate MsDialog oDlgAten ON INIT {ChkNewDay(@oDlgAten, .F., "HS_CposM24"), ;
                                     EnChoiceBar(oDlgAten, {|| nOpcAten := 1, IIf(FS_AtenOk(aGetsGcy, aTelaGcy, nOpcM24, aCposObr), oDlgAten:End(), nOpcAten := 0)}, ;
                                                           {|| nOpcAten := 0, oDlgAten:End()},, aBtnBar), ;
                                     IIf(!FS_LstAgd(nOpcM24), oDlgAten:End(), .T.)}

 If aRotina[nOpcM24, 3] == 7
  Inclui := .T.
 EndIf

 IF nOpcAten == 0
  FS_RetLei()
  
  While __lSx8
   RollBackSxe()
  End            
 Else  
  If aRotina[nOpcM24, 4] # 2 // Caso n„o seja consulta entra na funÁ„o de gravaÁ„o
   If aRotina[nOpcM24, 3] <> 4
    If (nPosGD := aScan(aGczGd, {| aVet | aVet[1] == oGDGcz:nAt})) == 0
     aAdd(aGczGd, {oGDGcz:nAt, {}, {}, {}, {}, {}, {}})
     nPosGD := Len(aGczGd)
    EndIf
           
    If cGcyAtendi # "0" .Or. (cGcyAtendi == "0" .And. lOrigemExt) // 0-InternaÁ„o        
     aGczGd[nPosGD, 2] := aClone(oGDMM:aCols)
     aGczGd[nPosGD, 3] := aClone(oGDTD:aCols)  
     aGczGd[nPosGD, 4] := aClone(oGDPR:aCols) 
    EndIf

    If cGcyAtendi == "0"
     aGczGd[nPosGD, 5] := aClone(oGDGE2:aCols)
     aGczGd[nPosGD, 6] := aClone(oGDGE3:aCols)
     aGczGd[nPosGD, 7] := aClone(oGDGE8:aCols)
    Endif 
   
    For nForGuia := 1 To Len(aGczGD)
     aCDesp := aClone(aGczGD[nForGuia, 2])
    
     For nForMM := 1 To Len(aCDesp)
   
      If aCDesp[nForMM, nMMStaReg] <> "BR_VERDE" .And. ;
         (aConEst:= HS_CONEST(aCDesp[nForMM, nMMCodDes], FS_RetSet(cAliasMM, nMMSeqDes, nMMCodLoc, cLctCodLoc, nForMM, aCDesp))[1]) .And. ;
         IIf(FunName() == "HSPAHP12", cMovest == "S", .T.) // Validacao da movimentacao do estoque para auditoria
    
       If aScan(aMLocksSb2, aCDesp[nForMM, nMMCodDes] + cGcsArmSet) == 0
        aAdd(aMLocksSb2, aCDesp[nForMM, nMMCodDes] + cGcsArmSet)
       EndIf
     
      If aScan(aMLocksSb3, aCDesp[nForMM, nMMCodDes]) == 0 
       aAdd(aMLocksSb3, aCDesp[nForMM, nMMCodDes])
      EndIf
     
      EndIf 
    
     Next 
    Next  
   EndIf
     
   If Len(aMLocksSb2) > 0
    aSort(aMLocksSb2,,, {| X, Y | X < Y})
   EndIf 
  
   If Len(aMLocksSb3) > 0
    aSort(aMLocksSb3,,, {| X, Y | X < Y})
   EndIf 
   
   If IIf(Len(aMLocksSb2) > 0, MultLock("SB2", aMLocksSb2, 1), .T.) .And. ;
      IIf(Len(aMLocksSb3) > 0, MultLock("SB3", aMLocksSb3, 1), .T.)
    
    Begin Transaction
   
     FS_GrvM24(nOpcM24)
    
    End Transaction 
  
    While __lSx8
     ConfirmSx8()
    End  
   
    lFichas := .F.           
    If cGcyAtendi == "0"    //Internacao
     If nOpcM24 == 3 .Or. nOpcM24 == 13
      lFichas := .T.
     EndIf
    ElseIf cGcyAtendi == "1"  //Ambulatorio
     If nOpcM24 == 3 .Or. nOpcM24 == 13
      lFichas := .T.
     EndIf    
    ElseIf cGcyAtendi == "2"   //Pronto Atendimento
     If nOpcM24 == 3 
      lFichas := .T.
     EndIf      
    ElseIf cGcyAtendi == "3"   //Atendimento Doacao
     If aRotina[nOpcM24, 4] == 3 .Or. aRotina[nOpcM24, 4] == 13
      lFichas := .T.
     EndIf                        
   EndIf 
   
   If lFichas 
    GDN->(dbSetOrder(1))
    If GDN->(DbSeek(xFilial("GDN") + M->GCY_LOCATE))
  
	 			HSPAHP44(.T., GCY->GCY_LOCATE, {{"GBH", 1, M->GCY_REGGER}})
    		 			
    EndIf 
   EndIf
   
   If lOrc //Atualiza orcamento 
    DBSelectArea("GO0")
    DbSetOrder(1) //NUMORC
    DbSeek(xFilial("GO0") + cGO0NumOrc)
    RecLock("GO0", .F.)
     GO0->GO0_STATUS := "1" //Confirmado
     GO0->GO0_REGATE := M->GCY_REGATE   
     GO0->GO0_REGGER := M->GCY_REGGER   
    MsUnLock()
   EndIf
   
  EndIf 
 EndIf 
EndIf                  
 
 DbSelectArea("GCY")      
 SetKey(VK_F4 , bKeyF4 )
 SetKey(VK_F5 , bKeyF5 )
 SetKey(VK_F7 , bKeyF7)   
 SetKey(VK_F12, bKeyF12)   
 cGcyAtendi := cGcyAtOrig  
 cGcsTipLoc := cGcsTLOld 
 
 If StrZero(nOpcM24, 2) $ "08/10"
  MBrChgLoop(.F.)
 EndIf
Return(nOpcAten == 1)   
/******************************************************************************************************************/
Static Function FS_LstAgd(nOpcM24)
  // Agenda ambulatorial, Cirurgica e Doacao
  If cGcyAtendi == "1" .And. aRotina[nOpcM24, 3] == 3 .Or. ; // 3-RecepÁ„o da agenda ambulatorial
     cGcyAtendi == "0" .And. aRotina[nOpcM24, 3] == 3 .Or. ; // 3-RecepÁ„o Cirurgica
     cGcyAtendi == "3" .And. aRotina[nOpcM24, 3] == 3        // 3-Doacao     
   If !HS_LstAgd(cM24Par01, dDataBase, IIf(cGcyAtendi == "0", "GMJ", "GM8")) // Busca pacientes agendados.
    Return(.F.)
   EndIf       
   oEncGcy:Refresh()
  EndIf
Return(.T.)  

Static Function FS_GrvM24(nOpcM24) 
 
 If aRotina[nOpcM24, 4] == 3 // Incluis„o
 
  M->GCY_REGATE := HS_VSxeNum("GCY", "M->GCY_REGATE", 1)
  ConfirmSx8()
 ElseIf GCY->GCY_REGATE <> M->GCY_REGATE
  
  DbSelectArea("GCY")
  DbSetOrder(1)
  DbSeek(xFilial("GCY") + M->GCY_REGATE) 
 EndIf 
 
 DbSelectArea("GBH")
 DbSetOrder(1) //GBH_FILIAL+GBH_CODPAC
 If DbSeek(xFilial("GBH") + M->GCY_REGGER) .And. GBH->GBH_IDPATE <> "1"
  RecLock("GBH", .F.)
   GBH->GBH_IDPATE := "1"
  MsUnlock()
 EndIf 
    
 DbSelectArea("GCY")
 RecLock("GCY", aRotina[nOpcM24, 4] == 3)
  HS_GrvCpo("GCY")
  GCY->GCY_CODUSU := cUsu  
 MsUnLock()
 
 If cGcyAtendi == "3"
  FS_GrvCol(nOpcM24) // Gera Coleta
 EndIf
 
 If (cGcyAtendi == "1" .And. aRotina[nOpcM24, 4] == 3) // 3-Agenda Ambulatorial
  DbSelectArea("GM8")
  DbSetOrder(1)
  If DbSeek(xFilial("GM8") + cAgdCodAge) //GM8/1
   RecLock("GM8", .F.)
    GM8->GM8_STATUS := "3" // Atendido
    GM8->GM8_REGATE := M->GCY_REGATE
   MsUnLock()
  EndIf
 ElseIf (cGcyAtendi == "0" .And. aRotina[nOpcM24, 4] == 3) // 3-Agenda Cirurgica
  DbSelectArea("GMJ")
  DbSetOrder(1)
  If DbSeek(xFilial("GMJ") + cAgdCodAge) //GMJ/1
   RecLock("GMJ", .F.)
    GMJ->GMJ_STATUS := "3" // Atendido
    GMJ->GMJ_REGATE := M->GCY_REGATE
   MsUnLock()
  EndIf
 Endif
 
 // 4-AlteraÁ„o 
 // 10-Transferencia de Leito(InternaÁ„o) ou Tranferencia AMB/PA para internaÁ„o
 If aRotina[nOpcM24, 3] <> 4  
  If !(StrZero(aRotina[nOpcM24, 3],2) $ "04/10") 
   FS_GrvGuia(aRotina[nOpcM24, 4] == 3, nOpcM24)
  EndIf 
 EndIf 
 
 If cGcyAtendi <> "1" // Atendimento Ambulatorial      
  If aRotina[nOpcM24, 4] == 3 .And. !Empty(M->GCY_CODLOC) .And. !Empty(M->GCY_QUAINT)
   DbSelectArea("GAV")
   DbSetOrder(1)
   If DbSeek(xFilial("GAV") + M->GCY_CODLOC + M->GCY_QUAINT + M->GCY_LEIINT)
    HS_GrvMovH(M->GCY_REGATE, M->GCY_CODLOC, M->GCY_QUAINT, M->GCY_LEIINT, "0", M->GCY_DATATE, M->GCY_HORATE,,,,, .F.)
    HS_GTxdFix(M->GCY_CODLOC, M->GCY_REGATE, cGczCodPla, oGDGdd:aCols, nGddPerg, nGddCodTxd, nGddQtde, M->GCY_DATATE)
   Endif 
  EndIf
 EndIf                   
       
 If aRotina[nOpcM24, 4] == 3 // Inclus„o 
  HS_GEndPro(M->GCY_LOCATE, M->GCY_REGGER, M->cGcyAtendi)
 EndIf 
Return(Nil)

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥FS_GrvGuia∫ Autor ≥ Jose Orfeu         ∫ Data ≥  18/11/04   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Grava guias do atendimento                                 ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ Administracao Hospitalar                                   ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function FS_GrvGuia(lInclui, nOpcM24)
 Local nForGcz := 0, cAliasOld := Alias(), nPosGD := 0, lFound := .F., nPosGPar := 0 
 Local aCtrlVias := {}, aDespExcec := {{cAliasMM, {}}, {cAliasTD, {}}, {cAliasPR, {}}}, cGa9TipCon := ""
 Local nUGcz := Len(oGDGcz:aHeader) + 1
 
 For nForGcz := 1 To Len(oGDGcz:aCols)          
  DbSelectArea("GCZ")
  DbSetOrder(1)
  lFound := IIf(!Empty(oGDGcz:aCols[nForGcz, nGczNrSeqG]) .And. !lInclui, DbSeek(xFilial("GCZ") + oGDGcz:aCols[nForGcz, nGczNrSeqG]), .F.)
  
  If FunName() == "HSPAHP12" .And. lFound .And. oGDGcz:aCols[nForGcz, nGczStatus] > "2"
   Loop
  EndIf
  
  If !oGDGcz:aCols[nForGcz, nUGCZ]
   If !lFound
    M->GCZ_NRSEQG := HS_VSxeNum("GCZ", "M->GCZ_NRSEQG", 1)
    ConfirmSx8()
   Else
    M->GCZ_NRSEQG := oGDGcz:aCols[nForGcz, nGczNrSeqG]
   EndIf 

   nPosGD := aScan(aGczGd, {| aVet | aVet[1] == nForGcz})                                           
   
   RecLock("GCZ", !lFound)
    HS_GRVCPO("GCZ", oGDGcz:aCols, oGDGcz:aHeader, nForGcz)
    GCZ->GCZ_FILIAL := xFilial("GCZ")
    GCZ->GCZ_NRSEQG := M->GCZ_NRSEQG
    GCZ->GCZ_REGATE := M->GCY_REGATE
    GCZ->GCZ_REGGER := M->GCY_REGGER
    GCZ->GCZ_NOME   := M->GCY_NOME
    GCZ->GCZ_CODCON := HS_IniPadr("GCM", 2, oGDGcz:aCols[nForGcz, nGCZCODPLA], "GCM_CODCON",,.F.)
    If cAliasMM == "GE5"
     // Se o alias dos Mat/Meds for GE5 significa que a rotina esta sendo chamado da rotina de faturamento
     // portanto grava a guia diretamento no faturamento.
     GCZ->GCZ_STATUS := "2"
    EndIf                           
    GCZ->GCZ_DATATE := M->GCY_DATATE
    GCZ->GCZ_ATENDI := M->GCY_ATENDI
    GCZ->GCZ_LOCATE := M->GCY_LOCATE
    GCZ->GCZ_CANCEL := "0"
    GCZ->GCZ_LOGARQ := HS_LogArq()
   MsUnlock()                                    
   
   If cGcyAtendi # "0" .Or. (cGcyAtendi == "0" .And. lOrigemExt) // 0-InternaÁ„o                        
    If (cGa9TipCon := HS_RCfgCP(GCZ->GCZ_CODCON, GCZ->GCZ_CODPLA, "_TIPCON")) == "1" // 1-Particular
     nPosGPar := nPosGD
    EndIf
    
    HS_GrvMM(cAliasMM, nPosGD, lInclui, nOpcM24, @aDespExcec, cGa9TipCon)                                                                                        
    HS_GrvGD(cAliasTD, 1, nPosGD, 3, oGDTD:aHeader, "M->" + PrefixoCpo(cAliasTD) + "_SEQDES", lInclui, nTDSeqDes, nTDCodDes, nTDCodLoc,, @aDespExcec, cGa9TipCon, nTDStaReg)
    HS_GrvGD(cAliasPR, 1, nPosGD, 4, oGDPR:aHeader, "M->" + PrefixoCpo(cAliasPR) + "_SEQDES", lInclui, nPRSeqDes, nPRCodDes, nPRCodLoc, @aCtrlVias, @aDespExcec, cGa9TipCon, nPRStaReg)
   EndIf
   
   If cGcyAtendi == "0"
    HS_GrvGD("GE2", 1, nPosGD, 5, oGDGE2:aHeader, "M->GE2_SEQDES", lInclui, nGe2SeqDes, nGe2CodDes,,,,, nGe2StaReg)
    HS_GrvGD("GE3", 1, nPosGD, 6, oGDGE3:aHeader, "M->GE3_SEQDES", lInclui, nGe3SeqDes, nGe3CodDes,,,,, nGe3StaReg)
    HS_GrvGD("GE8", 1, nPosGD, 7, oGDGE8:aHeader, "M->GE8_SEQDES", lInclui, nGe8SeqDes, nGe8CodCrm,,,,, nGe8StaReg)
   EndIF
  Else        
   If lFound
    If cGcyAtendi # "0" .Or. (cGcyAtendi == "0" .And. lOrigemExt) // 0-InternaÁ„o
     // Verificar esquema de devoluÁ„o 
     //FS_DelGD(cAliasMM, 2, M->GCZ_NRSEQG, cPrefiMM + "_NRSEQG == '" + GCZ->GCZ_NRSEQG + "'")
     FS_DelGD(cAliasTD, 2, GCZ->GCZ_NRSEQG, cPrefiTD + "_NRSEQG == '" + GCZ->GCZ_NRSEQG + "'")
     FS_DelGD(cAliasPR, 2, GCZ->GCZ_NRSEQG, cPrefiPR + "_NRSEQG == '" + GCZ->GCZ_NRSEQG + "'")
    EndIf
    
    If cGcyAtendi == "0"
     FS_DelGD("GE2", 2, GCZ->GCZ_NRSEQG, "GE2->GE2_NRSEQG == '" + GCZ->GCZ_NRSEQG + "'")
     FS_DelGD("GE3", 2, GCZ->GCZ_NRSEQG, "GE3->GE3_NRSEQG == '" + GCZ->GCZ_NRSEQG + "'")
     FS_DelGD("GE8", 2, GCZ->GCZ_NRSEQG, "GE8->GE8_NRSEQG == '" + GCZ->GCZ_NRSEQG + "'")      
    EndIf 
    
    RecLock("GCZ", .F., .F.)
     DbDelete()
    MsUnLock()             
    WriteSx2("GCZ")
   Endif 
  Endif
 Next       
  
 // Caso tenha despesas que est„o definidas como exceÁ„o para o convenio da guia 
 // cria uma nova guia com convenio definido como particular para lanÁar as despesas
 // aDespExcec := {{cAliasMM, {}}, {cAliasTD, {}}, {cAliasPR, {}}}
 If (Len(aDespExcec[1][2]) > 0 .Or. Len(aDespExcec[2][2]) > 0 .Or. Len(aDespExcec[3][2]) > 0) .And. ;
    (cGcyAtendi # "0" .Or. (cGcyAtendi == "0" .And. lOrigemExt)) // 0-InternaÁ„o
  If nPosGPar > 0 .Or. HS_IGuiaP(M->GCY_REGATE, M->GCY_REGGER, IIf(cAliasMM == "GE5", "2", "0"), M->GCY_ATENDI, M->GCY_DATATE, M->GCY_LOCATE)
                       
   If nPosGPar == 0
    aAdd(aGczGd, {Len(aGczGD)+1, {}, {}, {}, {}, {}, {}})
    nPosGPar := Len(aGczGD)
   EndIf 
   
   aGczGd[nPosGPar, 2] := aClone(aDespExcec[1][2]) // Materiais e Medicamentos                  
   aGczGd[nPosGPar, 3] := aClone(aDespExcec[2][2]) // Taxas e Diarias
   aGczGd[nPosGPar, 4] := aClone(aDespExcec[3][2]) // Procedimentos
   
   HS_GrvMM(cAliasMM, nPosGPar, lInclui, nOpcM24)
   HS_GrvGD(cAliasTD, 1, nPosGPar, 3, oGDTD:aHeader, "M->" + PrefixoCpo(cAliasTD) + "_SEQDES", lInclui, nTDSeqDes, nTDCodDes, nTDCodLoc,,,, nTDStaReg)
   HS_GrvGD(cAliasPR, 1, nPosGPar, 4, oGDPR:aHeader, "M->" + PrefixoCpo(cAliasPR) + "_SEQDES", lInclui, nPRSeqDes, nPRCodDes, nPRCodLoc, @aCtrlVias,,, nTDStaReg)
  EndIf 
 EndIf
                    
 If cGcyAtendi # "0" .Or. (cGcyAtendi == "0" .And. lOrigemExt) // 0-InternaÁ„o
  HS_CalcVias(aCtrlVias, cAliasPR, {1, IIf(cAliasPr == "GD7", 5, 7)}, cPrefiPR + "_COEDES", cPrefiPR + "_SPRINC", cPrefiPR + "_SEQDES") // Efetua calculo de vias
 EndIf 
 
 DbSelectArea(cAliasOld)
Return(Nil)   

Function HS_GrvGD(cAlias, nOrdem, nPosGD, nDesp, aHGD, cCpoCh, lInclui, nGDSeqDes, nGDCodDes, nGDCodLoc, aCtrlVias, aDespExcec, cGa9TipCon, nGDStaReg, aCGd)
 Local nForGD := 0, lFound := .F., aRValDes := {}, aRCrdMed := {}, cSPrinc := "", cAtPrinc := "XXXXXX"
 Local cPArq :=  cAlias + "->" + PrefixoCpo(cAlias), cCodLoc := "", nLSPrinc := 0
 Local aRAtoMed  := {}, nPosVias := 0, nUGD := Len(aHGD) + 1
 Local aTabPre   := {}, nIncidProc := 0, cCodDes := "", dDatDes := Nil
 Local nQtDigInc := 0 , cSTmpPrinc := ""
  
 If cAlias == cAliasPR
  nLSPrinc := HS_CfgSx3(oGDPR:aHeader[nPRSPrinc, 2])[SX3->(FieldPos("X3_TAMANHO"))]
 EndIf 
 
 Default aCGd := aClone(aGczGD[nPosGD, nDesp])
 
 For nForGD := 1 To Len(aCGd)
  If aCGD[nForGD, nGDStaReg] <> "BR_VERDE" .And. !Empty(aCGd[nForGD, nGDCodDes])
   DbSelectArea(cAlias)
   DbSetOrder(nOrdem)
   lFound := IIf(!Empty(aCGd[nForGd, nGdSeqDes]) .And. !lInclui, DbSeek(xFilial(cAlias) + aCGd[nForGd, nGdSeqDes]), .F.)
      
   If !(cAlias $ "GE2/GE3/GE8")
    If lFound
     cCodLoc := IIf(nGDCodLoc > 0 .And. !Empty(aCGd[nForGD, nGDCodLoc]), aCGd[nForGD, nGDCodLoc], &(cPArq + "_CODLOC"))
    Else 
     cCodLoc := IIf(nGDCodLoc > 0 .And. !Empty(aCGd[nForGD, nGDCodLoc]), aCGd[nForGD, nGDCodLoc], cLctCodLoc)
    EndIf 
   EndIf 
   
   If !aCGd[nForGD, nUGD]
    If     cAlias == cAliasTD
     aRValDes := HS_RValTD(aCGd[nForGD, nGDCodDes], GCZ->GCZ_CODPLA, cCodLoc,, aCGd[nForGD, nTDDatDes])
    ElseIf cAlias == cAliasPR 
     If aCGd[nForGD, nPROriDes] == "2" // 2-Incidencia
      //Procurar o procedimento que gerou a incidÍncia
      cSTmpPrinc := IIf(!Empty(aCGd[nForGD, nPRSPrinc]), aCGd[nForGD, nPRSPrinc], StrZero(aCGd[nForGD, aHGD[nPRSPrinc, 4]]))
      If (nPIncide := aScan(aCGd, {| aVet | aVet[nPRSPrinc] == cSTmpPrinc .And. aVet[nPROriDes] <> "2"})) <> 0
      
       cCodDes   := aCGd[nPIncide, nGDCodDes]
       dDatDes   := IIf(nPRDatDes > 0 .And. !Empty(aCGd[nPIncide, nTDDatDes]), aCGd[nPIncide, nTDDatDes], dDataBase)
       nQtDigInc := IIf(nPrIncide > 0 .And. !Empty(aCGd[nPIncide, nPrIncide]), aCGd[nPIncide, nPrIncide], 0)
      
       aTabPre    := HS_RTabPre("GC6", GCZ->GCZ_CODPLA, cCodDes, dDatDes)
       nIncidProc := HS_IniPadr("GA7", 1, cCodDes, "GA7_INCIDE",,.F.)
      
       DbSelectArea("GAU")
       DbSetOrder(2)
       DbSeek(xFilial("GAU") + aTabPre[1] + GA7->GA7_CODGPP)
      
       aRValDes := HS_RValPr(aCGd[nForGD, nGDCodDes], GCZ->GCZ_CODPLA, cCodLoc, aCGd[nForGD, nPRHorDes], aCGd[nForGD, nPRUrgDes], aCGd[nForGD, nPRCodCrm], aCGd[nForGD, nPRCODATO], {cGcyAtendi, M->GCY_ATORIG, M->GCY_IDADE},, aCGd[nForGD, nPRDatDes], {GAU->GAU_FORVAL, cCodDes, nQtDigInc, nIncidProc})
      
       cSTmpPrinc := ""
       
      EndIf
      
     Else // Nao eh incidencia
      aRValDes := HS_RValPr(aCGd[nForGD, nGDCodDes], GCZ->GCZ_CODPLA, cCodLoc, aCGd[nForGD, nPRHorDes], aCGd[nForGD, nPRUrgDes], aCGd[nForGD, nPRCodCrm], aCGd[nForGD, nPRCODATO], {cGcyAtendi, M->GCY_ATORIG, M->GCY_IDADE},, aCGd[nForGD, nPRDatDes])
     EndIf
    EndIf
    
    // Para permitir a gravaÁ„o do valor da despesa digitado pelo usu·rio
    If     cAlias == "GE7" .Or. (FunName() == "HSPAHP12" .And. cAlias == "GD7")
     If nPRValDes > 0
      aRValDes[2][1][1] := aCGd[nForGD, nPRValDes]
     EndIf
     
     If nPRVFilme > 0 
      aRValDes[2][3]    := aCGd[nForGD, nPRVFilme]
     EndIf                                     
     
     If nPRPgtMed > 0 
      aRValDes[9][1]    := aCGd[nForGD, nPRPgtMed]
     EndIf
    ElseIf cAlias == "GE6" .And. nTDValDes > 0
     aRValDes[2] := aCGd[nForGD, nTDValDes]
    EndIf
                                                           
    //( Se for Taxa/Diaria ou Procedimento ) o Tipo do Convenio for 0-Convenio a despesa for uma exceÁ„o e fatura para particular
    // Armazena matriz para lanÁar na guia de despesas particulares.
    If (cAlias == cAliasTD .Or. cAlias == cAliasPR) .And. cGa9TipCon == "0" .And. aRValDes[4][1] .And. aRValDes[4][2] == "1"
     aAdd(aDespExcec[IIf(cAlias == cAliasTD, 2, 3)][2], aClone(aCGd[nForGD]))
     Loop
    EndIf
                                   
    If !lFound
     &(cCpoCh) := HS_VSxeNum(cAlias, cCpoCh, nOrdem)
     ConfirmSx8()
    Else
     &(cCpoCh) := aCGd[nForGd, nGdSeqDes]
    EndIf 
 
    If cAlias == cAliasPR // Se for procedimento grava matriz para calculo de vias de acesso  
     aRAtoMed := HS_RAtoMed(1, aCGd[nForGD, nPRCodAto] + "1", .T.) // 1-Ativo
     If aRValDes[13] .And. !Empty(aCGd[nForGD, nPRCodVia]) .And. (Empty(aCGd[nForGD, nPRCodAto]) .Or. aRAtoMed[3] $ "05") // 0-Cirurgi„o e 5-Anestesista
      If (nPosVias := aScan(aCtrlVias, {| aVet | aVet[1] == aCGd[nForGD, nPRDatDes] .And. aVet[2] == aCGd[nForGD, nPRCodCrm]})) == 0
       aAdd(aCtrlVias, {aCGd[nForGD, nPRDatDes], aCGd[nForGD, nPRCodCrm], aRAtoMed[3], {}})
       nPosVias := Len(aCtrlVias)
      EndIf
      aAdd(aCtrlVias[nPosVias][4], {aRValDes[2][1][1] + aRValDes[2][2], aCGd[nForGD, nPRCodVia], &(cCpoCh), 0})
     EndIf 
    EndIf 
    
    RecLock(cAlias, !lFound)
     HS_GRVCPO(cAlias, aCGd, aHGD, nForGD)
     &(cPArq + "_FILIAL") := xFilial(cAlias)
     &(cPArq + "_SEQDES") := &(cCpoCh)
     &(cPArq + "_NRSEQG") := GCZ->GCZ_NRSEQG    
     &(cPArq + "_REGATE") := GCZ->GCZ_REGATE
     
     If cAlias $ "GD6/GD7"
      &(cPArq + "_FATPAR") := aRValDes[4][2]
     ElseIf cAlias == "GE7"
      &(cPArq + "_CODCON") := GCZ->GCZ_CODCON
     EndIf 
     
     If !(cAlias $ "GE2/GE3/GE8")
      &(cPArq + "_CODLOC") := cCodLoc
      &(cPArq + "_VALDES") := IIf(cAlias == cAliasPR, aRValDes[2][1][1], aRValDes[2])
      &(cPArq + "_PCUDES") := aRValDes[3]
      &(cPArq + "_GLODES") := IIf(aRValDes[4][1], "2", "0")
      &(cPArq + "_LOGARQ") := HS_LogArq()
     EndIf 
     
     If cAlias == cAliasPR                  
      If Empty(aCGd[nForGD, nPRSeqDes])
       If aCGd[nForGD, nPRSPrinc] == StrZero(nForGD, nLSPrinc)
        cSPrinc  := &(cCpoCh)             
        cAtPrinc := StrZero(nForGD, nLSPrinc)
        &(cPrefiPR + "_SPRINC") := cSPrinc
       ElseIf aCGd[nForGD, nPRSPrinc] == cAtPrinc
        &(cPrefiPR + "_SPRINC") := cSPrinc
       EndIf 
      EndIf                                       
      &(cPrefiPR + "_CODPRE") := aRValDes[14]
      &(cPrefiPR + "_COEFAM") := aRValDes[2][1][2]
      &(cPrefiPR + "_COEDES") := IIf(nPRCoeDes > 0, aCGd[nForGD, nPRCoeDes], aRValDes[16][02])
      &(cPrefiPR + "_URGDES") := aRValDes[2][14]
      &(cPrefiPR + "_COECHP") := aRValDes[2][10]
      &(cPrefiPR + "_QTDCHP") := aRValDes[2][11]
      &(cPrefiPR + "_VLRCOS") := aRValDes[2][24]
      &(cPrefiPR + "_PGTMED") := aRValDes[9][1]
      &(cPrefiPR + "_COECHM") := aRValDes[9][aRValDes[11]]
      &(cPrefiPR + "_REPAMB") := aRValDes[9][aRValDes[10]]
      
      If cMV_AteSus == "S" // Se atende SUS
       If GCZ->GCZ_CODPLA == __cCodBPA // Se atende SUS e o tipo de plano eh BPA
        
        &(cPrefiPR + "_CDGATE") := Iif (Empty(&(cPrefiPR + "_CDGATE")), aRValDes[15][2][1], &(cPrefiPR + "_CDGATE"))
        &(cPrefiPR + "_CDTATE") := Iif (Empty(&(cPrefiPR + "_CDTATE")), aRValDes[15][3][1], &(cPrefiPR + "_CDTATE"))
       EndIf
       If GCZ->GCZ_CODPLA == __cCodBPA .Or. GCZ->GCZ_CODPLA == __cCodPAC  // Se atende SUS e eh BPA ou APAC
        &(cPrefiPR + "_CDAPRO") := Iif (Empty(&(cPrefiPR + "_CDAPRO")), aRValDes[15][1][1], &(cPrefiPR + "_CDAPRO"))
        &(cPrefiPR + "_CODCID") := Iif (Empty(&(cPrefiPR + "_CODCID")), aRValDes[15][4][1], &(cPrefiPR + "_CODCID"))
       EndIf
      EndIf               
      
      If     aRValDes[9][14] > 0 // Caso o credenciamento possua valor fixo de repasse ou por tabela de preÁo diferente
       &(cPrefiPR + "_VALREP") := aCGd[nForGD, nPRQtdDes] * aRValDes[9][14]
      ElseIf aRValDes[9][aRValDes[11]] > 0 // Caso o credenciamento possua coeficiente fixo de repasse
       &(cPrefiPR + "_VALREP") := (aCGd[nForGD, nPRQtdDes] * (aRValDes[2][11] * aRValDes[9][aRValDes[11]]))
      Else // Repasse por percentual
       &(cPrefiPR + "_VALREP") := (aCGd[nForGD, nPRQtdDes] * ((aRValDes[2][1][1] * aRValDes[9][aRValDes[10]]) / 100))
      EndIf 
      
      &(cPrefiPR + "_VCUSOP") := aRValDes[2][2]
      &(cPrefiPR + "_VFILME") := aRValDes[2][3] 
     EndIf
    MsUnlock()
    
    If cAlias == cAliasPR .And. nPRSLaudo > 0 .And. !lFound .And. aCGd[nForGD, nPRSLaudo] == "1" // 1-Sim p/ Solicitacao de Laudo 
     HS_GSLaudo(GCZ->GCZ_REGATE, GCY->GCY_NOME, aCGd[nForGD, nGDCodDes], aCGd[nForGD, nPRCodCrm], aCGd[nForGD, nPRCrmLau], cCodLoc, &(cCpoCh))
    EndIf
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
Return(Nil)                          

Static Function FS_DelGD(cAlias, nOrdem, cChave, cCond)
 cCond := StrTran(cCond, cAlias + "->", "")
 cCond := StrTran(cCond, "==", "=")
 cCond := StrTran(cCond, ".", "")
 TCSQLExec("UPDATE " + RetSqlName(cAlias) + " SET D_E_L_E_T_ = '*' WHERE " + PrefixoCpo(cAlias) + "_FILIAL = '" + xFilial(cAlias) + "' AND " + cCond)
Return(Nil)                          

Function HS_GrvMM(cAlias, nPosGd, lInclui, nOpcM24, aDespExcec, cGa9TipCon, aCDesp)

 Local nForMM := 0, lFound := .F., aRValDes := {}
 Local nQtdSol := 0, nQtdDev := 0, cCodDev := "", aIDevSet := {}, aIDevFar := {}            
 Local nUMM := Len(oGDMM:aHeader) + 1
 Local aIteSol := {} 
 Local lVldMM  := .T.
 Local lM24    := FunName() == "HSPAHM24"
 
 Default aCDesp := aClone(aGczGD[nPosGD, 2])
 
 For nForMM := 1 To Len(aCDesp) 
 
  If aCDesp[nForMM, nMMStaReg] <> "BR_VERDE" .And. !Empty(aCDesp[nForMM, nMMCodDes])
   DbSelectArea(cAlias)
   DbSetOrder(1)
   lFound := IIf(!Empty(aCDesp[nForMM, nMMSeqDes]) .And. !lInclui, DbSeek(xFilial(cAlias) + aCDesp[nForMM, nMMSeqDes]), .F.)
   lVldMM := IIF(lM24, IIf(aRotina[nOpcM24, 3] == 7 .And. nMMQDevol > 0, aCDesp[nForMM, nMMQDevol] == 0, .T.), .T.)
   
   If lVldMM .And. !aCDesp[nForMM, nUMM]
    aRValDes := HS_RValMM(GCZ->GCZ_CODPLA, aCDesp[nForMM, nMMCodDes], cGcsArmSet,, aCDesp[nForMM, nMMDatDes])
    
    // Para permitir a gravaÁ„o do valor da despesa digitado pelo usu·rio
    If cAliasMM == "GE5"
     aRValDes[2] := aCDesp[nForMM, nMMValDes]
    EndIf
    
    //Se o Tipo do Convenio for 0-Convenio e a despesa for uma exceÁ„o e fatura particular
    // Armazena matriz para lanÁar na guia de despesas particulares.
    If cGa9TipCon == "0" .And. aRValDes[4][1] .And. aRValDes[4][2] == "1"
     aAdd(aDespExcec[1][2], aClone(aCDesp[nForMM]))
     Loop
    EndIf
    
    nQtdSol := FS_MovEst(cAlias, aCDesp, nForMM, aRValDes, lFound)
    If nQtdSol > 0 .And. !lFound
     aAdd(aIteSol, {nForMM, nQtdSol})
    EndIf
   Else
    If lFound 
     nQtdDev := IIf(nMMQDevol == 0 .Or. aCDesp[nForMM, nMMQDevol] == 0, aCDesp[nForMM, nMMQtdDes], aCDesp[nForMM, nMMQDevol])
     cCodDev := IIf(!Empty(aCDesp[nForMM, nMMProAlt]), aCDesp[nForMM, nMMProAlt], aCDesp[nForMM, nMMCodDes])
                              
     If cAliasMM == "GE5" .Or. Empty(&(cPrefiMM + "_SOLICI"))
      RecLock(cAlias, .F., .F.)
       If nQtdDev == &(cPrefiMM + "_QTDDES")
        DbDelete()
      	Else
        &(cPrefiMM + "_QTDDES") -= nQtdDev        
	      EndIf
       MsUnLock() 
       aAdd(aIDevSet, {nForMM, nQtdDev, cCodDev, "", ""})
     Else 
       aAdd(aIDevFar, {nForMM, nQtdDev, cCodDev, &(cPrefiMM + "_SOLICI"), &(cPrefiMM + "_ITESOL")})
     EndIf 
    Endif 
   EndIf 
  EndIf
 Next 
 
 If cAliasMM == "GD5" .And. Len(aIteSol) > 0
  FS_IncSol(aCDesp, aIteSol)
 EndIf
 
 If cAliasMM == "GD5" .And. Len(aIDevSet) > 0 .Or. Len(aIDevFar) > 0
  FS_IncDev(aCDesp, {aIDevSet, aIDevFar})
 EndIf
Return(Nil)                          

Static Function FS_MovEst(cAlias, aCDesp, nForMM, aRValDes, lFound)
 Local aArea     := GetArea(), aConEst := {}
 Local nLcto     := 0, aMovEst := {}
 Local aQtdLcto  := {}, nQtdLcto := 0, cCodLoc := ""
 Local nTQtdLcto := aCDesp[nForMM, nMMQtdDes]
 Local cCodDes   := IIf(!Empty(aCDesp[nForMM, nMMProAlt]), aCDesp[nForMM, nMMProAlt], aCDesp[nForMM, nMMCodDes])
 Local cMovest   := UPPER(GetMv("MV_AUDMEST"))
 Local lMovEst   := .F. 
 Local cEstNeg   := GETMV("MV_ESTNEG")
                
 lMovEst := (aConEst := HS_CONEST(cCodDes, FS_RetSet(cAliasMM, nMMSeqDes, nMMCodLoc, cLctCodLoc, nForMM, aCDesp,lFound))[1]) .And. ;
             IIf(FunName() == "HSPAHP12", cMovest == "S", .T.) // Validacao da movimentacao do estoque para auditoria
  
 If cAlias == "GD5" .And. lMovEst
  If !lFound .And. Rastro(cCodDes)
   DbSelectArea("SB8")
   DbSetOrder(1)
   DbSeek(xFilial("SB8") + PadR(AllTrim(cCodDes), Len(SB8->B8_PRODUTO)) + cGcsArmSet + DToS(dDataBase), .T.)
   If Empty(aCDesp[nForMM, nMMNumLot]) .And. Empty(aCDesp[nForMM, nMMLoteCt])
    While !Eof() .And. SB8->B8_FILIAL  == xFilial("SB8") .And. ;
                       SB8->B8_PRODUTO == PadR(AllTrim(cCodDes), Len(SB8->B8_PRODUTO)) .And. ;
                       SB8->B8_LOCAL   == cGcsArmSet .And. ;
                       SB8->B8_DTVALID >= dDataBase .And. nTQtdLcto > 0
     If SB8->B8_SALDO > 0
      nQtdLcto  := SB8->B8_SALDO
      nQtdLcto  := IIf(nQtdLcto >= nTQtdLcto, nTQtdLcto, nQtdLcto)
      nTQtdLcto -= nQtdLcto
      aAdd(aQtdLcto, {nQtdLcto, SB8->B8_LOTEFOR, SB8->B8_NUMLOTE, SB8->B8_LOTECTL, SB8->B8_DTVALID})
     EndIf
        
     DbSkip() 
    End
   Else 
    nQtdLcto  := SB8->B8_SALDO
    nQtdLcto  := IIf(nQtdLcto >= nTQtdLcto, nTQtdLcto, nQtdLcto)
    nTQtdLcto -= nQtdLcto
    aAdd(aQtdLcto, {nQtdLcto, SB8->B8_LOTEFOR, SB8->B8_NUMLOTE, SB8->B8_LOTECTL, SB8->B8_DTVALID})
   EndIf
  Else
   If nTQtdLcto > aRValDes[7][4] .And. aRValDes[7][4] > 0 .AND. cEstNeg <> "S"// Qtd. Lcto > que o Saldo do produto no armazem do posto e o saldo > que zero
    nQtdLcto  := aRValDes[7][4]
    nTQtdLcto -= nQtdLcto
    aAdd(aQtdLcto, {nQtdLcto, "", "", "", CToD("")})
   ElseIf nTQtdLcto > aRValDes[7][4] .And. aRValDes[7][4] <= 0 .AND. cEstNeg <> "S"// Qtd. Lcto > que o Saldo do produto no armazem do posto e o saldo < OU = a zero
    aQtdLcto := {}
   Else
    aAdd(aQtdLcto, {nTQtdLcto, "", "", "", CToD("")})
    nTQtdLcto := 0
   EndIf
  EndIf
 Else
  aAdd(aQtdLcto, {nTQtdLcto, "", "", "", CToD("")})
  nTQtdLcto := 0
 EndIf
                                 
 // Movimenta estoque
 For nLcto := 1 To Len(aQtdLcto)
  If !lFound .And. cAlias == "GD5" .And. lMovEst
   aMovEst := HS_MovEst("S", cCodDes, aQtdLcto[nLcto, 1], cGcsArmSet, cUserName, cGcsCodCCu, GCZ->GCZ_REGATE, aQtdLcto[nLcto, 3], aQtdLcto[nLcto, 4], aQtdLcto[nLcto, 5])
  Else
   aMovEst := {.T., &(cPrefiMM + "_NUMSEQ")}
  EndIf                                             
  
  If lFound
   cCodLoc := IIf(nMMCodLoc > 0 .And. !Empty(aCDesp[nForMM, nMMCodLoc]), aCDesp[nForMM, nMMCodLoc], &(cPrefiMM + "_CODLOC"))
  Else 
   cCodLoc := IIf(nMMCodLoc > 0 .And. !Empty(aCDesp[nForMM, nMMCodLoc]), aCDesp[nForMM, nMMCodLoc], cLctCodLoc)
  EndIf 
  
  If aMovEst[1]
   If !lFound
    &("M->" + PrefixoCpo(cAliasMM) + "_SEQDES") := HS_VSxeNum(cAliasMM, "M->" + PrefixoCpo(cAliasMM) + "_SEQDES", 1)
    ConfirmSx8()
   Else
    &("M->" + PrefixoCpo(cAliasMM) + "_SEQDES") := aCDesp[nForMM, nMMSeqDes]
   EndIf                                  
    
   RecLock(cAlias, !lFound)
    HS_GRVCPO(cAlias, aCDesp, oGDMM:aHeader, nForMM)
    &(cPrefiMM + "_FILIAL") := xFilial(cAlias)
    &(cPrefiMM + "_QTDDES") := aQtdLcto[nLcto, 1]
    &(cPrefiMM + "_VALDES") := aRValDes[2]
    &(cPrefiMM + "_PCUDES") := aRValDes[3]
    &(cPrefiMM + "_GLODES") := IIf(aRValDes[4][1], "2", "0")
    &(cPrefiMM + "_LOGARQ") := HS_LogArq()
    &(cPrefiMM + "_CODLOC") := cCodLoc
    
    If cAlias == "GD5"
      &(cPrefiMM + "_FATPAR") := aRValDes[4][2]
    EndIf 
    
    If !lFound
     &(cPrefiMM + "_SEQDES") := &("M->" + PrefixoCpo(cAliasMM) + "_SEQDES")
     &(cPrefiMM + "_NRSEQG") := GCZ->GCZ_NRSEQG
     &(cPrefiMM + "_REGATE") := GCZ->GCZ_REGATE
     &(cPrefiMM + "_LOTEFO") := aQtdLcto[nLcto, 2]
     &(cPrefiMM + "_NUMLOT") := aQtdLcto[nLcto, 3]
     &(cPrefiMM + "_LOTECT") := aQtdLcto[nLcto, 4]
     &(cPrefiMM + "_DTVALI") := aQtdLcto[nLcto, 5]
     &(cPrefiMM + "_NUMSEQ") := aMovEst[2]
    EndIf 
   MsUnlock()                                                                     
  EndIf 
 Next 
   
 RestArea(aArea)
Return(nTQtdLcto)

Static Function FS_IncSol(aCDesp, aIteSol)
 Local nIteSol := 0

 M->GAI_SOLICI := HS_VSxeNum("GAI", "M->GAI_SOLICI", 1)
 ConfirmSx8()
  
 DbSelectArea("GAI")
 DbSetOrder(1)
 RecLock("GAI", .T.)
  GAI->GAI_FILIAL := xFilial("GAI")
  GAI->GAI_SOLICI := M->GAI_SOLICI
  GAI->GAI_ALMORI := cGcsArmFar
  GAI->GAI_REQUIS := "1" // 1-Paciente
  GAI->GAI_ALMSOL := cGcsArmSet
  GAI->GAI_REGATE := M->GCY_REGATE  
  GAI->GAI_NOMPAC := M->GCY_NOME
  GAI->GAI_CODLOC := cLctCodLoc
  GAI->GAI_DATSOL := IIf(M->GCY_ATENDI == "0", dDataBase, M->GCY_DATATE)
  GAI->GAI_HORSOL := IIf(M->GCY_ATENDI == "0", Time()   , M->GCY_HORATE)
  GAI->GAI_FLGATE := "0"    
  GAI->GAI_URGENC := "0"
  GAI->GAI_LOGARQ := HS_LogArq()
 MsUnLock()
               
 DbSelectArea("GAJ")
 DbSetOrder(1)     
 For nIteSol := 1 To Len(aIteSol)
  RecLock("GAJ", .T.)
   GAJ->GAJ_FILIAL := xFilial("GAJ")
   GAJ->GAJ_SOLICI := M->GAI_SOLICI
   GAJ->GAJ_ITESOL := StrZero(nIteSol, Len(GAJ->GAJ_ITESOL))
   GAJ->GAJ_PROSOL := aCDesp[aIteSol[nIteSol, 1], nMMCodDes]
   GAJ->GAJ_QTDSOL := aIteSol[nIteSol, 2]
   GAJ->GAJ_CODKIT := aCDesp[aIteSol[nIteSol, 1], nMMCodKit]
   GAJ->GAJ_PROALT := aCDesp[aIteSol[nIteSol, 1], nMMProAlt]
   GAJ->GAJ_LOGARQ := HS_LogArq()
  MsUnLock()
 Next 
Return(Nil) 

Static Function FS_IncDev(aCDesp, aIteDev)
 Local nForDev := 0, nForIte := 0, nIteDev := 1
 Local lMovEst := .T.
 Local aConEst := {}
                    
 For nForDev := 1 To Len(aIteDev)
  If Len(aIteDev[nForDev]) > 0
   DbselectArea("GBD")
   DbSetOrder(1)                   
   
   nIteDev := 1
   
   M->GBD_NUMDEV := HS_VSxeNum("GBD", "M->GBD_NUMDEV", 1)
   ConfirmSx8()
   
   RecLock("GBD", .T.)
    GBD->GBD_FILIAL := xFilial("GBD")
    GBD->GBD_NUMDEV := M->GBD_NUMDEV
    GBD->GBD_REGATE := M->GCY_REGATE
    GBD->GBD_CODLOC := cLctCodLoc
    GBD->GBD_DATDEV := dDatMov
    GBD->GBD_FLGDEV := IIf(nForDev == 1, "2", "0")
    GBD->GBD_LOGARQ := HS_LogArq()
   MsUnLock()
                                       
   For nForIte := 1 To Len(aIteDev[nForDev])
    DbSelectArea("GBE")
    DbSetOrder(1)
    RecLock("GBE", .T.)
     GBE->GBE_FILIAL := xFilial("GBE")
     GBE->GBE_NUMDEV := M->GBD_NUMDEV
     GBE->GBE_ITEDEV := StrZero(nIteDev++, Len(GBE->GBE_ITEDEV))
     GBE->GBE_SOLICI := aIteDev[nForDev][nForIte][4]
     GBE->GBE_ITESOL := aIteDev[nForDev][nForIte][5]
     GBE->GBE_DATSOL := dDatMov
     GBE->GBE_PRODEV := aIteDev[nForDev][nForIte][3]
     GBE->GBE_QTDADV := aIteDev[nForDev][nForIte][2]
     GBE->GBE_QTDDEV := IIf(nForDev == 1, aIteDev[nForDev][nForIte][2], 0)
     GBE->GBE_SEQDES := aCDesp[aIteDev[nForDev][nForIte][1], nMMSeqDes]
     GBE->GBE_LOGDEV := HS_LogArq()
     GBE->GBE_LOGARQ := HS_LogArq()
    MsUnlock()
          
    If nForDev == 1 
     If lMovEst := aConEst := (HS_CONEST(aIteDev[nForDev][nForIte][3], FS_RetSet(cAliasMM, nMMSeqDes, nMMCodLoc,;
                                          cLctCodLoc, aIteDev[nForDev][nForIte][1], aCDesp,.T.))[1])
    
      HS_MovEst("E", aIteDev[nForDev][nForIte][3], aIteDev[nForDev][nForIte][2], cGcsArmSet, cUserName, cGcsCodCCu, ;
               M->GBD_NUMDEV, aCDesp[aIteDev[nForDev][nForIte][1], nMMNumLot], aCDesp[aIteDev[nForDev][nForIte][1], nMMLoteCt], ;
               aCDesp[aIteDev[nForDev][nForIte][1], nMMDtVali],,, dDatMov)
     Endif
    EndIf 
   Next 
  EndIf 
 Next 
Return(Nil) 

// Inicializador do campo X3_INIBRW
Function HS_IBrM24(cAlias, nOrdem, cChave, cCampo)
 Local cRet := ""
 If !Empty(HS_CfgSx3(cCampo)[SX3->(FieldPos("X3_CBOX"))])
  cRet := HS_RDescrB(cCampo, HS_IniPadr(cAlias, nOrdem, cChave, cCampo,,.F.))
 Else 
  cRet := HS_IniPadr(cAlias, nOrdem, cChave, cCampo,,.F.)
 EndIf 
Return(cRet)

/****************************************************************************************/
// ValidaÁıes de todos os campos dos atendimentos
Function HS_VldM24(cChave, nVld, lVldEmpty, cCpoDesc,dDataMM)
 Local lRet := .T., cAliasOld := Alias(), cSexoQuarto := "", aRet := {}, nCont := 0, nPosDes := 0, cOldReadV := ""
 Local aRVldVig	:= {{ 0, IIf(cGcyAtendi == "1", "GC1_NDIASR", "GC1_NDIASP")}, ;
                    {"", IIf(cGcyAtendi == "0", "GC1_TPGINT", IIf(cGcyAtendi == "1", "GC1_TPGAMB", "GC1_TPGPAT"))}}
 Local dMvUlmes := GETMV("MV_ULMES")
 Local cMvMMAlt := GETMV("MV_LMMALTA")
 Local cMvMTDOA := GETMV("MV_MTDOAC")
 Local nMvIdMin := GETMV("MV_IDMIN")
 Local nMvIdMax := GETMV("MV_IDMAX")
 Local lAchou   := .F.
 Local cGczNrGuia := ""
 Local lVldGui  := .T.
 Local aArea    := GetArea()
 Local aAreaTmp := {}
 Local cIdade   := ""
 Local cSexo    := "" 
 Local cOk      := "" 
 Local cFiltro  := ""            
 Local cMovest  := UPPER(GetMv("MV_AUDMEST"))
 Local lMovEst  := .F. 
 Local aConEst  := {}
 
 If nVld == 1 // ValidaÁ„o do Setor
  lRet := IIf(Empty(cChave) .And. !lVldEmpty, .T., HS_VldCSet(cChave, IIf(cCpoDesc == Nil, "M->GCY_NOMLOC", cCpoDesc), cGcsTipLoc, HS_RDescrB("GCY_ATENDI", cGcyAtendi)))
  If !lFilGm1
   If Empty(cChave)
    M->GCY_QUAINT := Space(Len(GCY->GCY_LEIINT))
    M->GCY_LEIINT := Space(Len(GCY->GCY_LEIINT))
   EndIf 
   HS_VldM24(, 9)
  EndIf 
 ElseIf nVld == 2 // ValidaÁ„o da data de nascimento do paciente
  cGbhDtNasc := M->GCY_DTNASC
  lRet := .T.
 ElseIf nVld == 3 // ValidaÁ„o do sexo do paciente
  If (lRet := Vazio()) .Or. (lRet := Pertence("01"))
   cGbhSexo := M->GCY_SEXO
  EndIf 
 ElseIf nVld == 4 // ValidaÁ„o do prontu·rio do paciente
  IF     lRet := Empty(M->GCY_REGGER)
	  HS_MsgInf(STR0035, STR0034, STR0134) //"O prontu·rio do paciente È obrigatÛrio."###"AtenÁ„o"###"ValidaÁ„o do Prontu·rio"
  ElseIf !(lRet := HS_SeekRet("GBH", "M->GCY_REGGER", 1, .F.,,,,, .T.))
   HS_MsgInf(STR0036, STR0034, STR0134) //"Prontu·rio n„o encontrado."###"AtenÁ„o"###"ValidaÁ„o do Prontu·rio"
  ElseIf (lRet := HS_VAltPac(M->GCY_REGGER))
   If cGcyAtendi == "3" // 3-Doacao
    DbSelectArea("GBH")
    DbSetOrder(1) // GBH_FILIAL + GBH_CODPAC
    DbSeek(xFilial("GBH") + M->GCY_REGGER)
    cIdade := HS_A58Age(GBH->GBH_DTNASC)
    cSexo  := GBH->GBH_SEXO
    If Empty(nMvIdMin)
     HS_MsgInf(STR0181, STR0034, STR0173)//"Por favor preencha o par‚metro que indica a idade mÌnima para doaÁ„o."###"AtenÁ„o"###"ValidaÁ„o da Idade"
     Return(.F.)
    ElseIf lRet := Val(Substr(cIdade, 1, 3)) < nMvIdMin
     If lAutoriz := MsgYesNo(STR0180, STR0173)//"O doador È menor de idade. Deseja autoriz·-lo?"###"ValidaÁ„o de Idade"   
      If !FS_Login()
       Return(.F.)
      EndIf
     EndIf
    ElseIf Empty(nMvIdMax)
     HS_MsgInf(STR0179, STR0034, STR0173)//"Por favor preencha o par‚metro que indica a idade m·xima para doaÁ„o."###"AtenÁ„o"###"ValidaÁ„o da Idade"
     Return(.F.)
    ElseIf lRet := Val(Substr(cIdade, 1, 3)) > nMvIdMax
     If lAutoriz := MsgYesNo(STR0203, STR0173)//"AtenÁ„o o doador ultrapassa a idade m·xima permitida para doaÁ„o. Deseja Autoriz·-lo."###"ValidaÁ„o de Idade"   
      If !FS_Login()
       Return(.F.)
      EndIf
     EndIf
    EndIf
   
    If Empty(M->GCY_CDTIPD)
     If !FS_VldPer(cSexo)
      Return(.F.)
     EndIf    
    EndIf
    
   EndIf  
  
   DbSelectArea("GD4")
   DbSetOrder(2)
  	DbSeek(xFilial("GD4") + M->GCY_REGGER + "1") // pega convenio/plano padrao do paciente

 		If !HS_ConPlaA(GD4->GD4_CODCON, GD4->GD4_CODPLA) //verifica se o Conv e Plano estao Ativos
    Return(.F.)
   EndIf
   
   If (lRet := HS_VMatPla(GD4->GD4_MATRIC, GD4->GD4_CODPLA))
  	 
    If !HS_VldVig("GC1", "GC1_FILIAL = '" + xFilial("GC1") + "' AND GC1_CODPLA = '" + GD4->GD4_CODPLA + "'", "GC1_DATVIG", @aRVldVig, dDataBase)
  			MsgStop(STR0108) //"N„o existe data de vigÍncia para o plano."
  			Return(.F.)
    Endif
    nDiasRet := aRVldVig[1][1]
   
    DbSelectArea("GFD")
    DbSetOrder(3)
    If DbSeek(xFilial("GFD") + M->GCY_REGGER + "1") //GFD_FILIAL+GFD_REGGER+GFD_IDPADR
     M->GCY_CODRES := GFD->GFD_SEQRES
     M->GCY_NOMRES := GFD->GFD_NOME          
    EndIf 
      
    cGczCodPla := GD4->GD4_CODPLA
    cGcuCodTpg := aRVldVig[2][1]
    
    cGczNrGuia := FS_VLDSUS(GD4->GD4_CODPLA, M->GCY_REGATE)
           
    If oGDGcz # Nil
     // Preenchimento dos campos Codigo do Plano e Descricao do Plano
     oGDGcz:aCols[oGDGcz:nAt, nGczCodPla] := GD4->GD4_CODPLA
     oGDGcz:aCols[oGDGcz:nAt, nGczDesPla] := HS_IniPadr("GCM", 2, GD4->GD4_CODPLA, "GCM_DESPLA",,.F.)
     oGDGcz:aCols[oGDGcz:nAt, nGczSqCatP] := GD4->GD4_SQCATP
     oGDGcz:aCols[oGDGcz:nAt, nGczDsCatP] := HS_IniPadr("GFV", 1, GD4->GD4_CODPLA + GD4->GD4_SQCATP, "GFV_NOMCAT",,.F.)
     oGDGcz:aCols[oGDGcz:nAt, nGCZNrGuia] := cGczNrGuia
     If !Empty(cGcuCodTpg)
      oGDGcz:aCols[oGDGcz:nAt, nGCZCODTPG] := cGcuCodTpg
      oGDGcz:aCols[oGDGcz:nAt, nGCZDESTPG] := HS_IniPadr("GCU", 1, cGcuCodTpg, "GCU_DESTPG",,.F.)   
     Else
      oGDGcz:aCols[oGDGcz:nAt, nGCZCODTPG] := SPACE(LEN(GCZ->GCZ_CODTPG))
      oGDGcz:aCols[oGDGcz:nAt, nGCZDESTPG] := SPACE(LEN(GCU->GCU_DESTPG))
     EndIf                                    
     oGDGcz:oBrowse:Refresh()
    Else                                      
     // Preenchimento dos campos Codigo do Plano e Descricao do Plano
     aCGcz[1, nGczCodPla] := GD4->GD4_CODPLA
     aCGcz[1, nGczDesPla] := HS_IniPadr("GCM", 2, GD4->GD4_CODPLA, "GCM_DESPLA",,.F.)
     aCGcz[1, nGCZNrGuia] := cGczNrGuia
     If !Empty(cGcuCodTpg)
      aCGcz[1, nGCZCODTPG] := cGcuCodTpg
      aCGcz[1, nGCZDESTPG] := HS_IniPadr("GCU", 1, cGcuCodTpg, "GCU_DESTPG",,.F.)
     Else
      aCGcz[1, nGCZCODTPG] := SPACE(LEN(GCZ->GCZ_CODTPG))
      aCGcz[1, nGCZDESTPG] := SPACE(LEN(GCU->GCU_DESTPG))
     EndIf                                    
    EndIf    
    
    If ExistBlock("HSVPAM01")
     lRet := Execblock("HSVPAM24",.f.,.f.,Nil)
    Endif
    
    cGcyRegGer    := IIf(lRet, M->GCY_REGGER                            , Space(Len(GCY->GCY_REGGER)))
    M->GCY_NOME   := IIf(lRet, GBH->GBH_NOME                            , Space(Len(GCY->GCY_NOME  )))
    M->GCY_DTNASC := IIf(lRet, GBH->GBH_DTNASC                          , CToD(" ")                  )
    M->GCY_SEXO   := IIf(lRet, GBH->GBH_SEXO                            , Space(Len(GCY->GCY_SEXO  )))
    M->GCY_IDADE  := IIf(lRet, HS_AgeGer(GBH->GBH_DTNASC, M->GCY_DATATE), Space(Len(GCY->GCY_IDADE )))
    If cGcyAtendi == "3"
     M->GCY_RG     := IIf(lRet, GBH->GBH_RG                              , Space(Len(GCY->GCY_RG    )))
     M->GCY_ORGEMI := IIf(lRet, GBH->GBH_ORGEMI                          , Space(Len(GCY->GCY_ORGEMI)))
    EndIf
    
    cGbhDtNasc    := M->GCY_DTNASC
    cGbhSexo      := M->GCY_SEXO    
   EndIf  
  EndIf
  
 ElseIf nVld == 5 // ValidaÁ„o do CRM do mÈdico
  IF     !(lRet := !Empty(M->GCY_CODCRM))
   HS_MsgInf(STR0037, STR0034, STR0135) //"O CRM do profissional È obrigatÛrio."###"AtenÁ„o"###"ValidaÁ„o do MÈdico"
  ElseIf !(lRet := HS_SeekRet("SRA","M->GCY_CODCRM", 11, .F., "GCY_NOMMED", "RA_NOME",,, .T.)) .Or. ;
         !(lRet := HS_SeekRet("GBJ","M->GCY_CODCRM",  1, .F.,,,,, .T.))
   HS_MsgInf(STR0038, STR0034, STR0135) //"CRM do profissional n„o encontrado."###"AtenÁ„o"###"ValidaÁ„o do MÈdico"
  Else      
   FS_IniGE8() // INICIALIZA PRORROGACAO DE GUIAS           
   M->GCY_CODCLI := GBJ->GBJ_CODCLI
   M->GCY_DESCLI := HS_IniPadr("GCW", 1, GBJ->GBJ_CODCLI, "GCW_DESCLI",,.F.)
   If oGDPR # Nil .And. !Empty(IIf(cGcyAtendi == "1", GBJ->GBJ_CODPRO, GBJ->GBJ_CPROPA)) .And. ;
      !Empty(HS_IniPadr("GA7", 1, IIf(cGcyAtendi == "1", GBJ->GBJ_CODPRO, GBJ->GBJ_CPROPA), "GA7_CODPRO",,.F.))
    cGbjCodEsp := GA7->GA7_CODESP
    oGDPR:aCols[oGDPR:nAt, nPRCodDes] := GA7->GA7_CODPRO
    oGDPR:aCols[oGDPR:nAt, nPRDDespe] := GA7->GA7_DESC                             
    oGDPR:aCols[oGDPR:nAt, nPRCodCrm] := M->GCY_CODCRM
    oGDPR:aCols[oGDPR:nAt, nPRNomMed] := M->GCY_NOMMED
    oGDPR:aCols[oGDPR:nAt, nPRCodEsp] := GA7->GA7_CODESP
    If lIncPro
     HS_VProced(cGczCodPla, cGcsCodLoc, GA7->GA7_CODPRO)
    Endif
    If lGFR
     oGDPR:aCols[oGDPR:nAt, nPRNomEsp] := HS_IniPadr("GFR", 1, GA7->GA7_CODESP, "GFR_DSESPE",,.F.)
    Else     
     oGDPR:aCols[oGDPR:nAt, nPRNomEsp] := HS_IniPadr("SX5", 1, "EM" + GA7->GA7_CODESP, "X5_DESCRI",,.F.)
    Endif 
    oGDPR:oBrowse:Refresh()
    aRet := HS_ProMed(oGDPR:aCols[oGDPR:nAt, nPRCodCrm], oGDPR:aCols[oGDPR:nAt, nPRCODDES], M->GCY_REGGER, nDiasRet)
    If FunName() == "HSPM24AA" .And. aRet[1] > 0 .And. aRet[2] == .F.
     M->GCY_CODCRM := SPACE(LEN(GCY->GCY_CODCRM))
     M->GCY_NOMMED := SPACE(LEN(SRA->RA_NOME))
     M->GCY_CODCLI := SPACE(LEN(GCY->GCY_CODCLI))
     M->GCY_DESCLI := SPACE(LEN(GCW->GCW_DESCLI))
     M->GCY_ORIPAC := SPACE(LEN(GCY->GCY_ORIPAC))
     M->GCY_DORIPA := SPACE(LEN(GD0->GD0_DORIPA))
    EndIf 
   EndIf
	 EndIf           
	ElseIf nVld == 6 // ValidaÁ„o do cÛdigo da clinica
  IF     !(lRet := !Empty(M->GCY_CODCLI))
   HS_MsgInf(STR0039, STR0034, STR0136) //"O cÛdigo da clÌnica È obrigatÛrio."###"AtenÁ„o"###"ValidaÁ„o da ClÌnica"
  ElseIf !(lRet := HS_SeekRet("GCW","M->GCY_CODCLI", 1, .F., "GCY_DESCLI", "GCW_DESCLI",,, .T.))
   HS_MsgInf(STR0040, STR0034, STR0136) //"ClÌnica n„o encontrada."###"AtenÁ„o"###"ValidaÁ„o da ClÌnica"
	 EndIf           
	ElseIf nVld == 7 // ValidaÁ„o da origem do paciente
  IF     !(lRet := !Empty(M->GCY_ORIPAC))
   HS_MsgInf(STR0041, STR0034, STR0137) //"O cÛdigo da origem do paciente È obrigatÛrio."###"AtenÁ„o"###"ValidaÁ„o da origem do Paciente"
  ElseIf !(lRet := HS_SeekRet("GD0","M->GCY_ORIPAC", 1, .F., "GCY_DORIPAC", "GD0_DORIPA",,, .T.))
   HS_MsgInf(STR0042, STR0034, STR0137) //"Origem do paciente n„o encontrada."###"AtenÁ„o"###"ValidaÁ„o da origem do Paciente"
	 EndIf           
	ElseIf nVld == 8 // ValidaÁ„o do carater do atendimento
  IF !(lRet := !Empty(M->GCY_CARATE))
   HS_MsgInf(STR0043, STR0034, STR0138) //"O cÛdigo do carater do atendimento È obrigatÛrio."###"AtenÁ„o"###"ValidaÁ„o do carater do atendimento."
  ElseIf !(lRet := HS_SeekRet("GD1","M->GCY_CARATE", 1, .F., "GCY_DCARAT", "GD1_DCARAT",,, .T.))
   HS_MsgInf(STR0044, STR0034, STR0138) //"Carater do atendimento n„o encontrado."###"AtenÁ„o"###"ValidaÁ„o do carater do atendimento."
	 EndIf                                  
	ElseIf nVld == 9 // ValidaÁ„o do quarto do atendimento
	 If ReadVar() == "M->GCY_QUAINT" .And. !Empty(M->GCY_QUAINT)
	  M->GCY_CODLOC := GAV->GAV_CODLOC
	 EndIf 
	 
	 HS_DefVar("GCS", 1, M->GCY_CODLOC, aVarDef)
	 If (M->GCY_CODLOC # cOldCodLoc .Or. M->GCY_QUAINT # cOldQuaInt .Or. M->GCY_LEIINT # cOldLeiInt) .And. ;
	    HS_SeekRet("GAV","cOldCodLoc + cOldQuaInt + cOldLeiInt", 1, .F.,,,,, .T.) .And. GAV->GAV_STATUS == "5"
   DbSelectArea("GAV")
   RecLock("GAV", .F.)
    GAV->GAV_STATUS := "0"
   MsUnlock()        
   DbSelectArea("GCY")
	 EndIf
	 
	 If Empty(M->GCY_QUAINT)
   M->GCY_LEIINT := Space(Len(GCY->GCY_LEIINT))
   FS_M24DF("", .F., oGDGdd, .F.)
   Return(.T.)
  EndIf 
  
  If     !HS_SeekRet("GAV","M->GCY_CODLOC+M->GCY_QUAINT+M->GCY_LEIINT", 1, .F.,,,,, .T.)
   HS_MsgInf(STR0045, STR0034, STR0139) //"Quarto n„o encontrado."###"AtenÁ„o"###"ValidaÁ„o do quarto"
   Return(.F.)
  ElseIf !(GAV->GAV_STATUS $ "05") .And. GAV->GAV_REGATE # M->GCY_REGATE
   HS_MsgInf(STR0046, STR0034, STR0139) //"Quarto ocupado."###"AtenÁ„o"###"ValidaÁ„o do quarto"
	  Return(.F.)                      
	 ElseIf GAV->GAV_TIPO == "6"
   HS_MsgInf(STR0100, STR0034, STR0140)//"Tipo de quarto n„o permitido!"###"AtenÁ„o"###"Valida„o de InternaÁ„o"
   Return(.F.) 
  Else
		 cSexoQuarto := HS_Sexo_Quarto(M->GCY_CODLOC, M->GCY_QUAINT)
   If !Empty(cSexoQuarto) .And. cSexoQuarto != "2" .And. cSexoQuarto != HS_IniPadr("GBH", 1, M->GCY_REGGER, "GBH_SEXO",,.F.)
    HS_MsgInf(STR0047 + X3COMBO("GAV_SEXO", cSexoQuarto), STR0034, STR0141) //"Quarto inv·lido - j· ocupado por paciente de sexo "###"AtenÁ„o"###"ValidaÁ„o do sexo do paciente"
    Return(.F.)
   Else
    DbSelectArea("GAV")
    RecLock("GAV", .F.)
     GAV->GAV_STATUS := '5'
    MsUnlock()
    DbSelectArea("GCY")         
    cOldCodLoc := M->GCY_CODLOC
    cOldQuaInt := M->GCY_QUAINT
    cOldLeiInt := M->GCY_LEIINT
    cGavModelo := GAV->GAV_MODELO
    FS_M24DF(cGavModelo, .T., oGDGdd, !Inclui)
   EndIf
  Endif
 ElseIf nVld == 10 // ValidaÁ„o do codigo da via de acesso.
  IF !(lRet := HS_SeekRet("GE4","'" + &("M->" + PrefixoCpo(cAliasPR) + "_CODVIA") + "'", 1, .F., PrefixoCpo(cAliasPR) + "_DESVIA", "GE4_DESVIA",,, .T.))
	  HS_MsgInf(STR0088, STR0034, STR0142) //"Via de acesso n„o encontrada."###"AtenÁ„o"###"ValidaÁ„o da via de acesso"
	 EndIf
 ElseIf nVld == 11 // ValidaÁ„o do campo GCY_ACITRA
  If M->GCY_ACITRA # "1"
   M->GCY_CODEMP := Space(Len(M->GCY_CODEMP))
   M->GCY_EMPRES := Space(Len(M->GCY_EMPRES))
   lRet := .T.
  Else
   lRet := Pertence("01")
  EndIf 
 Elseif nVld == 12 // ValidaÁ„o do Codigo da Empresa
  If M->GCY_ACITRA == "1" .And. !Empty(M->GCY_CODEMP) .And. !HS_SeekRet("GAE", "M->GCY_CODEMP", 1, .F., "GCY_EMPRES", "GAE_NOME",,, .T.)
   HS_MsgInf(STR0048, STR0034, STR0143) //"Empresa n„o encontrada."###"AtenÁ„o"###"ValidaÁ„o da empresa"
   lRet := .F.
  Endif           
 Elseif nVld == 13 // ValidaÁ„o do Codigo do Plano do Convenio
  cGczCodPla := M->GCZ_CODPLA
  IF !(lRet := !Empty(M->GCZ_CODPLA))
   HS_MsgInf(STR0049, STR0034, STR0144) //"O cÛdigo do plano de convÍnio È obrigatÛrio."###"AtenÁ„o"###"ValidaÁ„o do plano"
  ElseIf !(lRet := HS_SeekRet("GCM","M->GCZ_CODPLA", 2, .F., "GCZ_DESPLA", "GCM_DESPLA",,, .T.))
   HS_MsgInf(STR0050, STR0034, STR0144) //"Plano de convÍnio n„o encontrado."###"AtenÁ„o"###"ValidaÁ„o do plano"
  ElseIf !(lRet := HS_SeekRet("GCV", "oGDGcz:aCols[oGDGcz:nAt, nGczCodTpg]+M->GCZ_CODPLA", 1, .F.,,,,, .T.))
   HS_MsgInf(STR0051, STR0034, STR0144) //"Plano de convÍnio n„o permitido para o tipo de guia selecionado."###"AtenÁ„o"###"ValidaÁ„o do plano"
  ElseIf !(lRet := !HS_SeekRet("GM0","M->GCY_CODLOC+M->GCZ_CODPLA", 1, .F.,,,,, .T.))
   HS_MsgInf(STR0052, STR0034, STR0144) //"Plano de convÍnio n„o permitido para o setor selecionado."###"AtenÁ„o"###"ValidaÁ„o do plano"
  Else
   lRet := .T.
   DbSelectArea("GCM")
   DbSetOrder(2)
   DbSeek(xFilial("GCM") + M->GCZ_CODPLA)
   
   DbSelectArea("GA9")
   DbSetOrder(1)
   DbSeek(xFilial("GA9") + GCM->GCM_CODCON)
   
   DbSelectArea("GD4")
   DbSetOrder(1)//GD4_REGGER + GD4_CODPLA
  	lAchou := DbSeek(xFilial("GD4") + M->GCY_REGGER + M->GCZ_CODPLA)
  	If !HS_ConPlaA(GD4->GD4_CODCON, GD4->GD4_CODPLA) //verifica se o Conv e Plano estao Ativos
    Return(.F.)
   EndIf
   
   If lAchou
    If lRet := HS_VldPac(M->GCY_REGGER, M->GCZ_CODPLA )
     oGDGcz:aCols[oGDGcz:nAt, nGczSqCatP] := GD4->GD4_SQCATP
     oGDGcz:aCols[oGDGcz:nAt, nGczDsCatP] := HS_IniPadr("GFV", 1, GD4->GD4_CODPLA + GD4->GD4_SQCATP, "GFV_NOMCAT",,.F.)
    Else
     Return(.F.)
    EndIf  
   EndIf
  	
   If GA9->GA9_TIPCON == "0"
    If (lRet := HS_SeekRet("GD4","M->GCY_REGGER+M->GCZ_CODPLA", 1, .F.,,,,, .T.))
     If !Empty(GA9->GA9_VLDMAT)
      lRet := HS_VMatPla(GD4->GD4_MATRIC, GD4->GD4_CODPLA)
     Endif 
    Else
     HS_MsgInf(STR0053, STR0034, STR0144) //"Paciente n„o possui o plano de convÍnio informado."###"AtenÁ„o"###"ValidaÁ„o do plano"
    Endif 
   Endif 
   If lRet
    cGczNrGuia := FS_VLDSUS(M->GCZ_CODPLA, M->GCY_REGATE)
    oGDGcz:aCols[oGDGcz:nAt, nGczNrGuia] :=  cGczNrGuia
    oGDGcz:oBrowse:Refresh()
   Endif 
  EndIf
  
 Elseif nVld == 14 // ValidaÁ„o do tipo de guia     
  cGcuCodTpg := M->GCZ_CODTPG
  IF     !(lRet := !Empty(M->GCZ_CODTPG))
   HS_MsgInf(STR0054, STR0034, STR0145) //"O cÛdigo do tipo de guia È obrigatÛrio."###"AtenÁ„o"###"ValidaÁ„o do tipo de guia"
  ElseIf !(lRet := HS_SeekRet("GCU","M->GCZ_CODTPG", 1, .F., "GCZ_DESTPG", "GCU_DESTPG",,, .T.))
   HS_MsgInf(STR0055, STR0034, STR0145) //"Tipo de guia n„o encontrado."###"AtenÁ„o"###"ValidaÁ„o do tipo de guia"
  ElseIf !(lRet := (GCU->GCU_TPGUIA == IIf(cGcyAtendi == "0", "0", "1")))
   HS_MsgInf(STR0056, STR0034, STR0145) //"Tipo de guia n„o permitido no setor."###"AtenÁ„o"###"ValidaÁ„o do tipo de guia"
  ElseIf !(lRet := Empty(oGDGcz:aCols[oGDGcz:nAt, nGczCodPla]) .Or. HS_SeekRet("GCV", "M->GCZ_CODTPG+oGDGcz:aCols[oGDGcz:nAt, nGczCodPla]", 1, .F.,,,,, .T.))
   HS_MsgInf(STR0057, STR0034, STR0145) //"Tipo de guia n„o permitido para o plano selecionado."###"AtenÁ„o"###"ValidaÁ„o do tipo de guia"
  Else
   lRet := IIf(cGcyAtendi == "0", .T., FS_VldDesG(M->GCZ_CODTPG)) // Verifica se existem procedimentos lanÁados na guia que n„o s„o permitidos no tipo de guia informado 
  EndIf
	Elseif nVld == 15 // ValidaÁ„o do cÛdigo do mÈdico (CRM)
  If !Vazio() .And. (!(lRet := HS_SeekRet("SRA","M->GCZ_CODCRM", 11, .F., "GCZ_NOMMED", "RA_NOME",,, .T.)) .Or. ;
                     !(lRet := HS_SeekRet("GBJ","M->GCY_CODCRM",  1, .F.,,,,, .T.)))
   HS_MsgInf(STR0058, STR0034, STR0135) //"Profissional n„o encontrado."###"AtenÁ„o"###"ValidaÁ„o do MÈdico"		
	 EndIf                                                                  
	Elseif nVld == 16 // ValidaÁ„o da especialidade do mÈdico que executou o procedimento
	 IF     !(lRet := !Empty(&("M->" + PrefixoCpo(cAliasPR) + "_CODESP")))
   HS_MsgInf(STR0059, STR0034, STR0146) //"A especialidade do profissional È obrigatÛria."###"AtenÁ„o"###"ValidaÁ„o da especialidade"
  Else
   If lGFR .And. !(lRet := HS_SeekRet("GFR", &("M->" + PrefixoCpo(cAliasPR) + "_CODESP"), 1, .F., PrefixoCpo(cAliasPR) + "_NOMESP", "GFR_DSESPE"))
    HS_MsgInf(STR0060, STR0034, STR0146) //"Especialidade n„o encontrada."###"AtenÁ„o"###"ValidaÁ„o da especialidade"
   ElseIf !lGFR .And. !(lRet := HS_SeekRet("SX5", "'EM" + &("M->" + PrefixoCpo(cAliasPR) + "_CODESP") +"'", 1, .F., PrefixoCpo(cAliasPR) + "_NOMESP", "X5_DESCRI"))
    HS_MsgInf(STR0060, STR0034, STR0146) //"Especialidade n„o encontrada."###"AtenÁ„o"###"ValidaÁ„o da especialidade"
   Endif 
	 EndIf
	Elseif nVld == 17 // ValidaÁ„o CRM do mÈdico que executou o procedimento
  IF     !(lRet := !Empty(&(ReadVar())))
   HS_MsgInf(STR0037, STR0034, STR0135) //"O CRM do profissional È obrigatÛrio."###"AtenÁ„o"###"ValidaÁ„o do MÈdico"
  ElseIf !(lRet := HS_SeekRet("SRA", "'" + &(ReadVar()) + "'", 11, .F., IIF(ReadVar() == "M->GD7_CRMLAU", "GD7_NMELAU", PrefixoCpo(cAliasPR) + "_NOMMED"), "RA_NOME",,, .T.)) .Or. ;
         !(lRet := HS_SeekRet("GBJ", "'" + &(ReadVar()) + "'",  1, .F.,,,,, .T.))
   HS_MsgInf(STR0058, STR0034, STR0135) //"Profissional n„o encontrado."###"AtenÁ„o"###"ValidaÁ„o do MÈdico"
  ElseIf !(lRet := !(GBJ->GBJ_STATUS # "1"))
   HS_MsgInf(STR0061, STR0034, STR0135) //"O profissional est· inativo"###"AtenÁ„o"###"ValidaÁ„o do MÈdico"
  ElseIf SUBSTR(ReadVar(), 8) == "CODCRM"                   
   If !(lRet := FS_VldEsp( &(ReadVar()) ))
    HS_MsgInf(STR0062, STR0034, STR0135) //"A especialidade do profissional È inv·lida para o procedimento."###"AtenÁ„o"###"ValidaÁ„o do MÈdico"
   ElseIf cAliasPR == "GE7" .Or. (cAliasPR == "GD7" .And. FunName() == "HSPAHP12")
    If lRet := HS_VProHon(cGczCodPla, oGDPR:aCols[oGDPR:nAt, nPRCODLOC], oGDPR:aCols[oGDPR:nAt, nPRCODDES], .T.,, ;
                          oGDPR:aCols[oGDPR:nAt, nPRHORDES], "2", &(ReadVar()), ;
                          oGDPR:aCols[oGDPR:nAt, nPRCODATO], {cGcyAtendi, M->GCY_ATORIG, M->GCY_IDADE},, oGDPR:aCols[oGDPR:nAt, nPRDATDES])[1]
     If nPRCOECHM > 0
      If oGDPR:aCols[oGDPR:nAt, nPRCOECHM] > 0
       oGDPR:aCols[oGDPR:nAt, nPRVALREP] := (oGDPR:aCols[oGDPR:nAt, nPRQTDDES] * (oGDPR:aCols[oGDPR:nAt, nPRQTDCHP] * oGDPR:aCols[oGDPR:nAt, nPRCOECHM]))
      Else                                                              
       oGDPR:aCols[oGDPR:nAt, nPRVALREP] := (oGDPR:aCols[oGDPR:nAt, nPRQTDDES] * ((oGDPR:aCols[oGDPR:nAt, nPRVALDES] * oGDPR:aCols[oGDPR:nAt, nPRREPAMB]) / 100))
      EndIf 
     EndIf 
    EndIf                          
   ElseIf (cAliasPR == "GD7" .And. FunName() <> "HSPAHM30" .And. FunName() <> "HSPAHP12") .And. !EMPTY(oGDPR:aCols[oGDPR:nAt, nPRCODDES])
    //Mostra atendimento anteriores realizados para o mesmo medico e com o mesmo proced.
    aRet := HS_ProMed(M->GD7_CODCRM, oGDPR:aCols[oGDPR:nAt, nPRCODDES], M->GCY_REGGER, nDiasRet)
    If FunName() == "HSPM24AA" .And. aRet[1] > 0 .And. aRet[2] == .F.
     M->GCY_CODCRM := SPACE(LEN(GCY->GCY_CODCRM))
     M->GCY_NOMMED := SPACE(LEN(GCY->GCY_NOMMED))
     M->GCY_CODCLI := SPACE(LEN(GCY->GCY_CODCLI))
     M->GCY_DESCLI := SPACE(LEN(GCY->GCY_DESCLI))
     M->GCY_ORIPAC := SPACE(LEN(GCY->GCY_ORIPAC))
     M->GCY_DORIPA := SPACE(LEN(GCY->GCY_DORIPA))
    EndIf 
   Endif 
	 EndIf
	ElseIf nVld == 18 // Codigo do Ato MÈdico
	 IF !(lRet := HS_SeekRet("GMC","'" + &("M->" + PrefixoCpo(cAliasPR) + "_CODATO") + "'", 1, .F., PrefixoCpo(cAliasPR) + "_DESATO", "GMC_DESATO",,, .T.))
	  HS_MsgInf(STR0063, STR0034, STR0147) //"Ato mÈdico n„o encontrado."###"AtenÁ„o"###"ValidaÁ„o do ato mÈdico"
  ElseIf !(lRet := !(GMC->GMC_IDEATI # "1"))
   HS_MsgInf(STR0064, STR0034, STR0147) //"Ato mÈdico est· inativo."###"AtenÁ„o"###"ValidaÁ„o do ato mÈdico"
	 EndIf     
	ElseIf nVld == 19
	 IF !(lRet := (Empty(&("M->" + PrefixoCpo(cAliasPR) + "_CRMLAU")) .Or. ;
	               HS_SeekRet("SRA","'" + &("M->" + PrefixoCpo(cAliasPR) + "_CRMLAU") + "'", 11, .F., PrefixoCpo(cAliasPR) + "_NMELAU", "RA_NOME",,, .T.)))
   HS_MsgInf(STR0058, STR0034, STR0135) //"Profissional n„o encontrado."###"AtenÁ„o"###"ValidaÁ„o do MÈdico"
  EndIf
 ElseIf nVld == 20   
  
  If dDataMM <> Nil .Or. SubStr(ReadVar(), 8) == "DATDES"
   
   If SubStr(ReadVar(), 8) == "DATDES" .And. Type(ReadVar()) <> "U"
    dDataMM := M->GD5_DATDES  
    If M->GCY_DATALT == dDataMM  .AND. oGDMM:aCols[oGDMM:nAt, nMMHORDES] > M->GCY_HORALT 
     oGDMM:aCols[oGDMM:nAt, nMMHORDES] := M->GCY_HORALT   
     oGDMM:Refresh()    
    Endif
   Endif 
  
   lMovEst := (aConEst := HS_CONEST(oGDMM:aCols[oGDMM:nAt, nMMCODDES], IIF(nMMCodLoc == 0, cLctCodLoc, oGDMM:aCols[oGDMM:nAt, nMMCodLoc]))[1]) .And. ;
             IIf(FunName() == "HSPAHP12", cMovest == "S", .T.) // Validacao da movimentacao do estoque para auditoria
  
    
   If !Empty(dMvUlmes) .AND. !(lRet := !(!(dDataMM  > dMvUlmes))) .And. lMovest
    HS_MsgInf(STR0109, STR0034, STR0110) //"A Data do lanÁamento da despesa È menor ou igual ao ˙ltimo fechamento de estoque, n„o ser· possÌvel efetuar o lanÁamento."###"AtenÁ„o"###"LanÁamento Mat/Med"
   Else 
  
    If !EMPTY(M->GCY_TPALTA) .And. !Empty(oGDGcz:aCols[oGDGcz:nAt, nGCZNRSEQG]) 
     If FunName() <> "HSPAHP12"
      DbSelectArea("GCZ")
      DbSetOrder(2) //filial+regate
      If DbSeek(xFilial("GCZ")+ M->GCY_REGATE + "0" + oGDGcz:aCols[oGDGcz:nAt, nGCZNRSEQG]) 
       If cMvMMAlt == "N"
        HS_MsgInf(STR0111, STR0034, STR0110) //"Atendimento n„o pode ter movimentaÁıes de mat/med."###"AtenÁ„o"###"LanÁamento Mat/Med"
        Return .F.
       Endif  
      Else
       HS_MsgInf(STR0132, STR0034, STR0110)//"N„o existe  guia em aberto para este atendimento."###"AtenÁ„o"###"LanÁamento Mat/Med"
       Return .F.
      Endif 
     Endif  
    Endif 
    If !(lRet := !(dDataMM  < M->GCY_DATATE .Or. (dDataMM  == M->GCY_DATATE .And. oGDMM:aCols[oGDMM:nAt, nMMHORDES] < M->GCY_HORATE)))
     HS_MsgInf(STR0112, STR0034, STR0110)  //"Despesa n„o pode ser lanÁada com data anterior a data do atendimento."###"AtenÁ„o"###"LanÁamento Mat/Med"
    ElseIf !Empty(M->GCY_DATALT) .AND. !(lRet := !(dDataMM   > M->GCY_DATALT .Or. (dDataMM  == M->GCY_DATALT .And. oGDMM:aCols[oGDMM:nAt, nMMHORDES] > M->GCY_HORALT)))
     HS_MsgInf(STR0113, STR0034, STR0110) //"Despesa n„o pode ser lanÁada com data posterior a data da alta."###"AtenÁ„o"###"LanÁamento Mat/Med"
    ElseIf !(lRet := !(dDataMM  > dDataBase .Or. (dDataMM  == dDataBase .And. oGDMM:aCols[oGDMM:nAt, nMMHORDES] > Time())))
     HS_MsgInf(STR0133, STR0034, STR0110) //"Despesa n„o pode ser lanÁada com data posterior a data corrente.""###"AtenÁ„o"###"LanÁamento Mat/Med"
    Endif
   Endif
  Endif 
 
 ElseIf nVld == 21  //Codigo Motivo Cobranca AIH
	 If !(lRet := HS_SeekRet("GH8","M->GCZ_CMCAIH",1,.F.,"GCZ_DMCAIH","GH8_DMCAIH",,.T.) )
		 HS_MsgInf(STR0114, STR0034, STR0115) //"Motivo de CobranÁa n„o cadastrado."###"AtenÁ„o"###"Cadastro Motivo de CobranÁa"
 	EndIf
	
 ElseIf nVld == 22 //Codigo Oficio
 	If !(lRet := HS_SeekRet("GH2","M->GCZ_CDCBOR",1,.F.,"GCZ_DSCBOR","GH2_DSCBOR",,.T.) )
 		HS_MsgInf(STR0116, STR0034, STR0117) //"OfÌcio n„o cadastrado"###"AtenÁ„o"###"Cadastro OfÌcio"
 	EndIf
 	
 ElseIf nVld == 23 //Codigo Nac. Atv Economica
 	If !(lRet := HS_SeekRet("GHB","M->GCZ_CDCCNA",1,.F.,"GCZ_DESCNA","GHB_DESCNA",,.T.) )
 		HS_MsgInf(STR0118, STR0034, STR0119) //"CÛdigo nacional de atividade econÙmica n„o cadastrado."###"AtenÁ„o"###"Cadastro Nac. Ativ. Econ."
 	EndIf
 	
 ElseIf nVld == 24 //Campos RNs
 	For nCont := 1 To Len(oGDPR:aCols)
 		If !oGDPR:aCols[nCont, Len(oGDPR:aHeader) + 1]
 			If lRet := AllTrim(oGDPR:aCols[nCont, nPRCODDES]) $ GetMV("MV_PRPARTO")
 				Exit
 			Else
 				lRet := .F.
 			EndIf
 		EndIf
 	Next
	
 ElseIf nVld == 25 //Data autorizacao
 	If !(lRet := M->GCZ_DATAUT >= M->GCY_DATATE)
 		HS_MsgInf(STR0120, STR0034, STR0121) //"Data da AutorizaÁ„o inferior a data do Atendimento."###"AtenÁ„o"###"ValidaÁ„o de campos"
 	ElseIf !(lRet := M->GCZ_DATAUT <= DDATABASE)
 		HS_MsgInf(STR0122, STR0034, STR0121) //"Data da AutorizaÁ„o superior a data atual."###"AtenÁ„o"###"ValidaÁ„o de campos"
 	EndIf
	
 ElseIf nVld == 26 //Proced. Autor.
  If ReadVar() == "M->GCZ_CPRAU1"
   If !(lRet := HS_SeekRet("GA7","M->GCZ_CPRAU1",1,.F.,"GCZ_DPRAU1","GA7_DESC",,.T.) )
 	 	HS_MsgInf(STR0123, STR0034, STR0124) //"CÛdigo do Procedimento n„o cadastrado."###"AtenÁ„o"###"Cadastro Procedimento"
 	 EndIf	
 	ElseIf ReadVar() == "M->GCZ_CPRAU2"
   If !(lRet := HS_SeekRet("GA7","M->GCZ_CPRAU2",1,.F.,"GCZ_DPRAU2","GA7_DESC",,.T.) )
 	 	HS_MsgInf(STR0123, STR0034, STR0124) //"CÛdigo do Procedimento n„o cadastrado."###"AtenÁ„o"###"Cadastro Procedimento"
 	 EndIf
  ElseIf ReadVar() == "M->GCZ_CPRAU3"
   If !(lRet := HS_SeekRet("GA7","M->GCZ_CPRAU3",1,.F.,"GCZ_DPRAU3","GA7_DESC",,.T.) )
 	 	HS_MsgInf(STR0123, STR0034, STR0124) //"CÛdigo do Procedimento n„o cadastrado."###"AtenÁ„o"###"Cadastro Procedimento"
 	 EndIf		 	
  ElseIf ReadVar() == "M->GCZ_CPRAU4"
   If !(lRet := HS_SeekRet("GA7","M->GCZ_CPRAU4",1,.F.,"GCZ_DPRAU4","GA7_DESC",,.T.) )
 	 	HS_MsgInf(STR0123, STR0034, STR0124) //"CÛdigo do Procedimento n„o cadastrado."###"AtenÁ„o"###"Cadastro Procedimento"
 	 EndIf		 
 	ElseIf ReadVar() == "M->GCZ_CPRAU5"
   If !(lRet := HS_SeekRet("GA7","M->GCZ_CPRAU5",1,.F.,"GCZ_DPRAU5","GA7_DESC",,.T.) )
 	 	HS_MsgInf(STR0123, STR0034, STR0124) //"CÛdigo do Procedimento n„o cadastrado."###"AtenÁ„o"###"Cadastro Procedimento"
 	 EndIf	
  EndIf
 
 ElseIf nVld == 27 //Acompanhante
  If M->GCY_ACOMPA == "1" //Nao
   lRet := .F.
   M->GCY_NMACOM := SPACE(LEN(GCY->GCY_NMACOM))
  EndIf
 ElseIf nVld == 29
  If ReadVar() == "M->" + PrefixoCpo(cAliasPR) + "_CODCID"
   If!(lRet := HS_SeekRet("GAS","'" + &("M->" + PrefixoCpo(cAliasPR) + "_CODCID") + "'", 1, .F., PrefixoCpo(cAliasPR) + "_DESCID", "GAS_PATOLO",,.T.))
	  	HS_MsgInf(STR0125, STR0034, STR0126) //"CÛdigo do CID n„o cadastrado."###"AtenÁ„o"###"LanÁamento de Despesas"
 	 EndIf	
   If!(lRet := HS_SeekRet("GHH","'" + oGDPR:aCols[oGDPR:nAt, nPRCODDES] + &("M->" + PrefixoCpo(cAliasPR) + "_CODCID") + "'", 1, .F.,,,,.T.))
	  	HS_MsgInf(STR0183 + " [" + oGDPR:aCols[oGDPR:nAt, nPRCODDES] + "]", STR0034, STR0126) //"O CID informado nao est· relacionado com o procedimento"###"AtenÁ„o"###"LanÁamento de Despesas"
 	 EndIf	 	 
 	ElseIf ReadVar() == "M->" + PrefixoCpo(cAliasPR) + "_CDAPRO"
 	 If!(lRet := HS_SeekRet("GH1","'" + &("M->" + PrefixoCpo(cAliasPR) + "_CDAPRO") + "'", 1, .F., PrefixoCpo(cAliasPR) + "_DSAPRO", "GH1_DSAPRO",,.T.))
	  	HS_MsgInf(STR0127, STR0034, STR0126) //"CÛdigo da atividade profissional n„o cadastrada."###"AtenÁ„o"###"LanÁamento de Despesas"
 	 EndIf	 
   If!(lRet := HS_SeekRet("GHD","'" + oGDPR:aCols[oGDPR:nAt, nPRCODDES] + &("M->" + PrefixoCpo(cAliasPR) + "_CDAPRO") + "'", 1, .F.,,,,.T.))
	  	HS_MsgInf(STR0184 + " [" + oGDPR:aCols[oGDPR:nAt, nPRCODDES] + "]", STR0034, STR0126) //"A Atividade Profissional informada nao est· relacionado com o procedimento"###"AtenÁ„o"###"LanÁamento de Despesas"
 	 EndIf	 	 
 	ElseIf ReadVar() == "M->" + PrefixoCpo(cAliasPR) + "_CDGATE"
 	 If!(lRet := HS_SeekRet("GH3","'" + &("M->" + PrefixoCpo(cAliasPR) + "_CDGATE") + "'", 1, .F., PrefixoCpo(cAliasPR) + "_DSGATE", "GH3_DSGATE",,.T.))
	  	HS_MsgInf(STR0128, STR0034, STR0126) //"CÛdigo do grupo de atendimento n„o cadastrado."###"AtenÁ„o"###"LanÁamento de Despesas"
 	 EndIf	
   If!(lRet := HS_SeekRet("GHF","'" + oGDPR:aCols[oGDPR:nAt, nPRCODDES] + &("M->" + PrefixoCpo(cAliasPR) + "_CDGATE") + "'", 1, .F.,,,,.T.))
	  	HS_MsgInf(STR0185 + " [" + oGDPR:aCols[oGDPR:nAt, nPRCODDES] + "]", STR0034, STR0126) //"O Grupo de Atendimento informado n„o est· relacionado com o procedimento."###"AtenÁ„o"###"LanÁamento de Despesas"
 	 EndIf	 	 
 	ElseIf ReadVar() == "M->" + PrefixoCpo(cAliasPR) + "_CDTATE"
 	 If!(lRet := HS_SeekRet("GH4","'" + &("M->" + PrefixoCpo(cAliasPR) + "_CDTATE") + "'", 1, .F., PrefixoCpo(cAliasPR) + "_DSTATE", "GH4_DSTATE",,.T.))
	  	HS_MsgInf(STR0129, STR0034, STR0126) //"CÛdigo do tipo de atendimento n„o cadastrado."###"AtenÁ„o"###"LanÁamento de Despesas"
 	 EndIf
   If!(lRet := HS_SeekRet("GHG","'" + oGDPR:aCols[oGDPR:nAt, nPRCODDES] + &("M->" + PrefixoCpo(cAliasPR) + "_CDTATE") + "'", 1, .F.,,,,.T.))
	  	HS_MsgInf(STR0186 + " [" + oGDPR:aCols[oGDPR:nAt, nPRCODDES] + "]", STR0034, STR0126) //"O Tipo de Atendimento informado n„o est· relacionado com o procedimento."###"AtenÁ„o"###"LanÁamento de Despesas"
 	 EndIf	 	 
 	Endif 

 ElseIf nVld == 30
  If cMv_Atesus == "S" 
   If FunName() <> "HSPAHP12" .AND. oGDGcz:aCols[oGDGcz:nAt, nGczCodPla] $ __cCodBPA+"/"+__cCodPAC+"/"+__cCodAIH
    HS_MsgInf(STR0130, STR0034, STR0131) //"AlteraÁ„o n„o permitida para este plano."###"AtenÁ„o"###"ValidaÁ„o Nr guia"
    lRet := .F. 
   ElseIf FunName() == "HSPAHP12" .AND. oGDGcz:aCols[oGDGcz:nAt, nGczCodPla] == __cCodBPA
    HS_MsgInf(STR0130, STR0034, STR0131) //"AlteraÁ„o n„o permitida para este plano."###"AtenÁ„o"###"ValidaÁ„o Nr guia"
    lRet := .F. 
   Endif
  Endif 
  If lRet
   If !(lVldGui := HS_VLDGUI(oGDGcz:aCols[oGDGcz:nAt, nGczCodPla]))
    lRet := .F.
   Endif 
  Endif
  
  If lVldGui .AND. oGDGcz:aCols[oGDGcz:nAt, nGczCodPla] == __cCodAIH .AND. FunName() == "HSPAHP12"  
   If HS_CountTB("GCZ", "GCZ_NRGUIA  = '" + M->GCZ_NRGUIA + "' AND GCZ_REGATE = '"+ M->GCY_REGATE + "' ") > 0    
    oGDGcz:aCols[oGDGcz:nAt, nGczIdGuia] := "5"
   Else
    oGDGcz:aCols[oGDGcz:nAt, nGczIdGuia] := "1"
   Endif
  Endif  
 ElseIf nVld == 31  // Validacao dos campos GCY_NMBENE e GCY_HOSBEN
  If ReadVar() == "M->GCY_NMBENE"
   If !(M->GCY_CDMOTD $ cMvMTDOA)
    M->GCY_NMBENE := Space(Len(GCY->GCY_NMBENE))
    lRet := .F.    
   EndIf   
  EndIf 
  
  If ReadVar() == "M->GCY_DSBENE"
   If !(M->GCY_CDMOTD $ cMvMTDOA)
    M->GCY_DSBENE := Space(Len(GCY->GCY_DSBENE))
    lRet := .F.    
   EndIf   
  EndIf 
  
  If ReadVar() == "M->GCY_HOSBEN"
   If !(M->GCY_CDMOTD $ cMvMTDOA) 
    M->GCY_HOSBEN := Space(Len(GCY->GCY_HOSBEN))   
    lRet := .F.    
   EndIf   
  EndIf
  
 ElseIf nVld == 32 // Tipo de Doacao 
  If !(lRet := HS_SeekRet("GGE", "M->GCY_CDTIPD", 1, .F., "GCY_DSTIPD", "GGE_DSTIPD"))
   HS_MsgInf(STR0176, STR0034, STR0177)//"Este tipo de doaÁ„o n„o existe."###"AtenÁ„o"###"ValidaÁ„o de Tipo de DoaÁ„o"
  ElseIf !(lRet := FS_VldInt(cOk))
   Return(.F.)
  EndIf
 ElseIf nVld == 33 // ValidaÁ„o do RG do paciente
 
  If !Empty(M->GCY_RG) .And. !Empty(M->GCY_ORGEMI)
   If (lRet := HS_SeekRet("GBH","M->GCY_RG + M->GCY_ORGEMI", 6, .F., "GCY_REGGER", "GBH_CODPAC",,, .T.))
    cGbhRg    := M->GCY_RG
    cGbhRgOrg := M->GCY_ORGEMI
    lTmpInclui := Inclui
    lTmpAltera := Altera 
    Inclui := .F.
    Altera := .T.
    HS_A58('GBH', GBH->(RecNo()), 4)    
    Inclui := lTmpInclui
    Altera := lTmpAltera
    HS_VldM24(, 4)                
   Else                     
    // Fazer uma funcao que limpa o historico de conteudo dos parametros
    aAreaTmp := GetArea()
    DbSelectArea("SX1")
    DbSetOrder(1)
    DbSeek("HSM24D")
    While SX1->X1_GRUPO == "HSM24D" .And. !(SX1->(Eof()))
     Reclock("SX1", .F.)
      SX1->X1_CNT01 := SPACE(SX1->X1_TAMANHO)
     MsUnlock()
     SX1->(DbSkip())
    End
    RestArea(aAreaTmp)
    
    If Pergunte("HSM24D", .T.)
     cFiltro := HS_FilRG()
     If lRet := HS_ConPac(, .F., cFiltro)
      M->GCY_REGGER := GBH->GBH_CODPAC
      lRet := HS_VldM24(, 4)
     EndIf
    EndIf    
   EndIf   
  EndIf
 EndIf

 DbSelectArea(cAliasOld)                                                                     

Return(lRet)

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥HS_EXTM24 ≥ Autor ≥ Robson Ramiro A. Olive≥ Data ≥ 16.03.05 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descricao ≥ Chama Extrato do paciente                                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ HS_EXTM24()                                                ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ SIGAHSP                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Function HS_EXTM24(cAliasM24, nRegM24, nOpcM24)
 Local cCodPac := ""
 
 HS_PosSX1("HSP24B01", GCY->GCY_REGGER)

 If !Pergunte("HSP24B", .T.)
 	Return()	
 EndIf  

 If !Empty(MV_PAR01) .and. MV_PAR01 <> GCY->GCY_REGGER    
  cCodPac := MV_PAR01  
 Else
  cCodPac := GCY->GCY_REGGER
 Endif 

 HS_EXTM24C(cCodPac, "P", nOpcM24)

Return(Nil)

// Legenda dos atendimentos
Function HS_LegM24()

 Local lHsM24Leg := ExistBlock("HSM24LEG")
 Local aLegM24 := {} 
                                         
 If cGcyAtendi == "3" 
  aLegM24 := {{"BR_VERDE"   , STR0069}, ;//"Recepcao"
              {"BR_AMARELO" , STR0196}, ;//"Evas„o"
 		 										{"BR_AZUL"    , STR0070}, ;//"Espera"
 			 									{"BR_LARANJA" , STR0065}, ;//"Repouso"
              {"BR_CINZA"   , STR0068}}  //"Cancelado"
 Else
  aLegM24 := {{"BR_VERDE"   , STR0069}, ;//"Recepcao"
              {"BR_AMARELO" , STR0067}, ;//"Alta MÈdica"
 	 											{"BR_VERMELHO", STR0066}, ;//"Admitido C.C./C.O."  
 		 										{"BR_AZUL"    , STR0070}, ;//"Espera"
 			 									{"BR_LARANJA" , STR0065}, ;//"Repouso"
              {"BR_CINZA"   , STR0068}}  //"Cancelado"             
 EndIf 
 
 If lHsM24Leg
  aLegM24 := Execblock("HSM24LEG", .F., .F., aLegM24)
 Endif       

 BrwLegenda(cCadastro, STR0015, aLegM24) //"Legenda"
 
Return(Nil) 

// Detalhamento dos kits
Function HS_M24Kit()
 Local aArea   := GetArea()
 Local nForDes := 0, nPosDes := 0, nQtdDes := oGDMM:aCols[oGDMM:nAt, nMMQtdDes]
 Local aRMMOld := aClone(__aRMatMed), aRTDOld := aClone(__aRTaxDia), nRDes := 0
 Local cCodLoc := IIF(nMMCodLoc>0, oGDMM:aCols[oGDMM:nAt, nMMCodLoc], "")
 Local cNomLoc := IIF(nMMCodLoc>0, oGDMM:aCols[oGDMM:nAt, nMMNomLoc], "")
 Local aMMKit  := __aIteKit[1]
 Local aTDKit  := __aIteKit[2]                        
 Local nUMM    := len(oGDMM:aHeader) + 1 
 Local nUTD    := Len(oGDTD:aHeader) + 1
                           
 If FunName() <> "HSPAHM19"
  DbSelectArea("GCU")
  DbSetOrder(1)
  DbSeek(xFilial("GCU") + cGcuCodTpG/*oGDGCZ:aCols[oGDGCZ:nAt, nGCZCODTPG]*/) // + oGDGCZ:aCols[oGDGCZ:nAt, nGCZCODPLA])
 EndIf 

 //Materiais/Medicamentos
 If IIF(FunName() <> "HSPAHM19" , GCU->GCU_MATMED == "1", .T.) .and. Len(aMMKit) > 0
  For nForDes := 1 To Len(aMMKit) 
   If nMMCodLoc == 0
    nPosDes := aScan(oGDMM:aCols, {| aVet | !aVet[nUMM] .And. aVet[nMMCodDes] == PadR(aMMkit[nForDes, 1], Len(&(cPrefiMM + "_CODDES")))})
   Else
    nPosDes := aScan(oGDMM:aCols, {| aVet | !aVet[nUMM] .And. aVet[nMMCodDes] == PadR(aMMkit[nForDes, 1], Len(&(cPrefiMM + "_CODDES"))) .And. aVet[nMMCodLoc] == cCodLoc })  
   Endif 
   nPosDes := IIf(nPosDes == 0, aScan(oGDMM:aCols, {| aVet | !aVet[nUMM] .And. Empty(aVet[nMMCodDes])}), nPosDes)  
   If nPosDes == 0
    oGDMM:AddLine(.F., .F.)
    oGDMM:lNewLine := .F.    
    nPosDes := Len(oGDMM:aCols)
   EndIf
   
   If !Empty(oGDMM:aCols[nPosDes, nMMCodDes])
    oGDMM:aCols[nPosDes, nMMQtdDes] += (nQtdDes * aMMkit[nForDes, 2])
   Else 
    oGDMM:aCols[nPosDes, nMMQtdDes] := (nQtdDes * aMMkit[nForDes, 2])
   EndIf
   If nMMCodLoc > 0 .and. Empty(oGDMM:aCols[nPosDes, nMMCodLoc])
    oGDMM:aCols[nPosDes, nMMCodLoc] := cCodLoc
    oGDMM:aCols[nPosDes, nMMNomLoc] := cNomLoc   
   Endif
   oGDMM:aCols[nPosDes, nMMCodDes] := PadR(aMMkit[nForDes, 1], Len(&(cPrefiMM + "_CODDES")))
   oGDMM:aCols[nPosDes, nMMCodKit] := aMMkit[nForDes, 3]
   oGDMM:aCols[nPosDes, nMMDesKit] := aMMkit[nForDes, 4]
   If FunName() <> "HSPAHM19"
    oGDMM:aCols[nPosDes, nMMCodBar] := HS_IniPadr("SB1", 1, PadR(aMMkit[nForDes, 1], Len(SB1->B1_COD)), "B1_CODBAR",,.F.)
   EndIf 
   
   For nRDes := 1 To Len(__aRMatMed)
    __aRMatMed[nRDes, 1] := StrTran(__aRMatMed[nRDes, 1], "oGDMM:nAt", AllTrim(Str(nPosDes))) 
   Next 
   
   If FunName() <> "HSPAHM19"
    HS_VMatMed(cGczCodPla/*oGDGcz:aCols[oGDGcz:nAt, nGczCodPla]*/, oGDMM:aCols[nPosDes, nMMCodDes], cGcsArmSet, .F., .F., {.F., oGDMM:aCols[nPosDes, nMMQtdDes]},,,__cCtrEst)
   Else
    HS_VMatMed(M->GO0_CODPLA, oGDMM:aCols[nPosDes, nMMCodDes], , , , , , M->GO0_DATPRE, oGDMM:aCols[nPosDes, nMMCodLoc])
   EndIf 
   
   __aRMatMed := aClone(aRMMOld)
  Next
 Endif
 
 //Taxas e Diarias
 If IIF(FunName() <> "HSPAHM19" , GCU->GCU_TAXDIA == "1", .T.)  .and. Len(aTDKit) > 0  //O tipo de guia permite taxas/diarias

  For nForDes := 1 To Len(aTDKit) 
   If nTDCodLoc == 0
    nPosDes := aScan(oGDTD:aCols, {| aVet | !aVet[nUTD] .And. aVet[nTDCodDes] == PadR(aTDkit[nForDes, 1], Len(&(cPrefiTD + "_CODDES")))})
   Else
    nPosDes := aScan(oGDTD:aCols, {| aVet | !aVet[nUTD] .And. aVet[nTDCodDes] == PadR(aTDkit[nForDes, 1], Len(&(cPrefiTD + "_CODDES"))) .And. aVet[nTDCodLoc] == cCodLoc })  
   Endif 
   nPosDes := IIf(nPosDes == 0, aScan(oGDTD:aCols, {| aVet | !aVet[nUTD] .And. Empty(aVet[nTDCodDes])}), nPosDes)  
   If nPosDes == 0
    oGDTD:AddLine(.F., .F.)
    oGDTD:lNewLine := .F.    
    nPosDes := Len(oGDTD:aCols)                    
   EndIf
   
   If !Empty(oGDTD:aCols[nPosDes, nTDCodDes])
    oGDTD:aCols[nPosDes, nTDQtdDes] += (nQtdDes * aTDkit[nForDes, 2])
   Else 
    oGDTD:aCols[nPosDes, nTDQtdDes] := (nQtdDes * aTDkit[nForDes, 2])
   EndIf
   If nTDCodLoc > 0 .and. Empty(oGDTD:aCols[nPosDes, nTDCodLoc])
    oGDTD:aCols[nPosDes, nTDCodLoc] := cCodLoc
    oGDTD:aCols[nPosDes, nTDNomLoc] := cNomLoc   
   Endif
   oGDTD:aCols[nPosDes, nTDCodDes] := PadR(aTDKit[nForDes, 1], Len(&(cPrefiTD + "_CODDES")))
   oGDTD:aCols[nPosDes, nTDCodKit] := aTDkit[nForDes, 3]
   oGDTD:aCols[nPosDes, nTDDesKit] := aTDkit[nForDes, 4]
    
   For nRDes := 1 To Len(__aRTaxDia)
    __aRTaxDia[nRDes, 1] := StrTran(__aRTaxDia[nRDes, 1], "oGDTD:nAt", AllTrim(Str(nPosDes))) 
   Next 
  
   If FunName() <> "HSPAHM19"
    HS_VldTaxD(cGczCodPla, cCodLoc, oGDTD:aCols[nPosDes, nTDCodDes])
   Else
    HS_VldTaxD(M->GO0_CODPLA, cCodLoc, oGDTD:aCols[nPosDes, nTDCodDes])
   EndIf 
  
   __aRTaxDia := aClone(aRTDOld)
  Next 
   
 Endif
    
 oGDMM:oBrowse:Refresh()
 oGDTD:oBrowse:Refresh()

Return(Nil)

// Detalhamento dos proced. padrao
Function HS_M24Pct(cOriPct)
 Local nForPct := 0, aRPrOld := aClone(__aRProced), aRMMOld := aClone(__aRMatMed), aRTDOld := aClone(__aRTaxDia)
 Local nPosDes := 0, nQtdDes := 0, cCodLoc := "", nRDes := 0, dDatDes := CToD(" "), cHorDes := ""
 Local nUMM := Len(oGDMM:aHeader) + 1
 Local nUPR := Len(oGDPR:aHeader) + 1
 Local nUTD := Len(oGDTD:aHeader) + 1   
  
 nQtdDes := IIf(cOriPct == "P", oGDPr:aCols[oGDPR:nAt, nPRQtdDes], oGDTD:aCols[oGDTD:nAt, nTDQtdDes])
 dDatDes := IIf(cOriPct == "P", oGDPr:aCols[oGDPR:nAt, nPRDatDes], oGDTD:aCols[oGDTD:nAt, nTDDatDes])
 cHorDes := IIf(cOriPct == "P", oGDPr:aCols[oGDPR:nAt, nPRHorDes], oGDTD:aCols[oGDTD:nAt, nTDHorDes])    
 
 cCodLoc := IIf(cOriPct == "P", IIf(nPRCodLoc > 0, oGDPr:aCols[oGDPR:nAt, nPRCodLoc], ""), IIf(nTDCodLoc > 0, oGDTD:aCols[oGDTD:nAt, nTDCodLoc], ""))
 cCodLoc := IIf(Empty(cCodLoc), cLctCodLoc, cCodLoc)                                             
 
 aSort(__aItePct,,, {| X, Y | X[7] > Y[7]}) // Ordena para colocar o item principal na primeira linha do __aItePct
  
 For nForPct := 1 To Len(__aItePct)
  If     __aItePct[nForPct, 1] == "0" // Materiais e Medicamentos
   If (nPosDes := aScan(oGDMM:aCols, {| aVet | !aVet[nUMM] .And. Empty(aVet[nMMCodDes])})) == 0
    oGDMM:AddLine(.F., .F.)
    oGDMM:lNewLine := .F.
    nPosDes := Len(oGDMM:aCols)                    
   EndIf 
   
   If !Empty(oGDMM:aCols[nPosDes, nMMCodDes])
    oGDMM:aCols[nPosDes, nMMQtdDes] += (nQtdDes * __aItePct[nForPct, 3])
   Else 
    oGDMM:aCols[nPosDes, nMMQtdDes] := (nQtdDes * __aItePct[nForPct, 3])
   EndIf 
   oGDMM:aCols[nPosDes, nMMCodDes] := PadR(AllTrim(__aItePct[nForPct, 2]), Len(&(cPrefiMM + "_CODDES")))
   oGDMM:aCols[nPosDes, nMMCodPct] := __aItePct[nForPct, 5]
   oGDMM:aCols[nPosDes, nMMDesPct] := __aItePct[nForPct, 6]
                                                                        
   For nRDes := 1 To Len(__aRMatMed)
    __aRMatMed[nRDes, 1] := StrTran(__aRMatMed[nRDes, 1], "oGDMM:nAt", AllTrim(Str(nPosDes)))
   Next 
   
   If Type("nMMCodLoc") # "U" .And. nMMCodLoc > 0
    oGDMM:aCols[nPosDes, nMMCodLoc] := cCodLoc
    oGDMM:aCols[nPosDes, nMMNomLoc] := HS_IniPadr("GCS", 1, cCodLoc, "GCS_NOMLOC",,.F.)
   EndIf
   
   If Type("nMMDatDes") # "U" .And. nMMDatDes > 0
    oGDMM:aCols[nPosDes, nMMDatDes] := dDatDes
   EndIf
        
   If Type("nMMHorDes") # "U" .And. nMMHorDes > 0
    oGDMM:aCols[nPosDes, nMMHorDes] := cHorDes
   EndIf
   
   HS_VMatMed(cGczCodPla, oGDMM:aCols[nPosDes, nMMCodDes], cGcsArmSet, .F., .F., {.F., oGDMM:aCols[nPosDes, nMMQtdDes]},,,cCodLoc)
  ElseIf __aItePct[nForPct, 1] == "1" // Procedimentos
   If (__aItePct[nForPct, 7]) // Se verdadeiro indica que È o procedimento pricipal do pacote
    nPosDes := oGDPr:nAt
   Else
    oGDPR:AddLine(.F., .F.)
    oGDPR:lNewLine := .F.    
    nPosDes := Len(oGDPR:aCols)
   EndIf
   
   oGDPr:nAt := nPosDes
             
   oGDPR:aCols[nPosDes, nPRQtdDes] := (nQtdDes * __aItePct[nForPct, 3])
   oGDPR:aCols[nPosDes, nPRCodDes] := PadR(AllTrim(__aItePct[nForPct, 2]), Len(&(cPrefiPR + "_CODDES")))   
   oGDPR:aCols[nPosDes, nPRCodPct] := __aItePct[nForPct, 5]
   oGDPR:aCols[nPosDes, nPRDesPct] := __aItePct[nForPct, 6]
   
   /*For nRDes := 1 To Len(__aRProced)
    __aRProced[nRDes, 1] := StrTran(__aRProced[nRDes, 1], "oGDPR:nAt", AllTrim(Str(nPosDes))) 
   Next*/

   If Type("nPRCodLoc") # "U" .And. nPRCodLoc > 0
    oGDPR:aCols[nPosDes, nPRCodLoc] := cCodLoc
    oGDPR:aCols[nPosDes, nPRNomLoc] := HS_IniPadr("GCS", 1, cCodLoc, "GCS_NOMLOC",,.F.)
   EndIf
   
   If Type("nPRDatDes") # "U" .And. nPRDatDes > 0
    oGDPR:aCols[nPosDes, nPRDatDes] := dDatDes
   EndIf
        
   If Type("nPRHorDes") # "U" .And. nPRHorDes > 0
    oGDPR:aCols[nPosDes, nPRHorDes] := cHorDes
   EndIf 
   
   If cGcyAtendi == "3"
    oGDPR:aCols[nPosDes, nPRCODCRM] := M->GCY_CODCRM
    oGDPR:aCols[nPosDes, nPRNomMed] := M->GCY_NOMMED
   EndIf  
                  
   If !HS_MntEqp(oGDPr, oGDTD, oGDPR:aCols[nPosDes, nPRCodDes])
    HS_VProHon(cGczCodPla, cCodLoc, oGDPR:aCols[nPosDes, nPRCodDes])
   EndIf   
   
  ElseIf __aItePct[nForPct, 1] == "2" // Taxas e Diarias                                                             
   If __aItePct[nForPct, 7] // Se verdadeiro indica que È a taxa/diaria pricipal do pacote
    nPosDes := oGDTD:nAt
   Else                                                                                             
    If (nPosDes := aScan(oGDTD:aCols, {| aVet | !aVet[nUTD] .And. Empty(aVet[nTDCodDes])})) == 0// .Or. (nPosDes == oGDTD:nAt)
     oGDTD:AddLine(.F., .F.)
     oGDTD:lNewLine := .F.    
     nPosDes := Len(oGDTD:aCols)
    EndIf                                           
   EndIf
             
   If !Empty(oGDTD:aCols[nPosDes, nTDCodDes])
    oGDTD:aCols[nPosDes, nTDQtdDes] += (nQtdDes * __aItePct[nForPct, 3])
   Else                                                                                     
    oGDTD:aCols[nPosDes, nTDQtdDes] := (nQtdDes * __aItePct[nForPct, 3])
   EndIf 
   oGDTD:aCols[nPosDes, nTDCodDes] := PadR(AllTrim(__aItePct[nForPct, 2]), Len(&(cPrefiTD + "_CODDES")))
   
   oGDTD:aCols[nPosDes, nTDCodPct] := __aItePct[nForPct, 5]
   oGDTD:aCols[nPosDes, nTDDesPct] := __aItePct[nForPct, 6]
   
   For nRDes := 1 To Len(__aRTaxDia)
    __aRTaxDia[nRDes, 1] := StrTran(__aRTaxDia[nRDes, 1], "oGDTD:nAt", AllTrim(Str(nPosDes))) 
   Next
   
   If Type("nTDCodLoc") # "U" .And. nTDCodLoc > 0
    oGDTD:aCols[nPosDes, nTDCodLoc] := cCodLoc
    oGDTD:aCols[nPosDes, nTDNomLoc] := HS_IniPadr("GCS", 1, cCodLoc, "GCS_NOMLOC",,.F.)
   EndIf  
   
   If Type("nTDDatDes") # "U" .And. nTDDatDes > 0
    oGDTD:aCols[nPosDes, nTDDatDes] := dDatDes
   EndIf
        
   If Type("nTDHorDes") # "U" .And. nTDHorDes > 0
    oGDTD:aCols[nPosDes, nTDHorDes] := cHorDes
   EndIf
                  
   HS_VldTaxD(cGczCodPla, cCodLoc, oGDTD:aCols[nPosDes, nTDCodDes])
  EndIf 
  
 // __aRProced := aClone(aRPrOld)
  __aRMatMed := aClone(aRMMOld)
  __aRTaxDia := aClone(aRTDOld)
 Next
 
 oGDMM:oBrowse:Refresh()
 oGDTD:oBrowse:Refresh()
 oGDPR:oBrowse:Refresh()
Return(Nil)

// Detalhamento do atendimento de agenda ambulatorial
Function HS_M24Agd()
 Local cNomMed := ""
 Local aArea :={}, cCodCon := "", nCont :=0 
 
 cAgdFilAge := IIf(cGcyAtendi == "0", GMJ->GMJ_FILAGE, GM8->GM8_FILAGE)
 cAgdCodAge := IIf(cGcyAtendi == "0", GMJ->GMJ_CODAGE, GM8->GM8_CODAGE)
 cGczCodPla := IIf(cGcyAtendi == "0", GMJ->GMJ_CODPLA, GM8->GM8_CODPLA)
 cGcyRegGer := IIf(cGcyAtendi == "0", GMJ->GMJ_REGGER, GM8->GM8_REGGER)
 
 cNomMed := HS_IniPadr("SRA", 11, IIf(cGcyAtendi == "0", GMJ->GMJ_CODCRM, GM8->GM8_CODCRM), "RA_NOME",,.F.)

 M->GCY_REGGER := cGcyRegGer
 M->GCY_NOME   := IIf(cGcyAtendi == "0", GMJ->GMJ_NOMPAC, GM8->GM8_NOMPAC)
 If cGcyAtendi # "0" 
  M->GCY_CODLOC := GM8->GM8_CODLOC
  M->GCY_NOMLOC := HS_IniPadr("GCS", 1, GM8->GM8_CODLOC, "GCS_NOMLOC",,.F.)
 Else
  M->GCY_CIDINT := GMJ->GMJ_CODPAT
  M->GCY_DCIDIN := HS_IniPadr("GAS", 1, GMJ->GMJ_CODPAT, "GAS_PATOLO",,.F.)
 EndIf 
 M->GCY_CODCRM := IIf(cGcyAtendi == "0", GMJ->GMJ_CODCRM, GM8->GM8_CODCRM)
 M->GCY_NOMMED := cNomMed
           
 If !Empty(M->GCY_REGGER)
  If !HS_VldM24(, 4)
   If !HS_LstAgd(cM24Par01, dDataBase, IIf(cGcyAtendi == "0", "GMJ", "GM8")) // Busca pacientes agendados.
    Return(.F.)
   EndIf 
  EndIf
 EndIf 
 If cGcyAtendi # "0" .Or. (cGcyAtendi == "0" .And. lOrigemExt) 
  lIncPro := .F.
 Endif
 If !Empty(M->GCY_CODCRM)
  HS_VldM24(, 5)
 EndIf 
 
 HS_DefVar("GBH", 1, cGcyRegGer, {{"M->GCY_DTNASC", "GBH->GBH_DTNASC"}, ;
                                  {"M->GCY_SEXO"  , "GBH->GBH_SEXO"  }})

 
 oGDGcz:aCols[1, nGczCodPla] := cGczCodPla
 oGDGcz:aCols[1, nGczDesPla] := HS_IniPadr("GCM", 2, cGczCodPla, "GCM_DESPLA",,.F.)
 oGDGcz:aCols[1, nGczSqCatP] := GD4->GD4_SQCATP  
 oGDGcz:aCols[1, nGczDsCatP] := HS_IniPadr("GFV", 1, GD4->GD4_CODPLA + GD4->GD4_SQCATP, "GFV_NOMCAT",,.F.)
 oGDGcz:aCols[1, nGCZNrGuia] := IIf(cGcyAtendi == "0", GMJ->GMJ_NRGUIA, SPACE(LEN(oGDGcz:aCols[1, nGCZNrGuia])))
 oGDGcz:aCols[1, nGCZNrSen1] := IIf(cGcyAtendi == "0", GMJ->GMJ_NRSEN1, SPACE(LEN(oGDGcz:aCols[1, nGCZNrSen1])))
 oGDGcz:aCols[1, nGCZNrSen2] := IIf(cGcyAtendi == "0", GMJ->GMJ_NRSEN2, SPACE(LEN(oGDGcz:aCols[1, nGCZNrSen2])))
 oGDGcz:aCols[1, nGCZNrSen3] := IIf(cGcyAtendi == "0", GMJ->GMJ_NRSEN3, SPACE(LEN(oGDGcz:aCols[1, nGCZNrSen3])))
 IIF(cGcyAtendi == "0", oGDGcz:aCols[1, nGCZQtDias] := GMJ->GMJ_QTDIAS, NIL)
 oGDGcz:aCols[1, nGczCodCrm] := IIf(cGcyAtendi == "0", GMJ->GMJ_CODCRM, GM8->GM8_CODCRM)
 oGDGcz:aCols[1, nGczNomMed] := cNomMed
 oGDGcz:oBrowse:Refresh() 
 
 //Se for herdado da reserva... buscar materiais/medicamentos e procedimentos
 //e alimentar o GE2 e GE3
 If cGcyAtendi == "0"
  aArea := GetArea()
  nCont :=1
  DbSelectArea("GEB")
  DbSetOrder(1)//GEB_FILIAL+GEB_CODAGE+GEB_ITEM+GEB_CODMAT
  If DbSeek(xFilial("GEB") + GMJ->GMJ_CODAGE)
   cCodCon := Posicione("GCM", 2, xFilial("GCM") + cGczCodPla, "GCM_CODCON")
   While !Eof() .And. xFilial("GEB") == GEB->GEB_FILIAL .And. GMJ->GMJ_CODAGE == GEB->GEB_CODAGE
    If HS_VldVig("GA4", "GA4_FILIAL = '" + xFilial("GA4") + "' AND GA4_CODCON = '" + cCodCon + "' AND " + ;
                        "GA4_CODPLA = '" + cGczCodPla + "' AND GA4_ORIDES = '3' AND GA4_CODDES = '" + GEB->GEB_CODMAT + "'", ;
                        "GA4_DATVIG",, dDataBase)
     IIf(nCont == 1, oGDGE2:aCols :={}, Nil)
     oGDGE2:AddLine(.F., .F.)
     oGDGE2:lNewLine := .F.  
     oGDGE2:aCols[nCont, nGe2StaReg] := "BR_VERMELHO"
     oGDGE2:aCols[nCont, nGE2CodDes] := GEB->GEB_CODMAT
     oGDGE2:aCols[nCont, nGE2DDespe] := Posicione("SB1", 1, xFilial("SB1") + GEB->GEB_CODMAT, "B1_DESC")
     oGDGE2:aCols[nCont, nGE2QtdAut] := GEB->GEB_QTDAUT
     oGDGE2:aCols[nCont, nGE2QtdSol] := GEB->GEB_QTDMAT
     nCont++
    EndIf 
    DbSelectArea("GEB")
    DbSkip()
   End
  EndIf                   
  
  nCont :=1
  DbSelectArea("GEA")
  DbSetOrder(1)//GEA_FILIAL+GEA_CODAGE+GEA_ITEM+GEA_CODPRO
  If DbSeek(xFilial("GEA") + GMJ->GMJ_CODAGE)  
   cCodCon := Posicione("GCM", 2, xFilial("GCM") + cGczCodPla, "GCM_CODCON")
   While !Eof() .And. xFilial("GEA") == GEA->GEA_FILIAL .And. GMJ->GMJ_CODAGE == GEA->GEA_CODAGE
    If HS_VldVig("GA4", "GA4_FILIAL = '" + xFilial("GA4") + "' AND GA4_CODCON = '" + cCodCon + "' AND " + ;
                        "GA4_CODPLA = '" + cGczCodPla + "' AND GA4_ORIDES = '9' AND GA4_CODDES = '" + GEA->GEA_CODPRO + "'", ;
                        "GA4_DATVIG",, dDataBase) .And. GEA->GEA_AUTORI == "1"
     IIf(nCont == 1, oGDGE3:aCols :={}, Nil)
     oGDGE3:AddLine(.F., .F.)
     oGDGE3:lNewLine := .F.
     oGDGE3:aCols[nCont, nGe3StaReg] := "BR_VERMELHO"
     oGDGE3:aCols[nCont, nGE3CodDes] := GEA->GEA_CODPRO
     oGDGE3:aCols[nCont, nGE3DDespe] := Posicione("GA7", 1, xFilial("GA7") + GEA->GEA_CODPRO, "GA7_DESC")
     nCont++
    EndIf
    DbSelectArea("GEA")
    DbSkip()
   End
  EndIf     
  oGDGE2:oBrowse:Refresh()
  oGDGE3:oBrowse:Refresh()
  RestArea(aArea)
 EndIf
 
 If cGcyAtendi # "0" .Or. (cGcyAtendi == "0" .And. lOrigemExt)
                                                                                           
  HS_VProced(GM8->GM8_CODPLA, cGcsCodLoc, GM8->GM8_CODPRO)
 
  oGDPR:aCols[1, nPRCodDes] := GM8->GM8_CODPRO
  HS_DefVar("GA7", 1, GM8->GM8_CODPRO, {{"oGDPR:aCols[1, nPRDDespe]", "GA7->GA7_DESC"  }, ;
                                        {"oGDPR:aCols[1, nPRCodEsp]", "GA7->GA7_CODESP"}})
  
  If lGFR
   oGDPR:aCols[1, nPRNomEsp] := HS_IniPadr("GFR", 1, oGDPR:aCols[1, nPRCodEsp], "GFR_DSESPE",,.F.)
  Else
   oGDPR:aCols[1, nPRNomEsp] := HS_IniPadr("SX5", 1, "EM" + oGDPR:aCols[1, nPRCodEsp], "X5_DESCRI",,.F.)
  EndIf
  oGDPR:aCols[1, nPRCodCrm] := GM8->GM8_CODCRM
  oGDPR:aCols[1, nPRNomMed] := cNomMed
  
  oGDPr:oBrowse:Refresh()
 EndIf       
 lIncPro := .T.

Return(.T.)       

Function HS_M24Lote(cB8Produto, nB8Saldo, nQtdDes)
 Local lRet := .T., nForRet := 0
 
 If !(lRet := !(nQtdDes > nB8Saldo))
  HS_MsgInf(STR0089, STR0034, STR0148) //"A quantidade informada È maior que o saldo do lote."###"AtenÁ„o"###"ValidaÁ„o de saldo"
 Else
  If Type("__aRLote") # "U"
   For nForRet := 1 To Len(__aRLote)
    &(__aRLote[nForRet, 1]) := &(__aRLote[nForRet, 2])
   Next 
  EndIf  
 EndIf
 
Return(lRet)

Static Function FS_SACols(lBloqDesp)
 Local nPosACols := 0, nForGD := 0, cAliasOld := Alias()
 
 Default lBloqDesp := .F.
 
 If lBloqDesp
  oGDGcz:lUpdate := oGDGcz:aCols[oGDGcz:nAt, nGCZSTATUS] <= "2"
  oGDGcz:lDelete := oGDGcz:aCols[oGDGcz:nAt, nGCZSTATUS] <= "2" 
  
  oGDPR:lActive  := oGDGcz:aCols[oGDGcz:nAt, nGCZSTATUS] <= "2"
  oGDTD:lActive  := oGDGcz:aCols[oGDGcz:nAt, nGCZSTATUS] <= "2"
  oGDMM:lActive  := oGDGcz:aCols[oGDGcz:nAt, nGCZSTATUS] <= "2"
  
  If cGcyAtendi == "0" // 0-Internacao
   oGDGe2:lActive := oGDGcz:aCols[oGDGcz:nAt, nGCZSTATUS] <= "2"
   oGDGe3:lActive := oGDGcz:aCols[oGDGcz:nAt, nGCZSTATUS] <= "2"
   oGDGe8:lActive := oGDGcz:aCols[oGDGcz:nAt, nGCZSTATUS] <= "2"
  EndIf 
  
  If cGcyAtendi <> "1" .And. cGcyAtendi <> "3"// 1-Ambulatorial e 3-Doacao
   oGDGdd:lActive := oGDGcz:aCols[oGDGcz:nAt, nGCZSTATUS] <= "2"
  EndIf 
 EndIf
 
 cGcuCodTpg := oGDGcz:aCols[oGDGcz:nAt, nGCZCODTPG]
 cGczCodPla := oGDGcz:aCols[oGDGcz:nAt, nGCZCODPLA]
 
 DbSelectArea("GCU")
 DbSetOrder(1)
 DbSeek(xFilial("GCU") + cGcuCodTpg)
 
 If     aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&4-"}) > 0 .And. GCU->GCU_MATMED == "0"
  oFolDesp:aDialogs[aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&4-"})]:lActive := .F.
 ElseIf aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&4-"}) > 0 .And. GCU->GCU_MATMED == "1"
  oFolDesp:aDialogs[aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&4-"})]:lActive := .T.
 EndIf
 
 If     aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&5-"}) > 0 .And. GCU->GCU_TAXDIA == "0"
  oFolDesp:aDialogs[aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&5-"})]:lActive := .F.
 ElseIf aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&5-"}) > 0 .And. GCU->GCU_TAXDIA == "1"
  oFolDesp:aDialogs[aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&5-"})]:lActive := .T.
 EndIf
      
 If nAtAnt # oGDGcz:nAt
  If (nPosACols := aScan(aGczGd, {| aVet | aVet[1] == nAtAnt})) == 0
   aAdd(aGczGd, {nAtAnt, {}, {}, {}, {}, {}, {}})
   nPosACols := Len(aGczGd)
  EndIf
                                
  If cGcyAtendi # "0" .Or. (cGcyAtendi == "0" .And. lOrigemExt) //0-Internacao
   aGczGd[nPosACols, 2] := aClone(oGDMM:aCols)
   aGczGd[nPosACols, 3] := aClone(oGDTD:aCols)
   aGczGd[nPosACols, 4] := aClone(oGDPR:aCols)
  EndIf
  
  If cGcyAtendi == "0"
   aGczGd[nPosACols, 5] := aClone(oGDGE2:aCols)
   aGczGd[nPosACols, 6] := aClone(oGDGE3:aCols)
   aGczGd[nPosACols, 7] := aClone(oGDGE8:aCols)
  EndIf 
    
  If (nPosACols := aScan(aGczGd, {| aVet | aVet[1] == oGDGcz:nAt})) > 0
   If cGcyAtendi # "0" .Or. (cGcyAtendi == "0" .And. lOrigemExt) // 0-Internacao
    oGDMM:SetArray(aGczGd[nPosACols, 2])
    oGDTD:SetArray(aGczGd[nPosACols, 3])
    oGDPR:SetArray(aGczGd[nPosACols, 4])
   EndIf               
   
   If cGcyAtendi == "0"
    oGDGE2:SetArray(aGczGd[nPosACols, 5])
    oGDGE3:SetArray(aGczGd[nPosACols, 6])
    oGDGE8:SetArray(aGczGd[nPosACols, 7])
   EndIf
  Else                                
   If cGcyAtendi # "0" .Or. (cGcyAtendi == "0" .And. lOrigemExt) // 0-Internacao
    oGDMM:aCols := {}
    oGDMM:AddLine(.T., .F.)
    oGDMM:lNewLine := .F. 
        
    oGDTD:aCols := {}
    oGDTD:AddLine(.T., .F.)
    oGDTD:lNewLine := .F.    
    
    oGDPR:aCols := {}
    oGDPR:AddLine(.T., .F.)
    oGDPR:lNewLine := .F.    
   EndIf               
   
   If cGcyAtendi == "0"
    oGDGe2:aCols := {}
    oGDGE2:AddLine(.T., .F.)
    oGDGE2:lNewLine := .F.    
    
    oGDGe3:aCols := {}
    oGDGE3:AddLine(.T., .F.)
    oGDGe3:lNewLine := .F.                                      
    
    oGDGe8:aCols := {}
    oGDGE8:AddLine(.T., .F.)
    oGDGe8:lNewLine := .F.
   EndIf
  EndIf   
                                      
  If cGcyAtendi # "0"  .Or. (cGcyAtendi == "0" .And. lOrigemExt) // 0-Internacao
   oGDMM:oBrowse:Refresh()
   oGDTD:oBrowse:Refresh()
   oGDPR:oBrowse:Refresh()
  EndIf
  
  If cGcyAtendi == "0"
   oGDGE2:oBrowse:Refresh()
   oGDGE3:oBrowse:Refresh()
   oGDGE8:oBrowse:Refresh()
  EndIf 
    
  nAtAnt := oGDGcz:nAt                                 
 EndIf 
 
 DbSelectArea(cAliasOld)
Return(.T.)           

Static Function FS_VACols()
 Local lRet := .T., lRetMM := .T., lRetTD := .T., lRetPR := .T.
                         
 If cGcyAtendi # "0" .Or. (cGcyAtendi == "0" .And. lOrigemExt) // 0-InternaÁ„o
  If !Empty(oGDMM:aCols[1, nMMCODDES]) .Or. Len(oGDMM:aCols) > 1
   lRetMM := oGDMM:TudoOk()
  EndIf
  
  If lRetMM .And. (!Empty(oGDTD:aCols[1, nTDCODDES]) .Or. Len(oGDTD:aCols) > 1)
   lRetTD := oGDTD:TudoOk()
  EndIf
  
  If lRetMM .And. lRetTD .And. (!Empty(oGDPR:aCols[1, nPRCODDES]) .Or. Len(oGDPR:aCols) > 1)
   lRetPR := oGDPR:TudoOk()
  EndIf                      
  
  lRet := lRetMM .And. lRetTD .And. lRetPR

 EndIf 
Return(lRet)

Static Function FS_PRLFoc()
 cGbjCodEsp := Space(Len(GBJ->GBJ_ESPEC1))
Return(Nil)

Static Function FS_PRGFoc(oGDPr)
 cGbjCodEsp := oGDPR:aCols[oGDPR:nAt, nPRCODESP]
 __dDataVig := oGDPR:aCols[oGDPR:nAt, nPRDatDes]
 __cHoraAtu := oGDPR:aCols[oGDPR:nAt, nPRHorDes]
 cGA7CodPro := oGDPR:aCols[oGDPR:nAt, nPRCODDES] 
Return(.T.)

Static Function FS_RetLei()
 Local cAliasOld := Alias()
 
 If Inclui
  If (HS_SeekRet("GAV","cOldCodLoc + cOldQuaInt + cOldLeiInt"         , 1, .F.,,,,, .T.) .And. GAV->GAV_STATUS == "5") .Or. ;
     (HS_SeekRet("GAV","M->GCY_CODLOC + M->GCY_QUAINT + M->GCY_LEIINT", 1, .F.,,,,, .T.) .And. GAV->GAV_STATUS == "5")
   DbSelectArea("GAV")
   RecLock("GAV", .F.)
    GAV->GAV_STATUS := "0"
   MsUnlock()
  Endif
 Endif                  
 
 DbSelectarea(cAliasOld)
Return(Nil)

Static Function FS_M24DF(cModelo, lFolder, oGDGdd, lBuscaGb5)
 Local aRetDF := {}, cAliasOld := Alias(), nPTxd := 0, nUGdd := 0
 
 Default lFolder := .F. 
 
 aRetDF := HS_GDesFix(,, cGczCodPla, cModelo,, .F.)
 
 aHGdd := aClone(aRetDF[2])
 
 nUGdd      := aRetDF[4] + 1
 nGddPerg   := aScan(aHGdd, {| aVet | aVet[2] == "GDD_PERG  "})
 nGddCodTxd := aScan(aHGdd, {| aVet | aVet[2] == "GDD_CODTXD"})
 nGddQtde   := aScan(aHGdd, {| aVet | aVet[2] == "GDD_QTDE  "})
 nGddDesc   := aScan(aHGdd, {| aVet | aVet[2] == "GDD_DESC  "})
 
 If lBuscaGb5
  DbSelectArea("GB5")
  DbSetOrder(1)
  DbSeek(xFilial("GB5") + M->GCY_REGATE) //GB5_FILIAL+GB5_REGATE+GB5_CODTXD
  While !Eof() .And. xFilial("GB5") == GB5->GB5_FILIAL .And. M->GCY_REGATE == GB5->GB5_REGATE
   If (nPTxd := aScan(aRetDF[3], {| aVet | aVet[nGddCodTxd] == GB5->GB5_CODTXD})) == 0
    aAdd(aRetDF[3], Array(nUGdd))
    nPTxd := Len(aRetDF[3])
    aRetDF[3][nPTxd][nGddCodTxd] := GB5->GB5_CODTXD
    aRetDF[3][nPTxd][nGddDesc  ] := HS_IniPadr("GAA", 1, GB5->GB5_CODTXD, "GAA_DESC",,.F.)
    aRetDF[3][nPTxd][nGddQtde  ] := GB5->GB5_QTDTXD
    aRetDF[3][nPTxd][nUGdd     ] := .F.
   EndIf
                               
   aRetDF[3][nPTxd][nGddPerg] := IIf(GB5->GB5_STATUS == "0", "LBNO", "LBTIK")
   
   DbSkip()
  End                    
 EndIf
  
 DbSelectArea(cAliasOld)
      
 If oGDGdd # Nil
  oGDGdd:aCols := aClone(aRetDF[3])
  oGDGdd:oBrowse:Refresh()
 Else
  aCGdd := aClone(aRetDF[3])
 EndIf                  
  
 If oGDGdd # Nil
  If lFolder .And. oFolDesp:nOption # aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&6-"})
   oFolDesp:nOption := aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&6-"})
  EndIf 
 EndIf 
  
Return(aRetDF[1])



Function HS_M24When(cCpo)                                           
 Local lRet := .T.
 
 If     cCpo == "GCY_LOCATE"
  cGcsTipLoc := "0"
 ElseIf cCpo == "GCY_CODLOC"
  cGcsTipLoc := "34"
 ElseIf cCpo $ "GD7_CODCRM/GE7_CODCRM"
  If Empty(oGDPR:aCols[oGDPR:nAt, nPRCodAto]) .Or. HS_RAtoMed(1, oGDPR:aCols[oGDPR:nAt, nPRCodAto] + "1", .T.)[3] == "0"
   cGBJCodEsp := oGDPR:aCols[oGDPR:nAt, nPRCodEsp]
  Else
   cGBJCodEsp := SPACE(LEN(GD7->GD7_CODESP))
  EndIf 
 ElseIf cCpo == "GD7_CRMLAU"
  cGBJCodEsp := SPACE(LEN(GD7->GD7_CODESP))
 ElseIf cCpo $ "GD7_DOPLER/GE7_DOPLER/GO7_DOPLER"
  lRet := HS_IniPadr("GA7", 1, oGDPR:aCols[oGDPR:nAt, nPRCodDes], "GA7_DOPLER",, .F.) == "1" // 1=Sim para dopler
 EndIf              
 
Return(lRet)

Static Function FS_AtenOk(aGetsGcy, aTelaGcy, nOpcM24, aCposObr)
 Local cAliasOld := Alias(), lRet := .F., nCObr := 0, cHspMsg := "", aCposSx3 := {}, nTipD := 0
 Local cMvIdMin := GETMV("MV_IDMIN")
 Local nMvIdMax := GETMV("MV_IDMAX")
 
 If lRet := Obrigatorio(aGetsGcy, aTelaGcy)
  If Len(aCposObr) > 0
   For nCObr := 1 To Len(aCposObr)
    If Empty(&("M->" + aCposObr[nCObr]))
     aCposSx3 := HS_CfgSx3(aCposObr[nCObr])
     If !Empty(aCposSx3[SX3->(FieldPos("X3_FOLDER"))])
      DbSelectArea("SXA")
      DbSetOrder(1)                                 
      DbSeek("GCY" + aCposSx3[SX3->(FieldPos("X3_FOLDER"))])
      cHlpMsg := STR0071 + AllTrim(aCposSx3[SX3->(FieldPos("X3_DESCRIC"))]) + "] " + Chr(13) + Chr(10) //"Campo obrigatÛrio ["
      cHlpMsg += STR0072 + AllTrim(SXA->XA_DESCRIC) + "]" //"Pasta ["
     Else                                                 
      cHlpMsg := STR0071 + AllTrim(aCposSx3[SX3->(FieldPos("X3_DESCRIC"))]) + "]" //"Campo obrigatÛrio ["
     EndIf
      
     HS_MsgInf(cHlpMsg, STR0034, STR0121)//"AtenÁ„o"###"ValidaÁ„o de campos"
     lRet := .F.
     Exit
    EndIf
   Next
  EndIf
 
  If aRotina[nOpcM24, 3] <> 4
   If aRotina[nOpcM24, 3] # 10 .And. lRet
    lRet := oGDGCZ:TudoOk() .And. FS_VACols()
   EndIf 
  EndIf 
   
 EndIf 
 
 If cGcyAtendi == "3"
  If lAutoriz
   If Empty(M->GCY_AUTJUD)                                        
    HS_MsgInf(STR0174, STR0034, STR0175)//"O cÛdigo da autorizaÁ„o judicial deve ser preenchido."###"AtenÁ„o"###"ValidaÁ„o da AutorizaÁ„o"
    lRet := .F.
   EndIf 
  ElseIf Val(Substr(M->GCY_IDADE, 1, 3)) < cMvIdMin  
   HS_MsgInf(STR0172, STR0034, STR0173)//"O doador È menor de idade. O atendimento n„o pode ser confirmado."###"AtenÁ„o"###"Valida„o de Idade"  
   lRet := .F.
  EndIf 
  
  If ((M->GCY_CDMOTD $ GETMV("MV_MTDOAC")) .And. Empty(M->GCY_NMBENE) .And. Empty(M->GCY_DSBENE) .And. Empty(M->GCY_HOSBEN))
   HS_MsgInf(STR0182, STR0034, STR0121) //"Preencha os campos Benefici·rio e Hospital."###"AtenÁ„o"###"ValidaÁ„o dos campos"
   Return(.F.)
  EndIf  
  
  If (Val(Substr(M->GCY_IDADE, 1, 3)) > nMvIdMax) .And. (M->GCY_NMBENE <> M->GCY_REGGER)
   HS_MsgInf(STR0178, STR0034, STR0173)//"AtenÁ„o o doador ultrapassa a idade m·xima permitida para doaÁ„o."###"AtenÁ„o"###"ValidaÁ„o de Idade"   
   Return(.F.)
  EndIf
  
  If aRotina[nOpcM24, 3] <> 4
   If Empty(HS_IniPadr("GGE", 1, M->GCY_CDTIPD, "GGE_INTERV",, .F. ))
    If !FS_VldPer(M->GCY_SEXO, "OK")
     Return(.F.)
    EndIf
   ElseIf !FS_VldInt("OK")
    Return(.F.)
   EndIf 
  EndIf 
  
 EndIf             
 
 DbSelectArea(cAliasOld)
 
Return(lRet)                                    

Function HS_PRFiOk()
 If     oGDPr:oBrowse:nColPos == nPRDatDes
  __dDataVig := &(ReadVar())
 ElseIf oGDPr:oBrowse:nColPos == nPRHorDes
  __cHoraAtu := &(ReadVar())
 ElseIf FunName() == "HSPAHP12" .And. oGDPr:oBrowse:nColPos == nPRCodDes
  cGA7CodPro := &(ReadVar())
 Endif
Return(.T.)

Static Function FS_PRLiOk()
 Local lRet := .F., cAliasOld := Alias()
 Local aTabPre := HS_RTabPre("GC6", cGczCodPla, oGDPR:aCols[oGDPR:nAt, nPRCodDes], oGDPR:aCols[oGDPR:nAt, nPRDatDes])
 Local cCodPan := "", nQtdAux := 0
 
 If Len(aTabPre) > 0
  cCodPan := HS_CodPan(oGDPR:aCols[oGDPR:nAt, nPRCodDes], aTabPre[1], oGDPR:aCols[oGDPR:nAt, nPRDatDes]) // Codigo do Porte Anestesico
  nQtdAux := HS_QtdAux(oGDPR:aCols[oGDPR:nAt, nPRCodDes], aTabPre[1], oGDPR:aCols[oGDPR:nAt, nPRDatDes]) // Quantidade de auxiliares
 EndIf
 
 If !(lRet := !((!Empty(cCodPan) .Or. nQtdAux > 0) .And. Empty(oGDPR:aCols[oGDPR:nAt, nPRCodAto])))
  HS_MsgInf(STR0073, STR0034, STR0147) //"O cÛdigo do ato mÈdico È obrigatÛrio para procedimentos cir˙rgicos."###"AtenÁ„o"###"ValidaÁ„o do ato mÈdico"	
 EndIf
 	 
 DbSelectArea(cAliasOld)
Return(lRet)

Static Function FS_FilM24(cTipAte, lSetFilter)
 Local lRet := .F.
 Local oObjMBrw := IIf(lSetFilter, GetObjBrow(), Nil)
 
 HS_Sx1M24(cPergM24, cTipAte)
 
 lFilGm1    := .T.
 cGcsTipLoc := IIF(cTipAte <> "3",cTipAte, "C")
 
 If (lRet := Pergunte(cPergM24))
  cM24Par01 := MV_PAR01
  
  If cTipAte == "0"
   cFilM24 := "GCY_FILIAL = '" + xFilial("GCY") + "' AND GCY_LOCATE = '" + cM24Par01 + "' AND GCY_DATSAI = '" + Space(8) + "'"
  Else                 
   cM24Par02 := MV_PAR02 
   cM24Par03 := MV_PAR03
    
   cFilM24 := "GCY_FILIAL = '" + xFilial("GCY") + "' AND GCY_LOCATE  = '" + cM24Par01 + "'"
   cFilM24 += IIf(Empty(cM24Par02),"" , " AND GCY_DATATE >= '" + DToS(cM24Par02) + "'")
   cFilM24 += IIf(Empty(cM24Par03),"" , " AND GCY_DATATE <= '" + DToS(cM24Par03) + "'")
  EndIf
                
  If lSetFilter
   SetMBTopFilter("GCY", cFilM24)
   oObjMBrw:GoTop()
   oObjMBrw:Refresh()
  EndIf
 EndIf
      
 DbSelectArea("GCY")
 cGcsTipLoc := IIf(cTipAte == "0", "34B", IIF(cTipAte == "3", "C", cTipAte))
 lFilGm1    := .F.
Return(lRet)

Function HS_Sx1M24(cPerg, cTipAte)
 Local cAliasOld := Alias()
 
 If cPerg # "HSPM24" .And. cTipAte <> "0"
  DbSelectArea("SX1")
  DbSetOrder(1)
  DbSeek(cPerg + "02")
  While !Eof() .And. SX1->X1_GRUPO == cPerg
   RecLock("SX1", .F.)
    SX1->X1_CNT01 := DToC(dDataBase)
   MsUnLock()                
    
   DbSkip()
  End
 EndIf
 
 DbSelectArea(cAliasOld)
 
Return(Nil) 

Function HS_MntEqp(oGDProc, oGDTaxD, cProced)
 Local cAliasOld := Alias(), aRValPr := {}, aTabPre := {}, cCodPan := "", nForAux := 0, nPosGD := 0
 Local cCodPro   := IIf(cProced <> Nil, cProced, &(ReadVar())), aRAtoMed := {}
 Local nLSPrinc  := HS_CfgSx3(oGDProc:aHeader[nPRSPrinc, 2])[SX3->(FieldPos("X3_TAMANHO"))]
 Local nQtdAux   := 0, cDesc := "", lAtoCir := .F.
 Local nAtOld    := oGDProc:nAt
 
 If (cProced <> Nil) .Or. (cCodPro <> Nil .And. cCodPro # oGDProc:aCols[oGDProc:nAt, nPRCodDes])
  cDesc   := GA7->GA7_DESC
  aTabPre := HS_RTabPre("GC6", cGczCodPla, cCodPro, oGDProc:aCols[oGDProc:nAt, nPRDatDes])
  
  If Len(aTabPre) > 0
   cCodPan := HS_CodPan(cCodPro, aTabPre[1], oGDProc:aCols[oGDProc:nAt, nPRDatDes]) // Codigo do Porte Anestesico
   nQtdAux := HS_QtdAux(cCodPro, aTabPre[1], oGDProc:aCols[oGDProc:nAt, nPRDatDes]) // Quantidade de auxiliares
  EndIf
   
  If !Empty(cCodPan) .OR. nQtdAux > 0
   aRAtoMed := HS_RAtoMed(2, "011", .T.) // 1-Medico Responsavel/Cirurgi„o 1-Padrao 1-Ativo
   FS_AColsAM(oGDProc, aRAtoMed, nLSPrinc, .F., cCodPro, cDesc)
   lAtoCir := .T.
  EndIf
   
  If !Empty(cCodPan)
   aRAtoMed := HS_RAtoMed(2, "511", .T.) // 5-Anestesista 1-Padrao
   FS_AColsAM(oGDProc, aRAtoMed, nLSPrinc, .T., cCodPro, cDesc, oGDTaxD)
   lAtoCir := .T.
  EndIf                                                    
   
  For nForAux := 1 To nQtdAux
   aRAtoMed := HS_RAtoMed(2, Str(nForAux, 1) + "11", .T.) // nForAux-Auxiliares 1-Padrao 1-Ativo
   FS_AColsAM(oGDProc, aRAtoMed, nLSPrinc, .T., cCodPro, cDesc)
  Next
   
  oGDProc:oBrowse:Refresh()
 EndIf
 
 oGDProc:nAt := nAtOld 
 DbSelectArea(cAliasOld)
Return(lAtoCir)     

Static Function FS_AColsAM(oGDProc, aRAtoMed, nLSPrinc, lNewLine, cCodPro, cDesc, oGDTaxD)
 Local aRPrOld := aClone(__aRProced)
 Local aRTDOld := aClone(__aRTaxDia)
 Local nRDes := 0, cTDPorte := ""
 Local cCodLoc := IIf(nPRCodLoc > 0 .And. !Empty(oGDProc:aCols[oGDProc:nAt, nPRCodLoc]), oGDProc:aCols[oGDProc:nAt, nPRCodLoc], cLctCodLoc)
 Local cNomLoc := HS_IniPadr("GCS", 1, cCodLoc, "GCS_NOMLOC",, .F.)
 Local cUrgDes := IIf(Type("nPRUrgDes") # "U", IIf(nPRUrgDes > 0, oGDProc:aCols[oGDProc:nAt, nPRUrgDes], "2"), "2")                          
 Local cCodCrm := IIf(Type("nPRCodCrm") # "U", IIf(nPRCodCrm > 0, oGDProc:aCols[oGDProc:nAt, nPRCodCrm], Space(Len(GD7->GD7_CODCRM))), Space(Len(GD7->GD7_CODCRM)))

 
 If lNewLine
  oGDProc:AddLine(.F., .F.)
  oGDProc:lNewLine := .F.    
 EndIf 

 If Type("nPRCodLoc") <> "U" .And. nPRCodLoc > 0
  oGDProc:aCols[Len(oGDProc:aCols), nPRCodLoc] := cCodLoc
  oGDProc:aCols[Len(oGDProc:aCols), nPRNomLoc] := cNomLoc
 EndIf
 
 oGDProc:aCols[Len(oGDProc:aCols), nPRDatDes] := oGDProc:aCols[oGDProc:nAt, nPRDatDes]
 oGDProc:aCols[Len(oGDProc:aCols), nPRHorDes] := oGDProc:aCols[oGDProc:nAt, nPRHorDes]
 oGDProc:aCols[Len(oGDProc:aCols), nPRCodDes] := cCodPro
 oGDProc:aCols[Len(oGDProc:aCols), nPRDDespe] := cDesc
 If cGcyAtendi == "3" 
  oGDProc:aCols[Len(oGDProc:aCols), nPRCODCRM] := M->GCY_CODCRM
  oGDProc:aCols[Len(oGDProc:aCols), nPRNomMed] := M->GCY_NOMMED
 EndIf
    
 For nRDes := 1 To Len(__aRProced)
  __aRProced[nRDes, 1] := StrTran(__aRProced[nRDes, 1], "oGDPR:nAt", AllTrim(Str(Len(oGDProc:aCols)))) 
 Next
  
 If FunName() <> "HSPAHM19" //Orcamento
  cTDPorte := HS_VProHon(cGczCodPla, cCodLoc, cCodPro,,, oGDProc:aCols[oGDProc:nAt, nPRHorDes], cUrgDes, cCodCrm, aRAtoMed[1], ;
                         {cGcyAtendi, M->GCY_ATORIG, M->GCY_IDADE},, oGDProc:aCols[oGDProc:nAt, nPRDatDes])[2][2][19]

  oGDProc:aCols[Len(oGDProc:aCols), nPRCodEsp] := oGDProc:aCols[oGDProc:nAt, nPRCodEsp]
  oGDProc:aCols[Len(oGDProc:aCols), nPRNomEsp] := oGDProc:aCols[oGDProc:nAt, nPRNomEsp]
  oGDProc:aCols[Len(oGDProc:aCols), nPRCodAto] := aRAtoMed[1]
  oGDProc:aCols[Len(oGDProc:aCols), nPRDesAto] := aRAtoMed[2]
  oGDProc:aCols[Len(oGDProc:aCols), nPRSPrinc] := StrZero(oGDProc:nAt, nLSPrinc)
  oGDProc:aCols[Len(oGDProc:aCols), nPROriDes] := "1" // 1-Cirurgia
 Endif                    
 
 If oGDTaxD <> Nil .And. !Empty(cTDPorte)
  If !Empty(oGDTaxD:aCols[Len(oGDTaxD:aCols), nTDCodDes])
   oGDTaxD:AddLine(.F., .F.)
   oGDTaxD:lNewLine := .F.
  EndIf 
  
  If Type("nTDCodLoc") <> "U" .And. nTDCodLoc > 0
   oGDTaxD:aCols[Len(oGDTaxD:aCols), nTDCodLoc] := cCodLoc
   oGDTaxD:aCols[Len(oGDTaxD:aCols), nTDNomLoc] := cNomLoc
  EndIf 
  
  oGDTaxD:aCols[Len(oGDTaxD:aCols), nTDCodDes] := cTDPorte
  oGDTaxD:aCols[Len(oGDTaxD:aCols), nTDDDespe] := HS_IniPadr("GAA", 1, cTDPorte, "GAA_DESC",, .F.)
  oGDTaxD:aCols[Len(oGDTaxD:aCols), nTDQtdDes] := 1
  oGDTaxD:aCols[Len(oGDTaxD:aCols), nTDDatDes] := oGDProc:aCols[oGDProc:nAt, nPRDatDes]
  oGDTaxD:aCols[Len(oGDTaxD:aCols), nTDHorDes] := oGDProc:aCols[oGDProc:nAt, nPRHorDes]
                                         
  For nRDes := 1 To Len(__aRTaxDia)
   __aRTaxDia[nRDes, 1] := StrTran(__aRTaxDia[nRDes, 1], "oGDTD:nAt", AllTrim(Str(Len(oGDTaxD:aCols)))) 
  Next
                     
  HS_VldTaxD(cGczCodPla, cCodLoc, cTDPorte)
  
  oGDTaxD:oBrowse:Refresh()
 EndIf
 
 __aRProced := aClone(aRPrOld)
 __aRTaxDia := aClone(aRTDOld)
Return(Nil)    

Function HS_CalcVias(aCtrlVias, cAliasProc, aOrdProc, cCoeDes, cSPrinc, cSeqCom)
 Local nForDC := 0, nForVias := 0, cAliasOld := Alias(), cPict := HS_CfgSx3("GD7_VALDES")[SX3->(FieldPos("X3_PICTURE"))]
 Local nMVMaiorVA := GetMV("MV_MAIORVA"), nMVMesmaVA := GetMV("MV_MESMAVA"), nMVVADifer := GetMV("MV_VADIFER")
 Local nPForDC := 0, nPForVias := 0, nMaiorVal := 0, cCodVia := "XXXXXX"

 For nForDC := 1 To Len(aCtrlVias)            
  nMaiorVal := 0
  nPForDC   := 0
  nPForVias := 0
  
  aSort(aCtrlVias[nForDC][4],,, {|x, y| x[2] + TransForm(x[1], cPict) > y[2] + TransForm(y[1], cPict)}) 
  For nForVias := 1 To Len(aCtrlVias[nForDC][4])
   If aCtrlVias[nForDC][4][nForVias][2] <> cCodVia
    cCodVia := aCtrlVias[nForDC][4][nForVias][2]
    aCtrlVias[nForDC][4][nForVias][4] := nMVVADifer / 100
   Else                                        
    aCtrlVias[nForDC][4][nForVias][4] := nMVMesmaVA / 100
   EndIf  
   
   If aCtrlVias[nForDC][4][nForVias][1] > nMaiorVal
    nMaiorVal := aCtrlVias[nForDC][4][nForVias][1]
    nPForDC   := nForDC
    nPForVias := nForVias
   EndIf                                                                               
                                 
   FS_ACoeAto(cAliasProc, aOrdProc, aCtrlVias[nForDC][4][nForVias][3], aCtrlVias[nForDC][4][nForVias][4], cCoeDes, cSPrinc, cSeqCom)
  Next nForVias
  
  aCtrlVias[nPForDC][4][nPForVias][4] := nMVMaiorVA / 100
                                     
  FS_ACoeAto(cAliasProc, aOrdProc, aCtrlVias[nPForDC][4][nPForVias][3], aCtrlVias[nPForDC][4][nPForVias][4], cCoeDes, cSPrinc, cSeqCom)
 Next nForDC                    
 
 //VarInfo("aCtrlVias", aCtrlVias)
 
 DbSelectArea(cAliasOld)
Return(Nil)   
 
//GravaÁ„o do coeficiente dos procedimentos de acordo com o calculo de vias de acesso
Static Function FS_ACoeAto(cAliasProc, aOrdProc, cSeqDes, nCoeDes, cCoeDes, cSPrinc, cSeqCom)
 DbSelectArea(cAliasProc)
 DbSetOrder(aOrdProc[1])
 If DbSeek(xFilial(cAliasProc) + cSeqDes)
  RecLock(cAliasProc, .F.)
   &(cCoeDes) := IIf(HS_RAtoMed(1, FieldGet(FieldPos(cAliasProc + "_CODATO")) + "1", .T.)[3] == "5" .And. nCoeDes <> 1, 0.50, nCoeDes)
  MsUnLock() 
 EndIf
 
 If HS_RAtoMed(1, FieldGet(FieldPos(cAliasProc + "_CODATO")) + "1", .T.)[3] <> "5"
  DbSetOrder(aOrdProc[2])
  DbSeek(xFilial(cAliasProc) + cSeqDes)
  While !Eof() .And. cSeqDes == &(cSPrinc)
   If cSeqDes <> &(cSeqCom)
    RecLock(cAliasProc, .F.)
     &(cCoeDes) := IIf(HS_RAtoMed(1, FieldGet(FieldPos(cAliasProc + "_CODATO")) + "1", .T.)[3] == "5" .And. nCoeDes <> 1, 0.50, nCoeDes)
    MsUnLock() 
   EndIf
     
   DbSkip()
  End
 EndIf 
Return(Nil)

Function HS_RelM24(cAlias, nReg, nOpc)  
 GDN->(dbSetOrder(1))
 If GDN->(DbSeek(xFilial("GDN") + GCY->GCY_LOCATE))
  
  HSPAHP44(.F., GCY->GCY_LOCATE, {{"GBH", 1, GCY->GCY_REGGER}, {"GSB", 1, GCY->GCY_REGGER + HS_RCodEnd(GCY->GCY_ATENDI, GCY->GCY_REGGER, GCY->GCY_REGATE)} })

 EndIf 
Return

Static Function FS_VldDesG(cCodTpg)
 Local lRet := .T., nForProc := 0, cAliasOld := Alias(), cLstPro := "", cErro := "", nQtdPrc := 0
 
 DbSelectArea("GCX")
 DbSetOrder(1)
 
 For nForProc := 1 To Len(oGDPr:aCols)
  If !Empty(oGDPr:aCols[nForProc, nPRCodDes]) .And. !DbSeek(xFilial("GCX") + cCodTpg + oGDPr:aCols[nForProc, nPRCodDes])
   lRet := .F.
   cLstPro +=  IIf(!Empty(cLstPro), ", ", "") + oGDPr:aCols[nForProc, nPRCodDes]
   nQtdPrc++
  EndIf
 Next
            
 If !lRet
  If nQtdPrc > 1
   cErro := STR0090 + cLstPro + STR0091 //"Os procedimentos ["###"] n„o s„o permitidos no tipo de guia informado."
  Else 
   cErro := STR0092 + cLstPro + STR0093 //"O procedimento ["###"] n„o È permitido no tipo de guia informado."
  EndIf 
  
  HS_MsgInf(cErro, STR0034, STR0149) //"AtenÁ„o"###"ValidaÁ„o de despesas"
 Else
  DbSelectArea("GCU")
  DbSetOrder(1)
  DbSeek(xFilial("GCU") + cCodTpg)
  
  cErro := STR0094 //"Existem ["
 
  If     aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&4-"}) > 0 .And. GCU->GCU_MATMED == "0"
   If (Len(oGDMM:aCols) == 1 .And. !Empty(oGDMM:aCols[1, nMMCodDes])) .Or. Len(oGDMM:aCols) > 1
    lRet := .F.
    cErro += STR0095 //"materiais, medicamentos"
   Else
    oFolDesp:aDialogs[aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&4-"})]:lActive := .F.
   EndIf 
  ElseIf aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&4-"}) > 0 .And. GCU->GCU_MATMED == "1"
   oFolDesp:aDialogs[aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&4-"})]:lActive := .T.
  EndIf
  
  If     aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&5-"}) > 0 .And. GCU->GCU_TAXDIA == "0"
   If (Len(oGDTD:aCols) == 1 .And. !Empty(oGDTD:aCols[1, nTDCodDes])) .Or. Len(oGDTD:aCols) > 1
    lRet := .F.
    cErro += STR0096 //"taxas, diarias"
   Else
    oFolDesp:aDialogs[aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&5-"})]:lActive := .F.
   EndIf 
  ElseIf aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&5-"}) > 0 .And. GCU->GCU_TAXDIA == "1"
   oFolDesp:aDialogs[aScan(oFolDesp:aPrompts, {| cVet | SubStr(cVet, 1, 3) == "&5-"})]:lActive := .T.
  EndIf                               
  
  cErro +=  STR0097 //"] na guia e o tipo de guia informado n„o permite."
  
  If !lRet
   HS_MsgInf(cErro, STR0034, STR0149) //"AtenÁ„o"###"ValidaÁ„o de despesas"
  EndIf
 EndIf
 
 DbSelectArea(cAliasOld)
Return(lRet)
/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± FUNCTION: FS_IniGE8() AUTOR: MARCELO JOSE                                 ±±                                     
±± A primeira guia deve ser incluÌda automaticamente no momento da internaÁ„o±±
±± do paciente com a possibilidade do usu·rio alterar a quantidade de dias.  ±±
±± Neste caso a data do vencimento ser· calculada atravÈs da data da         ±±
±± internaÁ„o + a quantidade de dias liberados.                              ±±                                       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Function FS_IniGE8()
 If oGDGCZ <> Nil .And. cGcyAtendi == "0" .and. Empty(oGDGCZ:aCols[oGDGCZ:nAt, nGczNrSeqG])
  oGDGe8:aCols[1, nGe8CodCrm] := M->GCY_CODCRM
  oGDGe8:aCols[1, nGe8NomMed] := HS_IniPadr("SRA", 11, M->GCY_CODCRM, "RA_NOME",,.F.)
  oGDGe8:aCols[1, nGe8DatSol] := DDATABASE
  oGDGe8:aCols[1, nGe8QtDias] := 1
  oGDGe8:aCols[1, nGe8DatLib] := DDATABASE
  oGDGe8:aCols[1, nGe8QtdLib] := 1
  oGDGe8:aCols[1, nGe8DatVen] := DDATABASE + 1
  oGDGe8:oBrowse:Refresh()  
 EndIf    
Return(.T.)        

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±      chama etiqueta do PRONTUARIO DO PACIENTE                           ±±
±±      MARCELO JOSE                                       30/08/2005      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
//*** ATENCAO ESTA ETIQUETA E PARA OS GCY - MOVIMENTACAO 
FUNCTION HS_ETQPRON()
 Local cNomeEtq := ALLTRIM(GETMV("MV_ETIQPRO"))
 Local oDlgEtiq, oSay1, oGet1
 Local nOpcA := 0
 Local nQtde := 1
 Local nGet1 := 1

 IF !Empty(cNomeEtq)
  /* 1o. parametro nome da etiqueta*/
  /* 2o. parametro matriz com: 1=qtde de cada etiq. parametro pergunta de/ate */
  DEFINE MSDIALOG oDlgEtiq FROM 0,0 TO 80,390 PIXEL TITLE "IMPRESSAO DE ETIQUETAS"
   oSay1:=tSay():New(20, 15,{||"Informe a quantidade de etiquetas para imprimir: "},oDlgEtiq,,,,,,.T.,CLR_BLACK,,130,100)
   oGet1:=tGet():New(20,130,{|u| if(PCount()>0,nGet1:=u,nGet1)}, oDlgEtiq, 15,10,"99",,,,,,,.T.,,,,,,,,,,"nGet1")
  ACTIVATE MSDIALOG oDlgEtiq CENTERED ON INIT EnchoiceBar(oDlgEtiq, {|| nOpcA := 1,oDlgEtiq:End()}, {|| nOpcA := 0, oDlgEtiq:End()})
  If nOpcA == 1
   If nGet1 > 0
    HSPAHR71(cNomeEtq,{nGet1,GCY->GCY_REGATE,GCY->GCY_REGATE} )
   EndIf
  EndIf 
 Else 
  MsgStop(STR0171, STR0034)//"Por favor informe o nome da etiqueta no par‚metro MV_ETIQPRO. OperaÁ„o cancelada."###"AtenÁ„o"  
 EndIf
Return(Nil)

Function HS_PacM24(cAliasM24, nRegM24, nOpcM24)
 Local aArea := GetArea()
 Local cCodPac   := ""

 HS_PosSX1("HSP24B01", GCY->GCY_REGGER)

 If !Pergunte("HSP24B", .T.)
 	Return()	
 EndIf  

 If !Empty(MV_PAR01) .and. MV_PAR01 <> GCY->GCY_REGGER    
  cCodPac := MV_PAR01  
 Else
  cCodPac := GCY->GCY_REGGER
 Endif 

 DbSelectArea("GBH")              
 DbSetOrder(1)
 If DbSeek(xFilial("GBH") + cCodPac)

  HS_A58("GBH", GBH->(RecNo()), nOpcM24)          
  
 Else
 
  HS_MsgInf(STR0036, STR0034, STR0134) //"Prontu·rio n„o encontrado."###"AtenÁ„o"###"ValidaÁ„o do Prontu·rio"
 
 EndIf 
  
 RestArea(aArea)
Return(Nil)

Function HS_DtSxIdP()
                 
 If MsgYesNo(STR0170)//"Confirma processamento"
  Processa({|| FS_DtSxIdG()})
 EndIf 

Return(Nil)

Static Function FS_DtSxIdG()
 
 DbSelectArea("GCY")
 DbSetOrder(1)
 DbSeek(xFilial("GCY"))
 
 ProcRegua(RecCount())
 
 While !Eof() .And. GCY->GCY_FILIAL == xFilial("GCY")
 
  IncProc(STR0169 + GCY->GCY_REGATE + STR0104 + GCY->GCY_REGGER)//"Gravando Dt. Nasc., sexo e idade no atdto "###"Paciente"
  
  DbSelectArea("GBH")
  DbSetOrder(1)
  If DbSeek(xFilial("GBH") + GCY->GCY_REGGER)
  
   RecLock("GCY", .F.)
    GCY->GCY_DTNASC := GBH->GBH_DTNASC
    GCY->GCY_SEXO   := GBH->GBH_SEXO
    GCY->GCY_IDADE  := HS_AgeGer(GBH->GBH_DTNASC, GCY->GCY_DATATE)
   MsUnLock()
   
  EndIf
            
  DbSelectArea("GCY")
  DbSkip()  
 End 
 
Return(Nil)


Static Function FS_VldEsp(cCodCrm)
 Local lRet := .T.
 
 If Empty(oGDPR:aCols[oGDPR:nAt, nPRCodAto]) .Or. HS_RAtoMed(1, oGDPR:aCols[oGDPR:nAt, nPRCodAto] + "1", .T.)[3] == "0"
  lRet := (oGDPR:aCols[oGDPR:nAt, nPRCODESP] $ HS_REspMed(cCodCrm))
 EndIf 
                 
Return(lRet)

Static Function FS_ChgGD(oDesp, nCodLoc)
           
 If nCodLoc > 0
  HS_DefVar("GCS", 1, oDesp:aCols[oDesp:nAt, nCodLoc], {{"cGcsCodLoc", "GCS->GCS_CODLOC"}, ;
                                                        {"cGcsCodCCu", "GCS->GCS_CODCCU"}, ;
                                                        {"cGcsArmSet", "GCS->GCS_ARMSET"}, ;
                                                        {"cGcsArmFar", "GCS->GCS_ARMFAR"}})
 EndIf 
 
Return(.T.)
 
/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥HS_M24CCES≥ Autor ≥ Mario Arizono         ≥ Data ≥ 20/01/06 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descricao ≥ Informa se o setor do paciente e do tipo CC ou Espera .    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ SIGAHSP                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Function HS_M24CCEs(cCodLoc)
 Local aArea   := GetArea()
 Local cTipLoc := ""
 
 DbSelectArea("GCS")
 DbSetOrder(1) 
 Dbseek(xFilial("GCS")+cCodLoc)  //GCS_FILIAL+GCS_CODLOC
 cTipLoc := GCS->GCS_TIPLOC
 
 RestArea(aArea)

Return(cTipLoc)

Function HS_GDAtrib(oGetDados, aPosAtrib, nOpcSta)
 Local nPosAtrib := 1, lGDAtrib := .T.
 
 Default nOpcSta := 4
                          
 If     nOpcSta == 3
  oGetDados:AddLine()
 ElseIf nOpcSta == 4
  lGDAtrib := &(ReadVar()) <> oGetDados:aCols[oGetDados:nAt, oGetDados:oBrowse:nColPos]
 EndIf
                   
 If lGDAtrib
  For nPosAtrib := 1 To Len(aPosAtrib)
   If Len(aPosAtrib[nPosAtrib]) < 3 .Or. oGetDados:aCols[oGetDados:nAt, aPosAtrib[nPosAtrib, 1]] == aPosAtrib[nPosAtrib, 3]
    oGetDados:aCols[oGetDados:nAt, aPosAtrib[nPosAtrib, 1]] := aPosAtrib[nPosAtrib, 2]
   EndIf
  Next
 EndIf 
Return(.T.)
 
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥FS_VldSUS ∫Autor  ≥Mario Arizono       ∫ Data ≥  28/07/06   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Valida se o plano e do SUS e preenche o Nr da Guia.         ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ GH                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FS_VldSUS(cCodPla,cRegate)
	Local aArea   := GetArea()
	Local cNrGuia := ""
 
 If cMV_AteSus == "S"
  If FunName() <> "HSPAHP12"
   If cCodPla == __cCodBPA
    cNrGuia := "BPA" + cRegate
   ElseIf cCodPla == __cCodPAC
    cNrGuia := "APAC"
   Else
    cNrGuia := SPACE(LEN(GCZ->GCZ_NRGUIA))
   Endif
  Else
   If cCodPla == __cCodBPA
    cNrGuia := "BPA" + cRegate
   Else
    cNrGuia := SPACE(LEN(GCZ->GCZ_NRGUIA))
   Endif
  Endif
 Else 
  cNrGuia := SPACE(LEN(GCZ->GCZ_NRGUIA))
 Endif 
 RestArea(aArea)
 
Return(cNrGuia)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥HS_VldDtMv∫Autor  ≥Cibele Peria        ∫ Data ≥  14/07/06   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥Valida as datas digitadas nas perguntas dos grupos HSPMAA e ∫±±
±±∫          ≥HSPMAI.                                                     ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function HS_VldDtMv(dDataI, dDataF)
 Local lRet := .T.
 If !Empty(dDataI) .And. !Empty(dDataF) .And. !(lRet := (dDataI <= dDataF))
  HS_MsgInf(STR0167, STR0034, STR0168)//"Data inv·lida"###"AtenÁ„o"###"ValidaÁ„o das perguntas"
 Endif 
Return(lRet)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥HS_CposM24∫Autor  ≥Daniel Peixoto      ∫ Data ≥  28/08/06   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Rotina utilizada para atualizar em tempo de execucao campos∫±±
±±∫          ≥ de data e hora quando houver virada de dia.                ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function HS_CposM24()
Local aCposGcy := {{"GCY_DATATE", "GCY_HORATE"}}
Local aCposGD  := {} 
Local nCont    := 0, nCont1 := 0, nCpo := 0, nPos := 0
 
 If Inclui
  //Atualiza Campos da GCY
  For nCont := 1 to Len(aCposGcy)
   For nCpo := 1 to 2
    If !EMPTY(&("M->" + aCposGcy[nCont, nCpo]))
     &("M->" + aCposGcy[nCont, nCpo]) := IIF(nCpo == 1, DDATABASE, Time())
    EndIf 
   Next
  Next
  oEncGcy:Refresh()
 
  If cGcyAtendi == "0" //Internacao
   aCposGD  := {{"oGDGcz", "GCZ_DCPARI", ""}, ;
                {"oGDGcz", "GCZ_DCPARF", ""}, ;
                {"oGDGE2", "GE2_DATSOL", "GE2_HORSOL"}, ;
                {"oGDGE3", "GE3_DATSOL", "GE3_HORSOL"}, ;
                {"oGDGE8", "GE8_DATSOL", ""}}    
  
  ElseIf cGcyAtendi == "1" .Or. cGcyAtendi == "2" //Amb. ou PA
   aCposGD  := {{"oGDGcz", "GCZ_DCPARI", ""}, ;
                {"oGDGcz", "GCZ_DCPARF", ""}, ;
                {"oGDMM" , "GD5_DATDES", "GD5_HORDES"}, ;
                {"oGDTD" , "GD6_DATDES", "GD6_HORDES"}, ;
                {"oGDPR" , "GD7_DATDES", "GD7_HORDES"}} 
  EndIf
  
  //Atualiza Campos da GetDados 
  For nCont := 1 to Len(aCposGD)
   For nCont1 := 1 to Len(&(aCposGD[nCont, 1]):aCols)
    For nCpo := 2 to 3
     If !EMPTY(aCposGD[nCont, nCpo]) .And. (nPos := aScan(&(aCposGD[nCont, 1]):aHeader, {|aVet| aVet[2] == aCposGD[nCont, nCpo]})) > 0
      &(aCposGD[nCont, 1]):aCols[nCont1, nPos] := IIF(nCpo == 2, DDATABASE, Time())
     EndIf
    Next 
   Next 
   &(aCposGD[nCont, 1]):Refresh()    
  Next
 
 EndIf
    

Return(Nil) 


                         
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥FS_VldPer ∫Autor  ≥Patricia Queiroz    ∫ Data ≥  13/11/06   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥Valida o periodo de doacao.                                 ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FS_VldPer(cSexo, cOpc)

 Local lRet      := .T.
 Local cSql      := ""
 Local dDatAte   := ""
 Local nPerDoac  := ""
 Local nMvQtdMas := GETMV("MV_QTDMAS")
 Local nMvQtdFem := GETMV("MV_QTDFEM")
 Local nMvIntFem := GETMV("MV_INTFEM")
 Local nMvIntMas := GETMV("MV_INTMAS")
 Local cDoador   := M->GCY_REGGER 
 Local cAliasOld := Alias() 
 
 Default cOpc := ""  
 
 If M->GCY_NMBENE <> M->GCY_REGGER
  If Empty(nMvQtdMas)
   HS_MsgInf(STR0166, STR0034, STR0163)//"Por favor preencha o par‚metro que indica a quantidade de vezes que o homem pode doar sangue, em 12 meses."###"AtenÁ„o"###"ValidaÁ„o de Par‚metro"
   If !Empty(cOpc)
    Return(.F.)
   Else
    Return(.T.)
   EndIf 
  EndIf
 
  If Empty(nMvQtdFem)
   HS_MsgInf(STR0165, STR0034, STR0163)//"Por favor preencha o par‚metro que indica a quantidade de vezes que a mulher pode doar sangue, em 12 meses."###"AtenÁ„o"###"ValidaÁ„o de Par‚metro"
   If !Empty(cOpc)
    Return(.F.)
   Else
    Return(.T.)
   EndIf 
  EndIf
 
  If Empty(nMvIntFem)
   HS_MsgInf(STR0164, STR0034, STR0163)//"Por favor preencha o par‚metro que indica o intervalo de tempo que a mulher pode doar sangue, em 12 meses."###"AtenÁ„o"###"ValidaÁ„o de Par‚metro"
   If !Empty(cOpc)
    Return(.F.)
   Else
    Return(.T.)
   EndIf 
  EndIf               
 
 
  If Empty(nMvIntMas)
   HS_MsgInf(STR0162, STR0034, STR0163)//"Por favor preencha o par‚metro que indica o intervalo de tempo que o homen pode doar sangue, em 12 meses."###"AtenÁ„o"###"ValidaÁ„o de Par‚metro"
   If !Empty(cOpc)
    Return(.F.)
   Else
    Return(.T.)
   EndIf 
  EndIf
 
  dDatAte := dDataBase - 365
 
  cSql := "SELECT MAX(GCY.GCY_DATATE) QRY_DATATE, COUNT(*) QRY_TOTAL "
  cSql += " FROM " + RetSqlName("GCY") + " GCY "
  cSql += "WHERE GCY.GCY_FILIAL = '" + xFilial("GCY") + "' AND GCY.D_E_L_E_T_ <> '*' "
  cSql += " AND GCY.GCY_DATATE BETWEEN '" + DTOS(dDatAte) + "' AND '" + DTOS(dDataBase) + "' "
  cSql += " AND GCY.GCY_REGGER = '" + cDoador + "' AND GCY.GCY_ATENDI = '3' "
 
  cSQL := ChangeQuery(cSQL)
  TCQUERY cSQL NEW ALIAS "QRY"
 
  nPerDoac := dDataBase - STOD(QRY_DATATE)
 
  If (cSexo == "0" .And. QRY_TOTAL >= nMvQtdMas) .Or. (cSexo == "1" .And. QRY_TOTAL >= nMvQtdFem)
   HS_MsgInf(STR0156, STR0034, STR0157)//"O doador j· efetuou a quantidade de doaÁıes permitida para um ano."###"AtenÁ„o"###"ValidaÁ„o de DoaÁıes"
   If !Empty(cOpc)
    lRet := .F.
   Else
    lRet := .T.
   EndIf 
  ElseIf nPerDoac < nMvIntMas .Or. nPerDoac < nMvIntFem
   HS_MsgInf(STR0158, STR0034, STR0157)//"A doaÁ„o n„o pode ser efetuada. A data da ˙ltima doaÁ„o n„o atinge o intervalo permitido."###"AtenÁ„o"###"ValidaÁ„o de DoaÁıes"      
   If !Empty(cOpc)
    lRet := .F.
   Else
    lRet := .T.
   EndIf 
  EndIf
 EndIf 
 
 DbCloseArea()
 DbSelectArea(cAliasOld)
 
Return(lRet)


//Funcaoque monta a tela para validacao do usuario responsavel pela autorizacao da doacao
Static Function FS_Login()

Local cSenha := Space(6)
Local lRet   := .F.

DEFINE MSDIALOG oDlgS TITLE OemToAnsi(STR0159) From 3, 0 To 09, 44 Of oMainWnd //"Senha"
 
@ 15, 010 SAY OemToAnsi(STR0160) OF oDlgS PIXEL COLOR CLR_BLUE //"Usuario:"
@ 15, 035 MSGET OUsuario VAR cUsu SIZE 060, 4 OF oDlgS PIXEL COLOR CLR_BLACK
@ 30, 010 SAY OemToAnsi(STR0161) OF oDlgS PIXEL COLOR CLR_BLUE //"Senha:"
@ 30, 035 MSGET OSenha VAR cSenha SIZE 040, 4 PASSWORD OF oDlgS PIXEL COLOR CLR_BLACK
ACTIVATE MSDIALOG oDlgS ON INIT EnchoiceBar(oDlgS, {|| IIF(lRet := FS_Verific(@cUsu, cSenha), oDlgS:End(), Nil)}, {||lRet := .F., oDlgS:End()}) CENTER
 
Return(lRet)



Static Function FS_Verific(cUsu, cSenha)

Local lRet     := .T.
Local cMvResAu := GETMV("MV_RESAUTO")
 
If Empty(cUsu)  
 PswOrder(3)
 If PswSeek(cSenha, .T.)
  cUsu := pswret(1)[1, 2]
  lRet := .T.
 Else
  HS_MsgInf(STR0153, STR0034, STR0154)//"Senha Inv·lida."###"AtenÁ„o"###"ValidaÁ„o de Senha"
  lRet := .F.
 EndIf 
Else
 If !(lRet := AllTrim(cUsu) $ cMvResAu)
  HS_MsgInf(STR0155, STR0034, STR0152)//"O usu·rio informado n„o possui autorizaÁ„o."###"AtenÁ„o"###"ValidaÁ„o de Usu·rio"
 Else
  PswOrder(2)
  If PswSeek(cUsu, .T.)
   If PswName(cSenha)
    lRet := .T.
   Else
    HS_MsgInf(STR0153, STR0034, STR0154)//"Senha Inv·lida."###"AtenÁ„o"###"ValidaÁ„o de Senha"
    lRet := .F.
   EndIf
  Else
   HS_MsgInf(STR0151, STR0034, STR0152)//"Usu·rio n„o cadastrado"###"AtenÁ„o"###"ValidaÁ„o de Usu·rio"
   lRet := .F.
  EndIf 
 EndIf 
EndIf
 
Return(lRet)


//Funcao para gerar a Coleta
Static Function FS_GrvCol(nOpcM24)

Local aArea := GetArea()

If aRotina[nOpcM24, 3] == 13 //Inclusao
 
 RecLock("GGO", .T.)
  GGO->GGO_CDCOLE := GetSxeNum("GGO", "GGO_CDCOLE",, 1)
  GGO->GGO_REGATE := M->GCY_REGATE
  GGO->GGO_DATATE := M->GCY_DATATE
  GGO->GGO_CDMODC := HS_IniPadr("GGE", 1, M->GCY_CDTIPD, "GGE_CDMODC",, .F.)
  GGO->GGO_SITCOL := "0" 				
  GGO->GGO_DATINI := dDataBase
  GGO->GGO_HORINI := Time() 
  GGO->GGO_CDUSUA := SubStr(cUsuario, 7, 15)
  GGO->GGO_CDCRMS := M->GCY_CODCRM 
  GGO->GGO_LOCATE := M->GCY_LOCATE
  GGO->GGO_FILIAL := xFilial("GGO")
 MsUnlock()
 
 While __lSx8
  ConfirmSx8()
 EndDo  
    
EndIf

RestArea(aArea)  

Return(Nil)


         

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥FS_RetSet ∫Autor  ≥Mario Arizono       ∫ Data ≥  10/10/06   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥Retorna o setor correto para validacao do estoque.          ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FS_RetSet(cAliasMM, nSeqDes, nCodLoc, cLctoDes, nFor, aCDesp,lFound)
 Local aArea   := GetArea()
 Local cCodLoc := ""
 
 If ValType(lFound) == "U"
  DbSelectArea(cAliasMM)
  DbSetOrder(1)
  lFound := IIf(!Empty(aCDesp[nFor, nSeqDes]), DbSeek(xFilial(cAliasMM) + aCDesp[nFor, nSeqDes]), .F.)
 Endif
 
  If lFound
   cCodLoc := IIf(nCodLoc > 0 .And. !Empty(aCDesp[nFor, nCodLoc]), aCDesp[nFor, nCodLoc], &(cPrefiMM + "_CODLOC"))
  Else 
   cCodLoc := IIf(nCodLoc > 0 .And. !Empty(aCDesp[nFor, nCodLoc]), aCDesp[nFor, nCodLoc], cLctoDes)
  EndIf 

 RestArea(aArea)
 
Return(cCodLoc) 



/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥FS_VldInt ∫Autor  ≥Patricia Queiroz    ∫ Data ≥  13/11/06   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥Valida o periodo de doacao, para tipo de doacao especifico. ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FS_VldInt(cOk)

 Local lRet      := .T.
 Local cSql      := ""
 Local dDatPer   := ""
 Local nPerDoac  := ""
 Local cRegGer   := M->GCY_REGGER
 Local cTipD     := M->GCY_CDTIPD  
 Local cAliasOld := Alias() 
 Local nTipDo    := 0
 
 Default cOk := "" 
 
 If M->GCY_NMBENE <> M->GCY_REGGER 
 
  nTipDo := HS_IniPadr("GGE", 1, cTipD, "GGE_INTERV",, .F.) 
  nTipDo := IIF(Empty(nTipDo), 0, nTipDo)

  dDatPer := dDataBase - 365
 
  cSql := "SELECT MAX(GCY.GCY_DATATE) QRY_DATATE, COUNT(*) QRY_TOTAL "
  cSql += " FROM " + RetSqlName("GCY") + " GCY "
  cSql += "WHERE GCY.GCY_FILIAL = '" + xFilial("GCY") + "' AND GCY.D_E_L_E_T_ <> '*' "
  cSql += " AND GCY.GCY_DATATE BETWEEN '" + DTOS(dDatPer) + "' AND '" + DTOS(dDataBase) + "' "
  cSql += " AND GCY.GCY_REGGER = '" + cRegGer + "' AND GCY.GCY_ATENDI = '3' "
  cSql += " AND GCY.GCY_CDTIPD = '" + cTipD + "' "
 
  cSQL := ChangeQuery(cSQL)
  TCQUERY cSQL NEW ALIAS "QRY"
 
  nPerDoac := dDataBase - STOD(QRY_DATATE)
 
  If nPerDoac < nTipDo
   HS_MsgInf(STR0194, STR0034, STR0157) //"O perÛdo para o tipo de doaÁ„o foi excedido."###"AtenÁ„o"###"ValidaÁ„o de DoaÁıes"
   If !Empty(cOk)
    lRet := .F.
   Else
    lRet := .T. 
   EndIf
  EndIf
 EndIf 

 DbCloseArea()
 DbSelectArea(cAliasOld)
 
Return(lRet)


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥HS_LibCol ∫Autor  ≥Patricia Queiroz    ∫ Data ≥  20/11/06   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥Libera a Coleta correspondente ao Atendimento.              ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function HS_LibCol()

 Local aArea := GetArea()
 Local nColeta := 0

 If MsgYesNo(STR0198, STR0199)//"Deseja liberar a Coleta referente ao atendimento selecionado?"###"LiberaÁ„o da Coleta" 
  DbSelectArea("GGO")
  DbSetOrder(3)
  While !Eof() .And. DbSeek(xFilial("GGO") + GCY->GCY_REGATE + "0")
   RecLock("GGO", .F.)
    GGO->GGO_SITCOL := "5"
   MsUnLock()
    
   nColeta++ 
   
  EndDo
  
  If nColeta = 0
   HS_MsgInf(STR0200, STR0034, STR0197)//"A coleta sÛ poder· ser liberada se tiver Em espera."###"AtenÁ„o"###"ValidaÁ„o de Coleta" 
  EndIf 
 EndIf 
 
 RestArea(aArea)

Return(Nil) 


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥HS_TriM24 ∫Autor  ≥JosÈ Orfeu          ∫ Data ≥  25/11/06   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥PrÈ Triagem.                                                ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function HS_TriM24(cAliasM24, nRegM24, nOpcM24)
 Local aArea := GetArea()
 
 Private __cMa7Aces := "E" // ElaboraÁ„o
 Private nQtdAnm    := 0   // Quantidade de historico de anamnese
 Private nVisAnm    := 1   // 1=N„o visualiza anamnese de outro profissional
 Private aCodUsr    := {.T., IIf(Empty(GCY->GCY_CRMANM), GCY->GCY_CODCRM, GCY->GCY_CRMANM)}
 
 If GCY->GCY_STATUS $ "01" // 0=Recepcionado ou 1=PrÈ-Triagem
  HS_MntMA7(cAliasM24, nRegM24, 3) // PrÈ-Triagem
 Else
  HS_MsgInf(STR0202 + HS_RDescrB("GCY_STATUS", GCY->GCY_STATUS) + "]", STR0034, STR0193) //"PrÈ-triagem n„o permitida para o paciente que esta no status ["###"AtenÁ„o"###"PrÈ-triagem"
 EndIf 
 
 RestArea(aArea)
Return(Nil)



/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥HS_VldOrc ∫Autor  ≥Daniel Peixoto      ∫ Data ≥  05/12/06   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Valida o codigo do orÁamento selecionado na pergunta HSM24A ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                        ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function HS_VldOrc()
Local lRet := .F.
 
 DBSelectArea("GO0")
 DbSetOrder(1) //NUMORC
 DbSeek(xFilial("GO0") + MV_PAR01)
 If !(lRet := GO0->GO0_STATUS == cGO0Status) 
  HS_MsgInf(STR0189, STR0034, STR0190) //"OrÁamento j· confirmado ou rejeitado."###"AtenÁ„o"###"ValidaÁ„o do orÁamento"
 ElseIf !(lRet := GO0->GO0_ATENDI == cGO0Atendi)
  HS_MsgInf(STR0191, STR0034, STR0190) //"Tipo do OrÁamento diferente do tipo do atendimento."###"AtenÁ„o"###"ValidaÁ„o do orÁamento"     
 EndIf
 
Return(lRet)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥FS_CopyOrc∫Autor  ≥Daniel Peixoto      ∫ Data ≥  30/11/06   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Retorna para o atendimento todos os dados em comum com o    ∫±±
±±∫          ≥orÁamento selecionado                                       ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FS_CopyOrc()
Local aAreaOld  := GetArea() 
Local aArea     := {}
Local aVetAlias := {{"GO5", "GO5->GO5", "oGDMM", "nMM"}, {"GO6", "GO6->GO6", "oGDTD", "nTD"}, {"GO7", "GO7->GO7", "oGDPR", "nPR"}}
Local nCont     := 0, nCpo := 0, nRDes := 0, nLin := 0, nUDados := 0
Local cCposNao  := "DATDES/HORDES"
Local aROld     := {} 
Local cCodBar   := "", cVPct := "", cOldReadV := ""

Private cAgdNomPac := Space(Len(GBH->GBH_NOME))
Private cAgdTelPac := Space(Len(GBH->GBH_TEL ))
Private cOrcSexo   := Space(Len(GBH->GBH_SEXO))
Private cOrcDtNasc := CTOD("  /  /  ")
Private cOrcCodPla := Space(Len(GCM->GCM_CODPLA))

 cGO0Status := "0"
 cGO0Atendi :=  cGcyAtendi
 If !EMPTY(M->GCY_REGGER)
  If MsgYesNo(STR0204, STR0034)//"Deseja filtrar pelo prontu·rio informado?"###"AtenÁ„o"
   cGO0RegGer :=  M->GCY_REGGER
  Else
   cGO0RegGer :=  SPACE(Len(GCY->GCY_REGGER))
  EndIf
 Else 
  cGO0RegGer :=  SPACE(Len(GCY->GCY_REGGER))
 EndIf
  
 If !Pergunte("HSM24A", .T.)
  Return()
 EndIf
 
 cGO0NumOrc := MV_PAR01
                      
 DBSelectArea("GO0")
 DbSetOrder(1) //NUMORC
 DbSeek(xFilial("GO0") + cGO0NumOrc)
 
 //Limpa os dados pra trazer os do OrÁamento
 M->GCY_CODCLI := SPACE(Len(GCY->GCY_CODCLI))
 M->GCY_DESCLI := SPACE(Len(GCW->GCW_DESCLI))
 M->GCY_ORIPAC := SPACE(Len(GCY->GCY_ORIPAC))  
 M->GCY_DORIPA := SPACE(Len(GD0->GD0_DORIPA))
 oGDGCZ:aCols := {}
 oGDGCZ:AddLine(.F., .F.)
 oGDGCZ:lNewLine := .F.

 If cGcyAtendi == "0" //Intern.
  M->GCY_CARATE := SPACE(Len(GCY->GCY_CARATE))
  M->GCY_DCARAT := SPACE(Len(GD1->GD1_DCARAT))
 ElseIf cGcyAtendi == "1" //Amb.
  For nCont := 1 To 3
   &(aVetAlias[nCont, 3]):aCols := {}
   &(aVetAlias[nCont, 3]):AddLine(.F., .F.)
   &(aVetAlias[nCont, 3]):lNewLine := .F.
  Next 
 EndIf
 
 //Preenche dados da Enchoice
 DbSelectArea("SX3")
 DBSetOrder(1)
 DbSeek("GO0")
 While !Eof() .And. (SX3->X3_ARQUIVO == "GO0")
  If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL 
   If SX3->X3_CAMPO = "GO0_REGGER" 
    If EMPTY(GO0->GO0_REGGER) 
     cAgdNomPac := GO0->GO0_NOMPAC
     cAgdTelPac := GO0->GO0_FONE
     cOrcSexo   := GO0->GO0_SEXO
     cOrcDtNasc := GO0->GO0_DTNASC
     cOrcCodPla := GO0->GO0_CODPLA

     aArea := GetArea()
     If HS_EditPac(3)
      M->GCY_REGGER := GBH->GBH_CODPAC
     Else
      Return()
     EndIf
     RestArea(aArea) 
    Else
     M->GCY_REGGER := GO0->GO0_REGGER
    EndIf 
    
   ElseIf SX3->X3_CAMPO = "GO0_NOMPAC"
    M->GCY_NOME := GO0->GO0_NOMPAC   
   
   ElseIf SX3->X3_CAMPO = "GO0_CODCRM"
    cOldReadV := __ReadVar
    __ReadVar := "M->GCY_CODCRM"  
    M->GCY_CODCRM := GO0->GO0_CODCRM
    HS_VldM24(,5)
    __ReadVar := cOldReadV
   
   ElseIf SX3->X3_CAMPO = "GO0_NOMMED"
    M->GCY_NOMMED := HS_IniPadR("SRA", 11, GO0->GO0_CODCRM, "RA_NOME",, .F.)                          
   
   ElseIf SX3->X3_CAMPO = "GO0_CODLOC"
    M->GCY_CODLOC := GO0->GO0_CODLOC
    cGcsCodLoc := GO0->GO0_CODLOC 
    cGcsArmSet := HS_IniPadR("GCS", 1, cGcsCodLoc, "GCS_ARMSET",, .F.)
   
   ElseIf SX3->X3_CAMPO = "GO0_NOMLOC"
    M->GCY_NOMLOC := HS_IniPadR("GCS", 1, GO0->GO0_CODLOC, "GCS_NOMLOC",, .F.)  
   
   ElseIf SX3->X3_CAMPO = "GO0_CODPLA"
    oGDGcz:aCols[oGDGcz:nAt, nGCZCODPLA] := GO0->GO0_CODPLA
    cGczCodPla := GO0->GO0_CODPLA
   
   ElseIf SX3->X3_CAMPO = "GO0_DESPLA"
    oGDGcz:aCols[oGDGcz:nAt, nGCZDESPLA] := HS_IniPadR("GCM", 2, GO0->GO0_CODPLA, "GCM_DESPLA",, .F.) 
   
   ElseIf SX3->X3_CONTEXTO <> "V"
    &("M->GCY_" + SUBSTR(SX3->X3_CAMPO, 5)) := &("GO0->" + SX3->X3_CAMPO)
   EndIf 
  EndIf
  
  DbSelectArea("SX3")
  DbSkip()
 EndDo
 oEncGcy:Refresh()
 
 //Preenche Despesas qdo Atendimento Ambulatorial
 If cGcyAtendi == "1"
  For nCont := 1 To 3
  	DbSelectArea(aVetAlias[nCont, 1])
   DBSetOrder(1)//NUMORC
   If DbSeek(xFilial(aVetAlias[nCont, 1]) + cGO0NumOrc)
    While !EOF() .And. &(aVetAlias[nCont,2] + "_FILIAL") == xFilial(aVetAlias[nCont, 1]) .And. &(aVetAlias[nCont,2] + "_NUMORC") == cGO0NumOrc 
     If !Empty(&(aVetAlias[nCont, 3]):aCols[Len(&(aVetAlias[nCont, 3]):aCols), &(aVetAlias[nCont, 4] + "CODDES")])
      &(aVetAlias[nCont, 3]):AddLine(.F., .F.)
      &(aVetAlias[nCont, 3]):lNewLine := .F.
     EndIf 
     nLin := Len(&(aVetAlias[nCont, 3]):aCols)
     If aVetAlias[nCont, 1] == "GO5"      //Valida MatMed
      aROld := aClone(__aRMatMed)
      For nRDes := 1 To Len(__aRMatMed)
       __aRMatMed[nRDes, 1] := StrTran(__aRMatMed[nRDes, 1], "oGDMM:nAt", AllTrim(Str(nLin))) 
      Next
      __cRCodDes := StrTran(__cRCodDes, "oGDMM:nAt", AllTrim(Str(nLin))) 
      cCodbar := HS_IniPadr("SB1", 1, GO5->GO5_CODDES, "B1_CODBAR",,.F.)
      &(aVetAlias[nCont, 3]):aCols[nLin, &(aVetAlias[nCont, 4] + "CODBAR")] := cCodBar   
      HS_VCodBar(cCodBar, "GD5_CODDES",, .F., HS_M24LOCK("GD5"), .F.) //Chama VCodBar sem validar Kit, pois ja foi lanÁado no orÁamento
      __cRCodDes := StrTran(__cRCodDes, AllTrim(Str(nLin)), "oGDMM:nAt") 
      __aRMatMed := aClone(aROld)											
        
     ElseIf aVetAlias[nCont, 1] == "GO6" //Valida TaxDia
      aROld := aClone(__aRTaxDia)
      For nRDes := 1 To Len(__aRTaxDia)
       __aRTaxDia[nRDes, 1] := StrTran(__aRTaxDia[nRDes, 1], "oGDTD:nAt", AllTrim(Str(nLin))) 
      Next
      &(aVetAlias[nCont, 3]):aCols[nLin, &(aVetAlias[nCont, 4] + "CODDES")] := GO6->GO6_CODDES
      HS_VTaxDia(cGczCodPla, cGcsCodLoc, GO6->GO6_CODDES)
      __aRTaxDia := aClone(aROld)											

     ElseIf aVetAlias[nCont, 1] == "GO7" //Valida Proced
      aROld := aClone(__aRProced)
      For nRDes := 1 To Len(__aRProced)
       __aRProced[nRDes, 1] := StrTran(__aRProced[nRDes, 1], "oGDPR:nAt", AllTrim(Str(nLin))) 
      Next
      cVPct := __cFVPrPct
      __cFVPrPct := NIL //nao valida Proced. Pad pois ja foi lancado no orÁamento
      &(aVetAlias[nCont, 3]):aCols[nLin, &(aVetAlias[nCont, 4] + "CODDES")] := GO7->GO7_CODDES
      HS_VProHon(cGczCodPla, cGcsCodLoc, GO7->GO7_CODDES,,,,,,, 	{GO0->GO0_ATENDI, GO0->GO0_ATENDI, GO0->GO0_IDADE},, oGDPR:aCols[nLin, nPRDATDES])
      __aRProced := aClone(aROld)											
      __cFVPrPct := cVPct
     EndIf 

     DbSelectArea(aVetAlias[nCont, 1])
     DBSkip()
    EndDo
   EndIf
   &(aVetAlias[nCont, 3]):oBrowse:Refresh()
  Next
 EndIf 
 
 lOrc := .T.
 
 RestArea(aAreaOld)
Return()    

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥HS_DATPAT ∫Autor  ≥Mario Arizono       ∫ Data ≥  10/10/06   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥Retorna a Data e hora do atendimento para despesa do proce- ∫±±
±±∫          ≥dimento quando atendimento for do tipo PA.                  ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function HS_DATPAT(lData)
 Local aArea   := GetArea()
 Local dDatDes := CTOD("  /  /  ")
 Local cHorDes := ""
  
  If Type("cGcyAtendi") # "U"
   If cGcyAtendi == "2" 
    If lData
     dDatDes := M->GCY_DATATE
    Else
     cHorDes := M->GCY_HORATE
    Endif 
   Else  
    If lData
     dDatDes := dDataBase
    Else 
     cHordes := Time()
    Endif
   Endif
  Else
   If lData
    dDatDes := dDataBase
   Else 
    cHordes := Time()
   Endif
  Endif
  
 RestArea(aArea)
Return(IIF(lData, dDatDes, cHorDes))
  