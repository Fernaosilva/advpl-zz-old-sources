// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 13     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#INCLUDE "OFIPR140.ch"
#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ OFIPR140 ³ Autor ³ Thiago                ³ Data ³ 08/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Pecas sem Movimento de ENTRADA e SAIDA                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIPR140

Private aVetCampos := {}
Private cAno   := strzero(Year(dDataBase),4)
Private cMes   := strzero(Month(dDataBase)-1,2)
If cMes == "00"
	cAno := strzero(Year(dDataBase)-1,4)
	cMes := "12"
EndIf

Return OFPR140R3() // Executa versão anterior do fonte

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OFPR140R3³ Autor ³  Thiago        ³ Data ³ 21/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Pecas sem Movimento de ENTRADA e SAIDA              |±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFPR140R3()

Private cTitulo   := STR0001
Private cCabec1   := ""
Private cCabec2   := ""
Private cDesc1    := ""
Private cDesc2    := ""
Private cDesc3    := ""
Private cAlias    := "VO2"
Private nLin      := 1
Private aPag      := 1
Private aReturn   := { STR0002, 1,STR0003, 2, 2, 1, "",1 }
Private cTamanho  := "P"           // P/M/G
Private Limite    := 80          // 80/132/220
Private cNomProg  := "OFIPR140"
Private cNomeRel  := "OFIPR140"
Private nLastKey  := 0
Private nCaracter := 18
Private cPerg     := "OFP140"
Private aLOCALI2  := {}
Private cIndSB5
Private cChave
Private cArqTra
Private nQtdDis := 0
Private aVetCampos := {}

cNomeRel := SetPrint(cAlias,cNomeRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.f.,,.f.,cTamanho)
if nlastkey == 27
	return
Endif
PERGUNTE(cPerg,.f.)

set printer to &cNomeRel
set printer on
set device to printer

SetDefault(aReturn,cAlias)
RptStatus({|lEnd| ImpOSInt(@lEnd,cNomeRel,cAlias)},cTitulo)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ImpOSInt ³ Autor ³  Thiago        ³ Data ³ 21/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Impressao									                |±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpOSInt(lEnd,wNRel,cAlias)

M_PAG  := 1
nLin   := 1
aPag   := 1
clin   := 1
cAno   := strzero(Year(dDataBase),4)
cMes   := strzero(Month(dDataBase)-1,2)
If cMes == "00"
	cAno := strzero(Year(dDataBase)-1,4)
	cMes := "12"
EndIf

// Cria Arquivo de Trabalho
aadd(aVetCampos,{ "TRB_LOCALI" , "C" ,TamSx3("B5_LOCALI2")[1]		, 0 })  // Endereco DMS
aadd(aVetCampos,{ "TRB_GRUPO"   , "C" ,TamSx3("VO3_GRUITE4")[1]	, 0 })  // Grupo do Item
aadd(aVetCampos,{ "TRB_CODIGO"  , "C" ,TamSx3("VO3_CODITE")[1]		, 0 })  // Codigo do Item
aadd(aVetCampos,{ "TRB_DESC"    , "C" ,TamSx3("B1_DESC")[1]		, 0 })  // Descricao do Item
aadd(aVetCampos,{ "TRB_ABCVEN"  , "C" ,TamSx3("BL_ABCVEND")[1]		, 0 })  // Classificacao do ABC VENDA
aadd(aVetCampos,{ "TRB_ABCCUS"  , "C" ,TamSx3("BL_ABCCUST")	[1]		, 0 })  // Classificacao do ABC CUSTO
aadd(aVetCampos,{ "TRB_DISPON"  , "N", TamSx3("B2_QATU")[1]		, TamSx3("B2_QATU")[2]  })  // Quantidade Disponivel
aadd(aVetCampos,{ "TRB_PECINT"  , "C", TamSx3("B1_COD")[1]			,  0 })  // Codigo Interno da Peca
aadd(aVetCampos,{ "TRB_TIPO"    , "C",  1 							,  0 })  // Movimentado / Nao Movimentado

cArqInd1 := CriaTrab(NIL, .F.)
If GETVERSAO(.F.) < "12"
	cArqTra := CriaTrab(aVetCampos, .T.)
	DbUseArea( .T.,, cArqTra, "TRB", Nil, .F. )
	DbSelectArea("TRB")
	cChave := "TRB->TRB_LOCALI+TRB->TRB_GRUPO+TRB->TRB_CODIGO"
	IndRegua("TRB",cArqInd1,cChave,,,OemToAnsi(STR0001) )
