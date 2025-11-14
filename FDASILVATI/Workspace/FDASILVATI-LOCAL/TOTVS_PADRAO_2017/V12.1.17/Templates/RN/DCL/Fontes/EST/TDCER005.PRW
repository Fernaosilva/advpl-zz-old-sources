/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³ TDCER005 ³ Autor ³ TI0941 - ANTONIO CORD.³ Data ³JULHO/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Relatorio Kardex movimento de estoque Fiscal X Tanque      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Solicit.  ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Arquivos  ³ SB9,SD1,SD2,SD3,SF2                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³UpDate    ³ Especifico Template                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

#include "rwmake.ch"
#INCLUDE "TOPCONN.CH"
Template Function TDCER005()
Local I:=0, J:=0
Local nTamSX1   := Len(SX1->X1_GRUPO)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vari veis utilizadas para parƒmetros              ³
//³ mv_par01  // Data Base                            ³
//³ mv_par02  // De Cessionario                       ³
//³ mv_par03  // Ate Cessionario                      ³
//³ mv_par04  // Produto de                           ³
//³ mv_par05  // Produto Ate.                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Private Tamanho   := "M"
Private Limite    := 132
Private cDesc1    := PadC("Este programa tem como objetivo imprimir o relatorio de   ",74)
Private cDesc2    := PadC("Saldos em Estoque por Cessionario, partindo do ulimo fecha-",74)
Private cDesc3    := PadC("mento e considerando movimentacoes ate a data base. Par.01",74)
Private wnrel     := "CER005"
Private nomeprog  := "TDCER005"
Private nLastkey  :=  0
Private cString   := "SD2"
Private aReturn   := {"Branco",1,"Comercial",2,2,1,"",1}
Private li        :=  66
Private lContinua := .T.
Private m_pag     := 1
Private titulo    := "Relatorio Kardex Movimento de Estoque : "
Private Cabec1    := ""
Private Cabec2    := ""
CHKTEMPLATE("DCLEST")
nSalant:=0
aProduto:={}
_cPerg    :="CER005"
_aRegs    :={}
aAdd(_aRegs,{_cPerg,"01","Data Inicio....... ?","","","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"02","De Local.......... ?","","","mv_ch2","C",02,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"03","Ate Local ........ ?","","","mv_ch3","C",02,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"04","De Produto........ ?","","","mv_ch4","C",15,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SB1","",""})
aAdd(_aRegs,{_cPerg,"05","Ate Produto....... ?","","","mv_ch5","C",15,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SB1","",""})
aAdd(_aRegs,{_cPerg,"06","Data Base Fechamen ?","","","mv_ch6","D",08,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"07","Tipo do Relatorio. ?","","","mv_ch7","N",01,0,0,"C","","mv_par07","Analitico","","","","","Sintetico","","","","","","","","","","","","","","","","","","","","",""})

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


//CHKTEMPLATE("PETROEST")
pergunte(_cPerg,.F.)

dbselectarea("SX1")
dbgotop()
IF DBSEEK(PADR(_cPerg,nTamSX1)+"06")
	RECLOCK("SX1",.F.)
	SX1->X1_CNT01:="'"+DTOC(GetMV("MV_ULMES"))+"'"
	MSUNLOCK()
ENDIF

wnrel := SetPrint(cString,wnrel,_cPerg,Titulo,cDesc1,cDesc2,cDesc3,.F.,.F.,.F.,Tamanho,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)
If nLastKey == 27
	Return
Endif


Processa({|| RunProc() }, "Processa")
Static Function RunProc()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho TRB ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_aStruc := {}
aTam := TamSX3("B2_LOCAL")
AaDd(_aStruc,{ "LOCAL1" , "C" , aTam[1],aTam[2] })
aTam := TamSX3("B2_COD")
AaDd(_aStruc,{ "COD"  ,"C" , aTam[1],aTam[2] })
aTam := TamSX3("B9_DATA")
AaDd(_aStruc,{ "DATA1" , "D" , aTam[1],aTam[2] })
AaDd(_aStruc,{ "TIPO" ,"C" , 1,0 })
AaDd(_aStruc,{ "DADOS","C" , 42,0})
aTam := TamSX3("B2_QATU")
AaDd(_aStruc,{ "QTDSF" , "N" , aTam[1],aTam[2] })
AaDd(_aStruc,{ "QTDST" , "N" , aTam[1],aTam[2] })
AaDd(_aStruc,{ "QTDEF" , "N" , aTam[1],aTam[2] })
AaDd(_aStruc,{ "QTDET" , "N" , aTam[1],aTam[2] })
AaDd(_aStruc,{ "QTDI"  , "N" , aTam[1],aTam[2] })

_cArqTrb := Criatrab(_aStruc,.T.)
dbUseArea(.T.,,_cArqTrb,"TRB",.F.,.F.)
IndRegua("TRB",_cArqTrb,"LOCAL1+COD+DTOS(DATA1)+TIPO",,,"Selecionando Registros...")


aSubtraS:={}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ GRAVA SALDO DE FECHAMENTO                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DBSELECTAREA("SB9")
DBORDERNICKNAME("DCLSB9_01")
IF DBSEEK(xFilial("SB9")+DTOS(MV_PAR06))
	ProcRegua(RecCount())
	WHILE xFilial("SB9") == SB9->B9_FILIAL .AND. DTOS(SB9->B9_DATA) == DTOS(MV_PAR06) .AND. ! EOF()
		IncProc(" Processando Arquivo de Fechamento Estoque SB9")
		SB1->(DBSEEK(XFILIAL()+SB9->B9_COD))
		IF SB9->B9_LOCAL < MV_PAR02 .OR. SB9->B9_LOCAL > MV_PAR03;
			.OR. SB9->B9_COD < MV_PAR04 .OR. SB9->B9_COD > MV_PAR05
			DBSKIP()
			LOOP
		ENDIF
		RECLOCK("TRB",.T.)
		TRB->LOCAL1:=SB9->B9_LOCAL
		TRB->COD  := SB9->B9_COD
		TRB->DATA1:= SB9->B9_DATA
		TRB->DADOS:= "SALDO INICIAL"
		IF MV_PAR07==1
		TRB->TIPO := "1"
        ENDIF
		TRB->QTDI := SB9->B9_QINI
		MSUNLOCK()
		DBSELECTAREA("SB9")
		DBSKIP()
	ENDDO
ELSE
	MsgAlert("Nao Existe Fechamento na Data "+dtoc(MV_PAR06)+" Especificada  Verificar !!!")
ENDIF


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PROCESSAMENTO NOTAS DE SAIDA                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DBSELECTAREA("SD2")
DBSETORDER(5)
ProcRegua(Reccount())
DBSEEK(XFILIAL()+DTOS(MV_PAR01),.T.)
WHILE ! EOF() .AND. SD2->D2_EMISSAO <= DDATABASE .AND. SD2->D2_FILIAL == xFilial("SD2")
	IncProc(" Processando Saidas ")
	IF SD2->D2_COD < MV_PAR04 .OR. SD2->D2_COD > MV_PAR05
		DBSKIP()
		LOOP
	ENDIF
	IF SD2->D2_LOCAL < MV_PAR02 .OR. SD2->D2_LOCAL > MV_PAR03
		DBSKIP()
		LOOP
	ENDIF
	IF (SF4->(DBSEEK(XFILIAL()+SD2->D2_TES))) .AND. SF4->F4_ESTOQUE == 'S'
	ELSE
		DBSKIP()
		LOOP
	ENDIF
	IF SD2->D2_TIPO == 'D' .OR. SD2->D2_TIPO == 'B'
		SA2->(DBSEEK(XFILIAL()+SD2->D2_CLIENTE+SD2->D2_LOJA))
		cCli:=SA2->A2_NREDUZ
	ELSE
		SA1->(DBSEEK(XFILIAL()+SD2->D2_CLIENTE+SD2->D2_LOJA))
		cCli:=SA1->A1_NREDUZ
	ENDIF
	SF2->(DBSETORDER(1))
	(SF2->(DBSEEK(XFILIAL()+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA)))
	DBSELECTAREA("TRB")
	IF MV_PAR07==1
		RECLOCK("TRB",.T.)
		TRB->LOCAL1:= SD2->D2_LOCAL
		TRB->COD   := SD2->D2_COD
		TRB->DATA1 := SD2->D2_EMISSAO
		
		TRB->TIPO  := "4"
		TRB->DADOS := SD2->D2_DOC+" - "+SD2->D2_SERIE+" / "+cCli
		TRB->QTDSF := SD2->D2_QUANT
		TRB->QTDST := SD2->D2_X_QTD1+SD2->D2_X_QTD2+SD2->D2_X_QTD3
	ELSE
		IF DBSEEK(SD2->D2_LOCAL+SD2->D2_COD+DTOS(SD2->D2_EMISSAO))
			RECLOCK("TRB",.F.)
			TRB->QTDSF := TRB->QTDSF+SD2->D2_QUANT
			TRB->QTDST := TRB->QTDST+SD2->D2_X_QTD1+SD2->D2_X_QTD2+SD2->D2_X_QTD3
		ELSE
			RECLOCK("TRB",.T.)
			TRB->LOCAL1:= SD2->D2_LOCAL
			TRB->COD   := SD2->D2_COD
			TRB->DATA1 := SD2->D2_EMISSAO
			TRB->QTDSF := SD2->D2_QUANT
			TRB->QTDST := SD2->D2_X_QTD1+SD2->D2_X_QTD2+SD2->D2_X_QTD3
		ENDIF
	ENDIF
	MSUNLOCK()
	DBSELECTAREA("SD2")
	DBSKIP()
ENDDO


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicio da apuracao das Notas Fiscais de Entrada              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DBSELECTAREA("SD1")
DBSETORDER(6)
ProcRegua(Reccount())
DBSEEK(XFILIAL()+DTOS(MV_PAR01),.T.)
WHILE ! EOF() .AND. SD1->D1_DTDIGIT <= DDATABASE .AND. SD1->D1_FILIAL == xFilial("SD1")
	IncProc(" Processando Entradas ")
	IF SD1->D1_COD < MV_PAR04 .OR. SD1->D1_COD > MV_PAR05
		DBSKIP()
		LOOP
	ENDIF
	
	IF SD1->D1_LOCAL < MV_PAR02 .OR. SD1->D1_LOCAL > MV_PAR03
		DBSKIP()
		LOOP
	ENDIF
	IF (SF4->(DBSEEK(XFILIAL()+SD1->D1_TES))) .AND. SF4->F4_ESTOQUE == 'S'
	ELSE
		DBSKIP()
		LOOP
	ENDIF
	IF SD1->D1_TIPO == 'D'
		SA1->(DBSEEK(XFILIAL()+SD1->D1_FORNECE+SD1->D1_LOJA))
		cCli:=SA1->A1_NREDUZ
	ELSE
		SA2->(DBSEEK(XFILIAL()+SD1->D1_FORNECE+SD1->D1_LOJA))
		cCli:=SA2->A2_NREDUZ
	ENDIF
	DBSELECTAREA("TRB")
	IF MV_PAR07==1
		RECLOCK("TRB",.T.)
		TRB->LOCAL1:= SD1->D1_LOCAL
		TRB->COD   := SD1->D1_COD
		TRB->DATA1 := SD1->D1_DTDIGIT
		TRB->TIPO  := "2"
		TRB->DADOS := SD1->D1_DOC+" - "+SD1->D1_SERIE+" / "+cCli
		TRB->QTDEF := SD1->D1_QUANT
		TRB->QTDET := SD1->D1_X_QTD1
	ELSE
		IF DBSEEK(SD1->D1_LOCAL+SD1->D1_COD+DTOS(SD1->D1_DTDIGIT))
			RECLOCK("TRB",.F.)
			TRB->QTDEF := TRB->QTDEF+SD1->D1_QUANT
			TRB->QTDET := TRB->QTDET+SD1->D1_X_QTD1
		ELSE
			RECLOCK("TRB",.T.)
			TRB->LOCAL1:= SD1->D1_LOCAL
			TRB->COD   := SD1->D1_COD
			TRB->DATA1 := SD1->D1_DTDIGIT
			TRB->QTDEF := SD1->D1_QUANT
			TRB->QTDET := SD1->D1_X_QTD1
		ENDIF
	ENDIF
	MSUNLOCK()
	DBSELECTAREA("SD1")
	DBSKIP()
ENDDO

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PROCESSAMENTO MOV. INTERNA                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DBSELECTAREA("SD3")
ProcRegua(RecCount())
DBSETORDER(6)
DBSEEK(XFILIAL()+DTOS(MV_PAR01),.T.)
WHILE DTOS(SD3->D3_EMISSAO) <= DTOS(DDATABASE) .and. xFilial("SD3") == SD3->D3_FILIAL .AND. ! eof()
	IncProc(" Processando Mov. Interna ")
	IF SD3->D3_LOCAL < MV_PAR02 .OR. SD3->D3_LOCAL > MV_PAR03;
		.OR. SD3->D3_COD < MV_PAR04 .OR. SD3->D3_COD > MV_PAR05 .OR. SD3->D3_ESTORNO=="S"
		DBSKIP()
		LOOP
	ENDIF
	SF5->(DBSEEK(XFILIAL()+SD3->D3_TM))
	DBSELECTAREA("TRB")
	IF MV_PAR07==1
		RECLOCK("TRB",.T.)
		TRB->LOCAL1:= SD3->D3_LOCAL
		TRB->COD   := SD3->D3_COD
		TRB->DATA1 := SD3->D3_EMISSAO
		TRB->DADOS := SD3->D3_TM+"-"+SF5->F5_TEXTO+" / "+SD3->D3_X_CLI+" / "+SD3->D3_X_LOJA
		TRB->QTDEF := SD3->D3_QUANT
		IF SD3->D3_TM <= "500"
			IF  SD3->D3_X_TMT=="PR" .OR. SD3->D3_X_TMT=="TR"
				TRB->QTDET := SD3->D3_QUANT
			ENDIF
			TRB->QTDEF := SD3->D3_QUANT
			TRB->TIPO:="3"
		ELSE
			TRB->TIPO:="5"
			TRB->QTDSF := SD3->D3_QUANT
			IF  SD3->D3_X_TMT=="PR" .OR. SD3->D3_X_TMT=="TR"
				TRB->QTDST := SD3->D3_QUANT
			ENDIF
		ENDIF
	ELSE
		IF DBSEEK(SD3->D3_LOCAL+SD3->D3_COD+DTOS(SD3->D3_EMISSAO))
			RECLOCK("TRB",.F.)
			IF SD3->D3_TM <= "500"
				TRB->QTDEF := TRB->QTDEF + SD3->D3_QUANT
				IF  SD3->D3_X_TMT=="PR" .OR. SD3->D3_X_TMT=="TR"
					TRB->QTDET := TRB->QTDET + SD3->D3_QUANT
				ENDIF
			ELSE
				TRB->QTDSF := TRB->QTDSF + SD3->D3_QUANT
				IF  SD3->D3_X_TMT=="PR" .OR. SD3->D3_X_TMT=="TR"
					TRB->QTDST := TRB->QTDST + SD3->D3_QUANT
				ENDIF
			ENDIF
		ELSE
			RECLOCK("TRB",.T.)
			TRB->LOCAL1:= SD3->D3_LOCAL
			TRB->COD   := SD3->D3_COD
			TRB->DATA1 := SD3->D3_EMISSAO
			IF SD3->D3_TM <= "500"
				TRB->QTDEF := SD3->D3_QUANT
				IF  SD3->D3_X_TMT=="PR" .OR. SD3->D3_X_TMT=="TR"
					TRB->QTDET := SD3->D3_QUANT
				ENDIF
			ELSE
				TRB->QTDSF := SD3->D3_QUANT
				IF  SD3->D3_X_TMT=="PR" .OR. SD3->D3_X_TMT=="TR"
					TRB->QTDST := SD3->D3_QUANT
				ENDIF
			ENDIF
		ENDIF
	ENDIF
	MSUNLOCK()
	
	DBSELECTAREA("SD3")
	DBSKIP()
ENDDO

RptStatus({|| RptDetail()})
Return
Static Function RptDetail()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ IMPRESSAO DOS DADOS FILTRADOS                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
titulo := "Relatorio Kardex Movimento de Estoque : "+DTOC(DDATABASE)
IF MV_PAR07==1
	Cabec1:="Local               Produto                         Data        Identificacao                              Qtd. Fiscal    Qtd.Tanque"
ELSE
    Cabec1:="Local               Produto                         Data       Saldo Inicial       Entrada         Saida    Saldo Final"
ENDIF
//Cabec1:="Local               Produto                         Data       Saldo Inicial       Entrada         Saida    Saldo Final"
//XXXXXXXXXXXXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  99/99/99   999,999,999    999,999,999  999,999,999    999,999,999
//0                   21                              53         64              80            94             109

CABEC2:=""
DBSELECTAREA("TRB")
DBGOTOP()
li:=60
SetRegua(RecCount())
WHILE ! EOF()
	If li > 55
		li :=1
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho)
		LI:=li+1
	EndIf
	LB6->(DBSEEK(XFILIAL()+TRB->LOCAL1))
	cLocal:=TRB->LOCAL1
	@LI,00 PSAY SUBSTR(TRB->LOCAL1+"-"+LB6->LB6_NREDUZ,1,18)
	WHILE cLocal == TRB->LOCAL1
		SB1->(DBSEEK(XFILIAL()+TRB->COD))
		cCod:=TRB->COD
		@LI,21 PSAY SUBSTR(TRB->COD+"-"+SB1->B1_DESC,1,30)
		WHILE cCod == TRB->COD .AND. cLocal == TRB->LOCAL1
			dDAta:=TRB->DATA1
			@LI,53 PSAY DTOC(TRB->DATA1)
			IF MV_PAR07==1
				WHILE TRB->DATA1==dDAta .AND. cCod == TRB->COD .AND. cLocal == TRB->LOCAL1
					cTipo:=TRB->TIPO
					WHILE cTipo == TRB->TIPO .AND. TRB->DATA1==dDAta .AND. cCod == TRB->COD .AND. cLocal == TRB->LOCAL1
						@ LI,064 PSAY TRB->DADOS
						IF cTipo == "1"
							@ LI,108 PSAY TRB->QTDI  PICTURE "@E 999,999,999"
						ELSEIF cTipo == "2"
							@ LI,108 PSAY TRB->QTDEF PICTURE "@E 999,999,999"
							@ LI,120 PSAY TRB->QTDET PICTURE  "@E 999,999,999"
						ELSEIF cTipo == "3"
							@ LI,108 PSAY TRB->QTDEF PICTURE "@E 999,999,999"
						ELSEIF cTipo == "4"
							@ LI,108 PSAY -TRB->QTDSF PICTURE "@E 999,999,999"
							@ LI,120 PSAY  TRB->QTDST PICTURE "@E 999,999,999"
						ELSEIF cTipo == "5"
							@ LI,108 PSAY -TRB->QTDSF PICTURE "@E 999,999,999"
						ELSE
							
						ENDIF
						LI:=LI+1
						DBSKIP()
						If li > 55
							li :=1
							cabec(titulo,cabec1,cabec2,nomeprog,tamanho)
							LI:=li+1
						EndIf
					ENDDO
				ENDDO
			ELSE
				IF TRB->DATA1==GETMV("MV_ULMES") .OR. EMPTY(TRB->DATA1)
				   @ LI,064 PSAY TRB->QTDI  PICTURE "@E 999,999,999"
		           nSalAnt:=TRB->QTDI
		        ELSE
   				   @ LI,064 PSAY nSalAnt  PICTURE "@E 999,999,999"
		        ENDIF
		        @ LI,080 PSAY TRB->QTDEF PICTURE "@E 999,999,999"
				@ LI,094 PSAY -TRB->QTDSF PICTURE "@E 999,999,999"
                @ LI,109 PSAY nSalAnt+TRB->QTDEF-TRB->QTDSF PICTURE "@E 999,999,999"			
                nSalAnt:=nSalAnt+TRB->QTDEF-TRB->QTDSF
			    DBSKIP()
                IF TRB->COD <> cCod
			       nSalAnt:=0
			    ENDIF   
			    LI:=LI+1
				If li > 55
					li :=1
					cabec(titulo,cabec1,cabec2,nomeprog,tamanho)
					LI:=li+1
				EndIf
			ENDIF
		ENDDO
	    LI:=LI+1
	ENDDO
    @LI,00 PSAY REPLIC("-",132)
    LI:=LI+1
ENDDO

Roda(0," ",Tamanho)
Set device to Screen
If aReturn[5] == 1
	Set Printer TO
	Commit
	ourspool(wnrel)
Endif
ms_flush()

DBSELECTAREA("TRB")
DBCLOSEAREA()
Ferase(_cArqTrb+OrdBagExt())
Ferase(_cArqTrb+".DBF")
RETURN

