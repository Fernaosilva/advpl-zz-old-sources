#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PETR09A  ³ Autor ³ Nilza                 ³ Data ³ 27.01.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Apresenta comparacao entre SC7 e SD1 - Digita a Solucao.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCom                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³Chamado³ Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Serafini   ³30/07/99³ Na CRW ja tinha o arquivo SZD, mudei para SZD   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ A.Marion   ³27/12/99³ Mudanca de chave de pesquisa no SD1 de ordem (1)³±±
±±³            ³        ³ para ordem (10)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis I.    ³02/03/00³ Alteracao da resposta sim/nao                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ A.Marion   ³11/05/00³ Gravar o campo ZD_SOLICIT                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Cristiane  ³07/12/05³ Linha 124 validar o campo solucao.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcos Cesar³15/02/06³ Buscar prefixo do titulo a pagar pelo parametro ³±±
±±³            |        | MV_2DUPREF                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³12/04/07³ Inclusao de tratamento para a empresa 09 Distrib³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marion      ³17/07/07³ Projeto CEMA                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marion      ³13/09/07³ Projeto Aruma                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcos Cesar³16/07/08³Compatibilizacao Plastico/Aluminio.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar  ³02/10/09³ Correcao perda de ponteiro de tabela (restarea) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³J.Francisco ³04/05/10³Alteracao para tratar nota de credito NCC        ³±±
±±³            ³        ³Tambem foi efetuado a padronizacao do fonte      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fernando    ³07/11/12³Substit. funcao CUSUARIO por CUSERNAME CH 256491 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³22/11/12³ PROJETO A017/12 - DIVERG. COND. PAGTO TIPO 3    ³±±
±±³            ³Chamado ³- Montagem da chave correta p/ posicionar no SE2 ³±±
±±³            ³258041  ³- Limpeza do fonte                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³08/07/13³PROJETO A009/13 SEA - Envia WF ao aprovador N1   ³±±
±±³            ³Chamado ³												  ³±±
±±³            ³275364  ³												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³28/08/13³ PROJETO A009/13 SEA - Nao envia email se grupo  ³±±
±±³            ³Chamado ³de aprovacao for o grupo padrao do SX6		      ³±±
±±³            ³275364  ³							                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³10/09/13³ Verifica parametro p/ enviar emails de aviso a  ³±±
±±³			   ³Chamado ³solicitante, comprador e aprovador			      ³±±
±±³            ³275364  ³       							              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³17/09/13³ Tratamento de aprovador x fornecedor    		  ³±±
±±³			   ³Chamado ³												  ³±±
±±³            ³280061  ³       							              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³30/04/14³Projeto A026/13. Otimização do fluxo de diverg.  ³±±
±±³            ³Chamado ³Para divergencia 8 gravar a data do novo vencto  ³±±
±±³            ³999999  ³do título.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³05/05/14³Projeto A026/13. Otimização do fluxo de diverg.  ³±±
±±³            ³Chamado ³Tratamento para abrir uma tela de NDF.           ³±±
±±³            ³296131  ³                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³08/05/14³Projeto A026/13. Otimização do fluxo de diverg.  ³±±
±±³            ³Chamado ³Tratamento para alterar a observacao do titulo a ³±±
±±³            ³296131  ³a pagar.                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³05/06/14³Projeto A026/13. Otimização do fluxo de diverg   ³±±
±±³            ³Chamado ³Ajuste para buscar CC do PC, Vencimento do Titulo³±±
±±³            ³296131  ³gravar o valor da NDF a ser gerado, limpar dados ³±±
±±³            ³        ³da NDF caso usuario nao deseja mais a NDF. Gravar³±±
±±³            ³        ³a data de vencimento do Título a pagar ZD_VENCTIT³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³09/06/14³Projeto A026/13. Otimização do fluxo de diverg   ³±±
±±³            ³Chamado ³Validação do usuário que gerou a NDF p/ permitir ³±±
±±³            ³296131  ³a limpeza das informações da NDF.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³10/06/14³Projeto A026/13. Otimização do fluxo de diverg   ³±±
±±³            ³Chamado ³Validação se houve geração da NDF, se houve,     ³±±
±±³            ³296131  ³validar o usuario.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³24/06/14³Pedidos com Condicao de Pagamento diferente      ³±±
±±³            ³        ³Chamado: 299432                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³15/07/15³326129³PROJETO A002/15 RECUSA SOLUCAO DIVERGENCIA³±±
±±³            ³		³      ³ Limpa campo de recusa ao solucionar	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³05/10/15³Somente Usuario com Permissao pode solucionar    ³±±
±±³            ³        ³divergencia de nota sem pedido de compra         ³±±
±±³            ³        ³Chamado: 332475                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³05/10/15³Chamado 333334. Correção do posiocionamento do PC³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC) ³10/05/17³364041 ³Ajustado condição IF para contemplar     ³±±
±±³			   ³        ³       ³divergencia "B"                          ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function Petr09a()

