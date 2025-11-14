#INCLUDE "HSPAHM12.ch"
#include "protheus.CH"
#include "colors.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHM12  º Autor ³ Manoel Filho       º Data ³  17/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Movimentações Internas                                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAHM12()                                               
 Define  FONT oFont NAME "Arial" BOLD
 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 //³ Definicao das variaveis privadas.                            ³
 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 Private bCampo       := { |nCPO| Field(nCPO) }
 Private nReg         := 0
 Private aGets        := {}  // matriz que contem os campos que vao receber digitacao na enchoice
 Private aTela        := {}  // matriz que contem os campos que vao aparecer na enchoice 
 Private AHEADER      := {}, ACOLS := {} 
 Private cSavI        := 0
 Private nOpcE        := 4
 Private nOpcG        := 4
 Private Inclui       := .f.
 Private Altera       := .t.
 Private aCpoEnchoice := {}
 Private aVoltaCpo    := {}
 Private Inclui       := .F.
 Private Altera       := .T.
 Private aCols        := {}
 Private aHeader      := {}
 Private nUsado       := 0
 Private aTELA[0][0]
 Private aGETS[0]
 Private oCodBar

 SetPrvt("wVar") 
 SetPrvt("AROTINA,CCADASTRO,CALIAS")
 SetPrvt("NOPCE,NOPCG,NUSADO")
 SetPrvt("CTITULO,CALIASENCHOICE,CLINOK,CTUDOK,CFIELDOK")
 SetPrvt("NREG,NOPC")

 aRotina := {{"", '', 0, 1}, ;    && Pesquisar
             {"", '', 0, 2}, ;    && Visualizar
             {"", '', 0, 3}, ;    && Incluir
             {"", '', 0, 4, 2}, ; && Alterar
             {"", '', 0, 5, 1}}   && Excluir

 M->LogArq := Space(40)
 
 cIDMaq := HS_NUMID(2, "C:\") // Retorna o Volume Serial do Drive C
 If cIdMaq == "ERRO"
  Return(Nil)
 EndIf 

 DbSelectArea("SX3")
 DbSetOrder(2)
 dbSeek("D3_QUANT")
 nUsado := nUsado + 1
 aAdd(aHeader, {TRIM(X3Titulo()), SX3->X3_CAMPO, SX3->X3_PICTURE, SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_VALID, ;
                SX3->X3_USADO, SX3->X3_TIPO, SX3->X3_ARQUIVO, SX3->X3_CONTEXT, SX3->X3_RELACAO, SX3->X3_RESERV})
 wVar  := "M->" + SX3->X3_CAMPO
 &wVar := CriaVar(SX3->X3_CAMPO)

 DbSeek("D3_COD")
 nUsado := nUsado + 1
 aAdd(aHeader, {TRIM(X3Titulo()), SX3->X3_CAMPO, SX3->X3_PICTURE, SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_VALID, ;
                SX3->X3_USADO, SX3->X3_TIPO, SX3->X3_ARQUIVO, SX3->X3_CONTEXT, SX3->X3_RELACAO, SX3->X3_RESERV})
 wVar  := "M->" + SX3->X3_CAMPO
 &wVar := CriaVar(SX3->X3_CAMPO)

 DbSeek("B1_DESC")
 nUsado := nUsado + 1
 aAdd(aHeader, {TRIM(X3Titulo()), SX3->X3_CAMPO, SX3->X3_PICTURE, SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_VALID, ;
                SX3->X3_USADO, SX3->X3_TIPO, SX3->X3_ARQUIVO, SX3->X3_CONTEXT, SX3->X3_RELACAO, SX3->X3_RESERV})
 wVar  := "M->" + SX3->X3_CAMPO
 &wVar := CriaVar(SX3->X3_CAMPO)

 nD3_Quant := aScan(aHeader, {|aVet| AllTrim(aVet[2]) == "D3_QUANT"})
 nD3_Cod   := aScan(aHeader, {|aVet| AllTrim(aVet[2]) == "D3_COD"  })
 nB1_Desc  := aScan(aHeader, {|aVet| AllTrim(aVet[2]) == "B1_DESC" })
 
 
 DbSetOrder(1)
 DbSelectArea("SD3")

 aCols := {Array(nUsado + 1)}
 aCols[1, nUsado + 1] := .F.
 For _ni := 1 To nUsado
  aCols[1, _ni] := CriaVar(aHeader[_ni, 2])
 Next

 If Len(aHeader) > 0
  M->D3_DOC := HS_PrxND3()
  cTitulo        := OemToAnsi(STR0001) //"Movimentacao Interna"
  cAliasEnchoice := "SD3"
  cAliasGetd     := "SD3"
  cAlias         := "SD3"
  cLinOk         := "AllwaysTrue()"
  cTudOk         := "AllwaysTrue()"
  cFieldOk       := "AllwaysTrue()"
  M->CodBar      := Space(40)
  M->TipMov      := Space(3)
  M->Almori      := Space(02)
  M->DesAlm      := Space(30)
  M->DesMov      := Space(20)
  M->AlmDes      := Space(02)
  M->NomAlm      := Space(30)
  M->DatSol      := ctod(" ")
  M->CodCCu      := Space(09)
  M->DesCcu      := Space(30)
  M->CodFun      := Space(06)
  M->Nome        := Space(40)
  M->Quant       := 1

  nOpcaP         := 0
	
  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Definicao do formulario oDlg.                                ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  DEFINE MSDIALOG oDlg TITLE cTitulo From 9,0 to 42,80	of oMainWnd
   @ 015,004 Say OemToAnsi(STR0002) Size 60,0  PIXEL COLOR CLR_BLUE OF oDlg FONT oFont //"Nro Documento"
   @ 015,053 MSGet o01 var M->D3_DOC Picture "@!" Size  29,9 PIXEL COLOR CLR_BLACK OF oDlg FONT oFont When .f.	
   @ 029,001 TO 90,315  PIXEL COLOR CLR_BLUE OF oDlg	
   @ 039,004 Say OemToAnsi(STR0003) Size 60,0  PIXEL COLOR CLR_BLUE OF oDlg FONT oFont //"Armazem"
   @ 039,053 MSGet o02 var M->Almori Picture "@!" Valid HS_Valid(1) F3 "AL" Size  29,9 PIXEL COLOR CLR_BLACK OF oDlg FONT oFont	
   @ 039,150 Say OemToAnsi(STR0004) Size 60,0  PIXEL COLOR CLR_BLUE OF oDlg FONT oFont //"Descricao"
   @ 039,180 MSGet o03 var M->DesAlm Picture "@!"  Size  132,7 PIXEL COLOR CLR_BLACK OF oDlg FONT oFont When .f.	
   @ 052,004 Say OemToAnsi(STR0005) Size 60,0  PIXEL COLOR CLR_BLUE OF oDlg FONT oFont //"Movimentacao"
   @ 052,053 MSGet o04 var M->TipMov Picture "@!" Valid HS_Valid(2) F3 "SF5" Size  29,9 PIXEL COLOR CLR_BLACK OF oDlg FONT oFont	
   @ 052,150 Say OemToAnsi(STR0004) Size 60,0  PIXEL COLOR CLR_BLUE OF oDlg FONT oFont //"Descricao"
   @ 052,180 MSGet o03 var M->DesMov Picture "@!"  Size  132,7 PIXEL COLOR CLR_BLACK OF oDlg FONT oFont When .f.	
   @ 065,004 Say OemToAnsi(STR0006) Size 60,0  PIXEL COLOR CLR_BLACK OF oDlg FONT oFont //"Centro Custo"
   @ 065,053 MSGet o08 var M->CodCcu Picture "@!" Valid HS_Valid(3) F3 "SI3" Size  29,9 PIXEL COLOR CLR_BLACK OF oDlg FONT oFont	
   @ 065,150 Say OemToAnsi(STR0004) Size 60,0  PIXEL COLOR CLR_BLACK OF oDlg FONT oFont //"Descricao"
   @ 065,180 MSGet o09 var M->DesCcu Picture "@!"  Size  132,7 PIXEL COLOR CLR_BLACK OF oDlg FONT oFont When .f.	
   @ 078,004 Say OemToAnsi(STR0007) Size 60,0  PIXEL COLOR CLR_BLACK OF oDlg FONT oFont //"Funcionario"
   @ 078,053 MSGet o08 var M->CodFun Picture "@!" Valid HS_Valid(6) F3 "SRA" Size  29,9 PIXEL COLOR CLR_BLACK OF oDlg FONT oFont	
   @ 078,150 Say OemToAnsi(STR0008) Size 60,0  PIXEL COLOR CLR_BLACK OF oDlg FONT oFont //"Nome     "
   @ 078,180 MSGet o09 var M->Nome   Picture "@!"  Size  132,7 PIXEL COLOR CLR_BLACK OF oDlg FONT oFont When .f.	
   @ 091,004 Say OemToAnsi("Almox.Destino") Size 60,0  PIXEL COLOR CLR_BLACK OF oDlg FONT oFont
   @ 091,053 MSGet o10 var M->AlmDes Picture "@!" Valid HS_Valid(7) F3 "AL" Size  29,9 PIXEL COLOR CLR_BLACK OF oDlg FONT oFont	
   @ 091,150 Say OemToAnsi("Descricao") Size 60,0  PIXEL COLOR CLR_BLUE OF oDlg FONT oFont
   @ 091,180 MSGet o03 var M->NomAlm Picture "@!"  Size  132,7 PIXEL COLOR CLR_BLACK OF oDlg FONT oFont When .f.	
   @ 106,004 Say OemToAnsi(STR0009) Size 62,9 OF oDlg PIXEL COLOR CLR_BLUE FONT oFont //"Quantidade"
   @ 106,053 MSGet oQtdBar var M->Quant Picture "@E 999,999.9999" Size 43,9 OF oDlg PIXEL COLOR CLR_BLACK	
   @ 106,100 Say OemToAnsi(STR0010) Size 62,9 OF oDlg PIXEL COLOR CLR_BLUE FONT oFont //"Codigo de Barras"
   @ 106,150 MSGet oCodBar var M->CodBar Valid HS_Valid(5) /*F3 "G1R"*/ Size 90,9 OF oDlg PIXEL COLOR CLR_BLACK	
   oGetDados  := MsGetDados():New(118,1,250,315,2 ,cLinOk,cTudOk,"",.t.,,,,,cFieldOk,,,,oDlg)
   oCodBar:SetFocus()
  ACTIVATE MSDIALOG oDlg CENTERED ON INIT (EnchoiceBar(oDlg,{|| If(oGetDados:TudoOk().And.obrigatorio(aGets,aTela),oDlg:End(),.f.),nOpcaP := 1},{|| oDlg:End() }))
 Endif

 If nOpcaP == 1  // incluir
  vHSPM12()
  vHSPR12()
 EndIf
Return(Nil)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ vHSPM12  º Autor ³ Manoel Filho       º Data ³  17/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function vHSPM12()

 M->D3_DOC := HS_PrxND3()

 If nOpcG # 2 // nao e' consulta
  For i:=1 to len(aCols)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Funcao para Custo Medio.                                     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   nnSaldos := CalcEst(aCols[i, nD3_Cod], M->Almori, dDataBase)
   nCusMed1  := nnSaldos[2] / nnSaldos[1]
   nCusMed2  := nnSaldos[3] / nnSaldos[1]
   nCusMed3  := nnSaldos[4] / nnSaldos[1]
	
   If !acols[i, Len(aHeader) + 1]
    If SF5->F5_TIPO <> "D"
	 DbSelectArea("SB2")
	 DbSetOrder(1)
	 DbSeek(xFilial("SB2") + Padr(aCols[i, nD3_Cod], Len(SB2->B2_COD)) + M->AlmOri)
	 IF Found()
	  If (SB2->B2_QATU - HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant])) < 0
       MsgStop(STR0011 + aCols[i, nD3_Cod] + " " + aCols[i, nB1_Desc] + STR0012, STR0013) //"O Produto "###" não tem Estoque Disponível e não será atendido nesta Movimentação!"###"Atenção"
	  Else
	   DbSelectArea("SB1")
	   DBSetOrder(1)
	   DbSeek(xFilial("SB1") + PadR(aCols[i, nD3_Cod], Len(SB1->B1_COD)))
	   if M->TipMov <> '900'
	    Reclock("SD3",.T.)
		 D3_FILIAL  := xFILIAL("SD3")
		 D3_DOC     := M->D3_DOC
		 D3_COD     := aCols[i, nD3_Cod]
		 D3_UM      := SB1->B1_UM
		 D3_SEGUM   := IIF(Empty(AllTrim(SB1->B1_SEGUM)), SB1->B1_UM, SB1->B1_SEGUM)
         D3_QTSEGUM := aCols[i, nD3_Quant]
		 D3_TM      := M->TipMov
		 D3_QUANT   := HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant])
		 D3_LOCAL   := M->Almori
		 D3_GRUPO   := SB1->B1_GRUPO
		 D3_NUMSEQ  := ProxNum()
		 D3_TIPO    := SB1->B1_TIPO
		 D3_CONTA   := SB1->B1_CONTA
		 D3_STSERV  :='0'
		 D3_CUSTO1  := (nCusMed1 * HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]))
		 D3_CUSTO2  := (nCusMed2 * HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]))
		 D3_CUSTO3  := (nCusMed3 * HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]))
		 D3_USUARIO := "MI-"+M->D3_DOC
		 D3_DESCRI  := SB1->B1_DESC
		 D3_EMISSAO := dDataBase
		 D3_CC      := M->CodCcu
		 D3_CF      := "RE0" // REQUISICAO
		 D3_CHAVE   := "E0"
		 D3_SOLICIT := M->CodFun
		 D3_LOGARQ  := subs(cUsuario,7,15) + " - " + strzero(day(date()),2) + "/" + ;
		               StrZero(month(date()),2) + "/" + str(year(date()),4) + " - " + time() + "h"
		MsUnlock()
		
		dbSelectArea("SB1")
		Reclock("SB1",.f.)
		 B1_DNFUSA  := dDataBase
		MsUnlock()
		
		dbSelectArea("SB2")
		dbSetorder(1)
		dbSeek(xFilial("SB2") + PadR(aCols[i, nD3_Quant], Len(SB2->B2_COD)) + M->AlmOri, .F.)
		If found()
		 Reclock("SB2",.f.)
		  SB2->B2_QATU    := SB2->B2_QATU    - HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant])
		  SB2->B2_QTSEGUM := SB2->B2_QTSEGUM - aCols[i, nD3_Quant]
		  SB2->b2_vatu1   := SB2->b2_vatu1   - (HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]) * nCusMed1)
		  SB2->b2_vatu2   := SB2->b2_vatu2   - (HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]) * nCusMed2)
		  SB2->b2_vatu3   := SB2->b2_vatu3   - (HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]) * nCusMed3)
		 MsUnlock()
		Endif
	   Else
   	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³ Faz lancamento no SD3 da saida '900'                         ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Reclock("SD3",.T.)
		 D3_FILIAL  := xFILIAL("SD3")
		 D3_DOC     := M->D3_DOC         //M->D3_DOC
 		 D3_COD     := aCols[i, nD3_Cod]
		 D3_UM      := SB1->B1_UM
		 D3_SEGUM   := IIF(Empty(AllTrim(SB1->B1_SEGUM)), SB1->B1_UM, SB1->B1_SEGUM)
         D3_QTSEGUM := aCols[i, nD3_Quant]
		 D3_TM      := M->TipMov
		 D3_QUANT   := HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant])
		 D3_LOCAL   := M->Almori
		 D3_GRUPO   := SB1->B1_GRUPO
		 D3_NUMSEQ  := ProxNum()
		 D3_TIPO    := SB1->B1_TIPO
		 D3_CONTA   := SB1->B1_CONTA
		 D3_STSERV  := '0'
		 D3_CUSTO1  := (nCusMed1 * HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]))
		 D3_CUSTO2  := (nCusMed2 * HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]))
		 D3_CUSTO3  := (nCusMed3 * HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]))
		 D3_USUARIO := "MI-"+M->D3_DOC
		 D3_DESCRI  := SB1->B1_DESC
		 D3_EMISSAO := dDataBase
		 D3_CC      := SPACE(09)
		 D3_CF      := "RE0" // REQUISICAO
		 D3_CHAVE   := "E0"
		 D3_SOLICIT := SPACE(06)
		 D3_LOGARQ  := subs(cUsuario,7,15) + " - " + strzero(day(date()),2) + "/" + ;
		               StrZero(month(date()),2) + "/" + str(year(date()),4) + " - " + time() + "h"
		MsUnlock()
							
        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³ Baixa Estoque.                                               ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SB2")
		dbSetorder(1)
		dbSeek(xFilial("SB2") + PadR(aCols[i, nD3_COD], Len(SB2->B2_COD)) + M->AlmOri, .F.)
		If found()
 		 Reclock("SB2",.f.)
		 SB2->B2_QATU    := SB2->B2_QATU    - HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant])
		 SB2->B2_QTSEGUM := SB2->B2_QTSEGUM - aCols[i, nD3_Quant]
		 SB2->b2_vatu1   := SB2->b2_vatu1   - (HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]) * nCusMed1)
		 SB2->b2_vatu2   := SB2->b2_vatu2   - (HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]) * nCusMed2)
		 SB2->b2_vatu3   := SB2->b2_vatu3   - (HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]) * nCusMed3)
		 MsUnlock()
	    Endif
							
        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³ Faz lancamento no SD3 da entrada '200'                       ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    Reclock("SD3",.T.)
	 	D3_FILIAL := xFILIAL("SD3")
	    D3_DOC     := M->D3_DOC         //M->D3_DOC
		D3_COD     := aCols[i, nD3_Cod]
		D3_UM      := SB1->B1_UM
		D3_SEGUM   := IIF(Empty(AllTrim(SB1->B1_SEGUM)), SB1->B1_UM, SB1->B1_SEGUM)
        D3_QTSEGUM := aCols[i, nD3_Quant]
		D3_TM      := '200'
		D3_QUANT   := HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant])
		D3_LOCAL   := M->AlmDes
		D3_GRUPO   := SB1->B1_GRUPO
		D3_NUMSEQ  := ProxNum()
		D3_TIPO    := SB1->B1_TIPO
		D3_CONTA   := SB1->B1_CONTA
		D3_STSERV  :='0'
		D3_CUSTO1  := (nCusMed1 * HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]))
		D3_CUSTO2  := (nCusMed2 * HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]))
		D3_CUSTO3  := (nCusMed3 * HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]))
		D3_USUARIO := "MI-"+M->D3_DOC
		D3_DESCRI  := SB1->B1_DESC
		D3_EMISSAO := dDataBase
		D3_CC      := SPACE(09)
		D3_CF      := "DE0" // REQUISICAO
		D3_CHAVE   := "E0"
		D3_SOLICIT := SPACE(06)
		D3_LOGARQ  := subs(cUsuario,7,15) + " - " + strzero(day(date()),2) + "/" + ;
		              StrZero(month(date()),2) + "/" + str(year(date()),4) + " - " + time() + "h"
	    MsUnlock()
							
        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³ Baixa estoque.                                               ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        dbSelectArea("SB2")
	    dbSetorder(1)
	    dbSeek(xFilial("SB2") + PadR(aCols[i, nD3_Cod], Len(SB2->B2_COD)) + M->AlmDes, .F.)
	    If found()
	     Reclock("SB2",.f.)
		 SB2->B2_QATU    := SB2->B2_QATU    + HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant])
		 SB2->B2_QTSEGUM := SB2->B2_QTSEGUM + aCols[i, nD3_Quant]
		 SB2->b2_vatu1   := SB2->b2_vatu1   + (HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]) * nCusMed1)
		 SB2->b2_vatu2   := SB2->b2_vatu2   + (HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]) * nCusMed2)
		 SB2->b2_vatu3   := SB2->b2_vatu3   + (HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]) * nCusMed3)
	     MsUnlock()
	    Endif
	   Endif
	  Endif
     Else
	  MSGStop("Não Existe Este Produto Para o Almoxarifado "+M->Almori,"Atenção")
      Return .f.
     Endif
    Else
     DbSelectArea("SB2")
     DbSetOrder(1)
     DbSeek(xFilial("SB2") + PadR(aCols[i, nD3_Cod], Len(SB2->B2_COD)) + M->Almori)
     If Found()
	  dbSelectArea("SB1")
	  DBSetOrder(1)
	  DbSeek(xFilial("SB1") + PadR(aCols[i, nD3_Cod], Len(SB1->B1_COD)))
	  If Found()                       
       DBSelectArea("GBI")
       DBSetOrder(1)
       DBSeek(xFilial("GBI")+SB1->B1_COD)
       DbSelectArea("SB1")
      Endif
      If M->tipMov <> "900"
	   Reclock("SD3",.T.)
	    D3_FILIAL  := xFILIAL("SD3")
	    D3_DOC     := M->D3_DOC       //M->D3_DOC
	    D3_COD     := aCols[i, nD3_Cod]
	    D3_UM      := SB1->B1_UM    
	    D3_SEGUM   := IIF(Empty(AllTrim(SB1->B1_SEGUM)), SB1->B1_UM, SB1->B1_SEGUM)
        D3_QTSEGUM := aCols[i, nD3_Quant]
	    D3_TM      := M->TipMov
	    D3_QUANT   := HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant])
	    D3_LOCAL   := M->Almori
	    D3_GRUPO   := SB1->B1_GRUPO
	    D3_NUMSEQ  := ProxNum()
	    D3_TIPO    := SB1->B1_TIPO
	    D3_CONTA   := SB1->B1_CONTA
	    D3_STSERV  :='0'
	    D3_CUSTO1  := (nCusMed1 * HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]))
	    D3_CUSTO2  := (nCusMed2 * HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]))
	    D3_CUSTO3  := (nCusMed3 * HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]))
	    D3_USUARIO := "MI-"+M->D3_DOC
	    D3_DESCRI  := SB1->B1_DESC
	    D3_EMISSAO := dDataBase
	    D3_CC      := M->CodCcu
	    D3_CF      := "DE0" // DEVOLUCAO
	    D3_CHAVE   := "E0"
	    D3_SOLICIT := M->CodFun
	    D3_LOGARQ  := subs(cUsuario,7,15)+" - "+strzero(day(date()),2)+"/"+StrZero(month(date()),2)+"/"+str(year(date()),4)+" - "+time()+"h"
	   MsUnlock()
				
	   dbSelectArea("SB1")
	   Reclock("SB1",.f.)
	    B1_UCOM  := dDataBase
	   MsUnlock()
						
	   dbSelectArea("SB2")
	   dbSetorder(1)
	   dbSeek(xFilial("SB2") + PadR(aCols[i, nD3_Cod], Len(SB2->B2_COD)) + M->AlmOri, .F.)
       If found()
	    Reclock("SB2",.f.)
	     SB2->B2_QATU    := SB2->B2_QATU    + HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant])
	     SB2->B2_QTSEGUM := SB2->B2_QTSEGUM + aCols[i, nD3_Quant]
	     SB2->b2_vatu1   := SB2->b2_vatu1   + (HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]) * nCusMed1)
	     SB2->b2_vatu2   := SB2->b2_vatu2   + (HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]) * nCusMed2)
	     SB2->b2_vatu3   := SB2->b2_vatu3   + (HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]) * nCusMed3)
	    MsUnlock()
	   Endif
      Else
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Faz lancamento no SD3 da Saida '900'                         ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 	   Reclock("SD3",.T.)
        D3_FILIAL := xFILIAL("SD3")
	    D3_DOC     := M->D3_DOC         //M->D3_DOC
	    D3_COD     := aCols[i, nD3_Cod]
	    D3_UM      := SB1->B1_UM
	    D3_SEGUM   := IIF(Empty(AllTrim(SB1->B1_SEGUM)), SB1->B1_UM, SB1->B1_SEGUM)
        D3_QTSEGUM := aCols[i, nD3_Quant]
	    D3_TM      := M->TipMov
	    D3_QUANT   := HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant])
	    D3_LOCAL   := M->Almori
	    D3_GRUPO   := SB1->B1_GRUPO
	    D3_NUMSEQ  := ProxNum()
	    D3_TIPO    := SB1->B1_TIPO
	    D3_CONTA   := SB1->B1_CONTA
	    D3_STSERV  :='0'
	    D3_CUSTO1  := (nCusMed1 * HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]))
	    D3_CUSTO2  := (nCusMed2 * HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]))
	    D3_CUSTO3  := (nCusMed3 * HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]))
	    D3_USUARIO := "MI-"+M->D3_DOC
	    D3_DESCRI  := SB1->B1_DESC
	    D3_EMISSAO := dDataBase
	    D3_CC      := SPACE(09)
	    D3_CF      := "RE0" // REQUISICAO
	    D3_CHAVE   := "E0"
	    D3_SOLICIT := SPACE(06)
	    D3_LOGARQ  := subs(cUsuario,7,15) + " - " + strzero(day(date()),2) + "/" + ;
	                  StrZero(month(date()),2) + "/" + str(year(date()),4) + " - " + time() + "h"
	   MsUnlock()
						
	   dbSelectArea("SB2")
	   dbSetorder(1)
	   dbSeek(xFilial("SB2") + PadR(aCols[i, nD3_Cod], Len(SB2->B2_COD)) + M->AlmOri, .F.)
	   If found()
 	    Reclock("SB2",.f.)
	     SB2->B2_QATU    := SB2->B2_QATU    - HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant])
	     SB2->B2_QTSEGUM := SB2->B2_QTSEGUM - aCols[i, nD3_Quant]
	     SB2->b2_vatu1   := SB2->b2_vatu1   - (HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]) * nCusMed1)
	     SB2->b2_vatu2   := SB2->b2_vatu2   - (HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]) * nCusMed2)
	     SB2->b2_vatu3   := SB2->b2_vatu3   - (HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]) * nCusMed3)
	    MsUnlock()
	   Endif
					
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Faz lancamento no SD3 da Entrada '200'                       ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   Reclock("SD3",.T.)
 	    D3_FILIAL := xFILIAL("SD3")
	    D3_DOC     := M->D3_DOC         
	    D3_COD     := aCols[i, nD3_Cod]
	    D3_UM      := SB1->B1_UM                       
	    D3_SEGUM   := IIF(Empty(AllTrim(SB1->B1_SEGUM)), SB1->B1_UM, SB1->B1_SEGUM)
        D3_QTSEGUM := aCols[i, nD3_Quant]
	    D3_TM      := '200'
	    D3_QUANT   := HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant])
	    D3_LOCAL   := M->AlmDes
	    D3_GRUPO   := SB1->B1_GRUPO
	    D3_NUMSEQ  := ProxNum()
	    D3_TIPO    := SB1->B1_TIPO
	    D3_CONTA   := SB1->B1_CONTA
	    D3_STSERV  :='0'
	    D3_CUSTO1  := (nCusMed1 * HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]))
	    D3_CUSTO2  := (nCusMed2 * HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]))
	    D3_CUSTO3  := (nCusMed3 * HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]))
	    D3_USUARIO := "MI-"+M->D3_DOC
	    D3_DESCRI  := SB1->B1_DESC
	    D3_EMISSAO := dDataBase
  	    D3_CC      := SPACE(09)
	    D3_CF      := "DE0" // REQUISICAO
	    D3_CHAVE   := "E0"
	    D3_SOLICIT := SPACE(06)
	    D3_LOGARQ  := subs(cUsuario,7,15)+" - "+strzero(day(date()),2)+"/"+StrZero(month(date()),2)+"/"+str(year(date()),4)+" - "+time()+"h"
	   MsUnlock()
						
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Baixa Estoque.                                               ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   dbSelectArea("SB2")
	   dbSetorder(1)
	   dbSeek(xFilial("SB2") + PadR(aCols[i, nD3_Cod], Len(SB2->B2_COD)) + M->AlmDes, .F.)
	   If found()
        Reclock("SB2",.f.)
	     SB2->B2_QATU    := SB2->B2_QATU    + HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant])
	     SB2->B2_QTSEGUM := SB2->B2_QTSEGUM + aCols[i, nD3_Quant]
	     SB2->b2_vatu1   := SB2->b2_vatu1   + (HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]) * nCusMed1)
	     SB2->b2_vatu2   := SB2->b2_vatu2   + (HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]) * nCusMed2)
	     SB2->b2_vatu3   := SB2->b2_vatu3   + (HS_UnCmp(SB2->B2_COD, aCols[i, nD3_Quant]) * nCusMed3)
        MsUnlock()
       Endif
      Endif
     Else
      MSGStop("Não Existe Este Produto Para o Almoxarifado "+M->Almori,"Atenção")
      Return .f.
     Endif
    Endif
   Endif
  Next
 Endif

