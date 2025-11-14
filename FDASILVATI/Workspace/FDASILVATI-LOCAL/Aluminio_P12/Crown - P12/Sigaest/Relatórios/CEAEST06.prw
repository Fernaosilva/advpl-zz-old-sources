#include "rwmake.ch"

User Function CEAEST06()

SetPrvt("TITULO,CDESC1,CDESC2,CDESC3,CSTRING,AORD")
SetPrvt("WNREL,ARETURN,NLASTKEY,CPERG,TAMANHO,NTIPO")
SetPrvt("CRODATXT,NCNTIMPR,CNOMARQ,CCOND,LI,M_PAG")
SetPrvt("NPSTMPSH,NPSTMPLN,NPSTMPCP,NPSTMPBG,NPRODMES,NSPOIMES")
SetPrvt("NHORASPR1,NHORASPR2,M->ZZ5_DATA,ASHELL,ALINER,ACONV")
SetPrvt("ABAGG,ALINP,ATURNO,NSPOIDIA,NPRODTOTAL,AESTOQUE")
SetPrvt("ALIBPROD,NSALDO,NSH,NLN,ACP,ABG")
SetPrvt("I,NTOT,")

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    Ё CEAEST06 Ё Autor ЁMarion                 Ё Data Ё03/05/2006Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Informe de Producao - Maquina - CEA                        Ё╠╠
╠╠Ё          Ё Baseado no CCRSPRO.prw                                     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё SIGAEST                                                    Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁAlteraГЦo Ё Alterado o programa pelo Analista Alexandre J. Conselvan   Ё╠╠
╠╠Ё          Ё Troca o comando Set Print, alterado o caracters especiais  Ё╠╠
╠╠Ё          Ё para o anterlaime.                                         Ё╠╠
╠╠Ё          Ё Retirado comando IFDEF WINDOWS do programa .               Ё╠╠
╠╠Ё          Ё Estas alteraГЦo foi feita dia 25.11.2002.                  Ё╠╠
╠╠Ё          Ё                                                            Ё╠╠
╠╠ЁMarion    Ё 16/04/03 - Tratamento de notas que atualizam o estoque     Ё╠╠
╠╠Ё          Ё                                                            Ё╠╠
╠╠ЁJ.FranciscoЁ17/01/11  Adicionado parametros de Produto                 Ё╠╠
╠╠Ё          Ё Chamado : 208014 Projeto A024/10                           Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis obrigatorias dos programas de relatorio            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
titulo   := "Informe de Producao - ProdSend"
cDesc1   := " Emite listagem com dados produtivos por Dia"
cDesc2   := "                                                                  "
cDesc3   := "Rotina e RDMAKE."
cString  := "ZZ5"
aOrd     := {}
wnrel    := "CEAEST06"
Tamanho  := "M"
Limite   := 132
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis padrao de todos os relatorios         				  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aReturn:= { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nLastKey:= 0
cPerg := "CCRPRO"

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica as perguntas selecionadas                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis utilizadas para parametros                         Ё
//Ё mv_par01     // Maquina De             			 Ё
//Ё mv_par02     // Maquina Ate   		                 Ё
//Ё mv_par03     // Data    De            			 Ё
//Ё mv_par04     // Data    Ate 				 Ё
//Ё mv_par05     // Turno   De                                   Ё
//Ё mv_par06     // Turno   Ate                                  Ё
//Ё mv_par07     // Status  : 1=Em Abetro 2=Fechado 3=Todos      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

VldPerg()
pergunte(cPerg,.f.)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Envia controle para a funcao SETPRINT                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,2,.T.,"M")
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

dbSelectArea("SD2")
dbSetOrder(5)

dbSelectArea("SD3")
dbSetOrder(6)

dbSelectArea("SH1")
dbSetOrder(1)

dbSelectArea("SH2")
dbSetOrder(1)

dbSelectArea("SD3")
dbSetOrder(6)

dbSelectArea("ZZ6")
dbSetOrder(1)

