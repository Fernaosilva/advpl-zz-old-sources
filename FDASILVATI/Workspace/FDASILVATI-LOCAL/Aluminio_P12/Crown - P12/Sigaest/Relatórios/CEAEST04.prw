#include "rwmake.ch"

User Function CEAEST04()

SetPrvt("TITULO,CDESC1,CDESC2,CDESC3,CSTRING,AORD")
SetPrvt("WNREL,ARETURN,NLASTKEY,CPERG,TAMANHO,NTIPO")
SetPrvt("CRODATXT,NCNTIMPR,CNOMARQ,CCOND,LI,M_PAG")
SetPrvt("NPSTMPSH,NPSTMPLN,NPSTMPCP,NPSTMPBG,NPROSHELLMES,NEFISHELLMES")
SetPrvt("NHRPRSH,NPROLINERMES,NPROCONVMES,NPROBAGGMES,NSPOIMES,NEFICMES")
SetPrvt("NHRSTLPR,NHRSTLPA,NTMPBASI,NTMPBASF,ARESSHELL,ARESLINER")
SetPrvt("ARESCONV,ARESBAGG,M->ZZ5_DATA,M->ZZ5_TURNO,ASHELL,ALINER")
SetPrvt("ACONV,ABAGG,ACONV2,NPRODSH,NPRODLN,NPRODCP")
SetPrvt("NPRODBG,NPRODTUR,NSPOITUR,NMETASH,NEFICSH,NMETACP")
SetPrvt("NMETABG,M->ZZ5_TAMPAS,NEFICTUR,M->ZZ5_BLSCF,M->ZZ5_BLCCF,NHORASPR")
SetPrvt("NHORASPA,I,NPRODUC,NEFIC,NMETA,NHORAPR")
SetPrvt("NHORAPA,aord")

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    Ё CEAEST04 Ё Autor ЁMarion                 Ё Data Ё03/05/2006Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Informe de Producao - Daily Prodution - CEA                Ё╠╠
╠╠Ё          Ё Baseado no CCRDPRO.prw                                     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё SIGAEST                                                    Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁAlteraГЦo Ё Alterado o programa pelo Analista Alexandre J. Conselvan   Ё╠╠
╠╠Ё          Ё Troca o comando Set Print, alterado o caracters especiais  Ё╠╠
╠╠Ё          Ё para o anterlaime.                                         Ё╠╠
╠╠Ё          Ё Retirado comando IFDEF WINDOWS do programa .               Ё╠╠
╠╠Ё          Ё Estas alteraГЦo foi feita dia 25.11.2002.                  Ё╠╠
╠╠ЁAlteraГЦo Ё Alterado o programa pelo Analista Alexandre J. Conselvan   Ё╠╠
╠╠Ё          Ё Incluido o comando dbgotop na linha 214. Na UARM - CampinasЁ╠╠
╠╠Ё          Ё Estas alteraГЦo foi feita dia 03.12.2002.                  Ё╠╠
╠╠Ё          Ё                                                            Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis obrigatorias dos programas de relatorio            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
titulo   := "Informe de Producao - Daily Prodution"
cDesc1   := " Emite listagem com dados produtivos por Mes"
cDesc2   := "                                                                  "
cDesc3   := "Rotina e RDMAKE."
cString  := "ZZ5"
aOrd     := 2
wnrel    := "CEAEST04"
Tamanho  := "M"
Limite 	 := 132
aOrd := {}

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis padrao de todos os relatorios         				  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aReturn:= { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nLastKey:= 0
cPerg := "CCRDPR"
nEFISHELLMES := nPROSHELLMES := nMETASH  := nHRPRSH  :=  nEFICMES  := nPROBAGGMES  := nMETABG  := M->ZZ5_TAMPAS :=  0
nHRSTLPR :=  nSPOIMES     := nSPOIMES  := nPROBAGGMES  :=  nSPOIMES :=  0
M->ZZ5_BLSCF := M->ZZ5_BLCCF := M->ZZ5_BLSCF := M->ZZ5_BLCCF := 0 

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica as perguntas selecionadas                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis utilizadas para parametros                         Ё
//Ё mv_par01     // Mes/Ano De            			 Ё
//Ё mv_par02     // Mes/Ano Ate 				 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
pergunte(cPerg,.f.)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Envia controle para a funcao SETPRINT                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//wnrel := SetPrint(cString,wnrel   ,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,2,.T.,Tamanho,,.T.)
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

nLastKey:=IIf(LastKey()==27,27,nLastKey)
If nLastKey == 27
	Return
Endif
SetDefault(aReturn,cString)
nLastKey:=IIf(LastKey()==27,27,nLastKey)
If nLastKey == 27
	Return
Endif

RptStatus({|| C885Imp()})

Return(nil)


Static FUNCTION C885Imp()

/*

эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё C885IMP  Ё Autor Ё Rodrigo de A. SartorioЁ Data Ё 13/01/97 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Chamada do Relatorio                                       Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё CRWCRI   			                          Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis locais exclusivas deste programa                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Tamanho  := "G"
nTipo    := 18
cRodaTxt := "REGISTRO(S)"
nCntImpr := 18

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Pega o nome do arquivo de indice de trabalho             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cNomArq := CriaTrab("",.F.)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria o indice de trabalho                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//dbSelectArea("ZZ5")
//IndRegua("ZZ5",cNomArq,"ZZ5_FILIAL+DTOS(ZZ5_DATA)+ZZ5_TURNO+ZZ5_MAQ",,,"Selecionando Registros...")
//dbGoTop()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Condicao de Filtragem do SX5                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

cCond := 'ZZ5_FILIAL=="'+xFilial("ZZ5") //+'.And.'
//cCond :=cCond+ 'X5_TABELA=="'+"02 "

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis para controlar cursor de progressao     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//SetRegua(LastRec())

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa os codigos de caracter Comprimido/Normal da impressora Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nTipo  := 18 //IIF(aReturn[4]==1,18,15)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Contadores de linha e pagina                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
li := 80
m_pag := 1

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona o Arquivo de Cadastro Generico de Produtos na ordem correta.  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

dbSelectArea("SB2")
dbSetOrder(1)

dbSelectArea("SH1")
dbSetOrder(1)

dbSelectArea("SH2")
dbSetOrder(1)

dbSelectArea("ZZ6")
dbSetOrder(1)

dbSelectArea("ZZ5")
dbSetOrder(2)
//-*
nPSTMPSH     := 0.0
nPSTMPLN     := 0.0
nPSTMPCP     := 0.0
nPSTMPBG     := 0.0
//-*
nPROSHELLMES := 0
nEFISHELLMES := 0
nHRPRSH      := 0
nPROLINERMES := 0
nPROCONVMES  := 0
nPROBAGGMES  := 0
nSPOIMES     := 0
nEFICMES     := 0
//-*
nHRSTLPR := 0
nHRSTLPA := 0
//-*
nTMPBASI := 0
nTMPBASF := 0
//-*             MAQUINA     PRODUCAO EFIC MEDIA TOTAL HORAS TOTAL HORAS
//-*                           MENSAL  MES  META  PRODUZIDAS     PARADAS
aRESSHELL := {}
AADD(aRESSHELL,{"SHELL PRESS",     0.00,0.00, 0.00,       0.00,       0.00})
aRESLINER := {}
AADD(aRESLINER,{"LINERS     ",     0.00,0.00, 0.00,       0.00,       0.00})
aRESCONV  := {}
AADD(aRESCONV,{"CONVERSIONS",     0.00,0.00, 0.00,       0.00,       0.00})
aRESBAGG  := {}
AADD(aRESBAGG,{"BAGGERS    ",     0.00,0.00, 0.00,       0.00,       0.00})
//-*
fCabec()
//-*
dbSelectArea("ZZ5")
dbSetOrder(2)
dbGoTop()
//ALTERADO POR MARCOS CиSAR - CONCEITO EMPRESA FILIAL
_cFilial := ZZ5->ZZ5_FILIAL         
Do While !Eof() .AND. ZZ5->ZZ5_FILIAL = _cFilial  //While !Eof()
	If Subs(DTOC(ZZ5->ZZ5_DATA),4,5)>=mv_par01 .And. Subs(DTOC(ZZ5->ZZ5_DATA),4,5)<=mv_par02 .AND. ZZ5->ZZ5_FLAG=="F"
		M->ZZ5_DATA   := ZZ5->ZZ5_DATA
		M->ZZ5_TURNO  := ZZ5->ZZ5_TURNO
		//-*
		aSHELL       := {}
		aLINER       := {}
		aCONV        := {}
		aBAGG        := {}
		//-*
		aCONV2       := {}
		//-*
		nPRODSH      := 0
		nPRODLN      := 0
		nPRODCP      := 0
		nPRODBG      := 0
		nPRODTUR     := 0
		nSPOITUR     := 0
		//-*
		Do While ZZ5->ZZ5_DATA == M->ZZ5_DATA .AND. ZZ5->ZZ5_TURNO == M->ZZ5_TURNO
			If ZZ5->ZZ5_LINHAP=="100" //SHELL  // 1-PRODUCAO  2-EFICIENCIA  3-SUCATA PRODUTO  4-SUCATA BOBINA
				nMETASH      := ZZ5->ZZ5_META
				nPRODSH      := nPRODSH + ZZ5->ZZ5_PRODUC
				nEFICSH      := ( ( (nPRODSH/23) / ZZ5->ZZ5_HORAPR) / ZZ5->ZZ5_META ) * 100
				nHRPRSH      := nHRPRSH + ZZ5->ZZ5_HORAPR
				nSPOITUR     := nSPOITUR + (ZZ5->ZZ5_PSSP1+ZZ5->ZZ5_PSSP2+ZZ5->ZZ5_PSSP3+ZZ5->ZZ5_PSSP4+ZZ5->ZZ5_PSSP5+ZZ5->ZZ5_PSSP6+ZZ5->ZZ5_PSSP7+ZZ5->ZZ5_PSSP8+ZZ5->ZZ5_PSSP9+ZZ5->ZZ5_PSSP10+ZZ5->ZZ5_PSSP11+ZZ5->ZZ5_PSSP12)/ZZ5->ZZ5_PSTMP
				nSPOITUR     := nSPOITUR + (ZZ5->ZZ5_PSSB1+ZZ5->ZZ5_PSSB2+ZZ5->ZZ5_PSSB3+ZZ5->ZZ5_PSSB4+ZZ5->ZZ5_PSSB5+ZZ5->ZZ5_PSSB6+ZZ5->ZZ5_PSSB7+ZZ5->ZZ5_PSSB8+ZZ5->ZZ5_PSSB9+ZZ5->ZZ5_PSSB10+ZZ5->ZZ5_PSSB11+ZZ5->ZZ5_PSSB12)/ZZ5->ZZ5_PSTMPB
				nPROSHELLMES := nPROSHELLMES + ZZ5->ZZ5_PRODUC
				//-*
				AADD(aSHELL,{ZZ5->ZZ5_PRODUC,ZZ5->ZZ5_EFIC,ZZ5->ZZ5_META,ZZ5->ZZ5_HORAPR,ZZ5->ZZ5_HORAPA})
				//-*
			ElseIf ZZ5->ZZ5_LINHAP=="200" //LINER  // 1-PRODUCAO  2-EFICIENCIA  3-SUCATA PRODUTO
				nPRODLN      := nPRODLN + ZZ5->ZZ5_PRODUC
				nSPOITUR     := nSPOITUR + (ZZ5->ZZ5_PSTP1+ZZ5->ZZ5_PSTP2+ZZ5->ZZ5_PSTP3+ZZ5->ZZ5_PSTP4+ZZ5->ZZ5_PSTP5+ZZ5->ZZ5_PSTP6+ZZ5->ZZ5_PSTP7+ZZ5->ZZ5_PSTP8+ZZ5->ZZ5_PSTP9+ZZ5->ZZ5_PSTP10+ZZ5->ZZ5_PSTP11+ZZ5->ZZ5_PSTP12)/ZZ5->ZZ5_PSTMP
				nPROLINERMES := nPROLINERMES + ZZ5->ZZ5_PRODUC
				//-*
				AADD(aLINER,{ZZ5->ZZ5_PRODUC,ZZ5->ZZ5_EFIC,ZZ5->ZZ5_META,ZZ5->ZZ5_HORAPR,ZZ5->ZZ5_HORAPA})
				//-*
			ElseIf ZZ5->ZZ5_LINHAP=="300" //CONVERSION  // 1-PRODUCAO  2-EFICIENCIA  3-SUCATA PRODUTO  4-SUCATA BOBINA
				nMETACP      := ZZ5->ZZ5_META
				nPRODCP      := nPRODCP + ZZ5->ZZ5_PRODUC
				nSPOITUR     := nSPOITUR + (ZZ5->ZZ5_PSSP1+ZZ5->ZZ5_PSSP2+ZZ5->ZZ5_PSSP3+ZZ5->ZZ5_PSSP4+ZZ5->ZZ5_PSSP5+ZZ5->ZZ5_PSSP6+ZZ5->ZZ5_PSSP7+ZZ5->ZZ5_PSSP8+ZZ5->ZZ5_PSSP9+ZZ5->ZZ5_PSSP10+ZZ5->ZZ5_PSSP11+ZZ5->ZZ5_PSSP12)/ZZ5->ZZ5_PSTMP
				nSPOITUR     := nSPOITUR + (ZZ5->ZZ5_PSSB1+ZZ5->ZZ5_PSSB2+ZZ5->ZZ5_PSSB3+ZZ5->ZZ5_PSSB4+ZZ5->ZZ5_PSSB5+ZZ5->ZZ5_PSSB6+ZZ5->ZZ5_PSSB7+ZZ5->ZZ5_PSSB8+ZZ5->ZZ5_PSSB9+ZZ5->ZZ5_PSSB10+ZZ5->ZZ5_PSSB11+ZZ5->ZZ5_PSSB12)/ZZ5->ZZ5_PSTMPB
				nPROCONVMES := nPROCONVMES + ZZ5->ZZ5_PRODUC
				nPSTMPCP := ZZ5->ZZ5_PSTMP
				//-*
				AADD(aCONV,{ZZ5->ZZ5_PRODUC,ZZ5->ZZ5_EFIC,ZZ5->ZZ5_META,ZZ5->ZZ5_HORAPR,ZZ5->ZZ5_HORAPA})
				AADD(aCONV2,{ZZ5->ZZ5_HORAPR,ZZ5->ZZ5_HORAPA})
				//-*
			Endif
			//-*
			If ZZ5->ZZ5_LINHAP=="400" //BAGGER
				nSPOITUR     := nSPOITUR + (ZZ5->ZZ5_PSTP1+ZZ5->ZZ5_PSTP2+ZZ5->ZZ5_PSTP3+ZZ5->ZZ5_PSTP4+ZZ5->ZZ5_PSTP5+ZZ5->ZZ5_PSTP6+ZZ5->ZZ5_PSTP7+ZZ5->ZZ5_PSTP8+ZZ5->ZZ5_PSTP9+ZZ5->ZZ5_PSTP10+ZZ5->ZZ5_PSTP11+ZZ5->ZZ5_PSTP12)/ZZ5->ZZ5_PSTMP
				nPROBAGGMES  := nPROBAGGMES + ZZ5->ZZ5_PRODUC
				nMETABG      := ZZ5->ZZ5_META
				M->ZZ5_TAMPAS:= ZZ5->ZZ5_TAMPAS
				//-*
				AADD(aBAGG,{ZZ5->ZZ5_PRODUC,ZZ5->ZZ5_EFIC,ZZ5->ZZ5_META,ZZ5->ZZ5_HORAPR,ZZ5->ZZ5_HORAPA})
				//-*
			Endif
			//-*
			If ZZ5->ZZ5_LINHAP=="999"
				nSPOITUR     := nSPOITUR + (ZZ5->ZZ5_SUCLAB/nPSTMPCP)
				nPRODTUR     := ZZ5->ZZ5_PRODUC
				nEFICTUR     := ZZ5->ZZ5_EFIC
				M->ZZ5_BLSCF := ZZ5->ZZ5_BLSCF
				M->ZZ5_BLCCF := ZZ5->ZZ5_BLCCF
			Endif
			//-*
			DbSkip()
		Enddo
		//-*
		nSPOIMES     := nSPOIMES + nSPOITUR
		//-*
		nSPOITUR := (nSPOITUR/(nSPOITUR+nPRODTUR))*100
		//-*
		nHORASPR := 0
		nHORASPA := 0
		For I := 1 To Len(aCONV2)
			nHORASPR := ROUND(nHORASPR + aCONV[I,1],0)
			nHORASPA := ROUND(nHORASPA + aCONV[I,2],1)
			nHRSTLPR := ROUND(nHRSTLPR + aCONV[I,1],0)
			nHRSTLPA := ROUND(nHRSTLPA + aCONV[I,2],1)
		Next
		nHORASPR := ROUND(nHORASPR/2,1)
		nHORASPA := ROUND(nHORASPA/2,1)
		//-*
		//-* SHELL PRESS - APURACAO DE HORAS
		nPRODUC := 0.00
		nEFIC   := 0.00
		nMETA   := 0.00
		nHORAPR := 0.00
		nHORAPA := 0.00
		For I := 1 To Len(aSHELL)
			nPRODUC := nPRODUC + aSHELL[I,1]
			nEFIC   := nEFIC   + aSHELL[I,2]
			nMETA   := nMETA   + aSHELL[I,3]
			nHORAPR := nHORAPR + aSHELL[I,4]
			nHORAPA := nHORAPA + aSHELL[I,5]
		Next
		nMETA := ROUND(nMETA/LEN(aSHELL),0)
		nHORAPR := (nHORAPR/LEN(aSHELL))
		nHORAPA := (nHORAPA/LEN(aSHELL))
		aRESSHELL[1,2] := aRESSHELL[1,2] + nPRODUC
		aRESSHELL[1,4] := ROUND((aRESSHELL[1,4] + nMETA)/2,0)
		aRESSHELL[1,5] := aRESSHELL[1,5] + nHORAPR
		aRESSHELL[1,6] := aRESSHELL[1,6] + nHORAPA
		aRESSHELL[1,3] := ((aRESSHELL[1,2]/(aRESSHELL[1,4]*23*aRESSHELL[1,5]))*100)/LEN(aSHELL)
		//-*
		//-* LINERS - APURACAO DE HORAS
		nPRODUC := 0.00
		nEFIC   := 0.00
		nMETA   := 0.00
		nHORAPR := 0.00
		nHORAPA := 0.00
		For I := 1 To Len(aLINER)
			nPRODUC := nPRODUC + aLINER[I,1]
			nEFIC   := nEFIC   + aLINER[I,2]
			nMETA   := nMETA   + aLINER[I,3]
			nHORAPR := nHORAPR + aLINER[I,4]
			nHORAPA := nHORAPA + aLINER[I,5]
		Next
		nMETA := ROUND(nMETA/LEN(aLINER),0)
		nHORAPR := (nHORAPR/LEN(aLINER))
		nHORAPA := (nHORAPA/LEN(aLINER))
		aRESLINER[1,2] := aRESLINER[1,2] + nPRODUC
		aRESLINER[1,4] := ROUND((aRESLINER[1,4] + nMETA)/2,0)
		aRESLINER[1,5] := aRESLINER[1,5] + nHORAPR
		aRESLINER[1,6] := aRESLINER[1,6] + nHORAPA
		aRESLINER[1,3] := ((aRESLINER[1,2]/(aRESLINER[1,4]*aRESLINER[1,5]))*100)/LEN(aLINER)
		//-*
		//-*
		//-* CONVERSIONS - APURACAO DE HORAS
		nPRODUC := 0.00
		nEFIC   := 0.00
		nMETA   := 0.00
		nHORAPR := 0.00
		nHORAPA := 0.00
		For I := 1 To Len(aCONV)
			nPRODUC := nPRODUC + aCONV[I,1]
			nEFIC   := nEFIC   + aCONV[I,2]
			nMETA   := nMETA   + aCONV[I,3]
			nHORAPR := nHORAPR + aCONV[I,4]
			nHORAPA := nHORAPA + aCONV[I,5]
		Next
		nMETA := ROUND(nMETA/LEN(aCONV),0)
		nHORAPR := (nHORAPR/LEN(aCONV))
		nHORAPA := (nHORAPA/LEN(aCONV))
		aRESCONV[1,2] := aRESCONV[1,2] + nPRODUC
		aRESCONV[1,4] := ROUND((aRESCONV[1,4] + nMETA)/2,0)
		aRESCONV[1,5] := aRESCONV[1,5] + nHORAPR
		aRESCONV[1,6] := aRESCONV[1,6] + nHORAPA
		aRESCONV[1,3] := ((aRESCONV[1,2]/(aRESCONV[1,4]*3*aRESCONV[1,5]))*100)/LEN(aCONV)
		//-*
		//-* BAGGERS - APURACAO DE HORAS
		nPRODUC := 0.00
		nEFIC   := 0.00
		nMETA   := 0.00
		nHORAPR := 0.00
		nHORAPA := 0.00
		For I := 1 To Len(aBAGG)
			nPRODUC := nPRODUC + aBAGG[I,1]
			nEFIC   := nEFIC   + aBAGG[I,2]
			nMETA   := nMETA   + aBAGG[I,3]
			nHORAPR := nHORAPR + aBAGG[I,4]
			nHORAPA := nHORAPA + aBAGG[I,5]
		Next
		nMETA := ROUND(nMETA/LEN(aBAGG),0)
		nHORAPR := (nHORAPR/LEN(aBAGG))
		nHORAPA := (nHORAPA/LEN(aBAGG))
		aRESBAGG[1,2] := aRESBAGG[1,2] + nPRODUC
		aRESBAGG[1,4] := ROUND((aRESBAGG[1,4] + nMETA)/2,0)
		aRESBAGG[1,5] := aRESBAGG[1,5] + nHORAPR
		aRESBAGG[1,6] := aRESBAGG[1,6] + nHORAPA
		aRESBAGG[1,3] := ((aRESBAGG[1,2]/(aRESBAGG[1,4]*585*aRESBAGG[1,5]))*100)/LEN(aBAGG)
		//-*
		//-*
		//-*
		//-* inicio de impressao
		@ li,001 PSay "╨ "+STRZERO(DAY(M->ZZ5_DATA),2)+"  ╨  "+M->ZZ5_TURNO+" ╨ "+TRANSFORM(nPRODSH,"@E 999,999,999")+" ╨ "+TRANSFORM(nEFICSH,"999")+"% ╨ "+TRANSFORM(nPRODLN,"@E 999,999,999")+" ╨ "+TRANSFORM(nPRODCP,"@E 999,999,999")+" ╨ "+TRANSFORM(nPRODTUR,"@E 999,999,999")+" ╨ "+TRANSFORM(nEFICTUR,"999")+"% ╨ "+TRANSFORM(nSPOITUR,"@E 999.99")+"%╨ "+TRANSFORM(M->ZZ5_BLSCF*600,"@E 999,999,999")+"╨ "+TRANSFORM(M->ZZ5_BLCCF*600,"@E 999,999,999")+"╨ "+TRANSFORM((M->ZZ5_BLSCF+M->ZZ5_BLCCF)*600,"@E 999,999,999")+"╨"
		li:=li+1
		If li >=55
			@ li,001 PSay "___________________________________________________________________________________________________________________________________"
			Eject
			fCabec()
		Endif
	Else
		DbSkip()
	Endif
Enddo
//-*
nHRSTLPR := ROUND(nHRSTLPR / 2,0)
nHRSTLPA := ROUND(nHRSTLPA / 2,1)
//-*
nMETABG := aRESBAGG[1,4]
nEFISHELLMES := (nPROSHELLMES/(nMETASH*23*nHRPRSH))*100
nEFICMES     := ((nPROBAGGMES/((nMETABG*M->ZZ5_TAMPAS)*nHRSTLPR))/2)*100
nSPOIMES     := (nSPOIMES/(nPROBAGGMES+nSPOIMES))*100
//-*
@ li,001 PSay "___________________________________________________________________________________________________________________________________"
li:=li+1
@ li,001 PSay "╨   TOTAIS  ╨ "+TRANSFORM(nPROSHELLMES,"@E 999,999,999")+" ╨ "+TRANSFORM(nEFISHELLMES,"999")+"% ╨ "+TRANSFORM(nPROLINERMES,"@E 999,999,999")+" ╨ "+TRANSFORM(nPROCONVMES,"@E 999,999,999")+" ╨ "+TRANSFORM(nPROBAGGMES,"@E 999,999,999")+" ╨ "+TRANSFORM(aRESBAGG[1,3],"999")+"% ╨ "+TRANSFORM(nSPOIMES,"@E 999.99")+"%╨ "+TRANSFORM(M->ZZ5_BLSCF*600,"@E 999,999,999")+"╨ "+TRANSFORM(M->ZZ5_BLCCF*600,"@E 999,999,999")+"╨ "+TRANSFORM((M->ZZ5_BLSCF+M->ZZ5_BLCCF)*600,"@E 999,999,999")+"╨"
li:=li+1
@ li,001 PSay "___________________________________________________________________________________________________________________________________"
li:=li+3
@ li,001 PSay "_____________________________________________________________________________"
li:=li+1
@ li,001 PSay "╨MAQUINA    ╨ PRODUCAO  ╨ EFIC ╨TOTAL HORAS╨TOTAL HORAS╨No.DIAS╨MEDIA DIARIA╨"
li:=li+1
@ li,001 PSay "╨           ╨   MENSAL  ╨ MES  ╨ PRODUZIDAS╨  PARADAS  ╨PRODUZ.╨  PRODUCAO  ╨"
li:=li+1
@ li,001 PSay "╨"+aRESSHELL[1,1]+"╨"+TRANSFORM(aRESSHELL[1,2],"@E 999,999,999")+"╨ "+TRANSFORM(aRESSHELL[1,3],"@E 999")+"% ╨   "+TRANSFORM(aRESSHELL[1,5],"@E 999")+"     ╨   "+TRANSFORM(aRESSHELL[1,6],"@E 999")+"     ╨ "+TRANSFORM(aRESSHELL[1,5]/24,"@E 99")+"    ╨"+TRANSFORM((aRESSHELL[1,2]/(aRESSHELL[1,5]/24)),"@E 999,999,999")+" ╨"
li:=li+1
@ li,001 PSay "╨"+aRESLINER[1,1]+"╨"+TRANSFORM(aRESLINER[1,2],"@E 999,999,999")+"╨ "+TRANSFORM(aRESLINER[1,3],"@E 999")+"% ╨   "+TRANSFORM(aRESLINER[1,5],"@E 999")+"     ╨   "+TRANSFORM(aRESLINER[1,6],"@E 999")+"     ╨ "+TRANSFORM(aRESLINER[1,5]/24,"@E 99")+"    ╨"+TRANSFORM((aRESLINER[1,2]/(aRESLINER[1,5]/24)),"@E 999,999,999")+" ╨"
li:=li+1
@ li,001 PSay "╨"+aRESCONV[1,1]+ "╨"+TRANSFORM(aRESCONV[1,2],"@E 999,999,999")+ "╨ "+TRANSFORM(aRESCONV[1,3] ,"@E 999")+"% ╨   "+TRANSFORM(aRESCONV[1,5] ,"@E 999")+"     ╨   "+TRANSFORM(aRESCONV[1,6] ,"@E 999")+"     ╨ "+TRANSFORM(aRESCONV[1,5] /24,"@E 99")+"    ╨"+TRANSFORM((aRESCONV[1,2] /(aRESCONV[1,5] /24)),"@E 999,999,999")+" ╨"
li:=li+1
@ li,001 PSay "╨"+aRESBAGG[1,1]+ "╨"+TRANSFORM(aRESBAGG[1,2],"@E 999,999,999")+ "╨ "+TRANSFORM(aRESBAGG[1,3] ,"@E 999")+"% ╨   "+TRANSFORM(aRESBAGG[1,5] ,"@E 999")+"     ╨   "+TRANSFORM(aRESBAGG[1,6] ,"@E 999")+"     ╨ "+TRANSFORM(aRESBAGG[1,5] /24,"@E 99")+"    ╨"+TRANSFORM((aRESBAGG[1,2] /(aRESBAGG[1,5] /24)),"@E 999,999,999")+" ╨"
li:=li+1
@ li,001 PSay "_____________________________________________________________________________"
//-*
Eject


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Devolve as ordens originais do arquivo                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
RetIndex("ZZ5")
RetIndex("SH2")
RetIndex("SH1")
Set Filter to

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Apaga indice de trabalho                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cNomArq :=cNomArq+ OrdBagExt()
Delete File &(cNomArq)

Set Device to Screen

If aReturn[5] == 1
	Set Printer To
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return(nil)



//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cabecalho                                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
// Substituido pelo assistente de conversao do AP6 IDE em 31/10/02 ==> Function fCabec
Static Function fCabec()
li:=0
@ li,000 PSay AVALIMP(132)
li:=li+1
@ li,001 PSay PADC("CROWN EMBALAGENS DA AMAZONIA LTDA.",132)
li:=li+2
@ li,001 PSay PADC("ENDS DAILY PRODUCTION",132)
li:=li+2
@ li,001 PSay "___________________________________________________________________________________________________________________________________"
li:=li+1
@ li,001 PSay "╨ DIA ╨TURNO╨ SHELL PRESS ╨ EFIC ╨    LINER    ╨ CONVERSION  ╨    BAGGER   ╨ EFIC ╨SPOILAGE╨ SHELLs S/  ╨ SHELLs C/  ╨ SALDO FINAL╨"
li:=li+1
@ li,001 PSay "╨     ╨     ╨             ╨ SHELL╨             ╨    PRESS    ╨   PRODUCAO  ╨TURNO ╨   %    ╨ COMPOUND   ╨ COMPOUND   ╨ SHELLs     ╨"
li:=li+1
@ li,001 PSay "___________________________________________________________________________________________________________________________________"
li:=li+1
Return(nil)




//         1         2         3         4         5         6         7         8         9        10        11        12        13        14
//12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//имммммкмммммкмммммммммммммкммммммкмммммммммммммкмммммммммммммкмммммммммммммкммммммкммммммммкммммммммммммкммммммммммммкмммммммммммм╩
//╨ DIA ╨TURNO╨ SHELL PRESS ╨ EFIC ╨    LINER    ╨ CONVERSION  ╨    BAGGER   ╨ EFIC ╨SPOILAGE╨ SHELLs S/  ╨ SHELLs C/  ╨ SALDO FINAL╨
//╨     ╨     ╨             ╨ SHELL╨             ╨    PRESS    ╨   PRODUCAO  ╨TURNO ╨   %    ╨ COMPOUND   ╨ COMPOUND   ╨ SHELLs     ╨
//лмммммнмммммнмммммммммммммнммммммнмммммммммммммнмммммммммммммнмммммммммммммнммммммнммммммммнммммммммммммнммммммммммммнмммммммммммм╧
//╨ 99  ╨  X  ╨ 999,999,999 ╨ 999% ╨ 999,999,999 ╨ 999,999,999 ╨ 999,999,999 ╨ 999% ╨ 999,99%╨ 999.999.999╨ 999.999.999╨ 999.999.999╨
//
//лмммммймммммнмммммммммммммнммммммнмммммммммммммнмммммммммммммнмммммммммммммнммммммнммммммммнммммммммммммнммммммммммммнмммммммммммм╧
//╨   TOTAIS  ╨ 999,999,999 ╨ 999% ╨ 999,999,999 ╨ 999,999,999 ╨ 999,999,999 ╨ 999% ╨ 999,99%╨ 999.999.999╨ 999.999.999╨ 999.999.999╨
//хмммммммммммймммммммммммммйммммммймммммммммммммймммммммммммммймммммммммммммйммммммйммммммммйммммммммммммйммммммммммммймммммммммммм╪
