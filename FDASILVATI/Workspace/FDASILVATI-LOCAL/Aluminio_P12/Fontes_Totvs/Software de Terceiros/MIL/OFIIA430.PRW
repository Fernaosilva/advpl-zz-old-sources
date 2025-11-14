// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 02     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#Include "PROTHEUS.Ch"
#Include "OFIIA430.CH"

/*
ANTIGO M_ACDPSC
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OFIIA430 ³ Autor ³ Luis Delorme          ³ Data ³ 08/09/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Faz alteracao de precos SCANIA  - ENVDCP - EYA / EYB       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Rafael Gonc ³09/11/10³      ³ Passado para projeto                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Sugestes 28/10/10

O caminho para pegar os arquivos deve ter mais uma pasta formada pela empresa e filial

Campos customizados no VI3 usados que devem ser projeto
VI3_FATDES - VW
VI3_DESEXP - VW
VI3_PERDES - SC
VI3_INDCLI - SC
VI3_MONOFA - SC
VI3_COFINS - SC
VI3_PIS	  - SC
VI3_PVISTA - SC
VI3_VALMC  - SC
VI3_CODMC  - SC
VI3_CODCAI - SC - OFIIA020
/*/
Function OFIIA430()
Local i := 0

Local aSM0 := FWArrFilAtu(cEmpAnt,cFilAnt) // Filial Origem (Filial logada)
Private cEmpFil := ALLTRIM(aSM0[1])+ALLTRIM(aSM0[2])
Private aMC := {}

If !MsgYesNo(STR0001)
	Return
Endif

aFiles := {}
aSize := {}
aVetCampos:={}

