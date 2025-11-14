#INCLUDE "HSPAHP12.ch"
#include "protheus.ch"
#include "TopConn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ HSPAHP12 บ Autor ณGilson da Silva     บ Data ณ  05/03/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Geracao de Contas para o Faturamento                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HSPAHP12()
 Local aVParam := {}
 Local aCposMB := {}  
 Local bKeyF12 := SetKey(VK_F12, {|| HS_FILHP12()})
 Local bKeyF4  := SetKey(VK_F4 , {|| HS_MarkF4()})
 Local aCores			:= {{"GCZ->GCZ_STATUS == '0'",	"BR_BRANCO"  }, ; //0=Controle de Contas
                    {"GCZ->GCZ_STATUS == '1'",	"BR_VERDE"	  }, ; //1=Faturamento
	 																		{"GCZ->GCZ_STATUS == '2'",	"BR_AMARELO" }, ; //2=Faturado
		 																	{"GCZ->GCZ_STATUS == '3'",	"BR_VERMELHO"}, ; //3=Lote Atribuido 
		 																	{"GCZ->GCZ_STATUS == '4'",	"BR_MARROM"  }, ; //4-Gerado Faturas
		 																	{"GCZ->GCZ_STATUS == '5'",	"BR_AZUL"    }, ; //5=Associado Extr.Conv.
		 																	{"GCZ->GCZ_STATUS == '6'",	"BR_PRETO"   }, ; //6=Liquidado
		 																	{"GCZ->GCZ_STATUS == '7'",	"BR_CINZA"   }}   //7=Quitado

 Private __aMarkBrow := {}
 Private __cFilLote  := ""
 Private cPerg       := "HSP12A"
 
 Private cCadastro  := OemToAnsi(STR0001) //"Filtro"
 Private cTitulo    := OemToAnsi(STR0002) //"Geracao de Contas para o Faturamento"
 Private cCodConv   := ""
 Private cPlaIni    := ""
 Private cPlaFin    := ""
 Private cGuiaIni   := ""
 Private cGuiaFin   := ""
 Private cGuiaSeqI  := ""
 Private cGuiaSeqF  := ""
 Private cCodLoc    := ""
 Private dDtAteIni  := Ctod("  /  /  ")
 Private dDtAteFin  := Ctod("  /  /  ")
 Private nTpAtend   := 0
 Private nTpGuia    := 0
 Private nStatus    := 0
 Private nNroGuias  := 0
 Private dDtLimite  := Ctod("  /  /  ")
 Private cFilP12    :=""
 Private cLocCont   := AllTrim(GetMv("MV_LOCCONT")) 
 Private aRot1	   	 := {{STR0004, "HS_HP12FAT()", 0, 4}, ; //"Gerar"
                        {STR0005, "HS_EXCFAT"   , 0, 4}, ; //"Excluir"
                        {STR0006, "HS_HP12PAR"  , 0, 4}, ; //"Parcial"
                        {STR0008, "HS_HP12RcP"  , 0, 4}, ; //"Receb.Particular"
                        {STR0081, "HS_HP12REV()", 0, 4}, ; //"Revalorizar"    
                        {STR0007, "HS_HP12PCT"  , 0, 2}, ; //"Pacote"
                        {STR0037, "HS_HP12TRA"  , 0, 2}, ; //"Transferir"                        
                        {STR0109, "HS_HP12PEN"  , 0, 2}}   //"Pendencias"
 
 Private aRot2      := {{STR0103,"HS_P12LOTE"    , 0, 1},; //"Cadastro"
                        {STR0104,"HS_M50Atri()"  , 0, 4},; //"Atribuir Lote"
                        {STR0105,"HS_M50Retira()", 0, 4}}  //"Retirar Lote"
                    
 Private aRot3      := {{STR0117,"HS_DocsFat(1)", 0, 2},; //"Capa Fatura"
                        {STR0118,"HS_DocsFat(2)", 0, 2},; //"Descritivo"
                        {STR0055,"HS_DocsFat(3)", 0, 2},; //"Capa/Descritivo"
                        {STR0120,"HS_DocsFat(4)", 0, 2},; //"Fichas"
                        {STR0173,"HS_DocsFat(5)", 0, 2}}  //"Conta Previa"
 Private aRotina    := {{STR0003, "AxPesqui"  , 0, 1}, ; //"Pesquisar" 
                        {STR0099, aRot1       , 0, 4}, ; //"Faturamento"
                        {STR0072, "HS_HP12DES", 0, 4}, ; //"Despesa"
                        {STR0075, "HS_HP12EXT", 0, 2}, ; //"Extrato"    
                        {STR0009, "HS_LEGHP12", 0, 1}, ; //"Legenda"
                        {STR0106, aRot2       , 0, 4}, ; //"Lote"
                        {STR0119, aRot3       , 0, 4}}   //"Doctos"
                        
 Private cMV_AteSus := GetMv("MV_ATESUS",, "N")
 Private __cCodBPA  := ""
 Private __cCodPAC  := ""
 Private __cCodAIH  := ""    
 
 Private cMarca := GetMark()
 
	// Verifica se o parametro MV_ATESUS esta setado para SIM, ou seja, o Hospital atende o Plano SUS
 If cMV_AteSus == "S" 
  aVParam := {{"MV_PCONSUS", ""},{"MV_PSUSBPA", ""},{"MV_PSUSPAC", ""},{"MV_PSUSAIH", ""}}
  If !HS_VMVSUS(@aVParam)
	  Return(Nil)
	 Else
   __cCodBPA  := aVparam[2][2]
   __cCodPAC  := aVparam[3][2]
   __cCodAIH  := aVparam[4][2]
  EndIf
	EndIf                        

 If !Pergunte(cPerg,.T.)
	 Return()
 EndIf

 cCodConv  := mv_par01
 cPlaIni   := mv_par02
 cPlaFin   := mv_par03
 cGuiaIni  := mv_par04
 cGuiaFin  := mv_par05
 cGuiaSeqI := mv_par06
 cGuiaSeqF := mv_par07
 cCodLoc   := mv_par08
 dDtAteIni := mv_par09
 dDtAteFin := mv_par10
 nTpAtend  := mv_par11
 nTpGuia   := mv_par12
 nStatus   := mv_par13
 nNroGuias := IIF(Type("mv_par14") <> "U", mv_par14, 0)

 If Empty(cCodConv)  //Obrigatorio informar o convenio
 	MSGSTOP(STR0010, STR0011) //"Codigo do Convenio nao foi informado"###"corretamente, favor, informa-lo ! "
 	Return(.F.)
 EndIf

 FS_Filtro()  //Monta o filtro    
 
 aAdd(aCposMB, { "GCZ_IDMARC",, "", "@BMP" })
 aAdd(aCposMB, { HS_CfgSx3("GCZ_NRSEQG")[SX3->(FieldPos("X3_CAMPO"))],, HS_CfgSx3("GCZ_NRSEQG")[SX3->(FieldPos("X3_TITULO"))], HS_CfgSx3("GCZ_NRSEQG")[SX3->(FieldPos("X3_PICTURE"))] })
 aAdd(aCposMB, { HS_CfgSx3("GCZ_NRLOTE")[SX3->(FieldPos("X3_CAMPO"))],, HS_CfgSx3("GCZ_NRLOTE")[SX3->(FieldPos("X3_TITULO"))], HS_CfgSx3("GCZ_NRLOTE")[SX3->(FieldPos("X3_PICTURE"))] })
 aAdd(aCposMB, { HS_CfgSx3("GCZ_REGATE")[SX3->(FieldPos("X3_CAMPO"))],, HS_CfgSx3("GCZ_REGATE")[SX3->(FieldPos("X3_TITULO"))], HS_CfgSx3("GCZ_REGATE")[SX3->(FieldPos("X3_PICTURE"))] })
 aAdd(aCposMB, { HS_CfgSx3("GCZ_NOME  ")[SX3->(FieldPos("X3_CAMPO"))],, HS_CfgSx3("GCZ_NOME  ")[SX3->(FieldPos("X3_TITULO"))], HS_CfgSx3("GCZ_NOME  ")[SX3->(FieldPos("X3_PICTURE"))] })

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
 
 DBSelectArea("GCZ")
 DBSetOrder(1)

 HS_MMarkB(@__aMarkBrow, cFilP12, .F., nNroGuias)
 HS_MarkGCZ(__aMarkBrow)
 MarkBrowse("GCZ", "GCZ_IDMARC",, aCposMB, .F., cMarca, "HS_MMarkB(@__aMarkBrow, cFilP12)",,,,, {|| oMB := GetMarkBrow(), oMB:bMark := {|| HS_BMark(@__aMarkBrow)} }, cFilP12, .T., aCores)
 
 SetKey(VK_F12, bKeyF12)
 SetKey(VK_F4 , bKeyF4 )
Return(nil)                                                                    

Function HS_HP12Rev(nOrdemGcz, cChaveGcz, cWhileGcz, lRevaLote)
 Local nItemRev := 0, nOpcRev := 0, oDlgRev
 Local oDatIni, dDatIni := dDataBase, oDatFin, dDatFin := dDataBase
 Local oPlaOld, cPlaOld := Space(Len(GCM->GCM_CODPLA)), oNPlaOld, cNPlaOld := Space(20)
 Local oPlaNew, cPlaNew := Space(Len(GCM->GCM_CODPLA)), oNPlaNew, cNPlaNew := Space(20)
 Local oRevMat, lRevMat := .T., oRevMed, lRevMed := .T., oRevRes, lRevRes := .T.
 Local oRevTax, lRevTax := .T., oRevDia, lRevDia := .T., oRevPro, lRevPro := .T.
 Local oUltPrc, lUltPrc := .F.
 
 Default nOrdemGcz := 1
 Default lRevaLote := .F.
  
 DEFINE MSDIALOG oDlgRev TITLE STR0082 From 000, 000 To 210, 390	Of oMainWnd Pixel //"Op็๕es para revaloriza็ใo"
  @ 017, 005 Say STR0083 Of oDlgRev Pixel //"Data Inicial"
  @ 015, 035 MSGet oDatIni Var dDatIni Picture "@D" Of oDlgRev Pixel
  
  @ 017, 085 Say STR0084 Of oDlgRev Pixel //"Data Final"
  @ 015, 115 MSGet oDatFin Var dDatFin Picture "@D" Of oDlgRev Pixel
  
  @ 030, 005 CheckBox oRevMat Var lRevMat Prompt STR0025 Size 50, 10 Of oDlgRev PIXEL //"Materiais"
  @ 030, 065 CheckBox oRevMed Var lRevMed Prompt STR0026 Size 50, 10 Of oDlgRev PIXEL //"Medicamentos"
  @ 030, 125 CheckBox oRevRes Var lRevRes Prompt STR0085 Size 50, 10 Of oDlgRev PIXEL //"Res/Frigobar"
  
  @ 045, 005 CheckBox oRevTax Var lRevTax Prompt STR0086 Size 50, 10 Of oDlgRev PIXEL //"Taxas"
  @ 045, 065 CheckBox oRevDia Var lRevDia Prompt STR0087 Size 50, 10 Of oDlgRev PIXEL //"Diarias"
  @ 045, 125 CheckBox oRevPro Var lRevPro Prompt STR0028 Size 50, 10 Of oDlgRev PIXEL //"Procedimentos"
  
  @ 060, 005 CheckBox oUltPrc Var lUltPrc Prompt STR0164 Size 150, 10 Of oDlgRev PIXEL //"Considera data base para calculo da vig๊ncia"
  
  @ 077, 005 Say STR0088 Of oDlgRev Pixel //"Troca plano"
  @ 075, 035 MSGet oPlaOld  Var cPlaOld  Valid FS_VldPla(cPlaOld, oNPlaOld, @cNPlaOld) F3 "GCM" Picture "@!" Of oDlgRev Pixel
  @ 075, 075 MSGet oNPlaOld Var cNPlaOld When .F. Picture "@!" Of oDlgRev Pixel
  
  @ 092, 005 Say STR0089 Of oDlgRev Pixel //"Por"
  @ 090, 035 MSGet oPlaNew  Var cPlaNew  Valid FS_VldPla(cPlaNew, oNPlaNew, @cNPlaNew) F3 "GCM" Picture "@!" Of oDlgRev Pixel
  @ 090, 075 MSGet oNPlaNew Var cNPlaNew When .F. Picture "@!" Of oDlgRev Pixel
 ACTIVATE MSDIALOG oDlgRev CENTERED ON INIT EnchoiceBar(oDlgRev, {|| nOpcRev := 1, oDlgRev:End()}, ;
                                                                 {|| nOpcRev := 0, oDlgRev:End()})

 If nOpcRev == 1
  Processa({|| FS_HP12Rev(IIF(!lRevaLote, @__aMarkBrow, {}), nOrdemGcz, cChaveGcz, cWhileGcz, lRevaLote, dDatIni, dDatFin, cPlaOld, cPlaNew, lRevMat, lRevMed, lRevRes, lRevTax, lRevDia, lRevPro, lUltPrc)})
 EndIf
Return(Nil)

Static Function FS_HP12Rev(aMBrow, nOrdemGcz, cChaveGcz, cWhileGcz, lRevaLote, dDatIni, dDatFin, cPlaOld, cPlaNew, lRevMat, lRevMed, lRevRes, lRevTax, lRevDia, lRevPro, lUltPrc)
 Local cMsgRev := "", aArea := GetArea(), nGuiaAtu := 0, nGuiaTot := 0
 
 If lRevaLote // Revaloriza็ใo por lote
 
  DbSelectArea("GAT")
  DbSetOrder(1)
  DbSeek(xFilial("GAT") + cChaveGcz)                                  
  
  DBSelectArea("GCZ")        
  DbSetOrder(nOrdemGcz)
  DBSeek(xFilial("GCZ") + cChaveGcz)
 
  ProcRegua(GAT->GAT_ITENS)
  
  While !Eof() .And. GCZ->GCZ_FILIAL == xFilial("GCZ") .And. &(cWhileGcz)
   
   nGuiaAtu++
  
   IncProc(STR0121 + GCZ->GCZ_NRSEQG + "][" + StrZero(nGuiaAtu, 6) + "/" + StrZero(GAT->GAT_ITENS, 6) + "]") //"Reval. guia ["
   
   If GCZ->GCZ_STATUS <> "3"
               
    cMsgRev += STR0014 + GCZ->GCZ_NRSEQG + STR0108 + GCZ->GCZ_NRGUIA + STR0122 + Chr(10) //"NRSEQG - "###"  NRGUIA - " //" Somente guias com status 3 podem ser revalorizadas"
   
    DBSkip()
    Loop       
   
   ElseIf GCZ->GCZ_CANCEL == "1"
	   cMsgRev += STR0014 + GCZ->GCZ_NRSEQG + STR0108 + GCZ->GCZ_NRGUIA + STR0092 + Chr(10) //"NRSEQG - "###"  NRGUIA - "###" estแ cancelada e nใo pode ser utilizada"###"Aten็ใo"
   
    DBSkip()
    Loop
   EndIf
  	
  	Begin Transaction
   	HS_RevCnt(GCZ->GCZ_NRSEQG, dDatIni, dDatFin, cPlaOld, cPlaNew, lRevMat, lRevMed, lRevRes, lRevTax, lRevDia, lRevPro, lUltPrc)
	  End Transaction
	       
	  If Alias() <> "GCZ"
    DBSelectArea("GCZ")
   EndIf
    
   If nOrdemGcz <> IndexOrd()
    DbSetOrder(nOrdemGcz)
   EndIf 
   
   DBSkip()
  End
  
 Else //Revaloriza็ใo por guias marcadas
  nGuiaTot := Len(aMBrow)
  
  ProcRegua(nGuiaTot)
  
  For nGuiaAtu := 1 To nGuiaTot
  
   If Alias() <> "GCZ"
    DBSelectArea("GCZ")	 
   EndIf
   
   If nOrdemGcz <> IndexOrd() 
    DbSetOrder(nOrdemGcz)
   EndIf
   
   DBSeek(xFilial("GCZ") + aMBrow[nGuiaAtu][1])
 
   IncProc(STR0121 + GCZ->GCZ_NRSEQG + "][" + StrZero(nGuiaAtu, 6) + "/" + StrZero(nGuiaTot, 6) + "]") //"Reval. guia ["
   
   If GCZ->GCZ_CANCEL == "1"
	   cMsgRev += STR0014 + GCZ->GCZ_NRSEQG + STR0108 + GCZ->GCZ_NRGUIA + STR0092 + Chr(10) //"NRSEQG - "###"  NRGUIA - "###" estแ cancelada e nใo pode ser utilizada"
	  ElseIf HS_RCfgCP(GCZ->GCZ_CODCON, GCZ->GCZ_CODPLA, "_TIPCON") == "1" .And. GCZ_STATUS == "2" .And. !Empty(GCZ->GCZ_NUMORC)
 	  cMsgErro += STR0014 + " " + GCZ->GCZ_NRSEQG + " " + STR0067 + STR0068 + GCZ->GCZ_NUMORC + Chr(10) //"NRSEQG - "###"Esta guia jแ possui or็amento gerado."###"Or็amento No. "
 	 ElseIf GCZ->GCZ_STATUS == "3" // Nao executa para a rotina de manuten็ใo de lotes
    cMsgRev += STR0014 + GCZ->GCZ_NRSEQG + STR0108 + GCZ->GCZ_NRGUIA + " " + STR0107 + Chr(10) //"NRSEQG - "###"  NRGUIA - "###"Esta guia nใo pode ser alterada por jแ estar atrelada a um lote"
   ElseIf GCZ->GCZ_STATUS >= "4"
 	  cMsgErro += STR0014 + " " + GCZ->GCZ_NRSEQG + STR0165 + Chr(10) //"NRSEQG - " //" ja possui fatura gerada"
	  Else
	   Begin Transaction
    	HS_RevCnt(GCZ->GCZ_NRSEQG, dDatIni, dDatFin, cPlaOld, cPlaNew, lRevMat, lRevMed, lRevRes, lRevTax, lRevDia, lRevPro, lUltPrc)
 	  End Transaction  
   EndIf
	  
  Next
           
  If Empty(cMsgRev)
   HS_MMarkB(@aMBrow, cFilP12, .T.) // Desmarca guias
  EndIf 
 EndIf                                  
 
 If !Empty(cMsgRev)
  HS_MsgInf(cMsgRev, STR0016, STR0123) //"Revaloriza็ใo de contas"
 EndIf
 
 RestArea(aArea)
Return(Nil)

