#include "rwmake.ch"
#include "protheus.ch"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PETR11AA ³ Autor ³ FELIPE                ³ Data ³ 17.06.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Baixa final da divergencia.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCom							                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	    ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ Motivo da Alteracao				  		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³MARION      ³31/10/05³ Mostrar na tela o 1. aprovador da divergencia   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Katia Bugov ³16/11/05³ Retirado while para busca do aprovador no arqui ³±±
±±³            ³        ³ vo de saldos.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Katia Bugov ³21/11/05³ Incluido atualizacao dos saldos em SCS          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cristiane   ³06/12/05³linhas 47e51 inclui a parcela no indice          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cristiane   ³06/12/05³linhas 143,196,197 inclui o campo parcela        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Katia Bugov ³15/12/05³ Ajustes para titulos manuais                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Katia Bugov ³31/03/06³ Prefixos financeiros                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Katia Bugov ³31/05/06³ Topo Mbrowse                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar  ³30/10/07³ Criacao Filial Atoba                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcos Cesar³16/07/08³Compatibilizacao Plastico/Aluminio.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±     
±±³Cristiane   ³03/03/10³Coloquei para tratar tipo e parcela no index     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³J.Francisco ³04/05/10³Alteracao para tratar nota de credito NCC        ³±±
±±³            ³        ³gerando aprovacoes                               ³±±
±±³            ³        ³Tambem foi efetuado a padronizacao do fonte      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±   
±±³Allan Bonfim³06/07/10³Posicionar no ultimo registro liberado           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±  
±±³Felipe G.   ³07/07/11³Nao liber o titulo se houver mais de uma diver-  ³±±
±±³            ³        ³no mesmo titulo.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fernando    ³07/11/12³Substit. funcao CUSUARIO p/ CUSERNAME CH 256491  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³21/11/12³ PROJETO A017/12 - DIVERG. COND. PAGTO TIPO 3    ³±±
±±³            ³Chamado ³- Montagem da chave correta p/ posicionar no SE2 ³±±
±±³            ³258041  ³- Limpeza do fonte                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³09/07/13³ PROJETO A009/13 SEA - CHAMADO 275364  		  ³±±
±±³            ³        ³- Valida o grupo de aprovacao (SZD x SAL)        ³±±
±±³            ³        ³- Envia WF ao solicitante e comprador            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³10/09/13³ Verifica parametro p/ enviar emails de aviso a  ³±±
±±³			   ³Chamado ³solicitante, comprador e aprovador			      ³±±
±±³            ³275364  ³       							              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³19/09/13³ Tratamento de aprovador x fornecedor            ³±±   
±±³			   ³Chamado ³                                        	      ³±±
±±³            ³280061  ³       							              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges    ³30/04/14³Chamado 296131. Projeto A026/13. Otimização do³±±
±±³               ³        ³fluxo de divergencias. para divergencia 8     ³±±
±±³               ³        ³alterar o vencimento do título.               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges    ³06/05/14³Chamado 296131. Projeto A026/13. Otimização do³±±
±±³               ³        ³fluxo de divergencias. para divergencia 2     ³±±
±±³               ³        ³Gerar uma NDF quando a divergencia estiver com³±±
±±³               ³        ³o campo ZD_DTVENC2 preenchido.                ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±³Alex Borges ³22/10/14³301935³ PROJETO A025/13 SEA II - Considera a     ³±±
±±³            ³		³      ³ hierarquia qdo aprovar uma divergencia   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA³17/11/14³ALTERADO VALOR A SER GRAVADO NO TITULO GERADO    ³±±
±±³            ³        ³PELA DIVREGENCIA, CH:  308170                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³29/07/16³Chamado:351843, Ajusta nome do aprovador para    ³±±
±±³			   ³        ³casos onde o primeiro nome e igual onde gerava   ³±±
±±³            ³        ³erro de beneficiario.     			              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Amanda Silva³04/10/17³Chamado:368248, Ajuste aprovação via protheus    ³±±
±±³			   ³        ³ N2 tabela de devolucao de cliente               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sidnei Lima ³06/03/18³Chamado: 373678, Correção do Return, após a      ³±±
±±³		       ³        ³ gravação da tabela.                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges ³13/03/18³ Chamado:362811 Protheus 12. Adaptação para nova ³±±
±±³			   ³        ³ regra de alçada.                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                

