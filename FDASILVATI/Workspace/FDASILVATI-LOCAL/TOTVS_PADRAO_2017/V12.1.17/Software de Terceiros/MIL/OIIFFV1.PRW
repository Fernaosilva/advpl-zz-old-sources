#Include "FWCommand.ch"
#include "protheus.ch" 
#include "OIIFFV1.ch" 

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | OIIFFV1    | Autor |  Luis Delorme         | Data | 21/12/11 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Faturamento de Veículos EMVIA 46                             |##
##|          |                                                              |##
##+----------+--------------------------------------------------------------+##
##|Uso       |                                                              |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function OIIFFV1()
// Variaveis da ParamBox
Local aSay    := {}
Local aButton := {}
Local nOpc    := 0
//
Local cTitulo := STR0001
Local cDesc1  := STR0002 + " "+ STR0003
Local cDesc2  := " "
Local cDesc3  := " "
//
Private cPerg := "OIIFFV1"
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
//# Chama a rotina de exportacao                                              #
//#############################################################################
RptStatus( {|lEnd| RunProc(@lEnd)}, STR0004, STR0005, .T.)
//
Return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | RunProc    | Autor |  Luis Delorme         | Data | 21/12/11 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Faturamento de Veículos EMVIA 46                             |##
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
DBSelectArea("SD2")
DBSetOrder(5)
DBSeek(xFilial("SD2")+DTOS(MV_PAR03), .t.)
//
while ! eof() .and. xFilial("SD2")==SD2->D2_FILIAL .and. DTOS(SD2->D2_EMISSAO) <= DTOS(MV_PAR04)
	//
	DBSelectArea("SB1")
	DBSetOrder(1)
	if !DBSeek(xFilial("SB1")+SD2->D2_COD) .or. SB1->B1_GRUPO != cGruVei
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
	
	aTemp := {}
	aAdd(aTemp, "FV1") 									   			// {"01", "Código do processo", "AN", 3, 0 },;
	aAdd(aTemp, "01" ) 									  			// {"02", "Tipo do registro", "N", 2, 0 },;
	aAdd(aTemp, Left(Alltrim(VV1->VV1_CHASSI)+SPACE(17),17) )		// {"03", "Chassi do veículo", "AN", 17, 0 },;
	aAdd(aTemp, Left(Left(VV1->VV1_FABMOD,4)+SPACE(5),5) ) 	 		// {"04", "Ano do modelo do veículo", "N", 5, 1 },;
	aAdd(aTemp, Left(Alltrim(VV1->VV1_MODVEI)+SPACE(4),4) ) 		// {"05", "Código do modelo do veículo (TMA)", "AN", 4, 0 },;
	aAdd(aTemp, "    ") 									 		// {"06", "Versão do veículo", "AN", 4, 0 },;
	aAdd(aTemp, "    ") 									 		// {"07", "Código do catálogo", "AN", 4, 0 },;
	aAdd(aTemp, Left(Alltrim(VV1->VV1_CORVEI)+SPACE(4),4) )  		// {"08", "Código da cor externa", "AN", 4, 0 },;
	aAdd(aTemp, Left(Alltrim(VV1->VV1_CORFXA)+SPACE(4),4) ) 		// {"09", "Código do estofamento", "AN", 3, 0 },;
	aAdd(aTemp, VVC->VVC_TIPCOR) 							 		// {"10", "Tipo de pintura", "AN", 1, 0 },;
	aAdd(aTemp, Left(Alltrim(VV1->VV1_COMVEI)+SPACE(8),8) ) 		// {"11", "Tipo do combustível", "AN", 8, 0 },;
	aAdd(aTemp, Left(Alltrim(VV1->VV1_NUMMOT)+SPACE(20),20) )	 	// {"12", "Número do motor", "AN", 20, 0 },;
	aAdd(aTemp, Left(iif(VV1->(FieldPos("VV1_NUMPED"))>0,Alltrim(VV1->VV1_NUMPED),"")+SPACE(7),7) ) 		// {"13", "Número do pedido", "AN", 7, 0 },;
	aAdd(aTemp, "        ") 										// {"14", "Data de fabricação", "N", 8, 0 },;
	aAdd(aTemp, Right(SD2->D2_COD,5)) 								// {"15", "Código Cliente", "N", 5, 0 },;
	aAdd(aTemp, space(11) )											// {"16", "Número do pedido Ford Fácil", "N", 11, 0 },;
	aAdd(aTemp, space(15) ) 										// {"17", "Valor retido do Hold Back", "N", 15, 2 },;
	aAdd(aTemp, SF2->F2_CHVNFE) 									// {"18", "Chave de Acesso da NF Eletrônica", "AN", 44, 0 },;
	aAdd(aTemp, space(20)) 											// {"19", "Brancos", "AN", 20, 0 },;
	aAdd(aTemp, '12122005') 										// {"20", "Data da versão do layout", "N", 8, 0 },;
	//
	aAdd(aFV123, aTemp)
	//	
	aTemp := {}
	cEmissao = Subs(dtos(SF2->F2_EMISSAO),7,2) + Subs(dtos(SF2->F2_EMISSAO),5,2) + Subs(dtos(SF2->F2_EMISSAO),1,4)
	//
	aAdd(aTemp, "FV1")													// 01 Código do processo M AN 3 001 - 003
	aAdd(aTemp, "02")													// 02 Tipo do registro M N 2 004 - 005
	aAdd(aTemp, Left(Alltrim(VV1->VV1_CHASSI)+SPACE(17),17))			// 03 Chassi do veículo M AN 17 006 - 022
	aAdd(aTemp, Right(SF2->F2_DOC,6))									// 04 Número da Nota Fiscal M N 6 023 - 028
	aAdd(aTemp, Left(Alltrim(SF2->F2_SERIE)+SPACE(4),4))				// 05 Série da Nota Fiscal M AN 4 029 - 032
	aAdd(aTemp, cEmissao)												// 06 Data da Nota Fiscal M N 8 033 - 040
	aAdd(aTemp, Left(Alltrim(aFilAtu[nSM0_CGC])+space(20),20) )			// 07 CGC do emitente da Nota Fiscal M N 14 041 - 054
	aAdd(aTemp, space(6))												// 08 Número da Nota Fiscal de Serviços O N 6 055 - 060
	aAdd(aTemp, space(4))												// 09 Série da Nota Fiscal de Serviços O AN 4 061 - 064
	aAdd(aTemp, space(14))												// 10 Data da Nota Fiscal de Serviços O N 8 065 - 072
	aAdd(aTemp, space(14))												// 11 CGC do emitente da Nota Fiscal de Serviços O N 14 073 - 086
	aAdd(aTemp, space(12))												// 12 Valor da Nota Fiscal de Serviços O N 12 2 087 - 098
	aAdd(aTemp, STRZERO(0,10))											// 13 Valor do I.R. na fonte O N 10 2 099 - 108
	aAdd(aTemp, "040")													// 14 Tipo de faturamento M N 3 109 - 111 030 – FAV Ford 040 – FAV Distribuidor
	aAdd(aTemp, STRZERO(SD2->D2_PRCVEN*100,13) )						// 15 Valor do Veículo M N 13 2 112 - 124
	aAdd(aTemp, STRZERO(SD2->D2_TOTAL*100,15) )							// 16 Valor total do faturamento M N 15 2 125 - 139
	aAdd(aTemp, STRZERO(SD2->D2_SEGURO*100,15) )						// 17 Valor do Seguro M N 15 2 140 - 154
	aAdd(aTemp, STRZERO(SD2->D2_DESCON*100,13) )						// 18 Valor do desconto O N 15 2 155 - 169
	aAdd(aTemp, space(5))												// 19 Grupo Consórcio O N 5 170 - 174
	aAdd(aTemp, space(3))												// 20 Cota Consórcio O N 3 175 - 177
	aAdd(aTemp, space(5))												// 21 Dealer de entrega O N 5 178 - 182
	aAdd(aTemp, space(3))												// 22 Brancos M AN 3 183 - 185
	aAdd(aTemp, "12122005")												// 23 Data da versão do layout M N 8 186 - 193
	//
	aAdd(aFV123, aTemp) 
	aTemp := {}
	aAdd(aTemp, "FV1")													// 01 Código do processo M AN 3 001 - 003
	aAdd(aTemp, "03")													// 02 Tipo do registro M N 2 004 - 005
	aAdd(aTemp, Left(Alltrim(VV1->VV1_CHASSI)+SPACE(17),17))			// 03 Chassi do veículo M AN 17 006 - 022
	aAdd(aTemp, space(18) )												// 04 Quantidade de QCs. - valor do faturamento M N 18 5 023 - 040
	aAdd(aTemp, space(18) )												// 05 Quantidade de QCs. - valor do depósito - plano de  capitalização  M N 18 5 041 - 058
	aAdd(aTemp, STRZERO(SD2->D2_VALICM*100,15) )						// 06 Valor do ICMS normal M N 15 2 059 - 073
	aAdd(aTemp, STRZERO(SD2->D2_BASEICM*100,15) )						// 07 Valor base para o ICMS normal M N 15 2 074 - 088
	aAdd(aTemp, STRZERO(SD2->D2_ICMSRET*100,15) )						// 08 Valor do ICMS Substitutivo M N 15 2 089 - 103
	aAdd(aTemp, STRZERO(SD2->D2_BRICMS*100,15) )						// 09 Valor base para o ICMS Substitutivo M N 15 2 104 - 118
	aAdd(aTemp, STRZERO(SD2->D2_VALIPI*100,15) )						// 10 Valor do IPI M N 15 2 119 - 133
	aAdd(aTemp, STRZERO(SD2->D2_BASEIPI*100,15) )						// 11 Valor base para o IPI M N 15 2 134 - 148
	aAdd(aTemp, SPACE(15))												// 12 Valor participação FAV O N 15 2 149 - 163
	aAdd(aTemp, SPACE(22))												// 13 Brancos M AN 22 164 - 185
	aAdd(aTemp, "12122005")												// 14 Data da versão do layout M N 8 186 - 193
	//
	aAdd(aFV123, aTemp) 
	//
	DBSelectArea("SD2")
	DBSkip()