Static Function FS_VldPla(cCodPla, oNomPla, cNomPla)
 Local lRet := .T., aArea := GetArea()

 If !Empty(cCodPla)
 	DbSelectArea("GCM")
 	DbSetOrder(2)
 	If (lRet := DbSeek(xFilial("GCM") + cCodPla))
 		cNomPla := GCM->GCM_DESPLA
 	Else
 		cNomPla := PadR(STR0090, 20) //"Plano invalido"
 	EndIf
	
 	oNomPla:Refresh()
 EndIf

 RestArea(aArea)
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao    ณHS_HP12PARณ Autor ณGilson da Silva        ณ Data ณ04/03/2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณ GERA FATURAMENTO PARCIAL                            		     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpC01 - Alias do Arquivo                             			  ณฑฑ
ฑฑณ          ณ ExpN02 - Nr. do registro                              			  ณฑฑ
ฑฑณ          ณ ExpN03 - Opcao Selecionada (Gerar Fatura ou Excluir)		     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno 	 ณ Nenhum                                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso	     ณ HSPAHP12 				                      							                 ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_HP12PAR(cAlias, nReg, nOpc)   //Parcial
 Local cPerg1   := "HSP12B"

 If GCZ->GCZ_STATUS == '3'
 	MsgInfo(STR0107,STR0016) //"Esta guia nใo pode ser alterada por jแ estar atrelada a um lote"###"Aten็ใo"
 	Return(.T.)
 EndIf
 
 If GCZ->GCZ_CANCEL == "1"
  MsgStop(STR0014 + '  ' + GCZ->GCZ_NRSEQG + STR0108 + GCZ->GCZ_NRGUIA + '  ' + STR0092,STR0016) //"NRSEQG - "###"  NRGUIA - "###" estแ cancelada e nใo pode ser utilizada"###"Aten็ใo"
 	Return(.F.)
 EndIf
 
 If GCZ->GCZ_STATUS == "2"
 	MSGSTOP(STR0015) //###"Existe Guia Marcada que ja foi faturada, nao sera possivel fatura-la, Atencao!!!"
 	Return(.F.)
 EndIf               
 
 If GCZ->GCZ_STATUS >= "4"
  MSGSTOP(STR0014 + " " + GCZ->GCZ_NRSEQG + STR0165) //"NRSEQG - " //" ja possui fatura gerada"
  Return(.F.)
 EndIf 

 If !MsgYesNo(STR0098, STR0016) //"Confirma Gerar Faturamento Parcial?  "###"Aten็ใo"
 	Return(.F.)
 EndIf
 
	If !Pergunte(cPerg1,.T.)
		Return(.F.)
	EndIf
 dDtLimite := mv_par01

 Begin Transaction
  Processa({|| FS_GerPar()})
 End Transaction
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao    ณHS_HP12PCTณ Autor ณDaniel Peixoto         ณ Data ณ25/01/2006ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณ GERA FATURAMENTO PARA PACOTES                          		  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpC01 - Alias do Arquivo                             			  ณฑฑ
ฑฑณ          ณ ExpN02 - Nr. do registro                              			  ณฑฑ
ฑฑณ          ณ ExpN03 - Opcao Selecionada                             		  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno 	 ณ Nenhum                                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso  	 	 ณ HSPAHP12 		                      									              	  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_HP12PCT(cAlias,nReg,nOpc)   //Pacote
 Local aAreaOld  := GetArea()
 Local oEncGcz, oEncGa9
 Local aCpoGCZ   :={}
 Local aCpoGA9   :={}
 Local cAlias1   := "GA9"
 Local nReg1     := 0
 Local cOriDes   := "1" //Procedimento
 Local nOpcA     := 0 
 Local nGDOpc    := GD_INSERT + GD_UPDATE
 Local lRet      := .F.
 Local nGuiaAtu  := 0
 Local cCodPro   := ""
 Local oDlgPct
 Local oFolEnc, oFolGet

 Local aHeadPct  := {}, aColsPct  := {}
 Local aHeadInt  := {}, aColsInt  := {}

 Private n_CodPro  := 0, n_DatIni  := 0, n_DatFin  := 0, n_CodCrm  := 0, n_NomCrm := 0
 Private n_CodProI := 0, n_DatIniI := 0, n_DatFinI := 0, n_HorIniI := 0, n_HorFinI := 0, n_CodLocI := 0, n_CntAbeI := 0
 Private cCODCRM  := ""
 Private dDATINI  := CTOD("  /  /  ")
 Private dDATFIN  := CTOD("  /  /  ")
 Private nGuiaTot := Len(__aMarkBrow)
 Private cMsgErro := ""
 Private cMsgOK   := ""


 Private oPct, oInterc
 Private nVlrPct := 0
 Private aRetGAC :={.F.,0,""}
 
 Private cGP0CodCon := ""
 
 If nGuiaTot == 0  
  HS_MsgInf(STR0178, STR0016, STR0133) //"Nenhuma guia selecionada"###"Aten็ใo###""Faturamento de pacote" //"Nenhuma guia selecionada"
  Return(Nil)
 EndIf
 
 For nGuiaAtu := 1 To nGuiaTot
              
  If Alias() <> "GCZ"
   DBSelectArea("GCZ")          
  EndIf
  
  If IndexOrd() <> 1 
   DBSetOrder(1)
  EndIf
   
  DBSeek(xFilial("GCZ") + __aMarkBrow[nGuiaAtu][1])
 
  If GCZ->GCZ_CANCEL == "1"
  	MsgStop(STR0014 + "  " + GCZ->GCZ_NRSEQG + STR0108 + GCZ->GCZ_NRGUIA + '  ' + STR0092,STR0016) //"NRSEQG - "###"  NRGUIA - "###" estแ cancelada e nใo pode ser utilizada"###"Aten็ใo"
  	Return(.f.)
  EndIf

  If cLocCont <> "0" .And. GCZ->GCZ_STATUS == "0"
   MsgStop(STR0100)//"Esta Guia encontra-se no Controle de Localizacao de Contas, Verifique!!!"
   Return(.F.)
  EndIf

  If GCZ->GCZ_STATUS == "2"
  	MSGSTOP(STR0015) //###"Existe Guia Marcada que ja foi faturada, nao sera possivel fatura-la, Atencao!!!"
  	Return(.F.)
  EndIf 
 
  If GCZ->GCZ_STATUS == "3"
  	MsgInfo(STR0107,STR0016) //"Esta guia nใo pode ser alterada por jแ estar atrelada a um lote"###"Aten็ใo"
  	Return(.t.)
  EndIf
 
  If GCZ->GCZ_STATUS >= "4"
   MSGSTOP(STR0014 + " " + GCZ->GCZ_NRSEQG + STR0165) //"NRSEQG - " //" ja possui fatura gerada"
   Return(.F.)
  EndIf                  
 
  If HS_RCfgCP(GCZ->GCZ_CODCON, GCZ->GCZ_CODPLA, "_TIPCON") == "1"
   HS_MsgInf(STR0014 + " " + GCZ->GCZ_NRSEQG + " " + STR0166, STR0016, STR0133) //"NRSEQG - "###"Aten็ใo" //" para contas em que o conv๊nio ้ do tipo (1-Particular), acionar o menu (Recebimento Particular) para que a conta seja enviada ao Caixa."###"Faturamento de Pacote"
  EndIf

  //Posiciona GCY
  DbSelectArea("GCY")
  DBSetOrder(1)
  DbSeek(xFilial("GCY") + GCZ->GCZ_REGATE)
  	
  If nGuiaTot == 1
   cGP0CodCon := GCZ->GCZ_CODCON
   
   aCpoGCZ  :={}
   DbSelectArea("SX3")
   DbSetOrder(1)
   DbSeek("GCZ")
   While !Eof() .And. (x3_arquivo == "GCZ")
   	If cNivel >= SX3->X3_NIVEL .And. alltrim(x3_campo) $ "GCZ_NRSEQG/GCZ_REGATE/GCZ_NOME/GCZ_CODPLA/GCZ_DESPLA"
   		AADD(aCpoGCZ, x3_campo)
   	Endif
   	wVar := "M->" + SX3->X3_CAMPO
   	&wVar:= IIf(SX3->X3_CONTEXT == "V", CriaVar(SX3->X3_CAMPO), GCZ->(FieldGet(FieldPos(SX3->X3_CAMPO))))
   	dbSkip()
   End

   aCpoGA9 :={}
   DbSelectArea("GA9")
   DbSetOrder(1)
   If DbSeek(xFilial("GA9") + GCZ->GCZ_CODCON)
   	nReg1 := Recno()
   	DbSelectArea("SX3")
   	DbSetOrder(1)
   	DbSeek("GA9")
   	While !Eof() .And. (x3_arquivo == "GA9")
   		If cNivel >= SX3->X3_NIVEL .And. alltrim(x3_campo) $ "GA9_CODCON/GA9_NOME"
   			AADD(aCpoGA9, x3_campo)
   		Endif
   		wVar := "M->" + SX3->X3_CAMPO
   		&wVar:= IIf(SX3->X3_CONTEXT == "V", CriaVar(SX3->X3_CAMPO), GA9->(FieldGet(FieldPos(SX3->X3_CAMPO))))
   		dbSkip()
   	End
   EndIf  
  EndIf

  If nGuiaAtu == 1 //so mostra na primeira vez
   //Header da Aba Pacote
   aAdd(aHeadPct,{STR0124,"HSP_CODPRO","@!",  9,0, "HS_VldPct(IIF(nGuiaTot == 1, .T., .F.))",,"C","GP0001" ,"R",,,,"A"})  //"Pacote    "
   aAdd(aHeadPct,{STR0125,"HSP_DESPRO","@!", 50,0,,,"C",         ,"R",,,,"V"}) //"Descricao "
   aAdd(aHeadPct,{STR0126,"HSP_DATINI","@!",  8,0, "IIF(nGuiaTot == 1, HS_VldDat(), .T.)",,"D",         ,"R",,"IIF(nGuiaTot == 1, GCZ->GCZ_DATATE, CTOD('  /  /  '))",,"A"}) //"Dt Inicial"
   aAdd(aHeadPct,{STR0127,"HSP_DATFIN","@!",  8,0, "IIF(nGuiaTot == 1, HS_VldDat(), .T.)",,"D",         ,"R",,"IIF(nGuiaTot == 1, IIF(EMPTY(GCY->GCY_DATALT), DDATABASE, GCY->GCY_DATALT), CTOD('  /  /  '))",,"A"}) //"Dt Final  "
   aAdd(aHeadPct,{STR0128,"HSP_CODCRM","@!",  6,0, "HS_VldCRM()",,"C","MED"    ,"R",,"GetMv('MV_CRMPADH')",,"A"}) //"CRM       "
   aAdd(aHeadPct,{STR0129,"HSP_NOMCRM","@!", 30,0,,,"C",         ,"R",,"HS_IniPadr('SRA', 11, GetMv('MV_CRMPADH'), 'RA_NOME')",,"V"}) //"Nome      "
  
   n_CodPro := aScan(aHeadPct, { | aVet | aVet[2] == "HSP_CODPRO"})
   n_DatIni := aScan(aHeadPct, { | aVet | aVet[2] == "HSP_DATINI"})
   n_DatFin := aScan(aHeadPct, { | aVet | aVet[2] == "HSP_DATFIN"})
   n_CodCrm := aScan(aHeadPct, { | aVet | aVet[2] == "HSP_CODCRM"})
   n_NomCrm := aScan(aHeadPct, { | aVet | aVet[2] == "HSP_NOMCRM"})

   //Header da Aba Intercorrencia
   aAdd(aHeadInt,{STR0179,"HSPCNTABEI","@!",  1,0,"HS_VldPct()",,"C",         ,"R","0=Nao;1=Sim","1",,"A"})  //"Conta Aberta"
   aAdd(aHeadInt,{STR0124,"HSPCODPROI","@!",  9,0, "HS_VldPct(IIF(nGuiaTot == 1, .T., .F.))",,"C","GP0001" ,"R",,,,"A"})  //"Pacote    "
   aAdd(aHeadInt,{STR0125,"HSPDESPROI","@!", 50,0,,,"C",         ,"R",,,,"V"}) //"Descricao "
   aAdd(aHeadInt,{STR0126,"HSPDATINII","@!",  8,0, "IIF(nGuiaTot == 1, HS_VldDat(), .T.)",,"D",         ,"R",,"CTOD('  /  /  ')",,"A"}) //"Dt Inicial"
   aAdd(aHeadInt,{STR0180,"HSPHORINII","99:99",  5,0, "HS_VldHora(M->HSPHORINII)",,"C",         ,"R",,,,"A"})  //"Hora Inicial"
   aAdd(aHeadInt,{STR0127,"HSPDATFINI","@!",  8,0, "IIF(nGuiaTot == 1, HS_VldDat(), .T.)",,"D",         ,"R",,"CTOD('  /  /  ')",,"A"}) //"Dt Final  "
   aAdd(aHeadInt,{STR0181,"HSPHORFINI","99:99",  5,0, "HS_VldHora(M->HSPHORFINI)",,"C",         ,"R",,,,"A"})  //"Hora Final"
   aAdd(aHeadInt,{STR0046,"HSPCODLOCI","@!",  2,0, "HS_SeekRet('GCS','M->HSPCODLOCI',1,.f.,'HSPNOMLOCI','GCS_NOMLOC',,,.T.)",,"C","GCS"    ,"R",,,,"A"})  //"Setor"
   aAdd(aHeadInt,{STR0182,"HSPNOMLOCI","@!", 30,0,,,"C",         ,"R",,,,"V"})  //"Descri็ใo"
   
   n_CntAbeI := aScan(aHeadInt, { | aVet | aVet[2] == "HSPCNTABEI"})
   n_CodProI := aScan(aHeadInt, { | aVet | aVet[2] == "HSPCODPROI"})
   n_DatIniI := aScan(aHeadInt, { | aVet | aVet[2] == "HSPDATINII"})
   n_HorIniI := aScan(aHeadInt, { | aVet | aVet[2] == "HSPHORINII"})
   n_DatFinI := aScan(aHeadInt, { | aVet | aVet[2] == "HSPDATFINI"})
   n_HorFinI := aScan(aHeadInt, { | aVet | aVet[2] == "HSPHORFINI"})
   n_CodLocI := aScan(aHeadInt, { | aVet | aVet[2] == "HSPCODLOCI"})
   
   nOpcA := 0   
   aSize := MsAdvSize(.T.)
   aObjects := {}	
  
   nNroTela := IIF(nGuiaTot == 1, 2, 1)
   If nGuiaTot == 1
    AAdd( aObjects, { 100, 045, .T., .T., .T.} )	   
    AAdd( aObjects, { 100, 055, .T., .T. })
   Else
    AAdd( aObjects, { 100, 100, .T., .T. })
   EndIf 

   aInfo  := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
   aPObjs := MsObjSize( aInfo, aObjects, .T. )
   
   aObjects := {}	
   AAdd( aObjects, { 100, 100, .T., .T. } )	
 
   aInfo := { aPObjs[nNroTela, 1], aPObjs[nNroTela, 2], aPObjs[nNroTela, 3], aPObjs[nNroTela, 4], 0, 0 }
   aPGDs := MsObjSize( aInfo, aObjects, .T. )    

   DEFINE MSDIALOG oDlgPct TITLE OemtoAnsi(STR0020) FROM  aSize[7], 000 TO aSize[6], aSize[5] OF oMainWnd // "Gera Faturamento Por Pacote"
    If nGuiaTot == 1
     @ aPObjs[1,1], aPOBjs[1,2] FOLDER oFolEnc SIZE aPObjs[1,3], aPOBjs[1,4] Pixel OF oDlgPct Prompts STR0070, STR0071 //"Dados da Guia"###"Dados do Convenio"
     oFolEnc:Align := CONTROL_ALIGN_TOP

     // Dados da Guia
     oEncGcz := MsMGet():New(cAlias,nReg,2,,,,aCpoGCZ,aPObjs[1],,,,,,oFolEnc:aDialogs[1],,,,,.T.)
     oEncGcz:oBox:Align := CONTROL_ALIGN_ALLCLIENT
  
     // Dados do Convenio
     oEncGa9 := MsMGet():New(cAlias1,nReg1,2,,,,aCpoGA9,aPObjs[1],,,,,,oFolEnc:aDialogs[2],,,,,.T.)
     oEncGA9:oBox:Align := CONTROL_ALIGN_ALLCLIENT
    EndIf
   
    @ aPObjs[nNroTela,1], aPOBjs[nNroTela,2] FOLDER oFolGet SIZE aPObjs[nNroTela,3], aPOBjs[nNroTela,4] Pixel OF oDlgPct Prompts STR0007, STR0183 //"Pacote"###"Intercorr๊ncia"
    oFolGet:Align := CONTROL_ALIGN_TOP    
    
    oPct := MsNewGetDados():New(aPGDs[1,1], aPGDs[1,2], aPGDs[1,3], aPGDs[1,4], nGDOpc,,,,,,99999,,,, oFolGet:aDialogs[1] , aHeadPct, aColsPct )
    oPct:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
    
    oInterc := MsNewGetDados():New(aPGDs[1,1], aPGDs[1,2], aPGDs[1,3], aPGDs[1,4], nGDOpc,,,,,,99999,,,, oFolGet:aDialogs[2] , aHeadInt, aColsInt )
    oInterc:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

   ACTIVATE MSDIALOG oDlgPct ON INIT EnChoiceBar(oDlgPct, {|| nOpcA := 1, IIf(FS_CpoObrP(oPct:aCols) .And. FS_CpoObrI(oInterc:aCols) .And. FS_CrmPct(oPct:aCols), oDlgPct:End(), nOpcA := 0)}, ;  
                                                          {|| nOpcA := 0, oDlgPct:End()} ) 

   If nOpcA == 0 // Opqera็ใo cancelada
	   Return(Nil)
   EndIf
    
   lRet := MsgYesNo(STR0094, STR0016) //"Confirma Gerar Contas para o Faturamento?  "###"Aten็ใo"
  EndIf
  
  If lRet 
   Begin Transaction
    If Len(oPct:aCols) > 0 
 	   Processa({|| FS_GrvPct()})
    EndIf
   End Transaction
  EndIf 
  
 Next 
  
 HS_MsgInf(IIF(!EMPTY(cMsgOK), STR0132, STR0174) + CHR(10) +; //"Faturamento nใo realizado"
           cMsgOK + IIF(!EMPTY(cMsgOK), CHR(10), "") +;
           cMsgErro, STR0016, STR0133) //"Faturamento terminado com sucesso"###"Aten็ใo###""Faturamento de pacote"

 RestArea(aAreaOld)

Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao    ณHS_HP12Fat   ณ Autor ณGilson da Silva        ณ Data ณ26/02/2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณ Grava nas tabelas GE5/GE6/GE7                           				  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno 	 ณ                                                       						  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso	     ณ HSPAHP12 		                       								                 	  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_HP12Fat(cNrSeqG)
 Local nFieldGb  	 := 0
 Local aArea     	 := GetArea()
 Local cMsgErro  	 := ""
 Local aProcessa 	 := {}
 Local nGuiaAtu  	 := 0
 Local nGuiaTot   	:= Len(__aMarkBrow)
 Local aPar								:= {}
 Local lAteSUS					:= .F. //Indica se o Modulo atende ao SUS.
 Local cGe7SeqDes		:= ""
 
 /* Valida ATENDIMENTO SUS*/
 If (lAteSUS := (GetMV("MV_ATESUS", , "N") == "S"))
 	aPar 				:= {{"MV_PCONSUS",},{"MV_PSUSBPA",},{"MV_PSUSPAC",},{"MV_PSUSAIH",}}
 	If !HS_VMVSUS(@aPar)
 		Return()
 	EndIf
 EndIf
                           
 If cNrSeqG == Nil
 
  If ! MsgYesNo(STR0094, STR0016) //"Confirma Gerar Contas para o Faturamento?  "###"Aten็ใo"
  	Return(nil)
  EndIf
  
  ProcRegua(nGuiaTot * 3)
  
 EndIf 
 
 For nGuiaAtu := 1 To IIf(cNrSeqG == Nil, nGuiaTot, 1)
              
  If Alias() <> "GCZ"
   DBSelectArea("GCZ")          
  EndIf
  
  If IndexOrd() <> 1 
   DBSetOrder(1)
  EndIf
   
  DBSeek(xFilial("GCZ") + IIf(cNrSeqG == Nil, __aMarkBrow[nGuiaAtu][1], cNrSeqG))
 
 	If GCZ->GCZ_CANCEL == "1"
 	 cMsgErro += STR0014 + " " + GCZ->GCZ_NRSEQG + " " + STR0092 + chr(10) //"NRSEQG - "###" estแ cancelada e nใo pode ser utilizada"
 	ElseIf cLocCont <> "0" .And. GCZ->GCZ_STATUS == "0"
 		cMsgErro += STR0014 + " " + GCZ->GCZ_NRSEQG + " " + STR0100 + Chr(10) //"NRSEQG - "###" encontra-se no Controle de Localizacao de Contas, Verifique!!!"
 	ElseIf GCZ->GCZ_STATUS == "2"
 		cMsgErro += STR0014 + " " + GCZ->GCZ_NRSEQG + " " + STR0015 + chr(10) //"NRSEQG - "###" ja foi faturada, nao sera possivel fatura-la"
 	ElseIf GCZ->GCZ_STATUS == "3"
 		cMsgErro += STR0014 + " " + GCZ->GCZ_NRSEQG + " " + STR0107 + chr(10) //"NRSEQG - "###"nใo pode ser alterada por jแ estar atrelada a um lote"
 	ElseIf GCZ->GCZ_STATUS >= "4"
 		cMsgErro += STR0014 + " " + GCZ->GCZ_NRSEQG + " " + STR0167 + chr(10) //"NRSEQG - " //"ja tem fatura gerada"
 	Else                                                    
 		             
 	 aProcessa := HS_P12SEL("P") //Verifica se existe alguma despesa de Mat/Med - Tax/Dia - Procedto zerada referente a esta Guia.
 		
 	 Begin Transaction
 
   	If aProcessa[1] .And. aProcessa[2] .And. aProcessa[3]

   		// Gerando Registros no Arquivo de Faturamento (Mat/Med)
   		IncProc(STR0030 + " - " + GCZ->GCZ_NRSEQG) // "Transferindo Mat/Med, Guia"
   		
   		DbSelectArea("GD5")
   		DBSetOrder(2)
   		DbSeek(xFilial("GD5") + GCZ->GCZ_NRSEQG)
          
   		While !eof() .and. GD5->GD5_FILIAL + GD5->GD5_NRSEQG == xFilial("GD5") + GCZ->GCZ_NRSEQG
   				
   			DbSelectArea("GE5")
  	 		M->GE5_SEQDES := HS_VSxeNum("GE5", "M->GE5_SEQDES", 1)
  	 		
  	 		RecLock("GE5",.T.)
  			 	For nFieldGb := 1 To GD5->(FCount())
  			 		If !(GD5->(FieldName(nFieldGb)) $ "GD5_FILIAL/GD5_SEQDES/GD5_LOGARQ") .And. Type("GE5->GE5" + SubStr(GD5->(FieldName(nFieldGb)), 4)) # "U"
  			 			&("GE5->GE5" + SubStr(GD5->(FieldName(nFieldGb)), 4)) := GD5->(&(FieldName(nFieldGb)))
  			 		EndIf
  			 	Next
  				
  			 	GE5->GE5_FILIAL := xFilial("GE5")
  			 	GE5->GE5_SEQDES := M->GE5_SEQDES
  			 	GE5->GE5_LOGARQ := HS_LogArq()
  			 MsUnlock()                     
  			
  			 DbSelectArea("GD5")

  			 RecLock("GD5", .F.)
  			  GD5->GD5_SEQGE5 := M->GE5_SEQDES
  			 MsUnLock()  			
  		
 		 	 DbSkip()
 		  Enddo
 			
 		  // Gerando Registros no Arquivo de Faturamento (Taxas/Diarias)
 		  IncProc(STR0031 + " - " + GCZ->GCZ_NRSEQG) //"Transferindo Taxas / Diarias, Guia"
 		  
 		  DbSelectArea("GD6")
 		  DBSetOrder(2)
 		  DbSeek(xFilial("GD6") + GCZ->GCZ_NRSEQG)
 	   
 		  While !eof() .and. GD6->GD6_FILIAL + GD6->GD6_NRSEQG == xFilial("GD6") + GCZ->GCZ_NRSEQG
 		   		 	 	
 		  	DbSelectArea("GE6")                                   
 		  	M->GE6_SEQDES := HS_VSxeNum("GE6", "M->GE6_SEQDES", 1)
 		  	
 		  	RecLock("GE6",.T.)
 		  	 For nFieldGb := 1 To GD6->(FCount())
 		  	 	If !(GD6->(FieldName(nFieldGb)) $ "GD6_FILIAL/GD6_SEQDES/GD6_LOGARQ") .And. Type("GE6->GE6" + SubStr(GD6->(FieldName(nFieldGb)), 4)) # "U"
 		  	 		&("GE6->GE6" + SubStr(GD6->(FieldName(nFieldGb)), 4)) := GD6->(&(FieldName(nFieldGb)))
 		  	 	EndIf
 		  	 Next
 		  	 
 		  	 GE6->GE6_FILIAL := xFilial("GE6")
 		  	 GE6->GE6_SEQDES := M->GE6_SEQDES
 		  	 GE6->GE6_LOGARQ := HS_LogArq()
 		 	 MsUnlock()     
 		 	 
 		 	 DbSelectArea("GD6")

  	 		RecLock("GD6", .F.)
  	 		 GD6->GD6_SEQGE6 := M->GE6_SEQDES
  	 		MsUnLock()  			
 		 		 
 		 	 DbSkip()
 		  Enddo
 		 	
 		  // Gerando Registros no Arquivo de Faturamento (Procedimento/Honorarios)
 		  IncProc(STR0032 + " - " + GCZ->GCZ_NRSEQG) //"Transferindo Procedimentos, Guia"
 		  
 		  DbSelectArea("GD7")
 		  DBSetOrder(2)
 		  DbSeek(xFilial("GD7") + GCZ->GCZ_NRSEQG)
 		  
 		  While !eof() .and. GD7->GD7_FILIAL + GD7->GD7_NRSEQG == xFilial("GD7") + GCZ->GCZ_NRSEQG
 		  	
 		 	 cGe7SeqDes := HS_VSxeNum("GE7", "M->GE7_SEQDES", 1)
 		 	 
 		 	 DbSelectArea("GD7")
  	 		RecLock("GD7", .F.)
  	 		 GD7->GD7_SEQGE7 := cGe7SeqDes
  	 		 /* Grava os Relacionamentos UNICOS */
  	 		 FS_GravREL(lAteSUS, "GD7", GD7->GD7_CODDES, aPar) // Par(..., Procedimento)
  	 		MsUnLock()  			

 		  	DbSelectArea("GE7")
 		  	M->GE7_SEQDES := cGe7SeqDes
 		  	
 		  	RecLock("GE7",.T.)
 		 	  For nFieldGb := 1 To GD7->(FCount())
 		 	  	If !(GD7->(FieldName(nFieldGb)) $ "GD7_FILIAL/GD7_SEQDES/GD7_LOGARQ") .And. Type("GE7->GE7" + SubStr(GD7->(FieldName(nFieldGb)), 4)) # "U"
 		 	  		&("GE7->GE7" + SubStr(GD7->(FieldName(nFieldGb)), 4)) := GD7->(&(FieldName(nFieldGb)))
 		 	  	EndIf
 		 	  Next                          
 		 	  
 		 		 GE7->GE7_FILIAL := xFilial("GE7")
 		 	  GE7->GE7_SEQDES := M->GE7_SEQDES
 		 	  GE7->GE7_CODCON := GCZ->GCZ_CODCON
 		 	  GE7->GE7_CODPRE := HS_RPreMed(GE7->GE7_CODCRM, GE7->GE7_CODLOC)
 		 	  GE7->GE7_LOGARQ := HS_LogArq()
 		 	 MsUnlock()                
 		 		
 		 		DbSelectArea("GD7") 
 		 	 DbSkip()
 		  Enddo
 		 	
 		  DbSelectArea("GCZ")
		  	RecLock("GCZ",.F.)
		   	GCZ->GCZ_STATUS := "2"
		   	GCZ->GCZ_DATSTA := dDataBase
     	GCZ->GCZ_DTGERA := DDATABASE
     	GCZ->GCZ_HRGERA := TIME()
     	GCZ->GCZ_USGERA := SUBS(cUsuario,7,15)
		  	MsUnlock()
 	  Else
 	  	cMsgErro += STR0014 + ' ' + GCZ->GCZ_NRSEQG + chr(10)//"NRSEQG - "
 	  	
 	  	If !aProcessa[1]
    		cMsgErro += STR0113 + chr(10)//"Guia Nใo Faturada, existem despesas de Mat/Med Com o Valor Zerado"
    	EndIf	          
    	
 	  	If !aProcessa[2]
    		cMsgErro += STR0114 + chr(10)//"Guia Nใo Faturada, existe despesa de Tax/Dia Com o Valor Zerado"
    	EndIf	          
    	
    	If !aProcessa[3]
    		cMsgErro += STR0115 + chr(10)//"Guia Nใo Faturada, existe despesa de Procedto Com o Valor Zerado"  
    	EndIf 	 	
 	  EndIf
 		 
 	 End Transaction
 	
 	EndIf

 Next
 
 // O Processamento abaixo sera executado apenas quando for a rotina 'Gerar' //
 If cNrSeqG == Nil
 	If !Empty(cMsgErro)
 		HS_MsgInf(cMsgErro, STR0016, STR0063) //"Gera Faturamento"
 	EndIf
 EndIf

 RestArea(aArea)
