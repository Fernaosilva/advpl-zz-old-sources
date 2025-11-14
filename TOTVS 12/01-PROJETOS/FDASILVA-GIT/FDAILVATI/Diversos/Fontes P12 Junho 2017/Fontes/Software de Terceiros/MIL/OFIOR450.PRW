// ษออออออออหออออออออป
// บ Versao บ 16     บ
// ศออออออออสออออออออผ
#INCLUDE "protheus.ch"
#INCLUDE "OFIOR450.CH"
#INCLUDE "OFIXDEF.CH"

Static FMXAjustaSX1 := FindFunction("FMX_AJSX1")
Static cGetVersao := GetVersao(.f.,.f.)

// Posicao da Matriz aAuxTT
#DEFINE ATT_TIPTEM		01 // Tipo de Tempo 
#DEFINE ATT_LIBVOO 		02 // Numero da Liberacao do TT (VOO_LIBVOO)
#DEFINE ATT_CLIENTE 	03 // Cliente Faturar Para
#DEFINE ATT_LOJA 		04 // Loja Faturar Para
#DEFINE ATT_PRODUTIVO 	05 // Produtivo que fechou o TT
#DEFINE ATT_NUMNFI 		06 // Numero da Nota Fiscal
#DEFINE ATT_TOTPECA 	07 // Total de Pecas
#DEFINE ATT_TEMPAD 		08 // Tempo Padrao
#DEFINE ATT_TEMTRA 		09 // Tempo Trabalhado
#DEFINE ATT_TEMCOB 		10 // Tempo Cobrado
#DEFINE ATT_TEMVEN 		11 // Tempo Vendido
#DEFINE ATT_TOTSRVC 	12 // Total Servicos
#DEFINE ATT_DEPINT 		13 // Departamento Interno
#DEFINE ATT_DEPGAR 		14 // Departamento Garantia
#DEFINE ATT_DATLIB 		15 // Data de Liberacao
#DEFINE ATT_DATFEC 		16 // Data de Fechamento
#DEFINE ATT_DATCAN 		17 // Data de Cancelamento
#DEFINE ATT_QTDPECA 	18 // Total de qtde de Pecas
#DEFINE ATT_NOME		19 // Nome do Cliente Faturar Para 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ OFIOR450 บ Autor ณ Rubens Takahashi   บ Data ณ  27/12/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Impressใo de Ordens de Servi็os                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Oficina                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function OFIOR450


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local cDesc1 := STR0027
Local cDesc2 := STR0028
Local cDesc3 := STR0029
Local cPict  := ""
Local titulo := STR0029
Local nLin   := 80
Local nOpcGetFil := GETF_LOCALHARD + GETF_NETWORKDRIVE + GETF_RETDIRECTORY

Local Cabec1       := STR0030
Local Cabec2       := STR0031
Local imprime      := .T.
Local aOrd := {}
Local aRegs := {}

Private lEnd        := .F.
Private lAbortPrint := .F.
Private limite      := 132
Private tamanho     := "M"
Private nomeprog    := "OFIOR450" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 15
Private aReturn     := { STR0060, 1, STR0061, 1, 2, 1, "", 1}
Private nLastKey    := 0
Private cPerg       := "OFR450"
Private CbTxt       := Space(10)
Private cbcont      := 00
Private CONTFL      := 01
Private m_pag       := 01

Private cString := ""     
Private aImpXls := {}

Private cNomeRel := "OFIOR450"


