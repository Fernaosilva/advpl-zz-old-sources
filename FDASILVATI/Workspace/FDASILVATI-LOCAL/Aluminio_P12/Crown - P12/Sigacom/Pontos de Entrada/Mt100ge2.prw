#include "rwmake.ch"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MT100GE2 ³ Autor ³ Ewerton               ³ Data ³ 11.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ponto de entrada que atualiza o reg. de divergencias SE2.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCOM                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³Chamado³ Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marion      ³05/11/02³ Rotina que antes era executada pelo programa    ³±±
±±³            ³        ³ CRW2DUPR (MV_2DUPR)  							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marion      ³24/11/05³Tratamento de natureza financeira de Investimento³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcos CŠsar|06/02/06|20288  |Buscar pelo prefixo SA2(Linhas 32 e 48)  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cristiane   |06/09/06|       |Alterar a data de emissao1 para a CTB    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cristiane   ³09/10/06³33124  |Tratamento p/validar parc.Pis,Cofins,csll³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marion      ³17/07/07³       |Projeto cema                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Allan Bonfim³24/11/10³208624 |Correção de error.log na inclusão de nota³±±
±±³			   ³		³       |e geração de divergência				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Allan Bonfim³06/12/10³208925 |Correção na gravação da divergência no	  ³±±
±±³			   ³		³       |Contas a Pagar (SE2)					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³24/02/11³213907 |Correção na gravação da divergência no	  ³±±
±±³			   ³		³       |Contas a Pagar (SE2).Selecionar tabela	  ³±±
±±³			   ³		³       |SE2 ante de gravar.Foi alterado tbm      ³±±
±±³			   ³		³       |para efetuar a gravacao antes da alteracao±±
±±³			   ³		³       |incluida pela Cristine em 09/10/06       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³25/06/12³233427 ³Inclusao de validacao se o fornecedor do ³±±
±±³            ³        ³       ³titulo eh o mesmo da NF                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³09/11/12³258041 ³Projeto A017/12 - Grava o campo Vencto Or³±±
±±³            ³        ³       ³iginal conforme o calculado pelo sistema ³±±
±±³            ³        ³       ³ - Se uma parcela foi alterada todas as  ³±±
±±³            ³        ³       ³ parcelas ficam bloqueadas			      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cristiane   ³28/03/13³266916 ³Coloquei o bloco do iff em outro lugar   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³27/08/14³301955 ³Gravar a data de vencimento que o usuario³±±
±±³            ³        ³       ³digitou na entrada da Nota Fiscal.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³02/10/14³279402 ³Gravar a natureza para os titulos gerados³±±
±±³            ³        ³       ³pelo SIGAGFE conforme parametro criado   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA³25/02/16³342136 ³Ajusta Gravacao da natureza no titulo    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA³06/09/16³353568 ³altera a natureza para especie SPED      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³EDUARDO TOTV³06/01/17³359059 ³Chamada de Inclusao Divergencia          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³05/03/18³362811 ³Protheus 12. Desposicionamento da SD1    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MT100GE2()

//Variaveis locais                  
Local _aAreaSD1 := SD1->(GetArea())                //William
Local _aAreaSE2 := SE2->(GetArea())
Local _aAreaSZD := SZD->(GetArea())
Local _aColsSE2 := PARAMIXB[1]
Local _aHeadSE2 := PARAMIXB[3]
Local _nOpc     := PARAMIXB[2]
Local _nPVenOri := aScan(_aHeadSE2 ,{ |x| Alltrim(x[2])=="E2_VENCORI"}) //Posicao do campo Venc. Original

//Variaveis privadas
_cAlias     := Alias()
_nOrder     := IndexOrd()
_nRecno     := Recno()
_cPref090   := SE2->E2_PREFIXO
_cNumtit090 := SE2->E2_NUM
_cParc090   := SE2->E2_PARCELA
_cFilial090 := SE2->E2_FILIAL
_dVencto    := SE2->E2_VENCREA
_cParcPis   := SE2->E2_PARCCOF
_cParcCof   := SE2->E2_PARCPIS
_cParcCsl   := SE2->E2_PARCSLL
_cParAux    := '"'+_cparccof+"/"+_cparcpis+"/"+_cparccsl+'"' 


//Variavel Publica
Default _lDiminuiuDtVenc := .F.

