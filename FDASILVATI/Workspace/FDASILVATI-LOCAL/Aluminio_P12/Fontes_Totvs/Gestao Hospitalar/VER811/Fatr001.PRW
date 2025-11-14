#INCLUDE "RWMAKE.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºPrograma  ³ FATR001  ºAutor  ³Wilson Keller       º Data ³  12/04/2004  ±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Programa de Emissao da Nota Fiscal Saida/Entrada           º±±
±±º          ³ Para impressora EPSON                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FATR001(cNota,cSerie)
lContinua := .T.     
nLin      := 0
nDesSufra := 0
If cNota == NIL
   _cPostagem:= ""
   _cDescCom := ""
   CbTxt     := ""
   CbCont    := ""
   nOrdem    := 0
   Alfa      := 0
   Z         := 0
   M         := 0
   Tamanho   := "G"
   Limite    := 220
   Titulo    := Left("Impressao de Notas Fiscais - RFABR01",74)
   cDesc1    := Left("Este programa ira emitir a Nota Fiscal de Saida conforme",74)
   cDesc2    := Left("conforme os parametros especificados. Configure, os para-",74)
   cDesc3    := Left("metros desejados conforme sua necessidade.  Obrigado !!",74)
   cNatureza := ""
   aReturn   := { "Especial", 1,"Administracao", 1, 2, 1,"",1 }
   nomeprog  := "FATR001"
   cPerg     := "NFHOSP"
   nLastKey  := 0
   wnrel     := "FATR001"
   nTamNf    := 72
   cString   := "SF2"   
   ValidPerg()
   Pergunte(cPerg,.F.)  // Pergunta no SX1

   wnrel:=SetPrint(cString,wnrel,cPerg,Titulo,cDesc1,cDesc2,cDesc3,.F.,,.F.,Tamanho)
   If nLastKey == 27
      Return
   Endif

   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif

   VerImp()  // Verifica posicionamento de papel na Impressora

 RptStatus({|| RunProg(cNota) })
 Else            
   cPortaImpr :=  GetMv("MV_PORTNOT") //"\\RENE\EPSON LQ-570"
   cNomeRelat := "NOTA FISCAL"
   MV_PAR01:=cNota
   MV_PAR02:=cNota
   MV_PAR03 := cSerie
   SET PRINTER TO cPortaImpr
   PrinterWin(.F.)                          // Impressao Dos/Windows                    
   PreparePrint(.F.,"", .F., (cPortaImpr))  // Prepara a impressao na porta especificada
   InitPrint(1,cNomeRelat,"080")            // Inicia Cliente/Servidor

   RptStatus({|| RunProg(cNota) })
Endif
Return Nil

///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Static Function RunProg(cNota)
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Processamento para Notas Fiscais de Saida
DBSelectArea("SF2")                // Cabecalho da Nota Fiscal Saida
DBSetOrder(1)
DBSeek(xFilial("SF2")+MV_PAR01+MV_PAR03,.T.)

DBSelectArea("GAD")                // Posiciona no atendimento // Acrescentado para emitir dados do LOTE - Keller
DBSetOrder(27)
DBSeek(xFilial("GAD")+MV_PAR03+MV_PAR01,.T.)

DBSelectArea("GAT")                // Posiciona no Lote// Acrescentado para emitir dados do LOTE - Keller
DBSetOrder(1)
IF DBSeek(xFilial("GAT")+GAD->GAD_NUMLOT,.T.)
   _cDescCom := GAT->GAT_DESCOM
ENDIF

DBSelectArea("SD2")                // Itens de Venda da Nota Fiscal
DBSetOrder(3)
DBSeek(xFilial("SD2")+MV_PAR01+MV_PAR03)

SetRegua(Val(MV_PAR02)-Val(MV_PAR01))

cItemCg   := " "
xDESC_SC5 := 0

