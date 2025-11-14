#INCLUDE "HSPAHP16.ch"
#include "protheus.CH"
#include "colors.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHP16  º Autor ³ Jose Orfeu         º Data ³  13/11/2003 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Atualizacao de Precos Diferenciados de Medicamentos        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAHP16()
 ValidPerg()
 If !Pergunte("HSPP16", .T.)
  Return(Nil)
 EndIf     

 If MsgYesNo(STR0001, STR0002) //"Confirma início da atualização?"###"Atenção"
  Processa({|| FS_GerArqs()}, STR0003) //"Processando..."
 Endif
Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FS_GerArqs ³ Autor ³ Jose Orfeu        ³ Data ³ 13/11/2003³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera Arquivos de Integracao                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Geral do Sistema Hospitalar                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FS_GerArqs()
 Processa({|| FS_RecArqs()}, STR0004) //"Aguarde..."
Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FS_RecArqs ³  Manoel                     ³ Data ³ 25/04/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a leitura dos Arq de Integracao                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FS_RecArqs()
 Local cHspPre := GetMv("MV_HSPPRE") // Codigo de Prestador do Hospital
 Local nValPro := 0, lGrava := .F.

 DbSelectArea("GA9")
 DbSetOrder(1)
 DbSeek(xFilial("GA9") + Mv_Par01)

 DbSelectArea("GAC")
 DbSetOrder(1) 
 DbSeek(xFilial("GAC") + Mv_Par01)
 
 ProcRegua(RecCount())
 While !Eof() .And. GAC->GAC_FILIAL == xFilial("GAC") .And. GAC->GAC_CODCON == Mv_Par01
  IncProc(STR0005) //"Aguarde... Atualizando arquivo de Preços Diferenciados!"
  
  If GAC->GAC_ARQORI # "0" // Materiais e Medicamentos
   DbSkip()
   Loop
  EndIf

  DbSelectArea("SB1")
  DbSetOrder(1)
  DbSeek(xFilial("SB1") + PadR(GAC->GAC_CODPRO, Len(SB1->B1_COD)))

  DbSelectArea("GBI")
  DbSetOrder(1)
  DbSeek(xFilial("GBI") + PadR(SB1->B1_COD, Len(GBI->GBI_PRODUT)))
  If GBI->GBI_TIPO == "1" //1-Medicamentos
   If !Empty(AllTrim(MV_PAR05))
    DbSelectArea("GCB")
    DbSetOrder(1)
    DbSeek(xFilial("GCB") + MV_PAR05 + PadR(GBI->GBI_PRODUT, Len(GCB->GCB_PRODUT)))
    If Found()
     nValPro := HS_CValUC(GBI->GBI_PRODUT, GCB->GCB_PRCVEN, "A") 
    Else 
     nValPro := HS_CValUC(GBI->GBI_PRODUT, SB1->B1_PRV1, "A")
    EndIf                                                    
   Else
    nValPro := HS_CValUC(GBI->GBI_PRODUT, SB1->B1_PRV1, "A")
   EndIF 
    
   DbSelectArea("GAC")
   RecLock("GAC",.f.)
   GAC->GAC_VALPRO := nValPro - (nValPro * (Mv_Par03 / 100))
   GAC->GAC_DTULTA := dDataBase
   GAC->GAC_LOGARQ := subs(cUsuario,7,15)+" - "+strzero(day(dDataBase),2)+"/"+StrZero(month(dDataBase),2)+"/"+str(year(dDataBase),4)+" - "+time()+"h"
   MsUnlock()
  Endif

  DbSelectArea("GAC")
  DbSkip()
 EndDo

 If Mv_Par04 == 2 // Inclui Produtos Novos
  DbSelectArea("SB1")
  DbSetOrder(1)
  DbSeek(xFilial("SB1")) // Medicamentos
  ProcRegua(RecCount())
  While xFilial("SB1") == SB1->B1_FILIAL .And. !Eof()
   IncProc(STR0012) //"Aguarde... Incluido novos produtos"
   DbSelectArea("GAC")                                
   DbSetOrder(1)
   lGrava := .F.
   If !DbSeek(xFilial("GAC") + Mv_Par01 + MV_PAR02 + "0" + PadR(SB1->B1_COD, Len(GAC->GAC_CODPRO)))
    lGrava := .T.
   Endif          
   
   DbSelectArea("GBI")
   DbSetOrder(1)
   DbSeek(xFilial("GBI") + PadR(SB1->B1_COD, Len(GBI->GBI_PRODUT)))
   
   If GBI->GBI_TIPO # "1" // Se for diferente de 1-medicamentos
    DbSelectArea("SB1")
    DbSkip()
    Loop
   EndIf
                     
   If lGrava
    If !Empty(AllTrim(MV_PAR05))
     DbSelectArea("GCB")
     DbSetOrder(1)
     DbSeek(xFilial("GCB") + MV_PAR05 + PadR(GBI->GBI_PRODUT, Len(GCB->GCB_PRODUT)))
     If Found()
      nValPro := HS_CValUC(GBI->GBI_PRODUT, GCB->GCB_PRCVEN, "A") 
     Else 
      nValPro := HS_CValUC(GBI->GBI_PRODUT, SB1->B1_PRV1, "A")
     EndIf                                                    
    Else
     nValPro := HS_CValUC(GBI->GBI_PRODUT, SB1->B1_PRV1, "A")
    EndIF 
 
    DbSelectArea("GAC")   
    RecLock("GAC", .T.)
    GAC->GAC_FILIAL := xFilial("GAC")
    GAC->GAC_CODCON := MV_PAR01
    GAC->GAC_CODPLA := MV_PAR02
	   GAC->GAC_ARQORI := "0"
	   GAC->GAC_CODPRO := SB1->B1_COD
	   GAC->GAC_VALPRO := nValPro - (nValPro * (Mv_Par03 / 100))
	   GAC->GAC_CODPRE := cHspPre
	   GAC->GAC_CHVBRA := GBI->GBI_CHVBRA
	   GAC->GAC_DTULTA := dDataBase
   	GAC->GAC_LOGARQ := HS_LogArq()
    MsUnlock()
   Endif   
         
   DbSelectArea("SB1")
   DbSkip()
  Enddo
 Endif
