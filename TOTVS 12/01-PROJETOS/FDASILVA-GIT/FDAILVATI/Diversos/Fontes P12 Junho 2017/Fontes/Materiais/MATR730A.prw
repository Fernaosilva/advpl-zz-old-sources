#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "REPORT.CH"
#INCLUDE "MATR730A.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMATR730A  บAutor  ณMicrosiga           บ Data ณ  08/21/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function MATR730A()

Private _cAlias		:= GetNextAlias()
Private _cAlias1	:= GetNextAlias()
Private cEOL 		:= "CHR(13)+CHR(10)"
Private cPerg       := "MATR730A" // Nome do grupo de perguntas

#IFNDEF TOP
		MsgAlert(STR0059,STR0004)	 //"Relat๓rio somente para Bancos Relacionais (TOP)."###"Aten็ใo"
		Return
#ENDIF

ValidPerg()
If !Pergunte(cPerg,.T.)
	
	Return
Endif

If Empty(cEOL)
	cEOL := CHR(13)+CHR(10)
Else
	cEOL := Trim(cEOL)
	cEOL := &cEOL
Endif

//Monta arquivo de trabalho temporแrio
MsAguarde({||MontaQuery()},STR0001,STR0002) //'Aguarde'###'Criando arquivos para impressใo...'

//Verifica resultado da query

DbSelectArea(_cAlias)
DbGoTop()
If (_cAlias)->(Eof())
	MsgAlert(STR0003,STR0004) //"Relat๓rio vazio! Verifique os parโmetros."###"Aten็ใo"
Else
	Processa({|| Imprime() },STR0005,STR0006) //"Pedidos"###"Imprimindo..."
EndIf
(_cAlias)->(DbCloseArea())

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMATR730A  บAutor  ณMicrosiga           บ Data ณ  08/21/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ  MONTA A PAGINA DE IMPRESSAO                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Imprime()

Local nBaseIcm		:= 0
Local nValIcm		:= 0	
Local nBaseIPI		:= 0
Local nValIPI		:= 0	
Local nBaseRet		:= 0
Local nValRet		:= 0	
Local nVlrTot		:= 0	
Local nBaseISS		:= 0
Local vValISS		:= 0
Local nTotValdesc	:= 0
Local nC5Desc1		:= 0
Local nC5Desc2		:= 0 
Local nC5Desc3		:= 0 
Local nC5Desc4		:= 0 
Local nC5Frete		:= 0
Local nC5Seguro		:= 0
Local nC5Despesa	:= 0 
Local _aParc		:= {}
Private cStartPath	:= GetSrvProfString("Startpath","")
Private cPosi
Private nLin
Private _nTot    	:= 0   // Valor Total
Private _nValIpi	:= 0   // Valor IPI 
private nVlIPI		:= 0
Private _nValPro	:= 0   // Valor IPI
Private _nPag		:= 1


//Fontes a serem utilizadas no relat๓rio
oFont06N := TFont():New( "Arial",,06,,.T.,,,,,.f.)
oFont07N := TFont():New( "Arial",,07,,.T.,,,,,.f.)
oFont08  := TFont():New( "Arial",,08,,.F.,,,,,.f.)
oFont08N := TFont():New( "Arial",,08,,.T.,,,,,.f.)
oFont08I := TFont():New( "Arial",,08,,.f.,,,,,.f.,.T.)
oFont09  := TFont():New( "Arial",,09,,.F.,,,,,.f.)
oFont09N := TFont():New( "Arial",,09,,.T.,,,,,.f.)
oFontC9  := TFont():New( "Courier New",,09,,.F.,,,,,.f.)
oFontC9N := TFont():New( "Courier New",,09,,.T.,,,,,.f.)
oFont10  := TFont():New( "Arial",,10,,.f.,,,,,.f.)
oFont10N := TFont():New( "Arial",,10,,.T.,,,,,.f.)
oFont10I := TFont():New( "Arial",,10,,.f.,,,,,.f.,.T.)
oFont11  := TFont():New( "Arial",,11,,.f.,,,,,.f.)
oFont11N := TFont():New( "Arial",,11,,.T.,,,,,.f.)
oFont12N := TFont():New( "Arial",,12,,.T.,,,,,.f.)
oFont12  := TFont():New( "Arial",,12,,.F.,,,,,.F.)
oFont12NS:= TFont():New( "Arial",,12,,.T.,,,,,.T.)
oFont13N := TFont():New( "Arial",,13,,.T.,,,,,.f.)
oFont15  := TFont():New( "Arial",,15,,.F.,,,,,.F.)
oFont15N := TFont():New( "Arial",,15,,.T.,,,,,.F.)
oFont17N := TFont():New( "Arial",,17,,.T.,,,,,.F.)

//Start de impressใo
oPrn:= TMSPrinter():New()
oPrn:SetPortrait()	 				// SetPortrait() - Formato retrato   SetLandscape() - Formato Paisagem 
If oPrn:Setup() == .F.    			// Configura็ใo da impressora 
	oPrn:End()
	Return
EndIf	

While (_cAlias)->(!Eof()) 
	nBaseIcm	:= 0
	nValIcm		:= 0	
	nBaseIPI	:= 0
	nValIPI		:= 0	
	nBaseRet	:= 0
	nValRet		:= 0	
	nVlrTot		:= 0	
	nBaseISS	:= 0
	vValISS		:= 0
	nTotValdesc	:= 0
	nC5Desc1	:= 0
	nC5Desc2	:= 0 
	nC5Desc3	:= 0 
	nC5Desc4	:= 0 
	nC5Frete	:= 0
	nC5Seguro	:= 0
	nC5Despesa	:= 0 
	
	_aParc := Impostos((_cAlias)->C5_NUM,@nBaseIcm,@nValIcm,@nBaseIPI,;
						@nValIPI,@nBaseRet,@nValRet,@nVlrTot,;
						@nBaseISS,@vValISS,@nTotValdesc,@nC5Desc1,;
						@nC5Desc2,@nC5Desc3,@nC5Desc4,@nC5Frete,;
						@nC5Seguro,@nC5Despesa)
	Cabec(.T.,_aParc)
	ImpItens((_cAlias)->C5_NUM,_aParc) 
	Rodap(nBaseIcm,nValIcm,nBaseIPI,nValIPI,nBaseRet,nValRet,nVlrTot,nBaseISS,vValISS,nTotValdesc,nC5Desc1,nC5Desc2,nC5Desc3,nC5Desc4,nC5Frete,nC5Seguro,nC5Despesa)
   	
   	oPrn :EndPage()	
   	_nPag+=1
   	
EndDo

oPrn:Preview() //Preview DO RELATORIO
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMATR730A  บAutor  ณMicrosiga           บ Data ณ  08/21/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Cabec(lImpParc,_aParc)

Local nI := 0
Local cNomeVend1 	:= ""
Local cTelVend1		:= "" 
Local cEndEnt		:= ""
Local cBitmap		:= "logo.bmp" 
Local cFileLogo		:= GetSrvProfString('Startpath','') + cBitmap

oPrn:StartPage()	//Inicia uma nova pagina

//             L-In,C-In,Logotipo  ,C-Fi,L-Fi
oPrn:SayBitmap(0035,1450,cFileLogo,0400,0125)

oPrn:say   (0045,35, STR0007 +(_cAlias)->C5_NUM ,oFont15) //"PEDIDO DE VENDA: "