//SetPrvt("_nLI1,_nCO1,_cSoluc1,_cSoluc2,_cSoluc3,_nOPC,_cPREF,_cChaveSZD") // Alex Borges - 30/04/2014 - Chamado 296131
SetPrvt("_nLI1,_nCO1,_cSoluc1,_cSoluc2,_cSoluc3,_nOPC,_cPREF,_cChaveSZD,dNewVencto,cObsFinanc")
_cSoluc1 	:= " "
_cSoluc2 	:= " "
_cSoluc3 	:= " "
dNewVencto  := Ctod(Space(8)) // Alex Borges - 30/04/2014 - Chamado 296131

Private _lContAlc := GetNewPar("CE_CONTALC",.T.)
Private _cGrpDiv  := Alltrim(SZD->ZD_A_GAPR)
Private _cGrpSX6  := Alltrim(GetNewPar("MV_PCAPROV","000001"))
Private _lEnvSoli := GetNewPar("CE_PARWF03",.T.)
Private _lEnvComp := GetNewPar("CE_PARWF04",.T.)
Private _lEnvApro := GetNewPar("CE_PARWF05",.T.)

// Luiz Cesar - 02/10/2009 - Guarda Area de trabalho
_aArea := GetArea()

//Andre (MRC) - Chamado: 364041 - Data : 10/05/17
//Adicionado Divergencia B
If SZD->ZD_DIVERG $ "3|6|B|"

	//Alterado por Jose Francisco  - 04/05/2010
	//Andre (MRC) - Chamado: 364041 - Data : 10/05/17
	//Adicionado Tipo PR
    IF AllTrim( SZD->ZD_TIPO ) $ "NCC|PR"
	   DbSelectArea("SE1")
	   DbSetOrder(2)
	   DbSeek(xFilial("SE1") + SZD->ZD_FORNECE + SZD->ZD_LOJA + SZD->ZD_SERIE + SZD->ZD_NUM + SZD->ZD_PARCELA + SZD->ZD_TIPO)
    Else
	   dbSelectArea("SE2")
	   dbSetOrder(6)
	   dbSeek(xFilial("SE2")+SZD->ZD_FORNECE+SZD->ZD_LOJA+SZD->ZD_SERIE+SZD->ZD_NUM)
    Endif

Else

	//Felipe (MRC) - 22/11/12 - Grava a chave a ser pesquisada no SE2
	If SZD->ZD_DIVERG == "8" .OR. SZD->ZD_DIVERG == "9" // ricardo lima - 24/06/14
		_cChaveSZD := SZD->(ZD_FORNECE + ZD_LOJA + ZD_SERIE + ZD_NUM + ZD_PARCELA)
	Else
		_cChaveSZD := SZD->(ZD_FORNECE + ZD_LOJA + ZD_SERIE + ZD_NUM)
	EndIf

   dbSelectArea("SE2")
   dbSetOrder(6)
   dbSeek( xFilial("SE2") + _cChaveSZD )

   dbSelectArea("SC7")
   dbSetOrder(1)
   dbSeek(xFilial()+SZD->(ZD_PEDIDO+ZD_ITEMPC))

   If EMPTY(SZD->ZD_ITEMNF)
      dbSelectArea("SD1")
      dbSetOrder(1)
      dbSeek(xFilial()+SZD->(ZD_NUM+ZD_SERIE+ZD_FORNECE+ZD_LOJA+ZD_PRODUTO))
   Else
      dbSelectArea("SD1")
      dbSetOrder(1)
      dbSeek(xFilial()+SZD->(ZD_NUM+ZD_SERIE+ZD_FORNECE+ZD_LOJA+ZD_PRODUTO+ZD_ITEMNF))
   Endif

   dbSelectArea("SF1")
   dbSetOrder(1)
   dbSeek(xFilial()+SZD->(ZD_NUM+ZD_SERIE+ZD_FORNECE+ZD_LOJA))

   dbSelectArea("SB1")
   dbSetOrder(1)
   dbSeek(xFilial()+SZD->ZD_PRODUTO)