dbSelectArea("ZZ5")
dbSetOrder(2)
//-*
nPSTMPSH := 0.0
nPSTMPLN := 0.0
nPSTMPCP := 0.0
nPSTMPBG := 0.0
//-*
nPRODMES := 0
nSPOIMES := 0
//-*
nHORASPR1:= 0
nHORASPR2:= 0
//-*
dbSelectArea("ZZ5")
dbSetOrder(2)
DBGOTOP()

//ALTERADO POR MARCOS CиSAR - CONCEITO EMPRESA FILIAL
_cFilial := ZZ5->ZZ5_FILIAL         
Do While !Eof() .AND. ZZ5->ZZ5_FILIAL = _cFilial   //Do While !Eof()
	If Subs(DTOC(ZZ5->ZZ5_DATA),4,7)==Subs(DTOC(mv_par03),4,7)
		If ZZ5->ZZ5_DATA >= mv_par03 .AND. ZZ5->ZZ5_DATA <= mv_par04
			M->ZZ5_DATA   := ZZ5->ZZ5_DATA
			//-*
			aSHELL     := {}
			aLINER     := {}
			aCONV      := {}
			aBAGG      := {}
			aLINP      := {}
			aTURNO     := {}
			nSPOIDIA   := 0
			nPRODTOTAL := 0
			//-*
			Do While ZZ5->ZZ5_DATA == M->ZZ5_DATA
				If ZZ5->ZZ5_LINHAP=="100" //SHELL  // 1-PRODUCAO  2-EFICIENCIA  3-SUCATA PRODUTO  4-SUCATA BOBINA
					AADD(aSHELL,{ZZ5->ZZ5_PRODUC,ZZ5->ZZ5_OBSFIM})
					nSPOIDIA := nSPOIDIA + (ZZ5->ZZ5_PSSP1+ZZ5->ZZ5_PSSP2+ZZ5->ZZ5_PSSP3+ZZ5->ZZ5_PSSP4+ZZ5->ZZ5_PSSP5+ZZ5->ZZ5_PSSP6+ZZ5->ZZ5_PSSP7+ZZ5->ZZ5_PSSP8+ZZ5->ZZ5_PSSP9+ZZ5->ZZ5_PSSP10+ZZ5->ZZ5_PSSP11+ZZ5->ZZ5_PSSP12)/ZZ5->ZZ5_PSTMP
					nSPOIDIA := nSPOIDIA + (ZZ5->ZZ5_PSSB1+ZZ5->ZZ5_PSSB2+ZZ5->ZZ5_PSSB3+ZZ5->ZZ5_PSSB4+ZZ5->ZZ5_PSSB5+ZZ5->ZZ5_PSSB6+ZZ5->ZZ5_PSSB7+ZZ5->ZZ5_PSSB8+ZZ5->ZZ5_PSSB9+ZZ5->ZZ5_PSSB10+ZZ5->ZZ5_PSSB11+ZZ5->ZZ5_PSSB12)/ZZ5->ZZ5_PSTMPB
				ElseIf ZZ5->ZZ5_LINHAP=="200" //LINER  // 1-PRODUCAO  2-EFICIENCIA  3-SUCATA PRODUTO
					AADD(aLINER,{ZZ5->ZZ5_PRODUC,ZZ5->ZZ5_OBSFIM})
					nSPOIDIA := nSPOIDIA + (ZZ5->ZZ5_PSTP1+ZZ5->ZZ5_PSTP2+ZZ5->ZZ5_PSTP3+ZZ5->ZZ5_PSTP4+ZZ5->ZZ5_PSTP5+ZZ5->ZZ5_PSTP6+ZZ5->ZZ5_PSTP7+ZZ5->ZZ5_PSTP8+ZZ5->ZZ5_PSTP9+ZZ5->ZZ5_PSTP10+ZZ5->ZZ5_PSTP11+ZZ5->ZZ5_PSTP12)/ZZ5->ZZ5_PSTMP
				ElseIf ZZ5->ZZ5_LINHAP=="300" //CONVERSION  // 1-PRODUCAO  2-EFICIENCIA  3-SUCATA PRODUTO  4-SUCATA BOBINA
					nSPOIDIA := nSPOIDIA + (ZZ5->ZZ5_PSSP1+ZZ5->ZZ5_PSSP2+ZZ5->ZZ5_PSSP3+ZZ5->ZZ5_PSSP4+ZZ5->ZZ5_PSSP5+ZZ5->ZZ5_PSSP6+ZZ5->ZZ5_PSSP7+ZZ5->ZZ5_PSSP8+ZZ5->ZZ5_PSSP9+ZZ5->ZZ5_PSSP10+ZZ5->ZZ5_PSSP11+ZZ5->ZZ5_PSSP12)/ZZ5->ZZ5_PSTMP
					nSPOIDIA := nSPOIDIA + (ZZ5->ZZ5_PSSB1+ZZ5->ZZ5_PSSB2+ZZ5->ZZ5_PSSB3+ZZ5->ZZ5_PSSB4+ZZ5->ZZ5_PSSB5+ZZ5->ZZ5_PSSB6+ZZ5->ZZ5_PSSB7+ZZ5->ZZ5_PSSB8+ZZ5->ZZ5_PSSB9+ZZ5->ZZ5_PSSB10+ZZ5->ZZ5_PSSB11+ZZ5->ZZ5_PSSB12)/ZZ5->ZZ5_PSTMPB
					nPSTMPCP := ZZ5->ZZ5_PSTMP
					AADD(aCONV,{ZZ5->ZZ5_MAQ,ZZ5->ZZ5_PRODUC,ZZ5->ZZ5_META,ZZ5->ZZ5_HORAPR,ZZ5->ZZ5_OBSFIM})
				Endif
				//-*
				If ZZ5->ZZ5_LINHAP=="400" //BAGGER
					nSPOIDIA := nSPOIDIA + (ZZ5->ZZ5_PSTP1+ZZ5->ZZ5_PSTP2+ZZ5->ZZ5_PSTP3+ZZ5->ZZ5_PSTP4+ZZ5->ZZ5_PSTP5+ZZ5->ZZ5_PSTP6+ZZ5->ZZ5_PSTP7+ZZ5->ZZ5_PSTP8+ZZ5->ZZ5_PSTP9+ZZ5->ZZ5_PSTP10+ZZ5->ZZ5_PSTP11+ZZ5->ZZ5_PSTP12)/ZZ5->ZZ5_PSTMP
					AADD(aBAGG,{ZZ5->ZZ5_MAQ,ZZ5->ZZ5_PRODUC,ZZ5->ZZ5_OBSFIM})
					nPRODTOTAL := nPRODTOTAL+ZZ5->ZZ5_PRODUC
				Endif
				//-*
				If ZZ5->ZZ5_LINHAP=="999"
					nSPOIDIA := nSPOIDIA + (ZZ5->ZZ5_SUCLAB/nPSTMPCP)
				Endif
				//-*
				DbSkip()
			Enddo
			//-*
			nSPOIMES := nSPOIMES+nSPOIDIA
			nSPOIDIA := (nSPOIDIA/(nSPOIDIA+nPRODTOTAL))*100
			nPRODMES := nPRODMES + nPRODTOTAL
			nSPOIMES := (nSPOIMES/(nSPOIMES+nPRODMES))*100
			aESTOQUE := {}
			aLIBPROD := {}
			//-*
			dbSelectArea("SD3")
			dbSetOrder(6)
			If DbSeek(xFilial("SD3")+DTOS(M->ZZ5_DATA))
				Do While SD3->D3_EMISSAO == M->ZZ5_DATA 
  	               If SD3->D3_CF == "PR0" .AND. EMPTY(D3_ESTORNO)			
					 If Empty(aLIBPROD)
						AADD(aLIBPROD,{SD3->D3_COD,SD3->D3_QUANT})
					 Else
						If aSCAN(aLIBPROD,{|aval| aval[1] == SD3->D3_COD}) == 0
							AADD(aLIBPROD,{SD3->D3_COD,SD3->D3_QUANT})
						Else
							aLIBPROD[aSCAN(aLIBPROD,{|aval| aval[1] == SD3->D3_COD}),2]:=aLIBPROD[aSCAN(aLIBPROD,{|aval| aval[1] == SD3->D3_COD}),2]+SD3->D3_QUANT
						Endif
					Endif    
				   Endif
				   dbSkip()
				Enddo
			Endif
			//-*
			dbSelectArea("SB2")

