#include "protheus.ch"
#include "tbiconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PETR10AA	³ Autor ³ Nilza 	        	³ Data ³ 29.01.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada principal da baixa de divergencia                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCom							                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	    ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ Motivo da Alteracao				              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Serafini   ³30/07/99³ Na CRW ja tinha o arquivo SZD, mudei para SZD   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ A. Marion  ³08/12/99³ Gravar o campo ZD_USULIB (Usuario da Liberacao) ³±±
±±³  (Paiom)   ³    	³ quando houver uma liberacao (ZD_LIBERA == "S"). ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³04/05/00³ Verificar se usuario tem alcadas p/liberar      ³±±
±±³            ³        ³ divergencias (SAK - Cadastro de Aprovadores).   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Arcieri    ³26/09/00³ divergencias (Alteracao da funcao VERUSU para   ³±±
±±³            ³        ³               Verificar limite  por  operacao   ³±±
±±³            ³        ³               antes de efetuar a baixa.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Arcieri    ³25/10/00³ Gravar o Campo ZD_DTLIB1 (Data da Liberacao Par-³±±
±±³            ³        ³               Cial)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cristiane   ³06/12/05³linhas 53e57 coloquei ZD_parcela                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Katia Bugov ³15/12/05³Ajustes para Titulos Manuais                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Katia Bugov ³03/04/06³Ajustes prefixo financeiro                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Katia Bugov ³31/05/06³Topo Mbrowse                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar  ³08/10/07³Considerar Atoba Horizonte                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcos Cesar³16/07/08³Compatibilizacao Plastico/Aluminio.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Katia Bugov ³20/10/09³Criado parametro para gravar usuario que pode    ³±±
±±³            ³        ³solucionar e liberar em nivel 1                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cristiane   ³03/03/10³Coloquei para tratar tipo e parcela no index     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fernando    ³01/04/10³Alteracao para manter o BROWSE no ultimo registro³±±
±±³            ³        ³selecionado                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³J.Francisco ³04/05/10³Alteracao para tratar nota de credito NCC        ³±±
±±³            ³        ³gerando aprovacoes                               ³±±
±±³            ³        ³Tambem foi efetuado a padronizacao do fonte      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fernando    ³07/11/12³Substit. funcao CUSUARIO p/ CUSERNAME CH 256491  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³21/11/12³ PROJETO A017/12 - DIVERG. COND. PAGTO TIPO 3    ³±±
±±³            ³Chamado ³ - Montagem da chave correta p/ posicionar no SE2³±±
±±³            ³258041  ³ - Limpeza do fonte                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³09/07/13³ PROJETO A009/13 SEA - Valida o grupo de 		  ³±±
±±³            ³Chamado ³aprovacao (SZD x SAL)						      ³±±
±±³            ³275364  ³ - Envia WF ao aprovador N2                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³28/08/13³ PROJETO A009/13 SEA - Nao envia email se grupo  ³±±
±±³            ³Chamado ³de aprovacao for o grupo padrao do SX6			  ³±±
±±³            ³275364  ³				                      			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³10/09/13³ Verifica parametro p/ enviar emails de aviso a  ³±±
±±³			   ³Chamado ³solicitante, comprador e aprovador			      ³±±
±±³            ³275364  ³       							              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³19/09/13³ Tratamento de aprovador x fornecedor    		  ³±±
±±³			   ³Chamado ³												  ³±±
±±³            ³280061  ³       							              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³30/10/14³Projeto SEA II. Validação da hierarquia antes de ³±±
±±³			   ³Chamado ³efetuar aprovação, o aprovador N2 devera ser de  ³±±
±±³            ³301935  ³hierarquia maior. 	     			              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³15/05/15³Chamado 321345.Sempre enviar WF para N2          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³29/07/16³Chamado:351843, Ajusta nome do aprovador para    ³±±
±±³			   ³        ³casos onde o primeiro nome e igual onde gerava   ³±±
±±³            ³        ³erro de beneficiario.     			              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC)    ³10/05/17³364041 ³Ajustado condição IF para contemplar  ³±±
±±³			      ³        ³       ³divergencia por Devolucao de Cliente  ³±±
±±³			      ³        ³       ³ARMC            					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges ³12/01/18³ Chamado:362811 Protheus 12. Adaptação para nova ³±±
±±³			   ³        ³ regra de alçada.                                ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function Petr10aa()

