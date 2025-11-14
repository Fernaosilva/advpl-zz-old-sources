// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 08     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼
#Include "protheus.ch"
#Include "Fileio.ch"
#INCLUDE "ofiia280.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OFIIA280 ³ Autor ³ Fabio                 ³ Data ³ 26/03/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Gera arquivo intermediario de informacoes de faturamento   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteracao ³ Renata - 22/02/05 NF transposicao passou a ser considerada ³±±
±±³Alteracao ³ Manoel - 04/03/05 Alteracao para funcionar. Alterei tudo   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIIA280(cCodMar,dDataIni,dDataFin)

Local cIndSD2:="",cChaSD2:="",cCondSD2:=""

Private nIndSD2:=0
Private nIndSD1:=0
Private aCampos := {}
Private lAuto := If(Type("cCodMar")=="U",.f.,.t.)

Private aRotina := { { STR0001  ,"axPesqui", 0 , 1},;  //Pesquisar
{ STR0002 ,"IA280V",0 , 2},;    //Visualizar
{ STR0003 ,"Processa( {|| IA280IMP() } )",0 , 3}}    //Gerar Arq

Private cCadastro := OemToAnsi(STR0004)   //Faturamento Concessionaria

If lAuto
	
	aAltSx1  := { {"01",cCodMar,"","","","","","","","","","","","","","",""},;
	{"02",Dtoc(dDataIni),"","","","","","","","","","","","","","",""},;
	{"03",Dtoc(dDataFin),"","","","","","","","","","","","","","",""}}
	FG_AltSx1("OIA280","A",aAltSx1)
	Pergunte("OIA280", .F. )
	
Else
	
	If !Pergunte("OIA280", .T. )
		Return
	EndIf
	
EndIf

Set Delete Off

DbSelectArea("SBM")
DbSetOrder(1)

DbSelectArea("SB1")
DbSetOrder(1)

&& Ordena SD1 p/ Nf
DbSelectArea("SD1")
DbSetOrder(6)

&& Ordena SD2 p/ Nf
DbSelectArea("SD2")
DbSetOrder(5)

If lAuto
	
	DbSelectArea("SD2")
	
	Processa( {|| IA280IMP() } )
	
Else
	
	mBrowse(06,01,22,75,"SD2")
	
EndIf

Set Delete On

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IA280IMP  ºAutor  ³Fabio               º Data ³  02/16/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function IA280IMP()

Local cStatusNf:="" , cTipFat:="" , cLocVend:=""	, cTipTem := ""
Local lRet := .f.

aVetCampos := {}

aadd(aVetCampos,{ "TRB_CODMAR" , "C" , 3 , 0 })  && MARCA
aadd(aVetCampos,{ "TRB_DATREF" , "D" , 8 , 0 })  && DATA NF
aadd(aVetCampos,{ "TRB_GRUITE" , "C" , 4 , 0 })  && GRUPO
aadd(aVetCampos,{ "TRB_CODITE" , "C" ,27 , 0 })  && ITEM
aadd(aVetCampos,{ "TRB_SITNFI" , "C" , 1 , 0 })  && SITUACAO DA NF
aadd(aVetCampos,{ "TRB_QTDITE" , "N" , 7 , 0 })  && QUANTIDADE
aadd(aVetCampos,{ "TRB_VALTOT" , "N" ,10 , 2 })  && VALOR TOTAL
aadd(aVetCampos,{ "TRB_VALICM" , "N" ,10 , 2 })  && VALOR ICM
aadd(aVetCampos,{ "TRB_DEPGAR" , "C" , 2 , 0 })  && TIPO FATURAMENTO
aadd(aVetCampos,{ "TRB_LOCVEN" , "C",  1 , 0  }) && LOCAL DE VENDA

cArqTra := CriaTrab(aVetCampos, .T.)
DbUseArea( .T.,, cArqTra, "TRB", Nil, .F. )

