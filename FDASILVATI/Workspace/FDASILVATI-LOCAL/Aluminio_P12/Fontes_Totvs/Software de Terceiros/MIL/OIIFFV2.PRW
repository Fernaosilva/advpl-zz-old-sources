#include "protheus.ch"
#include "OIIFFV2.ch"

//
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | OIIFFV2    | Autor |  Luis Delorme         | Data | 21/12/11 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Cancelamento de Faturamento de Veículos                      |##
##|          |                                                              |##
##+----------+--------------------------------------------------------------+##
##|Uso       |                                                              |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function OIIFFV2()
// Variaveis da ParamBox
Local aSay    := {}
Local aButton := {}
Local nOpc    := 0
//
Local cTitulo := STR0001
Local cDesc1  := STR0002 
Local cDesc2  := STR0003
Local cDesc3  := " "
//
Private cPerg := "OIIFFV2"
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
Return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | RunProc    | Autor |  Luis Delorme         | Data | 21/12/11 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Cancelamento de Faturamento de Veículos                      |##
##|          |                                                              |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function RunProc(lEnd)

//#############################################################################
//# Faz leituras do arquivos textos                                           #
//#############################################################################
//
Local aFV123 := {}
Local cGruVei  := Left(GetMv("MV_GRUVEI")+space(TamSx3("B1_GRUPO")[1]),TamSx3("B1_GRUPO")[1]) // Grupo do Veiculo
Local nSM0_CGC := 18
//
aFilAtu := FWArrFilAtu()
//
set delete off
//
cQryAl001 := GetNextAlias()
cQuery := "SELECT F3_NFISCAL DOC, F3_SERIE SERIE FROM "+RetSqlName("SF3")
cQuery += " WHERE F3_FILIAL ='" + xFilial("SF3") + "' AND F3_DTCANC >= '" + dtos(MV_PAR03) + "' AND"
cQuery += " F3_DTCANC <= '" + dtos(MV_PAR04) + "' AND"
cQuery += " D_E_L_E_T_=' '"
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQryAl001, .F., .T. )
//


while !(cQryAl001->(eof())) 

	DbSelectArea("SD2")
	DBSetOrder(3)
	DBSeek(xFilial("SD2") + cQryAl001->DOC + cQryAl001->SERIE)
	while xFilial("SD2") + cQryAl001->DOC + cQryAl001->SERIE == D2_FILIAL+D2_DOC+D2_SERIE
		//
		DBSelectArea("SB1")
		DBSetOrder(1)
		if !DBSeek(xFilial("SB1")+SD2->D2_COD) .or. SB1->B1_GRUPO != cGruVei .or. !(SD2->(Deleted()))
			DBSelectArea("SD2")
			DBSkip()
			loop
		endif
		//
		DBSelectArea("SF2")
		DBSetOrder(1)
		DBSeek(xFilial("SF2")+SD2->D2_DOC+SD2->D2_SERIE)
		//
		DbSelectArea("VV1")
		DBSetOrder(1)
		DBSeek(xFilial("VV1")+SB1->B1_CODITE)
		//
		DBSelectArea("VVC")
		DBSetOrder(1)
		DBSeek(xFilial("VVC")+VV1->VV1_CODMAR+VV1->VV1_CORVEI)
		//
		DBSelectArea("VV0")
		DBSetOrder(1)
		//
		DBSelectArea("SF3")
		DBSetOrder(6)
		if DBSeek(xFilial("SF3")+SD2->D2_DOC+SD2->D2_SERIE)
			cDatCan = Subs(dtos(SF3->F3_DTCANC),7,2) + Subs(dtos(SF3->F3_DTCANC),5,2) + Subs(dtos(SF3->F3_DTCANC),1,4)	
		else
			cDatCan = Subs(dtos(dDatabase),7,2) + Subs(dtos(dDatabase),5,2) + Subs(dtos(dDatabase),1,4)
		endif
		//
		aTemp := {}  
		cEmissao = Subs(dtos(SF2->F2_EMISSAO),7,2) + Subs(dtos(SF2->F2_EMISSAO),5,2) + Subs(dtos(SF2->F2_EMISSAO),1,4)
			
		aAdd(aTemp, "FV2") 														// 01 Código do processo M AN 3 001 - 003
		aAdd(aTemp, "01")  														// 02 Tipo do registro M N 2 004 - 005
	    aAdd(aTemp, Left(Alltrim(VV1->VV1_CHASSI)+SPACE(17),17) ) 				// 03 Chassi do veículo M AN 17 006 - 022
		aAdd(aTemp, Left(Left(VV1->VV1_FABMOD,4)+SPACE(5),5) ) 					// 04 Ano do modelo do veículo M N 5 1 023 - 027
		aAdd(aTemp, Left(AllTrim(VV1->VV1_MODVEI)+SPACE(4),4) )					// 05 Código do modelo do veículo (TMA) M AN 4 028 - 031
		aAdd(aTemp, SPACE(4))   												// 06 Versão do veículo M AN 4 032 - 035
		aAdd(aTemp, SPACE(4))  													// 07 Código do catálogo M AN 4 036 - 039
		aAdd(aTemp, Left(iif(VV1->(FieldPos("VV1_NUMPED"))>0,Alltrim(VV1->VV1_NUMPED),"")+SPACE(7),7) ) 		// {"08", "Número do pedido", "AN", 7, 0 },;
		aAdd(aTemp, Right(AllTrim(SF2->F2_DOC),6))	 									// 09 Número da nota fiscal do veículo M N 6 047 - 052
		aAdd(aTemp, Left(Alltrim(SF2->F2_SERIE)+SPACE(4),4))			 		// 10 Série da nota fiscal do veículo M AN 4 053 - 056
		aAdd(aTemp, cEmissao)  													// 11 Data da nota fiscal do veículo M N 8 057 - 064
	 	aAdd(aTemp, Left(Alltrim(aFilAtu[nSM0_CGC])+space(14),14) ) 			// 12 CGC do emitente da nota fiscal M N 14 065 - 078
		aAdd(aTemp, STRZERO(SD2->D2_TOTAL*100,15) ) 							// 13 Valor total do faturamento M N 15 2 079 - 093
		aAdd(aTemp, cDatCan ) 		 											// 14 Data de cancelamento M N 8 094 - 101
		aAdd(aFV123, aTemp) 
		//
		DBSelectArea("SD2")
		DBSkip()
	enddo
	(cQryAl001)->(dbskip())
