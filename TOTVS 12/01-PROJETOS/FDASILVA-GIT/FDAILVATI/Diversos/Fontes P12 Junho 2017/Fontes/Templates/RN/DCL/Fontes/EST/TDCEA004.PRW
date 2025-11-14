
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤ao    ЁTDCEA004  Ё Autor Ё TI0941 - ANTONIO CORD.Ё Data ЁJULHO/2002Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤ao Ё Tela de encerramento de tanque e impressao do mapao        Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSolicit.  Ё                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁArquivos  Ё LBA,LB2, LB3,LB4                                           Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUpDate    Ё Matricula-Nome-Data-Solicitante                            Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/


#include "rwmake.ch"
#INCLUDE "TOPCONN.CH"
#IFNDEF WINDOWS
	#DEFINE  PSAY SAY
#ENDIF

Template Function TDCEA004()
Local I:=0, J:=0
Local nTamSX1   := Len(SX1->X1_GRUPO)
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Declaracao de variaveis utilizadas no programa atraves da funcao    Ё
//Ё SetPrvt, que criara somente as variaveis definidas pelo usuario,    Ё
//Ё identificando as variaveis publicas do sistema utilizadas no codigo Ё
//Ё Incluido pelo assistente de conversao do AP5 IDE                    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

SetPrvt("_CAREA,_NREC,_CIND,_DTBASE,_PRODUTO,_QTDENT")
SetPrvt("_QTDSAI,_ETRANS,_STRANS,_TVOL20,_TVOL20P,_SAI19")
SetPrvt("_SAI20,_ENT19,_ENT20,_SAI,NPOS,_SAI07")
SetPrvt("_ENT07,_SAI08,_ENT08,_ENT09,_SAI09,_ENT10")
SetPrvt("_SAI10,_ASTRUC,ATAM,_CARQTRB,APERG,CPERG")
SetPrvt("_DATAINI,_DESGARGA,_DESCARGA,CQUERY,_PROD,_VAL1")
SetPrvt("_VAL2,_VAL3,_VAL4,_OBS1,_OBS2,_OBS3")
SetPrvt("_COD,TAMANHO,LIMITE,CDESC1,CDESC2,CDESC3")
SetPrvt("WNREL,NOMEPROG,NLASTKEY,CSTRING,ARETURN,LI")
SetPrvt("LCONTINUA,M_PAG,TITULO,CABEC1,CABEC2,_ACUMU1")
SetPrvt("_ACUMU2,_ACUMU3,_ACUMU4,_SALDO,_PROXSALDO,_ULTIMO")
SetPrvt("_LOCAL,_DIFER,LAJUSTOU,LJATEM,_SALIAS,AREGS")
SetPrvt("I,J,")
CHKTEMPLATE("DCLEST")

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salva a integridade dos Arqquivos.                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
_cArea     := Alias()
_nRec      := Recno()
_cInd      := IndexOrd()


_DTBASE:=DDATABASE
_PRODUTO:=""
_QTDENT:=0  // Total Entradas
_QTDSAI:=0  // Total Saidas
_ETRANS:=0
_STRANS:=0
_TVOL20:=0  // Volume Total a 20 Graus
_TVOL20P:=0 // Volume total a 20 Graus proximo dia
_Sai19:=0
_Sai20:=0
_Ent19:=0
_Ent20:=0
_Sai:="N"
nPos:=0
_QTDENT:=0
_Sai07     := 0
_Ent07     := 0
_Sai08     := 0
_Ent08     := 0
_Ent09     := 0
_Sai09     := 0
_Ent10     := 0
_Sai10     := 0
aTam       := TamSX3("D3_X_NF")
nTamD3XNF  := aTam[1]


_Local:=GETMV("MV_X_LBASE")

// CRIA TEMPORARIO PARA ARMAZENAR OS DADOS
_aStruc := {}
aTam := TamSX3("LB2_TANQUE")
AaDd(_aStruc,{ "TANQUE" , "C" , aTam[1],aTam[2] })
aTam := TamSX3("B1_COD")
AaDd(_aStruc,{ "COD" , "C" , aTam[1],aTam[2] })
AaDd(_aStruc,{ "ALTPRO" , "N" ,14,2 })
aTam := TamSX3("LB3_ALTAGU")
AaDd(_aStruc,{ "ALTAGU" , "N" , aTam[1],aTam[2] })
aTam := TamSX3("LB3_VOLAGU")
AaDd(_aStruc,{ "VOLAGU" , "N" , aTam[1],aTam[2] })
aTam := TamSX3("LB3_TEMP")
AaDd(_aStruc,{ "TEMP" , "N" , aTam[1],aTam[2] })
aTam := TamSX3("LB3_AMTEMP")
AaDd(_aStruc,{ "AMTEMP" , "N" , aTam[1],aTam[2] })
AaDd(_aStruc,{ "AMDENS" , "N" ,6,4 })
AaDd(_aStruc,{ "DENS20" , "N" ,6,4 })
AaDd(_aStruc,{ "FATCOR", "N" ,6,4 })
aTam := TamSX3("LB3_VOLPRO")
AaDd(_aStruc,{ "VOLPRO" , "N" , aTam[1],aTam[2] })
aTam := TamSX3("LB2_VOLTUB")
AaDd(_aStruc,{ "VOLTUB" , "N" , aTam[1],aTam[2] })
AaDd(_aStruc,{ "DATA1" , "D" ,8,0 })
aTam := TamSX3("D1_X_QTD1")
AaDd(_aStruc,{ "RECEB" , "N" , aTam[1],aTam[2] })
aTam := TamSX3("D2_X_QTD1")
AaDd(_aStruc,{ "VENDAS" , "N" , aTam[1],aTam[2] })
aTam := TamSX3("D1_X_QTD1")
AaDd(_aStruc,{ "ETRANS" , "N" , aTam[1],aTam[2] })
aTam := TamSX3("D2_X_QTD1")
AaDd(_aStruc,{ "STRANS" , "N" , aTam[1],aTam[2] })
AaDd(_aStruc,{ "OBS" , "C" , 255,0 })

_cArqTrb := Criatrab(_aStruc,.T.)
dbUseArea(.T.,,_cArqTrb,"TRB",.F.,.F.)
IndRegua("TRB",_cArqTrb,"TANQUE+DTOS(DATA1)+COD",,,"Selecionando Registros...")

_cPerg:="CEA004"
_aRegs:={}

