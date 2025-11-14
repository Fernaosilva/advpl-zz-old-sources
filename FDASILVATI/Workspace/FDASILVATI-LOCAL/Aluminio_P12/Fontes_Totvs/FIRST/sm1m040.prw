#INCLUDE "sm1m040.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "ISAMQry.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM1M040  ³ Autor ³ Marcelo               ³ Data ³ 03-01-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de manutecao de Transacoes Programadas              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM1M040()

	Local cPrefixo	:= AllTrim(SubStr(Upper(GetMV("MV_1M040PR")),1,2)) //Parâmetro fixo em 2 caracteres
	
	Private aRotina := menudef()
	Private lAltera
	Private lVisual
	Private aHeadSDE:= CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")	
	Private N       := 1
	//AxCadastro("SEP",STR0001) //"Transações Programadas"
	
	//Verifica parametro de Prefixo da Transação programada
	//Trata parâmetro do Prefixo, pois tem que estar configurado:
	If Empty(cPrefixo) .Or. Len(cPrefixo) <> 2
	
		HELP(2,"MV_1M04PR",STR0036,STR0037) //"Parâmetro MV_1M040PR não configurado"###"Configure o parâmetro antes de prosseguir"
		Return Nil
		
	EndIf
	
	//Abre o Video de Treinamento da rotina	
	M1M040Video(.F.)

Return MBrowse("SEP",STR0001,aRotina)  //"Transações Programadas"

Static Function menudef()
Local aRotina    := {}

Aadd(aRotina,{STR0018, "AxPesqui",1})  //"Pesquisar"
Aadd(aRotina,{STR0019, "M1M040Dlg",2}) //"Visualizar"
Aadd(aRotina,{STR0020, "M1M040Dlg",3}) //"Incluir"
Aadd(aRotina,{STR0021, "M1M040Dlg",4}) //"Alterar"
Aadd(aRotina,{STR0022, "M1M040Dlg",5}) //"Excluir"
Aadd(aRotina,{STR0023, "AxPrint",7})   //"Imprimir"
Aadd(aRotina,{STR0031, "M1M040Video(.T.)",3}) //"Vídeo de Treinamento" 

return aRotina	