Endif

dbSelectArea("SA2")
dbSetOrder(1)
dbSeek(xFilial()+SZD->ZD_FORNECE+SZD->ZD_LOJA)

//Andre (MRC) - Chamado: 364041 - 10/05/17
//Adicionado Divergencia B
If SZD->ZD_DIVERG $ "6|B|"

	_lBn2 := .f.
	u_Tela_TM()

//ELSEIF !EMPTY(SZD->ZD_PEDIDO) .AND. u_vldpcae(SZD->ZD_FORNECE, SZD->ZD_LOJA, SZD->ZD_PEDIDO ) // Ricardo Lima - 05/10/15
ELSEIF !EMPTY(SZD->ZD_PEDIDO) .AND. u_vldpcae(SZD->ZD_FORNECE, SZD->ZD_LOJA, SZD->ZD_PEDIDO,SZD->ZD_ITEMPC ) // Alex Borges - 05/10/15 - Chamado 333334

 	DbSelectArea("SY1")
 	DbSetOrder(3)
 	if DbSeek(xFilial("SY1") + __cUserID )
 	 IF SY1->Y1_SOLDVPC = "S"
 	 	_lBn2 := .f.
 	 	u_Tela_PCNF()
 	 ELSE
 	 	MsgBox("Usuario Sem Permissão Para Solucionar esse Tipo de Divergencia, Consulte o Setor de Suprimentos!","Erro","Stop")
 	 	_nOpc := 0
 	 ENDIF
 	Else
 		MsgBox("Usuario Sem Permissão Para Solucionar esse Tipo de Divergencia, Consulte o Setor de Suprimentos!","Erro","Stop")
 	 	_nOpc := 0
 	endif

Else

	_lBn2 := .f.
	u_Tela_PCNF()

Endif

If ( _nOpc == 1 ) //Katia (JMJ)
	MsAguarde( { || _Sol_Div() }, " Baixa de Divergencia Nivel I ", "Iniciando processamento...", .T. )
EndIf

SZD->(DbGotop())

