#INCLUDE "cacmia14.ch"
#include "protheus.CH"
#INCLUDE "TOPCONN.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Cacmia14 ³ Autor ³ Choite                ³ Data ³22/03/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Seleciona e gera nota complementar de graos                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CACMIA14(ExpC1,ExpC2,ExpC3,ExpC4,ExpD1,ExpD2,ExpN1)        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Cod.do Fornecedor                                  ³±±
±±³          ³ ExpC2 = Cod.da Loja                                        ³±±
±±³          ³ ExpC3 = Cod.do Produto                                     ³±±
±±³          ³ ExpC4 = Cod.da Safra                                       ³±±
±±³          ³ ExpD1 = Data Inicial                                       ³±±
±±³          ³ ExpD2 = Data Final                                         ³±±
±±³          ³ ExpN1 = PH (somente para Trigo)                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno  ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Template de Cooperativa de Graos - COL                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³PROGRAMADOR   ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	22/3 - 10:30-12:00 + 15:30-18:00									  ³±±
±±³	23/3 - 09:30-12:00 + 14:00-18:00 									  ³±±
±±³	21/5 - 15:00 - 18:00 - VISUALIZAR NF, impressao automatica da NF	  ³±±
±±³	24/5 - 08:00 - 18:00 - baixa/geracao chq e integracao com predatado	  ³±±
±±³	25/5 - 08:00 - 12:00 - baixa/geracao chq e integracao com predatado	  ³±±
±±³Ricardo Berti ³20/12/05³090362³Novo parametro xIndPH (Trigo)      	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Descri‡…o ³ PLANO DE MELHORIA CONTINUA        ³Programa    CACMIA14.PRW³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÁÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ITEM PMC  ³ Responsavel              ³ Data        ³ BOPS              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³      01  ³                          ³             ³                   ³±±
±±³      02  ³Ricardo Berti		        ³ 20/12/2005  ³                   ³±±
±±³      03  ³                          ³             ³                   ³±±
±±³      04  ³Ricardo Berti		        ³ 20/12/2005  ³                   ³±±
±±³      05  ³                          ³             ³                   ³±±
±±³      06  ³                          ³             ³                   ³±±
±±³      07  ³Ricardo Berti		        ³ 27/03/2006  ³ 095908            ³±±
±±³      08  ³Ricardo Berti		        ³ 17/04/2006  ³ 096997            ³±±
±±³      09  ³                          ³             ³                   ³±±
±±³      10  ³Ricardo Berti		        ³ 21/12/2005  ³                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function Cacmia14(xFornece,xLoja,xProduto,xCodSafra,xDtaIni,xDtaFim,xIndPH)

LOCAL aArea		:= getarea()
LOCAL nOpca		:= 2
Local aButtons	:= { {'PRTETQ',{||T_CACMIP14()},STR0077,STR0088 }} //"Selecionar Kits Utilizados"##"Kits Ut."
Local cTransge	:= ""

Private aKit		    := {} 
Private aGrvkit 		:= {} 
Private aSelKit      := {}  // Controla os kits selecionados na rotina de NFE
Private __lSelKit    := .T. // Determina se a rotina de selecao de kits ja foi chamada   

Private cFornece	:= IF(xFornece==Nil,CriaVar("F1_FORNECE"),xFornece)
Private cLoja		:= IF(xLoja==Nil,CriaVar("F1_LOJA"),xLoja)
Private cProduto	:= IF(xProduto==Nil,CriaVar("D1_COD"),xProduto)
Private cProdAnt    := CriaVar("D1_COD")
Private cTpGrao     := ""
Private nQuant   	:= 0 // qtde a complementar
Private nValSaca   	:= 0 // valor da saca, sugerir o da tabela
private nSaldoGer	:= 0
private nSFORNTR	:= CriaVar("F1_SFORNTR") // Saldo do Fornecedor Transgenico ATUAL (INFORMADO) 
Private nSRFORNUT	:= 0					 // Saldo do Fornecedor Transg. realmente utilizado
private nQTKitPG	:= CriaVar("F1_QTKITPG") // No.de Kits a pagar
private nVUKitPG	:= CriaVar("F1_VUKITPG") // Preco unitario do Kit

private	cCond		:= CriaVar("F1_COND")
private	cNatur		:= CriaVar("A2_NATUREZ") // MAD - 06/08/04
Private cTes		:= substr(GETMV("MV_COMTES"),1,3)          // TES DA NOTA COMPLEMENTAR A FIXAR
Private aNotas 		:= {{space(6),0,0,0," "," "," ",0," ",0}}
PRIVATE cFormul     := "S"
Private cCodSafra   := IF(xCodSafra==Nil,Space(TamSx3("LBU_CODIGO")[1]),xCodSafra)
Private dDtaIni     := IF(xDtaIni==Nil,Ctod("  /  /  "),xDtaIni)
Private dDtaFim     := IF(xDtaFim==Nil,Ctod("  /  /  "),xDtaFim)
Private nIndPH      := IF(xIndPH==Nil,CriaVar("LBT_PH"),xIndPH)
Private cFornTrans	:= ""
Private cLojaTrans	:= ""

ChkTemplate("COL")

// 01-numero da nota original
// 02-qtde original
// 03-saldo da nota
// 04-qtde a complementar
// 05-Item da Original
// 06-UM
// 07-SEGUM
// 08-Valor unitario da original
// 09-serie da nota original

DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0001) From 3,0 To 35,55 of oMainWnd //"Complementar de Notas em Aberto"  57

@015,005 SAY OemtoAnsi(STR0002) OF oDlg PIXEL COLOR CLR_BLUE //"Fornecedor"
@015,035 MSGET oFornece VAR cFornece PICTURE "@!" VALID VldFornece(cFornece) .AND. U_UValDia(.F.) .AND. U_UCondFor() F3 "FOR" SIZE 030,4 OF oDlg PIXEL COLOR CLR_BLACK

@015,067 SAY OemtoAnsi(STR0003) OF oDlg PIXEL COLOR CLR_BLUE //"Loja"
@015,080 MSGET oLoja VAR cLoja PICTURE "@!" VALID VldFornece(cFornece,cLoja) .AND. U_UValDia(.F.) .AND. U_UCondFor() SIZE 010,4 OF oDlg PIXEL COLOR CLR_BLACK

@015,110 SAY OemtoAnsi(STR0004) OF oDlg PIXEL COLOR CLR_BLUE //"Produto"
@015,145 MSGET oProduto VAR cProduto PICTURE "@!" VALID VldProduto(cProduto,@cTransge) .AND. U_UValDia(.F.) F3 "SB1" SIZE 050,4 OF oDlg PIXEL COLOR CLR_BLACK

@030,005 SAY OemtoAnsi(STR0005) OF oDlg PIXEL COLOR CLR_BLUE //"Indice PH."
@030,035 MSGET oIndPH VAR nIndPH PICTURE PesqPict("LBT","LBT_PH") Valid VldIndPH(cProduto,nIndPH) When(SB1->B1_TRIGO=="S") SIZE 030,4 OF oDlg PIXEL COLOR CLR_BLACK

@030,110 SAY OemtoAnsi(STR0006) OF oDlg PIXEL COLOR CLR_BLUE //"Safra"
@030,145 MSGET oCodSafra VAR cCodSafra PICTURE PesqPict("LBU","LBU_CODIGO") Valid Iif(!Empty(cCodSafra),VldSafra(cCodSafra,@dDtaIni,@dDtaFim) .And. U_UValDia(.T.),.T.) F3 "LBU" SIZE 030,4 OF oDlg PIXEL COLOR CLR_BLACK

@045,005 SAY OemtoAnsi(STR0007) OF oDlg PIXEL COLOR CLR_BLUE //"Data Inicial"
@045,035 MSGET oDtaini VAR dDtaIni PICTURE PesqPict("LBU","LBU_INICIO") Valid VldDataIni(dDtaIni,dDtaFim,cCodSafra) When(Empty(cCodSafra)) SIZE 050,4 OF oDlg PIXEL COLOR CLR_BLACK

@045,110 SAY OemtoAnsi(STR0008) OF oDlg PIXEL COLOR CLR_BLUE //"Data Final"
@045,145 MSGET oDtaFim VAR dDtaFim PICTURE PesqPict("LBU","LBU_FIM") Valid VldDataFim(dDtaFim,dDtaIni,cCodSafra) When(Empty(cCodSafra)) SIZE 050,4 OF oDlg PIXEL COLOR CLR_BLACK

@060,005 SAY OemtoAnsi(STR0009) OF oDlg PIXEL COLOR CLR_BLUE //"Quantidade"
@060,035 MSGET oQuant VAR nQuant PICTURE PesqPict("SD1","D1_QTDCOMP") valid U_UValDia(.f.) SIZE 040,4 OF oDlg PIXEL COLOR CLR_BLACK