//-------------------------------------------------------------------
/*/{Protheus.doc} M1M040Video(lForce)
Faz chamada ao youtube abrindo o vídeo de treinamento da rotina

@Param lForce, lógico, Se .T. força a abertura do vídeo sem a verificar a tabela USRWIZ

@author Rafael Machado
@since 25/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function M1M040Video(lForce)
Local aPage := {}

Default lForce     := .F.

aPage:= {STR0001, "SMWIZARDCOMPONENT", "001",{ ;
			{"URL", "www.youtube.com/embed/jq3K0cOThVc"},;
			{"SHARE","http://www.youtube.com/watch?v=jq3K0cOThVc"},;
			{"FORCE",lForce}}}

WizVideo(aPage)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M040Check³ Autor ³ Edson Maricate         ³ Data ³ 03-01-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que verifica se existem transacoes a serem executadas  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SMALLERP                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M040Check(cId)
Local oLic      := SmGetLicense()
Local dData     := dDataBase()
Local lContinua := .T.
#IFDEF TOP
	Local cTmp
#ELSE
	Local nSavRec
#ENDIF

Private aHeadSDE:= CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
Private oMainWnd

#IFDEF TOP
	cTmp := "SELECT R_E_C_N_O_ pos FROM SEP WHERE " + SmSubRegFil("SEP", xFilial("SEP"))
	cTmp +=	" and EP_DATALAN <= " + Any2DbStr(dData)
	If !Empty(cId)
		cTmp += " and EP_SEQUEN = " + Any2dbstR(cId)
	EndIf
	cTmp := SmSQLExec(cTmp)
	While (cTmp)->(!Eof())
		dbSelectArea("SEP")
		dbGoto((cTmp)->pos)
		While (SEP->EP_DATALAN <= dData) .AND. lContinua .And. SEP->EP_FILIAL == xFilial("SEP") ;
				.And. EP_NUMPAG > 0 .And. EP_ATIVO != "2" ;
				.And. (Empty(cId) .Or. SEP->EP_SEQUEN == cId)
			If SEP->EP_INCLUI == "1"
				SEPInclui(SEP->(RecNo()), .F., .T., oLic:nProdId == 18)
			ElseIf Empty(cId) .And. GetRemoteType() != -1
		   		//Contas que exigem confirmação não são incluída a partir de filtro de Id específico
		   		//pois este filtro é usado no lançamento da conta, onde a operação tem que ser mais dinâmica
				lContinua := SEPVerInc(SEP->(RecNo()))
			EndIf
		EndDo
		(cTmp)->(dbSkip())
	EndDo
	(cTmp)->(dbCloseArea())
#ELSE
	dbSelectArea("SEP")
	If Empty(cId)
		dbSetOrder(5)
		dbSeek(xFilial("SEP"))
	Else
		dbSetOrder(4)
		SmSeek(xFilial("SEP") + cId)
	EndIf
	
	While SEP->(!Eof() .And. EP_FILIAL == xFilial("SEP") .And. EP_DATALAN <= dData .And. (Empty(cId) .Or. SEP->EP_SEQUEN == cId))
		lContinua := .T.
		dbSkip()
		nSavRec := RecNo()
		dbSkip(-1)
		While (SEP->EP_DATALAN <= dData) .AND. lContinua .And. SEP->EP_FILIAL == xFilial("SEP") ;
				.And. EP_NUMPAG > 0 .And. EP_ATIVO != "2" ;
				.And. (Empty(cId) .Or. SEP->EP_SEQUEN == cId)
			//
			If SEP->EP_INCLUI == "1"
				SEPInclui(SEP->(RecNo()), .F., .T., oLic:nProdId == 18)
			ElseIf Empty(cId) .And. GetRemoteType() != -1
		   		//Contas que exigem confirmação não são incluída a partir de filtro de Id específico
		   		//pois este filtro é usado no lançamento da conta, onde a operação tem que ser mais dinâmica
				lContinua := SEPVerInc(SEP->(RecNo()))
			EndIf
		End
		dbGoto(nSavRec)
	End
#ENDIF

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SEPVerInc³ Autor ³ Edson Maricate         ³ Data ³ 03-01-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se o usuario deseja incluir as transacoes Programadas³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SMALLERP                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SEPVerInc(nRecSEP)

Local oBold
Local oDlg
Local cCateg,cTipo,cDescri,dData,nValor
Local cNumSE1,cNumSE2
Local nOpc	:= 0
Local aArea	:= GetArea()
Local lRetorno := .T.

dbSelectArea("SEP")
dbGoto(nRecSEP)
cCateg	:= SEP->EP_CODCAT
cTipo	:= If(SEP->EP_TPCART == "1",STR0004,STR0003) //"Receita"###"Despesa"
cDescri	:= SEP->EP_DESCRI
dData	:= DataValida(SEP->EP_PROXDAT,POSICIONE("SA1",1,SEP->EP_PESSOA,"A1_VENCIM"))
nValor	:= SEP->EP_VALOR

DEFINE MSDIALOG oDlg FROM 102,98  TO 355,584 TITLE STR0005   PIXEL //'Transações programadas'
   DEFINE FONT oBold NAME "Arial" SIZE 0, -14 BOLD

   @ 13 ,43  TO 15 ,270 LABEL '' OF oDlg PIXEL
   @ 0, 0 BITMAP oBmp RESNAME "PROJETOAP" oF oDlg SIZE 40,140 NOBORDER WHEN .F. PIXEL
   @ 5  ,47  SAY STR0006 FONT oBold Of oDlg PIXEL SIZE 184,9 //'Assistente de transações programadas '
   @ 22 ,47  SAY STR0007 Of oDlg PIXEL SIZE 162,9 //'O Assistente incluirá a seguinte Despesa/Receita.'
   @ 38 ,46  SAY STR0008 Of oDlg PIXEL SIZE 38 ,9 //'Categoria'
   @ 37 ,74  MSGET cCateg  Picture "@!" When .F. OF oDlg PIXEL SIZE 63 ,9

   @ 38 ,143 SAY STR0009 Of oDlg PIXEL SIZE 34 ,9 //'Tipo'
   @ 37 ,162 MSGET cTipo  Picture "@!"  When .F. OF oDlg PIXEL SIZE 57 ,9

   @ 54 ,46  SAY STR0010 Of oDlg PIXEL SIZE 47 ,9 //'Descricao'
   @ 53 ,74  MSGET cDescri  Picture "@!" When .F. OF oDlg PIXEL SIZE 145,9

   @ 72 ,47  SAY STR0011 Of oDlg PIXEL SIZE 37 ,9 //'Data'
   @ 71 ,74  MSGET dData  When .F. OF oDlg PIXEL SIZE 64 ,9

   @ 92 ,48  SAY STR0012 Of oDlg PIXEL SIZE 44 ,9 //'Valor'
   @ 91 ,74  MSGET nValor  Picture "@E 999,999,999,999.99" When .F. OF oDlg PIXEL SIZE 91 ,9

    @113,058 BUTTON STR0013 SIZE 50 ,10  FONT oDlg:oFont ACTION (lRetorno := .F. ,oDlg:End())  OF oDlg PIXEL  //'&Perguntar depois'
    @113,108 BUTTON STR0014 SIZE 65 ,10  FONT oDlg:oFont ACTION (nOpc:=1,oDlg:End())  OF oDlg PIXEL  //'I&gnorar este lançamento'
    @113,173 BUTTON STR0015 SIZE 35 ,10  FONT oDlg:oFont ACTION (nOpc:=2,oDlg:End())  OF oDlg PIXEL  //'&Incluir'
    @113,208 BUTTON STR0021 SIZE 35 ,10  FONT oDlg:oFont ACTION (nOpc:=3,oDlg:End())  OF oDlg PIXEL  //'Alterar'
    
ACTIVATE MSDIALOG oDlg CENTERED

Do Case
	Case nOpc == 1
		SEPInclui(nRecSEP,.T.)			
	Case nOpc == 2
		SEPInclui(nRecSEP)	
	Case nOpc == 3
		M1M040Dlg("SEP",STR0005 + " - " + STR0021,4)
EndCase
  
RestArea(aArea)                             
Return( lRetorno )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SEPInclui³ Autor ³ Edson Maricate         ³ Data ³ 03-01-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa inclusao da transacao Programada                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SMALLERP                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SEPInclui(nRecSEP, lIgnora, lCompleta, lFly01)
Local aArea		:= GetAreas({"SE1", "SE2"})
Local lAtuParc	:= .F.
Local cNumTit	:= ""
Local nOpc		:= 3
Local cPrefixo	:= AllTrim(SubStr(Upper(GetMV("MV_1M040PR")),1,2)) //Parâmetro limitado a 3 caracteres
Local lOK			:= .T.
Local cTab
Local cPrf
Local dLancData
Local dQuant
Local cParcela
Local aInc
Private aColsSDE:= {}
Private aHeadSDE:= CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
Default lIgnora := .F.
Default lCompleta := .F.
Default lFly01 := .F.

dbSelectArea("SEP")
dbGoto(nRecSEP)

//Trata parâmetro do Prefixo, pois tem que estar configurado:
If Empty(cPrefixo) .Or. Len(cPrefixo) <> 2

	HELP(2,"MV_1M04PR",STR0036,STR0037) //"Parâmetro MV_1M040PR não configurado corretamente"###"Configure o parâmetro antes de prosseguir"
	Return ""
			
ElseIf EP_ATIVO == "2" .or. EP_NUMPAG <= 0
	Return ""
EndIf

//Verifica se atualiza parcela
lAtuParc := (SEP->( FieldPos("EP_FLAGPAR") ) > 0 .And. SEP->EP_FLAGPAR == "1")
If !lIgnora .And. lCompleta .And. lFly01
	dbGoto(nRecSEP) //Para resetar a posição do registro
	dProxData := SEP->EP_PROXDAT
	dLancData := SEP->EP_DATALAN
	dQuant    := SEP->EP_NUMPAG
	cTab      := IIF(SEP->EP_TPCART == "2", "SE2", "SE1")
	cPrf      := FPrefix(cTab)
	cParcela  := If(lAtuParc, SEP->EP_PARCELA,"")

	aInc      := {{	cPrf + "_EMISSAO" ;
				,	cPrf + "_CODCAT" ;
				,	cPrf + "_VENCTO" ;
				,	cPrf + "_VENCORI" ;
				,	cPrf + "_VENCREA" ;
				,	cPrf + "_VALOR" ;
				,	cPrf + "_SALDO" ;
				,	cPrf + "_DESCRI" ;
				,	cPrf + "_BANCO" ;
				,	cPrf + "_AGENCIA" ;
				,	cPrf + "_CONTA" ;
				,	cPrf + "_MOEDA" ;
				,	cPrf + "_NUM" ;
				,	cPrf + "_PESSOA" ;
				,	cPrf + "_NOME" ;
				,	cPrf + "_PARCELA" ;
				,	cPrf + "_TIPO" ;
				,	cPrf + "_FILORIG" ;
				,	cPrf + "_FLUXO" ;
				,	cPrf + "_ORIGEM" ;
				,	cPrf + "_AUTOID" ;
				,	cPrf + "_CNAB" ;
	}}
	lOk := (dLancData <= dDataBase .And. dQuant > 0)
	If lOk
		FWBeginCritical("TRANSPROG" + SEP->EP_SEQUEN)
		cNumSE2   := M40CkTit(cPrefixo,lAtuParc)
		While dLancData <= dDataBase .And. dQuant > 0
			SEP->(aAdd(aInc, { ;
					dDataBase() ;
				,	EP_CODCAT ;
				,	dProxData ;
				,	dProxData ;
				,	DataValida(dProxData, POSICIONE("SA1",1,SEP->EP_PESSOA,"A1_VENCIM")) ;
				,	EP_VALOR ;
				,	EP_VALOR ;
				,	"AUTO:" + SEP->EP_DESCRI ;
				,	EP_BANCO ;
				,	EP_AGENCIA ;
				,	EP_CONTA ;
				,	EP_MOEDA ;
				,	cNumSE2 ;
				,	EP_PESSOA ;
				,	SA1->A1_NOME ;
				,	If(lAtuParc,SEP->EP_PARCELA,"01") ;
				,	EP_TIPO ;
				,	cFilAnt ;
				,	"1" ; //"Sim"
				,	"SM1M040" ;
				,	EP_SEQUEN ;
				,	"2" ;
			}))
			dProxData := SEPProxData(dProxData, SEP->EP_FREQUEN, SEP->EP_DATAINI, SEP->EP_DIA)
			dLancData := dProxData - SEP->EP_DIASANT - SuperGetMV("MV_TRPROG",, 0)
			If dQuant > 0 .And. SEP->EP_QTRECOR > 0
				dQuant--
			EndIf
			If dLancData <= dDataBase .And. dQuant > 0
				If lAtuParc
					cParcela := Soma1(cParcela)
				Else
					cNumSE2 := M40CkTit(cPrefixo, lAtuParc)
				EndIf
			Endif
		EndDo

		SmArrTemplate(cTab, aInc, .T., .T.)
		RecLock("SEP",.F.)
		SEP->EP_NUMPAG  := dQuant
		SEP->EP_PROXDAT := dProxData
		SEP->EP_DATALAN := dLancData
		SEP->EP_TITULO  := cNumTit
		SEP->EP_PARCELA := cParcela
		/*If lAtuParc
			SEP->EP_PARCELA := Soma1(SEP->EP_PARCELA)
		Endif*/
		MsUnlock()