DBSELECTAREA("SD1")  		
SD1->(DBSETORDER(1))           	                         
SD1->(dbSeek(xFilial("SD1") + SE2->E2_NUM + SE2->E2_PREFIXO + SE2->E2_FORNECE + SE2->E2_LOJA) ) 	//Alex Borges  - 05/03/18 - Chamado 362811
//Alterado por Allan Bonfim - 24/11/2010
If AllTrim(SD1->D1_DIVERG) = "S"
	Replace SE2->E2_DIVERG with "S"
	Replace SE2->E2_CRWCP  with SC7->C7_CRWCP && Luis I.  19/08/99*
Endif

*------------------------------------------------*
* Cristiane 28/03/13                                   *
*------------------------------------------------*

//Felipe - 09/11/12 - Tratamento para pagamentos com mais de uma parcela. Se uma parcela foi alterada todas devem ficar bloqueadas
If _lDiminuiuDtVenc .AND. _nOpc = 1
	SE2->E2_DIVERG := "S"
EndIf
*------------------------------------------------*

//Alterado por Marion em 17/07/07 - Projeto CEMA
If SM0->M0_CODIGO == "01" .AND. SM0->M0_CODFIL == "03"
	Replace E2_CRWCP with SC7->C7_CRWCP
Endif

//Controle de Natureza Financeira de Investimentos - Marion 24/11/05
If SubStr(SD1->D1_COD,1,3) $ '162/163' .AND. SF1->F1_ESPECIE = 'SPED'  // Ricardo Lima - 06/09/16
	Replace SE2->E2_NATUREZ with "60" 	//Alterado por Allan Bonfim - 24/11/2010
Endif

//Felipe - 09/11/12 - Grava vencimento original
If _nOpc = 1 .AND. _nPVenOri > 0
	//Se o campo Venc Original estiver preenchido
	If !Empty(_aColsSE2[_nPVenOri])
		//Grava o vencimento original caso o usuario tenha alterado o vencimento calculado pelo sistema
		SE2->E2_VENCORI := _aColsSE2[_nPVenOri]
	EndIf
EndIf

//Alterado por Allan Bonfim - 06/12/2010
dbSelectArea("SZD")
dbSetOrder(2)
If dbSeek(xFilial("SE2")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA)
	If SZD->ZD_LIBERA <> 'S'
		DbSelectArea(_cAlias) //Alberto -24/02/11
		Replace SE2->E2_DIVERG with "S"
	EndIf
EndIf
RestArea(_aAreaSZD)


//Alterado por Cristiane Giabardo - 06/09/2006
If SE2->E2_VRETPIS<>0 .OR. SE2->E2_VRETCOF<>0 .OR. SE2->E2_VRETCSL<>0
	While !SE2->(Eof()) .AND. _cFilial090=SE2->E2_FILIAL .AND. _cPref090=SE2->E2_PREFIXO .AND. _cNumTIT090=SE2->E2_NUM
		//Alterado por Cristiane Giabardo - 09/10/2006
		IF SE2->E2_PARCELA $ _cParAux
			IF ALLTRIM(SE2->E2_NATUREZ)$"PIS/CSLL/COFINS"
				SE2-> E2_EMIS1 := _dVencto
			Endif
		ENDIF
		SE2->(DbSkip())
	Enddo
EndIf

//Alberto - 02/10/14-projeto GFE- Chamado 279402- Alterar a natureza para titulos gerados pelo SIGAGFE
If funname()$ "GFEA065/GFEA066/GFEA118"
	_cGfeNat := GetMv("CE_GFENAT")
	// Ricardo Lima - 25/02/16
	if !empty(_cGfeNat)
	 If Reclock("SE2",.F.)
	  SE2->E2_NATUREZ := _cGfeNat
	  MsUnlock()
	 endif
	endif
Endif

If Reclock("SE2",.F.) //Alex Borges - 05/09/14 - Chamado 301955
	SE2->E2_A_VENCD := SE2->E2_VENCTO //Alex Borges - 27/08/14 - Chamado 301955
	MsUnlock()
EndIf

//PROJETO: TOTVS COLABORCAÇÃO
//CHAMADO: 359059
//USUARIO: EDUARDO HUBSCH (TOTVS SP)
//DESCRIC: INCLUSÃO DA CHAMADA DE FUNCAO PARA INCLUSAO DE DIVERGENCIA - ESPECIFICACAO FUNCIONAL 003
U_F0100303() //fsw - inclusao de divergencia ef 003

//Restaura a posicao do SE2
SE2->(RestArea(_aAreaSE2))
SD1->(RestArea(_aAreaSD1))     		//william

//Restaura area original
DbSelectArea(_cAlias)
DbSetOrder(_nOrder)
DbGoTo(_nRecno)

Return