*-----------------------------------------*
*Alterado por J.Francisco em 17/01/11 - A024/10 *
*-----------------------------------------*

_cQuery	:=	" Select B1_COD,BM_A_TIPO,BM_GRUPO,B2_COD  from " + RetSqlName("SB1") + " SB1 "
_cQuery	+=	" Inner Join " + RetSqlName("SBM") + " SBM on BM_A_TIPO = 'T'  and BM_GRUPO = B1_GRUPO and BM_FILIAL = B1_FILIAL "
_cQuery	+=	" Inner Join " + RetSqlName("SB2") + " SB2 on B1_LOCAL  = '01' and B2_COD   = B1_COD   and B2_FILIAL = B1_FILIAL "
_cQuery	+=	" Where "
_cQuery	+=	" B1_FILIAL = '"+ _cFilial + "' AND "
_cQuery	+=	" SB1.D_E_L_E_T_ <> '*' AND "
_cQuery	+=	" SBM.D_E_L_E_T_ <> '*' AND "
_cQuery	+=	" SB2.D_E_L_E_T_ <> '*' AND "
_cQuery	+=	" order by B1_COD "

_cQuery	:= changequery(_cQuery)

dbUseArea( .T., 'TOPCONN', TCGENQRY(,,_cQuery), 'TRB', .F., .T.)