EndIf
	FWEndCritical("TRANSPROG" + SEP->EP_SEQUEN)
Else
	Begin Transaction
		If !lIgnora
			SA1->(dbSetOrder(1))
			SA1->(dbSeek(xFilial("SA1")+SEP->EP_PESSOA))
			M1M040Rte(.F.,.T.,.F.)
			If SEP->EP_TPCART == "2"
				
				//Checa numeração SE2
				cNumSE2 := M40CkTit(cPrefixo,lAtuParc)
				IF !EMPTY(cNumSE2)
					RecLock("SE2",.T.)
					SE2->E2_FILIAL 		:= xFilial("SE2")
					SE2->E2_EMISSAO		:= dDataBase()
					SE2->E2_CODCAT		:= SEP->EP_CODCAT
					SE2->E2_VENCTO		:= SEP->EP_PROXDAT
					SE2->E2_VENCORI		:= SE2->E2_VENCTO
					SE2->E2_VENCREA		:= DataValida(SE2->E2_VENCTO,POSICIONE("SA1",1,SEP->EP_PESSOA,"A1_VENCIM"))
					SE2->E2_VALOR		:= SEP->EP_VALOR
					SE2->E2_SALDO		:= SEP->EP_VALOR
					SE2->E2_DESCRI		:= "AUTO:"+SEP->EP_DESCRI
					SE2->E2_BANCO		:= SEP->EP_BANCO
					SE2->E2_AGENCIA		:= SEP->EP_AGENCIA
					SE2->E2_CONTA		:= SEP->EP_CONTA
					SE2->E2_MOEDA		:= SEP->EP_MOEDA
					SE2->E2_NUM			:= cNumSE2
					SE2->E2_PESSOA		:= SEP->EP_PESSOA
					SE2->E2_NOME		:= SA1->A1_NOME
					SE2->E2_PARCELA		:= If(lAtuParc,SEP->EP_PARCELA,"")
					SE2->E2_TIPO		:= SEP->EP_TIPO
					SE2->E2_FILORIG		:= cFilAnt
					SE2->E2_FLUXO		:= "1" //"Sim"
					SE2->E2_ORIGEM  	:= "SM1M040"
					SE2->E2_AUTOID  	:= SEP->EP_SEQUEN
					If cPaisLoc != "BRA"
						SE2->E2_VLCRUZ  := xMoeda(SE2->E2_VALOR,Max(Val(SE2->E2_MOEDA),1),1)
					EndIf
					SE2->E2_CNAB	:= "2"
					
					//rotina de gravacao de rateio para o contas a pagar
					M1M020GrRa(nOPc)
		
					MsUnlock()
				//Armazena o numero do titulo
					cNumTit := SE2->E2_NUM
				Else
					lOK := .F.
				EndIf
			Else
				
				cNumSE1:=M40CkTit(cPrefixo,lAtuParc)
				IF !EMPTY(cNumSE1)
					RecLock("SE1",.T.)
					SE1->E1_FILIAL		:= xFilial("SE1")
					SE1->E1_EMISSAO	:= dDataBase()
					SE1->E1_CODCAT	:= SEP->EP_CODCAT
					SE1->E1_VENCTO	:= SEP->EP_PROXDAT
					SE1->E1_VENCORI	:= SE1->E1_VENCTO
					SE1->E1_VENCREA	:= DataValida(SE1->E1_VENCTO,POSICIONE("SA1",1,SEP->EP_PESSOA,"A1_VENCIM"))
					SE1->E1_VALOR	:= SEP->EP_VALOR
					SE1->E1_SALDO	:= SEP->EP_VALOR
					SE1->E1_DESCRI	:= "AUTO:"+SEP->EP_DESCRI
					SE1->E1_BANCO	:= SEP->EP_BANCO
					SE1->E1_AGENCIA	:= SEP->EP_AGENCIA
					SE1->E1_CONTA	:= SEP->EP_CONTA
					SE1->E1_MOEDA	:= SEP->EP_MOEDA
					SE1->E1_NUM		:= cNumSE1
					SE1->E1_PESSOA	:= SEP->EP_PESSOA
					SE1->E1_NOME	:= SA1->A1_NOME
					SE1->E1_PARCELA:= If(lAtuParc,SEP->EP_PARCELA,"01")
					SE1->E1_TIPO	:= SEP->EP_TIPO
					SE1->E1_DTDIGIT := dDataBase()
					SE1->E1_FILORIG := cFilAnt
					SE1->E1_FLUXO		:= "1" //"Sim"
					SE1->E1_ORIGEM  := "SM1M040"
					SE1->E1_AUTOID  := SEP->EP_SEQUEN
					If cPaisLoc != "BRA"
						SE1->E1_VLCRUZ  := xMoeda(SE1->E1_VALOR,Max(Val(SE1->E1_MOEDA),1),1)
					EndIf
					SE1->E1_CNAB	:= "2"
					M1M010GrRa(nOPc)
		
					MsUnlock()
				//Armazena o numero do titulo
					cNumTit := SE1->E1_NUM
				Else
					lOK := .F.
				EndIf
			EndIf
		EndIf
		
		If lOK
			RecLock("SEP",.F.)
			If SEP->EP_NUMPAG > 0 .And. EP_QTRECOR > 0
				SEP->EP_NUMPAG  := SEP->EP_NUMPAG - 1
			EndIf
			SEP->EP_PROXDAT := SEPProxData(SEP->EP_PROXDAT, SEP->EP_FREQUEN, SEP->EP_DATAINI, SEP->EP_DIA)
			SEP->EP_DATALAN := SEP->(EP_PROXDAT - EP_DIASANT - SuperGetMV("MV_TRPROG",, 0))
			SEP->EP_TITULO  := cNumTit
			/*If lAtuParc
				SEP->EP_PARCELA := Soma1(SEP->EP_PARCELA)
			Endif*/
			MsUnlock()
		EndIf
	End Transaction