Else
	oTempTable := FWTemporaryTable():New( "TRB" )
	oTempTable:SetFields( aVetCampos )
	oTempTable:AddIndex(cArqInd1, {"TRB_LOCALI","TRB_GRUPO","TRB_CODIGO"} )
	oTempTable:Create()
	DbSelectArea("TRB")
EndIf

DbSelectArea("VO2")
DbSetOrder(3)
DbSeek(xFilial("VO2")+dtos(mv_par01),.t.)
SetRegua( (RecCount()/10) )
ni := 0
While ! VO2->(Eof()) .and. xFilial("VO2") == VO2->VO2_FILIAL
	ni++
	If ni == 10
		ni := 0
		IncRegua()
	EndIf
   if !Empty(mv_par01) .and. !Empty(mv_par02)
      if VO2->VO2_DATREQ > mv_par02
         Exit
      Endif
   Endif

  nQtdDis  := 0
  nQtTotal := 0

  cAl := GetNextAlias()
  cQuery := " SELECT VO3_CODITE,VO3_GRUITE,VO3_PECINT, SB1.R_E_C_N_O_ recnoB1, SB5.R_E_C_N_O_ recnoB5 "
  cQuery += "   FROM " + RetSqlName('VO3') + " VO3 "
  cQuery += "   JOIN " + RetSqlName('SB1') + " SB1 ON B1_FILIAL = '"+xFilial('SB1')+"' AND B1_CODITE = VO3_CODITE AND B1_GRUPO = VO3_GRUITE AND SB1.D_E_L_E_T_ = ' ' "
  cQuery += "   JOIN " + RetSqlName('SB5') + " SB5 ON B5_FILIAL = '"+xFilial('SB5')+"' AND B5_COD    = B1_COD AND SB5.D_E_L_E_T_ = ' ' "
  cQuery += "  WHERE VO3_FILIAL = '"+xFilial('VO3')+"' "
  cQuery += "    AND VO3_NOSNUM = '"+VO2_NOSNUM+"' "
  cQuery += "    AND VO3.D_E_L_E_T_ = ' ' "
  dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery),cAl, .F., .T. )
  While ! (cAl)->(EOF())
    SB1->(dbGoto((cAl)->recnoB1))
    SB5->(dbGoto((cAl)->recnoB5))
    cLOCALI2 := FM_PRODSBZ(SB1->B1_COD,"SB5->B5_LOCALI2")
    if !Empty(mv_par03) .and. !Empty(mv_par04)
       if cLOCALI2 < mv_par03 .or. cLOCALI2 > mv_par04
          (cAl)->(dbSkip())
          Loop
       Endif
    Endif

    dbSelectArea("SB2")
    dbSetOrder(1)
    If dbSeek(xFilial("SB2") + SB1->B1_COD + FM_PRODSBZ(SB1->B1_COD,"SB1->B1_LOCPAD") )
      DbSelectArea( "SBL" )
      DbSetOrder(1)
      DbSeek( xFilial("SBL") + SB1->B1_COD + cAno + cMes , .f. )

      DbSelectArea("TRB")
      If !dbSeek(cLOCALI2+(cAl)->VO3_GRUITE+(cAl)->VO3_CODITE)
        RecLock("TRB",.t.)
        TRB->TRB_LOCALI  := cLOCALI2
        TRB->TRB_GRUPO   := (cAl)->VO3_GRUITE
        TRB->TRB_CODIGO  := (cAl)->VO3_CODITE
        TRB->TRB_DESC    := SB1->B1_DESC
        TRB->TRB_ABCVEN  := SBL->BL_ABCVEND
        TRB->TRB_ABCCUS  := SBL->BL_ABCCUST
        TRB->TRB_PECINT  := (cAl)->VO3_PECINT
        TRB->TRB_DISPON  := SaldoSB2()
        TRB->TRB_TIPO    := "S"
        MsUnlock()
      EndIf
    EndIf

    (cAl)->(dbSkip())
  End
  (cAl)->(dbCloseArea())
  VO2->(dbSkip())
Enddo