//********************************************************************************************
//										cabecalho
//********************************************************************************************
// Primeira coluna do cabecalho
nLin := 35
oPrn:say (nLin,1860, SM0->M0_NOMECOM ,oFont06N)
nLin += 23
oPrn:say (nLin,1860,STR0014 +Transform(SM0->M0_CGC,"@R 99.999.999/9999-99")+"  -  "+STR0060+Alltrim(SM0->M0_INSC) ,oFont06N)  //CNPJ //I.E:
nLin += 23
oPrn:say (nLin,1860,Alltrim(SM0->M0_BAIRCOB)+" "+ Alltrim(SM0->M0_ENDCOB),oFont06N)
nLin += 23
oPrn:say (nLin,1860,Alltrim(SM0->M0_CIDCOB)+" /"+Alltrim(SM0->M0_ESTCOB)+" "+STR0027+(SM0->M0_CEPENT),oFont06N)  //CEP:
nLin += 23
oPrn:say (nLin,1860,STR0062+Alltrim(SM0->M0_TEL)+"  -  "+STR0063+Alltrim(SM0->M0_FAX) ,oFont07N)  //TEL: FAX:
nLin += 40
oPrn:line(nLin,0005,nLin,2500)    //Linha Horizontal Cabecalho Inferior
//............................................................................................
// cabecalho (CLIENTE)
nLin 	:= 180
nCol1 	:= 35
nCol2 	:= 250
nCol3 	:= 1000
nCol4 	:= 1180
nCol5 	:= 1480
nCol6 	:= 1630
nCol7 	:= 1870
nCol8 	:= 2080
nColParc:= 0270
/*
nCol9 	:= 2150
nCol10 	:= 2300
*/
oPrn:say (nLin,nCol1,STR0008,oFont08 ) //"Cliente: "
oPrn:say (nLin,nCol2,(_cAlias)->A1_COD + " " + (_cAlias)->A1_LOJA + " - " + (_cAlias)->A1_NOME, oFont08N)
oPrn:say (nLin,nCol7,STR0009, oFont08 ) //"Emissใo: "
oPrn:say (nLin,nCol8,dtoc((_cAlias)->C5_EMISSAO),oFont08N)

nLin += 50
oPrn:say (nLin,nCol1,STR0010, oFont08 ) //"End: "
oPrn:say (nlin,nCol2,(_cAlias)->A1_END, oFont08N)
oPrn:say (nLin,nCol5,STR0011, oFont08 ) //"Bairro: "
oPrn:say (nLin,nCol6,(_cAlias)->A1_BAIRRO,oFont08N)
oPrn:say (nLin,nCol7,STR0012, oFont08 ) //"Municipio/UF: "
oPrn:say (nLin,nCol8,Alltrim((_cAlias)->A1_MUN)+" / "+(_cAlias)->A1_EST,oFont08N)


nLin += 50
oPrn:say (nLin,nCol1,STR0013, oFont08 ) //"Nome Fantasia: "
oPrn:say (nlin,nCol2,Alltrim((_cAlias)->A1_NREDUZ), oFont08N)
If  LEn(Alltrim((_cAlias)->A1_CGC)) == 14
	oPrn:say (nLin,nCol3,STR0014, oFont08 ) //"CNPJ: "
	oPrn:say (nLin,nCol4,Transform((_cAlias)->A1_CGC,"@R 99.999.999/9999-99"), oFont08N)
Else
	oPrn:say (nLin,nCol3,STR0015, oFont08 ) //"CPF: "
	oPrn:say (nLin,nCol4,Transform((_cAlias)->A1_CGC,"@R 999.999.999-99"), oFont08N)
EndIf
oPrn:say (nLin,nCol5,STR0060,oFont08 ) //"I.E: "
oPrn:say (nLin,nCol6,(_cAlias)->A1_INSCR,oFont08N)
oPrn:say (nLin,nCol7,STR0016, oFont08 ) //"Ramo de Ativ.: "



nLin += 50
oPrn:say (nLin,nCol1,STR0017, oFont08 ) //"Contato: "
oPrn:say (nLin,nCol2,(_cAlias)->A1_CONTATO,oFont08N)
oPrn:say (nLin,nCol3,STR0018, oFont08 ) //"Fone: "
oPrn:say (nLin,nCol4,"("+Alltrim((_cAlias)->A1_DDD)+") "+(_cAlias)->A1_TEL,oFont08N)
oPrn:say (nLin,nCol5,STR0019, oFont08 ) //"Fone 2: "
oPrn:say (nLin,nCol6,"("+Alltrim((_cAlias)->A1_DDD)+") "+(_cAlias)->A1_TELEX,oFont08N)
oPrn:say (nLin,nCol7,STR0020, oFont08 ) //"FAX: "
oPrn:say (nLin,nCol8,"("+Alltrim((_cAlias)->A1_DDD)+") "+(_cAlias)->A1_FAX,oFont08N)

//osmar setar vendedor
SA3->(DbSetOrder(1))
If SA3->(DbSeek(xFilial("SA3")+(_cAlias)->C5_VEND1))  
	cNomeVend1	:= SA3->A3_NOME
	cTelVend1	:= "("+SA3->A3_DDDTEL+") "+SA3->A3_TEL
EndIf
nLin += 50
oPrn:say (nLin,nCol1,STR0021, oFont08 ) //"Distribuidor: "
oPrn:say (nLin,nCol2,cNomeVend1,oFont08N)
oPrn:say (nLin,nCol3,STR0022, oFont08 ) //"Tel Distr.: "
oPrn:say (nLin,nCol4,cTelVend1,oFont08N)
//oPrn:say (nLin,nCol5,STR0023, oFont08 ) //"Garantia: "

nLin += 50
oPrn:say (nLin,nCol1,STR0024, oFont08 ) //"Email: "
oPrn:say (nLin,nCol2,(_cAlias)->A1_EMAIL,oFont08N)
oPrn:say (nLin,nCol3,STR0025, oFont08 ) //"Cond. Pgto: "
oPrn:say (nLin,nCol4,(_cAlias)->C5_CONDPAG + " - " + (_cAlias)->E4_DESCRI, oFont08N)
oPrn:say (nLin,nCol5,STR0026, oFont08 ) //"Classif.: "
oPrn:say (nLin,nCol6,Alltrim((_cAlias)->A1_CLASVEN),oFont08N)
oPrn:say (nLin,nCol7,STR0027, oFont08 ) //"CEP: "
oPrn:say (nLin,nCol8,Transform((_cAlias)->A1_CEP,PesqPict("SA1","A1_CEP")), oFont08N)
nLin += 50
oPrn:say (nLin,nCol1,STR0028, oFont08 ) //"Msg Nota: "
oPrn:say (nLin,nCol2,(_cAlias)->C5_MENNOTA,oFont08N)
nLin += 50

nLin += 50
oPrn:say (nLin,nCol1,STR0029, oFont08 ) //"Placa: "
DbSelectArea("DA3")
DA3->(DbSetOrder(1))
If DA3->(DbSeek(xFilial("DA3")+(_cAlias)->C5_VEICULO))  
	_cPLaca:= DA3->DA3_PLACA
Else
	_cPLaca:= ""
EndIF	
	
oPrn:say (nLin,nCol2,_cPLaca,oFont08N)