User Function Petr11aa()

//Variaveis Locais
Local _cSerie := ""

//Variaveis Privadas
SetPrvt("_dCRWDATA,_cCRWAKCOD,_cCRWUSER,_nLI1,_nCO1,_cExisteDIV")
SetPrvt("_nREGISTRO,_lDIVERG,_nCRWFLAG,_cCRWMENS,_nCRWLIMITE,_nCRWSALDO,_nOPC,_lBn2")
SetPrvt("_nCRWMOEDA,_nZDVALOR,_nCRWDOLAR,_cZDNum,_cZDSerie,_cZDFornece,_cZDParcela,_cZDLoja,_cChaveSZD")
Private _cPref  := ""
Private _cFornSZD := SZD->ZD_FORNECE
Private _cGrpDiv  := Alltrim(SZD->ZD_A_GAPR)
Private _cGrpSX6  := Alltrim(GetNewPar("MV_PCAPROV","000001"))
Private _lContAlc := GetNewPar("CE_CONTALC",.T.)
Private _lEnvSoli := GetNewPar("CE_PARWF03",.T.)
Private _lEnvComp := GetNewPar("CE_PARWF04",.T.)
Private _lEnvApro := GetNewPar("CE_PARWF05",.T.)
Private cCodUser  := RetCodUsr()
Private cAprov2   := ""

//Atualiza as variaveis
_dCRWData  := CTOD("00/00/00")
_cCRWAKCOD := ""
_cCRWUser  := "__CUSERID"

//Valida Alcada
Ver_AlcN2()

//Se tem alcada
If _nCRWFlag == 0

  If SZD->ZD_DIVERG == "6"
	    //Alterado por Jose Francisco  - 04/05/2010                          *
	    IF SZD->ZD_TIPO $ "NCC"
		   DbSelectArea("SE1")
		   DbSetOrder(2)
		   DbSeek(xFilial("SE1") + SZD->ZD_FORNECE + SZD->ZD_LOJA + SZD->ZD_SERIE + SZD->ZD_NUM + SZD->ZD_PARCELA + SZD->ZD_TIPO)
	    Else
	       dbSelectArea("SE2")
	       dbSetOrder(6)
	       dbSeek(xFilial("SE2")+SZD->(ZD_FORNECE+ZD_LOJA+ZD_SERIE+ZD_NUM+ZD_PARCELA+ZD_TIPO)) // Cristiane 06/12/05 - 03/03/10
		Endif   

  Else
    
	//Felipe (MRC) - 21/11/12 - Grava a chave a ser pesquisada no SE2
	If SZD->ZD_DIVERG == "8"
		_cChaveSZD := SZD->(ZD_FORNECE + ZD_LOJA + ZD_SERIE + ZD_NUM + ZD_PARCELA)
	Else
		_cChaveSZD := SZD->(ZD_FORNECE + ZD_LOJA + ZD_SERIE + ZD_NUM)
	EndIf
	
	//Posiciona SE2
	dbSelectArea("SE2")
	dbSetOrder(6)
	dbSeek( xFilial("SE2")+ _cChaveSZD )

	dbSelectArea("SC7")
	dbSetOrder(1)
	dbSeek(xFilial()+SZD->(ZD_PEDIDO+ZD_ITEMPC))

	dbSelectArea("SD1")
	dbSetOrder(1)
	dbSeek(xFilial()+SZD->(ZD_NUM+ZD_SERIE+ZD_FORNECE+ZD_LOJA+ZD_PRODUTO+ZD_ITEMNF))

	dbSelectArea("SF1")
	dbSetOrder(1)
	dbSeek(xFilial()+SZD->(ZD_NUM+ZD_SERIE+ZD_FORNECE+ZD_LOJA))

	dbSelectArea("SB1")
	dbSetOrder(1)
	dbSeek(xFilial()+SZD->ZD_PRODUTO)
  
  Endif  
  
  //Alterado por Jose Francisco  - 04/05/2010
  IF SZD->ZD_TIPO $ "NCC"
     dbSelectArea("SA1")
	 dbSetOrder(1)
	 dbSeek(xFilial("SA1")+SZD->ZD_FORNECE+SZD->ZD_LOJA)
  Else
	 dbSelectArea("SA2")
	 dbSetOrder(1)
	 dbSeek(xFilial()+SZD->ZD_FORNECE+SZD->ZD_LOJA)
  Endif

  If SZD->ZD_DIVERG == '6'
    _nOpc := 0 
    _lBn2 := .t.
    u_Tela_TM() // Katia (JMJ)
  Else
    _nOpc := 0   
    _lBn2 := .t.       
    u_Tela_PCNF() // Katia (JMJ)
  Endif

  If ( _nOpc == 1 ) //Katia (JMJ)
    MsAguarde( { || _Baixa() }, " Baixa de Divergencia Nivel II ", "Iniciando processamento...", .T. )
  EndIf