Return(.T.)

/*-----------------------------------------------------------------------------
	 Função   VALIDPERG    
   Descrição Verifica e inclui as perguntas no sx1   
------------------------------------------------------------------------------*/
Static Function ValidPerg()
 Local j :=0, i:= 0
 _sAlias := Alias()                                                                                                                                              
 dbSelectArea("SX1")
 dbSetOrder(1)
 aRegs := {}

 AADD(aRegs,{"HSPP16","01"	,STR0013, "                ", "                ", "mv_ch1", "C", 3, 0, 0, "G", "", "mv_par01", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "GAG", ""})  //"Codigo Convenio     "
 AADD(aRegs,{"HSPP16","02"	,STR0014, "                ", "                ", "mv_ch2", "C", 6, 0, 0, "G", "", "mv_par02", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "GCM", ""}) //"Plano               "
 AADD(aRegs,{"HSPP16","03"	,STR0015, "                ", "                ", "mv_ch3", "N", 5, 2, 0, "G", "", "mv_par03", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""   , ""}) //"% Desconto          "
 AADD(aRegs,{"HSPP16","04"	,STR0016, "                ", "                ", "mv_ch4", "N", 1, 0, 1, "C", "", "mv_par04", STR0009, "", "", "", "",STR0010, "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""   , ""})  //"Inclui Prods. Novos "###"Nao"###"Sim"
 AADD(aRegs,{"HSPP16","05"	,STR0017, "                ", "                ", "mv_ch5", "C", 6, 0, 0, "G", "", "mv_par05", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "GCA", ""})  //"Tabela de Preço     "
 
 cPerg := aRegs[1, 1]

 For i:=1 to Len(aRegs)
  DbSeek(cPerg + aRegs[i, 2])
  If !Found()
   RecLock("SX1", .T.)
   For J := 1 to FCount()
    If j <= Len(aRegs[i])
	 FieldPut(j, aRegs[i, j])
	Endif
   Next
   MsUnlock()		
  EndIf
 Next
 DbSelectArea(_sAlias)
Return(Nil)