DbSelectArea("TRB")
cArqInd1 := CriaTrab(NIL, .F.)
cChave := "TRB->TRB_CODITE+TRB->TRB_DEPGAR+TRB->TRB_LOCVEN+dtos(TRB->TRB_DATREF)+TRB->TRB_SITNFI
IndRegua("TRB",cArqInd1,cChave,,,STR0005)

// INICIO DA GRAVACAO NO VM0
// VENDA
DbSelectArea("SD2")
DbSetOrder(5)
DbSeek(xFilial("SD2") + Dtos(MV_PAR02) ,.T.)

If !lAuto
	ProcRegua( RecCount() )
EndIf

Do While !Eof() .And. SD2->D2_EMISSAO >= MV_PAR02 .And. SD2->D2_EMISSAO <= MV_PAR03 .And. SD2->D2_FILIAL==xFilial("SD2")
	
	SB1->(DbSeek(xFilial('SB1') + SD2->D2_COD ))
	
	SBM->(DbSeek(xFilial('SBM') + SB1->B1_GRUPO ))
	
	If SBM->BM_PROORI != '1' .or. SBM->BM_CODMAR != MV_PAR01 .or. SBM->BM_TIPGRU = '3'
		DbSelectArea("SD2")
		DbSkip()
		Loop
	Endif
	
	DbSelectArea("SF2")
	DbSetOrder(1)
	DbSeek(xFilial("SF2") + SD2->D2_DOC + SD2->D2_SERIE )
	
	DbSelectArea("SF4")
	DbSetOrder(1)
	DbSeek(xFilial("SF4") + SD2->D2_TES )
	
	if !SF4->F4_OPEMOV $ "04/05" //TRANSPOSICAO / VENDA
		DbSelectArea("SD2")
		DbSkip()
		loop
	endif
	
	If SF4->F4_ESTOQUE # "S"
		DbSelectArea("SD2")
		DbSkip()
		loop
	endif
	
	If SD2->D2_TIPO $ "D/B"
		DbSelectArea("SD2")
		DbSkip()
		loop
	endif
	
	DbSelectArea("SB1")
	DbSetOrder(1)
	DbSeek(xFilial("SB1") + SD2->D2_COD )
	
	If !lAuto
		IncProc( OemToAnsi( "NF " + SD2->D2_DOC + " Serie " + SD2->D2_SERIE + " Item " +SB1->B1_GRUPO + SB1->B1_CODITE ) )
	EndIf
	
	cLocVend	:= "3"
	cStatusNf:= "0"
	cTipFat  := "10"
	cTipTem  := Space(Len(VOI->VOI_TIPTEM))
	
	If SF2->F2_PREFORI == "OFI"
		
		DbSelectArea("VEC")
		DbSetOrder(4)
		DbSeek( xFilial("VEC") + SD2->D2_DOC + SD2->D2_SERIE + SB1->B1_GRUPO + SB1->B1_CODITE)
		
		&& Nao da para acessa pelo numero da NF por causa das Nf Canceladas(Apaga Numero NF)
		DbSelectArea("VO2")
		DbSetOrder(1)
		DbSeek( xFilial("VO2") + VEC->VEC_NUMOSV )
		
		Do While !Eof() .And. VO2->VO2_FILIAL + VO2->VO2_NUMOSV == xFilial("VO2") + VEC->VEC_NUMOSV
			
			If VO2->VO2_TIPREQ == "P"
				
				DbSelectArea("VO3")
				DbSetOrder(2)
				If DbSeek( xFilial("VO3") + SB1->B1_GRUPO + SB1->B1_CODITE + VO2->VO2_NOSNUM + VEC->VEC_TIPTEM )
					Exit
				EndIf
				
				
			EndIf
			
			DbSelectArea("VO2")
			DbSkip()
			
		EndDo
		
		DbSelectArea("VOI")
		DbSetOrder(1)
		DbSeek( xFilial("VOI") + VEC->VEC_TIPTEM )
		
		cTipTem  := VEC->VEC_TIPTEM
		cLocVend	:= "2"
		
		If VOI->VOI_SITTPO $ "1/4"     //  PUBLICO/REVISAO
			cTipFat  := "06"
		ElseIf VOI->VOI_SITTPO == "2"  //GARANTIA
			If !Empty(VO3->VO3_DEPGAR)
				If VO3->VO3_DEPGAR == "N"
					cTipFat  := "01" // Campanha Tecnica
				ElseIf VO3->VO3_DEPGAR == "E"
					cTipFat  := "02" // Extensao de Garantia
				ElseIf VO3->VO3_DEPGAR == "G"
					cTipFat  := "03" // Garantia
				ElseIf VO3->VO3_DEPGAR == "W"
					cTipFat  := "07" // Good Will
				ElseIf VO3->VO3_DEPGAR == "C"
					cTipFat  := "08" // Contrato de Manutencao
				Else
					cTipFat  := "10" // Outros
				Endif
			Else
				cTipFat  := "03"
			EndIf
		ElseIf VOI->VOI_SITTPO == "3"  //INTERNO
			if VOI->(FieldPos("VOI_CONTRA")) > 0
				if VOI->VOI_CONTRA = "1"
					cTipFat  := "09" // Contrato local
				else
					cTipFat := "10" //OUTROS - INTERNO
				endif 
			Else
				cTipFat := "10" //OUTROS - INTERNO
			Endif	
		else
			cTipFat := "10" //OUTROS
		EndIf
		
	ElseIf SF2->F2_PREFORI == "BAL"
		
		cTipFat  := "06"
		cLocVend	:= "1"
		
	EndIf
	
	If SD2->(Deleted())
		cStatusNf:= "1"
	EndIf
	
	If SF2->F2_TIPO == "D"
		cStatusNf:= "2"
	EndIf
	
	DbSelectArea("TRB")
	DbSetOrder(1)
	DbSeek( SB1->B1_CODITE + cTipFat + cLocVend + Dtos(SD2->D2_EMISSAO) + cStatusNf )
	
	RecLock("TRB", !Found() )
	
	TRB->TRB_CODMAR := SBM->BM_CODMAR
	TRB->TRB_DATREF := SD2->D2_EMISSAO
	TRB->TRB_GRUITE := SB1->B1_GRUPO
	TRB->TRB_CODITE := SB1->B1_CODITE
	TRB->TRB_SITNFI := cStatusNf
	TRB->TRB_QTDITE += SD2->D2_QUANT
	TRB->TRB_VALTOT += SD2->D2_TOTAL
	TRB->TRB_VALICM += SD2->D2_VALICM
	TRB->TRB_DEPGAR := cTipFat
	TRB->TRB_LOCVEN := cLocVend
	
	MsUnlock()
	
	
	DbSelectArea("SD2")
	DbSkip()
	