Endif  

DbSelectArea("SZD")

//Alterado por Allan Bonfim - 06/07/2010
SZD->(DbGoto(Recno()))      


//Return

//AMANDA (MRC) - Chamado: 368248 - 04/10/17
If SZD->ZD_DIVERG = "B"
	dbSelectArea("ZA4")
	dbSetOrder( 6 )
	If dbSeek( xFilial("ZA4") + SZD->ZD_NUM + SZD->ZD_SERIE + SZD->ZD_PARCELA )
		If RecLock("ZA4", .F.)
			ZA4->ZA4_UAPRN2 := &_cCRWUser
			ZA4->ZA4_DAPRN2 := dDataBase
                                                        ZA4->ZA4_STATUS := "3"
			MsUnLock()
		Endif
	Endif

	dbSelectArea("SZD")
Endif

Return//Alterado por Sidnei - 01/03/2018 - Chamado 373678 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ _Baixa   ³ Autor ³                       ³ Data ³ 17.06.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada para a liberacao final de divergencias.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCom                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Katia Bugov ³21112005³Melhorias Solicitadas no projeto tit man.        ³±±
±±³Katia Bugov ³08052006³Retirado atualizacao saldo SCS.                  ³±±
±±³Cristiane   ³09062006³Criei indice so para tipo, pois nf com varias par³±±
±±³            ³        ³celas, para liberar.                             ³±±
±±³Cristiane   ³08/03/07³Adicionar o codigo do usuario de liberacao       ³±±
±±³Cristiane   ³31/05/07³Atualizar o saldo so apos a confirmacao.         ³±±
±±³Felipe G.   ³07/07/11³Nao liber o titulo se houver mais de uma diver-  ³±±
±±³            ³        ³no mesmo titulo.                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                            

Static Function _Baixa()

Local _cZDSerie   := ""
Local _cZDNum     := ""
Local _cZDFornece := ""
Local _cZDLoja    := ""
Local _cZDParcela := ""
Local _aReaSZD    := ""
Local _nIndSZD    := ""
Local _nRecSZD    := ""
Local _cQuery     := ""
Local _lLibera    := .t.

DbSelectArea("SZD")

_cZDNum     := SZD->ZD_NUM             
_cZDSerie   := SZD->ZD_SERIE
_cZDTipo    := SZD->ZD_TIPO
_cZDProduto := SZD->ZD_PRODUTO
_cZDFornece := SZD->ZD_FORNECE
_cZDLoja    := SZD->ZD_LOJA
_cZDParcela := SZD->ZD_PARCELA // Cristiane 06/12/05

