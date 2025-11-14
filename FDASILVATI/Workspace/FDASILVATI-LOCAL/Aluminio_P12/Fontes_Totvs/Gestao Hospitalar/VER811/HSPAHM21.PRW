#include "Protheus.ch"
#include "HSPAHM21.CH"
#include "TopConn.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHM21  º Autor ³ José Orfeu         º Data ³  01/05/2003 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Resumo de Atendimento, Consulta Movimentação das Recepções º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                                 
Function HSPAHM21()

 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 //³ Define variaveis                                                      ³
 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 Private aPos      := { 15, 1, 70, 315 }
 Private cCadastro := OemToAnsi(STR0001)	//"Resumo de Atendimento"   
 Private lAteRpd   := .F., lBolFec := .F.
  
 Private aRotina:= {{OemToAnsi(STR0002), "AxPesqui"    , 0, 1}, ; //"Pesquisar"
                    {OemToAnsi(STR0003), "HspM21Res(2)", 0, 2}, ; //"Visualizar"
					{OemToAnsi(STR0004), "HspM21Res(3)", 0, 3}, ; //"Fechar"
					{OemToAnsi(STR0005), "HspM21Res(4)", 0, 4}, ; //"Reimpressao"
					{OemToAnsi(STR0031), "HspM21Res(5)", 0, 5}, ; //"Exclui"
					{OemToAnsi(STR0032), "HspM21Res(6)", 0, 4}} //"Acerta"
					
					
 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 //³ Resumo de Atendimento
 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 DbSelectArea("GBN")
 DbSetOrder(1)

 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 //³ Endereca a funcao de BROWSE                                           ³
 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 mBrowse(06, 01, 22, 75, "GBN")
 
 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 //³ Devolve os indices padroes do SIGA.                                   ³
 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 RetIndex("GBN")
Return NIL

