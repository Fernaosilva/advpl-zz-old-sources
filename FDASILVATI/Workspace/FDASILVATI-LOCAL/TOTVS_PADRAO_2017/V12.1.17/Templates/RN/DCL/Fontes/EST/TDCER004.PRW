/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤фo    Ё TDCER004 Ё Autor Ё TI0941 - ANTONIO CORD.Ё Data ЁJULHO/2002Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤фo Ё Relatorio de Saldos Em Estoque por Almoxarifado, consideranЁ╠╠
╠╠Ё          Ё Data do ultimo fechamento e movimentacoes ate data base    Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSolicit.  Ё                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁArquivos  Ё SB9,SD1,SD2,SD3,SF2                                        Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUpDate    Ё Especifico Template Combustiveis Estoque                   Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 17/01/01
#INCLUDE "TOPCONN.CH"

Template Function TDCER004()        // incluido pelo assistente de conversao do AP5 IDE em 17/01/01
Local I:=0, J:=0
Local nTamSX1   := Len(SX1->X1_GRUPO)

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Declaracao de variaveis utilizadas no programa atraves da funcao    Ё
//Ё SetPrvt, que criara somente as variaveis definidas pelo usuario,    Ё
//Ё identificando as variaveis publicas do sistema utilizadas no codigo Ё
//Ё Incluido pelo assistente de conversao do AP5 IDE                    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

SetPrvt("_CAREA,_NREC,_CIND,ATANQUE,TAMANHO,LIMITE")
SetPrvt("CDESC1,CDESC2,CDESC3,WNREL,NOMEPROG,NLASTKEY")
SetPrvt("CSTRING,ARETURN,LI,LCONTINUA,M_PAG,APERG")
SetPrvt("CPERG,TITULO,_CCAB2,_ASTRUC,ATAM,_CARQTRB")
SetPrvt("ASUBTRAS,CQUERY,_FATOR,_HORA,_PERC,_DATA")
SetPrvt("_SALDO,NPOS,CABEC1,CABEC2,_CESSI,_TOTAL1")
SetPrvt("_TOTAL2,_TOTAL3,_TOTAL4,_TOTAL5,_TOTAL6,_TOTGER")
SetPrvt("ATOTPRO,ALMO,_DESCRI,_UN,TOT1,TOT2")
SetPrvt("TOT3,TOT4,TOT5,TOT6,TOT7,TOT8")
SetPrvt("TOT9,TOT10,TOT11,TOT12,TOT13,TOT14")
SetPrvt("TOT15,I,_SALIAS,AREGS,J,")

Private m_pag := 01

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salva a integridade dos Arqquivos.                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
_cArea     := Alias()
_nRec      := Recno()
_cInd      := IndexOrd()
aTanque:={}
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define Vari═veis Parametros                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//зддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Vari═veis utilizadas para par┐metros              Ё
//Ё mv_par01  // Data Base                            Ё
//Ё mv_par02  // De Cessionario                       Ё
//Ё mv_par03  // Ate Cessionario                      Ё
//Ё mv_par04  // Produto de                           Ё
//Ё mv_par05  // Produto Ate.                         Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддды


