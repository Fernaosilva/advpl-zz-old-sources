#include "protheus.ch"
#include "OIIFF01.ch"

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | OIIFF01    | Autor |  Luis Delorme         | Data | 21/11/11 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição |  Peças Novas e-DATADIF 30                                    |##
##+----------+--------------------------------------------------------------+##
##|Uso       |                                                              |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function OIIFF01()
// Variaveis da ParamBox
Local aSay    := {}
Local aButton := {}
Local nOpc    := 0
//
Local cTitulo := STR0001
Local cDesc1  := STR0002 + STR0003
Local cDesc2  := " "
Local cDesc3  := " "
//
Private cPerg := "OIIFF01"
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
cMV_PAR01 := MV_PAR01
cMV_PAR02 := MV_PAR02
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
##|Função    | RunProc    | Autor |  Luis Delorme         | Data | 21/11/11 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição |  Peças Novas e-DATADIF 30                                    |##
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
	MsgStop(STR0006)
	return .f.
endif
//#############################################################################
//# Faz leituras do arquivos textos                                           #
//#############################################################################
aDir( Alltrim(cMV_PAR02)+"F01*.TXT" ,aVetNome,aVetTam,aVetData,aVetHora)
aDir( Alltrim(cMV_PAR02)+"SALVA\F01*.TXT" ,aVetNome2,aVetTam2,aVetData2,aVetHora2)
//
for nCntFor := 1 to Len(aVetNome)
	cArquivo := Alltrim(aVetNome[nCntFor])
	if !File(Alltrim(cMV_PAR02)+cArquivo)
		MsgStop(STR0007+cArquivo+"'.",STR0008)
	else
		if aScan(aVetNome2,cArquivo) > 0
			if !MsgYesNo(STR0009,STR0008)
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
			MsgInfo(STR0010,STR0008)
			return .t.
		endif
		// ----------------------------------------------------------------------
		// APENAS DOCUMENTACAO - IDENTICO AO LAYOUT - NÃO TRANSFORMAR EM STR !!!!
		// ----------------------------------------------------------------------
		aLayout01 = {;
		{ "01", "Código do processo", "AN",3,0 },;
		{ "02", "Subcódigo do registro", "N", 2,0 },;
		{ "03", "Data da edição", "N", 4,0 },;
		{ "04", "Número da peça", "AN", 20,0 },;
		{ "05", "Descrição condensada da peça", "AN", 13,0 },;
		{ "06", "Descrição expandida da peça", "AN", 87,0 },;
		{ "07", "Brancos", "AN", 58,0 },;
		{ "08", "Data da versão do layout", "N", 6,0 } }
		// ----------------------------------------------------------------------
		// APENAS DOCUMENTACAO - IDENTICO AO LAYOUT - NÃO TRANSFORMAR EM STR !!!!
		// ----------------------------------------------------------------------		
		aLayout02 = {;
		{ "01", "Código do processo", "AN", 3,0 },;
		{ "02", "Subcódigo do registro", "N", 2,0 },;
		{ "03", "Data da edição", "N", 4,0 },;
		{ "04", "Número da peça", "AN", 20,0 },;
		{ "05", "Modelo", "AN", 12,0 },;
		{ "06", "Uso (quantidade)", "AN", 2,0 },;
		{ "07", "Data início", "N", 6,0 },;
		{ "08", "Acabamento", "AN", 5,0 },;
		{ "09", "(Id. Dado 16) 25, ocorrências", "AN", 125,0 },;
		{ "10", "Brancos", "AN", 8,0 },;
		{ "11", "Data da versão do layout", "N", 6,0 } }

		While ! FT_FEof()
			lCRCErro := .f.
			//
			cStr := FT_FReadLN()	// Le a proxima linha do arquivo
			//

			if Left(cStr,5) == "F0101"
				aSaida = STProcLin(cStr,aLayout01)
				lRet = FS_F0101(aLayout01, aSaida)
			elseif Left(cStr,5) == "F0102"
				aSaida = STProcLin(cStr,aLayout02)
				lRet = FS_F0102(aLayout02, aSaida)				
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
	MsgStop(STR0011,STR0008)
else
	MsgInfo(STR0012 + cString,STR0008)
endif
//
Return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | FS_F0101   | Autor |  Luis Delorme         | Data | 21/11/11 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Layout do Registro F01 tipo 01 - Peças Novas                 |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function FS_F0101 (aLayout, aSaida)
//
DBSelectArea("SB1")
DBSetOrder(7)
if !DBSeek(xFilial("SB1")+VE4->VE4_GRUITE+ aSaida[4])
	cCodSB1 :=  GetSXENum("SB1","B1_COD")
	nOpcA := 3
	ConfirmSX8()	