//Variaveis privadas
SetPrvt("_dCRWDATA,_cCRWAKCOD,_cCRWUSER,_nLI1,_nCO1,_nOPC,_lBN2:=.F.") // Katia (JMJ)
SetPrvt("_nCRWFLAG,_cCRWMENS,_nCRWLIMITE,_nCRWSALDO,_nCRWMOEDA,_nZDVALOR")
SetPrvt("_nCRWDOLAR,_cFILIAL,_cChaveSZD")
Private _cPref := ""
Private _lContAlc := GetNewPar("CE_CONTALC",.T.)
Private _cFornSZD := SZD->ZD_FORNECE
Private _cGrpDiv  := Alltrim(SZD->ZD_A_GAPR)
Private _cGrpSX6  := Alltrim(GetNewPar("MV_PCAPROV","000001"))
Private cCodUser  := RetCodUsr()
Private cAprov1   := ""
Private _lEnvSoli := GetNewPar("CE_PARWF03",.T.)
Private _lEnvComp := GetNewPar("CE_PARWF04",.T.)
Private _lEnvApro := GetNewPar("CE_PARWF05",.T.)

//Atualiza variaveis
_dCRWData  := CTOD("00/00/00")
_cCRWAKCOD := ""
_cCRWUser := "__CUSERID"
_cFilial := XFILIAL()

//Valida Usuario e alcada
u_Ver_AlcUsu()

//Se tem alcada
If _nCRWFlag == 0

	//Andre (MRC) - Chamado: 364041 - 10/05/17
	//Adicionado Divergencia B
	If SZD->ZD_DIVERG $ "6|B|"

		//Alterado por Jose Francisco  - 04/05/2010
		//Andre (MRC) - Chamado: 364041 - 10/05/17
		//Adicionado Tipo PR
	    IF AllTrim( SZD->ZD_TIPO ) $ "NCC|PR|"
		   DbSelectArea("SE1")
		   DbSetOrder(2)
		   DbSeek(xFilial("SE1") + SZD->ZD_FORNECE + SZD->ZD_LOJA + SZD->ZD_SERIE + SZD->ZD_NUM + SZD->ZD_PARCELA + SZD->ZD_TIPO)
	    Else
		   DbSelectArea("SE2")
		   DbSetOrder(6)
		   DbSeek(xFilial("SE2") + SZD->ZD_FORNECE + SZD->ZD_LOJA + SZD->ZD_SERIE + SZD->ZD_NUM + SZD->ZD_PARCELA + SZD->ZD_TIPO ) // Cristiane 06/12/05-03/03/10 // Katia (JMJ) 15/12/2005
		Endif

	Else

		//Felipe (MRC) - 21/11/12 - Grava a chave a ser pesquisada no SE2
		If SZD->ZD_DIVERG == "8"
			_cChaveSZD := SZD->(ZD_FORNECE + ZD_LOJA + ZD_SERIE + ZD_NUM + ZD_PARCELA)
		Else
			_cChaveSZD := SZD->(ZD_FORNECE + ZD_LOJA + ZD_SERIE + ZD_NUM)
		EndIf

		//Posiciona SE2
		DbSelectArea("SE2")
		DbSetOrder(6)
		DbSeek(xFilial("SE2") + _cChaveSZD ) // Cristiane 06/12/05-03/03/10

		dbSelectArea("SC7")
		dbSetOrder(1)
		dbSeek(xFilial("SC7")+SZD->(ZD_PEDIDO+ZD_ITEMPC))

		dbSelectArea("SD1")
		dbSetOrder(1)
		dbSeek(xFilial("SD1")+SZD->(ZD_NUM+ZD_SERIE+ZD_FORNECE+ZD_LOJA+ZD_PRODUTO+ZD_ITEMNF))

		dbSelectArea("SF1")
		dbSetOrder(1)
		dbSeek(xFilial("SF1")+SZD->(ZD_NUM+ZD_SERIE+ZD_FORNECE+ZD_LOJA))

		dbSelectArea("SB1")
		dbSetOrder(1)
		dbSeek(xFilial("SB1")+SZD->ZD_PRODUTO)
	Endif

	//Alterado por Jose Francisco  - 04/05/2010
	//Andre (MRC) - Chamado: 364041 - Data : 10/05/17
	//Adicionado Tipo PR
	IF AllTrim( SZD->ZD_TIPO ) $ "NCC|PR|"
	   dbSelectArea("SA1")
	   dbSetOrder(1)
	   dbSeek(xFilial("SA1")+SZD->ZD_FORNECE+SZD->ZD_LOJA)
	Else
	   dbSelectArea("SA2")
	   dbSetOrder(1)
	   dbSeek(xFilial("SA2")+SZD->ZD_FORNECE+SZD->ZD_LOJA)
	Endif

	//Andre (MRC) - Chamado: 364041 - Data : 10/05/17
	//Adicionado Divergencia B
	If SZD->ZD_DIVERG $ "6|B|"
		_nOpc := 0  // Katia (JMJ)
		_lBn2 := .f.
		//Monta tela
		u_Tela_TM()
	Else
		_nOpc := 0 // Katia (JMJ)
		_lBn2 := .f.
		//Monta tela
		u_Tela_PCNF()
	Endif

	If ( _nOpc == 1 ) //Katia (JMJ)
		MsAguarde( { || _Soluc() }, " Baixa de Divergencia Nivel I ", "Iniciando processamento...", .T. )
	EndIf

