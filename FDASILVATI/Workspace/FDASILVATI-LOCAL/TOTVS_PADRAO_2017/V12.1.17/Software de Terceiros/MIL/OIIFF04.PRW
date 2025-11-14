#include "protheus.ch"
#include "OIIFF04.ch"

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | OIIFF04    | Autor |  Luis Delorme         | Data | 21/12/11 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Cardápio de Serviços Caminhões e-DATADIF 21                  |##
##|          |                                                              |##
##+----------+--------------------------------------------------------------+##
##|Uso       |                                                              |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function OIIFF04()
// Variaveis da ParamBox
Local aSay    := {}
Local aButton := {}
Local nOpc    := 0
//
Local cTitulo := STR0001
Local cDesc1  := STR0002 + " " + STR0003
Local cDesc2  := " "
Local cDesc3  := " "
//
Private cPerg := "OIIFF04"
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
//
FormBatch( cTitulo, aSay, aButton )
//
If nOpc <> 1
	Return
Endif
//#############################################################################
RptStatus( {|lEnd| RunProc(@lEnd)}, STR0004, STR0005, .T.)
//#############################################################################

//
Return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | RunProc    | Autor |  Luis Delorme         | Data | 21/12/11 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Cardápio de Serviços Caminhões e-DATADIF 21                  |##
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
if !DBSeek(xFilial("VE4")+MV_PAR01)
	MsgStop(STR0006)
	return .f.