Function HspM21Res(nOpc)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 //³ Define as variaveis locais                                            ³
 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 Local bCampo := {|nCPO| Field(nCPO)}
 Local cCampo       := ""
 Local oDlgRes, oGetDados, oBtn01
 Local aCpoEnchoice := {}
 Local nOpcA := 0
 Local cX3_Usado := ""
 Local nCntFor := 0, nCnt := 0
  
 Private aTela[0][0]
 Private aGets[0]
 Private aCols     := {}
 Private aHeader   := {}
 Private nUsadoDic := 0, nUsadoGad := 0, nGadRegAte := 0, nGadNome := 0, nGadNumCxa := 0
 Private nTotCaixa := 0, nTotCance := 0
 Private M_Pag     := 01
 
 aAdd(aHeader, {" ", "cLegenda", "@BMP",  1 , 0, ".F.", "", "C", "xxx", "V", "", ""})
 nUsadoGad++
 nUsadoDic++
 
 DbSelectArea("SX3")
 DbSetOrder(1)
 DbSeek("GAD")           
 While !Eof() .and. SX3->X3_ARQUIVO == "GAD"
  If AllTrim(SX3->X3_CAMPO) $ "GAD_REGATE/GAD_REGGER/GAD_NOME  /GAD_CODCON/GAD_NOMCON/GAD_DATALT/GAD_DATFEC/GAD_ATENDI/GAD_NUMCXA"
   cX3_Usado  := SX3->X3_USADO
   cX3_Reserv := SX3->X3_RESERV
   nUsadoGad++
   nUsadoDic++
   aAdd(aHeader, {Trim(X3Titulo()),;
                  SX3->X3_CAMPO,;
                  SX3->X3_PICTURE,;
                  SX3->X3_TAMANHO,;
                  SX3->X3_DECIMAL,;           
                  SX3->X3_VALID,;
                  SX3->X3_USADO,;
                  SX3->X3_TIPO,;
                  SX3->X3_ARQUIVO,;
                  SX3->X3_CONTEXT,;
                  SX3->X3_RELACAO,;
                  SX3->X3_RESERV})
  EndIf
  DbSkip()
 End                               
 
 aAdd(aHeader, {STR0011, "nTotDir" , "@E 999,999,999.99", 12, 2, ".F.", cX3_Usado, "N", "xxx", "V", "", cX3_Reserv}) //"Tot.Hon.Direto"
 nTmpTotDir := Len(aHeader) // 1
 nUsadoGad++
 aAdd(aHeader, {STR0012, "nTotRep" , "@E 999,999,999.99", 12, 2, ".F.", cX3_Usado, "N", "xxx", "V", "", cX3_Reserv}) //"Tot.Hon.Repasse"
 nTmpTotRep := Len(aHeader) // 2
 nUsadoGad++
 aAdd(aHeader, {STR0013, "nTotFil" , "@E 999,999,999.99", 12, 2, ".F.", cX3_Usado, "N", "xxx", "V", "", cX3_Reserv}) //"Tot.Filme RX"
 nTmpTotFil := Len(aHeader) // 3
 nUsadoGad++
 aAdd(aHeader, {STR0014, "nTotRX" , "@E 999,999,999.99", 12, 2, ".F.", cX3_Usado, "N", "xxx", "V", "", cX3_Reserv}) //"Tot.Raio X"
 nTmpTotRX  := Len(aHeader) // 4
 nUsadoGad++
 aAdd(aHeader, {STR0015, "nTotSan", "@E 999,999,999.99", 12, 2, ".F.", cX3_Usado, "N", "xxx", "V", "", cX3_Reserv}) //"Tot.Sangue"
 nTmpTotSan := Len(aHeader) // 5
 nUsadoGad++
 aAdd(aHeader, {STR0016, "nTotExa", "@E 999,999,999.99", 12, 2, ".F.", cX3_Usado, "N", "xxx", "V", "", cX3_Reserv}) //"Tot.Exames"
 nTmpTotExa := Len(aHeader) // 6
 nUsadoGad++
 aAdd(aHeader, {STR0017, "nTotMat", "@E 999,999,999.99", 12, 2, ".F.", cX3_Usado, "N", "xxx", "V", "", cX3_Reserv}) //"Tot.Mat/Med"
 nTmpTotMat := Len(aHeader) // 7
 nUsadoGad++
 aAdd(aHeader, {STR0018, "nTotTax", "@E 999,999,999.99", 12, 2, ".F.", cX3_Usado, "N", "xxx", "V", "", cX3_Reserv}) //"Tot.Tax/Dia"
 nTmpTotTax := Len(aHeader) // 8
 nUsadoGad++
 aAdd(aHeader, {STR0019, "nTotGer", "@E 999,999,999.99", 12, 2, ".F.", cX3_Usado, "N", "xxx", "V", "", cX3_Reserv}) //"Tot.Conta"
 nTmpTotGer := Len(aHeader) // 9
 nUsadoGad++
 aAdd(aHeader, {STR0020, "nTotDes", "@E 999,999,999.99", 12, 2, ".F.", cX3_Usado, "N", "xxx", "V", "", cX3_Reserv}) //"Tot.Desconto"
 nTmpTotDes := Len(aHeader) // 10
 nUsadoGad++
 aAdd(aHeader, {STR0021, "nTotLiq", "@E 999,999,999.99", 12, 2, ".F.", cX3_Usado, "N", "xxx", "V", "", cX3_Reserv}) //"Tot.Liquido"
 nTmpTotLiq := Len(aHeader) // 11
 nUsadoGad++
 aAdd(aHeader, {STR0022, "nTotDev", "@E 999,999,999.99", 12, 2, ".F.", cX3_Usado, "N", "xxx", "V", "", cX3_Reserv}) //"Tot.Devedor"
 nTmpTotDev := Len(aHeader) // 12
 nUsadoGad++
 aAdd(aHeader, {STR0023, "nTotHon", "@E 999,999,999.99", 12, 2, ".F.", cX3_Usado, "N", "xxx", "V", "", cX3_Reserv}) //"Tot.Honorario"
 nTmpTotHon := Len(aHeader) // 13
 nUsadoGad++
 
 nGadRegAte := aScan(aHeader, {|aVet| AllTrim(Upper(aVet[2])) == "GAD_REGATE"})
 nGadNome   := aScan(aHeader, {|aVet| AllTrim(Upper(aVet[2])) == "GAD_NOME"  })
 nGadCodCon := aScan(aHeader, {|aVet| AllTrim(Upper(aVet[2])) == "GAD_CODCON"})
 nGadNomCon := aScan(aHeader, {|aVet| AllTrim(Upper(aVet[2])) == "GAD_NOMCON"})
 nGadNumCxa := aScan(aHeader, {|aVet| AllTrim(Upper(aVet[2])) == "GAD_NUMCXA"})
  
 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 //³ Cria Variaveis de Memoria da Enchoice                                 ³
 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 DbSelectArea("SX3")
 DbSetOrder(1)
 DbSeek("GBN")
 While !Eof() .And. (x3_arquivo == "GBN")
  If X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL .And. IIf(Inclui, !(SX3->X3_CAMPO $ "GBN_NRORES"), .T.)
   AADD(aCpoEnchoice, SX3->X3_CAMPO)
  Endif
  cCampo  := "M->" + SX3->X3_CAMPO
  &cCampo := CriaVar(SX3->X3_CAMPO) // executa x3_relacao
  dbSkip()
 End        
 
 DbSelectArea("GBN")
 If !Inclui // se nao for inclusao
  For nCntFor := 1 TO FCount()
   M->&(EVAL(bCampo, nCntFor)) := FieldGet(nCntFor)
  Next
  
  FS_BuscaCnt(M->GBN_NRORES, M->GBN_CODLOC, M->GBN_DATRES, M->GBN_ATENDE, Inclui)
 EndIf
    
 If nOpc <> 4
  DEFINE MSDIALOG oDlgRes TITLE cCadastro FROM 0,0 TO 600,850 PIXEL
   EnChoice("GBN",,  nOpc,,,, aCpoEnchoice, {015, 000, 070, 426},, 3,,,,,, Inclui)
   oBtn01 := tButton():New(074, 002, STR0008, oDlgRes, {||FS_BuscaCnt(M->GBN_NRORES, M->GBN_CODLOC, M->GBN_DATRES, M->GBN_ATENDE, Inclui)}, 050, 014,,,, .T.)  // "Filtrar"
   If !Inclui
    oBtn01:Disable()
   EndIf 
   @ 078, 058 Say OemToAnsi(STR0009) of oDlgRes Pixel  //"Total do Caixa"
   @ 075, 098 MSGET oTotCaixa VAR nTotCaixa PICTURE "@E 999,999,999.99" SIZE 50, 10 OF oDlgRes PIXEL COLOR CLR_BLACK WHEN .F.
   oGetDados := HS_MultiL(092, 0, 302, 426, .F., .T., /*cLinhaOk*/, 2, /*cFieldOk*/)
   If Inclui
    aCols := {}
   EndIf                          
   
   @ 078, 154 BitMap NAME "BR_AMARELO"   SIZE 8, 8 NOBORDER Of oDlgRes PIXEL
   @ 078, 164 Say "Conta sem orçamento"  Of oDlgRes PIXEL                                                      
   
   @ 078, 224 BitMap NAME "BR_VERMELHO"  SIZE 8, 8 NOBORDER Of oDlgRes PIXEL
   @ 078, 234 Say "Venda não finalizada" Of oDlgRes PIXEL
   
   @ 078, 294 BitMap NAME "BR_VERDE"     SIZE 8, 8 NOBORDER Of oDlgRes PIXEL
   @ 078, 304 Say "Venda finalizada"     Of oDlgRes PIXEL
   
   @ 078, 364 BitMap NAME "BR_PRETO"     SIZE 8, 8 NOBORDER Of oDlgRes PIXEL
   @ 078, 374 Say "Venda cancelada"      Of oDlgRes PIXEL
  ACTIVATE MSDIALOG oDlgRes CENTERED ON INIT EnchoiceBar(oDlgRes, {|| nOpcA := 1, IIf(nOpc == 5 .Or. Obrigatorio(aGets, aTela), oDlgRes:End(), nOpcA := 0)}, ;
                                                                  {|| nOpcA := 0, oDlgRes:End()})
 
  If nOpcA == 1
   Begin Transaction
    If nOpc == 3 // Fechamento
     DbSelectArea("GBN")   
     If Inclui
      M->GBN_NRORES := GetSxeNum("GBN", "GBN_NRORES",,1)
      ConfirmSx8()
     EndIf        
      
     RecLock("GBN", Inclui)
     HS_GrvCpo("GBN")
     GBN->GBN_FILIAL := xFilial("GBN")
     GBN->GBN_LOGARQ := SubStr(cUsuario, 07, 15) + " - " + StrZero(Day(dDataBase), 02) + "/" + ;
                        StrZero(Month(dDataBase), 02) + "/" + Str(Year(dDataBase), 04) + " - " + Time() + "h"
     MsUnLock()     
      
     For nCnt := 1 To Len(aCols)
      DbSelectArea("GAD") 
      DbSetOrder(1)
      DbSeek(xFilial("GAD") + aCols[nCnt, nGadRegAte])
      If Found()                       
       RecLock("GAD", .F.)
       GAD->GAD_NRORES := M->GBN_NRORES
       MsUnLock()
      EndIf
     Next        
     DbSelectArea("GBN") 
     HspM21Imp() 
    ElseIf nOpc == 5 // Exclusão
     DbSelectArea("GBN")
     RecLock("GBN", .F.)
     DbDelete()
     MsUnLock()
     
     For nCnt := 1 To Len(aCols)
      DbSelectArea("GAD") 
      DbSetOrder(1)
      DbSeek(xFilial("GAD") + aCols[nCnt, nGadRegAte])
      If Found()
       RecLock("GAD", .F.)
       GAD->GAD_NRORES := Space(Len(GAD->GAD_NRORES))
       MsUnLock()
      EndIf
     Next    
     DbSelectArea("GBN")
    ElseIf nOpc == 6 // Acerto
     For nCnt := 1 To Len(aCols)
      If aCols[nCnt, nUsadoGad + 1]
       DbSelectArea("GAD") 
       DbSetOrder(1)
       DbSeek(xFilial("GAD") + aCols[nCnt, nGadRegAte])
       If Found()
        RecLock("GAD", .F.)
        GAD->GAD_NRORES := Space(Len(GAD->GAD_NRORES))
        MsUnLock()
       EndIf
      EndIf 
     Next    
     DbSelectArea("GBN") 
     HspM21Imp() 
    EndIf 
   End Transaction
  EndIf
 Else
  HspM21Imp() 
 EndIf 