Endif

//Alterado por Fernando Avelar - 01/04/2010
DbSelectArea("SZD")
SZD->(DbGoTo(Recno()))

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ _Soluc	³ Autor ³                       ³ Data ³ 29.01.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Baixa a divergencia.					                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCom							                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	    ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ Motivo da Alteracao				              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Katia Bugov ³08052006³Retirado atualizacao saldo SCS.                  ³±±
±±³Cristiane   ³08/03/07³Adicionar o codigo do usuario de liberacao       ³±±
±±³Cristiane   ³31/05/07³Atualizar o saldo so apos a confirmacao.         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC)    ³20/07/17³364041 ³Atualizando codigo de aprovador       ³±±
±±³			      ³        ³       ³na tabela de devolucao de cliente armc³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±³Amanda Silva ³04/10/17³Chamado:368248, Ajuste aprovação via protheus N1 tabela de ±±
±±³			      ³        ³       ³devolucao de cliente campo ZA4_STATUS ³±±                               
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function _Soluc()

RecLock("SZD",.f.)
ZD_LIBERA := "S"
ZD_USULIB := ALLTRIM(SubStr(CUSERNAME,1,25)) //Fernando Avelar - CH 256491 - 07/11/12
ZD_DTLIB1 := ddatabase
ZD_A_CdUs1:= &_cCRWUser
MsUnlock()

//Alterado por Cristiane Giabardo - 31/05/2007
DbSelectArea("SCS")
If RecLock("SCS",.F.)
   SCS->CS_SALDO-=_nZDValor
   MsUnlock()
Endif

//Andre (MRC) - Chamado: 364041 - 20/07/17
//Atualizando codigo do aprovador na tabela de devolucao armc
If SZD->ZD_DIVERG = "B"
	dbSelectArea("ZA4")
	dbSetOrder( 6 )
	If dbSeek( xFilial("ZA4") + SZD->ZD_NUM + SZD->ZD_SERIE + SZD->ZD_PARCELA )
		If RecLock("ZA4", .F.)
			ZA4->ZA4_UAPRN1 := &_cCRWUser
			ZA4->ZA4_DAPRN1 := dDataBase
                                                        ZA4->ZA4_STATUS := "1"     //AMANDA (MRC) - Chamado: 368248 - 04/10/17
			MsUnLock()
		Endif
	Endif

	dbSelectArea("SZD")
Endif

//Felipe - 28/08/13 - Nao envia email se grupo de aprovacao for o grupo padrao ou se parametro estiver desabilitado
//If _lContAlc .AND. _cGrpDiv <> _cGrpSX6 //Alex Borges - 15/05/15 - Chamado 321345
If _lContAlc

	If _lEnvSoli .OR. ( !Empty(SZD->ZD_PEDIDO) .AND. _lEnvComp ) //Felipe - 10/09/13 - Se habilitado o envio
		U_ALUCOM46(5,cCodUser,"01",.F.,,cAprov1) //Felipe - 09/07/13 - Envia WF de aviso ao solicitante e comprador
	Else
		U_COM44ENC( "100003" , SZD->ZD_A_WFID) //Encerra o processo
		//Felipe - 19/09/13 - Parametro que indica que o processo ainda nao foi criado para evitar error.log
		U_COM46APR(5,"02",cCodUser,,,,.F.) //Manda email ao aprovador N2
	EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Ver_AlvUsu³ Autor ³                       ³ Data ³ 29.01.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao para verificar limite e alcadas dos usuarios        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCom							                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	    ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ Motivo da Alteracao				              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Katia Bugov ³20/10/09³Inserindo parametro para usuario que pode liberar³±±