Return(.T.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ HS_Valid º Autor ³ Manoel Filho       º Data ³  17/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function HS_Valid(cVar)
 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 //³ Definicao das variaveis locais.                              ³
 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 Local lEKit := .F.
 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 //³ Definicao das variaveis privadas.                            ³
 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 Private cSavAlias := alias()

 If cVar == 1 // Codigo do Armazem de Origem
  If !HS_SeekRet("SX5","'AL'+M->AlmOri",1,.f.,,,.t.) .and. !Empty(M->AlmOri)
   MSGStop(STR0014,STR0013) //"Código de Armazem Inválido!"###"Atenção"
   return .F.
  Endif
  
  If !Empty(M->AlmOri)
   M->DesAlm := SX5->X5_DESCRI
  Else
   M->DesAlm := Space(55)
  Endif
 Elseif cVAR == 2 // Código de Movimentação
  If M->TipMov <> '900'
   If !HS_SeekRet("SF5","M->TipMov",1,.f.,,,.t.)
    MSGStop("Código de Movimentação Inválido!","Atenção")
	return .F.
   Endif
   If !Empty(M->TipMov)
    M->DesMov := SF5->F5_TEXTO
   Else
	M->DesMov := Space(55)
   Endif
  Else
   MsgStop("Você Irá Fazer Agora uma Transferência entre Estoques","Atenção")
   M->DEsMov := "TRANSFERENCIA ENTRE ALMOXARIFADOS"
  EndIf
 Elseif cVAR == 3 // Centro de Custos
  If !Empty(M->CodCcu) .and. !HS_SeekRet("SI3","M->CodCcu",1,.f.,,,.t.)
   MSGStop(STR0016,STR0013) //"Centro de Custo Inválido!"###"Atenção"
   return .F.
  Endif
  If !Empty(M->CodCcu)
   M->DesCcu := SI3->I3_DESC
  Else
   M->DesCcu := Space(55)
  Endif
 ElseIf cVar == 5 // Código de Barras
  If Empty(M->CodBar)
   Return .t.
  Endif
  If SUBSTR(M->CodBar,1,3)=="170"
   MsgStop(STR0017,STR0013) //"UCC-128: Identificador de Aplicação (AI) inválido"###"Atenção"
   Return .f.
  EndIf	
  If SUBSTR(M->CODBAR,1,3)=="010"
   M->CodBar := SUBSTR(M->CodBar,4,13)
  Else
   M->CodBar := SUBSTR(M->CodBar,1,13)
  EndIf

  DbSelectArea("SB1")
  DbSetOrder(5) // FILIAL, CODIGO DE BARRA
  If !DBSEEK(XFILIAL("SB1")+M->CodBar)
   DBSelectArea("GAP")
   DBSetOrder(1)
   DBSeek(xFilial("GAP")+M->CodBar)
   If !Found()
    DBSelectArea("GAF")
  	DBSetOrder(2)
	DBSeek(xFilial("GAF")+M->CodBar)    
    If !Found()
     MsgStop(STR0018,STR0013) //"Não existe produto com este Código de Barras!"###"Atenção"
	 Return .f.
	Else
	 lEKit := .t.
	 M->CODKIT := alltrim(GAF->GAF_CODKIT)
    Endif
   Else
    M->CODPRO := GAP->GAP_CODIGO+SPACE(9)
   Endif
  Else
   M->CODPRO := SB1->B1_COD
  Endif
  If !lEKit
   If !Empty(M->AlmDes)
    DBSelectArea("SB2")
    DbSetOrder(1)
    DbSeek(xFilial("SB2") + M->CODPRO + M->AlmDes)
    If !FOUND()
     MsgStop("Não Existe Este Produto para o Almoxarifado "+M->AlmDes+" !","Atenção")
     Return .f.
    EndIf
   Endif
   DBSelectArea("SB2")
   DbSetOrder(1)
   DbSeek(xFilial("SB2")+M->CODPRO+M->Almori)
   IF !FOUND()
    MsgStop("Não Existe Este Produto para o Almoxarifado "+M->Almori+" !","Atenção")
    Return .f.
   Else
    If SF5->F5_TIPO <> "D" .or. M->TipMov == '900'
   	 If !SB2->B2_QATU >= HS_UnCmp(SB2->B2_COD, M->Quant)
      MsgStop("Não existe Estoque Disponível deste produto!","Atenção")
      Return .f.
     Endif
    Endif
   EndIf

   If SF5->F5_TIPO <> "D" .or. M->TipMov == '900'
    DBSelectArea("GBI")
    DBSetOrder(1)
    DBSeek(xFilial("GBI")+M->CODPRO)
    If Found()
     M->FARMAC := GBI->GBI_FARMAC
     DBSelectArea("GBI")
     DBSetOrder(3)
     DBSeek(xFilial("GBI")+M->FARMAC)
     IF FOUND()
	  NSALDO := 0
	  WHILE !EOF() .AND. GBI->GBI_FILIAL == XFILIAL("GBI") .AND. GBI->GBI_FARMAC == M->FARMAC
       DBSelectArea("SB1")
	   DBSetOrder(1)
	   DBSeek(xFilial("SB1")+GBI->GBI_PRODUT)
	   DBSelectArea("SB2")
	   DBSetOrder(1)
	   DBSeek(xFilial("SB2")+SB1->B1_COD+M->AlmDes)
	   IF FOUND()
	    NSALDO := NSALDO + SB2->B2_QATU
	   ENDIF
	   DBSELECTAREA("GBI")
	   DBSkip()
	  ENDDO
     ENDIF
     DBSelectArea("GBM")
     DBSetOrder(2)
     DBSeek(xFilial("GBM")+M->AlmDes+M->FARMAC)
     IF FOUND()
	  IF GBM->GBM_ESTMAX < (NSALDO + M->QUANT)
       MSGSTOP("A Quantidade Informada Excede o Limite em Estoque do Almoxarifado de Destino ! "+" Limite..: "+transform(GBM->GBM_ESTMAX,"@E 9,999,999.99"),"Atenção")
	   Return .f.
	  ENDIF
     ELSE
      DBSelectArea("GBM")
	  DBSetOrder(3)
	  DBGotop()
	  DBSeek(xFilial("GBM")+M->AlmDes+M->CODPRO)
	  IF FOUND()
	   IF GBM->GBM_ESTMAX < (SB2->B2_QATU + HS_UnCmp(SB2->B2_COD, M->QUANT))
	    MSGSTOP("A Quantidade Informada Excede o Limite em Estoque do Almoxarifado de Destino ! "+" Limite..: "+transform(GBM->GBM_ESTMAX,"@E 9,999,999.99"),"Atenção")
	    Return .f.
	   ENDIF
	  ENDIF
     ENDIF
    Endif
   ENDIF
		
   DbSelectArea("SB1")
   DbSetOrder(1) // FILIAL, CODIGO DO PRODUTO
   If !DbSeek(xFilial("SB1")+M->CODPRO)
    MsgStop(STR0018,STR0013) //"Não existe produto com este Código de Barras!"###"Atenção"
    Return .f.
   Endif
		
   nPos := Ascan(aCols,{|x| Alltrim(x[nD3_Cod]) == Alltrim(M->CODPRO)})
		
   if !nPos > 0
    If  SF5->F5_TIPO <> "D" .or. M->TipMov == '900'
     // Verifica Estoque do Produto
     DbSelectArea("SB2")
     DbSetOrder(1)
     If DbSeek(xFilial("SB2")+M->CODPRO+M->Almori)
      If  HS_UnCmp(SB2->B2_COD, M->Quant) > SB2->B2_QATU
       MsgStop(STR0023,STR0013) //"Não existe mais Estoque Disponível deste produto!"###"Atenção"
	   Return .f.
	  Else
	   If /*type("aCols[1," + AllTrim(nD3_Cod) + "]") == "U" .Or.*/ Empty(aCols[1, nD3_Cod])
	    aCols[1, nD3_Cod  ] := M->CODPRO
	    aCols[1, nB1_Desc ] := SB1->B1_DESC
	    aCols[1, nD3_Quant] := M->quant
	   else        
	    aAdd(aCols, Array(nUsado + 1))
	    aCols[Len(aCols), nD3_Cod   ] := M->CODPRO
	    aCols[Len(aCols), nB1_Desc  ] := SB1->B1_DESC 
	    aCols[Len(aCols), nD3_Quant ] := M->quant
	    aCols[Len(aCols), nUsado + 1] := .F.
	   Endif
	  Endif
     Else
      MsgStop(STR0024,STR0013) //"Não existe Estoque Disponível deste produto!"###"Atenção"
	  Return .f.
     Endif
    Else
     If /*type("aCols[1," + AllTrim(nD3_Cod) + "]") == "U" .Or.*/ Empty(aCols[1, nD3_Cod])
	  aCols[1, nD3_Cod  ] := M->CODPRO
	  aCols[1, nB1_Desc ] := SB1->B1_DESC
	  aCols[1, nD3_Quant] := M->quant
	 else        
	  aAdd(aCols, Array(nUsado + 1))
	  aCols[Len(aCols), nD3_Cod   ] := M->CODPRO
	  aCols[Len(aCols), nB1_Desc  ] := SB1->B1_DESC 
	  aCols[Len(aCols), nD3_Quant ] := M->quant
	  aCols[Len(aCols), nUsado + 1] := .F.
	 Endif
    Endif
   Else
    If  SF5->F5_TIPO <> "D" .or. M->TipMov == '900'
     DbSelectArea("SB2")
     DbSetOrder(1)
     If DbSeek(xFilial("SB2")+SB1->B1_COD+M->Almori)
      If HS_UnCmp(SB2->B2_COD, aCols[nPos, nD3_Quant] + M->Quant) > SB2->B2_QATU
       MsgStop(STR0023,STR0013) //"Não existe mais Estoque Disponível deste produto!"###"Atenção"
	   Return .f.
	  Else
	   aCols[nPos, nD3_Quant] := aCols[nPos, nD3_Quant] + M->Quant
	  Endif
     Else
      MsgStop(STR0024,STR0013) //"Não existe Estoque Disponível deste produto!"###"Atenção"
      Return .f.
     Endif
    Else
     aCols[nPos, nD3_Quant] := aCols[nPos, nD3_Quant] + M->Quant
    Endif
   Endif
		
   M->CodBar := Space(40)
   M->Quant  := 1
   oGetDados:oBrowse:Refresh()
		
   Return .f.
  EndIf 
 Elseif cVAR == 6 // Funcionario
  If !Empty(M->CodFun)
   If !HS_SeekRet("SRA","M->CodFun",1,.f.,,,.t.)
    MSGStop(STR0025,STR0013) //"Funcionario  Inválido!"###"Atenção"
    M->Nome := Space(55)
    return .F.
   Else
	M->Nome   := SRA->RA_NOME
    M->TipMov :="506"
   Endif
  Else
   M->Nome   := Space(55)
  Endif
 ElseIf cVar == 7 // Codigo do Almoxarifado de Destino
  IF M->TipMov == '900'
   If !HS_SeekRet("SX5","'AL'+M->AlmDes",1,.f.,,,.t.) .and. !Empty(M->AlmDes)
	MSGStop("Código de Almoxarifado Inválido!","Atenção")
	return .F.
   Endif
   
   If !Empty(M->AlmDes)
    M->NomAlm := SX5->X5_DESCRI
   Else
	M->NomAlm := Space(55)
   Endif
  ENDIF
 Endif
Return .t.
	
	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HS_ValJus º Autor ³ Manoel Filho       º Data ³  17/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao de validacao do codigo da justificativa.            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function HS_ValJus()
 cSavAlias := alias()
 DbSelectArea("SX5")
 If !DbSeek(xFilial("SX5")+"JV"+M->CodJus)
  MsgStop(STR0026,STR0013) //"Código de Justificativa Inválido!"###"Atenção"
  Return .f.
 Else
  M->Justif := SX5->X5_DESCRI
 Endif
 DbSelectArea(cSavAlias)
 Return .t.
	
 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 //³ Emissao de recibo.                                           ³
 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static Function vHSPR12()
 Local aOrd := {}
 Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
 Local cDesc2         := "de acordo com os parametros informados pelo usuario."
 Local cDesc3         := ""
 Local cPict          := ""
 Local imprime        := .T.
 Local Cabec1         := ""
 Local Cabec2         := ""

 Private lEnd         := .F.
 Private lAbortPrint  := .F.
 Private nTipo        := 18
 Private cbtxt        := Space(10)
 Private cbcont       := 00
 Private CONTFL       := 01
 Private CbTxt        := ""
 Private wnrel        := "HSPAHM12"
 Private cString      := ""

 m_pag	   := 1
 Tamanho   := "M"          // P/M/G
 nCaracter := 18
 Limite    := 80           // 80/132/220
 aOrdem    := {}           // Ordem do Relatorio
 Titulo    := "Impressao de Requisicao"
 nLastKey  := 0
 aReturn   := { "Zebrado", 2,"Administracao", 1, 4, "LPT1", "",1 }
 NomeProg  := "HSPAHM12"
 cNomeRel  := "HSPAHM12"
 aDriver   := LeDriver()
 cCompac   := aDriver[1]
 cNormal   := aDriver[2]
 cDrive    := "Epson.drv"
 cNomeImp  := "LPT1"
 cAlias    := "SD3"
 cObserv   := "______________"
 cString   :="SD3"

 wnrel := SetPrint(cString, NomeProg, "", @titulo, cDesc1, cDesc2, cDesc3, .T., aOrd, .T., Tamanho,, .T.)
	
 If nLastKey == 27
  Return
 Endif
	
 SetDefault(aReturn,cString)
	
 If nLastKey == 27
  Return
 Endif
	
 Set Printer to &cNomeRel
 Set Printer On
 Set Device  to Printer
 nLin := 1
 SETPRC(0,0)
 _passou := .f.
	
 nTipo := If(aReturn[4]==1,15,18)
	
 Mv_Par01 := M->D3_DOC
	
 //DbSelectArea("SRA")
 //dbsetOrder(1) // filial, matricula
 DbSelectArea("SF5")
 dbsetOrder(1) // filial, codigo

 DbSelectArea("SD3")
 dbsetOrder(2) // filial, documento
 DbSeek(xFilial("SD3")+MV_PAR01,.T.)
	
 While !eof() .and. sd3->d3_doc == MV_PAR01
  If SD3->D3_TM == '200'
   DbSkip()
   Loop
  EndIf
		
  DbSelectArea("SI3")
  DBSetOrder(1)
  DbSeek(xFilial("SI3")+sd3->d3_cc)
  if Found()
   cDesc :=SI3->I3_DESC
  Else
   cDesc := Space(15)
  endif
		
  IF !EMPTY(M->AlmDes)
   DBSelectArea("SX5")
   DBSetOrder(1)
   DBSeek(xFilial("SX5")+"AL"+M->AlmDes)
   IF Found()
    cAlmDes := SX5->X5_DESCRI
   Else
	cAlmDes := Space(55)
   Endif
  ENDIF
		
  DbSelectArea("SF5")
  DBSetOrder(1)
  DbSeek(xFilial("SF5")+M->TipMov)
  if Found()
   cDesTip := SF5->F5_TEXTO
  ELSE
   cDesTip := space(30)
  endif
  
  if  nlin == 1
   Titulo := "MOVIMENTACAO INTERNA"
   @ nLin,00 PSAY CHR(15)
   Cabec1 := "NRo.DOCUMENTO..: "+SD3->D3_DOC+"     CENTRO DE CUSTO...: "+cDesc+"  USUARIO..: "+subs(cUsuario,7,15)+SPACE(04)+"("+M->TipMov+"-"+cDesTip+")"
   Cabec2 := "CODIGO      DESCRICAO DO PRODUTO                                      APRESENTACAO              QUANTIDADE      OBSERVACOES"
   Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   nlin := 8
   @ nLin, 00 PSAY CHR(18)
   nlin := nlin + 1
  endif
		
  DbSelectArea("SB1")
  DBSetOrder(1)
  DbSeek(xFilial("SB1") + sd3->d3_cod)
		
  DbSelectArea("SAH")
  DBSetOrder(1)
  DbSeek(xFilial("SAH") + SB1->B1_UM)
		
  If nLin == 32
   _passou := .t.
   nLin := nLin + 1
   @ nLin++,00 PSAY ""
   nLin := 1
   SETPRC(0,0)
   @ nLin,00 PSAY CHR(15)
   @ nLin++,00 PSAY "NRo.DOCUMENTO..: "+SD3->D3_DOC+"     CENTRO DE CUSTO...: "+SI3->I3_DESC+SPACE(33)+"("+sd3->d3_tm+"-"+sf5->f5_texto+")"
   @ nLin++,00 PSAY REPLICATE("-",131)
   @ nLin++,00 PSAY "CODIGO      DESCRICAO DO PRODUTO                                      APRESENTACAO              QUANTIDADE      OBSERVACOES"
   @ nLin++,00 PSAY REPLICATE("-",131)
   @ nLin,00 PSAY CHR(18)
  Endif
		
  if  sd3->d3_tm $ "200/900"
   @ nLin,00 PSAY Subs(SB1->B1_COD,1,5)+"  "+Subs(SB1->B1_DESC,1,32)+"  "+Subs(SAH->AH_UMRES,1,10)+"    "+TRANSFORM(sd3->d3_quant,"@E 999.9999")+" "+"Transferencia"
  else
   @ nLin,00 PSAY Subs(SB1->B1_COD,1,5)+"  "+Subs(SB1->B1_DESC,1,32)+"  "+Subs(SAH->AH_UMRES,1,10)+"    "+TRANSFORM(sd3->d3_quant,"@E 999.9999")+" "+cObserv
  Endif
  nlin := nlin + 1
		
  DbSelectArea("SD3")
  dbskip()
 enddo

 IF M->TipMov == '900'
  @ nLin,00 PSAY "OS ITENS ACIMA FORAM BAIXADOS DO ALMOXARIFADO "+M->Almori+"-"+Alltrim(M->DesAlm)+" E "
  nlin := nlin + 1
  @ nLin,00 PSAY "TRANSFERIDOS PARA O ALMOXARIFADO "+Alltrim(M->AlmDes)+"-"+M->cAlmDes
  nlin := nlin + 1
 ENDIF
 
 if _passou == .t.
  while nLin < 30
   nLin := nLin + 1
  Enddo
  nLin := nLin + 5
  @ nLin++, 00 PSAY ""
 else
  while nLin < 30
   nLin := nLin + 1
  Enddo
  nLin := nLin + 3 // +3
  @ nLin++,00 PSAY ""
 Endif
	
 SET DEVICE TO SCREEN
	
 If aReturn[5]==1
  dbCommitAll()
  SET PRINTER TO
  OurSpool(wnrel)
 Endif

 MS_FLUSH()
Return(Nil)