EndDo


// DEVOLUCOES DE VENDAS

DbSelectArea("SD1")
//DbSetOrder(nIndSD1)
DbSetOrder(6)
DbSeek(xFilial("SD1") + Dtos(MV_PAR02) ,.T.)

If !lAuto
	ProcRegua( RecCount() )
EndIf

Do While !Eof() .And. SD1->D1_DTDIGIT >= MV_PAR02 .And. SD1->D1_DTDIGIT <= MV_PAR03 .And. SD1->D1_FILIAL==xFilial("SD1")
	
	SB1->(DbSeek(xFilial('SB1') + SD1->D1_COD ))
	SBM->(DbSeek(xFilial('SBM') + SB1->B1_GRUPO ))
	
	If SBM->BM_PROORI != '1' .or. SBM->BM_CODMAR != MV_PAR01 .or. SBM->BM_TIPGRU = '3'
		DbSelectArea("SD1")
		DbSkip()
		Loop
	Endif
	
	DbSelectArea("SF1")
	DbSetOrder(1)
	DbSeek(xFilial("SF1") + SD1->D1_DOC + SD1->D1_SERIE )
	
	If SF1->F1_TIPO == "D"
		
		If SD1->(Deleted()) .and. SD1->D1_FORMUL # "S"
			DbSelectArea("SD1")
			DbSkip()
			loop
		endif
		
		DbSelectArea("SF4")
		DbSetOrder(1)
		DbSeek(xFilial("SF4") + SD1->D1_TES )
		
		If SF4->F4_ESTOQUE # "S"
			DbSelectArea("SD1")
			DbSkip()
			loop
		endif
		
		DbSelectArea("SF2")
		DbSetOrder(1)
		DbSeek(xFilial("SF2") + SD1->D1_NFORI + SD1->D1_SERIORI )
		
		DbSelectArea("SD2")
		DbSetOrder(3)
		DbSeek(xFilial("SD2") + SD1->D1_NFORI + SD1->D1_SERIORI )
		
		DbSelectArea("SB1")
		DbSetOrder(1)
		DbSeek(xFilial("SB1") + SD1->D1_COD )
		
		If !lAuto
			IncProc( OemToAnsi( "NF " + SD2->D2_DOC + " Serie " + SD2->D2_SERIE + " Item " +SB1->B1_GRUPO + SB1->B1_CODITE ) )
		EndIf
		
		DbSelectArea("SBM")
		DbSetOrder(1)
		DbSeek(xFilial("SBM") + SB1->B1_GRUPO )
		
		If SBM->BM_PROORI == "1" .And. SBM->BM_CODMAR == MV_PAR01 .and. SBM->BM_TIPGRU != '3'
					
			cLocVend	:= "3"
			cStatusNf:= "2"
			cTipFat  := "10"
			cTipTem  := Space(Len(VOI->VOI_TIPTEM))
			
			If SF2->F2_PREFORI == "OFI"
				
				DbSelectArea("VEC")
				DbSetOrder(4)
				DbSeek( xFilial("VEC") + SF2->F2_DOC + SF2->F2_SERIE + SB1->B1_GRUPO + SB1->B1_CODITE)
				
				&& Nao da para acessa pelo numero da NF por causa das Nf Canceladas(Apaga Numero NF)
				DbSelectArea("VO2")
				DbSetOrder(1)
				DbSeek( xFilial("VO2") + VEC->VEC_NUMOSV )
				
				Do While !Eof() .And. VO2->VO2_FILIAL + VO2->VO2_NUMOSV == xFilial("VO2") + VEC->VEC_NUMOSV
					
					If VO2->VO2_TIPREQ == "P"
						
						DbSelectArea("VO3")
						DbSetOrder(2)
						If DbSeek( xFilial("VO3") + SB1->B1_GRUPO + SB1->B1_CODITE + VO2->VO2_NOSNUM + VEC->VEC_TIPTEM )
							Exit
						EndIf
						
					EndIf
					
					DbSelectArea("VO2")
					DbSkip()
					
				EndDo
				
				DbSelectArea("VOI")
				DbSetOrder(1)
				DbSeek( xFilial("VOI") + VEC->VEC_TIPTEM )
				
				cTipTem  := VEC->VEC_TIPTEM
				cLocVend	:= "2"
				
				If VOI->VOI_SITTPO $ "1/4"    //PUBLICO/REVISAO
					cTipFat  := "06"
				ElseIf VOI->VOI_SITTPO == "2" //GARANTIA
					If !Empty(VO3->VO3_DEPGAR)
						If VO3->VO3_DEPGAR == "N"
							cTipFat  := "01" // Campanha Tecnica
						ElseIf VO3->VO3_DEPGAR == "E"
							cTipFat  := "02" // Extensao de Garantia
						ElseIf VO3->VO3_DEPGAR == "G"
							cTipFat  := "03" // Garantia
						ElseIf VO3->VO3_DEPGAR == "W"
							cTipFat  := "07" // Good Will
						ElseIf VO3->VO3_DEPGAR == "C"
							cTipFat  := "08" // Contrato de Manutencao
						Else
							cTipFat  := "10" // Outros
						Endif
					Else
						cTipFat  := "03"
					EndIf
				ElseIf VOI->VOI_SITTPO == "3"  //INTERNO
					if VOI->(FieldPos("VOI_CONTRA")) > 0
						if VOI->VOI_CONTRA = "1"
							cTipFat  := "09" // Contrato local
						else
							cTipFat := "10" //OUTROS - INTERNO
						endif
	                Else
						cTipFat := "10" //OUTROS - INTERNO
	                Endif
				else
					cTipFat := "10" //OUTROS
				EndIf
				
			ElseIf SF2->F2_PREFORI == "BAL"
				
				cTipFat  := "06"
				cLocVend	:= "1"
				
			EndIf
			
			If SD1->(Deleted())
				cStatusNf:= "1"
			EndIf
			
			DbSelectArea("TRB")
			DbSetOrder(1)
			DbSeek( SB1->B1_CODITE + cTipFat + cLocVend + Dtos(SD1->D1_DTDIGIT) + cStatusNf )
			
			RecLock("TRB",!Found() )
			
			TRB->TRB_CODMAR := SBM->BM_CODMAR
			TRB->TRB_DATREF := SD1->D1_DTDIGIT
			TRB->TRB_GRUITE := SB1->B1_GRUPO
			TRB->TRB_CODITE := SB1->B1_CODITE
			TRB->TRB_SITNFI := cStatusNf
			TRB->TRB_QTDITE += SD1->D1_QUANT
			TRB->TRB_VALTOT += SD1->D1_TOTAL
			TRB->TRB_VALICM += SD1->D1_VALICM
			TRB->TRB_DEPGAR := cTipFat
			TRB->TRB_LOCVEN := cLocVend
			
			MsUnlock()
			
		EndIf
		
	Endif
	
	DbSelectArea("SD1")
	DbSkip()
	
