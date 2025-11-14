#INCLUDE "HSP00019.ch"
#INCLUDE "RWMAKE.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ HSP00019 º Autor ³ Equipe G. Hospitalar º Data ³ 11/08/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Atend. Centro de Custos/Convenio                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GESTAO HOSPITALAR                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºAlteracoes³ Rogerio Faro                            º Data ³ 04/05/04  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºAlteracoes³ Jose Luiz Pinheiro Jr                   º Data ³ 25/06/04  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
User Function HSP00019()

ValidPerg()
if !Pergunte("HSPR19",.t.)
	Return(Nil)
Endif

Private nLin     := 80
Private cNomProg := "HSP00019"
Private cNomeRel := "HSP00019"
Private cDrive   := "Epson.drv"
Private cNomeImp := "LPT1"
Private cAlias   := "GAD"
Private cTitulo  := STR0001 //"Atendimentos Centro de Custo/Convenio"
Private M_Pag    := 1

If Mv_par04 = 1
	cTamanho  := "M"           // P/M/G
	nCaracter := 15
	Limite    := 132           // 80/132/220
	aOrdem    := {}           // Ordem do Relatorio
	nLastKey  := 0
	//  Private aReturn   := { "Zebrado", 1,"Administracao", 2, 2, 1, "", 1}
	Private aReturn   := {STR0002, 1,STR0003, 1, 1, 1, "", 1}  //"Zebrado"###"Administracao"
ElseIf Mv_par04 = 2
	cTamanho  := "P"           // P/M/G
	nCaracter := 18
	Limite    := 80            // 80/132/220
	aOrdem    := {}           // Ordem do Relatorio
	nLastKey  := 0
	aReturn   := { STR0002, 1,STR0003, 1, 1, 1, "", 1}  //"Zebrado"###"Administracao"
Endif

cNomeRel := SetPrint(cAlias,cNomeRel,nil ,@cTitulo,"","","",.F.,"",.T.,cTamanho,nil    ,nil    ,nil)

If nLastKey == 27
	Return(nil)
Endif

SetDefault(aReturn, cAlias)

If nLastKey == 27
	Return
Endif

If Mv_Par04 == 1
	Processa({|| RptAna() } )
ElseIf Mv_Par04 == 2
	Processa({|| RptSin() } )
Endif

Return(nil)


/////////////////////////////////////////////////////////////////
//   Funcao.:   RptAna - Relatorio Analitico                   //
//   Objetivo.: Enviar o Relatorio para Tela ou Impressora     //
/////////////////////////////////////////////////////////////////
Static Function RptAna()

Local   nCt       := 0
Private cComparar := ""

DbSelectArea("GAD")
dbsetorder(4) // por Data de Atendimento
nTReg := RecCount()
Dbseek(xFilial("GAD") + DTOS(MV_PAR01),.T.)

ProcRegua(nTReg)

aVetor := {}

While !Eof() .and. xFilial("GAD") == xFilial("GAD") .and. GAD->GAD_DATATE <= MV_PAR02
	
	IncProc(STR0004 + GAD->GAD_REGATE + STR0005 + DTOC(GAD->GAD_DATATE)) //"Registro Atendimento No "###"  Data "
	
	cGAD_NOMCON := Posicione("GA9", 1, xFilial("GA9") + GAD->GAD_CODCON, "GA9_NREDUZ")
	cGAD_DESCCU := HS_RDescCC(GAD->GAD_CCUINT)
	
	If (GAD->GAD_ATENDI <> "0" .AND. MV_PAR03 == 1) .or. (GAD->GAD_ATENDI == "0" .AND. MV_PAR03 == 2)
		Dbskip()
		loop
	EndIf
	
	IF GAD->GAD_TPALTA == '99' .OR. GAD->GAD_TPALTA == '18'    // 99=Cencelamento / 18=Evasao
		DBSkip()
		Loop
	ENDIF
	
	cDesPla := PadR(AllTrim(HS_DesPla(GAD->GAD_CODCON, GAD->GAD_CODPLA)), 09)
	
	If GAD->GAD_CODCLI == "0"
		cClinica := STR0006 //"Medica"
	ElseIf GAD->GAD_CODCLI == "1"
		cClinica := STR0007 //"Cirurg"
	ElseIf GAD->GAD_CODCLI == "2"
		cClinica := STR0008 //"Obstet"
	ElseIf GAD->GAD_CODCLI == "3"
		cClinica := STR0009 //"Pediat"
	EndIf
	
	aadd(aVetor, {GAD->GAD_CCUINT, GAD->GAD_CODCON, GAD->GAD_REGATE, cClinica })
	
	DbSelectArea("GAD")
	DbSkip()