Tamanho   := "G"
Limite    := 220
cDesc1    := PadC("Este programa tem como objetivo imprimir o relatorio de   ",74)
cDesc2    := PadC("Saldos em Estoque por Cessionario, partindo do ulimo fecha-",74)
cDesc3    := PadC("mento e considerando movimentacoes ate a data base. Par.01",74)
wnrel     := "CER004"
nomeprog  := "TDCER004"
nLastkey  :=  0
cString   := "SD2"
aReturn   := {"Branco",1,"Comercial",2,2,1,"",1}
li        :=  66
lContinua := .T.
CHKTEMPLATE("DCLEST")
_cPerg    :="CER004"
_aRegs    :={}
aAdd(_aRegs,{_cPerg,"01","Data Base.... .... ?","","","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"02","De Local.......... ?","","","mv_ch2","C",02,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"03","Ate Local ........ ?","","","mv_ch3","C",02,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"04","De Produto........ ?","","","mv_ch4","C",15,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SB1","",""})
aAdd(_aRegs,{_cPerg,"05","Ate Produto....... ?","","","mv_ch5","C",15,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SB1","",""})
aAdd(_aRegs,{_cPerg,"06","Data Base Fechamen ?","","","mv_ch6","D",08,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"07","Tipo.............. ?","","","mv_ch7","N",01,0,0,"C","","mv_par07","Interno","","","","","Externo","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"08","Dados............. ?","","","mv_ch8","N",01,0,0,"C","","mv_par08","Todos","","","","","Cessionaria","","","","","Resumo","","","","","","","","","","","","","","","",""})

aAdd(_aRegs,{_cPerg,"09","Produto........... ?","","","mv_ch9","C",50,0,0,"R","","mv_par09","","","","B1_COD","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"10","Grupo de Produtos. ?","","","mv_cha","C",50,0,0,"R","","mv_par10","","","","B1_GRUPO","","","","","","","","","","","","","","","","","","","","","","",""})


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

titulo := "Mapa Demonstrativo de Estoque por Cessionaria Para data de : "+DTOC(MV_PAR01)

dbselectarea("SX1")
dbgotop()
IF DBSEEK(PADR(_cPerg,nTamSX1)+"07")
	RECLOCK("SX1",.F.)
	SX1->X1_CNT01:="'"+DTOC(GetMV("MV_ULMES"))+"'"
	MSUNLOCK()
ENDIF

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Envia controle para a funcao SETPRINT                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//areturn[4]==formato
//areturn[5]==m║dia
//areturn[7]==filtro
//areturn[8]==ordem

//wnrel
// 8=.f.= desabilita dicionario de dados
// 9=mostra ordem
//10=comprimido/normal
//11=tamanho da letra
//12=habilita filtro

//m_pag:=1.1  NAO IMPRIME PAGINA DE PARAMETROS

wnrel := SetPrint(cString,wnrel,_cPerg,Titulo,cDesc1,cDesc2,cDesc3,.F.,,.F.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)
If nLastKey == 27
	Return
Endif
_cCab2:=""
//      здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//      Ё Impressфo do dados.                                      Ё
//      юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

Processa({|| RunProc() }, "Processa")

return NIL

Static Function RunProc()
Local oTempTable

//здддддддддддддддддддддддддддддд©
//Ё Cria Arquivo de Trabalho TRB Ё
//юдддддддддддддддддддддддддддддды
_aStruc := {}

aTam := TamSX3("B2_COD")
AaDd(_aStruc,{ "COD" , "C" , aTam[1],aTam[2] })

aTam := TamSX3("B2_LOCAL")
AaDd(_aStruc,{ "LOCAL1" , "C" , aTam[1],aTam[2] })

aTam := TamSX3("B2_QATU")
AaDd(_aStruc,{ "QINI" , "N" , aTam[1],aTam[2] })

aTam := TamSX3("B2_QATU")
AaDd(_aStruc,{ "QENTF" , "N" , aTam[1],aTam[2] })

aTam := TamSX3("B2_QATU")
AaDd(_aStruc,{ "QENTB" , "N" , aTam[1],aTam[2] })


aTam := TamSX3("B2_QATU")
AaDd(_aStruc,{ "QSAIF" , "N" , aTam[1],aTam[2] })

aTam := TamSX3("B2_QATU")
AaDd(_aStruc,{ "QSAIB" , "N" , aTam[1],aTam[2] })

aTam := TamSX3("B2_QATU")
AaDd(_aStruc,{ "OENT" , "N" , aTam[1],aTam[2] })

aTam := TamSX3("B2_QATU")
AaDd(_aStruc,{ "OSAI" , "N" , aTam[1],aTam[2] })

aTam := TamSX3("B2_QATU")
AaDd(_aStruc,{ "EQ_R" , "N" , aTam[1],aTam[2] })

aTam := TamSX3("B2_QATU")
AaDd(_aStruc,{ "EQ_D" , "N" , aTam[1],aTam[2] })

aTam := TamSX3("B2_QATU")
AaDd(_aStruc,{ "BO_R" , "N" , aTam[1],aTam[2] })

aTam := TamSX3("B2_QATU")
AaDd(_aStruc,{ "BO_D" , "N" , aTam[1],aTam[2] })

aTam := TamSX3("B2_QATU")
AaDd(_aStruc,{ "DE_R" , "N" , aTam[1],aTam[2] })

aTam := TamSX3("B2_QATU")
AaDd(_aStruc,{ "DE_D" , "N" , aTam[1],aTam[2] })

aTam := TamSX3("B2_QATU")
AaDd(_aStruc,{ "PR_R" , "N" , aTam[1],aTam[2] })

aTam := TamSX3("B2_QATU")
AaDd(_aStruc,{ "PR_D" , "N" , aTam[1],aTam[2] })

aTam := TamSX3("B2_QATU")
AaDd(_aStruc,{ "AP_R" , "N" , aTam[1],aTam[2] })

aTam := TamSX3("B2_QATU")
AaDd(_aStruc,{ "AP_D" , "N" , aTam[1],aTam[2] })

aTam := TamSX3("B2_QATU")
AaDd(_aStruc,{ "TR_R" , "N" , aTam[1],aTam[2] })

aTam := TamSX3("B2_QATU")
AaDd(_aStruc,{ "TR_D" , "N" , aTam[1],aTam[2] })


aTam := TamSX3("B2_QATU")
AaDd(_aStruc,{ "Q022" , "N" , aTam[1],aTam[2] })

aTam := TamSX3("B2_QATU")
AaDd(_aStruc,{ "SNTQ" , "N" , aTam[1],aTam[2] })

aTam := TamSX3("B2_QATU")
AaDd(_aStruc,{ "NCONT" , "N" , aTam[1],aTam[2] })

_cArqTrb := "TRB"

oTempTable := FwTemporaryTable():New(_cArqTrb)
oTempTable:SetFields(_aStruc)
oTemptable:AddIndex("1",{"LOCAL1","COD"})
oTempTable:Create()

aSubtraS:={}
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё GRAVA SALDO DE FECHAMENTO                     Ё
//юддддддддддддддддддддддддддддддддддддддддддддддды

DBSELECTAREA("SB9")
DBORDERNICKNAME("DCLSB9_01")
IF DBSEEK(xFilial("SB9")+DTOS(MV_PAR06))
	ProcRegua(RecCount())
	WHILE xFilial("SB9") == SB9->B9_FILIAL .AND. DTOS(SB9->B9_DATA) == DTOS(MV_PAR06) .AND. ! EOF()
		IncProc(" Processando Arquivo de Fechamento Estoque SB9")
		SB1->(DBSEEK(XFILIAL()+SB9->B9_COD))
		IF SB9->B9_LOCAL < MV_PAR02 .OR. SB9->B9_LOCAL > MV_PAR03;
			.OR. SB9->B9_COD < MV_PAR04 .OR. SB9->B9_COD > MV_PAR05 .or. !FiltrarDBF(SB9->B9_COD)
			DBSKIP()
			LOOP
		ENDIF
		
		DBSELECTAREA("TRB")
		IF ! DBSEEK(SB9->B9_LOCAL+SB9->B9_COD)
			RECLOCK("TRB",.T.)
			TRB->LOCAL1:=SB9->B9_LOCAL
			TRB->COD  := SB9->B9_COD
			TRB->QINI := SB9->B9_QINI
		ELSE
			RECLOCK("TRB",.F.)
			TRB->QINI :=TRB->QINI + SB9->B9_QINI
		ENDIF
		MSUNLOCK()
		DBSELECTAREA("SB9")
		DBSKIP()
	ENDDO
ELSE
	MsgAlert("Nao Existe Fechamento na Data "+dtoc(MV_PAR06)+" Especificada  Verificar !!!")
	//DBSELECTAREA("TRB")
	//DBCLOSEAREA()

	oTempTable:Delete()
	
	RETURN
ENDIF




//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicio da Apuracao das notas fiscais de saidas               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//здддддддддддддддддддддддддддддд©
//Ё MONTA QUERY PARA CONSULTA SF2Ё
//юдддддддддддддддддддддддддддддды
IF SUBSTR(RDDNAME(),1,6) <> 'DBFCDX'
	If Select("TMP1") > 0     // Verificando se o alias esta em uso
		dbSelectArea("TMP1")
		dbCloseArea()
	EndIf
	
	cQuery := "SELECT SF2.F2_EMISSAO EMISSAO,SF2.F2_X_DATA DATA1,SD2.D2_LOCAL LOCAL1,SD2.D2_COD COD, SUM(SD2.D2_QUANT) QUANT, SUM(SD2.D2_X_QTD1) QTD1, SUM(SD2.D2_X_QTD2) QTD2, SUM(SD2.D2_X_QTD3) QTD3  "
	cQuery := cQuery + " FROM "+RetSqlName("SF2")+" SF2, "+RetSqlName("SD2")+" SD2, "+RetSqlName("SF4")+" SF4 ,"+RetSqlName("SB1")+" SB1"
	cQuery := cQuery + " WHERE SF2.F2_EMISSAO >= '"+DTOS(MV_PAR06-4)+"' AND "
	cQuery := cQuery + "       SF2.F2_EMISSAO <= '"+DTOS(MV_PAR01+3)+"' AND "
	cQuery := cQuery + "       SF2.F2_FILIAL  = '"+xFilial("SF2")+"' AND "
	cQuery := cQuery + "       SF2.F2_FILIAL   = SD2.D2_FILIAL AND "
	cQuery := cQuery + "       SF2.F2_DOC      = SD2.D2_DOC AND "
	cQuery := cQuery + "       SF2.F2_SERIE    = SD2.D2_SERIE AND "
	cQuery := cQuery + "       SD2.D2_COD     >= '"+MV_PAR04+"' AND "
	cQuery := cQuery + "       SD2.D2_COD     <= '"+MV_PAR05+"' AND "
	cQuery := cQuery + "       SD2.D2_LOCAL   >= '"+MV_PAR02+"' AND "
	cQuery := cQuery + "       SD2.D2_LOCAL   <= '"+MV_PAR03+"' AND "
	cQuery := cQuery + "       SD2.D2_TES      = SF4.F4_CODIGO AND "
	cQuery := cQuery + "       SF4.F4_ESTOQUE  = 'S' AND "
	cQuery := cQuery + "       SF2.D_E_L_E_T_  <> '*' AND "
	cQuery := cQuery + "       SD2.D_E_L_E_T_  <> '*' AND "
	cQuery := cQuery + "       SF4.D_E_L_E_T_  <> '*' "
	cQuery := cQuery + FiltrarSql("SD2.D2_COD")
	cQuery := cQuery + " GROUP BY SF2.F2_EMISSAO,SF2.F2_X_DATA,SF2.F2_X_HORA,SD2.D2_LOCAL,SD2.D2_COD "
	MEMOWRIT("TMP1.SQL",cQuery)
	TCQUERY cQuery NEW ALIAS "TMP1"

	DBSELECTAREA("TMP1")
	DBGOTOP()
	ProcRegua(Reccount())
	WHILE ! EOF()
		IncProc()
		SB1->(DBSEEK(XFILIAL()+TMP1->COD))
		IF TMP1->EMISSAO > DTOS(MV_PAR06) .AND. TMP1->EMISSAO <= DTOS(MV_PAR01)
			DBSELECTAREA("TRB")
			IF ! DBSEEK(TMP1->LOCAL1+TMP1->COD)
				RECLOCK("TRB",.T.)
				TRB->LOCAL1:=TMP1->LOCAL1
				TRB->COD   :=TMP1->COD
				TRB->QSAIF :=TMP1->QUANT
			ELSE
				RECLOCK("TRB",.F.)
				TRB->QSAIF :=TRB->QSAIF + TMP1->QUANT
			ENDIF
			MSUNLOCK()
		ENDIF
		
		IF TMP1->DATA1 > DTOS(MV_PAR06) .AND. TMP1->DATA1 <= DTOS(MV_PAR01)
			IF SB1->B1_X_REQUI<>"S"
				DBSELECTAREA("TRB")
				IF ! DBSEEK(TMP1->LOCAL1+TMP1->COD)
					RECLOCK("TRB",.T.)
					TRB->LOCAL1:=TMP1->LOCAL1
					TRB->COD   :=TMP1->COD
					TRB->QSAIB :=TMP1->QTD1
				ELSE
					RECLOCK("TRB",.F.)
					TRB->QSAIB :=TRB->QSAIB + TMP1->QTD1
				ENDIF
				MSUNLOCK()
			ELSE
				/*/
				DBSELECTAREA("TRB")
				IF ! DBSEEK(TMP1->LOCAL1+TMP1->COD)
					RECLOCK("TRB",.T.)
					TRB->LOCAL1:=TMP1->LOCAL1
					TRB->COD   :=TMP1->COD
					TRB->QSAIB :=TMP1->QUANT
				ELSE
					RECLOCK("TRB",.F.)
					TRB->QSAIB :=TRB->QSAIB + TMP1->QUANT
				ENDIF
				MSUNLOCK()
				/*/
				DBSELECTAREA("SG1")
				DBORDERNICKNAME("DCLSG1_01")
				DBSEEK(XFILIAL()+TMP1->COD+TMP1->DATA1,.T.)
				dFim:=SG1->G1_FIM
				WHILE TMP1->COD == SG1->G1_COD .AND. ! EOF() .AND. dFim == SG1->G1_FIM
					DBSELECTAREA("TRB")
					_SEQ:=SUBSTR(SG1->G1_TRT,3,1)
					If !(_SEQ $ "1|2|3") .Or. !FiltrarDBF(SG1->G1_COMP)
						DBSELECTAREA("SG1")
						DBSKIP()
						Loop
					EndIf
					_QTD:="TMP1->QTD"+_SEQ
					DBSELECTAREA("TRB")
					IF ! DBSEEK(TMP1->LOCAL1+SG1->G1_COMP)
						RECLOCK("TRB",.T.)
						TRB->LOCAL1 :=TMP1->LOCAL1
						TRB->COD    :=SG1->G1_COMP
						TRB->QSAIB  :=&(_QTD)
					ELSE
						RECLOCK("TRB",.F.)
						TRB->QSAIB :=TRB->QSAIB + &(_QTD)
					ENDIF
					MSUNLOCK()
					DBSELECTAREA("SG1")
					DBSKIP()
				ENDDO
			ENDIF
		ENDIF
		DBSELECTAREA("TMP1")
		DBSKIP()
	ENDDO
ELSE
	DBSELECTAREA("SD2")
	DBSETORDER(5)
	ProcRegua(Reccount())
	DBSEEK(XFILIAL()+DTOS(MV_PAR06-4),.T.)
	WHILE ! EOF() .AND. SD2->D2_EMISSAO <= MV_PAR01+4 .AND. SD2->D2_FILIAL == xFilial("SD2")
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
		SF2->(DBSETORDER(1))
		(SF2->(DBSEEK(XFILIAL()+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA)))
		
		DBSELECTAREA("TRB")
		IncProc()
		SB1->(DBSEEK(XFILIAL()+SD2->D2_COD))
		IF SD2->D2_EMISSAO > MV_PAR06 .AND. SD2->D2_EMISSAO <= MV_PAR01
			DBSELECTAREA("TRB")
			IF ! DBSEEK(SD2->D2_LOCAL+SD2->D2_COD)
				RECLOCK("TRB",.T.)
				TRB->LOCAL1:=SD2->D2_LOCAL
				TRB->COD   :=SD2->D2_COD
				TRB->QSAIF :=SD2->D2_QUANT
			ELSE
				RECLOCK("TRB",.F.)
				TRB->QSAIF :=TRB->QSAIF + SD2->D2_QUANT
			ENDIF
			MSUNLOCK()
		ENDIF
		
		IF SF2->F2_X_DATA > MV_PAR06 .AND. SF2->F2_X_DATA <= MV_PAR01
			IF SB1->B1_X_REQUI<>"S"
				DBSELECTAREA("TRB")
				IF ! DBSEEK(SD2->D2_LOCAL+SD2->D2_COD)
					RECLOCK("TRB",.T.)
					TRB->LOCAL1:=SD2->D2_LOCAL
					TRB->COD   :=SD2->D2_COD
					TRB->QSAIB :=SD2->D2_X_QTD1
				ELSE
					RECLOCK("TRB",.F.)
					TRB->QSAIB :=TRB->QSAIB + SD2->D2_X_QTD1
				ENDIF
				MSUNLOCK()
			ELSE
				/*/
				DBSELECTAREA("TRB")
				IF ! DBSEEK(SD2->D2_LOCAL+SD2->D2_COD)
					RECLOCK("TRB",.T.)
					TRB->LOCAL1:=SD2->D2_LOCAL
					TRB->COD   :=SD2->D2_COD
					TRB->QSAIB :=SD2->D2_X_QTD1
				ELSE
					RECLOCK("TRB",.F.)
					TRB->QSAIB :=TRB->QSAIB + SD2->D2_X_QTD1
				ENDIF
				MSUNLOCK()
				/*/
				DBSELECTAREA("SG1")
				DBORDERNICKNAME("DCLSG1_01")
				DBSEEK(XFILIAL()+SD2->D2_COD+DTOS(SF2->F2_X_DATA),.T.)
				dFim:=SG1->G1_FIM
				WHILE SD2->D2_COD == SG1->G1_COD .AND. ! EOF() .AND. dFim == SG1->G1_FIM
					DBSELECTAREA("TRB")
					_SEQ:=SUBSTR(SG1->G1_TRT,3,1)
					_QTD:="SD2->D2_X_QTD"+_SEQ
					DBSELECTAREA("TRB")
					IF ! DBSEEK(SD2->D2_LOCAL+SG1->G1_COMP)
						RECLOCK("TRB",.T.)
						TRB->LOCAL1 :=SD2->D2_LOCAL
						TRB->COD    :=SG1->G1_COMP
						TRB->QSAIB  :=&(_QTD)
					ELSE
						RECLOCK("TRB",.F.)
						TRB->QSAIB :=TRB->QSAIB + &(_QTD)
					ENDIF
					MSUNLOCK()
					DBSELECTAREA("SG1")
					DBSKIP()
				ENDDO
			ENDIF
		ENDIF
		DBSELECTAREA("SD2")
		DBSKIP()
	ENDDO
ENDIF
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicio da apuracao das Notas Fiscais de Entrada              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//здддддддддддддддддддддддддддддд©
//Ё MONTA QUERY PARA CONSULTA SD1Ё
//юдддддддддддддддддддддддддддддды
IF SUBSTR(RDDNAME(),1,6) <> 'DBFCDX'
	
	If Select("TMP2") > 0     // Verificando se o alias esta em uso
		dbSelectArea("TMP2")
		dbCloseArea()
	EndIf
	
	cQuery := "SELECT SD1.D1_DTDIGIT DTDIGIT,SD1.D1_X_TQ TANQUE,SD1.D1_LOCAL LOCAL1, SD1.D1_COD COD,SD1.D1_X_VIA VIATRAN,SD1.D1_TES TES, SUM(SD1.D1_QUANT) QUANT, SUM(SD1.D1_X_QTD1) QTD1 "
	cQuery := cQuery + " FROM "+RetSqlName("SD1")+" SD1, "+RetSqlName("SF4")+" SF4, "+RetSqlName("SB1")+" SB1 "
	cQuery := cQuery + " WHERE SD1.D1_DTDIGIT >= '"+DTOS(MV_PAR06+1)+"' AND "
	cQuery := cQuery + "       SD1.D1_DTDIGIT <= '"+DTOS(MV_PAR01)+"' AND "
	cQuery := cQuery + "       SD1.D1_FILIAL  = '"+xFilial("SD1")+"' AND "
	cQuery := cQuery + "       SD1.D1_COD     >= '"+MV_PAR04+"' AND "
	cQuery := cQuery + "       SD1.D1_COD     <= '"+MV_PAR05+"' AND "
	cQuery := cQuery + "       SD1.D1_LOCAL   >= '"+MV_PAR02+"' AND "
	cQuery := cQuery + "       SD1.D1_LOCAL   <= '"+MV_PAR03+"' AND "
	cQuery := cQuery + "       SD1.D1_TES      = SF4.F4_CODIGO AND "
	cQuery := cQuery + "       SF4.F4_ESTOQUE  = 'S' AND "
	cQuery := cQuery + "       SD1.D_E_L_E_T_  <> '*' AND "
	cQuery := cQuery + "       SF4.D_E_L_E_T_  <> '*' "
	cQuery := cQuery + FiltrarSql("SD1.D1_COD")
	cQuery := cQuery + " GROUP BY SD1.D1_DTDIGIT,SD1.D1_X_TQ,SD1.D1_LOCAL,SD1.D1_COD,SD1.D1_X_VIA,SD1.D1_TES "
	MEMOWRIT("TMP2.SQL",cQuery)
	TCQUERY cQuery NEW ALIAS "TMP2"
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Apuracao das  Movimentacoes Internas                         Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	DBSELECTAREA("TMP2")
	DBGOTOP()
	ProcRegua(Reccount())
	WHILE ! EOF()
		IncProc()
		
		DBSELECTAREA("TRB")
		IF ! DBSEEK(TMP2->LOCAL1+TMP2->COD)
			RECLOCK("TRB",.T.)
			TRB->LOCAL1:=TMP2->LOCAL1
			TRB->COD  :=TMP2->COD
			TRB->QENTF :=TMP2->QUANT
		ELSE
			RECLOCK("TRB",.F.)
			TRB->QENTF :=TRB->QENTF + TMP2->QUANT
		ENDIF
		
		IF EMPTY(TMP2->VIATRAN)
			DBSELECTAREA("TMP2")
			DBSKIP()
			LOOP
		ENDIF
		
		DBSELECTAREA("TRB")
		IF ! DBSEEK(TMP2->LOCAL1+TMP2->COD)
			RECLOCK("TRB",.T.)
			TRB->LOCAL1:=TMP2->LOCAL1
			TRB->COD   :=TMP2->COD
			TRB->QENTB :=TMP2->QTD1
		ELSE
			RECLOCK("TRB",.F.)
			TRB->QENTB := TRB->QENTB + TMP2->QTD1
		ENDIF
		
		MSUNLOCK()
		DBSELECTAREA("TMP2")
		DBSKIP()
	ENDDO
ELSE
	DBSELECTAREA("SD1")
	DBSETORDER(6)
	ProcRegua(Reccount())
	DBSEEK(XFILIAL()+DTOS(MV_PAR06+1),.T.)
	WHILE ! EOF() .AND. SD1->D1_DTDIGIT <= MV_PAR01 .AND. SD1->D1_FILIAL == xFilial("SD1")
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
		DBSELECTAREA("TRB")
		IF ! DBSEEK(SD1->D1_LOCAL+SD1->D1_COD)
			RECLOCK("TRB",.T.)
			TRB->LOCAL1:=SD1->D1_LOCAL
			TRB->COD   :=SD1->D1_COD
			TRB->QENTF :=SD1->D1_QUANT
		ELSE
			RECLOCK("TRB",.F.)
			TRB->QENTF :=TRB->QENTF + SD1->D1_QUANT
		ENDIF
		
		IF SD1->D1_X_ATUTQ<>'S'
			DBSELECTAREA("SD1")
			DBSKIP()
			LOOP
		ENDIF
		
		DBSELECTAREA("TRB")
		IF ! DBSEEK(SD1->D1_LOCAL+SD1->D1_COD)
			RECLOCK("TRB",.T.)
			TRB->LOCAL1:=SD1->D1_LOCAL
			TRB->COD   :=SD1->D1_COD
			TRB->QENTB :=SD1->D1_X_QTD1
		ELSE
			RECLOCK("TRB",.F.)
			TRB->QENTB := TRB->QENTB + SD1->D1_X_QTD1
		ENDIF
		
		MSUNLOCK()
		DBSELECTAREA("SD1")
		DBSKIP()
	ENDDO
	
	
ENDIF


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicio da Apuracao das notas fiscais saidas nao baixadas     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//здддддддддддддддддддддддддддддд©
//Ё MONTA QUERY PARA CONSULTA SF2Ё
//юдддддддддддддддддддддддддддддды
IF SUBSTR(RDDNAME(),1,6) <> 'DBFCDX'
	
	If Select("TMP3") > 0     // Verificando se o alias esta em uso
		dbSelectArea("TMP3")
		dbCloseArea()
	EndIf
	
	cQuery := "SELECT SD2.D2_LOCAL LOCAL1,SD2.D2_COD COD, SUM(SD2.D2_QUANT) QUANT "
	cQuery := cQuery + " FROM "+RetSqlName("SF2")+" SF2, "+RetSqlName("SF4")+" SF4, "+RetSqlName("SD2")+" SD2, "+RetSqlName("SB1")+" SB1 "
	cQuery := cQuery + " WHERE SF2.F2_EMISSAO >= '"+DTOS(MV_PAR06+1)+"' AND "
	cQuery := cQuery + "       SF2.F2_EMISSAO <= '"+DTOS(MV_PAR01)+"' AND "
	cQuery := cQuery + "       SF2.F2_FILIAL  = '"+xFilial("SF2")+"' AND "
	cQuery := cQuery + "( SF2.F2_X_DATA > '"+DTOS(MV_PAR01)+"' OR SF2.F2_X_DATA = '      ' ) AND "
	cQuery := cQuery + "       SF2.F2_FILIAL   = SD2.D2_FILIAL AND "
	cQuery := cQuery + "       SF2.F2_DOC     = SD2.D2_DOC AND "
	cQuery := cQuery + "       SF2.F2_SERIE   = SD2.D2_SERIE AND "
	cQuery := cQuery + "       SD2.D2_COD     >= '"+MV_PAR04+"' AND "
	cQuery := cQuery + "       SD2.D2_COD     <= '"+MV_PAR05+"' AND "
	cQuery := cQuery + "       SD2.D2_LOCAL   >= '"+MV_PAR02+"' AND "
	cQuery := cQuery + "       SD2.D2_LOCAL   <= '"+MV_PAR03+"' AND "
	cQuery := cQuery + "       SD2.D2_TES      = SF4.F4_CODIGO AND "
	cQuery := cQuery + "       SF4.F4_ESTOQUE  = 'S' AND "
	cQuery := cQuery + "       SD2.D_E_L_E_T_  <> '*' AND "
	cQuery := cQuery + "       SF4.D_E_L_E_T_  <> '*' AND "
	cQuery := cQuery + "       SF2.D_E_L_E_T_  <> '*' "
	cQuery := cQuery + FiltrarSql("SD2.D2_COD")
	cQuery := cQuery + " GROUP BY SD2.D2_LOCAL,SD2.D2_COD "
	MEMOWRIT("TMP3.SQL",cQuery)
	TCQUERY cQuery NEW ALIAS "TMP3"
	
	DBSELECTAREA("TMP3")
	DBGOTOP()
	ProcRegua(Reccount())
	WHILE ! EOF()
		IncProc()
		DBSELECTAREA("TRB")
		IF ! DBSEEK(TMP3->LOCAL1+TMP3->COD)
			RECLOCK("TRB",.T.)
			TRB->LOCAL1:=TMP3->LOCAL1
			TRB->COD   :=TMP3->COD
			TRB->SNTQ  :=TMP3->QUANT
		ELSE
			RECLOCK("TRB",.F.)
			TRB->SNTQ :=TRB->SNTQ + TMP3->QUANT
		ENDIF
		MSUNLOCK()
		DBSELECTAREA("TMP3")
		DBSKIP()
		
	ENDDO
ELSE
	DBSELECTAREA("SD2")
	DBSETORDER(5)
	ProcRegua(Reccount())
	DBSEEK(XFILIAL()+DTOS(MV_PAR06+1),.T.)
	WHILE ! EOF() .AND. SD2->D2_EMISSAO <= MV_PAR01 .AND. SD2->D2_FILIAL == xFilial("SD2")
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
		SF2->(DBSETORDER(1))
		(SF2->(DBSEEK(XFILIAL()+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA)))
		
		IF SF2->F2_X_DATA > MV_PAR01 .OR. EMPTY(SF2->F2_X_DATA)
		ELSE
			DBSKIP()
			LOOP
		ENDIF
		
		DBSELECTAREA("TRB")
		IF ! DBSEEK(SD2->D2_LOCAL+SD3->D3_COD)
			RECLOCK("TRB",.T.)
			TRB->LOCAL1:=SD2->D2_LOCAL
			TRB->COD   :=SD2->D2_COD
			TRB->SNTQ  :=SD2->D2_QUANT
		ELSE
			RECLOCK("TRB",.F.)
			TRB->SNTQ :=TRB->SNTQ + SD2->D2_QUANT
		ENDIF
		MSUNLOCK()
		DBSELECTAREA("SD2")
		DBSKIP()
	ENDDO
ENDIF

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё PROCESSAMENTO DAS ENTRADAS NAO BAIXADAS       Ё
//юддддддддддддддддддддддддддддддддддддддддддддддды
IF SUBSTR(RDDNAME(),1,6) <> 'DBFCDX'
	If Select("TMP4") > 0     // Verificando se o alias esta em uso
		dbSelectArea("TMP4")
		dbCloseArea()
	EndIf
	
	cQuery := "SELECT SD1.D1_TES TES,SD1.D1_LOCAL LOCAL, SD1.D1_COD COD, SUM(SD1.D1_QUANT) QUANT "
	cQuery := cQuery + " FROM "+RetSqlName("SD1")+" SD1, "+RetSqlName("SF4")+" SF4, " +RetSqlName("SB1")+" SB1 " 
	cQuery := cQuery + " WHERE SD1.D1_DTDIGIT >= '"+DTOS(MV_PAR06+1)+"' AND "
	cQuery := cQuery + "       SD1.D1_DTDIGIT <= '"+DTOS(MV_PAR01)+"' AND "
	cQuery := cQuery + "       SD1.D1_FILIAL  = '"+xFilial("SD1")+"' AND "
	cQuery := cQuery + "       SD1.D1_COD     >= '"+MV_PAR04+"' AND "
	cQuery := cQuery + "       SD1.D1_COD     <= '"+MV_PAR05+"' AND "
	cQuery := cQuery + "       SD1.D1_LOCAL   >= '"+MV_PAR02+"' AND "
	cQuery := cQuery + "       SD1.D1_LOCAL   <= '"+MV_PAR03+"' AND "
	cQuery := cQuery + "       SD1.D1_TES      = SF4.F4_CODIGO AND "
	cQuery := cQuery + "       SD1.D1_X_ATUTQ   <>'S' AND "
	cQuery := cQuery + "       SF4.F4_ESTOQUE  = 'S' AND "
	cQuery := cQuery + "       SD1.D_E_L_E_T_  <> '*' AND "
	cQuery := cQuery + "       SF4.D_E_L_E_T_  <> '*' "
	cQuery := cQuery + FiltrarSql("SD1.D1_COD")
	cQuery := cQuery + " GROUP BY SD1.D1_TES,SD1.D1_LOCAL,SD1.D1_COD "
	
	MEMOWRIT("TMP4.SQL",cQuery)
	TCQUERY cQuery NEW ALIAS "TMP4"
	
	DBSELECTAREA("TMP4")
	DBGOTOP()
	ProcRegua(Reccount())
	WHILE ! EOF()
		IncProc()
		DBSELECTAREA("TRB")
		IF ! DBSEEK(TMP4->LOCAL+TMP4->COD)
			RECLOCK("TRB",.T.)
			TRB->LOCAL:=TMP4->LOCAL
			TRB->COD  :=TMP4->COD
			TRB->SNTQ := -TMP4->QUANT
		ELSE
			RECLOCK("TRB",.F.)
			TRB->SNTQ :=TRB->SNTQ - TMP4->QUANT
		ENDIF
		MSUNLOCK()
		DBSELECTAREA("TMP4")
		DBSKIP()
	ENDDO
ELSE
	DBSELECTAREA("SD1")
	DBSETORDER(6)
	ProcRegua(Reccount())
	DBSEEK(XFILIAL()+DTOS(MV_PAR06+1),.T.)
	WHILE ! EOF() .AND. SD1->D1_DTDIGIT <= MV_PAR01 .AND. SD1->D1_FILIAL == xFilial("SD1")
		IncProc(" Processando Entradas ")
		IF SD1->D1_X_ATUTQ=='S'
			DBSKIP()
			LOOP
		ENDIF
		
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
		DBSELECTAREA("TRB")
		IF ! DBSEEK(SD1->D1_LOCAL+SD1->D1_COD)
			RECLOCK("TRB",.T.)
			TRB->LOCAL1:=SD1->D1_LOCAL
			TRB->COD   :=SD1->D1_COD
			TRB->SNTQ  :=-SD1->D1_QUANT
		ELSE
			RECLOCK("TRB",.F.)
			TRB->SNTQ :=TRB->SNTQ - SD1->D1_QUANT
		ENDIF
		MSUNLOCK()
		DBSELECTAREA("SD1")
		DBSKIP()
	ENDDO
ENDIF


IF SUBSTR(RDDNAME(),1,6) <> 'DBFCDX'
	
	dbSelectArea("TMP1")
	dbCloseArea()
	
	dbSelectArea("TMP2")
	dbCloseArea()
	
	dbSelectArea("TMP3")
	dbCloseArea()
	
	dbSelectArea("TMP4")
	dbCloseArea()
	
ENDIF

DBSELECTAREA("LB3")
DBSETORDER(1)
DBSEEK(XFILIAL()+DTOS(MV_PAR01+1),.T.)
_DATA:=LB3->LB3_DATA
WHILE _DATA == LB3->LB3_DATA .AND. ! EOF()
	LB2->(DBSEEK(XFILIAL()+LB3->LB3_TANQUE))
	_SALDO:=((LB3->LB3_VOLPRO-LB3->LB3_VOLAGU)+LB2->LB2_VOLTUB)*LB3->LB3_FATCOR
	nPos := aScan(aTANQUE,{ |X| X[1] == LB3->LB3_COD })
	if nPos == 0
		Aadd(aTANQUE,{LB3->LB3_COD,_SALDO})
	else
		aTANQUE[nPos,2] := aTANQUE[nPos,2] + _SALDO
	Endif
	DBSKIP()
ENDDO


//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё PROCESSAMENTO MOV. INTERNA                    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддды
DBSELECTAREA("SD3")
ProcRegua(RecCount())
DBSETORDER(6)
DBSEEK(XFILIAL()+DTOS(MV_PAR06+1),.T.)
WHILE DTOS(SD3->D3_EMISSAO) <= DTOS(MV_PAR01) .and. xFilial("SD3") == SD3->D3_FILIAL .AND. ! eof()
	IncProc(" Processando Mov. Interna ")
	IF SD3->D3_LOCAL < MV_PAR02 .OR. SD3->D3_LOCAL > MV_PAR03;
		.OR. SD3->D3_COD < MV_PAR04 .OR. SD3->D3_COD > MV_PAR05 .OR. SD3->D3_ESTORNO=="S" .Or. !FiltrarDBF(SD3->D3_COD)
		DBSKIP()
		LOOP
	ENDIF
	
	DBSELECTAREA("TRB")
	SF5->(DBSEEK(XFILIAL()+SD3->D3_TM))
	IF SF5->F5_X_TMT $ "EQ/BO/DE/PR/AP/TR"
		IF ! DBSEEK(SD3->D3_LOCAL+SD3->D3_COD)
			RECLOCK("TRB",.T.)
			TRB->LOCAL1:=SD3->D3_LOCAL
			TRB->COD  :=SD3->D3_COD
			
			IF SD3->D3_TM>"500"
				IF SF5->F5_X_TMT=="EQ"
					TRB->EQ_R:=SD3->D3_QUANT
				ENDIF
				IF SF5->F5_X_TMT=="BO"
					TRB->BO_R:=SD3->D3_QUANT
				ENDIF
				IF SF5->F5_X_TMT=="DE"
					TRB->DE_R:=SD3->D3_QUANT
				ENDIF
				IF SF5->F5_X_TMT=="PR"
					TRB->PR_R:=SD3->D3_QUANT
				ENDIF
				IF SF5->F5_X_TMT=="AP"
					TRB->AP_R:=SD3->D3_QUANT
				ENDIF
				IF SF5->F5_X_TMT=="TR"
					TRB->TR_R:=SD3->D3_QUANT
				ENDIF


			ELSE
				IF SF5->F5_X_TMT=="EQ"
					TRB->EQ_D:=SD3->D3_QUANT
				ENDIF
				IF SF5->F5_X_TMT=="BO"
					TRB->BO_D:=SD3->D3_QUANT
				ENDIF
				IF SF5->F5_X_TMT=="DE"
					TRB->DE_D:=SD3->D3_QUANT
				ENDIF

				IF SF5->F5_X_TMT=="PR"
					TRB->PR_D:=SD3->D3_QUANT
				ENDIF
				IF SF5->F5_X_TMT=="AP"
					TRB->AP_D:=SD3->D3_QUANT
				ENDIF
				IF SF5->F5_X_TMT=="TR"
					TRB->TR_D:=SD3->D3_QUANT
				ENDIF

			ENDIF
		ELSE
			RECLOCK("TRB",.F.)
			IF SD3->D3_TM>"500"
				IF SF5->F5_X_TMT=="EQ"
					TRB->EQ_R:=TRB->EQ_R+SD3->D3_QUANT
				ENDIF
				IF SF5->F5_X_TMT=="BO"
					TRB->BO_R:=TRB->BO_R+SD3->D3_QUANT
				ENDIF
				IF SF5->F5_X_TMT=="DE"
					TRB->DE_R:=TRB->DE_R+SD3->D3_QUANT
				ENDIF
				IF SF5->F5_X_TMT=="PR"
					TRB->PR_R:=TRB->PR_R+SD3->D3_QUANT
				ENDIF
				IF SF5->F5_X_TMT=="AP"
					TRB->AP_R:=TRB->AP_R+SD3->D3_QUANT
				ENDIF
				IF SF5->F5_X_TMT=="TR"
					TRB->TR_R:=TRB->TR_R+SD3->D3_QUANT
				ENDIF

			ELSE
				IF SF5->F5_X_TMT=="EQ"
					TRB->EQ_D:=TRB->EQ_D+SD3->D3_QUANT
				ENDIF
				IF SF5->F5_X_TMT=="BO"
					TRB->BO_D:=TRB->BO_D+SD3->D3_QUANT
				ENDIF
				IF SF5->F5_X_TMT=="DE"
					TRB->DE_D:=TRB->DE_D+SD3->D3_QUANT
				ENDIF
				IF SF5->F5_X_TMT=="PR"
					TRB->PR_D:=TRB->PR_D+SD3->D3_QUANT
				ENDIF
				IF SF5->F5_X_TMT=="AP"
					TRB->AP_D:=TRB->AP_D+SD3->D3_QUANT
				ENDIF
				IF SF5->F5_X_TMT=="TR"
					TRB->TR_D:=TRB->TR_D+SD3->D3_QUANT
				ENDIF

			ENDIF
		ENDIF
	ELSE
		IF ! DBSEEK(SD3->D3_LOCAL+SD3->D3_COD)
			RECLOCK("TRB",.T.)
			TRB->LOCAL1:=SD3->D3_LOCAL
			TRB->COD   :=SD3->D3_COD
			IF SD3->D3_TM>"500"
				TRB->OSAI :=SD3->D3_QUANT
			ELSE
				TRB->OENT :=SD3->D3_QUANT
			ENDIF
		ELSE
			RECLOCK("TRB",.F.)
			IF SD3->D3_TM>"500"
				TRB->OSAI :=TRB->OSAI + SD3->D3_QUANT
			ELSE
				TRB->OENT :=TRB->OENT + SD3->D3_QUANT
			ENDIF
		ENDIF
	ENDIF
	MSUNLOCK()
	//IF SF5->F5_X_TMT=="BO_D" .OR. SF5->F5_X_TMT=="BO_R" .OR. SF5->F5_X_TMT==SD3->D3_TM=="007" .OR. SD3->D3_TM=="507"
	//	DBSELECTAREA("TRB")
	//	IF ! DBSEEK(SD3->D3_LOCAL+SD3->D3_COD)
	//		RECLOCK("TRB",.T.)
	//		TRB->LOCAL:=SD3->D3_LOCAL
	//		TRB->COD  :=SD3->D3_COD
	//		TRB->QENTB :=IIF((SD3->D3_TM=="BO_R".OR.SD3->D3_TM=="507"), -SD3->D3_QUANT,SD3->D3_QUANT)
	//	ELSE
	//		RECLOCK("TRB",.F.)
	//		TRB->QENTB := IIF((SD3->D3_TM=="BO_R".OR.SD3->D3_TM=="507"),(TRB->QENTB - SD3->D3_QUANT),(TRB->QENTB + SD3->D3_QUANT))
	//	ENDIF
	//ENDIF
	DBSELECTAREA("SD3")
	DBSKIP()
ENDDO

#IFDEF WINDOWS
	RptStatus({|| RptDetail()})// Substituido pelo assistente de conversao do AP5 IDE em 17/01/01 ==>    RptStatus({|| Execute(RptDetail)})
	Return
	// Substituido pelo assistente de conversao do AP5 IDE em 17/01/01 ==>    Function RptDetail
Static Function RptDetail()
Local I:=0, LI:=0
#ENDIF

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё IMPRESSAO DOS DADOS FILTRADOS                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
titulo := "Mapa Demonstrativo de Estoque por Cessionaria Para data de : "+DTOC(MV_PAR01)
IF MV_PAR07 == 1
	Cabec1:="...............................|      NOTAS ENTRADAS     |     NOTAS SAIDAS         |                MOVIMENTO INTERNO(LIQ. DEVOLUCAO - REQUISICAO )                            |   S A L D O  |"
	Cabec2:="Produto          Saldo Inicial | Fiscal       20Graus    | Fiscal       20 Graus    | Apuracao     Dif_bombeio  Descarga     Equalizacao  Provisorio  Transferencia  Outros     |              |
ELSE
	Cabec1:="...............................|      NOTAS ENTRADAS     |     NOTAS SAIDAS         |                MOVIMENTO INTERNO(LIQ. DEVOLUCAO - REQUISICAO )                            |   S A L D O  |"
	Cabec2:="Produto          Saldo Inicial | Fiscal       20Graus    | Fiscal       20 Graus    | Apuracao     Dif_bombeio  Descarga     Equalizacao  Provisorio  Transferencia  Outros     |              |
ENDIF
//                            |      NOTAS ENTRADAS     |     NOTAS SAIDAS         |                MOVIMENTO INTERNO(LIQ. DEVOLUCAO - REQUISICAO )                            |   S A L D O  |
//roduto        Saldo Inicial | Fiscal       20Graus    | Fiscal       20 Graus    | Apuracao     Dif_bombeio  Descarga     Equalizacao  Provisorio  Transferencia  Outros     |              |
//X               999,999,999 | 999,999,999 999,999,999 | 999,999,999  999,999,999 | 999,999,999  999,999,999  999,999,999  999,999,999  999,999,999   999,999,999  999,999,999| 999,999,999  |
//                19          3133          45          5759           72          8486           99           112          125          138           152          165        176             
DBSELECTAREA("TRB")                                                                              
DBGOTOP()
_CESSI:=""
li:=60

_TOTAL1:=0
_TOTAL2:=0
_TOTAL3:=0
_TOTAL4:=0
_TOTAL5:=0
_TOTAL6:=0
_TOTGER:=0
aTotPro:={}
SetRegua(RecCount())
WHILE ! EOF()
	
	IncRegua()
	IF MV_PAR08 == 2 .OR. MV_PAR08 == 1
		IF MV_PAR07 == 1
			If li > 55
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18),NIL,.T.)
				LI := 9
			EndIf
		ELSE
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18),NIL,.T.)
			LI := 9 
		ENDIF
	ENDIF
	IF (LB6->(DBSEEK(XFILIAL()+TRB->LOCAL1)))
		_Cessi:=LB6->LB6_NREDUZ
	ELSE
		_Cessi:="Cessionaria nЦo cadastrada"
	ENDIF
	DBSELECTAREA("TRB")
	ALMO:=TRB->LOCAL1
	
	IF MV_PAR08 == 2 .OR. MV_PAR08 == 1
		@LI,00 PSAY TRB->LOCAL1+" - "+Alltrim(_CESSI)
		LI:=LI+1
	ENDIF
	
	WHILE Almo==TRB->LOCAL1 .AND. ! EOF()
		IF MV_PAR08 == 2 .OR. MV_PAR08 == 1
			If li > 55
				//li :=1
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18),NIL,.T.)
				LI:=9
				@LI,00 PSAY TRB->LOCAL1+" - "+Alltrim(_CESSI)
			EndIf
			
			DBSELECTAREA("SB1")
			DBSETORDER(1)
			IF DBSEEK(xFilial()+TRB->COD)
				_Descri:=SB1->B1_DESC
				_UN:=SB1->B1_UM
			ELSE
				_Descri:="Produto nЦo Encontrado"
				_UN:=" "
			ENDIF
			@LI,00 PSAY SubStr(Alltrim(TRB->COD) +"-"+ AllTrim(_DESCRI),1,18)
			@LI,019 PSAY TRB->QINI   PICTURE "@E 999,999,999"
			@LI,031 PSAY "|"
			@LI,033 PSAY TRB->QENTF  PICTURE "@E 999,999,999"
			@LI,045 PSAY TRB->QENTB PICTURE "@E 999,999,999"
			@LI,057 PSAY "|"
			@LI,059 PSAY -TRB->QSAIF   PICTURE "@E 999,999,999"
			@LI,072 PSAY -TRB->QSAIB PICTURE "@E 999,999,999"
			@LI,084 PSAY "|"
			@LI,086 PSAY (TRB->AP_D-TRB->AP_R)  PICTURE "@E 999,999,999"
			@LI,099 PSAY (TRB->BO_D-TRB->BO_R)  PICTURE "@E 999,999,999"
			@LI,112 PSAY (TRB->DE_D-TRB->DE_R)  PICTURE "@E 999,999,999"
			@LI,125 PSAY (TRB->EQ_D-TRB->EQ_R)  PICTURE "@E 999,999,999"
			@LI,138 PSAY (TRB->PR_D-TRB->PR_R)  PICTURE "@E 999,999,999"
			@LI,152 PSAY (TRB->TR_D-TRB->TR_R)  PICTURE "@E 999,999,999"
			@LI,165 PSAY (TRB->OENT-TRB->OSAI)  PICTURE "@E 999,999,999"
			@LI,176 PSAY "|"
			@LI,178 PSAY (TRB->QINI+TRB->QENTF-TRB->QSAIF)+;   
                          (TRB->AP_D-TRB->AP_R)+;
                          (TRB->BO_D-TRB->BO_R)+;
                          (TRB->DE_D-TRB->DE_R)+;
                          (TRB->EQ_D-TRB->EQ_R)+;
                          (TRB->PR_D-TRB->PR_R)+;
                          (TRB->TR_D-TRB->TR_R)+;
                          (TRB->OENT-TRB->OSAI) PICTURE "@E 999,999,999"			
			@LI,191 PSAY "|"
			DBSELECTAREA("TRB")
		ENDIF
		tot01:=TRB->QINI  
		tot02:=TRB->QENTF 
		tot03:=TRB->QENTB 
		tot04:=TRB->QSAIF 
		tot05:=TRB->QSAIB 
		tot06:=(TRB->AP_D-TRB->AP_R) 
		tot07:=(TRB->BO_D-TRB->BO_R) 
		tot08:=(TRB->DE_D-TRB->DE_R) 
		tot09:=(TRB->EQ_D-TRB->EQ_R) 
		tot10:=(TRB->PR_D-TRB->PR_R) 
		tot11:=(TRB->TR_D-TRB->TR_R) 
		tot12:=(TRB->OENT-TRB->OSAI) 
		tot13:=(TRB->QINI+TRB->QENTF-TRB->QSAIF)+;  
                          (TRB->AP_D-TRB->AP_R)+;
                          (TRB->BO_D-TRB->BO_R)+;
                          (TRB->DE_D-TRB->DE_R)+;
                          (TRB->EQ_D-TRB->EQ_R)+;
                          (TRB->PR_D-TRB->PR_R)+;
                          (TRB->TR_D-TRB->TR_R)+;
                          (TRB->OENT-TRB->OSAI) 
		DBSELECTAREA("TRB")
		nPos := aScan(aTotPro,{ |X| X[1] == TRB->COD})
		if nPos == 0
			Aadd(aTotpro,{TRB->COD,tot01,tot02,tot03,tot04,tot05,tot06,tot07,tot08,tot09,tot10,tot11,tot12,tot13})
		else
			aTotpro[nPos,2] := aTotpro[nPos,2] + tot01
			aTotpro[nPos,3] := aTotpro[nPos,3] + tot02
			aTotpro[nPos,4] := aTotpro[nPos,4] + tot03
			aTotpro[nPos,5] := aTotpro[nPos,5] + tot04
			aTotpro[nPos,6] := aTotpro[nPos,6] + tot05
			aTotpro[nPos,7] := aTotpro[nPos,7] + tot06
			aTotpro[nPos,8] := aTotpro[nPos,8] + tot07
			aTotpro[nPos,09] := aTotpro[nPos,09]+ tot08
			aTotpro[nPos,10] := aTotpro[nPos,10] +tot09
			aTotpro[nPos,11] := aTotpro[nPos,11] + tot10
			aTotpro[nPos,12] := aTotpro[nPos,12] + tot11
			aTotpro[nPos,13] := aTotpro[nPos,13] + tot12
			aTotpro[nPos,14] := aTotpro[nPos,14] + tot13
		Endif
		
		
		DBSKIP()
		LI:=li+1
		
	ENDDO
	LI:=li+2