Return(.T.)                                                      

Function HspM21Imp()
 Local cAliasOld  := Alias()
 Local cTamanho   := "P"     // P/M/G
 Local cTitulo    := STR0010 + M->GBN_NRORES //"Fechamento de Caixa Nro."
 Local cNomeRel   := "HSPAHM21"
 Local cDrive     := "Epson.drv"
 Local cNomeImp   := "LPT1"
 Local cAlias     := "GBN"
 Local LServer    := .t.
 Local cNaoMostra := .f.
 Local tValBruto  := 0
 Local tValDesco  := 0
 Local tValLiqui  := 0
 Local tValDeved  := 0
 Local tValHonor  := 0
 Local gValBruto  := 0
 Local gValDesco  := 0
 Local gValLiqui  := 0
 Local gValDeved  := 0
 Local gValHonor  := 0
 Local tVCaBruto  := 0
 Local tVCaDesco  := 0
 Local tVCaLiqui  := 0
 Local tVCaDeved  := 0
 Local tVCaHonor  := 0
 Local gVCaBruto  := 0
 Local gVCaDesco  := 0
 Local gVCaLiqui  := 0
 Local gVCaDeved  := 0
 Local gVCaHonor  := 0
 Local nAtend 	  := 0
 
 // Parametros da SetPrint
 // 15 cDrive
 // 16 passa .t. p/ nao chamar tela
 // 17 lserver = .t., imprime no servidor
 // 18 LPT1
 Local nLin := 0
  
 Private aReturn   := {STR0002, 2, STR0003, 1, 4, "LPT1", "", 1} //"Zebrado"###"Administracao"
 Private nCaracter := 18
 Private Limite    := 80      // 80/132/220
 Private aOrdem    := {}      // Ordem do Relatorio
 Private cNomProg  := "HSPAHM21"
 Private cString1  := ""
 Private nLastKey  := 0
 
 DbSelectArea("GBN")
                        
 cNomeRel := SetPrint(cAlias, cNomeRel, nil, @cTitulo, "", "", "", .F., "", .F., cTamanho, nil, nil, nil /*, cDRive, cNaoMostra, LServer, cNomeImp*/)

 If nLastKey == 27
  DbClearFilter()
  Return(Nil)
 Endif
  
 SetDefault(aReturn, cAlias)

 Set Printer to &cNomeRel
 Set Printer On
 Set Device  to Printer          
                         
 nLin := 60
 SETPRC(0,0)
 //@ 0000, 0000 PSAY CHR(18)
 
 cCodCon := "XXX"     
 gValBruto  := 0
 gValDesco  := 0
 gValLiqui  := 0
 gValDeved  := 0
 gValHonor  := 0
 
 aSort(aCols,,, {|X, Y| X[nGadCodCon] + X[nGadRegAte] < Y[nGadCodCon] + Y[nGadRegAte]}) 
 
 For nAtend :=  1 To Len(aCols)
  If nLin >= 60
    nLin := 0
    nLin := Cabec(cTitulo, "", "", cNomProg, cTamanho, nCaracter) + 1
    @ nLin, 000 PSay STR0024 + DToC(M->GBN_DATRES) + STR0025 + M->GBN_HORRES + ; //"Fechamento "###"   Horas "
                     STR0026 + M->GBN_ATENDE + STR0027 + M->GBN_NOMLOC //"   Caixa "###"   Recepcao "
    nLin++
    @ nLin, 000 PSay Replicate("-", Limite)
    nLin++           
                              // 123456 123456789012345678 999,999.99 999,999.99 999,999.99 999,999.99 999,999.99                                                 
                              //          1         2         3         4         5         6         7         8
                              // 12345678901234567890123456789012345678901234567890123456789012345678901234567890
    @ nLin, 000 PSay STR0028  //"RegAte Orcam. Paciente    Val. Bruto Val. Desc. Val. Liqu. Val.Deved. Val. Honor"
    nLin++
    @ nLin, 000 PSay Replicate("-", Limite)
  EndIf                                      
  
  If aCols[nAtend, nGadCodCon] # cCodCon
   cCodCon := aCols[nAtend, nGadCodCon]
   tValBruto := 0
   tValDesco := 0
   tValLiqui := 0
   tValDeved := 0
   tValHonor := 0
   
   tVCaBruto := 0
   tVCaDesco := 0
   tVCaLiqui := 0
   tVCaDeved := 0
   tVCaHonor := 0
   nLin++
   nLin++
   @ nLin, 000 PSay Chr(15) + Chr(14) + aCols[nAtend, nGadCodCon] + " - " + aCols[nAtend, nGadNomCon] + Chr(20) + Chr(18) 
   nLin++
  EndIf                                                                        
  
  DbSelectArea("GAD")
  DbSetOrder(1)
  DbSeek(xFilial("GAD") + aCols[nAtend, nGadRegAte])   
  
  nLin++
  @ nLin, 000 PSay PadR     (aCols[nAtend, nGadRegAte   ], 06)              + " " + ;
                   PadR     (aCols[nAtend, nGadNumCxa   ], 06)              + " " + ;
                   PadR     (IIf(aCols[nAtend, 1] == "BR_PRETO", "@", IIf(aCols[nAtend, 1] == "BR_VERMELHO", "*", "")) + aCols[nAtend, nGadNome], 11) + " " + ;
                   Transform(aCols[nAtend, nTmpTotGer], "@E 999,999.99") + " " + ;
                   Transform(aCols[nAtend, nTmpTotDes], "@E 999,999.99") + " " + ;
                   Transform(aCols[nAtend, nTmpTotLiq], "@E 999,999.99") + " " + ;
                   Transform(aCols[nAtend, nTmpTotDev], "@E 999,999.99") + " " + ;
                   Transform(aCols[nAtend, nTmpTotHon], "@E 999,999.99")
  
  If aCols[nAtend, 1] == "BR_PRETO"       
   tVCaBruto += aCols[nAtend, nTmpTotGer] 
   tVCaDesco += aCols[nAtend, nTmpTotDes] 
   tVCaLiqui += aCols[nAtend, nTmpTotLiq] 
   tVCaDeved += aCols[nAtend, nTmpTotDev] 
   tVCaHonor += aCols[nAtend, nTmpTotHon] 
  
   gVCaBruto += aCols[nAtend, nTmpTotGer] 
   gVCaDesco += aCols[nAtend, nTmpTotDes] 
   gVCaLiqui += aCols[nAtend, nTmpTotLiq] 
   gVCaDeved += aCols[nAtend, nTmpTotDev] 
   gVCaHonor += aCols[nAtend, nTmpTotHon] 
  Else
   tValBruto += aCols[nAtend, nTmpTotGer] 
   tValDesco += aCols[nAtend, nTmpTotDes] 
   tValLiqui += aCols[nAtend, nTmpTotLiq] 
   tValDeved += aCols[nAtend, nTmpTotDev] 
   tValHonor += aCols[nAtend, nTmpTotHon] 
  
   gValBruto += aCols[nAtend, nTmpTotGer] 
   gValDesco += aCols[nAtend, nTmpTotDes] 
   gValLiqui += aCols[nAtend, nTmpTotLiq] 
   gValDeved += aCols[nAtend, nTmpTotDev] 
   gValHonor += aCols[nAtend, nTmpTotHon] 
  EndIf 
  
  If nAtend == Len(aCols) .Or. aCols[nAtend + 1, nGadCodCon] # cCodCon
   nLin++
   @ nLin, 000 PSay Replicate("-", Limite)                                
   nLin++
   @ nLin, 000 PSay PadR(STR0029, 25)         + " " + ; //"Total convenio"
                    Transform(tValBruto, "@E 999,999.99") + " " + ;
                    Transform(tValDesco, "@E 999,999.99") + " " + ;
                    Transform(tValLiqui, "@E 999,999.99") + " " + ;
                    Transform(tValDeved, "@E 999,999.99") + " " + ;
                    Transform(tValHonor, "@E 999,999.99")
   nLin++
   @ nLin, 000 PSay PadR(STR0029 + " cancelado", 25)      + " " + ;
                    Transform(tVCaBruto, "@E 999,999.99") + " " + ;
                    Transform(tVCaDesco, "@E 999,999.99") + " " + ;
                    Transform(tVCaLiqui, "@E 999,999.99") + " " + ;
                    Transform(tVCaDeved, "@E 999,999.99") + " " + ;
                    Transform(tVCaHonor, "@E 999,999.99")
   nLin++
   @ nLin, 000 PSay Replicate("-", Limite)  
   nLin++
  EndIf 
 Next    
 
 nLin++
 @ nLin, 000 PSay Replicate("-", Limite)                                
 nLin++
 @ nLin, 000 PSay PadR(STR0030, 25)            + " " + ; //"Total Geral"
                  Transform(gValBruto, "@E 999,999.99") + " " + ;
                  Transform(gValDesco, "@E 999,999.99") + " " + ;
                  Transform(gValLiqui, "@E 999,999.99") + " " + ;
                  Transform(gValDeved, "@E 999,999.99") + " " + ;
                  Transform(gValHonor, "@E 999,999.99")
 nLin++
 @ nLin, 000 PSay PadR(STR0030 + " cancelado", 25)      + " " + ;
                  Transform(gVCaBruto, "@E 999,999.99") + " " + ;
                  Transform(gVCaDesco, "@E 999,999.99") + " " + ;
                  Transform(gVCaLiqui, "@E 999,999.99") + " " + ;
                  Transform(gVCaDeved, "@E 999,999.99") + " " + ;
                  Transform(gVCaHonor, "@E 999,999.99")                  
 nLin++
 @ nLin, 000 PSay Replicate("-", Limite)  
 nLin++                                  
  
 Ms_Flush()              
  
 Set Printer to
 Set Device  to Screen

 If aReturn[5] == 1
  OurSpool(cNomeRel)
 EndIf
 
 DbSelectArea(cAliasOld)
