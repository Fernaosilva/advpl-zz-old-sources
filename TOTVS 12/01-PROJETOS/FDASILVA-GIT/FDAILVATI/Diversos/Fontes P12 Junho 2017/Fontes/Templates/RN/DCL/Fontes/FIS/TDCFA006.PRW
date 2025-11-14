#include "rwmake.ch"
//#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ TDCFA006 ºAutor  ³Petronilho C. Jr.   º Data ³  14/04/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Geração arquivo SCANC - Sistema de Captação e Auditoria    º±±
±±º          ³ dos Anexos de Combustiveis.                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function TDCFA006()

Local cDesc1	:= "Este programa tem como objetivo Gerar arquivo SCANC conforme legislacao para empresas que comercializam produtos derivados de petroleo"
Local I:=0, J:=0
Private titulo	:= "SCANC Versão 1.77"
Private lEnd       := .F.
Private limite     := 132
Private tamanho    := "M"
Private nomeprog   := "TDCFA006"
Private nTipo      := 15
Private aReturn    := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
Private nLastKey   := 0
Private cPerg      := PadR("TDCFA6",Len(SX1->X1_GRUPO))
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private nPag       := 1
Private nLin       := 80
Private wnrel      := "TDCFA006"
Private cString    := "SCA"
Private _cNomArq   :=''
PRIVATE xBuffer,nLidos := 0
Private _cR70COD:=cDest:=cDir:=""
Private xDir:=""
Private nReg10:=nReg20:=nReg40:=nReg60:=nReg62:=nReg70:=nReg80:=nReg90:=0
Private _cCNPJ 	:= SM0->M0_CGC
Private _cINSCE	:= SM0->M0_INSC
Private _cUFSBS	:= SM0->M0_ESTCOB
Private _dDataGNRE:= _dDataVenc:=Ctod("  /  /  ")
Private _cUFFav	:=Space(02)
Private _cBanco	:= Space(Len(SA6->A6_COD))
Private _cAgencia := Space(Len(SA6->A6_AGENCIA))
Private _cConta	:=Space(Len(SA6->A6_NUMCON))
Private _nValorGNRE:= 0
Private _lGanho  := .t. 
Private _c80MesAno 	:= Space(06)
aRegs		:= {}

aAdd(aRegs,{cPerg,"01","Mes             ?","","","mv_ch1","C",02,0,0,"G","Pertence('01/02/03/04/05/06/07/08/09/10/11/12')","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"02","Ano             ?","","","mv_ch2","C",04,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"03","Arquivo Saida   ?","","","mv_ch3","C",15,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"04","Local Destino   ?","","","mv_ch4","C",15,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"05","Cod.Gasolina A  ?","","","mv_ch5","C",15,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SB1","",""})
aAdd(aRegs,{cPerg,"06","G.Prod.s/Estoq. ?","","","mv_ch6","C",15,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"07","Nao gera Scanc  ?","","","mv_ch7","C",15,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","","",""})

cDest	 := AllTrim(MV_PAR03)
xDir     := AllTrim(MV_PAR04)

For i:=1 to Len(aRegs)
	If ! SX1->(dbSeek(cPerg+aRegs[i,2]))
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next

If Pergunte("TDCFA6",.T.)
	Processa({||aTDCFA6Proces()})
	//	GNREDigBco()
	dbCloseAll()
	OpenFile(SubStr(cNumEmp,1,2))
Endif

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ aTDCFA006ProcesºAutor  ³Petronilho Jr º Data ³  14/04/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Geração arquivo SCANC - Sistema de Captação e Auditoria    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function aTDCFA6Proces()

//Definicao das variaveis
Local _aLT10 := {}   	// Identificação do Estabelecimento Informante.
Local _aLT20 := {}  	// Fornecedor/Cliente.
Local _aLT40 := {}		// Nota Fiscal.
Local _aLT60 := {}		// Estoque.
Local _aLT62 := {}		// Estoque por Fornecedor.
Local _aLT70 := {}		// Variação de Estoque.
Local _aLT80 := {}		// GNRE.
Local _aLT90 := {}		// Registro de Totais do Arquivo, destinado a fornecer dados 

Local cArq010   := ""
Local cArq020   := ""
Local cArq040   := ""
Local cArq060   := ""
Local cArq062   := ""
Local cArq070   := ""
Local cArq080   := ""
Local cArq090   := ""
Local aStru010  := {}
Local aStru020  := {}
Local aStru040  := {}
Local aStru060  := {}
Local aStru062  := {}
Local aStru070  := {}
Local aStru080  := {}
Local aStru090  := {}                          

Local nItem 	:= 1
Local nScan		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao os arquivos de trabalho                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 010 - Identificação do Estabelecimento Informante.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aStru010,{"A10_TIPO"	,"C",002,0})
AADD(aStru010,{"A10_CNPJ"	,"C",014,0})
AADD(aStru010,{"A10_IE"		,"C",014,0})
AADD(aStru010,{"A10_UF"		,"C",002,0})
AADD(aStru010,{"A10_NOME  "	,"C",060,0})
AADD(aStru010,{"A10_UFIES"	,"C",002,0})
AADD(aStru010,{"A10_IES  "	,"C",014,0})
    
cArq010	:=	CriaTrab(aStru010)
dbUseArea(.T.,__LocalDriver,cArq010,"R10")
IndRegua("R10",cArq010,"A10_CNPJ+A10_UFIES")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 020 - Fornecedor/Cliente.                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aStru020,{"A20_TIPO"	,"C",002,0})
AADD(aStru020,{"A20_CNPJ"	,"C",014,0})
AADD(aStru020,{"A20_IE"		,"C",014,0})
AADD(aStru020,{"A20_IEST"	,"C",014,0})
AADD(aStru020,{"A20_NOME  "	,"C",060,0})
AADD(aStru020,{"A20_ENDE"	,"C",060,0})
AADD(aStru020,{"A20_BAIRRO"	,"C",030,0})
AADD(aStru020,{"A20_MUNI"	,"C",035,0})
AADD(aStru020,{"A20_UF"		,"C",002,0})
AADD(aStru020,{"A20_CEP"	,"C",008,0})
AADD(aStru020,{"A20_EMAIL"	,"C",060,0})
AADD(aStru020,{"A20_CATEG "	,"C",003,0})