EndIf

RestAreas(aArea)
	
Return
          
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³VldEPTipo³ Autor ³ Fernando Machima       ³ Data ³ 24-06-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida os tipos permitidos para a Transacao Programada        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SMALLERP                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VldEPTipo(cTipoEP)

	Local lRet  := .T.

	If cPaisLoc != "BRA"
		If cTipoEP >= "5" .And. cTipoEP <= "8"
			HELP(2,"",STR0016,STR0017) //"Tipo invalido para a transacao programada!"###"Selecione outro tipo."
			lRet  := .F.
		EndIf
	Else
		If cTipoEP >= "9"
			HELP(2,"",STR0016,STR0017) //"Tipo invalido para a transacao programada!"###"Selecione outro tipo."
			lRet  := .F.
		EndIf
	EndIf
	
Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    M1M040TudOk³Autor  ³ Raphael Zampieri      ³ Data ³29.11.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida de data digitada                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ M1M040TudOk()      						                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³               				                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1M040TudOk()

	Local lRet := .T.
	Local dData := M->EP_PROXDAT
	Local cRatObr   := Upper(GetMV("MV_RATOBR"))
	Local lRatObr   := Substr(cRatObr,AT("TRNPRG=",cRatObr)+7,1) == "1"
	              
	If empty(dData) .Or. dData < dDataBase()
		Help(2, "", STR0024, STR0025) // "O Campo proxima data não pode possuir data inferior à data base do sistema."
		lRet := .F.
	EndIf
	
	If Day(M->EP_PROXDAT) != M->EP_DIA .And. M->EP_FREQUEN == "3" 	// Caso a frequencia seja mensal
		If !MsgYesNo(STR0032, STR0033)									// Verifica se a próxima data e o dia do mes são iguais.
			lRet := .F.													// Caso diferentes, pede uma confirmação ao usuário.
		EndIf
	EndIf
	
	If lRet .And. lRatObr
		LoadRateio()
		If Len(aColsSDE) == 0
			SmHelp(2, "RATEIO", STR0034, STR0035) //Título não possui rateio. ##É necessário informar o rateio.
			lRet := .F.
		EndIf
	EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M1M040Dlg³ Autor ³Wellington A Santos     ³ Data ³13.04.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Programa de alteracao do cadastro de pessoas.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M1M040Altera(ExpC1,ExpC1,ExpN2)									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³			 ³ ExpC1 = Titulo da rotina                                   ³±±