SetPrc(0, 0)

   DBSelectArea("SF2")
   While !eof() .and. SF2->F2_FILIAL == xFilial("SF2") .and. SF2->F2_DOC <= MV_PAR02 .and. lContinua

      If SF2->F2_SERIE <> MV_PAR03
         DBSkip()
         Loop
      Endif

      DBSelectArea("SD2")
      DBSetOrder(3)
      DBSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE)
      DBSelectArea("SC5")
      DBSetOrder(1)
      DBSeek(xFilial("SC5")+SD2->D2_PEDIDO)
      DBSelectArea("SC6")
      DBSetOrder(1)
      DBSeek(xFilial("SC6")+SD2->D2_PEDIDO)
      DBSelectArea("SF4")
      DBSetOrder(1)
      DBSeek(xFilial("SF4")+SC6->C6_TES)

      IF lAbortPrint
         @ 00,01 PSay "** CANCELADO PELO OPERADOR **"
         lContinua := .F.
         Exit
      Endif

      nLinIni     := nLin                   // Linha Inicial da Impressao
      xNUM_NF     := SF2->F2_DOC            // Numero
      xSERIE      := SF2->F2_SERIE          // Serie
      xEMISSAO    := SF2->F2_EMISSAO        // Data de Emissao
      xTOT_FAT    := SF2->F2_VALBRUT        // Valor Total da Nota
      xLOJA       := SF2->F2_LOJA           // Loja do Cliente
      xDESPACESS  := SF2->F2_DESPESA        // Despesa Acessorias
      xFRETE      := SF2->F2_FRETE          // Frete
      xSEGURO     := SF2->F2_SEGURO         // Seguro
      xBASE_ICMS  := SF2->F2_BASEICM        // Base   do ICMS
      xBASE_IPI   := SF2->F2_BASEIPI        // Base   do IPI
      xVALOR_ICMS := SF2->F2_VALICM         // Valor  do ICMS
      xICMS_RET   := SF2->F2_ICMSRET        // Valor  do ICMS Retido
      xBSICMRET   := SF2->F2_BRICMS         // Base   do ICMS Retido
      xVALOR_IPI  := SF2->F2_VALIPI         // Valor  do IPI
      xVALOR_MERC := SF2->F2_VALMERC        // Valor  da Mercadoria
      xNUM_DUPLIC := SF2->F2_DUPL           // Numero da Duplicata
      xCOND_PAG   := SF2->F2_COND           // Condicao de Pagamento
      xDESCONTONF := SF2->F2_DESCONT        // Valor  da Mercadoria      
      DBSelectArea("SD2")
      DBSetOrder(3)
      DBSeek(xFilial("SD2")+xNUM_NF+xSERIE)

      cPedAtu   := SD2->D2_PEDIDO
      cItemAtu  := SD2->D2_ITEMPV
      xPED_VEND := {}                       // Numero do Pedido de Venda
      xITEM_PED := {}                       // Numero do Item do Pedido de Venda
      xNUM_NFDV := {}                       // nUMERO QUANDO HOUVER DEVOLUCAO
      xPREF_DV  := {}                       // Serie  quando houver devolucao
      xICMS     := {}                       // Porcentagem do ICMS
      xCOD_PRO  := {}                       // Codigo  do Produto
      xQTD_PRO  := {}                       // Peso/Quantidade do Produto
      xPRE_UNI  := {}                       // Preco Unitario de Venda
      xIPI      := {}                       // Porcentagem do IPI
      xVAL_IPI  := {}                       // Valor do IPI
      xDESCONT  := {}                       // Desconto por Item
      xVAL_DESC := {}                       // Valor do Desconto
      xVAL_MERC := {}                       // Valor da Mercadoria
      xTES      := {}                       // TES
      xCF       := {}                       // Classificacao quanto natureza da Operacao
      xTESCFOP  := {}                       // Amarracao de TES e CFOP
      xVAL_ICM  := {}                       // Valor do ICMS do item
      xBASEICMS := {}                       // Base do ICMS do item
      xICMSOL   := {}                       // Base do ICMS Solidario
      xCompICMS := {}                       // ICMS do componente {Aliquota, Base, Valor ICMS}
      
      While !eof() .and. SD2->D2_FILIAL == xFilial("SD2") .and. SD2->D2_DOC==xNUM_NF .and. SD2->D2_SERIE==xSERIE

         If SD2->D2_SERIE <> MV_PAR03
            DBSkip()
            Loop
         Endif     
         
         lAddItem := .T.         
         nPos     := Ascan(xCOD_PRO, SD2->D2_COD)
         
         If nPos <> 0
            If xPRE_UNI[nPos] == SD2->D2_PRUNIT .and. xTES[nPos] == SD2->D2_TES      
               xQTD_PRO[nPos]  += SD2->D2_QUANT 
               xVAL_MERC[nPos] += noRound(SD2->D2_TOTAL,2) //noRound(SD2->D2_PRUNIT * SD2->D2_QUANT,2)
               xDESCONT[nPos]  += noRound(SD2->D2_DESCON,2)
               xVAL_IPI[nPos]  += noRound(SD2->D2_VALIPI,2)
               lAddItem         := .F.
            Endif
         Endif
         If lAddItem
            AADD(xPED_VEND ,SD2->D2_PEDIDO)
            AADD(xITEM_PED ,SD2->D2_ITEMPV)
            AADD(xNUM_NFDV ,SD2->D2_NFORI)
            AADD(xPREF_DV  ,SD2->D2_SERIORI)
            AADD(xICMS     ,SD2->D2_PICM)
            AADD(xCOD_PRO  ,SD2->D2_COD)
            AADD(xQTD_PRO  ,SD2->D2_QUANT)
            AADD(xPRE_UNI  ,SD2->D2_PRUNIT)
            AADD(xIPI      ,SD2->D2_IPI)
            AADD(xVAL_IPI  ,SD2->D2_VALIPI)
            AADD(xDESCONT  ,SD2->D2_DESCON)
            
            //fOI Mudado pelo analista Hevaldo
            //Esta tendo diferenca de calculo.
            AADD(xVAL_MERC ,noRound(SD2->D2_TOTAL,2)) //SD2->D2_PRUNIT * SD2->D2_QUANT)
            AADD(xTES      ,SD2->D2_TES)
            AADD(xCF       ,SD2->D2_CF)
            AADD(xTESCFOP  ,{SD2->D2_TES,SD2->D2_CF})
            AADD(xBASEICMS ,SD2->D2_BASEICM)
            AADD(xVAL_ICM  ,SD2->D2_VALICM)
         Endif
         
         nDesSufra := nDesSufra + SD2->D2_DESCZFR 
         DBSelectArea("SD2")
         DBskip()

      Enddo

      //  Desc. Generica do Produto
      DBSelectArea("SB1")
      DBSetOrder(1)
      xDESCRICAO := {}  // Descricao do Produto
      xUNID_PRO  := {}  // Unidade do Produto
      x2UNID_PRO := {}  // 2a. Unidade Medida do Produto
      xFTCONV    := {}  // Fator de conversÆo
      xTIPCONV   := {}  // Tipo de conversÆo de D ou M
      xCOD_TRIB  := {}  // Codigo de Tributacao
      xMEN_TRIB  := {}  // Mensagens de Tributacao
      xCLAS_FIS  := {}  // Classificacao Fiscal
      xISS       := {}  // Aliquota de ISS
      xTIPO_PRO  := {}  // Tipo do Produto
      xLUCRO     := {}  // Margem de Lucro p/ ICMS Solidario
      xCLFISCAL  := {}  
      xCL_FISCAL := {}  // Cogigo Fiscal 
      xPESO_LIQ  := 0
      xCONDPAG   := ''
      xREC_CLI   := ''  // Endereco de Entrega
      I          := 1

      For I:=1 to Len(xCOD_PRO)
         DBSeek(xFilial("SB1")+xCOD_PRO[I])      
         // 2a. Unidade Medida do Produto e fatores de conversao
         AADD(xUNID_PRO  ,SB1->B1_UM) 
         AADD(x2UNID_PRO ,SB1->B1_SEGUM)
         AADD(xFTCONV    ,SB1->B1_CONV)     // Fator de conversÆo
         AADD(xTIPCONV   ,SB1->B1_TIPCONV)  // Tipo de conversÆo de D ou M
         AADD(xDESCRICAO ,SB1->B1_DESC)
         AADD(xCOD_TRIB  ,SB1->B1_ORIGEM)
         If Ascan(xMEN_TRIB, SB1->B1_ORIGEM)==0
            AADD(xMEN_TRIB ,SB1->B1_ORIGEM)
         Endif     
         
         If Ascan(xCLAS_FIS,SB1->B1_POSIPI) == 0
            AADD(xCLAS_FIS, SB1->B1_POSIPI)       
         Endif

         If Ascan(xCLFISCAL,SB1->B1_CLASFIS) == 0
            AADD(xCLFISCAL ,SB1->B1_CLASFIS)
         Endif                       
         AADD(xCL_FISCAL,SB1->B1_CLASFIS)
         If SB1->B1_ALIQISS > 0
            AADD(xISS   ,SB1->B1_ALIQISS)
         Endif         
         AADD(xTIPO_PRO ,SB1->B1_TIPO)
         AADD(xLUCRO    ,SB1->B1_PICMRET)
      Next

      // Pedidos de Venda
      DBSelectArea("SC5")
      DBSetOrder(1)
      xPED  := {}
      For I:=1 to Len(xPED_VEND)
         DBSeek(xFilial("SC5")+xPED_VEND[I])
         If ASCAN(xPED,xPED_VEND[I])==0
            DBSeek(xFilial()+xPED_VEND[I])
            xCLIENTE  := SC5->C5_CLIENTE    // Codigo do Cliente
            xTIPO_CLI := SC5->C5_TIPOCLI    // Tipo de Cliente
            xCOD_MENS := SC5->C5_MENPAD     // Codigo da Mensagem Padrao
            xMENNOTA  := SC5->C5_MENNOTA    // Mensagem para a Nota Fiscal via Faturamento - MOTIVO DO DESCONTO
            xDESC_SC5 := SC5->C5_DESCONT    // Desconto na Nota Fiscal
            xTPFRETE  := SC5->C5_TPFRETE    // Tipo de Entrega
            xCONDPAG  := SC5->C5_CONDPAG    // Condicao de Pagamento
            xORDEMCO  := "" 				 //SC5->C5_ORDEMCO    // Codigo da Ordem de Compra
            xCOD_VEND := {SC5->C5_VEND1,;  // Codigo do Vendedor 1
                          SC5->C5_VEND2,;   // Codigo do Vendedor 2
                          SC5->C5_VEND3,;   // Codigo do Vendedor 3
                          SC5->C5_VEND4,;   // Codigo do Vendedor 4
                          SC5->C5_VEND5}    // Codigo do Vendedor 5
            xDESC_NF  := {SC5->C5_DESC1,;  // Desconto Global 1
                          SC5->C5_DESC2,;   // Desconto Global 2
                          SC5->C5_DESC3,;   // Desconto Global 3
                          SC5->C5_DESC4}    // Desconto Global 4
            AADD(xPED,xPED_VEND[I])
         Endif
      Next

      // Pesquisa da Condicao de Pagto
      DBSelectArea("SE4")
      DBSetOrder(1)
      DBSeek(xFilial("SE4")+xCONDPAG)
      xDESC_PAG := SE4->E4_DESCRI

      DBSelectArea("SC6")
      DBSetOrder(1)

      xPED_CLI  := {}                  // Numero de Pedido
      xDESC_PRO := {}                  // Descricao aux do produto
      J := Len(xPED_VEND)

      For I := 1 To J
         DBSeek(xFilial("SC6")+xPED_VEND[I]+xITEM_PED[I])
         AADD(xPED_CLI ,SC6->C6_PEDCLI)
         AADD(xDESC_PRO,SC6->C6_DESCRI)
         AADD(xVAL_DESC,SC6->C6_VALDESC)
      Next

      For _x := 1 to Len(xCod_Pro)
         If AllTrim(xCod_pro[_x]) == "9999999"
            DBSeek(xFilial()+xPED_VEND[_x]+xITEM_PED[_x])
            xDESCRICAO[_x] := SC6->C6_DESCRI
            xUNID_PRO[_x]  := SC6->C6_UM
         End
      Next

      DBSelectArea("SA1")
      DBSetOrder(1)
      DBSeek(xFilial("SA1")+xCLIENTE+xLOJA)
      xCOD_CLI  := SA1->A1_COD      // Codigo do Cliente
      xNOME_CLI := SA1->A1_NOME     // Nome
      xEND_CLI  := SA1->A1_END      // Endereco
      xBAIRRO   := SA1->A1_BAIRRO   // Bairro
      xCEP_CLI  := SA1->A1_CEP      // CEP
      xENT_CLI  := SA1->A1_ENDENT   // Endereco de Entrega  
      xENT_BAIR := SA1->A1_BAIRROE  // Bairro de Entrega  
      xENT_MUN  := SA1->A1_MUNE     // Cidade da Entrega 
      xENT_EST  := SA1->A1_ESTE     // Estado de Entrega  
      xENT_CEP  := SA1->A1_CEPE     // Cep de Entrega  
      xMUN_CLI  := SA1->A1_MUN      // Municipio
      xEST_CLI  := SA1->A1_EST      // Estado
      xCGC_CLI  := SA1->A1_CGC      // CGC
      xINSC_CLI := SA1->A1_INSCR    // Inscricao estadual
      xTRAN_CLI := SA1->A1_TRANSP   // Transportadora
      xTEL_CLI  := SA1->A1_TEL      // Telefone
      xFAX_CLI  := SA1->A1_FAX      // Fax
      xSUFRAMA  := SA1->A1_SUFRAMA  // Codigo Suframa
      xNUMSUFRA := SA1->A1_SUFRAMA
      xCALCSUF  := SA1->A1_CALCSUF  // Calcula Suframa

         // Alteracao p/ Calculo de Suframa
      If !Empty(xSUFRAMA) .and. xCALCSUF =="S"
         IF XTIPO == 'D' .OR. XTIPO == 'B'
            zFranca := .F.
         Else
            zFranca := .T.
         Endif
      Else
         zfranca:= .F.
      Endif
         
      DBSelectArea("SA3")                   // * Cadastro de Vendedores
      DBSetOrder(1)
      xVENDEDOR:={}                         // Nome do Vendedor
      I := 1
      J := Len(xCOD_VEND)
      For I:=1 to J
          DBSeek(xFilial()+xCOD_VEND[I])
          Aadd(xVENDEDOR,SA3->A3_NREDUZ)
      Next            
      
      
      DBSelectArea("SA3")                   // * Cadastro de Vendedores
      DBSetOrder(1)
      xVENDEDOR:={}                         // Nome do Vendedor
      I:=1
      J:=Len(xCOD_VEND)
      For I:=1 to J
         DBSeek(xFilial()+xCOD_VEND[I])
         Aadd(xVENDEDOR,SA3->A3_NREDUZ)
      Next

      DBSelectArea("SE1")   
      xPARC_DUP  :={}                  // Parcela
      xVENC_DUP  :={}                  // Vencimento
      xVALOR_DUP :={}                  // Valor
      DBSetOrder(1)
      xDUPLICATAS := IIF(DBSeek(xFilial("SE1")+xSERIE+xNUM_DUPLIC,.T.),.T.,.F.) // Flag p/Impressao de Duplicatas
      While !Eof() .and. SE1->E1_FILIAL == xFilial("SE1") .and. SE1->E1_NUM==xNUM_DUPLIC
        IF E1_TIPO == "NF "
  		   AADD(xPARC_DUP ,SE1->E1_PARCELA)
		   AADD(xVENC_DUP ,SE1->E1_VENCTO)
		   AADD(xVALOR_DUP,SE1->E1_VALOR)
        ENDIF
        DBSkip()
      Enddo

      xITE_ICMS := ""
      xMEN_ICMS := ""
      XITE_IPI  := ""
      xMEN_IPI  := ""
      cItemCg   := " "

      Imprime()  // Imprime a NF

      IncRegua() // Termometro de Impressao

      //nLin:=0
      DBSelectArea("SF2")
      DBSkip()

   Enddo

