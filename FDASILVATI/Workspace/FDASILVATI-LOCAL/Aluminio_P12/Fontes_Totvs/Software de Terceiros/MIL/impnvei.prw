#include "protheus.ch"
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    | M_IMPNVEI  | Autor |  Luis Delorme         | Data | 17/04/09 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | Importacao da arquivo da GM contendo as informacoes de       |##
##|          | notas fiscais de veiculos                                    |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
User Function M_IMPNVEI()
// Variaveis da ParamBox
Local aSay    := {}
Local aButton := {}
Local nOpc    := 0
//
Local cTitulo := "AutoGIRO v2.2"
Local cDesc1  := "Este programa importa o arquivo contendo informacoes de notas fiscais de veiculos"
Local cDesc2  := "que estao sendo enviados para a concessionaria."
//
Private cPerg := "IMPNVEI"
//
CriaSX1()
//
aAdd( aSay, cDesc1 )
aAdd( aSay, cDesc2 )
//
aAdd( aButton, { 5, .T., {|| Pergunte(cPerg,.T. )    }} )
aAdd( aButton, { 1, .T., {|| nOpc := 1, FechaBatch() }} )
aAdd( aButton, { 2, .T., {|| FechaBatch()            }} )
//
Pergunte(cPerg,.f.)
//
FormBatch( cTitulo, aSay, aButton )
//
If nOpc <> 1
	Return
Endif
//#############################################################################
//# Chama a rotina de importacao de notas fiscais de veiculos                 #
//#############################################################################
RptStatus( {|lEnd| RunProc(@lEnd)}, "Aguarde...","Importando arquivo de notas fiscais de veiculos GMB.", .T. )
//
Return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    | RunProc    | Autor |  Luis Delorme         | Data | 17/04/09 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | Importacao da arquivo da GM contendo as informacoes de       |##
##|          | notas fiscais de veiculos                                    |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function RunProc(lEnd)
Local cArquivo := ""
//#############################################################################
//# Alerta geracao de arquivo fora do periodo                                 #
//#############################################################################
dDataTmp := ddatabase
if (!Empty(MV_PAR03) .and. MV_PAR03 != ddatabase)
	if !MsgYesNo("Foi escolhida uma data direfente da corrente nos parametros da rotina. "+ ;
		"Essa opcao so deve ser escolhida em caso de REPROCESSAMENTO. "+ ;
		"Deseja continuar e realizar o reprocessamento do arquivo?")
		return .f.
	endif
	dDataTmp := MV_PAR03
endif
//#############################################################################
//# Tenta abrir o arquivo texto                                               #
//#############################################################################
cArquivo := "NV"+STRZERO(DAY(dDataTmp),2)+STRZERO(MONTH(dDataTmp),2)+RIGHT(STRZERO(YEAR(dDataTmp),4),2)+".TXT"
//
if !File(Alltrim(MV_PAR02)+cArquivo)
	MsgStop("Nao foi possivel abrir o arquivo '"+cArquivo+"'. Impossivel continuar.","Atencao")
	Return