cSeek := ""
DbSelectArea("SD2")
DbSetOrder(5)
DbSeek(xFilial("SD2") + dtos(mv_par01) ,.t.)
SetRegua( (RecCount()/10) )
ni := 0
While ! SD2->(Eof()) .and. xFilial("SD2") == SD2->D2_FILIAL
	ni++
	If ni == 10
		ni := 0
		IncRegua()
	EndIf
  If !Empty(mv_par01) .and. !Empty(mv_par02)
    If SD2->D2_EMISSAO > mv_par02
      Exit
    EndIf
  EndIf
 	DbSelectArea( "SF4" )
	DbSetOrder(1)
	DbSeek( xFilial("SF4") + SD2->D2_TES )
	If SF4->F4_ESTOQUE == "N"
		DbSelectArea("SD2")
		Dbskip()
		Loop
	EndIf
   If cSeek # SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA
	   cSeek := SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA
	   dbSelectArea("SF2")
   	dbSetOrder(1)
	   dbSeek(xFilial("SF2") + cSeek )
		nQtdDis  := 0
   	nQtTotal := 0
	EndIf
	If ( SF2->F2_PREFORI $  GetNewPar("MV_PREFOFI","OFI")+"/"+GetNewPar("MV_PREFVEI","VEI") )
		DbSelectArea("SD2")
		DbSkip()
		Loop
	EndIf
   DbSelectArea("SB1")
   DbSetOrder(1)
   DbSeek(xFilial("SB1") + SD2->D2_COD )
   DbSelectArea("SB5")
   DbSetOrder(1)
   DbSeek(xFilial("SB5") + SB1->B1_COD )
   cLOCALI2 := FM_PRODSBZ(SB1->B1_COD,"SB5->B5_LOCALI2")
   if !Empty(mv_par03) .and. !Empty(mv_par04)
      if cLOCALI2 < mv_par03 .or. cLOCALI2 > mv_par04
         dbSelectArea("SD2")
         dbSkip()
         Loop
      Endif
   Endif
  dbSelectArea("SB2")
  dbSetOrder(1)
  If dbSeek(xFilial("SB2") + SB1->B1_COD + FM_PRODSBZ(SB1->B1_COD,"SB1->B1_LOCPAD") )
    DbSelectArea( "SBL" )
    DbSetOrder(1)
    DbSeek( xFilial("SBL") + SB1->B1_COD + cAno + cMes , .f. )
    DbSelectArea("TRB")
    If !dbSeek(cLOCALI2+SD2->D2_GRUPO+SB1->B1_CODITE )
      RecLock("TRB",.t.)
      TRB->TRB_LOCALI   := cLOCALI2
      TRB->TRB_GRUPO   := SD2->D2_GRUPO
      TRB->TRB_CODIGO  := SB1->B1_CODITE
      TRB->TRB_DESC    := SB1->B1_DESC
      TRB->TRB_ABCVEN  := SBL->BL_ABCVEND
      TRB->TRB_ABCCUS  := SBL->BL_ABCCUST
      TRB->TRB_PECINT  := SD2->D2_COD
      TRB->TRB_DISPON  := SaldoSB2()
      TRB->TRB_TIPO    := "S"
      MsUnlock()
    EndIf
  EndIf
  DbSelectArea("SD2")
  DbSkip()
Enddo