DbSelectArea("SA1")
SA1->(DbSetOrder(1))
If !Empty((_cAlias)->C5_CLIENT)
	If SA1->(DbSeek(xFilial("SA1")+(_cAlias)->C5_CLIENT+(_cAlias)->C5_LOJAENT)) 
		cEndEnt :=	SA1->A1_ENDENT 	
	EndIf
Else
	If SA1->(DbSeek(xFilial("SA1")+(_cAlias)->C5_CLIENTE+(_cAlias)->C5_LOJACLI)) 
		cEndEnt :=	SA1->A1_ENDENT 	
	EndIf	
EndIf  

nLin += 50
oPrn:say (nLin,nCol1,STR0030, oFont08 ) //"End.Entrega: "
oPrn:say (nLin,nCol2,cEndEnt,oFont08N) 
If lImpParc 
	nLin += 50
	oPrn:say (nLin,0040,STR0031,oFont08) //"Parcelas: " 
	
	For nI := 1 To Len(_aParc)
		If nI == 1
			oPrn:say (nLin,nColParc+10,STR0064,oFont08) //"Parcela  | Vencimento  |   Valor "
		Else
			nColParc+=550
			oPrn:say (nLin,nColParc,STR0064,oFont08)
		EndIF
		If nI==4
		   Exit
		EndIF 	
	Next nI 
	
	oPrn:line(nLin,0005,nLin,2500) 
	nLin += 50
	
	_nCont := 1
	nCol 	:= (nCol2 - 550)
	
	For nI := 1 To Len(_aParc)	
		If _nCont <= 4
			nCol += 550 
		ElseIf _nCont >= 5
			nLin 	 += 50
			nCol 	 := nCol2
			_nCont   := 1
		EndIf	
		If _aParc[nI][2] <> 0 .AND. dtos(_aParc[nI][1]) <> ""
			oPrn:say(nLin,nCol,Str(nI) + "  |  " +DTOC(_aParc[nI][1])+"  |  "+Transform(_aParc[nI][2],PesqPict("SE1","E1_VALOR")),oFont08)
			_nCont++
		Else
			Exit
		EndIf
		
	Next nI
EndIf
//********************************************************************************************
//										Corpo
//********************************************************************************************
nLin2 := nLin+60
nLin := nLin2
//Linha Inicial, Coluna Inicial, Linha Final, Coluna Final                                                        '
oPrn:line(nLin-10,0005,nLin-10,2500)    //Linha Horizontal Cabecalho Inferior
oPrn:line(nLin+40,0005,nLin+40,2500)    //Linha Horizontal Cabecalho Inferior

// Subtitulo do Corpo
oPrn:say (nLin,0095,STR0065,oFont08N)		//"Item"
oPrn:say (nLin,0180,STR0066,oFont08N) 		//"Qtde"
oPrn:say (nLin,0300,STR0067,oFont08N)		//"C๓digo"
oPrn:say (nLin,0800,STR0068,oFont08N)	//"Descri็ใo"
oPrn:say (nLin,1500,STR0069,oFont08N)		//"Unid."
oPrn:say (nLin,1680,STR0070,oFont08N) 	//"Vl. Unit."
oPrn:say (nLin,1980,STR0071,oFont08N)	//"Val.Desc"
oPrn:say (nLin,2180,STR0072,oFont08N)  //"Vl. Total"


oPrn:say (5,2370,Transform(_nPag,"@R 999"),oFont08N)    //Impressใo do numero da pแgina

nLin += 50

return nLin

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMATR730A  บAutor  ณMicrosiga           บ Data ณ  08/21/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณItens                                                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ImpItens(cNumped,_aParc) 
Local   _nCont 		:= 1
Local	cPicITEM	:= PesqPict("SC6","C6_ITEM")
Local	cPicQTD		:= PesqPict("SC6","C6_QTDVEN")
Local	cPicPrcVen	:= PesqPict("SC6","C6_PRCVEN")
Local	cPicVALDESC	:= PesqPict("SC6","C6_VALDESC")
Local	cPicVALOR	:= PesqPict("SC6","C6_VALOR")
Local	nTamDescPr	:= 0
Local 	cDescProd	:= ""
Local	nQtdDigito	:= 30
_nValPro := 0

While (_cAlias)->(!Eof()) .And. (_cAlias)->C5_NUM == cNumped 
		If _nCont > 49
			_nCont := 1
			_nPag  += 1
			oPrn:line(nLin,0005,nLin,2500)    //Linha Horizontal Rodape Inferior
			oPrn :EndPage()
			Cabec(.F.,_aParc)
		EndIF
		
		oPrn:say (nLin,0095,Transform((_cAlias)->C6_ITEM,cPicITEM), oFont08,,,,2)				//item
		oPrn:say (nLin,0200,Transform((_cAlias)->C6_QTDVEN,cPicQTD), oFont08,,,,2)			//Quantidade
		oPrn:say (nLin,0300,Substr((_cAlias)->C6_PRODUTO,1,25),oFont08)						//codigo 
		//DESCRICAO ABAIXO PARA CONROLE DE LINHA
		oPrn:say (nLin,1500,(_cAlias)->C6_UM,oFont08)											//UM
		oPrn:say (nLin,1700,Transform((_cAlias)->C6_PRCVEN,cPicPrcVen),oFont08,,,,2)			//VLR UNIT
		oPrn:say (nLin,2000,Transform((_cAlias)->C6_VALDESC,cPicVALDESC),oFont08,,,,2)		//VLR DESC
		oPrn:say (nLin,2200,Transform((_cAlias)->C6_VALOR,cPicVALOR),oFont08,,,,2)			//VLR TOT
		 
		nTamDescPr 	:= 1                                                                       	
		cDescProd	:= RTRIM((_cAlias)->B1_DESC)
		While Len(cDescProd) > nTamDescPr
			oPrn:say (nLin,0800,Substr(cDescProd,nTamDescPr,nQtdDigito),oFont08)	//Descricao 
			nTamDescPr+=nQtdDigito
			If nTamDescPr <= Len(cDescProd) 
				nLin 	+= 50
				_nCont 	+= 1 
			EndIf
		EndDo
		_nCont 	+= 1
		_nValPro	+= (_cAlias)->C6_VALOR
			
		nLin 	+= 50   //pula linha
		
		(_cAlias)->(dBskip())
EndDo

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMATR730A  บAutor  ณMicrosiga           บ Data ณ  08/21/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ Rodape                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Rodap(nBaseIcm,nValIcm,nBaseIPI,nValIPI,;
						nBaseRet,nValRet,nVlrTot,nBaseISS,vValISS,;
						nTotValdesc,nC5Desc1,nC5Desc2,nC5Desc3,nC5Desc4,nC5Frete,nC5Seguro,nC5Despesa)
