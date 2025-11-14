#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH" 
#INCLUDE "TMSR650.CH"
#INCLUDE "FWPRINTSETUP.CH"

#DEFINE DMPAPER_A4 9
#DEFINE IMP_PDF    6

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TMSR650
Realiza a impressão de faturas
@type function
@author Rafael Souza
@version 12
@since 01/09/2016
@return Nil Não há retorno
@obs Alterado por Guilherme Eduardo Bittencourt (guilherme.eduardo) em 30/05/2017 para
@obs adaptar a impressão de faturas quando o ERP integrado seja o Datasul
/*/
//-------------------------------------------------------------------------------------------------
User Function TMSR650()

	Local lAdjustToLegacy := .T.
	Local cTmsERP         := SuperGetMV("MV_TMSERP",,'0')
	
	Private nLin     := 0 //-- Variavel para controle de linha
	Private cPerg    := ""
	Private oPrint
	//-- Declaracao de variaveis para controle de formato de fonte
	Private oFont06  := TFont():New("Arial",06,06,,.F.,,,,.T.,.F.)
	Private oFont06N := TFont():New("Arial",06,06,,.T.,,,,.T.,.F.)
	Private oFont07  := TFont():New("Arial",07,07,,.F.,,,,.T.,.F.)
	Private oFont07N := TFont():New("Arial",07,07,,.T.,,,,.T.,.F.)
	Private oFont08  := TFont():New("Arial",08,08,,.F.,,,,.T.,.F.)
	Private oFont08N := TFont():New("Arial",08,08,,.T.,,,,.T.,.F.)
	Private oFont08I := TFont():New("Arial",08,08,,.F.,,,,.T.,.F.,.T.)
	Private oFont09  := TFont():New("Arial",09,09,,.F.,,,,.T.,.F.)
	Private oFont09N := TFont():New("Arial",09,09,,.T.,,,,.T.,.F.)
	Private oFont10  := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
	Private oFont10N := TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
	Private oFontD   := TFont():New("Arial",  ,07,,.F.)
	Private oFont11  := TFont():New("Arial",11,11,,.F.,,,,.T.,.F.)
	Private oFont11N := TFont():New("Arial",11,11,,.T.,,,,.T.,.F.)
	Private oFont12  := TFont():New("Arial",12,12,,.F.,,,,.T.,.F.)
	Private oFont12n := TFont():New("Arial",12,12,,.F.,,,,.T.,.F.)
	Private oFont14  := TFont():New("Arial",14,14,,.F.,,,,.T.,.F.)
	Private oFont14N := TFont():New("Arial",14,14,,.T.,,,,.T.,.F.)

	If cTmsERP == '0' //-- ERP Protheus
		cPerg := "TMSR650"
	ElseIf cTmsERP == '1' //-- ERP Datasul
		cPerg := "TMSR650A"
	EndIf

	If ! Pergunte(cPerg, .T.)
		Return
	EndIf

	RptStatus({|| MontaRel(@oPrint)})

	If ValType(oPrint) != 'O'
		MsgAlert(STR0001) //-- "Nao ha dados para imprimir com estes parametros."
	EndIf 

Return 

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MontaRel
Monta o layout do relatório
@type function
@protected
@author Rafael Souza
@version 12
@since 01/09/2016
@param [oPrint] , Objeto, Objeto oPrint (TMSPrinter)
@return Nil Não há retorno
@obs Alterado por Guilherme Eduardo Bittencourt (guilherme.eduardo) em 30/05/2017 para
@obs adaptar a impressão de faturas quando o ERP integrado seja o Datasul
/*/
//-------------------------------------------------------------------------------------------------
Static Function MontaRel(oPrint)

	Local cExtenso  := ""
	Local cAux      := ""
	Local cBanco    := ""
	Local nLinAux   := 0
	Local nVltotal  := 0
	Local nColAux   := 0
	Local nValICMS  := 0	
	Local lCont     := .T.
	Local cAliasFat := ""
	Local nValFat   := 0
	Local cNumFat   := ""
	Local dtEmiss   := Nil
	Local dtVenct   := Nil
	Local nDecres   := 0
	Local nAcresc   := 0
	Local nDescon   := 0
	Local cPortad   := ""
	Local cAgenci   := ""
	Local cCtaCor   := ""
	Local nValJur   := 0
	Local cNomCli   := ""
	Local cEndCli   := ""
	Local cCepCli   := ""
	Local cBaiCli   := ""
	Local cMunCli   := ""
	Local cEstCli   := ""
	Local cEndCob   := ""
	Local cBaiCob   := ""
	Local cCepCob   := ""
	Local cMunCob   := ""
	Local cEstCob   := ""
	Local cPessoa   := ""
	Local cCgcCli   := ""
	Local cInsCli   := ""
	Local cObs      := ""
	Local cTmsERP   := SuperGetMV("MV_TMSERP",,'0')
	Local cStartPath:= GetSrvProfString("Startpath","")
	Local cLogoTp	  := cStartPath + "logofat" + cEmpAnt + ".BMP" //Insira o caminho do Logo da empresa logada, na variavel cLogoTp.
		
	If	IsSrvUnix() .And. GetRemoteType() == 1
		cLogoTp := StrTran(cLogoTp,"/","\")
	Endif 

	If  !File(cLogoTp)
		cLogoTp    := cStartPath + "logofat.bmp"
	EndIf	
	
	If cTmsERP == '0' //-- ERP Protheus
		cAliasFat := "TRBSE1"
	ElseIf cTmsERP == '1' //-- ERP Datasul
		cAliasFat := "TRBDRT"
	EndIf

	//-- Monta Query da Fatura
	MntQryFat(cAliasFat)

	//-- Cria o Objeto oPrint
	cFilePrint      := "FAT" + cEmpAnt + "_" + cFilAnt + "_" + Dtos(MSDate()) + "_" + StrTran(Time(), ":", "")
	lAdjustToLegacy := .T.

	oPrint:= TMSPrinter():New(cFilePrint)
	oPrint:SetPortrait()
	oPrint:SetPaperSize(DMPAPER_A4)
	oPrint:Setup()

	While (cAliasFat)->(! Eof())

		lCont   := .T.
		nValFat := 0
		cNumFat := ""
		dtEmiss := Nil
		dtVenct := Nil
		nDecres := 0
		nAcresc := 0
		nDescon := 0
		cPortad := ""
		cAgenci := ""
		cCtaCor := ""
		nValJur := 0
		cNomCli := ""
		cEndCli := ""
		cCepCli := ""
		cBaiCli := ""
		cMunCli := ""
		cEstCli := ""
		cEndCob := ""
		cBaiCob := ""
		cCepCob := ""
		cMunCob := ""
		cEstCob := ""
		cPessoa := ""
		cCgcCli := ""
		cInsCli := ""
		cObs    := ""

		//-- [1] Verificações
		If cTmsERP == '0' //-- ERP Protheus

			If (cAliasFat)->E1_SALDO  = 0   .And.; //-- Saldo zerado
			   (cAliasFat)->E1_STATUS = "B" .And.; //-- Baixado
			   (cAliasFat)->E1_SITFAT = "3"        //-- Cancelado
			   lCont := .F.
			EndIf

		ElseIf cTmsERP == '1' //-- ERP Datasul

			If (cAliasFat)->DRT_STATUS = "3" .Or.; //-- Fatura parcialmente baixada
			   (cAliasFat)->DRT_STATUS = "4" .Or.; //-- Fatura totalmente baixada
			   (cAliasFat)->DRT_STATUS = "5" .Or.; //-- Fatura cancelada
			   (cAliasFat)->DRT_STATUS = "6"       //-- Fatura protestada
			   lCont := .F.
			EndIf
		EndIf

		If lCont

			//-- [2] Informações da fatura
			If cTmsERP == '0' //-- ERP Protheus

				nValFat := (cAliasFat)->E1_VALOR
				cNumFat := (cAliasFat)->E1_NUM
				dtEmiss := (cAliasFat)->E1_EMISSAO
				dtVenct := (cAliasFat)->E1_VENCREA
				nDecres := (cAliasFat)->E1_DECRESC
				nAcresc := (cAliasFat)->E1_ACRESC
				nDescon := (cAliasFat)->(E1_DECRESC + E1TOTABAT)
				cPortad := (cAliasFat)->E1_PORTADO
				cAgenci := ""
				cCtaCor := ""
				nValJur := (cAliasFat)->E1_JUROS
				cNomCli := (cAliasFat)->A1_NOME
				cEndCli := (cAliasFat)->A1_END
				cCepCli := (cAliasFat)->A1_CEP
				cBaiCli := (cAliasFat)->A1_BAIRRO
				cMunCli := (cAliasFat)->A1_MUN
				cEstCli := (cAliasFat)->A1_EST
				cEndCob := (cAliasFat)->A1_ENDCOB
				cBaiCob := (cAliasFat)->A1_BAIRROC
				cCepCob := (cAliasFat)->A1_CEPC
				cMunCob := (cAliasFat)->A1_MUNC
				cEstCob := (cAliasFat)->A1_ESTC
				cPessoa := (cAliasFat)->A1_PESSOA
				cCgcCli := (cAliasFat)->A1_CGC
				cInsCli := (cAliasFat)->A1_INSCR
				cObs    := AllTrim(MV_PAR10)

			ElseIf cTmsERP == '1' //-- ERP Datasul

				nValFat := (cAliasFat)->DRT_VALOR
				cNumFat := (cAliasFat)->DRT_NUM
				dtEmiss := (cAliasFat)->DRT_DTEMIS
				dtVenct := (cAliasFat)->DRT_DTVENC
				nDecres := (cAliasFat)->DRT_DECRES
				nAcresc := (cAliasFat)->DRT_ACRESC
				nDescon := (cAliasFat)->DRT_DECRES //-- O Datasul devolve apenas o valor de desconto por pagamento antecipado
				cPortad := (cAliasFat)->DRT_BANCO
				cAgenci := (cAliasFat)->DRT_AGENC
				cCtaCor := (cAliasFat)->DRT_CTACOR
				nValJur := 0 //-- O Datasul devolve apenas o valor de juros por dia de atraso
				cNomCli := (cAliasFat)->A1_NOME
				cEndCli := (cAliasFat)->A1_END
				cCepCli := (cAliasFat)->A1_CEP
				cBaiCli := (cAliasFat)->A1_BAIRRO
				cMunCli := (cAliasFat)->A1_MUN
				cEstCli := (cAliasFat)->A1_EST
				cEndCob := (cAliasFat)->A1_ENDCOB
				cBaiCob := (cAliasFat)->A1_BAIRROC
				cCepCob := (cAliasFat)->A1_CEPC
				cMunCob := (cAliasFat)->A1_MUNC
				cEstCob := (cAliasFat)->A1_ESTC
				cPessoa := (cAliasFat)->A1_PESSOA
				cCgcCli := (cAliasFat)->A1_CGC
				cInsCli := (cAliasFat)->A1_INSCR
				cObs    := AllTrim(MV_PAR09)

			EndIf

			oPrint:StartPage()
			nLin:= 0005
			oPrint:Box( nLin+0005, 0010, nLin+1430, 2050 )
			oPrint:Box( nLin+0005, 0010, nLin+0160, 2050 )
			oPrint:Box( nLin+0005, 0420, nLin+0160, 2050 )
			
			oPrint:SayBitmap ( nLin+0025, 0015, cLogoTp , 400 , 128,,.T. )
			oPrint:Say( nLin+0023, 0433, AllTrim(SM0->M0_NOMECOM) + " - " + Transform(AllTrim(SM0->M0_CGC),"@R 99.999.999/9999-99" ) + " - I.E.:" + AllTrim(SM0->M0_INSC)   ,oFont11N)
			oPrint:Say( nLin+0062, 0433, AllTrim(SM0->M0_ENDENT), oFont08)
			oPrint:Say( nLin+0062, 1400, " - " + AllTrim(SM0->M0_BAIRENT), oFont08)	
			oPrint:Say( nLin+0086, 0433, AllTrim(SM0->M0_CIDENT), oFont08)
			oPrint:Say( nLin+0086, 1400, " - " + AllTrim(SM0->M0_ESTENT) + STR0002 + AllTrim(SM0->M0_CEPENT), oFont08) //-- CEP
			
			oPrint:Say( nLin+0110, 0433, STR0003  ,oFont08) //-- "TELEFONE: "
			oPrint:Say( nLin+0110, 0600, Transform(AllTrim(SM0->M0_TEL),"@R (99) 999999999") ,oFont08)	
		
			oPrint:Box( nLin+0380, 0050, nLin+0220, 1750 ) //Quadro principal
			oPrint:Box( nLin+0380, 0050, nLin+0250, 1467 ) //Primeira divisão
			oPrint:Box( nLin+0380, 0050, nLin+0280, 1750 ) //Segunda divisão	
			oPrint:Box( nLin+0380, 0050, nLin+0220, 0618 ) //Quadro auxiliar
			oPrint:Box( nLin+0380, 0050, nLin+0250, 0335 ) //Quadro valor
			oPrint:Box( nLin+0380, 0335, nLin+0250, 0618 ) //Quadro número
			oPrint:Box( nLin+0380, 0618, nLin+0250, 0901 ) //Quadro Valor
			oPrint:Box( nLin+0380, 0901, nLin+0250, 1184 ) //Quadro N da ordem
			oPrint:Box( nLin+0380, 1184, nLin+0250, 1467 ) //Quadro emissao
			oPrint:Box( nLin+0380, 1467, nLin+0220, 1750 ) //Quadro vencimento
			oPrint:Box( nLin+0500, 1750, nLin+0220, 2040 ) //Quadro selo
			
			
			oPrint:Say( nLin+0220, 0300, STR0004, oFont08N) //"FATURA"
			oPrint:Say( nLin+0220, 0970, STR0005, oFont08N) //"DUPLICATA"
			oPrint:Say( nLin+0249, 0120, STR0006, oFont08N) //"VALOR"
			oPrint:Say( nLin+0249, 0405, STR0007, oFont08N) //"NUMERO"
			oPrint:Say( nLin+0249, 0688, STR0006, oFont08N) //"VALOR"
			oPrint:Say( nLin+0249, 0971, STR0008, oFont08N) //"Nº Ordem"
			oPrint:Say( nLin+0249, 1254, STR0009, oFont08N) //"EMISSAO"	
			oPrint:Say( nLin+0238, 1534, STR0010, oFont08N) //"VENCIMENTO"
			
			oPrint:Say( nLin+0220, 1755, STR0011, oFont06N) //--"PARA USO DA "
			oPrint:Say( nLin+0240, 1755, STR0012, oFont06N) //--"INSTITUIÇÃO FINANCEIRA"
																		
			oPrint:Say( nLin+0300, 0120, Transform(nValFat,"@E 999,999,999.99 "), oFont08)//VALOR
			oPrint:Say( nLin+0300, 0405, cNumFat, oFont08)//NUMERO
			oPrint:Say( nLin+0300, 0688, Transform(nValFat,"@E 999,999,999.99 "), oFont08)//VALOR
			oPrint:Say( nLin+0300, 0971, cNumFat, oFont08)//NUMERO
			oPrint:Say( nLin+0300, 1254, DTOC(StoD(dtEmiss)), oFont08)//EMISSAO
			oPrint:Say( nLin+0300, 1534, Transform(STOD(dtVenct),"@D"), oFont08)//DATA DE VENCIMENTO
			
			oPrint:Say( nLin+0410, 0335, STR0013, oFont06) //--"DESCONTO DE : "	
			oPrint:Say( nLin+0410, 1000, STR0014, oFont06) //--"VALOR LIQUIDO : "
			oPrint:Say( nLin+0435, 0335, STR0015, oFont06) //--"BANCO : "
			oPrint:Say( nLin+0435, 1000, STR0016, oFont06) //--"JUROS : "
			
			If cTmsERP == '1' //-- ERP Datasul
				oPrint:Say( nLin+0460, 0335, STR0056, oFont06) //--"AGENCIA : "
				oPrint:Say( nLin+0485, 0335, STR0057, oFont06) //--"CTA CORREN : "
			EndIf
			
			If cTmsERP == '0' //-- ERP Protheus
				nVltotal := nValFat - nDescon
			Else //-- ERP Datasul				
				nVltotal := nValFat 
				If nDescon > 0 
					nValFat := nValFat + nDescon
				ElseIf nAcresc > 0 
					nValFat := nValFat - nAcresc
				EndIf
			EndIf
			
			If !Empty(cPortad)
				cBanco := AllTrim(cPortad) + " / " + Posicione("SA6",1, xFilial("SA6")+cPortad , "A6_NOME")
			Else
				cBanco := ""
			EndIf					
		
			
			oPrint:Say( nLin+0410, 0480, Transform(nDescon,"@E 999,999,999.99 "), oFont06N) //DESCONTO
			oPrint:Say( nLin+0410, 1200, Transform(nVltotal,"@E 999,999,999.99 "), oFont06N) //VALOR LIQUIDO
			oPrint:Say( nLin+0435, 0480, cBanco, oFont06N) //BANCO
			oPrint:Say( nLin+0435, 1200, Transform(nValJur,"@E 999,999,999.99 "), oFont06N) //JUROS
			
			If cTmsERP == '1' //-- ERP Datasul
				oPrint:Say( nLin+0460, 0480, cAgenci, oFont06N) //AGENCIA
				oPrint:Say( nLin+0485, 0480, cCtaCor, oFont06N) //CTA CORREN
			EndIf

			oPrint:Box( nLin+1040, 0335, nLin+0520, 2040 )//Quadro pagador
			
			oPrint:Say( nLin+0525, 0345, STR0017         , oFont08)
			oPrint:Say( nLin+0525, 0490, cNomCli         , oFont08N) //SACADO
			oPrint:Say( nLin+0525, 1120, STR0018         , oFont08)
			oPrint:Say( nLin+0525, 1290, Alltrim(cEndCli), oFont08N) //ENDERECO
			oPrint:Say( nLin+0525, 1750, STR0019         , oFont08)
			oPrint:Say( nLin+0525, 1900, AllTrim(cCepCli), oFont08N) //CEP
			oPrint:Say( nLin+0570, 0345, STR0020         , oFont08)
			oPrint:Say( nLin+0570, 0490, AllTrim(cBaiCli), oFont08N) //BAIRRO
			oPrint:Say( nLin+0570, 1120, STR0021         , oFont08)	
			oPrint:Say( nLin+0570, 1290, AllTrim(cMunCli), oFont08N) //MUNICIPIO
			oPrint:Say( nLin+0570, 1750, STR0022         , oFont08)
			oPrint:Say( nLin+0570, 1900, AllTrim(cEstCli), oFont08N) //SIGLA DO ESTADO
			oPrint:Say( nLin+0615, 0345, STR0023         , oFont08)
			oPrint:Say( nLin+0615, 0490, Alltrim(cEndCob), oFont08N) //PRACA PGTO
			oPrint:Say( nLin+0615, 1120, STR0024         , oFont08)
			oPrint:Say( nLin+0615, 1290, AllTrim(cBaiCob), oFont08N) //BAIR. COB	
			oPrint:Say( nLin+0615, 1750, STR0025         , oFont08)
			oPrint:Say( nLin+0615, 1900, Alltrim(cCepCob), oFont08N) //CEP COB
			oPrint:Say( nLin+0660, 0345, STR0026         , oFont08)	
			oPrint:Say( nLin+0660, 0490, AllTrim(cMunCob), oFont08N) //MUN COB
			oPrint:Say( nLin+0660, 1120, STR0027         , oFont08)
			oPrint:Say( nLin+0660, 1290, AllTrim(cEstCob), oFont08N) //UF COB	
			
			If cPessoa == "F"
				oPrint:Say( nLin+0705, 0345, STR0028, oFont08)	
				oPrint:Say( nLin+0705, 0490, Transform(AllTrim(cCgcCli),"@R 999.999.999-99" ), oFont08N) //CPF CLIENTE
			Else
				oPrint:Say( nLin+0705, 0345, STR0029, oFont08)
				oPrint:Say( nLin+0705, 0490, Transform(AllTrim(cCgcCli),"@R 99.999.999/9999-99" ), oFont08N) //CNPJ CLIENTE
			EndIf
			oPrint:Say( nLin+0705, 1120, STR0030, oFont08)
			oPrint:Say( nLin+0705, 1290, Alltrim(cInsCli), oFont08N) //INSCRICAO ESTADUAL
		
			oPrint:Box( nLin+1040, 0670, nLin+0820, 2040 ) //Quadro VALOR POR EXTENSO
			oPrint:Box( nLin+1040, 0335, nLin+0820, 0670 ) //Quadro TEXTO VALOR POR EXTENSO
			
			oPrint:Say( nLin+0885, 0370, STR0031	,oFont08N) //-- VALOR POR
			oPrint:Say( nLin+0940, 0370, STR0032	,oFont08N) //-- EXTENSO
			
			cExtenso  := Extenso(nVltotal)
			If Len(cExtenso) <= 80
				oPrint:Say( nLin+0875, 700, cExtenso	,oFont08N)//Valor por Extenso
			Else //Quebra o texto em outra linha
				cAux := cExtenso
				nLinAux := nLin+0875
				While Len(cAux) > 0
					cAux := SubStr(cExtenso, 80)
					cExtenso := SubStr(cExtenso,1,79)
					oPrint:Say( nLinAux , 700, cExtenso	,oFont08N)//Valor por Extenso
					cExtenso := cAux
					nLinAux += 50
				EndDo
			EndIf

			oPrint:Box( nLin+1200, 0219, nLin+0520, 220 )//linha de assinatura vertical
			oPrint:Say( nLin+0640, 0225, "A", oFont08N)
			oPrint:Say( nLin+0675, 0225, "S", oFont08N)
			oPrint:Say( nLin+0710, 0225, "S", oFont08N)
			oPrint:Say( nLin+0745, 0225, "I", oFont08N)
			oPrint:Say( nLin+0780, 0225, "N", oFont08N)
			oPrint:Say( nLin+0815, 0225, "A", oFont08N)
			oPrint:Say( nLin+0850, 0225, "T", oFont08N)
			oPrint:Say( nLin+0885, 0225, "U", oFont08N)
			oPrint:Say( nLin+0920, 0225, "R", oFont08N)
			oPrint:Say( nLin+0955, 0225, "A", oFont08N)
		
			oPrint:Say( nLin+1050, 0335, STR0033, oFont08)
			oPrint:Say( nLin+1085, 0335, STR0034 + AllTrim(SM0->M0_NOMECOM) + STR0035, oFont08) //-- " OU A SUA ORDEM NA PRAÇA E VENCIMENTO INDICADOS." 
			
			oPrint:Say( nLin+1185, 0335, STR0036, oFont08)  //--EM
			oPrint:Say( nLin+1185, 0400, STR0037, oFont14N) //--"___/___/___"
			oPrint:Say( nLin+1243, 0435, STR0038, oFont06)  //--"DATA DO ACEITE"
			
			oPrint:Box( nLin+1228, 0901,  nLin+1230, 1550) //linha de assinatura horizontal
			oPrint:Say( nLin+1240, 1150, STR0039, oFont06) //--"ASSINATURA DO SACADO"

			oPrint:Say( nLin+01310, 0150, STR0040, oFont08N) //--"OBS.: "
			oPrint:Say( nLin+01310, 0230, cObs, oFont08)
			
			oPrint:Say( nLin+1450, 0005, Replicate("-", 360), oFont06)
			//Imprimi o quadro de detalhes
			
			oPrint:Box( nLin+1480, 0010, nLin+1550, 0214 )// 1 DT. Emissao
			oPrint:Box( nLin+1480, 0214, nLin+1550, 0418 )// 1 ORI/DES
			oPrint:Box( nLin+1480, 0418, nLin+1550, 0622 )// 1 DOCUMENTO
			oPrint:Box( nLin+1480, 0622, nLin+1550, 0826 )// 1 ICMS
			oPrint:Box( nLin+1480, 0826, nLin+1550, 1030 )// 1 VALOR
			
			oPrint:Box( nLin+1480, 1030, nLin+1550, 1234 )// 2 DT. Emissao
			oPrint:Box( nLin+1480, 1234, nLin+1550, 1438 )// 2 ORI/DES
			oPrint:Box( nLin+1480, 1438, nLin+1550, 1642 )// 2 DOCUMENTO
			oPrint:Box( nLin+1480, 1642, nLin+1550, 1846 )// 2 ICMS
			oPrint:Box( nLin+1480, 1846, nLin+1550, 2050 )// 2 VALOR
		
			oPrint:Say( nLin+01503, 0025, STR0009	,oFont08N) //--"EMISSÃO"
			oPrint:Say( nLin+01503, 0229, STR0041	,oFont08N) //--"FIL.ORI"
			oPrint:Say( nLin+01503, 0433, STR0042	,oFont08N) //--"DOCUMENTO"	
			oPrint:Say( nLin+01503, 0637, STR0043	,oFont08N) //--"IMPOSTO"
			oPrint:Say( nLin+01503, 0841, STR0006	,oFont08N) //--"VALOR"
		
			oPrint:Say( nLin+01503, 1045, STR0009	,oFont08N)//--"EMISSÃO"
			oPrint:Say( nLin+01503, 1249, STR0041	,oFont08N)//--"FIL.ORI"
			oPrint:Say( nLin+01503, 1453, STR0042  ,oFont08N)//--"DOCUMENTO"
			oPrint:Say( nLin+01503, 1657, STR0043	,oFont08N)//--"IMPOSTO"
			oPrint:Say( nLin+01503, 1861, STR0006	,oFont08N)//--"VALOR"
			
			PesqDoc(cAliasFat) //Query dos documentos no detalhe da fatura
			
			nLinAux := 1560
			nColAux := 0107
			While TRBDT6->(!Eof())
				
				oPrint:Say( nLinAux, nColAux, Transform(STOD(TRBDT6->DT6_DATEMI),"@D")	,oFont08N,,,,2) //DT. EMISSAO
				nColAux += 204
				oPrint:Say( nLinAux, nColAux, AllTrim(TRBDT6->DT6_FILORI),oFont08N,,,,2) //FIL. ORI
				nColAux += 204
				oPrint:Say( nLinAux, nColAux, AllTrim(TRBDT6->DT6_DOC)	,oFont08N,,,,2) // DOCUMENTO
				nColAux += 204
				oPrint:Say( nLinAux, nColAux, Transform(TRBDT6->DT6_VALIMP,"@E 999,999,999.99 ")	,oFont08N,,,,2) //IMPOSTO
				nColAux += 204
				oPrint:Say( nLinAux, nColAux, Transform(TRBDT6->DT6_VALTOT,"@E 999,999,999.99 ")	,oFont08N,,,,2) //VALOR 
				nValICMS += TRBDT6->DT6_VALIMP
				//Muda a pagina e imprimi novamente o cabeçalho deste bloco
				If nLinAux >= 3240 .And. nColAux == 1948
					oPrint:EndPage()
					oPrint:StartPage()
					//Imprimi o cabeçalho novamente
					nLinAux := 20
					oPrint:Box( nLinAux, 0010, nLinAux+0070, 0214 )// 1 DT. Emissao
					oPrint:Box( nLinAux, 0214, nLinAux+0070, 0418 )// 1 FIL. ORI
					oPrint:Box( nLinAux, 0418, nLinAux+0070, 0622 )// 1 DOCUMENTO
					oPrint:Box( nLinAux, 0622, nLinAux+0070, 0826 )// 1 ICMS
					oPrint:Box( nLinAux, 0826, nLinAux+0070, 1030 )// 1 VALOR
					
					oPrint:Box( nLinAux, 1030, nLinAux+0070, 1234 )// 2 DT. Emissao
					oPrint:Box( nLinAux, 1234, nLinAux+0070, 1438 )// 2 FIL. ORI
					oPrint:Box( nLinAux, 1438, nLinAux+0070, 1642 )// 2 DOCUMENTO
					oPrint:Box( nLinAux, 1642, nLinAux+0070, 1846 )// 2 ICMS
					oPrint:Box( nLinAux, 1846, nLinAux+0070, 2050 )// 2 VALOR
					
					nLinAux += 23
					
					oPrint:Say( nLinAux, 0025, STR0009	,oFont08N)//--"EMISSÃO"
					oPrint:Say( nLinAux, 0229, STR0041	,oFont08N)//--"FIL.ORI"
					oPrint:Say( nLinAux, 0433, STR0042	,oFont08N)//--"DOCUMENTO"
					oPrint:Say( nLinAux, 0637, STR0043	,oFont08N)//--"IMPOSTO"
					oPrint:Say( nLinAux, 0841, STR0006	,oFont08N)//--"VALOR"
				
					oPrint:Say( nLinAux, 1045, STR0009	,oFont08N)
					oPrint:Say( nLinAux, 1249, STR0041	,oFont08N)
					oPrint:Say( nLinAux, 1453, STR0042	,oFont08N)
					oPrint:Say( nLinAux, 1657, STR0043	,oFont08N)
					oPrint:Say( nLinAux, 1861, STR0006	,oFont08N)
					
					nLinAux += 57
				EndIf
				If nColAux == 1948
					nColAux := 0107
					nLinAux += 40
				Else
					nColAux := 1132
				EndIf
		
				TRBDT6->(dbSkip())
			EndDo
			nLinAux += 50
			//Verifica o espaço que sobrou na folha para o rodapé
			//se não tiver espaço inicia uma nova folha
			If nLinAux > 2660
				oPrint:EndPage()
				oPrint:StartPage()
				nLinAux := 20
			EndIf
			
			//RODAPE DA FATURA
			oPrint:Box( nLinAux, 0010, nLinAux+0650, 2050 ) 	    //BLOCO PRINCIPAL DO RODAPE
			oPrint:Box( nLinAux+0100, 0010, nLinAux+0150, 2050 ) //BLOCO DIVISOR DO RODAPE 
			oPrint:Box( nLinAux+0160, 1360, nLinAux+0640, 2040 ) //BLOCO CARIMBO
			oPrint:Say( nLinAux+0163, 1650, STR0044	,oFont08) //--"CARIMBO"
			
			nLinAux += 5
			oPrint:Say( nLinAux, 0015, STR0045	,oFont08)
			oPrint:Say( nLinAux, 0225, Transform(nValFat,"@E 999,999,999.99 ")	,oFont08N) //VALOR BRUTO
			
			oPrint:Say( nLinAux, 0455, STR0046	,oFont08)
			oPrint:Say( nLinAux, 0665, Transform(nDescon,"@E 999,999,999.99 ")			,oFont08N) //DESCONTO
			
			oPrint:Say( nLinAux, 0895, STR0047	,oFont08)
			oPrint:Say( nLinAux, 1105, Transform(nAcresc,"@E 999,999,999.99 ")	,oFont08N) //ACRESCIMO
			
			oPrint:Say( nLinAux, 1335, STR0016	,oFont08)
			oPrint:Say( nLinAux, 1545, Transform(nValJur,"@E 999,999,999.99 ")	,oFont08N) //JUROS	
			
			nLinAux += 45
			
			oPrint:Say( nLinAux, 0015, STR0004	,oFont08)
			oPrint:Say( nLinAux, 0225, AllTrim(cNumFat)		,oFont08N) //FATURA
		
			oPrint:Say( nLinAux, 0455, STR0010	,oFont08)
			oPrint:Say( nLinAux, 0665, Transform(STOD(dtVenct),"@D") 	,oFont08N) //VENCIMENTO
			
			oPrint:Say( nLinAux, 0895, STR0043	,oFont08)
			oPrint:Say( nLinAux, 1105, Transform(nValICMS,"@E 999,999,999.99 ")	,oFont08N) //IMPOSTO
			
			oPrint:Say( nLinAux, 1335, STR0048	,oFont08)
			oPrint:Say( nLinAux, 1545, Transform(nVltotal,"@E 999,999,999.99 ")		,oFont08N) //LIQUIDO		
			nLinAux += 55
			oPrint:Say( nLinAux, 0017, Replicate("-", 360)    ,oFont06) //pontilhado para corte
			nLinAux += 13
			oPrint:Say( nLinAux, 1454, STR0049    ,oFont06)//--"Corte na linha Pontilhada" 
			nLinAux += 55
			oPrint:Say( nLinAux, 320, STR0050  	,oFont12) //--"PROTOCOLO DE ENTREGA DE FATURA"
			nLinAux += 42
			oPrint:Say( nLinAux, 320, AllTrim(SM0->M0_NOMECOM)	,oFont12)
			nLinAux += 160
			
			oPrint:Say( nLinAux, 0020, STR0051	,oFont08N) //--CLIENTE
			oPrint:Say( nLinAux, 0170, AllTrim(cNomCli)	,oFont08)
			nLinAux += 40
			oPrint:Say( nLinAux, 0020, STR0018	,oFont08N) //--ENDERECO
			oPrint:Say( nLinAux, 0170, AllTrim(cEndCob)	,oFont08)	
			nLinAux += 40
			oPrint:Say( nLinAux, 0020, STR0004	,oFont08N) //--Fatura: 
			oPrint:Say( nLinAux, 0170, AllTrim(cNumFat)	,oFont08)
			oPrint:Say( nLinAux, 0380, STR0009	,oFont08N) //-- Emissao
			oPrint:Say( nLinAux, 0510, Transform(STOD(dtEmiss),"@D")	,oFont08)
			oPrint:Say( nLinAux, 0710, STR0055	,oFont08N)//-- Vencimento
			oPrint:Say( nLinAux, 0825, Transform(STOD(dtVenct),"@D")	,oFont08)
			nLinAux += 145	
			oPrint:Say( nLinAux, 0020, STR0053	,oFont08N) //--"DATA RECEB.: ___/___/___"
			oPrint:Say( nLinAux, 0540, STR0054	,oFont08N)//--"RECEBIDO POR: ________________________"

			oPrint:EndPage()
			nVltotal := 0
			nValICMS := 0		

			//-- Atualiza o status da fatura
			AtzStaFat(cAliasFat)

		EndIf

		(cAliasFat)->(DbSkip())
	EndDo

	oPrint:Preview()

	(cAliasFat)->(DbCloseArea())

Return Nil

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MntQryFat
Monta query para extração de dados da tabela de fatura
@type function
@protected
@author Rafael Souza
@version 12
@since 01/09/2016
@param [cAliasFat] , Caracter, Alias que terá os dados da(s) fatura(s)
@return Nil Não há retorno
@obs Alterado por Guilherme Eduardo Bittencourt (guilherme.eduardo) em 30/05/2017 para
@obs adaptar a impressão de faturas quando o ERP integrado seja o Datasul
/*/
//-------------------------------------------------------------------------------------------------
Static Function MntQryFat(cAliasFat)

	Local cQuery  := ""
	Local cTmsERP := SuperGetMV("MV_TMSERP",,'0')

	Default cAliasFat := ""

	If cTmsERP == '0' //-- ERP Protheus

		cQuery	:= " SELECT E1_NUM   , E1_PREFIXO, E1_TIPO   , E1_EMISSAO, E1_VENCREA, E1_VALOR, " + CRLF
		cQuery  += "        E1_ACRESC, E1_DECRESC, E1_JUROS  , E1_VALLIQ , E1_PORTADO,E1_SALDO , " + CRLF
		cQuery  += "        E1_STATUS, E1_SITFAT , (SELECT SUM(ABT.E1_VALOR) "                     + CRLF
		cQuery  += "                                  FROM " + RetSqlName("SE1") + " ABT "         + CRLF
		cQuery  += "                                  WHERE D_E_L_E_T_     = ' ' "                 + CRLF
		cQuery  += "	                                AND ABT.E1_FILIAL  = SE1.E1_FILIAL "       + CRLF
		cQuery  += "                                    AND ABT.E1_NUM     = SE1.E1_NUM "          + CRLF
		cQuery  += "                                    AND ABT.E1_PREFIXO = SE1.E1_PREFIXO "      + CRLF
		cQuery  += "                                    AND ABT.E1_TIPO    = 'AB-') E1TOTABAT  , " + CRLF
		cQuery	+= "        A1_NOME  , A1_END    , A1_BAIRRO , A1_CEP    , A1_MUN    , A1_EST  , " + CRLF
		cQuery	+= "        A1_ENDCOB, A1_CEPC   , A1_BAIRROC, A1_MUNC   , A1_ESTC   , A1_CGC  , " + CRLF
		cQuery 	+= "        A1_INSCR , A1_PESSOA "                                                 + CRLF

		cQuery	+= "   FROM " + RetSqlName("SE1") + " SE1 " + CRLF

		cQuery	+= "  INNER JOIN " + RetSqlName("SA1") + " SA1 "             + CRLF
		cQuery	+= "          ON SA1.A1_FILIAL  = '" + xFilial("SA1") + "' " + CRLF
		cQuery	+= "         AND SA1.A1_COD     = SE1.E1_CLIENTE "           + CRLF
		cQuery	+= "         AND SA1.A1_LOJA    = SE1.E1_LOJA "              + CRLF
		cQuery	+= "         AND SA1.D_E_L_E_T_ = ' ' "                      + CRLF

		cQuery	+= "  WHERE SE1.E1_FILIAL  = '" + xFilial("SE1") +"' "                                     + CRLF
		cQuery	+= "    AND SE1.E1_PREFIXO = '" + MV_PAR01 +"'"                                            + CRLF
		cQuery	+= "    AND SE1.E1_TIPO    = 'FT ' "                                                       + CRLF
		cQuery	+= "    AND SE1.E1_NUM     BETWEEN '" + MV_PAR02       + "' AND '" + MV_PAR03       + "' " + CRLF
		cQuery	+= "    AND SA1.A1_COD     BETWEEN '" + MV_PAR04       + "' AND '" + MV_PAR06       + "' " + CRLF
		cQuery	+= "    AND SA1.A1_LOJA    BETWEEN '" + MV_PAR05       + "' AND '" + MV_PAR07       + "' " + CRLF
		cQuery	+= "    AND SE1.E1_EMISSAO BETWEEN '" + Dtos(MV_PAR08) + "' AND '" + Dtos(MV_PAR09) + "' " + CRLF
		cQuery	+= "    AND SE1.D_E_L_E_T_ = ' ' "                                                         + CRLF

	ElseIf cTmsERP == '1' //-- ERP Datasul

		cQuery	:= " SELECT DRT.DRT_NUM   , DRT.DRT_DTEMIS, DRT.DRT_DTVENC, DRT.DRT_VALOR , DRT.DRT_STATUS, DRT.DRT_VALJUR, " + CRLF
		cQuery  += "        DRT.DRT_VALDES, DRT.DRT_BANCO , DRT.DRT_AGENC , DRT.DRT_CTACOR, DRT.DRT_ACRESC, DRT.DRT_DECRES, " + CRLF
		cQuery	+= "        SA1.A1_NOME   , SA1.A1_END    , SA1.A1_BAIRRO , SA1.A1_CEP    , SA1.A1_MUN ,  "   + CRLF
		cQuery	+= "        SA1.A1_EST    , SA1.A1_ENDCOB , SA1.A1_CEPC   , SA1.A1_BAIRROC, SA1.A1_MUNC,  "   + CRLF
		cQuery 	+= "        SA1.A1_ESTC   , SA1.A1_CGC    , SA1.A1_INSCR  , SA1.A1_PESSOA "                   + CRLF

		cQuery	+= "   FROM " + RetSqlName("DRT") + " DRT " + CRLF

		cQuery	+= "  INNER JOIN " + RetSqlName("SA1") + " SA1 "             + CRLF
		cQuery	+= "          ON SA1.A1_FILIAL  = '" + xFilial("SA1") + "' " + CRLF
		cQuery	+= "         AND SA1.A1_COD     = DRT.DRT_CLIFAT "           + CRLF
		cQuery	+= "         AND SA1.A1_LOJA    = DRT.DRT_LOJFAT "           + CRLF
		cQuery	+= "         AND SA1.D_E_L_E_T_ = ' ' "                      + CRLF

		cQuery	+= "  WHERE DRT.DRT_FILIAL = '" + xFilial("DRT") +"' "                                     + CRLF
		cQuery	+= "    AND DRT.DRT_NUM    BETWEEN '" + MV_PAR01       + "' AND '" + MV_PAR02       + "' " + CRLF
		cQuery	+= "    AND DRT.DRT_CLIFAT BETWEEN '" + MV_PAR03       + "' AND '" + MV_PAR05       + "' " + CRLF
		cQuery	+= "    AND DRT.DRT_LOJFAT BETWEEN '" + MV_PAR04       + "' AND '" + MV_PAR06       + "' " + CRLF
		cQuery	+= "    AND DRT.DRT_DTEMIS BETWEEN '" + Dtos(MV_PAR07) + "' AND '" + Dtos(MV_PAR08) + "' " + CRLF
		cQuery	+= "    AND DRT.D_E_L_E_T_ = ' ' "                                                         + CRLF

	EndIf

	cQuery := ChangeQuery(cQuery)

	If Select(cAliasFat) > 0
		(cAliasFat)->(dbCloseArea())
	EndIf

	DbUseArea(.T., 'TOPCONN', TCGENQRY(,, cQuery), cAliasFat, .T., .T.)

Return Nil

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PesqDoc
Query com os documentos referentes a fatura
@type function
@protected
@author Rafael Souza
@version 12
@since 01/09/2016
@param [cAliasFat] , Caracter, Alias que está posicionado na fatura
@return Nil Não há retorno
@obs Alterado por Guilherme Eduardo Bittencourt (guilherme.eduardo) em 30/05/2017 para
@obs adaptar a impressão de faturas quando o ERP integrado seja o Datasul
/*/
//-------------------------------------------------------------------------------------------------
Static Function PesqDoc(cAliasFat)
	
	Local cQuery      := ""
	Local cQryFrom    := ""
	Local cPrefix     := ""
	Local cNum        := ""
	Local cTipo       := ""
	Local cTmsERP     := SuperGetMV("MV_TMSERP",,'0')
	Local cAliasQry   := GetNextAlias()
	Local cIn         := ""

	If cTmsERP == '0' //-- ERP Protheus

		cPrefix := (cAliasFat)->E1_PREFIXO
		cNum    := (cAliasFat)->E1_NUM
		cTipo   := (cAliasFat)->E1_TIPO

	ElseIf cTmsERP == '1' //-- ERP Datasul

		cPrefix := Space(TamSX3("E1_PREFIXO")[2])
		cNum    := (cAliasFat)->DRT_NUM
		cTipo   := Space(TamSX3("E1_TIPO")[2])

	EndIf

	// Adicionada condição para buscar somente os documentos do tipo 2 e 5 na existencia de documentos de apoio da fatura.
	cQuery   := " SELECT DT6_DOCTMS "                            + CRLF
	cQryFrom := " FROM " + RetSqlName("DT6")                     + CRLF
	cQryFrom += " WHERE D_E_L_E_T_ = ' ' "                       + CRLF
	cQryFrom += "    AND DT6_FILIAL = '" + xFilial("DT6") + "' " + CRLF
	cQryFrom += "    AND DT6_PREFIX = '" + cPrefix + "' "        + CRLF
	cQryFrom += "    AND DT6_NUM    = '" + cNum    + "' "        + CRLF
	cQryFrom += "    AND DT6_TIPO   = '" + cTipo   + "' "        + CRLF
    cQuery   += cQryFrom
	cQuery   += "    AND DT6_DOCTMS IN ('1','2','5','6','7','8','9','A','D','E','F','G','J','K','L','M','P')        "        + CRLF
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAliasQry, .F., .T.)

	While (cAliasQry)->(!Eof())

		cIn += "'"+ (cAliasQry)->DT6_DOCTMS +"'"

		(cAliasQry)->(dbSkip())	
	
		// Adiciona a ','
		If (cAliasQry)->(!Eof())
			cIn += ","
		EndIf
	EndDo
	(cAliasQry)->(dbCloseArea())


	cQuery := " SELECT DT6_DATEMI, "                           + CRLF
	cQuery += "        DT6_FILORI, "                           + CRLF
	cQuery += "        DT6_FILDES, "                           + CRLF
	cQuery += " CASE WHEN DT6_NFELET = '' THEN DT6_DOC WHEN "  + CRLF        
	cQuery += " DT6_NFELET <> '' THEN DT6_NFELET END DT6_DOC," + CRLF
	cQuery += "        DT6_VALIMP, "                           + CRLF
	cQuery += "        DT6_VALTOT, "                           + CRLF
	cQuery += "        DT6_DOCTMS, "                           + CRLF
	cQuery += "        DT6_SERIE   "                           + CRLF
	cQuery += cQryFrom

	If !Empty(cIn)
		cQuery   += "    AND DT6_DOCTMS IN ("+ cIn +")   "     + CRLF
	EndIf

	cQuery := ChangeQuery(cQuery)
	
	If Select("TRBDT6") > 0
		TRBDT6->(dbCloseArea())
	EndIf

	DbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "TRBDT6", .T., .T.)