DbSelectarea("TRB")
DbGotop()

_cCodSB1 := TRB->B1_COD
_cGrupo  := TRB->BM_GRUPO

DbCloseArea()

DbSelectarea("SB2")
			If DbSeek(xFilial("SB2")+_cCodSB1)
				Do While Posicione("SBM",1,xFilial("SBM") + _cGrupo , "BM_A_TIPO") == "T"
*-----------------------------------------*
					If SB2->B2_LOCAL <> "01"
						DbSkip()
						Loop
					Endif
					//-*
					dbSelectArea("SB1")
					DbSeek(xFilial("SB1")+SB2->B2_COD)
					//-*
					dbSelectArea("SB2")
					If SB1->B1_TIPO <> "PA"
						DbSkip()
						Loop
					Endif
					//-*
					nSALDO :=CalcEst(SB2->B2_COD,"01",M->ZZ5_DATA)
					//-*
					If !Empty(aLIBPROD)
						If aSCAN(aLIBPROD,{|aval| aval[1] == SB2->B2_COD}) <> 0
							nSALDO := nSALDO[1] + aLIBPROD[aSCAN(aLIBPROD,{|aval| aval[1] == SB2->B2_COD}),2]
						Else
							nSALDO :=nSALDO[1]
						Endif
					Else
						nSALDO :=nSALDO[1]
					Endif
					//-*
					dbSelectArea("SD2")
					If DbSeek(xFilial("SD2")+DTOS(M->ZZ5_DATA))
						Do While SD2->D2_EMISSAO == M->ZZ5_DATA
							
							DbSelectArea("SF4")  //Marion 16/04/03
							DbSetOrder(1)
                            DbSeek(xFilial("SF4")+SD2->D2_TES)							
							
							If SD2->D2_COD == SB2->B2_COD .and. SF4->F4_ESTOQUE == "S"
								nSALDO := nSALDO - SD2->D2_QUANT
							Endif
							dbSelectArea("SD2")
							DbSkip()
						Enddo
					Endif
					//-*
					dbSelectArea("SD3")
					If DbSeek(xFilial("SD3")+DTOS(M->ZZ5_DATA))
						Do While SD3->D3_EMISSAO == M->ZZ5_DATA
							If SUBS(SD3->D3_CF,2,2)<>"R0"
								If SD3->D3_COD == SB2->B2_COD .AND. SD3->D3_TM >= "500"
									nSALDO := nSALDO - SD3->D3_QUANT
								ElseIf SD3->D3_COD == SB2->B2_COD .AND. SD3->D3_TM < "500"
									nSALDO := nSALDO + SD3->D3_QUANT
								Endif
							Endif
							DbSkip()
						Enddo
					Endif
					dbSelectArea("SB2")
					//-*
					If !EMPTY(nSALDO)
						AADD(aESTOQUE,{SB1->B1_COD,SB1->B1_DESC,nSALDO,0.000})
					Endif
					//-*
					DbSkip()
				Enddo
			Endif
			//-*
			dbSelectArea("ZZ6")
			If dbSeek(xFilial("ZZ6")+DTOS(M->ZZ5_DATA))
				Do While ZZ6->ZZ6_DATA == M->ZZ5_DATA
					If aSCAN(aESTOQUE,{|aval| aval[1] == ZZ6->ZZ6_COD}) == 0
						dbSelectArea("SB1")
						DbSeek(xFilial("SB1")+ZZ6->ZZ6_COD)
						dbSelectArea("ZZ6")
						AADD(aESTOQUE,{ZZ6->ZZ6_COD,SB1->B1_DESC,0.000,(ZZ6->ZZ6_QUANT/1000)})
					Else
						aESTOQUE[aSCAN(aESTOQUE,{|aval| aval[1] == ZZ6->ZZ6_COD}),4] := (ZZ6->ZZ6_QUANT/1000)
					Endif
					//-*
					dbSkip()
				Enddo
			Endif
			dbSelectArea("ZZ5")
			//-*
			nSH  := 0
			nLN  := 0
			aCP  := { }
			aBG  := { }
			//-*
			For I := 1 to Len(aSHELL)
				nSH := nSH+aSHELL[I,1]
			Next
			//-*
			For I := 1 to Len(aLINER)
				nLN := nLN+aLINER[I,1]
			Next
			//-*
			For I := 1 to Len(aCONV)
				If aSCAN(aCP,{|aval| aval[1] == aCONV[I,1]}) == 0
					AADD(aCP,{aCONV[I,1],aCONV[I,2],aCONV[I,3],aCONV[I,4]})
				Else
					aCP[aSCAN(aCP,{|aval| aval[1] == aCONV[I,1]}),2]:=aCP[aSCAN(aCP,{|aval| aval[1] == aCONV[I,1]}),2]+aCONV[I,2]
					aCP[aSCAN(aCP,{|aval| aval[1] == aCONV[I,1]}),4]:=aCP[aSCAN(aCP,{|aval| aval[1] == aCONV[I,1]}),4]+aCONV[I,4]
				Endif
				//-*
			Next
			//-* INICIO DE IMPRESSAO DO RELATORIO
			fCabec()
			//-*
			For I := 1 to Len(aBAGG)
				If aSCAN(aBG,{|aval| aval[1] == aBAGG[I,1]}) == 0
					AADD(aBG,{aBAGG[I,1],aBAGG[I,2]})
				Else
					aBG[aSCAN(aBG,{|aval| aval[1] == aBAGG[I,1]}),2]:=aBG[aSCAN(aBG,{|aval| aval[1] == aBAGG[I,1]}),2]+aBAGG[I,2]
				Endif
			Next
			//-*
			For I := 1 to Len(aBG)
				If I == 1
					@ li,001 PSay "╨"+TRANSFORM(nSH,"@E 999,999,999")
					@ li,014 PSay "╨"+TRANSFORM(nLN,"@E 999,999,999")
				Else
					@ li,001 PSay "╨            "
					@ li,014 PSay "╨            "
				Endif
				//-*
				@ li,027 PSay "╨ #"+TRANSFORM(I,"9")+"  "+TRANSFORM(aCP[I,2],"@E 999,999,999")
				@ li,046 PSay "╨   "+TRANSFORM((aCP[I,2]/((aCP[I,3]*aCP[I,4])*3))*100,"999")+"%"
				@ li,056 PSay "╨   "+TRANSFORM(aCP[I,4],"99")
				@ li,065 PSay "╨ "+TRANSFORM(nSPOIDIA,"@E 999.99")+"%"
				@ li,074 PSay "╨  "+TRANSFORM(aBG[I,2],"@E 999,999,999")+"  ╨"
				li:=li+1
				@ li,001 PSay "╨            ╨            ╨                  ╨         ╨        ╨        ╨               ╨"
				li:=li+1
			Next
			@ li,001 PSay "__________________________________________________________________________________________"
			li:=li+1
			@ li,001 PSay "╨                                            ╨  T O T A L S     ╨ "+TRANSFORM(nSPOIDIA,"@E 999.99")+"%╨  "+TRANSFORM(nPRODTOTAL,"@E 999,999,999")+"  ╨"
			li:=li+1
			@ li,001 PSay "╨                                            _____________________________________________"
			li:=li+1
			@ li,001 PSay "╨                                                                                        ╨"
			li:=li+1
			@ li,001 PSay "╨ Mains Problems:"
			@ li,090 PSay "╨"
			li:=li+1
			@ li,001 PSay "╨                                                                                        ╨"
			li:=li+1
			@ li,001 PSay "╨ Month To Date: _____________ ______________                                            ╨"
			li:=li+1
			@ li,001 PSay "╨                ╨ Spoilage ╨ ╨ Production  ╨                                            ╨"
			li:=li+1
			@ li,001 PSay "╨                ╨ "+TRANSFORM(nSPOIMES,"@E 999.99")+"%  ╨ ╨ "+TRANSFORM(nPRODMES,"@E 999,999,999")+" ╨"
			@ li,090 PSay "╨"
			li:=li+1
			@ li,001 PSay "╨                ____________ _______________                                            ╨"
			li:=li+1
			@ li,001 PSay "╨                                                                                        ╨"
			li:=li+1
			@ li,001 PSay "╨                                                            Inventory Todays Production ╨"
			li:=li+1
			//-*
			nTOT := 0
			nTOTPROD := 0
			For I := 1 To Len(aESTOQUE)
				@ li,001 PSay "╨ "+SUBS(aESTOQUE[I,2],1,50)+"   "+TRANSFORM(aESTOQUE[I,3],"@E 999,999,999.999")+"   "+TRANSFORM(aESTOQUE[I,4],"@E 999,999,999.999")+" ╨"
				li:=li+1
				@ li,001 PSay "╨                                                                                        ╨"
				li:=li+1
				nTOT:=nTOT+aESTOQUE[I,3]
				nTOTPROD := nTOTPROD + aESTOQUE[I,4]
			Next