nLin := 2850
oPrn:line(nLin,0005,nLin,2500) 
oPrn:say (nLin,0035,STR0032,oFont08)  //"Impostos: "
nLin := 2870
oPrn:say (nLin,0150,STR0033,oFont08,,,,2) //"Base Icms"
oPrn:say (nLin,0360,STR0034,oFont08,,,,2) //"Valor Icms"
oPrn:say (nLin,0570,STR0035,oFont08,,,,2) //"Base Ipi"
oPrn:say (nLin,0780,STR0036,oFont08,,,,2) //"Valor Ipi"
oPrn:say (nLin,0990,STR0037,oFont08,,,,2) //"Base Retido"
oPrn:say (nLin,1200,STR0038,oFont08,,,,2) //"Valor Retido"
oPrn:say (nLin,1410,STR0039,oFont08,,,,2) //"Valor Total"
oPrn:say (nLin,1620,STR0040,oFont08,,,,2) //"Base Iss"
oPrn:say (nLin,1830,STR0041,oFont08,,,,2) //"Valor Iss"
nLin := 2900
oPrn:say (nLin,0150,Transform(nBaseIcm,PesqPict("SF2","F2_BASEICM")),oFont08,,,,2)
oPrn:say (nLin,0360,Transform(nValIcm,PesqPict("SF2","F2_VALICM")) ,oFont08,,,,2)
oPrn:say (nLin,0570,Transform(nBaseIPI,PesqPict("SF2","F2_BASEIPI")),oFont08,,,,2)
oPrn:say (nLin,0780,Transform(nValIPI,PesqPict("SF2","F2_VALIPI")) ,oFont08,,,,2)
oPrn:say (nLin,0990,Transform(nBaseRet,PesqPict("SF2","F2_ICMSRET")),oFont08,,,,2)
oPrn:say (nLin,1200,Transform(nValRet,PesqPict("SF2","F2_VALBRUT")),oFont08,,,,2)
oPrn:say (nLin,1410,Transform(nVlrTot,PesqPict("SF2","F2_VALBRUT")) ,oFont08,,,,2)
oPrn:say (nLin,1620,Transform(nBaseISS,PesqPict("SF2","F2_BASEISS")),oFont08,,,,2)
oPrn:say (nLin,1830,Transform(vValISS,PesqPict("SF2","F2_VALISS")),oFont08,,,,2)

nLin := 2940
oPrn:line(nLin-5,0005,nLin-5,2500)    //Linha Horizontal Rodape Inferior
oPrn:line(nLin+40,0005,nLin+40,2500)    //Linha Horizontal Rodape Inferior
oPrn:line(nLin+50,0005,nLin+50,2500)    //Linha Horizontal Rodape Inferior

_nTot := _nValPro //+ _nValIpi

oPrn:say (nLin,0035,STR0042 ,oFont08,,,,0) //"Vlr Produtos: "
oPrn:say (nLin,0150,Transform(_nValPro,PesqPict("SF2","F2_VALBRUT")),oFont08N,,,,0)
oPrn:say (nLin,0400,STR0043 ,oFont08,,,,0) //"Desc.: "
oPrn:say (nLin,0470,Transform(nC5Desc1,"@R 99.99")+"% "+Transform(nC5Desc2,"@R 99.99")+"% "+Transform(nC5Desc3,"@R 99.99")+"% "+Transform(nC5Desc4,"@R 99.99")+"%",oFont07N)
oPrn:say (nLin,0810,STR0044,oFont08,,,,0)  //"Total Desc.: "
oPrn:say (nLin,0890,Transform(nTotValdesc,PesqPict("SF2","F2_DESCONT")),oFont08N,,,,0)
oPrn:say (nLin,1170,STR0045 ,oFont08,,,,0) //"Frete: "
oPrn:say (nLin,1180,Transform(nC5Frete,PesqPict("SF2","F2_FRETE")),oFont08N,,,,0)
oPrn:say (nLin,1410,STR0046 ,oFont08,,,,0) //"Seguro: "
oPrn:say (nLin,1450,Transform(nC5Seguro,PesqPict("SF2","F2_SEGURO")),oFont08N,,,,0)
oPrn:say (nLin,1760,STR0047 ,oFont08,,,,0) //"Despesa: "
oPrn:say (nLin,1810,Transform(nC5Despesa,PesqPict("SF2","F2_DESPESA")),oFont08N,,,,0)
oPrn:say (nLin,2060,STR0048,oFont08,,,,0) //"Valor Total: "
oPrn:say (nLin,2150,Transform(_nValPro+_nValIpi,PesqPict("SF2","F2_VALBRUT")),oFont08N,,,,0) 


nLin := 3125
oPrn:say (nLin,050, "___________________________________",oFont10N)
oPrn:say (nLin,900, "___________________________________",oFont10N)
oPrn:say (nLin,1800,"___________________________________",oFont10N)

nLin := 3160
oPrn:say (nLin,250,mv_par11,oFont10N)
oPrn:say (nLin,1150,mv_par12,oFont10N)
oPrn:say (nLin,2050,mv_par13,oFont10N)


oPrn :EndPage()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMATR730A  บAutor  ณMicrosiga           บ Data ณ  08/21/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function MontaQuery

Local cQuery

// Abertura das tabela, para garantir a criacao caso alguma nใo exista ainda
dbSelectArea("SC5")
dbSelectArea("SC6")
dbSelectArea("SE4")
dbSelectArea("SB1")
dbSelectArea("SA1")
dbSelectArea("SA3")

cQuery := "SELECT DISTINCT "
cQuery += " C5.C5_NUM, "
cQuery += " C5.C5_CLIENTE,"
cQuery += " C5.C5_LOJACLI,"
cQuery += " C5.C5_CLIENT,"
cQuery += " C5.C5_LOJAENT,"
cQuery += " C5.C5_CONDPAG,"
cQuery += " C5.C5_EMISSAO,"
cQuery += " E4.E4_DESCRI,"
cQuery += " C5.C5_FECENT,"
cQuery += " C5.C5_SERIE,"
cQuery += " C6.C6_ITEM,"
cQuery += " C5.C5_NOTA,"
cQuery += " C5.C5_MENNOTA,"
cQuery += " C5.C5_PARC1,"
cQuery += " C5.C5_PARC2,"
cQuery += " C5.C5_PARC3,"
cQuery += " C5.C5_PARC4,"
cQuery += " C5.C5_DATA1,"
cQuery += " C5.C5_DATA2,"
cQuery += " C5.C5_DATA3,"
cQuery += " C5.C5_DATA4,"
cQuery += " C6.C6_PRODUTO,"
cQuery += " C6.C6_TES,"
cQuery += " C6.C6_UM,"
cQuery += " C6.C6_VALDESC,"
cQuery += " C5.C5_VEICULO, " 
cQuery += " C5.C5_VEND1, "
cQuery += " B1.B1_COD,"
cQuery += " B1.B1_DESC,"
cQuery += " B1.B1_IPI,"
cQuery += " B1.B1_GRUPO,"
cQuery += " C6.C6_QTDVEN,"
cQuery += " C6.C6_PRCVEN,"
cQuery += " C6.C6_VALOR,"
cQuery += " A1.A1_COD,"
cQuery += " A1.A1_LOJA,"
cQuery += " A1.A1_NOME,"
cQuery += " A1.A1_END,"
cQuery += " A1.A1_CGC,"
cQuery += " A1.A1_INSCR,"
cQuery += " A1.A1_CEP,"
cQuery += " A1.A1_BAIRRO,"
cQuery += " A1.A1_MUN,"
cQuery += " A1.A1_EST,"
cQuery += " A1.A1_DDD,"
cQuery += " A1.A1_TEL,"
cQuery += " A1.A1_FAX,"
cQuery += " A1.A1_TELEX,"
cQuery += " A1.A1_CONTATO,"
cQuery += " A1.A1_EMAIL,"
cQuery += " A1.A1_HPAGE,"
cQuery += " A1.A1_NREDUZ,"
cQuery += " A1.A1_CLASVEN"
cQuery += " FROM"
cQuery += " " + RetSqlName('SC5') + " C5,"
cQuery += " " + RetSqlName('SC6') + " C6,"
cQuery += " " + RetSqlName('SE4') + " E4,"
cQuery += " " + RetSqlName('SB1') + " B1,"
cQuery += " " + RetSqlName('SA1') + " A1 "
cQuery += " LEFT OUTER JOIN "+ RetSqlName('SA3') + " A3 "
cQuery += " ON A3.A3_FILIAL = '" + xFilial("SA3") + "' "
cQuery += " AND A3.A3_COD BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"'"
cQuery += " AND A3.D_E_L_E_T_ = ''"
cQuery += " WHERE"
cQuery += " C5.C5_FILIAL = '" + xFilial("SC5") + "'"
cQuery += " AND C6.C6_FILIAL = '" + xFilial("SC6") + "'"
cQuery += " AND E4.E4_FILIAL = '" + xFilial("SE4") + "'"
cQuery += " AND B1.B1_FILIAL = '" + xFilial("SB1") + "'"
cQuery += " AND A1.A1_FILIAL = '" + xFilial("SA1") + "'"
cQuery += " AND C5.C5_NUM BETWEEN '"+(MV_PAR05)+"' AND '"+(MV_PAR06)+"'"
cQuery += " AND C5.C5_CLIENTE BETWEEN '"+(MV_PAR01)+"' AND '"+(MV_PAR03)+"'"
cQuery += " AND C5.C5_LOJACLI BETWEEN '"+(MV_PAR02)+"' AND '"+(MV_PAR04)+"'"
cQuery += " AND C5.C5_EMISSAO BETWEEN '"+Dtos(MV_PAR07)+"' AND '"+Dtos(MV_PAR08)+"'"
cQuery += " AND C5.C5_NUM = C6.C6_NUM"
cQuery += " AND C6.C6_PRODUTO = B1.B1_COD"
cQuery += " AND C5.C5_CONDPAG = E4.E4_CODIGO"
cQuery += " AND C5.C5_CLIENTE = A1.A1_COD"
cQuery += " AND C5.C5_LOJACLI = A1.A1_LOJA"
cQuery += " AND C5.D_E_L_E_T_ = ''"
cQuery += " AND C6.D_E_L_E_T_ = ''"
cQuery += " AND E4.D_E_L_E_T_ = ''"
cQuery += " AND B1.D_E_L_E_T_ = ''"
cQuery += " AND A1.D_E_L_E_T_ = ''"
cQuery += " ORDER BY C5.C5_NUM,C6.C6_ITEM"