cArq020	:=	CriaTrab(aStru020)
dbUseArea(.T.,__LocalDriver,cArq020,"R20")
IndRegua("R20",cArq020,"A20_CNPJ")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 040 - Nota Fiscal.	                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aStru040,{"A40_TIPO"	,"C",002,0})
AADD(aStru040,{"A40_MESANO"	,"C",006,0})
AADD(aStru040,{"A40_CNPJ"	,"C",014,0})
AADD(aStru040,{"A40_IE"		,"C",014,0})
AADD(aStru040,{"A40_UF"		,"C",002,0})
AADD(aStru040,{"A40_DEMREC"	,"D",008,0})
AADD(aStru040,{"A40_MODELO"	,"C",002,0})  //Verificar se é Caracter ou Numerico
AADD(aStru040,{"A40_SERIE "	,"C",003,0})
AADD(aStru040,{"A40_NUMERO"	,"C",009,0})
AADD(aStru040,{"A40_CFOP"	,"C",004,0})
AADD(aStru040,{"A40_FRETE"	,"C",001,0})
AADD(aStru040,{"A40_CNPJT"	,"C",014,0})
AADD(aStru040,{"A40_UFT "	,"C",002,0})
AADD(aStru040,{"A40_PLACA1"	,"C",007,0})
AADD(aStru040,{"A40_PLACA2"	,"C",007,0})
AADD(aStru040,{"A40_PLACA3"	,"C",007,0})
AADD(aStru040,{"A40_PROD"	,"C",005,0})
AADD(aStru040,{"A40_ITEM"	,"C",004,0})
AADD(aStru040,{"A40_QUANT"	,"N",013,3})
AADD(aStru040,{"A40_VLTOT"	,"N",013,3})
AADD(aStru040,{"A40_QTDGA"	,"N",013,3})
AADD(aStru040,{"A40_VLBCST"	,"C",001,0})
AADD(aStru040,{"A40_VLBC"	,"N",013,3})
AADD(aStru040,{"A40_VLICMS"	,"N",013,3})

cArq040	:=	CriaTrab(aStru040)
dbUseArea(.T.,__LocalDriver,cArq040,"R40")
IndRegua("R40",cArq040,"A40_CNPJ+A40_SERIE+A40_NUMERO+A40_PROD")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 060 - Estoque.				                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aStru060,{"A60_TIPO"	,"C",002,0})
AADD(aStru060,{"A60_SEF "	,"C",003,0})
AADD(aStru060,{"A60_DATA"	,"D",008,0})
AADD(aStru060,{"A60_QTD"	,"N",013,3})
AADD(aStru060,{"A60_VLBCST"	,"N",013,3})
AADD(aStru060,{"A60_QTDTRF"	,"N",013,3})

cArq060	:=	CriaTrab(aStru060)
dbUseArea(.T.,__LocalDriver,cArq060,"R60")
IndRegua("R60",cArq060,"A60_SEF")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 062 - Estoque por Fornecedor.	                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aStru062,{"A62_TIPO"	,"C",002,0})
AADD(aStru062,{"A62_PROD "	,"C",003,0})
AADD(aStru062,{"A62_DATA"	,"D",008,0})
AADD(aStru062,{"A62_QTD"	,"N",013,3})
AADD(aStru062,{"A62_TPICMS"	,"N",001,0})
AADD(aStru062,{"A62_CNPJF"	,"C",014,0})
AADD(aStru062,{"A62_UF"		,"C",002,0})
AADD(aStru062,{"A62_IEF"	,"C",014,3})

cArq062	:=	CriaTrab(aStru062)
dbUseArea(.T.,__LocalDriver,cArq062,"R62")
IndRegua("R62",cArq062,"A62_CNPJF+A62_PROD")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 070 - Variação do Estoque.		                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aStru070,{"A70_TIPO"	,"C",002,0})
AADD(aStru070,{"A70_PROD "	,"C",003,0})
AADD(aStru070,{"A70_QTD"	,"N",013,3})
AADD(aStru070,{"A70_ANOMES"	,"C",006,0})
AADD(aStru070,{"A70_TPPEGA"	,"C",001,0})

cArq070	:=	CriaTrab(aStru070)
dbUseArea(.T.,__LocalDriver,cArq070,"R70")
IndRegua("R70",cArq070,"A70_PROD")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 080 - GNRE - Guia Nacional de Recolhimentos de Tributos Estad. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aStru080,{"A80_TIPO"	,"C",002,0})
AADD(aStru080,{"A80_CNPJ "	,"C",014,0})
AADD(aStru080,{"A80_IE "	,"C",014,0})
AADD(aStru080,{"A80_DTGNRE"	,"D",008,0})
AADD(aStru080,{"A80_UFS"	,"C",002,0})
AADD(aStru080,{"A80_UFF"	,"C",002,0})
AADD(aStru080,{"A80_BANCO"	,"C",005,0})
AADD(aStru080,{"A80_AGENC"	,"C",007,0})
AADD(aStru080,{"A80_NUMERO"	,"C",015,0})
AADD(aStru080,{"A80_VLGNRE"	,"N",013,2})
AADD(aStru080,{"A80_DTVENC"	,"D",008,0})
AADD(aStru080,{"A80_MESANO"	,"C",006,0})