//			@ li,001 PSay "╨                                        T O T A L S : "+TRANSFORM(nTOT,"@E 999,999,999.999")+"   "+TRANSFORM(nPRODTOTAL/1000,"@E 999,999,999.999")+" ╨"
//			@ li,001 PSay "╨                                        T O T A L S : "+TRANSFORM(nTOT,"@E 999,999,999.999")+"   "+TRANSFORM(nTOTPROD/1000,"@E 999,999,999.999")+" ╨"
			@ li,001 PSay "╨                                        T O T A L S : "+TRANSFORM(nTOT,"@E 999,999,999.999")+"   "+TRANSFORM(nTOTPROD,"@E 999,999,999.999")+" ╨"
			li:=li+1
			@ li,001 PSay "╨                                                                                        ╨"
			li:=li+1
			@ li,001 PSay "__________________________________________________________________________________________"
			//-*
			Eject
		Endif
		//-*
		If ZZ5->ZZ5_LINHAP=="100" //SHELL  // 1-PRODUCAO  2-EFICIENCIA  3-SUCATA PRODUTO  4-SUCATA BOBINA
			nSPOIMES := nSPOIMES + (ZZ5->ZZ5_PSSP1+ZZ5->ZZ5_PSSP2+ZZ5->ZZ5_PSSP3+ZZ5->ZZ5_PSSP4+ZZ5->ZZ5_PSSP5+ZZ5->ZZ5_PSSP6+ZZ5->ZZ5_PSSP7+ZZ5->ZZ5_PSSP8+ZZ5->ZZ5_PSSP9+ZZ5->ZZ5_PSSP10+ZZ5->ZZ5_PSSP11+ZZ5->ZZ5_PSSP12)/ZZ5->ZZ5_PSTMP
			nSPOIMES := nSPOIMES + (ZZ5->ZZ5_PSSB1+ZZ5->ZZ5_PSSB2+ZZ5->ZZ5_PSSB3+ZZ5->ZZ5_PSSB4+ZZ5->ZZ5_PSSB5+ZZ5->ZZ5_PSSB6+ZZ5->ZZ5_PSSB7+ZZ5->ZZ5_PSSB8+ZZ5->ZZ5_PSSB9+ZZ5->ZZ5_PSSB10+ZZ5->ZZ5_PSSB11+ZZ5->ZZ5_PSSB12)/ZZ5->ZZ5_PSTMPB
		ElseIf ZZ5->ZZ5_LINHAP=="200" //LINER  // 1-PRODUCAO  2-EFICIENCIA  3-SUCATA PRODUTO
			nSPOIMES := nSPOIMES + (ZZ5->ZZ5_PSTP1+ZZ5->ZZ5_PSTP2+ZZ5->ZZ5_PSTP3+ZZ5->ZZ5_PSTP4+ZZ5->ZZ5_PSTP5+ZZ5->ZZ5_PSTP6+ZZ5->ZZ5_PSTP7+ZZ5->ZZ5_PSTP8+ZZ5->ZZ5_PSTP9+ZZ5->ZZ5_PSTP10+ZZ5->ZZ5_PSTP11+ZZ5->ZZ5_PSTP12)/ZZ5->ZZ5_PSTMP
		ElseIf ZZ5->ZZ5_LINHAP=="300" //CONVERSION  // 1-PRODUCAO  2-EFICIENCIA  3-SUCATA PRODUTO  4-SUCATA BOBINA
			nSPOIMES := nSPOIMES + (ZZ5->ZZ5_PSSP1+ZZ5->ZZ5_PSSP2+ZZ5->ZZ5_PSSP3+ZZ5->ZZ5_PSSP4+ZZ5->ZZ5_PSSP5+ZZ5->ZZ5_PSSP6+ZZ5->ZZ5_PSSP7+ZZ5->ZZ5_PSSP8+ZZ5->ZZ5_PSSP9+ZZ5->ZZ5_PSSP10+ZZ5->ZZ5_PSSP11+ZZ5->ZZ5_PSSP12)/ZZ5->ZZ5_PSTMP
			nSPOIMES := nSPOIMES + (ZZ5->ZZ5_PSSB1+ZZ5->ZZ5_PSSB2+ZZ5->ZZ5_PSSB3+ZZ5->ZZ5_PSSB4+ZZ5->ZZ5_PSSB5+ZZ5->ZZ5_PSSB6+ZZ5->ZZ5_PSSB7+ZZ5->ZZ5_PSSB8+ZZ5->ZZ5_PSSB9+ZZ5->ZZ5_PSSB10+ZZ5->ZZ5_PSSB11+ZZ5->ZZ5_PSSB12)/ZZ5->ZZ5_PSTMPB
			nPSTMPCP := ZZ5->ZZ5_PSTMP
		Endif
		//-*
		If ZZ5->ZZ5_LINHAP=="400" //BAGGER
			nSPOIMES := nSPOIMES + (ZZ5->ZZ5_PSTP1+ZZ5->ZZ5_PSTP2+ZZ5->ZZ5_PSTP3+ZZ5->ZZ5_PSTP4+ZZ5->ZZ5_PSTP5+ZZ5->ZZ5_PSTP6+ZZ5->ZZ5_PSTP7+ZZ5->ZZ5_PSTP8+ZZ5->ZZ5_PSTP9+ZZ5->ZZ5_PSTP10+ZZ5->ZZ5_PSTP11+ZZ5->ZZ5_PSTP12)/ZZ5->ZZ5_PSTMP
			nPRODMES := nPRODMES + ZZ5->ZZ5_PRODUC
		Endif
		//-*
		If ZZ5->ZZ5_LINHAP=="999"
			nSPOIMES := nSPOIMES + (ZZ5->ZZ5_SUCLAB/nPSTMPCP)
		Endif
		//-*
		dbSelectArea("ZZ5")
		DbSkip()
	Else
		dbSelectArea("ZZ5")	
		DbSkip()
	Endif