Enddo

ASort(aVetor,,,{|x,y| x[1] + x[2] + x[3] < y[1] + y[2] + y[3] })

Set Printer to &cNomeRel
Set Printer On
Set Device  to Printer

cAtendi := if(MV_PAR03 == 1, STR0010, STR0011) //"Internacoes"###"Atendimentos Ambulatoriais"

cCabec1  := PadC(cAtendi + STR0012 + Dtoc(Mv_Par01) + STR0013 + Dtoc(Mv_Par02), Limite) //" no Periodo de: "###" a "
//                   1         2         3         4         5         6         7         8         9        10        11        12        13
//         0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
cCabec2  := STR0014 //"RegAte Paciente                        Data Atend  Data  Alta  Hora           Medico                         Convenio"
//                     123456 123456789012345678901234567890  06/02/1977  06/02/1977  12:34          123456789012345678901234567890

cCCusto  := ""

ProcRegua(Len(aVetor))

For nCt := 1 to Len(aVetor)
	IncProc(STR0015 + aVetor[nCt,1]) //"Centro de Custo "
	
	if aVetor[nCt, 1] <> cCCusto .or. nLin > 60
		if nCt > 1
			@ nLin++,000 PSAY Replicate("-", Limite)
			//    @ nLin,00    psay "Total Contas-->"
			nLin += 1
		endif
		
		if nLin > 60
			nLin := cabec(ctitulo, cCabec1, cCabec2, cNomProg, cTamanho, nCaracter) + 1
			nLin := 9
		endif
		
		@ nLin++,00  PSAY aVetor[nCt,1] + "-" + HS_RDescCC(aVetor[nCt,1])
		nLin ++
		
		cCCusto := aVetor[nCt,1]
	endif
	
	If aVetor[nCt,1] == cCCusto
		/*
		If cCodCon <> aVetor[nCt,2]
		cCodCon := aVetor[nCt,2]
		Loop
		Endif
		*/
		@ nLin,00  PSAY aVetor[nCt,3]
		@ nLin,07  PSAY SubStr(Posicione("GAD", 1, xFilial("GAD") + aVetor[nCt,3], "GAD_NOME"), 1, 30)
		@ nLin,39  PSAY Posicione("GAD", 1, xFilial("GAD") + aVetor[nCt,3], "GAD_DATATE")
		@ nLin,51  PSAY Posicione("GAD", 1, xFilial("GAD") + aVetor[nCt,3], "GAD_DATALT")
		@ nLin,63  PSAY Posicione("GAD", 1, xFilial("GAD") + aVetor[nCt,3], "GAD_HORATE")
//		@ nLin,70  PSAY aVetor[nCt,4]
		@ nLin,74  PSAY Posicione("GAD", 1, xFilial("GAD") + aVetor[nCt,3], "GAD_CODCRM") + "-" + ;
		SubStr(Posicione("SRA", 11, xFilial("SRA") + Posicione("GAD", 1, xFilial("GAD") + aVetor[nCt,3], "GAD_CODCRM"), "RA_NOME"), 1, 23)
		@ nLin,109 PSAY aVetor[nCt,2] + "-" + Posicione("GA9", 1, xFilial("GA9") + aVetor[nCt,2], "GA9_NREDUZ")
		nLin++
	Endif
	cCCusto := aVetor[nCt,1]
Next

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(cNomeRel)
Endif

Ms_Flush()

Return(nil)

/////////////////////////////////////////////////////////////////
//   Funcao.:   RptSin - Relatorio Sintetico                   //
//   Objetivo.: Enviar o Relatorio para Tela ou Impressora     //
/////////////////////////////////////////////////////////////////
Static Function RptSin()

Local   nCt       := 0

Private nTotEsp   := 0
Private nMed      := 0
Private nCir      := 0
Private nObste    := 0
Private nPediat   := 0
Private cComparar := ""