DBSelectArea("SF2")
Retindex("SF2")
DBSelectArea("SD2")
Retindex("SD2")
DBSelectArea("SC5")
Retindex("SC5")
DBSelectArea("SC6")
Retindex("SC6")


If cNota == NIL
   SET DEVICE TO SCREEN
   If aReturn[5] == 1
      SET PRINTER TO
      DBcommitAll()
      ourspool(wnrel)
   Endif
Else
   SET PRINTER TO
   SET DEVICE TO SCREEN
   DBcommitAll()   
Endif     

SetPgEject(.F.)
MS_FLUSH()

Return
                           

///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Static Function VerImp()   // Verifica posicionamento de papel na Impressora
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
nLin    := 0       
nLinIni := 0
If aReturn[5]==2
   nOpc := 1
   While .T.
      SetPrc(0,0)
      DBCommitAll()
      @ nLin ,000 PSay " "
      @ nLin ,004 PSay "*"
      @ nLin ,022 PSay "."
      IF MsgYesNo("Fomulario esta posicionado ? ")
         nOpc := 1
      ElseIF MsgYesNo("Tenta Novamente ? ")
         nOpc := 2
      Else
         nOpc := 3
      Endif
      Do Case
         Case nOpc==1
            lContinua:=.T.
            Exit
         Case nOpc==2
            Loop
         Case nOpc==3
            lContinua:=.F.
         Return
      EndCase
   Enddo