cQuery := ChangeQuery(cQuery)
dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),_cAlias,.F.,.T.)

TcSetField((_cAlias), "C5_EMISSAO", "D")
TcSetField((_cAlias), "C5_FECENT",  "D")
TcSetField((_cAlias), "C5_DATA1",  "D")
TcSetField((_cAlias), "C5_DATA2",  "D")
TcSetField((_cAlias), "C5_DATA3",  "D")
TcSetField((_cAlias), "C5_DATA4",  "D")

Return (_cAlias)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMATR730A  บAutor  ณMicrosiga           บ Data ณ  08/21/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ  Grupo de perguntas                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ValidPerg()

Local i := 0
Local j := 0
_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,10)
aRegs:={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01",STR0061,"","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA1"}) //"Do Cliente      	  ?"
AADD(aRegs,{cPerg,"02",STR0073,"","","mv_ch2","C",02,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Da Loja      	  ?"
AADD(aRegs,{cPerg,"03",STR0049,"","","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA1"}) //"At้ o Cliente   	  ?"
AADD(aRegs,{cPerg,"04",STR0074,"","","mv_ch4","C",02,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"At้ a Loja   	  ?"
AADD(aRegs,{cPerg,"05",STR0050,"","","mv_ch5","C",06,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SC5"}) //"Do Pedido       	  ?"
AADD(aRegs,{cPerg,"06",STR0051,"","","mv_ch6","C",06,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SC5"}) //"At้ o Pedido    	  ?"
AADD(aRegs,{cPerg,"07",STR0052,"","","mv_ch7","D",08,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Da Emissใo        	  ?"
AADD(aRegs,{cPerg,"08",STR0053,"","","mv_ch8","D",08,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"At้ Emissใo       	  ?"
AADD(aRegs,{cPerg,"09",STR0054,"","","mv_ch9","C",06,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","SA3"}) //"Do Vendedor      	  ?"
AADD(aRegs,{cPerg,"10",STR0055,"","","mv_ch10","C",06,0,0,"G","","mv_par010","","","","","","","","","","","","","","","","","","","","","","","","","SA3"}) //"At้ o Vendedor   	  ?"
AADD(aRegs,{cPerg,"11",STR0056,"","","mv_ch11","C",20,0,0,"G","","mv_par011","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Assinatura 1       	  ?"
AADD(aRegs,{cPerg,"12",STR0057,"","","mv_ch12","C",20,0,0,"G","","mv_par012","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Assinatura 2       	  ?"
AADD(aRegs,{cPerg,"13",STR0058,"","","mv_ch13","C",20,0,0,"G","","mv_par013","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Assinatura 3       	  ?"

If SX1->(dbSeek(cPerg+"02")) .And.  SX1->X1_PERGUNT <> aRegs[2,3]
	SX1->(dbSkip(-1))
	While SX1->X1_GRUPO == cPerg
		SX1->(RecLock("SX1",.F.))
		SX1->(DbDelete())
		SX1->(MsUnlock())
		SX1->(dbSkip())	
	End	
EndIf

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
dbSelectArea("SX1")  

aHelpPor := {"Do Cliente."}
aHelpEng := aHelpPor
aHelpSpa := aHelpPor
PutHelp("P.MATR730A01.",aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpPor := {"Da Loja."}
aHelpEng := aHelpPor
aHelpSpa := aHelpPor
PutHelp("P.MATR730A02.",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpPor := {"At้ o Cliente."}
aHelpEng := aHelpPor
aHelpSpa := aHelpPor
PutHelp("P.MATR730A03.",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpPor := {"At้ Loja."}
aHelpEng := aHelpPor
aHelpSpa := aHelpPor
PutHelp("P.MATR730A04.",aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpPor := {"Do Pedido."}
aHelpEng := aHelpPor
aHelpSpa := aHelpPor
PutHelp("P.MATR730A05.",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpPor := {"At้ o Pedido."}
aHelpEng := aHelpPor
aHelpSpa := aHelpPor
PutHelp("P.MATR730A06.",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpPor := {"Da Emissใo."}
aHelpEng := aHelpPor
aHelpSpa := aHelpPor
PutHelp("P.MATR730A07.",aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpPor := {"At้ Emissใo."}
aHelpEng := aHelpPor
aHelpSpa := aHelpPor
PutHelp("P.MATR730A08.",aHelpPor,aHelpEng,aHelpSpa,.T.)  
aHelpPor := {"Do Vendedor."}
aHelpEng := aHelpPor
aHelpSpa := aHelpPor
PutHelp("P.MATR730A09.",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpPor := {"At้ o Vendedor."}
aHelpEng := aHelpPor
aHelpSpa := aHelpPor
PutHelp("P.MATR730A10.",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpPor := {"Assinatura 1"}
aHelpEng := aHelpPor
aHelpSpa := aHelpPor
PutHelp("P.MATR730A11.",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpPor := {"Assinatura 2"}
aHelpEng := aHelpPor
aHelpSpa := aHelpPor
PutHelp("P.MATR730A12.",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpPor := {"Assinatura 3"}
aHelpEng := aHelpPor
aHelpSpa := aHelpPor
PutHelp("P.MATR730A13.",aHelpPor,aHelpEng,aHelpSpa,.T.)


Return  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMATR730A  บAutor  ณMicrosiga           บ Data ณ  08/21/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Static Function Impostos(cNumPed,nBaseIcm,nValIcm,nBaseIPI,;
							nValIPI,nBaseRet,nValRet,nVlrTot,;
							nBaseISS,vValISS,nTotValdesc, nC5Desc1,;
							nC5Desc2,nC5Desc3,nC5Desc4,nC5Frete,;
							nC5Seguro,nC5Despesa)

Local lQuery    := .F.
#IFNDEF TOP
	Local cCondicao := ""
#ENDIF
Local aParcelas  := {}
Local aPedCli    := {}
Local aC5Rodape  := {}
Local aRelImp    := MaFisRelImp("MT100",{"SF2","SD2"})
Local aFisGet    := Nil
Local aFisGetSC5 := Nil
Local cKey 	     := ""
Local cAliasSC5  := "SC5"
Local cAliasSC6  := "SC6"
Local cQryAd     := ""
Local cPedido    := ""
Local cCliEnt	 := ""
Local cNfOri     := Nil
Local cSeriOri   := Nil
Local nDesconto  := 0
Local nPesLiq    := 0
Local nRecnoSD1  := Nil
Local nG		 := 0
Local nFrete	 := 0
Local nSeguro	 := 0
Local nFretAut	 := 0
Local nDespesa	 := 0
Local nDescCab	 := 0
Local nPDesCab	 := 0
Local nY         := 0
Local nValMerc   := 0
Local nPrcLista  := 0
Local nAcresFin  := 0
Local nCont		 := 0
Local aItemPed	 := {}
Local aCabPed	 := {}
Local nVlrtotal	 := 0
Local nValSOL	 := 0

FisGetInit(@aFisGet,@aFisGetSC5)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFiltragem do relat๓rio                                                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If TcSrvType() <> "AS/400"

	cQryAd := "%"
	For nY := 1 To Len(aFisGet)
		cQryAd += ","+aFisGet[nY][2]
	Next nY
	For nY := 1 To Len(aFisGetSC5)
		cQryAd += ","+aFisGetSC5[nY][2]
	Next nY		
	cQryAd += "%"

	cAliasSC5:= cAliasSC6:= GetNextAlias()
	lQuery    := .T.
	
	BeginSql Alias cAliasSC5
	SELECT SC5.R_E_C_N_O_ SC5REC,SC6.R_E_C_N_O_ SC6REC,
	SC5.C5_FILIAL,SC5.C5_NUM,SC5.C5_CLIENTE,SC5.C5_LOJACLI,SC5.C5_TIPO,
	SC5.C5_TIPOCLI,SC5.C5_TRANSP,SC5.C5_PBRUTO,SC5.C5_PESOL,SC5.C5_DESC1,
	SC5.C5_DESC2,SC5.C5_DESC3,SC5.C5_DESC4,SC5.C5_MENNOTA,SC5.C5_EMISSAO,
	SC5.C5_CONDPAG,SC5.C5_FRETE,SC5.C5_DESPESA,SC5.C5_FRETAUT,SC5.C5_TPFRETE,SC5.C5_SEGURO,SC5.C5_TABELA,
	SC5.C5_VOLUME1,SC5.C5_ESPECI1,SC5.C5_MOEDA,SC5.C5_REAJUST,SC5.C5_BANCO,
	SC5.C5_ACRSFIN,SC5.C5_VEND1,SC5.C5_VEND2,SC5.C5_VEND3,SC5.C5_VEND4,SC5.C5_VEND5,
	SC5.C5_COMIS1,SC5.C5_COMIS2,SC5.C5_COMIS3,SC5.C5_COMIS4,SC5.C5_COMIS5,SC5.C5_PDESCAB,SC5.C5_DESCONT,C5_INCISS,
	SC5.C5_CLIENT,
	SC6.C6_FILIAL,SC6.C6_NUM,SC6.C6_PEDCLI,SC6.C6_PRODUTO,
	SC6.C6_TES,SC6.C6_CF,SC6.C6_QTDVEN,SC6.C6_PRUNIT,SC6.C6_VALDESC,
	SC6.C6_VALOR,SC6.C6_ITEM,SC6.C6_DESCRI,SC6.C6_UM,
	SC6.C6_PRCVEN,SC6.C6_NOTA,SC6.C6_SERIE,SC6.C6_CLI,
	SC6.C6_LOJA,SC6.C6_ENTREG,SC6.C6_DESCONT,SC6.C6_LOCAL,
	SC6.C6_QTDEMP,SC6.C6_QTDLIB,SC6.C6_QTDENT,SC6.C6_NFORI,SC6.C6_SERIORI,SC6.C6_ITEMORI
	%Exp:cQryAd%
	FROM %Table:SC5% SC5, %Table:SC6% SC6
	WHERE
	SC5.C5_FILIAL = %xFilial:SC5% AND
	SC5.C5_NUM = %Exp:cNumPed% AND
	SC5.%notdel% AND
	SC6.C6_FILIAL = %xFilial:SC6% AND
	SC6.C6_NUM   = SC5.C5_NUM AND
	SC6.%notdel%
	ORDER BY SC5.C5_NUM    
	EndSql

Else
   Return
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInicio da impressao do fluxo do relat๓rio                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
While !((cAliasSC5)->(Eof())) .and. xFilial("SC5")==(cAliasSC5)->C5_FILIAL

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Executa a validacao dos filtros do usuario           	     ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea(cAliasSC5)

	cCliEnt := IIf(!Empty((cAliasSC5)->(FieldGet(FieldPos("C5_CLIENT")))),(cAliasSC5)->C5_CLIENT,(cAliasSC5)->C5_CLIENTE)
	aCabPed := {}

	MaFisIni(cCliEnt,;						// 1-Codigo Cliente/Fornecedor
		(cAliasSC5)->C5_LOJACLI,;			// 2-Loja do Cliente/Fornecedor
		If((cAliasSC5)->C5_TIPO$'DB',"F","C"),;	// 3-C:Cliente , F:Fornecedor
		(cAliasSC5)->C5_TIPO,;				// 4-Tipo da NF
		(cAliasSC5)->C5_TIPOCLI,;			// 5-Tipo do Cliente/Fornecedor
		aRelImp,;							// 6-Relacao de Impostos que suportados no arquivo
		,;						   			// 7-Tipo de complemento
		,;									// 8-Permite Incluir Impostos no Rodape .T./.F.
		"SB1",;								// 9-Alias do Cadastro de Produtos - ("SBI" P/ Front Loja)
		"MATA461")							// 10-Nome da rotina que esta utilizando a funcao
	//Na argentina o calculo de impostos depende da serie.
	If cPaisLoc == 'ARG'
		SA1->(DbSetOrder(1))
		SA1->(MsSeek(xFilial()+(cAliasSC5)->C5_CLIENTE+(cAliasSC5)->C5_LOJACLI))
		MaFisAlt('NF_SERIENF',LocXTipSer('SA1',MVNOTAFIS))
	Endif

	nFrete		:= (cAliasSC5)->C5_FRETE
	nSeguro		:= (cAliasSC5)->C5_SEGURO
	nFretAut	:= (cAliasSC5)->C5_FRETAUT
	nDespesa	:= (cAliasSC5)->C5_DESPESA
	nDescCab	:= (cAliasSC5)->C5_DESCONT
	nPDesCab	:= (cAliasSC5)->C5_PDESCAB
 	nC5Desc1	:= (cAliasSC5)->C5_DESC1
 	nC5Desc2	:= (cAliasSC5)->C5_DESC2
 	nC5Desc3	:= (cAliasSC5)->C5_DESC3
 	nC5Desc4	:= (cAliasSC5)->C5_DESC4
 	nC5Frete	:= nFrete
 	nC5Seguro	:= nSeguro
 	nC5Despesa	:= nDespesa
	aItemPed:= {}
	aCabPed := {	(cAliasSC5)->C5_TIPO	,;
		(cAliasSC5)->C5_CLIENTE				,;
		(cAliasSC5)->C5_LOJACLI				,;
		(cAliasSC5)->C5_TRANSP				,;
		(cAliasSC5)->C5_CONDPAG				,;
		(cAliasSC5)->C5_EMISSAO				,;
		(cAliasSC5)->C5_NUM					,;
		(cAliasSC5)->C5_VEND1				,;
		(cAliasSC5)->C5_VEND2				,;
		(cAliasSC5)->C5_VEND3				,;
		(cAliasSC5)->C5_VEND4				,;
		(cAliasSC5)->C5_VEND5				,;
		(cAliasSC5)->C5_COMIS1				,;
		(cAliasSC5)->C5_COMIS2				,;
		(cAliasSC5)->C5_COMIS3				,;
		(cAliasSC5)->C5_COMIS4				,;
		(cAliasSC5)->C5_COMIS5				,;
		(cAliasSC5)->C5_FRETE				,;
		(cAliasSC5)->C5_TPFRETE				,;
		(cAliasSC5)->C5_SEGURO				,;
		(cAliasSC5)->C5_TABELA				,;
		(cAliasSC5)->C5_VOLUME1				,;
		(cAliasSC5)->C5_ESPECI1				,;
		(cAliasSC5)->C5_MOEDA				,;
		(cAliasSC5)->C5_REAJUST				,;
		(cAliasSC5)->C5_BANCO				,;
		(cAliasSC5)->C5_ACRSFIN				 ;
		}
	nTotQtd := 0
	nTotVal := 0
	nPesBru	:= 0
	nPesLiq	:= 0
	aPedCli	:= {}
	If !lQuery
		dbSelectArea(cAliasSC6)
		dbSetOrder(1)
		dbSeek(xFilial("SC6")+(cAliasSC5)->C5_NUM)
	EndIf
	cPedido    := (cAliasSC5)->C5_NUM
	aC5Rodape  := {}
	aadd(aC5Rodape,{(cAliasSC5)->C5_PBRUTO,(cAliasSC5)->C5_PESOL,(cAliasSC5)->C5_DESC1,(cAliasSC5)->C5_DESC2,;
		(cAliasSC5)->C5_DESC3,(cAliasSC5)->C5_DESC4,(cAliasSC5)->C5_MENNOTA})

	dbSelectArea(cAliasSC5)
	For nY := 1 to Len(aFisGetSC5)
		If !Empty(&(aFisGetSC5[ny][2]))
			If aFisGetSC5[ny][1] == "NF_SUFRAMA"
				MaFisAlt(aFisGetSC5[ny][1],Iif(&(aFisGetSC5[ny][2]) == "1",.T.,.F.),Len(aItemPed),.T.)		
			Else
				MaFisAlt(aFisGetSC5[ny][1],&(aFisGetSC5[ny][2]),Len(aItemPed),.T.)
			Endif	
		EndIf
	Next nY

	While !((cAliasSC6)->(Eof())) .And. xFilial("SC6")==(cAliasSC6)->C6_FILIAL .And.;
			(cAliasSC6)->C6_NUM == cPedido	

		cNfOri     := Nil
		cSeriOri   := Nil
		nRecnoSD1  := Nil
		nDesconto  := 0

		If !Empty((cAliasSC6)->C6_NFORI)
			dbSelectArea("SD1")
			dbSetOrder(1)
			dbSeek(xFilial("SC6")+(cAliasSC6)->C6_NFORI+(cAliasSC6)->C6_SERIORI+(cAliasSC6)->C6_CLI+(cAliasSC6)->C6_LOJA+;
				(cAliasSC6)->C6_PRODUTO+(cAliasSC6)->C6_ITEMORI)
			cNfOri     := (cAliasSC6)->C6_NFORI
			cSeriOri   := (cAliasSC6)->C6_SERIORI
			nRecnoSD1  := SD1->(RECNO())
		EndIf
		dbSelectArea(cAliasSC6)

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณCalcula o preco de lista                     ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nValMerc  := (cAliasSC6)->C6_VALOR
		nPrcLista := (cAliasSC6)->C6_PRUNIT
		If ( nPrcLista == 0 )
			nPrcLista := NoRound(nValMerc/(cAliasSC6)->C6_QTDVEN,TamSX3("C6_PRCVEN")[2])
		EndIf
		nAcresFin := A410Arred((cAliasSC6)->C6_PRCVEN*(cAliasSC5)->C5_ACRSFIN/100,"D2_PRCVEN")
		nValMerc  += A410Arred((cAliasSC6)->C6_QTDVEN*nAcresFin,"D2_TOTAL")		
		nDesconto := a410Arred(nPrcLista*(cAliasSC6)->C6_QTDVEN,"D2_DESCON")-nValMerc
		nDesconto := IIf(nDesconto==0,(cAliasSC6)->C6_VALDESC,nDesconto)
		nDesconto := Max(0,nDesconto)
		nTotValdesc += nDesconto
		nPrcLista += nAcresFin
		If cPaisLoc=="BRA"
			nValMerc  += nDesconto
		EndIf			
		
		MaFisAdd((cAliasSC6)->C6_PRODUTO	,;	// 1-Codigo do Produto ( Obrigatorio )
			(cAliasSC6)->C6_TES				,;	// 2-Codigo do TES ( Opcional )
			(cAliasSC6)->C6_QTDVEN			,;	// 3-Quantidade ( Obrigatorio )
			nPrcLista						,;	// 4-Preco Unitario ( Obrigatorio )
			nDesconto						,;	// 5-Valor do Desconto ( Opcional )
			cNfOri							,;	// 6-Numero da NF Original ( Devolucao/Benef )
			cSeriOri						,;	// 7-Serie da NF Original ( Devolucao/Benef )
			nRecnoSD1						,;	// 8-RecNo da NF Original no arq SD1/SD2
			0								,;	// 9-Valor do Frete do Item ( Opcional )
			0								,;	// 10-Valor da Despesa do item ( Opcional )
			0								,;	// 11-Valor do Seguro do item ( Opcional )
			0								,;	// 12-Valor do Frete Autonomo ( Opcional )
			nValMerc						,;	// 13-Valor da Mercadoria ( Obrigatorio )
			0								,;	// 14-Valor da Embalagem ( Opiconal )
			0								,;	// 15-RecNo do SB1
			0								)	// 16-RecNo do SF4
	
						

		aadd(aItemPed,	{	(cAliasSC6)->C6_ITEM	,;
			(cAliasSC6)->C6_PRODUTO					,;
			(cAliasSC6)->C6_DESCRI					,;
			(cAliasSC6)->C6_TES						,;
			(cAliasSC6)->C6_CF						,;
			(cAliasSC6)->C6_UM						,;
			(cAliasSC6)->C6_QTDVEN					,;
			(cAliasSC6)->C6_PRCVEN					,;
			(cAliasSC6)->C6_NOTA					,;
			(cAliasSC6)->C6_SERIE					,;
			(cAliasSC6)->C6_CLI						,;
			(cAliasSC6)->C6_LOJA					,;
			(cAliasSC6)->C6_VALOR					,;
			(cAliasSC6)->C6_ENTREG					,;
			(cAliasSC6)->C6_DESCONT					,;
			(cAliasSC6)->C6_LOCAL					,;
			(cAliasSC6)->C6_QTDEMP					,;
			(cAliasSC6)->C6_QTDLIB					,;
			(cAliasSC6)->C6_QTDENT					,;
			})							
			
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณForca os valores de impostos que foram informados no SC6.              ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		dbSelectArea(cAliasSC6)
		For nY := 1 to Len(aFisGet)
			If !Empty(&(aFisGet[ny][2]))
				MaFisAlt(aFisGet[ny][1],&(aFisGet[ny][2]),Len(aItemPed))
			EndIf
		Next nY

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณCalculo do ISS                               ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		SF4->(dbSetOrder(1))
		SF4->(MsSeek(xFilial("SF4")+(cAliasSC6)->C6_TES))
		If ( (cAliasSC5)->C5_INCISS == "N" .And. (cAliasSC5)->C5_TIPO == "N")
			If ( SF4->F4_ISS=="S" )
				nPrcLista := a410Arred(nPrcLista/(1-(MaAliqISS(Len(aItemPed))/100)),"D2_PRCVEN")
				nValMerc  := a410Arred(nValMerc/(1-(MaAliqISS(Len(aItemPed))/100)),"D2_PRCVEN")
				MaFisAlt("IT_PRCUNI",nPrcLista,Len(aItemPed))
				MaFisAlt("IT_VALMERC",nValMerc,Len(aItemPed))
			EndIf
		EndIf	
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณAltera peso para calcular frete              ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		SB1->(dbSetOrder(1))
		SB1->(MsSeek(xFilial("SB1")+(cAliasSC6)->C6_PRODUTO))			
		MaFisAlt("IT_PESO",(cAliasSC6)->C6_QTDVEN*SB1->B1_PESO,Len(aItemPed))
		MaFisAlt("IT_PRCUNI",nPrcLista,Len(aItemPed))
		MaFisAlt("IT_VALMERC",nValMerc,Len(aItemPed))
			
		If !lQuery
			dbSelectArea(cAliasSC6)
		EndIf

		(cAliasSC6)->(dbSkip())
	EndDo
	MaFisAlt("NF_FRETE"   ,nFrete)
	MaFisAlt("NF_SEGURO"  ,nSeguro)
	MaFisAlt("NF_AUTONOMO",nFretAut)
	MaFisAlt("NF_DESPESA" ,nDespesa)

	If nDescCab > 0
		MaFisAlt("NF_DESCONTO",Min(MaFisRet(,"NF_VALMERC")-0.01,nDescCab+MaFisRet(,"NF_DESCONTO")))
	EndIf
	If nPDesCab > 0
		MaFisAlt("NF_DESCONTO",A410Arred(MaFisRet(,"NF_VALMERC")*nPDesCab/100,"C6_VALOR")+MaFisRet(,"NF_DESCONTO"))
	EndIf         
	
    nVlrtotal	:= MaFisRet(,"NF_BASEDUP")
    nValIPI		:= MaFisRet(,"NF_VALIPI")
    nValSOL		:= MaFisRet(,"NF_VALSOL")
         
    nBaseIcm	:= MaFisRet(,"NF_BASEICM")	// "Base Icms"
	nValIcm		:= MaFisRet(,"NF_VALICM")	// "Valor Icms"
	nBaseIPI	:= MaFisRet(,"NF_BASEIPI")	// "Base Ipi" 
	nValIPI		:= MaFisRet(,"NF_VALIPI")	// "Valor Ipi"
	nBaseRet	:= MaFisRet(,"NF_BASESOL")	// "Base Retido" 
	nValRet		:= MaFisRet(,"NF_VALSOL")	// "Valor Retido"
	nVlrTot		:= MaFisRet(,"NF_TOTAL"	)	// "Valor Total"
	nBaseISS	:= MaFisRet(,"NF_BASEISS")	// "Base Iss" 
	vValISS		:= MaFisRet(,"NF_VALISS")	// "Valor Iss"

    
	MaFisEnd()


EndDo

aParcelas := Condicao(nVlrtotal, aCabPed[5],nValIPI,STOD(aCabPed[6]),nValSOL)

Return aParcelas


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMATR730A  บAutor  ณMicrosiga           บ Data ณ  08/21/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FisGetInit(aFisGet,aFisGetSC5)

Local cValid      := ""
Local cReferencia := ""
Local nPosIni     := 0
Local nLen        := 0

If aFisGet == Nil
	aFisGet	:= {}
	dbSelectArea("SX3")
	dbSetOrder(1)
	MsSeek("SC6")
	While !Eof().And.X3_ARQUIVO=="SC6"
		cValid := UPPER(X3_VALID+X3_VLDUSER)
		If 'MAFISGET("'$cValid
			nPosIni 	:= AT('MAFISGET("',cValid)+10
			nLen		:= AT('")',Substr(cValid,nPosIni,Len(cValid)-nPosIni))-1
			cReferencia := Substr(cValid,nPosIni,nLen)
			aAdd(aFisGet,{cReferencia,X3_CAMPO,MaFisOrdem(cReferencia)})
		EndIf
		If 'MAFISREF("'$cValid
			nPosIni		:= AT('MAFISREF("',cValid) + 10
			cReferencia	:=Substr(cValid,nPosIni,AT('","MT410",',cValid)-nPosIni)
			aAdd(aFisGet,{cReferencia,X3_CAMPO,MaFisOrdem(cReferencia)})
		EndIf
		dbSkip()
	EndDo
	aSort(aFisGet,,,{|x,y| x[3]<y[3]})
EndIf

If aFisGetSC5 == Nil
	aFisGetSC5	:= {}
	dbSelectArea("SX3")
	dbSetOrder(1)
	MsSeek("SC5")
	While !Eof().And.X3_ARQUIVO=="SC5"
		cValid := UPPER(X3_VALID+X3_VLDUSER)
		If 'MAFISGET("'$cValid
			nPosIni 	:= AT('MAFISGET("',cValid)+10
			nLen		:= AT('")',Substr(cValid,nPosIni,Len(cValid)-nPosIni))-1
			cReferencia := Substr(cValid,nPosIni,nLen)
			aAdd(aFisGetSC5,{cReferencia,X3_CAMPO,MaFisOrdem(cReferencia)})
		EndIf
		If 'MAFISREF("'$cValid
			nPosIni		:= AT('MAFISREF("',cValid) + 10
			cReferencia	:=Substr(cValid,nPosIni,AT('","MT410",',cValid)-nPosIni)
			aAdd(aFisGetSC5,{cReferencia,X3_CAMPO,MaFisOrdem(cReferencia)})
		EndIf
		dbSkip()
	EndDo
	aSort(aFisGetSC5,,,{|x,y| x[3]<y[3]})
EndIf
MaFisEnd()
Return(.T.)