±±³            ³        ³e solucionar.                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function Ver_AlcUsu()

Local _aAntAtu := GetArea()
Local _aSALAnt := SAL->(GetArea())
Local _uUserbn := ""

_nCRWFlag  := 1
_cUSolLib := GetMv("CE_USOLLIB")

// Alex Borges - 30/10/2014 - Chamado 301935
//Verifica se o aprovador esta ausente
If u_ChkAusen()
	_nCRWFlag := 1
	Return(.f.)
EndIf

If UPPER(ALLTRIM(SubStr(CUSERNAME,1,15))) == "ADMINISTRADOR" //Fernando Avelar - CH 256491 - 07/11/12
	_nCRWFlag := 0
Else
	// Ricardo Lima - 29/07/16
	dbSelectArea("SA2")
	dbSetOrder(1)
	if dbSeek(xFilial("SA2")+SZD->ZD_FORNECE+SZD->ZD_LOJA)
	  _uUserbn := Alltrim(SA2->A2_A_USRLG)
	endif
    // Ricardo Lima - 29/07/16
	If _uUserbn == cCodUser // UPPER(ALLTRIM(Substr(SZD->ZD_NREDUZ,1,5))) == UPPER(AllTrim(SubStr(CUSERNAME,1,5))) //Fernando Avelar - CH 256491 - 07/11/12
			_cCRWMens := "Nao e permitido que o beneficiario da divergencia: <" + UPPER(ALLTRIM(SZD->ZD_NREDUZ)) + "> consiga libera-la. Favor verificar."
			Alert(_cCRWMens)
			_nCRWFlag := 1
	Else
		//Alterado por Katia (JMJ) - 20/10/2009                              *
		//If UPPER(ALLTRIM(SZD->ZD_USUAR)) == UPPER(AllTrim(SubStr(CUSERNAME,1,10))) .and. !UPPER(AllTrim(SubStr(CUSERNAME,1,10))) $ _cUSolLib //Fernando Avelar - CH 256491 - 07/11/12
		If UPPER(AllTrim(SubStr(CUSERNAME,1,10))) $ UPPER(ALLTRIM(SZD->ZD_USUAR)) .and. !UPPER(AllTrim(SubStr(CUSERNAME,1,10))) $ _cUSolLib //Fernando Avelar - CH 256491 - 07/11/12
			_cCRWMens := "Nao e permitido que o mesmo usuario que Solucionou a divergencia: <" + UPPER(ALLTRIM(SZD->ZD_USUAR)) + "> consiga libera-la. Favor verificar."
			Alert(_cCRWMens)
			_nCRWFlag := 1
		Else
			DbSelectArea("SAK")
			DbSetOrder(2)
			If DbSeek(xFilial("SAK") + &_cCRWUser)

				//Felipe - 19/09/13 - Nao permite que o beneficiario libere a divergencia
				If !Empty(_cFornSZD) .AND. _cFornSZD == SAK->AK_A_FORN
			        _cCRWMens := "Não é permitido que o beneficiário da divergência: <" + UPPER(ALLTRIM(SZD->ZD_NREDUZ)) + "> consiga libera-la. Favor verificar!!!"
			        MsgInfo(_cCRWMens,"Não Permitido N1")
				    _nCRWFlag := 1
				Else
			        MaSalAlc(SAK->AK_COD,CTOD('01'+'/'+str(MONTH(dDatabase))+'/'+str(YEAR(dDatabase))),.t.) // Katia (JMJ) - 21/11/2005 (Atualiza Saldo SCS)
					_nCRWLimite:=SAK->AK_LIMMAX   //Eduardo Arcieri 25/09/00
					DbSelectArea("SCS")
					DbSetOrder(2)
					If DbSeek(xFilial("SCS") + SAK->AK_COD + DTOS(CTOD('01'+'/'+str(MONTH(dDatabase))+'/'+str(YEAR(dDatabase)))))
						_nCRWSaldo := SCS->CS_SALDO
						_dCRWData  := SCS->CS_DATA
						_nCRWMoeda := SCS->CS_MOEDA
						_cCRWAKCOD := SAK->AK_COD
						If _nCRWMoeda == 2
							Dolar()
							_nZDValor := SZD->ZD_VALOR / _nCRWDolar
						Else
							_nZDValor := SZD->ZD_VALOR
						Endif
						
						//If _nZDValor > _nCRWLimite    //Eduardo Arcieri 25/09/00  //Alex Borges - 12/01/17 - Chamado:362811
						If  !U_ALUCOM78(_nZDValor,SZD->ZD_A_GAPR,SAK->AK_A_NIVEL,SAK->AK_COD) //Verifica a alçada do aprovador
							_cCRWMens := "Usuario <" + UPPER(AllTrim(SubStr(CUSERNAME,1,15))) + "> sem limite de aprovacao para liberar divergencias. Favor verificar. Limite por Operacao : " + Str(_nCRWLimite)//Fernando Avelar - CH 256491 - 07/11/12
							Alert(_cCRWMens)
							_nCRWFlag := 1
						ElseIf _nZDValor > _nCRWSaldo
							_cCRWMens := "Usuario <" + UPPER(AllTrim(SubStr(CUSERNAME,1,15))) + "> sem saldo de aprovacao para liberar divergencias. Favor verificar. Saldo disponivel : " + Str(_nCRWSaldo) //Fernando Avelar - CH 256491 - 07/11/12
							Alert(_cCRWMens)
							_nCRWFlag := 1
						Else
							_nCRWFlag := 0
						Endif
					Else
						_cCRWMens := "Usuario <" + UPPER(AllTrim(SubStr(CUSERNAME,1,15))) + "> sem limite de aprovacao para liberar divergencias. Favor verificar."	//Fernando Avelar - CH 256491 - 07/11/12
						Alert(_cCRWMens)
						_nCRWFlag := 1
					Endif
				EndIf
			Else
				_cCRWMens := "Usuario <" + UPPER(AllTrim(SubStr(CUSERNAME,1,15))) + "> nao cadastrado como Aprovador. Favor verificar."	//Fernando Avelar - CH 256491 - 07/11/12
				Alert(_cCRWMens)
				_nCRWFlag := 1
			Endif
		Endif
	Endif