cSeek := ""
DbSelectArea("SD1")
DbSetOrder(6)
DbSeek(xFilial("SD1") + dtos(mv_par01) ,.t.)
SetRegua( (RecCount()/10) )
ni := 0
While !Eof() .and. xFilial("SD1") == SD1->D1_FILIAL
	ni++
	If ni == 10
		ni := 0
		IncRegua()
	EndIf
   If !Empty(mv_par01) .and. !Empty(mv_par02)
      If SD1->D1_DTDIGIT > mv_par02
         Exit
      EndIf
   EndIf
 	DbSelectArea( "SF4" )
	DbSetOrder(1)
	DbSeek( xFilial("SF4") + SD1->D1_TES )
	If SF4->F4_ESTOQUE == "N"
		DbSelectArea("SD1")
		Dbskip()
		Loop
	EndIf
   If cSeek # SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA
      cSeek := SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA
      dbSelectArea("SF1")
      dbSetOrder(1)
      dbSeek(xFilial("SF1") + cSeek )
      nQtdDis  := 0
      nQtTotal := 0
	EndIf
  If Empty(SF1->F1_STATUS)
    DbSelectArea("SD1")
    Dbskip()
    Loop
  Endif
  DbSelectArea("SB1")
  DbSetOrder(1)
  DbSeek(xFilial("SB1") + SD1->D1_COD )
  DbSelectArea("SB5")
  DbSetOrder(1)
  DbSeek(xFilial("SB5") + SB1->B1_COD )
  cLOCALI2 := FM_PRODSBZ(SB1->B1_COD,"SB5->B5_LOCALI2")
  if !Empty(mv_par03) .and. !Empty(mv_par04)
    if cLOCALI2 < mv_par03 .or. cLOCALI2 > mv_par04
       dbSelectArea("SD1")
       dbSkip()
       Loop
    Endif
  Endif
  DbSelectArea("SB2")
  DbSetOrder(1)
  If DbSeek(xFilial("SB2") + SB1->B1_COD + FM_PRODSBZ(SB1->B1_COD,"SB1->B1_LOCPAD") )
    DbSelectArea( "SBL" )
    DbSetOrder(1)
    DbSeek( xFilial("SBL") + SB1->B1_COD + cAno + cMes , .f. )
    DbSelectArea("TRB")
   	If !dbSeek( cLOCALI2 + SD1->D1_GRUPO + SB1->B1_CODITE )
      RecLock("TRB",.t.)
      TRB->TRB_LOCALI  := cLOCALI2
      TRB->TRB_GRUPO   := SD1->D1_GRUPO
      TRB->TRB_CODIGO  := SB1->B1_CODITE
      TRB->TRB_DESC    := SB1->B1_DESC
      TRB->TRB_ABCVEN  := SBL->BL_ABCVEND
      TRB->TRB_ABCCUS  := SBL->BL_ABCCUST
      TRB->TRB_PECINT  := SD1->D1_COD
      TRB->TRB_DISPON  := SaldoSB2()
      TRB->TRB_TIPO    := "S"
      MsUnlock()
    EndIf
  EndIf
  DbSelectArea("SD1")
  DbSkip()
EndDo
If MV_PAR06 >= 2

	If SuperGetMV("MV_ARQPROD",.F.,"SB1") <> "SBZ" .or. SBZ->(FieldPos("BZ_LOCALI2")) == 0
		DbSelectArea("SB5")
		DbSetOrder(1)
		DbSeek(xFilial("SB5"))
		SetRegua( (RecCount()/10) )
		ni := 0
		While !Eof() .and. xFilial("SB5") == SB5->B5_FILIAL
			ni++
			If ni == 10
				ni := 0
				IncRegua()
			EndIf
      if !Empty(mv_par03) .and. !Empty(mv_par04)
        if SB5->B5_LOCALI2 < mv_par03 .or. SB5->B5_LOCALI2 > mv_par04
           dbSelectArea("SB5")
           dbSkip()
           Loop
        Endif
      Endif
      DbSelectArea("SB1")
      DbSetOrder(1)
      DbSeek(xFilial("SB1") + SB5->B5_COD )
      DbSelectArea("TRB")
      If dbSeek( SB5->B5_LOCALI2 + SB1->B1_GRUPO + SB1->B1_CODITE )
		    DbSelectArea("SB5")
		    DbSkip()
		    Loop
		  Endif
		  DbSelectArea("SB2")
		  DbSetOrder(1)
		  If DbSeek(xFilial("SB2") + SB1->B1_COD + FM_PRODSBZ(SB1->B1_COD,"SB1->B1_LOCPAD") )
        DbSelectArea( "SBL" )
        DbSetOrder(1)
        DbSeek( xFilial("SBL") + SB1->B1_COD + cAno + cMes , .f. )
        DbSelectArea("TRB")
        RecLock("TRB",.t.)
        TRB->TRB_LOCALI  := SB5->B5_LOCALI2
        TRB->TRB_GRUPO   := SB1->B1_GRUPO
        TRB->TRB_CODIGO  := SB1->B1_CODITE
        TRB->TRB_DESC    := SB1->B1_DESC
        TRB->TRB_ABCVEN  := SBL->BL_ABCVEND
        TRB->TRB_ABCCUS  := SBL->BL_ABCCUST
        TRB->TRB_PECINT  := SB5->B5_COD
        TRB->TRB_DISPON  := SaldoSB2()
        TRB->TRB_TIPO    := "N"
        MsUnlock()
	   	EndIf
		  DbSelectArea("SB5")
		  DbSkip()
		EndDo
	Else
		DbSelectArea("SBZ")
		DbSetOrder(1)
		DbSeek(xFilial("SBZ"))
		SetRegua( (RecCount()/10) )
		ni := 0
		While ! SBZ->( Eof() ) .and. xFilial("SBZ") == SBZ->BZ_FILIAL
			ni++
			If ni == 10
				ni := 0
				IncRegua()
			EndIf
      if !Empty(mv_par03) .and. !Empty(mv_par04)
         if SBZ->BZ_LOCALI2 < mv_par03 .or. SBZ->BZ_LOCALI2 > mv_par04
            dbSelectArea("SBZ")
            dbSkip()
            Loop
         Endif
      Endif
		  DbSelectArea("SB1")
		  DbSetOrder(1)
		  DbSeek(xFilial("SB1") + SBZ->BZ_COD )
      DbSelectArea("TRB")
      If dbSeek( SBZ->BZ_LOCALI2 + SB1->B1_GRUPO + SB1->B1_CODITE )
        DbSelectArea("SBZ")
        DbSkip()
        Loop
      Endif
      DbSelectArea("SB2")
      DbSetOrder(1)
      If DbSeek(xFilial("SB2") + SB1->B1_COD + FM_PRODSBZ(SB1->B1_COD,"SB1->B1_LOCPAD") )
        DbSelectArea( "SBL" )
        DbSetOrder(1)
        DbSeek( xFilial("SBL") + SB1->B1_COD + cAno + cMes , .f. )
        DbSelectArea("TRB")
        RecLock("TRB",.t.)
        TRB->TRB_LOCALI := SBZ->BZ_LOCALI2
        TRB->TRB_GRUPO  := SB1->B1_GRUPO
        TRB->TRB_CODIGO := SB1->B1_CODITE
        TRB->TRB_DESC   := SB1->B1_DESC
        TRB->TRB_ABCVEN := SBL->BL_ABCVEND
        TRB->TRB_ABCCUS := SBL->BL_ABCCUST
        TRB->TRB_PECINT := SB1->B1_COD
        TRB->TRB_DISPON := SaldoSB2()
        TRB->TRB_TIPO   := "N"
        MsUnlock()
      EndIf
      DbSelectArea("SBZ")
      DbSkip()
		EndDo
	EndIf
