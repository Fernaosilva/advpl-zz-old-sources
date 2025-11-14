#include "protheus.CH"
#include "FINA850.CH"
#include "TOTVS.CH"       
#INCLUDE 'FWBROWSE.CH'
                                                                                                                                         
//Posicoes do Array ASE2
#DEFINE _FORNECE  1
#DEFINE _LOJA     2
#DEFINE _VALOR    3
#DEFINE _MOEDA    4
#DEFINE _SALDO    5
#DEFINE _SALDO1   6           
#DEFINE _EMISSAO  7
#DEFINE _VENCTO   8
#DEFINE _PREFIXO  9
#DEFINE _NUM     10                        
#DEFINE _PARCELA 11 
#DEFINE _TIPO    12
#DEFINE _RECNO   13
#DEFINE _RETIVA  14
#DEFINE _RETIB   15
#DEFINE _NOME    16
#DEFINE _JUROS   17
#DEFINE _DESCONT 18
#DEFINE _NATUREZ 19
#DEFINE _ABATIM  20
#DEFINE _PAGAR   21
#DEFINE _MULTA   22
#DEFINE _RETIRIC 23 
#DEFINE _RETSUSS 24
#DEFINE _RETSLI  25
#DEFINE _RETIR   26 
#DEFINE _RETIRC  27 //Portugal
#DEFINE _RETISI  28
#DEFINE _RETRIE  29 //Angola
#DEFINE _RETIGV  30 //PERU
#DEFINE _CBU     31 //Controle de CBU - Argentina  
#DEFINE _NRCHQ   32 //EQUADOR

#DEFINE _ELEMEN  32 //indica o tamanho para o array ase2

//Posicoes do ListBox
#DEFINE H_OK		1
#DEFINE H_FORNECE	2
#DEFINE H_LOJA    	3
#DEFINE H_NOME    	4
#DEFINE H_NF      	5
#DEFINE H_NCC_PA  	6
#DEFINE H_TOTAL 	7   

//ARG
#DEFINE H_RETGAN	8
#DEFINE H_RETIB 	10
#DEFINE H_RETSUSS	11
#DEFINE H_RETSLI 	12
#DEFINE H_RETISI	13
#DEFINE H_CBU		14 
//URU
#DEFINE H_RETIRIC   8 //Mesma posicao que as Ganancias pq so eh utilizado no Uruguai.
#DEFINE H_RETIR    11 //Mesma posicao que as SUSS pq so eh utilizado no Uruguai.
// INI Portugal
#DEFINE H_RETIRC    8 //Mesma posicao que as Ganancias pq so eh utilizado EM portugal.
#DEFINE H_RETIVA	 9 //ARG Tambem
#DEFINE H_DESPESAS 10
//FIM PORTUGAL

//ANGOLA
#DEFINE H_RETRIE    8 //A confirmar - Posicao do imposto RIE de Angola
//Fim Angola
//PERU
#DEFINE H_RETIGV    8 //A confirmar - Posicao do imposto IGV DO PERU
//Fim PERU

#DEFINE H_TOTALVL 	15
#DEFINE H_PORDESC 	16 
#DEFINE H_TOTRET 	17 
#DEFINE H_DESCVL 	18 
#DEFINE H_EDITPA  	19 
#DEFINE H_VALORIG  	20 
#DEFINE H_NATUREZA 	21 
#DEFINE H_UNICOCHQ 	22 
#DEFINE H_MULTICHQ 	23 

#DEFINE H_TERC    	24

#DEFINE _PA_VLANT  01
#DEFINE _PA_MOEANT 02 
#DEFINE _PA_VLATU  03
#DEFINE _PA_MOEATU 04