Return(cMsgErro)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao    ณHS_EXCFAT ณ Autor ณGilson da Silva        ณ Data ณ26/02/2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณ Exclui das tabelas GE5/GE6/GE7                      		     ณฑฑ
ฑฑณAlteracoesณ Daniel Peixoto   Excluir tabelas GG5/GG6/GG7 qdo pacote	   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpA01 - Vetor com as Guias que serao Excluidas            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno 	 ณ                                              												  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso   		 ณ HSPAHP12          				                                  	  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_EXCFAT()
 Local aArea := GetArea()  
 Local cMsgErro := "" 
 Local nGuiaAtu := 0
 Local nGuiaTot := Len(__aMarkBrow)
 
 If ! MsgYesNo(STR0095, STR0016) //"Confirma a Exclusao das Contas do Faturamento?  "###"Aten็ใo"
 	Return(nil)
 EndIf
 
 ProcRegua(nGuiaTot * 3)
 
 For nGuiaAtu := 1 To nGuiaTot
                     
  If Alias() <> "GCZ" 
   DbSelectArea("GCZ")
  EndIf
  
  If IndexOrd() <> 1 
   DbSetOrder(1)
  EndIf
   
  DbSeek(xFilial("GCZ") + __aMarkBrow[nGuiaAtu][1])
  
  If GCZ->GCZ_CANCEL == "1"
 	 cMsgErro += STR0014 + " " + GCZ->GCZ_NRSEQG + " " + STR0092 + chr(10) //"NRSEQG - "###" estแ cancelada e nใo pode ser utilizada"
 	ElseIf GCZ->GCZ_STATUS == '3'
   cMsgErro += STR0014 + ' ' + GCZ->GCZ_NRSEQG + ' ' + STR0107 + chr(10)//"NRSEQG - "###"nใo pode ser alterada por jแ estar atrelada a um lote"
  ElseIf GCZ->GCZ_STATUS <> "2" 
   cMsgErro += STR0014 + ' ' + GCZ->GCZ_NRSEQG + ' ' + STR0097  + chr(10)//"NRSEQG - "###" nao encontra-se no Faturamento, nao sera possivel exclui-la"
  ElseIf HS_RCfgCP(GCZ->GCZ_CODCON, GCZ->GCZ_CODPLA, "_TIPCON") == "1" .And. !Empty(GCZ->GCZ_NUMORC)
 		cMsgErro += STR0014 + " " + GCZ->GCZ_NRSEQG + " " + STR0168 + Chr(10) //"NRSEQG - " //"Para que seja possํvel a exclusใo de um faturamento particular, al้m da exclusใo da NF pelo Controle de Caixa, sใo necessแrias tamb้m a exclusใo do or็amento e do pedido. "
 	Else
   // Apagando Registros no Arquivo de Faturamento (Procedimento/Honorarios) e suas respectivas despesas G5 e G6 quando e um Pacote
	  IncProc(STR0035 + " - " + GCZ->GCZ_NRSEQG) // "Excluindo Procedimentos, Guia"
	                                            
	  Begin Transaction
	  
	   //Limpa as despesas que nao sao de Pacotes
	   FS_ExluiDes(GCZ->GCZ_NRSEQG)
	   FS_ExluiPct(GCZ->GCZ_NRSEQG)
	   
    //Atualiza Status e Data do Status Na Tabela de Guias
	   DbSelectArea("GCZ")
    RecLock("GCZ",.F.)
    	GCZ->GCZ_STATUS := "1"
	   	GCZ->GCZ_DATSTA := dDataBase
    	GCZ->GCZ_DTGERA := CToD(" ")
    	GCZ->GCZ_HRGERA := Space(Len(GCZ->GCZ_HRGERA))
    	GCZ->GCZ_USGERA := Space(Len(GCZ->GCZ_USGERA))
	   MsUnlock()
	   
	  End Transaction 
  
  EndIf
 
 Next 
  
 If !Empty(cMsgErro)
  HS_MsgInf(cMsgErro, STR0016, STR0130) //"Exclui Faturamento"
 Else                                                                         
  HS_MMarkB(@__aMarkBrow, cFilP12, .T.) // Desmarca Guias
 EndIf 

 RestArea(aArea)
Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao    ณFS_GerPar ณ Autor ณGilson da Silva        ณ Data ณ03/03/2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณ Grava nas tabelas GE5/GE6/GE7   Faturamento Parcial    		  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ Nenhum                                              					  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno 	 ณ                                            														  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso	   	 ณ HSPAHP12	                                               	  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_GerPar()
 Local aArea := GetArea(), nFieldGb := 0, nCont := 0, nFaturadas := 0, cNRSeqG := ""
 Local aGD5SeqDes := {}, aGD6SeqDes := {}, aGD7SeqDes := {}, aProcessa := {}, cMsgErro := ""
 Local aPar := {}
 Local lAteSUS					:= .F. //Indica se o Modulo atende ao SUS.
 Local cGe7SeqDes		:= ""
 
 /* Valida ATENDIMENTO SUS*/
 If (lAteSUS := (GetMV("MV_ATESUS", , "N") == "S"))
 	aPar 				:= {{"MV_PCONSUS",},{"MV_PSUSBPA",},{"MV_PSUSPAC",},{"MV_PSUSAIH",}}
 	If !HS_VMVSUS(@aPar)
 		Return()
 	EndIf
 EndIf
 
 //Posiciona GBJ
 GBJ->(dbSetOrder(1))
 GBJ->(dbSeek(xFilial("GBJ") + GCZ->GCZ_CODCRM))

 //POSICIONA TABELA DE CONVENIOS
 GA9->(DBSetOrder(1))
 GA9->(DbSeek(xFilial("GA9")+GCZ->GCZ_CODCON))
 
 aProcessa := HS_P12SEL("P")//Verifica se existe alguma despesa de Mat/Med - Tax/Dia - Procedto zerada referente a esta Guia.
 
 If aProcessa[1] .And. aProcessa[2] .And. aProcessa[3]
 	// Gerando Registros no Arquivo de Faturamento (Mat/Med)
 	DbSelectArea("GD5")
 	DBSetOrder(2)
 	DbSeek(xFilial("GD5") + GCZ->GCZ_NRSEQG)
 	While !eof() .and. GD5->GD5_FILIAL + GD5->GD5_NRSEQG == xFilial("GD5") + GCZ->GCZ_NRSEQG
 		
 		IncProc(STR0030 + " - " + GCZ->GCZ_NRSEQG)  //"Transferindo Mat/Med, Guia"
 		
 		If HS_RCfgCP(GCZ->GCZ_CODCON, GCZ->GCZ_CODPLA, "_TIPCON") == '1' .And. GD5->GD5_FATPAR == '0'
	 		DbSkip()
	 		Loop
	 	EndIf
		
		 If GD5->GD5_DATDES > dDtLimite  //Criar Vetor Com o Nr Seq. da Despesa
			 AADD(aGD5SeqDes,GD5->GD5_SEQDES)
			 DbSkip()
			 Loop
		 EndIf
		
		 DbSelectArea("GE5")
		 M->GE5_SEQDES := HS_VSxeNum("GE5", "M->GE5_SEQDES", 1)
		 
		 RecLock("GE5",.T.)
		  For nFieldGb := 1 To GD5->(FCount())
			  If !(GD5->(FieldName(nFieldGb)) $ "GD5_FILIAL/GD5_SEQDES/GD5_LOGARQ") .And. Type("GE5->GE5" + SubStr(GD5->(FieldName(nFieldGb)), 4)) # "U"
				  &("GE5->GE5" + SubStr(GD5->(FieldName(nFieldGb)), 4)) := GD5->(&(FieldName(nFieldGb)))
			  EndIf
		  Next
		  
		  GE5->GE5_FILIAL := xFilial("GE5") 
		  GE5->GE5_SEQDES := M->GE5_SEQDES
		  GE5->GE5_LOGARQ := HS_LogArq()
		 MsUnlock()                  
		 
		 DbSelectArea("GD5")
			RecLock("GD5", .F.)
			 GD5->GD5_SEQGE5 := M->GE5_SEQDES
			MsUnLock()  			
		 
		 DbSelectArea("GD5")
		 DBSetOrder(2)
		 
		 nFaturadas ++
		 DbSkip()
	 End
	
	 // Gerando Registros no Arquivo de Faturamento (Taxas/Diarias)
	 DbSelectArea("GD6")
	 DBSetOrder(2)
	 DbSeek(xFilial("GD6") + GCZ->GCZ_NRSEQG)
	 While !eof() .and. GD6->GD6_FILIAL + GD6->GD6_NRSEQG == xFilial("GD6") + GCZ->GCZ_NRSEQG
		
		 IncProc(STR0031 + " - " + GCZ->GCZ_NRSEQG) //"Transferindo Taxas / Diarias, Guia"
		
		 If HS_RCfgCP(GCZ->GCZ_CODCON, GCZ->GCZ_CODPLA, "_TIPCON") == '1' .And. GD6->GD6_FATPAR == '0'
			 DbSkip()
			 Loop
		 EndIf
		
		 If GD6->GD6_DATDES > dDtLimite  //Criar Vetor Com o Nr Seq. da Despesa.
		 	AADD(aGD6SeqDes,GD6->GD6_SEQDES)
		 	DbSkip()
		 	Loop
		 EndIf
		
		 DbSelectArea("GE6")                
		 M->GE6_SEQDES := HS_VSxeNum("GE6", "M->GE6_SEQDES", 1)
		 
		 RecLock("GE6",.T.)
		  For nFieldGb := 1 To GD6->(FCount())
			  If !(GD6->(FieldName(nFieldGb)) $ "GD6_FILIAL/GD6_SEQDES/GD6_LOGARQ") .And. Type("GE6->GE6" + SubStr(GD6->(FieldName(nFieldGb)), 4)) # "U"
			  	&("GE6->GE6" + SubStr(GD6->(FieldName(nFieldGb)), 4)) := GD6->(&(FieldName(nFieldGb)))
			  EndIf
		  Next
		  
		  GE6->GE6_FILIAL := xFilial("GE6")
		  GE6->GE6_SEQDES := M->GE6_SEQDES
		  GE6->GE6_LOGARQ := HS_LogArq()
		 MsUnlock()
		 
		 DbSelectArea("GD6")
			RecLock("GD6", .F.)
			 GD6->GD6_SEQGE6 := M->GE6_SEQDES
			MsUnLock()  			
			
		 DbSelectArea("GD6")
		 DBSetOrder(2)
		 
		 nFaturadas ++
		 DbSkip()
	 End
	
	 // Gerando Registros no Arquivo de Faturamento (Procedimento/Honorarios)
	 DbSelectArea("GD7")
	 DBSetOrder(2)
	 DbSeek(xFilial("GD7") + GCZ->GCZ_NRSEQG)
	 While !eof() .and. GD7->GD7_FILIAL + GD7->GD7_NRSEQG == xFilial("GD7") + GCZ->GCZ_NRSEQG
		
		 IncProc(STR0032 + " - " + GCZ->GCZ_NRSEQG) //"Transferindo Procedimentos, Guia"
		
		 If HS_RCfgCP(GCZ->GCZ_CODCON, GCZ->GCZ_CODPLA, "_TIPCON") == '1' .And. GD7->GD7_FATPAR == '0'
		 	DbSkip()
		 	Loop
		 EndIf
				
		 If GD7->GD7_DATDES > dDtLimite  //Criar Vetor Com o Nr Seq. da Despesa.
		 	AADD(aGD7SeqDes,GD7->GD7_SEQDES)
		 	DbSkip()
		 	Loop
		 EndIf
   
			cGe7SeqDes := HS_VSxeNum("GE7", "M->GE7_SEQDES", 1)

		 DbSelectArea("GD7")
			RecLock("GD7", .F.)
			 GD7->GD7_SEQGE7 := cGe7SeqDes
			 /* Grava os Relacionamentos UNICOS */
			 FS_GravREL(lAteSUS, "GD7", GD7->GD7_CODDES, aPar) // Par(..., Procedimento)
			MsUnLock()  			
		
		 DbSelectArea("GE7")
		 M->GE7_SEQDES := cGe7SeqDes
		 
		 RecLock("GE7",.T.)
		  For nFieldGb := 1 To GD7->(FCount())
			  If !(GD7->(FieldName(nFieldGb)) $ "GD7_FILIAL/GE7_SEQDES/GD7_LOGARQ") .And. Type("GE7->GE7" + SubStr(GD7->(FieldName(nFieldGb)), 4)) # "U"
			  	&("GE7->GE7" + SubStr(GD7->(FieldName(nFieldGb)), 4)) := GD7->(&(FieldName(nFieldGb)))
			  EndIf
		  Next
		  
		  GE7->GE7_FILIAL := xFilial("GE7")
		  GE7->GE7_CODCON := GCZ->GCZ_CODCON
		  GE7->GE7_CODPRE := HS_RPreMed(GE7->GE7_CODCRM, GE7->GE7_CODLOC)
		  GE7->GE7_SEQDES := M->GE7_SEQDES
		  GE7->GE7_LOGARQ := HS_LogArq()
		 MsUnlock()
			
		 DbSelectArea("GD7")
		 DBSetOrder(2)
		 
		 nFaturadas ++
		 DbSkip()
	 End
	
	 If nFaturadas > 0
	 	RecLock("GCZ", .F.)    //ATUALIZA STATUS E DATA DO STATUS NA GUIA QUE ESTA SENDO FATURADA
	  	GCZ->GCZ_STATUS := "2"
	  	GCZ->GCZ_DATSTA := dDataBase
    GCZ->GCZ_DCPARF := dDtLimite //GCZ->GCZ_DATSTA
   MsUnlock()
		
		 cNRSeqG := FS_GERGUIA()
		 
		 DbSelectArea("GD5")
		 DBSetOrder(1)
		 For nCont := 1  To Len(aGD5SeqDes)
			 If DbSeek(xFilial("GD5") + aGD5SeqDes[nCont])
			 	RecLock("GD5",.F.)   // Regrava o Nr da Nova Guia para as Despesas com a Data Limite Superior a Informada.
			  	GD5->GD5_NRSEQG := cNRSEQG
			 	MsUnlock()
			 EndIf
		
		 Next
		
		 DbSelectArea("GD6")
		 DBSetOrder(1)
		 For nCont := 1  To Len(aGD6SeqDes)
		 	If DbSeek(xFilial("GD6") + aGD6SeqDes[nCont])
		 		RecLock("GD6",.F.)   // Regrava o Nr da Nova Guia para as Despesas com a Data Limite Superior a Informada.
		 	 	GD6->GD6_NRSEQG := cNRSEQG
		 		MsUnlock()
		 	EndIf
		 Next
		
		 DbSelectArea("GD7")
		 DBSetOrder(1)
		 For nCont := 1  To Len(aGD7SeqDes)
		 	If DbSeek(xFilial("GD7") + aGD7SeqDes[nCont])
		 		RecLock("GD7",.F.)   // Regrava o Nr da Nova Guia para as Despesas com a Data Limite Superior a Informada.
		  		GD7->GD7_NRSEQG := cNRSEQG
			 	MsUnlock()
			 EndIf
		 Next
	 Else
	 	MsgAlert(STR0093) //"Nao encontrou Despesa para Faturar"
	 EndIf
 Else
 	cMsgErro += STR0014 + ' ' + GCZ->GCZ_NRSEQG + chr(10)//"NRSEQG - "###"  NRGUIA - "
 	If !aProcessa[1]
 		cMsgErro += STR0113  + chr(10)//"Guia Nใo Faturada, existem despesas de Mat/Med Com o Valor Zerado"
 	EndIf	          
 	
 	If !aProcessa[2]
		 cMsgErro += STR0114  + chr(10)//"Guia Nใo Faturada, existe despesa de Tax/Dia Com o Valor Zerado"
	 EndIf	          
	 
	 If !aProcessa[3]
	 	cMsgErro += STR0115  + chr(10)//"Guia Nใo Faturada, existe despesa de Procedto Com o Valor Zerado"  
	 EndIf	          
	 
	 HS_MsgInf(cMsgErro, STR0016, STR0131) //"Faturamento Parcial"
 EndIf
 
 RestArea(aArea)
Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao    ณFS_GERGUIAณ Autor ณGilson da Silva        ณ Data ณ03/03/2005     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณ Gera Nova Guia para as Despesas que nao foi Gerado Faturamento  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ NENHUM	                   						                     				       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno 	 ณ NIL		                                           									       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso 	    ณ HSPAHP12                                  													 				    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_GERGUIA()
 Local aArea   := GetArea()
 
 RegToMemory("GCZ", .F.)
 
 M->GCZ_NRSEQG := HS_VSxeNum("GCZ", "M->GCZ_NRSEQG", 1)                 

 If GCZ->GCZ_CANCEL == "1"
 	MsgStop(STR0014 + '  ' + GCZ->GCZ_NRSEQG + STR0108 + GCZ->GCZ_NRGUIA + '  ' + STR0092,STR0016) //"NRSEQG - "###"  NRGUIA - "###" estแ cancelada e nใo pode ser utilizada"###"Aten็ใo"
 	Return(nil)
 EndIf

 DbSelectArea("GCZ")
 RecLock("GCZ", .T.)
  HS_GrvCpo("GCZ")
  GCZ->GCZ_NRSEQG := M->GCZ_NRSEQG
  GCZ->GCZ_CTAPAR := GCZ->GCZ_CTAPAR + 1
  GCZ->GCZ_DCPARI := IIF(M->GCZ_DCPARF == dDataBase, M->GCZ_DCPARF, M->GCZ_DCPARF + 1)
  GCZ->GCZ_STATUS := "0"
  GCZ->GCZ_DATSTA := dDataBase
  GCZ->GCZ_LOGARQ := HS_LOGARQ()
 MsUnLock()
  
 RestArea(aArea)