Endif
Return


///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Static Function Imprime()   // Imprime a Nota Fiscal de Entrada e de Saida
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
nLin := 00

@ nLin,001 PSay CHR(018)                            // Cancela Impressao comprimida

nLin += 5
                                                     
@ nLin,058 PSay StrZero(Day(xEMISSAO),2)
@ nLin,064 PSay StrZero(Month(xEMISSAO),2)
@ nLin,070 PSay Year(xEMISSAO)

DUPLICATA()

nLin := 13                                                     
@ nLin, 001 PSay CHR(027)+CHR(049)                  // Impressao 1/8"
nLin += 1
@ nLin, 021 PSay xNOME_CLI                          // Nome do Cliente
@ nLin, 073 PSay xCOD_CLI 
nLin += 2
@ nLin,021 PSay xEND_CLI                           // Endereco
@ nLin,062 PSay Substr(xBAIRRO,1,18)               // Bairro 
nLin += 2
@ nLin,021 PSay xMUN_CLI                           // Municipio
@ nLin,062 PSay xEST_CLI                           // U.F.
@ nLin,071 PSay xCEP_CLI Picture "@R 99999-999"    // CEP
nLin += 4     
@ nLin,001 PSay CHR(015)
If Len(Alltrim(xCGC_CLI))>= 14
   @ nLin, 035 PSay xCGC_CLI Picture "@R 99.999.999/9999-99"