If RecLock("SZD",.f.)
	ZD_LIBFIN  := "S"
	ZD_USULIBF := ALLTRIM(SubStr(CUSERNAME,1,25)) //Fernando Avelar - CH 256491 - 07/11/12
//	ZD_DTLIB2  := ddatabase
//  ZD_A_CdUs2 := &_cCRWUser      //Alex Borges - 30/04/2014 - Chamado 296131 - Realizado a melhoria para garantir a consistência da SZD caso ocorra algum erro.
	MsUnlock()
Endif  

//Alterado por Felipe - 07/07/11
If SZD->ZD_DIVERG <> '6'
	
	If Select("SZDTMP") > 0
		SZDTMP->(dbCloseArea())
	EndIf
	_cQuery := " SELECT COUNT(*) QTDREG FROM " + RetSqlName("SZD") + " SZD "
	_cQuery += " WHERE ZD_FILIAL = '" + xFilial("SZD") + "' AND "
	_cQuery += " ZD_NUM = '" + _cZDNum + "' AND "
	_cQuery += " ZD_SERIE = '" + _cZDSerie + "' AND "
	_cQuery += " ZD_FORNECE = '" + _cZDFornece + "' AND "
	_cQuery += " ZD_LOJA = '" + _cZDLoja + "' AND "	
	_cQuery += " ZD_LIBFIN = ' ' AND "
	_cQuery += " ZD_USULIBF = ' ' AND "	
	_cQuery += " SZD.D_E_L_E_T_ = ' ' "
	_cQuery += " ORDER BY ZD_FILIAL,ZD_NUM,ZD_SERIE,ZD_FORNECE,ZD_LOJA "
	_cQuery := ChangeQuery(_cQuery)

	MemoWrite("\SYSTEM\QUERY\PETR11AA.SQL",_cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"SZDTMP",.T.,.T.)

	dbSelectArea("SZDTMP")
	dbGoTop()
	If SZDTMP->QTDREG > 0
		_lLibera :=.F.
	EndIf
	SZDTMP->(dbCloseArea())
	
EndIF

lMsErroAuto := .F.  // Alex Borges - 30/04/2014 - Chamado 296131