ENDDO


aTotPro := aSort(aTotPro,,,{ |x,y| x[1]<y[1]})  // Ordenar a Matriz

IF MV_PAR08 == 2 .OR. MV_PAR08 == 1
	@li,000 PSAY "TOTAL DOS PRODUTOS:"
	li += 1
	for i:=1 to len(aTotPro)
		@LI,000 PSAY alltrim(aTotpro[i,1])
		
		@LI,019 PSAY aTotpro[i,2] PICTURE "@E 999,999,999"
		@LI,031 PSAY "|"
		@LI,033 PSAY aTotpro[i,3] PICTURE "@E 999,999,999"
		@LI,045 PSAY aTotpro[i,4] PICTURE "@E 999,999,999"
		@LI,057 PSAY "|"
		@LI,059 PSAY aTotpro[i,5] PICTURE "@E 999,999,999"
		@LI,072 PSAY aTotpro[i,6] PICTURE "@E 999,999,999"
		@LI,084 PSAY "|"
		@LI,086 PSAY aTotpro[i,7] PICTURE "@E 999,999,999"
		@LI,099 PSAY aTotpro[i,8] PICTURE "@E 999,999,999"
		@LI,112 PSAY aTotpro[i,9] PICTURE "@E 999,999,999"
		@LI,125 PSAY aTotpro[i,10] PICTURE "@E 999,999,999"
		@LI,138 PSAY aTotpro[i,11] PICTURE "@E 999,999,999"
		@LI,152 PSAY aTotpro[i,12] PICTURE "@E 999,999,999"
		@LI,165 PSAY aTotpro[i,13] PICTURE "@E 999,999,999"
		@LI,176 PSAY "|"
		@LI,178 PSAY aTotpro[i,14] PICTURE "@E 999,999,999"
		@LI,191 PSAY "|"
		LI:=li+1
	next
	LI:=li+1