Else
   @ nLin, 035 PSay xCGC_CLI Picture "@R 999.999.999-99"
Endif
@ nLin, 080 PSay xINSC_CLI                          // Insc. Estadual  
@ nLin, 001 PSay CHR(18)+CHR(027)+CHR(050)                  // Impressao 1/6"

// Imprime o valor por extenso
// Gera o extenso do valor, formatando a variável com 200 caracteres preenchendo os espaços em branco com *
cExtenso := PADR(Extenso(xTOT_FAT),174,"*")
// Imprime o extenso em duas linhas (174 caracteres em
// cada):

nLin += 2
@nLin,22 PSay Substr(cExtenso,001,58)   
nLin += 1
@nLin,22 PSay Substr(cExtenso,059,58)   
nLin += 1
@nLin,22 PSay Substr(cExtenso,117,58)   

nLin += 5

ImpDetalhe()      // Detalhe da NF

If xDESC_SC5<>0
   @ nLin, 002  PSay xMENNOTA
   @ nLin, 067  PSay xDESC_SC5  Picture "@E (999,999.99)"
Endif   
      
nLin:=58
@ nLin,065 PSay xTOT_FAT Picture "@E 99,999,999.99"    // Total da Nota 
nLin:=0
@ nLin,001 PSay CHR(018)                         // Impressao comprimida
@ nLin,001 PSay " "

