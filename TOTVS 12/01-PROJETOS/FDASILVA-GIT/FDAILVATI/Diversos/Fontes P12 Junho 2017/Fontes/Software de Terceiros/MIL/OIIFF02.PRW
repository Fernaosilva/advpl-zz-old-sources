#include "protheus.ch"   
#include "OIIFF02.ch"

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | OIIFF02    | Autor |  Luis Delorme         | Data | 21/12/11 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Cancelamentos / Substituições e-DATADIF 31                   |##
##+----------+--------------------------------------------------------------+##
##|Uso       |                                                              |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function OIIFF02()
// Variaveis da ParamBox
Local aSay    := {}
Local aButton := {}
Local nOpc    := 0
//
Local cTitulo := STR0001
Local cDesc1  := STR0002+STR0003
Local cDesc2  := " "
Local cDesc3  := " "
//
Private cPerg := "OIIFF02"
//
CriaSX1()
//
aAdd( aSay, cDesc1 )
aAdd( aSay, cDesc2 )
aAdd( aSay, cDesc3 )
//
aAdd( aButton, { 5, .T., {|| Pergunte(cPerg,.T. )    }} )
aAdd( aButton, { 1, .T., {|| nOpc := 1, FechaBatch() }} )
aAdd( aButton, { 2, .T., {|| FechaBatch()           }} )
//
Pergunte(cPerg,.f.)
cMV_PAR01 := MV_PAR01
cMV_PAR02 := MV_PAR02
//
FormBatch( cTitulo, aSay, aButton )
//
If nOpc <> 1
	Return
Endif
//#############################################################################
RptStatus( {|lEnd| RunProc(@lEnd)}, STR0004, STR0016, .T.)
//#############################################################################
//
Return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | RunProc    | Autor |  Luis Delorme         | Data | 21/12/11 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Cancelamentos / Substituições e-DATADIF 31                   |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function RunProc(lEnd)
Local nCntFor
Local cArquivo := ""
Local cString := ""
Local aVetNome := {} 
Local aVetTam := {} 
Local aVetData := {} 
Local aVetHora := {} 
Local aVetNome2:={}, aVetTam2:={}, aVetData2:={}, aVetHora2:={}
//
// Posiciona na marca para pegar o grupo de peças
//
DBSelectArea("VE4")
DBSetOrder(1)
if !DBSeek(xFilial("VE4")+cMV_PAR01)
	MsgStop(STR0005)
	return .f.
endif
//#############################################################################
//# Faz leituras do arquivos textos                                           #
//#############################################################################
//
aDir( Alltrim(cMV_PAR02)+"F02*.TXT" ,aVetNome,aVetTam,aVetData,aVetHora)
aDir( Alltrim(cMV_PAR02)+"SALVA\F02*.TXT" ,aVetNome2,aVetTam2,aVetData2,aVetHora2)
//
for nCntFor := 1 to Len(aVetNome)
	cArquivo := Alltrim(aVetNome[nCntFor])
	if !File(Alltrim(cMV_PAR02)+cArquivo)
		MsgStop(STR0006+cArquivo+"'.",STR0007)
	else
		if aScan(aVetNome2,cArquivo) > 0
			if !MsgYesNo(STR0017,STR0007)
				loop
			endif
		endif
	    //
		FT_FUse( Alltrim(cMV_PAR02)+Alltrim(cArquivo) )
      	//                                                     
		cString += CHR(10)+cArquivo
		//
		FT_FGotop()
		if FT_FEof()
			MsgInfo(STR0008,STR0007)
			return .t.
		endif
		// ----------------------------------------------------------------------
		// APENAS DOCUMENTACAO - IDENTICO AO LAYOUT - NÃO TRANSFORMAR EM STR !!!!
		// ----------------------------------------------------------------------
		aLayout = {;
		{"01", "Código do processo", "AN", 3, 0 },;
		{"02", "Subcódigo do registro", "AN", 2, 0 },;
		{"03", "Data da edição", "N", 4, 0 },;
		{"04", "Número da peça (cancelada / substituída)", "AN", 20, 0 },;
		{"05", "Número da peça substituta", "AN", 20, 0 },;
		{"06", "Código de disposição de estoque", "AN", 1, 0 },;
		{"07", "Data fim", "N", 8, 0 },;
		{"08", "(Id. dado 04 a 07) 2a. ocorrência", "AN", 49, 0 },;
		{"09", "(Id. dado 04 a 07) 3a. ocorrência", "AN", 49, 0 },;
		{"10", "Brancos", "AN", 31, 0 },;
		{"11", " Data da versão", "N", 6, 0 } }
				
		nContSubs := 0
		While ! FT_FEof()
			lCRCErro := .f.
			//
			cStr := FT_FReadLN()	// Le a proxima linha do arquivo
			//
			aSaida = STProcLin(cStr,aLayout)
			//
			if Left(cStr,3) == "F02"
				nContSubs ++
				aSaida = STProcLin(cStr, aLayout)
				lRet = FS_F02(aLayout, aSaida, nContSubs)
			endif
			//
			FT_FSkip()
		Enddo
	endif