±±³			 ³ ExpN2 = Numero da opcao selecionada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1M040Dlg(cAlias,cTitle,nOpcx)
Local lRet := .T.
Local aButtons := {}
Private nOpc   := 0
Private aColsSDE:= {}
Aadd( aButtons ,{ "CARGA"  ,{|| M1M040Rte(lAltera,lVisual) } , STR0026 ,STR0026 }) //"Inclui Rateio"###"Rateio"


If nOpcx == 3
	lAltera := .T.//deve ficar assim para enganar a tela de rateio de centro de custo
	lVisual := .F.
	nOpc    := nOpcx
	If AxInclui(cAlias,cTitle,,,,"M1M040TudOk()","M1M040Gra()",aButtons) == 1
		ConfirmSx8()
	Else
		RollbackSx8()
	EndIf
ElseIf nOpcx == 4
	lAltera := .T.
	lVisual := .F.
	nOpc    := nOpcx
	AxAltera(cAlias,cTitle,,,,"M1M040TudOk()","M1M040Gra()",aButtons)

ElseIf nOpcx == 2
	lAltera := .F.
	lVisual := .T.
	nOpc    := nOpcx
	AxVisual(cAlias,cTitle,,,,,,aButtons)
ElseIf nOpcx == 5
	nOpc    := nOpcx
	AxDeleta(cAlias,cTitle,,,,,"M1M040Gra()",aButtons)
EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M1M040Rte³ Autor ³Wellington A Santos     ³ Data ³13.04.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Chamada para o usuario informar o rateio                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M1M040Inc(ExpN1,ExpL1,ExpL2)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Tipo de operacao                                   ³±±
±±³			 ³ ExpL1 = Parametro logico indicando alteracao               ³±±
±±³			 ³ ExpL2 = Parametro logico indicando visualizacao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M1M040Rte(lAltera,lVisual,lTela)

Local lRetorno  := .T.
Local nOpc      := If( lAltera, 4, If( lVisual, 2, 3 ) )
Local cStrChave := ""
Local lRateio   := .F.
Default lTela   := .T.
Default lALtera := .T.
Default lVisual := .F.
Private N		:= 1
Private aCols   := {}
Private aHeader := {}
If Type("M->EP_SEQUEN") == "C"
	cStrChave := M->EP_SEQUEN+"/"+M->EP_TIPO+"/"+M->EP_PESSOA
	lRateio := !Empty(M->EP_TIPO) .And. !Empty(M->EP_PESSOA)
Else
	cStrChave := SEP->EP_SEQUEN+"/"+SEP->EP_TIPO+"/"+SEP->EP_PESSOA
	lRateio := !Empty(SEP->EP_TIPO) .And. !Empty(SEP->EP_PESSOA)
EndIf

If lRateio
	If !lTela
		aColsSDE := {}
	EndIf
	NfeRatCC(aHeadSDE,aColsSDE,lAltera,,lVisual,nOPc,"SM1M040",cStrChave,.F.,lTela)
Else
	HELP(2,"",STR0027,STR0028)
EndIf
Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M1M040Gra³ Autor ³Wellington A Santos     ³ Data ³13.04.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Gravacao dos dados de rateio                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M1M040Gra(ExpN1)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Tipo de operacao                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1M040Gra()

Local nxI, nxY, nxW, nxZ, nCont := 0
Local lGrvRat := .F.
Local cChaveSDE := xFilial("SDE")+SEP->EP_SEQUEN+Space(Len(SDE->DE_SERIE))+SEP->EP_PESSOA+SEP->EP_TIPO
Local cAliasAux := Alias()

//se for alteracao, e existir dados gravados, verifico se o conteudo do array possui alguma coisa, 
//para nao deixar apagar tudo sem que o usuario entre no botao de rateio clickando direto no ok