FM_Direct("\INT\IMP\PEC\"+cEmpFil+"\",.f.,.T.)


ADIR("\INT\IMP\PEC\"+cEmpFil+"\*.*",aFiles,aSize)

//
// Vamos encontrar primeiro o arquivo que contem as informacoes
// sobre os indices de reposicao e mostrar ao usuario
//
if Len(aSize)== 0
	// nao tem arquivos para importar
	MsgStop(STR0002,STR0003)
	return
endif

// o algoritmo abaixo acha o indice
// do arquivo com menor tamanho
nMenor :=1
nValor := aSize[1]
for i = 2 to len(aSize)
	if aSize[i] < nValor
		nMenor := i
		nValor := aSize[i]
	endif
next
cFile :="\INT\IMP\PEC\"+cEmpFil+"\"+aFiles[nMenor]
///////////////////////////////////////////////////////////////////////////
//          C r i a     A r q u i v o    d e    T r a b a l h o          //
///////////////////////////////////////////////////////////////////////////
aadd(aVetCampos,{ "TRB_LINHA" , "C" , 260 , 0 })     //  Linha Texto  //
///////////////////////////////////////////////////////////////////////////

cArqTra := CriaTrab(aVetCampos, .T.)
DbUseArea( .T.,, cArqTra, "TRB", .F. , .F. )    // 5o.PARAM .F. -> exclusivo

//
// Zera o arquivo de trabalho para comecar
// a importar a tabela de reposicao
//
DbSelectArea("TRB")
ZAP
Append From &cFile sdf
DBGoTo(3)
// se o menor arquivo nao for o EYA ..... melhor abortar
if Left(TRB_LINHA,3) # "EYA"
	MsgStop(STR0004+CHR(13)+CHR(10)+STR0005+aFiles[nMenor],STR0003)
	return
endif
//
// ok... o menor eh o EYA... vamos importar pro VET
//
DbSelectArea("TRB")
while !eof()
	DBSelectArea("VET")
	if Left(TRB->TRB_LINHA,3) == "EYA"
		reclock("VET",.t.)
		VET->VET_CODCON := VAL( Subs(TRB->TRB_LINHA,7,5))
		VET->VET_NOMCON := SUBS(TRB->TRB_LINHA,15,2)+SUBS(TRB->TRB_LINHA,20,2)
		VET->VET_DTAVAL := STOD(SUBS(TRB->TRB_LINHA,29,4)+SUBS(TRB->TRB_LINHA,27,2)+SUBS(TRB->TRB_LINHA,25,2))
		VET->VET_PEREME := VAL(subs(TRB->TRB_LINHA,36,5))/100
		VET->VET_PEREST := VAL(subs(TRB->TRB_LINHA,44,5))/100
		VET->VET_PERUNP := VAL(subs(TRB->TRB_LINHA,52,5))/100
		VET->VET_PERBAS := VAL(subs(TRB->TRB_LINHA,60,5))/100
		VET->VET_PER005 := VAL(subs(TRB->TRB_LINHA,68,5))/100
		VET->VET_TAXA30 := VAL(subs(TRB->TRB_LINHA,76,5))/100
		msunlock()
		aAdd(aMC,{ VET->VET_NOMCON,VET->VET_PEREST } )
	endif
	DBSelectArea("TRB")
	DBSkip()
enddo


// Vamos chamar uma nova funcao para utilizar a regua
Processa ({ || FS_GRAVA()})

return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ M_ACDPSC ³ Autor ³ Luis Delorme          ³ Data ³ 08/09/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Faz alteracao de precos SCANIA                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FS_GRAVA()
Local i := 1

//
// supostamente sobraram arquivos com os precos das pecas
// primeiro vamos jogar tudo num arquivo de trabalho
//
DbSelectArea("TRB")
ZAP
IncProc(STR0006)
for i := 1 to len(aFiles)
	if i # nMenor
		cFile :="\INT\IMP\PEC\"+cEmpFil+"\"+aFiles[i]
		Append From &cFile sdf
	endif
next
//
// ok.. ta tudo num arquivo de trabalho gigantesco
// ainda assim tem algum lixo precisamos somente das linhas que contem o EYB !!!

nTotIte := 0

// Deletando os velhos
IncProc(STR0007)

DBSelectArea("VI3")
DBSetOrder(1)
DBGoTop()
while !eof()
	RecLock("VI3",.f.,.t.)
	DbDelete()
	MsUnlock()
	DBSkip()
enddo

dBSelectArea("VE5")
DBSetOrder(1)
DBGoTop()

DBSelectArea("TRB")
// contamos o nro de pecas
IncProc(STR0008)
Count to nTotIte for !EOF()

ProcRegua(NTotIte)
nCont := 0
cTotIte := Alltrim(Transform(nTotIte,"@E 999999999"))
DBGoTop()
while !eof()
	nCont ++
	if nCont % 100 == 0
		IncProc(STR0009+Alltrim(Transform(nCont,"@E 999999999"))+"/"+cTotIte)
	endif
	if Left(TRB->TRB_LINHA,3)== "EYB"
		NPRCDESC:= VAL(SUBS(TRB->TRB_LINHA,42,5))/100
		CPRCDESC:= SUBS(TRB->TRB_LINHA,50,1)
		NALQIPI := VAL(SUBS(TRB->TRB_LINHA,54,5))/100
		NPREPLU := ((VAL(SUBS(TRB->TRB_LINHA,62,15))/100) * ( (1-NPRCDESC/100) * (NALQIPI/100) + 1)) * VE5->VE5_REGPRE
		CMONOFA := SUBS(TRB->TRB_LINHA,188,1)
		NALQCOF := VAL(SUBS(TRB->TRB_LINHA,101,5))/100
		NALQPIS := VAL(SUBS(TRB->TRB_LINHA,93,5))/100
		NPREBAL := VAL(SUBS(TRB->TRB_LINHA,109,15))/100
		NCODMC  := VAL(SUBS(TRB->TRB_LINHA,132,2))//PRECISA DE CPO P/ SER GRAVADO NO SB5
		NMC     := VAL(SUBS(TRB->TRB_LINHA,137,15))/100
		CDESMC  := SUBS(TRB->TRB_LINHA,155,30)//PRECISA DE CPO P/ SER GRAVADO NO VI3 DESCR //PRECISA DE CPO P/ SER GRAVADO NO SB5, nao pode ser virtual
		
		nICMSOut := GetMv("MV_ALQSCA")  //CUSTOMIZADO->PROJETO  - USADO P/ CONCESSIONARIA FORA DE SP
		nSubTrib := GetMv("MV_PERSCA")  //CUSTOMIZADO->PROJETO
		
		// calcula preco de reposicao
		if CMONOFA <> "S"
			NPISCOFINS := NALQCOF + NALQPIS
		else
			NPISCOFINS := 0
		endif
		NMC := 1 - (NMC/100)
		NPREREP := (NPREBAL*(NMC - (NPISCOFINS/100) - (VE5->VE5_ALIICM/100)))/ ((1-(NPISCOFINS/100) - (VE5->VE5_ALIICM/100) + (NALQIPI/100))/ (1 -(nICMSOut/100)) )
		
		DBSelectArea("VI3")
		reclock("VI3",.t.)
		VI3_FILIAL := xFILIAL("VI3")
		VI3_TIPREG := "  1"
		VI3_CODITE :=	SUBS(TRB->TRB_LINHA,7,10)
		VI3_CODFAB :=	SUBS(TRB->TRB_LINHA,7,10)
		VI3_DTPRIN :=	STOD(SUBS(TRB->TRB_LINHA,24,4)+SUBS(TRB->TRB_LINHA,22,2)+SUBS(TRB->TRB_LINHA,20,2))  //CUSTOMIZADO->PROJETO
		VI3_DTPRFN :=	STOD(SUBS(TRB->TRB_LINHA,36,4)+SUBS(TRB->TRB_LINHA,34,2)+SUBS(TRB->TRB_LINHA,32,2))  //CUSTOMIZADO->PROJETO
		VI3_PERDES :=	NPRCDESC  //CUSTOMIZADO->PROJETO
		VI3_INDCLI :=	CPRCDESC  //CUSTOMIZADO->PROJETO
		VI3_ALQIPI :=	NALQIPI
		VI3_PREPLU :=	NPREPLU
		VI3_PREREP :=	NOROUND( NPREREP ,2)
		VI3_PREGAR :=	(NPREPLU/VE5->VE5_REGPRE)* VE5->VE5_INDGAR
		VI3_PREBAL :=  NPREBAL  //CUSTOMIZADO->PROJETO
		VI3_CLAFIS :=	SUBS(TRB->TRB_LINHA,80,10)
		VI3_MONOFA :=	CMONOFA   //CUSTOMIZADO->PROJETO
		VI3_COFINS :=	NALQCOF   //CUSTOMIZADO->PROJETO
		VI3_CODMAR :=	VH1->VH1_CODMAR
		VI3_PIS	  :=	NALQPIS   //CUSTOMIZADO->PROJETO
		VI3_DATRET :=	DDATABASE
		VI3_PVISTA :=  (VAL(SUBS(TRB->TRB_LINHA,62,15))/100) * ( (1-NPRCDESC/100) * (NALQIPI/100) + 1)  //CUSTOMIZADO->PROJETO
		VI3_VALMC  := VAL(SUBS(TRB->TRB_LINHA,137,15))/100   //CUSTOMIZADO->PROJETO
		VI3_CODMC  := VAL(SUBS(TRB->TRB_LINHA,132,2))  //CUSTOMIZADO->PROJETO
		msunlock()
	endif
	
	DBSelectArea("TRB")
	DBSkip()
	
enddo

DbSelectArea("TRB")
TRB->(DbCloseArea())
&& Apaga Arquivo de Trabalho
#IFNDEF TOP
	If File(cArqTra+".dbf")
		fErase(cArqTra+".dbf")
	Endif
#ENDIF

Chk_Pack("VI3",0,1)


Return