SetPrc(0,0)                                        

Return


///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Static Function ImpDetalhe()   // Impressao de Linhas de Detalhe da Nota Fiscal
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
xB_ICMS_SOL := 0          // Base  do ICMS Solidario
xV_ICMS_SOL := 0          // Valor do ICMS Solidario

For I := 1 To Len(xCOD_PRO)

      DBSelectArea("SC6")
      DBSetOrder(1)
      DBSeek(xFilial("SC6")+xPED_VEND[I]+xITEM_PED[I]+xCOD_PRO[I])

      DBSelectArea("SF4")
      DBSetOrder(1)
      DBSeek(xFilial("SF4")+xTES[I])
       _Linha01:= SUBSTR(SC6->C6_DESCRI, 1,55)
       _Linha02:= SUBSTR(SC6->C6_DESCRI,56,24)
       If Empty(_Linha02)
          @ nLin, 002  PSay Alltrim(_Linha01)+IIF(xTES[I]=="566"," - CCM","")       
       Else
          @ nLin, 002  PSay ALLtrim(_linha01)                                            
           nLin ++
          @ nLin, 002  PSay ALLtrim(_linha02)+IIF(xTES[I]=="566"," - CCM","")          
       Endif    
      @ nLin, 065  PSay xVAL_MERC[I]+xDESCONT[I]  Picture "@E 99,999,999.99"
      
   nLin ++