ENDIF

IF MV_PAR08 == 1 .OR. MV_PAR08 == 3
	titulo := " Comparativo estoque Fiscal X Estoque de Tanque : "+DTOC(MV_PAR01)
	li:=60
	Cabec1:="Produto                  Saldo Tanque       Saldo Fiscal         Diferenca"
	//XXXX -XXXXXXXXXXXXXXX    9,999,999,999     9,999,999,999     9,999,999,999
	//0                        26                44                62
	Cabec2:=""
	
	FOR I:=1 TO LEN(aTANQUE)
		IF li > 55
			// li :=1
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18),NIL,.T.)
			LI:=9
		ENDIF
		SB1->(DBSEEK(XFILIAL()+aTANQUE[I,1]))
		@LI,000 PSAY ALLTRIM(aTANQUE[I,1])+" -"+SUBSTR(SB1->B1_DESC,1,15)
		@LI,026 PSAY aTANQUE[I,2] PICTURE "@E 9,999,999,999"
		nPos := aScan(aTotPro,{ |X| X[1] == SB1->B1_COD})
		if nPos<>0
			@LI,044 PSAY aTotPro[nPos,14] PICTURE "@E 9,999,999,999"
			@LI,062 PSAY (aTANQUE[I,2]-aTotPro[nPos,14]) PICTURE "@E 9,999,999,999"
		endif
		li:=li+1
	NEXT
