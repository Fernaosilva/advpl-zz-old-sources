#include "tbiconn.ch"
#include "fivewin.ch"

Template Function EISA011(ParWF)   // incluido pelo assistente de conversao do AP5 IDE em 30/11/00

Local _cDimens, _cIndica,_nCtd
Private ldtemis 	:= .F., lfilial 	:= .F., ldescgrp 	:= .F., lcodprod 	:= .F., ldescprod := .F. 
Private lnomvend 	:= .F., lregiao  	:= .F., lest 		:= .F., lmun 		:= .F., lnomcli 	:= .F.
Private lfaixahr 	:= .F., ldesccpag := .F., ldescform := .F., lcnpj 		:= .F., lvlicms 	:= .F.
Private lqt1 		:= .F., lqt2 		:= .F., lvlbrt 	:= .F., lvlliq 	:= .F., lvlipi 	:= .F. 
Private lvldesc 	:= .F., lvlfret 	:= .F., lmargluc 	:= .F.
Private _dDtInicial, _dDtFinal

//---------- TELA DE ENTRADA


If Select("SX6")<>0 
	cPerg     := 'EISA11'
//	ValidPerg()
	IF !Pergunte(cPerg,.T.)
		RETURN
	ENDIF

	If !MsgYESNO("Confirma a Geração do Arquivo ?","Faturamento")
	  Return
	Endif
	
	_DtInicial := MV_PAR01
	_DtFinal   := MV_PAR02
ELSE

//    ParWf := {"99","01","01/01/01","01/01/04"}
    Prepare Environment Empresa ParWF[1] Filial ParWF[2]
    
    aParam     := ParWF
	IF Len(aParam) < 3
		AADD(aParam, "01/01/1900")
		AADD(aParam, "31/12/2010")
	ENDIF
	
	_DtInicial := IF('/'$aParam[3],CTOD(aParam[3]), DDATABASE - VAL(aParam[3]))
	_DtFinal   := IF(!Empty(aParam[4]),CTOD(aParam[4]),CTOD('31/12/2010'))
ENDIF
                  
//ChkTemplate("VIFAT")