Return(.T.)                                                      

Function HS_VldM21(nVld)
 Local lRet := .T.
 If nVld == 1 // GBN_CodLoc
  lRet := HS_SeekRet("GCS","M->GBN_CODLOC",1,.f.,"GBN_NOMLOC","GCS_NOMLOC", STR0006, .F.)
 EndIf 
Return(lRet)

Static Function FS_BuscaCnt(cNroRes, cCodLoc, cDatRes, cAtende, lInc)
 Local cAliasOld := Alias()
 Local nField := 0, lRet := .T.
 Local aTotAte := {}       
 Local IncluiOld := Inclui
 Local AlteraOld := Altera
 
 Inclui := .F.
 Altera := .T.
 
 aCols     := {}
 nTotCaixa := 0
  
 DbSelectArea("GAD")
 DbSetOrder(19) // GAD_FILIAL + GAD_ATENDE + GAD_CODLOC + GAD_DATATE
 DbSeek(xFilial("GAD") + cAtende + cCodLoc + DTOS(cDatRes))
 While !Eof() .And. GAD->GAD_FILIAL == xFilial("GAD") .And. ;
                    Upper(GAD->GAD_ATENDE) == Upper(cAtende) .And. ;
                    GAD->GAD_CODLOC == cCodLoc        .And. ;
                    GAD->GAD_DATATE == cDatRes
                    
  If !lInc
   If GAD->GAD_NRORES # cNroRes
    DbSkip()
    Loop
   EndIf  
  Else
   If !Empty(GAD->GAD_NRORES)
    DbSkip()
    Loop
   EndIf   
  EndIf

  DbSelectArea("GA9")
  DbSetOrder(1)                        
  DbSeek(xFilial("GA9") + GAD->GAD_CODCON)
  
  DbSelectArea("GAD")
                      
  lAteRpd := IIF(GAD->GAD_ATERPD == "1", .T., .F.)
  AADD(aCols, Array(nUsadoGad + 1))
  For nField := 1 to nUsadoDic
   If nField == 1 
    If GAD->GAD_TPALTA == "99"                  
     aCols[Len(aCols), nField] := "BR_PRETO"
    Else
     If !Empty(GAD->GAD_NUMCXA) .And. !Empty(GAD->GAD_NRNOTA)
      aCols[Len(aCols), nField] := "BR_VERDE"
     ElseIf !Empty(GAD->GAD_NUMCXA) .And. Empty(GAD->GAD_NRNOTA)     
      aCols[Len(aCols), nField] := "BR_VERMELHO"
     Else                                       
      aCols[Len(aCols), nField] := "BR_AMARELO"
     EndIf
    EndIf 
   Else
    aCols[Len(aCols), nField] := If(aHeader[nField, 10] # "V", FieldGet(FieldPos(aHeader[nField, 2])), CriaVar(aHeader[nField, 2]))
   EndIf 
  Next          
   
  aTotAte := HS_VALATE(GAD->GAD_REGATE, "P")[4]
                                   
  aCols[Len(aCols), nTmpTotDir] := aTotAte[01]
  aCols[Len(aCols), nTmpTotRep] := aTotAte[02]
  aCols[Len(aCols), nTmpTotFil] := aTotAte[03]
  aCols[Len(aCols), nTmpTotRX ] := aTotAte[04]
  aCols[Len(aCols), nTmpTotSan] := aTotAte[05]
  aCols[Len(aCols), nTmpTotExa] := aTotAte[06]
  aCols[Len(aCols), nTmpTotMat] := aTotAte[07]
  aCols[Len(aCols), nTmpTotTax] := aTotAte[08]                                 
  aCols[Len(aCols), nTmpTotGer] := aTotAte[09] + aTotAte[10]
  aCols[Len(aCols), nTmpTotDes] := aTotAte[10] + GAD->GAD_VLLPAC
  
  If HS_RCfgCP(GAD->GAD_CODCON, GAD->GAD_CODPLA, "_TIPCON") == "1"
   aCols[Len(aCols), nTmpTotLiq] := IIf(!(GAD->GAD_CODCON $ GetMV("MV_HSPVDEV")), aTotAte[09], 0)
  Else
   aCols[Len(aCols), nTmpTotLiq] := 0
  EndIf                                               
  
  aCols[Len(aCols), nTmpTotLiq] -= GAD->GAD_VLNPAC // Subtrai valor devedor
  aCols[Len(aCols), nTmpTotLiq] -= GAD->GAD_VLLPAC // Subtrai valor do desconto
    
  If GAD->GAD_TPALTA # "99"
   nTotCaixa += aCols[Len(aCols), nTmpTotLiq]
  Else 
   nTotCance += aCols[Len(aCols), nTmpTotLiq]
  EndIf 
  
  If HS_RCfgCP(GAD->GAD_CODCON, GAD->GAD_CODPLA, "_TIPCON") == "1"
   aCols[Len(aCols), nTmpTotDev] := IIf(GAD->GAD_CODCON $ GetMV("MV_HSPVDEV"), aTotAte[09], 0)
  Else
   aCols[Len(aCols), nTmpTotDev] := aTotAte[09]
  EndIf                                            
  
  aCols[Len(aCols), nTmpTotDev] += GAD->GAD_VLNPAC
  
  aCols[Len(aCols), nTmpTotHon] := aTotAte[11]
                                                                     
  aCols[Len(aCols), nUsadoGad + 1] := .F.
  
  DbSelectArea("GAD")
  DbSkip()                    
 End
 
 If Len(aCols) == 0
  MsgStop(STR0007 + " - " + POSICIONE("GCS", 1, XFILIAL("GCS") + cCodLoc, "GCS_NOMLOC"))
  lRet := .F.
 EndIf
 DbSelectArea(cAliasOld)
 
 Inclui := IncluiOld
 Altera := AlteraOld
Return(lRet)