aAdd(_aRegs,{_cPerg,"01","Tanque Inicial.... ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","LB2","",""})
aAdd(_aRegs,{_cPerg,"02","Tanque Final...... ?","","","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","LB2","",""})
aAdd(_aRegs,{_cPerg,"03","Modo da Consulta.. ?","","","mv_ch3","N",01,0,0,"C","","mv_par03","Encerra Tanque","","","","","Relatorio Tanque","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"04","Impr.Observacoes.. ?","","","mv_ch4","N",01,0,0,"C","","mv_par04","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","",""})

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

IF ! PERGUNTE(_cPerg,.T.)
	DBSELECTAREA("TRB")
	DBCLOSEAREA()
	Ferase(_cArqTrb+OrdBagExt())
	Ferase(_cArqTrb+".DBF")
	RETURN
ENDIF

SET CENTURY ON
IF MV_PAR03==2
	_DATAINI:=CTOD("01/"+STRZERO(MONTH(DDATABASE),2)+"/"+STRZERO(YEAR(DDATABASE),4))
ELSE
	_DATAINI:=DDATABASE
ENDIF
SET CENTURY OFF

#IFDEF WINDOWS
	RptStatus({|| RptDetail()})
	Return
	Static Function RptDetail()
#ENDIF


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Apuracao das  Movimentacoes Internas                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
IF MV_PAR03<>2
	DBSELECTAREA("SD3")
	DBSETORDER(6)
	DBSEEK(XFILIAL('SD3')+DTOS(_DATAINI),.T.)
	SetRegua(Reccount())
	WHILE SD3->D3_FILIAL == XFILIAL('SD3') .AND. SD3->D3_EMISSAO <= DDATABASE .AND. ! EOF()
		IncRegua()
		IF SD3->D3_ESTORNO=="S"
			DbSkip()
			Loop
		Endif
		SB1->(DBSEEK(XFILIAL('SB1')+SD3->D3_COD))
		IF ! EMPTY(SD3->D3_X_TMT) .AND. ! EMPTY(SD3->D3_X_TQ)
			IF VAL(SD3->D3_TM) <=500
				IF ALLTRIM(SD3->D3_X_TMT)=="TR"
					_ETRANS := SD3->D3_QUANT + _ETRANS
				ELSEIF SD3->D3_X_TMT $ "PR"
					_QTDENT := _QTDENT + SD3->D3_QUANT
				ELSEIF SD3->D3_X_TMT $ "BO" .AND. SD3->D3_T_FATCO<>0
					_QTDENT := _QTDENT + SD3->D3_QUANT
				ELSE
					DBSELECTAREA("SD3")
					DbSkip()
					Loop
				ENDIF
			ELSE
				IF ALLTRIM(SD3->D3_X_TMT)=="TR"
					_STRANS := SD3->D3_QUANT + _STRANS
				ELSEIF SD3->D3_X_TMT $ "PR"
					_QTDSAI := _QTDSAI + SD3->D3_QUANT
				ELSEIF SD3->D3_X_TMT $ "BO" .AND. SD3->D3_T_FATCO<>0
					_QTDENT := _QTDENT - SD3->D3_QUANT
				ELSE
					DBSELECTAREA("SD3")
					DbSkip()
					Loop
				ENDIF
			ENDIF
		ELSE
			DBSELECTAREA("SD3")
			DbSkip()
			Loop
		ENDIF
		
		DBSELECTAREA("TRB")
		IF ! DBSEEK(SD3->D3_X_TQ+DTOS(SD3->D3_EMISSAO)+SD3->D3_COD)
			RECLOCK("TRB",.T.)
			TRB->TANQUE :=SD3->D3_X_TQ
			TRB->COD    :=SD3->D3_COD
			TRB->DATA1   :=SD3->D3_EMISSAO
			TRB->ETRANS:=_ETRANS
			TRB->STRANS:=_STRANS
			TRB->RECEB  :=_QTDENT
			TRB->VENDAS :=_QTDSAI
		ELSE
			DBSELECTAREA("SD3")
			DBSELECTAREA("TRB")
			RECLOCK("TRB",.F.)
			TRB->ETRANS:=_ETRANS +TRB->ETRANS
			TRB->STRANS:=_STRANS +TRB->STRANS
			TRB->RECEB  :=_QTDENT  +TRB->RECEB
			TRB->VENDAS :=_QTDSAI  +TRB->VENDAS
		ENDIF
		
		_QTDENT:=0  // Total Entradas
		_QTDSAI:=0  // Total Saidas
		_ETRANS:=0 // Entr. Transf
		_STRANS:=0    // SAIDA TRANSF.
		DBUNLOCK()
		DBSELECTAREA("SD3")
		DBSKIP()
	ENDDO
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Fim da apuracao das movimentacoes internas                   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Inicio da apuracao das Notas Fiscais de Entrada              Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	DBSELECTAREA("SD1")
	DBORDERNICKNAME("DCLSD1_01")
	DBSEEK(XFILIAL('SD1')+DTOS(_DATAINI),.T.)
	SetRegua(Reccount())
	WHILE SD1->D1_X_ENT  <= DDATABASE .AND. ! EOF() .AND. SD1->D1_FILIAL == XFILIAL('SD1')
		IncRegua()
		
		DBSELECTAREA("TRB")
		IF ! DBSEEK(SD1->D1_X_TQ+DTOS(SD1->D1_X_ENT)+SD1->D1_COD)
			RECLOCK("TRB",.T.)
			TRB->TANQUE :=SD1->D1_X_TQ
			TRB->COD    :=SD1->D1_COD
			TRB->DATA1  :=SD1->D1_X_ENT
			TRB->RECEB  :=SD1->D1_X_QTD1
		ELSE
			RECLOCK("TRB",.F.)
			TRB->RECEB  :=SD1->D1_X_QTD1 + TRB->RECEB
		ENDIF
		MSUNLOCK()
		
		MSUNLOCK()
		_QTDENT:=0  // Total Entradas
		_QTDSAI:=0  // Total Saidas
		_ETRANS:=0 // Entr. Transf
		_STRANS:=0 // Saida Transf.
		DBSELECTAREA("SD1")
		DBSKIP()
	ENDDO
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Fim da apuracao das notas fiscais de Entrada                 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	
	
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Inicio da Apuracao das notas fiscais de saidas               Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	//здддддддддддддддддддддддддддддд©
	//Ё MONTA QUERY PARA CONSULTA SD2Ё
	//юдддддддддддддддддддддддддддддды
	IF SUBSTR(RDDNAME(),1,6) <> 'DBFCDX'
		
		If Select("TMP3") > 0     // Verificando se o alias esta em uso
			dbSelectArea("TMP3")
			dbCloseArea()
		EndIf
		
		cQuery := "SELECT SF2.F2_X_DATA DATA1,SD2.D2_X_TQ1 TQ1,SD2.D2_X_TQ2 TQ2,SD2.D2_X_TQ3 TQ3,SD2.D2_COD COD, SUM(SD2.D2_X_QTD1) QTD1, SUM(SD2.D2_X_QTD2) QTD2, SUM(SD2.D2_X_QTD3) QTD3"
		cQuery := cQuery + " FROM "+RetSqlName("SF2")+" SF2, "+RetSqlName("SD2")+" SD2 "
		cQuery := cQuery + " WHERE SF2.F2_X_DATA >= '"+DTOS(_DATAINI)+"' AND "
		cQuery := cQuery + "       SF2.F2_X_DATA <= '"+DTOS(DDATABASE)+"' AND "
		cQuery := cQuery + "       SF2.F2_FILIAL  = '"+XFILIAL('SF2')+"' AND "
		cQuery := cQuery + "       SF2.F2_DOC      = SD2.D2_DOC AND "
		cQuery := cQuery + "       SF2.F2_SERIE    = SD2.D2_SERIE AND "
		cQuery := cQuery + "       SF2.F2_FILIAL   = SD2.D2_FILIAL AND "
		cQuery := cQuery + "       SF2.D_E_L_E_T_  <> '*' AND "
		cQuery := cQuery + "       SD2.D_E_L_E_T_  <> '*' "
		cQuery := cQuery + " GROUP BY SF2.F2_X_DATA,SD2.D2_X_TQ1,SD2.D2_X_TQ2,SD2.D2_X_TQ3,SD2.D2_COD"
		MEMOWRIT("TMP3.SQL",cQuery)
		TCQUERY cQuery NEW ALIAS "TMP3"
		
		DBGOTOP()
		SetRegua(Reccount())
		WHILE ! EOF()
			IncRegua()
			SB1->(DBSEEK(XFILIAL('SB1')+TMP3->COD))
			IF SB1->B1_X_REQUI <> "S"
				DBSELECTAREA("TRB")
				IF ! DBSEEK(TMP3->TQ1+TMP3->DATA1+TMP3->COD)
					RECLOCK("TRB",.T.)
					TRB->TANQUE :=TMP3->TQ1
					TRB->COD    :=TMP3->COD
					TRB->DATA1   :=CTOD(SUBSTR(TMP3->DATA1,7,2)+"/"+SUBSTR(TMP3->DATA1,5,2)+"/"+SUBSTR(TMP3->DATA1,3,2))
					TRB->VENDAS :=TMP3->QTD1
				ELSE
					RECLOCK("TRB",.F.)
					TRB->VENDAS  :=TMP3->QTD1 + TRB->VENDAS
				ENDIF
				MSUNLOCK()
			ELSE
				DBSELECTAREA("SG1")
				DBORDERNICKNAME("DCLSG1_01")
				DBSEEK(XFILIAL('SB1')+TMP3->COD+TMP3->DATA1,.T.)
				dFim:=SG1->G1_FIM
				WHILE TMP3->COD == SG1->G1_COD .AND. ! EOF() .AND. dFim == SG1->G1_FIM .AND. SG1->G1_FILIAL = XFILIAL('SG1')
					DBSELECTAREA("TRB")
					_SEQ:=SUBSTR(SG1->G1_TRT,3,1)
					_Tanque:="TMP3->TQ"+_SEQ
					_QTD:="TMP3->QTD"+_SEQ
					IF ! DBSEEK(&(_Tanque)+TMP3->DATA1+SG1->G1_COMP)
						RECLOCK("TRB",.T.)
						TRB->TANQUE :=&(_Tanque)
						TRB->VENDAS :=&(_QTD)
						TRB->COD    :=SG1->G1_COMP
						TRB->DATA1   :=CTOD(SUBSTR(TMP3->DATA1,7,2)+"/"+SUBSTR(TMP3->DATA1,5,2)+"/"+SUBSTR(TMP3->DATA1,3,2))
					ELSE
						RECLOCK("TRB",.F.)
						TRB->VENDAS :=&(_QTD) + TRB->VENDAS
					ENDIF
					MSUNLOCK()
					DBSELECTAREA("SG1")
					DBSKIP()
				ENDDO
			ENDIF
			DBSELECTAREA("TMP3")
			DBSKIP()
		ENDDO
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Fim da Apuracao das notas fiscais de saidas                  Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		
		dbSelectArea("TMP3")
		dbCloseArea()
		
	ELSE
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Inicio da apuracao das Notas Fiscais de Saida                Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		DBSELECTAREA("SF2")
		DBORDERNICKNAME("DCLSF2_01")
		DBSEEK(XFILIAL('SB1')+DTOS(_DATAINI),.T.)
		SetRegua(Reccount())
		WHILE SF2->F2_X_DATA <= DDATABASE .AND. ! EOF() .AND. SF2->F2_FILIAL == XFILIAL('SF2')
			IncRegua()
			DBSELECTAREA("SD2")
			DBSETORDER(3)
			IF DBSEEK(SF2->F2_FILIAL+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA)
				WHILE SF2->F2_FILIAL == SD2->D2_FILIAL .AND.;
					SF2->F2_DOC    == SD2->D2_DOC    .AND.;
					SF2->F2_SERIE  == SD2->D2_SERIE  .AND.;
					SF2->F2_CLIENTE== SD2->D2_CLIENTE.AND.;
					SF2->F2_LOJA   == SD2->D2_LOJA
					SB1->(DBSEEK(XFILIAL('SB1')+SD2->D2_COD))
					IF SB1->B1_X_REQUI <> "S"
						DBSELECTAREA("TRB")
						IF ! DBSEEK(SD2->D2_X_TQ1+DTOS(SF2->F2_X_DATA)+SD2->D2_COD)
							RECLOCK("TRB",.T.)
							TRB->TANQUE :=SD2->D2_X_TQ1
							TRB->COD    :=SD2->D2_COD
							TRB->DATA1  :=SF2->F2_X_DATA
							TRB->VENDAS :=SD2->D2_X_QTD1
						ELSE
							RECLOCK("TRB",.F.)
							TRB->VENDAS  :=SD2->D2_X_QTD1  +TRB->VENDAS
						ENDIF
						MSUNLOCK()
					ELSE
						DBSELECTAREA("SG1")
						DBORDERNICKNAME("DCLSG1_01")
						DBSEEK(XFILIAL('SG1')+SD2->D2_COD+DTOS(SF2->F2_X_DATA),.T.)
						dFim:=SG1->G1_FIM
						WHILE SD2->D2_COD == SG1->G1_COD .AND. ! EOF() .AND. dFim == SG1->G1_FIM .AND. SG1->G1_FILIAL == XFILIAL('SG1')
							DBSELECTAREA("TRB")
							_SEQ:=SUBSTR(SG1->G1_TRT,3,1)
							_Tanque:="SD2->D2_X_TQ"+_SEQ
							_QTD:="SD2->D2_X_QTD"+_SEQ
							IF ! DBSEEK(&(_Tanque)+DTOS(SF2->F2_X_DATA)+SG1->G1_COMP)
								RECLOCK("TRB",.T.)
								TRB->TANQUE :=&(_Tanque)
								TRB->VENDAS := &(_QTD)
								TRB->COD    :=SG1->G1_COMP
								TRB->DATA1   :=SF2->F2_X_DATA
							ELSE
								RECLOCK("TRB",.F.)
								TRB->VENDAS  := &(_QTD) +TRB->VENDAS
							ENDIF
							MSUNLOCK()
							DBSELECTAREA("SG1")
							DBSKIP()
						ENDDO
					ENDIF
					DBSELECTAREA("SD2")
					DBSKIP()
				ENDDO
			ENDIF
			DBSELECTAREA("SF2")
			DBSKIP()
		ENDDO
		
	ENDIF
	
	
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Busca Medicoes Diarias                                       Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	DBSELECTAREA("LB3")  // MEDICOES DIARIAS
	SetRegua(Reccount())
	DBSETORDER(1)
	DBSEEK(XFILIAL('LB3')+DTOS(_DATAINI),.T.)
	WHILE LB3->LB3_DATA <= DDATABASE .AND. ! EOF() .AND. LB3->LB3_FILIAL == XFILIAL('LB3')
		IncRegua()
		DBSELECTAREA("LB2")
		DBSETORDER(1)
		DBSEEK(XFILIAL('LB2')+LB3->LB3_TANQUE)
		
		DBSELECTAREA("TRB")
		IF ! DBSEEK(LB3->LB3_TANQUE+DTOS(LB3->LB3_DATA))
			RECLOCK("TRB",.T.)
			TRB->TANQUE :=LB3->LB3_TANQUE
			TRB->COD    :=LB3->LB3_COD
			TRB->DATA1  :=LB3->LB3_DATA
			TRB->ALTPRO:=LB3->LB3_ALTPRO
			TRB->ALTAGU:=LB3->LB3_ALTAGU
			TRB->VOLAGU:=LB3->LB3_VOLAGU
			TRB->TEMP   :=LB3->LB3_TEMP
			TRB->AMTEMP :=LB3->LB3_AMTEMP
			TRB->AMDENS :=LB3->LB3_AMDENS
			TRB->DENS20 :=LB3->LB3_DENS20
			TRB->FATCOR:=LB3->LB3_FATCOR
			TRB->VOLPRO :=LB3->LB3_VOLPRO
			TRB->VOLTUB :=LB2->LB2_VOLTUB
			TRB->OBS    :=LB3->LB3_OBS
			DBUNLOCK()
		ELSE
			RECLOCK("TRB",.F.)
			TRB->TANQUE :=LB3->LB3_TANQUE
			TRB->COD    :=LB3->LB3_COD
			TRB->DATA1  :=LB3->LB3_DATA
			TRB->ALTPRO:=LB3->LB3_ALTPRO
			TRB->ALTAGU:=LB3->LB3_ALTAGU
			TRB->VOLAGU:=LB3->LB3_VOLAGU
			TRB->TEMP   :=LB3->LB3_TEMP
			TRB->AMTEMP :=LB3->LB3_AMTEMP
			TRB->AMDENS :=LB3->LB3_AMDENS
			TRB->DENS20 :=LB3->LB3_DENS20
			TRB->FATCOR:=LB3->LB3_FATCOR
			TRB->VOLPRO :=LB3->LB3_VOLPRO
			TRB->VOLTUB :=LB2->LB2_VOLTUB
			TRB->ETRANS:=_ETRANS +TRB->ETRANS
			TRB->STRANS:=_STRANS +TRB->STRANS
			TRB->RECEB  :=_QTDENT  +TRB->RECEB
			TRB->VENDAS :=_QTDSAI  +TRB->VENDAS
			TRB->OBS    :=LB3->LB3_OBS
			DBUNLOCK()
		ENDIF
		DBSELECTAREA("LB3")
		DBSKIP()
	ENDDO
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Fim da busca medicoes diarias                                Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё ALIMENTA TANQUES QUE DESATIVADOS                             Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	DBSELECTAREA("LB2")
	DBSETORDER(1)
	IF DBSEEK(XFILIAL('LB2'))
		SetRegua(RecCount())
		WHILE LB2->(!EOF()) .AND. LB2->LB2_FILIAL == XFILIAL('LB2')
			IncRegua()
			DBSELECTAREA("TRB")
			IF ! DBSEEK(LB2->LB2_TANQUE)
				RECLOCK("TRB",.T.)
					TRB->TANQUE := LB2->LB2_TANQUE
					TRB->COD    := LB2->LB2_COD
					TRB->DATA1   := _DATAINI
				MSUNLOCK()
			ENDIF
			LB2->(DBSKIP())
		ENDDO
	ENDIF
ENDIF

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Impressao do relatorio em tela                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
IF MV_PAR03 == 1
	#IFDEF WINDOWS
		DBSELECTAREA("TRB")
		DBGOTOP()
		WHILE ! EOF()
			IF EMPTY(TRB->TANQUE)
				DBSKIP()
				LOOP
			ENDIF
			
			@ 060,74 To 400,574 Dialog tela Title OemToAnsi("Tela Encerrerramento de Tanques     Data: "+DTOC(_DTBASE))
			@ 3,4 To 25,243
			@  10,10 SAY "TANQUE.....: "+TRB->TANQUE SIZE 200,50
			DBSELECTAREA("SB1")
			DBSETORDER(1)
			DBSEEK(XFILIAL('SB1')+TRB->COD)
			DBSELECTAREA("TRB")
			_Val1:=0
			_Val2:=0
			_Val3:=0
			_Val4:=0
			_OBS1:=SUBSTR(TRB->OBS,1,85)
			_OBS2:=SUBSTR(TRB->OBS,86,85)
			_OBS3:=SUBSTR(TRB->OBS,171,85)
			
			@  10,100 SAY "PRODUTO...: "+ALLTRIM(TRB->COD)+" - "+SB1->B1_DESC SIZE 200,50
			@  30,10  SAY " 1 - Vol. a 20 Graus na Data Base.....: " SIZE 200,50
			@  30,120 SAY ((TRB->VOLPRO-TRB->VOLAGU)+TRB->VOLTUB)*TRB->FATCOR PICTURE "@E 999,999,999.99" SIZE 200,50
			@  45,10 SAY " 2 - Total de Entradas.........................: " SIZE 200,50
			@  45,120 SAY TRB->RECEB+TRB->ETRANS PICTURE "@E 999,999,999.99" SIZE 200,50
			@  60,10 SAY " 3 - Total de Saidas............................: " SIZE 200,50
			@  60,120 SAY TRB->STRANS + TRB->VENDAS PICTURE "@E 999,999,999.99" SIZE 200,50
			@  75,10 SAY " 4 - Vol. a 20 Graus no Proximo Dia...: " SIZE 200,50
			
			_Val1:=((TRB->VOLPRO-TRB->VOLAGU)+TRB->VOLTUB)*TRB->FATCOR
			_Val2:=TRB->RECEB+TRB->ETRANS
			_Val3:=TRB->STRANS + TRB->VENDAS
			
			_TVOL20P:=0
			
			DBSELECTAREA("LB2")
			DBSETORDER(1)
			DBSEEK(XFILIAL('LB2')+TRB->TANQUE+TRB->COD)
			DBSELECTAREA("LB3")
			DBSETORDER(1)
			IF DBSEEK(XFILIAL('LB3')+DTOS(TRB->DATA1)+TRB->COD+TRB->TANQUE)
				SD3->(DBORDERNICKNAME("DCLSD3_01"))
				IF SD3->(DBSEEK(XFILIAL('SD3')+SPACE(nTamD3XNF)+"AP"+" "+DTOS(LB3->LB3_DATA)+LB2->LB2_COD+_LOCAL+LB2->LB2_TANQUE))
					WHILE XFILIAL('SD3')==SD3->D3_FILIAL .AND.;
						SD3->D3_X_TMT == 'AP' .AND.;
						SD3->D3_EMISSAO == LB3->LB3_DATA .AND.;
						SD3->D3_COD == LB2->LB2_COD .AND.;
						SD3->D3_LOCAL == _LOCAL .AND.;
						SD3->D3_X_TQ  == LB2->LB2_TANQUE
						IF SD3->D3_ESTORNO<>'S'
							_Gravado:=IIF(SD3->D3_TM>"500",-SD3->D3_QUANT,SD3->D3_QUANT)
							EXIT
						ENDIF
						SD3->(DBSKIP())
					ENDDO
				ELSE
					_Gravado:=0
				ENDIF
				
				_TVOL20:=(LB3->LB3_VOLPRO - LB3->LB3_VOLAGU + LB2->LB2_VOLTUB) * LB3->LB3_FATCOR
				DBSKIP()
				WHILE ! EOF()
					IF TRB->TANQUE == LB3->LB3_TANQUE .AND. LB3->LB3_COD == TRB->COD
						_TVOL20P:=(LB3->LB3_VOLPRO - LB3->LB3_VOLAGU + LB2->LB2_VOLTUB) * LB3->LB3_FATCOR
						EXIT
					ENDIF
					DBSKIP()
				ENDDO
			Else
				SD3->(DBORDERNICKNAME("DCLSD3_01"))
				IF SD3->(DBSEEK(XFILIAL('SD3')+SPACE(nTamD3XNF)+"AP"+" "+DTOS(DDATABASE)+LB2->LB2_COD+_LOCAL+LB2->LB2_TANQUE))
					WHILE XFILIAL('SD3')==SD3->D3_FILIAL .AND.;
						SD3->D3_X_TMT == 'AP' .AND.;
						SD3->D3_EMISSAO == DDATABASE .AND.;
						SD3->D3_COD == LB2->LB2_COD .AND.;
						SD3->D3_LOCAL == _LOCAL .AND.;
						SD3->D3_X_TQ  == LB2->LB2_TANQUE
						IF SD3->D3_ESTORNO<>'S'
							_Gravado:=IIF(SD3->D3_TM>"500",-SD3->D3_QUANT,SD3->D3_QUANT)
							EXIT
						ENDIF
						SD3->(DBSKIP())
					ENDDO
				ELSE
					_Gravado:=0
				ENDIF
				
				DBSEEK(XFILIAL('SD3')+DTOS(TRB->DATA1+1)+ TRB->TANQUE + TRB->COD,.T.)
				WHILE ! EOF()
					IF LB3->LB3_TANQUE == TRB->TANQUE .AND. LB3->LB3_COD == TRB->COD
						_TVOL20P:=(LB3->LB3_VOLPRO - LB3->LB3_VOLAGU + LB2->LB2_VOLTUB) * LB3->LB3_FATCOR
						EXIT
					ENDIF
					DBSKIP()
				ENDDO
			ENDIF
			
			_VAL4:=_TVOL20P
			@ 75,120 SAY _TVOL20P PICTURE "@E 999,999,999.99" SIZE 200,50
			@  90,10 SAY " 5 - SOBRA PERDA( 4 - (1+2-3)): " SIZE 200,50
			@  90,120 SAY (_Val4-(_Val1+_Val2-_Val3))  PICTURE "@E 999,999,999.99" SIZE 200,50
			
			@ 105,10 SAY " Quant. do ajuste gravado para o dia : " SIZE 200,50
			@ 105,122 SAY _GRAVADO PICTURE "@E 999,999,999.99" SIZE 200,50
			

			@ 030,195 BUTTON "Prox ->" SIZE 35,15 ACTION Proximo()// Substituido pelo assistente de conversao do AP5 IDE em 21/01/01 ==> 	    @ 050,195 BUTTON "Prox ->" SIZE 35,15 ACTION Execute(Proximo)
			@ 050,195 BUTTON "Ant <- " SIZE 35,15 ACTION Anterior()// Substituido pelo assistente de conversao do AP5 IDE em 21/01/01 ==> 	    @ 070,195 BUTTON "Ant <- " SIZE 35,15 ACTION Execute(Anterior)
			@ 070,200 BmpButton Type 2 Action Abandona()// Substituido pelo assistente de conversao do AP5 IDE em 21/01/01 ==> 	    @ 090,200 BmpButton Type 2 Action Execute(Abandona)
			@ 090,200 BmpButton Type 1 Action Grava()// Substituido pelo assistente de conversao do AP5 IDE em 21/01/01 ==> 	    @ 030,200 BmpButton Type 1 Action Execute(Grava)
			
			
			@ 135,10 SAY "OBS:"
			@ 135,30 GET _OBS1
			@ 145,30 GET _OBS2
			@ 155,30 GET _OBS3
			Activate Dialog tela
			DBSELECTAREA("TRB")
		ENDDO
	#ENDIF
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Impressao do relatorio Mapao  Na impressora                  Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
ELSE
	
	Tamanho   := "G"
	Limite    := 220
	cDesc1    := PadC(" Relatorio de Movimento dos Tanques ",74)
	cDesc2    := ""
	cDesc3    := ""
	wnrel     := "CEA004"
	nomeprog  := "TDCEA004"
	nLastkey  :=  0
	cString   := "LB2"
	aReturn   := {"Branco",1,"Comercial",2,2,1,"",1}
	li        :=  66
	lContinua := .T.
	m_pag     := 1
	Titulo    := PadC("Movimento de Tanques Data Base: "+Dtoc(_DTBASE),74)
	
	wnrel := SetPrint(cString,wnrel,cPerg,Titulo,cDesc1,cDesc2,cDesc3,.F.,.F.,.F.,Tamanho,.F.)
	If nLastKey == 27
		DBSELECTAREA("TRB")
		DBCLOSEAREA()
		Ferase(_cArqTrb+OrdBagExt())
		Ferase(_cArqTrb+".DBF")
		Return
	Endif
	
	SetDefault(aReturn,cString)
	If nLastKey == 27
		DBSELECTAREA("TRB")
		DBCLOSEAREA()
		Ferase(_cArqTrb+OrdBagExt())
		Ferase(_cArqTrb+".DBF")
		Return
	Endif

	Cabec1:="Dt|Med(mm)|    |Temp. |Vol. |    Amostra   |Dens. |Ft.Cr.|   ESTOQUE FISICO INICIAL (Litros)   |       E N T R A D A S (Litros)     |     S A I D A S (Litros)            | Saldo   |            PERDAS/SOBRAS              |"
	Cabec2:="  |Al.Tot.|Agua|Media |Agua | Temp.   Dens.|20  G | Vol. | No Tanque  Na Tub. Tot.Amb. Tot.20G | Receb.  Tranf.  Total     Acumul.  | Vendas    Transf.   Total    Acumul.| Teorio  |  No Dia     Acuml.    %Dia    %Acuml. |"		


	li:=66
	DBSELECTAREA("LB2")
	DBSETORDER(1)
	DBSEEK(XFILIAL('LB2')+MV_PAR01)
	
	WHILE LB2->LB2_FILIAL == XFILIAL('LB2') .AND. LB2->LB2_TANQUE <= MV_PAR02 .AND. ! EOF()
		
		li:=1
		SB1->(DBSEEK(XFILIAL('SB1')+LB2->LB2_COD))
		Titulo    := PadC("Movimento dos Tanques-> " +LB2->LB2_TANQUE+" Data Base: "+Dtoc(_DTBASE)+" Produto "+ALLTRIM(LB2->LB2_COD)+" "+SUBSTR(SB1->B1_DESC,1,20),74)
		li :=cabec(titulo,cabec1,cabec2,nomeprog,tamanho)
		LI:=li+1
		_acumu1:=0
		_acumu2:=0
		_acumu3:=0
		_acumu4:=0
		
		DBSELECTAREA("LB3")  // MEDICOES DIARIAS
		SetRegua(Reccount())
		DBSETORDER(2)
		DBSEEK(XFILIAL('LB3')+LB2->LB2_TANQUE+LB2->LB2_COD+DTOS(_DATAINI),.T.)
		WHILE LB3->LB3_TANQUE == LB2->LB2_TANQUE .AND. LB3->LB3_COD == LB2->LB2_COD .AND. LB3->LB3_DATA <= DDATABASE .AND. LB3->LB3_FILIAL ==XFILIAL('LB3')
			
			Titulo    := PadC("Movimento dos Tanque-> " +LB2->LB2_TANQUE+" Data Base: "+Dtoc(_DTBASE)+" Produto "+ALLTRIM(TRB->COD)+" "+SUBSTR(SB1->B1_DESC,1,20),74)
			Cabec1:="Dt|Med(mm)|    |Temp. |Vol. |    Amostra   |Dens. |Ft.Cr.|   ESTOQUE FISICO INICIAL (Litros)   |       E N T R A D A S (Litros)     |     S A I D A S (Litros)            | Saldo   |            PERDAS/SOBRAS              |"
			Cabec2:="  |Al.Tot.|Agua|Media |Agua | Temp.   Dens.|20  G | Vol. | No Tanque  Na Tub. Tot.Amb. Tot.20G | Receb.  Tranf.  Total     Acumul.  | Vendas    Transf.   Total    Acumul.| Teorio  |  No Dia     Acuml.    %Dia    %Acuml. |"		

			
			IncRegua()
			If li > 60
				li :=1
				SB1->(DBSEEK(XFILIAL('SB1')+LB2->LB2_COD))
				DBSELECTAREA("LB3")
				Titulo    := PadC("Movimento dos Tanques-> " +LB2->LB2_TANQUE+" Data Base: "+Dtoc(_DTBASE)+" Produto "+ALLTRIM(TRB->COD)+" "+SUBSTR(SB1->B1_DESC,1,20),74)
				li :=cabec(titulo,cabec1,cabec2,nomeprog,tamanho)
				LI:=li+1
				_acumu1:=0
				_acumu2:=0
				_acumu3:=0
				_acumu4:=0
			EndIf
			
			_ACUMU1:=_ACUMU1+LB3->LB3_ENTRAD+LB3->LB3_ETRANS
			_ACUMU2:=_ACUMU2+LB3->LB3_SAIDA+LB3->LB3_STRANS
			
			@ LI,000 PSAY STRZERO(DAY(LB3->LB3_DATA),2)
			@ li,002 PSAY "|"
			@ li,003 PSAY LB3->LB3_ALTPRO+LB3->LB3_ALTAGU PICTURE "@E 9999.99"
			@ li,010 PSAY "|"
		 	@ li,011 PSAY LB3->LB3_ALTAGU PICTURE "@E 9999"
			@ li,015 PSAY "|"
   			@ li,016 PSAY LB3->LB3_TEMP PICTURE "@E 999.99"
			@ li,022 PSAY "|"
			@ li,023 PSAY LB3->LB3_VOLAGU PICTURE "@E 99999"
			@ li,028 PSAY "|"
			@ li,029 PSAY LB3->LB3_AMTEMP PICTURE "@E 999.99"
			@ li,037 PSAY LB3->LB3_AMDENS PICTURE "@E 9.9999"
			@ li,043 PSAY "|"
			@ li,044 PSAY LB3->LB3_DENS20 PICTURE "@E 9.9999"
			@ li,050 PSAY "|"
			@ li,051 PSAY LB3->LB3_FATCOR PICTURE "@E 9.9999"
			@ li,057 PSAY "|"
			@ li,058 PSAY LB3->LB3_VOLPRO - LB3->LB3_VOLAGU PICTURE "@E 9,999,999"
			@ li,068 PSAY LB2->LB2_VOLTUB PICTURE "@E 9999,999"
			@ li,077 PSAY (LB3->LB3_VOLPRO-LB3->LB3_VOLAGU)+LB2->LB2_VOLTUB  PICTURE "@E 9999,999"
			@ li,086 PSAY ((LB3->LB3_VOLPRO-LB3->LB3_VOLAGU)+LB2->LB2_VOLTUB)*LB3->LB3_FATCOR PICTURE "@E 9999,999"
			_Saldo:=(((LB3->LB3_VOLPRO-LB3->LB3_VOLAGU)+LB2->LB2_VOLTUB)*LB3->LB3_FATCOR)+(LB3->LB3_ENTRAD+LB3->LB3_ETRANS) - (LB3->LB3_STRANS + LB3->LB3_SAIDA)
			dbskip()
			IF ! EOF()
				_ProxSaldo:=0
				_ultimo:="N"
				IF LB3->LB3_TANQUE == LB2->LB2_TANQUE .AND. LB3->LB3_COD == LB2->LB2_COD
					_ProxSaldo:=((LB3->LB3_VOLPRO-LB3->LB3_VOLAGU)+LB2->LB2_VOLTUB)*LB3->LB3_FATCOR
				ELSE
					_ultimo:="S"
				ENDIF
				dbskip(-1)
			ELSE
				_ultimo:="S"
			ENDIF
			IF _ULTIMO <> "S"
				@ li,095 PSAY "|"
				@ li,096 PSAY LB3->LB3_ENTRAD PICTURE "@E 9999,999"
				@ li,105 PSAY LB3->LB3_ETRANS PICTURE "@E 999999"
				@ li,112 PSAY LB3->LB3_ENTRAD+LB3->LB3_ETRANS PICTURE "@E 9999,999"
				@ li,121 PSAY _ACUMU1 PICTURE "@E 99,999,999"
				@ li,132 PSAY "|"
				@ li,133 PSAY LB3->LB3_SAIDA  PICTURE "@E 9999,999"
				@ li,142 PSAY LB3->LB3_STRANS PICTURE "@E 999,999"
				@ li,150 PSAY LB3->LB3_STRANS + LB3->LB3_SAIDA PICTURE "@E 9999,999"
				@ li,159 PSAY _ACUMU2 PICTURE "@E 99,999,999"
				@ li,170 PSAY "|"
				@ li,171 PSAY (((LB3->LB3_VOLPRO-LB3->LB3_VOLAGU)+LB2->LB2_VOLTUB)*LB3->LB3_FATCOR)+(LB3->LB3_ENTRAD+LB3->LB3_ETRANS)-(LB3->LB3_STRANS + LB3->LB3_SAIDA) PICTURE "@E 99999,999"
				_acumu3:=_acumu3+(_ProxSaldo - _Saldo)
				@ li,180 PSAY "|"
				@ li,181 PSAY (_ProxSaldo - _Saldo) PICTURE "@E 99999,999"
	   			@ li,191 PSAY _acumu3 PICTURE  "@E 99999999"
				_totper1:=IIF(LB3->LB3_STRANS+LB3->LB3_SAIDA<>0,((_ProxSaldo - _Saldo)/(LB3->LB3_STRANS+LB3->LB3_SAIDA))*100,0)
				_totper2:=IIF(_ACUMU2<>0,(_ACUMU3/_ACUMU2)*100,0)
				@ li,200 PSAY IIF(_TOTPER1>0,_TOTPER1,_TOTPER1*-1) PICTURE "@E 999999.99"
				@ li,210 PSAY IIF(_TOTPER2>0,_TOTPER2,_TOTPER2*-1) PICTURE "@E 999999.99"
				
			ENDIF
			DBSKIP()
			LI:=li+1
			@LI,00 PSAY REPLIC("-",220)
			LI:=li+1
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё IMPRESSAO DAS OBSERVACOES DIARIAS DOS MAPAS                               Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			
			IF (_ULTIMO == "S" .OR. LB3->LB3_DATA > DDATABASE .OR. EOF()) .AND. MV_PAR04 == 1
				DBSELECTAREA("LB3")  // MEDICOES DIARIAS
				SetRegua(Reccount())
				DBSETORDER(2)
				DBSEEK(XFILIAL('LB3')+LB2->LB2_TANQUE+LB2->LB2_COD+DTOS(_DATAINI),.T.)
				
				li:=61
				WHILE LB3->LB3_TANQUE == LB2->LB2_TANQUE .AND. LB3->LB3_COD == LB2->LB2_COD .AND. LB3->LB3_DATA <= DDATABASE .AND. ! EOF() .AND. LB3->LB3_FILIAL == XFILIAL('LB3')
					Cabec1:= "  Detalhamento das observacoes Diarias do tanque em questao "
					Cabec2:=""
					
					If li > 60
						li :=1
						li :=cabec(titulo,cabec1,cabec2,nomeprog,tamanho)
						LI:=li+1
					EndIf
					
					@ li,00 PSAY DTOC(LB3->LB3_DATA)+" - "+ALLTRIM(SUBSTR(LB3->LB3_OBS,1,85))+" "+ALLTRIM(SUBSTR(LB3->LB3_OBS,86,85))+" "+ALLTRIM(SUBSTR(LB3->LB3_OBS,171,85))
					li:=li+1
					@ li,00 PSAY REPLIC("_",220)
					li:=li+1
					DBSKIP()
					
				ENDDO
				Cabec1:="Dt|Med(mm)|    |Temp. |Vol. |    Amostra   |Dens. |Ft.Cr.|   ESTOQUE FISICO INICIAL (Litros)   |       E N T R A D A S (Litros)     |     S A I D A S (Litros)            | Saldo   |            PERDAS/SOBRAS              |"
				Cabec2:="  |Al.Tot.|Agua|Media |Agua | Temp.   Dens.|20  G | Vol. | No Tanque  Na Tub. Tot.Amb. Tot.20G | Receb.  Tranf.  Total     Acumul.  | Vendas    Transf.   Total    Acumul.| Teorio  |  No Dia     Acuml.    %Dia    %Acuml. |"				
				LI:=61
			ENDIF
			
			IF _ULTIMO == "S"
				li:=61
				EXIT
			ENDIF
		ENDDO
		DBSELECTAREA("LB2")
		DBSKIP()
	ENDDO
	
	Roda(0," ",Tamanho)
	Set device to Screen
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Se em disco, desvia para Spool                                            Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If aReturn[5] == 1    // Se Saida para disco, ativa SPOOL
		Set Printer TO
		Commit
		ourspool(wnrel)
	Endif
	ms_flush()
ENDIF

DBSELECTAREA("TRB")
DBCLOSEAREA()
Ferase(_cArqTrb+OrdBagExt())
Ferase(_cArqTrb+".DBF")
RETURN


// Substituido pelo assistente de conversao do AP5 IDE em 21/01/01 ==> FUNCTION GRAVA
Static FUNCTION GRAVA()
lOk:=.T.
DBSELECTAREA("SF5")
DBORDERNICKNAME("DCLSF5_01")
IF ! DBSEEK(XFILIAL('SF5')+"AP"+"R")
	MsgBox("Movimentos Internos Requisicao para Apuracao nao cadastrado","Atencao","info")
	lOk:=.F.
ELSE
	_TMR:=SF5->F5_CODIGO
ENDIF

IF ! DBSEEK(XFILIAL('SF5')+"AP"+"D")
	MsgBox("Movimentos Internos Devolucao para Apuracao nao cadastrado","Atencao","info")
	lOk:=.F.
ELSE
	_TMD:=SF5->F5_CODIGO
ENDIF
DBSELECTAREA("SF5")
DBSETORDER(1)

Begin Transaction

IF lOk
	IF MsgYesNO(" Confirma Fechamento do Tanque ") .AND. lOk
		IF DDATABASE > GETMV("MV_ULMES")
			DBSELECTAREA("LB3")
			DBSETORDER(1)
			IF DBSEEK(XFILIAL('LB3')+DTOS(TRB->DATA1)+TRB->COD+TRB->TANQUE)
				RECLOCK("LB3",.F.)
				LB3->LB3_OBS:=_OBS1+_OBS2+_OBS3
				MSUNLOCK()
				DBSELECTAREA("SD3")
				DBORDERNICKNAME("DCLSD3_01")
				_Local:=GETMV("MV_X_LBASE")
				_DIFER:=(_Val4-(_Val1+_Val2-_Val3))
				IF SD3->(DBSEEK(XFILIAL('SD3')+SPACE(nTamD3XNF)+"AP"+" "+DTOS(DDATABASE)+LB3->LB3_COD+_LOCAL+LB3->LB3_TANQUE))
					
					SF5->(DBSEEK(XFILIAL('SF5')+SD3->D3_TM))
					_QUANT:=IIF(SF5->F5_TIPO=='R',-SD3->D3_QUANT,SD3->D3_QUANT)
					IF _QUANT <> _DIFER
						IF MSGYESNO(" Tanque ja Encerrado neste Dia !!! Confirma Alteracao de Valores ??")
							DBSELECTAREA("LB3")
							RECLOCK("LB3",.F.)
							LB3->LB3_ENTRAD:=TRB->RECEB
							LB3->LB3_SAIDA  :=TRB->VENDAS
							LB3->LB3_ETRANS:=TRB->ETRANS
							LB3->LB3_STRANS:=TRB->STRANS
							
							IF (_Val4-(_Val1+_Val2-_Val3))<>0
								LB3->LB3_SOBRA  :=(_Val4-(_Val1+_Val2-_Val3))
							ELSE
								LB3->LB3_SOBRA  :=0
							ENDIF
							MSUNLOCK()
							DBSELECTAREA("SD3")
							RECLOCK("SD3",.F.)
							SD3->D3_ESTORNO:="S"
							MSUNLOCK()
							_NUMSEQ:=SD3->D3_NUMSEQ
							lMsErroAuto:=.F.
							aVetor:={ {"D3_TM",IIF(SD3->D3_TM<"501",_TMR,_TMD),NIL},;
							{"D3_COD",SD3->D3_COD,NIL},;
							{"D3_QUANT",SD3->D3_QUANT,NIL},;
							{"D3_LOCAL",SD3->D3_LOCAL,NIL},;
							{"D3_NUMSEQ",SD3->D3_NUMSEQ,NIL},;
							{"D3_DOC"  ,NextNumero("SD3",2,"D3_DOC",.T.),NIL},;
							{"D3_EMISSAO",SD3->D3_EMISSAO,NIL}}
							MSExecAuto({|x,y| mata240(x,y)},aVetor,3) //Inclusao
							If lMsErroAuto
								MOSTRAERRO()
								DisarmTransaction()
							Endif
							RECLOCK("SD3",.F.)
							SD3->D3_ESTORNO:="S"
							SD3->D3_TM:=IIF(SD3->D3_TM==_TMR,"999","499")
							SD3->D3_NUMSEQ:=_NUMSEQ
							MSUNLOCK()
							lMsErroAuto:=.F.
							SB1->(DBSEEK(XFILIAL('SB1')+LB3->LB3_COD))
							
							aVetor:={ {"D3_TM"     ,IIF(_Difer>0,_TMD,_TMR),NIL},;
							{"D3_COD"    ,LB3->LB3_COD,NIL},;
							{"D3_QUANT"  ,IIF(_Difer<0,(_Difer*-1),_Difer),NIL},;
							{"D3_LOCAL"  ,_LOCAL,NIL},;
							{"D3_X_TQ"  ,LB3->LB3_TANQUE,NIL},;
							{"D3_X_TMT"  ,"AP",NIL},;
							{"D3_DOC"  ,NextNumero("SD3",2,"D3_DOC",.T.),NIL},;
							{"D3_EMISSAO",DDATABASE,NIL}}
							MSExecAuto({|x,y| mata240(x,y)},aVetor,3) //Inclusao
							If lMsErroAuto
								MOSTRAERRO()
								DisarmTransaction()
							Endif
						ENDIF
					ENDIF
				ELSE
					DBSELECTAREA("LB3")
					RECLOCK("LB3",.F.)
					LB3->LB3_ENTRAD:=TRB->RECEB
					LB3->LB3_SAIDA  :=TRB->VENDAS
					LB3->LB3_ETRANS:=TRB->ETRANS
					LB3->LB3_STRANS:=TRB->STRANS
					
					IF (_Val4-(_Val1+_Val2-_Val3))<>0
						LB3->LB3_SOBRA  :=(_Val4-(_Val1+_Val2-_Val3))
					ELSE
						LB3->LB3_SOBRA  :=0
					ENDIF
					MSUNLOCK()
					
					IF _DIFER<>0
						lMsErroAuto:=.F.
						SB1->(DBSEEK(XFILIAL('SB1')+LB3->LB3_COD))
						DBSELECTAREA("SD3")
						aVetor:={ {"D3_TM"     ,IIF(_Difer>0,_TMD,_TMR),NIL},;
						{"D3_COD"    ,LB3->LB3_COD,NIL},;
						{"D3_QUANT"  ,IIF(_Difer<0,(_Difer*-1),_Difer),NIL},;
						{"D3_LOCAL"  ,_LOCAL,NIL},;
						{"D3_X_TQ"  ,LB3->LB3_TANQUE,NIL},;
						{"D3_X_TMT"  ,"AP",NIL},;
						{"D3_DOC"  ,NextNumero("SD3",2,"D3_DOC",.T.),NIL},;
						{"D3_EMISSAO",DDATABASE,NIL}}
						MSExecAuto({|x,y| mata240(x,y)},aVetor,3) //Inclusao
						If lMsErroAuto
							MOSTRAERRO()
     						DisarmTransaction()
						Endif
					ENDIF
				ENDIF
			ENDIF
			Close(Tela)
			DBSELECTAREA("TRB")
			DBSKIP()
		ELSE
			MsgBox("Nao vai Gravar","Fechamento ja Promovido em: "+DTOC(GETMV("MV_ULMES")),"Atencao","Info")
		ENDIF
	ENDIF
ELSE
	MsgInfo("Cadastre os movimentos")
	Close(Tela)
ENDIF

End Transaction

RETURN


Static Function Abandona()
Close(Tela)
dbselectarea("TRB")
dbgobottom()
DBSKIP()
Return


Static Function Proximo()
DBSELECTAREA("LB3")
DBSETORDER(1)
IF DBSEEK(XFILIAL('LB3')+DTOS(TRB->DATA1)+TRB->TANQUE+TRB->COD)
	RECLOCK("LB3",.F.)
	LB3->LB3_OBS:=_OBS1+_OBS2+_OBS3
	MSUNLOCK()
ENDIF

Close(Tela)
dbselectarea("TRB")
DBSKIP()
IF EOF()
	DBSKIP(-1)
ENDIF
Return

Static Function Anterior()
Close(Tela)
dbselectarea("TRB")
IF ! BOF()
	DBSKIP(-1)
ENDIF

Return