endif
FT_FUse( Alltrim(MV_PAR02)+Alltrim(cArquivo) )
//
FT_FGotop()
//
While ! FT_FEof()
	//
	cStr := FT_FReadLN()
	//
	cNumNfi := SUBSTR(cStr,1,6) + SPACE(TamSX3("VIV_NUMNFI")[1] - 6)
	cSerNfi := SUBSTR(cStr,7,1) + SPACE(TamSX3("VIV_SERNFI")[1] - 1)
	//
	DBSelectArea("VIV")
	DBSetOrder(1)
	DBSeek(xFilial("VIV")+MV_PAR01+cNumNfi+cSerNfi)
	//
	reclock("VIV",!found())
	VIV_FILIAL := xFilial("VIV")
	VIV_CODMAR := MV_PAR01
	VIV_NUMNFI := SUBSTR(cStr,1,6)
	VIV_SERNFI := SUBSTR(cStr,7,1)
	VIV_FABRIC := SUBSTR(cStr,8,2)
	VIV_DATNFI := CTOD(SUBSTR(cStr,10,2)+"/"+SUBSTR(cStr,12,2)+"/"+SUBSTR(cStr,14,4))
	VIV_CNPJ   := SUBSTR(cStr,18,14)
	VIV_CODPED := SUBSTR(cStr,32,7)
	VIV_MODVEI := SUBSTR(cStr,39,6)
	VIV_FABMOD := "20"+SUBSTR(cStr,47,2)+"20"+SUBSTR(cStr,45,2)
	VIV_CHASSI := SUBSTR(cStr,49,17)
	VIV_CABINA := SUBSTR(cStr,66,10)
	VIV_CAMBIO := SUBSTR(cStr,76,10)
	VIV_DIFERE := SUBSTR(cStr,86,20)
	VIV_MOTOR  := SUBSTR(cStr,106,10)
	VIV_COREXT := SUBSTR(cStr,116,48)
	VIV_CORINT := SUBSTR(cStr,164,48)
	VIV_OPCION := SUBSTR(cStr,212,72)
	VIV_CODCHA := SUBSTR(cStr,284,10)
	VIV_VALOR  := (VAL(SUBSTR(cStr,294,13))/100)
	VIV_BAICMS := (VAL(SUBSTR(cStr,307,13))/100)
	VIV_ALICMS := (VAL(SUBSTR(cStr,320,5))/100)
	VIV_TOTICM := (VAL(SUBSTR(cStr,325,13))/100)
	VIV_ALIPI  := (VAL(SUBSTR(cStr,338,5))/100)
	VIV_TOTIPI := (VAL(SUBSTR(cStr,343,13))/100)
	VIV_BICMSU := (VAL(SUBSTR(cStr,356,13))/100)
	VIV_ICMSUB := (VAL(SUBSTR(cStr,369,13))/100)
	VIV_SEGURO := (VAL(SUBSTR(cStr,382,13))/100)
	VIV_TOTNFI := (VAL(SUBSTR(cStr,395,13))/100)
	VIV_DESCON := (VAL(SUBSTR(cStr,408,13))/100)
	VIV_BPISSU := (VAL(SUBSTR(cStr,421,13))/100)
	VIV_PISSUB := (VAL(SUBSTR(cStr,434,13))/100)
	VIV_BCOFSU := (VAL(SUBSTR(cStr,447,13))/100)
	VIV_COFSUB := (VAL(SUBSTR(cStr,460,13))/100)
	VIV_CONPAG := SUBSTR(cStr,473,3)
	VIV_DESMOD := SUBSTR(cStr,476,400)
	VIV_TIPPLA := SUBSTR(cStr,876,1)
	msunlock()
	//
	DBSelectArea("VV1")
	DBSetOrder(2)
	DBSeek(xFilial("VV1")+VIV->VIV_CHASSI)
	reclock("VV1",!found())
	VV1->VV1_FILIAL := xFilial("VV1")
	VV1->VV1_CODMAR := MV_PAR01
	VV1->VV1_CHASSI := VIV->VIV_CHASSI
	VV1->VV1_MODVEI := VIV->VIV_MODVEI
	VV1->VV1_CAMBIO := VIV->VIV_CAMBIO
	VV1->VV1_NUMMOT := VIV->VIV_DIFERE
	VV1->VV1_NUMDIF := VIV->VIV_MOTOR
	VV1->VV1_FABMOD := VIV->VIV_FABMOD
	VV1->VV1_CORVEI := VIV->VIV_COREXT 
	msunlock()
	//	
	FT_FSkip()
Enddo
//
FT_FUse()
//#############################################################################
//# Move o arquivo para o diretorio SALVA                                     #
//#############################################################################
Copy File &(Alltrim(MV_PAR02)+cArquivo) to &(Alltrim(MV_PAR02)+"SALVA\"+cArquivo)
Dele File &(Alltrim(MV_PAR02)+cArquivo)
//
MsgInfo("Arquivo importado com sucesso.","Atencao")
//
Return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    | CriaSx1    | Autor |  Luis Delorme         | Data | 17/04/09 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | Montagem da Pergunte                                         |##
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
AADD(aP,{"Data Movimento     ?","D", 8,                     0,"G","","",   "","","","",""})
//
aHelp :=  { "","","" }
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