#include "rwmake.ch"


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ALUFIN20 ³ Autor ³ Microsiga             ³ Data ³ 05.10.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Bordero de Pagamento.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ FinR710(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cristiane   ³06122005³      ³linhas 252 Alterei o indice de 2 para 3   ³±±
±±³            ³        ³      ³e coloquei parcela                        ³±±
±±³            ³        ³      ³                                          ³±±
±±³Marcos      ³24012006³      ³Data de Pagamento na autorizacao do debito³±±
±±³            ³        ³      ³                                          ³±±
±±³Cristiane   ³10052006³      ³Incluir o historico do titulo             ³±±
±±³            ³        ³      ³                                          ³±±
±±³Cristiane   ³16052006³      ³Acertei os campos de procura do indice SZ1³±±
±±³            ³        ³      ³                                          ³±±
±±³Cristiane   ³27112006³      ³Tratar o titulo do abatimento, apos a rele³±±
±±³            ³        ³      ³ase o sistema nao gerou mais o SEA do AB- ³±±
±±³Cristiane   ³29062007³      ³Imprimir o CNPJ para DOC                  ³±±
±±³Cristiane   ³17082007³      ³Alterei o Lay-out de todos os modelos     ³±±
±±³Afonso      ³12082008³      ³Tratamento acrescimos e decrescimos antes ³±±
±±³            ³        ³      ³da baixa do titulo.			              ³±±
±±³Marion      ³21/08/08³      ³Tratamento titulos outras moedas          ³±±
±±³Alberto     ³17/11/08³      ³Se o titulo possui estorno da baixa,      ³±±
±±³            ³        ³      ³emprime mensagem no historico.            ³±±
±±³Luiz Cesar  ³22/05/09³      ³Correcao historico e tamanho da nf        ³±±
±±³Luiz Cesar  ³25/05/09³      ³Compatibilizar Lay-out TED                ³±±
±±³Alberto     ³08/03/10³      ³Reativacao do programa no aluminio com    ³±±
±±³            ³        ³      ³base no programa CRW710 utilizado no      ³±±
±±³            ³        ³      ³plastico.Essa alteracao foi necessaria    ³±±
±±³            ³        ³      ³pois os titulos em outra moeda do EIC     ³±±
±±³            ³        ³      ³tem que respeitar o valor em reais e a    ³±±
±±³            ³        ³      ³taxa da moeda no momento da inclusao.     ³±±
±±³Fabricio    ³29/09/11³      ³Incluir total registros. Chamado 228802   ³±±
±±³Felipe (MRC)³13/02/12³233773³Inclusao do codigo do fornecedor          ³±±
±±³Michele Silv³09/03/12³239685³Inclusao do vencimento original na        ³±±
±±³            ³        ³      ³impressao dos borderos de modelo: 03/31/99³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³13/11/12³254908³ Inclusao do campos E2_VENCORI para os mo-³±±
±±³            ³        ³      ³delos utilizados (03/31 e 99) e o campo   ³±±
±±³            ³        ³      ³E2_HIST para todas as situacoes           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Claudio(MRC)³17/04/13³267847³Retirado campo vencimento				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Claudio(MRC)³18/04/13³267847³Alterado Ordem dos Campos Venc Rea / Ori  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³18/06/13³269971³ Imprime o conteudo do M0_FILIAL		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Adriano Guedes³18/02/14³288889³ Ajuste impressao local assinatura	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³06/05/16³346263³ PROJETO INTEGRACAO FINNET				  ³±±
±±³            ³        ³      ³ Sempre vai imprimir o bordero que esta na³±±
±±³            ³        ³      ³ tela do usuario						  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Amanda Silva³03/05/17³362685³ Correção linhas bordero				  ³±±
±±³            ³        ³      ³ campos como aprovação liberação N1 E N2  ³±±
±±³            ³        ³saem no com as informações uma em cima da outra  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
- Alterado em 09/02/00 Adriano Marion (Paiom)
Convertido para RDMAKE para imprimir o nome de quem liberou (ZD_USULIB).
- Alterado em 15/03/00 Luis Ignacio
Imprimir agencia+digito+conta+digito dos campos customizados
/*/

User Function ALUFIN20()

SetPrvt("CDESC1,CDESC2,CDESC3,LIMITE,TAMANHO,CSTRING")
SetPrvt("TITULO,ARETURN,NOMEPROG,ALINHA,NLASTKEY,_CPERG")
SetPrvt("WNREL,NTOTVALOR,LCHEQUE,LBAIXA,CNUMCONTA,LNEW")
SetPrvt("LABATIMENTO,NABAT,CBTXT,CBCONT,LI,M_PAG,_cBancoFor,_cAgeFor,_cCtaFor,_cNomeFor,_cCodFor")
SetPrvt("CFILIAL,NTIPO,NCONTADOR,CNUMBOR,CMODELO,CLOJA")
SetPrvt("CCRWUSULIB1,_cUsuLib2,CCRWUSUSOL,CCRWUSUFIN,NCOLUNATOTAL,CEXTENSO,CTEXTO")
SetPrvt("CCABECALHO,LRET,cRodaTxt,_cTipoSEA")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis 										     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cDesc1  := "Este programa tem a função de emitir os borderos de pagamen-"
cDesc2  := "tos."
cDesc3  :=""
limite  := 132
Tamanho :="G"
cString :="SEA"
cRodaTxt:= Space(10)

titulo := "Emissão de Borderos de Pagamentos"
aReturn := { "Zebrado", 1,"Administracao",1, 2, 1, "",1 }
nomeprog:="ALUFIN20"
aLinha  := { }
nLastKey := 0
Private _cPerg    :="ALUFIN20"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas 						    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AjustaSx1(_cPerg)
pergunte(_cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vari veis utilizadas para parametros						³
//³ mv_par01				// Do Bordero						³
//³ mv_par02				// At‚ o Bordero					³
//³ mv_par03				// Data para d‚bito					³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia a data para debito com a data base do sistema	    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX1")
If dbSeek (_cPerg+"03")  // Busca a pergunta para mv_par03
	Reclock("SX1",.F.)
	Replace X1_CNT01 With "'"+dtoc(dDataBase)+"'"
	MsUnlock()
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT 					     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := "ALUFIN20"            //Nome Default do relatorio em Disco
wnrel := SetPrint(cString,wnrel,_cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

//Felipe - 06/05/16 - Chamado 346263 - Sempre vai imprimir o bordero que esta na tela
If ALLTRIM(FUNNAME()) == "ALUFIN50"
	MV_PAR01 := SEATMP->NUMBOR
	MV_PAR02 := SEATMP->NUMBOR
EndIf

RptStatus({|lEnd| Fa710Imp()},titulo)


Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ fa710Imp ³ Autor ³ Wagner Xavier 	    ³ Data ³ 05.10.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Bordero de Pagamento.									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ fa710imp 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	    ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.		  		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ Motivo da Alteracao				  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cristiane   ³06122005³      ³linhas 38 Alterei o indice de 2 para 3 e  ³±±
±±³            ³06122005³      ³coloquei E2_parcela 					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FA710Imp()

tamanho           :="G"
nTotValor := 0
_nTotReg := 0 // Fabricio 29/09/11
lCheque           := .f.
lBaixa            := .f.
cNumConta := CriaVar("EA_NUMCON")
lNew                      := .F.
lAbatimento := .F.
nAbat             := 0
dPgto := CTOD("")

_lEstorno:=.f.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vari veis utilizadas para Impress„o do Cabe‡alho e Rodap‚    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cbtxt 	:= SPACE(10)
cbcont	:= 0
li := 80
m_pag 	:= 1

dbSelectArea("SEA")
dbSetOrder( 1 )
dbSeek(xFILIAL() + mv_par01,.T.)

nTipo := aReturn[4]
nContador := 0

lNew := .T.

While !Eof() .And. xFILIAL("SEA") == EA_FILIAL .And. EA_NUMBOR <= mv_par02

	cNumBor := SEA->EA_NUMBOR
	//Felipe - 13/11/12 - Divergencia por NF nao estava gravando o campo ZD_TIPO
	_cTipoSEA := Iif(Alltrim(SEA->EA_TIPO)=="NF",Space(3),SEA->EA_TIPO)

	IF Empty(EA_NUMBOR)
		dbSkip()
		Loop
	End

	IF SEA->EA_CART != "P"
		dbSkip()
		Loop
	End

	lCheque := .f.
	lBaixa  := .f.
	cModelo := SEA->EA_MODELO
	dbSelectArea("SE2")
	cLoja := Iif (Empty(SEA->EA_LOJA) , "" , SEA->EA_LOJA)
	dbsetOrder(1)
	dbSeek(xFILIAL()+SEA->EA_PREFIXO+SEA->EA_NUM+SEA->EA_PARCELA+SEA->EA_TIPO+SEA->EA_FORNECE+cLoja+SEA->EA_NUMBOR)
	dbSelectArea( "SE5" )
	dbSetOrder(2)
	dbSeek(xFILIAL()+"VL"+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+DtoS(SE2->E2_BAIXA)+SE2->E2_FORNECE)

	While !Eof() .and. ;
		E5_FILIAL	== xFILIAL("SE5")  .and. ;
		E5_TIPODOC	== "VL"            .and. ;
		E5_PREFIXO	== SE2->E2_PREFIXO .and. ;
		E5_NUMERO	== SE2->E2_NUM 	 .and. ;
		E5_PARCELA	== SE2->E2_PARCELA .and. ;
		E5_TIPO		== SE2->E2_TIPO	 .and. ;
		E5_DATA		== SE2->E2_BAIXA	 .and. ;
		E5_CLIFOR	== SE2->E2_FORNECE .and. ;
		E5_LOJA		== cLoja


		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ S¢ considera baixas que nao possuem estorno   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If SubStr(E5_DOCUMEN,1,6) == cNumBor
			lBaixa := .t.
			Exit
		End

		dbSkip()
	End

	//Alberto - 17/11/08 - Verifica se o titulo teve algum estorno na baixa*
	_aAreaSE5 := SE5->(GetArea())  //michele
	_lEstorno:=.f.
	dbSelectArea( "SE5" )
	dbSetOrder(7)//Prefixo+Numero+Parcela+Tipo+Fornecedor+Loja
	dbSeek(xFILIAL()+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+SE2->E2_FORNECE+SE2->E2_LOJA)

	While !Eof() .and. ;
		E5_FILIAL	== xFILIAL("SE5")  .and. ;
		E5_PREFIXO	== SE2->E2_PREFIXO .and. ;
		E5_NUMERO	== SE2->E2_NUM 	 .and. ;
		E5_PARCELA	== SE2->E2_PARCELA .and. ;
		E5_TIPO		== SE2->E2_TIPO	 .and. ;
		E5_CLIFOR	== SE2->E2_FORNECE .and. ;
		E5_LOJA		== cLoja


		If E5_TIPODOC == "ES" .OR. E5_SITUACA ='C'
			_lEstorno:= .t.
			Exit
		End

		dbSkip()
	End
	SE5->(RestArea(_aAreaSE5))  //MICHELE

	If !lBaixa
		If (dbSeek(xFILIAL()+"BA"+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+DtoS(SE2->E2_BAIXA)+SE2->E2_FORNECE))
			While !Eof() .and. ;
				E5_FILIAL	== xFILIAL("SE5")  .and. ;
				E5_TIPODOC	== "BA"            .and. ;
				E5_PREFIXO	== SE2->E2_PREFIXO .and. ;
				E5_NUMERO	== SE2->E2_NUM 	   .and. ;
				E5_PARCELA	== SE2->E2_PARCELA .and. ;
				E5_TIPO		== SE2->E2_TIPO	   .and. ;
				E5_DATA		== SE2->E2_BAIXA   .and. ;
				E5_CLIFOR	== SE2->E2_FORNECE .and. ;
				E5_LOJA		== SE2->E2_LOJA

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ S¢ considera baixas que nao possuem estorno   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				If SubStr(E5_DOCUMEN,1,6) == cNumBor
					lBaixa := .t.
					Exit
				Endif
				dbSkip()
			End
		End
	End

	dbSelectArea("SEF")
	DbSetOrder(3)
	If (dbSeek(xFILIAL()+SE5->E5_PREFIXO+SE5->E5_DOCUMEN+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_CONTA+SE5->E5_SEQ))
		lCheque := .t.
	End

	_cBancoFor := " "
	_cAgeFor   := " "
	_cCtaFor   := " "
	_cNomeFor  := " "
	_cCodFor   := " "

	dbSelectArea("SA2")
	dbSeek( xFILIAL()+SE2->E2_FORNECE+SE2->E2_LOJA )
	_cBancoFor := SA2->A2_BANCO
	_cAgeFor   := SA2->A2_AGENCIA
	_cCtaFor   := SA2->A2_NUMCON
	_cNomeFor  := SA2->A2_NOME
	_cCodFor   := SA2->A2_COD

	dbSelectArea("SEA")

	IF li > 55 .Or. lNew
		fr710Cabec()
		m_pag := m_pag + 1
		lNew := .F.
	End

	lAbatimento := SubStr(SEA->EA_TIPO,3,1) == "-"
	If lAbatimento
		nAbat 	:= SE2->E2_SALDO
	EndIf

	If !lAbatimento
		li := li + 1
		_nTotReg++ // Fabricio 29/09/11

		@li, 1 PSAY substr(SEA->EA_PREFIXO,1,3)
		@li, 4 PSAY SEA->EA_NUM
		@li,15 PSAY substr(SEA->EA_PARCELA,1)
		@li,17 PSAY substr(SEA->EA_TIPO,1,3)

		DbSelectArea("SZD")
		DbSetOrder(3) // Cristiane 06/12/05 mudei do indice 2 para 3 e incluir os campos no dbseek.
		If DbSeek(xFilial("SZD")+SEA->EA_NUM+SEA->EA_PREFIXO+SEA->EA_PARCELA+_cTipoSEA+SEA->EA_FORNECE+SEA->EA_LOJA)
			cCRWUsulib  := IF(EMPTY(Alltrim(SZD->ZD_USULIB))," ",Alltrim(SZD->ZD_USULIB))
			_cUsuLib2   := IF(EMPTY(alltrim(SZD->ZD_USULIBF))," ",alltrim(SZD->ZD_USULIBF))
			cCRWUsusol  := IF(EMPTY(alltrim(SZD->ZD_SOLICIT))," ",alltrim(SZD->ZD_SOLICIT))
		Else
			cCRWUsulib  := "Sem diverg."
			_cUsuLib2   := "Sem diverg."
			cCRWUsusol  := " "
		Endif
	EndIf

	//Guarda o numero da conta
	cNumConta := SEA->EA_NUMCON

	If SEA->EA_MODELO $ "CH/02"
		dbSelectArea("SEA")

		@li,21 PSAY substr(SA2->A2_CGC,1,14)   //MICHELE - 11/07/2011
		If ! lAbatimento
			If lCheque
				//@li,37 PSAY SubStr(SEF->EF_BENEF,1, 33)  //li,21  // AMANDA SILVA CHAMADO 362685  03/05/2017
				@li,37 PSAY SubStr(SEF->EF_BENEF,1, 24)  //li,21
			Elseif lBaixa
				//@li,37 PSAY SubStr(SEF->EF_BENEF,1, 33)  //li,21  // AMANDA SILVA CHAMADO 362685  03/05/2017
				@li,37 PSAY SubStr(SE5->E5_BENEF,1, 24)  //li,21
			Else
			//	@li,37 PSAY SubStr(SA2->A2_NOME,1, 33)   //li,21 // AMANDA SILVA CHAMADO 362685  03/05/2017
				@li,37 PSAY SubStr(SA2->A2_NOME,1, 24)   //li,21
			End
		EndIf

		dbSelectArea("SA6")
		If lBaixa
			dbSeek(xFILIAL("SA6")+SE5->E5_BANCO)
		Else
			dbSeek(xFILIAL("SA6")+SE2->E2_PORTADO)
		End
		dbSelectArea("SEA")
		If ! lAbatimento
			@li,78 PSAY SA6->A6_NREDUZ   //@li,62
			@li,94 PSAY SE2->E2_VENCREA  //li,78
			dPgto := SE2->E2_VENCREA
			If lCheque
				@li,105 PSAY "CH. " + SEF->EF_NUM         //li,89
			End
		EndIf
		If lBaixa
			If ! lAbatimento

				//Alterado por Marion em 21/08/08
				If SE2->E2_MOEDA = 1
					@li,125 PSAY SE5->E5_VALOR - SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA) picture "@E 9999,999,999.99"    //li,109
				Else
					@li,125 PSAY (SE5->E5_VALOR - SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)) * SE2->E2_TXMOEDA  picture "@E 9999,999,999.99"  //li,109
				Endif

				@li,142 PSAY cCRWUsusol   //@li,126
				//@li,153 PSAY cCRWUsulib	  //@li,137 AMANDA SILVA CHAMADO 362685 03/05/2017
				@li,159 PSAY cCRWUsulib	  //@li,137
				@li,169 PSAY _cUsuLib2    //@li,153

			EndIf

			//Alterado por Marion em 21/08/08
			If SE2->E2_MOEDA = 1
				nTotValor := nTotValor + SE5->E5_VALOR
			Else
				nTotValor := nTotValor + Round(SE5->E5_VALOR * SE2->E2_TXMOEDA,2)
			Endif
			nColunaTotal := 109
		Else
			If ! lAbatimento

				//Alterado por Marion em 21/08/08
				If SE2->E2_MOEDA = 1
					@li,125 PSAY SE2->E2_SALDO - SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)+SE2->E2_SDACRES-SE2->E2_SDDECRE Picture "@E 9999,999,999.99"  //Afonso 12/08/08   //li,109
					nTotValor := nTotValor + SE2->E2_SALDO-SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)+SE2->E2_SDACRES-SE2->E2_SDDECRE //Afonso 12/08/08
				Else
					@li,125 PSAY (SE2->E2_SALDO - SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)+SE2->E2_SDACRES-SE2->E2_SDDECRE) * SE2->E2_TXMOEDA Picture "@E 9999,999,999.99"  //Afonso 12/08/08		//li,109
					nTotValor := nTotValor + Round((SE2->E2_SALDO-SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)+SE2->E2_SDACRES-SE2->E2_SDDECRE) * SE2->E2_TXMOEDA,2) //Afonso 12/08/08
				Endif

				@li,142 PSAY cCRWUsusol   //li,126
				//@li,153 PSAY cCRWUsulib	  //@li,137 AMANDA SILVA CHAMADO 362685 03/05/2017
				@li,159 PSAY cCRWUsulib   //li,137
				@li,169 PSAY _cUsuLib2    //li,153

			ENDIF
			nColunaTotal := 109
		End

		//Alberto - 17/11/08
		If _lEstorno
			If Empty(SUBSTR(SE2->E2_HIST,1,50))
				@li,183 PSAY "pagamento devolvido"   //li,167
			Else
				@li,183 PSAY SUBSTR(SE2->E2_HIST,1,50)//li,167
				li:=li+1
				@li,183 PSAY "pagamento devolvido"//li,167
			Endif
		Endif

	Elseif SEA->EA_MODELO $ "CT/30"

		@li,21 PSAY substr(SA2->A2_CGC,1,14)  //MICHELE - 11/07/11

		If !lAbatimento
		//	@li,37 PSAY SubStr(SA2->A2_NOME,1, 33)  //li,21   AMANDA SILVA CHAMADO 362685  03/05/2017
			@li,37 PSAY SubStr(SA2->A2_NOME,1, 24)  //li,21
			@li,78 PSAY SE2->E2_VENCREA             //li,62
			dPgto := SE2->E2_VENCREA
			If lCheque
				@li,87 PSAY SEF->EF_NUM            //li,71
			End
		EndIf

		If lBaixa
			If ! lAbatimento

				//Alterado por Marion em 21/08/08
				If SE2->E2_MOEDA = 1
					@li,102 PSAY SE5->E5_VALOR - SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)   Picture "@E 99999,999,999.99"  //LI,86
				Else
					@li,102 PSAY (SE5->E5_VALOR - SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)) * SE2->E2_TXMOEDA Picture "@E 99999,999,999.99" //li,86
				Endif

				@li,118 PSAY cCRWUsusol   //li,104
				//	@li,132 PSAY cCRWUsulib   //li,116 //  AMANDA SILVA CHAMADO 362685  03/05/2017
				@li,138 PSAY cCRWUsulib   //li,116
				@li,148 PSAY _cUsuLib2    //li,132
			EndIf

			//Alterado por Marion em 21/08/08
			If SE2->E2_MOEDA = 1
				nTotValor := nTotValor + SE5->E5_VALOR-SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)
			Else
				nTotValor := nTotValor + Round(SE5->E5_VALOR-SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA) * SE2->E2_TXMOEDA,2)
			Endif

		Else
			If ! lAbatimento

				//Alterado por Marion em 21/08/08
				If SE2->E2_MOEDA = 1
					@li,102 PSAY SE2->E2_SALDO - SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)+SE2->E2_SDACRES-SE2->E2_SDDECRE  Picture "@E 99999,999,999.99" //Afonso 12/08/08   //li,86
				Else
					@li,102 PSAY (SE2->E2_SALDO - SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)+SE2->E2_SDACRES-SE2->E2_SDDECRE) * SE2->E2_TXMOEDA  Picture "@E 99999,999,999.99" //Afonso 12/08/08	  //li,86
				Endif

				@li,118 PSAY cCRWUsusol   //li,104
		     	//	@li,132 PSAY cCRWUsulib   //li,116 //  AMANDA SILVA CHAMADO 362685  03/05/2017
				@li,138 PSAY cCRWUsulib   //li,116
				@li,148 PSAY _cUsuLib2	  //li,132
			EndIf

			//Alterado por Marion em 21/08/08
			If SE2->E2_MOEDA = 1
				nTotValor := nTotValor + SE2->E2_SALDO-SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA) +SE2->E2_SDACRES-SE2->E2_SDDECRE  //Afonso 12/08/08
			Else
				nTotValor := nTotValor + Round((SE2->E2_SALDO-SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA) +SE2->E2_SDACRES-SE2->E2_SDDECRE) * SE2->E2_TXMOEDA,2)  //Afonso 12/08/08
			Endif
		End
		nColunaTotal := 86

		//Alberto - 17/11/08
		If _lEstorno
			If Empty(SUBSTR(SE2->E2_HIST,1,50))
				@li,161 PSAY "pagamento devolvido"   //li,145
			Else
				@li,161 PSAY SUBSTR(SE2->E2_HIST,1,50)  //li,145
				li:=li+1
				@li,161 PSAY "pagamento devolvido"   //li,145
			Endif
		Endif

	Elseif SEA->EA_MODELO $ "CP/31"       //Michele Silva - 09/03/2012

		@li,21 PSAY substr(SA2->A2_CGC,1,14)   //MICHELE - 11/07/2011
		If !lAbatimento
		//	@li,37 PSAY SubStr(SA2->A2_NOME,1, 33)  //li,21  //    AMANDA SILVA CHAMADO 362685  03/05/2017
			@li,37 PSAY SubStr(SA2->A2_NOME,1, 24)  //li,21
		EndIf

		dbSelectArea("SA6")
		dbSeek( xFILIAL()+SE2->E2_PORTADO)
		dbSelectArea("SEA")
		If ! lAbatimento
			//Felipe (MRC) - 13/11/12 - Nao imprime o banco e ajusta posicionamento das outras colunas
//chamado 267847 - alterado por claudio rocha			@li,78 PSAY SE2->E2_VENCTO  //MLS20120309.n
			@li,85 PSAY SE2->E2_VENCORI //li,78 //chamado 267847 - alterado por claudio rocha alterado ordem dos campos vencrea por vencori
			@li,96 PSAY SE2->E2_VENCREA //chamado 267847 - alterado por claudio rocha alterado ordem dos campos vencori por vencrea
			dPgto := SE2->E2_VENCREA
		EndIf

		If lBaixa
			If ! lAbatimento
				//Alterado por Marion em 21/08/08
				If SE2->E2_MOEDA = 1
					@li,107 PSAY SE5->E5_VALOR - SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)  Picture "@E 999,999,999.99"  //li,90|116
				Else
					@li,107 PSAY (SE5->E5_VALOR - SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)) * SE2->E2_TXMOEDA  Picture "@E 999,999,999.99"  //li,90|116
				Endif
				@li,122 PSAY cCRWUsusol  //li,106|122
				//	@li,133 PSAY cCRWUsulib  //li,118|134 //  AMANDA SILVA CHAMADO 362685  03/05/2017
				@li,139 PSAY cCRWUsulib  //li,118|134
				@li,149 PSAY _cUsuLib2   //li,134|150
				nAbat := 0
			EndIf
			If SE2->E2_MOEDA = 1
				nTotValor := nTotValor + SE5->E5_VALOR
			Else
				nTotValor := nTotValor + Round(SE5->E5_VALOR * SE2->E2_TXMOEDA,2)
			Endif
		Else
			If !lAbatimento
				If SE2->E2_MOEDA = 1
					@li,107 PSAY SE2->E2_SALDO - SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)+SE2->E2_SDACRES-SE2->E2_SDDECRE  Picture "@E 999,999,999.99" //Afonso 12/08/08  //li,90
				Else
					@li,107 PSAY (SE2->E2_SALDO - SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)+SE2->E2_SDACRES-SE2->E2_SDDECRE) * SE2->E2_TXMOEDA Picture "@E 999,999,999.99" //Afonso 12/08/08   //li,90
				Endif
				@li,122 PSAY cCRWUsusol  //li,106
		     	//	@li,133 PSAY cCRWUsulib  //li,118|134 //  AMANDA SILVA CHAMADO 362685  03/05/2017
				@li,139 PSAY cCRWUsulib  //li,118
				@li,149 PSAY _cUsuLib2   //li,134
			EndIf
			If SE2->E2_MOEDA = 1
				nTotValor := nTotValor + SE2->E2_SALDO- SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)+SE2->E2_SDACRES-SE2->E2_SDDECRE //Afonso 12/08/08
			Else
				nTotValor := nTotValor + Round((SE2->E2_SALDO- SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)+SE2->E2_SDACRES-SE2->E2_SDDECRE) * SE2->E2_TXMOEDA,2) //Afonso 12/08/08
			Endif
		EndIf
		nColunaTotal := 88

		//Felipe - 13/11/12 - Imprime historico para todas as situacoes (31)
		If _lEstorno
			If Empty(SUBSTR(SE2->E2_HIST,1,51))
				@li,165 PSAY "pagamento devolvido"
			Else
				@li,165 PSAY Alltrim(SUBSTR(SE2->E2_HIST,1,51))
				li:=li+1
				@li,165 PSAY "pagamento devolvido"
			Endif
		Else
			If !Empty(SUBSTR(SE2->E2_HIST,1,51))
				@li,165 PSAY Alltrim(SUBSTR(SE2->E2_HIST,1,51))
				If !Empty(SUBSTR(SE2->E2_HIST,52,51))
					li:=li+1
					@li,165 PSAY Alltrim(SUBSTR(SE2->E2_HIST,52,51))
				EndIf
			EndIf
		Endif

	Elseif SEA->EA_MODELO $ "CC/01/04/05/10"
		dbSelectArea( "SA6" )
		dbSeek( xFILIAL()+SE2->E2_PORTADO)
		dbSelectArea( "SEA" )
		If ! lAbatimento
			@li,21  PSAY SA6->A6_NREDUZ
			@li,37  PSAY _cBancoFor + " " + _cAgeFor + " " + _cCtaFor
			@li,58  PSAY SubStr(SA2->A2_CGC,1,14)  //MICHELE - 11/07/2011
			@li,58  PSAY SubStr(_cNomeFor, 1, 40 )   //li,58
			@li,114 PSAY SE2->E2_VENCREA              //li,98
			dPgto := SE2->E2_VENCREA
		EndIf
		If lBaixa
			If ! lAbatimento

				//Alterado por Marion em 21/08/08
				If SE2->E2_MOEDA = 1
					@li,123 PSAY SE5->E5_VALOR - somaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)  Picture "@E 99999,999,999.99"  //li,107
				Else
					@li,123 PSAY (SE5->E5_VALOR - somaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)) * SE2->E2_TXMOEDA  Picture "@E 99999,999,999.99"  //li,107
				Endif

				@li,143 PSAY cCRWUsusol   //li,127
				//	@li,154 PSAY cCRWUsulib   //li,138 //AMANDA SILVA CHAMADO 362685  03/05/2017
				@li,160 PSAY cCRWUsulib   //li,138
				@li,170 PSAY _cUsuLib2    //li,154
				nAbat := 0
			EndIf

			//Alterado por Marion em 21/08/08
			If SE2->E2_MOEDA = 1
				nTotValor := nTotValor + SE5->E5_VALOR
			Else
				nTotValor := nTotValor + Round(SE5->E5_VALOR  * SE2->E2_TXMOEDA,2)
			Endif

		Else
			If ! lAbatimento
				//Alterado por Marion em 21/08/08
				If SE2->E2_MOEDA = 1
					@li,123 PSAY SE2->E2_SALDO - SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)+SE2->E2_SDACRES-SE2->E2_SDDECRE Picture "@E 99999,999,999.99" //Afonso 12/08/08  //li,107
				Else
					@li,123 PSAY (SE2->E2_SALDO - SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)+SE2->E2_SDACRES-SE2->E2_SDDECRE) * SE2->E2_TXMOEDA Picture "@E 99999,999,999.99" //Afonso 12/08/08   //li,107
				Endif

				@li,143 PSAY cCRWUsusol   //li,127
				//	@li,154 PSAY cCRWUsulib   //li,138 //AMANDA SILVA CHAMADO 362685  03/05/2017
				@li,160 PSAY cCRWUsulib   //li,138
				@li,170 PSAY _cUsuLib2    //li,154
			EndIf

			//Alterado por Marion em 21/08/08
			If SE2->E2_MOEDA = 1
				nTotValor := nTotValor + SE2->E2_SALDO-SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)+SE2->E2_SDACRES-SE2->E2_SDDECRE  //Afonso 12/08/08
			Else
				nTotValor := nTotValor + Round((SE2->E2_SALDO-SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)+SE2->E2_SDACRES-SE2->E2_SDDECRE) * SE2->E2_TXMOEDA,2)  //Afonso 12/08/08
			Endif
		End

		//Alberto - 17/11/08
		If _lEstorno
			If Empty(SUBSTR(SE2->E2_HIST,1,50))
				@li,185 PSAY "pagamento devolvido"    //li,169
			Else
				@li,185 PSAY SUBSTR(SE2->E2_HIST,1,50) //li,169
				li:=li+1
				@li,185 PSAY "pagamento devolvido" //li,169
			Endif
		Endif
		nColunaTotal := 103

	Elseif SEA->EA_MODELO $ "03/41/43"

		dbSelectArea( "SA6" )
		dbSeek( xFILIAL()+SE2->E2_PORTADO)
		dbSelectArea( "SEA" )
		If ! lAbatimento
			@li,21  PSAY alltrim(SA2->A2_BANCO) + " " + alltrim(SA2->A2_AGENCIA) + "-" + alltrim(SA2->A2_NUMCON)
			@li,42  PSAY substr(SA2->A2_CGC,1,14)
			//	@li,57  PSAY _cCodFor + "-" + SubStr(SA2->A2_NOME, 1, 33 )AMANDA SILVA CHAMADO 362685  03/05/2017
			@li,57  PSAY _cCodFor + "-" + SubStr(SA2->A2_NOME, 1, 24 )
//chamado 267847 - alterado por claudio rocha			@li,99  PSAY SE2->E2_VENCTO
		   //	@li,106 PSAY SE2->E2_VENCORI  AMANDA SILVA CHAMADO 362685  19/05/2017
				@li,93 PSAY SE2->E2_VENCORI //li,78 //chamado 267847 - alterado por claudio rocha alterado ordem dos campos vencrea por vencori    
	  //	@li,117 PSAY SE2->E2_VENCREA AMANDA SILVA CHAMADO 362685  19/05/2017
			@li,108 PSAY SE2->E2_VENCREA //chamado 267847 - alterado por claudio rocha alterado ordem dos campos vencori por vencrea

			dPgto := SE2->E2_VENCREA
		EndIf

		If lBaixa
			If ! lAbatimento
				If SE2->E2_MOEDA = 1
				   //    @li,125 PSAY AMANDA SILVA CHAMADO 362685  19/05/2017
						@li,116 PSAY SE5->E5_VALOR - somaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)  Picture "@E 99999,999,999.99" //li,119
				Else
					@li,116 PSAY (SE5->E5_VALOR - somaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)) * SE2->E2_TXMOEDA  Picture "@E 99999,999,999.99"  //li,119
				Endif
				   //	@li,142 PSAY cCRWUsusol  //li,136 AMANDA SILVA CHAMADO 362685  19/05/2017
				@li,136 PSAY cCRWUsusol  //li,136
				//	@li,153 PSAY cCRWUsulib  //li,146 // AMANDA SILVA CHAMADO 362685  03/05/2017
				@li,154 PSAY cCRWUsulib  //li,146
				   //	@li,169 PSAY _cUsuLib2   //li,164 AMANDA SILVA CHAMADO 362685  19/05/2017
				@li,170 PSAY _cUsuLib2   //li,164
				nAbat := 0
			EndIf
			If SE2->E2_MOEDA = 1
				nTotValor := nTotValor + SE5->E5_VALOR
			Else
				nTotValor := nTotValor + Round(SE5->E5_VALOR * SE2->E2_TXMOEDA,2)
			Endif
		Else
			If ! lAbatimento
				If SE2->E2_MOEDA = 1 
					// @li,116 PSAY AMANDA SILVA CHAMADO 362685  19/05/2017
					@li,116 PSAY SE2->E2_SALDO - SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)+SE2->E2_SDACRES-SE2->E2_SDDECRE Picture "@E 99999,999,999.99" //Afonso 12/08/08
				Else
					@li,116 PSAY (SE2->E2_SALDO - SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)+SE2->E2_SDACRES-SE2->E2_SDDECRE) * SE2->E2_TXMOEDA Picture "@E 99999,999,999.99" //Afonso 12/08/08
				Endif   
				   //	@li,142 PSAY cCRWUsusol AMANDA SILVA CHAMADO 362685  19/05/2017
				@li,136 PSAY cCRWUsusol

				//	@li,153 PSAY cCRWUsulib  //li,146 //AMANDA SILVA CHAMADO 362685  03/05/2017
				@li,154 PSAY cCRWUsulib
				 // 	@li,174 PSAY _cUsuLib2 AMANDA SILVA CHAMADO 362685  19/05/2017
				@li,170 PSAY _cUsuLib2

			EndIf
			If SE2->E2_MOEDA = 1
				nTotValor := nTotValor + SE2->E2_SALDO-SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)+SE2->E2_SDACRES-SE2->E2_SDDECRE  //Afonso 12/08/08
			Else
				nTotValor := nTotValor + Round((SE2->E2_SALDO-SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)+SE2->E2_SDACRES-SE2->E2_SDDECRE) * SE2->E2_TXMOEDA,2)  //Afonso 12/08/08
			Endif
		EndIf
		nColunaTotal := 119

		//Felipe - 13/11/12 - Imprime historico para todas as situacoes (31)
		If _lEstorno
			If Empty(SUBSTR(SE2->E2_HIST,1,31))
			   //	@li,198 PSAY "pagamento devolvido" AMANDA SILVA CHAMADO 362685  19/05/2017
				@li,190 PSAY "pagamento devolvido"
			Else
				// Luiz Cesar - 22/05/2009 - Correcao da impressao do historico
				//@li,198 PSAY Alltrim(SUBSTR(SE2->E2_HIST,1,31)) AMANDA SILVA CHAMADO 362685  19/05/2017
				@li,190 PSAY Alltrim(SUBSTR(SE2->E2_HIST,1,31))
				li:=li+1   
				  //	@li,198 PSAY "pagamento devolvido "AMANDA SILVA CHAMADO 362685  19/05/2017
				@li,190 PSAY "pagamento devolvido"
			Endif
		Else
			If !Empty(SUBSTR(SE2->E2_HIST,1,31))
			   //	@li,198 PSAY SUBSTR(SE2->E2_HIST,1,31)   //li,150 AMANDA SILVA CHAMADO 362685  19/05/2017 
					@li,190 PSAY SUBSTR(SE2->E2_HIST,1,31)   //li,150 AMANDA SILVA CHAMADO 362685  19/05/2017
				If !Empty(SUBSTR(SE2->E2_HIST,32,31))
					li:=li+1
				   //	@li,198 PSAY Alltrim(SUBSTR(SE2->E2_HIST,32,31))        //li,150  AMANDA SILVA CHAMADO 362685  19/05/2017 
					@li,190 PSAY Alltrim(SUBSTR(SE2->E2_HIST,32,31))        //li,150
				EndIf
			EndIf
		Endif

	//Demais modelos
	Else
		If !lAbatimento
			@li,21 PSAY substr(SA2->A2_CGC,1,14)
			//@li,37 PSAY SubStr(SA2->A2_NOME,1, 33)  //li,21 AMANDA SILVA CHAMADO 362685  03/05/2017
			@li,37 PSAY SubStr(SA2->A2_NOME,1, 24)  //li,21
		EndIf

		dbSelectArea("SA6")
		dbSeek(xFILIAL()+SE2->E2_PORTADO)
		dbSelectArea("SEA")
		If !lAbatimento
			//Felipe (MRC) - 13/11/12 - Imprime o vencimento, nao imprime o banco nem o cheque,  e ajusta posicionamento das outras colunas
//chamado 267847 - alterado por claudio rocha			@li,78 PSAY SE2->E2_VENCTO    //li,78
			@li,85 PSAY SE2->E2_VENCORI   //li,78//chamado 267847 - alterado por claudio rocha alterado ordem dos campos vencrea por vencori
			@li,96 PSAY SE2->E2_VENCREA   //Michele - 09/03/2012//chamado 267847 - alterado por claudio rocha alterado ordem dos campos vencori por vencrea

			dPgto := SE2->E2_VENCREA
		EndIf

		If lBaixa
			If ! lAbatimento
				If SE2->E2_MOEDA = 1
					@li,105 PSAY SE5->E5_VALOR - SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)  Picture "@E 99999,999,999.99"  //li,107
				Else
					@li,105 PSAY (SE5->E5_VALOR - SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)) * SE2->E2_TXMOEDA  Picture "@E 99999,999,999.99"  //li,107|123
				Endif
				@li,122 PSAY cCRWUsusol //li,125|141
				//	@li,133 PSAY cCRWUsulib //li,137|153 AMANDA SILVA CHAMADO 362685  03/05/2017
				@li,139 PSAY cCRWUsulib //li,137|153
				@li,149 PSAY _cUsuLib2  //li,153|169
				nAbat := 0
			EndIf
			If SE2->E2_MOEDA = 1
				nTotValor := nTotValor + SE5->E5_VALOR
			Else
				nTotValor := nTotValor + Round(SE5->E5_VALOR * SE2->E2_TXMOEDA,2)
			Endif
		Else
			If !lAbatimento
				If SE2->E2_MOEDA = 1
					@li,105 PSAY SE2->E2_SALDO - SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)+SE2->E2_SDACRES-SE2->E2_SDDECRE  Picture "@E 99999,999,999.99" //Afonso 12/08/08  //li,107
				Else
					@li,105 PSAY (SE2->E2_SALDO - SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)+SE2->E2_SDACRES-SE2->E2_SDDECRE) * SE2->E2_TXMOEDA  Picture "@E 99999,999,999.99" //Afonso 12/08/08   //li,107
				Endif
				@li,122 PSAY cCRWUsusol //li,125|141

				//	@li,133 PSAY cCRWUsulib //li,137|153 // AMANDA SILVA CHAMADO 362685  03/05/2017
				@li,139 PSAY cCRWUsulib //li,137|153

				@li,149 PSAY _cUsuLib2  //li,153|169
			Endif
			If SE2->E2_MOEDA = 1
				nTotValor := nTotValor + SE2->E2_SALDO-SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)+SE2->E2_SDACRES-SE2->E2_SDDECRE  //Afonso 12/08/08
			Else
				nTotValor := nTotValor + Round((SE2->E2_SALDO-SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)+SE2->E2_SDACRES-SE2->E2_SDDECRE) * SE2->E2_TXMOEDA,2)  //Afonso 12/08/08
			Endif
		EndIf
		nColunaTotal := 103

		//Felipe - 13/11/12 - Imprime historico para todas as situacoes (31)
		If _lEstorno
			If Empty(SUBSTR(SE2->E2_HIST,1,51))
				@li,165 PSAY "pagamento devolvido"  //li,150
			Else
				@li,165 PSAY SUBSTR(SE2->E2_HIST,1,51)   //li,150
				li:=li+1
				@li,165 PSAY "pagamento devolvido"       //li,150
			Endif
		Else
			If !Empty((SUBSTR(SE2->E2_HIST,1,51)))
				@li,165 PSAY SUBSTR(SE2->E2_HIST,1,51)   //li,150
				If !Empty((SUBSTR(SE2->E2_HIST,52,51)))
					li:=li+1
					@li,165 PSAY Alltrim(SUBSTR(SE2->E2_HIST,52,51))        //li,150
				EndIf
			EndIf
		Endif

	EndIf
	dbSelectArea("SEA")
	dbSkip()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se n„o h  mais registros v lidos a analisar.    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DO WHILE !Eof() .And. xFILIAL("SEA") == EA_FILIAL .And. EA_NUMBOR <= mv_par02 ;
		.and. (Empty(EA_NUMBOR) .or. SEA->EA_CART != "P")
		dbSkip( )
	ENDDO

	If cNumBor != SEA->EA_NUMBOR
		lNew := .T. 							// Novo bordero a ser impresso
		If li != 80
			li := li + 2
			@li,    0 PSAY Replicate("-",216)
			li := li + 1
			@li, nColunaTotal-22 PSAY "TOTAL GERAL ..... "
			@li,nColunaTotal PSAY nTotValor picture "@E 99999,999,999.99"
			@li, nColunaTotal+21 PSAY "QTD. REGISTROS ..... "+Transform(_nTotReg,"@E 9999") //Fabricio - 29/09/11
			_nTotReg := 0 // Fabricio 29/09/11
			cExtenso := Extenso( nTotValor, .F., 1 )
			li := li + 2
			@li,	1 PSAY Trim(SubStr(cExtenso,1,100))
			If Len(Trim(cExtenso)) > 100
				li := li + 1
				@li, 0 PSAY SubStr(cExtenso,101,Len(Trim(cExtenso))-100)
			End
			li := li + 2
			If cModelo $ "CH/02"
				@li, 0 PSAY "AUTORIZAMOS V.SAS. A EMITIR OS CHEQUES NOMINATIVOS AOS BENEFICIARIOS EM REFERENCIA,"
				li := li + 1
				@li, 0 PSAY "DEBITANDO EM NOSSA CONTA CORRENTE NO DIA " + DtoC(dPgto)
				li := li + 1
				@li, 0 PSAY "PELO VALOR ACIMA TOTALIZADO."
			Elseif cModelo $ "CT/30"
				@li, 0 PSAY "AUTORIZAMOS V.SAS. A PAGAR OS TITULOS ACIMA RELACIONADOS EM NOSSA"
				li := li + 1
				@li, 0 PSAY "CONTA MOVIMENTO NO DIA " + DtoC(dPgto) + ", PELO VALOR ACIMA TOTALIZADO."
			Elseif cModelo $ "CP/31"
				@li, 0 PSAY "AUTORIZAMOS V.SAS. A PAGAR OS TITULOS EM REFERENCIA, LEVANDO A DEBITO DE NOSSA"
				li := li + 1
				@li, 0 PSAY "CONTA CORRENTE NUM. " + cNumConta + " NO DIA " + DtoC(dPgto) + " PELO VALOR ACIMA TOTALIZADO."
				// Luiz Cesar - 25/05/2009 - Compatibilizar Lay out para TED
			Elseif cModelo $ "CC/01/03/04/05/10/41/43"
				if cModelo $ "41/43"
					@li, 0 PSAY "AUTORIZAMOS V.SAS. A EMITIREM ORDEM DE PAGAMENTO, OU TED PARA OS BANCOS/CONTAS ACIMA."
				else
					@li, 0 PSAY "AUTORIZAMOS V.SAS. A EMITIREM ORDEM DE PAGAMENTO, OU DOC PARA OS BANCOS/CONTAS ACIMA."
				Endif
				li := li + 1
				@li, 0 PSAY "DOS TITULOS RESPECTIVOS DEBITANDO EM NOSSA C/CORRENTE NUM " + cNumConta
				li := li + 1
				@li, 0 PSAY "NO DIA " + dToC(dPgto) + " PELO VALOR ACIMA TOTALIZADO."
			Else
				@li, 0 PSAY "AUTORIZAMOS V.SAS. A PAGAR OS TITULOS EM REFERENCIA, LEVANDO A DEBITO DE NOSSA"
				li := li + 1
				@li, 0 PSAY "CONTA CORRENTE NUM. " + cNumConta + " NO DIA " + DtoC(dPgto) + " PELO VALOR ACIMA TOTALIZADO."
			End
		//--------------------------------------------------------------------------------
		//Adriano Guedes em 18/02/2014 ajuste na impressao do local de assinatura chamado 288889
			li := li + 5
			@li,85 PSAY "-----------------------------------------------------"
			li := li + 1
			@li,85 PSAY SM0->M0_NOMECOM
			li := li + 1
	    //--------------------------------------------------------------------------------
			@li, 0 PSAY " "
			nTotValor := 0
		EndIf
	EndIf
End

Set Device To Screen
dbSelectArea("SE5")
dbSetOrder(1)
dbSelectArea("SE2")
dbSetOrder(1)
Set Filter To
If aReturn[5] == 1
	Set Printer To
	dbCommit()
	Ourspool(wnrel)
End

MS_FLUSH()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³fr710cabec³ Autor ³ Wagner Xavier 	    ³ Data ³ 24.05.93 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cabe‡alho do Bordero 					    			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³fr710cabec() 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uyrande     ³18/06/08³      ³Alteracao do Cabecalho no Modelo "03"     ³±±
±±³            ³        ³      ³Criacao de uma segunda linha com dados    ³±±
±±³            ³        ³      ³Referentes a Digitos de Agencia e Conta   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fr710cabec()

Local  cCabec1

Set Device to Printer

@00,00 PSAY chr(15)  //AvalImp(132)

If cModelo $ "CH/02" // Tabela("58",cModelo)
	cTexto := Tabela("58",@cModelo)
	cCabecalho := "PRF NUMERO    PC TP  CNPJ            B E N E F I C I A R I O                  BANCO           DT.VENC  HISTORICO               VALOR A PAGAR  USU.SOLUC.       USU.LIB.1 USU.LIB.2     HISTORICO"
Elseif cModelo $ "CT/30"
	cTexto := Tabela("58",@cModelo)
	cCabecalho := "PRF NUMERO    PC TP  CNPJ            B E N E F I C I A R I O                  DT.VENC NUM CHEQUE         VALOR A PAGAR  USU.SOLUC.  USU.LIB.1       USU.LIB.2          HISTORICO"
Elseif cModelo $ "CP/31" // ok
	cTexto := Tabela("58",@cModelo)
//Felipe (MRC) 13/11/12 - Retirada do banco para adicionar o historico
//chamado 267847 - alterado por claudio rocha	cCabecalho := "PRF NUMERO    PC TP  CNPJ            B E N E F I C I A R I O                  VENC.    V.REAL    V.ORIG    VALOR  A PAGAR USU.SOLUC. USU.LIB.1       USU.LIB.2       HISTORICO"
//chamado 267847 - alterado por claudio rocha alterado ordem do campo vencrea por vencori	cCabecalho := "PRF NUMERO    PC TP  CNPJ            B E N E F I C I A R I O                           V.REAL    V.ORIG    VALOR  A PAGAR USU.SOLUC. USU.LIB.1       USU.LIB.2       HISTORICO"
	cCabecalho := "PRF NUMERO    PC TP  CNPJ            B E N E F I C I A R I O                           V.ORIG    V.REAL    VALOR  A PAGAR USU.SOLUC. USU.LIB.1       USU.LIB.2       HISTORICO"
ElseIf cModelo $ "CC/01/04/05/10"
	cTexto := Tabela("58",@cModelo)
	cCabecalho := "PRF NUMERO    PC TP  B A N C O       BCO AGENC NUM.CONTA  CNPJ                B E N E F I C I A R I O                 DT.VENC     VALOR A PAGAR    USU.SOLUC. USU.LIB.1      USU.LIB.2       HISTORICO"
	// Luiz Cesar - 25/05/2009 - Compatibilizar Lay out para TED
ElseIf cModelo $ "03/41/43"
	cTexto := Tabela("58",@cModelo)
//Felipe (MRC) 13/11/12 - Retirada do banco para adicionar o historico
//chamado 267847 - alterado por claudio rocha		cCabecalho := "PRF NUMERO    PC TP  BCO AGENC NUMERO CC  CNPJ           B E N E F I C I A R I O                   VENC.    V.REAL   V.ORIG     VALOR A PAGAR USU.SOLUC. USU.LIB.1       USU.LIB.2       HISTORICO"
//chamado 267847 - alterado por claudio rocha alterado ordem do campo vencrea por vencori	cCabecalho := "PRF NUMERO    PC TP  BCO AGENC NUMERO CC  CNPJ           B E N E F I C I A R I O                            V.REAL   V.ORIG     VALOR A PAGAR USU.SOLUC.       USU.LIB.1       USU.LIB.2       HISTORICO"
	cCabecalho := "PRF NUMERO    PC TP  BCO AGENC NUMERO CC  CNPJ           B E N E F I C I A R I O                            V.ORIG   V.REAL     VALOR A PAGAR USU.SOLUC. USU.LIB.1       USU.LIB.2       HISTORICO"
	cCabec1    := "                         S/DIG C/DIG"
Else
	cTexto := Tabela("58",@cModelo)
//Felipe (MRC) 13/11/12 - Retirada do banco para adicionar o historico
//chamado 267847 - alterado por claudio rocha		cCabecalho := "PRF NUMERO    PC TP  CNPJ            B E N E F I C I A R I O                  VENC.    V.REAL   V.ORIG     VALOR  A PAGAR USU.SOLUC. USU.LIB.1       USU.LIB.2       HISTORICO"
//chamado 267847 - alterado por claudio rocha alterado ordem do campo vencrea por vencori	cCabecalho := "PRF NUMERO    PC TP  CNPJ            B E N E F I C I A R I O                           V.REAL   V.ORIG     VALOR  A PAGAR USU.SOLUC. USU.LIB.1       USU.LIB.2       HISTORICO"
	cCabecalho := "PRF NUMERO    PC TP  CNPJ            B E N E F I C I A R I O                           V.ORIG   V.REAL     VALOR  A PAGAR USU.SOLUC. USU.LIB.1       USU.LIB.2       HISTORICO"
EndIf

dbSelectArea("SA6")
dbSeek(xFILIAL()+SEA->EA_PORTADO+SEA->EA_AGEDEP+SEA->EA_NUMCON)
//Felipe - 18/06/13 - Chamado 269971 - Imprime o conteudo do M0_FILIAL
//@0 ,  0 PSAY SM0-> M0_NOME
@0 ,  0 PSAY  Alltrim(SM0->M0_FILIAL)
@0 , 45 PSAY "AUTORIZACAO PARA PAGAMENTO DE COMPROMISSOS"
@0 ,114 PSAY "EMISSAO : " + DtoC(dDataBase)
@1,  50 PSAY cTexto
@1, 114 PSAY "RELACAO : " + SEA -> EA_NUMBOR
@4,   0 PSAY "AO " + SA6 -> A6_NOME
@5,   0 PSAY "AGENCIA : " + SA6->A6_AGENCIA
@6,	  0 PSAY SA6->A6_END + " " + SA6->A6_MUN + " " + SA6->A6_EST
@8,	  0 PSAY cCabecalho

// Luiz Cesar - 25/05/2009 - Compatibilizar Lay out para TED
If cModelo = "03/41/43"
	@09, 0 PSAY cCabec1
	@10, 0 PSAY Replicate("-",216)
	li := 10
Else
	@9, 0 PSAY Replicate("-",216)
	li := 09
EndIf

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³fa710DtDeb³ Autor ³ Mauricio Pequim Jr.	³ Data ³ 12.01.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao da data de d‚bito para o bordero				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³fa710DtDeb() 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fa710DtDeb()

lRet := .T.
lRet := IIf (mv_par03 < dDataBase, .F. , .T. )
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX1  ³ Autor ³Katia Cilene Cruz Bugov(JMJ)³ Data ³ 31/07/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Inclui Perguntas no SX1                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ALUCTB02                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AjustaSX1(_cPerg)

Local	lRet		:=	.T.
Local	aHelpPor	:=	{}
Local	aHelpEng	:=	{}
Local	aHelpSpa	:=	{}
//
Aadd (aHelpPor, "")
Aadd (aHelpPor, "")
Aadd (aHelpEng, "")
Aadd (aHelpEng, "")
Aadd (aHelpSpa, "")
Aadd (aHelpSpa, "")
PutSx1(_cPerg,"01","Bordero Inicial?" ,"","","MV_CH1","C",6,0,0,"G","","","","","MV_PAR01","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
Aadd (aHelpPor, "")
Aadd (aHelpPor, "")
Aadd (aHelpEng, "")
Aadd (aHelpEng, "")
Aadd (aHelpSpa, "")
Aadd (aHelpSpa, "")
PutSx1 (_cPerg,"02","Bordero Final?","","","MV_CH2","C",6,0,0,"G","","","","","MV_PAR02","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
Aadd (aHelpPor, "")
Aadd (aHelpPor, "")
Aadd (aHelpEng, "")
Aadd (aHelpEng, "")
Aadd (aHelpSpa, "")
Aadd (aHelpSpa, "")
PutSx1(_cPerg,"03","Data para debito?"     ,"","","MV_CH3","D",8,0,0,"G","","","","","MV_PAR03","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

Return(.t.)