ENDIF

Roda(0," ",Tamanho)
//зддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Deleta arquivos temporarios e Retorna Indices   Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддды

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

DBSELECTAREA("TRB")
DBCLOSEAREA()
//Ferase(_cArqTrb+OrdBagExt())
//Ferase(_cArqTrb+".DBF")
If Type("oTempTable") <> "U"
	oTempTable:Delete()
EndIf


dbSelectArea(_cArea)
dbSetOrder(_cInd)
dbGoto(_nRec)

RETURN


// Quando o Produto estiver nas condicoes filtro devolve Verdadeiro
// Quando nЦo tiver filtro devolve verdadeiro
Static Function FiltrarDBF(cProduto)
Local lRet := .T.
Local aArea := GetArea()

MakeAdvplExp("CER004")
DbSelectArea("SB1")
If SB1->(DBSeek(xFilial("SB1")+cProduto))
	If !Empty(MV_PAR09)
		lRet := &(MV_PAR09)
	EndIf
	If lRet .And. !Empty(MV_PAR10)
		lRet := &(MV_PAR10)
	EndIf
EndIf

RestArea(aArea)
Return lRet

//Filtro Para SQL
Static Function FiltrarSql(cCampo)

Local cRet := " AND B1_FILIAL = '"+xFilial("SB1")+"' AND B1_COD = " +cCampo + " "

MakeSqlExp("CER004")
If !Empty(MV_PAR09)
	cRet += " AND " + Alltrim(MV_PAR09)
EndIf
If !Empty(MV_PAR10)
	cRet += " AND " + Alltrim(MV_PAR10)
EndIf

Return cRet


