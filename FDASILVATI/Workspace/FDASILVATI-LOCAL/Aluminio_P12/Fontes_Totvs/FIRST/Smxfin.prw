#INCLUDE "smxfin.ch"
#INCLUDE "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Descri‡…o ³ Funcoes Genericas  Financeiro                        	     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³                                							        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 										                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SumAbatFin³ Autor ³ Claudio Silva         ³ Data ³ 19/02/93 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Soma titulos de abatimento relacionado a um determinado titu³±±
±±³          ³lo a receber                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³SumAbatRec()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Numero,Parcela,Moeda,Saldo ou Valor,Data,Arq,Ext,baixa      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SumAbatFin( cNumero,cParcela,nMoeda,cCpo,dData,cArq,cPontArq, cBaixa)

Local aAlias	:= GetArea()
Local aAliasSE1:= SE1->(GetArea())
Local aAliasSE2:= SE2->(GetArea())

Local nTotAbat	:= 0
Local cCliLj	:= ""
Local cSeek		:= ""
Local lJaBaixad:= .F.

dData := IIF(dData==NIL,dDataBase,dData)
nMoeda:= IIF(nMoeda==NIL,1,nMoeda)
cBaixa:= Iif(cBaixa==NIL,"",cBaixa)

cCliLj := &(cArq+cPontArq+"_PESSOA")

//Altera alias para alias temporario	
cArqOld	:= cArq
//cArq		:= "__"+cArq

If Select(cArq) == 0
	ChkFile(cArqOld,.F.,cArq)
Else
	dbSelectArea(cArq)
Endif

dbSetOrder( 1 )
SMSeek( cSeek:= xFilial(cArqOld)+cNumero+cParcela )

While !Eof() .And. (cSeek==&(cArq+cPontArq+"_FILIAL")+&(cArq+cPontArq+"_NUM")+&(cArq+cPontArq+"_PARCELA"))

	If &(cArq+cPontArq+"_PESSOA") == cCliLj
		If &(cArq+cPontArq+"_TIPO") $ MVABATIM
			cCampo	:= IIF( cCpo == "V", (cArq+cPontArq+"_VALOR"), (cArq+cPontArq+"_SALDO"))
			nTotAbat += xMoeda(&cCampo,Val(&(cArq+cPontArq+"_MOEDA")), nMoeda,dData)

			//Se passado parametro BAIXA ou ESTORNA titulo abatimento
			If cBaixa == "BA"
				If RecLock(cArq,.F.)
					&(cArq+cPontArq+"_SALDO")  := 0
					&(cArq+cPontArq+"_STATUS") := If(&(cArq+cPontArq+"_SALDO") > 0," ","1")
					MsUnlock()
				EndIf

			ElseIf cBaixa == "ES"

				If &(cArq+cPontArq+"_SALDO") <> &(cArq+cPontArq+"_VALOR")
					If RecLock(cArq,.F.)
						&(cArq+cPontArq+"_SALDO")  := &(cArq+cPontArq+"_VALOR")
						&(cArq+cPontArq+"_STATUS") := If(&(cArq+cPontArq+"_SALDO") > 0," ","1")
						MsUnlock()
					EndIf
				Else
					//Seta o total abatimento para zero devido o abatimento ja ter sido estornado
					//trata-se de baixa parcial
					nTotAbat:= 0
				EndIf

			EndIf
		
		EndIf         
	Endif
	
	dbSkip()
Enddo

RestArea(aAliasSE2)
RestArea(aAliasSE1)
RestArea(aAlias)

Return (NoRound(nTotAbat))



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ CarTpTit  ³Autor  ³ Claudio Silva        ³ Data 12.11.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Define valor default das variaveis de tratamento financeiro ³±±
±±³          ³Devera ser definido como private no fonte principal.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CarTpTit()

MVNFENT  := "1" //NF Entrada
MVNFSAI	:= "2" //NF Saida
MVRECANT	:= "A" //RA
MVPAGANT	:= "B" //PA
MVABATIM	:= "C" //AB-
MVTAXA  	:= "0" //TX
MVCPCOM 	:= "9" //Comissao

If cPaisLoc != "BRA"
	MVCRNEG:= "5" //NCC
	MVCRPOS:= "6" //NDC
	MVCPPOS:= "7" //NCF
	MVCPNEG:= "8" //NDF
Else
	MVCRNEG:= "M" //NCC
	MVCRPOS:= "N" //NDC
	MVCPPOS:= "O" //NCF
	MVCPNEG:= "P" //NDF
EndIf

Return



/*/{Protheus.doc} VALABATI
Valida se o título pode ser baixado ou iniciar o processo de compensação

@param cTipo, character, tipo do título analisado
@param lCompens, boolean, Determina se o processo analisado é baixa (.F., padrão) ou compensação (.T.)
@return boolean, se a operação é válida

@author Bruno Akyo Kubagawa
@since 31/10/2013
@version 1.0
/*/
Function VALABATI(cTipo, lCompens)
Default lCompens := .F.

If lRet := cTipo == MVABATIM
	Help(2,"VALABAT",STR0001,STR0002,) //"Este titulo está agregado a outro título portando não poderá ser baixado ou estornado individualmente."###"Para baixar ou estornar este título, efetue o processo no título principal."
ElseIf !lCompens .And. (lRet := cTipo $ "ABMNOP")
	Help(2,"VALABAT",STR0003,STR0004,) //"Títulos de compensação não podem ser    baixados"#"Selecioen o título a compensar e utilize a opção                                Ações relacionadas > Compensação"
EndIf

Return lRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ValTpEsp  ³Autor  ³ Claudio Silva        ³ Data 30.12.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Valida tipos especiais                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ValTpEsp(cTipo, lSoValida)
Local lRestCall := !Empty(SmRestContent())
Local lRet:= .F.

Default lSoValida:= .F.

If cTipo $ MVRECANT+"/"+MVPAGANT+"/"+MVABATIM+"/"+MVTAXA+"/"+MVCRNEG+"/"+MVCPNEG+"/"+MVCRPOS+"/"+MVCPPOS+"/"+MVCPCOM

	If lRestCall .Or. !lSoValida
		Help(2,"VALTPESP","Este titulo tem tratamento especial, não podendo ser tratado por esta rotina.","Utilize a rotina correta para o processamento deste tipo de titulo.")
	EndIf

	lRet:= .T.

EndIf

Return lRet