Enddo


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Devolve as ordens originais do arquivo                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//RetIndex("ZZ5")
//RetIndex("SH2")
//RetIndex("SH1")
//Set Filter to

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

Static Function fCabec()
li:=0
@ li,001 PSay AVALIMP(80)
li:=li+1
@ li,001 PSay PADC("CROWN EMBALAGENS DA AMAZONIA LTDA.",80)
li:=li+2
@ li,001 PSay PADC("ARACAJU ENDLINE DAILY PRODUCTION REPORT - PLANT 411",80)
li:=li+1
@ li,001 PSay "Production Date: "+STRZERO(MONTH(M->ZZ5_DATA),2)+"/"+STRZERO(DAY(M->ZZ5_DATA),2)+"/"+STRZERO(YEAR(M->ZZ5_DATA),4)
li:=li+1
@ li,001 PSay "__________________________________________________________________________________________"
li:=li+1
@ li,001 PSay "╨SHELL PRESS ╨LINERS      ╨CONVERSION PRESSES╨EFICIENCY╨Sch.Hrs.╨SPOILAGE╨GOOD PRODUCTION╨"
li:=li+1
@ li,001 PSay "__________________________________________________________________________________________"
li:=li+1
Return(nil)

//         1         2         3         4         5         6         7         8         9
//123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//иммммммммммммкммммммммммммкммммммммммммммммммкмммммммммкммммммммкммммммммкммммммммммммммм╩
//╨SHELL PRESS ╨LINERS      ╨CONVERSION PRESSES╨EFICIENCY╨Sch.Hrs.╨SPOILAGE╨GOOD PRODUCTION╨
//лммммммммммммнммммммммммммнммммммммммммммммммнмммммммммнммммммммнммммммммнммммммммммммммм╧
//╨999,999,999 ╨999,999,999 ╨ #1  999,999,999  ╨   999%  ╨   99   ╨ 999,99%╨  999,999,999  ╨
//гддддддддддддвддддддддддддвддддддддддддддддддвдддддддддвддддддддвддддддддвддддддддддддддд╤
//╨999,999,999 ╨999,999,999 ╨     999,999,999  ╨   999%  ╨  99    ╨ 999,99%╨  999,999,999  ╨
//гддддддддддддпддддддддддддпддддддддддддддддддвдддддддддпддддддддвддддддддвддддддддддддддд╤
//╨                                            ╨  T O T A L S     ╨ 999,99%╨  999,999,999  ╨
//╨                                            хммммммммммммммммммйммммммммйммммммммммммммм╧
//╨ Main Problems:                                                                         ╨
//╨                                                            Inventory Todays Production ╨
//╨ 12345678901234567890123456789012345678901234567890   999,999,999.999   999,999,999.999 ╨
//╨                                        T O T A L S : 999,999,999.999   999,999,999.999 ╨
//хмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪

*-----------------------------------------*
*Alterado por J.Francisco em 17/01/11 - A024/10 *
*-----------------------------------------*
Static Function VldPerg() 
_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := cPerg
aRegs := {}
For i:=1 to Len(aRegs)
  If !dbSeek(cPerg+aRegs[i,2])
	RecLock("SX1",.T.)
	For j:=1 to FCount()
      If j <= Len(aRegs[i])
		FieldPut(j,aRegs[i,j])
	  Endif
	Next
	MsUnlock()
  Endif
Next
dbSelectArea(_sAlias)

Return
*---------------------------------------*