//Alterado por Jose Francisco  - 04/05/2010                          
If _lLibera 
	If _cZDTipo == 'NCC'
	   	DbSelectArea("SE1")
   		DbSetOrder(2)
   		DbSeek(xFilial("SE1") + _cZDFORNECE + _cZDLOJA + _cZDSERIE + _cZDNUM + _cZDParcela + _cZDTipo) 
   		If RecLock("SE1",.F.)
	  		SE1->E1_A_DIVER  := "N"
	  		MsUnlock()
   		Endif
	Else
   		lAtualizaTit := .T.
   		//Alex Borges -  06/05/2014 - Chamado 296131
		If SZD->ZD_DIVERG = '2' .AND. !Empty(SZD->ZD_DTVENC2)
			aAreaSE2 := SE2->(GetArea())
			// Cria o título NDF
			/* RICARDO LIMA - 17/11/14 */
			_aSE2Incl := {	{"E2_FILIAL"	,Xfilial("SZD")   	,Nil},;
							{"E2_A_CC"		,SZD->ZD_CCNDF   	,Nil},;
				            {"E2_PREFIXO" 	,"NDF" 				,Nil},;
							{"E2_NUM"	  	,SZD->ZD_NUM  		,Nil},; 
			           		{"E2_PARCELA" 	,SZD->ZD_PARCELA   	,Nil},;
			           		{"E2_FORNECE" 	,SZD->ZD_FORNECE	,Nil},;
			           		{"E2_LOJA"	  	,SZD->ZD_LOJA     	,Nil},;
			           		{"E2_NATUREZ"	,GETMV("CE_NATUNDF"),Nil},;
			           		{"E2_TIPO"	  	,"NDF"        		,Nil},;
			           		{"E2_VENCTO"	,SZD->ZD_DTVENC2   	,Nil},;
			           		{"E2_VALOR"	,SZD->ZD_VLRNDF 		,Nil},;
			           		{"E2_HIST"	  	,SZD->ZD_OBSNDF		,Nil}}
			
			MsProcTxt( "Incluindo Título NDF...")
			MSExecAuto({|x,y,z| Fina050(x,y)},_aSE2Incl,,3) //Inclusao
			
			If lMsErroAuto
				MostraErro()
				lAtualizaTit := .F.
			Else
				If RecLock("SZD",.f.)
        			SZD->ZD_PREFNDF := SE2->E2_PREFIXO
           			SZD->ZD_NUMNDF  := SE2->E2_NUM
           			SZD->ZD_PARCNDF := SE2->E2_PARCELA
           			SZD->(MsUnlock())
     			Endif
			Endif
			SE2->(RestArea(aAreaSE2))
		Endif
   		
   		If SZD->ZD_DIVERG = '8'
			// Altera a data de vencimento do título
			_aSE2Alt := {	{"E2_PREFIXO" 	,SE2->E2_PREFIXO	,Nil},;
							{"E2_NUM"	  	,SE2->E2_NUM 		,Nil},; 
			           		{"E2_PARCELA" 	,SE2->E2_PARCELA   	,Nil},;
			           		{"E2_TIPO"	  	,SE2->E2_TIPO      	,Nil},;
			           		{"E2_FORNECE" 	,SE2->E2_FORNECE	,Nil},;
			           		{"E2_LOJA"	  	,SE2->E2_LOJA      	,Nil},;
			           		{"E2_VENCTO"	,SZD->ZD_DTVENC1   	,Nil}}
			
			MsProcTxt( "Alterando Vencimento do Título...")
			MSExecAuto({|x,y,z| Fina050(x,y,z)},_aSE2Alt,,4) //Alteração
			
			If lMsErroAuto
				MostraErro()
				lAtualizaTit := .F.
			Endif
		Endif
   		
   		DbSelectArea("SE2")
   		DbSetOrder(6)
   		DbSeek(xFilial("SE2")+ _cZDFORNECE + _cZDLOJA + _cZDSERIE + _cZDNUM ) // Cristiane 06/12/05 
   		Do While ! SE2->(Eof()) .and. _cZDFORNECE + _cZDLOJA + _cZDSERIE + _cZDNUM == SE2->E2_FORNECE + SE2->E2_LOJA + SE2->E2_PREFIXO + SE2->E2_NUM
     		If lAtualizaTit // Alex Borges - 30/04/2014 - Chamado 296131
     			If RecLock("SE2",.f.)
        			SE2->E2_DIVERG := "N"
           	   		SE2->(MsUnlock())
     			Endif
     		EndIf
     		SE2->(dbSkip())
   		Enddo
	EndIf
Else
 	Aviso( "Divergência" , "Pagamento ainda não liberado pois ainda existe(m) divergência(s) para o título/parcelas !!!" , {"Ok"} )
EndIf

If !lMsErroAuto // Alex Borges - 30/04/2014 - Chamado 296131
	//Alterado por Cristiane Giabardo - 31/05/2007
	DbSelectArea("SCS")
	If RecLock("SCS",.F.)
	   SCS->CS_SALDO -= _nZDValor
	   MsUnLock()
	Endif
	
	//Felipe - 09/07/13 - Envia WF ao solicitante e comprador
	If _lContAlc .AND. _cGrpDiv <> _cGrpSX6
		If _lEnvSoli .OR. ( !Empty(SZD->ZD_PEDIDO) .AND. _lEnvComp ) //Felipe - 10/09/13 - Se habilitado o envio
			U_ALUCOM46(5,cCodUser,"02",.F.,,cAprov2)
		Else
			U_COM44ENC( "100003" , SZD->ZD_A_WFID) //Encerra o processo
		EndIf
	EndIf
	
	If RecLock("SZD",.f.) // Alex Borges -  30/04/2014 - Chamado 296131 - Melhoria de consistência
		ZD_DTLIB2  := ddatabase
	    ZD_A_CdUs2 := &_cCRWUser
		MsUnlock()
	EndIf