If ( nOPc == 4 .And. Len(aColsSDE) > 0 .And. !Empty(aColsSDE[1][2])  ) .Or. nOPc == 5
	SDE->(DbSetOrder(1))
	IF SDE->(dbSeek(cChaveSDE))
	    
		While !SDE->(Eof()) .And. cChaveSDE == SDE->(xFilial("SDE")+DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO)
				
			RecLock("SDE",.F.)
			SDE->(dbDelete())
			SDE->( MsUnLock() )
			SDE->(dbSkip())
		EndDo	
	
	EndIf
EndIf

If nOPc == 3 .Or. nOPc == 4

	If (nxY	:= aScan(aColsSDE,{|x| x[1] == "001"})) > 0
		For nxZ := 1 To Len(aColsSDE[nxY][2])
			If !aColsSDE[nxY][2][nxZ][Len(aHeadSDE)+1] .And. GdFieldGet("DE_PERC",nxZ,NIL,aHeadSDE,ACLONE(aColsSDE[NxY,2])) > 0
				SDE->(DbSetOrder(1))
				RecLock("SDE",.T.)
				nCont += 1
				For nxW := 1 To Len(aHeadSDE)
					If aHeadSDE[nxW][10] <> "V"
						SDE->(FieldPut(FieldPos(aHeadSDE[nxW][2]),aColsSDE[nxY][2][nxZ][nxW]))
					EndIf
				Next nxW
				SDE->DE_FILIAL  := xFilial("SDE")
				SDE->DE_ORIGEM  := "SM1M040"
				SDE->DE_CUSTO1  := (SEP->EP_VALOR*(SDE->DE_PERC/100))
				SDE->DE_ITEM    := StrZero(nCont,Len(SDE->DE_Item))
				SDE->DE_DOC     := SEP->EP_SEQUEN
				SDE->DE_TIPO    := SEP->EP_TIPO
				SDE->DE_PESSOA  := SEP->EP_PESSOA
				SDE->DE_SERIE   := Space(Len(SDE->DE_SERIE))
				SDE->DE_EMISSAO := dDatabase()
				SDE->DE_CODCAT  := SEP->EP_CODCAT
				SDE->DE_FILORIG := cFilAnt
				SDE->( MsUnLock() )
			EndIf
		Next nxZ
	EndIf

EndIf
     
dbSelectArea(cAliasAux)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M1M040Vca³ Autor ³Felipe Santiago	        ³ Data ³23.05.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Validacao dos campos EP_CODCAT e ED_TPCART                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M1M040Vca()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M1M040Vca

Local cTp	:=Posicione("SED",1,M->EP_CODCAT, "ED_TPCART")
Local lRet	:=.T.

If !Empty(M->EP_TPCART) .AND. !Empty(M->EP_CODCAT)
	IF M->EP_TPCART==cTp
		lRet:= .T.
	Else
		HELP(2,"",STR0029,STR0030) //"Tipo de carteira invalida para esta categoria financeira!"###"Selecione outra carteira."
		lRet:= .F.
	EndIf
EndIf

Return lRet


/*/{Protheus.doc} M40CkTit
@author Jorge Heitor
@since 01/11/2016
@version 1.0
@description Define a numeração do Título (a pagar ou receber) 
/*/
Function M40CkTit(cPrefixo, lAtuParc)
Local oLic      := SmGetLicense()
Local lRec		:= SEP->EP_TPCART == "1" //Se for .T. é Contas a Receber Se for .F. é Contas a Pagar
Local cTabTit	:= Iif(lRec,"SE1","SE2")
Local cPrf      := FPrefix(cTabTit)
Local cCpo		:= FPrefix(cTabTit)
Local nTamTit	:= TamSX3(cCpo + "_NUM")[1] - Len(cPrefixo)
Local cNumIni	:= cPrefixo + StrZero(1,nTamTit) 
Local cChave	:= xFilial(cTabTit) + SEP->EP_PESSOA + cPrefixo
Local nTamPref	:= Len(cPrefixo)
Local cPrefTit	:= ""
Local cParcela	:= ""
Local cPessoa	:= ""
Local cRet		:= ""
Local aAreaTit	:= (cTabTit)->(GetArea())
Local nIndex	:= (cTabTit)->(IndexOrd())
Local aArea		:= GetArea()
Local cNumTmp	:= ""
Local _cFilial	:= xFilial(cTabTit)

dbSelectArea(cTabTit)
dbSetOrder(2) //E1_FILIAL+E1_PESSOA+E1_NUM... | E2_FILIAL+E2_PESSOA+E2_NUM...