EndDo
    
// PONTO DE ENTRADA ANTES DA GRAVAÇÃO DO VM0
If ExistBlock("OIA280AG")
	lRet := ExecBlock("OIA280AG",.f.,.f.)
EndIf

if lRet

	dbselectArea("TRB")
	dbgotop()

	do while !eof()
	
		dbselectArea("VM0")
	
		RecLock("VM0", .T. )
		VM0->VM0_FILIAL := xFilial("VM0")
		VM0->VM0_CODMAR := TRB->TRB_CODMAR
		VM0->VM0_DATREF := TRB->TRB_DATREF
		VM0->VM0_GRUITE := TRB->TRB_GRUITE
		VM0->VM0_CODITE := TRB->TRB_CODITE
		VM0->VM0_SITNFI := TRB->TRB_SITNFI
		VM0->VM0_QTDITE += TRB->TRB_QTDITE
		VM0->VM0_VALTOT += TRB->TRB_VALTOT
		VM0->VM0_VALICM += TRB->TRB_VALICM
		VM0->VM0_DEPGAR := TRB->TRB_DEPGAR
		VM0->VM0_LOCVEN := TRB->TRB_LOCVEN
	
		MsUnlock()
	
		dbselectArea("TRB")
		dbskip()
	
	enddo


Endif
TRB->(DBCLOSEAREA())

#IFNDEF TOP
	If File(cArqTra+OrdBagExt())
		fErase(cArqTra+OrdBagExt())
	Endif
#ENDIF

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IA280V    ºAutor  ³Fabio               º Data ³  26/03/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Visualisa Faturamento                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Oficina                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function IA280V(cAlias,nReg,nOpc)

CAMPIA280()
AxVisual(cAlias,nReg,nOpc,aCampos)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CAMPIA280 ºAutor  ³Fabio               º Data ³  26/03/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Monta campo que aparecerao na tela                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Oficina                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CAMPIA280()

DbSelectArea("SX3")
dbSeek("SD2")

aCampos := {}

While !eof() .and. x3_arquivo == "SD2"
	If X3USO(x3_usado).and.cNivel>=x3_nivel
		aadd(aCampos,x3_campo)
	EndIf
	
	dbskip()
	
Enddo

DbSelectArea("SD2")

Return