Else
	If RecLock("SZD",.f.)
		ZD_LIBFIN  := ""
		ZD_USULIBF := ""
		MsUnlock()
	Endif  
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Ver_AlcN2 ³ Autor ³                       ³ Data ³ 17.06.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica acesso, alcada, limite para o usuario liberar a    ³±±
±±³          ³divergencia no nivel II.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCom                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Katia Bugov ³21112005³      ³Melhorias Solicitadas no projeto tit man. ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                            

Static Function Ver_AlcN2()

Local _aAntAtu := GetArea()
Local _aSALAnt := SAL->(GetArea())
Local _uUserbn := ""

_nCRWFlag := 1

If SZD->ZD_LIBERA <> 'S'

   _cCRWMens := "A Divergencia ainda não foi liberada, no primeiro nível !"
   Alert(_cCRWMens)
   _nCRWFlag := 1  
   Return(.f.)
   
Endif 

If u_HPetr11()
	_cCRWMens := 'Não e permitido aprovar esta divergencia. Pois o aprovador N1 é de mesmo nivel de hierarquia do aprovador N2'
	MsgInfo(_cCRWMens)
	_nCRWFlag := 1  
	Return(.f.)
EndIf

// Alex Borges - 29/01/2014 - Chamado 301935
//Verifica se o aprovador esta ausente
If u_ChkAusen()
	_nCRWFlag := 1  
	Return(.f.)
EndIf

If UPPER(ALLTRIM(SubStr(CUSERNAME,1,15))) == "ADMINISTRADOR" //Fernando Avelar - CH 256491 - 07/11/12
   _nCRWFlag := 0