cArq080	:=	CriaTrab(aStru080)
dbUseArea(.T.,__LocalDriver,cArq080,"R80")
IndRegua("R80",cArq080,"A80_TIPO")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 090 - Totalizador de Registros.	                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aStru090,{"A90_TIPO"	,"C",002,0})
AADD(aStru090,{"A90_CNPJ "	,"C",014,0})
AADD(aStru090,{"A90_TPTT"	,"C",002,0})
AADD(aStru090,{"A90_VLTT"	,"N",013,3})

cArq090	:=	CriaTrab(aStru090)
dbUseArea(.T.,__LocalDriver,cArq090,"R90")
IndRegua("R90",cArq090,"A90_CNPJ")

DGNRE()
// indicando a quantidade de registro
LDZ->(dbSetOrder(1))
LDI->(dbSetOrder(1))
_nReg := LDZ->(LastRec())+LDI->(LastRec())

ProcRegua(_nReg)

// Tipo 10 - Identificação do Estabelecimento Informante.
dbSelectArea("R10")
If R10->(!dbSeek(SM0->M0_CGC))
	RecLock("R10",.T.)
	A10_TIPO	:= '10'
	A10_CNPJ	:= SM0->M0_CGC
	A10_IE		:= STRTRAN(STRTRAN(SM0->M0_INSC,".",""),"-","")
	A10_UF		:= SM0->M0_ESTCOB
	A10_NOME  	:= SM0->M0_NOMECOM
	A10_UFIES	:= Space(02)
	A10_IES  	:= Space(07)
	MsUnlock()
Endif
LX5->(dbSetOrder(1))
If LX5->(dbSeek(xFilial("LX5")+"04")) // Tabela contendo UF que tenha IE Substituta
	Do while LX5->(!eof() .and. lX5->lX5_TABELA="04")
		IncProc("Identificacao Estabelecimento")
		IF Substr(lX5->lX5_CHAVE,1,2)==cFilAnt
			dbSelectArea("R10")
			If R10->(dbSeek(SM0->M0_CGC))
				RecLock("R10",.T.)
				A10_TIPO	:= '10'
				A10_CNPJ	:= SM0->M0_CGC
				A10_IE		:= STRTRAN(STRTRAN(SM0->M0_INSC,".",""),"-","")
				A10_UF		:= SM0->M0_ESTCOB
				A10_NOME  	:= SM0->M0_NOMECOM
				A10_UFIES	:= Substr(lX5->lx5_CHAVE,3,2)
				A10_IES  	:= StrTran(StrTran(Substr(lX5->lX5_DESCRI,1,14),".",""),"-","")
				MsUnlock()
			Endif
		Endif
		lX5->(dbSkip())
	Enddo
Endif

_cPeriodo:=Alltrim(mv_par02)+Alltrim(mv_par01)
//Buscando o saldo inicial do mes corrente (saldo final do mes anterioR
LDZ->(dbSeek(xFilial("LDZ")+_cPeriodo))
Do while LDZ->(!eof() .and. LDZ_FILIAL=xFilial("LDZ") .and. LDZ_ANOMES=_cPeriodo)
	IncProc("Informacoes Sinteticas")
	If LDZ->LDZ_CNPJ <> 'MEDIA BASE-ST' .AND. !(LDZ->LDZ_CODSEF)$MV_PAR06
		// Tipo 60 - Estoque.
		//Calculo o ultimo dia do mes
		_cDataEstoque:=UltimoDia(ctod("01/"+substr(LDZ->LDZ_ANOMES,05,2)+"/"+substr(LDZ->LDZ_ANOMES,01,4)))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Registro 060 - Estoque.				                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("R60")
		If R60->(!dbSeek(LDZ->LDZ_CODSEF))
			RecLock("R60",.T.)
			A60_TIPO	:= '60'
			A60_SEF		:= LDZ->LDZ_CODSEF
			A60_DATA	:= _cDataEstoque
			A60_QTD		:= LDZ->LDZ_QTDEFI
			A60_VLBCST	:= LDZ->LDZ_BSTFIM
			A60_QTDTRF	:= 0	
			MsUnlock()
		Else
			RecLock("R60",.F.)
			A60_QTD		:= R60->A60_QTD 	+ LDZ->LDZ_QTDEFI
			A60_VLBCST	:= R60->A60_VLBCST 	+ LDZ->LDZ_BSTFIM
			MsUnlock()
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Registro 062 - Estoque por Fornecedor.	                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("R62")
		If R62->(!dbSeek(LDZ->LDZ_CNPJ+LDZ->LDZ_CODSEF))
			RecLock("R62",.T.)
			A62_TIPO	:= '62'
			A62_PROD	:= LDZ->LDZ_CODSEF 	// Codigo do Produto.
			A62_DATA	:= _cDataEstoque	// Data do Estoque (ultimo dia do mes).
			A62_QTD		:= LDZ->LDZ_QTDEFI	// Quantidade.
			A62_TPICMS	:= IIF(LDZ->LDZ_BSTFIM>0,1,0)		// Tipo ICMS 1 - Com Retenção 0 - Sem Retenção.
			A62_CNPJF 	:= LDZ->LDZ_CNPJ	// CNPJ - Fornecedor da Mercadoria.
			A62_UF 		:= IIF(Empty(LDZ->LDZ_UF),Posicione("SA2",3,xFilial("SA2")+LDZ->LDZ_CNPJ,"A2_EST"),LDZ->LDZ_UF)		// Unidade da Federação do Fornecedor Mercadoria.
			if empty(A62_UF)
				A62_UF   := Posicione("SA1",3,xFilial("SA1")+LDZ->LDZ_CNPJ,"A1_EST")
			endif
			_cIEF 		:= IIF(Empty(LDZ->LDZ_IEF),Posicione("SA2",3,xFilial("SA2")+LDZ->LDZ_CNPJ,"A2_INSCR"),LDZ->LDZ_IEF)	// Inscrição Estadual do Fornecedor Mercadoria.
			if empty(_cIEF)
				_cIEF    := Posicione("SA1",3,xFilial("SA1")+LDZ->LDZ_CNPJ,"A1_INSCR")
			endif
			A62_IEF		:= STRTRAN(STRTRAN(_cIEF,".",""),"-","")
			MsUnlock()
		Else
			RecLock("R62",.F.)
			A62_QTD		:= A62_QTD + LDZ->LDZ_QTDEFI	// Quantidade.
			MsUnlock()
		endif
	Endif
	dbSelectArea("LDZ")
	LDZ->(dbSkip())