If !lAtuParc .And. oLic:nProdId == 18
	cRet := SmJsnNextCode(cTabTit, SEP->EP_TIPO, SEP->EP_PESSOA, "")
	ConfirmSX8() //Confirma numeração
ElseIf Empty(SEP->EP_TITULO)
	dbSeek(cChave) 
	If ! Found()
		dbSkip(-1)
		cPrefTit := SubsTr(&(cTabTit + "->" + cCpo+"_NUM"),1,2)
		cPessoa := &(cTabTit + "->" + cCpo + "_PESSOA")
		If (Bof() .Or. Eof()) .Or. (! (Bof() .Or. Eof()) .And. cPessoa <> SEP->EP_PESSOA) .Or. cPrefTit <> cPrefixo //Nova Sequencia
			//Aqui não achou nenhuma "Transação Programada" para o Cliente/Fornecedor
			cRet := cNumIni  
		EndIf
	Else
		While !(cTabTit)->(Eof()) .And. &(cTabTit + "->" + cCpo + "_FILIAL") == _cFilial .And.;
				&(cTabTit + "->" + cCpo + "_PESSOA") == SEP->EP_PESSOA .And.;
				SubStr(&(cTabTit + "->" + cCpo + "_NUM"),1,nTamPref) == cPrefixo
			
			cNumTmp := &(cTabTit + "->" + cCpo+"_NUM")
			(cTabTit)->(dbSkip(1))
			If !(cTabTit)->(Eof())
				cPrefTit := SubsTr(&(cTabTit + "->" + cCpo+"_NUM"),1,nTamPref)
			EndIf	
			//Se o Registro atual for o ultimo da Sequencia de Titulos com o Prefixo definido
			If &(cTabTit + "->" + cCpo + "_FILIAL") <> _cFilial .Or.;
			 		&(cTabTit + "->" + cCpo + "_PESSOA") <> SEP->EP_PESSOA .Or.;
			 		cPrefTit <> cPrefixo .Or. ;
			 		(cTabTit)->(Eof())
			 					
				cRet := Soma1(cNumTmp) //Soma1(&(cTabTit + "->" + cCpo + "_NUM"))
				Exit
			EndIf
		End
	Endif
ElseIf !lAtuParc 
	cRet :=  Soma1(SEP->EP_TITULO)
ElseIf (cTabTit)->(dbSeek(_cFilial + SEP->EP_PESSOA + SEP->EP_TITULO))
	cParcela := ""
 	//Verifico sempre a parcela na tabela de Titulos, para evitar problemas com parcela gerada errada			
	While !(cTabTit)->(Eof()) .And. &(cTabTit + "->" + cCpo + "_FILIAL") == _cFilial .And.;
	 								 &(cTabTit + "->" + cCpo + "_PESSOA") == SEP->EP_PESSOA  .And.;
	 								 &(cTabTit + "->" + cCpo + "_NUM") == SEP->EP_TITULO
		
		If &(cTabTit + "->" + cCpo + "_TIPO") == SEP->EP_TIPO .And. ;
				AllTrim(&(cTabTit + "->" + cCpo + "_ORIGEM")) == "SM1M040"
			cParcela := &(cTabTit + "->" + cCpo + "_PARCELA")
		EndIf
		(cTabTit)->(dbSkip())
	End
	If !(Empty(cParcela))
		//Pega próxima Parcela
		cParcela := Soma1(cParcela)
	Else
		//Nao achou, então usa a parcela 01
		cParcela := "01"
	EndIf
	RecLock("SEP",.F.)  
	Replace SEP->EP_PARCELA With cParcela
	MsUnlock()
	cRet := SEP->EP_TITULO
Else
	cRet := SEP->EP_TITULO
EndIf

If Empty(cRet)
	HELP(2,"MV_1M04PR","O título " + Alltrim(SEP->EP_INCLUI) + " não foi incluído. Por favor, inclua o título manualmente","Inclua o título manualmente, exclua a transação programada e cadastre uma nova transação programada") 
	Return ""
EndIf

(cTabTit)->(dbSetOrder(nIndex))
RestArea(aAreaTit)
RestArea(aArea)

Return cRet

/*/{Protheus.doc} LoadRateio
Carrega dados do rateio

@author Paulo Barbosa
@since 09/05/2016
@version 1.0
/*/
Static Function LoadRateio()

	Local cStrChave := ""
	Private N		:= 1
	Private aCols   := {}
	Private aHeader := {}
	
	cStrChave := M->EP_SEQUEN+"/"+M->EP_TIPO+"/"+M->EP_PESSOA
	NfeRatCC(aHeadSDE,aColsSDE,.T.,,.F.,4,"SM1M040",cStrChave,.F.,.F.)

Return