Next   

Return                  
 
                            
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Static Function DUPLICATA()
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
nLin += 4
For BB:= 1 to Len(xVALOR_DUP)
	If xDUPLICATAS==.T. .and. BB<=Len(xVALOR_DUP)
	    // Retirada a Serie da Nota 
        // @ nLin,015 PSAY xSERIE+" "+xNUM_DUPLIC
        @ nLin,015 PSAY xNUM_DUPLIC
   		@ nLin,033 PSAY xVALOR_DUP[BB] Picture("@E 9,999,999.99")
        @ nLin,048 PSAY xNUM_DUPLIC+ IIF(!Empty(xPARC_DUP[BB]),"/" +xPARC_DUP[BB],"")                 
		@ nLin,056 PSAY xVENC_DUP[BB]
        nLin++
	Endif
Next
Return



///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Static Function fItemCg()   // Busca o numero do ITEM dos produtos de notas fiscais compl. preco de consignacao
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
DBSelectArea("SD2")
DBSetOrder(3)
DBseek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE)
IF SD2->D2_TES <> '573'  // TES de NF compl preco consignacao
   Return(.T.)
Endif
DBSelectArea("SB6")
DBSetOrder(4)
DBseek(xFilial("SB6")+SD2->D2_SERIORI+SD2->D2_NFORI)
While !Eof() .and. SD2->D2_FILIAL+SD2->D2_SERIORI+SD2->D2_NFORI ==;
   SB6->B6_FILIAL+SB6->B6_SERIE+SB6->B6_DOC
   cItemCg := cItemCg + If(Len(cItemCg)>1,', '+SB6->B6_ITEMPV,SB6->B6_ITEMPV)
   DBskip()