@060,110 SAY OemtoAnsi(STR0010) OF oDlg PIXEL COLOR CLR_BLUE //"Saldo Tot."
@060,145 MSGET oSaldoGer VAR nSaldoGer PICTURE PesqPict("SD1","D1_QTDCOMP") SIZE 040,4 OF oDlg PIXEL COLOR CLR_BLACK WHEN .F.

@075,005 SAY OemtoAnsi(STR0011) OF oDlg PIXEL COLOR CLR_BLUE //"C.Pgto"
@075,035 MSGET oCond VAR cCond PICTURE "@!" VALID VldCond(cCond) F3 "SE4" SIZE 030,4 OF oDlg PIXEL COLOR CLR_BLACK

@075,110 SAY OemtoAnsi(STR0012) OF oDlg PIXEL COLOR CLR_BLUE //"TES"
@075,145 MSGET oTes VAR cTes PICTURE "@!" VALID VldTES(cTES) .AND. MaAvalTes("E",cTes) F3 "SF4" SIZE 020,4 OF oDlg PIXEL COLOR CLR_BLACK WHEN .F.

@090,005 SAY OemtoAnsi(STR0013) OF oDlg PIXEL COLOR CLR_BLUE //"Vlr.Saca"
@090,035 MSGET oValSaca VAR nValSaca PICTURE PesqPict("SM2","M2_MOEDA4") SIZE 065,4 OF oDlg PIXEL COLOR CLR_BLACK

@090,105 SAY OemtoAnsi("Sd.Forn.Transg.") OF oDlg PIXEL COLOR CLR_BLUE
@090,145 MSGET oSFornTR VAR nSFornTR PICTURE PesqPict("SF1","F1_SFORNTR") Valid Positivo() SIZE 040,4 OF oDlg PIXEL COLOR CLR_BLACK WHEN cTransge=="2"

@105,105 SAY OemtoAnsi("Qt.Kits a Pagar") OF oDlg PIXEL COLOR CLR_BLUE
@105,145 MSGET oQTKitPg VAR nQTKITPG PICTURE PesqPict("SF1","F1_QTKITPG") SIZE 040,4 OF oDlg PIXEL COLOR CLR_BLACK WHEN .F.

@120,002 LISTBOX oLbox FIELDS HEADER;
OemToAnsi(STR0014),; //"Nota"
OemToAnsi(STR0015),; //"Qtde Total"
OemToAnsi(STR0016),; //"Saldo"
OemToAnsi(STR0017) ; //"Qtde Compl."
OemToAnsi("%Royalt") ; 
COLSIZES 30,30,30,250;
SIZE 214,122 OF oDlg PIXEL

oLbox:SetArray(aNotas)
oLbox:bLine := { || { aNotas[oLbox:nAt,1],;
transform(aNotas[oLbox:nAt,2],PesqPict("SD1","D1_QTDCOMP")),;
transform(aNotas[oLbox:nAt,3],PesqPict("SD1","D1_QTDCOMP")),;
transform(aNotas[oLbox:nAt,4],PesqPict("SD1","D1_QTDCOMP")),;
transform(aNotas[oLbox:nAt,10],PesqPict("SD1","D1_QTDCOMP")) } }

ACTIVATE MSDIALOG oDlg ON INIT EnChoiceBar(oDlg,{||nOpca:=1,if(MIA14TudOk(cTransge),oDlg:End(),.f.) } , {||nOpca:=2,oDlg:End()},,aButtons)  CENTER

IF nOpca==1 .AND. nQuant>0 .and. nSaldoGer>0
	MsAguarde( {|| GeraNota()}, STR0018, STR0019 ) //"Aguarde..."###"Gerando NF de Complemento..."
ENDIF

RestArea(aArea)
Return (.T.)
    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UValDia  ³ Autor ³ Choite                ³ Data ³22/03/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza o valor da saca referente a database              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ UValDia(ExpN1)                                        	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 = Se .T. atualiza valor c/ tx.da moeda na data base  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno  ³ .T. / .F.                                             	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ (COL_GRA) Verificar valor da saca na database           	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER FUNCTION UValDia(lValDia)

LOCAL aArea := getarea()
LOCAL lRet := .T.
LOCAL cMoedaProd
LOCAL cMoeda
LOCAL nValMoeda
Local nArred := TamSx3("M2_MOEDA4")[2]

//IF !Empty(cProduto)
IF !Empty(dDtaIni) .And. !Empty(dDtaFim)
	DbSelectArea("SB1")
	DbSetOrder(1)
	SB1->(DbSeek(xFilial("SB1")+cProduto))
	cMoedaProd	:= alltrim(str(SB1->B1_MOEDA)) // moeda do produto
	
	// MAD 19/08/04
	If SB1->B1_TRIGO <> "S"
		
		DbSelectArea("SM2") // MOEDAS
		DbSetOrder(1) //M2_DATA
		IF SM2->(DbSeek(dDatabase))
			
			IF cMoedaProd=="0"
				lRet := .F.
				MsgAlert(STR0020+cProduto,STR0021) //"Nao existe moeda definida para o produto "###"Verifique produto"
			ELSE
				cMoeda 		:= "SM2->M2_MOEDA" + cMoedaProd
				nValMoeda 	:= &cMoeda
				
				IF nValMoeda==0
					lRet := .F.
					MsgAlert(STR0022 + cMoedaProd + STR0023 + dtoc(dDatabase),STR0024) //"Nao existe valor para a moeda "###"Verifique moedas"
				ELSE
					
					IF lValDia==.T.
						nValSaca := nValMoeda
						oValSaca:refresh()
					ENDIF
					
					// Atualiza vetor
					U_NFAbertas(cFornece,cLoja,cProduto,nQuant,dDtaIni,dDtaFim)
					
				ENDIF
			ENDIF
		ELSE
			lRet := .F.
			MsgAlert(STR0022 + cMoedaProd + STR0023 + dtoc(dDatabase),STR0024) //"Nao existe valor para a moeda "###"Verifique moedas"
		ENDIF
		
		// mad 19/08/04
	Else
		
		// Atualiza vetor
		U_NFAbertas(cFornece,cLoja,cProduto,nQuant,dDtaIni,dDtaFim,nIndPH)
		
		// Variáveis para cálculo da médias dos PHs das NFE x Romaneios
		If !AllTrim(Upper(ReadVar())) == Upper("nQuant")
			
			DbSelectArea("SM2") // MOEDAS
			DbSetOrder(1) //M2_DATA
			IF SM2->(DbSeek(dDatabase))
				
				IF cMoedaProd=="0"
					lRet := .F.
					MsgAlert(STR0020+cProduto,STR0021) //"Nao existe moeda definida para o produto "###"Verifique produto"
				ELSE
					cMoeda 		:= "SM2->M2_MOEDA" + cMoedaProd
					nValMoeda 	:= &cMoeda
					
					IF nValMoeda==0
						lRet := .F.
						MsgAlert(STR0022 + cMoedaProd + STR0023 + dtoc(dDatabase),STR0024) //"Nao existe valor para a moeda "###"Verifique moedas"
					ELSE
						If nIndPH >= GetMV("MV_PHIDEAL")
							nValSaca := nValMoeda
						Else
							nValSaca := Round((nIndPH * nValMoeda)/GetMV("MV_PHIDEAL"),nArred)
						EndIf
						oValSaca:refresh()
					EndIf
				EndIf
				
			ELSE
				lRet := .F.
				MsgAlert(STR0022 + cMoedaProd + STR0023 + dtoc(dDatabase),STR0024) //"Nao existe valor para a moeda "###"Verifique moedas"
			ENDIF
		EndIf
	EndIf
ENDIF