Enddo

//Concluindo a montagem do quadro 1, montando o quadro 3 e 4 com base na movimentacao do mes corrente.
LDI->(dbSeek(xFilial("LDI")+_cPeriodo))

Do while LDI->(!eof() .and. LDI_FILIAL=xFilial("LDI") .and. LDI_ANOMES=_cPeriodo)
	IncProc("Informacoes Analiticas")
	if LDI->LDI_QTDE = 0
		LDI->(dbSkip())
		loop
	endif
	
	SB1->(dbSeek(xFilial("SB1")+LDI->LDI_COD))
	If SB1->B1_X_CT $ MV_PAR07  //nao controla Aditivo
 		LDI->(dbSkip())
		Loop                       // nao controla Alcool Anidro nas Devoluções de Entrada  
 	Elseif SB1->B1_X_CT $ MV_PAR06 .and. LDI->LDI_TPMOV =="1" .and. LDI->LDI_TPDORI == "C" 
		LDI->(dbSkip())
		Loop
	Endif
	
	_cMesAno:= Substr(LDI->LDI_ANOMES,5,2)+Substr(LDI->LDI_ANOMES,1,4)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registro 040 - Nota Fiscal.	                                           ³
	//³    T.MOV. 1 - NF Entrada.                                   		   ³
	//³           2 - NF Saida.                                     		   ³
	//³           3 - Mov.Interna Ganho                             		   ³
	//³           4 - Mov.Interno Perda                             		   ³
	//³           9 - NF Entrada                                    		   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If LDI->LDI_TPMOV $ '12'
		_aCad := {}
		If Empty(LDI->LDI_NOME)
			if LDI->LDI_TPDEST = 'F'  //pode indicar (F)ornecedor ou (C)liente
				_aCad := GetAdvFVal("SA2",{"A2_INSCR","A2_INSCR","A2_NOME","A2_END","A2_BAIRRO","A2_MUN","A2_EST","A2_CEP","A2_EMAIL","A2_X_CT"},xFilial("SA2")+LDI->LDI_CNPJ,3)
				//_aCad[02]:=Posicione("SZD",1,xFilial("SZD")+LDI->LDI_CNPJ+SM0->M0_ESTCOB,"ZD_UF") //aqui
				_aCad[2] := ""
			elseif LDI->LDI_TPDEST = 'C'
				_aCad := GetAdvFVal("SA1",{"A1_INSCR","A1_INSCR","A1_NOME","A1_END","A1_BAIRRO","A1_MUN","A1_EST","A1_CEP","A1_EMAIL","A1_X_CT2"},xFilial("SA1")+LDI->LDI_CNPJ,3) //aqui
				//_aCad[02]:=Posicione("SZD",1,xFilial("SZD")+LDI->LDI_CNPJ+SM0->M0_ESTCOB,"ZD_UF") //aqui
				_aCad[2] := ""
			else
				_aCad:={LDI->LDI_INSCR,LDI->LDI_IEST,LDI->LDI_NOME,LDI->LDI_END,LDI->LDI_BAIRRO,LDI->LDI_MUNI,LDI->LDI_EST,LDI->LDI_CEP,LDI->LDI_EMAIL,LDI->LDI_CATEG}
			endif
		Else
			_aCad:={LDI->LDI_INSCR,LDI->LDI_IEST,LDI->LDI_NOME,LDI->LDI_END,LDI->LDI_BAIRRO,LDI->LDI_MUNI,LDI->LDI_EST,LDI->LDI_CEP,LDI->LDI_EMAIL,LDI->LDI_CATEG}
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Registro 020 - Fornecedor/Cliente.                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 		dbSelectArea("R20")
		If R20->(!dbSeek(LDI->LDI_CNPJ))
			RecLock("R20",.T.)
			A20_TIPO	:= '20'
			A20_CNPJ	:= LDI->LDI_CNPJ
			A20_IE		:= STRTRAN(STRTRAN(_aCad[01],".",""),"-","")
			A20_IEST	:= _aCad[02]
			A20_NOME  	:= _aCad[03]
			A20_ENDE	:= _aCad[04]
			A20_BAIRRO	:= _aCad[05]
			A20_MUNI	:= _aCad[06]
			A20_UF		:= _aCad[07]
			A20_CEP		:= _aCad[08]
			A20_EMAIL	:= _aCad[09]
			A20_CATEG 	:= _aCad[10]
			MsUnlock()
		Endif
		
		dbSelectArea("R40")
		If R40->(!dbSeek(LDI->LDI_CNPJ+LDI->LDI_SERIE+RetNf(LDI->LDI_DOC,9,"N")+LDI->LDI_CODDCP))
			
			RecLock("R40",.T.)
			A40_TIPO	:= '40'
			A40_MESANO 	:= _cMesAno
			A40_CNPJ	:= LDI->LDI_CNPJ
			A40_IE		:= STRTRAN(STRTRAN(_aCad[01],".",""),"-","")
			A40_UF 		:= _aCad[07]
			A40_DEMREC 	:= LDI->LDI_EMISSA
			A40_MODELO	:= AModNot(LDI->LDI_ESPECIE)
			A40_SERIE 	:= LDI->LDI_SERIE
			A40_NUMERO	:= RetNf(LDI->LDI_DOC,9,"N")
			A40_CFOP	:= LDI->LDI_CFOP
			A40_FRETE	:= LDI->LDI_FRETE
			A40_CNPJT	:= LDI->LDI_CNPJTP
			A40_UFT 	:= LDI->LDI_UFTP
			A40_PLACA1	:= LDI->LDI_PLACA
			A40_PLACA2	:= ""
			A40_PLACA3	:= ""
			A40_PROD	:= LDI->LDI_CODDCP
			A40_ITEM	:= LDI->LDI_ITEM
 			A40_QUANT	:= IIF(LDI->LDI_TPDORI=="C",LDI->LDI_QTDEOR,LDI->LDI_QTDE)
			A40_VLTOT	:= LDI->LDI_QTDE * LDI->LDI_VLUNIT 
			A40_QTDGA	:= IIF(Alltrim(LDI->LDI_COD)$MV_PAR05,IIF(LDI->LDI_TPMOV=="1",A40_QTDGA+LDI->LDI_QTDE,A40_QTDGA+LDI->LDI_QTDGA),A40_QTDGA)
			A40_VLBCST	:= LDI->LDI_VLBCST
			A40_VLBC	:= LDI->LDI_BASEST
			A40_VLICMS	:= LDI->LDI_VICMST + LDI->LDI_VICMPP
			MsUnlock()
		Else
			RecLock("R40",.F.)
			A40_QUANT	+= IIF(LDI->LDI_TPDORI=="C",LDI->LDI_QTDEOR,LDI->LDI_QTDE)
			A40_VLTOT	+= (LDI->LDI_QTDE * LDI->LDI_VLUNIT)
			A40_QTDGA	:= IIF(Alltrim(LDI->LDI_COD)$MV_PAR05,IIF(LDI->LDI_TPMOV=="1",A40_QTDGA+LDI->LDI_QTDE,A40_QTDGA+LDI->LDI_QTDGA),A40_QTDGA)
			A40_VLBCST	:= LDI->LDI_VLBCST
			
			If A40_ITEM==LDI->LDI_ITEM
				A40_VLBC	:= LDI->LDI_BASEST
				A40_VLICMS	:= (LDI->LDI_VICMST + LDI->LDI_VICMPP)
			Else
				A40_VLBC	+= LDI->LDI_BASEST
				A40_VLICMS	+= (LDI->LDI_VICMST + LDI->LDI_VICMPP)			
			Endif
			
			MsUnlock()
		Endif
		
	ElseIf LDI->LDI_TPMOV $ '34'  //3 - Perda e 4 - Ganho
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Registro 070 - Variação do Estoque.		                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IndRegua("R70",cArq070,"A70_PROD")
		
		_cR70COD :=Posicione("SB1",1,xFilial("SB1")+LDI->LDI_COD,"B1_X_CT")
		dbSelectArea("R70")
		If R70->(!dbSeek(_cR70COD))
			RecLock("R70",.T.)
			A70_TIPO	:= '70'
			A70_PROD 	:= _cR70COD
			A70_QTD		:= LDI->LDI_QTDE
			A70_ANOMES	:= _cMesAno
			A70_TPPEGA	:= IIF(LDI->LDI_TPMOV=="3","G","P")
			MsUnlock()
            _lGanho     := IIF(LDI->LDI_TPMOV=="3",.t.,.f.)
		Else
			RecLock("R70",.F.)
			if _lGanho 	//ganho 
				A70_QTD		:= IIF(LDI->LDI_TPMOV=="3", A70_QTD + LDI->LDI_QTDE, A70_QTD - LDI->LDI_QTDE) 
				A70_TPPEGA  := IIF(A70_QTD < 0,"P","G")
			else  		//perda 
				A70_QTD		:= IIF(LDI->LDI_TPMOV=="3", A70_QTD - LDI->LDI_QTDE, A70_QTD + LDI->LDI_QTDE) 
				A70_TPPEGA  := IIF(A70_QTD < 0,"G","P")
	        endif    
			A70_QTD     := IIF(A70_QTD < 0,A70_QTD * (-1),A70_QTD)  
			MsUnlock()
		Endif
	Endif
	
	dbSelectArea("LDI")
	LDI->(dbSkip())
	
