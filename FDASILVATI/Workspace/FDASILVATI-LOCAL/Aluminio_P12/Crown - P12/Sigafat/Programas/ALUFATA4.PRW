#include 'protheus.ch'

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALUFATA4 ³ Autor ³ Felipe Geraldo        ³ Data ³ 17/10/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula preco c/ base no PTAX do dia no momento  faturamento ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ PROJETO A010/14 - Atualizacao da PTAX na tabela de preco de  ³±±
±±³          ³ exportacao - Chamado 306119									³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³       ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUFATA4(_cCodPro,_cGrupo,_nPrcUs,_nPrcR,_nPTax,_cCodTes,_nPTaxTab)

Local _AreaAtu := GetArea()
Local _AreaSBM := SBM->(GetArea())
Local _AreaSF4 := SF4->(GetArea())
Local _nPrcRet := 0
Local _cPauta := Posicione("SBM",1,xFilial("SBM")+_cGrupo,"BM_A_PCPTA")
Local _cCstPIS := ""
Local _cCstCOF := ""
Local _cCodRejA :=""
Local _cCodRejP :=""
Local _cCodRejI :=""
Local _cRejPISP :=""
Local _cRejCOFP :=""
Local _cRejPISA :=""
Local _cRejCOFA :=""
Local _cRejPISI :=""
Local _cRejCOFI :=""

If _cPauta == 'S'

	//TES com PIS/COFINS por pauta
	If Empty(_cCodTES)
		_cCodRejP += Alltrim(_cCodPro) + ","
	Endif

	//Verifica se o campo de situacao tribuaria  eh valido
	_cCstPIS := Posicione("SF4",1,xFilial("SF4")+_cCodTES, "F4_CSTPIS")
	_cCstCOF := Posicione("SF4",1,xFilial("SF4")+_cCodTES, "F4_CSTCOF")

	If !_cCstPIS $ GetMv("CE_CSTPISP")
		_cRejPISP := _cCstPIS
	Endif

	If !_cCstCOF $ GetMv("CE_CSTCOFP")
		_cRejCOFP := _cCstCOF
	Endif
	
//Tratamento para PIS/COFINS Isento
ElseIf _cPauta == 'I'

	//TES com Isencao de PIS/COFINS
	If Empty(_cCodTES)
		_cCodRejI += Alltrim(_cCodPro)+","
	Endif

	//Verifica se o campo de situacao tribuaria eh valido
	_cCstPIS := Posicione("SF4",1,xFilial("SF4")+_cCodTES, "F4_CSTPIS")
	_cCstCOF := Posicione("SF4",1,xFilial("SF4")+_cCodTES, "F4_CSTCOF")

	If !_cCstPIS $ GetMv("CE_CSTPISI")
		_cRejPISI := _cCstPIS
	Endif

	If !_cCstCOF $ GetMv("CE_CSTCOFI")
		_cRejCOFI := _cCstCOF
	Endif
	
Else

	//TES com PIS/COFINS por aliquota
	If Empty(_cCodTES)
		_cCodRejA += Alltrim(_cCodPro)+","
	Endif

	//Verifica se o campo de situacao tribuaria  eh valido
	_cCstPIS := Posicione("SF4",1,xFilial("SF4")+_cCodTES, "F4_CSTPIS")
	_cCstCOF := Posicione("SF4",1,xFilial("SF4")+_cCodTES, "F4_CSTCOF")

	If !_cCstPIS $ GetMv("CE_CSTPISA")
		_cRejPISA := _cCstPIS
	Endif

	If !_cCstCOF $ GetMv("CE_CSTCOFA")
		_cRejCOFA := _cCstCOF
	Endif

Endif

If !Empty(_cCodTes) .and. empty(_cRejPISP) .and. empty(_cRejCOFP) .and. empty(_cRejPISA) .and. empty(_cRejCOFA) .and. empty(_cRejPISI) .and. empty(_cRejCOFI)
	_nPrcRet := FATA4CAL(_cCodPro,_cCodTes,_nPTax,_nPrcUs,_nPrcR,_cPauta,_nPTaxTab)
Else
	_nPrcRet := 0
Endif

RestArea(_AreaSBM)
RestArea(_AreaSF4)
RestArea(_AreaAtu)

Return _nPrcRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FATA4CAL ³ Autor ³ Felipe Geraldo        ³ Data ³ 17/10/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula o preco												³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Produto/Tes/Taxa/Preco US/Preco/Pauta						³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Preco                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FATA4CAL(_cCodPro,_cCodTes,_nPTax,_nPrcUs,_nPrcR,_cPauta,_nPTaxTab)

//Variaveis Locais
Local _aAlias     := GetArea()
Local _aAliasSZH  := SZH->(GetArea())
Local _nAliqPis   := GetMv("MV_TXPIS")
Local _nAliqCof   := GetMv("MV_TXCOFIN")
Local _nValImp    := (_nAliqPis + _nAliqCof) / 100
Local _nPrcPreco  := 0
Local _nPrcVen    := 0
Local _nPiCfPauta := 0
Local _nPiCfAliq  := 0
Local _cEstCli    := SA1->A1_EST

//Converte o preco em dolar para real
If SA1->A1_A_PTXD1 == "M"
	_nPrcPreco := ( _nPrcUs * ( (_nPtaxTab * (SA1->A1_A_PEPTX/100)) + (_nPTax * ((100-SA1->A1_A_PEPTX)/100)) ) + _nPrcR )
Else
	_nPrcPreco := (_nPrcUs * _nPTax) + _nPrcR
EndIf

//Verifica se eh pauta, isento ou aliquota
If _cPauta == 'S'
	_nPiCfPauta := (SB1->B1_VLR_PIS + SB1->B1_VLR_COF)
ElseIf _cPauta == 'I'
	_nPiCfPauta := 0
	_nPiCfAliq  := 0
Else	   
	_nPiCfAliq  := _nValImp
Endif    

//Tabela ICMS	 
dbSelectArea("SZH")
dbSetOrder(1)
If dbSeek( xFilial("SZH") + _cEstCli )
	_nAliqIcm := SZH->ZH_ALIQICM
Else
	_nAliqIcm := 0
EndIf

//Calcula o ICMS
If !Empty(_cCodTes)
	dbSelectArea("SF4")
	dbSetOrder(1)
	If dbSeek(xFilial("SF4") + _cCodTes) .And. SF4->F4_ICMSDIF == '3'
		_nValIcm := IIF(SF4->F4_PICMDIF<>0,Round(   (  ( _nAliqIcm * (100 - SF4->F4_PICMDIF) ) / 10000) ,2),_nAliqIcm / 100)
	Else   	
		_nValIcm := _nAliqIcm / 100
	Endif
Else
	_nValIcm := _nAliqIcm / 100	
Endif   

//Calcula o preco
_nPrcVen := Round( ( (_nPrcPreco + _nPiCfPauta) / (1 - (_nValIcm + _nPiCfAliq) ) ) ,4) 

//Restaura areas	
RestArea(_aAliasSZH)
RestArea(_aAlias)

Return (_nPrcVen)