Return Nil

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} AtzStaFat
Atualiza o status da fatura
@type function
@protected
@author Guilherme Eduardo Bittencourt (guilherme.eduardo)
@version 12
@since 30/05/2017
@param [cAliasFat], Caracter, Alias que está posicionado na fatura
@return Nil Não há retorno
/*/
//-------------------------------------------------------------------------------------------------
Static Function AtzStaFat(cAliasFat)
	
	Local aArea   := {}
	Local lRet    := .F.
	Local cTmsERP := SuperGetMV("MV_TMSERP",,'0')

	If cTmsERP == '0' //-- ERP Protheus
		
		aArea := SE1->(GetArea())

		SE1->(DbSetOrder(1)) //-- Prefixo + No.Titulo + Parcela + Tipo
		If SE1->(MsSeek(xFilial("SE1") + (cAliasFat)->E1_PREFIXO + (cAliasFat)->E1_NUM))
			RecLock("SE1", .F.)
			SE1->E1_SITFAT := StrZero(2, Len(SE1->E1_SITFAT)) //-- 2 - Fatura impressa
			SE1->(MsUnLock())
		EndIf

		RestArea(aArea)

	ElseIf cTmsERP == '1' //-- ERP Datasul

		aArea := DRT->(GetArea())

		DRT->(DbSetOrder(1))
		If DRT->(MsSeek(xFilial("DRT") + (cAliasFat)->DRT_NUM))
			RecLock("DRT", .F.)
			DRT->DRT_STATUS := "7" //-- 7 - Fatura impressa
			DRT->(MsUnLock())
		EndIf

		RestArea(aArea)

	EndIf

Return lRet