//Parametro de geracao do arquivo DBF
aPARAM   := {"MV_EISDIR","C","Especifico EIS","Contem o diretório a ser gerado Dbf's ","para os cubos de EIS","\EIS\"}
IF !ExisteSX6("MV_EISDIR")
	EisSaveMv(aPARAM,"")
ENDIF

_cDirEIS     := ALLTRIM(GETMV("MV_EISDIR"))
//_cArqEIS     := _cDirEIS + "EISA011"
_cArqEIS := "EISA011" 

//Parametros de configuracao do arquivo DBF
_cDimens	:= ALLTRIM(GETMV("MV_EISFATD"))
_cIndica	:= ALLTRIM(GETMV("MV_EISFATI"))

_cDimens := "01,02,03,04,05,06,07,08,09,10,11,12,13"
_cIndica := "01,02,03,04,05,06,07,08,09"

IF EMPTY(TRIM(_cDimens)) .OR. EMPTY(TRIM(_cIndica))
	//---------- GERAÇÃO ARQUIVO DE LOG
	_cFile := _cArqEIS + ".LOG"
	IF FILE(_cFile)
		fErase(_cFile)
	ENDIF
	
	_hDL   := fCreate(_cFile, 0)
	_CR    := CHR(13) + CHR(10)
	
	_cLin := "SIGAEIS - LOG de Registro" + _CR + _CR
	fWrite(_hdl,_cLin)
	
	_cLin := "## Configuração Incompleta ##" + _CR + _CR
	fWrite(_hdl,_cLin)
	
	_cLin := "MV_EISFATD : "+ IIF(EMPTY(TRIM(_cDimens)),"Nao informado","OK") + _CR
	fWrite(_hdl,_cLin)
	
	_cLin := "MV_EISFATI : "+ IIF(EMPTY(TRIM(_cIndica)),"Nao informado","OK") + _CR
	fWrite(_hdl,_cLin)
	
	_cLin := "Hora Termino : "+ DTOC(DATE()) + " as " + TIME()
	fWrite(_hdl,_cLin)
	fClose(_hdl)
	
	RETURN
ENDIF

//Verifica quais campos foram selecionados na tela de configuração e
//Cria campos para gravação dos dados
_aCampos := {}
//Dimensões
If "01" $ _cdimens
	AAdd(_aCampos ,{"FILIAL"  , "C",2  , 0}) //01 - Filial
	lfilial := .t.
Endif
If "02" $ _cdimens
	AAdd(_aCampos ,{"DTEMIS"  , "D",8  , 0}) //02 - Data de Emissão
	ldtemis := .t.
Endif
If "03" $ _cdimens
	AAdd(_aCampos ,{"DESCGRP" , "C",30 , 0}) //03 - Descrição Grupo Estoque
	AAdd(_aCampos ,{"CODGRP" , "C",6 , 0}) //03 - Descrição Grupo Estoque	
	ldescgrp := .t.
Endif
If "04" $ _cdimens
	AAdd(_aCampos ,{"CODPROD" , "C",15 , 0}) //04 - Cód do Produto
	lcodprod := .t.
Endif
If "05" $ _cdimens
	AAdd(_aCampos ,{"DESCPROD", "C",30 , 0}) //05 - Descrição do Produto
	ldescprod := .t.
Endif
If "06" $ _cdimens
	AAdd(_aCampos ,{"NOMVEND" , "C",40 , 0}) //06 - Nome do Vendedor
	AAdd(_aCampos ,{"CODVEND" , "C",6 , 0}) //06 - Nome do Vendedor
	lnomvend := .t.
Endif
If "07" $ _cdimens
	AAdd(_aCampos ,{"REGIAO"  , "C",2  , 0}) //07 - Cód da Região
	lregiao := .t.
Endif
If "08" $ _cdimens
	AAdd(_aCampos ,{"EST"	  , "C",2  , 0}) //08 - Estado
	lest := .t.
Endif
If "09" $ _cdimens
	AAdd(_aCampos ,{"MUN"	  , "C",30 , 0}) //09 - Cidade
	lmun := .t.
Endif
If "10" $ _cdimens
	AAdd(_aCampos ,{"NOMCLI"  , "C",50 , 0}) //10 - Nome do Cliente
	AAdd(_aCampos ,{"CODCLI"  , "C",6 , 0}) //10 - Nome do Cliente	
	lnomcli := .t.
Endif
If "11" $ _cdimens
	AAdd(_aCampos ,{"CNPJ"    , "C",8  , 0}) //11 - CNPJ do Cliente
	lcnpj := .t.
Endif
If "12" $ _cdimens
	AAdd(_aCampos ,{"DESCCPAG", "C",30 , 0}) //13 - Descr Cond Pagto
	ldesccpag := .t.
Endif
If "13" $ _cdimens
	AAdd(_aCampos ,{"FAIXAHR" , "C",2  , 0}) //12 - Faixa de Hora do Faturamento
	lfaixahr := .t.
Endif

//Indicadores
///Faturado
If "01" $ _cindica
	AAdd(_aCampos ,{"QTFT1"	  , "N",12 , 2}) //15 - Quant Faturada Unid Med 01
	AAdd(_aCampos ,{"QTDV1"	  , "N",12 , 2}) //23 - Quant Devolvida Unid Med 01
	AAdd(_aCampos ,{"QTD1"	  , "N",12 , 2}) //29 - Quant Faturada - Devolvida Unid Med 01
	lqt1 := .t.
Endif
If "02" $ _cindica
	AAdd(_aCampos ,{"QTFT2"	  , "N",12 , 2}) //16 - Quant Faturada Unid Med 02
	AAdd(_aCampos ,{"QTDV2"	  , "N",12 , 2}) //24 - Quant Devolvida Unid Med 02
	AAdd(_aCampos ,{"QTD2"	  , "N",12 , 2}) //30 - Quant Quant Faturada - Devolvida Unid Med 02
	lqt2 := .t.
Endif
If "03" $ _cindica
	AAdd(_aCampos ,{"VLFTBRT" , "N",15 , 2}) //17 - Valor Total Bruto
	AAdd(_aCampos ,{"VLDVBRT" , "N",15 , 2}) //25 - Valor Total Bruto Devolvido
	AAdd(_aCampos ,{"VLBRT"   , "N",15 , 2}) //31 - Valor Total Bruto Faturado - Devolvido
	lvlbrt := .t.
Endif
If "04" $ _cindica
	AAdd(_aCampos ,{"VLFTLIQ" , "N",15 , 2}) //18 - Valor Líquido (sem IPI e ICMS)
	AAdd(_aCampos ,{"VLDVLIQ" , "N",15 , 2}) //26 - Valor Líquido Devolvido(sem IPI e IC	MS)
	AAdd(_aCampos ,{"VLLIQ"   , "N",15 , 2}) //32 - Valor Líquido Faturado - Devolvido(sem IPI e ICMS)
	lvlliq := .t.
Endif
If "05" $ _cindica
	AAdd(_aCampos ,{"VLFTIPI" , "N",15 , 2}) //19 - Valor do IPI
	AAdd(_aCampos ,{"VLDVIPI" , "N",15 , 2}) //27 - Valor do IPI devolvido
	AAdd(_aCampos ,{"VLIPI"   , "N",15 , 2}) //33 - Valor do IPI Faturado - Devolvido
	lvlipi := .t.
Endif
If "06" $ _cindica
	AAdd(_aCampos ,{"VLFTICMS", "N",15 , 2}) //20 - Valor do ICMS
	AAdd(_aCampos ,{"VLDVICMS", "N",15 , 2}) //28 - Valor do ICMS devolvido
	AAdd(_aCampos ,{"VLICMS"  , "N",15 , 2}) //34 - Valor do ICMS Faturado - Devolvido
	lvlicms := .t.
Endif
If "07" $ _cindica
	AAdd(_aCampos ,{"VLFTDESC", "N",15 , 2}) //21 - Valor do Desconto
	lvldesc := .t.
Endif
If "08" $ _cindica
	AAdd(_aCampos ,{"VLFTFRET", "N",15 , 2}) //22 - Valor do Frete
	lvlfret := .t.
Endif
If "09" $ _cindica
	AAdd(_aCampos ,{"VLCUSTO" , "N",15 , 2}) //23 - Valor do Custo
	AAdd(_aCampos ,{"MGLUCRO" , "N",15 , 2}) //24 - Margem de Lucro
	lmargluc := .t.
Endif

#IFDEF TOP
  IF TCCanOpen(_cArqEIS)
     TCDelFile(_cArqEIS)
  ENDIF
  DBCreate(_cArqEIS,_aCampos, "TOPCONN")
  DbUseArea(.T.,"TOPCONN",_cArqEIS,"EIS")
  
#ELSE

  //GERA ARQUIVO DBF
  IF FILE(_cArqEIS+".DBF")
	fERASE(_cArqEIS+".DBF")
  ENDIF
  DBCreate(_cArqEIS,_aCampos,"DBFCDXADS")
  DbUseArea(.T.,"DBFCDXADS",_cArqEIS,"EIS") 

#ENDIF

DBSelectArea("EIS")

// RECEBE A DATA E HORA DE INICIO DO PROCESSO
dDataIni        := dDataBase
cHoraIni        := Time()

//bMsg := {|msg| MsProcTxt(msg)}

//MSAguarde({|| a011Proc(bMsg)}, "Faturamento - Processando . . . ")
a011Proc()

dbSelectArea("EIS")
DBCloseArea()


//---------- GERAÇÃO ARQUIVO DE LOG
_cFile := _cArqEIS + ".LOG"
IF FILE(_cFile)
	fErase(_cFile)
ENDIF

_hDL   := fCreate(_cFile, 0)
_CR    := CHR(13) + CHR(10)

_cLin := "SIGAEIS - LOG de Registro - Faturamento" + _CR + _CR
fWrite(_hdl,_cLin)

_cLin := "Arquivo      : "+ _cArqEIS + ".DBF" + _CR + _CR
fWrite(_hdl,_cLin)

_cLin := "Data De      : "+ DTOC(_dtInicial) + _CR
fWrite(_hdl,_cLin)

_cLin := "Data Ate     : "+ DTOC(_dtFinal) + _CR
fWrite(_hdl,_cLin)

_cLin := "Hora Inicio  : "+ DTOC(dDataIni) + " as " + cHoraIni + _CR
fWrite(_hdl,_cLin)

_cLin := "Hora Termino : "+ DTOC(DATE()) + " as " + TIME()
fWrite(_hdl,_cLin)
fClose(_hdl)

//------------ Gera arquivo texto para identificar que a rotina gerou com sucesso

For _nCtd := 1 to 1
	_cFile  := _cArqEIS + "." + STRZERO(_nCtd,3)
	_hdl    := fCreate(_cFile,0)
	fClose(_hdl)
Next                  
       
ConOut("Template Faturamento finalizado")

RETURN


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ A011Proc   ³Autor³ Joao Marcelo Selleio         ³ 16/03/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Processamento                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static FUNCTION a011PROC()
Local _nInd

// Abre os Indices principais
_aTabela := {"SD2",5,"SF4",1,"SF2",1,"SA3",1,"SE4",1,"SA1",1,"SB1",1,"SAH",1,"SD1",6}
For _nInd := 1 to Len(_aTabela) STEP 2
	DBSelectArea(_aTabela[_nInd])
	DBSetOrder(_aTabela[_nInd+1])
Next

//------------------------	FATURAMENTO

DBSelectArea("SD2")
Dbseek(xFilial("SD2")+DTOS(_dtInicial),.T.)

While !Eof() .AND. SD2->D2_FILIAL  == xFilial("SD2") .AND. ;
	SD2->D2_EMISSAO <= _dtFinal

//	Eval(bMsg, 'Emissão : ' + DTOC(SD2->D2_EMISSAO) + ' NF Saida : ' + SD2->(D2_FILIAL + ' ' + D2_DOC + ' ' + D2_SERIE))
	
	DbSelectArea("SF4")
	DbSeek(xFilial("SF4")+SD2->D2_TES)
	
	IF SF4->F4_DUPLIC # "S"
		DbSelectArea("SD2")
		DbSkip()
		Loop
	ENDIF
	
	DbSelectArea("SF2")
	IF DbSeek(xFilial('SF2')+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA)
		DbSelectArea("SA3")
		DbSeek(xFilial("SA3")+SF2->F2_VEND1)
		
		DbSelectArea("SE4")
		DbSeek(xFilial("SE4")+SF2->F2_COND)
		
		DbSelectArea("SA1")
		DbSeek(xFilial("SA1")+SF2->(F2_CLIENTE+F2_LOJA))
		
		DbSelectArea("SB1")
		DbSeek(xFilial("SB1")+SD2->D2_COD)
		
		DbSelectArea("SAH")
		DbSeek(xFilial("SAH")+SB1->B1_UM)
		
		_cDESCGRP 		:= Tabela("03",SB1->B1_GRUPO,.f.)
		
		_nQTFT1        := SD2->D2_QUANT
		_nQTFT2        := SD2->D2_QTSEGUM
		_nVLFTBRT      := SD2->D2_TOTAL
		_nVLFTLIQ      := SD2->D2_TOTAL - SD2->D2_VALICM
		_nVLFTIPI      := SD2->D2_VALIPI
		_nVLFTICMS     := SD2->D2_VALICM
		_nVLFTDESC     := SD2->D2_DESCON
		
		_nVLCUSTO      := SD2->D2_CUSTO1
		_nVLMARGEM	   := SD2->D2_TOTAL - SD2->D2_CUSTO1
		_dEMISSAO      := SD2->D2_EMISSAO
		
		DBSelectArea("EIS")
		RECLOCK("EIS",.T.)
		//Dimensões
		if ldtemis
			EIS->DTEMIS     := _dEMISSAO
		endif
		if lfilial
			EIS->FILIAL     := cFilAnt
		endif
		if ldescgrp
			EIS->DESCGRP    := _cDESCGRP + " - " + SB1->B1_GRUPO
			EIS->CODGRP		:= SB1->B1_GRUPO
		endif
		if lcodprod
			EIS->CODPROD    := SB1->B1_COD
		endif
		if ldescprod
			EIS->DESCPROD   := SB1->B1_DESC
		endif
		if lnomvend
			EIS->NOMVEND    := SA3->A3_NOME + " - " + SA3->A3_COD
			EIS->CODVEND    := SA3->A3_COD			
		endif
		if lregiao
			EIS->REGIAO     := SA3->A3_REGIAO
		endif
		if lest
			EIS->EST        := SA1->A1_EST
		endif
		if lmun
			EIS->MUN        := SA1->A1_MUN
		endif
		if lnomcli
			EIS->NOMCLI     := TRIM(SA1->A1_NREDUZ) + ' ' + SA1->(A1_COD + '-' +A1_LOJA)
			EIS->CODCLI     := SA1->A1_COD
		endif
		if lcnpj
			EIS->CNPJ		:= SUBSTR(SA1->A1_CGC,1,8)
		endif
		if lfaixahr
			EIS->FAIXAHR    := SF2->F2_HORA
		endif
		if ldesccpag
			EIS->DESCCPAG	:= SE4->E4_DESCRI + " - " + SF2->F2_COND
		endif
		//Indicadores
		if lqt1
			EIS->QTFT1      := _nQTFT1			
			EIS->QTD1       := _nQTFT1			
		endif
		if lqt2
			EIS->QTFT2      := _nQTFT2
			EIS->QTD2       := _nQTFT2
		endif
		if lvlbrt
			EIS->VLFTBRT    := _nVLFTBRT
			EIS->VLBRT	    := _nVLFTBRT
		endif
		if lvlliq
			EIS->VLFTLIQ    := _nVLFTLIQ
			EIS->VLLIQ	    := _nVLFTLIQ
		endif
		if lvlipi
			EIS->VLFTIPI	:= _nVLFTIPI 
			EIS->VLIPI		:= _nVLFTIPI
		endif
		if lvlicms
			EIS->VLFTICMS	:= _nVLFTICMS
			EIS->VLICMS		:= _nVLFTICMS			
		endif
		if lvldesc
			EIS->VLFTDESC	:= _nVLFTDESC
		endif
		if lmargluc
			EIS->VLCUSTO   := _nVLCUSTO
			EIS->MGLUCRO	:= _nVLMARGEM
		endif
		MSUNLOCK()
	ENDIF
	
	DBSelectArea("SD2")
	dbSkip()
End
 

//--------------------- DEVOLUCAO
DBSelectArea("SD1")
DBSeek(xFilial("SD1")+DTOS(_dtInicial),.T.)

While !Eof() .AND. SD1->D1_FILIAL == xFilial("SD1") .AND. SD1->D1_DTDIGIT <= _dtFinal

	If SD1->D1_TIPO # "D" .or. SD1->D1_NFORI == Space(06) .or. D1_ORIGLAN == "LF" .or. D1_TP # "PA"
		DbSelectArea("SD1")
		DbSkip()
		Loop
	Endif

//	Eval(bMsg, 'Emissão : ' + DTOC(SD1->D1_DTDIGIT) + ' NF Devolucao : ' + SD1->(D1_FILIAL + ' ' + D1_DOC + ' ' + D1_SERIE))
	
	DBSelectArea("SA1")
	If !Dbseek(xFILIAL("SA1")+SD1->D1_FORNECE+SD1->D1_LOJA)
		Dbselectarea("SD1")
		Dbskip()
		Loop
	Endif
	
	DbSelectArea("SF4")
	DbSeek(xFilial("SF4")+SD1->D1_TES)
	
	IF SF4->F4_DUPLIC # "S"
		DbSelectArea("SD1")
		DbSkip()
		Loop
	ENDIF
	
	DbSelectArea("SF2")
	IF DbSeek(xFilial("SF2")+SD1->D1_NFORI+SD1->D1_SERIORI+SD1->D1_FORNECE+SD1->D1_LOJA)
		DbSelectArea("SA3")
		DbSeek(xFilial("SA3")+SF2->F2_VEND1)
		
		DbSelectArea("SA1")
		DbSeek(xFilial("SA1")+SF2->(F2_CLIENTE+F2_LOJA))
		
		DbSelectArea("SE4")
		DbSeek(xFilial("SE4")+SF2->F2_COND)
		
		DbSelectArea("SB1")
		DbSeek(xFilial("SB1")+SD1->D1_COD)
		
		DbSelectArea("SAH")
		DbSeek(xFilial("SAH")+SB1->B1_UM)
		
		_cDESCGRP := Tabela("03",SB1->B1_GRUPO,.f.)
		
		// Calculos
		_nQTD1      := SD1->D1_QUANT
		_nQTD2      := 0
		
		IF SB1->B1_TIPCONV = 'M'
			_nQTD2   := SD1->D1_QUANT * SB1->B1_CONV
		ELSE
			_nQTD2   := SD1->D1_QUANT / SB1->B1_CONV
		END
		
		_nVLDVBRT  := SD1->D1_TOTAL
		_nVLDVLIQ  := SD1->D1_TOTAL - SD1->D1_VALICM
		_nVLDVIPI  := SD1->D1_VALIPI
		_nVLDVICMS := SD1->D1_VALICM
		_nVLCUSTO  := SD1->D1_CUSTO
		_nVLMARGEM := SD1->D1_TOTAL - SD1->D1_CUSTO
		_dDTDIGIT  := SD1->D1_DTDIGIT
		
		DBSelectArea("EIS")
		RECLOCK("EIS",.T.)
		//Dimensões
		if ldtemis
			EIS->DTEMIS     := _dDTDIGIT
		endif
		if ldescgrp
			EIS->DESCGRP    := _cDESCGRP + " - " + SB1->B1_GRUPO
			EIS->CODGRP		:= SB1->B1_GRUPO
		endif
		if lcodprod
			EIS->CODPROD    := SB1->B1_COD
		endif
		if ldescprod
			EIS->DESCPROD   := SB1->B1_DESC
		endif
		if lnomvend
			EIS->NOMVEND    := SA3->A3_NOME + " - " + SA3->A3_COD
			EIS->CODVEND    := SA3->A3_COD
		endif
		if lregiao
			EIS->REGIAO     := SA3->A3_REGIAO
		endif
		if lest
			EIS->EST        := SA1->A1_EST
		endif
		if lmun
			EIS->MUN        := SA1->A1_MUN
		endif
		if lnomcli
			EIS->NOMCLI     := TRIM(SA1->A1_NREDUZ) + ' ' + SA1->(A1_COD + '-' +A1_LOJA)
			EIS->CODCLI		:= SA1->A1_COD
		endif
		if lcnpj
			EIS->CNPJ		:= SUBSTR(SA1->A1_CGC,1,8)
		endif
		if lfaixahr
			EIS->FAIXAHR    := SF2->F2_HORA
		endif
		if ldesccpag
			EIS->DESCCPAG	:= SE4->E4_DESCRI + " - " + SF2->F2_COND
		endif


		//Indicadores
		if lqt1
			EIS->QTDV1      := _nQTD1
			EIS->QTD1       := _nQTD1 * -1
		endif
		if lqt2
			EIS->QTDV2      := _nQTD2
			EIS->QTD2       := _nQTD2 * -1
		endif
		if lvlbrt
			EIS->VLDVBRT    := _nVLDVBRT
			EIS->VLBRT      := _nVLDVBRT * -1
		endif
		if lvlliq
			EIS->VLDVLIQ    := _nVLDVLIQ
			EIS->VLLIQ      := _nVLDVLIQ * -1
		endif
		if vlipi
			EIS->VLDVIPI    := _nVLDVIPI
			EIS->VLIPI      := _nVLDVIPI * -1
		endif
		if lvlicms
			EIS->VLDVICMS   := _nVLDVICMS
			EIS->VLICMS     := _nVLDVICMS  * -1
		endif
		if lmargluc
			EIS->VLCUSTO    := _nVLCUSTO
			EIS->MGLUCRO	 := _nVLMARGEM
		endif
		
		MSUNLOCK()
	ENDIF
	
	DBSelectArea("SD1")
	dbSkip()
EndDo
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³VALIDPERG ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica as perguntas incluindo-as caso n„o existam        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Clientes Microsiga                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidPerg
Local cAlias  := Alias(),j,i

cPerg   := PADR(cPerg,6)

//------------ Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
aRegs   := {}

If "5.07"$cVersao
	//507
	AADD(aRegs,{cPerg,"01","Data De   ?","mv_ch1","D", 8,0,0,"G","","mv_par01","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"02","Data Ate  ?","mv_ch2","D", 8,0,0,"G","","mv_par02","","","","","","","","","","","","","","",""})
Else
	//508
	AADD(aRegs,{cPerg,"01","Data De   ?","","","mv_ch1","D", 8,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"02","Data Ate  ?","","","mv_ch2","D", 8,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Endif

dbSelectArea("SX1")
dbSetOrder(1)

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			FieldPut(j,aRegs[i,j])
		Next
		MsUnlock()
	Endif
Next
dbSelectArea(cAlias)
Return

User Function Tst_Fat()
   T_EISA011({"99","01"})
Return .T.