Enddo
Return


///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Static Function CST()   // Codigo de Situacao Tributaria
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Tabela A - Origem da Mercadoria
cTabA := "0"

If SB1->B1_IMPORT == "S"  // Produto Importado
   cTabA := "1"
Endif

// Tabela B - Tributacao pelo ICMS
cTabB := "99"

IF     SF4->F4_ICM == "S" .and. SF4->F4_LFICM == "T"
   cTabB := "00"
ElseIF SF4->F4_ICM == "S" .and. SF4->F4_LFICM == "T" .and. SF4->F4_INCSOL == "S"
   cTabB := "10"
ElseIF SF4->F4_ICM == "S" .and. SF4->F4_BASEICM > 0
   cTabB := "20"
ElseIF (SF4->F4_ICM == "S" .and. SF4->F4_LFICM == "I" .and. SF4->F4_INCSOL == "S") .or. (SF4->F4_ICM <> "S" .and. SF4->F4_INCSOL == "S")
   cTabB := "30"
ElseIF (SF4->F4_ICM == "S" .and. SF4->F4_LFICM == "I") .or. SF4->F4_ICM <> "S"
   cTabB := "40"
ElseIF SF4->F4_ICM == "S" .and. SF4->F4_LFICM == "T" .and. SF4->F4_INCSOL == "S" .and. SF4->F4_BASEICM > 0
   cTabB := "70" 
Endif
Return (cTabA+cTabB)


///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Static Function CVF()   // Codigo
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
cCVF := ""

IF     SF4->F4_LFICM == "T"  // Tributado
   cCVF := "1"
ElseIF SF4->F4_LFICM == "I"  // Isento
   cCVF := "2"
ElseIF SF4->F4_LFICM == "O"  // Outros
   cCVF := "3"
Endif

IF SF4->F4_LFIPI == "T"  // Tributado
   cCVF := cCVF + "1"
ElseIF SF4->F4_LFIPI == "I"  // Isento
   cCVF := cCVF + "2"
ElseIF SF4->F4_LFIPI == "O"  // Outros
   cCVF := cCVF + "3"
Endif      
Return (cCVF)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VALIDPERG ³ Autor ³  Marcio Costa         ³ Data ³ 26/10/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica as perguntas inclu¡ndo-as caso n„o existam        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Espec¡fico para clientes Microsiga                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ValidPerg
_sAlias := Alias()
DBSelectArea("SX1")
DBSetOrder(1)
cPerg := PADR(cPerg,6)
aRegs := {}

// Grupo/Ordem/Pergunta/PerSpa/PerEng/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/  Def01/DefSpa1/DefEng1/Cnt01/Var02/Def02/DefSpa2/DefEng2/Cnt02/Var03/Def03/DefSpa3/DefEng3/Cnt03/Var04/Def04/DefSpa4/DefEng4/Cnt04/Var05/Def05/DefSpa5/DefEng5/Cnt05/F3/GRPSXG
AADD(aRegs,{cPerg,"01","Da Nota Fiscal        ?","                       ","From Invoice          ?","mv_ch1","C",06,0,0,"G","","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Ate a Nota Fiscal     ?","¿A  Factura           ?","To   Invoice          ?","mv_ch2","C",06,0,0,"G","","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Da Serie              ?","¿De Serie             ?","From Invoice Type     ?","mv_ch3","C",03,0,0,"G","","MV_PAR03","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
For I:=1 to Len(aRegs)
   If !DBSeek(cPerg+aRegs[i,2])
      RecLock("SX1",.T.)
      For j:=1 to Max(FCount(), Len(aRegs[i]))
         FieldPut(j,aRegs[i,j])
      Next
      MsUnlock()
   Endif
Next

DBSelectArea(_sAlias)

Return