DbSelectArea("GAD")
dbsetorder(4) // por Data de Atendimento
nTReg := RecCount()
Dbseek(xFilial("GAD")+DTOS(MV_PAR01),.T.)

ProcRegua(nTReg)

aVetor := {}

While !Eof() .and. xFilial("GAD") == xFilial("GAD").and. GAD->GAD_DATATE <= MV_PAR02
	
	IncProc(STR0004 + GAD->GAD_REGATE + STR0005 + DTOC(GAD->GAD_DATATE)) //"Registro Atendimento No "###"  Data "
	
	cGAD_NOMCON := Posicione("GA9", 1, xFilial("GA9") + GAD->GAD_CODCON, "GA9_NREDUZ")
	cGAD_DESCCU := HS_RDescCC(GAD->GAD_CCUINT)
	
	If (GAD->GAD_ATENDI <> "0" .AND. MV_PAR03 == 1) .or. (GAD->GAD_ATENDI == "0" .AND. MV_PAR03 == 2)
		Dbskip()
		loop
	EndIf
	
	IF GAD->GAD_TPALTA == '99' .OR. GAD->GAD_TPALTA == '18'    // 99=Cencelamento / 18=Evasao
		DBSkip()
		Loop
	ENDIF
	
	cDesPla := PadR(AllTrim(HS_DesPla(GAD->GAD_CODCON, GAD->GAD_CODPLA)), 09)
	
	If GAD->GAD_CODCLI == "0"
		nMed := 1
	ElseIf GAD->GAD_CODCLI == "1"
		nCir := 1
	ElseIf GAD->GAD_CODCLI == "2"
		nObste := 1
	ElseIf GAD->GAD_CODCLI == "3"
		nPediat := 1
	EndIf
	
	nPos := Ascan(aVetor,{|x| x[1] + x[2] + x[3] == cGAD_DESCCU + GAD->GAD_CODCON + cGAD_NOMCON })
	
	If nPos > 0
		aVetor[nPos,4] += nMed
		aVetor[nPos,5] += nCir
		aVetor[nPos,6] += nObste
		aVetor[nPos,7] += nPediat
		aVetor[nPos,8] := aVetor[nPos,4] + aVetor[nPos,5] + aVetor[nPos,6] + aVetor[nPos,7]
	Else
		nTotEsp := nMed + nCir + nObste + nPediat
		aadd(aVetor, {cGAD_DESCCU, GAD->GAD_CODCON, cGAD_NOMCON, nMed, nCir, nObste, nPediat, nTotEsp})
	Endif
	DbSelectArea("GAD")
	DbSkip()
	nTotEsp := 0
	nMed    := 0
	nCir    := 0
	nObste  := 0
	nPediat := 0
Enddo

ASort(aVetor,,,{|x,y| x[1] + x[2] + x[3] < y[1] + y[2] + y[3] })

Set Printer to &cNomeRel
Set Printer On
Set Device  to Printer

cAtendi := if(MV_PAR03 == 1, STR0016, STR0017) //"Internacao              "###"Atendimento Ambulatorial"

cCabec1  := cAtendi + Space(23) + STR0018 + Dtoc(Mv_Par01) + STR0013 + Dtoc(Mv_Par02) //"Periodo: "###" a "
cCabec2  := STR0019 //"Cod  Convenio                          Medica  Cirurg  Obstet  Pediat  Total"
//           123  123456789012345678901234567890     1234    1234    1234    1234    1234

cCCusto  := ""
nTTotTot := 0
nTMed    := 0
nTCir    := 0
nTObste  := 0
nTPediat := 0
nTotTot  := 0

ProcRegua(Len(aVetor))