Return(M->GCZ_NRSEQG)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao    ณ FS_FILTROณ Autor ณGilson da Silva        ณ Data ณ25/02/2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณ Monta o Filtro para a Tabela GCZ  			               					  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ EXPC1 = Filtro                                  									  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno 	 ณ Filtro                                       												  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso	     ณ HSPAHP12 				                                           	  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_Filtro()

 cFilP12 := ""
 cFilP12 := "GCZ_FILIAL = '" + xFilial("GCZ") + "' AND D_E_L_E_T_ <> '*'"
 cFilP12 := cFilP12 + " And GCZ_CODCON = '" + cCodConv + "'"

 If !Empty(cPlaIni)
 	cFilP12 := cFilP12 + " And GCZ_CODPLA >= '" + cPlaIni + "'"
 EndIf
 
 If !Empty(cPlaFin)
 	cFilP12 := cFilP12 + " And GCZ_CODPLA <= '" + cPlaFin + "'"
 EndIf
 
 If !Empty(cGuiaIni)
 	cFilP12 := cFilP12 + " And GCZ_NRGUIA >= '" + cGuiaIni + "'"
 EndIf                                                        
                                                              
 If !Empty(cGuiaFin)
 	cFilP12 := cFilP12 + " And GCZ_NRGUIA <= '" + cGuiaFin + "'"
 EndIf                                                        

 If !Empty(cGuiaSeqI)
 	cFilP12 := cFilP12 + " And GCZ_NRSEQG >= '" + cGuiaSeqI + "'"
 EndIf                                                        
                                                              
 If !Empty(cGuiaSeqF)
 	cFilP12 := cFilP12 + " And GCZ_NRSEQG <= '" + cGuiaSeqF + "'"
 EndIf                                                        
 
 If !Empty(nTpGuia)
 	cFilP12 := cFilP12 + " And GCZ_CODTPG = '" + nTpGuia + "'"
 EndIf         
 
 cFilP12 += " And GCZ_CANCEL <> '1'"
 
 If !EMpty(dDtAteIni)
  cFilP12 += " AND GCZ_DATATE >= '" + Dtos(dDtAteIni) + "'"
 EndIf 
 
 If !EMpty(dDtAteFin)
  cFilP12 += " AND GCZ_DATATE <= '" + Dtos(dDtAteFin) + "'"
 EndIf 
 
 If !Empty(cCodLoc)
 	cFilP12 += " AND GCZ_LOCATE = '" + cCodLoc + "'"
 EndIf
 
 If  nTpAtend == 1 // Hospitalar, nao respeita o Controle de Localizacao de Contas, visualiza todas as guias com status 0, 1, 2 e 3.
  cFilP12 += " AND GCZ_ATENDI = '0'" + IIf(nStatus <> 3, " And GCZ_STATUS IN " + IIf(nStatus == 1, "('0', '1', '2', '3')", "('4', '5', '6', '7')"), "")
 ElseIf nTpAtend == 2 // Ambulatorio/Pre Atendimento
  If cLocCont <> "0" //Ambulatorio/Pre Atendimento com Controle de Localizacao de Contas, visualiza somente as guias com status 1 e 2. 
  	cFilP12 += " AND GCZ_ATENDI IN ('1', '2')" + IIf(nStatus <> 3, " And GCZ_STATUS IN " + IIf(nStatus == 1, "('1', '2', '3')", "('4', '5', '6', '7')"), " And GCZ_STATUS <> '0'")
  Else //Nao Tem Controle de Localizacao de Contas qdo Ambulatorial ou Pre Atendimento, visualiza todas as guias com status 0, 1 e 2.
 	 cFilP12 += " AND GCZ_ATENDI IN ('1', '2')" + IIf(nStatus <> 3, " And GCZ_STATUS IN " + IIf(nStatus == 1, "('0', '1', '2', '3')", "('4', '5', '6', '7')"), "")
 	EndIf 
 ElseIf nTpAtend == 3 // Ambos, Hospitalar e Ambulatorial.
  If cLocCont <> "0" //Tem Controle de Localizacao de Contas, visualiza somente as guias com status 1 e 2. 
  	cFilP12 += " AND ((GCZ_ATENDI = '0'" + IIf(nStatus <> 3, " And GCZ_STATUS IN " + IIf(nStatus == 1, "('0', '1', '2', '3')", "('4', '5', '6', '7')"), "") + ")" + ;
  	           " OR (GCZ_ATENDI <> '0'" + IIf(nStatus <> 3, " And GCZ_STATUS IN " + IIf(nStatus == 1, "('1', '2', '3')", "('4', '5', '6', '7')"), " And GCZ_STATUS <> '0'") + "))"
  Else //Nao Tem Controle de Localizacao de Contas, visualiza todas as guias com status 0, 1 e 2.
 	 cFilP12 += IIf(nStatus <> 3, " And GCZ_STATUS IN " + IIf(nStatus == 1, "('0', '1', '2', '3')", "('4', '5', '6', '7')"), "")
 	EndIf	
 EndIf
                         
 __cFilLote  := "GAT->GAT_NRFATU == '" + Space(Len(GAT->GAT_NRFATU)) + "' .AND. GAT->GAT_CODCON == '" + cCodConv + "'"
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao	   ณFS_GrvPct ณ Autor ณDaniel Peixoto         ณ Data ณ25/01/2006ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณ Grava nas tabelas GE5/GE6/GE7                          		  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno 	 ณ                                                     					  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso	     ณ HSPAHP12                       											              	  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_GrvPct()
 Local nCont := 0, nItens := 0
 Local aProcessa   := {}, aArea := GetArea()
 Local aIntCAb     := {}, aInterc := {}, aIntercPct := {}
 Local nContTab    := 0, nContInt := 0, nContDia := 0
 Local aDespGD     := {{"GD5", "GD5->GD5", "GE5", "0/1"}, {"GD6", "GD6->GD6", "GE6", "2"}, {"GD7", "GD7->GD7", "GE7", "3"}}
 Local nQtdDia     := 0, nQtdDiaInt  := 0

 Private aDespGD5  := {}, aDespGD6 := {}, aDespGD7 := {}
 Private cSeqPct   := 0
 Private nDiasPerm := 0
 
 //grava na Conta Aberta(GE) as despesas fora do intervalo passado no pacotes
 aIntCAb := FS_RIntCAb()  
 For nContInt := 1 To LEN(aIntCAb)
  For nContTab := 1 To 3
   For nContDia := 0 to aIntCAb[nContInt, 2] - aIntCAb[nContInt, 1]
    DbSelectArea(aDespGD[nContTab, 1])
    DBSetOrder(2) //2/NRSEQG + DATDES
    If DbSeek(xFilial(aDespGD[nContTab, 1]) + GCZ->GCZ_NRSEQG + DTOS(aIntCAb[nContInt, 1] + nContDia))
     While !EOF() .And. &(aDespGD[nContTab, 2] + "_FILIAL") == xFilial(aDespGD[nContTab, 1]) .And. &(aDespGD[nContTab, 2] + "_NRSEQG") == GCZ->GCZ_NRSEQG ;
           .And. &(aDespGD[nContTab, 2] + "_DATDES") == aIntCAb[nContInt, 1] + nContDia
      FS_GrvGEGG("","GE", aDespGD[nContTab, 1], aDespGD[nContTab, 3], aDespGD[nContTab, 4], {0,&(aDespGD[nContTab, 2] + "_QTDDES")})//grava o Procedimento
      DBSkip()            
     EndDo  
    EndIf  
   Next
  Next 
 Next 
 
 For nItens := 1 to LEN(oPct:aCols)

  cCodPro := oPct:aCols[nItens, n_CodPro]
  cCodCrm := IIF(!EMPTY(oPct:aCols[nItens, n_CodCrm]), oPct:aCols[nItens, n_CodCrm], GCY->GCY_CODCRM)
  dDatIni := oPct:aCols[nItens, n_DatIni]
  dDatFin := oPct:aCols[nItens, n_DatFin]
  
  If EMPTY(cCodPro)
   Loop
  EndIf
   
  If dDatIni > GCY->GCY_DATALT .Or. dDatFin < GCY->GCY_DATATE //Periodo do pacote fora do intervalo do atendimento do paciente
		 Loop
		EndIf

		//Posiciona GA7 do Pacote
  DbSelectArea("GA7")
	 DbSetOrder(1)
  DbSeek(xFilial("GA7") + cCodPro)
  
  dDatIni := IIF(dDatini < GCY->GCY_DATATE, GCY->GCY_DATATE, dDatIni)
  dDatFin := IIF(dDatFin > GCY->GCY_DATALT, GCY->GCY_DATALT, dDatFin)
  
	 //Grava em Conta Aberta as despesas dos intervalos de intercorrencia(campo Conta Aberta = SIM)
  aInterc := FS_RInterc(cCodPro, "1")  
  For nContInt := 1 To LEN(aInterc)
   For nContTab := 1 To 3
    For nContDia := 0 to aInterc[nContInt, 4] - aInterc[nContInt, 2]
     DbSelectArea(aDespGD[nContTab, 1])
     DBSetOrder(2) //2/NRSEQG + DATDES
     If DbSeek(xFilial(aDespGD[nContTab, 1]) + GCZ->GCZ_NRSEQG + DTOS(aInterc[nContInt, 2] + nContDia))
      While !EOF() .And. &(aDespGD[nContTab, 2] + "_FILIAL") == xFilial(aDespGD[nContTab, 1]) .And. &(aDespGD[nContTab, 2] + "_NRSEQG") == GCZ->GCZ_NRSEQG ;
            .And. &(aDespGD[nContTab, 2] + "_DATDES") == aInterc[nContInt, 2] + nContDia
       If IIF(nContDia == 0, &(aDespGD[nContTab, 2] + "_HORDES") >= aInterc[nContInt, 3], .T.) ; 
          .And. IIF(nContDia == aInterc[nContInt, 4] - aInterc[nContInt, 2], &(aDespGD[nContTab, 2] + "_HORDES") <= aInterc[nContInt, 5], .T.) ;
          .And. &(aDespGD[nContTab, 2] + "_CODLOC") == aInterc[nContInt, 6]
        FS_GrvGEGG(aInterc[nContInt, 1], "GE", aDespGD[nContTab, 1], aDespGD[nContTab, 3], aDespGD[nContTab, 4], {0,&(aDespGD[nContTab, 2] + "_QTDDES")})//grava o Procedimento
       EndIf 
       DBSkip()            
      EndDo  
     EndIf  
    Next
   Next 
  Next 
  
  //Tratamento do pacote nas despesas dos intervalos de intercorrencia onde o campo Conta Aberta = NAO
  aIntercPct := FS_RInterc(, "0")  
  For nContInt := 1 To LEN(aIntercPct)
   //Posiciona GP0 - Pacote x Convenio da Aba [Intercorrencia]
   DbSelectArea("GP0")
   DbSetOrder(1)//CODPRO + CODCON
   DbSeek(xFilial("GP0") + aIntercPct[nContInt, 1] + GCZ->GCZ_CODCON)
 	 nQtdDiaInt := IIF(GP0->GP0_FATDIA == "1", aIntercPct[nContInt, 4] - aIntercPct[nContInt, 2] + 1, 1)
   For nContDia := 0 to aIntercPct[nContInt, 4] - aIntercPct[nContInt, 2]
    For nContTab := 1 To 3
     DbSelectArea(aDespGD[nContTab, 1])
     DBSetOrder(2) //2/NRSEQG + DATDES
     If DbSeek(xFilial(aDespGD[nContTab, 1]) + GCZ->GCZ_NRSEQG + DTOS(aIntercPct[nContInt, 2] + nContDia))
      While !EOF() .And. &(aDespGD[nContTab, 2] + "_FILIAL") == xFilial(aDespGD[nContTab, 1]) .And. &(aDespGD[nContTab, 2] + "_NRSEQG") == GCZ->GCZ_NRSEQG ;
            .And. &(aDespGD[nContTab, 2] + "_DATDES") == aIntercPct[nContInt, 2] + nContDia
       If EMPTY(&(aDespGD[nContTab, 2] + "_SEQ"+aDespGD[nContTab, 3])) .And. IIF(nContDia == 0, &(aDespGD[nContTab, 2] + "_HORDES") >= aIntercPct[nContInt, 3], .T.) ; 
          .And. IIF(nContDia == aIntercPct[nContInt, 4] - aIntercPct[nContInt, 2], &(aDespGD[nContTab, 2] + "_HORDES") <= aIntercPct[nContInt, 5], .T.) ;
          .And. &(aDespGD[nContTab, 2] + "_CODLOC") == aIntercPct[nContInt, 6]
        AADD(&("aDesp" + aDespGD[nContTab, 1]), {&(aDespGD[nContTab, 2] + "_CODDES"),; //1 - CODDES
                                                  &(aDespGD[nContTab, 2] + "_QTDDES"),; //2 - QTDDES
                                                  HS_CValDes(aDespGD[nContTab, 1], &(aDespGD[nContTab, 2] + "_SEQDES"),,,.T.),; //3 - VALDES
                                                  &(aDespGD[nContTab, 2] + "_DATDES"),; //4 - DATDES
                                                  &(aDespGD[nContTab, 2] + "_SEQDES"),; //5 - SEQDES
                                                  &(aDespGD[nContTab, 2] + "_CODPCT"),; //6 - CODPCT
                                                  IIF(aDespGD[nContTab, 4] == "3", &(aDespGD[nContTab, 2] + "_CODATO"), ""),; //7 - CODATO
                                                  &(aDespGD[nContTab, 2] + "_CODLOC"),; //8 - CODLOC
                                                  IIF(aDespGD[nContTab, 4] == "2", IIF(FS_DespDia(&(aDespGD[nContTab, 2] + "_CODDES")), "7", "2"), "")}) // 9 - TIPDES
       EndIf 
       DBSkip()            
      EndDo  
     EndIf  
    Next
    If nQtdDiaInt > 1 //Diario
     //Grava o Pacote e as despesas nas GEs/GGs de acordo com o pacote informado para cada dia
  	  FS_GrvGE7P(aIntercPct[nContInt, 1], cCodCrm, aIntercPct[nContInt, 2] + nContDia)
     If Len(aDespGD6) > 0
      FS_GrvDes(aIntercPct[nContInt, 1], nQtdDiaInt, "2", aDespGD5)
     EndIf 
     If Len(aDespGD5) > 0
      FS_GrvDes(aIntercPct[nContInt, 1], nQtdDiaInt, "0/1", aDespGD6)
     EndIf
     If Len(aDespGD7) > 0 
      FS_GrvDes(aIntercPct[nContInt, 1], nQtdDiaInt, "3", aDespGD7)
     EndIf 
     aDespGD5 := {}
     aDespGD6 := {}
     aDespGD7 := {}   
  	 EndIf
   Next 
   If nQtdDiaInt == 1
    //Grava o Pacote e as despesas nas GEs/GGs de acordo com o pacote informado para o periodo
    FS_GrvGE7P(aIntercPct[nContInt, 1], cCodCrm, aIntercPct[nContInt, 2])
    If Len(aDespGD6) > 0
     FS_GrvDes(aIntercPct[nContInt, 1], nQtdDiaInt, "2", aDespGD5)
    EndIf 
    If Len(aDespGD5) > 0
     FS_GrvDes(aIntercPct[nContInt, 1], nQtdDiaInt, "0/1", aDespGD6)
    EndIf
    If Len(aDespGD7) > 0 
     FS_GrvDes(aIntercPct[nContInt, 1], nQtdDiaInt, "3", aDespGD7)
    EndIf 
    aDespGD5 := {}
    aDespGD6 := {}
    aDespGD7 := {}   
   EndIf 
  Next 

  //Posiciona GP0 - Pacote x Convenio da Aba [Pacote]
  DbSelectArea("GP0")
  DbSetOrder(1)//CODPRO + CODCON
  DbSeek(xFilial("GP0") + cCodPro + GCZ->GCZ_CODCON)
	 nQtdDia := IIF(GP0->GP0_FATDIA == "1", dDatFin - dDatIni + 1, 1)
	 
  aProcessa := HS_P12SEL("P") //Verifica se existe alguma despesa de Mat/Med - Tax/Dia - Procedto zerada referente a esta Guia.
  If aProcessa[1] .And. aProcessa[2] .And. aProcessa[3]
 	 	
  	// Gerando Registro no Arquivo de Faturamento (Procedimentos/Pacotes-GE7)
	 	For nCont := 1 to nQtdDia
  		//Gera o procedimento GE7 do Pacote
  		FS_GrvGE7P(cCodPro, cCodCrm, dDatIni)

    // Gerando Registros no Arquivo de Faturamento (Taxas-GE6,GG6)
    FS_GrvDes(cCodPro, nQtdDia, "2") //TAX
  		// Gerando Registros no Arquivo de Faturamento (Materiais/Medicamentos-GE5,GG5)
    FS_GrvDes(cCodPro, nQtdDia, "0/1") //MAT/MED
    // Gerando Registros no Arquivo de Faturamento (Procedimentos-GE7,GG7)
    FS_GrvDes(cCodPro, nQtdDia, "3") //PRO

    dDatIni ++
 	 Next	  		
 	
 	 DbSelectArea("GCZ")
 	 RecLock("GCZ",.F.)
 	  GCZ->GCZ_STATUS := "2" 
 	  GCZ->GCZ_DATSTA := dDataBase
 	 MsUnlock()
  	 
	  cMsgOK += IIF(EMPTY(cMsgOK), STR0175 + CHR(10) , ", ") + GCZ->GCZ_NRSEQG //"Guias faturadas com sucesso: "
  
  Else
  	cMsgErro += IIF(EMPTY(cMsgErro), STR0176 + CHR(10), "")  //"Guias nใo faturadas: "
  	If !aProcessa[1]
  		cMsgErro += GCZ->GCZ_NRSEQG + " - " + STR0113  + chr(10)//"Guia Nใo Faturada, existem despesas de Mat/Med Com o Valor Zerado"
  	EndIf	          
  	If !aProcessa[2]
  		cMsgErro += GCZ->GCZ_NRSEQG + " - " + STR0114  + chr(10)//"Guia Nใo Faturada, existe despesa de Tax/Dia Com o Valor Zerado"
  	EndIf	          
  	If !aProcessa[3]
  		cMsgErro += GCZ->GCZ_NRSEQG + " - " + STR0115  + chr(10)//"Guia Nใo Faturada, existe despesa de Procedto Com o Valor Zerado"  
  	EndIf	          
  EndIf
 
 Next

 RestArea(aArea)
  
Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GrvDes บAutor  ณDaniel Peixoto      บ Data ณ  27/01/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Grava as despesas nas GE5(Faturados em Aberto)             บฑฑ
ฑฑบ          ณ                       GE6(Faturados em Pacote)             บฑฑ
ฑฑบ          ณ                       GE7(Faturados em Pacote)             บฑฑ
ฑฑบ          ณ                       GG5(Faturados do Pacote)             บฑฑ
ฑฑบ          ณ                       GG6(Faturados do Pacote)             บฑฑ
ฑฑบ          ณ                       GG7(Faturados do Pacote)             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_GrvDes(cCodPro, nQtdDia, cTipDes, aDespesas)
Local aAreaOld  := GetArea()
Local nCont     := 0 
Local cCodDes   := ""
Local cCodGPP   := ""
Local aRetQtd   := {}
Local cAliasGD  := IIf(cTipDes == "0/1", "GD5", IIF(cTipDes == "2", "GD6", "GD7")) 
Local cPArqGD   := cAliasGD + "->" + PrefixoCpo(cAliasGD)
Local cAliasGE  := IIf(cTipDes == "0/1", "GE5", IIF(cTipDes == "2", "GE6", "GE7")) 
Local cAliasGG  := IIf(cTipDes == "0/1", "GG5", IIF(cTipDes == "2", "GG6", "GG7")) 

Private aDespLanc  := {}
Private nQtdTotDes := 0
Private nQtdCob    := 0
Private aVetJaFat  := {}
Private aItensGPP  := {}
Private lJaAtuQtd  := .F.

Default aDespesas := {}

 If Len(aDespesas) == 0
  DbSelectArea(cAliasGD)
  DBSetOrder(2)//2/NRSEQG + DATDES
  DbSeek(xFilial(cAliasGD) + GCZ->GCZ_NRSEQG )
  While !EOF() .And. &(cPArqGD + "_FILIAL") == xFilial(cAliasGD) .And. &(cPArqGD + "_NRSEQG") == GCZ->GCZ_NRSEQG 
   If EMPTY(&(cPArqGD + "_SEQ"+cAliasGE)) .And. &(cPArqGD + "_DATDES") >= dDatIni .And. &(cPArqGD + "_DATDES") <= dDatFin ;
      .And. IIF(EMPTY(&(cPArqGD + "_CODPCT")), .T., IIF(cTipDes $ "2/3", FS_ProPrin(&(cPArqGD + "_CODPCT"), &(cPArqGD + "_CODDES")), .F.))
    If nQtdDia > 1 .And. &(cPArqGD + "_DATDES") <> dDatIni //DIARIO
     DbSelectArea(cAliasGD)
     DBSkip()
     Loop
    EndIf
    AADD(aDespLanc, {&(cPArqGD + "_CODDES"),; //1 - CODDES
                     &(cPArqGD + "_QTDDES"),; //2 - QTDDES
                     HS_CValDes(cAliasGD, &(cPArqGD + "_SEQDES"),,,.T.),; //3 - VALDES
                     &(cPArqGD + "_DATDES"),; //4 - DATDES
                     &(cPArqGD + "_SEQDES"),; //5 - SEQDES
                     &(cPArqGD + "_CODPCT"),; //6 - CODPCT
                     IIF(cTipDes == "3", &(cPArqGD + "_CODATO"), ""),; //7 - CODATO
                     &(cPArqGD + "_CODLOC"),; //8 - CODLOC
                     IIF(cTipDes == "2", IIF(FS_DespDia(&(cPArqGD + "_CODDES")), "7", "2"), "")}) // 9 - TIPDES
   EndIf 
  	DBSkip()
  EndDo 
 Else
  aDespLanc := aClone(aDespesas)
 EndIf 
	If nQtdDia == 1 // Fat por Periodo
 	If cTipDes == "2" //Diarias - ordena as diarias primeiro
  	aSort(aDespLanc,,,{|x,y| x[9] + x[1] + DTOS(x[4]) + Transform(x[3], "@E 999,999.99") >  y[9] + y[1] + DTOS(y[4]) + Transform(y[3], "@E 999,999.99") })	 
 	Else //VALOR
  	aSort(aDespLanc,,,{|x,y| x[1] + DTOS(x[4]) + Transform(x[3], "@E 999,999.99") < y[1] + DTOS(y[4]) + Transform(y[3], "@E 999,999.99")})	 
  EndIf	
 EndIf 
 For nCont := 1 To Len(aDespLanc)
	 If cCodDes <> aDespLanc[nCont, 1]
   cCodDes    := aDespLanc[nCont, 1]    
   nQtdTotDes := FS_TotDesL("GD", aDespLanc, cCodDes ) //total lancada no periodo 
   lJaAtuQtd  := .F.
  EndIf 
  If nQtdDia > 1 .And. aDespLanc[nCont, 1] == aDespLanc[IIF(nCont > 1, nCont-1, 1), 1] .And. ;
     aDespLanc[nCont, 4] <> aDespLanc[IIF(nCont > 1, nCont-1, 1), 4] //Diario e a Data Despesa Mudou
   lJaAtuQtd := .F.
  EndIf
  aRetQtd := FS_QtdFat(cCodPro,; //Codigo do Pacote
  																					IIF(cTipDes == "0/1", FS_MatMed(aDespLanc[nCont, 1]), cTipDes),;//Tipo Despesa
  								   									 aDespLanc[nCont, 1],; //CODDES
  													        aDespLanc[nCont, 2],; //QTDDES
  												   					 aDespLanc[nCont, 3],; //VALDES
  										   							 aDespLanc[nCont, 4],; //DATDES
                       aDespLanc[nCont, 5],; //SEQDES												   					 
  												   					 aDespLanc[nCont, 6],; //CODPCT - procedimento padrao
  												   					 aDespLanc[nCont, 7],; //CODATO
  												   					 aDespLanc[nCont, 8])  //CODLOC
  DbSelectArea(cAliasGD)
  DBSetOrder(1)//1/SEQDES
  DbSeek(xFilial(cAliasGD) + aDespLanc[nCont, 5])

  DbSelectArea("GA1")
  DBSetOrder(1)//1/CODPCT
  DbSeek(xFilial("GA1") + aDespLanc[nCont, 6])

  If aScan(aItensGPP,{|x| x[2] == GA1->GA1_CODPRO}) == 0 .Or. aScan(aItensGPP,{|x| x[2] == GA1->GA1_CODTXD}) == 0 //Se o Prod. Princ. nao esta em Grupo Proced.
   If aRetQtd[2] > 0  //grava excecoes do pacote GE
   	FS_GrvGEGG(cCodPro, "GE", cAliasGD, cAliasGE, cTipDes, aRetQtd)
   	//Despesas tipo DIARIAS lan็adas em conta aberta - Todas despesas(Mat/Med, Tax/Dia e Proc.) do Dia e Setor na conta Aberta
    If cTipDes == "2" .And. FS_DespDia(aDespLanc[nCont, 1])
      FS_LanDspD(GCZ->GCZ_NRSEQG, aDespLanc[nCont, 5], aDespLanc[nCont, 4], aDespLanc[nCont, 8])
    EndIf
   EndIf
   If aRetQtd[1] > 0 //grava despesas inclusas no pacote GG
   	FS_GrvGEGG(cCodPro, "GG", cAliasGD, cAliasGG, cTipDes, aRetQtd)
   EndIf
  EndIf 
 Next   
  
 /*****Trata Itens dos Grupos de Procedimento*****/
 If cTipDes == "3" .And. Len(aItensGPP) > 0 
  FS_FatGrpP(cCodPro, cTipDes)
 EndIf

 RestArea(aAreaOld)
