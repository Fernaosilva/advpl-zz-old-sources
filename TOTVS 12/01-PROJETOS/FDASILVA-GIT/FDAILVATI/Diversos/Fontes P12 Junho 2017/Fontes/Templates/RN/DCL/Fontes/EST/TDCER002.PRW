/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³ TDCER002 ³ Autor ³ TI0941 - ANTONIO CORD.³ Data ³   12/99  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Relatorio de Saidas Diarias por Local                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Solicit.  ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Arquivos  ³ SD2                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³UpDate    ³ Template                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
#include "rwmake.ch"
Template Function TDCER002()
Local I:=0, J:=0
Local nTamSX1   := Len(SX1->X1_GRUPO)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva a integridade dos Arqquivos. //Define variaveis
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private _cArea    := Alias()
Private _nRec     := Recno()
Private _cInd     := IndexOrd()
Private nLinha    :=66
Private nDev20G   :=0
Private nDevFis   :=0
Private nTSaiFis  :=0
Private nTDevFis  :=0
Private nTLiqFis  :=0
Private nTSai20G  :=0
Private nTDev20G  :=0
Private nTLiq20G  :=0
Private nTamanho  := "M"
Private nLimite   := 132
Private cDesc1    := PadC("Este programa tem como objetivo imprimir o relatorio de   ",74)
Private cDesc2    := PadC("quantidades de saidas conforme dia informado.             ",74)
Private cDesc3    := PadC("Especifico                                                ",74)
Private wnrel     :="CER002"
Private _cPerg    :="CER002"
Private nomeprog  := "TDCER002"
Private nLastkey  :=  0
Private cString   := "SD2"
Private lContinua := .T.
Private _aRegs    :={}
Private cTitulo   := PadC("Estoque por Cessionario",74)
Private ctitulo2  := "Posicao de Saidas por Cessionaria na data de: "
Private Cabec1    :="                                                 |      F I S C A L   ( LITROS )        |          20 G R A U S  ( LITROS )        |"
Private cabec2    :="Local                 Produto                    |     SAIDA      DEVOLUCAO    LIQUIDO  |     SAIDA       DEVOLUCAO      LIQUIDO   |"
Private cLocal    :=""
Private aTotPro   :={}
Private m_pag:=   1
Private aReturn   := {"Branco",1,"Comercial",2,2,1,"",1}
CHKTEMPLATE("DCLEST")
//                 XX-XXXXXXXXXXXXXXXXX  XXXX - XXXXXXXXXXXXXXXXXXXX 999,999,999  999,999,999  999,999,999   999,999,999   999,999,999    999,999,999
//1  4                  23     30                   51           64           77            91            105            120