enddo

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
	aAdd(aTemp, "CHI") 									// {"01", "Tipo de registro", "N", 3, 0 },;
	aAdd(aTemp, "0") 								 	// {"02", "Versão do Layout", "N", 1 , 0 },;
	aAdd(aTemp, "000")  								// {"03", "Identificação do Processo", "N", 3 , 0 },;
	aAdd(aTemp, "0")  							   		// {"04", "Versão do Processo", "N", 1, 0 },;
	aAdd(aTemp, "00000")  								// {"05", "Número de Controle de transmissão", "N", 5, 0 },;
	aAdd(aTemp, "000000000000")  						// {"06", "Identificação do Movimento", "N", 12, 0 },;
	aAdd(aTemp, STRZERO(MV_PAR05,5))  								// {"07", "Identificação do Distribuidor", "N", 5, 0 },;
	aAdd(aTemp, space(9))  								// {"08", "Brancos", "AN", 9, 0 },;
	aAdd(aTemp, "00000000000051")  						// {"09", "Id.do Receptor", "N", 14, 0 },;
	aAdd(aTemp, SPACE(16))  							// {"10", "Razão Social", "AN", 16, 0 },;
	aAdd(aTemp, Left("TOTVS S/A"+SPACE(30),30)) 		// {"11", "Nome da Softwarehouse", "AN", 30, 0 },;
	aAdd(aTemp, Left("suporte@totvs.com"+SPACE(50),50)) // {"12", "e-mail da softwarehouse", "AN", 50, 0 },;
	aAdd(aTemp, Left("N/D"+SPACE(20),20))  				// {"13", "Nome do Contato", "AN", 20, 0 },;
	aAdd(aTemp, Left("N/D"+SPACE(10),10))  				// {"14", "Telefone para contato", "AN", 10, 0 },;
	aAdd(aTemp, Left("1.00"+SPACE(20),20))  			// {"15", "Versão do Software", "AN", 10, 0 },;
	aAdd(aTemp, space(4))  								// {"16", "Brancos", "AN", 4, 0 },;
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
##|Descrição | Gravação da Linha do arquivo                                 |##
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
		cLinha +=aVet[nCntFor,nCntFor2]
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