// Luiz Cesar - 02/10/2009 - Restaura Area de Trabalho
RestArea(_aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ _Sol_div ³ Autor ³ Nilza                 ³ Data ³ 27.01.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Apresenta comparacao entre SC7 e SD1 - Digita a Solucao.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCom                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Katia       ³16/03/06³Acerto na gravacao da solucao.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fernando    ³07/11/12³Substit. funcao CUSUARIO por CUSERNAME CH 256491 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function _Sol_Div()

// Alex Borges - 05/05/2014 - Chamado 296131
lAtualiza := .T.

If SZD->ZD_DIVERG = '2'
	If (alltrim(SZD->ZD_USUAR)  = ALLTRIM(Subs(cUSERNAME,1,25))) .OR. ( Empty(SZD->ZD_USUAR)) .OR. (SZD->ZD_VLRNDF = 0) // Alex Borges - 30/04/2014 - Chamado 296131
	//If (alltrim(SZD->ZD_USUAR)  = ALLTRIM(Subs(cUSERNAME,1,25))) .OR. ( Empty(SZD->ZD_USUAR))
		cCustoNDF   := IIF(EMPTY(SZD->ZD_CCNDF),POSICIONE("SC7",1,XFilial("SC7")+SZD->ZD_PEDIDO+SZD->ZD_ITEMPC,"C7_CC"),SZD->ZD_CCNDF)
		dVenctoNDF  := IIF(EMPTY(SZD->ZD_DTVENC2),SE2->E2_VENCTO,SZD->ZD_DTVENC2)
		vDivergNDF  := IIF(SZD->ZD_VLRNDF>0,SZD->ZD_VLRNDF,0)
		vDiverg     := SZD->ZD_VALOR
		cObs1NDF    := SUBSTR(SZD->ZD_OBSNDF,1,70)
		cObs2NDF    := IIF(EMPTY(SUBSTR(SZD->ZD_OBSNDF,71,70)),SPACE(70),SUBSTR(SZD->ZD_OBSNDF,71,70))
		_lOk    := .F.
		If MsgYesNo("Deseja gerar o título NDF?" ,"AVISO")
			// Abre a tela para
			@ 150,10 to 400,350 DIALOG _oDlg1 TITLE "INFORMAÇÕES DA NDF"
			@ 010,010 SAY "Centro de Custo: "
			@ 010,070 GET cCustoNDF  Size 50,07 Valid !Empty(cCustoNDF) .and. ExistCpo("CTT",cCustoNDF) .and. Ctb105CC() F3 "CTT"

			@ 030,010 SAY "Data Vencimento: "
			@ 030,070 GET dVenctoNDF Size 50,07 Valid !Empty(dVenctoNDF) .AND. ValidaVencto(dVenctoNDF)

			@ 050,010 SAY "Valor NDF | Vlr Diverg: "
			@ 050,070 GET vDivergNDF Picture PesqPict("SZD","ZD_VALOR") Size 50,07 Valid vDivergNDF > 0
			@ 050,120 GET Transform(vDiverg, PesqPict("SZD","ZD_VALOR")) Size 50,07 when .F.

		    @ 070,010 SAY "Historico: "
			@ 070,070 GET cObs1NDF Size 100,07 Valid !Empty(cObs1NDF)
			@ 080,070 GET cObs2NDF Size 100,07

			@ 100,060 BUTTON "&Confirmar" SIZE 36,16 ACTION  (_lOk:=.T.,_oDlg1:End())
			@ 100,100 BUTTON "&Cancelar" SIZE 36,16 ACTION Close(_oDlg1)
			ACTIVATE DIALOG _oDlg1 CENTERED

	  		If !_lOk
	  			lAtualiza := .F.
	  		EndIF
		Else
			RecLock("SZD",.f.)
			SZD->ZD_DTVENC2 := Ctod("")
			SZD->ZD_CCNDF   := ""
			SZD->ZD_OBSNDF  := ""
			SZD->ZD_VLRNDF  := 0
			SZD->(MsUnlock())
		EndIf
	Else
		Alert("Somente o usuário "+alltrim(SZD->ZD_USUAR)+" poderá optar a nao gerar a NDF, pois foi o usuário que gerou as informações da NDF")
		lAtualiza := .F.
	EndIf
EndIf

If lAtualiza
	DbSelectArea("SZD")
	RecLock("SZD",.f.)
	SZD->ZD_DATA    := dDataBase
	SZD->ZD_USUAR   := ALLTRIM(Subs(cUSERNAME,1,25)) //Fernando Avelar - CH 256491 - 07/11/12
	SZD->ZD_SOLUCAO := _cSoluc1+_cSoluc2+_cSoluc3
	SZD->ZD_VENCTIT := SE2->E2_VENCTO // Alex Borges - 05/06/2014 - - Chamado 296131
	SZD->ZD_A_USREC := "" //Felipe - 15/07/15 - Limpa campo de recusa ao solucionar
	SZD->ZD_A_HRECU := "" //Felipe - 15/07/15 - Limpa campo de recusa ao solucionar
	SZD->ZD_A_RECSO := "" //Felipe - 15/07/15 - Limpa campo de recusa ao solucionar
	SZD->ZD_A_DTREC := sToD("") //Felipe - 15/07/15 - Limpa campo de recusa ao solucionar
	If Empty(ZD_SOLICIT)
		SZD->ZD_SOLICIT:= ALLTRIM(Subs(cUSERNAME,1,25)) //Fernando Avelar - CH 256491 - 07/11/12
	Endif
	// Alex Borges - 30/04/2014 - Chamado 296131
	If SZD->ZD_DIVERG = '8'
		SZD->ZD_DTVENC1 := dNewVencto
	Endif
	// Alex Borges - 05/05/2014 - Chamado 296131
	If SZD->ZD_DIVERG = '2' .AND. _lOk
		SZD->ZD_DTVENC2 := dVenctoNDF
		SZD->ZD_CCNDF   := cCustoNDF
		SZD->ZD_OBSNDF  := alltrim(cObs1NDF)+" "+cObs2NDF
		SZD->ZD_VLRNDF  := vDivergNDF
	Endif
	SZD->(MsUnlock())

	//Alex Borges 09/05/2014 - Chamado 296131
	DbSelectArea("SE2")
   	DbSetOrder(6)
   	dbSeek(xFilial("SE2")+SZD->ZD_FORNECE+SZD->ZD_LOJA+SZD->ZD_SERIE+SZD->ZD_NUM)
   	Do While ! SE2->(Eof()) .and. SZD->ZD_FORNECE+SZD->ZD_LOJA+SZD->ZD_SERIE+SZD->ZD_NUM == SE2->E2_FORNECE + SE2->E2_LOJA + SE2->E2_PREFIXO + SE2->E2_NUM
    	If RecLock("SE2",.f.)
       		SE2->E2_HIST := cObsFinanc
       		SE2->(MsUnlock())
    	Endif
	    SE2->(dbSkip())
   	Enddo

	//Felipe - 28/08/13 - Nao envia email se grupo de aprovacao for o grupo padrao ou se parametro estiver desabilitado
	If _lContAlc .AND. _cGrpDiv <> _cGrpSX6
		If !Empty(SZD->ZD_A_GAPR)
			If _lEnvSoli .OR. ( !Empty(SZD->ZD_PEDIDO) .AND. _lEnvComp ) //Felipe - 10/09/13 - Se habilitado o envio
				U_ALUCOM46(4,__cUserID) //Envia WF de aviso ao solicitante e comprador
			Else
				If !Empty(SZD->ZD_A_WFID)
					U_COM44ENC( "100003" , SZD->ZD_A_WFID) //Encerra o processo
				EndIf
				//Felipe - 17/09/13 - Parametro que indica que o processo ainda nao foi criado para evitar error.log
				U_COM46APR(4,"01",__cUserID,,,,.F.) //Felipe - 08/07/13 - Envia WF ao aprovador N1
			EndIf
		Else
			MsgInfo( "Divergência sem grupo de aprovação, não será enviado Workflow ao(s) aprovador(es). Solicite a aprovação dessa divergência via Protheus" , "Sem Grupo" )
		EndIf
	EndIf
EndIf
SZD->(DbGoTop())

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ValidaVencto  ³ Autor ³ Alex Borges      ³ Data ³ 06/05/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validação do campo Novo vencimento                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidaVencto(dNewVencto)

lRet    := .T.
nQtdDia := GETMV("CE_QTDVENC")
dData   := date()+nQtdDia

If dNewVencto < dData
	Alert("A Data de Vencimento deverá ser maior ou igual a "+Dtoc(dData)+".")
	lRet := .F.
EndIf


Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ vldpcae      ³ Autor ³ Ricardo Lima      ³ Data ³ 05/10/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida se e pedido ou autorizacao de entrega               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

//USER FUNCTION vldpcae(ZDFRONECE, ZDLOJA, ZDPEDIDO ) // Alex Borges - 05/10/15 - Chamado 333334
USER FUNCTION vldpcae(ZDFRONECE, ZDLOJA, ZDPEDIDO, ZITEM )
Local _lRet := .F.

DbSelectArea("SC7")
//DbSetOrder(3)
DbSetOrder(1)
//if DbSeek( xFilial("SC7") + ZDFRONECE + ZDLOJA + ZDPEDIDO ) // Alex Borges - 05/10/15 - Chamado 333334
if DbSeek( xFilial("SC7") + ZDPEDIDO + ZITEM )
  if SC7->C7_TIPO = 1
  	_lRet := .T.
  endif
endif


RETURN(_lRet)