AADD(aRegs,{STR0001,STR0001,STR0001,'MV_CH1','C',40,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','VOI','','','','!!!!/!!!!/!!!!/!!!!/!!!!/!!!!/!!!!/!!!!/',{},{},{}})
AADD(aRegs,{STR0002,STR0002,STR0002,'MV_CH2','N',01,0,0,'C','','MV_PAR02',STR0046,STR0046,STR0046,'','',STR0047,STR0047,STR0047,'','',STR0048,STR0048,STR0048,'','',STR0049,STR0049,STR0049,'','',STR0050,STR0050,STR0050,'','','','','','',{},{},{}})
AADD(aRegs,{STR0003,STR0003,STR0003,'MV_CH3','N',01,0,0,'C','','MV_PAR03',STR0051,STR0051,STR0051,'','',STR0052,STR0052,STR0052,'','',STR0053,STR0053,STR0053,'','','','','','','','','','','','','','','','',{},{},{}})
AADD(aRegs,{STR0004,STR0004,STR0004,'MV_CH4','N',01,0,0,'C','','MV_PAR04',STR0054,STR0054,STR0054,'','',STR0055,STR0055,STR0055,'','',STR0056,STR0056,STR0056,'','',STR0057,STR0057,STR0057,'','','','','','','','','','','',{},{},{}})
AADD(aRegs,{STR0005,STR0005,STR0005,'MV_CH5','D',08,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',{},{},{}})
AADD(aRegs,{STR0006,STR0006,STR0006,'MV_CH6','D',08,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',{},{},{}})
AADD(aRegs,{STR0007,STR0007,STR0007,'MV_CH7','C',08,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','','','','','VO1','','','','',{},{},{}})
AADD(aRegs,{STR0008,STR0008,STR0008,'MV_CH8','C',08,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','','','','','VO1','','','','',{},{},{}})
AADD(aRegs,{STR0009,STR0009,STR0009,'MV_CH9','C',06,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','','','','','VSC','','','','',{},{},{}})
AADD(aRegs,{STR0010,STR0010,STR0010,'MV_CHA','C',02,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',{},{},{}})
AADD(aRegs,{STR0011,STR0011,STR0011,'MV_CHB','C',03,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','','','','','','VE1','','','','',{},{},{}})
AADD(aRegs,{STR0012,STR0012,STR0012,'MV_CHC','C',30,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','','','','','VX7','','','','',{},{},{}})
AADD(aRegs,{STR0013,STR0013,STR0013,'MV_CHD','C',25,0,0,'G','','MV_PAR13','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',{},{},{}})
AADD(aRegs,{STR0014,STR0014,STR0014,'MV_CHE','C',06,0,0,'G','','MV_PAR14','','','','','','','','','','','','','','','','','','','','','','','','','VAI','','','','',{},{},{}})
AADD(aRegs,{STR0015,STR0015,STR0015,'MV_CHF','C',06,0,0,'G','','MV_PAR15','','','','','','','','','','','','','','','','','','','','','','','','','VAI','','','','',{},{},{}})
AADD(aRegs,{STR0016,STR0016,STR0016,'MV_CHG','C',06,0,0,'G','','MV_PAR16','','','','','','','','','','','','','','','','','','','','','','','','','VAI','','','','',{},{},{}})
AADD(aRegs,{STR0017,STR0017,STR0017,'MV_CHH','N',01,0,0,'C','','MV_PAR17',STR0058,STR0058,STR0058,'','',STR0059,STR0059,STR0059,'','','','','','','','','','','','','','','','','','','','','',{},{},{}})
AADD(aRegs,{STR0018,STR0018,STR0018,'MV_CHI','C',03,0,0,'G','','MV_PAR18','','','','','','','','','','','','','','','','','','','','','','','','','VOK','','','','',{},{},{}})
AADD(aRegs,{STR0019,STR0019,STR0019,'MV_CHJ','C',03,0,0,'G','','MV_PAR19','','','','','','','','','','','','','','','','','','','','','','','','','VOK','','','','',{},{},{}})
AADD(aRegs,{STR0020,STR0020,STR0020,'MV_CHK','N',01,0,0,'C','','MV_PAR20',STR0058,STR0058,STR0058,'','',STR0059,STR0059,STR0059,'','','','','','','','','','','','','','','','','','','','','',{},{},{}})
AADD(aRegs,{STR0021,STR0021,STR0021,'MV_CHL','C',01,0,0,'G','','MV_PAR21','','','','','','','','','','','','','','','','','','','','','','','','','VD','','','','',{},{},{}})
AADD(aRegs,{STR0022,STR0022,STR0022,'MV_CHM','C',01,0,0,'G','','MV_PAR22','','','','','','','','','','','','','','','','','','','','','','','','','VF','','','','',{},{},{}})
AADD(aRegs,{STR0023,STR0023,STR0023,'MV_CHN','C',06,0,0,'G','','MV_PAR23','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',{},{},{}})
AADD(aRegs,{STR0024,STR0024,STR0024,'MV_CHO','C',FWSizeFilial(),0,0,'G','','MV_PAR24','','','','','','','','','','','','','','','','','','','','','','','','','SM0_01','033','','','',{},{},{}})
AADD(aRegs,{STR0025,STR0025,STR0025,'MV_CHP','C',FWSizeFilial(),0,0,'G','','MV_PAR25','','','','','','','','','','','','','','','','','','','','','','','','','SM0_01','033','','','',{},{},{}})
AADD(aRegs,{STR0026,STR0026,STR0026,'MV_CHQ','N',01,0,0,'C','','MV_PAR26',STR0058,STR0058,STR0058,'','',STR0059,STR0059,STR0059,'','','','','','','','','','','','','','','','','','','','','',{},{},{}})
AADD(aRegs,{STR0125,STR0125,STR0125,'MV_CHR','C',99,0,0,'G',"!Vazio().or.(Mv_Par27:=cGetFile('Arquivos |*.*','',,,,"+AllTrim(Str(nOpcGetFil))+"))",'MV_PAR27',STR0058,STR0058,STR0058,'','',STR0059,STR0059,STR0059,'','','','','','','','','','','','','','','','','','','','','',{},{},{}})
AADD(aRegs,{STR0127,STR0127,STR0127,'MV_CHS','N',01,0,0,'C','','MV_PAR28',STR0058,STR0058,STR0058,'','',STR0059,STR0059,STR0059,'','','','','','','','','','','','','','','','','','','','','',{},{},{}})

If cGetVersao >= "12" .and. FMXAjustaSX1
	FMX_AJSX1(cPerg,aRegs)
ElseIf cGetVersao < "12"
	AjustaSX1(cPerg,aRegs)
EndIf
pergunte(cPerg,.F.)

// WorkFlow
If ( ExistBlock("WFPARAM") )
	cNomeRel := ExecBlock("WFPARAM",.f.,.f., { cNomeRel } )
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario...                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cNomeRel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return

/* /
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณRUNREPORT บ Autor ณ AP6 IDE            บ Data ณ  27/12/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/ */

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local nCont
Local cFilTT
Local nContTT
Local aAuxApon
Local nContApon
Local nI

// Requisitos para criacao de planilha 
Local cNomeXls  := __RelDir+cNomeRel+".XLS"   // Monta nome do XLS
Local cTempXls  := ""
Local cS__LocalDriver := __LocalDriver   && Salva o drive
Local cTcp      := ""
Local cIPServer := ""
Local cDiret    := ""
Local cArq      := ""
Local _aStru    := {}
Local nTamVOO := IIf( VOO->(FieldPos("VOO_LIBVOO")) <> 0 , TamSX3("VOO_LIBVOO")[1] , TamSX3("VOO_NUMOSV")[1] )
//


// Variaveis utilizadas para filtro de Filial no Relatorio 
Local cFilBkp	:= cFilAnt	// Grava a filial atual 
Local aSM0		:= FWLoadSM0()
Local cFilDe
Local cFilAte
Local nCntFil
//

Local lFilVO3VO4
Local cQuery
Local cQueryVO3 := ""
Local cQueryVO4 := ""
Local nTamTIPTEM := TamSX3("VOI_TIPTEM")[1]

Local cFilSA1 := ""
Local cFilSB1 := ""
Local cFilVOK := ""
Local cFilSX5 := ""
Local cFilVOI := ""  
Local _ni 	  := 0 

Local aResTipTem := {}	// Resumo por Tipo de Tempo 
Local aResSitTpo := {}	// Resumo por Situacao do Tempo do Tipo de Tempo 
Local aResTipSer := {}	// Resumo por Tipo de Servico 
Local aResDepto := {}	// Resumo por Departamento
Local aAuxResumo := {}

Local aAuxLinPeca
Local aAuxLinSrvc

Local nAuxTemCob := 0
Local nAuxTemVen := 0
Local nTemCobApo := 0
Local nTemCobTot := 0
					
Local nAuxTemTra   := 0
Local nAuxValorSrvc := 0
Local cAuxProdutivo
Local lPrimLinha

Local cProcSITTPO
Local cProcTIPTEM
Local cProcTIPSER 

Local nPassagens := 0

Local lA1_IBGE := SA1->(FieldPos("A1_IBGE")) <> 0

Local oExcel := FWMSEXCEL():New()

Private cAliasVO1 := GetNextAlias()
Private aAuxTT   
Private nPosicao := 0 

//<<<< Filtra o VO1 de acordo com o VO3 e VO4 >>>>//
lFilVO3VO4 := .f.
//

// Filtro por Tipo de Tempo 
If !Empty(Left(MV_PAR01,1))
	// Monta string de filtro de tipo de tempo 
	cFilTT := ""
	For nCont := 1 to Len(MV_PAR01) Step (TamSX3("VOO_TIPTEM")[1] + 1)
		If !Empty(SubStr(MV_PAR01, nCont , TamSX3("VOO_TIPTEM")[1]))
			cFilTT += SubStr(MV_PAR01, nCont , TamSX3("VOO_TIPTEM")[1]) + ","
		EndIf
	Next nCont
	If !Empty(cFilTT)
		cFilTT := FormatIN(Left(cFilTT,Len(cFilTT) - 1 ),",")
	EndIf
	//
	
	cQueryVO3 += " AND VO3.VO3_TIPTEM IN " + cFilTT
	cQueryVO4 += " AND VO4.VO4_TIPTEM IN " + cFilTT
EndIf
//

// Filtro por Status do Tipo de Tempo 
Do Case
Case MV_PAR02 == 2 // Tipo de Tempo Aberto
	cQueryVO3 += " AND VO3.VO3_DATDIS = ' ' AND VO3.VO3_DATFEC = ' ' AND VO3.VO3_DATCAN = ' '"
	cQueryVO4 += " AND VO4.VO4_DATDIS = ' ' AND VO4.VO4_DATFEC = ' ' AND VO4.VO4_DATCAN = ' '"
Case MV_PAR02 == 3 // Tipo de Tempo Liberado
	cQueryVO3 += " AND VO3.VO3_DATDIS <> ' ' AND VO3.VO3_DATFEC = ' ' AND VO3.VO3_DATCAN = ' '"
	cQueryVO4 += " AND VO4.VO4_DATDIS <> ' ' AND VO4.VO4_DATFEC = ' ' AND VO4.VO4_DATCAN = ' '"
Case MV_PAR02 == 4 // Tipo de Tempo Fechado
	cQueryVO3 += " AND VO3.VO3_DATDIS <> ' ' AND VO3.VO3_DATFEC <> ' ' AND VO3.VO3_DATCAN = ' '"
	cQueryVO4 += " AND VO4.VO4_DATDIS <> ' ' AND VO4.VO4_DATFEC <> ' ' AND VO4.VO4_DATCAN = ' '"
Case MV_PAR02 == 5 // Tipo de Tempo Cancelado
	cQueryVO3 += " AND VO3.VO3_DATCAN <> ' '"
	cQueryVO4 += " AND VO4.VO4_DATCAN <> ' '"
End Case
//

// Filtro por Data a Ser Considerada	
Do Case
Case MV_PAR04 == 2 // Data de Liberacao
	cQueryVO3 += " AND VO3.VO3_DATDIS >= '" + DtoS(MV_PAR05) + "' AND VO3.VO3_DATDIS <= '" + DtoS(MV_PAR06) + "'"
	cQueryVO4 += " AND VO4.VO4_DATDIS >= '" + DtoS(MV_PAR05) + "' AND VO4.VO4_DATDIS <= '" + DtoS(MV_PAR06) + "'"
Case MV_PAR04 == 3 // Data de Fechamento 
	cQueryVO3 += " AND VO3.VO3_DATFEC >= '" + DtoS(MV_PAR05) + "' AND VO3.VO3_DATFEC <= '" + DtoS(MV_PAR06) + "'"
	cQueryVO4 += " AND VO4.VO4_DATFEC >= '" + DtoS(MV_PAR05) + "' AND VO4.VO4_DATFEC <= '" + DtoS(MV_PAR06) + "'"
Case MV_PAR04 == 4 // Data de Cancelamento
	cQueryVO3 += " AND VO3.VO3_DATCAN >= '" + DtoS(MV_PAR05) + "' AND VO3.VO3_DATCAN <= '" + DtoS(MV_PAR06) + "'"
	cQueryVO4 += " AND VO4.VO4_DATCAN >= '" + DtoS(MV_PAR05) + "' AND VO4.VO4_DATCAN <= '" + DtoS(MV_PAR06) + "'"
End Case   
//


// Filtro por Faturar Para 
If !Empty(MV_PAR09) .or. !Empty(MV_PAR10)
	cQueryVO3 += " AND VO3.VO3_FATPAR = '" + MV_PAR09 + "'" + IIf( !Empty(MV_PAR10) , " AND VO3.VO3_LOJA = '" + MV_PAR10 + "'" , "" )
	cQueryVO4 += " AND VO4.VO4_FATPAR = '" + MV_PAR09 + "'" + IIf( !Empty(MV_PAR10) , " AND VO4.VO4_LOJA = '" + MV_PAR10 + "'" , "" )
EndIf 
//

// Filtro por Consultor de Fechamento 
If !Empty(MV_PAR15)
	cQueryVO3 += " AND VO3.VO3_FUNFEC = '" + MV_PAR15 + "'"
	cQueryVO4 += " AND VO4.VO4_FUNFEC = '" + MV_PAR15 + "'"
EndIf
//

// Filtro por Produtivo 
If !Empty(MV_PAR16)
	cQueryVO3 += " AND VO3.VO3_PROREQ = '" + MV_PAR16 + "'"
	cQueryVO4 += " AND VO4.VO4_CODPRO = '" + MV_PAR16 + "'"
EndIf
//

// Filtro por Tipo de Servico
If !Empty( MV_PAR18 ) .or. !Empty( MV_PAR19 )
	cQueryVO4 += " AND VO4.VO4_TIPSER >= '" + MV_PAR18 + "' AND VO4.VO4_TIPSER <= '" + MV_PAR19 + "'"
EndIf
//

// Filtro por departamento interno
If !Empty(MV_PAR21)
	cQueryVO3 += " AND VO3.VO3_DEPINT = '" + MV_PAR21 + "'"
	cQueryVO4 += " AND VO4.VO4_DEPINT = '" + MV_PAR21 + "'"
EndIf
//

// Filtro por departamento de garantia 
If !Empty(MV_PAR22)
	cQueryVO3 += " AND VO3.VO3_DEPGAR = '" + MV_PAR22 + "'"
	cQueryVO4 += " AND VO4.VO4_DEPGAR = '" + MV_PAR22 + "'"
EndIf
//

// Criou algum filtro de Peca ...	
If !Empty(cQueryVO3)
	cQueryVO3 := SubStr(cQueryVO3,5)
	lFilVO3VO4 := .t.
EndIf
// Criou algum filtro de Servico ...
If !Empty(cQueryVO4)
	lFilVO3VO4 := .t.
	cQueryVO4 := SubStr(cQueryVO4,5)
EndIf
//

// Filtro de Filial 
If !Empty(MV_PAR24) .or. !Empty(MV_PAR25)
	cFilDe  := MV_PAR24
	cFilAte := MV_PAR25
Else
	cFilDe  := cFilAnt
	cFilAte := cFilAnt
EndIf
//

// Gera Planilha 
If MV_PAR26 == 2

	oExcel:AddWorkSheet(STR0124)
	oExcel:AddTable(STR0124,STR0064)
	
	oExcel:AddColumn( STR0124 , STR0064 ,STR0063 , 1 , 1 ) // 01 - "FILIAL"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0065 , 1 , 1 ) // 02 - "NRO_OS"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0066 , 1 , 1 ) // 03 - "DT_ABERT"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0067 , 1 , 1 ) // 04 - "HR_ABERT"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0068 , 1 , 1 ) // 05 - "CONS_ABE"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0069 , 1 , 2 ) // 06 - "KM"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0070 , 1 , 1 ) // 07 - "PROPRIETAR"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0071 , 1 , 1 ) // 08 - "LOJA"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0072 , 1 , 1 ) // 09 - "NOME_CLIEN"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0073 , 1 , 1 ) // 10 - "ORวAMENTO"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0074 , 1 , 1 ) // 11 - "ENDEREวO"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0075 , 1 , 1 ) // 12 - "CIDADE"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0076 , 1 , 1 ) // 13 - "UF"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0077 , 1 , 1 ) // 14 - "TELEFONE"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0078 , 1 , 1 ) // 15 - "MARCA"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0079 , 1 , 1 ) // 16 - "MODELO"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0080 , 1 , 1 ) // 17 - "FAB_MOD"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0081 , 1 , 1 ) // 18 - "COR"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0082 , 1 , 1 ) // 19 - "CHASSI_INT"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0083 , 1 , 1 ) // 20 - "CHASSI"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0084 , 1 , 1 ) // 21 - "PLACA"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0085 , 1 , 1 ) // 22 - "COD_FROTA"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0128 , 1 , 1 ) // 23 - "SEQ_INCON"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0129 , 1 , 1 ) // 24 - "GRP_INCON"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0130 , 1 , 1 ) // 25 - "COD_INCON"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0131 , 1 , 1 ) // 26 - "DES_INCON"			
	oExcel:AddColumn( STR0124 , STR0064 ,STR0086 , 1 , 1 ) // 27 - "TP"	
	oExcel:AddColumn( STR0124 , STR0064 ,STR0087 , 1 , 1 ) // 28 - "LIB_VOO"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0088 , 1 , 1 ) // 29 - "FAT_PAR"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0089 , 1 , 1 ) // 30 - "LJ_PAR"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0090 , 1 , 1 ) // 31 - "NOME_PAR"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0091 , 1 , 1 ) // 32 - "DEPTO_GAR"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0092 , 1 , 1 ) // 33 - "DEPTO_INT"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0093 , 1 , 1 ) // 34 - "CONS_FEC"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0094 , 1 , 1 ) // 35 - "DT_LIB"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0095 , 1 , 1 ) // 36 - "DT_FEC"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0096 , 1 , 1 ) // 37 - "DT_CAN"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0097 , 1 , 1 ) // 38 - "NRO_NF"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0098 , 1 , 1 ) // 39 - "PECAS_TT"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0099 , 1 , 1 ) // 40 - "TPOPAD_TT"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0100 , 1 , 1 ) // 41 - "TPOTRA_TT"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0101 , 1 , 1 ) // 42 - "TPOCOB_TT"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0102 , 1 , 1 ) // 43 - "TPOVEN_TT"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0103 , 1 , 1 ) // 44 - "SERVICO_TT"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0104 , 1 , 1 ) // 45 - "RELACAO"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0105 , 1 , 1 ) // 46 - "GRUPO"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0106 , 1 , 1 ) // 47 - "COD_ITEM"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0107 , 1 , 1 ) // 48 - "DES_ITEM"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0108 , 1 , 2 ) // 49 - "QTDADE"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0109 , 1 , 1 ) // 50 - "PROD_REQ"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0110 , 1 , 1 ) // 51 - "FORMULA"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0111 , 1 , 1 ) // 52 - "VLR_UNIT"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0112 , 1 , 1 ) // 53 - "VLR_TOTAL"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0113 , 1 , 1 ) // 54 - "TIPO_SRV"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0114 , 1 , 1 ) // 55 - "GRUPO_SRV"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0115 , 1 , 1 ) // 56 - "COD_SRV"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0116 , 1 , 1 ) // 57 - "DES_SRV"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0117 , 1 , 1 ) // 58 - "PRODUTIVO"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0118 , 1 , 1 ) // 59 - "NOME_PROD"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0119 , 1 , 1 ) // 60 - "TPOPAD"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0120 , 1 , 1 ) // 61 - "TPOTRA"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0121 , 1 , 1 ) // 62 - "TPOCOB"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0122 , 1 , 1 ) // 63 - "TPOVEN"
	oExcel:AddColumn( STR0124 , STR0064 ,STR0123 , 1 , 1 ) // 64 - "SERVIวO"
	oExcel:AddColumn( STR0124 , STR0064 ,RetTitle("VO4_KILROD") , 1 , 2 ) // 65 - KM Rodado

EndIf

For nCntFil := 1 to Len(aSM0)

	// Filtro de Filial
	If !(aSM0[nCntFil,1] == cEmpAnt .and. (aSM0[nCntFil,2] >= cFilDe .and. aSM0[nCntFil,2] <= cFilAte))
		Loop
	EndIf
	//
	
	// Altera filial corrente...
	cFilAnt :=	aSM0[nCntFil,2]
	//
	
	nPassagens += FMX_OFIPASS( MV_PAR05, MV_PAR06, .F. )[1,2]
	
	cFilSA1 := xFilial("SA1")
	cFilSB1 := xFilial("SB1")
	cFilVOK := xFilial("VOK")
	cFilSX5 := xFilial("SX5")
	cFilVOI := xFilial("VOI")

	cQuery := "SELECT VO1.VO1_FILIAL , VO1.VO1_NUMOSV, VO1.VO1_PROVEI, VO1.VO1_LOJPRO, VO1_DATABE , VO1_FUNABE , VO1_HORABE , VO1_NUMORC , VO1_KILOME , VO1.R_E_C_N_O_ RECVO1, "
	cQuery +=       " COUNT(VO2.VO2_NOSNUM) COUNTVO2, "
	cQuery +=       " A1_NOME, A1_TEL , A1_END , A1_CGC , "
	If lA1_IBGE
		cQuery += " VAM.VAM_DESCID CIDADE ,VAM.VAM_ESTADO UF , "
	Else
		cQuery += " SA1.A1_MUN CIDADE ,SA1.A1_EST UF , "
	EndIf
	cQuery +=       " VV1.VV1_CODMAR , VV1.VV1_MODVEI , VV1.VV1_CHAINT , VV1.VV1_FABMOD , VV1.VV1_CHASSI , VV1.VV1_PLAVEI , VV1.VV1_CODFRO , VV1.VV1_PROATU , VV1.VV1_LJPATU , "
	cQuery +=       " VV2.VV2_DESMOD , "
	cQuery +=       " VVC.VVC_DESCRI "
	IF MV_PAR28 == 2 .and. MV_PAR26 == 2
	cQuery +=		 " ,VST.VST_CODIGO ,VST.VST_SEQINC ,VST.VST_GRUINC ,VST.VST_CODINC ,VST.VST_DESINC "		
	ENDIF
	cQuery += " FROM " + RetSQLName("VO1") + " VO1 "
	cQuery +=       " LEFT JOIN " + RetSQLName("SA1") + " A1 ON A1.A1_FILIAL = '" + xFilial("SA1") + "' AND A1.A1_COD = VO1.VO1_PROVEI AND A1.A1_LOJA = VO1.VO1_LOJPRO AND A1.D_E_L_E_T_ = ' ' "
	If lA1_IBGE
		cQuery +=   " LEFT JOIN " + RetSQLName("VAM") + " VAM ON VAM.VAM_FILIAL = '" + xFilial("VAM") + "' AND VAM.VAM_IBGE = A1.A1_IBGE AND VAM.D_E_L_E_T_ = ' ' "
	EndIf	
	cQuery +=       " LEFT JOIN " + RetSqlName("VV1") + " VV1 ON VV1.VV1_FILIAL = '" + xFilial("VV1") + "' AND VV1.VV1_CHAINT = VO1.VO1_CHAINT AND VO1.D_E_L_E_T_ = ' ' "
	cQuery +=       " LEFT JOIN " + RetSqlName("VV2") + " VV2 ON VV2.VV2_FILIAL = '" + xFilial("VV2") + "' AND VV2.VV2_CODMAR = VV1.VV1_CODMAR AND VV2.VV2_MODVEI=VV1.VV1_MODVEI AND VV2.D_E_L_E_T_=' ' "
	cQuery +=       " LEFT JOIN " + RetSqlName("VVC") + " VVC ON VVC.VVC_FILIAL = '" + xFilial("VVC") + "' AND VVC.VVC_CODMAR = VV1.VV1_CODMAR AND VVC.VVC_CORVEI=VV1.VV1_CORVEI AND VVC.D_E_L_E_T_=' ' "

	// Nใo Lista OS sem requisicao 
	If MV_PAR20 <> 1 
		cQuery +=  " LEFT "
	EndIf
	cQuery += " JOIN " + RetSqlName("VO2") + " VO2 ON VO2_FILIAL = '" + xFilial("VO2") + "' AND VO2_NUMOSV = VO1_NUMOSV AND VO2.D_E_L_E_T_ = ' ' "
	// Utiliza requisicao de peca/servico para filtrar ...
	If lFilVO3VO4
		cQuery += " LEFT JOIN " + RetSqlName("VO3") + " VO3 ON VO3_FILIAL = '" + xFilial("VO3") + "' AND VO2_TIPREQ = 'P' AND VO3_NOSNUM = VO2_NOSNUM AND VO3.D_E_L_E_T_ = ' ' "
		cQuery += " LEFT JOIN " + RetSqlName("VO4") + " VO4 ON VO4_FILIAL = '" + xFilial("VO4") + "' AND VO2_TIPREQ = 'S' AND VO4_NOSNUM = VO2_NOSNUM AND VO4.D_E_L_E_T_ = ' ' "
	EndIf
	IF MV_PAR28 == 2 .AND. MV_PAR26 == 2
	   cQuery += " LEFT JOIN " + RetSqlName("VST") + " VST ON VST.VST_FILIAL = '" + xFilial("VO3") + "' AND VO1.VO1_NUMOSV = VST.VST_CODIGO AND (VO4.VO4_SEQINC = VST.VST_SEQINC OR VO3.VO3_SEQINC = VST.VST_SEQINC) AND VST.D_E_L_E_T_ = ' ' "
   ENDIF
	cQuery += "WHERE VO1.VO1_FILIAL = '" + xFilial("VO1") + "' "
	If !Empty( MV_PAR07 )
		cQuery += " AND VO1.VO1_NUMOSV >= '" + MV_PAR07 + "' "
	EndIf
	If !Empty( MV_PAR08 )
		cQuery += " AND VO1.VO1_NUMOSV <= '" + MV_PAR08 + "' "
	EndIf
	If MV_PAR04 == 1 // Considera pela data de Abertura 
		cQuery += " AND VO1.VO1_DATABE >= '" + dtos(MV_PAR05) + "' AND VO1.VO1_DATABE <= '" + dtos(MV_PAR06) + "' "
	EndIf
	If !Empty(MV_PAR13)
		cQuery += " AND VO1.VO1_CHAINT = '" + MV_PAR13 + "' "
	EndIf
	If !Empty(MV_PAR14)
		cQuery += " AND VO1.VO1_FUNABE = '" + MV_PAR14 + "' "
	EndIf
	// Verifica status da O.S. 
	If MV_PAR02 == 2
		cQuery += " AND VO1.VO1_STATUS = 'A'"
	Elseif MV_PAR02 == 3
		cQuery += " AND VO1.VO1_STATUS = 'D'"
	Elseif MV_PAR02 == 4
		cQuery += " AND VO1.VO1_STATUS = 'F'"
	Elseif MV_PAR02 == 5
		cQuery += " AND VO1.VO1_STATUS = 'C'"
	EndIf
	//
	cQuery +=" AND VO1.D_E_L_E_T_ = ' '"

	// Filtro por Marca de Veiculo 
	If !Empty(MV_PAR11)
		cQuery += " AND VV1.VV1_CODMAR = '" + MV_PAR11 + "' "
	EndIf
	//


	// Filtro por Modelo do Veiculo 
	If !Empty(MV_PAR12)
		cQuery += " AND VV1.VV1_MODVEI = '" + MV_PAR12 + "' "
	EndIf
	//

	// Utiliza requisicao de peca/servico para filtrar ...
	If lFilVO3VO4

		cQuery += " AND ("
		
		// Lista OS's sem requisicao 
		If MV_PAR20 == 2
			cQuery += " ( VO2_FILIAL IS NULL ) OR "
		EndIf
		//
		
		//  Filtro de Pecas 
		cQuery += " ( VO2.VO2_TIPREQ = 'P' "
		if !Empty(cQueryVO3)
			cQuery += "AND " + cQueryVO3 
		Endif	                            
		cQuery += ") OR "
		
		//  Filtro de Servicos  
		cQuery += " ( VO2.VO2_TIPREQ = 'S' "
		
		if !Empty(cQueryVO4)
			cQuery += "AND " + cQueryVO4 
		Endif
		cQuery += " ) "	
		
		cQuery += " ) "
		
	EndIf
	
	cQuery  += " GROUP BY VO1.VO1_FILIAL , VO1.VO1_NUMOSV, VO1.VO1_PROVEI, VO1.VO1_LOJPRO, VO1_DATABE , VO1_FUNABE , VO1_HORABE , VO1_NUMORC , VO1_KILOME , VO1.R_E_C_N_O_ , "
	cQuery +=       " A1_NOME, A1_TEL , A1_END , A1_CGC , "
	If lA1_IBGE
		cQuery += " VAM.VAM_DESCID ,VAM.VAM_ESTADO , "
	Else
		cQuery += " SA1.A1_MUN ,SA1.A1_EST , "
	EndIf
	cQuery +=       " VV1.VV1_CODMAR , VV1.VV1_MODVEI , VV1.VV1_CHAINT , VV1.VV1_FABMOD , VV1.VV1_CHASSI , VV1.VV1_PLAVEI , VV1.VV1_CODFRO , VV1.VV1_PROATU , VV1.VV1_LJPATU , "
	cQuery +=       " VV2.VV2_DESMOD , "
	cQuery +=       " VVC.VVC_DESCRI "
	IF MV_PAR28 == 2 .AND. MV_PAR26 == 2
	cQuery +=       ", VST.VST_CODIGO ,VST.VST_SEQINC ,VST.VST_GRUINC ,VST.VST_CODINC ,VST.VST_DESINC "
	ENDIF
	cQuery += " ORDER BY VO1.VO1_NUMOSV"

	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cAliasVO1 , .F., .T. )	
	
	While !(cAliasVO1)->(Eof())
	
		If lAbortPrint
			@nLin,00 PSAY STR0062
			Exit
		Endif

		// Valida Segmento do Cliente
		If !Empty(MV_PAR23)	
			cQuery := "SELECT A1_SATIV1"
			cQuery +=  " FROM " + RetSqlName("SA1")
			cQuery += " WHERE A1_FILIAL = '" + cFilSA1 + "' "
			If !Empty((cAliasVO1)->VV1_PROATU)
				cQuery += " AND A1_COD = '" + (cAliasVO1)->VV1_PROATU + "' "
				cQuery += " AND A1_LOJA = '" + (cAliasVO1)->VV1_LJPATU + "' "
			Else
				cQuery += " AND A1_COD = '" + (cAliasVO1)->VO1_PROVEI + "' "
				cQuery += " AND A1_LOJA = '" + (cAliasVO1)->VO1_LOJPRO + "' "
			Endif
			cQuery += " AND D_E_L_E_T_ = ' ' "
			
			If FM_SQL(cQuery) != MV_PAR23
				(cAliasVO1)->(dbSkip())
				Loop
			Endif
			//
		EndIf
		
		aCalPeca := FMX_CALPEC( (cAliasVO1)->VO1_NUMOSV ,; // cNumOS
								,; 				// cTipTem
								,; 				// cGruIte
								,; 				// cCodIte
								.T. ,; 			// lMov
								.T. ,; 			// lNegoc
								.T. ,;			// lReqZerada
								.T. ,;			// lRetAbe
								.T. ,;			// lRetLib
								.T. ,;			// lRetFec
								.T. ,;			// lRetCan
								,; 				// cLibVOO
								cQueryVO3 ) 	// cFiltroSQL
								
		aCalSrvc := FMX_CALSER( (cAliasVO1)->VO1_NUMOSV ,; // cNumOS
								,; 			// cTipTem
								,; 			// cGruSer
								,; 			// cCodSer
								.T.,; 		// lApont
								.T.,; 		// lNegoc
								.T.,; 		// lRetAbe
								.T.,; 		// lRetLib
								.T.,; 		// lRetFec
								.T.,; 		// lRetCan
								,; 			// cLibVOO
								cQueryVO4 ) // cFiltroSQL
								
		If MV_PAR20 == 1 .and. Len(aCalPeca) == 0 .and. Len(aCalSrvc) == 0
			(cAliasVO1)->(dbSkip())
			Loop
		EndIf

		// Impressao diferente de resumida 
		If MV_PAR03 <> 1

			If nLin == 0 .or. nLin >= 60
				Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
				nLin := 9
			Endif
			
			@ nLin++,00 PSAY (cAliasVO1)->( VO1_NUMOSV ) + " " + ;
							OR450FDATA( StoD( (cAliasVO1)->VO1_DATABE ) )+ " " + ;
							Transform( (cAliasVO1)->VO1_HORABE , "@R 99:99" ) + " " + ;
							(cAliasVO1)->VO1_FUNABE + " " + ;
							(cAliasVO1)->VO1_PROVEI + " " + ;
							(cAliasVO1)->VO1_LOJPRO + "   " + ;
							Left((cAliasVO1)->A1_NOME,18) + " " + ;
							(cAliasVO1)->( A1_CGC ) + " " + ;
							Left( (cAliasVO1)->A1_END , 23 ) + " " + ;
							Left( (cAliasVO1)->CIDADE , 15 ) + " " + ;
							Left( (cAliasVO1)->UF , 2 ) + " " + ;
							(cAliasVO1)->A1_TEL
							
			@ nLin++,00 PSAY PadR( (cAliasVO1)->VO1_FILIAL , 14 , " " ) + " " + ;
							(cAliasVO1)->VV1_CODMAR + " " + ;
							PadR( Alltrim((cAliasVO1)->VV1_MODVEI) + " - " + Alltrim((cAliasVO1)->VV2_DESMOD),33," ") + " " + ;
							Transform((cAliasVO1)->VV1_FABMOD ,"@R 9999/9999") + " " + ;
							Left(( cAliasVO1 )->( VVC_DESCRI ),10) + " " + ;
							(cAliasVO1)->( VV1_CHAINT )+" "+Left((cAliasVO1)->( VV1_CHASSI ),23) + " " + transform((cAliasVO1)->( VO1_KILOME ),"@E 9999,999")+ " " +;
							PadR(Transform((cAliasVO1)->( VV1_PLAVEI ),x3Picture("VV1_PLAVEI")),10," ") + " " + ;
							(cAliasVO1)->( VV1_CODFRO )
			nLin++
		EndIf
		// 
		
		SA1->(DbSetOrder(1))
		
		aAuxTT := {}
		For nI := 1 to Len(aCalPeca)
			If aScan(aAuxTT , { |y| y[1] == aCalPeca[nI,3] .and. y[2] == aCalPeca[nI,25] } ) == 0 
				SA1->(MsSeek( cFilSA1 + aCalPeca[nI,15] + aCalPeca[nI,16] ))
				AADD(aAuxTT, { aCalPeca[nI,3] , aCalPeca[nI,25] , aCalPeca[nI,15] , aCalPeca[nI,16] , "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , "" , "" , aCalPeca[nI,17] , aCalPeca[nI,19] , aCalPeca[nI,18] , 0 , SA1->A1_NOME } )
			EndIf
		Next nI 
		For nI := 1 to Len(aCalSrvc)
			If aScan(aAuxTT , { |y| y[1] == aCalSrvc[nI,4] .and. y[2] == aCalSrvc[nI,38] } ) == 0 
				SA1->(MsSeek( cFilSA1 + aCalSrvc[nI,20] + aCalSrvc[nI,21] ))
				AADD(aAuxTT, { aCalSrvc[nI,4] , aCalSrvc[nI,38] , aCalSrvc[nI,20] , aCalSrvc[nI,21] , "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , "" , "" , aCalSrvc[nI,22] , aCalSrvc[nI,24] , aCalSrvc[nI,23] , 0 , SA1->A1_NOME } )
			EndIf
		Next nI
		// Ordena por tipo de tempo e liberacao da VOO
		aSort( aAuxTT ,,, { |x,y| x[ATT_TIPTEM] + x[ATT_LIBVOO] < y[ATT_TIPTEM] + y[ATT_LIBVOO] } )
		//
		
		
		// Gera Planilha, se nao houver requisicao, cria uma linha so com informacoes da OS
		If MV_PAR26 == 2 .and. Len(aAuxTT) == 0
			OR450APPEND(0)
		EndIf
		//
		
		// Processa Tipo de Tempo ... 
		cProcTIPSER := ""
		For nContTT := 1 to Len(aAuxTT)
			
			aAuxLinPeca := {}
			aAuxLinSrvc := {}
			
			SB1->(dbSetOrder(7))
			VOK->(dbSetOrder(1))
			
			VOI->(dbSetOrder(1))
			VOI->(dbSeek( cFilVOI + aAuxTT[nContTT,ATT_TIPTEM] ))
			
			// Processa Requisicao de Pecas 
			For nCont := 1 to Len(aCalPeca)
				
				// Compara tipo de tempo e liberacao do VOO 
				If !(aCalPeca[nCont,3] == aAuxTT[nContTT,ATT_TIPTEM] .and. aCalPeca[nCont,25] == aAuxTT[nContTT,ATT_LIBVOO])
					Loop
				EndIf
				//
				
				VO3->(dbGoTo(aCalPeca[nCont,14,01,05]))
			
				SB1->(dbSeek( cFilSB1 + aCalPeca[nCont,01] + aCalPeca[nCont,02] ))
				
				aAuxTT[nContTT,ATT_PRODUTIVO] := VO3->VO3_FUNFEC
				aAuxTT[nContTT,ATT_NUMNFI]    := VO3->VO3_NUMNFI
				aAuxTT[nContTT,ATT_DEPINT]    := VO3->VO3_DEPINT
				aAuxTT[nContTT,ATT_DEPGAR]    := VO3->VO3_DEPGAR
				
				aAuxTT[nContTT,ATT_QTDPECA] += aCalPeca[nCont,05]
				aAuxTT[nContTT,ATT_TOTPECA] += aCalPeca[nCont,10] - aCalPeca[nCont,07]
				
				// Impressao analitica 
				If MV_PAR03 == 3
					AADD( aAuxLinPeca , { ;
						VO3->VO3_NOSNUM , ;			// 01 - Numero da Requisicao 
						aCalPeca[nCont,01] , ;		// 02 - Grupo da Peca 
						aCalPeca[nCont,02] , ;		// 03 - Codigo da Peca 
						SB1->B1_DESC , ;			// 04 - Descricao da Peca 
						aCalPeca[nCont,05] , ;		// 05 - Quantidade 
						VO3->VO3_PROREQ , ;			// 06 - Produtivo que Requisitou 
						aCalPeca[nCont,27] , ;		// 07 - Formula 
						aCalPeca[nCont,09] - (aCalPeca[nCont,07] / aCalPeca[nCont,05]) , ;	// 08 - Valor Unitario 
						aCalPeca[nCont,10] - aCalPeca[nCont,07] } )	// 09 - Valor Total 
						
				EndIf
				//
				
			Next nCont
			//
			
			
			// Processa Requisicao de Servicos 
			For nCont := 1 to Len(aCalSrvc)
			
				// Compara tipo de tempo e liberacao do VOO 
				If !(aCalSrvc[nCont,4] == aAuxTT[nContTT,ATT_TIPTEM] .and. aCalSrvc[nCont,38] == aAuxTT[nContTT,ATT_LIBVOO])
					Loop
				EndIf
				//
				
				VO4->(dbGoTo(aCalSrvc[nCont,14,01,08]))

				aAuxTT[nContTT,ATT_PRODUTIVO] := VO4->VO4_FUNFEC
				aAuxTT[nContTT,ATT_NUMNFI   ] := VO4->VO4_NUMNFI
				aAuxTT[nContTT,ATT_DEPINT   ] := VO4->VO4_DEPINT
				aAuxTT[nContTT,ATT_DEPGAR   ] := VO4->VO4_DEPGAR
				
				aAuxTT[nContTT,ATT_TEMPAD ] += aCalSrvc[nCont,10] // [08] - Tempo Padrao
				aAuxTT[nContTT,ATT_TEMTRA ] += aCalSrvc[nCont,11] // [09] - Tempo Trabalhado
				
				// Nao ้ TT interno ou ้ interno deve exibir valores (MV_PAR17)
				If VOI->VOI_SITTPO <> "3" .or. (VOI->VOI_SITTPO == "3" .and. MV_PAR17 == 2)
					nAuxTemCob := aCalSrvc[nCont,12]
					nAuxTemVen := aCalSrvc[nCont,13]
					aAuxTT[nContTT,ATT_TOTSRVC] += aCalSrvc[nCont,09] // [12] - Total Servicos
				Else
					nAuxTemCob := 0
					nAuxTemVen := 0
				EndIf
				//
				aAuxTT[nContTT,ATT_TEMCOB ] += nAuxTemCob // [10] - Tempo Cobrado
				aAuxTT[nContTT,ATT_TEMVEN ] += nAuxTemVen // [11] - Tempo Vendido
				                      
				// Impressao analitica 
				If MV_PAR03 == 3
				
					// Totaliza por apontamento 
					aAuxApon := {}
					
					nAuxTemTra := 0
					nTemCobApo := 0
					nAuxValorSrvc := 0
					cAuxProdutivo := aCalSrvc[nCont,14,01,01]
					lPrimLinha := .t.

					For nContApon := 1 to Len(aCalSrvc[nCont,14])
						
						nAuxTemTra += aCalSrvc[nCont,14,nContApon,06]	// Tempo Trabalhado 
						
						// Nao ้ TT interno ou ้ interno deve exibir valores (MV_PAR17)
						If VOI->VOI_SITTPO <> "3" .or. (VOI->VOI_SITTPO == "3" .and. MV_PAR17 == 2)
							If aCalSrvc[nCont,6] == "2"
								nAuxValorSrvc := aCalSrvc[nCont,14,nContApon,10]
							Else
								VOK->(MsSeek( cFilVOK + aCalSrvc[nCont,05] ))
								// Se nao estiver faturado, exibe o valor total do servico 
								If Empty(aCalSrvc[nCont,24]) .and. nContApon == 1 .and. VOK->VOK_INCTEM <> "3"
									nAuxValorSrvc := aCalSrvc[nCont,09]
								EndIf
								// Se estiver faturado, exibe o valor por apontamento 
								If !Empty(aCalSrvc[nCont,24]) .or. VOK->VOK_INCTEM == "3"
									nAuxValorSrvc += aCalSrvc[nCont,14,nContApon,10]	// Valor do Servico 
								EndIf
								//
								nTemCobApo += aCalSrvc[nCont,14,nContApon,13]	// Tempo Cobrado
							EndIf
						EndIf
						
						// ษ o ultimo registro de apontamento ou mudou o produtivo ...
						If nContApon == Len(aCalSrvc[nCont,14]) .or. cAuxProdutivo <> aCalSrvc[nCont,14,(nContApon+1),01] .or. aCalSrvc[nCont,6] == "2"
						
							AADD( aAuxLinSrvc , { ;
								aCalSrvc[nCont,05] , ;							// 01 - Tipo de Servico 
								aCalSrvc[nCont,01] , ;							// 02 - Grupo do Servico 
								aCalSrvc[nCont,02] , ;							// 03 - Codigo do Servico 
								aCalSrvc[nCont,15] , ;							// 04 - Descricao do Servico 
								cAuxProdutivo , ;								// 05 - Codigo do Produtivo 
								Left(aCalSrvc[nCont,14,nContApon,12],19) , ;	// 06 - Nome do Produtivo 
								IIf( lPrimLinha , aCalSrvc[nCont,10] , 0 ) , ;	// 07 - Tempo Padrao
								nAuxTemTra , ;									// 08 - Tempo Trabalhado
								nTemCobApo , ;									// 09 - Tempo Cobrado
								IIf( lPrimLinha , nAuxTemVen , 0 ) , ;			// 10 - Tempo Vendido
								nAuxValorSrvc ,;								// 11 - Valor do Servico (Liquido)
								aCalSrvc[nCont, SRVC_KILROD ] ,;				// 12 - Kilometragem rodada
								aCalSrvc[nCont, SRVC_INCMOB ] })				// 13 - Tipo de Cobranca
															
							// Zera contadores ...
							If nContApon < Len(aCalSrvc[nCont,14])
								nAuxTemTra := 0
								nTemCobApo := 0
								nAuxValorSrvc := 0
								cAuxProdutivo := aCalSrvc[nCont,14,(nContApon+1),01]
							EndIf					
							//	
							
							lPrimLinha := .f.
							
						EndIf
						
					Next nContApon
					// 				

				EndIf
				//
				
				// ------------------------------- //
				// Gera Resumo por Tipo de Servico //
				// ------------------------------- //
				If ( nPosTipSer := aScan( aResTipSer , { |x| x[01] == (cAliasVO1)->VO1_FILIAL .and. x[02] == aCalSrvc[nCont,05] } ) ) == 0
					VOK->(MsSeek( cFilVOK + aCalSrvc[nCont,05] ))
					AADD( aResTipSer , { (cAliasVO1)->VO1_FILIAL , aCalSrvc[nCont,05] , VOK->VOK_DESSER , VOK->VOK_TIPHOR , 0 , 0 , 0 , 0 , 0 , 0 } )
					nPosTipSer := Len(aResTipSer)
				EndIf
				aResTipSer[nPosTipSer,05] += aCalSrvc[nCont,10] // [08] - Tempo Padrao
				aResTipSer[nPosTipSer,06] += aCalSrvc[nCont,13] // [11] - Tempo Vendido
				aResTipSer[nPosTipSer,07] += aCalSrvc[nCont,11] // [09] - Tempo Trabalhado
				aResTipSer[nPosTipSer,08] += aCalSrvc[nCont,12] // [10] - Tempo Cobrado
				aResTipSer[nPosTipSer,09] += aCalSrvc[nCont,09] // [12] - Total Servicos
				// 
				
				// Soma a qtde de OS por Tipo de Servico
				If !( aCalSrvc[nCont,05] $ cProcTIPSER)
					aResTipSer[nPosTipSer,10] ++
				EndIf			
				
				// Atualiza para nao calcular duplicado a qtde de tipo de servico na OS
				cProcTIPSER += aCalSrvc[nCont,05] + "/"
				// 
			
			Next nCont
			//
			
			If MV_PAR03 <> 1 .AND. nLin+2 >= 60
				Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
				nLin := 9
			EndIf
			
			// Impressao sintetica e primeiro TT ou impressao analitica 
			If ( MV_PAR03 == 2 .and. nContTT == 1 ) .or. MV_PAR03 == 3
				@nLin++,01 PSAY STR0032 // "Tp   Fat P/ Lj Nome Cli-DG DI CT Fec Liberada Fechada- Cancel.- Num.Lib- Num NF    ----Pe็as  TpoPad TpoTra TpoCob TpoVen -Servi็os"
			EndIf
			
			// Impressao sintetica ou impressao analitica 
			If MV_PAR03 == 2 .or. MV_PAR03 == 3
				@nLin++,01 PSAY aAuxTT[nContTT,ATT_TIPTEM] + " " + ;							// Tipo de Tempo
								aAuxTT[nContTT,ATT_CLIENTE] + " " + ;							// Cliente Faturar Para 
								aAuxTT[nContTT,ATT_LOJA] + " " + ;								// Loja Faturar Para 
								Left( aAuxTT[nContTT,ATT_NOME] , 08 ) + "  " + ;
								aAuxTT[nContTT,ATT_DEPGAR] + "  " + ;							// Departamento Garantia 
								aAuxTT[nContTT,ATT_DEPINT] + " " + ;							// Departamento Interno 
								aAuxTT[nContTT,ATT_PRODUTIVO] + " " + ;							// Produtivo que fechou a OS 
								OR450FDATA(aAuxTT[nContTT,ATT_DATLIB]) + " " + ;				// Data de Liberacao 
								OR450FDATA(aAuxTT[nContTT,ATT_DATFEC]) + " " + ;				// Data de Fechamento
								OR450FDATA(aAuxTT[nContTT,ATT_DATCAN]) + " " + ;				// Data de Cancelamento
								PadR(aAuxTT[nContTT,ATT_LIBVOO],nTamVOO)  + " " + ;				// Liberacao do VOO
								aAuxTT[nContTT,ATT_NUMNFI] + " " + ;							// Numero da Nota Fiscal 
								Transform(aAuxTT[nContTT,ATT_TOTPECA],"@E 99,999.99") + " " + ;	// Total de Pecas
								Transform(aAuxTT[nContTT,ATT_TEMPAD ],"@R 9999:99") + " " + ;	// Tempo Padrao
								Transform(aAuxTT[nContTT,ATT_TEMTRA ],"@R 999:99") + " " + ;	// Tempo Trabalhado 
								Transform(aAuxTT[nContTT,ATT_TEMCOB ],"@R 999:99") + " " + ;	// Tempo Cobrado
								Transform(aAuxTT[nContTT,ATT_TEMVEN ],"@R 999:99") + " " + ;	// Tempo Vendido
								Transform(aAuxTT[nContTT,ATT_TOTSRVC],"@E 99,999.99")			// Total Servicos 
			EndIf
			
			// Impressao analitica 
			If MV_PAR03 == 3
				// Imprime pecas 
				If Len(aAuxLinPeca) > 0
					nLin++
					If nLin >= 60
						Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
						nLin := 9
					EndIf
					@nLin++,04 PSAY STR0033 // "PCS Grp- Codigo da peca------------- Descricao------------------------------------ -Qtdade ProReq Formul ---Vlr Unit --Vlr Total"
					For nCont := 1 to Len(aAuxLinPeca)
						If nLin >= 60
							Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
							nLin := 9
						EndIf
						@nLin++,08 PSAY aAuxLinPeca[nCont,02] + " " + ;							// Grupo da Peca 
										aAuxLinPeca[nCont,03] + " " + ;							// Codigo da Peca 
										PadR(aAuxLinPeca[nCont,04],44," ") + " " + ;			// Descricao da Peca 
										Transform(aAuxLinPeca[nCont,05],"@E 9,999.99") + " " + ;// Quantidade 
										aAuxLinPeca[nCont,06] + " " + ;							// Produtivo que Requisitou 
										aAuxLinPeca[nCont,07] + "  " + ;						// Formula 
										Transform( aAuxLinPeca[nCont,08] ,"@E 999,999.99") + "  " + ;	// Valor Unitario 
										Transform( aAuxLinPeca[nCont,09] , "@E 999,999.99") // Valor Total 							
					Next nCont
					
				EndIf
				//
				
				// Imprime Servicos 
				If Len(aAuxLinSrvc) > 0
					nLin++
					If nLin >= 60
						Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
						nLin := 9
					EndIf
					@nLin++,04 PSAY STR0034 // "Srv TS. GS Codigo Servico- Descricao--------------------- Produt Nome Produtivo-----    KM TpoPad TpoTra TpoCob TpoVen -Servicos"
					For nCont := 1 to Len(aAuxLinSrvc)
						If nLin >= 60
							Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
							nLin := 9 
						EndIf
						@nLin++,08 PSAY aAuxLinSrvc[nCont,01] + " " + ;		// Tipo de Servico 
										aAuxLinSrvc[nCont,02] + " " + ;		// Grupo do Servico 
										aAuxLinSrvc[nCont,03] + " " + ;		// Codigo do Servico 
										PadR(aAuxLinSrvc[nCont,04],30," ") + " " + ;	// Descricao do Servico 
										PadR(aAuxLinSrvc[nCont,05],06," ") + " " + ;		// Codigo do Produtivo 
										PadR(aAuxLinSrvc[nCont,06],19," ") + " " + ;		// Nome do Produtivo 
										IIF( aAuxLinSrvc[nCont,13] == "5" , Transform( aAuxLinSrvc[nCont,12],"@E 9,999" ) , "     " ) + " " + ;	// Tempo Padrao
										IIF( aAuxLinSrvc[nCont,07] <> 0 , Transform( aAuxLinSrvc[nCont,07],"@R 999:99" ) , "      " ) + " " + ;	// Tempo Padrao
										IIF( aAuxLinSrvc[nCont,08] <> 0 , Transform( aAuxLinSrvc[nCont,08],"@R 999:99" ) , "      " ) + " " + ; 	// Tempo Trabalhado
										IIF( aAuxLinSrvc[nCont,09] <> 0 , Transform( aAuxLinSrvc[nCont,09],"@R 999:99" ) , "      " ) + " " + ;	// Tempo Cobrado
										IIF( aAuxLinSrvc[nCont,10] <> 0 , Transform( aAuxLinSrvc[nCont,10],"@R 999:99" ) , "      " ) + " " + ;	// Tempo Vendido
										Transform( aAuxLinSrvc[nCont,11],"@E 99,999.99") 			// Valor do Servico (Liquido)
					Next nCont
					
				EndIf
				//
				nLin++
				
				// Gera Planilha
				If MV_PAR26 == 2
				
					// Adiciona Pecas 
					For nCont := 1 to Len(aAuxLinPeca)
					
						OR450APPEND(nContTT)
						
						aImpXls[nPosicao,45] := aAuxLinPeca[nCont,01] // 01 - Numero da Requisicao 
						aImpXls[nPosicao,46] := aAuxLinPeca[nCont,02] // 02 - Grupo da Peca 
						aImpXls[nPosicao,47] := aAuxLinPeca[nCont,03] // 03 - Codigo da Peca 
						aImpXls[nPosicao,48] := aAuxLinPeca[nCont,04] // 04 - Descricao da Peca 
						aImpXls[nPosicao,49] := aAuxLinPeca[nCont,05] // 05 - Quantidade 
						aImpXls[nPosicao,50] := aAuxLinPeca[nCont,06] // 06 - Produtivo que Requisitou 
						aImpXls[nPosicao,51] := aAuxLinPeca[nCont,07] // 07 - Formula 
						aImpXls[nPosicao,52] := aAuxLinPeca[nCont,08] // 08 - Valor Unitario 
						aImpXls[nPosicao,53] := aAuxLinPeca[nCont,09] // 09 - Valor Total 
				
					Next nCont
					
					// Adiciona Servicos 
					For nCont := 1 to Len(aAuxLinSrvc)
						
						OR450APPEND(nContTT)
					
						aImpXls[nPosicao,54] := aAuxLinSrvc[nCont,01] // 01 - Tipo de Servico
						aImpXls[nPosicao,55] := aAuxLinSrvc[nCont,02] // 02 - Grupo do Servico 
						aImpXls[nPosicao,56] := aAuxLinSrvc[nCont,03] // 03 - Codigo do Servico 
						aImpXls[nPosicao,57] := aAuxLinSrvc[nCont,04] // 04 - Descricao do Servico 
						aImpXls[nPosicao,58] := aAuxLinSrvc[nCont,05] // 05 - Codigo do Produtivo 
						aImpXls[nPosicao,59] := aAuxLinSrvc[nCont,06] // 06 - Nome do Produtivo 
						aImpXls[nPosicao,60] := transform(aAuxLinSrvc[nCont,07],"@E 99999:99") // 07 - Tempo Padrao
						aImpXls[nPosicao,61] := transform(aAuxLinSrvc[nCont,08],"@E 99999:99") // 08 - Tempo Trabalhado
						aImpXls[nPosicao,62] := aAuxLinSrvc[nCont,09] // 09 - Tempo Cobrado
						aImpXls[nPosicao,63] := aAuxLinSrvc[nCont,10] // 10 - Tempo Vendido
						aImpXls[nPosicao,64] := aAuxLinSrvc[nCont,11] // 11 - Valor do Servico (Liquido)
						aImpXls[nPosicao,65] := aAuxLinSrvc[nCont,12] // 12 - KM Rodado
						
					Next nCont
					//
            	
				EndIf
				
			EndIf
			
		Next nContTT

		// Atualizando RESUMO 
		cProcSITTPO := "" // Controla a Situacao do Tempo que ja foi calculada no resumo 
		cProcTIPTEM := ""
		For nCont := 1 to Len(aAuxTT)
		
			VOI->(dbSetOrder(1))
			VOI->(dbSeek(xFilial("VOI") + aAuxTT[nCont,ATT_TIPTEM] ))
			
			// ---------------------------- //
			// Gera Resumo de Tipo de Tempo //
			// ---------------------------- //
			If ( nPos := aScan( aResTipTem , { |x| x[01] == aAuxTT[nCont,ATT_TIPTEM] } ) ) == 0
				AADD( aResTipTem , { aAuxTT[nCont,ATT_TIPTEM] , VOI->VOI_SITTPO , VOI->VOI_DESTTE , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
				nPos := Len(aResTipTem)
			EndIf
			aResTipTem[nPos,04] += aAuxTT[nCont,ATT_QTDPECA]	// Qtde de Pecas
			aResTipTem[nPos,05] += aAuxTT[nCont,ATT_TOTPECA]	// Total de Pecas
			aResTipTem[nPos,06] += aAuxTT[nCont,ATT_TEMPAD]		// Tempo Padrao 
			aResTipTem[nPos,07] += aAuxTT[nCont,ATT_TEMTRA]		// Tempo Trabalhado 
			aResTipTem[nPos,08] += aAuxTT[nCont,ATT_TEMCOB]		// Tempo Cobrado
			aResTipTem[nPos,09] += aAuxTT[nCont,ATT_TEMVEN]		// Tempo Vendido
			aResTipTem[nPos,10] += aAuxTT[nCont,ATT_TOTSRVC]	// Total de Servicos 
			
			// Soma a qtde de OS por Tipo de Tempo  
			If !(aAuxTT[nCont,ATT_TIPTEM] $ cProcTIPTEM)
				aResTipTem[nPos,11]++ // Total de Tipo de Tempo 
			EndIf
			
			// Soma a qtde de OS por Situacao do Tempo 
			If !(aResTipTem[nPos,02] $ cProcSITTPO)
				// Verifica se existe registro na matriz de resumo de situacao do tempo do tipo de tempo 
				If ( nPos2 := aScan( aResSitTpo , { |x| x[01] == aResTipTem[nPos,02] } ) ) == 0
					AADD( aResSitTpo , { aResTipTem[nPos,02] , 0 } )
					nPos2 := Len(aResSitTpo)
				EndIf
				// 
				cProcSITTPO += aResTipTem[nPos,02] + "/"
				++aResSitTpo[nPos2,2] 
			EndIf
			//
			
			// ---------------------------- //
			// Gera Resumo por Departamento //
			// ---------------------------- //
			Do Case
			Case !Empty(aAuxTT[nCont,ATT_DEPINT])
				cAuxTabX5 := "VD"
				cAuxDepto := aAuxTT[nCont,ATT_DEPINT]
			Case !Empty(aAuxTT[nCont,ATT_DEPGAR])
				cAuxTabX5 := "VF"
				cAuxDepto := aAuxTT[nCont,ATT_DEPGAR]
			Otherwise
				cAuxDepto := " "
			End Case
			
			If ( nPos := aScan( aResDepto , { |x| x[01] == VOI->VOI_SITTPO .and. x[02] == cAuxDepto } ) ) == 0
				If !Empty(cAuxDepto)
					SX5->(DbSetOrder(1))
					SX5->(DbSeek( cFilSX5 + cAuxTabX5 + cAuxDepto ))
				EndIf
				AADD( aResDepto , { VOI->VOI_SITTPO , cAuxDepto , IIF( !Empty(cAuxDepto) , Substr(SX5->X5_DESCRI,1,20) , "SEM DEPARTAMENTO" ) , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0} )
				nPos := Len(aResDepto)
			EndIf
			aResDepto[nPos,04] += aAuxTT[nCont,ATT_QTDPECA]	// Qtde de Pecas
			aResDepto[nPos,05] += aAuxTT[nCont,ATT_TOTPECA]	// Total de Pecas
			aResDepto[nPos,06] += aAuxTT[nCont,ATT_TEMPAD]	// Tempo Padrao 
			aResDepto[nPos,07] += aAuxTT[nCont,ATT_TEMTRA]	// Tempo Trabalhado 
			aResDepto[nPos,08] += aAuxTT[nCont,ATT_TEMCOB]	// Tempo Cobrado
			aResDepto[nPos,09] += aAuxTT[nCont,ATT_TEMVEN]	// Tempo Vendido
			aResDepto[nPos,10] += aAuxTT[nCont,ATT_TOTSRVC]	// Total de Servicos 
			
			// Soma a qtde de OS por Tipo de Tempo  
			If !(aAuxTT[nCont,ATT_TIPTEM] $ cProcTIPTEM)
				aResDepto[nPos,11]++ // Total de Tipo de Tempo 
			EndIf			
			
			// Atualiza para nao calcular duplicado quando o Tipo de Tempo possui varias liberacoes (VOO_LIBVOO)
			cProcTIPTEM += aAuxTT[nCont,ATT_TIPTEM] + "/"
			//
			
		Next nCont
		//		
		
		If MV_PAR03 == 2 
			nLin++
		EndIf
	
		(cAliasVO1)->(dbSkip())
	End  
	(cAliasVO1)->(dbCloseArea())

	
Next nCntFil

// Gera Planilha
If MV_PAR26 == 2
				
	For _ni := 1 to Len(aImpXls)

		// Impressao Excel 
		oExcel:AddRow( STR0124 , STR0064 , ;
					{ 	aImpXls[_ni,1],aImpXls[_ni,2],dtoc(aImpXls[_ni,3]),aImpXls[_ni,4],aImpXls[_ni,5],aImpXls[_ni,6],aImpXls[_ni,7],aImpXls[_ni,8],; 	
		            aImpXls[_ni,9],aImpXls[_ni,10],aImpXls[_ni,11],aImpXls[_ni,12],aImpXls[_ni,13],aImpXls[_ni,14],aImpXls[_ni,15],;
		            aImpXls[_ni,16],aImpXls[_ni,17],aImpXls[_ni,18],aImpXls[_ni,19],aImpXls[_ni,20],aImpXls[_ni,21],aImpXls[_ni,22],aImpXls[_ni,23],;
						aImpXls[_ni,24],aImpXls[_ni,25],aImpXls[_ni,26],aImpXls[_ni,27],aImpXls[_ni,28],aImpXls[_ni,29],aImpXls[_ni,30],aImpXls[_ni,31],;												
 						aImpXls[_ni,32],aImpXls[_ni,33],aImpXls[_ni,34],dtoc(aImpXls[_ni,35]),dtoc(aImpXls[_ni,36]),dtoc(aImpXls[_ni,37]),aImpXls[_ni,38],aImpXls[_ni,39],;
						aImpXls[_ni,40],aImpXls[_ni,41],aImpXls[_ni,42],aImpXls[_ni,43],aImpXls[_ni,44],aImpXls[_ni,45],aImpXls[_ni,46],aImpXls[_ni,47],;
						aImpXls[_ni,48],aImpXls[_ni,49],aImpXls[_ni,50],aImpXls[_ni,51],aImpXls[_ni,52],aImpXls[_ni,53],aImpXls[_ni,54],aImpXls[_ni,55],;
						aImpXls[_ni,56],aImpXls[_ni,57],aImpXls[_ni,58],aImpXls[_ni,59],aImpXls[_ni,60],aImpXls[_ni,61],aImpXls[_ni,62],aImpXls[_ni,63],aImpXls[_ni,64],aImpXls[_ni,65]} )

	Next		 
	

Endif


// Imprime resumo // 
If Len(aResTipTem) > 0

	Cabec1 := ""
	Cabec2 := ""

	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	nLin := 6
	@nLin++,00 PSAY PadC(" " + STR0035 + " ",132,"-") // Resumo 
	@nLin++,57 PSAY PadC(" " + STR0036 + " ",39 ,"-") // Tempo
	@nLin++,00 PSAY STR0037 // "Tipo de Tempo-------------  ------Qtde.    -------Pecas     Padrใo   Trabal.   Cobrado   Vendido  --Servicos   Qtde T.T.    Qtde OS."
	nLin++
	
	aAuxResumo := Array(08)
	aFill(aAuxResumo,0)
	
	aSort( aResTipTem ,,, { |x,y| x[2] + x[1] < y[2] + y[1] } )	
	cProcSITTPO := ""
	For nCont := 1 to Len(aResTipTem)
		If cProcSITTPO <> aResTipTem[nCont,02]
		
			nPos := aScan( aResSitTpo , { |x| x[1] == aResTipTem[nCont,02] } )
			@nLin++,00 PSAY PadR("<< " + X3CBOXDESC("VOI_SITTPO",aResSitTpo[nPos,01]) + " >>",121) + Transform(aResSitTpo[nPos,02],"@E 999,999,999")
			
			cProcSITTPO := aResTipTem[nCont,02]
			
			aAuxResumo[08] += aResSitTpo[nPos,02]
			
		EndIf
		
		If nLin >= 60
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 9
		EndIf
		
		@nLin++,01 PSAY aResTipTem[nCont,01] + " " + ;
						Left(aResTipTem[nCont,03],20) + "  " + ;
						Transform(aResTipTem[nCont,04],"@E 99999999.99") + "    " + ;
						Transform(aResTipTem[nCont,05],"@E 9,999,999.99") + "  " + ;
						Transform(aResTipTem[nCont,06],"@R 999999:99") + " " + ;
						Transform(aResTipTem[nCont,07],"@R 999999:99") + " " + ;
						Transform(aResTipTem[nCont,08],"@R 999999:99") + " " + ;
						Transform(aResTipTem[nCont,09],"@R 999999:99") + "  " + ;
						Transform(aResTipTem[nCont,10],"@E 999,999.99") + " " + ;
						Transform(aResTipTem[nCont,11],"@E 999,999,999")

		aAuxResumo[01] += aResTipTem[nCont,04]	// Qtde de Pecas
		aAuxResumo[02] += aResTipTem[nCont,05]	// Total de Pecas
		aAuxResumo[03] += aResTipTem[nCont,06]	// Tempo Padrao 
		aAuxResumo[04] += aResTipTem[nCont,07]	// Tempo Trabalhado
		aAuxResumo[05] += aResTipTem[nCont,08]	// Tempo Cobrado
		aAuxResumo[06] += aResTipTem[nCont,09]	// Tempo Vendido
		aAuxResumo[07] += aResTipTem[nCont,10]	// Total de Servico

						
	Next nCont
	
	nLin++
	@nLin++,00 PSAY PadR(STR0038,26,".") + "  " + ;
					Transform(aAuxResumo[01],"@E 99999999.99") + "    " + ;
					Transform(aAuxResumo[02],"@E 9,999,999.99") + "  " + ;
					Transform(aAuxResumo[03],"@R 999999:99") + " " + ;
					Transform(aAuxResumo[04],"@R 999999:99") + " " + ;
					Transform(aAuxResumo[05],"@R 999999:99") + " " + ;
					Transform(aAuxResumo[06],"@R 999999:99") + "  " + ;
					Transform(aAuxResumo[07],"@E 999,999.99") + " " + ;
					"            " + ;
					Transform(aAuxResumo[08],"@E 999,999,999")
	nLin++
	@nLin++,00 PSAY PadR(STR0039,26,".") + "  " + Transform( nPassagens ,"@E 999,999,999") // "Qtd.Passagem Chassi"
	
	nLin += 2
	
EndIf
	
If Len(aResDepto) <> 0
	
	aFill(aAuxResumo,0)

	// Resumo por Departamento 
	@nLin++,00 PSAY PadC(" " + STR0040 + " ",120,"-") // DEPARTAMENTO
	@nLin++,57 PSAY PadC(" " + STR0036 + " ",039,"-") // TEMPO
	@nLin++,00 PSAY STR0041 // "Departamento--------------  ------Qtde.    -------Pecas     Padrใo   Trabal.   Cobrado   Vendido  --Servicos    Qtde OS."
	nLin++
	aSort( aResDepto ,,, { |x,y| x[1] + x[2] < y[1] + y[2] } )		
	cProcSITTPO := ""
	For nCont := 1 to Len(aResDepto)
		If cProcSITTPO <> aResDepto[nCont,01]
			@nLin++,00 PSAY "<< " + X3CBOXDESC("VOI_SITTPO",aResDepto[nCont,01]) + " >>"
			cProcSITTPO := aResDepto[nCont,01]
		EndIf
		If nLin >= 60
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 9
		EndIf
		@nLin++,01 PSAY PadR(aResDepto[nCont,02] + " " + aResDepto[nCont,03],25," ") + "  " + ;
						Transform(aResDepto[nCont,04],"@E 99999999.99") + "    " + ;
						Transform(aResDepto[nCont,05],"@E 9,999,999.99") + "  " + ;
						Transform(aResDepto[nCont,06],"@R 999999:99") + " " + ;
						Transform(aResDepto[nCont,07],"@R 999999:99") + " " + ;
						Transform(aResDepto[nCont,08],"@R 999999:99") + " " + ;
						Transform(aResDepto[nCont,09],"@R 999999:99") + "  " + ;
						Transform(aResDepto[nCont,10],"@E 999,999.99") + " " + ;
						Transform(aResDepto[nCont,11],"@E 999,999,999")

		aAuxResumo[01] += aResDepto[nCont,04]	// Qtde de Pecas
		aAuxResumo[02] += aResDepto[nCont,05]	// Total de Pecas
		aAuxResumo[03] += aResDepto[nCont,06]	// Tempo Padrao 
		aAuxResumo[04] += aResDepto[nCont,07]	// Tempo Trabalhado
		aAuxResumo[05] += aResDepto[nCont,08]	// Tempo Cobrado
		aAuxResumo[06] += aResDepto[nCont,09]	// Tempo Vendido
		aAuxResumo[07] += aResDepto[nCont,10]	// Total de Servico
		aAuxResumo[08] += aResDepto[nCont,11]	// Total de OS
	Next nCont
	nLin++
	@nLin++,00 PSAY PadR(STR0038,26,".") + "  " + ;
					Transform(aAuxResumo[01],"@E 99999999.99") + "    " + ;
					Transform(aAuxResumo[02],"@E 9,999,999.99") + "  " + ;
					Transform(aAuxResumo[03],"@R 999999:99") + " " + ;
					Transform(aAuxResumo[04],"@R 999999:99") + " " + ;
					Transform(aAuxResumo[05],"@R 999999:99") + " " + ;
					Transform(aAuxResumo[06],"@R 999999:99") + "  " + ;
					Transform(aAuxResumo[07],"@E 999,999.99") + " " + ;
					Transform(aAuxResumo[08],"@E 999,999,999")
	// 
	
	nLin += 2
EndIf

If Len(aResTipSer) <> 0

	aFill(aAuxResumo,0)
	
	// Resumo por Tipo de Servico 
	@nLin++,00 PSAY PadC(" " + STR0042 + " ",107,"-") // "TIPO DE SERVIวO"
	@nLin++,41 PSAY PadC(" " + STR0036 + " ",039,"-") // "TEMPO"
	@nLin++,00 PSAY STR0043 // "Tip.Ser   Descri็ใo                         Padrใo   Vendido   Trabal.   Cobrado    Valor Servi็o    Qtd.OS"
	nLin++
	aSort( aResTipSer ,,, { |x,y| x[4] + x[1] + x[2] < y[4] + y[1] + y[2] } )
	cProcSITTPO := ""
	For nCont := 1 to Len(aResTipSer)
		If cProcSITTPO <> aResTipSer[nCont,04]
			@nLin++,00 PSAY "<< " + X3CBOXDESC("VOK_TIPHOR",aResTipSer[nCont,04]) + " >>"
			cProcSITTPO := aResTipSer[nCont,04]
		EndIf
		If nLin >= 60
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 9
		EndIf
		@nLin++,01 PSAY PadR(aResTipSer[nCont,01] + " " + aResTipSer[nCont,02] + " " + aResTipSer[nCont,03],38," ") + "  " + ;
						Transform(aResTipSer[nCont,05],"@R 999999:99") + " " + ;
						Transform(aResTipSer[nCont,06],"@R 999999:99") + " " + ;
						Transform(aResTipSer[nCont,07],"@R 999999:99") + " " + ;
						Transform(aResTipSer[nCont,08],"@R 999999:99") + "  " + ;
						Transform(aResTipSer[nCont,09],"@E 9999,999,999.99") + "  " + ;
						Transform(aResTipSer[nCont,10],"@E 9999,999")

		aAuxResumo[01] += aResTipSer[nCont,05]	// Tempo Padrao 
		aAuxResumo[02] += aResTipSer[nCont,06]	// Tempo Trabalhado
		aAuxResumo[03] += aResTipSer[nCont,07]	// Tempo Cobrado
		aAuxResumo[04] += aResTipSer[nCont,08]	// Tempo Vendido
		aAuxResumo[05] += aResTipSer[nCont,09]	// Total de Servico
		aAuxResumo[06] += aResTipSer[nCont,10]	// Total de OS

	Next nCont	
	nLin++
	@nLin++,00 PSAY PadR(STR0038,39,".") + "  " + ;
					Transform(aAuxResumo[01],"@R 999999:99") + " " + ;
					Transform(aAuxResumo[02],"@R 999999:99") + " " + ;
					Transform(aAuxResumo[03],"@R 999999:99") + " " + ;
					Transform(aAuxResumo[04],"@R 999999:99") + "  " + ;
					Transform(aAuxResumo[05],"@E 9999,999,999.99") + "  " + ;
					Transform(aAuxResumo[06],"@E 9999,999")	
EndIf 
//

cFilAnt := cFilBkp
	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Finaliza a execucao do relatorio...                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SET DEVICE TO SCREEN

// ------------- //
// Gera Planilha //
// ------------- //
If MV_PAR26 == 2

	If MV_PAR03 == 3
		cNomeArq := Alltrim(mv_par27)+"OFIOR450.xls"   


		oExcel:Activate()

		oExcel:GetXMLFile(cNomeArq)
		oExcel:DeActivate()
	
		MsgInfo( STR0044  + CHR(13)+CHR(10)+CHR(13)+CHR(10) + cNomeArq , STR0045 )	// "Planilha gerada com sucesso!" # "Aten็ใo"
	Else 
		MsgInfo(STR0126)
	Endif

EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If aReturn[5] == 1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(cNomeRel)
Endif

MS_FLUSH()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณ OR450APPEND บAutor  ณ Takahashi         บ Data ณ  27/12/12 บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณ Adiciona uma linha na tabela utilizada na ger. de planilha บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ nPosTT - Posicao da matriz de Tipo de Tempo                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออฯอออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Oficina                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function OR450APPEND(nPosTT)

	if MV_PAR28 == 2 
		cSeqInc :=			(cAliasVO1)->( VST_SEQINC )
		cGruInc :=			(cAliasVO1)->( VST_GRUINC )
		cCodInc :=			(cAliasVO1)->( VST_CODINC )
		cDesInc :=			(cAliasVO1)->( VST_DESINC )
	ELSE
		cSeqInc := " "
		cGruInc := " "
		cCodInc := " "
		cDesInc := " "	
	
	ENDIF

AADD( aImpXls , {	(cAliasVO1)->VO1_FILIAL,; 			  // 01
						(cAliasVO1)->( VO1_NUMOSV ),;      // 02
						StoD( (cAliasVO1)->VO1_DATABE ),;  // 03  
						transform((cAliasVO1)->VO1_HORABE,"@E 999:99"),;          // 04
						(cAliasVO1)->VO1_FUNABE,;          // 05
						(cAliasVO1)->VO1_KILOME,;          // 06
						(cAliasVO1)->VO1_PROVEI,;          // 07
						(cAliasVO1)->VO1_LOJPRO,;          // 08
						(cAliasVO1)->A1_NOME,;             // 09
						(cAliasVO1)->( VO1_NUMORC ),;        // 10
						(cAliasVO1)->A1_END,;              // 11
						(cAliasVO1)->CIDADE,;              // 12
						(cAliasVO1)->UF,;                  // 13
						(cAliasVO1)->A1_TEL,;              // 14
						(cAliasVO1)->VV1_CODMAR,;         // 15
						Left( Alltrim((cAliasVO1)->VV1_MODVEI) + " - " + Alltrim((cAliasVO1)->VV2_DESMOD),30),; // 16
						Transform((cAliasVO1)->VV1_FABMOD ,"@R 9999/9999"),;
						(cAliasVO1)->( VVC_DESCRI ),;   // 18
						(cAliasVO1)->( VV1_CHAINT ),;   // 19
						(cAliasVO1)->( VV1_CHASSI ),;   // 20
						Transform((cAliasVO1)->( VV1_PLAVEI ),x3Picture("VV1_PLAVEI")),;  // 21
						(cAliasVO1)->( VV1_CODFRO ),; //22
						cSeqInc,;	//23
						cGruInc,; //24
						cCodInc,; //25  
						cDesInc,; //26                                  
						"","","","","","","","",ctod("  /  /  "),ctod("  /  /  "),ctod("  /  /  "),"","",0,0,;
						0,0,"","","","","",0,"","",0,0,"","","","","","",0,0,0,0,"",0} )        				
		


nPosicao := Len(aImpXls)

If nPosTT <> 0
	aImpXls[nPosicao,27] := aAuxTT[nPosTT,ATT_TIPTEM]
	aImpXls[nPosicao,28] := aAuxTT[nPosTT,ATT_LIBVOO]
	aImpXls[nPosicao,29] := aAuxTT[nPosTT,ATT_CLIENTE]
	aImpXls[nPosicao,30] := aAuxTT[nPosTT,ATT_LOJA]
	aImpXls[nPosicao,31] := aAuxTT[nPosTT,ATT_NOME]
	aImpXls[nPosicao,32] := aAuxTT[nPosTT,ATT_DEPGAR]
	aImpXls[nPosicao,33] := aAuxTT[nPosTT,ATT_DEPINT]
	aImpXls[nPosicao,34] := aAuxTT[nPosTT,ATT_PRODUTIVO]
	aImpXls[nPosicao,35] := aAuxTT[nPosTT,ATT_DATLIB]
	aImpXls[nPosicao,36] := aAuxTT[nPosTT,ATT_DATFEC]
	aImpXls[nPosicao,37] := aAuxTT[nPosTT,ATT_DATCAN]
	aImpXls[nPosicao,38] := aAuxTT[nPosTT,ATT_NUMNFI]
	aImpXls[nPosicao,39] := aAuxTT[nPosTT,ATT_TOTPECA]
	aImpXls[nPosicao,40] := transform(aAuxTT[nPosTT,ATT_TEMPAD],"@E 99999:99")
	aImpXls[nPosicao,41] := transform(aAuxTT[nPosTT,ATT_TEMTRA],"@E 99999:99")
	aImpXls[nPosicao,42] := transform(aAuxTT[nPosTT,ATT_TEMCOB],"@E 99999:99")
	aImpXls[nPosicao,43] := transform(aAuxTT[nPosTT,ATT_TEMVEN],"@E 99999:99")
	aImpXls[nPosicao,44] := aAuxTT[nPosTT,ATT_TOTSRVC]//40
EndIf

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณ OR450FDATA บAutor  ณ Takahashi          บ Data ณ  27/12/12 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณ Formata data para impressใo do relatorio                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ dData - Data a ser formatada                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออฯอออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Oficina                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function OR450FDATA( dData )

Local cRetorno := ""

If Empty(dData)
	cRetorno := "  /  /  "
Else
	cRetorno := StrZero(Day(dData),2) + "/" + StrZero(Month(dData),2) + "/" + Right(Str(Year(dData),4),2)
EndIf

Return cRetorno