Function F850SldOP(aSE2,aPagos,nLinha)
Local aSavArea	:= GetArea()
Local nSE2			:= 0
Local nUsado		:= 0 
Local nLenAcol		:= 0
Local nP			:= 0
Local nPorc			:= 0
Local nDig			:= 0
Local nVlrPg		:= 0
Local nValorTit		:= 0
Local nPosPorPg		:= Ascan(oGetDad1:aHeader,{|x| Alltrim(x[2])=="NPORVLRPG"})
Local nPosVlrPg		:= Ascan(oGetDad1:aHeader,{|x| Alltrim(X[2])=="EK_VALOR"})
Local nPosVlr3o		:= Ascan(oGetDad2:aHeader,{|x| Alltrim(X[2])=="E1_SALDO"})
Local nPosM3o		:= Ascan(oGetDad2:aHeader,{|x| Alltrim(x[2])=="E1_MOEDA"})
/*
Local nPosValor		:= Ascan(oGetDad0:aHeader,{|x| Alltrim(X[2])=="E2_VALOR"})
Local nPosSaldo		:= Ascan(oGetDad0:aHeader,{|x| Alltrim(X[2])=="E2_SALDO"})
Local nPosMulta		:= Ascan(oGetDad0:aHeader,{|x| Alltrim(x[2])=="E2_MULTA"})
Local nPosJuros		:= Ascan(oGetDad0:aHeader,{|x| Alltrim(x[2])=="E2_JUROS"})
Local nPosDesco		:= Ascan(oGetDad0:aHeader,{|x| Alltrim(x[2])=="E2_DESCONT"})
Local nPosPagar		:= Ascan(oGetDad0:aHeader,{|x| Alltrim(x[2])=="E2_PAGAR"})
Local nPosVl		:= Ascan(oGetDad0:aHeader,{|x| Alltrim(x[2])=="NVLMDINF"})
Local nPosMoeda		:= Ascan(oGetDad0:aHeader,{|x| Alltrim(x[2])=="E2_MOEDA"})
Local nPosForne		:= Ascan(oGetDad0:aHeader,{|x| Alltrim(x[2])=="E2_FORNECE"})
Local nPosLoja		:= Ascan(oGetDad0:aHeader,{|x| Alltrim(x[2])=="E2_LOJA"})
Local nPosTipo		:= Ascan(oGetDad0:aHeader,{|x| Alltrim(x[2])=="E2_TIPO"})
Local nPosPref		:= Ascan(oGetDad0:aHeader,{|x| Alltrim(x[2])=="E2_PREFIXO"})
Local nPosNum		:= Ascan(oGetDad0:aHeader,{|x| Alltrim(x[2])=="E2_NUM"})
Local nPosParc		:= Ascan(oGetDad0:aHeader,{|x| Alltrim(x[2])=="E2_PARCELA"})
Local nPosVenc		:= Ascan(oGetDad0:aHeader,{|x| Alltrim(x[2])=="E2_VENCTO"})
*/
Local nPosMPgto     := Ascan(oGetDad1:aHeader,{|x| Alltrim(x[2]) == "MOEDAPGTO"})

Local aColsSE2		:= {}
Local aColsPg		:= {}
Local aColsGd2  	:= {}
Local lRet			:= .T.
Local nValorPago	:=0
Local nValorPagar	:=0
Local nCfgElt		:= 0
Local nSaldoPgOP	:= 0    
Local nTotDocTerc   := 0

aColsSE2 := {}
	
nOlbxAtAnt := nLinha
aColsPg := Aclone(aSE2[nOlbxAtAnt][3,2])
nPorc := 0
nVlrPg := 0
If Empty(aColsPg)
	Aadd(aColsPg,Array(Len(oGetDad1:aHeader)+1))
	For nP := 1 To Len(oGetDad1:aHeader)
		If oGetDad1:aHeader[nP,2] == "NPORVLRPG"
			aColsPg[1,nP] := 0
		ElseIf oGetDad1:aHeader[nP,2] == "MOEDAPGTO"
			aColsPg[1,nP] := nMoedaCor
		ElseIf oGetDad1:aHeader[nP,2] == "FRECHQ"
			aColsPg[1,nP] := Space(20)
		Else
			aColsPg[1,nP] := Criavar(AllTrim(oGetDad1:aHeader[nP,2]))
		Endif
	Next
	aColsPg[1,Len(aColsPg[1])] := .F.
Else
	For nP := 1 To Len(aColsPg)
		nPorc += aColsPg[nP,nPosPorPg]
		aColsPg[nP,nPosVlrPg] := Round(xMoeda(aColsPg[nP,nPosVlrPg],aColsPg[nP,nPosMPgto],nMoedaCor,,,aTxMoedas[aColsPg[nP,nPosMPgto],2],aTxMoedas[nMoedaCor,2]),MsDecimais(nMoedaCor))
		aColsPg[nP,nPosMPgto] := nMoedaCor
		nVlrPg += aColsPg[nP,nPosVlrPg]
	Next
Endif
	If  cPaisloc != "ARG"
   		nTotDocProp := nVlrPg  
   Endif
/*_*/
aCols3os := Aclone(aSE2[nOlbxAtAnt][3,3])
aColsGD2 := aCols3os
nSaldoPgOP	:= 0
nTotDocTerc	:= 0
/*_*/
For nP := 1 To Len(aCols3os)
	nTotDocTerc += Round(xMoeda(aColsGD2[nP,nPosVlr3o],aColsGD2[nP,nPosM3o],nMoedaCor,,5,aTxMoedas[aColsGD2[nP,nPosM3o]][2],aTxMoedas[nMoedaCor][2]),MsDecimais(nMoedaCor))
Next
/*
ajusta as diferencas de centavos em documentos proprios */
 
nSaldoPgOP := aPagos[nLinha,H_TOTALVL] - (nTotDocTerc + Iif(cPaisloc != "ARG",nTotDocProp,nVlrPg) )
 