Enddo

// Tipo 90 - Identificação do Estabelecimento Informante.
dbSelectArea("R90")
If R90->(!dbSeek(SM0->M0_CGC))
	RecLock("R90",.T.)
	A90_TIPO	:= '90'
	A90_CNPJ	:= SM0->M0_CGC
	A90_TPTT	:= '0'
	A90_VLTT	:= 0
	MsUnlock()
Endif
cDest := MV_PAR03

Processa({||ProcTDCFA6(cDest,cDir)})

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,,"","",.F.,,.F.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|lEnd|RunTDCFA6(@lEnd,wnrel,cString,Tamanho)},titulo)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ RunTDCFA6	  ºAutor  ³Petronilho Jr º Data ³  14/04/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Geração arquivo SCANC - Sistema de Captação e Auditoria    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RunTDCFA6(lEnd,wnRel,cString,Tamanho)

Local nLin    := 0
Local nTotReg := 0
//Local cTipo   := ""
cabec1	:=	''
cabec2	:=	''
cabec3	:=	''
m_pag	:=	1

cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)

nLin	:=	Prow()+1
@ nLin,00 PSAY Replic("*",80)
nLin	+=2
@ ++nLin,15 PSAY "C.G.C.(MF)........: "+Transform(SM0->M0_CGC,"@R 99.999.999/9999-99")
@ ++nLin,15 PSAY "Inscricao Estadual: "+SM0->M0_INSC
@ ++nLin,15 PSAY "Razao Social......: "+SM0->M0_NOMECOM
@ ++nLin,15 PSAY "Endereco..........: "+SM0->M0_ENDENT
@ ++nLin,15 PSAY "                    "+SM0->M0_CIDENT+" - "+SM0->M0_ESTENT+" - CEP: "+Transform(SM0->M0_CEPENT,"@R 99999-999")
nLin	+=4
@ ++nLin,15 PSAY "Periodo abrangido.: "+mv_par01+" de "+mv_par02
nLin++
@ ++nLin,15 PSAY "Tipo 10...........: "+Str(nReg10,8)  +" Registro"
@ ++nLin,15 PSAY "Tipo 20...........: "+Str(nReg20,8)	   +" Registro"
@ ++nLin,15 PSAY "Tipo 40...........: "+Str(nReg40,8)	   +" Registro"
@ ++nLin,15 PSAY "Tipo 60...........: "+Str(nReg60,8)	   +" Registro"
@ ++nLin,15 PSAY "Tipo 62...........: "+Str(nReg62,8)	   +" Registro"
@ ++nLin,15 PSAY "Tipo 70...........: "+Str(nReg70,8)	   +" Registro"
@ ++nLin,15 PSAY "Tipo 80...........: "+Str(nReg80,8)	   +" Registro"
@ ++nLin,15 PSAY "Tipo 90...........: "+Str(nReg90,8)	   +" Registro"