endif
//#############################################################################
//# Faz leituras do arquivos textos                                           #
//#############################################################################
//
aDir( Alltrim(MV_PAR02)+"F04*.TXT" ,aVetNome,aVetTam,aVetData,aVetHora)
aDir( Alltrim(MV_PAR02)+"SALVA\F04*.TXT" ,aVetNome2,aVetTam2,aVetData2,aVetHora2)
//
for nCntFor := 1 to Len(aVetNome)
	cArquivo := Alltrim(aVetNome[nCntFor])
	if !File(Alltrim(MV_PAR02)+cArquivo)
		MsgStop(STR0007+cArquivo+"'.",STR0008)
	else
		if aScan(aVetNome2,cArquivo) > 0
			if !MsgYesNo(STR0009,STR0008)
				loop
			endif
		endif
	    //
		FT_FUse( Alltrim(MV_PAR02)+Alltrim(cArquivo) )
      	//                                                     
		cString += CHR(10)+cArquivo
		//
		FT_FGotop()
		if FT_FEof()
			MsgInfo(STR0010,STR0008)
			return .t.
		endif
		// ----------------------------------------------------------------------
		// APENAS DOCUMENTACAO - IDENTICO AO LAYOUT - NÃO TRANSFORMAR EM STR !!!!
		// ----------------------------------------------------------------------
		aLayout01  = {;
		{ "01", "Código do processo", "AN", 3, 0},;
		{ "02", "Subcódigo do registro", "N", 2, 0},;
		{ "03", "Código de manutenção", "N", 1, 0},;
		{ "04", "Código do modelo", "AN", 5, 0},;
		{ "05", "Código do agrupado", "AN", 8, 0},;
		{ "06", "Descrição do agrupado", "AN", 80, 0},;
		{ "07", "Ano de fabricação", "AN", 20,0},;
		{ "08", "Acabamento", "AN", 50, 0},;
		{ "09", "Código IMC", "AN", 3, 0},;
		{ "10", "Identificação do KIT", "AN", 1, 0},;
		{ "11", "Preço do KIT", "N", 11, 2 },;
		{ "12", "Brancos", "AN" ,3, 0 },;
		{ "13", "Data da versão", "N", 6, 0} }

		// ----------------------------------------------------------------------
		// APENAS DOCUMENTACAO - IDENTICO AO LAYOUT - NÃO TRANSFORMAR EM STR !!!!
		// ----------------------------------------------------------------------
		aLayout02  = {;
		{"01", "Código do processo", "AN", 3, 0},;  
		{"02", "Subcódigo do registro", "N", 2, 0},; 
		{"03", "Código de manutenção", "N", 1,0 },;
		{"04", "Código do modelo", "AN", 5,0 },;
		{"05", "Código do agrupado", "AN", 8,0},;
		{"06", "Código do serviço ou TPR", "AN", 11,0},;
		{"07", "Código do serviço ou TPR", "AN", 11,0},;
		{"08", "Código do serviço ou TPR", "AN", 11,0},;
		{"09", "Código do serviço ou TPR", "AN", 11,0},;
		{"10", "Código do serviço ou TPR", "AN", 11,0},;
		{"11", "Código do serviço ou TPR", "AN", 11,0},;
		{"12", "Brancos", "AN", 102,0},;
		{"13", "Data da versão", "N", 6,0} }
		
		// ----------------------------------------------------------------------
		// APENAS DOCUMENTACAO - IDENTICO AO LAYOUT - NÃO TRANSFORMAR EM STR !!!!
		// ----------------------------------------------------------------------
		aLayout03  = {;
		{"01", "Código do processo", "AN", 3,0 },;
		{"02", "Subcódigo do registro", "AN", 2,0 },;
		{"03", "Código de manutenção", "N", 1,0 },;
		{"04", "Código do modelo", "N", 5,0 },;
		{"05", "Código do Agrupado", "AN", 8,0 },;
		{"06", "Peça a ser aplicada", "AN", 20,0 },;
		{"07", "Quantidade (00,00)", "AN", 5,0 },;
		{"08", "Peça a ser aplicada", "AN", 20,0 },;
		{"09", "Quantidade (00,00)", "AN", 5,0 },;
		{"10", "Peça a ser aplicada", "AN", 20,0 },;
		{"11", "Quantidade (00,00)", "AN", 5,0 },;
		{"12", "Peça a ser aplicada", "AN", 20,0 },;
		{"13", "Quantidade (00,00)", "AN", 5,0 },;
		{"14", "Peça a ser aplicada", "AN", 20,0 },;
		{"15", "Quantidade (00,00)", "AN", 5,0 },;
		{"16", "Peça a ser aplicada", "AN", 20,0 },;
		{"17", "Quantidade (00,00)", "AN", 5,0 },;
		{"18", "Brancos", "AN", 18,0 },;
		{"19", "Data da versão", "N", 6,0 } }
				
		While ! FT_FEof()
			lCRCErro := .f.
			//
			cStr := FT_FReadLN()	// Le a proxima linha do arquivo
			//
			if Left(cStr,5) == "F0401"
				aSaida = STProcLin(cStr, aLayout01)
				lRet = FS_F0401(aLayout01, aSaida)
			elseif Left(cStr,5) == "F0402"
				aSaida = STProcLin(cStr, aLayout02)
				lRet = FS_F0402(aLayout02, aSaida)
			elseif Left(cStr,5) == "F0403"
				aSaida = STProcLin(cStr, aLayout03)
				lRet = FS_F0403(aLayout03, aSaida)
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
	Copy File &(Alltrim(MV_PAR02)+cArquivo) to &(Alltrim(MV_PAR02)+"SALVA\"+cArquivo)
	Dele File &(Alltrim(MV_PAR02)+cArquivo)
next
//
if cString == ""
	MsgStop("Nenhum arquivo foi encontrado no diretorio na data corrente.",STR0008)
else
	MsgInfo("Arquivo(s) importado(s) com sucesso:" + cString,STR0008)
endif
//
Return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | FS_F0401   | Autor |  Luis Delorme         | Data | 17/04/09 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Layout do Registro F04.01 - Descrição do Agrupado            |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function FS_F0401 (aLayout, aSaida)

DBSelectArea("VOS")
DBSetOrder(1)
DBSeek(xFilial("VOS")+VE4->VE4_PREFAB+aSaida[4])

reclock("VOS",!found())
VOS_FILIAL := xFilial("VOS")
VOS_CODMAR := VE4->VE4_GRUITE
VOS_CODGRU := aSaida[5]
VOS_DESGRU := aSaida[6]
msunlock()

return .t.
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | FS_F0402   | Autor |  Luis Delorme         | Data | 21/12/11 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Layout do Registro F04.02 - Serviços ou TPR                  |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function FS_F0402 (aLayout, aSaida)
Local nCntSer

DBSelectArea("VO6")
DBSetOrder(3)
//
for nCntSer = 6 to 11
	if !Empty(aSaida[nCntSer])
		DBSeek(xFilial("VO6")+VE4->VE4_PREFAB+Left(aSaida[4]+SPACE(100),TamSX3("VO6_GRUSER")[1])+aSaida[nCntSer]) //VO6_FILIAL+VO6_CODMAR+VO6_GRUSER+VO6_CODSER
		reclock("VO6",!found())
		VO6_FILIAL := xFilial("VO6")
		VO6_CODMAR := VE4->VE4_PREFAB
		VO6_GRUSER := aSaida[5]
		VO6_CODSER := aSaida[nCntSer]
		VO6_MODVEI := aSaida[4]
		VO6_SERINT := GetSXENum("VO6","VO6_SERINT")
		VO6_DESSER := aSaida[nCntSer]
		msunlock()
		ConfirmSX8()
	endif
next
//
return .t.
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | FS_F0403   | Autor |  Luis Delorme         | Data | 21/12/11 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Layout do Registro F04.03 - Peças a serem aplicadas          |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function FS_F0403 (aLayout, aSaida)
 // TODO : Aplicabilidade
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
AADD(aP,{"Marca              ?","C",TamSX3("VE1_CODMAR")[1],0,"G","","VE1","","","","",""})
AADD(aP,{"Diretorio p/Import.?","C",40,                     0,"G","","",   "","","","",""})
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