next
//
FT_FUse()
//#############################################################################
//# Move o arquivo para o diretorio SALVA                                     #
//#############################################################################
for nCntFor := 1 to Len(aVetNome)
	cArquivo := Alltrim(aVetNome[nCntFor])
	Copy File &(Alltrim(cMV_PAR02)+cArquivo) to &(Alltrim(cMV_PAR02)+"SALVA\"+cArquivo)
	Dele File &(Alltrim(cMV_PAR02)+cArquivo)
next
//
if cString == ""
	MsgStop(STR0009,STR0007)
else
	MsgInfo(STR0010 + cString,STR0007)
endif
//
Return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | FS_F0102   | Autor |  Luis Delorme         | Data | 21/12/11 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Layout do Registro F02 - Cancelamentos / Substituições       |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function FS_F02(aLayout, aSaida, nCnt)
//
DBSelectArea("SB1")
DBSetOrder(7)
if !DBSeek(xFilial("SB1")+VE4->VE4_GRUITE + aSaida[4])
	MsgStop(STR0011 + aSaida[4] + STR0012)
	// return .f.
endif
if !DBSeek(xFilial("SB1")+VE4->VE4_GRUITE+ aSaida[4])
	MsgStop(STR0013 + aSaida[5] + STR0012)
	// return .f.
endif

RecLock("VE9",.t.)

VE9->VE9_FILIAL := xFilial("VE9")
VE9->VE9_NROSEQ := STRZERO(nCnt,TamSX3("VE9_NROSEQ")[1])
VE9->VE9_DATSUB := ddatabase // aSaida[3]
VE9->VE9_NROSUB := FS_NUMSUB()
VE9->VE9_GRUITE := VE4->VE4_GRUITE
VE9->VE9_ITEANT := aSaida[4]
VE9->VE9_ITENOV := aSaida[5]
VE9->VE9_QTDADE := 0
VE9->VE9_QTDSUB := 0
If FieldPos("VE9_SEGMEN") > 0
	VE9->VE9_SEGMEN := "04" // Substituicao manual - Rubens (luis: conforme esta OFIPA910)
EndIf
MsUnlock()
return .t.
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | CriaSx1    | Autor |  Luis Delorme         | Data | 17/04/09 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Montagem da Pergunte                                         |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function CriaSx1()
Local aP := {}
Local i := 0
Local cSeq
Local cMvCh
Local cMvPar
Local aHelp := {}
/*
Característica do vetor p/ utilização da função SX1
---------------------------------------------------
[n,1] --> texto da pergunta
[n,2] --> tipo do dado
[n,3] --> tamanho
[n,4] --> decimal
[n,5] --> objeto G=get ou C=choice
[n,6] --> validacao
[n,7] --> F3
[n,8] --> definicao 1
[n,9] --> definicao 2
[n,10] -> definicao 3
[n,11] -> definicao 4
[n,12] -> definicao 5
*/
AADD(aP,{STR0014,"C",TamSX3("VE1_CODMAR")[1],0,"G","","VE1","","","","",""})
AADD(aP,{STR0015,"C",40,                     0,"G","","",   "","","","",""})
//
aHelp :=  { "",""}
//
For i:=1 To Len(aP)
	cSeq   := StrZero(i,2,0)
	cMvPar := "mv_par"+cSeq
	cMvCh  := "mv_ch"+IIF(i<=9,Chr(i+48),Chr(i+87))
	//
	PutSx1(cPerg,;
	cSeq,;
	aP[i,1],aP[i,1],aP[i,1],;
	cMvCh,;
	aP[i,2],;
	aP[i,3],;
	aP[i,4],;
	0,;
	aP[i,5],;
	aP[i,6],;
	aP[i,7],;
	"",;
	"",;
	cMvPar,;
	aP[i,8],aP[i,8],aP[i,8],;
	"",;
	aP[i,9],aP[i,9],aP[i,9],;
	aP[i,10],aP[i,10],aP[i,10],;
	aP[i,11],aP[i,11],aP[i,11],;
	aP[i,12],aP[i,12],aP[i,12],;
	aHelp[i],;
	{},;
	{},;
	"")
Next i
//
Return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | STProcLin  | Autor |  Luis Delorme         | Data | 21/12/11 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Interpretação do Layout e retorno do valor                   |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function STProcLin(_cStr, aLayout)

Local nColAtu := 1
Local ni 
Local nValor
Local cValor
Local aRet := {}

for ni = 1 to Len (aLayout)
	
	if (aLayout[ni,3]=="AN")
		cValor = Subs(_cStr,nColAtu,aLayout[ni,4])
		nColAtu +=aLayout[ni,4]
		aAdd(aRet,cValor)
	elseif (aLayout[ni,3]=="N")
		nValor = Val(Subs(_cStr,nColAtu,aLayout[ni,4]))
		nValor = nValor / (10 ** aLayout[ni,5])
		nColAtu +=aLayout[ni,4]
		aAdd(aRet,nValor) 
	endif

next

return aRet