nLin++

nTotReg	:=	nReg10+nReg20+nReg40+nReg60+nReg62+nReg70+nReg80+nReg90

@ ++nLin,15 PSAY "Total de registros (99): "+Str(nTotReg,8)+" Registros"
nLin++

If nTotReg>0
	Roda(cbcont,cbtxt,tamanho)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao da apuração...                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Set Device to Screen

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ TDCFA6Obs   ³ Autor ³Petronilho Correa Jr³ Data ³ 19/04/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Entrada de observacoes e vencimento do pagamento do imposto³±±
±±³          ³ apurado                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TDCFA006.PRW                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static FUNCTION TDCFA6Obs()
Local X:=0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 080 - GNRE - Guia Nacional de Recolhimentos de Tributos Estad. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aCols)<>0
	For x:= 1 to Len(aCols)
		If !Empty(aCols[x][1])
			dbSelectArea("R80")
			If R80->(!dbSeek('80'))
				RecLock("R80",.T.)
				A80_TIPO	:= '80'
				A80_CNPJ	:= aCols[x][1]
				A80_IE 		:= StrTran(aCols[x][2],".-/","")
				A80_DTGNRE	:= aCols[x][3]
				A80_UFS		:= aCols[x][4]
				A80_UFF		:= aCols[x][5]
				A80_BANCO	:= aCols[x][6]
				A80_AGENC	:= aCols[x][7]
				A80_NUMERO	:= aCols[x][8]
				A80_VLGNRE	:= aCols[x][9]
				A80_DTVENC	:= aCols[x][10]
				A80_MESANO	:= aCols[x][11]
				MsUnlock()
			Endif
		Endif
	Next
Endif
RETURN(.T.)


/*				RecLock("R80",.T.)
A80_TIPO	:= '80'
A80_CNPJ	:= SM0->M0_CGC
A80_IE 		:= StrTran(SM0->M0_INSC,".-/","")
A80_DTGNRE	:= _dDataGNRE
A80_UFS		:= _cUFSBS
A80_UFF		:= _cUFFav
A80_BANCO	:= _cBanco
A80_AGENC	:= _cAgencia
A80_NUMERO	:= _cConta
A80_VLGNRE	:= _nValorGNRE
A80_DTVENC	:= _dDataVenc
A80_MESANO	:= _c80MesAno
*/
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ProcTDCFA6 ³ Autor ³Eduardo Riera          ³ Data ³17.07.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de Processamento de Instr.Normativa                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Arquivo da Normativa                                 ³±±
±±³          ³ExpC2: Arquivo de Destino                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ProcTDCFA6(cDest,cDir)

//Local aArea 	 := GetArea()
Local cTrab	     := CriaTrab(,.F.)+".TXT"
Local nHandle    := 0
//Local nX     	 := 0
Local lApaga   	 := .T.

xDir     := AllTrim(MV_PAR04)

nHandle 	:= FCreate(cTrab,0)