Return(Nil)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_QtdFat บAutor  ณDaniel Peixoto      บ Data ณ  27/01/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Calcula as despesas inclusao no pacote                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณ                                                            ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณ aRet     - 0 - Qtd despesa inclusa no pacote               ณฑฑ
ฑฑณ          ณ            1 - Qtd despesa excedida no pacote              ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_QtdFat(cCodPro, cTipo, cCodDes, nQtdDes, nValDes, dDatDes, cSeqDes, cCodPct, cCodAto)
Local aAreaOld   := GetArea()
Local cCodGrp    := ""
Local aRet       := {0, 0} //1- Qtd inclusa pacote  //2- Qtd excedida
Local cAliasItem := IIf(cTipo == "0", "GP7", IIF(cTipo == "1", "GP5", IIF(cTipo == "2", "GP3", "GP1"))) 
Local cPArqItem  := cAliasItem + "->" + PrefixoCpo(cAliasItem)
Local cCpoQtd    := IIf(cTipo == "0", "_QTDMAT", IIF(cTipo == "1", "_QTDMED", IIF(cTipo == "2", "_QTDTXD", "_QTDPRO"))) 
Local cAliasGrp  := IIf(cTipo == "0", "GP8", IIF(cTipo == "1", "GP6", IIF(cTipo == "2", "GP4", "GP2"))) 
Local cPArqGrp   := cAliasGrp + "->" + PrefixoCpo(cAliasGrp)
Local cAliasCodG := IIf(cTipo $ "0/1", "SB1", IIF(cTipo == "2", "GAA", "GA7")) 
Local cPArqCodG  := cAliasCodG + "->" + PrefixoCpo(cAliasCodG)
Local cCpoCodG   := IIf(cTipo $ "0/1", "_GRUPO", IIF(cTipo == "2", "_CODCTD", "_CODGPP")) 
Local nValMaxDes := IIf(cTipo == "0", GP0->GP0_VALMAT, IIF(cTipo == "1", GP0->GP0_VALMED, IIF(cTipo == "2", GP0->GP0_VALTXD, GP0->GP0_VALPRO)) )
Local nValMaxGrD := IIf(cTipo == "0", GP8->GP8_VALMAT, IIF(cTipo == "1", GP6->GP6_VALMED, IIF(cTipo == "2", GP4->GP4_VALTXD, GP2->GP2_VALPRO)) )
Local nPos       := 0
Local cExcPct    := "1"

 //Posiciona GP0 - Pacote x Convenio
 DbSelectArea("GP0")
 DbSetOrder(1)//CODPRO + CODCON
 DbSeek(xFilial("GP0") + cCodPro + GCZ->GCZ_CODCON)
 If GP0->(FieldPos("GP0_DIAPER")) > 0
	 nDiasPerm := GP0->GP0_DIAPER
	EndIf 
	If GP0->(FieldPos("GP0_EXCPCT")) > 0
  cExcPct := GP0->GP0_EXCPCT
	EndIf 

 //***************   Regra da Permanencia *******************************//
 If nDiasPerm > 0 .And. dDatDes > dDatIni + nDiasPerm
  aRet[2] := nQtdDes    //Excede Tudo
  Return(aRet)
 EndIf

 //***************   Regra da Anestesia *******************************//
 If cTipo == "3" .And. GP0->GP0_ANESTE == "0" .And. !EMPTY(cCodAto) .And. ;
    HS_RAtoMed(1, cCodAto + "1", .T.)[3] == "5" //Anestesista
  aRet[2] := nQtdDes    //Excede Tudo
  Return(aRet)
 EndIf
 
 //***************   Regra do Valor  *******************************//
 If nValDes > nValMaxDes .And. nValMaxDes > 0 .And. !FS_ProPLan(GCZ->GCZ_NRSEQG, cCodPct)
  aRet[2] := nQtdDes    //Excedeu Tudo
  Return(aRet)
 EndIf

 //***************   Regra do Item *******************************//
 DbSelectArea(cAliasItem)
 DbSetOrder(2)//2/CODPRO+CODCON+CODITEM
 If DbSeek(xFilial(cAliasItem) + GP0->GP0_CODPRO + GP0->GP0_CODCON + cCodDes) .And. !FS_ProPLan(GCZ->GCZ_NRSEQG, cCodPct) //So aplica regra do pacote se nao tem o proced principal lancado
  If !lJaAtuQtd
   nQtdCob := &(cPArqItem + cCpoQtd)
   lJaAtuQtd := .T.
  EndIf 
  If nQtdTotDes > nQtdCob //Excedeu
   If nQtdCob >= nQtdDes //Gera GG
    aRet[1] := nQtdDes 
    nQtdCob -= nQtdDes
   ElseIf nQtdCob > 0 //Gera GE e GG
    aRet[1] := nQtdCob
    aRet[2] := nQtdDes - nQtdCob
    nQtdCob := 0
   Else //Gera GE
    aRet[2] := nQtdDes  
   EndIf
  Else //Cobre
   aRet[1] := nQtdTotDes
  EndIf  
 Else //********************* Regra do Grupo ***************************/
  DbSelectArea(cAliasCodG)
  DbSetOrder(1)
  DbSeek(xFilial(cAliasCodG) + cCodDes)
  cCodGrp := &(cPArqCodG + cCpoCodG)
  
  DbSelectArea(cAliasGrp)
  DbSetOrder(2)//2/CODPRO+CODCON+CODGRP
  If !DbSeek(xFilial(cAliasGrp) + GP0->GP0_CODPRO + GP0->GP0_CODCON + cCodGrp)
   If FS_ProPLan(GCZ->GCZ_NRSEQG, cCodPct) //Faz parte de um Proc. Pad e seu Proced. Princ. Pad. esta Lancado
    DbSelectArea("GA1")
    DBSetOrder(1)//1/CODPCT
    If aScan(aItensGPP,{|x| x[2] == GA1->GA1_CODPRO}) == 0 //Se o Prod. Princ. nao esta no Vetor Grupo Proced.
     AADD(aItensGPP, {cCodGrp, GA1->GA1_CODPRO, nQtdDes, nValDes, dDatDes, cSeqDes, 999, cCodPct})
    EndIf 
   Else
    aRet[IIF(cExcPct == "0", 2, 1)] := nQtdDes //Se Exc. Pacote = Nao ->Excede Tudo, Senao ->Cobre Tudo   
   EndIf
  Else //Achou o Grupo na Excecao
   If nValDes > nValMaxGrD .And. nValMaxGrD > 0 //Regra do valor no Grp
    aRet[2] := nQtdDes //Excedeu Tudo
    Return(aRet)
   EndIf   
   
   If cTipo == "3" //proced.
    If GP2->(FieldPos("GP2_QTDPRO")) > 0 //Grp Proced. 
     If FS_ProPLan(GCZ->GCZ_NRSEQG, cCodPct) .And. FS_ProPrin(cCodPct, cCodDes) //Faz parte de um Proc. Pad e seu Proc. Princ. esta Lancado .AND. eh o Principal	
      AADD(aItensGPP, {cCodGrp, cCodDes, nQtdDes, nValDes, dDatDes, cSeqDes, &(cPArqGrp + "_QTDPRO"), cCodPct})
     Else //Nao faz parte de um Proc. Pad ou sua despesa Principal nao esta lancada 
      AADD(aItensGPP, {cCodGrp, cCodDes, nQtdDes, nValDes, dDatDes, cSeqDes, &(cPArqGrp + "_QTDPRO"), ""})
     EndIf  
    EndIf 
   ElseIf EMPTY(cCodPct) //Nao pertence a Proc. Padrao
    aRet[IIF(cExcPct == "0", 2, 1)] := nQtdDes //Se Exc. Pacote = Sim ->Excede Tudo, Senao ->Cobre Tudo   
   EndIf 
  EndIf
 EndIf 

 RestArea(aAreaold)