Else
   DbSelectArea("SAK")
   DbSetOrder(2)
   If DbSeek(xFilial("SAK") + &_cCRWUser)
      MaSalAlc(SAK->AK_COD,CTOD('01'+'/'+str(MONTH(dDatabase))+'/'+str(YEAR(dDatabase))),.t.) // Katia (JMJ) - 21/11/2005 (Atualiza Saldo SCS)
      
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

	  //Felipe - 19/09/13 - Nao permite que o beneficiario libere a divergencia
	  ElseIf !Empty(_cFornSZD) .AND. _cFornSZD == SAK->AK_A_FORN
         _cCRWMens := "Não é permitido que o beneficiário da divergência: <" + UPPER(ALLTRIM(SZD->ZD_NREDUZ)) + "> consiga libera-la. Favor verificar!!!"
         MsgInfo(_cCRWMens,"Não Permitido N2")
	     _nCRWFlag := 1
	  Else
	     If UPPER(ALLTRIM(SubStr(CUSERNAME,1,15))) $ UPPER(ALLTRIM(SZD->ZD_USULIB)) .or. substr(UPPER(ALLTRIM(SZD->ZD_USULIB)),1,5) == substr(UPPER(ALLTRIM(SubStr(CUSERNAME,1,15))),1,5) //Fernando Avelar - CH 256491 - 07/11/12
	        _cCRWMens := "Nao e permitido que o mesmo usuario que efetuou a Liberacao Nivel 1 da divergencia: <" + UPPER(ALLTRIM(SubStr(CUSERNAME,1,15)))+ "> consiga efetuar a liberacao nivel 2. Favor verificar."//Fernando Avelar - CH 256491 - 07/11/12
	        Alert(_cCRWMens)
	        _nCRWFlag := 1
		 Else
		    If UPPER(AllTrim(SubStr(CUSERNAME,1,10))) $ UPPER(ALLTRIM(SZD->ZD_USUAR)) //Fernando Avelar - CH 256491 - 07/11/12
               _cCRWMens := "Nao e permitido que o mesmo usuario que Solucionou a divergencia: <" + UPPER(ALLTRIM(SZD->ZD_USUAR)) + "> consiga libera-la. Favor verificar."
		       Alert(_cCRWMens)
		       _nCRWFlag := 1
		    Else
		       DbSelectArea("SAK")
		       DbSetOrder(2)
		       If DbSeek(xFilial("SAK") + &_cCRWUser)
		          _nCRWLimite:=SAK->AK_LIMMAX   //Eduardo 26/09/2000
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
					 //If _nZDValor > _nCRWLimite   //Eduardo 26/09/2000    //Alex Borges - 13/03/18 - Chamado:362811
					 If  !U_ALUCOM78(_nZDValor,SZD->ZD_A_GAPR,SAK->AK_A_NIVEL,SAK->AK_COD)
					    _cCRWMens := "Usuario <" + UPPER(AllTrim(SubStr(CUSERNAME,1,15))) + "> sem limite de aprovacao para liberar divergencias. Favor verificar. Limite por Operacao : " + Str(_nCRWLimite) //Fernando Avelar - CH 256491 - 07/11/12					    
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
				     _cCRWMens := "Usuario <" + UPPER(AllTrim(SubStr(CUSERNAME,1,15))) + "> sem limite de aprovacao para liberar divergencias. Favor verificar." //Fernando Avelar - CH 256491 - 07/11/12				     
				     Alert(_cCRWMens)
				     _nCRWFlag := 1
				  Endif
			   Else
			      _cCRWMens := "Usuario <" + UPPER(AllTrim(SubStr(CUSERNAME,1,15))) + "> nao cadastrado como Aprovador. Favor verificar." //Fernando Avelar - CH 256491 - 07/11/12		      
			      Alert(_cCRWMens)
				  _nCRWFlag := 1
			   Endif
			Endif
		 Endif
      Endif
   Else
      _cCRWMens := "Usuario <" + UPPER(AllTrim(SubStr(CUSERNAME,1,15))) + "> nao cadastrado como Aprovador. Favor verificar."  //Fernando Avelar - CH 256491 - 07/11/12     
      Alert(_cCRWMens)
      _nCRWFlag := 1
   EndIf
Endif

//Felipe - 09/07/13 - Valida Grupo de aprovacao da divergencia
If _nCRWFlag = 0 .AND. _lContAlc 

	_nCRWFlag := 1
	If Empty(SZD->ZD_A_GAPR)  
		_cCRWMens := "Divergência sem Grupo de Aprovação, não poderá ser aprovada. Favor verificar."
		MsgInfo( _cCRWMens , "Sem Grupo" )
	Else

		dbSelectArea("SAL")
		dbSetOrder(2)
		dbSeek( xFilial("SAL") + SZD->ZD_A_GAPR + "02" )
		While SAL->(!Eof()) .AND. SAL->AL_FILIAL + SAL->AL_COD + SAL->AL_NIVEL == xFilial("SAL") + SZD->ZD_A_GAPR + "02"
			If SAL->AL_USER == __cUserId
				_nCRWFlag := 0
				cAprov2 := SAL->AL_APROV
				Exit
			EndIf
			SAL->(dbSkip())
		End
		
		If _nCRWFlag = 1
			_cCRWMens := "Usuário <" + UPPER(AllTrim(SubStr(CUSERNAME,1,15))) + "> não pertence ao grupo de Aprovação N2 dessa divergência. Favor verificar."
			MsgInfo( _cCRWMens , "Grupo: " + SZD->ZD_A_GAPR )
		EndIf
		
	EndIf

EndIf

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