For nCt := 1 to Len(aVetor)
	IncProc(STR0015 + aVetor[nCt,1]) //"Centro de Custo "
	if aVetor[nCt, 1] <> cCCusto .or. nLin > 60
		if nCt > 1
			@ nLin++,40 PSAY Replicate("-", 40)
			@ nLin,00   psay STR0020 //"Total -->"
			@ nLin,40   PSAY Transform(nMed,"@E 9999")
			@ nLin,48   PSAY Transform(nCir,"@E 9999")
			@ nLin,56   PSAY Transform(nObste,"@E 9999")
			@ nLin,64   PSAY Transform(nPediat,"@E 9999")
			@ nLin,72   PSAY Transform(nTotTot,"@E 9999")
			nLin += 2
		endif
		
		if nLin > 60
			cabec(ctitulo, cCabec1, cCabec2, cNomProg, cTamanho, nCaracter)
			nLin := 9
		endif
		
		@ nLin++,00  PSAY aVetor[nCt,1]
		
		nTotTot := 0
		nMed    := 0
		nCir    := 0
		nObste  := 0
		nPediat := 0
		cCCusto := aVetor[nCt,1]
	endif
	
	@ nLin,00  PSAY aVetor[nCt,2]
	@ nLin,05  PSAY aVetor[nCt,3]
	@ nLin,40  PSAY Transform(aVetor[nCt,4],"@E 9999")
	@ nLin,48  PSAY Transform(aVetor[nCt,5],"@E 9999")
	@ nLin,56  PSAY Transform(aVetor[nCt,6],"@E 9999")
	@ nLin,64  PSAY Transform(aVetor[nCt,7],"@E 9999")
	@ nLin,72  PSAY Transform(aVetor[nCt,8],"@E 9999")
	nLin++
	nMed     += aVetor[nCt,4]
	nCir     += aVetor[nCt,5]
	nObste   += aVetor[nCt,6]
	nPediat  += aVetor[nCt,7]
	nTotTot  += aVetor[nCt,8]
	nTMed    += aVetor[nCt,4]
	nTCir    += aVetor[nCt,5]
	nTObste  += aVetor[nCt,6]
	nTPediat += aVetor[nCt,7]
	nTTotTot += aVetor[nCt,8]
Next
@ nLin++,40 PSAY Replicate("-", 40)
nLin++
@ nLin,00  psay STR0020 //"Total -->"
@ nLin,40  PSAY Transform(nMed,"@E 9999")
@ nLin,48  PSAY Transform(nCir,"@E 9999")
@ nLin,56  PSAY Transform(nObste,"@E 9999")
@ nLin,64  PSAY Transform(nPediat,"@E 9999")
@ nLin,72  PSAY Transform(nTotTot,"@E 9999")

nLin += 2
@ nLin, 00 psay Replicate("-", Limite)
nLin++
@ nLin,00  psay STR0021 //"Total Geral"
@ nLin,40  PSAY Transform(nTMed,"@E 9999")
@ nLin,48  PSAY Transform(nTCir,"@E 9999")
@ nLin,56  PSAY Transform(nTObste,"@E 9999")
@ nLin,64  PSAY Transform(nTPediat,"@E 9999")
@ nLin,72  PSAY Transform(nTTotTot,"@E 9999")

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(cNomeRel)
Endif

Ms_Flush()

Return(nil)

/*-----------------------------------------------------------------------------
Função   VALIDPERG
Descrição Verifica e inclui as perguntas no sx1
------------------------------------------------------------------------------*/
Static Function ValidPerg()
Local i:=0, j:=0
_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
aRegs :={}

AADD(aRegs,{"HSPR19","01"	,STR0022,"","","mv_ch1","D",8,0,0,"G","","mv_par01","",          "","","","","",           "","","","","","","","","","","","","","","","","","","","N",""}) //"Dt Inicio Atendto"
AADD(aRegs,{"HSPR19","02"	,STR0023,"","","mv_ch2","D",8,0,0,"G","","mv_par02","",          "","","","","",           "","","","","","","","","","","","","","","","","","","","N",""}) //"Dt Final Atendto "
AADD(aRegs,{"HSPR19","03"	,STR0024,"","","mv_ch3","N",1,0,1,"C","","mv_par03",STR0025,"","","","",STR0026,"","","","","","","","","","","","","","","","","","","","N",""}) //"Tipo Atendimento "###"Internacao"###"Ambulatorio"
AADD(aRegs,{"HSPR19","04"	,STR0027,"","","mv_ch4","N",1,0,1,"C","","mv_par04",STR0028, "","","","", STR0029, "","","","","","","","","","","","","","","","","","","","N",""}) //"Tipo de Impressao"###"Analitico"###"Sintetico"

cPerg :=aRegs[1,1]

For i:=1 to Len(aRegs)
	dbSeek(cPerg+aRegs[i,2])
	if !found()
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	endif
Next
dbSelectArea(_sAlias)
Return
