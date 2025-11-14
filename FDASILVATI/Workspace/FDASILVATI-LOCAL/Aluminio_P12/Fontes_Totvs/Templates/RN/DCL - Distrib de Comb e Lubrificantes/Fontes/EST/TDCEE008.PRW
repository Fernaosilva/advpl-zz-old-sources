/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TDCEE008 ³ Autor ³ Antonio Cordeiro      ³ Data ³julho/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Carrega tabela com fator de correcao a 20 graus para efeito³±±
±±³          ³ de historico.                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Template Estoque Combustiveis                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

#include "rwmake.ch"

Template Function TDCEE008()

Local _nPosCod   	:= 0
Local _nPosTT    	:= 0
Local _nPosTA    	:= 0
Local _nPosDA    	:= 0
Local _nPosFAT   	:= 0
Local _aArea		:= GetArea()
Local _COD          := ""
Local _TTANQUE      := 0
Local _TAMOSTRA     := 0
Local _DAMOSTRA     := 0
Local _FATCO        := 0
Local _Mens         := ""


IF READVAR() == "M->D3_T_FATCO"
    _COD     :=M->D3_COD
	_TTANQUE :=M->D3_T_TEMPT
	_TAMOSTRA:=M->D3_T_TEMPA
	_DAMOSTRA:=M->D3_T_DENSA
	_FATCO   :=M->D3_T_FATCO
ENDIF

IF READVAR() == "M->LBA_FATOR"
    _nPosTT  := aScan(aHeader,{|x| Upper(alltrim(x[2])) == "LBA_TEMP"})
    _nPosTA  := aScan(aHeader,{|x| Upper(alltrim(x[2])) == "LBA_TEMPAM"})
    _nPosDA  := aScan(aHeader,{|x| Upper(alltrim(x[2])) == "LBA_DENSID"})
    _COD     :=LB3->LB3_COD
	_TTANQUE :=Acols[N,_nPosTT]
	_TAMOSTRA:=Acols[N,_nPosTA]
	_DAMOSTRA:=Acols[N,_nPosDA]
	_FATCO   :=M->LBA_FATOR
ENDIF

IF READVAR() == "M->D1_X_FAT"
    _nPosCOD := aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_COD"})
    _nPosTT  := aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_T_TEMPT"})
    _nPosTA  := aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_T_TEMPA"})
    _nPosDA  := aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_T_DENSA"})
    _nPosFAT := aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_X_FAT"})
    _COD     :=Acols[N,_nPosCOD]
	_TTANQUE :=Acols[N,_nPosTT]
	_TAMOSTRA:=Acols[N,_nPosTA]
	_DAMOSTRA:=Acols[N,_nPosDA]
	_FATCO   :=Acols[N,_nPosFAT]
ENDIF

IF READVAR() == "M->LBZ_FATCOI"
    _COD     :=M->LBZ_COD
	_TTANQUE :=M->LBZ_TEMPTI
	_TAMOSTRA:=M->LBZ_TEMPI 
	_DAMOSTRA:=M->LBZ_DENSI 
	_FATCO   :=M->LBZ_FATCOI
ENDIF

IF READVAR() == "M->LBZ_FATCOF"
    _COD     :=M->LBZ_COD
	_TTANQUE :=M->LBZ_TEMPTF
	_TAMOSTRA:=M->LBZ_TEMPF 
	_DAMOSTRA:=M->LBZ_DENSF 
	_FATCO   :=M->LBZ_FATCOF
ENDIF

IF READVAR() == "M->LB3_FATCOR"
    _COD     :=M->LB3_COD
	_TTANQUE :=M->LB3_TEMP  
	_TAMOSTRA:=M->LB3_AMTEMP 
	_DAMOSTRA:=M->LB3_AMDENS
	_FATCO   :=M->LB3_FATCOR
ENDIF

IF !EMPTY(_COD).AND.;
	_TTANQUE <> 0 .AND.;
	_TAMOSTRA <> 0 .AND.;
	_DAMOSTRA <> 0 .AND.;
	_FATCO <> 0
	SB1->(DBSEEK(XFILIAL()+_COD))
    DBSELECTAREA("LDH")
	IF ! DBSEEK(XFILIAL()+_COD+STR(_TTANQUE,5,2)+STR(_TAMOSTRA,5,2)+STR(_DAMOSTRA,6,4))
		_Mens+=" Produto...............: "+SB1->B1_DESC+CHR(13)+CHR(13)
		_Mens+=" Temperatura do Tanque.: "+STR(_TTANQUE,5,2)+CHR(13)+CHR(13)
		_Mens+=" Temperatura da Amostra: "+STR(_TAMOSTRA,5,2)+CHR(13)+CHR(13)
		_Mens+=" Densidade da Amostra..: "+STR(_DAMOSTRA,6,4)+CHR(13)+CHR(13)
		_Mens+=" Fator de Correcao.....: "+STR(_FATCO,6,4)+CHR(13)+CHR(13)
		_Mens+=" Inclui Fatores para Historico ? "+CHR(13)
		IF MsgYesNo(_Mens,"Fatores")
			DBSELECTAREA("LDH")
			RECLOCK("LDH",.T.)
			LDH->LDH_COD   := _COD
			LDH->LDH_TEMPTQ:= _TTANQUE
			LDH->LDH_TEMPAM:= _TAMOSTRA
			LDH->LDH_DENSID:= _DAMOSTRA
			LDH->LDH_FATCOR:= _FATCO
			MSUNLOCK()
		ENDIF
	ENDIF
ENDIF
RestArea(_Aarea)
Return(_FATCO)