If ( FError() == 0 )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processa a Normativa                                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RegTDCFA6(@nHandle,@cTrab,cDir)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Encerra o arquivo binario                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FClose(nHandle)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua a gravacao no Cliente                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lApaga
		Ferase(xDir+cDest)
		__CopyFIle(cTrab,xDir+cDest)
		Ferase(cTrab)
	EndIf
	Ferase(cTrab)
Else
	Help(" ",1,"NORMAERRO2")
EndIf

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³RegNorma  ³ Autor ³Eduardo Riera          ³ Data ³17.07.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Processa um registro de Instrucao Normativa                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1: Registro da Norma                                    ³±±
±±³          ³ExpN1: Handle do Arquivo a Ser Gravado                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RegTDCFA6(nHandle,cTrab,cDir)

Local cBuffer	:= ""
//Local bError
//Local nNivel    := 0

dbSelectArea("R10")
dbGotop()

cBuffer	:= ""
While ( !Eof() )
	If Empty(cBuffer)
		cBuffer	:= A10_TIPO+','+A10_CNPJ+',"'+AllTrim(A10_IE)+'","'+A10_UF+'","'+AllTrim(A10_NOME)+'","'
		cBuffer := cBuffer+AllTrim(A10_UFIES)+'","'+AllTrim(A10_IES)+'"'
	Else
		cBuffer	:= cBuffer +',"'+AllTrim(A10_UFIES)+'","'+AllTrim(A10_IES)+'"'
	Endif
	dbSkip()
Enddo
nReg10:=1
FWrite(nHAndle,cBuffer+Chr(13)+Chr(10))

dbSelectArea("R20")
dbGotop()

cBuffer	:= ""
While ( !Eof() )
	cBuffer	:= A20_TIPO+','+Alltrim(A20_CNPJ)+',"'+AllTrim(A20_IE)+'","'+AllTrim(A20_IEST)+'","'+AllTrim(A20_NOME)+'","'
	cBuffer := cBuffer+AllTrim(A20_ENDE)+'","'+AllTrim(A20_BAIRRO)+'","'+AllTrim(A20_MUNI)+'","'+AllTrim(A20_UF)+'","'
	cBuffer := cBuffer+AllTrim(A20_CEP)+'","'+AllTrim(A20_EMAIL)+'","'+AllTrim(A20_CATEG)+'"'
	nReg20++
	FWrite(nHAndle,cBuffer+Chr(13)+Chr(10))
	dbSkip()
Enddo

dbSelectArea("R40")
dbGotop()

cBuffer	:= ""
While ( !Eof() )
	cBuffer	:= ""
	If Empty(cBuffer)
		cBuffer	:= A40_TIPO+','+A40_MESANO+','+Alltrim(A40_CNPJ)+',"'+AllTrim(A40_IE)+'","'+AllTrim(A40_UF)+'",'
		cBuffer := cBuffer+(DtoS(A40_DEMREC))+','+AllTrim(A40_MODELO)+',"'+AllTrim(A40_SERIE)+'",'
		cBuffer := cBuffer+AllTrim(A40_NUMERO)+','+AllTrim(A40_CFOP)+','+AllTrim(A40_FRETE)+','+AllTrim(A40_CNPJT)+',"'
		cBuffer := cBuffer+AllTrim(A40_UFT)+'","'+AllTrim(A40_PLACA1)+'","'+AllTrim(A40_PLACA2)+'","'+AllTrim(A40_PLACA3)+'","'
		cBuffer := cBuffer+AllTrim(A40_PROD)+'",'+AllTrim(Str(A40_QUANT,13,3))+','+AllTrim(Str(A40_VLTOT,13,2))+','+AllTrim(Str(A40_QTDGA,13,3))+','+AllTrim(A40_VLBCST)+','
		cBuffer := cBuffer+AllTrim(Str(A40_VLBC,13,2))+','+AllTrim(Str(A40_VLICMS,13,2))
		nReg40++
		FWrite(nHAndle,cBuffer+Chr(13)+Chr(10))
	Endif
	dbSkip()
Enddo

dbSelectArea("R60")
dbGotop()

cBuffer	:= ""
While ( !Eof() )
	cBuffer	:= ""
	If Empty(cBuffer)
		cBuffer	:= A60_TIPO+',"'+AllTrim(A60_SEF)+'",'+(DtoS(A60_DATA))+','
		cBuffer := cBuffer+AllTrim(Str(A60_QTD,13,3))+','+AllTrim(Str(A60_VLBCST,13,3))+','+AllTrim(Str(A60_QTDTRF,13,3))
		nReg60++
		FWrite(nHAndle,cBuffer+Chr(13)+Chr(10))
	Endif
	dbSkip()
Enddo

dbSelectArea("R62")
dbGotop()

cBuffer	:= ""
While ( !Eof() )
	cBuffer	:= ""
	If Empty(cBuffer)
		cBuffer	:= A62_TIPO+',"'+AllTrim(A62_PROD)+'",'+(DtoS(A62_DATA))+','+AllTrim(Str(A62_QTD,13,3))+','
		cBuffer := cBuffer+AllTrim(Str(A62_TPICMS))+','+AllTrim(A62_CNPJF)+',"'+AllTrim(A62_UF)+'","'+AllTrim(A62_IEF)+'"'
		nReg62++
		FWrite(nHAndle,cBuffer+Chr(13)+Chr(10))
	Endif
	dbSkip()
Enddo

dbSelectArea("R70")
dbGotop()

cBuffer	:= ""
While ( !Eof() )
	cBuffer	:= ""
	If Empty(cBuffer)
		cBuffer	:= A70_TIPO+',"'+AllTrim(A70_PROD)+'",'+AllTrim(Str(A70_QTD))+','+A70_ANOMES+',"'+AllTrim(A70_TPPEGA)+'"'
		nReg70++
		FWrite(nHAndle,cBuffer+Chr(13)+Chr(10))
	Endif
	dbSkip()