Return(aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_HP12RcPบAutor  ณ ALESSANDRO FREIRE  บ Data ณ  15/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gera o or็amento no SL1,SL2 e SL4 para contas particulares บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GESTAO HOSPITALAR                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HS_HP12RcP() // Receb. Conta Particular

 Local	aArea			 := GetArea()
 Local cMsgErro := "", cMsgEFat := ""
 Local nGuiaAtu := 0
 Local nGuiaTot := Len(__aMarkBrow)

 If ! MsgYesNo(STR0101, STR0016) //"Confirma Gerar o Recebimento de Conta Particular?  "###"Aten็ใo"
 	Return(nil)
 EndIf
 
 ProcRegua(nGuiaTot)
 
 For nGuiaAtu := 1 To nGuiaTot
  
  If Alias() <> "GCZ"
   DBSelectArea("GCZ")
  EndIf
       
  If IndexOrd() <> 1 
   DbSetOrder(1)
  EndIf
   
  DBSeek(xFilial("GCZ") + __aMarkBrow[nGuiaAtu][1])
  
  IncProc(STR0134 + GCZ->GCZ_NRSEQG + "][" + StrZero(nGuiaAtu, 6) + "/" + StrZero(nGuiaTot, 6) + "]") //"Faturando ["
 
  If !Empty(GCZ->GCZ_NUMORC)
	  cMsgErro += STR0014 + " " + GCZ->GCZ_NRSEQG + " " + STR0067 + STR0068 + GCZ->GCZ_NUMORC + Chr(10) //"NRSEQG - "###"Esta guia jแ possui or็amento gerado."###"Or็amento No. "
  ElseIf cLocCont <> "0" .And. GCZ->GCZ_STATUS == "0"
   cMsgErro += STR0014 + " " + GCZ->GCZ_NRSEQG + " " + STR0100 + Chr(10) //"NRSEQG - "###" encontra-se no Controle de Localizacao de Contas, Verifique!!!"
  ElseIf GCZ->GCZ_CANCEL == "1"
			cMsgErro += STR0014 + " " + GCZ->GCZ_NRSEQG + " " + STR0092 + Chr(10) //"NRSEQG - "###" estแ cancelada e nใo pode ser utilizada"
  ElseIf HS_RCfgCP(GCZ->GCZ_CODCON, GCZ->GCZ_CODPLA, "_TIPCON") <> "1"
   cMsgErro += STR0014 + " " + GCZ->GCZ_NRSEQG + " " + STR0069 + " " + STR0039 + " " + GCZ->GCZ_CODPLA + Chr(10) //"NRSEQG - "###"Este plano nใo ้ particular. Nใo serแ possํvel gerar um or็amento."###"Plano"
  ElseIf GCZ->GCZ_STATUS > "2"
   cMsgErro += STR0014 + " " + GCZ->GCZ_NRSEQG + " " + STR0015 + Chr(10) //"NRSEQG - "###" ja foi faturada, nao sera possivel fatura-la"
  Else       
   Begin Transaction
    
    cMsgEFat := ""
    
    // Gera faturamento da guia
    If GCZ->GCZ_STATUS < "2"
     If !Empty(cMsgEFat := Hs_Hp12Fat(GCZ->GCZ_NRSEQG))
     	cMsgErro += cMsgEFat
     EndIf
    EndIf 
  
    // gera o orcamento no SL1, SL2 e SL4, caso nใo haja nenhuma inconsistencia geracao do faturamento da guia //
    If Empty(cMsgEFat)
    	HS_IntLoja(GCZ->GCZ_NRSEQG, GCZ->GCZ_REGGER)
    EndIf
    
   End Transaction
  EndIf
  
 Next

 If !Empty(cMsgErro)
  HS_MsgInf(cMsgErro, STR0016, STR0135) //"Aten็ใo"###"Faturamento particular"
 Else
  HS_MMarkB(@__aMarkBrow, cFilP12, .T.) // Desmarca guias
 EndIf 

 RestArea(aArea)   
Return(nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao	   ณHS_HP12DESณ Autor ณGilson da Silva        ณ Data ณ16/03/2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณ LANCAMENTO DAS DESPESAS                             					  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpC01 - Alias do Arquivo       								                	  ณฑฑ
ฑฑณ          ณ ExpN02 - Nr. do registro                        									  ณฑฑ
ฑฑณ          ณ ExpN03 - Opcao Selecionada (Gerar Fatura ou Excluir)	   	  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno 	 ณ Nenhum                                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		    ณ HSPAHP12 	              						                          	  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_HP12DES(cAlias,nReg,nOpc)   //DESPESAS
 Local aArea	:= GetArea()                     
 Local cMovest := GETMV("MV_AUDMEST") 

 If Empty(cMovest)
  MsgInfo(STR0143, STR0142)
  Return(Nil)
 EndIf
 
 DbSelectArea("GCY")
 DbSetOrder(1)
 If !dbSeek(xFilial("GCY") + GCZ->GCZ_REGATE)
 	MsgInfo(STR0073 ,STR0074)//"Nใo hแ registro de atendimento para esta guia. Chame o suporte."###"Inconsistencia"
 Else
 	HS_CtrlM24({GCY->GCY_ATENDI, GCY->GCY_REGATE, IIf(GCZ->GCZ_STATUS < "2", "P", "F"), 7, GCY->GCY_CODLOC, GCZ->GCZ_NRSEQG}) // 7-Guias
 EndIf

 RestArea(aArea)
Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao    ณHS_HP12EXTณ Autor ณGilson da Silva        ณ Data ณ17/03/2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณ EXTRATO                                             					  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpC01 - Alias do Arquivo                       									  ณฑฑ
ฑฑณ          ณ ExpN02 - Nr. do registro                        									  ณฑฑ
ฑฑณ          ณ ExpN03 - Opcao Selecionada (Gerar Fatura ou Excluir)	   	  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno 	 ณ Nenhum                                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		    ณ HSPAHP12 											                                    	  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_HP12EXT(cAlias,nReg,nOpc)   //EXTRATO
 Local aArea	:= GetArea()
 Local cStatus := Iif(GCZ->GCZ_STATUS == "2", "F", "P") //"F" = Vai P/conta Faturamento "GE5/GE6/GE7"
                                                       //"P" = Vai p/conta do paciente "GD5/GD6/GD7"     
                                                
 DbSelectArea("GCY")
 DbSetOrder(1)
 If !dbSeek(xFilial("GCY") + GCZ->GCZ_REGATE)
 	MsgInfo(STR0073 ,STR0074)//"Nใo hแ registro de atendimento para esta guia. Chame o suporte."###"Inconsistencia"
 Else
 	HS_EXTM24C(GCY->GCY_REGGER, cStatus, nOpc)
 EndIf

 RestArea(aArea)
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFUNCAO    ณHS_HP12FGD5 บAutor  ณGilson da Silva     บ Data ณ  22/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณComplementa o Filtro da Tabela GD5 para diferenciar           บฑฑ
ฑฑบ          ณas despesas de Materiais das despesas de Medicamentos.        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametro ณExpc1 =Indica o Tipo de Material 0=Materiais 1=Medicamentos   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ HSPAHP12                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HS_HP12FGD5(cTipo)
 Local aArea   := GetArea()
 Local lRet    := .F.  

 // Posiciona na tabela complementar de produtos "GBI".
 DbSelectArea("GBI")
 DbSetOrder(1)      
 #IFDEF TOP
  DbSeek(xFilial("GBI")+ TMPGD5->GD5_CODDES)
 #ELSE
  DbSeek(xFilial("GBI")+ GD5->GD5_CODDES)
 #ENDIF  
 lRet := .F.
 If cTipo == "1"  .And. GBI->GBI_TIPO <> "1"
 	lRet := .T.
 ElseIf cTipo == "0" .And. GBI->GBI_TIPO == "1"
  lRet := .T.
 EndIf

 RestArea(aArea)
Return(lRet)

Function HS_BMark(aMBrow)
 Local nPGuia := 0
 
 IF IsMark("GCZ_IDMARC", ThisMark(), ThisInv())
  aAdd(aMBrow, {GCZ->GCZ_NRSEQG, GCZ->GCZ_REGATE, &(indexkey())})
 ElseIf (nPGuia := aScan(aMBrow, {| aVet | aVet[1] == GCZ->GCZ_NRSEQG})) > 0
  aDel(aMBrow, nPGuia)
  aSize(aMBrow, Len(aMBrow) - 1)
 EndIf
Return(Nil)

Function HS_MMarkB(aMBrow, cCondSql, lDesmarca, nNroGuias)
 Local cSql  := ""
 Local aArea := GetArea()
 Local nCont := 1
 Local aMTodos := {}
 
 Default cCondSql  := PrefixoCpo(cAlias) + "_FILIAL = '" + xFilial("GCZ") + "' AND D_E_L_E_T_ <> '*'"
 Default lDesmarca := ThisInv()
 Default nNroGuias := 0

 CursorWait()

 NewMark()
 
 SetInvert(!lDesmarca)
        
 aMBrow := {}
 cSql := "SELECT GCZ_NRSEQG, GCZ_REGATE FROM " + RetSqlName("GCZ") + " WHERE " + cCondSql
 cSql += " ORDER BY " + SqlOrder(GCZ->(IndexKey()))
  
 TCQUERY cSql NEW ALIAS "QRYMRK"
  
 While !Eof()                                        
  If !lDesmarca
   If IIF(nNroGuias == 0, .F., nCont <= nNroGuias)
    aAdd(aMBrow, {QRYMRK->GCZ_NRSEQG, QRYMRK->GCZ_REGATE})   
   EndIf
   nCont ++ 
    
  Else//Desmarca
   aAdd(aMTodos, {QRYMRK->GCZ_NRSEQG, QRYMRK->GCZ_REGATE})   
  EndIf 
  
  DBSelectArea("QRYMRK")
  DBSkip()
 EndDo
  
 DbCloseArea()
  
 CursorArrow()        
 
 RestArea(aArea) 
Return(aMTodos)                                      

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao  	 ณHS_FILHP12ณ Autor ณGilson da Silva        ณ Data ณ25/02/2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณ Chama o  Grupo de perguntas "HSP80A"                   		  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ                                                         	  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno 	 ณ                                                     					  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		    ณ HSPAHP12 			                      								              	  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/  
Function HS_FILHP12()
 Local oObjMBrw := GetMarkBrow()

 If !Pergunte(cPerg,.T.)
 	Return()
 EndIf    
	
 cCodConv  := mv_par01
 cPlaIni   := mv_par02
 cPlaFin   := mv_par03
 cGuiaIni  := mv_par04
 cGuiaFin  := mv_par05
 cGuiaSeqI := mv_par06
 cGuiaSeqF := mv_par07
 cCodLoc   := mv_par08
 dDtAteIni := mv_par09
 dDtAteFin := mv_par10
 nTpAtend  := mv_par11
 nTpGuia   := mv_par12  
 nStatus   := mv_par13  
 nNroGuias := mv_par14
 
 FS_Filtro()
 
 SetMBTopFilter("GCZ", cFilP12)
 DbSeek(xFilial("GCZ"))
 oObjMBrw:oBrowse:GoTop()
 oObjMBrw:oBrowse:Refresh()

Return()                                             

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_P12LOTEบAutor  ณAlessandro Freire   บ Data ณ  07/05/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HS_P12LOTE()

 Local oObjMBrw := GetMarkBrow()

 HSPAHA51()
 
 SetMBTopFilter("GCZ", cFilP12)
 DbSeek(xFilial("GCZ"))
 oObjMBrw:oBrowse:GoTop()
 oObjMBrw:oBrowse:Refresh()
Return()   


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณMARCELO JOSE        บ Data ณ  20/05/05   บฑฑ
ฑฑบAlteracao ณ          บ       ณAntonio Carlos Damacบ Data ณ  15/05/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ(RELACIONA PENDENCIAS DA GUIA)                              บฑฑ
ฑฑบAlteracao ณMotivo da Pend๋ncia nใo pode ficar em branco ao press <ok>  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GH                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HS_HP12PEN(cAliasP12, nRegP12, nOpcP12)
 Local nOpcA    := 0 , nGDOpc  := GD_INSERT + GD_UPDATE + GD_DELETE
 Local nCntFor  := 1 , aCpoEnc := {	"GCZ_DATATE","GCZ_NOME","GCZ_CODTPG", "GCZ_DESTPG", "GCZ_CODPLA","GCZ_DESPLA", "GCZ_NRGUIA" }
 Local aSize    := {},  aObjects := {},  aInfo, aPObjs

 Private aTela  := {}, aGets   := {}, nOpcE := 0, nOpcG := 0, pForACols := 0
 Private aCGEZ	 := {}, aHGEZ   := {}, nUGEZ := 0, nLGEZ := 0, oGEZ
 	
	RegToMemory("GCZ", .F.)

 HS_BDados("GEZ", @aHGEZ, @aCGEZ, @nUGEZ, 1, M->GCZ_NRSEQG, "'" + M->GCZ_NRSEQG + "' == GEZ->GEZ_NRSEQG" )
 nGEZ_CodPen := aScan(aHGEZ, {| aVet | aVet[2] == "GEZ_CODPEN"})
 nGEZ_DesPen := aScan(aHGEZ, {| aVet | aVet[2] == "GEZ_DESPEN"})

 DbSelectArea("GCZ")
 
 
 aSize    := MsAdvSize(.T.) 
 AAdd( aObjects, {100, 30, .T., .T. } )
 AAdd( aObjects, {100, 70, .T., .T. } )
 aInfo    := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
 aPObj    := MsObjSize( aInfo, aObjects, .T. )
 
 DEFINE MSDIALOG oDlg TITLE cCadastro From 000, 000 To 340, 640	PIXEL of oMainWnd
  EnChoice("GCZ", nRegP12, nOpcP12,,,,aCpoEnc, { aPObj[1,1], aPObj[1,2], aPObj[1,3], aPObj[1,4] },, 3,,,,,, .F.,,,.T.)
  oGEZ := MsNewGetDados():New( aPObj[2,1], aPObj[2,2], aPObj[2,3], aPObj[2,4], nGDOpc,,,,,,,,,, oDlg, aHGEZ, aCGEZ)
  ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,;
                                                  { || Iif ( ( nOpcA := FS_Verifica() ) == 1, oDlg:End(), )},;
                                                  { || nOpcA := 0, oDlg:End() } )

 If nOpcA == 1
  Begin Transaction 
   FS_GrvP12()
  End Transaction
 EndIf
Return(Nil)

Static Function FS_Verifica()
 Local nRet := 0

 If oGEZ:TudoOk() .And. Obrigatorio(aGets, aTela) .And. !VAZIO(oGEZ:aCols[1,1])
 	nRet := 1
 ElseIf VAZIO(oGEZ:aCols[1,1])
 	HS_MsgInf(STR0151,STR0016,STR0152) //"Motivo da Pend๋ncia nใo pode ficar em branco"###"Aten็ใo"###"Relacionar Pend๋ncias na Guia"
 Endif
Return nRet


Static Function FS_GrvP12()
 Local   nItem 				:= 0
 Local   cAliasOld := Alias(), lAchou := .F.
 
 For nItem := 1 To Len(oGEZ:aCols)
  DbSelectArea("GEZ")
  DbSetOrder(1)
  lAchou := DbSeek(xFilial("GEZ") + M->GCZ_NRSEQG + oGEZ:aCols[nItem, nGEZ_CodPen])
  If oGEZ:aCols[nItem, Len(oGEZ:aCols[nItem])] .And. lAchou /* exclusao */
   RecLock("GEZ", .F., .T.)
   DbDelete()
   MsUnlock()
   WriteSx2("GEZ")
  Else                             
   RecLock("GEZ", !lAchou)
    HS_GRVCPO("GEZ", oGEZ:aCols, oGEZ:aHeader, nItem)
    GEZ->GEZ_FILIAL := xFilial("GEZ")
    GEZ->GEZ_NRSEQG := M->GCZ_NRSEQG
    GEZ->GEZ_LOGARQ := HS_LogArq()
   MsUnlock()                  
  EndIf 
 Next
 
 DbSelectArea(cAliasOld)
Return() 
/************************************************************************************************************/
Function HS_VldP12()
 Local lRet := .F., cGENomLoc := ""
                                          
 If ReadVar() $ "M->GD5_CODLOC/M->GD6_CODLOC/M->GD7_CODLOC/M->GE5_CODLOC/M->GE6_CODLOC/M->GE7_CODLOC" // Validacao do setor
 
  If     SubStr(ReadVar(), 4, 3) $ "GD5/GE5"
   cGENomLoc := "oGDMM:aCols[oGDMM:nAt, nMMNomLoc]"
  ElseIf SubStr(ReadVar(), 4, 3) $ "GD6/GE6"
   cGENomLoc := "oGDTD:aCols[oGDTD:nAt, nTDNomLoc]"
  ElseIf SubStr(ReadVar(), 4, 3) $ "GD7/GE7"
   cGENomLoc := "oGDPR:aCols[oGDPR:nAt, nPRNomLoc]"
  EndIf
  
  If !(lRet := !Empty(&(ReadVar())))
 		MsgInfo(STR0177, STR0016) // "Aten็ใo" //"O codigo do setor ้ obrigatorio"
 	ElseIf !(lRet := HS_SeekRet("GCS","'" + &(ReadVar()) + "'", 1, .F., cGENomLoc, "GCS_NOMLOC"))
 		MsgInfo(STR0136, STR0016) // "Aten็ใo" //"Setor nใo encontrado"
 	Else
 	 HS_DefVar("GCS", 1, &(ReadVar()), {{"cGcsCodLoc", "GCS->GCS_CODLOC"}, ;
                                      {"cGcsCodCCu", "GCS->GCS_CODCCU"}, ;
                                      {"cGcsArmSet", "GCS->GCS_ARMSET"}, ;
                                      {"cGcsArmFar", "GCS->GCS_ARMFAR"}})	
 	EndIf
 	
 EndIf	
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ HS_P12SEL บAutor  ณ Jos้ Orfeu        บ Data ณ  20/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ  Verifica se as guias possuem despesas sem valoriza็ใo e ouบฑฑ
ฑฑบ          ณ  guias sem despesas.                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HS_P12SEL(cModo)
 Local cSql := ""           
 Local nQtdDesp := 0
 Local aQtdDesp := {0, 0, 0}
 Local aRetDesp := {.T., .T., .T.}
 Local aArea    := GetArea()
 Local aAlias   := IIf(cModo == "P", {"GD5", "GD6", "GD7"}, {"GE5","GE6","GE7"})
 Local nFAlias  := 0                      
 Local cADesp   := ""
 Local cPDesp   := ""
 
 For nFAlias := 1 To Len(aAlias)
 
  cADesp := aAlias[nFAlias]
  cPDesp := aAlias[nFAlias] + "." + aAlias[nFAlias]
 
  // Verifica se existe despesas de mat/med, taxas e diarias ou procedimentos na guia                            
  cSql := "SELECT Count(*) nDespesas "
  cSql += "FROM " + RetSQLName(cADesp) + " " + cADesp + " "
  cSql += "WHERE " + cPDesp + "_FILIAL = '" + xFilial(cADesp) + "' AND " + cADesp + ".D_E_L_E_T_ <> '*' AND " + cPDesp + "_NRSEQG = '" + GCZ->GCZ_NRSEQG + "'"
  TCQUERY cSQL NEW ALIAS "QRYCNT"
  DbSelectArea("QRYCNT")
  
  aQtdDesp[nFAlias] := QRYCNT->nDespesas
  nQtdDesp          += QRYCNT->nDespesas
  
  DbCloseArea()
  
  If aQtdDesp[nFAlias] > 0
  
   // Verifica se existe despesas de mat/med, taxas e diarias ou procedimentos sem valoriza็ao
   cSql := "SELECT Count(*) nDespesas "
   cSql += "FROM " + RetSQLName(cADesp) + " " + cADesp + " "
   cSql += "WHERE " + cPDesp + "_FILIAL = '" + xFilial(cADesp) + "' AND " + cADesp + ".D_E_L_E_T_ <> '*' AND " + cPDesp + "_NRSEQG = '" + GCZ->GCZ_NRSEQG + "' AND "
   cSql += " " + HS_FValDes(cADesp) + " = 0 "
   TCQUERY cSQL NEW ALIAS "QRYCNT"
   DbSelectArea("QRYCNT")
  
   aRetDesp[nFAlias] := QRYCNT->nDespesas == 0
   
   DbCloseArea()
   
  EndIf 
 
 Next
   
 RestArea(aArea)
Return({aRetDesp[1], aRetDesp[2], aRetDesp[3], nQtdDesp})
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_DOCSFAT บAutor  ณGilson da Silva    บ Data ณ  20/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Prepara as guias selecionadas para a impressao dos relato- บฑฑ
ฑฑบ          ณ rios da capa da fatura (HSPAHRD3) e/ou descritiva da fatu- บฑฑ
ฑฑบ          ณ ra (HSPAHRC6).                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HS_DocsFat(nOpc)
 Local aArea := GetArea()
 
 If nOpc == 1 .or. nOpc == 3
  If !Empty(__aMarkBrow)
   If len(__aMarkBrow[1]) == 3 
    aSort(__aMarkBrow,,,{|x,y| x[3] < y[3]})
   Endif
  Endif
  HSPAHRD3("HSPAHP12", __aMarkBrow)
 Endif
 
 If nOpc == 2 .or. nOpc == 3
  If !Empty(__aMarkBrow)
   If len(__aMarkBrow[1]) == 3 
    aSort(__aMarkBrow,,,{|x,y| x[3] < y[3]})
   Endif
  Endif
  HSPAHRC6("HSPAHP12", __aMarkBrow)
 EndIf
 
 If nOpc == 4
  GDN->(dbSetOrder(1))
  If GDN->(DbSeek(xFilial("GDN") + GCZ->GCZ_LOCATE))
   HSPAHP44(.F., GCZ->GCZ_LOCATE,{{"GCY", 1, GCZ->GCZ_REGATE}, {"GBH", 1, GCY->GCY_REGGER}})
  EndIf 
 EndIf
 
 If nOpc == 5 
  If !Empty(__aMarkBrow)	
   If len(__aMarkBrow[1]) == 3 	
    aSort(__aMarkBrow,,,{|x,y| x[3] < y[3]})	
   Endif	
  Endif	
  HSPAHR15("HSPAHP12", __aMarkBrow)
 EndIf
 RestArea(aArea)
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao    ณHS_LEGHP12ณ Autor ณGilson da Silva        ณ Data ณ25/02/2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณ Define as Legendas utilizadas no Gera Fatura        	  		  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ NENHUM			                                         	        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno 	 ณ NIL				                                           	        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso	     ณ HSPAHP12                                          		   		  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_LEGHP12()
 Local aLegenda := {{"BR_BRANCO"  , OemToAnsi(STR0169)}, ; //"Controle de Contas"
                    {"BR_VERDE"   , OemToAnsi(STR0061)}, ; //"Conferencia"
                    {"BR_AMARELO" , OemToAnsi(STR0062)}, ; //"Gerado Faturamento"
                    {"BR_VERMELHO", OemToAnsi(STR0116)}, ; //"Lote Atribuido"
                    {"BR_MARROM"  , OemToAnsi(STR0170)}, ;     //"Gerado Faturas"
                    {"BR_AZUL"    , OemToAnsi(STR0171)}, ; //"Associado Extr.Conv."
                    {"BR_PRETO"   , OemToAnsi(STR0172)}, ; //"Liquidado"
                    {"BR_CINZA"   , OemToAnsi("Quitado")}}
 
 BrwLegenda(cCadastro, STR0063, aLegenda) //"Gera Faturamento"
Return(NIL)

// Grava campos das guias GCZ buscando do atendimento GCY 
Function HS_GrvDAtG()
                 
 If MsgYesNo(STR0137) //"Confirma processamento"
  Processa({|| FS_GrvDAtG() })
 EndIf 

Return(Nil)

Static Function FS_GrvDAtG()
 
 DbSelectArea("GCZ")
 DbSetOrder(1)
 DbSeek(xFilial("GCZ"))
 
 ProcRegua(RecCount())
 
 While !Eof() .And. GCZ->GCZ_FILIAL == xFilial("GCZ")
 
  IncProc("DATATE,ATENDI,LOCATE,CANCEL Guia " + GCZ->GCZ_NRSEQG)
  
  DbSelectArea("GCY")
  DbSetOrder(1)
  If DbSeek(xFilial("GCY") + GCZ->GCZ_REGATE)
  
   RecLock("GCZ", .F.)
    GCZ->GCZ_DATATE := GCY->GCY_DATATE
    GCZ->GCZ_ATENDI := GCY->GCY_ATENDI
    GCZ->GCZ_LOCATE := GCY->GCY_LOCATE
    GCZ->GCZ_CANCEL := IIf(GCY->GCY_TPALTA == "99", "1", "0")
   MsUnLock()
   
  EndIf
            
  DbSelectArea("GCZ")
  DbSkip()  
 End 
 
Return(Nil)                                                 

Function HS_RenDesp()
 
 If MsgYesNo(STR0137) //"Confirma processamento"
  Processa({|| FS_RenDesp() })
 EndIf 

Return(NIl)                   

Static Function FS_RenDesp()
 Local cSeqDes := "", nTSeqDes := 0, nRecCount := 0
 Local aAlias := {"GE5", "GE6", "GD7", "GE7"}, nFAlias := 0
 Local cDesSeqDes := "", cDesFilial := ""
 Local cSqlCnt := "", lContinua := .T., nUpdTran := 0
 
 For nFAlias := 1 To Len(aAlias)
 
  cSqlCnt := "SELECT COUNT(*) NRCOUNT FROM " + RetSqlName(aAlias[nFALias]) + " WHERE D_E_L_E_T_ <> '*' AND " + aAlias[nFALias] + "_FILIAL = '" + xFilial(aAlias[nFALias]) + "'"
  TCQuery cSqlCnt New Alias "RCNT"
  DbSelectArea("RCNT")

  nRecCount := RCNT->NRCOUNT
  
  DbCloseArea()
           
  DbSelectArea(aAlias[nFAlias])
  DbSetOrder(3)
  DbSeek(xFilial(aAlias[nFAlias]))    
   
  ProcRegua(nRecCount)
   
  cDesSeqDes := aAlias[nFAlias] + "->" + aAlias[nFAlias] + "_SEQDES"
  cDesFilial := aAlias[nFAlias] + "->" + aAlias[nFAlias] + "_FILIAL"
                             
  nTSeqDes := Len(&(cDesSeqDes))
  cSeqDes  := Replicate("0", nTSeqDes)
  
  lContinua := .T.
                      
  While lContinua
  
   Begin Transaction

    nUpdTran := 0     

    While (lContinua := (!Eof() .And. &(cDesFilial) == xFilial(aAlias[nFAlias]))) .And. nUpdTran <= 1024
     
     nUpdTran++
    
     cSeqDes := Soma1(cSeqDes, nTSeqDes)
     
     IncProc(STR0138 + aAlias[nFAlias] + "][" + cSeqDes + "][" + StrZero(nRecCount, 8) + "]") //"Renumerando ["
     
     RecLock(aAlias[nFAlias], .F.)
      &(cDesSeqDes) := cSeqDes
     MsUnLock()
    
     DbSkip()
    End  
    
   End Transaction 
   
  End 
 Next                      
 
 HS_MsgInf(STR0139, STR0016, STR0140) //"Delete os registros controladores da numeracao automatica dos arquivos GE5, GE6, GE7 e GD7 dos arquivos SXE e SXF"###"Aten็ใo"###"Renumeracao finalizada"
  
Return(Nil)

Function HS_GSGE2GD()

 If MsgYesNo(STR0137) //"Confirma processamento"
  Processa({|| FS_GSGE2GD() })
 EndIf 

Return(Nil)                   

Static Function FS_GSGE2GD()
 Local cSqlCnt := "", lContinua := .T., nUpdTran := 0
 Local nFAlias := 0, nRecCount := 0, nRecAtu := 0, nLenSeqFat := 0, cFilialFat := ""
 Local aAlias := {{"GD5", "GE5", "GE5->GE5_REGATE + GE5->GE5_NRSEQG + GE5->GE5_CODDES + Space(Len(GD5->GD5_SEQGE5))"                  , "GD5->GD5_SEQGE5", "GE5->GE5_SEQDES"}, ;
                  {"GD6", "GE6", "GE6->GE6_REGATE + GE6->GE6_NRSEQG + GE6->GE6_CODDES + Space(Len(GD6->GD6_SEQGE6))"                  , "GD6->GD6_SEQGE6", "GE6->GE6_SEQDES"}, ;
                  {"GD7", "GE7", "GE7->GE7_REGATE + GE7->GE7_NRSEQG + GE7->GE7_CODDES + GE7->GE7_CODATO + Space(Len(GD7->GD7_SEQGE7))", "GD7->GD7_SEQGE7", "GE7->GE7_SEQDES"}}
       
 For nFAlias := 1 To Len(aAlias) 
 
  cSqlCnt := "SELECT COUNT(*) NRCOUNT FROM " + RetSqlName(aAlias[nFAlias][2]) + " WHERE D_E_L_E_T_ <> '*' AND " + aAlias[nFAlias][2] + "_FILIAL = '" + xFilial(aAlias[nFAlias][2]) + "'"
  TCQuery cSqlCnt New Alias "RCNT"
  DbSelectArea("RCNT")

  nRecCount := RCNT->NRCOUNT
  
  DbCloseArea()
  
  DbSelectArea(aAlias[nFAlias][1])
  DbSetOrder(3)                                                  
   
  nLenSeqFat := Len(&(aAlias[nFAlias][4]))
   
  DbSelectArea(aAlias[nFAlias][2])
  DbSetOrder(1)
  DbSeek(xFilial(aAlias[nFAlias][2]))
   
  ProcRegua(nRecCount)
   
  cFilialFat := aAlias[nFAlias][2] + "->" + aAlias[nFAlias][2] + "_FILIAL"
   
  lContinua := .T.
  nRecAtu   := 0
                      
  While lContinua
  
   Begin Transaction
   
    nUpdTran  := 0
    While (lContinua := (!Eof() .And. &(cFilialFat) == xFilial(aAlias[nFAlias][2]))) .And. nUpdTran <= 1024
    
     nRecAtu++                                             
         
     IncProc(STR0158 + aAlias[nFAlias][1] + "][" + StrZero(nRecAtu, 8) + "][" + StrZero(nRecCount, 8) + "]") //"Gravando ["
                        
     DbSelectArea(aAlias[nFAlias][1])  
     If DbSeek(xFilial(aAlias[nFAlias][1]) + &(aAlias[nFAlias][3]) + Space(nLenSeqFat))
      nUpdTran++
      
      RecLock(aAlias[nFAlias][1], .F.)
       &(aAlias[nFAlias][4]) := &(aAlias[nFAlias][5])
      MsUnLock()
     EndIf
                       
     DbSelectArea(aAlias[nFAlias][2])
     DbSkip()
    End
  
   End Transaction
   
  End
   
 Next
Return(Nil)

Static Function FS_MatMed(cCodDes)
Local aAreaOld := GetArea()
Local cTipo := ""
 
 DbSelectArea("GBI")
 DBSetOrder(1)//1/GBI_PRODUT
 DbSeek(xFilial("GBI") + cCodDes)
 cTipo := GBI->GBI_TIPO

RestArea(aAreaOld)

Return(cTipo)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_TotDesLบAutor  ณDaniel Peixoto      บ Data ณ  24/04/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCalcula a qtd total da despesa lancada no periodo           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FS_TotDesL(cTipoMat, aMatDesp, cCodigo)
Local nTotDesLan := 0      
Local nCont      := 0

 For nCont := 1 To Len(aMatDesp)
  If aMatDesp[nCont, 1] == cCodigo .And. IIF(cTipoMat == "GD", EMPTY(aMatDesp[nCont, 6]), .T.)// nao conta os que pertencem a Proced Padr. 
   nTotDesLan += aMatDesp[nCont, IIF(cTipoMat == "GPP", 3, 2)]
  EndIf
 Next

Return(nTotDesLan)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GrvGEGGบAutor  ณDaniel Peixoto      บ Data ณ  11/10/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina de gravacao das despesas lancadas nos arquivos       บฑฑ
ฑฑบ          ณGE - Conta Aberta ou GG - coberto pelo pacote               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_GrvGEGG(cCodPro, cTab, cAliasGD, cAliasGEGG, cTipDes, aRetQtd)  
Local aAreaOld  := GetArea()
Local cPArqGD   := cAliasGD + "->" + PrefixoCpo(cAliasGD)
Local cPArqGEGG := cAliasGEGG + "->" + PrefixoCpo(cAliasGEGG)
Local cAliasGE  := STRTRAN(cAliasGD, "D", "E")
Local cCposNao  := cAliasGD+"_FILIAL/"+cAliasGD+"_SEQDES/"+cAliasGD+"_LOGARQ/"+cAliasGD+"_FATPAR/"+cAliasGD+"_CODPCO"  
Local nFieldGd  := 0        
Local aRValDes  := {}

 cCposNao += IIf(cTipDes == "0/1", "/GD5_SOLICI/GD5_ITESOL/GD5_QTDVOL/GD5_SEQGE5", ;
             IIF(cTipDes == "2"  , "/GD6_SEQGE6", ;
                                   "/GD7_SEQGE7/GD7_SLAUDO/GD7_CRMLAU/GD7_NMELAU") )

 If EMPTY(&(cPArqGD + "_SEQ"+cAliasGE)) 
  DbSelectArea(cAliasGEGG)
  &("M->"+cAliasGEGG+ "_SEQDES") := HS_VSxeNum(cAliasGEGG, "M->"+cAliasGEGG+"_SEQDES", IIF(cTab == "GE", 1, 2))
  ConfirmSx8()
 	
 	RecLock(cAliasGEGG,.T.)
   For nFieldGd := 1 To &(cAliasGD + "->(FCount())")
   	If !( &(cAliasGD + "->(FieldName("+ALLTRIM(STR(nFieldGd))+"))") $ cCposNao) 
   		&(cPArqGEGG + SubStr(&(cAliasGD + "->(FieldName("+ALLTRIM(STR(nFieldGd))+"))"), 4)) := &(cAliasGD + "->&(FieldName("+ALLTRIM(STR(nFieldGd))+"))") 
   	EndIf
   Next
 	
 	 &(cPArqGEGG + "_FILIAL") := xFilial(cAliasGEGG)
   &(cPArqGEGG + "_SEQDES") := &("M->"+cAliasGEGG+"_SEQDES")
   If cTab == "GG"
    &(cPArqGEGG + "_SEQGE7") := cSeqPct 	 
   EndIf
   If cAliasGD == "GD7" //Grava Repasse
    aRValDes := HS_RValPr(&(cPArqGD + "_CODDES"), GCZ->GCZ_CODPLA, GCY->GCY_LOCATE, Time(), "2", &(cPArqGD + "_CODCRM"), , {GCY->GCY_ATENDI, GCY->GCY_ATORIG, GCY->GCY_IDADE},, &(cPArqGD + "_DATDES") )					 
    If aRValDes[9][14] > 0 // Caso o credenciamento possua valor fixo de repasse ou por tabela de pre็o diferente
     &(cPArqGEGG + "_VALREP") := &(cPArqGD + "_QTDDES") * aRValDes[9][14]
    ElseIf aRValDes[9][aRValDes[11]] > 0 // Caso o credenciamento possua coeficiente fixo de repasse
     &(cPArqGEGG + "_VALREP") := (&(cPArqGD + "_QTDDES") * (aRValDes[2][11] * aRValDes[9][aRValDes[11]]))
    Else // Repasse por percentual
     &(cPArqGEGG + "_VALREP") := (&(cPArqGD + "_QTDDES") * ((aRValDes[2][1][1] * aRValDes[9][aRValDes[10]]) / 100))
    EndIf 
    &(cPArqGEGG + "_CODCON") := GCZ->GCZ_CODCON 
   EndIf 
  	&(cPArqGEGG + "_CODPCO") := cCodPro
 	 &(cPArqGEGG + "_QTDDES") := aRetQtd[IIF(cTab == "GE", 2, 1)]
  	&(cPArqGEGG + "_LOGARQ") := HS_LogArq()
 	MsUnlock()
  	
  //Grava nos GDs a SEQDES dos GEs/GGs qdo s๓ tiver GE ou GG e se tiver as duas grava s๓ na GG(depois de gravar as GEs)
  If aRetQtd[1] == 0 .Or. aRetQtd[2] == 0 .Or. (aRetQtd[1] > 0 .And. aRetQtd[2] > 0 .And. cTab == "GG") 
   DbSelectArea(cAliasGD) 
   RecLock(cAliasGD, .F.)
    &(cPArqGD + "_SEQ"+cAliasGE) := IIF(cTab == "GE", &("M->"+cAliasGEGG+"_SEQDES"), cSeqPct)
    &(cPArqGD + "_CODPCO")       := cCodPro 
   MsUnLock()  			
  EndIf 
 EndIf 

 RestArea(aAreaOld)
 
Return(Nil)  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GrvProPบAutor  ณDaniel Peixoto      บ Data ณ  26/04/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGrava todas despesas lan็adas na guia  pertencentes ao proc.บฑฑ
ฑฑบ          ณPadrao passado no parametro, menos o Proc. principal        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_GrvProP(cCodPro, cTipTab, cNrSeqG, cCodPct, cSeqPrinc, aQtdPrPri)
Local aAreaOld  := GetArea()
Local aVetAlias := {{"GD5", "GE5","GG5", "0/1", "0"}, {"GD6", "GE6", "GG6", "2", "2"}, {"GD7", "GE7", "GG7", "3", "1"}}
Local aVetPArq  := {{"GD5->GD5"}, {"GD6->GD6"}, {"GD7->GD7"}}
Local aRetQtd   := {0, 0}
Local nCont     := 0

 For nCont := 1 To 3
 	DbSelectArea(aVetAlias[nCont, 1])
  DBSetOrder(2)//2/NRSEQG
  If DbSeek(xFilial(aVetAlias[nCont, 1]) + cNrSeqG)
   While !EOF() .And. &(aVetPArq[nCont,1] + "_FILIAL") == xFilial(aVetAlias[nCont, 1]) .And. &(aVetPArq[nCont,1] + "_NRSEQG") == cNrSeqG 
    If &(aVetPArq[nCont,1] + "_CODPCT") == cCodPct .And. &(aVetPArq[nCont,1] + "_SEQDES") <> cSeqPrinc //Grava todos itens do pacote menos o pricipal que ja foi gravado
     aRetQtd[1] := IIF(cTipTab == "GE", 999, FS_QtdProP("GG", cCodPct, &(aVetPArq[nCont,1] + "_CODDES"), aVetAlias[nCont, 5], &(aVetPArq[nCont,1] + "_QTDDES"), aQtdPrPri)) //inclusas no pacote
     aRetQtd[2] := IIF(cTipTab == "GE", FS_QtdProP("GE", cCodPct, &(aVetPArq[nCont,1] + "_CODDES"), aVetAlias[nCont, 5], &(aVetPArq[nCont,1] + "_QTDDES"), aQtdPrPri), 999) //excedidas 
    	FS_GrvGEGG(cCodPro, cTipTab, aVetAlias[nCont, 1], aVetAlias[nCont, IIF(cTipTab == "GE", 2, 3)], aVetAlias[nCont, 4], aRetQtd)
    EndIf	
    DbSelectArea(aVetAlias[nCont, 1])
    DBSkip()
   EndDo
  EndIf
 Next
 
 RestArea(aAreaOld)

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_ProPLanบAutor  ณDaniel Peixoto      บ Data ณ  10/08/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna se existe o procediemnto/taxa principal do          บฑฑ
ฑฑบ          ณProcedimento Padrao lan็ado na guia                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณ ExpC01 - Numero Sequencial da Guia                  					  ณฑฑ
ฑฑณ          ณ ExpC02 - Codigo do Procedimento Padrao       		        		  ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_ProPLan(cNrSeqG, cCodPct)
Local aAreaOld := GetArea()
Local nCont    := 0
Local lRet     := .F.
Local aVetAlias:= {{"GD6","GD6->GD6","GA1->GA1_CODTXD"}, {"GD7","GD7->GD7","GA1->GA1_CODPRO"}}

Default cCodPct := ""

 If !EMPTY(cCodPct)
  For nCont := 1 To 2
   DbSelectArea("GA1")
   DBSetOrder(1)//1/CODPCT
   If DbSeek(xFilial("GA1") + cCodPct)  
    DbSelectArea(aVetAlias[nCont, 1])
    DBSetOrder(2)//2/NRSEQG
    If DbSeek(xFilial(aVetAlias[nCont, 1]) + cNrSeqG)
     While !EOF() .And. &(aVetAlias[nCont, 2] + "_FILIAL") == xFilial(aVetAlias[nCont, 1]) .And. &(aVetAlias[nCont, 2] + "_NRSEQG") == cNrSeqG
      If &(aVetAlias[nCont, 2] + "_CODPCT") == cCodPct .And. &(aVetAlias[nCont, 2] + "_CODDES") == &(aVetAlias[nCont, 3])
       RestArea(aAreaOld)
       Return(.T.)
      EndIf	
      DBSkip()
     EndDo
    EndIf
   EndIf 
  Next 
 EndIf 

 RestArea(aAreaOld)
 
Return(lRet)


Static Function FS_CpoObrP(aColsPct)
Local nCont := 0

For nCont := 1 to Len(aColsPct)
 If EMPTY(aColsPct[nCont, n_CodPro]) .Or. EMPTY(aColsPct[nCont, n_DatIni]) .Or. ;
    EMPTY(aColsPct[nCont, n_DatFin]) 
  HS_MsgInf(STR0184,STR0142, STR0161) //"Campo obrigat๓rio em branco, Aba [Pacote]"###"Atencao"###"Faturamento por Pacote"
  Return(.F.)  	
 EndIf
Next

Return(.T.)

Static Function FS_CpoObrI(aColsInt)
Local nCont := 0

For nCont := 1 to Len(aColsInt)
 If !EMPTY(aColsInt[nCont, n_CodProI]) .And. (EMPTY(aColsInt[nCont, n_DatIniI]) .Or. ;
    EMPTY(aColsInt[nCont, n_HorIniI]) .Or. EMPTY(aColsInt[nCont, n_DatFinI]) .Or. ;
    EMPTY(aColsInt[nCont, n_HorFinI]) .Or. EMPTY(aColsInt[nCont, n_CodLocI]))      
  HS_MsgInf(STR0185,STR0142, STR0161) //"Campo obrigat๓rio em branco, Aba [Intercorr๊ncia]"###"Atencao"###"Faturamento por Pacote"
  Return(.F.)  	
 EndIf
Next

Return(.T.)

Static Function FS_CrmPct(aColsPct)
 Local aAreaOld := GetArea()
 Local nCont    := 0

 For nCont := 1 to Len(aColsPct)
  If !EMPTY(aColsPct[nCont, n_CodCrm]) .And. EMPTY(HS_IniPadR("SRA", 11, aColsPct[nCont, n_CodCrm], "RA_CODIGO",, .F.)) 
   HS_MsgInf(STR0191, STR0016, STR0161) //"CRM do m้dico nใo encontrado"###"Aten็ใo"###"Faturamento por Pacote"
   Return(.F.)  	
  EndIf
 Next

 RestArea(aAreaOld)

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออหออออออออออหอออออออหออออออออออออออออออออหออออออหอออออออออออออปฑฑ
ฑฑบFuncao    บHS_HP12Traบ Autor บ Cibele Peria       บ Data บ 24/02/2006  บฑฑ
ฑฑฬออออออออออฮออออออออออสอออออออสออออออออออออออออออออสออออออสอออออออออออออนฑฑ
ฑฑบDescricao บ Rotina de transferencia de despesas entre guias de um mes- บฑฑ
ฑฑบ          บ mo atendimento.                                            บฑฑ
ฑฑศออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_HP12Tra()
 Local aArea := GetArea()
 Local oDlgTra
 Local oDatIni, oDatFin
 Local dDatIni:= dDataBase, dDatFin := dDataBase
 Local oTraMat, lTraMat := .T.
 Local oTraMed, lTraMed := .T.
 Local oTraRes, lTraRes := .T.
 Local oTraTax, lTraTax := .T.
 Local oTraDia, lTraDia := .T.
 Local oTraPro, lTraPro := .T.
 Local oNrSeqG, cNrSeqG_Pa := Space(Len(GCZ->GCZ_NRSEQG))
 Local cCodPla_Pa := ""
 Local nOpcTra := 0
 Local cNrSeqG_De   := GCZ->GCZ_NRSEQG
 Local cCodPla_De   := GCZ->GCZ_CodPla
  
 Private cGCZRegAte := GCZ->GCZ_REGATE  //Variavel utilizada na funcao HS_FilGCZ (Filtro da consulta padrao GCZ)
 
 If !(GCZ->GCZ_STATUS $ "0/1")
  HS_MsgInf(STR0145, STR0016, STR0111) //"Esta guia ja foi faturada e nao pode ser alterada"
  RestArea(aArea)
  Return(.F.)
 Endif
 
 DEFINE MSDIALOG oDlgTra TITLE STR0111 From 000, 000 To 210, 390	Of oMainWnd Pixel //"Transferencia de despesas entre guias de mesmo atendimento"
  @ 017, 005 Say STR0083 Of oDlgTra Pixel //"Data Inicial"
  @ 015, 035 MSGet oDatIni Var dDatIni Picture "@D" Of oDlgTra Pixel
  
  @ 017, 085 Say STR0084 Of oDlgTra Pixel //"Data Final"
  @ 015, 115 MSGet oDatFin Var dDatFin Picture "@D" Of oDlgTra Pixel
  
  @ 040, 005 CheckBox oTraMat Var lTraMat Prompt STR0025 Size 50, 10 Of oDlgTra PIXEL //"Materiais"
  @ 040, 065 CheckBox oTraMed Var lTraMed Prompt STR0026 Size 50, 10 Of oDlgTra PIXEL //"Medicamentos"
  @ 040, 125 CheckBox oTraRes Var lTraRes Prompt STR0085 Size 50, 10 Of oDlgTra PIXEL //"Res/Frigobar"
  
  @ 055, 005 CheckBox oTraTax Var lTraTax Prompt STR0086 Size 50, 10 Of oDlgTra PIXEL //"Taxas"
  @ 055, 065 CheckBox oTraDia Var lTraDia Prompt STR0087 Size 50, 10 Of oDlgTra PIXEL //"Diarias"
  @ 055, 125 CheckBox oTraPro Var lTraPro Prompt STR0028 Size 50, 10 Of oDlgTra PIXEL //"Procedimentos"
  
  @ 077, 005 Say STR0090 Of oDlgTra Pixel //"Para guia ?"
  @ 075, 035 MSGet oNrSeqG  Var cNrSeqG_Pa F3 "GCZ001" Picture "@!" Of oDlgTra Pixel
  
 ACTIVATE MSDIALOG oDlgTra CENTERED ON INIT EnchoiceBar(oDlgTra, {|| nOpcTra := 1, IIf(HS_P12VTra(GCZ->GCZ_NRSEQG, cNrSeqG_Pa), oDlgTra:End(), nOpcTra := 9)}, ;
                                                                 {|| nOpcTra := 0, oDlgTra:End()})

 If nOpcTra == 1
  MsgRun(STR0149,, {||HS_P12ATra(cNrSeqG_De, cNrSeqG_Pa, cCodPla_De, GCZ->GCZ_CodPla, dDatIni, dDatFin, lTraMat, lTraMed, lTraRes, lTraTax, lTraDia, lTraPro)}) //"Transferencia em execucao. Aguarde..."
 EndIf

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออหออออออออออหอออออออหออออออออออออออออออออหออออออหอออออออออออออปฑฑ
ฑฑบFuncao    บHS_P12VTraบ Autor บ Cibele Peria       บ Data บ 24/02/2006  บฑฑ
ฑฑฬออออออออออฮออออออออออสอออออออสออออออออออออออออออออสออออออสอออออออออออออนฑฑ
ฑฑบDescricao บ Validacao das guias informadas na transferencia            บฑฑ
ฑฑศออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_P12VTra(cNrSeqG_De, cNrSeqG_Pa)
 Local aArea := GetArea()

 If Empty(cNrSeqG_Pa)
  HS_MsgInf(STR0146, STR0016, STR0111) //"Por favor, informe o codigo da guia de destino"
  Return(.F.)
 Endif 
 
 If cNrSeqG_De == cNrSeqG_Pa
  HS_MsgInf(STR0150, STR0016, STR0111) //"O codigo da guia de destino informado e o mesmo do da guia de origem"
  Return(.F.)
 Endif 

 DbSelectArea("GCZ")
 DbSetOrder(1)
 If !DbSeek(xFilial("GCZ") + cNrSeqG_Pa)
  HS_MsgInf(STR0144, STR0016, STR0111) //"Guia nao encontrada"
  RestArea(aArea)
  Return(.F.)
 Endif
 
 If !(GCZ->GCZ_STATUS $ "0/1")
  HS_MsgInf(STR0145, STR0016, STR0111) //"Esta guia ja foi faturada e nao pode ser alterada"
  RestArea(aArea)
  Return(.F.)
 Endif

 If GCZ->GCZ_REGATE <> cGCZRegAte
  HS_MsgInf(STR0147 + cGCZRegAte, STR0016, STR0111) //"A guia de destino informada nao e do atendimento "
  RestArea(aArea)
  Return(.F.)
 Endif
 
 RestArea(aArea) 
Return(.T.)  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออหออออออออออหอออออออหออออออออออออออออออออหออออออหอออออออออออออปฑฑ
ฑฑบFuncao    บHS_P12ATraบ Autor บ Cibele Peria       บ Data บ 24/02/2006  บฑฑ
ฑฑฬออออออออออฮออออออออออสอออออออสออออออออออออออออออออสออออออสอออออออออออออนฑฑ
ฑฑบDescricao บ Atualizacao da transferencia                               บฑฑ
ฑฑศออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_P12ATra(cNrSeqG_De, cNrSeqG_Pa, cCodPla_De, cCodPla_Pa, dDatIni, dDatFin, lTraMat, lTraMed, lTraRes, lTraTax, lTraDia, lTraPro)
 Local aArea     := GetArea()
 Local cTipo     := ""
 Local nForDes   := 0
 Local aDespesas := {}
 Local aRValDes  := {}
 Local cAlias    := ""
 Local cPref     := "" 
 
 Begin Transaction
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ  Transferencia das despesas de Material, Medicamento e Rest/Frigobar (GD5)  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 If lTraMat .Or. lTraMed .Or. lTraRes
  DbSelectArea("GD5")
  DbSetOrder(2) //GD5_FILIAL+GD5_NRSEQG+DTOS(GD5_DATDES)
  DbSeek(xFilial("GD5") + cNrSeqG_De + DToS(dDatIni), .T.)

  While !Eof() .And. GD5->GD5_FILIAL == xFilial("GD5") .And. GD5->GD5_NRSEQG == cNrSeqG_De .And. DToS(GD5->GD5_DATDES) <= DToS(dDatFin)
   cTipo := HS_IniPadr("GBI", 1, GD5->GD5_CODDES, "GBI_TIPO") 
   If (cTipo == "0" .And. lTraMat) .Or. (cTipo == "1" .And. lTraMed) .Or. (cTipo == "2" .And. lTraRes)
    aAdd(aDespesas, {"GD5", GD5->(RecNo())})
   Endif
   DbSkip()
  End
 Endif
 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ  Transferencia das despesas de Taxas e diarias (GD6)                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 If lTraTax .Or. lTraDia
  DbSelectArea("GD6")
  DbSetOrder(2) //GD6_FILIAL+GD6_NRSEQG+DTOS(GD6_DATDES)
  DbSeek(xFilial("GD6") + cNrSeqG_De + DToS(dDatIni), .T.)

  While !Eof() .And. GD6->GD6_FILIAL == xFilial("GD6") .And. GD6->GD6_NRSEQG == cNrSeqG_De .And. DToS(GD6->GD6_DATDES) <= DToS(dDatFin)
   cTipo := HS_IniPadr("GAA", 1, GD6->GD6_CODDES, "GAA_TIPDES")
   If (cTipo == "2" .And. lTraTax) .Or. (cTipo == "7" .And. lTraDia)
    aAdd(aDespesas, {"GD6", GD6->(RecNo())})
   Endif
   DbSkip()
  End
 Endif
 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ  Transferencia das despesas de procedimentos (GD7)                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 If lTraPro
  DbSelectArea("GD7")
  DbSetOrder(2) //GD7_FILIAL+GD7_NRSEQG+DTOS(GD7_DATDES)
  DbSeek(xFilial("GD7") + cNrSeqG_De + DToS(dDatIni), .T.)
                   
  While !Eof() .And. GD7->GD7_FILIAL == xFilial("GD7") .And. GD7->GD7_NRSEQG == cNrSeqG_De .And. DToS(GD7->GD7_DATDES) <= DToS(dDatFin)
   aAdd(aDespesas, {"GD7", GD7->(RecNo())})
   DbSkip()
  End
 Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Atualizacao das tabelas                                                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 For nForDes := 1 to len(aDespesas)
  cAlias := aDespesas[nForDes, 1]
  cPref  := PrefixoCpo(cAlias) + "->" + cAlias
  
  DbSelectArea(cAlias)
  DbGoto(aDespesas[nForDes, 2])

  RecLock(cAlias, .F.)
   &(cPref + "_NRSEQG") := cNrSeqG_Pa

   If cCodPla_De <> cCodPla_Pa
    
    aRValDes := 	IIf(cAlias == "GD5", 	HS_RValMM(cCodPla_Pa, GD5->GD5_CODDES, HS_IniPadr('GCS', 1, GD5->GD5_CODLOC, "GCS_ARMSET"),, GD5->GD5_DATDES), ;
                	IIf(cAlias == "GD6", 	HS_RValTD(GD6->GD6_CODDES, cCodPla_Pa, GD6->GD6_CODDES,, GD6->GD6_DATDES), ;
                                     		HS_RValPr(GD7->GD7_CODDES, cCodPla_Pa, GD7->GD7_CODLOC, GD7->GD7_CODDES, GD7->GD7_URGDES, GD7->GD7_CODCRM, GD7->GD7_CODATO, {HS_IniPadr('GCY', 1, cGCZRegAte, "GCY_ATENDI",, .F.), GCY->GCY_ATORIG, GCY->GCY_IDADE},, GD7->GD7_DATDES, GD7->GD7_INCIDE)))
   
    &(cPref + "_VALDES") := aRValDes[2]
    &(cPref + "_PCUDES") := aRValDes[3]
    &(cPref + "_GLODES") := IIf(aRValDes[4][1], "2", "0")
    &(cPref + "_LOGARQ") := HS_LogArq()
    &(cPref + "_FATPAR") := aRValDes[4][2]

    If     cAlias == "GD5"
     &(cPref + "_CODPRO") := aRValDes[9]
     &(cPref + "_DESPRO") := aRValDes[10]
    ElseIf cAlias == "GD6" 
     &(cPref + "_CODTXC") := aRValDes[7]
     &(cPref + "_DESTXC") := aRValDes[8]
    Else
     GD7->GD7_CODPRE := aRValDes[14]
     GD7->GD7_COEFAM := aRValDes[2][1][2]
     GD7->GD7_URGDES := aRValDes[2][14]
     GD7->GD7_COECHP := aRValDes[2][10]
     GD7->GD7_QTDCHP := aRValDes[2][11]
     GD7->GD7_PGTMED := aRValDes[9][1]
     GD7->GD7_COECHM := aRValDes[9][aRValDes[11]]
     GD7->GD7_REPAMB := aRValDes[9][aRValDes[10]]
     
     If cMV_AteSus == "S" // Se atende SUS
      If GCZ->GCZ_CODPLA == __cCodBPA // Se atende SUS e o tipo de plano eh BPA
       GD7->GD7_CDGATE := aRValDes[15][2][1]
       GD7->GD7_CDTATE := aRValDes[15][3][1]
      EndIf
      If GCZ->GCZ_CODPLA == __cCodBPA .Or. GCZ->GCZ_CODPLA == __cCodPAC  // Se atende SUS e eh BPA ou APAC
       GD7->GD7_CDAPRO := aRValDes[15][1][1]
       GD7->GD7_CODCID := aRValDes[15][4][1]
      EndIf
     EndIf               
  			
     If     aRValDes[9][14] > 0 // Caso o credenciamento possua valor fixo de repasse ou por tabela de pre็o diferente
      GE7->GE7_VALREP := GD7->GD7_QTDDES * aRValDes[9][14]
     ElseIf aRValDes[9][aRValDes[11]] > 0 // Caso o credenciamento possua coeficiente fixo de repasse
      GE7->GE7_VALREP := GD7->GD7_QTDDES * ( (aRValDes[2][11] * aRValDes[9][aRValDes[11]]) )
     Else // Repasse por percentual
      GE7->GE7_VALREP := GD7->GD7_QTDDES * ( ((aRValDes[2][1][1] * aRValDes[9][aRValDes[10]]) / 100) )
     EndIf 
     
     GD7->GD7_VCUSOP := aRValDes[2][2]
     GD7->GD7_VFILME := aRValDes[2][3] 
     GD7->GD7_CODPRT := aRValDes[2][15]
     GD7->GD7_DESPRT := aRValDes[2][18]
    Endif
   Endif
   
  MsUnLock()
  
 Next nForDes

 End Transaction
   
 RestArea(aArea)
Return()

Static Function FS_ExluiDes(cNrSeqg)
 Local cAliasOld := Alias()
 Local aDespGe := {{"GE5", 2}, {"GE6", 2}, {"GE7", 2}, {"GG5", 3}, {"GG6", 3}, {"GG7", 3}}
 Local nForGe := 0
 
 For nForGe := 1 To Len(aDespGe)
  DbSelectArea(aDespGe[nForGe, 1])
  DbSetOrder(aDespGe[nForGe, 2])
  While DbSeek(xFilial(aDespGe[nForGe, 1]) + cNrSeqG)
   RecLock(aDespGe[nForGe, 1], .F., .F.)
    DBDelete()
   MsUnLock() 
   WriteSx2(aDespGe[nForGe, 1])
    
   DbSkip()
  End
 Next
 DbSelectArea(cAliasOld)
Return(Nil)

Static Function FS_ExluiPct(cNrSeqG)
Local cAliasOld := Alias()
 Local aDespGd := {{"GD5", 2, "GD5->GD5_", "GE5"}, ;
                   {"GD6", 2, "GD6->GD6_", "GE6"}, ;
                   {"GD7", 2, "GD7->GD7_", "GE7"}}
 Local nForGd := 0
 
 For nForGd := 1 To Len(aDespGd)
  DbSelectArea(aDespGd[nForGd, 1])
  DbSetOrder(aDespGd[nForGd, 2])
  DbSeek(xFilial(aDespGd[nForGd, 1]) + cNrSeqG)
  While !Eof() .And. ;
        &(aDespGd[nForGd, 3] + "FILIAL") == xFilial(aDespGd[nForGd, 1]) .And. ;
        &(aDespGd[nForGd, 3] + "NRSEQG") == cNrSeqG
                      
   RecLock(aDespGd[nForGd, 1], .F.)
    &(aDespGd[nForGd, 3] + "SEQ" + aDespGd[nForGd, 4]) := Space(Len(GD5->GD5_SEQGE5))
    &(aDespGd[nForGd, 3] + "CODPCO")                    := Space(Len(GD5->GD5_CODPCO))
   MsUnLock() 
       
   DbSkip()
  End
 Next
 DbSelectArea(cAliasOld)
Return(Nil) 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GravRELบAutor  ณEduardo Alves       บ Data ณ  05/16/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEsta fun็ใo ้ utilizada no Programa de Gerar o 			          บฑฑ
ฑฑบ          ณFaturamento e Gera็ใo Parcial do Faturamento, para gravar   บฑฑ
ฑฑบ          ณos Relacionamento UNICOS.                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ HS_HP12fat(), FS_GerPar()                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿

lAteSUS := .T. - Atende SUS / .F. - Nใo Atende SUS
cAlias		:= GD7 ou GE7
cCodDES	:= Codigo do Procedimento
aPar				:= Vetor contendos os dados do SUS (HS_VMVSUS)

*/
Static Function FS_GravREL(lAteSUS, cAlias, cCodDES, aPar)

Local aVetINI 	:= {}
Local cPref 			:= cAlias + "->" + PrefixoCpo(cAlias)

/* Grava Relacionamentos Unicos na GE7 */
If lAteSUS
	aVetINI := HS_IniPSUS(cCodDES) // Parametros(Procedimento)
	If GCZ->GCZ_CODPLA == aPar[2][2]
		&(cPref + "_CDAPRO") := IIf( Empty(&(cPref + "_CDAPRO")), aVetINI [1][1], &(cPref + "_CDAPRO")) // Atividade Profissional
		&(cPref + "_CDGATE") := IIf( Empty(&(cPref + "_CDGATE")), aVetINI [2][1], &(cPref + "_CDGATE")) // Grupo de Atendimento
		&(cPref + "_CDTATE") := IIf( Empty(&(cPref + "_CDTATE")), aVetINI [3][1], &(cPref + "_CDTATE")) // Tipo de Atendimento
 	&(cPref + "_CODCID") := IIf( Empty(&(cPref + "_CODCID")), aVetINI [4][1], &(cPref + "_CODCID")) // CID
	ElseIf GCZ->GCZ_CODPLA == aPar[3][2]  
		&(cPref + "_CDAPRO") := IIf( Empty(&(cPref + "_CDAPRO")), aVetINI [1][1], &(cPref + "_CDAPRO")	)	// Atividade Profissional
		&(cPref + "_CODCID") := IIf( Empty(&(cPref + "_CODCID")), aVetINI [4][1], &(cPref + "_CODCID")) // CID
	ElseIf GCZ->GCZ_CODPLA == aPar[4][2]
		
	EndIf
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_VldPct บAutor  ณDaniel Peixoto      บ Data ณ  26/05/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValidacao do codigo do pacote                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HS_VldPct(lVldConv)
 Local lRet  := .T.
 Local aArea := GetArea()
 Default lVldConv   := .T.
 
 If ReadVar() == "M->HSP_CODPRO"
  If !(lRet := HS_SeekRet("GA7", "M->HSP_CODPRO", 1, .f., "HSP_DESPRO", "GA7_DESC",,, .T.))
   HS_MsgInf(STR0160, STR0016, STR0161) //"Pacote nใo encontrado"###"Aten็ใo"###"Faturamento por Pacote"
  ElseIf lVldConv .And. EMPTY(HS_IniPadr("GP0", 1, M->HSP_CODPRO + GCZ->GCZ_CODCON, "GP0_CODPRO",, .F.))
   HS_MsgInf(STR0162 + GCZ->GCZ_CODCON + STR0163, STR0016, STR0161) //"Pacote nใo encontrado no convenio ["###"] utilizado na guia"###"Aten็ใo"###"Faturamento por Pacote"
   lRet := .F.
  Else
   DbSelectArea("GCY")
   DbSetOrder(1)
   DbSeek(xFilial("GCY") + GCZ->GCZ_REGATE)
   lRet := HS_VldISPr(M->HSP_CODPRO , GCY->GCY_DTNASC, GCY->GCY_SEXO) 
  EndIf 
 
 ElseIf ReadVar() == "M->HSPCODPROI" //Valida os pacotes na intercorrencia
  If !(lRet := HS_SeekRet("GA7", "M->HSPCODPROI", 1, .f., "HSPDESPROI","GA7_DESC",,, .T.))
   HS_MsgInf(STR0160, STR0016, STR0161) //"Pacote nใo encontrado"###"Aten็ใo"###"Faturamento por Pacote"
  ElseIf lVldConv .And. EMPTY(HS_IniPadr("GP0", 1, M->HSPCODPROI + GCZ->GCZ_CODCON, "GP0_CODPRO",, .F.))
   HS_MsgInf(STR0162 + GCZ->GCZ_CODCON + STR0163, STR0016, STR0161) //"Pacote nใo encontrado no convenio ["###"] utilizado na guia"###"Aten็ใo"###"Faturamento por Pacote"
   lRet := .F. 
  ElseIf oInterc:aCols[oInterc:oBrowse:nAt , n_CntAbeI] == "1" 
   If aScan(oPct:aCols, {| aVet | aVet[n_CodPro] == M->HSPCODPROI}) == 0
    HS_MsgInf(STR0186 + CHR(10) + STR0187, STR0016, STR0161) //"Pacote nใo cadastrado na Aba [Pacote]."###"Para faturamento em conta aberta o pacote deverแ ser informado na aba [Pacote]"###"Aten็ใo"###"Faturamento por Pacote"
    lRet := .F.
   EndIf 
  ElseIf aScan(oPct:aCols, {| aVet | aVet[n_CodPro] == M->HSPCODPROI}) > 0 
   HS_MsgInf(STR0188, STR0016, STR0161) //"Pacote jแ cadastrado na Aba [Pacote]"###"Aten็ใo"###"Faturamento por Pacote"
   lRet := .F.
  Else
   DbSelectArea("GCY")
   DbSetOrder(1)
   DbSeek(xFilial("GCY") + GCZ->GCZ_REGATE)
   lRet := HS_VldISPr(M->HSP_CODPRO , GCY->GCY_DTNASC, GCY->GCY_SEXO) 
  EndIf
  
 ElseIf ReadVar() == "M->HSPCNTABEI"
  If !EMPTY(oInterc:aCols[oInterc:oBrowse:nAt , n_CodProI])
   If M->HSPCNTABEI == "1" 
    If aScan(oPct:aCols, {| aVet | aVet[n_CodPro] == oInterc:aCols[oInterc:oBrowse:nAt , n_CodProI]}) == 0
     HS_MsgInf(STR0186 + CHR(10) + STR0187, STR0016, STR0161) //"Pacote nใo cadastrado na Aba [Pacote]."###"Para faturamento em conta aberta o pacote deverแ ser informado na aba [Pacote]"###"Aten็ใo"###"Faturamento por Pacote"
     lRet := .F.
    EndIf
   ElseIf aScan(oPct:aCols, {| aVet | aVet[n_CodPro] == oInterc:aCols[oInterc:oBrowse:nAt , n_CodProI]}) > 0
    HS_MsgInf(STR0188, STR0016, STR0161) //"Pacote jแ cadastrado na Aba [Pacote]"###"Aten็ใo"###"Faturamento por Pacote"
    lRet := .F.
   EndIf
  EndIf
  
 EndIf
 RestArea(aArea)
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_VldDat บAutor  ณDaniel Peixoto      บ Data ณ  16/11/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValidacao das datas informadas nos pacotes e intercorrenciasบฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HS_VldDat()
 Local lRet := .T.

 If ReadVar() $ "M->HSP_DATINI/M->HSPDATINII" 
  If &(ReadVar()) < GCY->GCY_DATATE
   HS_MsgInf(STR0189, STR0016, STR0161) //"Data invแlida. Menor que a data do atendimento"###"Aten็ใo"###"Faturamento por Pacote"
   lRet := .F.
  ElseIf &(ReadVar()) > GCY->GCY_DATALT
   HS_MsgInf(STR0190, STR0016, STR0161) //"Data invแlida. Maior que a data da alta"###"Aten็ใo"###"Faturamento por Pacote"
   lRet := .F.   
  EndIf 

 ElseIf ReadVar() $ "M->HSP_DATFIN/M->HSPDATFINI"
  If &(ReadVar()) > GCY->GCY_DATALT
   HS_MsgInf(STR0190, STR0016, STR0161) //"Data invแlida. Maior que a data da alta"###"Aten็ใo"###"Faturamento por Pacote"
   lRet := .F.
  ElseIf &(ReadVar()) < GCY->GCY_DATATE
   HS_MsgInf(STR0189, STR0016, STR0161) //"Data invแlida. Menor que a data do atendimento"###"Aten็ใo"###"Faturamento por Pacote"
   lRet := .F.   
  EndIf 
 EndIf 

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_RIntCAbบAutor  ณDaniel Peixoto      บ Data ณ  01/09/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna um array com os intervalos existentes entre os      บฑฑ
ฑฑบ          ณperiodos informados pelos pacotes                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FS_RIntCAb()
 Local aRet    := {}, nForACols := 0
 Local dDatIni := GCY->GCY_DATATE

 For nForACols := 1 To LEN(oPct:aCols)
  If !EMPTY(oPct:aCols[nForACols, n_CodPro])
   If oPct:aCols[nForACols, n_DatIni] > dDatIni
    aADD(aRet, {dDatIni, oPct:aCols[nForACols, n_DatIni] - 1})
    dDatIni := oPct:aCols[nForACols, n_DatFin] + 1 
   Else
    dDatIni := oPct:aCols[nForACols, n_DatFin] + 1    
   EndIf 
  EndIf 
	Next	
	If GCY->GCY_DATALT > dDatIni
 	aADD(aRet, {dDatIni, GCY->GCY_DATALT})
	EndIf

Return(aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_QtdProPบAutor  ณDaniel Peixoto      บ Data ณ  01/10/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina que retorna a quantidade proporcional dos itens      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_QtdProP(cTipo, cCodPct, cCodDes, cOriDes, nQtdGDLanc, aQtdPrinc)
Local aAreaOld  := GetArea()
Local nQtd := 0 , nQtdProP := 0;

 DbSelectArea("GA1")
 DBSetOrder(1)//1/CODPCT
 DbSeek(xFilial("GA1") + cCodPct)
 
 DbSelectArea("GA2")
 DBSetOrder(1)//1/CODPCT
 If DbSeek(xFilial("GA2") + GA1->GA1_CODPCT)
  While !EOF() .And. xFilial("GA2") == GA2->GA2_FILIAL .And. GA2->GA2_CODPCT == GA1->GA1_CODPCT
   If GA2->GA2_CODCPC == PadR(AllTrim(GA1->GA1_CODPRO), Len(GA2->GA2_CODCPC)) .Or. ;
      GA2->GA2_CODCPC == PadR(AllTrim(GA1->GA1_CODTXD), Len(GA2->GA2_CODCPC))  //Proc./Tax. Principal
    nQtdProP := GA2->GA2_QTDAPL
    Exit
   EndIf
   DbSkip()
  EndDo  
  If DbSeek(xFilial("GA2") + GA1->GA1_CODPCT + PadR(AllTrim(cCodDes), Len(GA2->GA2_CODCPC)) + cOriDes)
   nQtd := IIF(cTipo == "GG", aQtdPrinc[1], aQtdPrinc[2]) * IIF(nQtdProP > GA2->GA2_QTDAPL, GA2->GA2_QTDAPL, GA2->GA2_QTDAPL / nQtdProP)
  EndIf
 EndIf 
  
RestArea(aAreaOld)

Return(nQtd)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_ProPrinบAutor  ณDaniel Peixoto      บ Data ณ  20/09/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna se a despesa ้ um procediemnto/taxa principal do    บฑฑ
ฑฑบ          ณProcedimento Padrao                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณ ExpC01 - Codigo do Procedimento Padrao      	    				      ณฑฑ
ฑฑณ          ณ ExpC02 - Codigo da Despesa                   				       	  ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_ProPrin(cCodPct, cCodDes)
Local aAreaOld  := GetArea()
Local lRet := .F.

 DbSelectArea("GA1")
 DBSetOrder(1)//1/CODPCT
 If DbSeek(xFilial("GA1") + cCodPct) .And. (GA1->GA1_CODPRO == cCodDes .Or. GA1->GA1_CODTXD == cCodDes)  //Proc./Tax. Principal
  lRet := .T.
 EndIf
  
 RestArea(aAreaOld)

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_LanDspDบAutor  ณDaniel Peixoto      บ Data ณ  20/09/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLan็a todas as despesas (Mat/Med,tax/Dia e proc.) em conta  บฑฑ
ฑฑบ          ณaberta do mesmo dia e no mesmo setor da despesa passada no  บฑฑ
ฑฑบ          ณparametro                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_LanDspD(cNrSeqG, cSeqDes, dDatDes, cCodLoc)
Local aAreaOld  := GetArea()
Local nCont     := 0
Local aVetAlias := {{"GD5", "GD5->GD5", "GE5", "0/1"}, {"GD6", "GD6->GD6", "GE6", "2"}, {"GD7", "GD7->GD7", "GE7", "3"}}

 For nCont := 1 To 3
  DbSelectArea(aVetAlias[nCont, 1])
  DBSetOrder(2)//2/NRSEQG + DATDES
  If DbSeek(xFilial(aVetAlias[nCont, 1]) + cNrSeqG)
   While !EOF() .And. &(aVetAlias[nCont, 2] + "_FILIAL") == xFilial(aVetAlias[nCont, 1]) .And. &(aVetAlias[nCont, 2] + "_NRSEQG") == cNrSeqG
    If &(aVetAlias[nCont, 2] + "_SEQDES") <> cSeqDes .And. &(aVetAlias[nCont, 2] + "_DATDES") == dDatDes .And. &(aVetAlias[nCont, 2] + "_CODLOC") == cCodLoc ;
       .And. EMPTY(&(aVetAlias[nCont, 2] + "_CODPCT"))
     FS_GrvGEGG("", "GE", aVetAlias[nCont, 1], aVetAlias[nCont, 3], aVetAlias[nCont, 4], {0,&(aVetAlias[nCont, 2] + "_QTDDES")})
    EndIf	
    DBSkip()
   EndDo
  EndIf
 Next 

 RestArea(aAreaOld)
 
Return(Nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_DespDiaบAutor  ณDaniel Peixoto      บ Data ณ  10/10/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina que retorna se a despesa ้ uma Diแria                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_DespDia(cCodTaxDia)
Local aAreaOld := GetArea()
Local lRet     := .F.

 DbSelectArea("GAA")
 DBSetOrder(1)//1/CODTXD
 If DbSeek(xFilial("GAA") + cCodTaxDia) .And. GAA->GAA_TIPDES == "7" 
  lRet := .T.
 EndIf 

 RestArea(aAreaOld)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_RIntercบAutor  ณDaniel Peixoto      บ Data ณ  08/11/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna um array com as intercorrencias do pacote passado   บฑฑ
ฑฑบ          ณno parametro                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_RInterc(cCodPro, cCntAberta)
 Local aRet    := {}, nForACols := 0

 Default cCodPro := ""
 
 For nForACols := 1 To LEN(oInterc:aCols)
  If IIF(!EMPTY(cCodPro), oInterc:aCols[nForACols, n_CODPROI] == cCodPro, .T.) .And. oInterc:aCols[nForACols, n_CntAbeI] == cCntAberta 
   aADD(aRet, {oInterc:aCols[nForACols, n_CodProI], ;
   												oInterc:aCols[nForACols, n_DatIniI], oInterc:aCols[nForACols, n_HorIniI], ;
               oInterc:aCols[nForACols, n_DatFinI], oInterc:aCols[nForACols, n_HorFinI], ;
               oInterc:aCols[nForACols, n_CodLocI]})
  EndIf             
	Next	

Return(aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_FatGrpPบAutor  ณDaniel Peixoto      บ Data ณ  13/11/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFatura os itens relacionados a Grupos de procedimentos      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_FatGrpP(cCodPro, cTipDes)
 Local aAreaOld  := GetArea()
 Local nCont     := 0
 Local cCodGPP   := ""
 Local aRetQtd   := {}
 Local cAliasGD  := IIf(cTipDes == "0/1", "GD5", IIF(cTipDes == "2", "GD6", "GD7")) 
 Local cPArqGD   := cAliasGD + "->" + PrefixoCpo(cAliasGD)
 Local cAliasGE  := IIf(cTipDes == "0/1", "GE5", IIF(cTipDes == "2", "GE6", "GE7")) 
 Local cAliasGG  := IIf(cTipDes == "0/1", "GG5", IIF(cTipDes == "2", "GG6", "GG7")) 


 aSort(aItensGPP,,,{|x,y| x[1] + Transform(x[4], "@E 999,999.99") < y[1] + Transform(y[4], "@E 999,999.99")})
 For nCont := 1 To Len(aItensGPP)
  If cCodGPP <> aItensGPP[nCont, 1]
   cCodGPP    := aItensGPP[nCont, 1]    
   nQtdCob    := aItensGPP[nCont, 7]   	
   nQtdTotDes := FS_TotDesL("GPP", aItensGPP, cCodGPP)//qtd total despesa lancadas no Grupo
  EndIf 
  
  aRetQtd := {0, 0}
  If nQtdTotDes > nQtdCob //Excedeu
   If nQtdCob >= aItensGPP[nCont, 3] //Gera GG
    aRetQtd[1] := aItensGPP[nCont, 3] 
    nQtdCob -= aItensGPP[nCont, 3]
   ElseIf nQtdCob > 0 //Gera GE e GG
    aRetQtd[1] := nQtdCob
    aRetQtd[2] := aItensGPP[nCont, 3] - nQtdCob
    nQtdCob := 0
   Else //Gera GE
    aRetQtd[2] := aItensGPP[nCont, 3]
   EndIf
  Else //Cobre
   aRetQtd[1] := nQtdTotDes
  EndIf  
  DbSelectArea("GD7")
  DBSetOrder(1)//1/SEQDES
  DbSeek(xFilial("GD7") + aItensGPP[nCont, 6])
  If aRetQtd[2] > 0 //grava excecoes do pacote GE
 	 FS_GrvGEGG(cCodPro, "GE", cAliasGD, cAliasGE, cTipDes, aRetQtd)//grava o Procedimento Princ.
   If !EMPTY(aItensGPP[nCont, 8]) //Esta em Proced Pad.
  	 FS_GrvProP(cCodPro, "GE", GCZ->GCZ_NRSEQG, GD7->GD7_CODPCT, aItensGPP[nCont, 6], aRetQtd) //grava Todos Itens do proced. padrao na GE
   EndIf	
  EndIf
  If aRetQtd[1] > 0 //grava despesas inclusas no pacote GG
  	FS_GrvGEGG(cCodPro, "GG", cAliasGD, cAliasGG, cTipDes, aRetQtd)//grava o Procedimento Princ.
  	If !EMPTY(aItensGPP[nCont, 8]) //Esta em Proced Pad.
  	 FS_GrvProP(cCodPro, "GG", GCZ->GCZ_NRSEQG, GD7->GD7_CODPCT, aItensGPP[nCont, 6], aRetQtd) //grava Todos Itens do proced. padrao na GG
   EndIf	
  EndIf
 Next  
 
RestArea(aAreaOld)

Return(Nil)  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GrvGE7PบAutor  ณDaniel Peixoto      บ Data ณ  14/09/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina que grava na GE7 o procedimento do tipo pacote que   บฑฑ
ฑฑบ          ณesta sendo faturado                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_GrvGE7P(cCodPro, cCodCrm, dDatIni)
 Local aAreaOld  := GetArea()
 Local aRValDes  := {}
 Local cHorDes   := Time()      

	aRValDes := HS_RValPr(cCodPro, GCZ->GCZ_CODPLA, GCY->GCY_LOCATE, cHorDes, "2", cCodCrm, , {GCY->GCY_ATENDI, GCY->GCY_ATORIG, GCY->GCY_IDADE},, dDATINI )					
	DbSelectArea("GE7")
	M->GE7_SEQDES := HS_VSxeNum("GE7", "M->GE7_SEQDES", 1)
		  
	RecLock("GE7",.T.)
  GE7->GE7_FILIAL := xFilial("GE7")
  GE7->GE7_CODLOC := GCY->GCY_LOCATE
  GE7->GE7_DATDES := dDATINI
  GE7->GE7_HORDES := cHorDes
  GE7->GE7_QTDDES := 1
  GE7->GE7_CODDES := cCodPro
  GE7->GE7_CODCRM := cCODCRM
  GE7->GE7_COEFAM := aRValDes[2][1][2]
 	GE7->GE7_VALDES := aRValDes[2][1][1]
 	GE7->GE7_VFILME := aRValDes[2][3]
 	GE7->GE7_VCUSOP := aRValDes[2][2]
 	GE7->GE7_PCUDES := aRValDes[3]
 	GE7->GE7_URGDES := aRValDes[2][14]
 	GE7->GE7_GLODES := IIf(aRValDes[4][1], "2", "0")
 	GE7->GE7_COECHP := aRValDes[2][10]
 	GE7->GE7_COEDES := 1
 	GE7->GE7_QTDCHP := aRValDes[2][11]
 	GE7->GE7_CODESP := GA7->GA7_CODESP
 	GE7->GE7_PGTMED := aRValDes[9][1]
 	GE7->GE7_COECHM := aRValDes[9][aRValDes[11]]
 	GE7->GE7_REPAMB := aRValDes[9][aRValDes[10]]
 	If HS_IniPadr("GA7", 1, cCodPro, "GA7_DOPLER",, .F.) == "0"
 		GE7->GE7_DOPLER := "0"
 	EndIf	
 			
 	If cMV_AteSus == "S" // Se atende SUS
   If GCZ->GCZ_CODPLA == __cCodBPA // Se atende SUS e o tipo de plano eh BPA
    GE7->GE7_CDGATE := aRValDes[15][2][1]
    GE7->GE7_CDTATE := aRValDes[15][3][1]
   EndIf
   If GCZ->GCZ_CODPLA == __cCodBPA .Or. GCZ->GCZ_CODPLA == __cCodPAC  // Se atende SUS e eh BPA ou APAC
    GE7->GE7_CDAPRO := aRValDes[15][1][1]
    GE7->GE7_CODCID := aRValDes[15][4][1]
   EndIf
  EndIf               
 		
  If aRValDes[9][14] > 0 // Caso o credenciamento possua valor fixo de repasse ou por tabela de pre็o diferente
   GE7->GE7_VALREP := aRValDes[9][14]
  ElseIf aRValDes[9][aRValDes[11]] > 0 // Caso o credenciamento possua coeficiente fixo de repasse
   GE7->GE7_VALREP := ( (aRValDes[2][11] * aRValDes[9][aRValDes[11]]) )
  Else // Repasse por percentual
   GE7->GE7_VALREP := ( ((aRValDes[2][1][1] * aRValDes[9][aRValDes[10]]) / 100) )
  EndIf 
     
 	GE7->GE7_CODCON := GCZ->GCZ_CODCON
 	GE7->GE7_CODPRE := HS_RPreMed(cCODCRM, GCY->GCY_LOCATE)
 	GE7->GE7_SEQDES := M->GE7_SEQDES
 	GE7->GE7_NRSEQG := GCZ->GCZ_NRSEQG
 	GE7->GE7_REGATE := GCZ->GCZ_REGATE
 	GE7->GE7_ORIDES := "0"
 	GE7->GE7_CODPRT := aRValDes[2][15]
 	GE7->GE7_DESPRT := aRValDes[2][18]
 	GE7->GE7_LOGARQ := HS_LogArq()
 MsUnlock()

 cSeqPct := GE7->GE7_SEQDES

 RestArea(aAreaOld)
 
Return(Nil)
           
Function HS_VldCRM()
 Local aAreaold := GetArea()
 Local lRet := .T.
  
  If !EMPTY(M->HSP_CODCRM) .And. !(lRet := HS_SeekRet("SRA","M->HSP_CODCRM",11,.f.,"HSP_NOMCRM","RA_NOME",,,.T.))
   HS_MsgInf(STR0191, STR0016, STR0161) //"CRM do m้dico nใo encontrado"###"Aten็ใo"###"Faturamento por Pacote"
  ElseIf EMPTY(M->HSP_CODCRM)
   oPct:aCols[oPct:oBrowse:nAt , n_NomCrm] := SPACE(30)
  EndIf

RestArea(aAreaOld)
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_MarkGCZบAutor  ณDaniel Peixoto      บ Data ณ  04/12/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Faz a marca็ใo no campo IDMARC para que a markbrowse traga บฑฑ
ฑฑบ          ณ selecionados                                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function HS_MarkGCZ(aMark, lF4)
Local nCont := 0

Default lF4 := .F.

 For nCont := 1 To Len(aMark)
  DBSelectArea("GCZ")
  DBSetOrder(1)
  If DbSeek(xFilial("GCZ") + aMark[nCont, 1]) 
   RecLock("GCZ", .F.)
    GCZ->GCZ_IDMARC := IIF(lF4, ThisMark(), cMarca)
   MsunLock() 
  EndIf
  
 Next
 
Return()

Function HS_MarkF4()
Local nCont  := 0 
local aMTodos:= {}, aMDesm := {}

 If !Pergunte("HSP12D", .T.)
  Return()
 EndIf

 aMTodos := HS_MMarkB(@__aMarkBrow, cFilP12, .T.)
 HS_MMarkB(@__aMarkBrow, cFilP12,, MV_PAR01)
 If MV_PAR01 == 0 //marca todos
  __aMarkBrow := aClone(aMTodos)
 Else //deixa marcado apenas o nro desejado
  For nCont := 1 To Len(aMTodos)
   If (nPos := aScan(__aMarkBrow, {| aVet | aVet[1] == aMTodos[nCont, 1]}) ) == 0
    aAdd(aMDesm, {aMTodos[nCont, 1]})  
   EndIf 
  Next
  HS_MarkGCZ(aMDesm, .T.) //Desmarca o restante
 EndIf 
 
Return()