aAdd(_aRegs,{_cPerg,"01","Data Saida em .... ?","","","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"02","De Local.......... ?","","","mv_ch2","C",02,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"03","Ate Local ........ ?","","","mv_ch3","C",02,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"04","De Produto........ ?","","","mv_ch4","C",10,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SB1","",""})
aAdd(_aRegs,{_cPerg,"05","Ate Produto....... ?","","","mv_ch5","C",10,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SB1","",""})
For i:=1 to Len(_aRegs)
    If ! SX1->(dbSeek(PADR(_cPerg,nTamSX1)+_aRegs[i,2]))
        RecLock("SX1",.T.)
        For j:=1 to FCount()
            If j <= Len(_aRegs[i])
                FieldPut(j,_aRegs[i,j])
            Endif
        Next
        MsUnlock()
    Endif
Next

pergunte(_cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(cString,wnrel,_cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F.,.F.,.F.,nTamanho,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)
If nLastKey == 27
	Return
Endif

_aStruc := {}
AaDd(_aStruc,{ "FILIAL"   , "C" , 2,0 })
aTam := TamSX3("B2_COD")
AaDd(_aStruc,{ "COD" , "C" , aTam[1],aTam[2] })
aTam := TamSX3("B2_LOCAL")
AaDd(_aStruc,{ "LOCAL1" , "C" , aTam[1],aTam[2] })
aTam := TamSX3("D2_EMISSAO")
AaDd(_aStruc,{ "EMISSAO" , "D" , aTam[1],aTam[2] })
aTam := TamSX3("D2_QUANT")
AaDd(_aStruc,{ "SAIDAS" , "N" , aTam[1],aTam[2] })
AaDd(_aStruc,{ "EQUALI" , "N" , aTam[1],aTam[2] })


_cArqTrb := Criatrab(_aStruc,.T.)
dbUseArea(.T.,,_cArqTrb,"TRB",.F.,.F.)
IndRegua("TRB",_cArqTrb,"LOCAL1+COD",,,"Selecionando Registros...")


RptStatus({|| RptDetail()})
Return

Static Function RptDetail()
Local I:=0
DBSELECTAREA("SD2")
DBSETORDER(5)
DBSEEK(XFILIAL()+DTOS(MV_PAR01-5),.T.)
SetRegua(RecCount())
While ! Eof() .AND. xFilial("SD2") == SD2->D2_FILIAL .AND. SD2->D2_EMISSAO <= (MV_PAR01)
	
	IncRegua()
	
	IF SD2->D2_LOCAL < MV_PAR02  .OR. SD2->D2_LOCAL > MV_PAR03
		DBSKIP()
		LOOP
	ENDIF
	
	IF SD2->D2_COD < MV_PAR04 .OR.  SD2->D2_COD > MV_PAR05
		DBSKIP()
		LOOP
	ENDIF
	
	DbSelectArea("SF2")
	DbSetOrder(1)
	DbSeek(xFilial()+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA)
	IF SF2->F2_EMISSAO <> MV_PAR01 .AND. SF2->F2_X_DATA <> MV_PAR01
		DbSelectArea("SD2")
		DbSkip()
		Loop
	Endif
	
	SB1->(DBSEEK(XFILIAL()+SD2->D2_COD))
	IF SF4->(DBSEEK(XFILIAL()+SD2->D2_TES)) .AND. SF4->F4_ESTOQUE=='S'
	ELSE
		DBSELECTAREA("SD2")
		DBSKIP()
		LOOP
	ENDIF
	
	
	IF SB1->B1_X_REQUI <> "S"
		//PRODUTO NAO COMPOSTO POR ESTRUTURA
		DBSELECTAREA("TRB")
		IF ! DBSEEK(SD2->D2_LOCAL+SD2->D2_COD)
			RECLOCK("TRB",.T.)
			TRB->COD    :=SD2->D2_COD
			TRB->EMISSAO:=SD2->D2_EMISSAO
			TRB->LOCAL1 :=SD2->D2_LOCAL
			TRB->SAIDAS :=SD2->D2_QUANT
			IF ! EMPTY(SF2->F2_X_DATA)
				TRB->EQUALI :=SD2->D2_X_QTD1
			ENDIF
		ELSE
			RECLOCK("TRB",.F.)
			TRB->SAIDAS:=TRB->SAIDAS + SD2->D2_QUANT
			IF ! EMPTY(SF2->F2_X_DATA)
				TRB->EQUALI:=TRB->EQUALI + SD2->D2_X_QTD1
			ENDIF
		ENDIF
	ELSE
		
		// PRODUTO COMPOSTO  POR ESTRUTURA
		DBSELECTAREA("SG1")
		DBORDERNICKNAME("DCLSG1_01")
		DBSEEK(XFILIAL()+SD2->D2_COD+DTOS(SD2->D2_EMISSAO),.T.)
		dFim:=SG1->G1_FIM
		WHILE SD2->D2_COD == SG1->G1_COD .AND. ! EOF() .AND. dFim == SG1->G1_FIM
			DBSELECTAREA("TRB")
			_SEQ:=SUBSTR(SG1->G1_TRT,3,1)
			_QTD:="SD2->D2_X_QTD"+_SEQ
			DBSELECTAREA("TRB")
			IF ! DBSEEK(SD2->D2_LOCAL+SG1->G1_COMP)
				RECLOCK("TRB",.T.)
				TRB->COD    :=SG1->G1_COMP
				TRB->EMISSAO:=SD2->D2_EMISSAO
				TRB->LOCAL1  :=SD2->D2_LOCAL
				TRB->SAIDAS:=SD2->D2_QUANT*SG1->G1_QUANT
				IF ! EMPTY(SF2->F2_X_DATA)
					TRB->EQUALI:=&(_QTD)
				ENDIF
			ELSE
				RECLOCK("TRB",.F.)
				TRB->SAIDAS:=TRB->SAIDAS + SD2->D2_QUANT*SG1->G1_QUANT
				IF ! EMPTY(SF2->F2_X_DATA)
					TRB->EQUALI:=TRB->EQUALI+&(_QTD)
				ENDIF
			ENDIF
			MSUNLOCK()
			DBSELECTAREA("SG1")
			DBSKIP()
		ENDDO
	ENDIF
	DBSELECTAREA("SD2")
	DBSKIP()
ENDDO

DBSELECTAREA("TRB")
DBGOTOP()
ctitulo2  := "Posicao de Saidas por Cessionaria na data de: "+DTOC(MV_PAR01)
WHILE ! EOF()
	
	If nLinha > 60
		nLinha :=1
		cabec(ctitulo2,cabec1,cabec2,nomeprog,ntamanho)
		nLinha:=nLinha+8
	EndIf
	DBSELECTAREA("TRB")
	@ nLinha,00 PSAY TRB->LOCAL1+"-"+IIF(LB6->(DBSEEK(XFILIAL()+TRB->LOCAL1)),LB6->LB6_NREDUZ,"")
	cLocal:=TRB->LOCAL1
	WHILE cLocal == TRB->LOCAL1 .AND. ! EOF()
		DBSELECTAREA("SD1")
		DBSETORDER(7)
		IF DBSEEK(XFILIAL()+TRB->COD+TRB->LOCAL1+DTOS(MV_PAR01))
			WHILE TRB->COD == SD1->D1_COD .AND. TRB->LOCAL1 == SD1->D1_LOCAL .AND. SD1->D1_DTDIGIT == MV_PAR01
				IF SD1->D1_TIPO == "D"
					nDevFis:=nDevFis + SD1->D1_QUANT
					IF SD1->D1_X_ATUTQ=='S'
						nDev20G:=nDev20g + SD1->D1_X_QTD1
					ENDIF
				ENDIF
				DBSKIP()
			ENDDO
		ENDIF
		
		If nlinha > 60
			nlinha :=1
			cabec(ctitulo2,cabec1,cabec2,nomeprog,ntamanho)
			nLinha:=nLinha+1
			@LI,00 PSAY TRB->LOCAL1+"-"+IIF(LB6->(DBSEEK(XFILIAL()+TRB->LOCAL1)),LB6->LB6_NREDUZ,"")
		EndIf
		SB1->(DBSEEK(XFILIAL()+TRB->COD))
		
		@nLinha,023 PSAY ALLTRIM(SUBSTR(TRB->COD,1,4))+" - "+substr(SB1->B1_DESC,1,20)
		
		@nLinha,051 PSAY TRB->SAIDAS  PICTURE "@E 999,999,999"
		@nLinha,064 PSAY nDevFis       PICTURE "@E 999,999,999"
		@nLinha,077 PSAY (TRB->SAIDAS-nDevFis) PICTURE "@E 999,999,999"
		
		@nLinha,091 PSAY TRB->EQUALI PICTURE "@E 999,999,999"
		@nLinha,105 PSAY nDev20G       PICTURE "@E 999,999,999"
		@nLinha,120 PSAY (TRB->EQUALI-nDev20G) PICTURE "@E 999,999,999"
		
		nPos := aScan(aTotPro,{ |X| X[1] == TRB->COD })
		if nPos == 0
			Aadd(aTotPro,{TRB->COD,SB1->B1_DESC,TRB->SAIDAS,nDevFis,(TRB->SAIDAS-nDevFis),TRB->EQUALI,nDev20G,(TRB->EQUALI-nDev20G)})
		else
			aTotPro[nPos,3] := aTotPro[nPos,3] + TRB->SAIDAS
			aTotPro[nPos,4] := aTotPro[nPos,4] + nDevFis
			aTotPro[nPos,5] := aTotPro[nPos,5] + (TRB->SAIDAS-nDevFis)
			aTotPro[nPos,6] := aTotPro[nPos,6] + TRB->EQUALI
			aTotPro[nPos,7] := aTotPro[nPos,7] + nDev20G
			aTotPro[nPos,8] := aTotPro[nPos,8] + (TRB->EQUALI-nDev20G)
		Endif
		nDevFis:=0
		nDev20g:=0
		DBSELECTAREA("TRB")
		DBSKIP()
		nLinha:=nLinha+1
	ENDDO
	nLinha:=nLinha+2
ENDDO
If nLinha > 55
	nLinha :=1
	cabec(ctitulo2,cabec1,cabec2,nomeprog,ntamanho)
	nLinha:=nLinha+1
EndIf

@nLinha,000 PSAY "Totais dos Produtos"
for i:=1 to len(aTotPro)
	@nlinha,023 PSAY ALLTRIM(SUBSTR(aTotPro[i,1],1,04))+" - "+ALLTRIM(SUBSTR(aTotPro[i,2],1,20))
	@nlinha,051 PSAY aTotPro[i,3] PICTURE "@E 999,999,999"
	@nlinha,064 PSAY aTotPro[i,4] PICTURE "@E 999,999,999"
	@nlinha,077 PSAY aTotPro[i,5] PICTURE "@E 999,999,999"
	@nlinha,091 PSAY aTotPro[i,6] PICTURE "@E 999,999,999"
	@nlinha,105 PSAY aTotPro[i,7] PICTURE "@E 999,999,999"
	@nlinha,120 PSAY aTotPro[i,8] PICTURE "@E 999,999,999"
	
	nLinha:=nLinha+1
	nTSaiFis:=nTSaiFis+aTotPro[i,3]
	nTDevFis:=nTDevFis+aTotPro[i,4]
	nTLiqFis:=nTLiqFis+aTotPro[i,5]
	nTSai20G:=nTSai20G+aTotPro[i,6]
	nTDev20G:=nTDev20G+aTotPro[i,7]
	nTLiq20G:=nTLiq20G+aTotPro[i,8]
	
next
nLinha:=nLinha+1

@nLinha,023 PSAY "TOTAL GERAL"
@nLinha,051 PSAY nTSaiFis  PICTURE "@E 999,999,999"
@nLinha,064 PSAY nTDevFis  PICTURE "@E 999,999,999"
@nLinha,077 PSAY nTLiqFis  PICTURE "@E 999,999,999"
@nLinha,091 PSAY nTSai20G PICTURE "@E 999,999,999"
@nLinha,105 PSAY nTDev20G  PICTURE "@E 999,999,999"
@nLinha,120 PSAY nTLiq20G  PICTURE "@E 999,999,999"

Roda(0," ",nTamanho)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleta arquivos temporarios e Retorna Indices   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Set device to Screen
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se em disco, desvia para Spool                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5] == 1    // Se Saida para disco, ativa SPOOL
	Set Printer TO
	Commit
	ourspool(wnrel)
Endif
ms_flush()

DBSELECTAREA("TRB")
DBCLOSEAREA()
Ferase(_cArqTrb+OrdBagExt())
Ferase(_cArqTrb+".DBF")


dbSelectArea(_cArea)
dbSetOrder(_cInd)
dbGoto(_nRec)
RETURN