Return (lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UCondFor ³ Autor ³ Choite                ³ Data ³22/03/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a condicao de pgto padrao do fornecedor            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ UCondFor(Void)                                      		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ (COL_GRA) Retornar cod.pagto. do fornecedor             	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER FUNCTION UCondFor()
LOCAL aArea := getarea()

if empty(cCond)
	cCond := POSICIONE("SA2",1,XFILIAL("SA2")+cFornece+cLoja,"A2_COND")
	oCond:refresh()
endif

// MAD - 06/08/04
if empty(cNatur)
	cNatur:= POSICIONE("SA2",1,XFILIAL("SA2")+cFornece+cLoja,"A2_NATUREZ") // MAD - 06/08/04
endif
cTipoCli := SA2->A2_TIPO

RestArea(aArea)
Return (Nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NFAbertas³ Autor ³ Choite                ³ Data ³22/03/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica as notas com saldo para o fornecedor/produto      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ NFAbertas(ExpC1,ExpC2,ExpC3,ExpN1,ExpD1,ExpD2,ExpN2)       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Cod.do Fornecedor                                  ³±±
±±³          ³ ExpC2 = Cod.da Loja                                        ³±±
±±³          ³ ExpC3 = Cod.do Produto                                     ³±±
±±³          ³ ExpN1 = Quantidade informada do complemento                ³±±
±±³          ³ ExpD1 = Data Inicial                                       ³±±
±±³          ³ ExpD2 = Data Final                                         ³±±
±±³          ³ ExpN2 = PH (somente para Trigo)                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno  ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Template de Cooperativa de Graos - COL                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER FUNCTION NFAbertas(pFornece,pLoja,pProduto,pQuant,dDtaIni,dDtaFim,nIndPH)

LOCAL aArea := getarea()
local cSerieFix:= substr(GETMV("MV_FIXSER"),1,3)          // SERIE DA NOTA A FIXAR
LOCAL cSql
Local nPRoyal	:= 0

DEFAULT nIndPH	:= 0

cSql := "SELECT "
cSql += "SE2.E2_NUM,SE2.E2_VALOR,SE2.E2_SALDO,SE2.E2_SDDECRE, "
cSql += "SD1.D1_FORNECE,SD1.D1_LOJA,SD1.D1_ITEM,SD1.D1_UM,SD1.D1_SEGUM,SD1.D1_VUNIT,SD1.D1_SERIE "
cSql += "FROM "
cSql += RetSqlName("SE2") + " SE2,"
cSql += RetSqlName("SD1") + " SD1 "
cSql += "WHERE "
cSql += "SE2.E2_FILIAL='" + XFILIAL("SE2") + "' AND "
cSql += "SD1.D1_FILIAL='" + XFILIAL("SD1") + "' AND "
cSql += "SE2.D_E_L_E_T_<>'*' AND "
cSql += "SD1.D_E_L_E_T_<>'*' AND "
cSql += "SE2.E2_TIPO='PR ' AND "
cSql += "SE2.E2_SALDO>0 AND "
cSql += "SE2.E2_FORNECE='" + pFornece + "' AND "
cSql += "SE2.E2_LOJA='" + pLoja + "' AND "
cSql += "SD1.D1_COD='" + pProduto + "' AND "
cSql += "SE2.E2_FORNECE=SD1.D1_FORNECE AND "
cSql += "SE2.E2_LOJA=SD1.D1_LOJA AND "
cSql += "SE2.E2_NUM=SD1.D1_DOC AND "
cSql += "SD1.D1_SERIE<>'" + cSerieFix + "' AND " // pata nao pegar a o item da fixax
cSql += "SD1.D1_DTDIGIT BETWEEN '"+DtoS(dDtaIni)+"' AND '"+DtoS(dDtaFim)+"'"
cSql += "ORDER BY SE2.E2_EMISSAO,SE2.E2_NUM"


If (ExistBlock("SGTRAN02"))
	cSql := ExecBlock("SGTRAN02",.F.,.F.,{pFornece,pLoja,pProduto,cSql,pQuant,dDtaIni,dDtaFim})
EndIf
cSql := ChangeQuery(cSql)

dbUseArea( .T., "TOPCONN", TCGenQry(,,cSql), "NF", .F., .T.)
TCSetField("NF", "E2_VALOR"  , "N", TamSx3("E2_VALOR")[1], TamSx3("E2_VALOR")[2])
TCSetField("NF", "E2_SALDO"  , "N", TamSx3("E2_SALDO")[1], TamSx3("E2_SALDO")[2])
TCSetField("NF", "E2_SDDECRE"  , "N", TamSx3("E2_SDDECRE")[1], TamSx3("E2_SDDECRE")[2])
TCSetField("NF", "D1_VUNIT"  , "N", TamSx3("D1_VUNIT")[1], TamSx3("D1_VUNIT")[2])

dbGoTop()
IF Eof()
	aNotas 		:= {{space(6),0,0,0," "," "," ",0," ",0}}
	MsgAlert(STR0074,STR0025) //"Nao existem notas em aberto"###"ATENÇÃO"
ELSE
	aNotas 		:= {}
	nSaldoGer	:= 0
	While !eof()
		nPRoyal := 0
		LEW->(dbSetOrder(1))
		If LEW->(dbSeek(xFilial("LEW")+NF->E2_NUM+NF->D1_SERIE+NF->D1_FORNECE+NF->D1_LOJA+pProduto))
			LBT->(dbSetOrder(6))
			If LBT->(dbSeek(xFilial("LBT")+LEW->LEW_ROMANE))
				If nIndPH > 0 .And. LBT->LBT_PH <> nIndPH
					dbSelectArea("NF")
					dbSkip()
					Loop
				Endif
				nPRoyal := LBT->LBT_PROYAL
			Endif
		Endif
		nCompl := 0
		nSaldo := round (NF->E2_SALDO*SB1->B1_CONV,0) 
		If (ExistBlock("SGTRAN01"))
			nSaldo := ExecBlock("SGTRAN01",.F.,.F.,{NF->E2_NUM,NF->D1_SERIE,NF->D1_ITEM,NF->D1_FORNECE,NF->D1_LOJA,nSaldo})
		EndIf
		nSaldoGer += nSaldo
		IF pQuant>0
			nCompl := IF(nSaldo>=pQuant,pQuant,nSaldo)
			pQuant -= nCompl
		ENDIF
		
		AADD(aNotas,{NF->E2_NUM,NF->E2_VALOR*SB1->B1_CONV,nSaldo,nCompl,NF->D1_ITEM,NF->D1_UM,NF->D1_SEGUM,NF->D1_VUNIT,NF->D1_SERIE,nPRoyal})
		
		DbSkip()
	EndDo
	IF pQuant>0
		MsgAlert(STR0026,STR0025) //"Saldo em aberto não é suficiente para quantidade solicitada"###"ATENÇÃO"
	ENDIF
	
	oSaldoGer:refresh()
	
ENDIF
dbSelectArea("NF")
dbCloseArea()

oLbox:SetArray(aNotas)
oLbox:bLine := { || { aNotas[oLbox:nAt,1],;
transform(aNotas[oLbox:nAt,2],PesqPict("SD1","D1_QTDCOMP")),;
transform(aNotas[oLbox:nAt,3],PesqPict("SD1","D1_QTDCOMP")),;
transform(aNotas[oLbox:nAt,4],PesqPict("SD1","D1_QTDCOMP")),;
transform(aNotas[oLbox:nAt,10],PesqPict("SD1","D1_QTDCOMP")) } }
oLbox:refresh()
RestArea(aArea)

Return (.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Mia14TudOK ³Autor ³ Choite                ³ Data ³22/03/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida dados                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Mia14TudOK(ExpC1)                                  		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Tipo do produto, transgenico ou nao (B1_TRANSGE)   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.                                              	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Template COL_GRA							            	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION Mia14TudOK(cTransge)

LOCAL lRet   := .T.
LOCAL aDados := {}
LOCAL cCampo
LOCAL k	     := 0
aadd(aDados,{"cFornece",STR0027}) //"Codigo do Fornecedor"
aadd(aDados,{"cLoja",STR0028}) //"Loja do Fornecedor"
aadd(aDados,{"cProduto",STR0029}) //"Codigo do Produto"
aadd(aDados,{"cCond",STR0030}) //"Condicao de Pagamento"
aadd(aDados,{"cNatur",STR0031}) // MAD - 06/08/04 //"Natureza"
aadd(aDados,{"cTes",STR0012}) //"TES"

If Empty(dDtaIni) .Or. Empty(dDtaFim)
	MsgAlert(STR0032) //"É necessário que seja informada a data inicial e data final da safra."
	lRet := .F.
EndIf

If cTransge == "2"
	
	dbSelectArea("LBU")		
	dbSetOrder(3)
	dbSeek(xFilial("LBU")+cCodSafra)
		
	dbSelectArea("SA2")
	dbsetorder(1)
	If dbSeek(xFilial("SA2")+LBU->LBU_FORNTR+LBU->LBU_LOJATR)
		cFornTrans := LBU->LBU_FORNTR
		cLojaTrans := LBU->LBU_LOJATR
	Else
		MsgAlert("É necessário informar o cód.do Fornecedor de Transgênicos no cadastro da Safra.")
		lRet := .F.
	Endif

Else
	cFornTrans	:= CriaVar("F1_FORNECE",.F.)
	cLojaTrans	:= CriaVar("F1_LOJA",.F.)
EndIf

If lRet
	FOR k := 1 TO len(aDados)
		cCampo := aDados[k,1]
		IF empty(&cCampo)
			MsgStop(aDados[k,2] + STR0033,STR0025) //" em branco"###"ATENCAO"
			lRet := .F.
			Exit
		ENDIF
	NEXT
	
	If lRet .And. (ExistBlock("SGTRAN04"))
		lRet := ExecBlock("SGTRAN04",.F.,.F.)
	EndIf
EndIf

Return (lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GeraNota ³ Autor ³ Choite                ³ Data ³22/03/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera a nota                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Geranota(Void)                                      		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                               	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Template COL_GRA							            	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION GeraNota()

LOCAL aCabNFE 	 := {}
LOCAL aIteTempNFE:= {}
LOCAL aItens     := {}
LOCAL cNFiscal
LOCAL cSerie
LOCAL nVal1UM
LOCAL nD1_TOTAL
Local nArredVUni:= TamSx3("D1_VUNIT")[2]
Local nArredVTot:= TamSx3("D1_TOTAL")[2]
Local lContinua	:= .T.
Local nI		:= 0
Local k			:= 0
Local nVTKITPG	:= (nQTKITPG * nVUKITPG) // Valor Total dos Kits
Local nVTKITPGUT:= nVTKITPG				 // Valor Total dos Kits Utilizado
Local nVIKITPG 	:= 0 //  Valor do Kit utilizado no item
Local nDesc	   	:= CRIAVAR("D1_VALDESC",.F.)
Local nPerc	   	:= 0
Local nVRoyalt 	:= CRIAVAR("D1_VROYALT",.F.)
Local nVRoyalTot:= CRIAVAR("D1_VROYALT",.F.) // V.Total Royalty
Local nSIFORNUT	:= 0  // Qtde. do Saldo Forn.TR. Utilizada no Item
Local nSPFORNUT	:= If(nQuant>nSFORNTR,nSFORNTR,nQuant)  // Saldo possivel a utilizar
Local cChaveSF1	:= ""
Local cPrefixo
Local cNatureza
Local cParcela
Local aAreaLKT  := LKT->(GetArea())
Local nDec		:= MsDecimais(1)

Private nPosSE2

IF SB1->B1_TIPCONV == "M"
	nVal1UM := Round(nValSaca * SB1->B1_CONV,nArredVUni)
ELSE
	nVal1UM := Round(nValSaca / SB1->B1_CONV,nArredVUni)
ENDIF

nSRFORNUT:= 0 

cA100For:= cFornece
aCols := {}

//IF SubStr(OMAINWND:OBAR:CMSGDEF,5,1) <= "6"
//	lContinua := A103NumNF(@cNFiscal,@cSerie,.t.) // Existe no ambiente do cliente (AP7) REVER COM A SEMENTES GUERRA NESTA VERSAO(MP811)
//ELSE

lContinua := NfeNextDoc(@cNFiscal,@cSerie,.t.)
cNFiscal := PADR(cNFiscal,TamSx3("F1_DOC")[1])

//ENDIF
If ValType( lContinua ) <> "L" .Or. Empty(cNFiscal)
	lContinua := .F.
EndIf	

If lContinua
	// **** GRAVACAO DA NOTA *****
	aCabNFE 	:= {}
	aadd(aCabNFE,{"F1_TIPO"  	,"C"		,Nil})
	aadd(aCabNFE,{"F1_ESPECIE"	,"NFE"		,Nil})
	aadd(aCabNFE,{"F1_DOC"  	,cNFiscal	,Nil})
	aadd(aCabNFE,{"F1_SERIE"	,cSerie		,Nil})
	aadd(aCabNFE,{"F1_FORMUL"	,"S"		,Nil})
	aadd(aCabNFE,{"F1_EMISSAO"	,ddataBase	,Nil})
	aadd(aCabNFE,{"F1_FORNECE"	,cFornece	,Nil})
	aadd(aCabNFE,{"F1_LOJA"  	,cLoja	 	,Nil})
	aadd(aCabNFE,{"F1_COND"		,cCond		,Nil})
	cChaveSF1:= cNFiscal+cSerie+cFornece+cLoja
	
	aItens := {}
	nItem := 0
	FOR K := 1 To Len(aNotas)
		IF aNotas[k,4]<>0
			nD1_TOTAL := Round((nVal1UM - aNotas[k,8]) * aNotas[k,4],nArredVTot)

			If nD1_TOTAL <= 0
				MsgAlert(STR0035+aNotas[k,1]+" "+; //"Não será gerada nota de complemento para a nota "
				aNotas[k,9]+STR0036+aNotas[k,5]+STR0037+; //", pois para o item "###" foi cobrado o valor de "
				AllTrim(Str(aNotas[k,8]))+STR0038+; //" por Kg, que eh superior ou igual ao valor "
				STR0039) //"informado para geração da nota de complemento."
				Loop
			EndIf

			// calculo do desconto 1: Valor do ROYALTY (vinculados a NFE/romaneio)
			If nSPFORNUT >= aNotas[k,4]
			   nSIFORNUT := aNotas[k,4] 
			   nSPFORNUT -= aNotas[k,4] 
			Else 
			   nSIFORNUT := nSPFORNUT
			   nSPFORNUT := 0
			EndIf
			nSRFORNUT += nSIFORNUT
			
			nVRoyalt := ROUND(( ( aNotas[k,4] - nSIFORNUT ) * nVal1UM ) * ( aNotas[k,10] / 100),nDec)
			nVRoyaltot += nVRoyalt

			nDesc	 := nVRoyalt

			// calculo do desconto 2: KIT (joga para um item da NF)
			nVIKITPG := 0
			If nVTKITPG >0 .And. nVTKITPG < (nD1_Total - nVRoyalt) // Desconto total nao ultrapassa valor do item
				nVIKITPG := nVTKITPG
				nVTKITPG := 0
				nDesc += nVIKITPG
			EndIf
			
			nItem++
			aIteTempNFE := {}
			aadd(aIteTempNFE,{"D1_ITEM"		,StrZero(nItem,TamSx3("D1_ITEM")[1])	,Nil})
			aadd(aIteTempNFE,{"D1_COD"		,cProduto								,Nil})
			aadd(aIteTempNFE,{"D1_UM"		,aNotas[k,6]							,Nil})
			If !Empty(cCodSafra) .And. Localiza(cProduto)
				aadd(aIteTempNFE,{"D1_ENDER"	,Left(LBU->LBU_DESCRI,TamSx3("D1_ENDER")[1]),Nil})
			EndIf
			IF !empty(aNotas[k,7])
				aadd(aIteTempNFE,{"D1_SEGUM"	,aNotas[k,7],Nil})
			ENDIF
			aadd(aIteTempNFE,{"D1_TOTAL"	,nD1_TOTAL		,Nil})
			aadd(aIteTempNFE,{"D1_VALSACA"	,nValSaca		,Nil})
			aadd(aIteTempNFE,{"D1_QTDCOMP"	,aNotas[k,4]    ,Nil})
			aadd(aIteTempNFE,{"D1_EMISSAO"	,ddataBase		,Nil})
			aadd(aIteTempNFE,{"D1_TES"		,cTes			,Nil})
			aadd(aIteTempNFE,{"D1_NFORI"	,aNotas[k,1]	,Nil})
			aadd(aIteTempNFE,{"D1_SERIORI"	,aNotas[k,9]	,Nil})
			aadd(aIteTempNFE,{"D1_ITEMORI"	,aNotas[k,5]	,Nil})
			If nDesc > 0
				nPerc := ( nDesc / nD1_TOTAL ) * 100
				aadd(aIteTempNFE,{"D1_VALDESC"	,nDesc		,Nil})
				aadd(aIteTempNFE,{"D1_DESC"		,nPerc		,Nil})
			EndIf
			aadd(aIteTempNFE,{"D1_SFORNUT"	,nSIFORNUT	,Nil})  // Pode ter utilizado saldo e valor royalt = 0
			If nVRoyalt > 0
				aadd(aIteTempNFE,{"D1_VROYALT"	,nVRoyalt	,Nil})   // destaca para gerar titulo c/ royalty
    		EndIf

			AAdd(aItens,aIteTempNFE)
		ENDIF
	NEXT

	If QtdComp(nVTKITPG) > 0 
		MsgAlert("Valor da Nota insuficiente para cobrança dos Kits em "+LTRIM(TRANSF(nVTKITPG,PesqPict("SD1","D1_VUNIT")))+". Selecione qtde.menor de Kits p/ a NF")	
	Else	

		If !Empty(aItens)

			BEGIN TRANSACTION
			
			//Chamada do MATA103 (Nota Fiscal de Entrada)
			lMsHelpAuto := .t.
			lMsErroAuto := .f.   	
			
			MSExecAuto({|x,y| MATA103(x,y)},aCabNFE,aItens,3)
			If lMsErroAuto
				MostraErro()
				DisarmTransaction()
				Break
			Endif
			
			If (ExistBlock("SGTRAN03"))
				ExecBlock("SGTRAN03",.F.,.F.)
			EndIf
			
			END TRANSACTION

			// se gerou nota complementar
			If !lMsErroAuto

				nPosSE2 := SE2->(RecNo())

				dbSelectArea("SF1")
				aAreaSF1 := GetArea()
				dbSetOrder(1) 
				If dbSeek(xFilial("SF1")+cChaveSF1)
					If SF1->(FieldPos("F1_SFORNTR")) > 0 .And. SF1->(FieldPos("F1_QTKITPG")) > 0 .And.;
						SF1->(FieldPos("F1_VUKITPG")) > 0 .And. SF1->(FieldPos("F1_FORNTR")) > 0 .And.;
						SF1->(FieldPos("F1_LOJATR")) > 0
						RecLock("SF1",.F.)
						SF1->F1_SFORNTR := nSFORNTR	
						SF1->F1_FORNTR  := cFornTrans
						SF1->F1_LOJATR  := cLojaTrans
						If nQTKITPG > 0
							SF1->F1_QTKITPG := nQTKITPG
							SF1->F1_VUKITPG := nVUKITPG
						EndIf
						MsUnlock()
					EndIf

				EndIf
	            
				// Gravacao do Titulo Fornecedor Transgenico (Ex.:Monsanto)
				If QtdComp(nVRoyalTot) > 0
					nNovoValor := 0 // para resolver problema do PE a103vla da v710
	
					dbSelectArea("SA2")
					dbsetorder(1)
					If dbSeek(xFilial("SA2")+cFornTrans+cLojaTrans)
	
					   cPrefixo	 := IIf(Empty(SF1->F1_PREFIXO),&(SuperGetMV("MV_2DUPREF")),SF1->F1_PREFIXO)
					   // cNatureza := MaFisRet(,"NF_NATUREZA")
					   cNatureza := SA2->A2_NATUREZ
					   cParcela	 := StrZero(1,LEN(SE2->E2_PARCELA))

					   A050ManSE2(,SF1->F1_DOC,cPrefixo,MVNOTAFIS,cParcela,nVRoyalTot,0,SA2->A2_COD,SA2->A2_LOJA,;  
									  cNatureza,1,SA2->A2_COND ,"",dDataBase, , Nil , , cFilAnt)
			    	EndIf
				EndIf

				// Atualiza KITS
				If ! Empty(aGrvKit)
					dbSelectArea("LKT")
					If Empty(aAreaLKT)
						aAreaLKT := GetArea()
					EndIf
					dbSetorder(2)
					For nI := 1 To Len(aGrvKit)
						If aGrvKit[nI,1]
							If MsSeek(xFilial("LKT")+cFornece+cLoja+aGrvKit[nI,2]+aGrvKit[nI,3],.F.)
								Reclock("LKT",.F.)
								LKT->LKT_DOC    := cNFISCAL
								LKT->LKT_SERIE  := cSERIE
								LKT->LKT_QKITPG := 1
								MsUnlock()
							EndIf		
						EndIf		
					Next
				EndIf
				If nSFORNTR > 0
					MsgAlert("Saldo Atual do Fornecedor de Transgênico = "+LTRIM(TRANSF(nSFORNTR-nSRFORNUT,PesqPict("SF1","F1_SFORNTR"))))	
        		EndIf

				// *****  Visualizacao da nota gerada
				aRotina 	:= {{ OemToAnsi(STR0040),"AxPesqui"    , 0 , 1},; //"Pesquisar"
								{ OemToAnsi(STR0041),"A103NFiscal" , 0 , 2}}	//"Visualizar"
				INCLUI 		:= .F.
				ALTERA		:= .F.
				l103Auto	:= .F.
				A103NFiscal("SF1",SF1->(RecNo()),1)
				
				
				// ***** Chama rotina de impressao de nota
				If FindFunction("SGFAT02")
					U_SGFAT02("AUTO")
				EndIf
				
				//***** Chama Compensacao Carteiras
				DbSelectArea("SE2")
				FINA450()
				
				// ***** Chama rotina de baixa dos titulos
				DbSelectArea("SE2")
				DbGoTo(nPosSE2)
				IF SE2->E2_SALDO>0
					BaixaTit()
				ELSE
					// E2_IDENTEE NUMERO DA IDENT.
					MsgAlert(STR0075,if(!empty(SE2->E2_IDENTEE),STR0076,STR0025)) // "Titulo com saldo zero"
				ENDIF
			EndIf
		EndIf
	EndIf
EndIf

Return (Nil)
       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ BaixaTit ³ Autor ³ Choite                ³ Data ³24/05/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Baixa Titulo                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ BaixaTit(Void)                                      		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                               	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Template COL_GRA							            	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION BaixaTit()

Local bCampo   := { |nCPO| Field(nCPO) }
Local aCheques
Local cDbfTemp
Private aTELA[0][0],aGETS[0]
Private AHEADER := {}, ACOLS := {}
cAliasGet := "SZZ"
nOpcG := 3

// Cria arquivo temporario
aCheques := {{"NUMCH"  ,"C",15,0},{"VALCH" ,"N",12,2},{"PRECH" ,"D",8,0},{"TMP_OK" ,"C",1,0}}
aRotina  := {{ "" ,'', 0 , 1},{ "" ,'', 0 , 2},{ "" ,'', 0 , 3},{ "" ,'', 0 , 4, 2},{ "" ,'', 0 , 5, 1} }

cDbfTemp := CriaTrab(aCheques,.T.)
DbUseArea(.T.,,cDbfTemp,"CHE",.F.,.F.)

DbSelectArea("CHE")
DbGoTop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria aHeader e aCols da GetDados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeader := {}
nUsado  := 5
Aadd(aHeader,{ STR0042	,"NUMCH" , "@!"    ,15, 0,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá", "C", "CHE", "V", "", "ÇÇ" } ) //"Num.Cheque"
Aadd(aHeader,{ STR0043	,"VALCH" , "@E 9,999,999.99"    ,12, 2,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá", "N", "CHE", "V", "", "ÇÇ" } ) //"Valor"
Aadd(aHeader,{ STR0044  ,"prech" , "@D"   ,08, 0,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá", "D", "CHE", "V", "", "ÇÇ" } ) //"Pre.Data"
Aadd(aHeader,{ " " 		,"TMP_OK", "!"    ,1, 0,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá", "C", "JUR", "V", "", "ÇÇ" } )

dbSelectArea("CHE")
AAdd(aCols, {SPACE(15),0, ctod(space(8))," " ,.F.})
If Len(aHeader) > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa a Modelo 3                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cTitulo       :=OemToAnsi(STR0045) //"Cheques a Pagar"
	cAliasGetd    :=cAliasGet
	cLinOk        :="AllwaysTrue()"
	cTudOk        :="U_TCOMP()"
	cFieldOk      :="U_FCOMP()"
	cDelOK        :="U_DCOMP()"
	nLinhas       := 99
	nOpca := 0
	M->E2_FORNECE	:= SE2->E2_FORNECE
	M->E2_NOMFOR	:= SE2->E2_NOMFOR
	M->E2_NUM		:= SE2->E2_NUM
	M->E2_SALDO		:= SE2->E2_SALDO
	M->E2_SDDECRE	:= SE2->E2_SDDECRE
	nSaldoRest		:= SE2->E2_SALDO 	- SE2->E2_SDDECRE  // saldo restante
	cBanco  := space(3)
	cAgencia:= space(5)
	cConta  := space(10)
	cNumCheque      := space(15)
	_aProd    := {STR0046,STR0047,STR0048,STR0049,STR0050,STR0051,STR0052,STR0053,STR0054,STR0055,""} //"Soja"###"Milho"###"Trigo"###"Triticale"###"Feijao"###"Soja/Semente"###"Milho/Semente"###"Trigo/Semente"###"Tritic/Semente"###"Feijao/Semente"
	cTpProd	  := " "
	
	DEFINE MSDIALOG oDlg TITLE cTitulo From 9,0 to 31,80	of oMainWnd
	@ 020,010 SAY OemtoAnsi(STR0002) OF oDlg PIXEL COLOR CLR_BLUE //"Fornecedor"
	@ 020,040 MSGET oFornece VAR M->E2_FORNECE PICTURE "@!" SIZE 40,4 OF oDlg PIXEL COLOR CLR_BLACK When .f.
	@ 020,065 MSGET oNomFor  VAR M->E2_NOMFOR PICTURE "@!" SIZE 100,4 OF oDlg PIXEL COLOR CLR_BLACK When .f.
	@ 020,210 SAY OemtoAnsi(STR0056) OF oDlg PIXEL COLOR CLR_BLUE //"Tp Prod."
	@ 020,240 MSCOMBOBOX oTpProd VAR cTpProd SIZE 40,50 COLOR CLR_BLACK ITEMS _aProd OF oDlg PIXEL
	
	@ 035,010 SAY OemtoAnsi(STR0057) OF oDlg PIXEL COLOR CLR_BLUE //"Titulo"
	@ 035,040 MSGET oNum VAR M->E2_NUM PICTURE "@!" SIZE 40,4  OF oDlg PIXEL COLOR CLR_BLACK When .f.
	@ 035,110 SAY OemtoAnsi(STR0016) OF oDlg PIXEL COLOR CLR_BLUE //"Saldo"
	@ 035,140 MSGET oSaldoRest VAR nSaldoRest PICTURE "@E 999,999.99" SIZE 40,4  OF oDlg PIXEL COLOR CLR_BLACK When .f.
	@ 035,210 SAY OemtoAnsi(STR0034) OF oDlg PIXEL COLOR CLR_BLUE // "N.Pri.Ch"
	@ 035,240 MSGET oNumCheque VAR cNumCheque PICTURE "@!" valid NAOVAZIO(cNumCheque) .AND. ValiPriNum() SIZE 40,4  OF oDlg PIXEL COLOR CLR_BLACK
	
	@ 050,010 SAY OemtoAnsi(STR0058) OF oDlg PIXEL COLOR CLR_BLUE //"Banco"
	@ 050,040 MSGET oBanco VAR cBanco PICTURE "@!" valid NAOVAZIO(cbanco) .and. existcpo("SA6",cBanco,1) F3 "SA6" SIZE 10,4  OF oDlg PIXEL COLOR CLR_BLACK
	@ 050,110 SAY OemtoAnsi(STR0059) OF oDlg PIXEL COLOR CLR_BLUE //"Agencia"
	@ 050,140 MSGET oAgencia VAR cAgencia PICTURE "@!" valid existcpo("SA6",cBanco+cAgencia,1) .or. empty(cAgencia) SIZE 40,4  OF oDlg PIXEL COLOR CLR_BLACK  When .f.
	@ 050,210 SAY OemtoAnsi(STR0060) OF oDlg PIXEL COLOR CLR_BLUE //"Conta"
	@ 050,240 MSGET oConta VAR cConta PICTURE "@!" VALID existcpo("SA6",cBanco+cAgencia+cConta,1) .or. empty(cConta) SIZE 40,4  OF oDlg PIXEL COLOR CLR_BLACK  When .f.
	oGetDados := MsGetDados():New(065,1,165,315,nOpcG,cLinOk,cTudOk   ,"",.T.,,,,nLinhas,cFieldOk,,,CDELOK,oDlg)
	oGetDados:oBrowse:bChange     := {|| U_SeqComp() }
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(oGetDados:TudoOk().And.obrigatorio(aGets,aTela),oDlg:End(),.f.),nOpca := 1},{|| oDlg:End(),nOpca := 2 }) CENTER
Endif

IF nOpca==1
	ExecBaixa()  // Baixa titulos
	
	FINR480()    // Chama impressao de cheques
ENDIF

DbSelectArea("CHE")
DbCloseArea()
FErase((cDbfTemp))

Return (Nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SeqComp  ³ Autor ³ Choite                ³ Data ³24/05/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria sequencia automaticamente na GETDADOS                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SeqComp(Void)                                      		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                               	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Template COL_GRA							            	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function SeqComp()

if type("aCols[n,1]") # "U"
	If empty(aCols[n,1])
		IF n<>1       //cNumero := Soma1(cNumero)
			//M->NUMCH     := StrZero(Val(aCols[len(aCols)-1,1]) + 1,len(alltrim(cNumCheque))) //StrZero(val(aCols[len(aCols)-1,1])+1,len(alltrim(cNumCheque)))
			M->NUMCH     := soma1(aCols[len(aCols)-1,1])
			aCols[n,1]   := M->NUMCH
			M->PRECH     := ctod(space(8)) //StrZero(val(aCols[len(aCols)-1,1])+1,len(alltrim(cNumCheque)))
			aCols[n,3]   := M->PRECH
			oGetDados:oBrowse:Refresh()
		ENDIF
	Endif
endif
Return (Nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ValiPriNum³ Autor ³ Choite                ³ Data ³24/05/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Preenche numero dos cheques se alterar o primeiro numero	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ValiPriNum(Void)                                   		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                               	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Template COL_GRA							            	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION ValiPriNum()

LOCAL k
LOCAL cNumCH := alltrim(cNumCheque)

FOR k:= 1 to len(aCols)
	aCols[k,1]	:= cNumCH
	cNumCH	:= soma1(cNumCH)
NEXT
oGetDados:oBrowse:Refresh()
Return (.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ TComp    ³ Autor ³ Choite                ³ Data ³24/05/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consiste dados (TudoOK)                               	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TComp(Void)		                                   		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.		                                       	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Template COL_GRA							            	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER FUNCTION TCOMP()

LOCAL lRet := .T.
LOCAL nTotCheque := 0
LOCAL _x

IF empty(cNumCheque)
	Alert(STR0061) //"Numero do primeiro cheque não foi informado"
	lRet := .F.
ENDIF
IF empty(cBanco)
	Alert(STR0062) //"Banco não foi informado"
	lRet := .F.
ENDIF
IF empty(cTpProd)
	Alert(STR0063) //"Tipo do produto não foi informado"
	lRet := .F.
ENDIF

IF lRet
	
	FOR _x:= 1 TO len(acols)
		nTotCheque += acols[_x,aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="VALCH"})]
		IF lRet .and. acols[_x,aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="VALCH"})]==0
			Alert(STR0064) //"Alguns valores de cheque não foram informados"
			lRet := .F.
		ENDIF
		IF lRet .and. empty(acols[_x,aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="PRECH"})])
			Alert(STR0065) //"Algumas datas de cheque não foram informadas"
			lRet := .F.
		ENDIF
	NEXT
	
	IF nTotCheque#(M->E2_SALDO-M->E2_SDDECRE) .AND. nTotCheque#0
		ALERT(STR0066 + alltrim(transform(M->E2_SALDO-M->E2_SDDECRE,"@E 999,999,999.99")) + STR0067 +  alltrim(transform(nTotCheque,"@E 999,999,999.99"))) //"O valor a ser pago "###" nao confere com a soma dos cheques "
		lRet := .F.
	ENDIF
	
ENDIF

Return (lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FComp    ³ Autor ³ Choite                ³ Data ³25/05/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consiste dados (FieldOK)                              	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FComp(Void)		                                   		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.		                                       	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Template COL_GRA							            	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER FUNCTION FCOMP()

Local lRet := .T.

IF READVAR()=="M->NUMCH"
	SEF->(dbSetOrder(1))
	If SEF->( dbSeek(xFilial("SEF")+cBanco+cAgencia+cConta+M->NUMCH) )
		MsgAlert(cBanco+"/"+alltrim(cAgencia)+"/"+alltrim(cConta) + "/"+M->NUMCH,STR0068) //"Banco/Agencia/Conta/Cheque já existe"
		lRet := .F.           // PARA PODER ALTERAR QDO ACABA O FORMULARIO
	Endif
ENDIF

IF lRet .And. READVAR()=="M->PRECH"
	If M->PRECH<dDataBase
		Alert(STR0069) //"Data de pre-data não pode ser menor que a database"
		lRet := .F. 
	Else
		oGetDados:oBrowse:GoLeft()
	Endif
ENDIF

IF lRet .And. READVAR()=="M->VALCH"
	
	SEF->(dbSetOrder(1))
	If SEF->( dbSeek(xFilial("SEF")+cBanco+cAgencia+cConta+acols[n,1]) )
		MsgAlert(cBanco+"/"+alltrim(cAgencia)+"/"+alltrim(cConta) + "/"+acols[n,1],STR0068) //"Banco/Agencia/Conta/Cheque já existe"
		lRet := .F. 
	Endif
	
	IF lRet .And. (nSaldoRest + acols[n,2] - M->VALCH)<0
		Alert(STR0070) //"Saldo insuficiente para gerar o cheque"
		lRet := .F. 
	ENDIF
	If lRet
		nSaldoRest := nSaldoRest + acols[n,2] - M->VALCH
		oSaldoRest:refresh()
	EndIf
	
ENDIF

Return (lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ExecBaixa³ Autor ³ Choite                ³ Data ³24/05/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Baixa titulo                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExecBaixa(Void)		                                   	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum			                                       	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Template COL_GRA							            	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION ExecBaixa()

Local k
Local aAreaSE2 := SE2->(GetArea())

BEGIN TRANSACTION

FOR k:=1 to len(acols)
	
	aBaixa := {{"E2_PREFIXO"	 	,SE2->E2_PREFIXO,Nil},;
	{"E2_NUM"		,SE2->E2_NUM       ,Nil},;
	{"E2_PARCELA"	,SE2->E2_PARCELA   ,Nil},;
	{"E2_TIPO"	    ,SE2->E2_TIPO      ,Nil},;
	{"E2_FORNECE"	,SE2->E2_FORNECE   ,Nil},;
	{"E2_LOJA"		,SE2->E2_LOJA	   ,Nil},;
	{"AUTMOTBX"	    ,"NOR"             ,Nil},;
	{"AUTBANCO"	    ,cBanco			   ,Nil} ,;
	{"AUTAGENCIA"	,cAgencia		   ,Nil},;
	{"AUTCONTA"	    ,cConta		       ,Nil},;
	{"AUTDTBAIXA"	,acols[k,3]        ,Nil},;
	{"AUTCHEQUE"	,acols[k,1]    ,Nil},;
	{"AUTHIST"	    ,STR0071,Nil},; //'Baixa Automatica'
	{"AUTVLRPG"		,acols[k,2]	   ,Nil }}
	
	//	{"AUTDTBAIXA"	,dDataBase         ,Nil},; para baixar e gerar data do cheque na database
	
	lMsErroAuto := .f.
	MSExecAuto({|x,y| fina080(x,y)},ABaixa,3)
	
	If lMsErroAuto
		mostraerro()
		DisarmTransaction()
		break
	EndIf
	
	// Pre-data
	DbSelectArea("SEF")
	U_PredatarT("AUTO",acols[k,3],cTpProd)
	
	RestArea(aAreaSE2)
	
NEXT

END TRANSACTION

Return (Nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ DComp    ³ Autor ³ Choite                ³ Data ³25/05/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Trata delecao de item                                  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DComp(Void)		                                   		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.       	                                      	 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Template COL_GRA							            	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER FUNCTION DCOMP()

LOCAL nTamCol := Len(acols)
LOCAL k       := 0

IF acols[n,nUsado]
	if LEN(ACOLS)>1
		Adel(acols,n)
		aSize(acols,nTamCol-1)
	ELSE
		acols := {}
		aadd(aCols, {SPACE(15),0, ctod(space(8))," " ,.F.})
	ENDIF
	
	//ValiPriNum()
	
	nSaldoRest	:= M->E2_SALDO - M->E2_SDDECRE
	FOR k:= 1 TO len(acols)
		nSaldoRest := nSaldoRest - acols[k,2]
	NEXT
	oSaldoRest:refresh()
	n := 1
	oGetDados:oBrowse:Refresh()
	
ENDIF

Return (.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VldFornece³ Autor ³ Choite                ³ Data ³25/05/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Posiciona o Fornecedor		                           	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VldFornece(ExpC1,ExpC2)								      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Cod.do Fornecedor                                  ³±±
±±³          ³ ExpC2 = Cod.da Loja                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.		                                       	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Template COL_GRA							            	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldFornece(cFornece,cLoja)

Local lRet := .T.

SA2->(dbSetOrder(1))
If cLoja == Nil
	lRet := SA2->(dbSeek(xFilial("SA2")+cFornece))
Else
	lRet := SA2->(dbSeek(xFilial("SA2")+cFornece+cLoja))
EndIf

Return (lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VldProduto³ Autor ³ Choite                ³ Data ³25/05/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Posiciona o Produto e atualiza variaveis                	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VldProduto(ExpC1)									      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Cod.do Produto	                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.		                                       	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Template COL_GRA							            	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldProduto(cProduto,cTransge)

Local lRet := .T.
Local lRetPE := .T.

If Empty(cProduto) .Or. (cProduto <> cProdAnt)
	SB1->(dbSetOrder(1))
	lRet    := SB1->(dbSeek(xFilial("SB1")+cProduto))
	If lRet
		cTpGrao := SB1->B1_GRUPO
		cProdant  := cProduto
		cCodSafra := Space(TamSx3("LBU_CODIGO")[1])
		cTransge  := SB1->B1_TRANSGE
		dDtaIni   := CtoD("  /  /  ")
		dDtaFim   := CtoD("  /  /  ")
		If cTransge<>"2"
			nSFORNTR := 0
			oSFORNTR:refresh()
		EndIf		
		nQTKITPG :=0
		oQTKITPG:refresh()
		oCodSafra:Refresh()
		oDtaIni:Refresh()
		oDtaFim:Refresh()
		If SB1->B1_TRIGO <> "S" .And. nIndPH > 0
			nIndPH := 0
		Endif
	EndIf
EndIf

If (ExistBlock("CACM14PRO"))
	lRetPE := ExecBlock("CACM14PRO",.F.,.F.,{cProduto,lRet})
	If ValType( lRetPE ) == "L" .And. lRet
		lRet := lRetPE
	EndIf
EndIf	

Return (lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VldCond  ³ Autor ³ Choite                ³ Data ³25/05/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Posiciona a Cond.Pagto		                           	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VldCond(ExpC1)										      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Cod.da Condicao Pagto.	                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.		                                       	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Template COL_GRA							            	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldCond(cCond)

Local lRet := .T.

SE4->(dbSetOrder(1))
lRet := SE4->(dbSeek(xFilial("SE4")+cCond))

Return (lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VldTES   ³ Autor ³ Choite                ³ Data ³25/05/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Posiciona a TES      		                           	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VldTES(ExpC1)										      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Cod.da TES            	                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.		                                       	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Template COL_GRA							            	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldTES(cTES)

Local lRet := .T.

SF4->(dbSetOrder(1))
lRet := SF4->(dbSeek(xFilial("SF4")+cTES))

Return (lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VldDataIni³ Autor ³ Choite                ³ Data ³25/05/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida data inicial                                    	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VldDataIni(ExpD1,ExpD2,Expc1)							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1 = Data Inicial                                  	  ³±±
±±³          ³ ExpD2 = Data Final                                         ³±±
±±³          ³ ExpC1 = Cod.da Safra                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.		                                       	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Template COL_GRA							            	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldDataIni(dDataIni,dDtaFim,cCodSafra)

Local lRet := .F.

If Empty(cCodSafra)
	lRet := Iif(!Empty(dDtaFim),(dDtaIni <= dDtaFim),.T.)
	
	If !lRet
		MsgAlert(STR0072) //"A data inicial da safra não pode ser superior a data final"
	EndIf
EndIf

Return (lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VldDataFim³ Autor ³ Choite                ³ Data ³25/05/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida data inicial                                    	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VldDataFim(ExpD1,ExpD2,Expc1)							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1 = Data Final                                    	  ³±±
±±³          ³ ExpD2 = Data Inicial                                       ³±±
±±³          ³ ExpC1 = Cod.da Safra                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.		                                       	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Template COL_GRA							            	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldDataFim(dDataFim,dDtaIni,cCodSafra)

Local lRet := .F.

If Empty(cCodSafra)
	lRet := (dDtaFim >= dDtaIni)
	
	If lRet .And. !Empty(dDtaFim)
		U_UValDia(.T.)
	Else
		MsgAlert(STR0073) //"A data final da safra não pode ser inferior a data inicial"
	EndIf
EndIf

Return (lRet)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VldSafra ³ Autor ³ Choite                ³ Data ³25/05/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Safra                                           	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VldSafra(ExpC1,ExpD1,ExpD2)								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Cod.da Safra                                       ³±±
±±³          ³ ExpD1 = Data Inicial                                  	  ³±±
±±³          ³ ExpD2 = Data Final                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.		                                       	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Template COL_GRA							            	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldSafra(cCodSafra,dDtaIni,dDtafim)

Local lRet := .F.

LBU->(dbSetOrder(3))
lRet := LBU->(dbSeek(xFilial("LBU")+cCodSafra)) .And. (LBU->LBU_TIPOGR == cTpGrao)
If lRet
	dDtaIni := LBU->LBU_INICIO
	dDtaFim := LBU->LBU_FIM
	
	oDtaIni:Refresh()
	oDtaFim:Refresh()
EndIf

Return (lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VldIndPH ³ Autor ³ Choite                ³ Data ³25/05/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida PH                                              	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VldIndPH(ExpC1,ExpN1)									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Cod.do Produto                                     ³±±
±±³          ³ ExpN1 = PH (trigo) 		                              	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.		                                       	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Template COL_GRA							            	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldIndPH(cProduto,nIndPH)

Local lRet := .T.

If !Empty(cProduto)
	SB1->(dbSetOrder(1))
	lRet := SB1->(dbSeek(xFilial("SB1")+cProduto))
	If lRet
		If SB1->B1_TRIGO == "S" .And. nIndPH == 0
			lRet := .F.
		Endif
		oIndPH:Refresh()
	EndIf
EndIf

Return (lRet)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³CACMIP14  ³ Autor ³Ricardo Berti          ³ Data ³ 13/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Selecao dos KITS em Romaneios de Entrada                   ³±±
±±³          ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ T_CACMIP14()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ COL_GRA Cooperativa de Graos                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CACMIP14()

LOCAL _oDlg,oQual
LOCAL oOk := LoadBitmap( GetResources(), "LBOK")
LOCAL oNo := LoadBitmap( GetResources(), "LBNO")
LOCAL cB1_Desc
LOCAL cVarQ      := "  "
LOCAL cCadastro  := OemToAnsi(STR0087) //"SELECAO DE KITS"
LOCAL aAreaAtu   := GetArea()
Local aAreaSB1   := GetArea("SB1")
Local aAreaSA2   := {}
Local nPrcCust   := 0
Local cNFVazia   := CRIAVAR("LKT_DOC",.F.)
Local _TotQtd    := 0
Local _cProdKit  := PadR(GetNewPar("MV_TRANKIT",""),Len(SB1->B1_COD))
Local _Produto
Local _I         := 0
Local _Flag      := .F.
Local cQuery     := ""
Local nDec       := MsDecimais(1)
Local nOpc       := 1
Local lRet       := .T.
Local nMoeda
Local cValid     := ""
Local cItem 
Local cRVarAnt   := ReadVar()
Local cAliasLKT  := GetNextAlias()
Local nDesc		 := 0
Local nPerc      := 0

CHKTEMPLATE("COL")
               
// So executa a rotina a cada nova chamada
If ! ( Type("__lSelKit") == "U" .Or.  !__lSelKit )

	If Empty(_cProdKIT) 
		MsgAlert(OemToAnsi(STR0078)) //"É necessário criar o parâmetro MV_TRANKIT contendo o cód.do produto KIT Teste Transgeníase."
		lRet := .F.		         
	Endif
	
 	If Empty(M->cProduto)
		MsgAlert(OemToAnsi("É necessário selecionar primeiro um produto ..."))
		lRet := .F.		         
	EndIf
 	If Empty(M->cFornece)
		MsgAlert(OemToAnsi("É necessário selecionar primeiro um fornecedor ..."))
		lRet := .F.		         
	EndIf
	
	If lRet
		dbSelectArea("SB1")
		dbSetorder(1)
		If ! MsSeek(xFilial("SB1")+_cProdKit)
			MsgAlert(OemToAnsi(STR0079+_cProdKit +STR0080)) //"O produto (Kit Teste Transgeníase) código "###" não foi encontrado. Favor incluí-lo no cadastro de produtos."
			lRet := .F.		         
		EndIf
		If lRet
			cQuery := "SELECT LKT_ROMANE, LKT_ITEM, LKT_QKITAC, LKT_QKITPG, LKT_PRODUT,"
			cQuery += "LKT_FORNEC, LKT_LOJA  "
			cQuery += "FROM "+RetSqlName("LKT")+" LKT  "  // , " + RetSqlName("SX5") + " SX5 "
			cQuery += "WHERE (LKT.LKT_FILIAL = '" + xFilial("LKT") + "') AND "
			cQuery += "(LKT.LKT_FORNEC = '" + cFornece + "' AND "
			cQuery += "LKT.LKT_LOJA = '" + CLOJA + "') AND "
			cQuery += "(LKT.LKT_DOC = '"+ cNFVazia + "') AND "
			cQuery += "LKT.D_E_L_E_T_<>'*' "
			cQuery += "ORDER BY LKT_ROMANE"
			cQuery := ChangeQuery(cQuery)
			
			dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery),cAliasLKT, .F., .T.)
			TCSetField(cAliasLKT, "LKT_QKITAC"	, "N", TamSx3("LKT_QKITAC")[1]	, TamSx3("LKT_QKITAC")[2])	
			TCSetField(cAliasLKT, "LKT_QKITPG"	, "N", TamSx3("LKT_QKITPG")[1]	, TamSx3("LKT_QKITPG")[2])	
	
			dbGoTop()
			If Eof() 
				MsgAlert(OemToAnsi(STR0081)) //"Não foram encontrados Kits pendentes para o fornecedor."
				lRet := .F.		         
			Endif		
	
			If lRet
				// Inicializa o array aKIT
				aKit := {}                 
				While !Eof()
					_Flag     := .F.      
					_Qtd := (cAliasLKT)->LKT_QKITAC
						
					// procura por romaneio + item
					_Result := aScan(aKit,{ |aVet| aVet[2] == (cAliasLKT)->LKT_ROMANE .And. Trim(aVet[3])==Trim((cAliasLKT)->LKT_ITEM) })
				
					If _Result <> 0
						If aKit[_Result,1]
							_Flag:=.T.
						Endif
				    EndIf
				    	
				    If _Qtd > 0   
				    	If !Empty(aSelKit)
					    	_Result := aScan(aSelKit,{|x| Trim(x[1])==Trim((cAliasLKT)->LKT_ROMANE) .And. Trim(x[3])==Trim((cAliasLKT)->LKT_ITEM) })
					    Else
							_Result := 0
						EndIf
							    
						cB1_Desc := ""
						If _Result == 0
							cB1_Desc := Posicione("SB1",1,xFilial("SB1")+(cAliasLKT)->LKT_PRODUT,"SB1->B1_DESC")
							AADD(aKit,{_Flag,(cAliasLKT)->LKT_ROMANE,(cAliasLKT)->LKT_ITEM,_Qtd,(cAliasLKT)->LKT_QKITPG,(cAliasLKT)->LKT_PRODUT,cB1_Desc,(cAliasLKT)->LKT_FORNEC,(cAliasLKT)->LKT_LOJA})
							AAdd(aSelKit,{(cAliasLKT)->LKT_ROMANE,0,(cAliasLKT)->LKT_ITEM})
						Else                                                                              
							If aSelKit[_Result][2] == 0 .Or. (aSelKit[_Result][2] == n)
								cB1_Desc := Posicione("SB1",1,xFilial("SB1")+(cAliasLKT)->LKT_PRODUT,"SB1->B1_DESC")
								AADD(aKit,{_Flag,(cAliasLKT)->LKT_ROMANE,(cAliasLKT)->LKT_ITEM,_Qtd,(cAliasLKT)->LKT_QKITPG,(cAliasLKT)->LKT_PRODUT,cB1_Desc,(cAliasLKT)->LKT_FORNEC,(cAliasLKT)->LKT_LOJA})
							EndIf
						EndIf
					EndIf		
					
					dbSelectArea(cAliasLKT)
					dbSkip()
				EndDo
	
				dbSelectArea(cAliasLKT)
				
				If Len(aKit) > 0
					// aSort(aKit,,,{|tVet1, tVet2| tVet1[8]+DToC(tVet1[3])+tVet1[2] < tVet2[8]+DToC(tVet2[3])+tVet2[2]})
					
					DEFINE MSDIALOG _oDlg TITLE cCadastro From 145,0 To 500,650 OF oMainWnd PIXEL
					@ 05,010 LISTBOX oQual VAR cVarQ Fields HEADER "",OemToAnsi(STR0082),OemToAnsi(STR0083),OemToAnsi(STR0084),OemToAnsi(STR0085),OemToAnsi(STR0004),OemToAnsi(STR0086) SIZE 300,150 ON DBLCLICK (aKit:=CA710Troca(oQual:nAt,aKit),oQual:Refresh()) ON RIGHT CLICK ListBoxAll(nRow,nCol,@oQual,oOk,oNo,@aKit) NOSCROLL OF _oDlg  PIXEL //"Romaneio"###"Item"###"Qtd.Utilizada"###"Qtde.Kits Pagos"###"Produto"###"Descricao"
					oQual:SetArray(aKit)
					oQual:bLine := { || {If(aKit[oQual:nAt,1],oOk,oNo),aKit[oQual:nAt,2],aKit[oQual:nAt,3],aKit[oQual:nAt,4],aKit[oQual:nAt,5],aKit[oQual:nAt,6],aKit[oQual:nAt,7],aKit[oQual:nAt,8],aKit[oQual:nAt,9]}}
				
					DEFINE SBUTTON FROM 160,245 TYPE 1 ACTION (GrvKit(@_TotQtd),nOpc:=1,_oDlg:End()) ENABLE OF _oDlg
					DEFINE SBUTTON FROM 160,275 TYPE 2 ACTION (nOpc:=2,_oDlg:End()) ENABLE OF _oDlg
				
					ACTIVATE MSDIALOG _oDlg CENTERED
				Endif			
				
				If nOpc == 1    
				    
				    dbSelectArea('SB1')             
				    dbSetOrder(1)
			    	MsSeek(xFilial('SB1')+_cProdKit)                                                                                                         
					nPrcCust	:= SB1->B1_CUSTD
					nMoeda		:= SB1->B1_MCUSTD  
					nPrcCust	:= nPrcCust * RecMoeda(dDataBase, nMoeda)
					If QtdComp(nPrcCust) <= 0
						MsgAlert(OemToAnsi("O Valor do Kit está zerado. Corrija o seu valor (e moeda)."))
						lRet := .F.		         
					EndIf
					If lRet
						M->nVUKitPg	:= nPrcCust
						M->nQTKitPg	:= _TotQtd		
						oQTKITPG:refresh()
					EndIf                                    
					
					// Restaura o valor da variavel __ReadVar
					__ReadVar := cRVarAnt
				EndIf	
			EndIf
		EndIf	             
		dbCloseArea()
	EndIf
	
	If lRet
	                                 
		// Valoriza array aGrvKit, para que ele seja utilizado em outras rotinas.
		If Empty(aGrvKit)
			aGrvKit := aClone(aKit)
		Else
			For _I := 1 To Len(aKit)
			    _Result := aScan(aGrvKit,{|x| Trim(x[2]) == Trim(aKit[_I][02]) .And. x[3]==aKit[_I,3] })					
			    If aGrvKit[_Result][1] <> aKit[_I][01]
			    	aGrvKit[_Result][1] := aKit[_I][01]
			    EndIf
			Next _I	
		EndIf
	EndIf
	
	If !Empty(aAreaSA2)
		RestArea(aAreaSA2)
	EndIf
	
	RestArea(aAreaSB1)
			
	// Restaura area original
	RestArea(aAreaAtu)
EndIf
	
Return(lRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GrvKit   ³ Autor ³Ricardo Berti          ³ Data ³ 13/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza ExpN1 com a soma das qtdes. dos Kits selecionados ³±±
±±³          ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GrvKit(ExpN1)	                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = var. p/ total das qtdes.dos kits selecionados      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ COL_GRA Cooperativa de Graos                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GrvKit(_TotQtd)

Local _I := 0

For _I := 1 To Len(aKit)
	If aKit[_I,1]
		_TotQtd += aKit[_I,4]
	Endif
Next
      
Return Nil