Enddo

dbSelectArea("R80")
dbGotop()

cBuffer	:= ""
While ( !Eof() )
	cBuffer	:= ""
	If Empty(cBuffer)
		cBuffer	:= A80_TIPO+','+A80_CNPJ+',"'+AllTrim(A80_IE)+'",'+(DtoS(A80_DTGNRE))+',"'+AllTrim(A80_UFS)+'","'
		cBuffer := cBuffer+A80_UFF+'",'+AllTrim(A80_BANCO)+',"'+AllTrim(A80_AGENC)+'","'+AllTrim(A80_NUMERO)+'",'+AllTrim(Str(A80_VLGNRE,13,2))+','
		cBuffer := cBuffer+(DtoS(A80_DTVENC))+','+A80_MESANO
		nReg80++
		FWrite(nHAndle,cBuffer+Chr(13)+Chr(10))
	Endif
	dbSkip()
Enddo

dbSelectArea("R90")
dbGotop()

cBuffer	:= ""
While !Eof()
	If Empty(cBuffer)
		nReg90++
		nTotReg	:=	nReg10+nReg20+nReg40+nReg60+nReg62+nReg70+nReg80+nReg90
		cBuffer	:= A90_TIPO+','+A90_CNPJ+','+'10'+','+AllTrim(Str(nReg10))
		cBuffer	:= cBuffer+','+'20'+','+Alltrim(Str(nReg20))
		cBuffer	:= cBuffer+','+'40'+','+AllTrim(Str(nReg40))
		cBuffer	:= cBuffer+','+'60'+','+AllTrim(Str(nReg60))
		cBuffer	:= cBuffer+','+'62'+','+AllTrim(Str(nReg62))
		cBuffer	:= cBuffer+','+'70'+','+AllTrim(Str(nReg70))
		cBuffer	:= cBuffer+','+'80'+','+AllTrim(Str(nReg80))
		cBuffer	:= cBuffer+','+'90'+','+AllTrim(Str(nReg90))
		cBuffer	:= cBuffer+','+'99'+','+AllTrim(Str(nTotReg))
	Endif
	dbSkip()
Enddo
FWrite(nHAndle,cBuffer+Chr(13)+Chr(10))
Return()

///////////////////////////////////////////////////////////////////////////////////
//+-----------------------------------------------------------------------------+//
//| PROGRAMA  | Dialog_Move.prw      | AUTOR | Robson Luiz  | DATA | 18/01/2004 |//
//+-----------------------------------------------------------------------------+//
//| DESCRICAO | Funcao - T_DialogMov()                                          |//
//|           | Fonte utilizado no curso oficina de programacao.                |//
//|           | Funcao que demonstra como mover (expandir) uma dialog           |//
//+-----------------------------------------------------------------------------+//
//| MANUTENCAO DESDE SUA CRIACAO                                                |//
//+-----------------------------------------------------------------------------+//
//| DATA     | AUTOR                | DESCRICAO                                 |//
//+-----------------------------------------------------------------------------+//
//|19/04/0400|Petronilho Correa Jr  | Adaptado para uso Scanc                   |//
//+-----------------------------------------------------------------------------+//
///////////////////////////////////////////////////////////////////////////////////
Static FUNCTION DGNRE()

Private aCols	   := {}
Private aHeader   := {}
/*	Aadd(aHeader,{ TRIM(x3_titulo), x3_campo, x3_picture,;
x3_tamanho, x3_decimal, x3_valid, x3_usado, x3_tipo, x3_arquivo,;
x3_context, x3_nivel, x3_relacao, Trim(x3_inibrw) } )
*/
aAdd(aHeader,{"CNPJ"   		 ,"_cCNPJ"		,"@R 99.999.999/9999-99",14,0,.F.,,"C",})
aAdd(aHeader,{"IE Informante","_cINSCE"		,"@!",14,0,.F.,,"C",})
aAdd(aHeader,{"Data GNRE"	 ,"_dDataGNRE"	,"@!",08,0,".T.",,"D",,})
aAdd(aHeader,{"UF Substituto","_cUFSBS"		,"@!",02,0,.F.,,"C",,})
aAdd(aHeader,{"UF Favorecido","_cUFFav"		,"@!",14,0,".T.",,"C",})
aAdd(aHeader,{"Banco GNRE"	 ,"_cBanco"   	,"99999",05,0,".T.",,"C",,})
aAdd(aHeader,{"Agencia GNRE" ,"_cAgencia"   ,"@!",07,0,".T.",,"C",,})
aAdd(aHeader,{"Numero GNRE"  ,"_cConta"     ,"@!",15,0,".T.",,"C",,})
aAdd(aHeader,{"Valor GNRE"   ,"_nValorGNRE" ,"@E 99,999,999.99",13,2,".T.",,"N",,})
aAdd(aHeader,{"Dt Vencimento","_dDataVenc"  ,"@!",08,0,".T.",,"D",,})
aAdd(aHeader,{"Mes/Ano Ref." ,"_c80MesAno"  ,"999999",06,0,".T.",,"C",,})

@ 221,220 To 409,579 Dialog mkwdlg Title OemToAnsi("Valor do GNRE por Fornecedor")
@ 6,12 To 68,170 MULTILINE Modify
@ 76,145 BmpButton Type 1 Action CLOSE(MKWDLG)
Activate Dialog mkwdlg centered

TDCFA6Obs()

Return()