//oLbx:SetFocus()
RestArea(aSavArea)
//Return(lRet)
Return nSaldoPgOp


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³F850TITIMPºAutor  ³Microsiga           ºFecha ³ 27/02/2012  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera titulos no contas a pagar referentes aos impostos e   º±±
±±º          ³ retencoes.                                                 º±±
±±º          ³ Os titulos gerados tem o mesmo numero da ordem de pago,    º±±
±±º          ³ com as parcelas em sequencia crescente (1,2,3...)          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F850TitImp(aSE2,cOrdPago)
Local aTitulos	:= {}
Local cFornec	:= ""
Local cLojaImp	:= ""
Local cParcela	:= ""
Local nSE2		:= 0
Local nTit		:= 0
Local nValor1	:= 0
Local nValor2	:= 0

Default aSE2	:= {{}}
/*
Verifica os impostos e retencoes praticados
Estrutura do array de titulos: {valor,data de vencimento,moeda,tipo,historico} */
If cPaisLoc == "PER"
	For	nSE2 := 1 To Len(aSE2[1])
		/* cria um titulo por tipo de retencao */
		If !Empty(aSE2[1,nSe2,_RETIGV])		//IGV
			For nTit := 1 To Len(aSE2[1,nSe2,_RETIGV])
				nValor1 += aSE2[1,nSe2,_RETIGV,nTit,4]
			Next
		Endif
		If !Empty(aSE2[1,nSe2,_RETIR])		//IR
			For nTit := 1 To Len(aSE2[1,nSe2,_RETIR])
				nValor2 += aSE2[1,nSe2,_RETIR,nTit,4]
			Next
		Endif
	Next
	If nValor1 > 0
		Aadd(aTitulos,{nValor1,F850GeraVenc("","IG-"),1,"IG-",STR0196})
	Endif
	If nValor2 > 0
		Aadd(aTitulos,{nValor2,F850GeraVenc("","IR-"),1,"IR-",STR0203})
	Endif
Endif
/*
Grava os titulos referentes a impostos e retencoes */
If !Empty(aTitulos)
	cLojaImp := PadR("00",TamSX3("A2_LOJA")[1],"0")
	cParcela := PadR("0",TamSX3("E2_PARCELA")[1],"")
	/* 
	Verifica se o fornecedor padrao para impostos existe e em caso negativo, o insere no cadastro */
	cFornec := GetMV("MV_UNIAO",.T.,"FISCO")
	cFornec := Padr(cFornec,TamSX3("A2_COD")[1])
	If !SA2->(DbSeek(xFilial("SA2") + cFornec))
		Reclock("SA2",.T.)
		Replace A2_FILIAL	With xFilial("SA2")
		Replace A2_COD		With cFornec
		Replace A2_NOME		With OemToAnsi(STR0219)  	// "UNIAO"
		Replace A2_NREDUZ		With OemToAnsi(STR0219)  	// "UNIAO"
		Replace A2_LOJA		With cLojaImp
		Replace A2_MUN		With "."
		Replace A2_EST		With "."
		Replace A2_BAIRRO	With "."
		Replace A2_END		With "."
		Replace A2_TIPO		With "J"
		SA2->(MsUnLock())
		SA2->(DbCommit())
	Endif
	/*
	insere os titulos */
	For nTit := 1 To Len(aTitulos)
		cParcela := Soma1(cParcela)
		RecLock("SE2",.T.)
		SE2->E2_FILIAL 	:= xFilial("SE2")
		SE2->E2_NUM		:= cOrdPago
	 	SE2->E2_PARCELA := cParcela
		SE2->E2_EMISSAO	:= dDataBase
		SE2->E2_VENCTO 	:= aTitulos[nTit,2]
		SE2->E2_VENCORI	:= aTitulos[nTit,2]
		SE2->E2_VENCREA	:= DataValida(aTitulos[nTit,2])
		SE2->E2_VALOR	:= aTitulos[nTit,1]
		SE2->E2_SALDO	:= aTitulos[nTit,1]
		SE2->E2_NATUREZ	:= SA2->A2_NATUREZ
		SE2->E2_TIPO	:= aTitulos[nTit,4]
		SE2->E2_NOMFOR  := SA2->A2_NREDUZ
		SE2->E2_PREFIXO	:= "  "			//o prefixo sempre e deixado em branco, para facilitar na exclusao da OP (ver fina086)
		SE2->E2_FORNECE := SA2->A2_COD
		SE2->E2_LOJA	:= SA2->A2_LOJA
		SE2->E2_EMIS1	:= dDataBase
		SE2->E2_VLCRUZ 	:= aTitulos[nTit,1]
		SE2->E2_MOEDA	:= aTitulos[nTit,3]
		SE2->E2_HIST	:= aTitulos[nTit,5]
		SE2->E2_ORIGEM	:= "FINA085A"
		SE2->(MsUnLock())
		SE2->(DbCommit())
	Next
Endif
Return()