EndIf

cCabec1 := STR0001+"   -   "+dtoc(mv_par01)+STR0005+dtoc(mv_par02)+"   -   "+If(mv_par06==1,STR0006,If(mv_par06==2,STR0007,STR0008))
cCabec2 := STR0009
nLin := Cabec(cTitulo,cCabec1,cCabec2,cNomProg, cTamanho,nCaracter)+1

dbSelectArea("TRB")
dbGotop()
While !Eof()
   if nlin >= 58
      nlin := 1
      nLin := Cabec(cTitulo,cCabec1,cCabec2,cNomProg,cTamanho,nCaracter)+1
   Endif
	If MV_PAR06 == 2
		If TRB->TRB_TIPO == "N"
			@ nlin++, 001 pSay substr(TRB->TRB_LOCALI,1,10)+TRB->TRB_GRUPO+substr(TRB->TRB_CODIGO,1,17)+" "+substr(TRB->TRB_DESC,1,22)+" "+TRB->TRB_ABCVEN+TRB->TRB_ABCCUS+" _____"+If(mv_par05==1,transform(TRB->TRB_DISPON, PesqPict("SB2","B2_QATU")),"")
		EndIf
	Else
	   @ nlin++, 001 pSay substr(TRB->TRB_LOCALI,1,10)+TRB->TRB_GRUPO+substr(TRB->TRB_CODIGO,1,17)+" "+substr(TRB->TRB_DESC,1,22)+" "+TRB->TRB_ABCVEN+TRB->TRB_ABCCUS+" _____"+If(mv_par05==1,transform(TRB->TRB_DISPON, PesqPict("SB2","B2_QATU")),"")
	EndIf
   dbSelectArea("TRB")
   dbSkip()
Enddo

TRB->(DBCLOSEAREA())

If GETVERSAO(.F.) < "12"
	#IFNDEF TOP
		If File(cArqTra+OrdBagExt())
			fErase(cArqTra+OrdBagExt())
		Endif
	#ENDIF
Else
	oTempTable:Delete()
EndIf

Eject
Set Printer to
Set device to Screen
MS_FLUSH()
If aReturn[5] == 1
   OurSpool(cNomeRel)
EndIf

Return