EndIf

//Felipe - 09/07/13 - Valida Grupo de aprovacao da divergencia
If _nCRWFlag = 0 .AND. _lContAlc

	_nCRWFlag := 1
	If Empty(SZD->ZD_A_GAPR)
		_cCRWMens := "Divergência sem Grupo de Aprovação, não poderá ser aprovada. Favor verificar."
		MsgInfo( _cCRWMens , "Sem Grupo" )
	Else

		dbSelectArea("SAL")
		dbSetOrder(2)
		dbSeek( xFilial("SAL") + SZD->ZD_A_GAPR + "01" )
		While SAL->(!Eof()) .AND. SAL->AL_FILIAL + SAL->AL_COD + SAL->AL_NIVEL == xFilial("SAL") + SZD->ZD_A_GAPR + "01"
			If SAL->AL_USER == __cUserId
				_nCRWFlag := 0
				cAprov1 := SAL->AL_APROV
				Exit
			EndIf
			SAL->(dbSkip())
		End

		If _nCRWFlag = 1
			_cCRWMens := "Usuário <" + UPPER(AllTrim(SubStr(CUSERNAME,1,15))) + "> não pertence ao grupo de Aprovação N1 dessa divergência. Favor verificar."
			MsgInfo( _cCRWMens , "Grupo: " + SZD->ZD_A_GAPR )
		EndIf

	EndIf

EndIf

RestArea(_aSALAnt)
RestArea(_aAntAtu)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Dolar     ³ Autor ³                       ³ Data ³ 29.01.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao para a atualizacao da moeda                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCom							                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	    ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ Motivo da Alteracao				              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Dolar()

DbSelectArea("SM2")
DbSetOrder(1)

If DbSeek(dDataBase)
	_nCRWDolar := SM2->M2_MOEDA2
Else
	_nCRWDolar := 1
Endif

Return