else
	cCodSB1 := SB1->B1_COD
	nOpcA := 4
endif
aIncSB1 := {}
aAdd(aIncSB1,{"B1_FILIAL" ,xFilial("SB1") ,Nil})
aAdd(aIncSB1,{"B1_COD" ,cCodSB1,Nil})
aAdd(aIncSB1,{"B1_GRUPO" ,VE4->VE4_GRUITE ,Nil})
aAdd(aIncSB1,{"B1_CODITE" ,aSaida[4] ,Nil})
aAdd(aIncSB1,{"B1_DESC" ,aSaida[6] ,Nil})
aAdd(aIncSB1,{"B1_TIPO" ,"ME",Nil})			// <-- ESTA ENGESSADO
aAdd(aIncSB1,{"B1_UM" ,"UN" ,Nil}) 			// <-- ESTA ENGESSADO
aAdd(aIncSB1,{"B1_LOCPAD" ,"01" ,Nil}) 		// <-- ESTA ENGESSADO
aAdd(aIncSB1,{"B1_PICM" ,0	 ,Nil})
aAdd(aIncSB1,{"B1_IPI" ,0 ,Nil}) 
aAdd(aIncSB1,{"B1_TE" ,"" ,Nil}) 
aAdd(aIncSB1,{"B1_PRV1" ,0 ,Nil})
aAdd(aIncSB1,{"B1_CONTA" ,"" ,Nil}) 
aAdd(aIncSB1,{"B1_CC" ,"" ,Nil}) 
aAdd(aIncSB1,{"B1_PESO" ,1 ,Nil})
aAdd(aIncSB1,{"B1_TIPOCQ" ,"M" ,Nil})
aAdd(aIncSB1,{"B1_FABRIC" ,"" ,Nil}) 
aAdd(aIncSB1,{"B1_CONTRAT" ,"N" ,Nil})
aAdd(aIncSB1,{"B1_LOCALIZ" ,"N" ,Nil})
aAdd(aIncSB1,{"B1_CODBAR" ,"" ,Nil})
aAdd(aIncSB1,{"B1_ORIGEM" ,"0" ,Nil})
aAdd(aIncSB1,{"B1_IRRF" ,"N" ,Nil})
aAdd(aIncSB1,{"B1_CONTSOC" ,"N" ,Nil})
aAdd(aIncSB1,{"B1_MRP" ,"N" ,Nil})
aAdd(aIncSB1,{"B1_POSIPI" ,"",Nil})
aAdd(aIncSB1,{"B1_GRTRIB" ,"" ,Nil})
//
lMsErroAuto := .f.
//
If ExistBlock("OIF01SB1")
	aIncSB1 := ExecBlock("OIF01SB1",.f.,.f.,{aIncSB1})
EndIf
//
MSExecAuto({|x,y| mata010(x,y)},aIncSB1,nOpcA)
//
if lMsErroAuto
	MostraErro()
	Help(" ",1,"ERROCADPRO") // Erro no Cadastro do Veiculo no SB1
	lMsErroAuto := .f.
	return .f.
Endif
//
return .T.
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | FS_F0102   | Autor |  Luis Delorme         | Data | 21/11/11 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Layout do Registro F01 tipo 02 - Aplicabilidade              |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function FS_F0102 (aLayout, aSaida)
//
DBSelectArea("SB1")
DBSetOrder(7)
if !DBSeek(xFilial("SB1")+VE4->VE4_GRUITE+ aSaida[4])
	MsgStop(STR0013 + aSaida[4] + STR0014)
	return .f.
endif

// TODO: APLICABILIDADE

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
AADD(aP,{STR0015,"C",TamSX3("VE1_CODMAR")[1],0,"G","","VE1","","","","",""})
AADD(aP,{STR0016,"C",40,                     0,"G","","",   "","","","",""})
//
aHelp :=  { "","" }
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
##|Função    | STProcLin  | Autor |  Luis Delorme         | Data | 21/11/11 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Montagem da Pergunte                                         |##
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
		nColAtu += aLayout[ni,4]
		aAdd(aRet,Alltrim(cValor))
	elseif (aLayout[ni,3]=="N")
		nValor = Val(Subs(_cStr,nColAtu,aLayout[ni,4]))
		nValor = nValor / (10 ** aLayout[ni,5])
		nColAtu +=aLayout[ni,4]
		aAdd(aRet,nValor) 
	endif

next

return aRet