enddo
	
(cQryAl001)->(dbCloseArea())

set delete on

if Len(aFV123) == 0
	MsgStop(STR0006,STR0007)
	return
else
	//
	// Montagem do Arquivo
	//
	aCHI := {}
	aCVI := {}
	aTemp := {}
	aAdd(aTemp, "CHI") 										// {"01", "Tipo de registro", "N", 3, 0 },;
	aAdd(aTemp, "0")  										// {"02", "Versão do Layout", "N", 1 , 0 },;
	aAdd(aTemp, "000")  									// {"03", "Identificação do Processo", "N", 3 , 0 },;
	aAdd(aTemp, "0")  										// {"04", "Versão do Processo", "N", 1, 0 },;
	aAdd(aTemp, "00000")  									// {"05", "Número de Controle de transmissão", "N", 5, 0 },;
	aAdd(aTemp, "000000000000")  							// {"06", "Identificação do Movimento", "N", 12, 0 },;
	aAdd(aTemp, Str(MV_PAR05,5))  							// {"07", "Identificação do Distribuidor", "N", 5, 0 },;
	aAdd(aTemp, space(9))  									// {"08", "Brancos", "AN", 9, 0 },;
	aAdd(aTemp, "00000000000051")  							// {"09", "Id.do Receptor", "N", 14, 0 },;
	aAdd(aTemp, SPACE(16))  								// {"10", "Razão Social", "AN", 16, 0 },;
	aAdd(aTemp, Left("TOTVS S/A"+SPACE(30),30)) 			// {"11", "Nome da Softwarehouse", "AN", 30, 0 },;
	aAdd(aTemp, Left("suporte@totvs.com"+SPACE(50),50)) 	// {"12", "e-mail da softwarehouse", "AN", 50, 0 },;
	aAdd(aTemp, Left("N/D"+SPACE(20),20))  					// {"13", "Nome do Contato", "AN", 20, 0 },;
	aAdd(aTemp, Left("N/D"+SPACE(10),10))  					// {"14", "Telefone para contato", "AN", 10, 0 },;
	aAdd(aTemp, Left("1.00"+SPACE(20),20))  				// {"15", "Versão do Software", "AN", 10, 0 },;
	aAdd(aTemp, space(4)) 									// {"16", "Brancos", "AN", 4, 0 },;
	aAdd(aCHI,aClone(aTemp))
	//
	aTemp[1] = "CVI"
	aAdd(aCVI,aClone(aTemp))
	//
	aTemp := {}
	aCHF := {}
	aCVF := {}
	aAdd(aTemp, "CHF") 						// {"01", "Tipo de registro", "N", 3,0 },;
	aAdd(aTemp, "0") 						// {"02", "Versão do Layout", "N", 1,0 },;
	aAdd(aTemp, "00000") 					// {"03", "Número de Controle de transmissão", "N", 5,0 },;
	aAdd(aTemp, STRZERO(Len(aFV123)+2,9)) 	// {"04", "Total de Registros transmitidos", "N", 9,0  },;
	aAdd(aTemp, space(175) ) 				// {"05", "Brancos","AN",175,0 },;
	//
	aAdd(aCHF,aClone(aTemp))
	//
	aTemp[1] = "CVF"
	aTemp[4] = STRZERO(Len(aFV123),9)
	aAdd(aCVF,aClone(aTemp))
	//
	cNomeArq := Alltrim(MV_PAR02)+"FV1"+dtos(ddatabase)+".TXT"
	nHnd := FCREATE(cNomeArq,0)
	
	FS_GrLinha(nHnd, aCHI)
	FS_GrLinha(nHnd, aCVI)
	FS_GrLinha(nHnd, aFV123)
	FS_GrLinha(nHnd, aCVF)
	FS_GrLinha(nHnd, aCHF)
	
	fClose(nHnd)
	
	MsgInfo(STR0008,STR0007)
	
endif

return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | FS_GrLinha | Autor |  Luis Delorme         | Data | 21/12/11 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Executa laca nos verotes montando arquivo texto              |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function FS_GrLinha(nHnd,aVet)
Local nCntFor, nCntFor2
For nCntFor := 1 to Len(aVet)
	cLinha := ""
	For nCntFor2 := 1 to Len(aVet[nCntFor])
		cLinha += aVet[nCntFor,nCntFor2]
	next
	fwrite(nHnd, + cLinha + CHR(13) + CHR(10) )
next

return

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
AADD(aP,{STR0009,"C",TamSX3("VE1_CODMAR")[1],0,"G","","VE1","","","","",""})
AADD(aP,{STR0010,"C",40,                  0,"G","","","","","","",""})
AADD(aP,{STR0011,"D",8,                   0,"G","","","","","","",""})
AADD(aP,{STR0012,"D",8,                   0,"G","","","","","","",""})
AADD(aP,{STR0013,"N",5,                   0,"G","","","","","","",""})
//
aHelp :=  { "","","","","" }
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