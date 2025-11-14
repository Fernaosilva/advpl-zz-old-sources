#INCLUDE "mntutil_contador.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "Fileio.ch"
#INCLUDE "tbiconn.ch"

//---------------------------------------------------------------------
// Fonte destinado apenas as funções que tenham relação com
// contador. Ex.: Verificação de histórico, retorno de contador, etc.
// Antes de adicionar uma função aqui, verifique se atende a este
// requisito.
//---------------------------------------------------------------------

//---------------------------------------------------------------------
/*/{Protheus.doc} NGREGIHIST

Posiciona no intervalo de valores válidos do historico (STP)

@param cVBEM	- Código do bem             - Obrigatório
@param nPOSCON	- Valor do contador         - Obrigatório
@param dVLEIT	- Data da leitura         	- Obrigatório
@param cVHORA	- Hora da leitura           - Obrigatório
@param nTIPOC	- Tipo do contador ( 1/2 )	- Obrigatório

@author Inácio Luiz Kolling
@since 11/03/2003
@version 1.0
@return  nVARDBEM - variacao
         nACUMCHK - acumulado
         nVIRAD   - viradas
         nPOSCCHK - contador
         cHORACHK - hora

/*/
//---------------------------------------------------------------------
Function NGREGIHIST(cVBEM,nPOSCON,dVLEIT,cVHORA,nTIPOC)

	Local nPOSCCHK,nVARDBEM,nACUMCHK,nVIRAD,cHORACHK
	Local vARQVAR  := If(nTIPOC = 1,{'ST9','STP','STP->TP_FILIAL','STP->TP_CODBEM','STP->TP_ACUMCON','STP->TP_POSCONT',;
	                                       'STP->TP_VIRACON','STP->TP_DTLEITU','STP->TP_HORA'},;
									{'TPE','TPP','TPP->TPP_FILIAL','TPP->TPP_CODBEM','TPP->TPP_ACUMCO','TPP->TPP_POSCON',;
									       'TPP->TPP_VIRACO','TPP->TPP_DTLEIT','TPP->TPP_HORA'})

	Store 0 To nPOSCCHK,nVARDBEM,nACUMCHK,nVIRAD
	cHORACHK := ' :  '

	dbSelectArea(vARQVAR[1])
	dbSetOrder(01)
	dbSeek(xFilial(vARQVAR[1])+cVBEM)

	dbSelectArea(vARQVAR[2])
	dbSetOrder(5)
	dbSeek(xfilial(vARQVAR[2])+cVBEM+Dtos(dVLEIT)+cVHORA,.T.)
	If Eof()
		dbSkip(-1)
	Else
		If &(vARQVAR[3]) == xFILIAL(vARQVAR[2]) .And. &(vARQVAR[4]) <> cVBEM
			dbSkip(-1)
		Endif
	Endif
	If &(vARQVAR[3]) == xFILIAL(vARQVAR[2]) .And. &(vARQVAR[4]) = cVBEM
		nACUMCHK := &(vARQVAR[5])
		nPOSCCHK := &(vARQVAR[6])
		nVIRAD   := &(vARQVAR[7])
		cHORACHK := &(vARQVAR[9])
		If &(vARQVAR[8]) > dVLEIT
			dbSkip(-1)
			If &(vARQVAR[3]) == xFILIAL(vARQVAR[2]) .And. &(vARQVAR[4]) <> cVBEM
				dbSkip(-1)
			Endif
		Endif
		If !Bof() .And. &(vARQVAR[3]) == xFILIAL(vARQVAR[2]) .And. &(vARQVAR[4]) = cVBEM
			If &(vARQVAR[8]) = dVLEIT
				If &(vARQVAR[9]) < cVHORA
					nACUMCHK := &(vARQVAR[5])
					nPOSCCHK := &(vARQVAR[6])
					nVIRAD   := &(vARQVAR[7])
					cHORACHK := &(vARQVAR[9])
				Endif
			Else
				nACUMCHK := &(vARQVAR[5])
				nPOSCCHK := &(vARQVAR[6])
				nVIRAD   := &(vARQVAR[7])
				cHORACHK := &(vARQVAR[9])
			Endif
		Endif
		nDIFECO  := If(nPOSCON >= nPOSCCHK,nPOSCON - nPOSCCHK,nPOSCCHK - nPOSCON)
		nACUMCHK := nACUMCHK + nDIFECO
	Else
		nACUMCHK := nPOSCON
	Endif

	nVARDBEM := NGVARIADT(cVBEM,dVLEIT,nTIPOC,nACUMCHK,.F.,.T.)

Return {nVARDBEM,nACUMCHK,nVIRAD,nPOSCCHK,cHORACHK}
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGACUMEHIS³ Autor ³In cio Luiz Kolling    ³ Data ³11/03/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Procura o contador acumulado especial ( ANTES/DEPOIS )      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cBEM     - C¢digo do bem                       - Obrigat¢rio³±±
±±³          ³dDATA    - Data da leitura                     - Obrigat¢rio³±±
±±³          ³cHORA    - Hora da leitura                     - Obrigat¢rio³±±
±±³          ³nTIPC    - Tipo do contador                    - Obrigat¢rio³±±
±±³          ³cTIPR    - Tipo do registro (A - Anterior                   ³±±
±±³          ³                             D - Depois                     ³±±
±±³          ³                             P - Proximo ou exato)          ³±±
±±³          ³                             E - Exato ou anterior          ³±±
±±³          ³cFilTa   - Codigo da filial                    - Nao Obrig. ³±±
±±³          ³cCondi   - Condicao                            - Nao Obrig. ³±±
±±³          ³lComFil  - Acesso com a filial (indice)        - Nao Obrig. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³ vCONTAU                                                    ³±±
±±³          ³ vCONTAU[1] - Valor do contador                             ³±±
±±³          ³ vCONTAU[2] - Valor do acumulado                            ³±±
±±³          ³ vCONTAU[3] - Data do Lancamento                            ³±±
±±³          ³ vCONTAU[4] - Hora do Lancamento                            ³±±
±±³          ³ vCONTAU[5] - Viradas                                       ³±±
±±³          ³ vCONTAU[6] - Variacao dia                                  ³±±
±±³          ³ vCONTAU[7] - Tipo do Lancamento                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GENERICO                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGACUMEHIS(cBEM,dDATA,hHORA,nTIPC,cTIPR,cFilTa,cCondi,lComFil,cPlaca)

	Local nTIPOCO := If(nTIPC = NIL,1,nTIPC)
	Local cTIPORE := If(cTIPR = NIL,1,cTIPR)

	Private vCONTAU := {0,0,Ctod('  /  /  '),Space(5),0,0,Space(Len(stp->tp_tipolan))}
	Private lTestFi := If(lComFil = Nil,.T.,lComFil)
	Private cFilHiA := ""
	Private vARQCON := If(nTIPOCO = 1,{'STP','STP->TP_FILIAL','STP->TP_CODBEM','STP->TP_DTLEITU','STP->TP_HORA','STP->TP_POSCONT','STP->TP_ACUMCON',;
	                                         'STP->TP_VIRACON','STP->TP_VARDIA','STP->TP_TIPOLAN','TP_CODBEM+DTOS(TP_DTLEITU)+TP_HORA'},;
									  {'TPP','TPP->TPP_FILIAL','TPP->TPP_CODBEM','TPP->TPP_DTLEIT','TPP->TPP_HORA','TPP->TPP_POSCON','TPP->TPP_ACUMCO',;
									         'TPP->TPP_VIRACO','TPP->TPP_VARDIA','TPP->TPP_TIPOLA','TPP_CODBEM+DTOS(TPP_DTLEIT)+TPP_HORA'})

	If IsInCallStack("MNTA655") .And. !Empty(cPlaca)
		dbSelectArea("ST9")
		dbSetOrder(14)
		If dbSeek(cPlaca)
			cFilHiA := ST9->T9_FILIAL
		EndIf
	Else
		cFilHiA := NGTROCAFILI(vARQCON[1],cFilTa)
	EndIf

	dbSelectArea(vARQCON[1])
	Dbsetorder(5) //FILIAL+CODBEM+DTLEITU+HORA
	dbSeek(cFilHiA+cBEM+Dtos(dDATA)+hHORA,.T.)

	If !Eof()
		If  &(vARQCON[3]) = cBEM .And. &(vARQCON[4]) = dDATA .And. &(vARQCON[5]) = hHORA .And. &(vARQCON[2]) = cFilHiA
			NGACUMEHI2(vARQCON[1],vARQCON[2],vARQCON[3],vARQCON[6],vARQCON[7],vARQCON[4],vARQCON[5],cBEM,cTIPR,dDATA,hHORA,cFilHiA,vARQCON[8],cCondi,vARQCON[9],vARQCON[10])
		Else

			If (&(vARQCON[2]) + &(vARQCON[3])) <> (cFilHiA + cBEM)
				dbSkip(-1)
			EndIf

			If !Bof() .And. &(vARQCON[3]) = cBEM
				NGACUMEHI2(vARQCON[1],vARQCON[2],vARQCON[3],vARQCON[6],vARQCON[7],vARQCON[4],vARQCON[5],cBEM,cTIPR,dDATA,hHORA,cFilHiA,vARQCON[8],cCondi,vARQCON[9],vARQCON[10])
			EndIf
		EndIf
	Else
		dbSkip(-1)
		If !Bof() .And. &(vARQCON[3]) = cBEM .And. &(vARQCON[2]) = cFilHiA
			NGACUMEHI2(vARQCON[1],vARQCON[2],vARQCON[3],vARQCON[6],vARQCON[7],vARQCON[4],vARQCON[5],cBEM,cTIPR,dDATA,hHORA,cFilHiA,vARQCON[8],cCondi,vARQCON[9],vARQCON[10])
		EndIf
	EndIf

Return vCONTAU
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGACUMEHI2³ Autor ³In cio Luiz Kolling    ³ Data ³11/03/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Procura o contador acumulado especial ( ANTES/DEPOIS )      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cALIARQ  - Alias do arquivo  (P/ Pesquisa)     - Obrigat¢rio³±±
±±³          ³cARQFIL  - Filial do arquivo (P/ Pesquisa)     - Obrigat¢rio³±±
±±³          ³cARQBEM  - C¢digo do bem     (P/ Pesquisa)     - Obrigat¢rio³±±
±±³          ³cPOSCON  - Contador          (P/ Pesquisa)     - Obrigat¢rio³±±
±±³          ³cACUMCO  - Acumulado         (P/ Pesquisa)     - Obrigat¢rio³±±
±±³          ³dDATARQ  - Data Arquivo      (P/ Pesquisa)     - Obrigat¢rio³±±
±±³          ³cHORARQ  - Hora Arquivo      (P/ Pesquisa)     - Obrigat¢rio³±±
±±³          ³cBEMPAR  - C¢digo do bem     (P/ Comparacao)   - Obrigat¢rio³±±
±±³          ³cTIPOR2  - Tipo do registro (A/D)              - Obrigat¢rio³±±
±±³          ³dDATAPE  - Data da pesquisa                    - Obrigat¢rio³±±
±±³          ³cHORAPE  - Hora da pesquisa                    - Obrigat¢rio³±±
±±³          ³cFilTa2  - Codigo da filial                    - Nao Obrig. ³±±
±±³          ³nNUMVIRA - Numero de virada do contador        - Obrigatorio³±±
±±³          ³cCondi   - Condicao                            - Nao Obrig. ³±±
±±³          ³nVARDIAH - Variacao dia                        - Obrigatorio³±±
±±³          ³cTIPOLAN - Tipo do lancamento                  - Obrigatorio³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Usado     ³ NGACUMEHIS                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³ nill                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGACUMEHI2(cALIARQ,cARQFIL,cARQBEM,cPOSCON,cACUMCO,dDATARQ,cHORARQ,cBEMPAR,cTIPOR2,dDATAPE,cHORAPE,cFilTa2,nNUMVIRA,cCondi,nVARDIAH,cTIPOLAN)

	Local lRegAnt := .F.

	cEOFBOF := If(cTIPOR2 = 'A','!Bof()','!Eof()')

	While &(cEOFBOF) .And. &(cARQBEM) = cBEMPAR .And. &(vARQCON[2]) = cFilHiA
		lExit := .F.
		If &(cEOFBOF) .And. &(cARQBEM) = cBEMPAR .And. &(vARQCON[2]) = cFilHiA
			If cTIPOR2 = 'A'
				If &(dDATARQ) <= dDATAPE
					If &(dDATARQ) < dDATAPE
						NGACUMEHEX(cCondi)
					Else
						If &(cHORARQ) < cHORAPE
							NGACUMEHEX(cCondi)
						Endif
					Endif
				Endif
			Elseif  cTIPOR2 = 'D'
				If &(dDATARQ) >= dDATAPE
					If &(dDATARQ) > dDATAPE
						NGACUMEHEX(cCondi)
					Else
						If &(cHORARQ) > cHORAPE
							NGACUMEHEX(cCondi)
						Endif
					Endif
				Endif
			Elseif  cTIPOR2 = 'E' //Exato ou menor (Anterior)
				If &(dDATARQ) = dDATAPE .And. &(cHORARQ) = cHORAPE
					NGACUMEHEX(cCondi)
				Else
					If &(dDATARQ) <= dDATAPE
						If &(dDATARQ) < dDATAPE
							NGACUMEHEX(cCondi)
						Else
							If &(cHORARQ) < cHORAPE
								NGACUMEHEX(cCondi)
							Else
								dbSkip(-1)
								If !BoF() .And. &(cARQBEM) = cBEMPAR .And. &(vARQCON[2]) = cFilHiA
									NGACUMEHEX(cCondi)
									lRegAnt := .T.
								Else
									dbSkip()
									NGACUMEHEX(cCondi)
								EndIf
							EndIf
						EndIf
					Else
						dbSkip(-1)
						If !Bof() .And. &(cARQBEM) = cBEMPAR .And. &(vARQCON[2]) = cFilHiA
							NGACUMEHEX(cCondi)
							lRegAnt := .T.
						Else
							dbSkip()
							NGACUMEHEX(cCondi)
						EndIf
					EndIf
				EndIf
			Else
				lExit := .T.
			Endif
		Endif

		If lExit
			NGACUMAVET(cPOSCON,cACUMCO,dDATARQ,cHORARQ,nNUMVIRA,nVARDIAH,cTIPOLAN)
			Exit
		Endif

		If cTIPOR2 = "A"
			dbSkip(-1)
		Else
			dbSkip(If(!lRegAnt,1,-1))
			cEOFBOF := If(!lRegAnt,cEOFBOF,'!Bof()')
		Endif
	End
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGACUMEHEX³ Autor ³In cio Luiz Kolling    ³ Data ³08/10/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Alimenta a variavel lExit e faz a consistencia do registro  ³±±
±±³          ³do historico do contador                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cCondi   - Condicao de filtro do historico     - Nao Obrig. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Usado     ³ NGACUMEHI2                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³ nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGACUMEHEX(cCondi)
	If cCondi = Nil
		lExit := .T.
	Else
		If &(cCondi)
			lExit := .T.
		Endif
	Endif
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGACUMAVET³ Autor ³In cio Luiz Kolling    ³ Data ³11/03/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Alementa o vetor do acumulado especial                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cPOSCON  - Contador          (P/ Pesquisa)     - Obrigat¢rio³±±
±±³          ³cACUMCO  - Acumulado         (P/ Pesquisa)     - Obrigat¢rio³±±
±±³          ³dDATARQ  - Data Arquivo      (P/ Pesquisa)     - Obrigat¢rio³±±
±±³          ³cHORARQ  - Hora Arquivo      (P/ Pesquisa)     - Obrigat¢rio³±±
±±³          ³cNUMRVIR - Virada do contador(P/ Pesquisa)     - Obrigat¢rio³±±
±±³          ³cVARDIA  - Virada do contador(P/ Pesquisa)     - Obrigat¢rio³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Usado     ³ NGACUMEHI2                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³ nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGACUMAVET(cPOSCON,cACUMCO,dDATARQ,cHORARQ,cNUMRVIR,cVARDIA,cTIPOLAN)
	vCONTAU[1] := &(cPOSCON)
	vCONTAU[2] := &(cACUMCO)
	vCONTAU[3] := &(dDATARQ)
	vCONTAU[4] := &(cHORARQ)
	vCONTAU[5] := &(cNUMRVIR)
	vCONTAU[6] := &(cVARDIA)
	vCONTAU[7] := &(cTIPOLAN)
Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGACUMHIST³ Autor ³In cio Luiz Kolling    ³ Data ³11/03/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Procura o contador acumulado e/ou projeto                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cBEM     - C¢digo do bem                       - Obrigat¢rio³±±
±±³          ³dDATA    - Data da leitura                     - Obrigat¢rio³±±
±±³          ³cHORA    - Hora da leitura                     - Obrigat¢rio³±±
±±³          ³nTIPC    - Tipo do contador                    - Obrigat¢rio³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³vetor                                                       ³±±
±±³          ³ vetor[1] - Valor do contador                               ³±±
±±³          ³ vetor[2] - Valor do acumulado                              ³±±
±±³          ³ vetor[3] - .T./.F.  .T. - Contadores projetados            ³±±
±±³          ³                     .F. - Contadores reais (nao projetados)³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGACUMHIST(cBEM,dDATA,hHORA,nTIPC)
	Local nTIPOCO := If(nTIPC = NIL,1,nTIPC)
	Local nCONTAD,nCONTA1,nCONTA2,nHORA1,nHORA2,nACUMLO,nACUML1,nACUML2,nVADSTP
	Local dDTSTP1,dDTSTP2,lDATAIG,lPROJET
	Local vARQCON := If(nTIPOCO = 1,{'STP','stp->tp_filial','stp->tp_codbem',;
	'stp->tp_dtleitu','stp->tp_hora',;
	'stp->tp_acumcon','stp->tp_poscont',;
	'stp->tp_vardia'},;
	{'TPP','tpp->tpp_filial','tpp->tpp_codbem',;
	'tpp->tpp_dtleit','tpp->tpp_hora',;
	'tpp->tpp_acumco','tpp->tpp_poscon',;
	'tpp->tpp_vardia'})

	Store Ctod('  /  /  ') To dDTSTP1,dDTSTP2
	Store .F.              To lDATAIG,lPROJET
	Store 0 To nCONTAD,nCONTA1,nCONTA2,nHORA1,nHORA2,nACUMLO,nACUML1,nACUML2,nVADSTP

	dbSelectArea(vARQCON[1])
	Dbsetorder(5)
	dbSeek(xfilial(vARQCON[1])+cBEM+Dtos(dDATA)+hHORA,.T.)

	If !Eof()
		If &(vARQCON[2]) = xfilial(vARQCON[1]) .And. &(vARQCON[3]) = cBEM;
		.And. &(vARQCON[4]) = dDATA .And. &(vARQCON[5]) = hHORA
			nACUMLO := &(vARQCON[6])
			nCONTAD := &(vARQCON[7])
		Else
			lPROJET := .T.
			If &(vARQCON[2]) = xfilial(vARQCON[1]) .And. &(vARQCON[3]) <> cBEM
				dbSkip(-1)
			Endif
			If !Bof() .And. &(vARQCON[2]) = xfilial(vARQCON[1]) .And. &(vARQCON[3]) = cBEM
				If &(vARQCON[4]) >= dDATA
					nACUML2 := &(vARQCON[6])
					dDTSTP2 := &(vARQCON[4])
					nVADSTP := &(vARQCON[8])
					nHORA2  := &(vARQCON[5])
					nCONTA2 := &(vARQCON[7])
					dbSkip(-1)
					If !Bof() .And. &(vARQCON[2]) = xfilial(vARQCON[1]) .And. &(vARQCON[3]) = cBEM
						nACUML1 := &(vARQCON[6])
						dDTSTP1 := &(vARQCON[4])
						lDATAIG := If(dDTSTP1 = dDTSTP2,.T.,.F.)
						nHORA1  := &(vARQCON[5])
						nCONTA1 := &(vARQCON[7])
					Endif
					If Empty(nACUML1)
						nACUMLO := nACUML2 - (nVADSTP * (dDATA - dDTSTP2))
						nCONTAD := nCONTA2 - (nVADSTP * (dDATA - dDTSTP2))
					Else
						nACUMLO := nACUML2 - ((nACUML2 - nACUML1) / (dDTSTP2 - dDTSTP1)) * (dDTSTP2 - dDATA)

						nCONTAD := If(nCONTA2 >= nCONTA1,;
						nCONTA2 - ((nCONTA2 - nCONTA1) / (dDTSTP2 - dDTSTP1)) * (dDTSTP2 - dDATA),;
						nCONTA1 + ((nACUML2 - nACUML1) / (dDTSTP2 - dDTSTP1)) * (dDATA - dDTSTP1))

						If lDATAIG .And. nACUML2 <> nACUML1
							nHORMI1 := Round((HTON(nHORA2) - HTON(nHORA1)) * 60,0)
							nHORMI2 := Round((HTON(nHORA2) - HTON(hHORA)) * 60,0)
							nACUMLO := nACUML2 - ((nACUML2 - nACUML1) / nHORMI1) * nHORMI2
						Endif

						If lDATAIG .And. nCONTA2 <> nCONTA1
							nHORMI1 := Round((HTON(nHORA2) - HTON(nHORA1)) * 60,0)
							nHORMI2 := Round((HTON(nHORA2) - HTON(hHORA)) * 60,0)

							nCONTAD := If(nCONTA2 >= nCONTA1,;
							nCONTA2 - ((nCONTA2 - nCONTA1) / nHORMI1) * nHORMI2,;
							nCONTA1 + ((nACUML2 - nACUML1) / nHORMI1) * nHORMI2)
						Endif

					Endif
				Else
					If &(vARQCON[4]) <= dDATA
						nACUML1 := &(vARQCON[6])
						nCONTA1 := &(vARQCON[7])
						dDTSTP1 := &(vARQCON[4])
						nVADSTP := &(vARQCON[8])
						nHORA1  := &(vARQCON[5])
						dbSkip()
						If !Eof() .And. &(vARQCON[2]) = xfilial(vARQCON[1]) .And. &(vARQCON[3]) = cBEM
							nACUML2 := &(vARQCON[6])
							nCONTA2 := &(vARQCON[7])
							dDTSTP2 := &(vARQCON[4])
							nHORA2  := &(vARQCON[5])
							lDATAIG := If(dDTSTP1 = dDTSTP2,.T.,.F.)
						Endif
						If Empty(nACUML2)
							nACUMLO := nACUML1 + (nVADSTP * (dDATA - dDTSTP1))
							nCONTAD := nCONTA1 + (nVADSTP * (dDATA - dDTSTP1))
						Else
							nACUMLO := nACUML2 - ((nACUML2 - nACUML1) / dDTSTP2 - dDTSTP1) * (dDTSTP2 - dDATA)

							nCONTAD := If(nCONTA2 >= nCONTA1,;
							nCONTA2 - ((nCONTA2 - nCONTA1) / dDTSTP2 - dDTSTP1) * (dDTSTP2 - dDATA),;
							nCONTA1 + ((nACUML2 - nACUML1) / dDTSTP2 - dDTSTP1) * (dDATA - dDTSTP1))

							If lDATAIG .And. nACUML2 <> nACUML1
								nHORMI1 := Round((HTON(nHORA2) - HTON(nHORA1)) * 60,0)
								nHORMI2 := Round((HTON(nHORA2) - HTON(hHORA)) * 60,0)
								nACUMLO := nACUML2 - ((nACUML2 - nACUML1) / nHORMI1) * nHORA2
							Endif

							If lDATAIG .And. nCONTA2 <> nCONTA1
								nHORMI1 := Round((HTON(nHORA2) - HTON(nHORA1)) * 60,0)
								nHORMI2 := Round((HTON(nHORA2) - HTON(hHORA)) * 60,0)

								nCONTAD := If(nCONTA2 >= nCONTA1,;
								nCONTA2 - ((nCONTA2 - nCONTA1) / nHORMI1) * nHORA2,;
								nCONTA1 + ((nACUML2 - nACUML1) / nHORMI1) * nHORA2)
							Endif
						Endif
					Endif
				Endif
			Endif
		Endif
	Else
		dbSkip(-1)
		If !Bof() .And. &(vARQCON[2]) = xfilial(vARQCON[1]) .And. &(vARQCON[3]) = cBEM
			lPROJET := .T.
			nACUMLO := &(vARQCON[6]) + ( &(vARQCON[8]) * (dDATA - &(vARQCON[4])) )
			nCONTAD := &(vARQCON[7]) + ( &(vARQCON[8]) * (dDATA - &(vARQCON[4])) )
		Endif
	Endif
Return {Round(nCONTAD,0),Round(nACUMLO,0),lPROJET}
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGTRETCON ³ Autor ³In cio Luiz Kolling    ³ Data ³11/03/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Processa hist¢rio dos contadores                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cBEM     - C¢digo do bem                       - Obrigat¢rio³±±
±±³          ³dLEIT    - Data da leitura                     - Obrigat¢rio³±±
±±³          ³nPOSCONT - Valor do contador                   - Obrigat¢rio³±±
±±³          ³cVHORA   - Hora da leitura                     - Obrigat¢rio³±±
±±³          ³nTIPOC   - Tipo do contador                    - Obrigat¢rio³±±
±±³          ³vNREPAC  - Vetor com os elementos nao repassar - Nao Obrig. ³±±
±±³          ³lGERAUT  - Gera O.S. automatica                - Nao Obrig. ³±±
±±³          ³cTIPOLAN - Tipo de lancamento                  - Nao Obrig. ³±±
±±³          ³cFilTroc - Filial de troca de acesso           - Nao Obrig. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³OBS:      ³Nao poder  ter registro duplicado                           ³±±
±±³          ³Ex: MESMO BEM DATA E HORA                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³ .T.                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGTRETCON(cBEM,dLEIT,nPOSCONT,cHORAL,nTIPOC,vNREPAC,lGERAUT,cTIPOLAN,cFilTroc)

	Local lVIRADA    := .F.
	Local lATUSTP    := .T.
	Local lNOVSTP    := .F.
	Local lViraFilho := .F.
	Local nDIFERE    := 0
	Local nDiffFilho := 0
	Local nIncrFilho := 0
	Local vARQCON    := If(nTIPOC = 1,{'ST9','STP',;
						  'STP->TP_FILIAL' ,'STP->TP_CODBEM',;
						  'STP->TP_DTLEITU','STP->TP_POSCONT',;
						  'STP->TP_VARDIA' ,'STP->TP_ACUMCON',;
						  'STP->TP_VIRACON','ST9->T9_LIMICON',;
						  'ST9->T9_POSCONT','ST9->T9_CONTACU',;
						  'ST9->T9_VIRADAS','STP->TP_HORA',;
						  'STP->TP_TIPOLAN'},;
						  {'TPE','TPP',;
						  'TPP->TPP_FILIAL','TPP->TPP_CODBEM',;
						  'TPP->TPP_DTLEIT','TPP->TPP_POSCON',;
						  'TPP->TPP_VARDIA','TPP->TPP_ACUMCO',;
						  'TPP->TPP_VIRACO','TPE->TPE_LIMICO',;
						  'TPE->TPE_POSCON','TPE->TPE_CONTAC',;
						  'TPE->TPE_VIRADA','TPP->TPP_HORA',;
						  'TPP->TPP_TIPOLA'})
	Local lFrota     := NGVERUTFR()
	Local lGESTP     := .T.
	Local mm         := 0
	Local nn         := 0
	Local xm         := 0
	Local cTIPLA     := If(cTIPOLAN = NIL,"C",cTIPOLAN), cTipoFilho := cTIPLA
	Local vNREPAS    := If (vNREPAC <> NIL,Aclone(vNREPAC),{})
	Local nACUMULPE  := 0
	Local nX         := 0
	Local lENTRADA   := .F. // Variavel que indica se Bem Filho não participou do incremento do contador

	Private nDifF    := 0
	Private aESTSTZ  := {}
	Private cFamiPai := ""
	Private cTipMPai := ""

	If nPOSCONT > 0

		cFilCon := NGTROCAFILI(vARQCON[1],cFilTroc)
		cFilHis := NGTROCAFILI(vARQCON[2],cFilTroc)

		dbSelectArea(vARQCON[1])
		dbSetOrder(1)
		If dbSeek(cFilCon+cBEM)

			dbSelectArea(vARQCON[2])
			dbSetOrder(5)
			dbSeek(cFilHis+cBEM+Dtos(dLEIT)+cHORAL,.T.)
			nREGSTP := Recno()

			If Eof()
				// FINAL DO ARQUIVO
				dbSelectArea(vARQCON[2])
				dbSkip(-1)
				If !Bof()
					If &(vARQCON[3]) == cFilHis .And. &(vARQCON[4]) == cBEM
						If &(vARQCON[5]) <= dLEIT
							If &(vARQCON[5]) == dLEIT .And. &(vARQCON[6]) == nPOSCONT

								lATUSTP := .F.
								NGGRAVAHIS(cBEM,nPOSCONT,&(vARQCON[7]),dLEIT,&(vARQCON[8]), &(vARQCON[9]),cHORAL,nTIPOC,cTIPLA,cFilHis,cFilCon)
								lGESTP := .F.
							Else

								lNOVSTP := .T.
								lVIRADA := If(nPOSCONT < &(vARQCON[6]),.T.,.F.)
								nDIFERE := If(lVIRADA,(&(vARQCON[10]) - &(vARQCON[11])) + nPOSCONT, nPOSCONT - &(vARQCON[6]))

								nACUMUL := &(vARQCON[12]) + nDIFERE

								If Type("nDifCont") <> 'U' .And. Type("nAcum655") <> 'U' .And. Type("nAcu6552") <> 'U'
									If nTIPOC = 1 .And. nAcum655 > 0
										nACUMUL := nAcum655
									ElseIf nTIPOC = 2 .And. nAcu6552 > 0
										nACUMUL := nAcu6552
									Endif
								Endif

								nVIRADA := If(lVIRADA,&(vARQCON[13]) + 1,&(vARQCON[13]))
								nVARDIA := NGVARIADT(cBEM,dLEIT,nTIPOC,nACUMUL,.F.,.F.,cFilHis,cFilCon)

								NGATUCONT(cBEM,dLEIT,nPOSCONT,nACUMUL,nVARDIA,nTIPOC,lVIRADA,.F.,cFilCon)

								dbSelectArea(vARQCON[2])
								NGGRAVAHIS(cBEM,nPOSCONT,nVARDIA,dLEIT,nACUMUL,nVIRADA,cHORAL,nTIPOC,cTIPLA,cFilHis,cFilCon)
								lGESTP := .F.
								dbSelectArea(vARQCON[2])
							Endif
						Else

						Endif
					Else

						// TALVEZ NAO SEJA NECESSARIO TER O IF ABAIXO

						If &(vARQCON[5]) = dLEIT .And. &(vARQCON[6]) = nPOSCONT
							lATUSTP := .F.
							nACUMUL := &(vARQCON[8])
							nVIRADA := &(vARQCON[9])
							nVARDIA := &(vARQCON[7])
						Else
							lNOVSTP := .T.
							nDIFERE := nPOSCONT - &(vARQCON[11])
							nACUMUL := &(vARQCON[12]) + nDIFERE
							nVIRADA := &(vARQCON[13])
							nVARDIA := NGVARIADT(cBEM,dLEIT,nTIPOC,nACUMUL,.F.,.F.,cFilHis,cFilCon)

							NGATUCONT(cBEM,dLEIT,nPOSCONT,nACUMUL,nVARDIA,nTIPOC,lVIRADA,.F.,cFilCon)
						Endif

						dbSelectArea(vARQCON[2])
						NGGRAVAHIS(cBEM,nPOSCONT,nVARDIA,dLEIT,nACUMUL,nVIRADA,cHORAL,nTIPOC,cTIPLA,cFilHis,cFilCon)
						lGESTP := .F.
						dbSelectArea(vARQCON[2])

					Endif
				Else

					If Bof()
						lATUSTP := .T.
						lGESTP  := .T.
					Else
						lNOVSTP := .T.
						lVIRADA := If(nPOSCONT < &(vARQCON[11]),.T.,.F.)
						nDIFERE := If(lVIRADA,(&(vARQCON[10]) - &(vARQCON[11])) + nPOSCONT, nPOSCONT - &(vARQCON[11]))
						nACUMUL := &(vARQCON[12]) + nDIFERE
						nVIRADA := If(lVIRADA,&(vARQCON[13]) + 1,&(vARQCON[13]))
						nVARDIA := NGVARIADT(cBEM,dLEIT,nTIPOC,nACUMUL,.F.,.F.,cFilHis,cFilCon)

						NGATUCONT(cBEM,dLEIT,nPOSCONT,nACUMUL,nVARDIA,nTIPOC,lVIRADA,.F.,cFilCon)

						dbSelectArea(vARQCON[2])
						NGGRAVAHIS(cBEM,nPOSCONT,nVARDIA,dLEIT,nACUMUL,nVIRADA,cHORAL,nTIPOC,cTIPLA,cFilHis,cFilCon)
						lGESTP := .F.
						dbSelectArea(vARQCON[2])
					Endif
				Endif
			Else

				If &(vARQCON[3]) == cFilHis .And. &(vARQCON[4]) == cBEM

					If &(vARQCON[5]) == dLEIT .And. &(vARQCON[6]) == nPOSCONT
						lATUSTP := .F.
						NGGRAVAHIS(cBEM,nPOSCONT,&(vARQCON[7]),dLEIT,&(vARQCON[8]), &(vARQCON[9]),cHORAL,nTIPOC,cTIPLA,cFilHis,cFilCon)
						lGESTP  := .F.
						nDIFERE := nPOSCONT - &(vARQCON[6])
						If FindFunction("MNTVERATV") .And. MNTVERATV(cBEM,dLEIT,SubStr(cHORAL,1,5))
							nACUMUL := &(vARQCON[8])+nDIFERE
						Else
							nACUMUL := &(vARQCON[8])
						EndIf

						nVIRADA := &(vARQCON[9])
					Else
						If &(vARQCON[5]) == dLEIT .And. nPOSCONT > &(vARQCON[6]) .And. &(vARQCON[15]) <> "Q"
							//Se o registro anterior for uma Quebra, deixa posicionado nele, pois este sera o Contador valido para o resto dos calculos
							dbSkip(-1)
							If &(vARQCON[3]) <> cFilHis .Or. &(vARQCON[4]) <> cBEM .Or. &(vARQCON[15]) <> "Q"
								dbSkip() //Se nao for uma Quebra, ou for um historico de outro Bem, deixa o registro normal
							EndIf
							nDIFERE := nPOSCONT - &(vARQCON[6])
							If FindFunction("MNTVERATV") .And. MNTVERATV(cBEM,dLEIT,SubStr(cHORAL,1,5))
								nACUMUL := &(vARQCON[8])+nDIFERE
							Else
								nACUMUL := &(vARQCON[8])
							EndIf

							nVIRADA := &(vARQCON[9])
							nVARDIA := NGVARIADT(cBEM,dLEIT,nTIPOC,nACUMUL,.F.,.F.,cFilHis,cFilCon)

							dbSelectArea(vARQCON[2])
							NGGRAVAHIS(cBEM,nPOSCONT,nVARDIA,dLEIT,nACUMUL,nVIRADA,cHORAL,nTIPOC,cTIPLA,cFilHis,cFilCon)
							lGESTP := .F.
							dbSelectArea(vARQCON[2])
						Else
							dDATAINI := Ctod(' /  /  ')
							nPOSCINI := 0
							nACOMINI := 0
							nVIRAINI := 0
							cHORAINI := Space(5)

							dDATAFIM := &(vARQCON[5])
							nPOSCFIM := &(vARQCON[6])
							cHORAFIM := &(vARQCON[14])
							nACOMFIM := &(vARQCON[8])
							nVIRAFIM := &(vARQCON[9])

							dbSkip(-1)
							If !Bof()
								If &(vARQCON[3]) == cFilHis .And. &(vARQCON[4]) = cBEM
									dDATAINI := &(vARQCON[5])
									nPOSCINI := &(vARQCON[6])
									cHORAINI := &(vARQCON[14])
									nACOMINI := &(vARQCON[8])
									nVIRAINI := &(vARQCON[9])
								Endif
							Endif

							If !Empty(nPOSCINI)
								If nPOSCONT < nPOSCINI .And. nPOSCONT < nPOSCFIM

									lVIRADA := .T.
									nDIFERE := (&(vARQCON[10]) - nPOSCINI)+nPOSCONT
									nACUMUL := nACOMINI+nDIFERE
									nVIRADA := nVIRAINI + 1

									nVARDIA := NGVARIADT(cBEM,dLEIT,nTIPOC,nACUMUL,.F.,.F.,cFilHis,cFilCon)

									dbSelectArea(vARQCON[2])
									NGGRAVAHIS(cBEM,nPOSCONT,nVARDIA,dLEIT,nACUMUL,nVIRADA,cHORAL,nTIPOC,cTIPLA,cFilHis,cFilCon)
									lGESTP := .F.
									dbSelectArea(vARQCON[2])

								Else

									nDIFERE := nPOSCONT-&(vARQCON[6])
									If FindFunction("MNTVERATV") .And. MNTVERATV(cBEM,dLEIT,SubStr(cHORAL,1,5))
										nACUMUL := &(vARQCON[8])+nDIFERE
									Else
										nACUMUL := &(vARQCON[8])
									EndIf
									nVIRADA := &(vARQCON[9])
									nVARDIA := NGVARIADT(cBEM,dLEIT,nTIPOC,nACUMUL,.F.,.F.,cFilHis,cFilCon)

									dbSelectArea(vARQCON[2])
									NGGRAVAHIS(cBEM,nPOSCONT,nVARDIA,dLEIT,nACUMUL,nVIRADA,cHORAL,nTIPOC,cTIPLA,cFilHis,cFilCon)
									lGESTP := .F.
									dbSelectArea(vARQCON[2])

								Endif

							Else

								nDIFERE := nPOSCFIM - nPOSCONT
								nACUMUL := nACOMFIM - nDIFERE
								nVIRADA := nVIRAFIM

								nVARDIA := NGVARIADT(cBEM,dLEIT,nTIPOC,nACUMUL,.F.,.F.,cFilHis,cFilCon)

								dbSelectArea(vARQCON[2])
								NGGRAVAHIS(cBEM,nPOSCONT,nVARDIA,dLEIT,nACUMUL,nVIRADA,cHORAL,nTIPOC,cTIPLA,cFilHis,cFilCon)
								lGESTP := .F.
								dbSelectArea(vARQCON[2])

							Endif
						Endif
					Endif
				Else

					DbSkip(-1)
					If !Bof()

						If &(vARQCON[3]) == cFilHis .And. &(vARQCON[4]) = cBEM
							If &(vARQCON[5]) = dLEIT .And. &(vARQCON[6]) = nPOSCONT
								lATUSTP := .F.
								NGGRAVAHIS(cBEM,nPOSCONT,&(vARQCON[7]),dLEIT,&(vARQCON[8]), &(vARQCON[9]),cHORAL,nTIPOC,cTIPLA,cFilHis,cFilCon)
								lGESTP := .F.
							Else
								If nPOSCONT < &(vARQCON[6])

									lVIRADA := .T.
									nDIFERE := (&(vARQCON[10]) - &(vARQCON[6]))+nPOSCONT
									If FindFunction("MNTVERATV") .And. MNTVERATV(cBEM,dLEIT,SubStr(cHORAL,1,5))
										nACUMUL := &(vARQCON[8])+nDIFERE
									Else
										nACUMUL := &(vARQCON[8])
									EndIf
									nVIRADA := &(vARQCON[9]) + 1

									nVARDIA := NGVARIADT(cBEM,dLEIT,nTIPOC,nACUMUL,.F.,.F.,cFilHis,cFilCon)

									dbSelectArea(vARQCON[2])
									NGGRAVAHIS(cBEM,nPOSCONT,nVARDIA,dLEIT,nACUMUL,nVIRADA,cHORAL,nTIPOC,cTIPLA,cFilHis,cFilCon)
									lGESTP := .F.
									dbSelectArea(vARQCON[2])

								Else

									nDIFERE := nPOSCONT-&(vARQCON[6])
									If FindFunction("MNTVERATV") .And. MNTVERATV(cBEM,dLEIT,SubStr(cHORAL,1,5))
										nACUMUL := &(vARQCON[8])+nDIFERE
									Else
										nACUMUL := &(vARQCON[8])
									EndIf
									nVIRADA := &(vARQCON[9])
									nVARDIA := NGVARIADT(cBEM,dLEIT,nTIPOC,nACUMUL,.F.,.F.,cFilHis,cFilCon)

									dbSelectArea(vARQCON[2])
									NGGRAVAHIS(cBEM,nPOSCONT,nVARDIA,dLEIT,nACUMUL,nVIRADA,cHORAL,nTIPOC,cTIPLA,cFilHis,cFilCon)
									lGESTP := .F.
									dbSelectArea(vARQCON[2])

								Endif
							Endif
						Endif

					Else

						nDIFERE := 0
						nACUMUL := nPOSCONT - nDIFERE
						nVIRADA := 0

						nVARDIA := NGVARIADT(cBEM,dLEIT,nTIPOC,nACUMUL,.F.,.F.,cFilHis,cFilCon)

						dbSelectArea(vARQCON[2])
						NGGRAVAHIS(cBEM,nPOSCONT,nVARDIA,dLEIT,nACUMUL,nVIRADA,cHORAL,nTIPOC,cTIPLA,cFilHis,cFilCon)
						lGESTP := .F.
						dbSelectArea(vARQCON[2])

					Endif

				Endif

			Endif

			nIncrFilho := nDIFERE //Armazena a diferenca do contador para usar no filho, sem considerar a virada (abaixo) do Pai
			// INCLUI O NOVO REGISTRO DO BEM PAI
			If lATUSTP
				If lGESTP
					NGGRAVAHIS(cBEM,nPOSCONT,1,dLEIT,st9->t9_contacu,st9->t9_viradas,cHORAL,nTIPOC,cTIPLA,cFilHis,cFilCon)
				Endif
				nDIFERE := If(lVIRADA,nACUMUL,nDIFERE)
				NGRECALHIS(cBem,nDIFERE,nPOSCONT,dLEIT,nTIPOC,.T.,lVIRADA,.T.,,cFilCon,cFilHis)
			Endif

			nACUMULPE := If(Type("nACUMUL")=='U',0,nACUMUL)

			// CARREGAR OS BENS FILHOS A PARTIR DE E RECALCULAR
			aESTSTZ := NGCOMPPCONT(cBEM,dLEIT,cHORAL,cFilCon)
			If NGIFDBSEEK("ST9",cBEM,1,,cFilCon)
				cFamiPai := ST9->T9_CODFAMI
				cTipMPai := If(lFrota,ST9->T9_TIPMOD,"")//ST9->T9_TIPMOD
			Endif

			// TINHA ESTRUTURA NO INTERVALO DE DIAS ???
			nDifF := nDIFERE

			If Len(aESTSTZ) > 0

				If NGCADICBASE("TQ1_SUSPEN","A","TQ1",.F.)
					NGMARKSUSP(AllTrim(Str(nTIPOC)))
				Endif

				// ORDENA A MATRIZ DOS BENS MOVIMENTADOS
				aESTORD := Asort(aESTSTZ,,,{|x,y| x[1] < y[1] .And. x[2] < y[2]})

				// EXTRAI A DATA INICIO DE CADA BEM MOVIMENTADO
				aESTREC := {}
				For mm := 1 To Len(aESTORD)
					dbSelectArea("ST9")
					dbSetOrder(1)
					If dbSeek(cFilCon +  aESTSTZ[mm,1])
						If ST9->T9_TEMCONT $ 'P/I'
							If aSCAN(aESTREC,{|x| x[1] == aESTORD[mm][1]}) = 0
								dbSelectArea("STZ")
								dbSetOrder(02)
								dbSeek(NGTROCAFILI("STZ",cFilCon)+aESTSTZ[mm,1]+DTOS(aESTSTZ[mm,2])+If(Empty(aESTSTZ[mm,4]),"E","S")+aESTSTZ[mm,3])
								Aadd(aESTREC,{aESTORD[mm][1],aESTORD[mm][2],aESTORD[mm][3],aESTORD[mm][6], STZ->TZ_BEMPAI})
							EndIf
						EndIf
					Endif
				Next mm

				// RECALCULA OS BENS FILHOS A PARTIR DA DATA
				For nn := 1 To Len(aESTREC)
					If vNREPAS <> NIL
						If Len(vNREPAS) > 0
							If aSCAN(vNREPAS,{|x| x == aESTREC[nn][1]}) > 0
								Loop
							Endif
						Endif
					Endif
					dbSelectArea(vARQCON[1])
					dbSetOrder(1)
					If dbSeek(cFilCon+aESTREC[nn][1])

						nDiffFilho := nDIFERE //Diferenca percorrida pelo Pai, com virada (caso o Pai tenha feito virada)
						cTipoFilho := cTIPLA  //Tipo de Lancamento do filho
						lViraFilho := lVIRADA //Virada de Contador do Filho

						//Contadores controlados pelo Pai nao possuem virada
						If vARQCON[1] == "ST9" .And. ST9->T9_TEMCONT == "P"
							nDiffFilho := nIncrFilho //Diferenca percorrida pelo Pai -> sem fazer virada
							cTipoFilho := If(cTipoFilho <> "V", cTipoFilho, "C") //Tipo de Lancamento do filho -> filho nao tem virada se controlado pelo Pai
							lViraFilho := .F. //Virada de Contador do Filho -> nao existe
						EndIf

						//---------------------------------------------------------------------------
						// Se a Data+Hora for igual a entrada do componente não poderá ser feita a
						// alteração de contador, pois o componente não participou deste incremento.
						//---------------------------------------------------------------------------
						lENTRADA := .F.
						If DTOS(dLEIT)+cHORAL == DTOS(aESTREC[nn][2])+aESTREC[nn][3]
							nDiffFilho := 0
							lENTRADA := .T.
						EndIf

						dbSelectArea(vARQCON[2])
						dbSetOrder(5)

						// VERIFICAR QUAL A POSI€ÇO QUE IRµ CAIR PARA PEGAR O ACUMULADO
						// CALCULAR A VARIACAO DIA

						// INCLUIR O NOVO REGISTRO NO STP
						// RECALCULAR OS REGISTRO POSTERIORES
						// ATUALIZAR O ST9
						dbSeek(cFilHis+aESTREC[nn][1]+Dtos(dLEIT)+cHORAL,.T.)
						If Eof()
							dbSkip(-1)
						Else
							If &(vARQCON[3]) == cFilHis .And. &(vARQCON[4]) <> aESTREC[nn][1]
								dbSkip(-1)
								If &(vARQCON[3]) == cFilHis .And. &(vARQCON[4]) <> aESTREC[nn][1]
									dbSkip()
								Endif
							Endif
						Endif
						If &(vARQCON[3]) == cFilHis .And. &(vARQCON[4]) = aESTREC[nn][1]
							nACUMUL := &(vARQCON[8])
							If &(vARQCON[5]) > dLEIT
								dbSkip(-1)
							Endif
							If !Bof() .And. &(vARQCON[3]) == cFilHis .And. &(vARQCON[4]) = aESTREC[nn][1]
								If &(vARQCON[5]) = dLEIT
									If &(vARQCON[14]) < cHORAL
										nACUMUL := &(vARQCON[8])
									Else
										dbSkip(-1)
										If !Bof() .And. &(vARQCON[3]) == cFilHis .And. &(vARQCON[4]) = aESTREC[nn][1]
											nACUMUL := &(vARQCON[8])
										Endif
									Endif
								Else
									nACUMUL := &(vARQCON[8])
								Endif
							Endif
							If lViraFilho
								nACUMUL += ( (&(vARQCON[10]) - &(vARQCON[6])) + nPOSCONT )
							Else
								nACUMUL += nDiffFilho
							EndIf
						Else
							nACUMUL := &(vARQCON[12]) + nDiffFilho
						Endif

						nVIRADA := &(vARQCON[9])

						nVARDIA := NGVARIADT(aESTREC[nn][1],dLEIT,nTIPOC,nACUMUL,.F.,.F.,cFilHis,cFilCon)

						dbSelectArea(vARQCON[2])
						NGGRAVAHIS(aESTREC[nn][1],nPOSCONT,nVARDIA,dLEIT,nACUMUL,nVIRADA,cHORAL,nTIPOC,cTipoFilho,cFilHis,cFilCon)
						dbSelectArea(vARQCON[2])

						//Recalcula o Historico do Contador do Filho
						NGRECALHIS(aESTREC[nn][1],nDiffFilho,nPOSCONT,dLEIT,nTIPOC,.T.,lViraFilho,.T.,,cFilCon,cFilHis)
					Endif
				Next nn
			Endif
		Endif
	Endif

	If ExistBlock("NGUTIL4C")
		ExecBlock("NGUTIL4C",.F.,.F.,{cBEM,dLEIT,cHORAL,nPOSCONT,nACUMULPE})
	Endif

Return nDIFERE
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGATUCONT ³ Autor ³In cio Luiz Kolling    ³ Data ³11/03/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza o contador                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cBEMT9   - C¢digo do bem                       - Obrigat¢rio³±±
±±³          ³dLEITT9  - Data da leitura                     - Obrigat¢rio³±±
±±³          ³nPOSCT9  - Valor do contador                   - Obrigat¢rio³±±
±±³          ³nACUMUT9 - Valor do contador acumulado         - Obrigat¢rio³±±
±±³          ³nVARDT9  - Valor da varia‡Æo dia               - Obrigat¢rio³±±
±±³          ³nTIPOC   - Tipo do contador                    - Obrigat¢rio³±±
±±³          ³lVIRA    - Indice se houve virada              - Obrigat¢rio³±±
±±³          ³lRECSTP  - Indice se foi recalculado STP       - Obrigat¢rio³±±
±±³          ³cFilNov  - Codigo da filial                    - Nao Obrig. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³ .T.                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGATUCONT(cBEMT9,dLEITT9,nPOSCT9,nACUMUT9,nVARDT9,nTIPOC,lVIRA,;
	lRECSTP,cFilNov)
	Local lGRAVRES := .F.
	Local vATUBEMC := If(nTIPOC = 1,{'ST9','st9->t9_dtultac','st9->t9_poscont',;
	'st9->t9_contacu','st9->t9_vardia',;
	'st9->t9_viradas'},;
	{'TPE','tpe ->tpe_dtulta','tpe ->tpe_poscon',;
	'tpe ->tpe_contac','tpe ->tpe_vardia',;
	'tpe ->tpe_virada'})

	Local cFilArq := NGTROCAFILI(vATUBEMC[1],cFilNov)

	dbSelectArea(vATUBEMC[1])
	dbSetOrder(1)
	If dbSeek(cFilArq+cBEMT9)
		RecLock(vATUBEMC[1],.F.)
		If dLEITT9 > &(vATUBEMC[2])
			&(vATUBEMC[2]) := dLEITT9
			&(vATUBEMC[3]) := nPOSCT9
			lGRAVRES := .T.
		ElseIf dLEITT9 = &(vATUBEMC[2])
			If nPOSCT9 <> &(vATUBEMC[3]) .And. nACUMUT9 > &(vATUBEMC[4])
				&(vATUBEMC[3]) := nPOSCT9
				lGRAVRES := .T.
			Endif
		ElseIf lRECSTP
			lGRAVRES := .T.
		Endif

		If lGRAVRES
			&(vATUBEMC[4]) := nACUMUT9
			&(vATUBEMC[5]) := nVARDT9
			&(vATUBEMC[6]) := If(lVIRA,&(vATUBEMC[6])+1,&(vATUBEMC[6]))
		Endif
		MsUnLock(vATUBEMC[1])
	Endif
Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³NGGRAVAHIS³ Autor ³In cio Luiz Kolling    ³ Data ³11/03/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gera registro de historico ( STP )                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cVBEM   - C¢digo do bem                        - Obrigat¢rio³±±
±±³          ³nVCONT  - Valor do contador                    - Obrigat¢rio³±±
±±³          ³nVVARD  - Valor da varia‡Æo dia                - Obrigat¢rio³±±
±±³          ³dVDLEIT - Data da leitura                      - Obrigat¢rio³±±
±±³          ³nVACUM  - Valor do contador acumulado          - Obrigat¢rio³±±
±±³          ³nVIRACO - N£mero de viradas ia                 - Obrigat¢rio³±±
±±³          ³cVHORA  - Hora do lancamento                   - Obrigat¢rio³±±
±±³          ³nTIPOC  - Tipo do contador ( 1/2 )             - Obrigat¢rio³±±
±±³          ³cTIPOL  - Tipo de lancamento                   - Obrigat¢rio³±±
±±³          ³cFIHIS  - Codigo da filial do historico        - Obrigat¢rio³±±
±±³          ³cFICON  - Codigo da filial do contador         - Obrigat¢rio³±±
±±³          ³cOrigem  - Nome do programa origem (Ex: MNTAXXX)             ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³ .T.                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGGRAVAHIS(cVBEM,nVCONT,nVVARD,dVDLEIT,nVACUM,nVIRACO,cVHORA,;
	nTIPOC,cTIPOL,cFIHIS,cFICON,cOrigem)
	Local cPLATP := Replicate('0',Len(stp->tp_ordem))
	Local cLANTP := If(cTIPOL = Nil .Or. Empty(cTIPOL),"C",cTIPOL)
	Local lApropri:= NGCADICBASE("TP_APROPRI","A","STP",.F.) .And. NGCADICBASE("TPP_APROPR","A","TPP",.F.) .And. AllTrim(GetNewPar("MV_NGINTER","N")) == "M"
	Local lOrigem := NGCADICBASE("TP_ORIGEM","A","STP",.F.) .And. NGCADICBASE("TPP_ORIGEM","A","TPP",.F.)
	Local cOSSTP
	Local cFICONG  := If(nTIPOC = 1,NGTROCAFILI("ST9",cFICON),NGTROCAFILI("TPE",cFICON))
	Local cFIHISG  := If(nTIPOC = 1,NGTROCAFILI("STP",cFIHIS),NGTROCAFILI("TPP",cFIHIS))
	Local lSeek    := .F.
	Local cApropri := '2'

	Default cOrigem := ''

	If nTIPOC = 1
		dbselectArea('ST9')
		dbSetOrder(1)
		If dbseek(cFICONG+cVBEM)
			dbselectArea('STP')
			dbSetOrder(05)
			If !dbSeek(cFIHISG+cVBEM+DTOS(dVDLEIT)+cVHORA)

				cOSSTP := GETSXENUM('STP','TP_ORDEM',cFIHISG+x2path('STP'))
				ConfirmSX8()

				// Evita duplicidade de registros
				lSeek := .T.
				While lSeek
					dbSelectArea("STP")
					dbSetOrder(1)
					lSeek := dbSeek(cFIHISG + cOSSTP + cPLATP + cVBEM + DTOS(dDataBase))
					If lSeek

						cOSSTP := GETSXENUM('STP','TP_ORDEM',cFIHISG+x2path('STP'))
						ConfirmSX8()

						If lApropri
							cApropri := If(MNA385APR(cVBEM,dVDLEIT,cVHORA,1,.T.),'1','2')
						EndIf

					EndIf
				End

				//Variação dia nao pode ser menor que 1
				If nVVARD < 1
					nVVARD := 1
				EndIf

				dbSetOrder(5)

				dbselectArea("STP")
				RecLock("STP",.T.)
				STP->TP_FILIAL  := cFIHISG
				STP->TP_ORDEM   := cOSSTP
				STP->TP_PLANO   := cPLATP
				STP->TP_CODBEM  := cVBEM
				STP->TP_CCUSTO  := st9->t9_ccusto
				STP->TP_CENTRAB := st9->t9_centrab
				STP->TP_DTORIGI := dDataBase
				STP->TP_DTREAL  := dDataBase
				STP->TP_POSCONT := nVCONT
				STP->TP_VARDIA  := nVVARD
				STP->TP_DTULTAC := dVDLEIT
				STP->TP_DTLEITU := dVDLEIT
				STP->TP_SITUACA := "L"
				STP->TP_TERMINO := "S"
				STP->TP_USULEI  := If(Len(STP->TP_USULEI) > 15,cUsername,Substr(cUsuario,7,15))
				STP->TP_TEMCONT := st9->t9_temcont
				STP->TP_ACUMCON := nVACUM
				STP->TP_VIRACON := nVIRACO
				STP->TP_HORA    := cVHORA
				STP->TP_TIPOLAN := cLANTP
				If lApropri
					STP->TP_APROPRI := cApropri
				EndIf
				If lOrigem
					STP->TP_ORIGEM := IIf( !Empty(cOrigem), cOrigem, fGetOrigem() )
				EndIf
				MsUnLock("STP")
			EndIf
		Endif
	Else
		nACUMPP := nVACUM
		nVVARDP := nVVARD
		dbSelectArea('TPE')
		dbSetOrder(1)
		If dbSeek(cFICONG+cVBEM)
			dbSelectArea('TPP')
			dbSetOrder(2)
			If !dbSeek(cFIHISG+cVBEM)
				nACUMPP := tpe->tpe_contac
				nVVARDP := tpe->tpe_vardia
			Endif
		Else
			dbSelectArea('TPP')
			dbSetOrder(2)
			If !dbSeek(cFIHISG+cVBEM)
				nACUMPP := 0
				nVVARDP := 1
			Endif
		Endif

		dbSelectArea('TPP')
		dbSetOrder(5)
		If !dbSeek(cFIHISG+cVBEM+DTOS(dVDLEIT)+cVHORA)

			cOSSTP := GETSXENUM('TPP','TPP_ORDEM',cFIHISG+x2path('TPP'))
			ConfirmSX8()

			If lApropri
				cApropri := If(MNA385APR(cVBEM,dVDLEIT,cVHORA,2,.T.),'1','2')
			EndIf

			// Evita duplicidade de registros
			lSeek := .T.
			While lSeek
				dbSelectArea("TPP")
				dbSetOrder(1)
				lSeek := dbSeek(cFIHISG + cOSSTP + cPLATP + cVBEM)
				If lSeek

					cOSSTP := GETSXENUM('TPP','TPP_ORDEM',cFIHISG+x2path('TPP'))
					ConfirmSX8()

				EndIf
			End
			dbSetOrder(5)

			dbSelectArea("TPP")
			RecLock("TPP",.T.)
			TPP->TPP_FILIAL := cFIHISG
			TPP->TPP_ORDEM  := cOSSTP
			TPP->TPP_PLANO  := cPLATP
			TPP->TPP_CODBEM := cVBEM
			TPP->TPP_CCUSTO := st9->t9_ccusto
			TPP->TPP_CENTRA := st9->t9_centrab
			TPP->TPP_DTORIG := dDataBase
			TPP->TPP_DTREAL := dDataBase
			TPP->TPP_POSCON := nVCONT
			TPP->TPP_VARDIA := nVVARDP
			TPP->TPP_DTULTA := dVDLEIT
			TPP->TPP_DTLEIT := dVDLEIT
			TPP->TPP_SITUAC := "L"
			TPP->TPP_TERMIN := "S"
			TPP->TPP_USULEI := If(Len(TPP->TPP_USULEI) > 15,cUsername,Substr(cUsuario,7,15))
			TPP->TPP_ACUMCO := nACUMPP
			TPP->TPP_VIRACO := nVIRACO
			TPP->TPP_HORA   := cVHORA
			TPP->TPP_TIPOLA := cLANTP
			If lApropri
				TPP->TPP_APROPR := cApropri
			EndIf
			If lOrigem
				TPP->TPP_ORIGEM := IIf( !Empty(cOrigem), cOrigem, fGetOrigem() )
			EndIf
			MsUnLock("TPP")
		EndIf
	Endif

	//-------------------------
	// Incrementa a Km do Pneu
	//-------------------------
	If nTIPOC == 1
		NGKMTQS(cVBEM,dVDLEIT,cVHORA)
	EndIf

Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} fGetOrigem
Identifica o fonte chamador para função NGGravaHis, quando não informado

@since  21/09/17
@author Felipe Nathan Welter
@version P12
@return  cOrigem: código do programa origem
/*/
//---------------------------------------------------------------------
Static Function fGetOrigem()

    Local aFontes := Array(20)
	Local nX      := 0
	Local cOrigem := ""

    aEVal(aFontes,{ |x,y| aFontes[y] := ProcName(y) })
    nPos := aScan(aFontes, { |x| Len(x)              == 7      .And.; //Testa [MNTA830]
	                             Type(SubStr(x,5,3)) == 'N'    .And.; //Testa MNTA[830]
								 SubStr(x,1,3) $ 'MNT/EST/TMS' .And.; //Testa [MNT]A830
								 SubStr(x,4,1) $ 'A/C/R/V/W/I/X/H' }) //Testa MNT[A]830

	If nPos > 0
		cOrigem := aFontes[nPos]
	EndIf

Return cOrigem

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGVARIADT ³ Autor ³In cio Luiz Kolling    ³ Data ³11/03/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Calcula a varia‡Æo dia do bem                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cCODBEM  - C¢digo do bem                       - Obrigatorio³±±
±±³          ³dDATALEI - Data da leitura                     - Obrigat¢rio³±±
±±³          ³nTIPOC   - Tipo do contador ( 1/2)             - Obrigat¢rio³±±
±±³          ³nACUMSTP - Contador acumulado                  - Obrigat¢rio³±±
±±³          ³lRECAL   - Indica se dever  incluir na array o              ³±±
±±³          ³           Contador Acumulado do STP ou o contador          ³±±
±±³          ³           do parƒmetro nACUMSTP               - Obrigat¢rio³±±
±±³          ³lESTOUR  - Indica se dever  considerar o estouro            ³±±
±±³          ³           da varia‡Æo dia                     - Obrigat¢rio³±±
±±³          ³cFilNov  - Codigo da filial                    - Nao Obrig. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³ .T.                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION NGVARIADT(cCODBEM,dDATALEI,nTIPOC,nACUMSTP,lRECAL,lESTOUR,cFilNov,cFilMulEmp)

	Local nVARDIA := 0
	Local nMIN	  := 0
	Local nMAX	  := 0
	Local cFilTTM := ""
	Local dMIN    := CtoD("  /  /  ")
	Local dMAX    := dMIN
	Local aVARDIA := {}
	Local cALIOLD := Alias()
	Local nORDOLD := IndexOrd()
	Local nREGVAR := GetNewPar("MV_VARDIA",0)
	Local lPRECAL := .T.
	Local aArqBem := If(nTIPOC == 1, {"ST9", "ST9->T9_VARDIA" }, {"TPE", "TPE->TPE_VARDIA"} )
	Local vARQDIA := If(nTIPOC == 1, {'STP','stp->tp_filial','stp->tp_codbem',;
									  'stp->tp_dtleitu','stp->tp_acumcon','stp->tp_vardia'},;
									 {'TPP','tpp->tpp_filial','tpp->tpp_codbem',;
									  'tpp->tpp_dtleit','tpp->tpp_acumco','tpp->tpp_vardia'})

	Local nVARDATU := 0
	Local vLAc := TamSX3(Alltrim(UPPER(Substr(vARQDIA[5],At('>',vARQDIA[5])+1,Len(vARQDIA[5])))))
	//Atualiza filial se enviado como parâmetro na chamada da função
	Local cFilArx  := NGTROCAFILI(vARQDIA[1],cFilNov)

	If !Empty(cFilNov)
		cFilArx := cFilNov
	EndIf

	dbSelectArea(vARQDIA[1])
	While !Bof() .And. cFilArx == &(vARQDIA[2]) .And. &(vARQDIA[3]) == cCODBEM .and. nREGVAR > 0
		If !Empty(&(vARQDIA[4]))
			If !lRECAL
				aadd(aVARDIA,{&(vARQDIA[4]),&(vARQDIA[5]),&(vARQDIA[6])})
			Else
				If lPRECAL
					aadd(aVARDIA,{&(vARQDIA[4]),nACUMSTP,&(vARQDIA[6])})
					lPRECAL := .F.
				Else
					aadd(aVARDIA,{&(vARQDIA[4]),&(vARQDIA[5]),&(vARQDIA[6])})
				Endif
			Endif
			nREGVAR--
		Endif
		dbSkip(-1)
	EndDo

	If !lRECAL
		aadd(aVARDIA,{dDATALEI,nACUMSTP,0})
	Endif

	lVARDIG := .F.

	If Len(aVARDIA) > 0
		aVARDIA := Asort(aVARDIA,,,{|x,y| Dtos(x[1])+Str(x[2],vLAc[1]) < Dtos(y[1])+Str(y[2],vLAc[1])})
		dMIN    := aVARDIA[1][1]
		nMIN    := aVARDIA[1][2]
		dMAX    := aVARDIA[Len(aVARDIA)][1]
		nMAX    := aVARDIA[Len(aVARDIA)][2]
		lVARDIG := If(nMIN = nMAX .And. dMIN = dMAX,.T.,.F.)
	Endif

	If !lVARDIG
		nVARDIA := ROUND ((nMAX - nMIN) / (dMAX - dMIN),0)
	Else
		nVARDIA := If(!Empty(aVARDIA[1][3]),aVARDIA[1][3],aVARDIA[Len(aVARDIA)][3])
	Endif

	nVARDIA := If(nVARDIA <= 0,nVARDATU,nVARDIA)

	If !lESTOUR
		nVARDIA := If(nVARDIA > 999999,999999,nVARDIA)
	Endif

	If !Empty(cALIOLD)
		dbSelectArea(cALIOLD)
		dbSetOrder(nORDOLD)

		aSize(aVARDIA,0)
		aVARDIA := Nil
		aSize(aArqBem,0)
		aArqBem := Nil
		aSize(vARQDIA,0)
		vARQDIA := Nil
	EndIf

Return nVARDIA
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGRECALHIS³ Autor ³In cio Luiz Kolling    ³ Data ³11/03/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Recalcula a varia‡Æo dia                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cVBem   - C¢digo do bem                        - Obrigatorio³±±
±±³          ³nVDIF   - Valor que dever  somado no acumulado - Obrigat¢rio³±±
±±³          ³nVPOSC  - Valor do contador                    - Obrigat¢rio³±±
±±³          ³nDLEIT  - Data da leitura                      - Obrigat¢rio³±±
±±³          ³nTIPOC  - Tipo do contador                     - Obrigat¢rio³±±
±±³          ³lSKIP   - Indica se dever  selecionar um registro anterior  ³±±
±±³          ³          ao registro atual ( bem/filho)       - Obrigatorio³±±
±±³          ³lVIRA   - Indice se houve virada               - Obrigat¢rio³±±
±±³          ³lATUST9 - Indice se sempre atualiza ST9                     ³±±
±±³          ³          No final do recalculo                - Nao Obrig. ³±±
±±³          ³nACUMEX - Aculumador na alteracao do historico - Nao Obrig. ³±±
±±³          ³cFilCon - Filial do contador                   - Nao Obrig. ³±±
±±³          ³cFilHis - Filial do historico do contador      - Nao Obrig. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³ .T.                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGRECALHIS(cVBem,nVDIF,nVPOSC,dDLEIT,nTIPOC,lSKIP,lVIRA,lATUST9,;
	nACUMEX,cFilCon,cFilHis)

	Local aAreaCont := {}

	If IsInCallStack("MNTA435") .Or. IsInCallStack("MNTA420") .Or. IsInCallStack("MNTA656") .Or. IsInCallStack("MNTA655")  //Se a chamada vier da finalização de OS, executa como thread
		If nTipoc == 1
			aAdd(aAreaCont,"STP" )
			aAdd(aAreaCont,STP->(Recno()) )
		Else
			aAdd(aAreaCont,"TPP" )
			aAdd(aAreaCont,TPP->(Recno()) )
		EndIf
		StartJob("NGRECALREG", GetEnvserver(), .F.,;
				 cVBem, nVDIF, nVPOSC, dDLEIT, nTIPOC, lSKIP, lVIRA, lATUST9, nACUMEX, cFilCon, cFilHis,.T.,cEmpAnt,cFilAnt,aAreaCont)
	Else
   		Processa({|lEnd| NGRECALREG(cVBem,nVDIF,nVPOSC,dDLEIT,nTIPOC,lSKIP,;
				 lVIRA,lATUST9,nACUMEX,cFilCon,cFilHis)},STR0001) //"Reprocessando Lancamentos"
	EndIf

Return

Function NGRECALREG(cVBem,nVDIF,nVPOSC,dDLEIT,nTIPOC,lSKIP,lVIRA,lATUST9,;
	nACUMEX,cFilCon,cFilHis,lJob,cEmpAtu,cFilAtu,aAreaCont)

	Local aARQHist := If(nTIPOC == 1,;
						{"STP",; //1
							"STP->TP_FILIAL" ,"STP->TP_CODBEM" ,; //2, 3
							"STP->TP_POSCONT","STP->TP_ACUMCON",; //4, 5
							"STP->TP_DTLEITU","STP->TP_VIRACON",; //6, 7
							"STP->TP_VARDIA" ,"STP->TP_HORA"   ,; //8, 9
							"STP->TP_TIPOLAN"},; //10
						{"TPP",; //1
							"TPP->TPP_FILIAL","TPP->TPP_CODBEM",; //2, 3
							"TPP->TPP_POSCON","TPP->TPP_ACUMCO",; //4, 5
							"TPP->TPP_DTLEIT","TPP->TPP_VIRACO",; //6, 7
							"TPP->TPP_VARDIA","TPP->TPP_HORA"  ,; //8, 9
							"TPP->TPP_TIPOLA"}) //10

	Local aARQCont := If(nTIPOC == 1,;
						{"ST9",; //1
							"ST9->T9_DTULTAC","ST9->T9_POSCONT",; //2, 3
							"ST9->T9_CONTACU","ST9->T9_VARDIA" ,; //4, 5
							"ST9->T9_VIRADAS","ST9->T9_LIMICON",; //6, 7
							"ST9->T9_TEMCONT"},; //8
						{"TPE",; //1
							"TPE->TPE_DTULTA","TPE->TPE_POSCON",; //2, 3
							"TPE->TPE_CONTAC","TPE->TPE_VARDIA",; //4, 5
							"TPE->TPE_VIRADA","TPE->TPE_LIMICO",; //6, 7
							"'S'"}) //8 (Segundo Contador e' sempre contador proprio)

	Local nREGSTP  := 0
	Local lULTIMOR := .T.
	Local nVARDSTP := 0
	Local nACUMSTP := 0
	Local nVIRASTP := 0
	Local nPOSCSTP := 0
	Local nPOSCUTI := 0
	Local nVIRADTI := 0
	Local cHORASTP := ""
	Local nACUMANT := 0
	Local nACUMATU := 0
	Local dDATALEI := cToD("  /  /  ")
	Local cTIPOLAN := ""
	Local IST9ATU  := If(lATUST9 = NIL,.F.,lATUST9)
	Local cFilCont := ""
	Local cFilHist := ""
	Local cFilCTQS := ""
	Local cFILARQ  := ""
	Local cCODBEM  := ""
	Local dDATAMOV := cToD("  /  /  ")
	Local cHORAENT := ""
	Local cTPLAN   := ""

	Local aAreaSave  := {}, aEstBemPai := {}, aAreaSSTP  := {}
	Local cTipLanAtu := "", dDatLanAtu := CTOD(""), cHorLanAtu := ""
	Local cCodBemPai := ""
	Local lAcumulou  := .F., lEntrada := .F.
	Local nContLim   := 0, nContAnt := 0 , nContDiff := 0
	Local nPosScan   := 0
	Local nLanexTot  := 0
	Local cLanex := ''

	Default lJob := .F.

	If lJob
		RPCSetType(3) //Nao utiliza licensa

		//Abre empresa/filial/modulo/arquivos
		RPCSetEnv(cEmpAtu,cFilAtu,"","","MNT")

		dbSelectArea(aAreaCont[1])
		dbGoTo(aAreaCont[2])
	EndIf

	cLanex := Alltrim(SuperGetMv("MV_NGLANEX",.F.,""))

	nVARDSTP := &(aARQHist[8])
	nACUMSTP := &(aARQHist[5])
	nVIRASTP := &(aARQHist[7])
	nPOSCSTP := &(aARQHist[4])
	nPOSCUTI := &(aARQHist[4])
	nVIRADTI := &(aARQHist[7])
	cHORASTP := &(aARQHist[9])
	nACUMANT := &(aARQHist[5])
	nACUMATU := &(aARQHist[5])
	dDATALEI := &(aARQHist[6])
	cTIPOLAN := &(aARQHist[10])
	cFilCont := NGTROCAFILI(aARQCont[1],cFilCon)
	cFilHist := NGTROCAFILI(aARQHist[1],cFilHis)
	cFilCTQS := NGTROCAFILI("TQS",cFilCon)
	cFILARQ := &(aARQHist[2])
	cCODBEM := &(aARQHist[3])
	dDATAMOV := &(aARQHist[6])
	cHORAENT := &(aARQHist[9])
	cTPLAN := &(aARQHist[10])

	If ExistBlock("NGUTIL4S")
		If ExecBlock("NGUTIL4S",.F.,.F.,{&(aARQHist[3]),&(aARQHist[6]),&(aARQHist[9]),IST9ATU,lVIRA,nVPOSC,cFilCont,nVARDSTP,;
		cFilHist,cVBem,nPOSCSTP,nACUMSTP,nACUMATU,nACUMEX,nVDIF,nACUMANT,dDATALEI,nPOSCUTI,nVIRADTI,lSKIP})
			Return .T.
		Endif
	Endif

	dbSelectArea(aARQHist[1])
	If lSKIP
		//Antes de pular o registro para recalcular os demais, verifica se ele mesmo precisa ser atualizado
		aAreaSSTP := STP->(GetArea())
		aAreaSave := GetArea()

		cTipLanAtu := &(aARQHist[10])
		dDatLanAtu := &(aARQHist[6])
		cHorLanAtu := &(aARQHist[9])
		lAcumulou  := .F.

		dbSkip(-1)
		If &(aARQHist[2]) == cFilHist .And. &(aARQHist[3]) == cVBem
			If cTipLanAtu == "Q" //Se o registro e' uma Quebra, deixa o acumulado de acordo com o anterior
				nACUMSTP  := &(aARQHist[5])
				lAcumulou := .T.
			EndIf
		EndIf
		dbSkip()

		//Atualiza o Contador Acumulado do registro do historico
		If lAcumulou .And. &(aARQHist[5]) <> nACUMSTP
			RecLock(aARQHist[1],.F.)
			&(aARQHist[5]) := nACUMSTP
			MsUnLock(aARQHist[1])
		EndIf

		RestArea(aAreaSSTP)
		RestArea(aAreaSave)

		//dbSkip()
	Endif

	ProcRegua(LastRec())

	While !Eof() .And. cFilHist == &(aARQHist[2]) .And. &(aARQHist[3]) == cVBem
		IncProc(STR0002+cVBEM) //"Processando Bem -> "
		nREGSTP  := Recno()
		lULTIMOR := .F.

		cTipLanAtu := &(aARQHist[10])
		dDatLanAtu := &(aARQHist[6])
		cHorLanAtu := &(aARQHist[9])
		lAcumulou  := .F.
		lEntrada   := .F.

		//------------------------------------------------------------------------------
		// Validação específica quando for componente que acaba de entrar na estrutura
		// não incrementar o contador, devendo ser igual ao anterior a este registro
		//------------------------------------------------------------------------------
		If ValType(nVDIF) == "N" .And. nACUMATU == &(aARQHist[5])+nVDIF .And. cTIPOLAN <> "Q" .And. ;
		(NGIFDBSEEK("STZ",&(aARQHist[3])+DTOS(dDatLanAtu)+'E'+cHorLanAtu,2) .Or. ;
		NGIFDBSEEK("STZ",&(aARQHist[3])+DTOS(dDatLanAtu)+'S'+cHorLanAtu,2))
			nACUMSTP := nACUMATU
			lAcumulou := .T.
			lEntrada  := .T.
		EndIf
		If !lAcumulou
			//Condicao especial para se o registro for uma Quebra ou uma Virada; deve ser verificado o registro anterior
			If cTipLanAtu == "Q" .Or. cTipLanAtu == "V"
				dbSelectArea(aARQHist[1])
				dbSkip(-1)
				If &(aARQHist[2]) == cFilHist .And. &(aARQHist[3]) == cVBem
					//Se o atual for uma Quebra, o acumulado atual e' o mesmo do anterior
					If cTipLanAtu == "Q"
						nACUMSTP := &(aARQHist[5])
						lAcumulou := .T.
					ElseIf cTipLanAtu == "V" //Caso o atual seja uma virada, verifica o registro anterior para fazer o acumulo do contador
						//Busca o Bem para receber o Limite do Contador
						dbSelectArea(aARQCont[1])
						dbSetOrder(1)
						If dbSeek(cFilHist+cVBem)
							nContLim  := &(aARQCont[7]) //Limite do Contador
							nContAnt  := &(aARQHist[4]) //Posicao do Contador anterior a virada
							nContDiff := (nContLim - nContAnt) //Diferenca Do Contador ate' a virada

							nACUMSTP  := (nACUMATU + nContDiff) //Acumula o Contador Atual com a Diferenca da Virada
							lAcumulou := .T.
						EndIf
					EndIf
				EndIf
				dbSelectArea(aARQHist[1])
				dbSkip()
			EndIf
		EndIf
		If !lAcumulou
			//Se for controlado pelo Bem Pai, verifica se o esse mesmo reporte para o Pai foi uma Virada
			If &(aARQCont[8]) == "P"
				aAreaSSTP  := STP->(GetArea())
				aAreaSave  := GetArea()
				cCodBemPai := NGBEMPAI(cVBem,dDatLanAtu,cHorLanAtu)
				nContDiff  := 0

				//Busca a Data de Entrada e Saida do Filho na estrutura do Bem Pai
				aEstBemPai := NGRETSTCDT(cCodBemPai,dDatLanAtu,cHorLanAtu)
				nPosScan   := aScan(aEstBemPai, {|x| x[1] == cVBem })
				If nPosScan > 0
					//Se o filho ainda estava na estrutura no periodo
					If dDatLanAtu > aEstBemPai[nPosScan][2] .Or. ( dDatLanAtu == aEstBemPai[nPosScan][2] .And. cHorLanAtu >= aEstBemPai[nPosScan][3]) //Entrada
						If Empty(aEstBemPai[nPosScan][4]) .Or. ( dDatLanAtu < aEstBemPai[nPosScan][4] .Or. (dDatLanAtu == aEstBemPai[nPosScan][4] .And. cHorLanAtu <= aEstBemPai[nPosScan][5]) ) //Saida
							//Busca o lancamento do contador desse Bem Pai para a mesma Data e Hora do filho
							dbSelectArea(aARQHist[1])
							dbSetOrder(5)
							//Se encontrou e foi uma virada para o Pai, recebe a diferenca e joga essa diferenca para o filho, porque o filho nao tem virada
							If dbSeek(cFilHist+cCodBemPai+DTOS(dDatLanAtu)+cHorLanAtu) .And. &(aARQHist[10]) == "V"
								nContAnt := 0
								dbSkip(-1)
								If &(aARQHist[2]) == cFilHist .And. &(aARQHist[3]) == cCodBemPai
									nContAnt := &(aARQHist[5]) //Contador Acumulado Anterior
								EndIf
								dbSkip()
								nContDiff := ( &(aARQHist[5]) - nContAnt - &(aARQHist[4]) ) //Acumulado Atual - Acumulado Anterior - Posicao do Contador Atual da Virada
							EndIf
						EndIf
					EndIf
				EndIf

				RestArea(aAreaSSTP)
				RestArea(aAreaSave)

				If nContDiff > 0
					nACUMSTP  := (nACUMATU + nContDiff) //Acumula o Contador Atual com a Diferenca da Virada
					lAcumulou := .T.
				EndIf
			EndIf
		EndIf

		//Se ja' acumulou o contador, acrescenta a posicao atual
		If lAcumulou
			If !lEntrada
				nACUMSTP += If(cTipLanAtu == "Q", 0, &(aARQHist[4])) //Numa quebra, o contador acumulado e' o mesmo do anterior
			EndIf
		Else //Se nao acumulou o contador, faz o calculo normal
			nDIFA := &(aARQHist[4]) - nPOSCUTI

			nACUMSTP := nACUMSTP + nDIFA

			If nDIFA < 0
				nACUMSTP := If(nACUMEX <> NIL,&(aARQHist[5]) - nACUMEX,&(aARQHist[5])+nVDIF)
			EndIf
		EndIf

		cFILARQ := &(aARQHist[2])
		cCODBEM := &(aARQHist[3])
		dDATAMOV := &(aARQHist[6])
		cHORAENT := &(aARQHist[9])
		cTPLAN := &(aARQHist[10])

		dbSelectArea("STZ")
		dbSetOrder(2) //TZ_FILIAL+TZ_CODBEM+DTOS(TZ_DATAMOV)+TZ_TIPOMOV+TZ_HORAENT
		If dbSeek(cFILARQ + cCODBEM + DToS(dDATAMOV) + "E" + cHORAENT,.T.);
		.And. !(cTIPOLAN $ "QV")
			nACUMSTP := nACUMANT
		ElseIf dbSeek(cFILARQ + cCODBEM + DToS(dDATAMOV) + "S" + cHORAENT,.T.);
		.And. !(cTIPOLAN $ "QV")
			nACUMSTP := nACUMANT
		EndIf
		("STZ")->(DbCloseArea())

		nVARDSTP := NGVARIADT(&(aARQHist[3]),dDatLanAtu,nTIPOC,nACUMSTP,.T.,.F.,cFilHist)
		dbSelectArea(aARQHist[1])
		Dbgoto(nREGSTP)
		RecLock(aARQHist[1],.F.)
		nACUMANT := &(aARQHist[5])
		nPOSCONSTP := &(aARQHist[4])

		&(aARQHist[8]) := nVARDSTP
		&(aARQHist[5]) := nACUMSTP
		&(aARQHist[7]) := If(lVIRA,&(aARQHist[7])+1,&(aARQHist[7]))
		//quando parametro MV_NGLANEX está habilitado, altera todos os registros "C"
		//até o próximo A, Q ou V
		If nLanexTot >= 0 .And. "A" $ cLanex
			If cTPLAN == "C"
				&(aARQHist[4]) := fGetCont(cVBem, dDATAMOV, cHORAENT, cLanex, .T.)//Contador
				&(aARQHist[5]) := fGetCont(cVBem, dDATAMOV, cHORAENT, cLanex, .F.)//Acumulado
				nACUMSTP := &(aARQHist[5])
			ElseIf cTPLAN $ cLanex+"QV" .And. nLanexTot > 0
				nLanexTot := -1
			EndIf
			nLanexTot++
		EndIf

		NGPACONT(&(aARQHist[3]), &(aARQHist[6]), &(aARQHist[9]), &(aARQHist[4]), &(aARQHist[5])) //Atualiza tabelas relacionadas

		dDATALEI := dDatLanAtu
		nPOSCUTI := &(aARQHist[4])
		nACUMATU := &(aARQHist[5])
		nVIRADTI := &(aARQHist[7])
		MsUnLock(aARQHist[1])
		dbSkip()
	End

	If !IST9ATU
		lPassaAbas := IF((FunName()=="MNTA655" .Or. FunName() == "MNTA656") .And. Type("nPOSCONSTP") != 'U',.T.,.F.)
		If lULTIMOR
			NGATUCONT(cVBEM,dDLEIT,IF(lPassaAbas,nPOSCONSTP,nPOSCSTP),nACUMSTP,nVARDSTP,nTIPOC,lVIRA,.T.,cFilCont)
		Else
			If nVARDSTP > 0
				NGATUCONT(cVBEM,dDLEIT,IF(lPassaAbas,nPOSCONSTP,nVPOSC),nACUMSTP,nVARDSTP,nTIPOC,lVIRA,.T.,cFilCont)
			Endif
		Endif
	Else
		dbSelectArea(aARQCont[1])
		dbSetOrder(1)
		If dbSeek(cFilCont+cVBEM)
			RecLock(aARQCont[1],.F.)
			&(aARQCont[2]) := dDATALEI
			&(aARQCont[3]) := nPOSCUTI
			&(aARQCont[4]) := nACUMSTP
			&(aARQCont[5]) := nVARDSTP
			&(aARQCont[6]) := nVIRADTI
			MsUnLock(aARQCont[1])
		Endif
	Endif

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fGetCont
Retorna a posição do contador ou contador acumulado anterior do tipo
configurado no parâmetro MV_NGLANEX, Q, V ou I.

@param cCodBem: Código do bem (Obrigatório)
@param dData: Data do último registro a ser procurado (Obrigatório)
@param cHora: Hora do último registro a ser procurado (Obrigatório)
@param cLanex: Conteúdo do parâmetro MV_NGLANEX (Não obrigatório)
@param lCont: .T. para retornar a posição do contador, .F. para acumulado (Não obrigatório)
@author Wexlei Silveira
@since 29/06/2016
@version P11
@return nContAnt
/*/
//---------------------------------------------------------------------
Static Function fGetCont(cCodBem, dData, cHora, cLanex, lCont)

	Local nContAnt := 0
	Local aArea := GetArea()

	Default cLanex := ""
	Default lCont := .T.

	DbSelectArea("STP")
	Dbsetorder(5)
	dbSeek(xFilial("STP")+cCodBem+DToS(dData)+cHora, .T.)
	While !Bof() .And. (STP->TP_DTLEITU <= dData)
		If STP->TP_TIPOLAN $ cLanex+"QVI" .And. STP->TP_CODBEM == cCodBem .And. xFilial("STP") == STP->TP_FILIAL
			If lCont
				nContAnt := STP->TP_POSCONT
			Else
				nContAnt := STP->TP_ACUMCON
			EndIf
			Exit
		Else
			DbSkip(-1)
		EndIf
	End

	RestArea(aArea)

Return nContAnt
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGCHKHISTO³ Autor ³In cio Luiz Kolling    ³ Data ³11/03/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida o lancamento no historico                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cVBEM     - C¢digo do bem                      - Obrigatorio³±±
±±³          ³dVDATA    - Data da leitura                    - Obrigat¢rio³±±
±±³          ³nVPOSCONT - Valor do contador                  - Obrigat¢rio³±±
±±³          ³cHORA     - Hora da leitura                    - Obrigat¢rio³±±
±±³          ³nTIPOC    - Tipo do contador ( 1/2 )           - Obrigat¢rio³±±
±±³          ³nVITEM    - Item do getdados                   - Nao Obrig. ³±±
±±³          ³lGETVAR   - Indica se a sa¡da de erro na tela  - Obrigatorio³±±
±±³          ³cFilTroc  - Filial de troca de acesso          - Nao Obrig. ³±±
±±³          ³cCombus   - Codigo do Combustivel              - Nao Obrig. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³ SE lGETVAR = .T.                                           ³±±
±±³          ³    .T. /ou .F.                                             ³±±
±±³          ³ SENAO                                                      ³±±
±±³          ³    aVETOR    Onde:                                         ³±±
±±³          ³    SE  aVETOR[1] = .T.                                     ³±±
±±³          ³        Sem problema                                        ³±±
±±³          ³        aVETOR[2] = Conteudo vazio                          ³±±
±±³          ³    SENAO                                                   ³±±
±±³          ³       Problema                                             ³±±
±±³          ³       aVETOR[2] = Mensagem do problema                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGCHKHISTO(cVBEM,dVDATA,nVPOSCONT,cHORA,nTIPOC,nVITEM,lGETVAR,cFilTroc,cCombus)
	Local nCONTINI,nCONTFIM,dDATAINI,dDATAFIM
	Local aVETOR  := {},aVETRE := {},lRETHIS := .T.,lRETORN := .T.,lPROBPA := .F.
	Local cMENOBR := STR0003 //" e obrigatorio"
	Local cMENSA  := Space(1)
	Local cMENOP1 := STR0004+If(nVITEM <> NIL,STR0005,'.')+CRLF //"1 - Alterar o contador e/ou a data"###" do item"
	Local cMENOP2 := STR0006+If(nVITEM = NIL,STR0007,STR0008)+CRLF //"2 - "###"Cancelar a operacao."###"Deletar o item que contem o problema."
	Local cMENAU  := If(nVITEM <> NIL,STR0009+Str(nVITEM,3),' ') //"do item "
	Local cMENSP  := Space(1)
	Local cTIPOC  := Space(1)
	Local vARQHI  := {}
	Local cMENSO  := STR0010+CRLF+cMENOP1+cMENOP2; //"Solucoes possiveis:"
	+STR0011 //"3 - Selecionar a opcao VIRADA do INFORMA CONTADOR (menu)."

	Local cFilSt9 := NGTROCAFILI("ST9",cFilTroc)
	Local cFilTpe := NGTROCAFILI("TPE",cFilTroc)
	Local cFilHis
	Local cData
	Local lCanib := .F. //indica se o status do bem esta como canibalismo

	Local aAreaHist := {}

	lGETVAR := If(lGETVAR = NIL,.T.,lGETVAR)

	nTIPOC  := If(Empty(nTIPOC) .Or. nTIPOC = NIL,1,nTIPOC)
	cTIPOC  := If(nTIPOC = 1,' 1 ',' 2 ')
	vARQHI  := If(nTIPOC = 1,	{'STP','stp->tp_filial','stp->tp_dtleitu','stp->tp_hora','stp->tp_poscont','stp->tp_codbem','stp->tp_tipolan'},;
	{'TPP','tpp->tpp_filial','tpp->tpp_dtleit','tpp->tpp_hora','tpp->tpp_poscon','tpp->tpp_codbem','tpp->tpp_tipola'})

	#IFDEF TOP
	//If nTIPOC = 1
	If FunName() != "MNTA656"
		If lGetVar
			If !NGAUTONOMIA(cVBem,dVData,cHora,nVPosCont,lGetVar,cCombus,nTIPOC,cFilSt9)
				Return .F.
			EndIf
		Else
			vVetAuto := NGAUTONOMIA(cVBem,dVData,cHora,nVPosCont,lGetVar,cCombus,nTIPOC,cFilSt9,!IsInCallStack("MNTA876"))
			If !vVetAuto[1]
				Return vVetAuto
			EndIf
		EndIf
	EndIf
	//EndIf
	#ENDIF

	// VALIDA OS PARÂMETROS
	// 1 BEM
	If Empty(cVBEM) .Or. cVBEM = NIL
		aVETOR := {.F.,STR0012+cMENOBR} //"Codigo do bem"
		lPROBPA := .T.
	Else

		dbSelectArea("ST9")
		Dbsetorder(1)
		If !dbSeek(cFilSt9+cVBEM)
			aVETOR := {.F.,STR0013} //"Bem nao cadastrado"
			lPROBPA := .T.
		Else
			If FieldPos('T9_STATUS') > 0
				If !Empty(ST9->T9_STATUS) .And. AllTrim(ST9->T9_STATUS) == GetNewPar("MV_NGSTACA"," ")
					lCanib := .T.
				EndIf
			EndIf
		Endif
		If nTIPOC = 1
			If st9->t9_temcont = 'N'
				aVETOR := {.F.,STR0014} //"Bem nao e controlado por contador"
				lPROBPA := .T.
			Endif
		Else
			dbSelectArea("TPE")
			Dbsetorder(1)
			If !dbSeek(cFilTpe+cVBEM)
				aVETOR := {.F.,STR0013+" "+STR0015+" 2 "} // //"Bem nao cadastrado"###"Contador"
				lPROBPA := .T.
			Endif
		Endif
	Endif

	// 2 DATA DE LEITURA
	If !lPROBPA
		If Empty(dVDATA) .Or. dVDATA = NIL
			aVETOR := {.F.,STR0016+cMENOBR} // //"Data da leitura"
			lPROBPA := .T.
		Endif
	Endif

	// 3 CONTADOR
	If !lPROBPA
		If Empty(nVPOSCONT) .Or. nVPOSCONT = NIL
			aVETOR := {.F.,STR0015+cMENOBR} // //"Contador"
			lPROBPA := .T.
		Endif
	Endif

	// 4 HORA
	If !lPROBPA
		If Empty(cHORA) .Or. cHORA = NIL
			aVETOR := {.F.,STR0017+cMENOBR} //"Hora"
			lPROBPA := .T.
		Endif
	Endif

	If !lPROBPA
		cMENSP  := STR0018+cTIPOC+STR0019+cMENAU+CRLF+CRLF; //"Problema de contador"###"no lancamento "
		+STR0020+Alltrim(cVBEM)+CRLF; //"Bem..................: "
		+STR0021+dtoc(dVDATA)+CRLF; //"Data..................: "
		+STR0022+Str(nVPOSCONT,9)+CRLF; //"Contador...........: "
		+STR0023+cHORA+CRLF+CRLF //"Hora Informada.: "

		Store 0 To nCONTINI,nCONTFIM
		Store Ctod('  /  /  ') To dDATAINI,dDATAFIM

		cFilHis := NGTROCAFILI(vARQHI[1],cFilTroc)
		//Verifica se o lancamento do contador e posterior ao tipo de lancametno I (Inclusao)
		aVETOR := NGCHKCINC(cVBEM,dVDATA,nVPOSCONT,cHORA,nTIPOC,lGETVAR,cFilHis)

		If aVETOR[1]
			dbSelectArea(vARQHI[1])
			Dbsetorder(5)
			dbSeek(cFilHis+cVBEM+DTOS(dVDATA)+cHORA,.T.)

			If !NGBlCont()  // Se o parâmetro MV_NGLANEX estiver habilitado,
				While !Eof()// valida com o próximo registro de Abastecimento, Quebra ou Virada
					If !(&(vARQHI[7]) $ "AQV")
						Dbskip()
					Else
						Exit
					EndIf
				EndDo
			EndIf

			If !Eof()
				If &(vARQHI[2]) == cFilHis .And. &(vARQHI[6]) == cVBEM;
				.And. &(vARQHI[3]) = dVDATA .And. &(vARQHI[4]) = cHORA

					cMENSA := cMENSP +STR0024+cTIPOC+STR0025+CRLF+CRLF //### //"Ja existe um lancamento para o contador"###"com as caracteristicas:"
					cMENSA := cMENSA +STR0026+Dtoc(&(vARQHI[3]))+CRLF // //"Data Lancamento..: "
					cMENSA := cMENSA +STR0027+str(&(vARQHI[5]),9)+CRLF // //"Contador................: "
					cMENSA := cMENSA +STR0028+&(vARQHI[4])+CRLF+CRLF // //"Hora Lancamento..: "
					cMENSA := cMENSA +cMENSO
					lRETHIS   := .F.
					aVETOR := {lRETHIS,cMENSA}
				Else
					If &(vARQHI[2]) <> cFilHis
						Dbskip(-1)
					Endif
					If &(vARQHI[2]) == cFilHis .And. &(vARQHI[6]) == cVBEM;
					.And. &(vARQHI[3]) = dVDATA

						If nVPOSCONT < &(vARQHI[5])
							If &(vARQHI[7]) <> "I"
								dbSkip(-1) // Se for Menor que o Atual, posiciona no registro Anterior
							EndIf
							If !Bof()
								If &(vARQHI[2]) == cFilHis .And. &(vARQHI[6]) == cVBEM
									// Verifica se é menor que o lançamento Anterior
									If nVPOSCONT < &(vARQHI[5])
										cMENSA := cMENSP +STR0029+cTIPOC+STR0030+CRLF //### //"O Contador"###"informado e menor do que o do lancamento do historico."
										cMENSA := cMENSA +STR0026+Dtoc(&(vARQHI[3]))+CRLF // //"Data Lancamento..: "
										cMENSA := cMENSA +STR0027+str(&(vARQHI[5]),9)+CRLF // //"Contador................: "
										cMENSA := cMENSA +STR0028+&(vARQHI[4])+CRLF+CRLF // //"Hora Lancamento..: "
										cMENSA := cMENSA +cMENSO
										lRETHIS   := .F.
									Else //Se for Maior ou Igual ao Anterior
										aAreaHist := GetArea()
										dbSkip()
										// Se não houver mais lançamentos para o mesmo Bem, então este é o último e está Ok
										// Caso contrário, verifica se está Ok com o registro Posterior
										If &(vARQHI[2]) == cFilHis .And. &(vARQHI[6]) == cVBEM
											// Se a HORA Atual for MAIOR que a do Posterior, então o CONTADOR deve ser MAIOR
											If cHORA > &(vARQHI[4]) .And. nVPOSCONT < &(vARQHI[5])
												cMENSA := cMENSP +STR0029+cTIPOC+STR0030+CRLF //### //"O Contador"###"informado e menor do que o do lancamento do historico."
												cMENSA := cMENSA +STR0026+Dtoc(&(vARQHI[3]))+CRLF // //"Data Lancamento..: "
												cMENSA := cMENSA +STR0027+str(&(vARQHI[5]),9)+CRLF // //"Contador................: "
												cMENSA := cMENSA +STR0028+&(vARQHI[4])+CRLF+CRLF // //"Hora Lancamento..: "
												cMENSA := cMENSA +cMENSO
												lRETHIS := .F.
												// Se a HORA Atual for MENOR que a do Posterior, então o CONTADOR deve ser MENOR
											ElseIf cHORA < &(vARQHI[4]) .And. nVPOSCONT > &(vARQHI[5])
												cMENSA := cMENSP +STR0029+cTIPOC+STR0031+CRLF //### //"O Contador"###"informado e maior do que o do lancamento do historico."
												cMENSA := cMENSA +STR0026+Dtoc(&(vARQHI[3]))+CRLF // //"Data Lancamento..: "
												cMENSA := cMENSA +STR0027+str(&(vARQHI[5]),9)+CRLF // //"Contador................: "
												cMENSA := cMENSA +STR0028+&(vARQHI[4])+CRLF+CRLF // //"Hora Lancamento..: "
												cMENSA := cMENSA +cMENSO
												lRETHIS := .F.
												// Se a HORA Atual IGUAL a do Posterior, então o CONTADOR deve ser IGUAL
											ElseIf cHORA == &(vARQHI[4]) .And. nVPOSCONT <> &(vARQHI[5])
												cMENSA := cMENSP +STR0024+cTIPOC+STR0025+CRLF+CRLF //### //"Ja existe um lancamento para o contador"###"com as caracteristicas:"
												cMENSA := cMENSA +STR0026+Dtoc(&(vARQHI[3]))+CRLF // //"Data Lancamento..: "
												cMENSA := cMENSA +STR0027+str(&(vARQHI[5]),9)+CRLF // //"Contador................: "
												cMENSA := cMENSA +STR0028+&(vARQHI[4])+CRLF+CRLF // //"Hora Lancamento..: "
												cMENSA := cMENSA +cMENSO
												lRETHIS := .F.
											EndIf
										EndIf
										RestArea(aAreaHist)
									EndIf
									aVETOR := {lRETHIS,cMENSA}
								Else
									aVETOR := {lRETHIS,cMENSA}
								Endif
							Else
								aVETOR := {lRETHIS,cMENSA}
							Endif
						Else

							If &(vARQHI[2]) == cFilHis .And. &(vARQHI[6]) == cVBEM;
							.And. nVPOSCONT > &(vARQHI[5]) .And. &(vARQHI[4]) > cHORA  .And. !(&(vARQHI[7]) $ "QV")
								cTpLanc := ' '
								If ExistBlock("NGUTIL4T")
									cTpLanc := ExecBlock("NGUTIL4T",.F.,.F.)
								Endif
								If Empty(cTpLanc) .Or. &(vARQHI[7]) == cTpLanc
									cMENSA := cMENSP +STR0029+cTIPOC+STR0031+CRLF //### //"O Contador"###"informado e maior do que o do lancamento do historico."
									cMENSA := cMENSA +STR0026+Dtoc(&(vARQHI[3]))+CRLF // //"Data Lancamento..: "
									cMENSA := cMENSA +STR0027+str(&(vARQHI[5]),9)+CRLF // //"Contador................: "
									cMENSA := cMENSA +STR0028+&(vARQHI[4])+CRLF+CRLF // //"Hora Lancamento..: "
									cMENSA := cMENSA +cMENSO
									lRETHIS   := .F.
								Endif
							Else
								dbSkip(-1)
								If !Bof()
									If &(vARQHI[2]) == cFilHis .And. &(vARQHI[6]) == cVBEM
										nCONTINI := &(vARQHI[5])
										dDATAINI := &(vARQHI[3])
									Endif
								Endif
								dbSkip()
								While !Eof() .And. &(vARQHI[2]) == cFilHis .And. &(vARQHI[6]) == cVBEM;
								.And. &(vARQHI[3]) = dVDATA
									dbSkip()
								End

								If !Eof() .And. &(vARQHI[2]) == cFilHis .And. &(vARQHI[6]) == cVBEM
									nCONTFIM := &(vARQHI[5])
									dDATAFIM := &(vARQHI[3])
								Else
									If !Eof() .And. &(vARQHI[2]) == cFilHis .And. &(vARQHI[6]) == cVBEM
										// QUAL OS VALORES VµLIDOS ????
										nCONTFIM := &(vARQHI[5])
										dDATAFIM := &(vARQHI[3])
									Endif
								Endif

								lPROBL := .F.
								If nCONTINI > 0 .Or. nCONTFIM > 0
									If nVPOSCONT < nCONTINI
										cMENAX := STR0032 // //" e menor do o primeiro lancamento "
										lPROBL := .T.
									Else
										If nCONTFIM > nCONTINI
											If nVPOSCONT > nCONTINI .And. nVPOSCONT > nCONTFIM
												cMENAX := STR0033 // //" devera ser entre o intervalo dos lancamentos "
												lPROBL := .T.
											Endif
										Endif
									Endif

									If lPROBL
										If nCONTINI > 0
											cMENAX := STR0033 // //" devera ser entre o intervalo dos lancamentos "
											cMENSK := STR0034+Dtoc(dDATAINI)+CRLF // //"Data 1 Lancamento..: "
											cMENSK := cMENSK +STR0035+str(nCONTINI,9)+CRLF+CRLF // //"Contador..................: "
											cMENSK := cMENSK +STR0036+Dtoc(dDATAFIM)+CRLF // //"Data 2 Lancamento..: "
											cMENSK := cMENSK +STR0035+str(nCONTFIM,9)+CRLF+CRLF // //"Contador..................: "
											cMENSA := cMENSA +STR0023+cHORA+CRLF+CRLF // //"Hora Informada.: "
										Else
											cMENAX := STR0037 // //" e maior do que o do lancamento "
											cMENSK := STR0026+Dtoc(dDATAFIM)+CRLF // //"Data Lancamento..: "
											cMENSK := cMENSK +STR0027+str(nCONTFIM,9)+CRLF+CRLF // //"Contador................: "
											cMENSA := cMENSA +STR0028+&(vARQHI[4])+CRLF+CRLF // //"Hora Lancamento..: "
										Endif
										cMENSA := cMENSP +STR0029+cTIPOC+STR0038+cMENAX+STR0039+CRLF //###### //"O Contador"###"informado "###" do historico."
										cMENSA := cMENSA +cMENSK
										cMENSA := cMENSA +cMENSO
										lRETHIS   := .F.
									Endif
								Endif
							Endif
							aVETOR := {lRETHIS,cMENSA}
						Endif
					Else

						//BEM <>
						If &(vARQHI[2]) == cFilHis .And. &(vARQHI[6]) <> cVBEM
							dbSkip(-1)
						Endif

						// BEM = E DATA <>

						cTpLanc := ' '
						If ExistBlock("NGUTIL4T")
							cTpLanc := ExecBlock("NGUTIL4T",.F.,.F.)
						Endif
						If &(vARQHI[2]) == cFilHis .And. &(vARQHI[6]) == cVBEM .And. (Empty(cTpLanc) .Or. &(vARQHI[7]) == cTpLanc)
							If &(vARQHI[3]) <> dVDATA

								If dVDATA > &(vARQHI[3]) .And. nVPOSCONT >= &(vARQHI[5])
									// .And. cHORA >= &(vARQHI[4])
								Else
									If dVDATA > &(vARQHI[3]) .And. nVPOSCONT < &(vARQHI[5])
										cMENSA := cMENSP +STR0029+cTIPOC+STR0030+CRLF //### //"O Contador"###"informado e menor do que o do lancamento do historico."
										cMENSA := cMENSA +STR0026+Dtoc(&(vARQHI[3]))+CRLF // //"Data Lancamento..: "
										cMENSA := cMENSA +STR0027+str(&(vARQHI[5]),9)+CRLF // //"Contador................: "
										cMENSA := cMENSA +STR0028+&(vARQHI[4])+CRLF+CRLF // //"Hora Lancamento..: "
										cMENSA := cMENSA +cMENSO
										lRETHIS   := .F.
									Else

										lPROBLEM := .F.
										nCONTFIM := &(vARQHI[5])
										dDATAFIM := &(vARQHI[3])
										cHORAFIM := &(vARQHI[4])
										nCONTINI := 0
										dDATAINI := Ctod('  /  /  ')
										cHORAINI := ' :  '

										dbSkip(-1)
										If !NGBlCont()  // Se o parâmetro MV_NGLANEX estiver habilitado,
											While !Bof()// valida com o registro de Abastecimento, Quebra, Virada ou Inclusão anterior
												If !(&(vARQHI[7]) $ "AQVI")
													Dbskip(-1)
												Else
													Exit
												EndIf
											EndDo
										EndIf

										//dbSkip(-1)
										If !Bof()
											If &(vARQHI[2]) == cFilHis .And. &(vARQHI[6]) == cVBEM
												nCONTINI := &(vARQHI[5])
												dDATAINI := &(vARQHI[3])
												cHORAINI := &(vARQHI[4])
											Endif
										Endif
										If !Empty(nCONTINI)
											If dDATAINI = dDATAFIM
												If cHORA > cHORAINI .And. cHORA < cHORAFIM .And.;
												nVPOSCONT >= nCONTINI .And. nVPOSCONT <= nCONTFIM
												Else
													lPROBLEM := .T.
												Endif
											Else
												lTESTADO := .F.
												If !Empty(nCONTFIM)
													If nCONTFIM < nCONTINI
														lTESTADO := .T.

														If nVPOSCONT >= nCONTINI .And. nCONTFIM <= nVPOSCONT
														Else
															lPROBLEM := .T.
														Endif
													Else
														If nCONTFIM = nCONTINI
															If nVPOSCONT <> nCONTINI
																lTESTADO := .T.
																lPROBLEM := .T.
															Endif
														Endif
													Endif
												Endif
												If !lTESTADO
													If nVPOSCONT >= nCONTINI .And. nVPOSCONT <= nCONTFIM
													Else
														lPROBLEM := .T.
													Endif
												Endif
											Endif

											If lPROBLEM
												cMENSA := cMENSP +STR0029+cTIPOC+STR0040+CRLF //### //"O Contador"###"informado devera ser entre o intervalo dos lancamentos do historico."
												cMENSA := cMENSA +STR0034+Dtoc(dDATAINI)+CRLF // //"Data 1 Lancamento..: "
												cMENSA := cMENSA +STR0041+str(nCONTINI,9)+CRLF // //"Contador...................: "
												cMENSA := cMENSA +STR0042+cHORAINI+CRLF+CRLF // //"Hora 1 Lancamento..: "
												cMENSA := cMENSA +STR0036+Dtoc(dDATAFIM)+CRLF // //"Data 2 Lancamento..: "
												cMENSA := cMENSA +STR0041+str(nCONTFIM,9)+CRLF // //"Contador...................: "
												cMENSA := cMENSA +STR0043+cHORAFIM+CRLF+CRLF // //"Hora 2 Lancamento..: "
												cMENSA := cMENSA +cMENSO
												lRETHIS   := .F.
											Endif
										Else
											//  If nVPOSCONT <= &(vARQHI[5])
											If nVPOSCONT <= nCONTFIM
											Else
												cMENSA := cMENSP +STR0029+cTIPOC+STR0031+CRLF //### //"O Contador"###"informado e maior do que o do lancamento do historico."
												cMENSA := cMENSA +STR0026+Dtoc(dDATAFIM)+CRLF // //"Data Lancamento..: "
												cMENSA := cMENSA +STR0027+str(nCONTFIM,9)+CRLF // //"Contador................: "
												cMENSA := cMENSA +STR0028+cHORAFIM+CRLF+CRLF // //"Hora Lancamento..: "
												cMENSA := cMENSA +cMENSO
												lRETHIS   := .F.
											Endif
										Endif
									Endif
								Endif
							Else
								If nVPOSCONT >= &(vARQHI[5]) .And. cHORA > &(vARQHI[4])
								Else
									//  If cHORA < &(vARQHI[4])

									cMENSA := cMENSP +STR0029+cTIPOC+STR0030+CRLF //### //"O Contador"###"informado e menor do que o do lancamento do historico."
									cMENSA := cMENSA +STR0026+Dtoc(&(vARQHI[3]))+CRLF // //"Data Lancamento..: "
									cMENSA := cMENSA +STR0027+str(&(vARQHI[5]),9)+CRLF // //"Contador................: "
									cMENSA := cMENSA +STR0028+&(vARQHI[4])+CRLF+CRLF // //"Hora Lancamento..: "
									cMENSA := cMENSA +cMENSO
									lRETHIS   := .F.
								Endif
							Endif
						Endif

						aVETOR := {lRETHIS,cMENSA}
					Endif
				Endif
			Else
				dbSkip(-1)
				If &(vARQHI[2]) == cFilHis .And. &(vARQHI[6]) == cVBEM
					lPROBLEM := .F.
					If &(vARQHI[3]) <> dVDATA
						If nVPOSCONT >= &(vARQHI[5])
						Else
							lPROBLEM := .T.
						Endif
					Else
						If cHORA > &(vARQHI[4]) .And. nVPOSCONT >= &(vARQHI[5])
						Else
							lPROBLEM := .T.
						Endif
					Endif
					If lPROBLEM
						cMENSA := cMENSP +STR0029+cTIPOC+STR0030+CRLF //### //"O Contador"###"informado e menor do que o do lancamento do historico."
						cMENSA := cMENSA +STR0026+Dtoc(&(vARQHI[3]))+CRLF // //"Data Lancamento..: "
						cMENSA := cMENSA +STR0027+str(&(vARQHI[5]),9)+CRLF // //"Contador................: "
						cMENSA := cMENSA +STR0028+&(vARQHI[4])+CRLF+CRLF // //"Hora Lancamento..: "
						cMENSA := cMENSA +cMENSO
						lRETHIS   := .F.
					Endif
				Endif
				aVETOR := {lRETHIS,cMENSA}
			Endif
		Endif
	EndIf

	aVETRE := aVETOR

	//PE para inibir valores de contador na mensagem de alerta de inconsistencia
	If ExistBlock("NGUTIL4D")
		aVETRE[2] := ExecBlock("NGUTIL4D", .F., .F., {aVETRE[2]})
	EndIf

	If lGETVAR
		If lCanib
			If nVPOSCONT > &(vARQHI[5]) .And. (DtoS(dVDATA)+cHORA) > (DtoS(&(vARQHI[3]))+&(vARQHI[4]))
				MsgInfo(STR0127+CRLF+; //"Procedimento não permitido para Bens com status de Canibalismo, pois o mesmo não poderá receber reporte de contador."
				STR0128+Str(&(vARQHI[5]),9),STR0044) //"NAO CONFORMIDADE"	//"Para realizar esse procedimento é necessário informar o contador do último lançamento :"
				Return .F.
			EndIf
		EndIf
		If !aVETRE[1]
			MsgInfo(aVETRE[2],STR0044) // //"NAO CONFORMIDADE"
			lRETORN := .F.
		Endif
		If	ExistBlock("NGUTIL4A")
			If !ExecBlock("NGUTIL4A",.F.,.F.,{cVBEM,dVDATA,nVPOSCONT,cHORA,nTIPOC})
				Return .F.
			EndIf
		EndIf

		Return lRETORN
	Endif

Return aVETRE
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGCONTRET ³ Autor ³In cio Luiz Kolling    ³ Data ³11/03/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida os compos de retorno de contador (1/2)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³dVDAT1    - Data da leitura 1                  - Obrigat¢rio³±±
±±³          ³nVPOS1    - Valor do contador 1                - Obrigat¢rio³±±
±±³          ³cHORA1    - Hora do 1 contador                 - Obrigat¢rio³±±
±±³          ³lTEMC1    - Tem contador 1                     - Obrigat¢rio³±±
±±³          ³dVDAT2    - Data da leitura 2                  - Obrigat¢rio³±±
±±³          ³nVPOS2    - Valor do contador 2                - Obrigat¢rio³±±
±±³          ³cHORA2    - Hora do 2 contador                 - Obrigat¢rio³±±
±±³          ³lTEMC2    - Tem contador 2                     - Obrigat¢rio³±±
±±³          ³lMENSA    - Sa¡da da mensgem                   - Obrigat¢rio³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³ SE lMENSA = .T.                                            ³±±
±±³          ³    .T. /ou .F.                                             ³±±
±±³          ³ SENAO                                                      ³±±
±±³          ³    aVETORC    Onde:                                        ³±±
±±³          ³    SE  aVETORC[1] = .T.                                    ³±±
±±³          ³        Sem problema                                        ³±±
±±³          ³        aVETORC[2] = Conteudo vazio                         ³±±
±±³          ³    SENAO                                                   ³±±
±±³          ³       Problema                                             ³±±
±±³          ³       aVETORC[2] = Mensagem do problema                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGCONTRET(dVDAT1,nVPOS1,cHORA1,lTEMC1,dVDAT2,nVPOS2,cHORA2,lTEMC2,;
	lMENSA)
	Local aVETORC := {}
	Local cMENSFI := Space(1)
	Local cMENSP1 := STR0045 //"Quanto for informado o contador "
	Local cMENSP2 := STR0046+CRLF; //"Os campos de Data da leitura ou Dt. Original"
	+STR0047+CRLF; //"Ou Dt.Man.Re.F. e Hora da leitura ou Hora Cont."
	+STR0048 //"Do contador "
	Local cMENSP3 := STR0049 //" sao obrigatorios"
	Local lRETCON := .T.

	If lTEMC1
		If nVPOS1 > 0
			If !Empty(dVDAT1) .And. Alltrim(cHORA1) <> ':'
			Else
				cMENSFI := '1'
			Endif
		Endif

		If Empty(cMENSFI)
			If lTEMC2
				If nVPOS2 > 0
					If !Empty(dVDAT2) .And. Alltrim(cHORA2) <> ':'
					Else
						cMENSFI := '2'
					Endif
				Endif
			Endif
		Endif
	Endif

	cMENSFI := If (!Empty(cMENSFI),cMENSP1+cMENSFI+CRLF+cMENSP2+cMENSFI+cMENSP3,cMENSFI)

	aVETORC := {lRETCON,cMENSFI}

	If lMENSA
		If !Empty(cMENSFI)
			MsgInfo(cMENSFI,STR0044) //"NAO CONFORMIDADE"
			lRETCON := .F.
		Endif
		Return lRETCON
	Else
		lRETCON := .F.
		aVETORC := {lRETCON,cMENSFI}
	Endif
Return aVETORC
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGTBEMPAI ³ Autor ³In cio Luiz Kolling    ³ Data ³11/03/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida os compos de retorno de contador (1/2)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cVBEM     - C¢digo do bem                      - Obrigatorio³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³ cBEMRET  - C¢digo do bem em que dever  ser informado o con-³±±
±±³          ³            tador. Se o mesmo for vazio nao poder  ser edi- ³±±
±±³          ³            tados os campos de contador                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGTBEMPAI(cVBEM,cBEMRET,cFilN)
	Local ccalias := alias(),nvordem := INDEXORD(),cVBEMAU := cVBEM
	Local cFilBem := NGTROCAFILI("ST9",cFilN)
	Local cFilSTC := NGTROCAFILI("STC",cFilN)

	TIPOACOM := .F.
	TIPOACOM2 := .F.

	dbSelectArea("ST9")
	dbSetOrder(01)
	If dbSeek(cFilBem+cVBEMAU)
		If st9->t9_temcont = 'S'
			cBEMRET := NGTBEMCON(cVBEMAU,cFilN)
		Else
			cTIPOCON := st9->t9_temcont
			dbSelectArea("STC")
			dbSetOrder(03)
			If dbSeek(cFilSTC+cVBEMAU)
				If st9->t9_temcont = 'P'
					While .T.
						If dbSeek(cFilSTC+cVBEMAU)
							cVBEMAU := stc->tc_codbem
						Else
							Exit
						Endif
					End
					If !Empty(cVBEMAU)
						dbSelectArea("ST9")
						dbSetOrder(01)
						If dbSeek(cFilBem+cVBEMAU)
							If st9->t9_temcont = 'S'
								cBEMRET := NGTBEMCON(cVBEMAU,cFilN)
							Endif
						Endif
					Endif
				ElseIf st9->t9_temcont = 'I'
					While .T.
						dbSelectArea("ST9")
						dbSetOrder(01)
						If dbSeek(cFilBem+cVBEMAU)
							If st9->t9_temcont = 'S'
								cBEMRET := NGTBEMCON(cVBEMAU,cFilN)
								If cTIPOCON = 'I'
									Exit
								Endif
							Endif
						Endif

						dbSelectArea("STC")
						dbSetOrder(03)
						If dbSeek(cFilSTC+cVBEMAU)
							cVBEMAU := stc->tc_codbem
						Else
							dbSelectArea("ST9")
							dbSetOrder(01)
							If dbSeek(cFilBem+cVBEMAU)
								If st9->t9_temcont = 'S'
									cBEMRET := NGTBEMCON(cVBEMAU,cFilN)
								Endif
							Else
								TIPOACOM := .F.
								TIPOACOM2 := .F.
								cBEMRET   := space(len(cVBEM))
							Endif
							Exit
						Endif
					End
				Endif
			Endif
		Endif
	Endif

	dbSelectArea(ccalias)
	dbSetOrder(nvordem)

Return cBEMRET
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGTBEMCON ³ Autor ³In cio Luiz Kolling    ³ Data ³11/03/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Alimenta vari veis e retorna o c¢digo do bem / contador     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cVBEM     - C¢digo do bem                      - Obrigatorio³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³ cBEMCON  - C¢digo do bem em que dever  ser informado o con-³±±
±±³          ³            tador.                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGTBEMCON(cVBEM,cFilV)
	Local cBEMCON := cVBEM
	Local cFilAli := NGTROCAFILI("TPE",cFilV)
	TIPOACOM := .T.
	dbSelectArea("TPE")
	dbSetOrder(01)
	If dbSeek(cFilAli+cBEMCON)
		TIPOACOM2 := .T.
	Endif
Return cBEMCON
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGVALIVARD³ Autor ³In cio Luiz Kolling    ³ Data ³11/03/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Chega a varia‡Æo dia ( intervalo de valores v lidos )       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cVBEM     - C¢digo do bem                      - Obrigatorio³±±
±±³          ³nPOSCON   - Valor do contador                  - Obrigat¢rio³±±
±±³          ³dVLEIT    - Data da leitura                    - Obrigat¢rio³±±
±±³          ³cVHORA    - Hora da leitura                    - Obrigat¢rio³±±
±±³          ³nTIPOC    - Tipo do contador ( 1/2 )           - Obrigat¢rio³±±
±±³          ³lSAIDA    - Indica se a sa¡da de erro na tela  - Obrigatorio³±±
±±³          ³nITEMC    - Item do getdados                   - Nao Obrig. ³±±
±±³          ³cFilTroc  - Filial de troca de acesso          - Nao Obrig. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³ SE lSAIDA = .T.                                            ³±±
±±³          ³    .T. /ou .F.                                             ³±±
±±³          ³ SENAO                                                      ³±±
±±³          ³    aVETCHK    Onde:                                        ³±±
±±³          ³    SE  aVETCHC[1] = .T.                                    ³±±
±±³          ³        Sem problema                                        ³±±
±±³          ³        aVETCHC[2] = Conteudo vazio                         ³±±
±±³          ³        aVETCHC[3] = Valor variacao dia                     ³±±
±±³          ³    SENAO                                                   ³±±
±±³          ³       Problema                                             ³±±
±±³          ³       aVETCHC[2] = Mensagem do problema                    ³±±
±±³          ³       aVETCHC[3] = Valor variacao dia                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGVALIVARD(cVBEM,nPOSCON,dVLEIT,cVHORA,nTIPOC,lSAIDA,nITEMC,cFilTroc)

	Local nVARDCHK := 0
	Local nVARDCAL := 0
	Local nACUMCHK := 0
	Local nVARMEN  := 0
	Local dDATACHK := Ctod('  /  /  ')
	Local cHORACHK := '  :  '
	Local aVETCHK  := {}
	Local lRETCHK  := .T.
	Local cFAMI    := Space(Len(ST9->T9_CODFAMI))
	Local cMENCHK  := Space(1)
	Local cTitulo  := STR0050+CRLF+CRLF+;        //"CONTADOR INFORMADO ESTA FORA DO PADRAO"
	                  STR0051+Str(nTIPOC,1)+CRLF //"Problema Com Variacao Dia do Contador "
	Local vARQVAR  := If(nTIPOC = 1,{'ST9','STP','STP->TP_FILIAL','STP->TP_CODBEM','STP->TP_ACUMCON','STP->TP_VARDIA','STP->TP_POSCONT',;
	                                             'ST9->T9_LIMICON','ST9->T9_CONTACU','ST9->T9_POSCONT','STP->TP_DTLEITU','STP->TP_HORA'},;
									{'TPE','TPP','TPP->TPP_FILIAL','TPP->TPP_CODBEM','TPP->TPP_ACUMCO','TPP->TPP_VARDIA','TPP->TPP_POSCON',;
									             'TPE->TPE_LIMICO','TPE->TPE_CONTAC','TPE->TPE_POSCON','TPP->TPP_DTLEIT','TPP->TPP_HORA'})

	Local cFilCoc := NGTROCAFILI(vARQVAR[1],cFilTroc)
	Local cFilHic := NGTROCAFILI(vARQVAR[2],cFilTroc)

	cTitulo := If(nITEMC <> NIL,cTitulo+STR0052+Str(nITEMC,2)+CRLF+CRLF,cTitulo+CRLF) //"No item "

	dbSelectArea(vARQVAR[1])
	dbSetOrder(01)
	dbSeek(cFilCoc+cVBEM)
	cFAMI := ST9->T9_CODFAMI

	dbSelectArea(vARQVAR[2])
	dbSetOrder(5)
	dbSeek(cFilHic+cVBEM+Dtos(dVLEIT)+cVHORA,.T.)
	If Eof()
		dbSkip(-1)
	Else
		If (&(vARQVAR[3]) == cFilHic .And. &(vARQVAR[4]) <> cVBEM) .Or. (&(vARQVAR[3]) <> cFilHic .And. &(vARQVAR[4]) == cVBEM)
			dbSkip(-1)
		Endif
	Endif

	If &(vARQVAR[3]) == cFilHic .And. &(vARQVAR[4]) = cVBEM
		nACUMCHK := &(vARQVAR[5])
		nVARDCHK := &(vARQVAR[6])
		dDATACHK := &(vARQVAR[11])
		cHORACHK := &(vARQVAR[12])

		If &(vARQVAR[11]) > dVLEIT
			dbSkip(-1)
			If &(vARQVAR[3]) == cFilHic .And. &(vARQVAR[4]) <> cVBEM
				dbSkip(-1)
			Endif
		Endif

		If !Bof() .And. &(vARQVAR[3]) == cFilHic .And. &(vARQVAR[4]) = cVBEM
			If &(vARQVAR[11]) == dVLEIT
				If &(vARQVAR[12]) < cVHORA
					nACUMCHK := &(vARQVAR[5])
					nVARDCHK := &(vARQVAR[6])
					dDATACHK := &(vARQVAR[11])
					cHORACHK := &(vARQVAR[12])

				ElseIf &(vARQVAR[12]) > cVHORA
					dbSkip(-1)
					If !Bof() .And. &(vARQVAR[3]) == cFilHic .And. &(vARQVAR[4]) = cVBEM
						nACUMCHK := &(vARQVAR[5])
						nVARDCHK := &(vARQVAR[6])
						dDATACHK := &(vARQVAR[11])
						cHORACHK := &(vARQVAR[12])
					Endif
				Endif
			Else
				nACUMCHK := &(vARQVAR[5])
				nVARDCHK := &(vARQVAR[6])
				dDATACHK := &(vARQVAR[11])
				cHORACHK := &(vARQVAR[12])
			Endif
		Endif
		nDIFECO  := nPOSCON - &(vARQVAR[7])
		lVIRACO  := If(nDIFECO < 0,.T.,.F.)
		nACUMCHK := If(lVIRACO,((&(vARQVAR[8]) - &(vARQVAR[7])) + nPOSCON)+nACUMCHK,;
		nACUMCHK+nDIFECO)
	Else
		nACUMCHK := &(vARQVAR[9])+(nPOSCON - &(vARQVAR[10]))
	Endif

	nVARDCAL := NGVARIADT(cVBEM,dVLEIT,nTIPOC,nACUMCHK,.F.,.T.,cFilHic,cFilTroc)

	aVETCHK  := {lRETCHK,cMENCHK,nVARDCAL}

	If nVARDCAL > 999999
		cMENCHK := STR0053+CRLF; // //"O sistema nao comporta uma variacao dia"
				   +STR0054+CRLF+CRLF; // //"maior do que 999999"
				   +STR0055+Str(nVARDCAL,9) // //"Variacao Calculada  -> "
		If lSAIDA
			Help(" ",1,STR0044,,cTITULO+cMENCHK,4,5) // "NAO CONFORMIDADE"
			lRETCHK := .F.
		Else
			lRETCHK := .F.
			aVETCHK := {lRETCHK,cMENCHK,nVARDCAL}
		Endif
	Else
	If nVARDCHK > 0
	nVARPAR := GetMv("MV_NGPRVDI")
	nVARIAC := Round((nVARDCHK * nVARPAR )/100,0)
	nVARMEN := nVARDCHK - nVARIAC
	nVARMAI := nVARDCHK+nVARIAC
	vRetLim := NGCHKLIMVAR(cVBEM,cFAMI,nTIPOC,nVARDCAL,lSAIDA)

      If !vRetLim[1]
         lRETCHK := vRetLim[1]
         aVETCHK := Aclone(vRetLim)
      Else
         If nVARDCAL >= nVARMEN .And. nVARDCAL <= nVARMAI
         Else
            cMENCHK := STR0056+cVBEM+CRLF+CRLF; // //"Bem            -> "
                      +STR0057+CRLF+CRLF; // //"Dados do Lancamento Anterior:"
                      +STR0058+Dtoc(dDATACHK)+CRLF; // //"   Data do Lancamento    -> "
                      +STR0059+cHORACHK+CRLF; // //"   Hora do Lancamento    -> "
                      +STR0060+Str(nVARDCHK,9)+CRLF+CRLF; // //"   Variacao dia do Lanc.  -> "
                      +STR0061+CRLF+CRLF; // //"Dados da variacao dia Calculada:"
                      +STR0062+Dtoc(dVLEIT)+CRLF; // //"   Data Informada p/ cal. -> "
                      +STR0063+Substr(cVHORA,1,5)+CRLF; // //"   Hora Informada p/ cal. -> "
                      +STR0064+Str(nVARDCAL,9)+CRLF+CRLF; // //"   Variacao Calculada      -> "
                      +STR0065+STR(nVARPAR,9)+"%"+CRLF+CRLF; // //"Tolerancia       -> "

            If lSAIDA
               If !MsgYesNo(cTitulo+cMENCHK+STR0066,STR0067) //### //"Confirma ?"###"ATENCAO"
                  lRETCHK := .F.
               EndIf
            Else
               lRETCHK := .F.
               aVETCHK := {lRETCHK,cMENCHK,nVARDCAL}
            Endif
         EndIf
      EndIf
   EndIf
Endif

If ExistBlock("NGCHECVAR")
	lRETCHK := ExecBlock("NGCHECVAR",.F.,.F.,{lSAIDA,cVBEM,nPOSCON,dVLEIT,cVHORA,nTIPOC,nVARDCAL,nVARMEN})
EndIf

If lSAIDA
   Return lRETCHK
Else
   Return aVETCHK
Endif
//---------------------------------------------------------------------
/*/{Protheus.doc} NGCHKVIRAD
Consistência da virada de contador

@param cVBEMV   - Código do bem - Obrigatório
@param dDTLEIT  - Data da leitura - Obrigatório
@param nCONTAV  - Valor do contador - Obrigatório
@param cHORAV   - Hora da leitura - Obrigatório
@param nTIPOC   - Tipo do contador ( 1/2 ) - Obrigatório
@param cFilTroc - Filial de troca de acesso - Não obrigatório
@param lGETVAR  - Define se o retorno será lógico ou array - Não obrigatório
@param lRetMen  - Retorno para compor a memo do reprocessamento de contador próprio (mnta876) - Não obrigatório

@author Inacio Luiz Kolling
@since 27/05/2003
@version 1.0
@return SE lGETVAR = .T.
			.T. /ou .F.
 		SENAO
    		aVETOR    Onde:
			SE  aVETOR[1] = .T.
				Sem problema
				aVETOR[2] = Conteudo vazio
			SENAO
				Problema
       			aVETOR[2] = Mensagem do problema
/*/
//---------------------------------------------------------------------
Function NGCHKVIRAD(cVBEMV,dDTLEIT,nCONTAV,cHORAV,nTIPOC,cFilTroc,lGETVAR,lRetMen)
	Local cMENSAV := Space(1), cMENV1 := Space(1), cMENV2 := Space(1)
	Local cMENV3  := Space(1)
	Local cMENVP  := STR0072+CRLF // //"Para caracterizar como sendo uma virada"
	Local cMENSP  := STR0073+Str(nTIPOC)+CRLF+CRLF; // //"Problema na virada do contador "
	+STR0020+Alltrim(cVBEMV)+CRLF; // //"Bem..................: "
	+STR0021+dtoc(dDTLEIT)+CRLF; // //"Data..................: "
	+STR0022+Str(nCONTAV,9)+CRLF; // //"Contador...........: "
	+STR0023+cHORAV+CRLF+CRLF // //"Hora Informada.: "

	Local aVETOR := {}
	Local aVETVIR := If(nTIPOC = 1,{'STP','stp->tp_filial','stp->tp_codbem',;
	'stp->tp_poscont','stp->tp_dtleitu','stp->tp_hora'},;
	{'TPP','tpp->tpp_filial','tpp->tpp_codbem',;
	'tpp->tpp_poscon','tpp->tpp_dtleit','tpp->tpp_hora'})

	Local cFilHis := NGTROCAFILI(aVETVIR[1],cFilTroc)
	Local nPercV
	Local lPercV := .T.
	Local cMenRet := ""

	Default lRetMen := .F.

	lGETVAR := If(lGETVAR = NIL,.T.,lGETVAR)

	dbSelectArea(aVETVIR[1])
	dbSetOrder(5)
	dbSeek(cFilHis+cVBEMV+Dtos(dDTLEIT)+cHORAV,.T.)
	If Eof()
		dbSkip(-1)
		If !Bof()
			If &(aVETVIR[2]) == cFilHis .And. &(aVETVIR[3]) = cVBEMV
				If nCONTAV >= &(aVETVIR[4])
					cMENV3 := cMENVP+STR0074+CRLF+CRLF // //"Contador devera ser menor ao do lancamento"
					cMENV1 := STR0026+Dtoc(&(aVETVIR[5]))+CRLF+; // //"Data Lancamento..: "
							  STR0027+str(&(aVETVIR[4]),9)+CRLF+; // //"Contador................: "
							  STR0028+&(aVETVIR[6]) // //"Hora Lancamento..: "
					cMENSAV := cMENSP+cMENV3+cMENV1
					cMenRet := STR0074 + ":" + CRLF +;//"Contador devera ser menor ao do lancamento"
							   STR0026 + Dtoc(&(aVETVIR[5])) + CRLF +;//"Data Lancamento..: "
							   STR0028 + &(aVETVIR[6]) + CRLF +;//"Hora Lancamento..: "
							   STR0027+str(&(aVETVIR[4]),9) //"Contador................: "
				Endif
			Else
				If &(aVETVIR[2]) == cFilHis .And. &(aVETVIR[3]) <> cVBEMV
					dbSkip(-1)
				Endif
				If !Bof()
					If &(aVETVIR[2]) == cFilHis .And. &(aVETVIR[3]) = cVBEMV
						If nCONTAV >= &(aVETVIR[4])
							cMENV3 := cMENVP+STR0074+CRLF+CRLF // //"Contador devera ser menor ao do lancamento"
							cMENV1 := STR0026+Dtoc(&(aVETVIR[5]))+CRLF+; // //"Data Lancamento..: "
									  STR0027+str(&(aVETVIR[4]),9)+CRLF+; // //"Contador................: "
									  STR0028+&(aVETVIR[6]) // //"Hora Lancamento..: "
							cMENSAV := cMENSP+cMENV3+cMENV1
							cMenRet := STR0074 + ":" + CRLF +;//"Contador devera ser menor ao do lancamento"
									   STR0026 + Dtoc(&(aVETVIR[5])) + CRLF +; //"Data Lancamento..: "
									   STR0028 + &(aVETVIR[6]) + CRLF +; //"Hora Lancamento..: "
									   STR0027 + str(&(aVETVIR[4]),9) //"Contador................: "
						Endif
					Else
						cMENV3 := STR0075+CRLF+cMENVP+CRLF // //"Nao ha registro anterior ao lancamento"
						cMENSAV := cMENSP+cMENV3
               			cMenRet := STR0075
					Endif
				Endif
			Endif
		Else
			If &(aVETVIR[2]) == cFilHis .And. &(aVETVIR[3]) = cVBEMV
				If nCONTAV >= &(aVETVIR[4])
					cMENV3 := cMENVP+STR0074+CRLF+CRLF // //"Contador devera ser menor ao do lancamento"
					cMENV1 := STR0026+Dtoc(&(aVETVIR[5]))+CRLF+; // //"Data Lancamento..: "
							  STR0027+str(&(aVETVIR[4]),9)+CRLF+; // //"Contador................: "
							  STR0028+&(aVETVIR[6]) // //"Hora Lancamento..: "
					cMENSAV := cMENSP+cMENV3+cMENV1
            		cMenRet := STR0074 + CRLF +; //"Contador devera ser menor ao do lancamento"
                       		   STR0026 + Dtoc(&(aVETVIR[5])) + CRLF +; //"Data Lancamento..: "
                       		   STR0028 + &(aVETVIR[6]) + CRLF +; //"Hora Lancamento..: "
                       		   STR0027 + str(&(aVETVIR[4]),9) //"Contador................: "
				Endif
			Else
				cMENV3 := STR0075+CRLF+cMENVP+CRLF // //"Nao ha registro anterior ao lancamento"
				cMENSAV := cMENSP+cMENV3
         		cMenRet := STR0075
			Endif
		Endif
	Else
		If &(aVETVIR[2]) = cFilHis .And. &(aVETVIR[3]) = cVBEMV;
			.And. &(aVETVIR[5]) = dDTLEIT .And. &(aVETVIR[6]) = cHORAV
			cMENV3 := STR0076+CRLF+CRLF // //"Ja existe um lancamento com as caracteristicas"
			cMENV1 := STR0026+Dtoc(&(aVETVIR[5]))+CRLF+; // //"Data Lancamento..: "
					  STR0027+str(&(aVETVIR[4]),9)+CRLF+; // //"Contador................: "
					  STR0028+&(aVETVIR[6]) // //"Hora Lancamento..: "
			cMENSAV := cMENSP+cMENV3+cMENV1
      		cMenRet := STR0076 + CRLF +; //"Ja existe um lancamento com as caracteristicas"
					   STR0026 + Dtoc(&(aVETVIR[5])) + CRLF +; //"Data Lancamento..: "
					   STR0028 + &(aVETVIR[6]) + CRLF +; //"Hora Lancamento..: "
					   STR0027 + str(&(aVETVIR[4]),9) //"Contador................: "
		Else
			If &(aVETVIR[2]) == cFilHis .And. &(aVETVIR[3]) <> cVBEMV
				dbSkip(-1)
			Endif
			If !Bof()
				If &(aVETVIR[2]) == cFilHis .And. &(aVETVIR[3]) = cVBEMV
					If &(aVETVIR[5]) < dDTLEIT
						If nCONTAV >= &(aVETVIR[4])

							cMENV3 := cMENVP+STR0074+CRLF+CRLF // //"Contador devera ser menor ao do lancamento"
							cMENV1 := STR0026+Dtoc(&(aVETVIR[5]))+CRLF+; // //"Data Lancamento..: "
									  STR0027+str(&(aVETVIR[4]),9)+CRLF+; // //"Contador................: "
									  STR0028+&(aVETVIR[6]) // //"Hora Lancamento..: "
							cMENSAV := cMENSP+cMENV3+cMENV1
                  			cMenRet := STR0074 + CRLF +; //"Contador devera ser menor ao do lancamento"
									   STR0026 + Dtoc(&(aVETVIR[5])) + CRLF +; //"Data Lancamento..: "
									   STR0028 + &(aVETVIR[6]) + CRLF +; //"Hora Lancamento..: "
									   STR0027 + str(&(aVETVIR[4]),9) //"Contador................: "
						Endif
					ElseIf &(aVETVIR[5]) = dDTLEIT
						If cHORAV < &(aVETVIR[6])
							nCONTAN := &(aVETVIR[4])
							nCONTPO := 0
							dDATAAN := &(aVETVIR[5])
							cHORAAN := &(aVETVIR[6])
							dDATAPO := Ctod('  /  /  ')
							cHORAPO := Space(5)

							Dbskip(-1)
							If !Bof() .And. &(aVETVIR[2]) == cFilHis .And. &(aVETVIR[3]) = cVBEMV
								nCONTPO := &(aVETVIR[4])
								dDATAPO := &(aVETVIR[5])
								cHORAPO := &(aVETVIR[6])
							Endif

							lPROBLV := .T.
							If !Empty(nCONTAN) .And. !Empty(nCONTPO)

								lVIRAB := .F.
								If nCONTAN >= nCONTPO   // 45000 12000 - 5
									If nCONTAV < nCONTAN .And. nCONTAV < nCONTPO
										lPROBLV := .F.
									Else
										cMENV3 := cMENVP+STR0077+CRLF+CRLF // //"Contador devera ser menor ao do intervalo"
										lVIRAB := .T.
									Endif
								Else
									If nCONTAN < nCONTPO   // 100 12000 - 5
										cMENV3 := STR0078+CRLF+CRLF // //"Nao ha possibilidade de virada entre os lancamentos"
										lVIRAB := .T.
									Endif
								Endif
								If lVIRAB := .T.
									cMENV1 := STR0026+Dtoc(dDATAPO)+CRLF; // //"Data Lancamento..: "
									+STR0027+str(nCONTPO,9)+CRLF; // //"Contador................: "
									+STR0028+cHORAPO+CRLF+CRLF // //"Hora Lancamento..: "

									cMENV2 := STR0026+Dtoc(dDATAAN)+CRLF; // //"Data Lancamento..: "
									+STR0027+str(nCONTAN,9)+CRLF; // //"Contador................: "
									+STR0028+cHORAAN // //"Hora Lancamento..: "
								Endif
							Endif

							If Empty(nCONTPO)
								cMENV3 := STR0075+CRLF+cMENVP+CRLF // //"Nao ha registro anterior ao lancamento"
							Endif

							If lPROBLV
								cMENSAV := cMENSP+cMENV3+cMENV1+cMENV2
                     			cMenRet := STR0078 + CRLF +; //"Nao ha possibilidade de virada entre os lancamentos"
                                		   STR0026 + Dtoc(dDATAPO) + CRLF +; //"Data Lancamento..: "
                                		   STR0028 + cHORAPO + CRLF +; //"Hora Lancamento..: "
                                		   STR0027 + str(nCONTPO,9) + CRLF + CRLF +; //"Contador................: "
                                		   STR0026 + Dtoc(dDATAAN) + CRLF +; //"Data Lancamento..: "
                                		   STR0028 + cHORAAN + CRLF +; //"Hora Lancamento..: "
                                		   STR0027 + str(nCONTAN,9) //"Contador................: "
							Endif
						Else
							If nCONTAV >= &(aVETVIR[4])
								cMENV3 := cMENVP+STR0074+CRLF+CRLF // //"Contador devera ser menor ao do lancamento"
								cMENV1 := STR0026+Dtoc(&(aVETVIR[5]))+CRLF+; // //"Data Lancamento..: "
										  STR0027+str(&(aVETVIR[4]),9)+CRLF+; // //"Contador................: "
										  STR0028+&(aVETVIR[6]) // //"Hora Lancamento..: "
								cMENSAV := cMENSP+cMENV3+cMENV1
								cMenRet := STR0074 + CRLF +; //"Contador devera ser menor ao do lancamento"
										   STR0026 + Dtoc(&(aVETVIR[5])) + CRLF +; //"Data Lancamento..: "
										   STR0028 + &(aVETVIR[6]) + CRLF +; //"Hora Lancamento..: "
										   STR0027 + str(&(aVETVIR[4]),9) //"Contador................: "
							Endif
						Endif
					Else
						nCONTAN := &(aVETVIR[4])
						nCONTPO := 0
						dDATAAN := &(aVETVIR[5])
						cHORAAN := &(aVETVIR[6])
						dDATAPO := Ctod('  /  /  ')
						cHORAPO := Space(5)

						dbSkip(-1)
						If !Bof() .And. &(aVETVIR[2]) == cFilHis .And. &(aVETVIR[3]) = cVBEMV
							nCONTPO := &(aVETVIR[4])
							dDATAPO := &(aVETVIR[5])
							cHORAPO := &(aVETVIR[6])
						Endif

						lPROBLV := .T.
						If !Empty(nCONTAN) .And. !Empty(nCONTPO)

							lVIRAB := .F.
							If nCONTAN >= nCONTPO   // 45000 12000 - 5
								If nCONTAV < nCONTAN .And. nCONTAV < nCONTPO
									lPROBLV := .F.
								Else
									cMENV3 := cMENVP+STR0077+CRLF+CRLF // //"Contador devera ser menor ao do intervalo"
									lVIRAB := .T.
								Endif
							Else
								If nCONTAN < nCONTPO   // 100 12000 - 5
									cMENV3 := STR0078+CRLF+CRLF // //"Nao ha possibilidade de virada entre os lancamentos"
									lVIRAB := .T.
								Endif
							Endif
							If lVIRAB := .T.
								cMENV1 := STR0026+Dtoc(dDATAPO)+CRLF; // //"Data Lancamento..: "
								+STR0027+str(nCONTPO,9)+CRLF; // //"Contador................: "
								+STR0028+cHORAPO+CRLF+CRLF // //"Hora Lancamento..: "

								cMENV2 := STR0026+Dtoc(dDATAAN)+CRLF; // //"Data Lancamento..: "
								+STR0027+str(nCONTAN,9)+CRLF; // //"Contador................: "
								+STR0028+cHORAAN // //"Hora Lancamento..: "
							Endif
						Endif

						If Empty(nCONTPO)
							cMENV3 := STR0075+CRLF+cMENVP+CRLF // //"Nao ha registro anterior ao lancamento"
						Endif

						If lPROBLV
							cMENSAV := cMENSP+cMENV3+cMENV1+cMENV2
                 cMenRet := STR0078 + CRLF +; //"Nao ha possibilidade de virada entre os lancamentos"
                            STR0026 + Dtoc(dDATAPO) + CRLF +; //"Data Lancamento..: "
                            STR0028 + cHORAPO + CRLF +; //"Hora Lancamento..: "
                            STR0027 + str(nCONTPO,9) + CRLF + CRLF +; //"Contador................: "
                            STR0026 + Dtoc(dDATAAN) + CRLF +; //"Data Lancamento..: "
                            STR0028 + cHORAAN + CRLF +; //"Hora Lancamento..: "
                            STR0027 + str(nCONTAN,9) //"Contador................: "
						Endif
					Endif
				Else
				Endif
      			EndIf
			Endif

   If (SuperGetMv("MV_NGPERCV", .F., 0) > 0)
      nPercV := ((&(aVETVIR[4]) / NGSEEK("ST9",&(aVETVIR[3]),1,"T9_LIMICON")) * 100)
      If(nPercV < SuperGetMv("MV_NGPERCV", .F., 0))
         cMENV3 :=  STR0157 + chr(13); //"Contador anterior não alcançou o mínimo"
         		  + STR0158 + chr(13) + chr(13) //"percentual para realizar a virada:"
         cMENV1 :=  STR0159 + cValToChar(SuperGetMv("MV_NGPERCV", .F., 0)) + "%" + chr(13); //"Min. percentual......: "
         		  + STR0026 + Dtoc(&(aVETVIR[5])) + chr(13); //"Data Lancamento..: "
                  + STR0027 + str(&(aVETVIR[4]),9) + chr(13); //"Contador................: "
                  + STR0028 + &(aVETVIR[6]) //"Hora Lancamento..: "
         cMENSAV := cMENSP+cMENV3+cMENV1
         cMenRet := STR0157 + " " + STR0158 + CRLF +; //"Contador anterior não alcançou o mínimo percentual para realizar a virada:"
                    STR0159 + cValToChar(SuperGetMv("MV_NGPERCV", .F., 0)) + "%" + CRLF +; //"Min. percentual......: "
                    STR0026 + Dtoc(&(aVETVIR[5])) + CRLF +; //"Data Lancamento..: "
                    STR0028 + &(aVETVIR[6]) + CRLF +; //"Hora Lancamento..: "
                    STR0027 + AllTrim(str(&(aVETVIR[4]),9)) //"Contador................: "
      EndIf
   EndIf

	Endif

	If lRetMen//Retorno para compor a memo do reprocessamento de contador próprio (mnta876)
		Return {Empty(cMenRet),cMenRet}
	EndIf

	If !Empty(cMENSAV)
		If lGETVAR
			MsgInfo(cMENSAV,STR0044) //"NAO CONFORMIDADE"
			Return .F.
		Else
			Return {.F.,cMENSAV}
		EndIf
	EndIf

Return IIF(lGETVAR, .T., {.T.,""})
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGCRETROAT³ Autor ³In cio Luiz Kolling    ³ Data ³14/03/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Acerto de contador acumulado de saida de um componente re-  ³±±
±±³          ³troativo em rela‡Æo ao ultimo reporte de contador           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cVCOMP    - Codigo do componente               - Obrigatorio³±±
±±³          ³dVDATA    - Data da entrada do componente      - Obrigat¢rio³±±
±±³          ³cVHORA    - Hora da entrada do componente      - Obrigat¢rio³±±
±±³          ³nCONT1    - Contador 1                         - Nao Obrig. ³±±
±±³          ³nCONT2    - Contador 2                         - Nao Obrig. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Tabela/arq³STP,STZ,ST9                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGCRETROAT(cVCOMP,dVDATA,cVHORA,nCONT1,nCONT2)
	Local aAreaco   := GetArea(),lRETOAT := .T.,lTROCALC := .F.
	Local nal       := 0,nVE := 0,nREGSTPAT := 0,nRECRECAT := 0
	Local cCOMPTRO  := Space(Len(st9->t9_codbem))

	Local cTrbE		:= GetNextAlias()
	Local oTmpTbl

	Local vVETCBEM  := {{'ST9','st9->t9_dtultac','st9->t9_poscont','st9->t9_vardia','st9->t9_contacu'},;
						{'TPE','tpe->tpe_dtulta','tpe->tpe_poscon','tpe->tpe_vardia','tpe->tpe_contac'}}

	Local vVETCHIS  := {{'STP','stp->tp_filial','stp->tp_codbem','stp->tp_dtleitu',;
						 'stp->tp_hora','stp->tp_acumcon','stp->tp_vardia','stp->tp_poscont',;
						 'TP_CODBEM+Dtos(TP_DTLEITU)+TP_HORA','TRBE->TP_POSCONT',;
						 'TRBE->TP_VARDIA','TRBE->TP_DTLEITU','TRBE->TP_VIRACON',;
						 'TRBE->TP_HORA'},;
						{'TPP','tpp->tpp_filial','tpp->tpp_codbem','tpp->tpp_dtleit',;
						 'tpp->tpp_hora','tpp->tpp_acumco','tpp->tpp_vardia','tpp->tpp_poscon',;
						 'TPP_CODBEM+Dtos(TPP_DTLEITU)+TPP_HORA','TRBE->TPP_POSCON',;
						 'TRBE->TPP_VARDIA','TRBE->TPP_DTLEIT','TRBE->TPP_VIRACO',;
						 'TRBE->TPP_HORA'}}

	Local nPLI := 1,nPFL := 2

	If nCONT2 = Nil .Or. Empty(nCONT2)
		nPFL := 1
	ElseIf nCONT1 = Nil .Or. Empty(nCONT1)
		nPLI := 2
	Endif

	For nVE := nPLI To nPFL
		nREGSTPAT := 0
		nRECRECAT := 0
		lRETOAT   := .T.
		lTROCALC  := .F.

		// procura o ultimo lancamento do componente no historio
		dbSelectArea(vVETCHIS[nVE,1])
		dbSetOrder(05)
		dbSeek(xFILIAL(vVETCHIS[nVE,1])+cVCOMP+Dtos(dDataBase+300),.T.)
		If !Eof()
			If &(vVETCHIS[nVE,2]) <> xFILIAL(vVETCHIS[nVE,1]) .Or. &(vVETCHIS[nVE,3]) <> cVCOMP
				dbSkip(-1)
			Endif
		ElseIf !Bof()
			If &(vVETCHIS[nVE,2]) <> xFILIAL(vVETCHIS[nVE,1]) .Or. &(vVETCHIS[nVE,3]) <> cVCOMP
				dbSkip()
			Endif
		ElseIf Eof()
			dbSkip(-1)
		Endif

		// verifica o ultimo lancamento do componente no historio
		If &(vVETCHIS[nVE,2]) = xFILIAL(vVETCHIS[nVE,1]) .And. &(vVETCHIS[nVE,3]) = cVCOMP

			// verifica se o lancamento de contador ‚ retroativo
			dbSelectArea("STZ")
			dbSetOrder(02)
			If dbSeek(xFILIAL('STZ')+cVCOMP+Dtos(dVDATA)+"S"+cVHORA)

				// verifica se o componente recebe contador

				If stz->tz_datasai <= &(vVETCHIS[nVE,4])
					If stz->tz_datasai = &(vVETCHIS[nVE,4])
						lRETOAT := If(stz->tz_horasai < &(vVETCHIS[nVE,5]),.T.,.F.)
					Endif
					If lRETOAT

						// procura lancamento de entrada do componente em outra estrutura

						dbSelectArea("STZ")
						dDATAENC := stz->tz_datasai
						cHORAENC := stz->tz_horasai
						dDATASAC := stz->tz_datasai
						cHORASAC := stz->tz_horasai
						cVBEMP   := stz->tz_bempai
						cLOCALIC := stz->tz_localiz
						lENTOEST := .F.

						dbSelectArea("STZ")
						While !Eof() .And. stz->tz_filial = Xfilial("STZ") .And.;
						stz->tz_codbem = cVCOMP
							If stz->tz_bempai <> cVBEMP
								dDATAENC := stz->tz_datamov
								cHORAENC := stz->tz_horaent
								lENTOEST := .T.
								Exit
							Endif
							dbSkip()
						End

						If !Empty(cLOCALIC)
							dbSelectArea("STZ")
							dbSetOrder(03)
							If dbSeek(xFILIAL('STZ')+cVBEMP+cLOCALIC+Dtos(dDATASAC))
								While !Eof() .And. stz->tz_filial = Xfilial("STZ") .And.;
								stz->tz_bempai = cVBEMP .And. stz->tz_localiz = cLOCALIC;
								.And. stz->tz_datamov = dDATASAC
									If stz->tz_tipomov = "E"
										lTROCALC := .T.
										cCOMPTRO := stz->tz_codbem
										dDTMPTRO := stz->tz_datamov
										cHOMPTRO := stz->tz_horaent
										Exit
									Endif
									dbSkip()
								End
							Endif

							If lTROCALC
								dbSelectArea(vVETCHIS[nVE,1])
								aDBFSTP := DbStruct()
								Aadd(aDBFSTP,{"DIFACUM" ,"N", 12,0})

								// Definicao dos indice(s) temporario(s)
								vINDC := {vVETCHIS[nVE,9]}

								//Instancia classe FWTemporaryTable
								oTmpTbl := FWTemporaryTable():New( cTrbE, aDBFSTP )

								//Cria indices
								oTmpTbl:AddIndex( "Ind01" , vINDC )

								//Cria a tabela temporaria
								oTmpTbl:Create()
							Endif
						Endif

						If !lENTOEST
							dDATAENC := Date()
							cHORAENC := Substr(Time(),1,5)
						Endif

						// procura o primeiro lancamento do contador no historico

						dbSelectArea(vVETCHIS[nVE,1])
						dbSetOrder(05)
						dbSeek(xFILIAL(vVETCHIS[nVE,1])+cVCOMP+Dtos(dDATASAC),.T.)
						If !Eof()
							If &(vVETCHIS[nVE,2]) <> xFILIAL(vVETCHIS[nVE,1]) .Or. &(vVETCHIS[nVE,3]) <> cVCOMP
								dbSkip(-1)
							Endif
						ElseIf !Bof()
							If &(vVETCHIS[nVE,2]) <> xFILIAL(vVETCHIS[nVE,1]) .Or. &(vVETCHIS[nVE,3]) <> cVCOMP
								dbSkip()
							Endif
						ElseIf Eof()
							dbSkip(-1)
						Endif

						// verifica o lancamento mais proximo do componente no historico
						nREGSTPAT := 0
						If &(vVETCHIS[nVE,2]) = xFILIAL(vVETCHIS[nVE,1]) .And. &(vVETCHIS[nVE,3]) = cVCOMP
							nREGSTPAT := Recno()

							While !Eof() .And. &(vVETCHIS[nVE,2]) = xFILIAL(vVETCHIS[nVE,1]) .And.;
							&(vVETCHIS[nVE,3]) = cVCOMP
								If &(vVETCHIS[nVE,4]) > dDATASAC
									nREGSTPAT := Recno()
									Exit
								ElseIf &(vVETCHIS[nVE,4]) = dDATASAC
									If !lENTOEST
										// If &(vVETCHIS[nVE,5]) < cHORASAC
										If &(vVETCHIS[nVE,5]) > cHORASAC
											nREGSTPAT := Recno()
											Exit
										Endif
									ElseIf &(vVETCHIS[nVE,5]) > cHORASAC
										nREGSTPAT := Recno()
										Exit
									Endif
								Endif
								dbSkip()
							End

							If nREGSTPAT > 0
								Dbgoto(nREGSTPAT)
								nREGSTPAT := Recno()
								nACUMAN := 0
								dbSkip(-1)
								If !Bof() .And. &(vVETCHIS[nVE,2]) = Xfilial(vVETCHIS[nVE,1]) .And.;
								&(vVETCHIS[nVE,3]) = cVCOMP
									nACUMAN := &(vVETCHIS[nVE,6])
								Endif

								nTOTDES := 0

								// deleta os registro de historico do contador e soma a
								// diferenca do contador acumulado
								Dbgoto(nREGSTPAT)
								If lENTOEST
									While !Eof() .And. &(vVETCHIS[nVE,2]) = Xfilial(vVETCHIS[nVE,1]) .And.;
									&(vVETCHIS[nVE,3]) = cVCOMP .And. &(vVETCHIS[nVE,4]) <= dDATAENC;
									.And. &(vVETCHIS[nVE,5]) < cHORAENC

										If lTROCALC
											dbSelectArea(cTrbE)
											RecLock(cTrbE,.T.)
											dbSelectArea(vVETCHIS[nVE,1])
											For nal := 1 To Fcount()
												ny   := "(cTrbE)->" + Fieldname(nal)
												nx   := vVETCHIS[nVE,1]+"->" + Fieldname(nal)
												&ny. := &nx.
											Next nal
											TRBE->DIFACUM := &(vVETCHIS[nVE,6]) - nACUMAN
											MsUnlock(cTrbE)
										Endif

										dbSelectArea(vVETCHIS[nVE,1])
										nTOTDES += &(vVETCHIS[nVE,6]) - nACUMAN
										nACUMAN := &(vVETCHIS[nVE,6])
										RecLock(vVETCHIS[nVE,1],.F.)
										Dbdelete()
										MsUnlock(vVETCHIS[nVE,1])
										dbSkip()
									End
								Else
									While !Eof() .And. &(vVETCHIS[nVE,2]) = Xfilial(vVETCHIS[nVE,1]) .And.;
									&(vVETCHIS[nVE,3]) = cVCOMP .And. &(vVETCHIS[nVE,4]) <= dDATAENC

										If lTROCALC
											dbSelectArea(cTrbE)
											RecLock(cTrbE,.T.)
											dbSelectArea(vVETCHIS[nVE,1])
											For nal := 1 To Fcount()
												ny   := "(cTrbE)->" + Fieldname(nal)
												nx   := vVETCHIS[nVE,1]+"->" + Fieldname(nal)
												&ny. := &nx.
											Next nal
											TRBE->DIFACUM := &(vVETCHIS[nVE,6]) - nACUMAN
											MsUnlock(cTrbE)
										Endif

										dbSelectArea(vVETCHIS[nVE,1])
										nTOTDES += &(vVETCHIS[nVE,6]) - nACUMAN
										nACUMAN := &(vVETCHIS[nVE,6])

										RecLock(vVETCHIS[nVE,1],.F.)
										Dbdelete()
										MsUnlock(vVETCHIS[nVE,1])
										dbSkip()
									End
								Endif

								If nTOTDES > 0
									// recalcula o cantador acumulado
									While !Eof() .And. &(vVETCHIS[nVE,2]) = Xfilial(vVETCHIS[nVE,1]) .And.;
									&(vVETCHIS[nVE,3]) = cVCOMP
										RecLock(vVETCHIS[nVE,1],.F.)
										&(vVETCHIS[nVE,6]) -= nTOTDES
										MsUnlock(vVETCHIS[nVE,1])
										dbSkip()
									End

									// recalcula a variacao dia
									Dbgoto(nREGSTPAT)
									dbSkip(-1)
									nREGSTPAT := Recno()
									While !Eof() .And. &(vVETCHIS[nVE,2]) = Xfilial(vVETCHIS[nVE,1]) .And.;
									&(vVETCHIS[nVE,3]) = cVCOMP

										nREGSTPAT := Recno()
										nVARDIN := NGVARIADT(cVCOMP,&(vVETCHIS[nVE,4]),1,&(vVETCHIS[nVE,6]),.T.,.F.)
										Dbgoto(nREGSTPAT)
										RecLock(vVETCHIS[nVE,1],.F.)
										&(vVETCHIS[nVE,7]) := nVARDIN
										MsUnlock(vVETCHIS[nVE,1])
										dbSkip()
									End

									// atualiza o contador
									dbSelectArea(vVETCHIS[nVE,1])
									Dbgoto(nREGSTPAT)
									If !Eof() .And. &(vVETCHIS[nVE,2]) = Xfilial(vVETCHIS[nVE,1]) .And.;
									&(vVETCHIS[nVE,3]) = cVCOMP
										dbSelectArea(vVETCBEM[nVE,1])
										dbSetOrder(01)
										If dbSeek(xFILIAL(vVETCBEM[nVE,1])+cVCOMP)
											RecLock(vVETCBEM[nVE,1],.F.)
											&(vVETCBEM[nVE,2]) := &(vVETCHIS[nVE,4])
											&(vVETCBEM[nVE,3]) := &(vVETCHIS[nVE,8])
											&(vVETCBEM[nVE,4]) := &(vVETCHIS[nVE,7])
											&(vVETCBEM[nVE,5]) := &(vVETCHIS[nVE,6])
											MsUnlock(vVETCBEM[nVE,1])
										Endif
									Endif
								Endif
							Endif

							// Troca de componente

							If lTROCALC
								// Inclui o componente que entrou na localizacao
								dbSelectArea(cTrbE)
								Dbgotop()
								If Reccount() > 0
									// Procura o lancamento do componente
									nRECRECAT := 0
									dbSelectArea(vVETCHIS[nVE,1])
									dbSetOrder(05)
									dbSeek(xFILIAL(vVETCHIS[nVE,1])+cCOMPTRO+Dtos(dDTMPTRO),.T.)
									If !Eof()
										If &(vVETCHIS[nVE,2]) <> xFILIAL(vVETCHIS[nVE,1]) .Or. &(vVETCHIS[nVE,3]) <> cCOMPTRO
											dbSkip(-1)
										Endif
									ElseIf !Bof()
										If &(vVETCHIS[nVE,2]) <> xFILIAL(vVETCHIS[nVE,1]) .Or. &(vVETCHIS[nVE,3]) <> cCOMPTRO
											dbSkip()
										Endif
									ElseIf Eof()
										dbSkip(-1)
									Endif

									// verifica o lancamento mais proximo do componente no historio
									nRECRECAT := 0
									If &(vVETCHIS[nVE,2]) = xFILIAL(vVETCHIS[nVE,1]) .And. &(vVETCHIS[nVE,3]) = cCOMPTRO
										nRECRECAT := Recno()

										While !Eof() .And. &(vVETCHIS[nVE,2]) = xFILIAL(vVETCHIS[nVE,1]) .And.;
										&(vVETCHIS[nVE,3]) = cCOMPTRO
											If &(vVETCHIS[nVE,4]) > dDTMPTRO
												nRECRECAT := Recno()
												Exit
											ElseIf &(vVETCHIS[nVE,4]) = dDTMPTRO
												If !lENTOEST
													If &(vVETCHIS[nVE,5]) < cHOMPTRO
														nRECRECAT := Recno()
														Exit
													Endif
												ElseIf &(vVETCHIS[nVE,5]) > cHOMPTRO
													nRECRECAT := Recno()
													Exit
												Endif
											Endif
											dbSkip()
										End

										If nRECRECAT > 0
											dbSelectArea(vVETCHIS[nVE,1])
											Dbgoto(nRECRECAT)
											nAUXACUM := &(vVETCHIS[nVE,6])
											nRECRECAT2 := 0
											dbSelectArea(cTrbE)
											While !Eof()
												NGGRAVAHIS(cCOMPTRO,&(vVETCHIS[nVE,10]),&(vVETCHIS[nVE,11]),;
												&(vVETCHIS[nVE,12]),nAUXACUM+(cTrbE)->DIFACUM,;
												&(vVETCHIS[nVE,13]),&(vVETCHIS[nVE,14]),nVE,"C")

												nAUXACUM := &(vVETCHIS[nVE,6])

												If Empty(nRECRECAT2)
													nRECRECAT2 := Recno()
												Endif

												dbSelectArea(cTrbE)
												dbSkip()
											End

											// Recalcula os demais registros
											dbSelectArea(vVETCHIS[nVE,1])
											dbSkip()

											While !Eof() .And. &(vVETCHIS[nVE,2]) = Xfilial(vVETCHIS[nVE,1]);
											.And. &(vVETCHIS[nVE,3]) = cCOMPTRO
												RecLock(vVETCHIS[nVE,1],.F.)
												&(vVETCHIS[nVE,6]) += nTOTDES
												MsUnlock(vVETCHIS[nVE,1])
												dbSkip()
											End

											// recalcula a variacao dia
											Dbgoto(nRECRECAT2)
											While !Eof() .And. &(vVETCHIS[nVE,2]) = Xfilial(vVETCHIS[nVE,1]) .And.;
											&(vVETCHIS[nVE,3]) = cCOMPTRO

												nREGSTPAT := Recno()
												nVARDIN := NGVARIADT(cCOMPTRO,&(vVETCHIS[nVE,4]),1,&(vVETCHIS[nVE,6]),.T.,.F.)
												Dbgoto(nREGSTPAT)
												RecLock(vVETCHIS[nVE,1],.F.)
												&(vVETCHIS[nVE,7]) := nVARDIN
												MsUnlock(vVETCHIS[nVE,1])
												dbSkip()
											End

											// atualiza o contador
											dbSelectArea(vVETCHIS[nVE,1])
											Dbgoto(nREGSTPAT)
											dbSelectArea(vVETCBEM[nVE,1])
											dbSetOrder(01)
											If dbSeek(xFILIAL(vVETCBEM[nVE,1])+cCOMPTRO)
												RecLock(vVETCBEM[nVE,1],.F.)
												&(vVETCBEM[nVE,2]) := &(vVETCHIS[nVE,4])
												&(vVETCBEM[nVE,3]) := &(vVETCHIS[nVE,8])
												&(vVETCBEM[nVE,4]) := &(vVETCHIS[nVE,7])
												&(vVETCBEM[nVE,5]) := &(vVETCHIS[nVE,6])
												MsUnlock(vVETCBEM[nVE,1])
											Endif
										Endif
									Endif
								Endif
								// deleta arquivos temporarios
								oTmpTbl:Delete()
							Endif
						Endif
					Endif
				Endif
			Endif
		Endif
	Next nVE
	RestArea(aAreaco)
Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGAUTONOMIA³ Autor ³Evaldo Cevinscki Jr.   ³ Data ³04/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa para calcular a autonomia do veiculo.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMNT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametro³cBem  = Bem para verificar contador;                        ³±±
±±³          ³dData = Data do Contador;                                   ³±±
±±³          ³cHora = Hora Contador;                                      ³±±
±±³          ³nPosCont = Posicao do contador                              ³±±
±±³          ³lGetVar = .T. retorna .T. ou .F.                            ³±±
±±³          ³          .F. retorna array                                 ³±±
±±³          ³cCombus = Codigo do Combustivel                             ³±±
±±³          ³nTIPOC  = Tipo do contador ( 1/2 )                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGAUTONOMIA(cBem,dData,cHora,nPosCont,lGetVar,cCombus,nTIPC,cFiliST9, lPerg)

	Local nKmA       := 0
	Local nKmB       := 0
	Local aVETRE     := {}
	Local cMensag    := " "
	Local lReturn    := .T.
	Local aArea      := GetArea()
	Local lMsg       := .F.
	Local lMsgAuton  := .F.
	Local cComb      := IIf(cCombus == Nil,"",cCombus)
	Local nPercAuto  := IIF(Empty(GetNewPar("MV_NGPRAUT"," ")),0,GetNewPar("MV_NGPRAUT"," "))
	Local cAutonomia := GetNewPar("MV_NGAUTON"," ")
	Local cMsgAuto   := ''
	Local lBloqAut   := AllTrim(GetNewPar("MV_NGBLQAU","N")) == "1"
	Local nTIPOCO    := IIf(nTIPC = NIL,1,nTIPC)
	Local lCalc      := .F. //Indica se devera ser feito calculo
	Local cPlaca     := ST9->T9_PLACA
	Local cChaveTT8  := ""
	Local nOrder
	Local lUPDMNTC5  := NGCADICBASE("TT8_TIPO", "A", "TT8",.F.)
	Local cForMd1    := "1"
	Local cForMd2    := "1"
	Local cIncr      := ""

	Default lPerg    := .T.
	Default cFiliST9 := xFilial("ST9")

	/*1- Nao consite autonomia
	2- Consistir sempre independente da rotina
	3- Consistir somente nas rotinas de abastecimento*/
	If (cAutonomia == '1') .Or. (cAutonomia == '3' .And. FunName()!='MNTA635' .And. FunName()!='MNTA655' .And.;
			FunName()!='MNTA700' .And. FunName()!='MNTA656')
		Return IIf(lGetVar,.T.,{.T.,' '})
	Endif

	cData  := SubStr(DTOS(dData),7,2)+"/"+SubStr(DTOS(dData),5,2)+"/"+SubStr(DTOS(dData),3,2)
	aVETRE := {.T.,cMensag}
	cBem   := cBem+(Space(Len(ST9->T9_CODBEM) - Len(cBem)))
	dbSelectArea("SIX")
	dbSetOrder(1)
	If dbSeek("ST9G")
		dbSelectArea("ST9")
		dbSetOrder(1)
		If dbSeek(cFiliST9+cBem)

			While !EoF() .And. cFiliST9 == ST9->T9_FILIAL .And. cBem == ST9->T9_CODBEM
				If ST9->T9_SITBEM == "A"
					If FieldPos('T9_MEDIA') > 0 .And. FieldPos('T9_CAPMAX') > 0
						//Caso tenha transferência localiza a filial do último registro de contador e atualiza o cFiliST9
						dbSelectArea("TQ2")
						dbSetOrder(1)
						If dbSeek(xFilial("TQ2") + cBem) //DtoS(dData) + cHora, .T.)
							cFiliST9 := NGTRANSF(cBem,dData,cHora)
						EndIf

						dbSelectArea("ST6")
						dbSetOrder(1)
						If dbSeek(xFilial("ST6")+ST9->T9_CODFAMI)
							cForMd1 := IIf(!Empty(ST6->T6_MEDIA1),ST6->T6_MEDIA1,cForMd1)
							cForMd2 := IIf(!Empty(ST6->T6_MEDIA2),ST6->T6_MEDIA2,cForMd2)
						EndIf

						vRetApBe := NGACUMEHIS(cBem,dData,cHora,nTIPOCO,"A",cFiliST9,IIf(nTIPOCO = 1,'STP->TP_TIPOLAN = "A" .Or. STP->TP_TIPOLAN = "I"',;
											'TPP->TPP_TIPOLA = "A" .Or. TPP->TPP_TIPOLA = "I"'),.T.,cPlaca)
						nPrimCon := vRetApBe[1] // contador
						nAcumAnB := vRetApBe[2] // acumulado
						nTipLAnB := vRetApBe[7] // lancamento

						vRetApBe := NGACUMEHIS(cBem,dData,cHora,nTIPOCO,"E",cFiliST9,,.F.,cPlaca)
						nAcumAtu := vRetApBe[2]+(nPosCont-vRetApBe[1])
						nKmA     := nAcumAtu-nAcumAnB

						If NGSX2EXIST("TT8")

							lTPCONT   := .F.
							lTPCONT   := NGCADICBASE("TT8_TPCONT","A","TT8",.F.)

							dbSelectArea("TT8")
							dbSetOrder(1)
							If dbSeek(ST9->T9_FILIAL+ST9->T9_CODBEM+cComb)

								If TT8->TT8_MEDIA > 0 .Or. TT8->TT8_CAPMAX > 0
									nKmB := TT8->TT8_MEDIA * TT8->TT8_CAPMAX
									lCalc := .T.
								EndIf

								While !Eof() .And. TT8->TT8_FILIAL == ST9->T9_FILIAL .And. TT8->TT8_CODBEM == ST9->T9_CODBEM
									If lTPCONT .And. If(!Empty(cComb),AllTrim(TT8->TT8_CODCOM) == cComb,.F.)   .And.;
									!Empty(TT8->TT8_TPCONT)  .And. TT8->TT8_TPCONT == AllTrim(Str(nTIPOCO)) .And.;
									(TT8->TT8_MEDIA > 0       .Or. TT8->TT8_CAPMAX > 0)
										If nTIPOCO == 1
											nKmB  := IIf(cForMd1 == "1",TT8->TT8_MEDIA * TT8->TT8_CAPMAX,TT8->TT8_CAPMAX / TT8->TT8_MEDIA)
											lCalc := .T.
										Else
											nKmB  := IIf(cForMd2 == "1",TT8->TT8_MEDIA * TT8->TT8_CAPMAX,TT8->TT8_CAPMAX / TT8->TT8_MEDIA)
											lCalc := .T.
										EndIf
									EndIf
									TT8->(dbSkip())
								End

							Else

								If (ST9->T9_MEDIA > 0 .Or. ST9->T9_CAPMAX > 0) .And. nTIPOCO == 1
									nKmB := ST9->T9_MEDIA * ST9->T9_CAPMAX
									lCalc := .T.
								EndIf

							EndIf
						Else

							If (ST9->T9_MEDIA > 0 .Or. ST9->T9_CAPMAX > 0) .And. nTIPOCO == 1
								nKmB := ST9->T9_MEDIA * ST9->T9_CAPMAX
								lCalc := .T.
							EndIf

						EndIf

						If lCalc

							If nKmA >= (nKmB-(nKmB*(nPercAuto/100))) .And. nKmA <= (nKmB+(nKmB*(nPercAuto/100))) .And. nPercAuto != 0
								lMsgAuton := .T.
							Endif

							If nKmA > nKmB  .And. nPrimCon > 0

								If nTipLAnB = "I" .And. lGetVar .And. FunName() $ "MNTA655/MNTA700/MNTA875"
									lMsg := .T.
									If !MsgYesNo(STR0097+AllTrim(Str(nTIPOCO))+CRLF+STR0122,STR0067)//"Essa posição do contador superou a autonomia, porém é o primeiro abastecimento.Confirma?"//
										lRETURN := .F.
									EndIf
								EndIf

								If !lMsg

									If (nTIPOCO == 1 .And. cForMd1 == "1") .Or. (nTIPOCO == 2 .And. cForMd2 == "1")
										cIncr := STR0098 //"Km Percorrido:   "
									Else
										cIncr := STR0149 //"Horas..........: "
									EndIf

									If lMsgAuton
										cMensag:= STR0097+AllTrim(Str(nTIPOCO))+CRLF+STR0093+CRLF+; //"Essa posição do contador superou a autonomia do veículo."
												STR0129+"("+AllTrim(Str(nPercAuto))+"%)."+CRLF+; //"Entretanto está dentro do percentual tolerável "
												IIF(lPerg, STR0130 + Chr(10), "") + Chr(10)+; //"Deseja confirmar?"
												STR0094+AllTrim((cBem))+Chr(10)+; //"Veículo.........: "
												STR0095+(cData)+CRLF+; //"Data..............: "
												STR0096+(cHora)+CRLF+; //"Hora..............: "
												STR0097+AllTrim(Str(nPosCont))+Chr(10)+Chr(10)+; //"Contador.......: "
												AllTrim(cIncr)+' '+AllTrim(Str(nKmA))+CRLF+;
												STR0099+' '+AllTrim(Str(nKmB))+CRLF+; //"Autonomia......:"
												STR0131+AllTrim(Str((nKmB+(nKmB*(nPercAuto/100)))))+CRLF //"Aut. Permitida : "
									Else

										If !lBloqAut
											cMsgAuto := STR0130+Chr(10)+Chr(10) //"Deseja confirmar?"
										Endif

										cMensag := STR0097+AllTrim(Str(nTIPOCO))+CRLF+STR0093+CRLF+; //"Essa posição do contador superou a autonomia do veículo."
												IIF(lPerg, cMsgAuto, "")+;
												STR0094+AllTrim((cBem))+Chr(10)+; //"Veículo.........: "
												STR0095+(cData)+CRLF+; //"Data..............: "
												STR0096+(cHora)+CRLF+; //"Hora..............: "
												STR0097+AllTrim(Str(nPosCont))+Chr(10)+Chr(10)+; //"Contador.......: "
												AllTrim(cIncr)+' '+AllTrim(Str(nKmA))+CRLF+;
												STR0099+' '+AllTrim(Str(nKmB)) //"Autonomia......:"
									Endif

									aVETRE := {.F.,cMensag}
								EndIf
							EndIf
						EndIf
					EndIf
					Exit
				EndIf

				dbSelectArea("ST9")
				dbSkip()
			End
		EndIf

		If lGETVAR
			If !aVETRE[1]
				lLimiteAut := .F.
				If (!lBloqAut .And. !lMsgAuton) .Or. lMsgAuton
					If !MsgYesNo(aVETRE[2],STR0067)//###"ATENCAO"
						lRETURN := .F.
					Endif
				Else
					MsgInfo(aVETRE[2],STR0067)//###"ATENCAO"
					lRETURN := .F.
				Endif
			Endif
			RestArea(aArea)
			Return lRETURN
		Endif
	EndIf
	RestArea(aArea)

Return IIf(lGetVar,lReturn,aVETRE)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NGRETSTP  ³ Autor ³ Evaldo Cevinscki Jr. ³ Data ³05/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna posicao anterior,posterior do contador              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaSGF, MNTA635, MNTA655                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametro³cFilFro = Filial do Bem;                                    ³±±
±±³          ³cFrota  = Bem para verificar contador;                      ³±±
±±³          ³dData   = Data do Contador;                                 ³±±
±±³          ³cHora   = Hora Contador;                                    ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGRETSTP(cFilFro,cFrota,dData,cHora)
	Local nKmAnt := 0, nKmPos := 0
	Local lKmPos := .T.,cTipLanAnt := " " ,cTipLanPos := ""
	LOcal nKmAtuAcu := 0, nKmAntAcu :=0, nKmPosAcu := 0
	Local lTemAbast := .F.
	Local dDataLeitu := CTOD("  /  /  "),cHoraLeitu := " "

	cAliasQry := "KMTQN"

	cQuery := " SELECT TP_FILIAL,TP_CODBEM,TP_TIPOLAN,TP_DTLEITU,TP_HORA,TP_POSCONT,TP_ACUMCON "
	cQuery += " FROM " + RetSQLName("STP")
	cQuery += " WHERE TP_CODBEM = '"+cFROTA+"' "
	If FunName() $ "MNTA655,MNTA656,MNTA700"
		cQuery += " AND (TP_TIPOLAN='A' OR TP_TIPOLAN='I' OR TP_TIPOLAN='Q') AND D_E_L_E_T_<>'*' "
		cQuery += " AND TP_FILIAL = '"+cFilFro+"' "
	Else
		cQuery += " AND (TP_TIPOLAN='A') AND D_E_L_E_T_<>'*' "
	EndIf
	cQuery += " ORDER BY TP_CODBEM,TP_DTLEITU,TP_HORA "

	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

	While !EOF()
		If (cAliasQry)->TP_DTLEITU < dData
			nKmAnt     := (cAliasQry)->TP_POSCONT
			nKmAntAcu  := (cAliasQry)->TP_ACUMCON
			cTipLanAnt := (cAliasQry)->TP_TIPOLAN
			dDataLeitu := STOD((cAliasQry)->TP_DTLEITU)
			cHoraLeitu := (cAliasQry)->TP_HORA
		ElseIF (cAliasQry)->TP_DTLEITU > dData .And. lKmPos
			nKmPos := (cAliasQry)->TP_POSCONT
			nKmPosAcu := (cAliasQry)->TP_ACUMCON
			lKmPos := .F.
			cTipLanPos := (cAliasQry)->TP_TIPOLAN
			dDataLeitu := STOD((cAliasQry)->TP_DTLEITU)
			cHoraLeitu := (cAliasQry)->TP_HORA
		ElseIf (cAliasQry)->TP_DTLEITU == dData .And. (cAliasQry)->TP_HORA > cHora
			nKmPos := (cAliasQry)->TP_POSCONT
			nKmPosAcu := (cAliasQry)->TP_ACUMCON
			lKmPos := .F.
			cTipLanPos := (cAliasQry)->TP_TIPOLAN
			dDataLeitu := STOD((cAliasQry)->TP_DTLEITU)
			cHoraLeitu := (cAliasQry)->TP_HORA
		EndIf
		If (cAliasQry)->TP_DTLEITU == dData .And. (cAliasQry)->TP_HORA < cHora
			nKmAnt := (cAliasQry)->TP_POSCONT
			nKmAntAcu := (cAliasQry)->TP_ACUMCON
			cTipLanAnt := (cAliasQry)->TP_TIPOLAN
			dDataLeitu := STOD((cAliasQry)->TP_DTLEITU)
			cHoraLeitu := (cAliasQry)->TP_HORA
		EndIf
		If (cAliasQry)->TP_DTLEITU == dData .And. (cAliasQry)->TP_HORA == cHora
			nKmAtuAcu := (cAliasQry)->TP_ACUMCON
			nKmAnt := (cAliasQry)->TP_POSCONT
			cTipLanAnt := (cAliasQry)->TP_TIPOLAN
			dDataLeitu := STOD((cAliasQry)->TP_DTLEITU)
			cHoraLeitu := (cAliasQry)->TP_HORA
		EndIf
		If (cAliasQry)->TP_TIPOLAN = "A" .And. !lTemAbast .And. ((cAliasQry)->TP_DTLEITU + (cAliasQry)->TP_HORA) <= dData + cHora
			lTemAbast := .T.
		EndIf
		dbSelectArea(cALIASQRY)
		dbSkip()
	End
	aKms := {nKmAnt,nKmPos,cTipLanPos,nKmAtuAcu,nKmAntAcu,nKmPosAcu,cTipLanAnt,lTemAbast,dDataLeitu,cHoraLeitu}
	(cALIASQRY)->( dbCloseArea() )
Return aKms
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGHISTRETR³ Autor ³In cio Luiz Kolling    ³ Data ³13/08/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consiste se o lancamento do historico/contador ‚ retroativo ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cVBemPe   - C¢digo do bem                    - Obrigatorio  ³±±
±±³          ³dDtaLan   - Data do lancamento               - Obrigotorio  ³±±
±±³          ³cHorLan   - Hora do lancamento               - Obrigotorio  ³±±
±±³          ³nTipoCP   - Tipo do contador ( 1/2 )         - Nao Obrigot. ³±±
±±³          ³cFilPes   - Codigo da filial                 - Nao Obrigat. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³.T.,.F.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Esta funcao SOMENTE devera ser chamada depois que a funcao  ³±±
±±³          ³NGCHKHISTO retornar verdadeiro (.T.)                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGHISTRETR(cVBemPe,dDtaLan,cHorLan,nTipoCP,cFilPes)
	Local aAreaAn := GetArea()
	Local nConTip := If(nTipoCP = Nil,1,nTipoCP),lRetLan := .F.
	Local vAliasP := If(nConTip = 1,{'STP','stp->tp_filial','stp->tp_codbem',;
	'stp->tp_dtleitu','stp->tp_hora'},;
	{'TPP','tpp->tpp_filial','tpp->tpp_codbem',;
	'tpp->tpp_dtleit','tpp->tpp_hora'})
	Local cFilBus := NGTROCAFILI(vAliasP[1],cFilPes)

	dbSelectArea(vAliasP[1])
	dbSetOrder(05)
	dbSeek(cFilBus+cVBemPe+Dtos(Date())+'24:00',.T.)
	If Eof()
		dbSkip(-1)
	Else
		If &(vAliasP[2]) <> cFilBus .Or. (&(vAliasP[2]) = cFilBus .And. &(vAliasP[3]) <> cVBemPe)
			dbSkip(-1)
		Endif
	Endif

	If !Bof() .And. &(vAliasP[2]) = cFilBus .And. &(vAliasP[3]) = cVBemPe
		If dDtaLan < &(vAliasP[4])
			lRetLan := .T.
		ElseIf dDtaLan = &(vAliasP[4])
			If cHorLan < &(vAliasP[5])
				lRetLan := .T.
			Endif
		Endif
	Endif
	RestArea(aAreaAn)
Return lRetLan
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NGREFMOVR ³ Autor ³Incaio Luiz Kolling    ³ Data ³14/08/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Processa movimentacoes retroativas dos componentes          ³±±
±±³          ³Somente para modulos folhas                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³cBemPai - Codigo do Bem Pai da Estrutura      - Obrigatorio ³±±
±±³Parametros³vComEnt - Vetor componente que entraram       - Obrigatorio ³±±
±±³          ³vComSai - Vetor componente que sairam         - Obrigatorio ³±±
±±³          ³dDtMov  - Data da Movimentacao                - Obrigatorio ³±±
±±³          ³cHrMov  - Hora da Movimentacao                - Obrigatorio ³±±
±±³          ³cVFilB  - Codigo da Filial de Acesso          - Nao Obrigat.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGREFMOVR(cBemPai,vComEnt,vComSai,dDtMov,cHrMov,nPoscont,cVFilB)
	Local lIntPneu := .F.,aAreaMo := GetArea()
	Local dAteData,cAteHora,x := 0,dMaxDtSai,cMaxHoSai,lTemProx := .F.
	Local lPrimAce,nRecStpC,nRegUlSTP

	Local cFilSTP  := NGTROCAFILI("STP",cVFilB)
	Local cFilSTZ  := NGTROCAFILI("STZ",cVFilB)
	Local cFilTQV  := NGTROCAFILI("TQV",cVFilB)
	Local cFilTQZ  := NGTROCAFILI("TQZ",cVFilB)
	Local nDifRet  := 0

	Local nSizeFil	:= If(FindFunction("FWSizeFilial"),FwSizeFilial(),Len(SM0->M0_CODFIL))

	Local oTmpTbl1
	Local oTmpTbl2
	Local oTmpTbl3

	Local cTRBLAN  := GetNextAlias()
	Local cTRBLAN2 := GetNextAlias()
	Local cTRBLAN3 := GetNextAlias()

	Private cFilST9 := NGTROCAFILI("ST9",cVFilB)
	Private cFilTQS := NGTROCAFILI("TQS",cVFilB)

	lRet := SuperGetMv("MV_NGPNEUS",.F.,"N") == "S"
	If lRet
		lIntPneu := .T.
	Endif

	//+----------------------------------------------------------+
	//| Armazena os lancamentos posteriores do bem pai           |
	//+----------------------------------------------------------+

	aDBFAUX := {}
		aAdd(aDBFAUX,{"FILLANC","C", nSizeFil,0})
		aAdd(aDBFAUX,{"BEMLANC","C", 16,0})
		aAdd(aDBFAUX,{"DTALANC","D", 08,0})
		aAdd(aDBFAUX,{"HORLANC","C", 05,0})
		aAdd(aDBFAUX,{"CONLANC","N", 09,0})
		aAdd(aDBFAUX,{"ACULANC","N", 12,0})

	vINDLANT := {"FILLANC","BEMLANC","DTALANC","HORLANC"}
	oTmpTbl1 := FWTemporaryTable():New( cTRBLAN, aDBFAUX )
	oTmpTbl1:AddIndex( "Ind01" , vINDLANT )
	oTmpTbl1:Create()

	aDBFAUX2 := {}
		aAdd(aDBFAUX2,{"FILLANC2","C", nSizeFil,0})
		aAdd(aDBFAUX2,{"BEMLANC2","C", 16,0})
		aAdd(aDBFAUX2,{"DTALANC2","D", 08,0})
		aAdd(aDBFAUX2,{"HORLANC2","C", 05,0})
		aAdd(aDBFAUX2,{"CONLANC2","N", 09,0})
		aAdd(aDBFAUX2,{"ACULANC2","N", 12,0})

	vINDLANT2 := {"FILLANC2","BEMLANC2","DTALANC2","HORLANC2"}
	oTmpTbl2 := FWTemporaryTable():New( cTRBLAN2, aDBFAUX2 )
	oTmpTbl2:AddIndex( "Ind01" , vINDLANT2 )
	oTmpTbl2:Create()

	aDBFAUX3 := {}
		aAdd(aDBFAUX3,{"FILLANC3","C", nSizeFil,0})
		aAdd(aDBFAUX3,{"BEMLANC3","C", 16,0})
		aAdd(aDBFAUX3,{"DTALANC3","D", 08,0})
		aAdd(aDBFAUX3,{"HORLANC3","C", 05,0})
		aAdd(aDBFAUX3,{"CONLANC3","N", 09,0})
		aAdd(aDBFAUX3,{"ACULANC3","N", 12,0})

	vINDLANT3 := {"FILLANC3","BEMLANC3","DTALANC3","HORLANC3"}
	oTmpTbl3 := FWTemporaryTable():New( cTRBLAN3, aDBFAUX3 )
	oTmpTbl3:AddIndex( "Ind01" , vINDLANT3 )
	oTmpTbl3:Create()

	dbSelectArea("STP")
	dbSetOrder(5)
	If dbSeek(cFilSTP+cBemPai+Dtos(dDtMov)+cHrMov)

		For x := 1 To Len(vComSai)
			lTemProx := .F.
			If !Empty(vComSai[x])
				dbSelectArea("STP")
				dbSetOrder(5)
				dbSeek(cFilSTP+vComSai[x]+Dtos(dDtMov)+cHrMov,.T.)
				If !Eof() .And. STP->TP_FILIAL = cFilSTP .And. STP->TP_CODBEM = vComSai[x]
					dAteData  := Ctod('  /  /  ')
					cAteHora  := Space(5)
					dMaxDtSai := dAteData
					cMaxHoSai := cAteHora

					dbSelectArea("STZ")
					dbSetOrder(6)
					If dbSeek(cFilSTZ+cBemPai+vComSai[x]+Dtos(dDtMov)+cHrMov)
						dbSetOrder(2)
						If dbSeek(cFilSTZ+vComSai[x]+Dtos(STZ->TZ_DATAMOV)+"S"+STZ->TZ_HORAENT)
							dMaxDtSai := stz->tz_datasai
							cMaxHoSai := stz->tz_horasai
							dbSkip()
							While !Eof() .And. stz->tz_filial = cFilSTZ .And. stz->tz_codbem = vComSai[x]
								lTemProx := .T.
								If Empty(dAteData)
									dAteData := STZ->TZ_DATAMOV
									cAteHora := STZ->TZ_HORAENT
								Endif
								If stz->tz_datasai >= dMaxDtSai
									dMaxDtSai := stz->tz_datasai
									cMaxHoSai := stz->tz_horasai
								Endif
								dbskip()
							End
						Endif
					Endif

					dbSelectArea("STP")
					Store 0 To nAcumAn,nDifRet,nAcumI,nAcumf,nRegUlSTP
					nRecnoA := Recno()

					dbSelectArea(cTRBLAN)
					RecLock(cTRBLAN,.T.)
					(cTRBLAN)->FILLANC := STP->TP_FILIAL
					(cTRBLAN)->BEMLANC := STP->TP_CODBEM
					(cTRBLAN)->DTALANC := STP->TP_DTLEITU
					(cTRBLAN)->HORLANC := STP->TP_HORA
					(cTRBLAN)->CONLANC := STP->TP_POSCONT
					(cTRBLAN)->ACULANC := STP->TP_ACUMCON
					(cTRBLAN)->(MsUnLock())
					nAcumI := (cTRBLAN)->ACULANC

					dbSelectArea("STP")
					dbskip()

					While !Eof() .and. STP->TP_FILIAL = cFilSTP .and. STP->TP_CODBEM = vComSai[x]
						If Empty(dAteData)
							If lIntPneu
								Dbselectarea("TQV")
								Dbsetorder(1)
								If dbseek(cFilTQV+STP->TP_CODBEM+DtoS(STP->TP_DTLEITU)+STP->TP_HORA)
									RecLock("TQV",.F.)
									dbdelete()
									TQV->(MsUnLock())
								Endif

								Dbselectarea("TQZ")
								Dbsetorder(1)
								If dbseek(cFilTQZ+STP->TP_CODBEM+DtoS(STP->TP_DTLEITU)+STP->TP_HORA)
									RecLock("TQZ",.F.)
									dbdelete()
									TQZ->(MsUnLock())
								Endif
							Endif

							dbSelectArea(cTRBLAN)
							RecLock(cTRBLAN,.T.)
							(cTRBLAN)->FILLANC := STP->TP_FILIAL
							(cTRBLAN)->BEMLANC := STP->TP_CODBEM
							(cTRBLAN)->DTALANC := STP->TP_DTLEITU
							(cTRBLAN)->HORLANC := STP->TP_HORA
							(cTRBLAN)->CONLANC := STP->TP_POSCONT
							(cTRBLAN)->ACULANC := STP->TP_ACUMCON
							(cTRBLAN)->(MsUnLock())

							nAcumf := (cTRBLAN)->ACULANC

							dbSelectArea("STP")
							//--------------------------------
							// Decrementa Km da Banda do pneu
							//--------------------------------
							NGKMTQS(STP->TP_CODBEM,STP->TP_DTLEITU,STP->TP_HORA,.T.)
							RecLock("STP",.F.)
							DbDelete()
							STP->(MsUnLock())

						Else
							lGrava := .F.
							If stp->tp_dtleitu = dAteData .And. stp->tp_hora = cAteHora
								If !lTemProx
									Exit
								Endif
							Endif

							If stp->tp_dtleitu <= dAteData
								If stp->tp_dtleitu < dAteData
									lGrava := .T.
								Else
									If stp->tp_hora < cAteHora
										lGrava := .T.
									Endif
								EndIf

								If lGrava
									If lIntPneu
										Dbselectarea("TQV")
										Dbsetorder(1)
										If dbseek(cFilTQV+STP->TP_CODBEM+DtoS(STP->TP_DTLEITU)+STP->TP_HORA)
											RecLock("TQV",.F.)
											dbdelete()
											TQV->(MsUnLock())
										Endif

										Dbselectarea("TQZ")
										Dbsetorder(1)
										If dbseek(cFilTQZ+STP->TP_CODBEM+DtoS(STP->TP_DTLEITU)+STP->TP_HORA)
											RecLock("TQZ",.F.)
											dbdelete()
											TQZ->(MsUnLock())
										Endif
									Endif

									dbSelectArea(cTRBLAN)
									RecLock(cTRBLAN,.T.)
									(cTRBLAN)->FILLANC := STP->TP_FILIAL
									(cTRBLAN)->BEMLANC := STP->TP_CODBEM
									(cTRBLAN)->DTALANC := STP->TP_DTLEITU
									(cTRBLAN)->HORLANC := STP->TP_HORA
									(cTRBLAN)->CONLANC := STP->TP_POSCONT
									(cTRBLAN)->ACULANC := STP->TP_ACUMCON
									(cTRBLAN)->(MsUnLock())

									nAcumf := (cTRBLAN)->ACULANC

									dbSelectArea("STP")
									//--------------------------------
									// Decrementa Km da Banda do pneu
									//--------------------------------
									NGKMTQS(STP->TP_CODBEM,STP->TP_DTLEITU,STP->TP_HORA,.T.)
									RecLock("STP",.F.)
									DbDelete()
									STP->(MsUnLock())
								Else
									nRegUlSTP := Recno()
								Endif
							Else

								If !lTemProx
									Exit
								Endif

								lGrava2 := .F.
								If !Empty(dMaxDtSai)
									If stp->tp_dtleitu >= dMaxDtSai
										If stp->tp_dtleitu > dMaxDtSai
											lGrava2 := .T.
										Else
											If stp->tp_hora > cMaxHoSai
												lGrava2 := .T.
											Endif
										EndIf
									EndIf

									If lGrava2
										dbSelectArea(cTRBLAN2)
										RecLock(cTRBLAN2,.T.)
										(cTRBLAN2)->FILLANC2 := STP->TP_FILIAL
										(cTRBLAN2)->BEMLANC2 := STP->TP_CODBEM
										(cTRBLAN2)->DTALANC2 := STP->TP_DTLEITU
										(cTRBLAN2)->HORLANC2 := STP->TP_HORA
										(cTRBLAN2)->CONLANC2 := STP->TP_POSCONT
										(cTRBLAN2)->ACULANC2 := STP->TP_ACUMCON
										(cTRBLAN2)->(MsUnLock())
									Endif
								Endif
							Endif
						Endif
						dbSelectArea("STP")
						dbskip()
					End

					nDifRet := nAcumf - nAcumI

					If nDifRet > 0
						dbSelectArea("STP")

						If nRegUlSTP <> 0
							Dbgoto(nRegUlSTP)
						Endif

						While !Eof() .and. STP->TP_FILIAL = cFilSTP .and. STP->TP_CODBEM = vComSai[x]
							nRecnoA := Recno()

							//--------------------------------
							// Decrementa Km da Banda do pneu
							//--------------------------------
							NGKMTQS(STP->TP_CODBEM,STP->TP_DTLEITU,STP->TP_HORA,.T.)

							RecLock("STP",.F.)
							stp->tp_acumcon -= nDifRet
							STP->(MsUnLock())

							//--------------------------------
							// Decrementa Km da Banda do pneu
							//--------------------------------
							NGKMTQS(STP->TP_CODBEM,STP->TP_DTLEITU,STP->TP_HORA)

							dbskip()
						End

						// Retira a diferenca para o segundo processo

						dbSelectArea(cTRBLAN2)
						If dbSeek(cFilSTP+vComSai[x])
							While !Eof() .And. (cTRBLAN2)->BEMLANC2 = vComSai[x]
								RecLock(cTRBLAN2,.F.)
								(cTRBLAN2)->ACULANC2 -= nDifRet
								(cTRBLAN2)->(MsUnLock())
								dbSkip()
							End
						Endif

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Atualiza o contador do Bem³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If !Empty(nRecnoA)
							Dbselectarea("STP")
							dbgoto(nRecnoA)
							NGREFMST9()
						Endif
					Endif

					// Segundo processo
					If lTemProx
						lPrimAce := .T.
						Store 0 To nRecStpC
						dbSelectArea(cTRBLAN2)
						Dbgotop()
						While !Eof()
							dbSelectArea("STP")
							dbSetOrder(5)
							If dbSeek((cTRBLAN2)->FILLANC2+(cTRBLAN2)->BEMLANC2+Dtos((cTRBLAN2)->DTALANC2)+(cTRBLAN2)->HORLANC2)
								If lPrimAce
									nRecStpA := Recno()
									dbSkip(-1)
									If !Bof() .and. STP->TP_FILIAL = (cTRBLAN2)->FILLANC2 .and. STP->TP_CODBEM = (cTRBLAN2)->BEMLANC2
										nRecStpC := Recno()
										dbSelectArea(cTRBLAN3)
										RecLock(cTRBLAN3,.T.)
										(cTRBLAN3)->FILLANC3 := STP->TP_FILIAL
										(cTRBLAN3)->BEMLANC3 := STP->TP_CODBEM
										(cTRBLAN3)->DTALANC3 := STP->TP_DTLEITU
										(cTRBLAN3)->HORLANC3 := STP->TP_HORA
										(cTRBLAN3)->CONLANC3 := STP->TP_POSCONT
										(cTRBLAN3)->ACULANC3 := STP->TP_ACUMCON
										(cTRBLAN3)->(MsUnLock())
									Endif
									lPrimAce := .F.
									dbSelectArea("STP")
									Dbgoto(nRecStpA)
								Endif

								dbSelectArea("STP")
								//--------------------------------
								// Decrementa Km da Banda do pneu
								//--------------------------------
								NGKMTQS(STP->TP_CODBEM,STP->TP_DTLEITU,STP->TP_HORA,.T.)

								RecLock("STP",.F.)
								DbDelete()
								STP->(MsUnLock())
							Endif
							dbSelectArea(cTRBLAN2)
							dbSkip()
						End

						dbSelectArea(cTRBLAN3)
						Dbgotop()
						While !Eof()
							dbSelectArea(cTRBLAN2)
							RecLock(cTRBLAN2,.T.)
							(cTRBLAN2)->FILLANC2 := (cTRBLAN3)->FILLANC3
							(cTRBLAN2)->BEMLANC2 := (cTRBLAN3)->BEMLANC3
							(cTRBLAN2)->DTALANC2 := (cTRBLAN3)->DTALANC3
							(cTRBLAN2)->HORLANC2 := (cTRBLAN3)->HORLANC3
							(cTRBLAN2)->CONLANC2 := (cTRBLAN3)->CONLANC3
							(cTRBLAN2)->ACULANC2 := (cTRBLAN3)->ACULANC3
							(cTRBLAN2)->(MsUnLock())
							dbSelectArea(cTRBLAN3)
							dbSkip()
						End

						If nRecStpC > 0
							dbSelectArea("STP")
							Dbgoto(nRecStpC)
							NGREFMST9()
						Endif
					Endif
				Endif
			Endif
		Next x

		// Inclui os componentes que entraram
		For x := 1 To Len(vComSai)
			If !Empty(vComSai[x])
				If !Empty(vComEnt[x])

					// acessar o trb e gravar no STP,ST9....
					dbSelectArea(cTRBLAN)
					Dbsetorder(1)
					If dbSeek(cFilSTP+vComSai[x])
						nDifLan   := (cTRBLAN)->ACULANC
						dDtLanGtp := (cTRBLAN)->DTALANC
						cHoLanGtp := (cTRBLAN)->HORLANC
						dbSkip()
						While !Eof() .And. (cTRBLAN)->FILLANC = cFilSTP .And. (cTRBLAN)->BEMLANC = vComSai[x]

							vRetCoSTP := NGACUMEHIS(vComEnt[x],(cTRBLAN)->DTALANC, (cTRBLAN)->HORLANC,1,"A",cFilSTP)
							nAcumLSTP := vRetCoSTP[2]
							nViradSTP := vRetCoSTP[5]

							nDifELan := (cTRBLAN)->ACULANC-nDifLan
							nNovAcum := nAcumLSTP+nDifELan

							// Calcula a variacao dia

							nVARDIAN := NGVARIADT(vComEnt[x],(cTRBLAN)->DTALANC,1,nNovAcum,.F.,.F.,cFilSTP)

							// grava o novo lancamento

							NGGRAVAHIS(vComEnt[x],(cTRBLAN)->CONLANC,nVARDIAN,(cTRBLAN)->DTALANC,nNovAcum,nViradSTP,(cTRBLAN)->HORLANC,1,"C",cFilSTP,cFilST9)

							NGRECALHIS(vComEnt[x],nDifELan,(cTRBLAN)->CONLANC,(cTRBLAN)->DTALANC,1,.F.,.F.,.T.,nNovAcum,cFilSTP,cFilSTP)

							nDifLan   := (cTRBLAN)->ACULANC
							dDtLanGtp := (cTRBLAN)->DTALANC
							cHoLanGtp := (cTRBLAN)->HORLANC

							dbSelectArea(cTRBLAN)
							dbSkip()
						End
					Endif

					dbSelectArea(cTRBLAN2)
					Dbsetorder(1)

					If dbSeek(cFilSTP+vComSai[x])
						nDifLan   := (cTRBLAN2)->ACULANC2
						dDtLanGtp := (cTRBLAN2)->DTALANC2
						cHoLanGtp := (cTRBLAN2)->HORLANC2
						dbSkip()
						While !Eof() .And. (cTRBLAN2)->FILLANC2 = cFilSTP .And. (cTRBLAN2)->BEMLANC2 = vComSai[x]

							vRetCoSTP := NGACUMEHIS(vComEnt[x],(cTRBLAN2)->DTALANC2, (cTRBLAN2)->HORLANC2,1,"A",cFilSTP)

							nAcumLSTP := vRetCoSTP[2]
							nViradSTP := vRetCoSTP[5]

							nDifELan := (cTRBLAN2)->ACULANC2-nDifLan
							nNovAcum := nAcumLSTP+nDifELan

							// Calcula a variacao dia

							nVARDIAN := NGVARIADT(vComEnt[x],(cTRBLAN2)->DTALANC2,1,nNovAcum,.F.,.F.,cFilSTP)

							// grava o novo lancamento

							NGGRAVAHIS(vComEnt[x],(cTRBLAN2)->CONLANC2,nVARDIAN,(cTRBLAN2)->DTALANC2,nNovAcum,nViradSTP,(cTRBLAN2)->HORLANC2,1,"C",cFilSTP,cFilST9)

							NGRECALHIS(vComEnt[x],nDifELan,(cTRBLAN2)->CONLANC2,(cTRBLAN2)->DTALANC2,1,.F.,.F.,.T.,nNovAcum,cFilSTP,cFilSTP)

							nDifLan   := (cTRBLAN2)->ACULANC2
							dDtLanGtp := (cTRBLAN2)->DTALANC2
							cHoLanGtp := (cTRBLAN2)->HORLANC2

							dbSelectArea(cTRBLAN2)
							dbSkip()
						End
					Endif

				Endif
			Endif
		Next x
	Endif

	oTmpTbl1:Delete()
	oTmpTbl2:Delete()
	oTmpTbl3:Delete()

	RestArea(aAreaMo)
Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGCHKCINC ³ Autor ³Evaldo Cevinscki Jr.   ³ Data ³28/08/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Checa se a data e hora de lancamento de contador nao eh     ³±±
±±³          ³menor que a data e hora de inclusao do bem                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cVBEM     - C¢digo do bem                      - Obrigatorio³±±
±±³          ³dVDATA    - Data da leitura                    - Obrigat¢rio³±±
±±³          ³nVPOSCONT - Valor do contador                  - Obrigat¢rio³±±
±±³          ³cHORA     - Hora da leitura                    - Obrigat¢rio³±±
±±³          ³nTIPOC    - Tipo do contador ( 1/2 )           - Obrigat¢rio³±±
±±³          ³lGETVAR   - Indica se a sa¡da de erro na tela  - Obrigatorio³±±
±±³          ³cFilB     - Filial do bem                      - Nao Obrig. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³ SE lGETVAR = .T.                                           ³±±
±±³          ³    .T. /ou .F.                                             ³±±
±±³          ³ SENAO                                                      ³±±
±±³          ³    aVETOR    Onde:                                         ³±±
±±³          ³    SE  aVETOR[1] = .T.                                     ³±±
±±³          ³        Sem problema                                        ³±±
±±³          ³        aVETOR[2] = Conteudo vazio                          ³±±
±±³          ³    SENAO                                                   ³±±
±±³          ³       Problema                                             ³±±
±±³          ³       aVETOR[2] = Mensagem do problema                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGCHKCINC(cVBEM,dVDATA,nVPOSCONT,cHORA,nTIPOC,lGETVAR,cFilB)
	Local aVETOR := {}
	Local lRETHIS := .T.
	Local cMENSA := " "
	Local vARQHI := If(nTIPOC = 1,{'STP','stp->tp_filial','stp->tp_dtleitu',;
	'stp->tp_hora','stp->tp_poscont','stp->tp_codbem'},;
	{'TPP','tpp->tpp_filial','tpp->tpp_dtleit',;
	'tpp->tpp_hora','tpp->tpp_poscon','tpp->tpp_codbem'})
	dbselectArea(vARQHI[1])
	dbsetorder(8)
	If dbseek(cFilB+cVBEM+"I")
		cData := SubStr(DTOS(&(vARQHI[3])),7,2)+"/"+SubStr(DTOS(&(vARQHI[3])),5,2)+"/"+SubStr(DTOS(&(vARQHI[3])),3,2)
		If &(vARQHI[3]) == dVData
			If &(vARQHI[4]) > cHora
				cMENSA := STR0123 + CRLF+; //"Horário de lançamento é inferior ao informado na inclusão do Contador no Bem."
				STR0124 + cData+CRLF+; //"Inclusão: "
				STR0125 + &(vARQHI[4])+CRLF //"Hora......: "
				lRETHIS   := .F.
			EndIf
		ElseIf &(vARQHI[3]) > dVData
			cMENSA := STR0126 + CRLF+; //"Horário e Data de lançamento são inferiores ao informado na inclusão do Contador no Bem."
			STR0124 + cData+CRLF+; //"Inclusão: "
			STR0125 + &(vARQHI[4])+CRLF //"Hora......: "
			lRETHIS := .F.
		EndIf
	EndIf
	aVETOR := {lRETHIS,cMENSA}

Return aVetor
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³NGUltConBom³ Autor ³Vitor Emanuel Batista ³ Data ³09/09/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna a ultima posicao para o contador da bomba, ficando ³±±
±±³          ³ TTV setado no registro.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cPosto  - TTV_POSTO                            -Obrigatorio³±±
±±³          ³ cLoja   - TTV_LOJA                             -Obrigatorio³±±
±±³          ³ cTanque - TTV_TANQUE                           -Obrigatorio³±±
±±³          ³ cBomba  - TTV_BOMBA                            -Obrigatorio³±±
±±³          ³ cData   - TTV_DATA                                         ³±±
±±³          ³ cHora   - TTV_HORA                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ nPosCon - Posicao do contador da bomba                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGUltConBom(cPosto,cLoja,cTanque,cBomba,dData,cHora,_cNABAST,lAntAtual)
	Local aArea := GetArea()
	Local nPosCon   := 0
	Local cAliasQry := GetNextAlias()
	Local cQuery
	Local cFullName := NGRetX2("TTV")
	Default lAntAtual := .F.//Indica se considera sinal de = na query com data+hora

	//Coloca tabela TTV em Eof
	NGSETIFARQUI("TTV","F",1)

	cQuery := " SELECT TTV1.R_E_C_N_O_ AS TTV_RECNO FROM " + cFullName + " TTV1 "
	cQuery += " 	WHERE (TTV1.TTV_DATA||TTV1.TTV_HORA) = (SELECT MAX(TTV2.TTV_DATA||TTV2.TTV_HORA) FROM "+ cFullName + " TTV2"
	cQuery += " 		WHERE TTV2.TTV_POSTO||TTV2.TTV_LOJA||TTV2.TTV_TANQUE||TTV2.TTV_BOMBA  = "+ValToSql(cPosto+cLoja+cTanque+cBomba)
	If ValType(dData) = "D" .And. ValType(cHora) = "C"
		cQuery += "			AND TTV2.TTV_DATA||TTV2.TTV_HORA "
		If lAntAtual
			cQuery += " < "
		Else
			cQuery += " <= "
		Endif
		cQuery += ValToSql(DTOS(dData)+cHora)
	EndIf
	If ValType(_cNABAST) == "C"
		cQuery += "			AND TTV2.TTV_NABAST NOT IN (" + _cNABAST + ")"
	Endif
	cQuery += " 			AND TTV2.TTV_FILIAL = '"+xFilial("TTV")+"' AND TTV2.D_E_L_E_T_ = '')"
	cQuery += "		AND TTV1.TTV_POSTO||TTV1.TTV_LOJA||TTV1.TTV_TANQUE||TTV1.TTV_BOMBA  = "+ValToSql(cPosto+cLoja+cTanque+cBomba)
	cQuery += "		AND TTV1.TTV_FILIAL = '"+xFilial("TTV")+"' AND TTV1.D_E_L_E_T_ = ''"
	If ValType(_cNABAST) == "C"
		cQuery += "		AND TTV1.TTV_NABAST NOT IN (" + _cNABAST + ")"
	Endif
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

	dbSelectArea(cAliasQry)
	dbGoTop()
	If !Eof()
		TTV->(dbGoTo((cAliasQry)->(TTV_RECNO)))
		nPosCon := TTV->TTV_POSFIM
	EndIf
	(cAliasQry)->(dbCloseArea())
	RestArea(aArea)
Return nPosCon

//---------------------------------------------------------------------
/*/{Protheus.doc} NGIncTTV
Inclui na TTV novo registro

@param cPosto   - Codigo do Posto                      -Obrigatorio
@param cLoja    - Codigo da Loja do Posto              -Obrigatorio
@param cTanque  - Codigo do Tanque do Posto            -Obrigatorio
@param cBomba   - Codigo da Bomba do Tanque            -Obrigatorio
@param cData    - Data da ocorrencia                   -Obrigatorio
@param cHora    - Hora da ocorrencia                   -Obrigatorio
@param cTipoLan - Tipo de Lancamento 1=Manual/2=Lote   -Obrigatorio
@param nPosCon  - Posicao do contador da bomba na data/hora
@param nQuanti  - Quantidade a ser incrementada no ultimo Contador
@param cNAbast  - Numero do abastecimento              -Nao Obrig.
@param cNumDoc  - Numero do documento de saida         -Nao Obrig.
@param cSerieDoc - Serie do documento de saida         -Nao Obrig.

@author Vitor Emanuel Batista
@since 09/09/2009
@version MP12
@return Lógico
/*/
//---------------------------------------------------------------------
Function NGIncTTV(cPosto,cLoja,cTanque,cBomba,dData,cHora,cTipoLa,nPosCon,nQuanti,cNAbast,cNumDoc,cSerieDoc)//,cFunc)
	Local cMotivo   := "1"
	Local nAcumCo   := 0
	Local nUltPos   := 0
	Local aAreaTTV  := {}

	//Se nao existe a tabela TTV, retorna
	If !AliasInDic("TTV")
		Return
	EndIf

	Default cNAbast := Space(Len(TQN->TQN_NABAST))
	Default cNumDoc := Space(Len(SF2->F2_DOC))
	Default cSerieDoc := Space(Len(SF2->F2_SERIE))

	//Se for diferente de posto interno
	dbSelectArea("TQF")
	dbSetOrder(1)
	dbSeek(xFilial("TQF")+cPosto+cLoja)
	If TQF->TQF_TIPPOS != '2'
		Return .F.
	EndIf

	dbSelectArea("TQJ")
	dbSetOrder(1)
	If dbSeek(xFilial("TQJ")+cPosto+cLoja+cTanque+cBomba)
		//Retorna ultima posicao do contador da Bomba
		nUltPos := NGUltConBom(cPosto,cLoja,cTanque,cBomba,dData,cHora)
		nAcumCo := TTV->TTV_ACUMCO

		If ValType(nPosCon) != "N"
			//Se nao for informado a posicao do contador da bomba, soma com a quantidade
			nPosCon := nUltPos + nQuanti
		ElseIf nPosCon < nUltPos //Verifica se havera uma virada
			cMotivo := "2" //Virada
		EndIf

		//Verifica se havera uma virada
		If nPosCon > TQJ->TQJ_LIMCON
			cMotivo := "2" //Virada
			nPosCon -= TQJ->TQJ_LIMCON
			nQuanti := (TQJ->TQJ_LIMCON - nUltPos) + nPosCon
		EndIf

		If ValType(nQuanti) != "N"
			nQuanti := nPosCon - nUltPos //If(cMotivo=="1",nPosCon - nUltPos,nPosCon)
		EndIf

		dbSelectArea("TTV")
		dbSetOrder(1)
		If !dbSeek(xFilial("TTV")+cPosto+cLoja+cTanque+cBomba+DTOS(dData)+cHora+cNAbast)
			RecLock("TTV",.T.)
			TTV->TTV_FILIAL := xFilial("TTV")
			TTV->TTV_POSTO  := cPosto
			TTV->TTV_LOJA   := cLoja
			TTV->TTV_TANQUE := cTanque
			TTV->TTV_BOMBA  := cBomba
			TTV->TTV_DATA   := dData
			TTV->TTV_HORA   := cHora
			TTV->TTV_POSINI := nUltPos
			TTV->TTV_POSFIM := nPosCon
			TTV->TTV_MOTIVO := cMotivo
			TTV->TTV_ACUMCO := nAcumCo + nQuanti
			TTV->TTV_CONSUM := nQuanti
			TTV->TTV_TIPOLA := cTipoLa
			TTV->TTV_USUARI := RetCodUsr()
			TTV->TTV_DTINCL := dDataBase
			TTV->TTV_HRINCL := Time()
			TTV->TTV_NABAST := cNAbast
			If !Empty(cNumDoc) .And. NGCADICBASE("TTV_DOC","A","TTV",.F.)
				TTV->TTV_DOC := cNumDoc
				TTV->TTV_SERIE := cSerieDoc
			EndIf
			MsUnLock()
		EndIf

		//Salva posicao do registro incluso
		aAreaTTV := GetArea()

		dbSelectArea("TTV")
		dbSkip()
		While !Eof() 	.And.	xFilial("TTV") == TTV->TTV_FILIAL .And. TTV->TTV_POSTO == cPosto .And. TTV->TTV_LOJA == cLoja ;
		.And. TTV->TTV_TANQUE == cTanque .And. TTV->TTV_BOMBA == cBomba

			If TTV->TTV_MOTIVO != "3"
				RecLock("TTV",.F.)
				TTV->TTV_ACUMCO += nQuanti
				If (TTV->TTV_POSINI + nQuanti) > TQJ->TQJ_LIMCON //Indica se havera uma virada
					TTV->TTV_POSINI := (TTV->TTV_POSINI + nQuanti) - TQJ->TQJ_LIMCON
					TTV->TTV_MOTIVO  := "2"
				Else
					TTV->TTV_POSINI += nQuanti
				EndIf

				If (TTV->TTV_POSFIM + nQuanti) > TQJ->TQJ_LIMCON //Indica se havera uma virada
					TTV->TTV_POSFIM := (TTV->TTV_POSFIM + nQuanti) - TQJ->TQJ_LIMCON
					TTV->TTV_MOTIVO := "2"
				Else
					TTV->TTV_POSFIM += nQuanti
				EndIf
				MsUnLock()
			EndIf

			cAliasQry := GetNextAlias()
			cQuery := " SELECT TQN_NOTFIS "
			cQuery += " FROM " + RetSqlName("TQN")
			cQuery += " WHERE TQN_FILIAL||TQN_NABAST = "+"'"+xFilial("TQN")+TTV->TTV_NABAST+"'"
			cQuery += " AND D_E_L_E_T_<>'*' "
			cQuery := ChangeQuery(cQuery)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
			dbSelectArea(cAliasQry)
			dbGoTop()
			If !Eof()
				dbSelectArea("TTA")
				dbSetOrder(2)
				If dbSeek(xFilial("TTA")+cPosto+cLoja+cTanque+cBomba)
					While !Eof() 	.And.	xFilial("TTA") == TTA->TTA_FILIAL .And. TTA->TTA_POSTO == cPosto .And. TTA->TTA_LOJA == cLoja ;
					.And. TTA->TTA_TANQUE == cTanque .And. TTA->TTA_BOMBA == cBomba
						If TTA->TTA_FOLHA == (cAliasQry)->TQN_NOTFIS
							RecLock("TTA",.F.)
							TTA->TTA_CONBOM := TTV->TTV_POSFIM
							TTA->(MsUnLock())
						Endif
						dbSkip()
					End
				EndIf
			Endif
			(cAliasQry)->(DbCloseArea())

			dbSelectArea("TTV")
			dbSkip()
		EndDo
		//retorna posicao do registro de incluso
		RestArea(aAreaTTV)
	EndIf

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ NGDelTTV  ³ Autor ³Vitor Emanuel Batista ³ Data ³09/09/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Exclui registro da TTV                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observ.   ³ O Alias() devera estar na TTV, posicionado  no registro a  ³±±
±±³          ³ ser deletado                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGDelTTV()
	Local cPosto    := TTV->TTV_POSTO
	Local cLoja     := TTV->TTV_LOJA
	Local cTanque   := TTV->TTV_TANQUE
	Local cBomba    := TTV->TTV_BOMBA
	Local nQuanti   := TTV->TTV_CONSUM

	dbSelectArea("TQJ")
	dbSetOrder(1)
	If dbSeek(xFilial("TQJ")+cPosto+cLoja+cTanque+cBomba)
		dbSelectArea("TTV")
		dbSetOrder(1)
		RecLock("TTV",.F.)
		dbDelete()
		MsUnLock()

		cMotivo := Nil
		dbSkip()
		While !Eof() 	.And.	xFilial("TTV") == TTV->TTV_FILIAL .And. TTV->TTV_POSTO == cPosto .And. TTV->TTV_LOJA == cLoja ;
		.And. TTV->TTV_TANQUE == cTanque .And. TTV->TTV_BOMBA == cBomba

			If TTV->TTV_MOTIVO != "3"
				RecLock("TTV",.F.)
				TTV->TTV_ACUMCO -= nQuanti
				//Se a quantidade a ser diminuida eh maior que o contador
				If (TTV->TTV_POSINI - nQuanti) < 0
					cMotivo := TTV->TTV_MOTIVO
					TTV->TTV_POSINI := TQJ->TQJ_LIMCON - (nQuanti - TTV->TTV_POSINI)
					TTV->TTV_MOTIVO := "1"
				Else
					If cMotivo != Nil
						TTV->TTV_MOTIVO := cMotivo
						cMotivo := Nil
					EndIf
					TTV->TTV_POSINI -= nQuanti
				EndIf

				If (TTV->TTV_POSFIM - nQuanti) < 0
					cMotivo := If(Empty(cMotivo),TTV->TTV_MOTIVO,cMotivo)
					TTV->TTV_POSFIM := TQJ->TQJ_LIMCON - (nQuanti - TTV->TTV_POSFIM)
					TTV->TTV_MOTIVO := "1"
				Else
					If cMotivo != Nil
						TTV->TTV_MOTIVO := cMotivo
						cMotivo := Nil
					EndIf
					TTV->TTV_POSFIM -= nQuanti
				EndIf

				MsUnLock()
			EndIf

			dbSelectArea("TTV")
			dbSkip()
		EndDo
	EndIf
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³NGAltTTVQnt³ Autor ³Vitor Emanuel Batista ³ Data ³09/09/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Altera Consumo em um registro da TTV                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cPosto  - Codigo do Posto                      -Obrigatorio³±±
±±³          ³ cLoja   - Codigo da Loja do Posto              -Obrigatorio³±±
±±³          ³ cTanque - Codigo do Tanque do Posto            -Obrigatorio³±±
±±³          ³ cBomba  - Codigo da Bomba do Tanque            -Obrigatorio³±±
±±³          ³ cData   - Data da ocorrencia                   -Obrigatorio³±±
±±³          ³ cHora   - Hora da ocorrencia                   -Obrigatorio³±±
±±³          ³ nQuanti - Quantidade a ser incrementada no ultimo Contador ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGAltTTVQnt(cPosto,cLoja,cTanque,cBomba,dData,cHora,cTipoLa,nQuanti)
	Local nOldQuant, nContIni
	Local lFirst := .T.

	If AliasInDic("TTV")
		nContIni  := NGUltConBom(cPosto,cLoja,cTanque,cBomba,dData,cHora,,.T.)
		dbSelectArea("TQJ")
		dbSetOrder(1)
		If dbSeek(xFilial("TQJ")+cPosto+cLoja+cTanque+cBomba)
			dbSelectArea("TTV")
			dbSetOrder(1)
			If dbSeek(xFilial("TTV")+cPosto+cLoja+cTanque+cBomba+DtoS(dData)+cHora) .And. nQuanti <> TTV->TTV_CONSUM
				nOldQuant := TTV->TTV_CONSUM

				RecLock("TTV",.F.)
				TTV->TTV_CONSUM := nQuanti
				TTV->TTV_POSINI := nContIni
				MsUnLock()

				nQuanti -= nOldQuant

				cMotivo := Nil
				While !Eof() 	.And.	xFilial("TTV") == TTV->TTV_FILIAL .And. TTV->TTV_POSTO == cPosto .And. TTV->TTV_LOJA == cLoja ;
				.And. TTV->TTV_TANQUE == cTanque .And. TTV->TTV_BOMBA == cBomba

					If TTV->TTV_MOTIVO != "3"
						RecLock("TTV",.F.)
						TTV->TTV_ACUMCO += nQuanti
						//Se a quantidade a ser diminuida eh maior que o contador
						If !lFirst
							If (TTV->TTV_POSINI + nQuanti) < 0
								cMotivo := TTV->TTV_MOTIVO
								TTV->TTV_POSINI := TQJ->TQJ_LIMCON + (nQuanti + TTV->TTV_POSINI)
								TTV->TTV_MOTIVO  := "1"
							ElseIf (TTV->TTV_POSINI + nQuanti) > TQJ->TQJ_LIMCON //Indica se havera uma virada
								TTV->TTV_POSINI := (TTV->TTV_POSINI + nQuanti) - TQJ->TQJ_LIMCON
								TTV->TTV_MOTIVO  := "2"
							Else
								If cMotivo != Nil
									TTV->TTV_MOTIVO := cMotivo
									cMotivo := Nil
								EndIf
								TTV->TTV_POSINI += nQuanti
							EndIf
						Endif
						If (TTV->TTV_POSFIM + nQuanti) < 0
							cMotivo := If(Empty(cMotivo),TTV->TTV_MOTIVO,cMotivo)
							TTV->TTV_POSFIM := TQJ->TQJ_LIMCON + (nQuanti + TTV->TTV_POSFIM)
							TTV->TTV_MOTIVO := "1"
						ElseIf (TTV->TTV_POSFIM + nQuanti) > TQJ->TQJ_LIMCON //Indica se havera uma virada
							TTV->TTV_POSFIM := (TTV->TTV_POSFIM + nQuanti) - TQJ->TQJ_LIMCON
							TTV->TTV_MOTIVO := "2"
						Else
							If cMotivo != Nil
								TTV->TTV_MOTIVO := cMotivo
								cMotivo := Nil
							EndIf
							TTV->TTV_POSFIM += nQuanti
						EndIf

						MsUnLock()
					EndIf

					lFirst := .F.

					dbSelectArea("TTV")
					dbSkip()
				EndDo

			EndIf
		EndIf
	EndIf

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGCHKLIMVAR³ Autor ³In cio Luiz Kolling    ³ Data ³05/08/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao do limite da variacao dia                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cVBEM     - C¢digo do bem                       - Obrigatorio³±±
±±³          ³cFAMI     - Codigo da familia                   - Obrigat¢rio³±±
±±³          ³nTIPOC    - Tipo do contador                    - Obrigat¢rio³±±
±±³          ³nVarDC    - Variacao dia                        - Obrigat¢rio³±±
±±³          ³lSAIDA    - Indica mostra mensagem via tela     - Obrigat¢rio³±±
±±³          ³lDicion   - Indica se e chamada pelo dicinario  - Nao Obriga.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³.T.,.F. ou um vetor de acordo ao lDicion                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGCHKLIMVAR(cVBEM,cFAMI,nTIPOC,nVarDC,lSAIDA,lDicion)
	Local vRetLimL := {.T.,Space(1)}, lVDicion := If(lDicion = Nil,.F.,lDicion)
	If NGIFDBSEEK("ST6",cFAMI,1) .And. (NGCADICBASE("T6_VARDIA1","A","ST6",.F.);
	.Or. NGCADICBASE("T6_VARDIA2","A","ST6",.F.))
		If nTIPOC = 1
			If !Empty(ST6->T6_VARDIA1) .And. nVarDC > ST6->T6_VARDIA1
				vRetLimL[1] := .F.
			EndIf
		Else
			If !Empty(ST6->T6_VARDIA2) .And. nVarDC > ST6->T6_VARDIA2
				vRetLimL[1] := .F.
			EndIf
		EndiF
	Endif
	If !vRetLimL[1]
		vRetLimL[2] := STR0135+CRLF+CRLF;
		+STR0136+cVbem+CRLF;
		+STR0137+cFAMI+CRLF;
		+STR0138+Str(nVarDC,6)+CRLF;
		+STR0139+Str(If(nTIPOC = 1,ST6->T6_VARDIA1,ST6->T6_VARDIA2),6)+CRLF;
		+STR0140+If(nTIPOC = 1,"1","2")

		If lSAIDA .Or. lVDicion
			Help(" ",1,STR0044,,vRetLimL[2],4,5)
		EndIf
	EndIf
Return If(lVDicion,vRetLimL[1],vRetLimL)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGVALABAST  ³ Autor ³ Marcos Wagner Junior  ³ Data ³28/10/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacoes do abastecimento                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³.T. ou .F.                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGVALABAST(cPosto,cLoja,cTanque,cBomba,dData,cHora,_lTemaCols,_lDel)

	Local nI
	Local aOldArea := GetArea()
	Local lRet     := .T.

	If (!Inclui .And. !Altera) .Or. !AliasInDic("TTV")
		Return .T.
	Endif

	If (!_lTemaCols .And. Inclui) .Or. (_lTemaCols .And. aScan(aOldCols,{|x| DtoS(x[nPOSDATAB])+x[nPOSHORAB] == DtoS(aCols[n][nPOSDATAB])+aCols[n][nPOSHORAB] }) == 0)
		cAliasQry := GetNextAlias()

		cQuery := " SELECT 1 "
		cQuery += "   FROM " + RetSQLName("TTV")
		cQuery += "  WHERE TTV_FILIAL = " + ValToSql(xFilial("TTV"))
		cQuery += "    AND TTV_POSTO  = " + ValToSql(cPosto)
        cQuery += "    AND TTV_LOJA   = " + ValToSql(cLoja)
		cQuery += "    AND TTV_TANQUE = " + ValToSql(cTanque)
		cQuery += "    AND TTV_BOMBA  = " + ValToSql(cBomba)
		cQuery += "    AND TTV_DATA   = " + ValToSql(DTOS(dData))
		cQuery += "    AND TTV_HORA   = " + ValToSql(cHora)
		cQuery += "    AND D_E_L_E_T_ = ' ' "
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

		dbSelectArea(cAliasQry)
		dbGoTop()
		If !Eof()
			lRet := .F.
		EndIf
		(cAliasQry)->(dbCloseArea())
	Endif

	//valida para nao permitir abastecimentos com mesma data e hora
	If IsInCallStack("MNTA656")
		If lRet .And. _lTemaCols
			For nI := 1 to Len(aCols)
				If !aCols[nI][Len(aCols[nI])] .And. nI != n .And. (_lDel .Or. !aCols[n][Len(aCols[n])])
					If DTOS(aCols[nI][nPOSDATAB])+aCols[nI][nPOSHORAB] == DTOS(dData)+cHora
						lRet := .F.
						Exit
					Endif
				Endif
			Next
		ElseIf _lTemaCols
			For nI := 1 to Len(aCols)
				If nI != n .And. DTOS(aCols[nI][nPOSDATAB])+aCols[nI][nPOSHORAB] == DTOS(dData)+cHora
					If aCols[nI][Len(aCols[nI])]
						lRet := .T.
					Else
						lRet := .F.
						Exit
					EndIf
				Endif
			Next
		Endif
	EndIf

	If !lRet
		MsgStop(STR0141+CRLF+CRLF+; //"Já existe um lançamento com essas características:"
		STR0142+cPosto+CRLF+; //"Posto: "
		STR0143+cLoja+CRLF+; //"Loja: "
		STR0144+cTanque+CRLF+; //"Tanque: "
		STR0145+cBomba+CRLF+; //"Bomba: "
		STR0146+DTOC(dData)+CRLF+; //"Data: "
		STR0147+cHora,STR0067) //"Hora: "###"ATENCAO"
	Endif

	RestArea(aOldArea)

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ NGKMTQS  ³ Autor ³Vitor Emanuel Batista  ³ Data ³15/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Função que incrementa ou decrementa o KM para um Pneu, de   ³±±
±±³          ³acordo com um registro na STP                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cPneu - Código do Pneu                                      ³±±
±±³          ³dData - Data da leitura do contador                         ³±±
±±³          ³cHora - Hora da leitura do contador                         ³±±
±±³          ³lDel  - Indica se operação é exclusão, decrementando o TQS  ³±±
±±³          ³nKmDif- Diferença de contador para o registro atual         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observação³Deverá existir registro na STP de acordo com os parametros  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMNT - PNEUS                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGKMTQS(cPneu,dData,cHora,lDel,nKmDif)
	Local aArea := GetArea()
	Local aAreaSTP := STP->(GetArea())
	Local aAreaST9 := ST9->(GetArea())
	Local aAreaTQS := TQS->(GetArea())

	Local cQuery, cAliasQry, cTipoLan

	Local nKmAtu := 0 //Km Atual
	Local nKmAnt := 0 //Km Anterior
	Local lSubKm := .F. //Indica que devera subtrair a diferença de KM da próxima banda
	Local cVida  := "1" //Vida que será incrementada
	Local nVida  := 0  //Vida que será incrementada
	Local aBanda := {	{"1","TQS->TQS_KMOR"},; //Array contendo valor do campo TQS_BANDAA
	{"2","TQS->TQS_KMR1"},; //com o seu respectivo campo de Contador
	{"3","TQS->TQS_KMR2"},;
	{"4","TQS->TQS_KMR3"},;
	{"5","TQS->TQS_KMR4"},;
	{"6","TQS->TQS_KMR5"},;
	{"7","TQS->TQS_KMR6"},;
	{"8","TQS->TQS_KMR7"},;
	{"9","TQS->TQS_KMR8"},;
	{"A","TQS->TQS_KMR9"}}
	Local nATRefer := 6 // A partir de qual caracter, se cortar a string, fica somente o campo. Exmeplo: "TQS->TQS_KMOR" => SubStr("TQS->TQS_KMOR",nATRefer) => "TQS_KMOR"

	//--------------------------------------------------------
	// Indifica se a operação é exclusão, decrementando o TQS
	//--------------------------------------------------------
	Default lDel   := .F.

	//---------------------------------------
	// Diferença de contador para a operação
	//---------------------------------------
	Default nKmDif := 0

	//--------------------------------------------------------
	// Verifica se Ambiente possui TQS e Bem informado é Pneu
	//--------------------------------------------------------
	dbSelectArea("ST9")
	dbSetOrder(1)
	If !AliasInDic("TQS") .Or. !dbSeek(xFilial("ST9")+cPneu) .Or. ST9->T9_CATBEM != '3'
		RestArea(aAreaST9)
		RestArea(aArea)
		Return
	EndIf

	//--------------------------------------------------------
	// Pega Contador Acumulado pelo Bem+Data+Hora informado
	//--------------------------------------------------------
	dbSelectArea("STP")
	dbSetOrder(5)
	dbSeek(xFilial("STP")+cPneu+DTOS(dData)+cHora)
	nKmAtu   := STP->TP_ACUMCON
	cTipoLan := STP->TP_TIPOLAN

	//Se for o contador de inclusoa o Km anterior sera o mesmo
	If cTipoLan == "I"
		nKmAnt := STP->TP_ACUMCON
	EndIf

	//------------------------------------------------------------
	// Pega contador anterior ao informado para fazer a diferença
	//------------------------------------------------------------
	dbSkip(-1)
	If xFilial("STP") == STP->TP_FILIAL .And. STP->TP_CODBEM == cPneu
		nKmAnt := STP->TP_ACUMCON
	EndIf

	//---------------------------------------------------------------
	// Identifica qual Vida que o pneu estava na Data+Hora informada
	//---------------------------------------------------------------
	dbSelectArea("TQV")
	dbSetOrder(1)
	If !dbSeek(xFilial("TQV")+cPneu+DTOS(dData)+cHora,.T.)
		dbSkip(-1)
	EndIf

	cVida := TQV->TQV_BANDA
	nVida := aScan(aBanda,{|x| x[1] == cVida})

	//------------------------------------------------------------
	// Se o Contador Anterior for o mesmo que o informado não é
	// necessário incrementar TQS pois ela já foi incrementada
	//------------------------------------------------------------
	If nKmAtu == nKmAnt

		//--------------------------------------------------------------
		// Caso o registro de entrada na estrutura for alterada deverá
		// ser incrementado ou decrementado o contador final da banda
		//--------------------------------------------------------------
		If !lDel .And. nVida > 0
			dbSelectArea("STZ")
			dbSetOrder(2)
			If dbSeek(xFilial("STZ")+cPneu+DTOS(dData)+"E"+cHora) .Or. dbSeek(xFilial("STZ")+cPneu+DTOS(dData)+"S"+cHora) .Or. cTipoLan == "Q"

				//-----------------------------------------------------------------
				// Decrementa caso seja positivo ou incrementa caso seja negativo
				//-----------------------------------------------------------------
				nKmDif *= -1

				// Se o campo existir, executa
				If NGCADICBASE(SubStr(aBanda[nVida][2],nATRefer), "A", "TQS", .F.)
					dbSelectArea("TQS")
					dbSetOrder(1)
					If dbSeek(xFilial("TQS")+cPneu)
						RecLock("TQS",.F.)
						If (&(aBanda[nVida][2]) + nKmDif) < 0
							&(aBanda[nVida][2]) := 0
						Else
							&(aBanda[nVida][2]) += nKmDif
						EndIf
						MsUnLock()
					EndIf
				EndIf

			EndIf

		EndIf

		RestArea(aAreaSTP)
		RestArea(aAreaST9)
		RestArea(aArea)
		Return
	EndIf

	//-------------------------------------------
	// Diferança do KM Atual para o Anterior
	//-------------------------------------------
	nKmDif := nKmAtu - nKmAnt

	//-------------------------------------------
	// Verifica se Contador não é o último informado
	//-------------------------------------------
	dbSelectArea("STP")
	dbSkip(2)
	If xFilial("STP") == STP->TP_FILIAL .And. STP->TP_CODBEM == cPneu
		//------------------------------------------------------------
		// Verifica se existem reformas após o reporte do contador e
		// antes do próximo registro da STP
		//------------------------------------------------------------
		cAliasQry := GetNextAlias()
		cQuery := " SELECT COUNT(*) AS REFORMAS FROM " + RetSqlName("STJ")
		cQuery += " WHERE TJ_CODBEM = " + ValToSql(cPneu)
		cQuery += "   AND (TJ_DTMRFIM||TJ_HOMRFIM >= " + ValToSql(DTOS(dData)+cHora) + ")"
		cQuery += "   AND (TJ_DTMRFIM||TJ_HOMRFIM < " + ValToSql(DTOS(STP->TP_DTLEITU)+STP->TP_HORA) + ")"
		cQuery += "   AND TJ_SERVICO IN (SELECT T4_SERVICO FROM " +RetSqlName("ST4")
		cQuery += "                      WHERE T4_VIDAUTI = 'S' AND D_E_L_E_T_ <> '*')"
		cQuery += "   AND TJ_SITUACA = 'L' AND TJ_TERMINO = 'S' AND D_E_L_E_T_ <> '*'	"

		If NGSX2MODO("ST9") == "E"
			cQuery += " AND TJ_FILIAL = " + ValToSql(xFilial("STJ"))
		EndIf
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

		//----------------------------------------------------------------
		// Indica que devera subtrair a diferença de KM da próxima banda
		//----------------------------------------------------------------
		If (cAliasQry)->REFORMAS > 0
			lSubKm := .T.
		EndIf

		(cAliasQry)->(dbCloseArea())
		If !lSubKm
			RestArea(aAreaSTP)
			RestArea(aAreaST9)
			RestArea(aArea)
			Return
		EndIf

	EndIf

	If nKmDif > 0

		If nVida > 0

			//-----------------------------------------------
			// Se a operação é exclusão, decrementando o TQS
			//-----------------------------------------------
			If lDel
				nKmDif *= -1
			EndIf

			// Se o campo existir, executa
			If NGCADICBASE(SubStr(aBanda[nVida][2],nATRefer), "A", "TQS", .F.)
				dbSelectArea("TQS")
				dbSetOrder(1)
				If dbSeek(xFilial("TQS")+cPneu)
					RecLock("TQS",.F.)
					If (&(aBanda[nVida][2]) + nKmDif) < 0
						&(aBanda[nVida][2]) := 0
					Else
						&(aBanda[nVida][2]) += nKmDif
					EndIf

					//-----------------------------------------------------------------------
					// Decrementa da próxima banda o a diferença de KM por haver uma reforma
					//-----------------------------------------------------------------------
					/*If lSubKm .And. Len(aBanda) >= nVida+1
					If (&(aBanda[nVida+1][2]) - nKmDif) < 0
					&(aBanda[nVida+1][2]) := 0
					Else
					&(aBanda[nVida+1][2]) -= nKmDif
					EndIf
					EndIf*/
					MsUnLock()
				EndIf
			EndIf
		EndIf

	EndIf

	//----------------------------------------------------------------------------------------------------
	// Ponto de Entrada para realizar algum processo específico para a Banda ou mesmo o histórico
	//----------------------------------------------------------------------------------------------------
	If ExistBlock("NGKMTQS1")
		ExecBlock("NGKMTQS1", .F., .F., cPneu, cVida, nKmAtu, nKmAnt, nKmDif, cTipoLan, lDel)
	EndIf

	RestArea(aAreaSTP)
	RestArea(aAreaST9)
	RestArea(aAreaTQS)
	RestArea(aArea)
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGMARKSUSP³ Autor ³ Marcos Wagner Junior  ³ Data ³13/04/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacoes do abastecimento                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGMARKSUSP(_cTpCont)

	Local oDlg1
	Local oTmpTbl
	Local nI
	Local nOpcOK	:= 0
	Local lCriaTela := .F.
	Local aOldArea	:= GetArea()

	Private aDBF 	:= {{"OK"    , "C", 02, 0},;
						{"EIXO"  , "C", 10, 0},;
						{"DESCRI", "C", 20, 0}}

	lINVERTE := .F.
	vIND := {"EIXO"}
	// Cria arquivos temporarios
	cTRBP := GetNextAlias()
	oTmpTbl := FWTemporaryTable():New( cTRBP, aDBF )
	oTmpTbl:AddIndex( "Ind01" , vIND )
	oTmpTbl:Create()

	aTRB := {}
		aAdd(aTRB,{"OK"     ,NIL," "    ,})
		aAdd(aTRB,{"DESCRI" ,NIL,"Eixo Suspenso:",})

	cMARCA   := GetMark()

	If NGIFDBSEEK("TQ1",cFamiPai+cTipMPai,1)
		While !Eof() .And. xFilial("TQ1") == TQ1->TQ1_FILIAL .And. cFamiPai == TQ1->TQ1_DESENH .And. cTipMPai == TQ1->TQ1_TIPMOD
			If TQ1->TQ1_SUSPEN == '1'
				lCriaTela := .T.
				dbSelectArea(cTRBP)
				RecLock(cTRBP,.T.)
				(cTRBP)->EIXO   := TQ1->TQ1_EIXO
				(cTRBP)->DESCRI := "Eixo: "+AllTrim(TQ1->TQ1_EIXO)
				(cTRBP)->(MsUnLock())
			Endif
			dbSelectArea("TQ1")
			dbSkip()
		End
		dbSelectArea(cTRBP)
		dbGoTop()
	Endif

	If lCriaTela
		Define MsDialog oDlg1 Title STR0148+_cTpCont From 300,120 To 480,640 Of oMainWnd Pixel COLOR CLR_BLACK //"Indique os eixos suspensos que não terão reporte de contador "

		oPanel := TPanel():New(0, 0, Nil, oDlg1, Nil, .T., .F., Nil, Nil, 0,70, .T., .F. )
		oPanel:Align := CONTROL_ALIGN_ALLCLIENT

		oMarkBrow := MsSelect():New(cTRBP,"OK",,aTRB,@lInverte,@cMarca,{60,1,285,417})

		oMarkBrow:oBrowse:lHasMark = .T.
		oMarkBrow:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		oMarkBrow:oBrowse:lCanAllMark := .T.
		oMarkBrow:oBrowse:bAllMark   := { || NGMARKALL(cMarca) }

		Activate Msdialog oDlg1 On Init EnchoiceBar(oDlg1,{|| nOpcOK := 1,oDlg1:End()},{|| nOpcOK := 0,oDlg1:End()}) CENTERED
	Endif

	If nOpcOK == 1
		dbSelectArea(cTRBP)
		dbGoTop()
		While !Eof()
			If !Empty((cTRBP)->OK)
				If NGIFDBSEEK("TQ1",cFamiPai+cTipMPai,1)
					While !Eof() .And. xFilial("TQ1") == TQ1->TQ1_FILIAL .And. cFamiPai == TQ1->TQ1_DESENH .And. cTipMPai == TQ1->TQ1_TIPMOD
						If AllTrim(TQ1->TQ1_EIXO) == AllTrim((cTRBP)->EIXO)
							For nI := 0 to 9
								nPosSusp := aSCAN(aESTSTZ,{|x| x[6] == &('TQ1->TQ1_LOCPN'+AllTrim(Str(nI)))})
								If nPosSusp > 0
									Adel(aESTSTZ,nPosSusp)
									ASize(aESTSTZ,Len(aESTSTZ)-1)
								Endif
							Next
						Endif
						dbSkip()
					End
				Endif
			Endif
			dbSelectArea(cTRBP)
			dbSkip()
		End
	Endif

	oTmpTbl:Delete()
	RestArea(aOldArea)

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} NGEixoSusp
( antiga NGMARKSUSP ) Recebe array com itens da estrutura que recebem
contador, exibe tela para marcar eixos suspensos e retorna array alterado.

@param String _aESTSTZ: estrutura de bens conforme NGCOMPPCONT()
@param Integer nDifer: diferença do acumulado reportado para o pai
@param Integer nTipoC: contador 1 ou 2
@author Marcos Wagner Junior - 13/04/2011
@author Felipe Nathan Welter - 13/12/2011
@version P11
@return Array _aESTSTZ
/*/
//---------------------------------------------------------------------
Function NGEixoSusp( _aESTSTZ,nDifer,nTipoC,cPaiEstrutura )

	Local oDlg
	Local oTmpTbl
	Local nI, lOK := .F.
	Local aBens   := {}
	Local aArea   := GetArea()
	Local lKMSUSP := .F.

	Private aDBF    := {{"OK"    , "C", 02, 0},;
						{"CODBEM", "C", 16, 0},;
						{"EIXO"  , "C", 10, 0},;
						{"DESCRI", "C", 20, 0},;
						{"KMSUSP", "N", 09, 0},;
						{"KMSANT", "N", 09, 0}}
	Private aTRB 	:= {{"OK"    , NIL, " "    ,},;
						{"CODBEM", Nil, "Bem/Componente",},;
						{"DESCRI", Nil, "Eixo Suspenso",},;
						{"KMSUSP", PesqPict("ST9","T9_POSCONT"), "Rodado Suspenso",} }
	Private lInverte := .F.
	Private vIND := {"CODBEM","EIXO"}
	Private cMARCA := GetMark()

	// Cria arquivos temporarios
	cTRBP	:= GetNextAlias()
	oTmpTbl := FWTemporaryTable():New( cTRBP, aDBF )
	oTmpTbl:AddIndex( "Ind01" , vIND )
	oTmpTbl:Create()

	//Verifica necessidade de colua KM Suspenso Anterior
	aEval(_aESTSTZ, {|x| If( x[8]>0,lKMSUSP := .T.,Nil) })
	If lKMSUSP
		aAdd(aTRB,{"KMSANT" ,NIL,"Suspenso Anterior",})
	EndIf

	//monta arquivo temporario
	For nI := 1 To Len(_aESTSTZ)
		//percorre todos os bens da estrutura para encontrar os pais
		If aSCan(aBens,{|x| x == _aESTSTZ[nI,7] }) == 0
			aAdd(aBens,_aESTSTZ[nI,7])
			dbSelectArea("ST9")
			dbSetOrder(01)
			//para cada pai busca estrutura padrao
			If dbSeek(xFilial("ST9")+_aESTSTZ[nI,7])
				NGIFDBSEEK("TQ1",ST9->T9_CODFAMI+ST9->T9_TIPMOD,1)
				While !Eof() .And. xFilial("TQ1") == TQ1->TQ1_FILIAL .And. ST9->T9_CODFAMI == TQ1->TQ1_DESENH .And. ST9->T9_TIPMOD == TQ1->TQ1_TIPMOD

					// Adiciona apenas eixo suspenso que pertença ao primeiro nível da estrutura (tratativa temporária)
					If ( AllTrim( ST9->T9_CODBEM ) == AllTrim( cPaiEstrutura ) ) .And. TQ1->TQ1_SUSPEN == '1' .And. AllTrim(TQ1->TQ1_EIXO) != "RESERVA"
						dbSelectArea(cTRBP)
						RecLock(cTRBP,.T.)
						(cTRBP)->CODBEM := ST9->T9_CODBEM
						(cTRBP)->EIXO   := TQ1->TQ1_EIXO
						(cTRBP)->DESCRI := "Eixo: "+AllTrim(TQ1->TQ1_EIXO)
						(cTRBP)->KMSUSP := 0
						(cTRBP)->(MsUnLock())

						//preenche valor rodado suspenso para cada eixo
						For nI := 1 to TQ1->TQ1_QTDPNE
							nPosSusp := aSCAN(_aESTSTZ,{|x| x[7] == (cTRBP)->CODBEM .And.;
							x[6] == &('TQ1->TQ1_LOCPN'+AllTrim(Str( If(nI==10,0,nI) )))})
							If nPosSusp > 0
								RecLock(cTRBP,.F.)
								(cTRBP)->KMSUSP := If(_aESTSTZ[nPosSusp,8]>nDifer,;
								If( (cTRBP)->KMSUSP > 0, (cTRBP)->KMSUSP, 0),;
								If(_aESTSTZ[nPosSusp,8]>(cTRBP)->KMSUSP,_aESTSTZ[nPosSusp,8],(cTRBP)->KMSUSP) )
								(cTRBP)->KMSANT := _aESTSTZ[nPosSusp,8]
								(cTRBP)->OK     := If((cTRBP)->KMSUSP>0,cMarca,'  ')
								(cTRBP)->(MsUnLock())
							EndIf
						Next

					EndIf

					dbSelectArea("TQ1")
					dbSkip()

				EndDo
				dbSelectArea(cTRBP)
				dbGoTop()
			EndIf
		EndIf
	Next nI

	//MONTA TELA PARA SELECAO DOS EIXOS SUSPENSOS
	// If (cTRBP)->(RecCount()) > 0 .And. nDifer > 0
	// Ajuste temporário para não ocorrer erro no ambiente do cliente, será aberto nova S.S. para tratar
	// eixo suspenso. André Felipe Joriatti
	If .F.
		Define MsDialog oDlg Title "Eixos suspensos" From 250,120 To 480,640 Of oMainWnd Pixel COLOR CLR_BLACK

		oPanelHead := TPanel():New(0,0,Nil,oDlg,Nil,.T.,Nil, Nil, Nil, 0,20, .T., .F. )
		oPanelHead:Align := CONTROL_ALIGN_TOP

		TSay():New(6,8,{||STR0148+':'},oPanelHead,,,,,,.T.,,,200,20)  //"Indique os eixos que foram suspensos no percurso:"
		TSay():New(6,220,{||"(Contador "+cValToChar(nTipoC)+")"},oPanelHead,,,,,,.T.,,,200,20)

		oPanel := TPanel():New(0,0,Nil,oDlg,Nil,.T.,Nil, Nil, Nil, 0,70, .T., .F. )
		oPanel:Align := CONTROL_ALIGN_ALLCLIENT

		oMarkBrow := MsSelect():New(cTRBP,"OK",,aTRB,@lInverte,@cMarca,{60,1,285,417},,oPanel)
		oMarkBrow:oBrowse:lHasMark = .T.
		oMarkBrow:oBrowse:lCanAllMark := .F.
		oMarkBrow:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

		oPanelBtn := TPanel():New(0,0,Nil,oDlg,Nil,.T.,Nil, Nil, Nil, 0,20, .T., .F. )
		oPanelBtn:Align := CONTROL_ALIGN_BOTTOM

		SButton():New( 04,185,01,{||lOK := .T.,oDlg:End()},oPanelBtn,.T.,'OK',/*bWhen*/)
		SButton():New( 04,215,02,{||lOK := .F.,oDlg:End()},oPanelBtn,.T.,'OK',/*bWhen*/)

		Activate Msdialog oDlg Centered
	EndIf

	//e alimenta com informacoes do eixo
	If lOK
		dbSelectArea(cTRBP)
		dbGoTop()
		While (cTRBP)->(!Eof())
			NGIFDBSEEK("ST9",(cTRBP)->CODBEM,1)
			If NGIFDBSEEK("TQ1",ST9->T9_CODFAMI+ST9->T9_TIPMOD,1)
				While TQ1->(!Eof()) .And. xFilial("TQ1") == TQ1->TQ1_FILIAL .And.;
				ST9->T9_CODFAMI == TQ1->TQ1_DESENH .And. ST9->T9_TIPMOD == TQ1->TQ1_TIPMOD
					If AllTrim(TQ1->TQ1_EIXO) == AllTrim((cTRBP)->EIXO)
						For nI := 1 to TQ1->TQ1_QTDPNE
							nPosSusp := aSCAN(_aESTSTZ,{|x| x[7] == (cTRBP)->CODBEM .And.;
							x[6] == &('TQ1->TQ1_LOCPN'+AllTrim(Str( If(nI==10,0,nI) )))})
							If !Empty((cTRBP)->OK) .And. nPosSusp > 0
								_aESTSTZ[nPosSusp][8] := (cTRBP)->KMSUSP
							ElseIf nPosSusp > 0
								_aESTSTZ[nPosSusp][8] := 0
							EndIf
						Next
					EndIf
					dbSkip()
				EndDo
			EndIf
			(cTRBP)->(dbSkip())
		EndDo
	Else
		For nI := 1 To Len(_aESTSTZ)
			_aESTSTZ[nI][8] := 0
		Next nI
	EndIf

	oTmpTbl:Delete()
	//NGDELETRB(cTRBP,cARQTEMP)
	RestArea(aArea)

Return _aESTSTZ
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGBUSCONTHI³ Autor ³In cio Luiz Kolling    ³ Data ³11/11/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Pesquisa lancamento do historico do contador e/ou projeta    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cVBEM     - C¢digo do bem                       - Obrigatorio³±±
±±³          ³dVDATA    - Data da leitura                     - Obrigat¢rio³±±
±±³          ³cHORA     - Hora da leitura                     - Obrigat¢rio³±±
±±³          ³nTIPOC    - Tipo do contador ( 1/2 )            - Obrigat¢rio³±±
±±³          ³lVPROJ    - Projeta contadores                  - Nao Obrig. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³vRETOR    {Contador,dt.leitura,v.dia,acumulado,hora,endereco}³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGBUSCONTHI(cVBEM,dVDTA,cHOR,nTIPOC,lVPROJ)
	Local vRETOR := {}
	Local vARQAC := If(nTIPOC = 1,{'STP','stp->tp_filial','stp->tp_codbem',;
	'stp->tp_dtleitu','stp->tp_hora',;
	'stp->tp_poscont','stp->tp_vardia',;
	'stp->tp_acumcon'},{'TPP','tpp->tpp_filial',;
	'tpp->tpp_codbem','tpp->tpp_dtleit',;
	'tpp->tpp_hora','tpp->tpp_poscon',;
	'tpp->tpp_vardia','tpp->tpp_acumco'})

	Private nCONTAA := 0,nVARDIAA := 0,nACUMULA := 0
	Private nCONTAB := 0,nVARDIAB := 0,nACUMULB := 0
	Private nCONTAC := 0,nVARDIAC := 0,nACUMULC := 0
	Private cHORAA  := "  :  ",cHORAB := cHORAA,cHORAC := cHORAA
	Private dDATAA  := Ctod("  /  /  "),dDATAB := dDATAA,dDATAC := dDATAA

	lPROJ   := If(lVPROJ = NIL,.F.,lVPROJ)
	nTIPOC  := If(Empty(nTIPOC) .Or. nTIPOC = NIL,1,nTIPOC)
	cTIPOC  := If(nTIPOC = 1,' 1 ',' 2 ')
	dVDATA  := dVDTA
	cHORA   := cHOR

	nRECSTP := 0
	NGDBAREAORDE(vARQAC[1],5)
	dbSeek(xFilial(vARQAC[1])+cVBEM+Dtos(dVDATA),.T.)
	If !Eof()
		If &(vARQAC[2]) = xfilial(vARQAC[1]) .And. &(vARQAC[3]) = cVBEM
			If (&(vARQAC[4]) <= dVDATA .And. &(vARQAC[5]) <= cHORA)
				While !Eof() .And. &(vARQAC[2]) = xfilial(vARQAC[1]) .And.;
				&(vARQAC[3]) = cVBEM
					If &(vARQAC[4]) <= dVDATA .And. &(vARQAC[5]) <= cHORA
						nRECSTP := Recno()
					Endif
					dbSkip()
				End
			Else
				While !Bof() .And. &(vARQAC[2]) = xfilial(vARQAC[1]) .And.;
				&(vARQAC[3]) = cVBEM
					If  &(vARQAC[4]) <= dVDATA
						If &(vARQAC[4]) < dVDATA
							nRECSTP := Recno()
							Exit
						ElseIf &(vARQAC[4]) = dVDATA .And. cHORA <= &(vARQAC[5])
							nRECSTP := Recno()
							Exit
						Endif
					ElseIf &(vARQAC[4]) >= dVDATA
						nRECSTP := Recno()
						Exit
					Endif
					dbSkip(-1)
				End
			Endif
		Else
			dbSkip(-1)
			If !Bof() .And. &(vARQAC[2]) = xfilial(vARQAC[1]) .And. &(vARQAC[3]) <> cVBEM
				dbSkip(-1)
			Endif
			If &(vARQAC[2]) = xfilial(vARQAC[1]) .And. &(vARQAC[3]) = cVBEM
				While !Bof() .And. &(vARQAC[2]) = xfilial(vARQAC[1]) .And.;
				&(vARQAC[3]) = cVBEM
					If (&(vARQAC[4]) <= dVDATA .And. &(vARQAC[5]) <= cHORA) .Or.;
					(dVDATA >= &(vARQAC[4]) .And. cHORA <= &(vARQAC[5]))
						nRECSTP := Recno()
						Exit
					Endif
					dbSkip(-1)
				End
			Endif
		Endif
	Else
		dbSkip(-1)
		If !Bof() .And. &(vARQAC[2]) = xfilial(vARQAC[1]) .And. &(vARQAC[3]) <> cVBEM
			dbSkip(-1)
		Endif
		If &(vARQAC[2]) = xfilial(vARQAC[1]) .And. &(vARQAC[3]) = cVBEM
			While !Bof() .And. &(vARQAC[2]) = xfilial(vARQAC[1]) .And.;
			&(vARQAC[3]) = cVBEM
				If (&(vARQAC[4]) <= dVDATA .And. &(vARQAC[5]) <= cHORA) .Or.;
				(dVDATA >= &(vARQAC[4]) .And. cHORA <= &(vARQAC[5]))
					nRECSTP := Recno()
					Exit
				Endif
				dbSkip(-1)
			End
		Endif
	Endif

	If nRECSTP > 0
		nHORA24 := Htom("24:00")
		nHORAVI := Htom(cHORA)

		dbSelectArea(vARQAC[1])
		Dbgoto(nRECSTP)
		If &(vARQAC[2]) = xfilial(vARQAC[1]) .And. &(vARQAC[3]) = cVBEM
			nCONTAB  := &(vARQAC[6])
			dDATAB   := &(vARQAC[4])
			nVARDIAB := &(vARQAC[7])
			nACUMULB := &(vARQAC[8])
			cHORAB   := &(vARQAC[5])
			dbSkip(-1)
			If !Bof() .And. &(vARQAC[2]) = xfilial(vARQAC[1]) .And. &(vARQAC[3]) = cVBEM
				nCONTAA  := &(vARQAC[6])
				dDATAA   := &(vARQAC[4])
				nVARDIAA := &(vARQAC[7])
				nACUMULA := &(vARQAC[8])
				cHORAA   := &(vARQAC[5])
			Endif
			Dbgoto(nRECSTP)
			dbSkip()
			If !Bof() .And. &(vARQAC[2]) = xfilial(vARQAC[1]) .And. &(vARQAC[3]) = cVBEM
				nCONTAC  := &(vARQAC[6])
				dDATAC   := &(vARQAC[4])
				nVARDIAC := &(vARQAC[7])
				nACUMULC := &(vARQAC[8])
				cHORAC   := &(vARQAC[5])
			Endif
			Dbgoto(nRECSTP)
		Endif

		nHORAVB := Htom(cHORAB)

		If dDATAB = dVDATA .And. cHORAB = cHORA
			vRETOR   := {nCONTAB,dDATAB,nVARDIAB,nACUMULB,cHORAB,nRECSTP,.F.}

		ElseIf dDATAB = dVDATA
			If lPROJ
				cPARFI := "S"

				If nACUMULA = 0 .And. nACUMULC = 0
					vRETOR := {If(cHORA < cHORAB,nCONTAB-nVARDIAB,nCONTAB+nVARDIAB),;
					dVDATA,nVARDIAB,;
					(cHORA < cHORAB,nACUMULF-nVARDIAB,nACUMULB+nVARDIAB),;
					cHORA,nRECSTP,.T.}

				ElseIf nACUMULA = 0 .And. nACUMULC > 0

					If cHORA < cHORAB
						vRETOR := {nCONTAB-nVARDIAB,dVDATA,nVARDIAB,;
						nACUMULB-nVARDIAB,cHORA,nRECSTP,.T.}
					Else
						vRETOR := NGBUSTPIN1()
					Endif

				ElseIf nACUMULA > 0 .And. nACUMULC = 0

					If cHORA > cHORAB
						vRETOR := {nCONTAB+nVARDIAB,dVDATA,nVARDIAB,nACUMULB+nVARDIAB,;
						cHORA,nRECSTP,.T.}
					Else
						vRETOR := NGBUSTPIN2()
					Endif

				ElseIf nACUMULA > 0 .And. nACUMULC > 0

					If cHORA < cHORAB
						vRETOR := NGBUSTPIN2()
					Else
						vRETOR := NGBUSTPIN1()
					Endif
				Endif
			Else
				vRETOR   := {nCONTAB,dDATAB,nVARDIAB,nACUMULB,cHORAB,nRECSTP,.T.}
			Endif

		ElseIf dDATAB > dVDATA
			If lPROJ
				cPARFI := "S"
				If nACUMULA > 0
					nDIFAC := nACUMULB-nACUMULA
					If nDIFAC > 0
						// CALCULA A VARIACAO DIA DO PERIODO
						nDIFDV   := (dDATAB-dDATAA)-1
						nDIFDV   := If(nDIFDV < 0,0,nDIFDV)
						nHORADV  := nDIFDV * nHORA24
						nHORAVA  := Htom(cHORAA)
						cTOTHOV  := Mtoh((nHORA24-nHORAVA)+nHORADV+nHORAVB)
						nPOSDOI  := At(":",cTOTHOV)
						cHORACV  := Substr(cTOTHOV,1,nPOSDOI-1)+"."+Substr(cTOTHOV,nPOSDOI+1,2)
						nHORACV  := Val(cHORACV)

						nVARDPER := nDIFAC/nHORACV

						// CALCULA A QUANTIDADE DE HORAS ENTRE HORA INFORMADA x STP

						nDIFDIN  := (dDATAB-dVDATA)-1
						nHORADI  := nDIFDIN * nHORA24
						nHORAIN  := Htom(cHORA)
						nHORAIB  := Htom(cHORAB)
						cTOTHOI  := Mtoh((nHORA24-nHORAIN)+nHORAIB+nHORADI)
						nPOSDOI  := At(":",cTOTHOI)
						cHORACI  := Substr(cTOTHOI,1,nPOSDOI-1)+"."+Substr(cTOTHOI,nPOSDOI+1,2)
						nHORACI  := Val(cHORACI)

						nDECREME := nVARDPER * nHORACI

						vRETOR   := {Int(nCONTAB-nDECREME),dVDATA,nVARDPER,;
						Int(nACUMULB-nDECREME),cHORA,nRECSTP,.T.}
					Else
						vRETOR   := {nCONTAB,dVDATA,nVARDIAB,nACUMULB,cHORA,nRECSTP,.T.}
					Endif
				Else
					nDECREME := (dDATAB - dVDATA) * nVARDIAB
					nCONTAF  := nCONTAB-nDECREME
					nACUMULF := nACUMULB - nDECREME

					nCONTAF  := If(nCONTAF < 0,0,nCONTAF)
					nACUMULF := If(nACUMULF < 0,0,nACUMULF)

					vRETOR   := {nCONTAF,dVDATA,nVARDIAB,nACUMULF,cHORA,nRECSTP,.T.}
				Endif
			Else
				vRETOR   := {nCONTAB,dVDATA,nVARDIAB,nACUMULB,cHORA,nRECSTP,.T.}
			Endif

		ElseIf dDATAB < dVDATA
			If lPROJ
				cPARFI   := "S"
				nDECREME := (dVDATA-dDATAB) * nVARDIAB
				nCONTAF  := nCONTAB+nDECREME
				nACUMULF := nACUMULB + nDECREME
				vRETOR   := {nCONTAF,dVDATA,nVARDIAB,nACUMULF,cHORA,nRECSTP,.T.}
			Else
				vRETOR   := {nCONTAB,dDATAB,nVARDIAB,nACUMULB,cHORAB,nRECSTP,.T.}
			Endif
		Endif
	Else
		vRETOR := {0,CTOD("  /  /  "),0,0,"  :  ",0,.F.}
	Endif
Return vRETOR
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGBUSTPIN1³ Autor ³In cio Luiz Kolling    ³ Data ³11/11/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Projeta contadores quando nACUMULA = 0 e nACUMULC > 0 e     ³±±
±±³          ³e cHORA < cHORAB ou quando nACUMULA > 0 e nACUMULC > 0 e    ³±±
±±³          ³e cHORA > cHORAB                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³vINRET {Cont.,dt.leitura,v.dia,acumulado,hora,end.,projetou}³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function NGBUSTPIN1()
	Local vINRET := {},nDIFAC := nACUMULC-nACUMULB
	If nDIFAC > 0
		// CALCULA A VARIACAO DIA DO PERIODO
		nHORAVC  := Htom(cHORAC)
		nDIFDV   := (dDATAC-dDATAB)-1
		nDIFDV   := If(nDIFDV < 0,0,nDIFDV)
		nHORADV  := nDIFDV * nHORA24
		nHORACV  := If(dDATAC = dDATAB,(nHORAVC-nHORAVB),;
		(nHORA24-nHORAVB)+nHORADV+nHORAVC)
		nVARDPER := nDIFAC/nHORACV

		// CALCULA INCREMENTO

		nDIFDV   := (dVDATA-dDATAB)-1
		nDIFDV   := If(nDIFDV < 0,0,nDIFDV)
		nHORADV  := nDIFDV * nHORA24
		nHORACI  := (nHORAVI-nHORAVB)+nHORADV

		vINRET   := {Int(nCONTAB+(nVARDPER * nHORACI)),;
		dVDATA,nVARDPER,Int(nACUMULB+(nVARDPER * nHORACI)),;
		cHORA,nRECSTP,.T.}
	Else
		vINRET := {nCONTAB,dVDATA,nVARDIAB,nACUMULB,cHORA,nRECSTP,.T.}
	Endif
Return vINRET
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGBUSTPIN2³ Autor ³In cio Luiz Kolling    ³ Data ³11/11/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Projeta contadores quando nACUMULA > 0 e nACUMULC = 0 e     ³±±
±±³          ³e cHORA > cHORAB ou quando nACUMULA > 0 e nACUMULC > 0 e    ³±±
±±³          ³e cHORA < cHORAB                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³vINRET {Cont.,dt.leitura,v.dia,acumulado,hora,end.,projetou}³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function NGBUSTPIN2()
	Local vINRET := {},nDIFAC := nACUMULB-nACUMULA
	If nDIFAC > 0

		// CALCULA A VARIACAO DIA DO PERIODO
		nHORAVA  := Htom(cHORAA)
		nDIFDV   := (dDATAB-dDATAA)-1
		nDIFDV   := If(nDIFDV < 0,0,nDIFDV)
		nHORADV  := nDIFDV * nHORA24
		nHORACV  := If(dDATAA = dDATAB,(nHORAVB-nHORAVA),;
		(nHORA24-nHORAVA)+nHORADV+nHORAVB)
		nVARDPER := nDIFAC/nHORACV

		// CALCULA INCREMENTO
		nDIFDV   := (dVDATA-dDATAB)-1
		nDIFDV   := If(nDIFDV < 0,0,nDIFDV)
		nHORADV  := nDIFDV * nHORA24
		nHORACI  := (nHORAVB-nHORAVI)+nHORADV
		vINRET   := {Int(nCONTAB-(nVARDPER * nHORACI)),;
		dVDATA,nVARDPER,Int(nACUMULB-(nVARDPER * nHORACI)),;
		cHORA,nRECSTP,.T.}
	Else
		vINRET := {nCONTAB,dVDATA,nVARDIAB,nACUMULB,cHORA,nRECSTP,.T.}
	Endif
Return vINRET
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGACOPCONT ³ Autor ³Inacio Luiz Kolling   ³ Data ³01/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consistencia do tipo do contador                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cVBTCont - Tipo do contador (1...2)           - Obrigatorio ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³.F.,.T.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³NGACOPLAD                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGACOPCONT(nVBTCONT)
	If nVBTCONT >= 1 .And. nVBTCONT <= 2
	Else
		MsgInfo(STR0111+CRLF+CRLF+STR0112+" 1 "+STR0086+" 2",STR0050)
		// Tipo de contador invalido .. Valores validos ... ou
		Return .F.
	Endif
Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NGCONTAP  ³ Autor ³ Evaldo Cevinscki Jr. ³ Data ³12/11/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Checa contador informado em relacao ao anterior e posterior.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMNT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGCONTAP(cBemF, cDtCon, cHrCon, nTipOc, cFilBemF)

	Local aAreaSTP   := GetArea()
	Local nConAnt    := 0
	Local nConPos    := 0
	Local nVira      := 0
	Local nConACU    := 0
	Local cTipLanAnt := " "
	Local cTipLanPos := " "
	Local lVira      := .T.
	Local dDtAnt     := CtoD("  /  /  ")
	Local cHrAnt     := "  :  "
	Local dDtPos     := CtoD("  /  /  ")
	Local cHrPos     := "  :  "
	Local lIdentico  := .F.
	Local nAcumCon   := 0
	Local vArqDia    := {}
	Local cPostoAnte := ''
	Local cPostoPos  := ''
	Local cLojaAnte  := ''
	Local cLojaPos   := ''
	Local cFilCons   := ''

	Private aConts   := {}

	Default cFilBemF := ''

	If nTipOc = Nil
		nTipOc := 1
	EndIf

	vARQDIA := IIf(nTIPOC = 1, {'STP','STP->TP_FILIAL','STP->TP_CODBEM','STP->TP_DTLEITU','STP->TP_HORA','STP->TP_TIPOLAN',;
								'STP->TP_POSCONT','STP->TP_VIRACON','STP->TP_ACUMCON',;
								'TP_CODBEM+DTOS(TP_DTLEITU)+TP_HORA','TP_FILIAL+TP_CODBEM+DTOS(TP_DTLEITU)+TP_HORA'},;
								{'TPP','TPP->TPP_FILIAL','TPP->TPP_CODBEM','TPP->TPP_DTLEIT','TPP->TPP_HORA','TPP->TPP_TIPOLA',;
								'TPP->TPP_POSCON','TPP->TPP_VIRACO','TPP->TPP_ACUMCO',;
								'TPP_CODBEM+DTOS(TPP_DTLEIT)+TPP_HORA','TPP_FILIAL+TPP_CODBEM+DTOS(TPP_DTLEIT)+TPP_HORA'})

	If (IsInCallStack("MNTA655") .Or. IsInCallStack("MNTA656")).And. !Empty(cFilBemF)

		dbSelectArea(vARQDIA[1])
		dbSetOrder(5)
		dbSeek(cFilBemF + cBemF + cDtCon + cHrCon, .T.)
		//Deverá usar essa variavel para comparação dos registros, pois caso a chamada seja do MNTA655/656 e a filial cFilBemF esteja marcada
		//o bem poderá estar numa filial diferente do posto, e na hora de fazer a comparação "&(vARQDIA[2]) == xFilial(vARQDIA[1]" está errada,
		//pois não considera a parametrização acima (Chamada via MNTA655/MNTA656 E cFilBemF preenchido).
		//Dessa forma o cFilCons estará sempre preenchido com a informações correta.
		//SS: 027181
		cFilCons := cFilBemF
	Else
		dbSelectArea(vARQDIA[1])
		dbSetOrder(5)
		dbSeek(IIF(!Empty(cFilBemF), cFilBemF, xFilial(vARQDIA[1])) + cBemF + cDtCon + cHrCon, .T.)
		cFilCons := IIF(!Empty(cFilBemF), cFilBemF, xFilial(vARQDIA[1]))
	EndIf

	If !EoF()
		If &(vARQDIA[3]) == cBemF .And. &(vARQDIA[2]) == cFilCons
			If STOD(cDtCon) == &(vARQDIA[4]) .And. cHrCon == &(vARQDIA[5])

				If &(vARQDIA[6]) == "A"
					lIdentico := .T.
					cTipLanPos := &(vARQDIA[6])
				EndIf

				dbSkip()
			EndIf

			If &(vARQDIA[3]) == cBemF .And. &(vARQDIA[2]) == cFilCons .And.;
			   (NgBlCont() .Or. &(vARQDIA[6]) == "A")// Se o parâmetro MV_NGLANEX estiver habilitado, carrega apenas registro do tipo Abastecimento
				aRetorno := {}

				If ExistBlock("NGUTILF")
					aRetorno   := ExecBlock("NGUTILF", .F., .F., {cBemF, STOD(cDtCon), cHrCon})
				EndIf

				If Len(aRetorno) > 0
					nConPos    := aRetorno[1][1]
					cTipLanPos := aRetorno[1][2]
					dDtPos     := aRetorno[1][3]
					cHrPos     := aRetorno[1][4]
				Else
					nConACU    := &(vARQDIA[9])
					nConPos    := &(vARQDIA[7])
					cTipLanPos := &(vARQDIA[6])
					dDtPos     := &(vARQDIA[4])
					cHrPos     := &(vARQDIA[5])
				EndIf

				If lVira
					nVira := &(vARQDIA[8])
					lVira := .F.
				EndIf

			EndIf
		EndIf
	EndIf

	If !BoF()
		dbSkip(-1)

		If lIdentico
			dbSkip(-1)
		EndIf

		nAcumCon := &(vARQDIA[7])

		While !BoF() .And. &(vARQDIA[3]) == cBemF .And. &(vARQDIA[2]) == cFilCons .And. &(vARQDIA[7]) == nAcumCon .And.;
		      (NgBlCont() .Or. &(vARQDIA[6]) == "A")// Se o parâmetro MV_NGLANEX estiver habilitado, carrega apenas registro do tipo Abastecimento

			nConACU    := &(vARQDIA[9])
			nConAnt    := &(vARQDIA[7])
			cTipLanAnt := &(vARQDIA[6])
			dDtAnt     := &(vARQDIA[4])
			cHrAnt     := &(vARQDIA[5])

			If lVira
				nVira := &(vARQDIA[8])
			EndIf

			If cTipLanAnt == "A"
				Exit
			Else
				dbSkip(-1)
			EndIf

		End

	EndIf

	cQry := GetNextAlias()
	cQuery := " SELECT TQN_DTABAS, TQN_HRABAS, TQN_POSTO, TQN_LOJA "
	cQuery += " FROM " + RetSQLName("TQN")
	cQuery += " WHERE TQN_FROTA  = '"+cBemF+"' "
	cQuery += " AND   D_E_L_E_T_ <> '*' AND "
	cQuery += "       (TQN_DTABAS = '" + DTOS(dDtAnt) + "'"
	cQuery += " AND   TQN_HRABAS = '" + cHrAnt + "') OR "
	cQuery += "       (TQN_DTABAS = '" + DTOS(dDtPos) + "'"
	cQuery += " AND   TQN_HRABAS = '" + cHrPos + "') "
	cQuery += " ORDER BY TQN_DTABAS, TQN_HRABAS "
	cQuery := ChangeQuery(cQuery)

	DbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery), cQry, .F., .T.)

	While !Eof()
		If (cQry)->TQN_DTABAS+(cQry)->TQN_HRABAS == DTOS(dDtAnt)+cHrAnt
			cPostoAnte := (cQry)->TQN_POSTO
			cLojaAnte  := (cQry)->TQN_LOJA
		ElseIf (cQry)->TQN_DTABAS+(cQry)->TQN_HRABAS == DTOS(dDtPos)+cHrPos
			cPostoPos  := (cQry)->TQN_POSTO
			cLojaPos   := (cQry)->TQN_LOJA
		EndIf

		dbSkip()
	End

	(cQry)->(dbCloseArea())

	aConts := {nConAnt,nConPos,cTipLanPos,cTipLanAnt,nConAnt,cTipLanAnt,nVira,dDtPos,cHrPos,dDtAnt,cHrAnt,cPostoAnte,cLojaAnte,cPostoPos,cLojaPos,nConACU}
	RestArea(aAreaSTP)

Return aConts
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NGCONTPER ³ Autor ³ Evaldo Cevinscki Jr. ³ Data ³12/11/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Calcula o Km percorrido entre dois abastecimentos.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMNT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGCONTPER(cBemF,cDtCon,cHrCon)
	Local nConAnt := 0, nContAtu := 0

	cBemF := cBemF + Space(Len(ST9->T9_CODBEM)-Len(cBemF))
	dbSelectArea("STP")
	dbSetOrder(9)
	dbSeek(cBemF+cDtCon+cHrCon,.T.)
	While !Eof() .And. STP->TP_CODBEM == cBemF .And. STP->TP_DTLEITU == StoD(cDtCon) .And. STP->TP_HORA == cHrCon
		If (STP->TP_TIPOLAN == 'A' .Or. STP->TP_TIPOLAN == 'I' )
			nContAtu := STP->TP_ACUMCON
			Exit
		EndIf
		dbSelectArea("STP")
		dbSkip()
	End
	If !Eof() .And. STP->TP_CODBEM == cBemF
		If !Bof()
			dbSkip(-1)
		EndIf
		While !Bof()
			If STP->TP_CODBEM == cBemF
				If (STP->TP_TIPOLAN == 'A' .Or. STP->TP_TIPOLAN == 'I' )
					nConAnt := STP->TP_ACUMCON
					Exit
				EndIf
			Else
				Exit
			EndIf
			dbSelectArea("STP")
			dbSkip(-1)
		End
	EndIf

	nKm := nContAtu - nConAnt

Return nKm
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NGSTPALT  ³ Autor ³ Evaldo Cevinscki Jr. ³ Data ³07/03/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Diminui 1 minuto de um lancamento de historico de contador. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Para abastecimentos com a mesma data e hora de um lancamen-³±±
±±³			 ³ to de Implantacao,Virada ou Quebra diminui 1 minuto.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGSTPALT(cFilSTP,cBemSTP,dDtSTP,cHrSTP)

	dbSelectArea("STP")
	Dbsetorder(5)
	If dbSeek(cFilSTP+cBemSTP+DTOS(dDtSTP)+cHrSTP)

		dDtLei := STP->TP_DTLEITU
		cHoLei := STP->TP_HORA
		nConta := STP->TP_POSCONT
		nAcumu := STP->TP_ACUMCON
		nVardi := STP->TP_VARDIA
		nVarCo := STP->TP_VIRACON

		lGrava := .T.
		If dDtLei = STP->TP_DTLEITU
			cHoEnt := NGSOMAHCAR('00:01',cHoLei)
			dDtEnt := dDtLei
			nHora := Val(SubStr(STP->TP_HORA,1,2))
			nMinu := Val(SubStr(STP->TP_HORA,4,2))
			nMFim := nMinu - 1
			If nMFim < 0
				nHora --
				nMFim := 59
			Endif
			If nHora = -1 //trata hr-> 00:00
				nHora := 23
				dDtEnt := dDtEnt-1
			EndIf
			cHoEnt := StrZero(nHora,2)+":"+StrZero(nMFim,2)
		Endif

		nRecno := Recno()
		dbSkip(-1)
		If !Bof() .And. STP->TP_CODBEM == cBemSTP .And. STP->TP_DTLEITU == dDtEnt .And. STP->TP_HORA == cHoEnt
			lGrava := .F.
		EndIf

		If lGrava
			DbGoTo(nRecno)
			Reclock("STP",.F.)
			STP->TP_DTLEITU := dDtEnt
			STP->TP_HORA    := cHoEnt
			MsUnLock("STP")
		Endif
	Endif

Return lGrava
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ NGPCONTPE³ Autor ³ Elisangela Costa      ³ Data ³ 31/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Procura o contador acumulado na data do parametro          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametro³ cCODBEMP - Codigo do bem                                   ³±±
±±³          ³ dDATAP   - Data do periodo                                 ³±±
±±³          ³ cTIPOC   - Tipo do contador (1-Contador 1, 2-Contador 2)   ³±±
±±³          ³ lPRIP    - Indica se pega o primeiro ou ultimo registro da ³±±
±±³          ³            do parametro (.T. - primeiro parecido ou .F.    ³±±
±±³          ³            ultimo lancamento da data do parametro)         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function NGPCONTPE(cCODBEMP,dDATAP,cTIPOC,lPRIP)

	Local vARQUI := If(cTIPOC = 1,{'STP','stp->tp_filial','stp->tp_codbem',;
	'stp->tp_dtleitu','stp->tp_hora','stp->tp_poscont','stp->tp_acumcon'},;
	{'TPP','tpp->tpp_filial','tpp->tpp_codbem',;
	'tpp->tpp_dtleit','tpp->tpp_hora','tpp->tpp_poscon','tpp->tpp_acumco'})

	Local vCONTA := {0,0,Ctod('  /  /  '),Space(5)}

	dbSelectArea(vARQUI[1])
	dbSetOrder(5)
	dbSeek(xFilial(vARQUI[1])+cCODBEMP+DTOS(dDATAP),.T.)
	If Eof()
		dbSkip(-1)
	Else
		If !Bof() .And. &(vARQUI[2]) = xFILIAL(vARQUI[1]) .And. &(vARQUI[3]) <> cCODBEMP
			dbSkip(-1)
		Endif
	EndIf

	If !Bof() .And. &(vARQUI[2]) = xFILIAL(vARQUI[1]) .And. &(vARQUI[3]) = cCODBEMP

		If lPRIP
			vCONTA := {&(vARQUI[6]),&(vARQUI[7]),&(vARQUI[4]),&(vARQUI[5])}
		Else
			dDATAHIS := &(vARQUI[4])
			While !Eof() .And. &(vARQUI[2]) = xFILIAL(vARQUI[1]) .And. &(vARQUI[3]) = cCODBEMP;
			.And. &(vARQUI[4]) = dDATAHIS

				vCONTA := {&(vARQUI[6]),&(vARQUI[7]),&(vARQUI[4]),&(vARQUI[5])}

				dbSelectArea(vARQUI[1])
				dbSkip()
			End
		EndIf

	EndIf

Return vCONTA
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³NGMARKALL ³ Autor ³ Marcos Wagner Junior  ³ Data ³13/04/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Inverte a marcacao total                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³NGUTIL04                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function NGMARKALL()
	Local nRecno := Recno()

	dbSelectarea(cTRBP)
	dbGoTop()
	While !Eof()
		dbSelectArea(cTRBP)
		RecLock(cTRBP,.F.)
		(cTRBP)->OK := Iif(IsMark("OK",cMarca),Space(2),cMarca)
		MsUnLock()
		dbSkip()
	End
	dbGoTo(nRecno)
	lREFRESH := .T.

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} NGTRANSF
Função para buscar filial da último registro de contador

@author Diego de Oliveira
@since 14/11/2016
@version MP11/MP12
@return Nil
/*/
//---------------------------------------------------------------------
Static Function NGTRANSF(cFrota,dData,cHora)

	Local cFilSTP   := ""
	Local cAliasQry := ""
	Local cQuery    := ""
	Local _cGetDB 	:= Upper(TCGetDB()) //Obtém qual o Banco de Dados corrente

	//Cria query que pega o primeiro registro do bem sem STP de inclusão
	If AllTrim(_cGetDB) $ "ORACLE/MYSQL"
		cAliasQry := GetNextAlias()
		cQuery := " SELECT TP_FILIAL,TP_CODBEM,TP_TIPOLAN,TP_DTLEITU,TP_HORA,TP_POSCONT,TP_ACUMCON "
		cQuery += " FROM (SELECT * FROM " + RetSQLName("STP") + " STP "
		cQuery += " WHERE TP_CODBEM = " + ValToSQL(cFROTA)
		cQuery += " 	AND TP_DTLEITU   < " + DtoS(dData)
		cQuery += " 		AND D_E_L_E_T_ = ' ') "
		If AllTrim(_cGetDB) == "ORACLE"
			cQuery += " 			WHERE ROWNUM < 2 "
		Else
			cQuery += " 			LIMIT 1 "
		EndIf
		cQuery += " ORDER BY TP_DTLEITU || TP_HORA DESC "

		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)

	Else //Caso não seja ORACLE/MYSQL, utiliza comando TOP 1

		cAliasQry := GetNextAlias()
		cQuery    := " SELECT TOP 1 TP_FILIAL,TP_CODBEM,TP_TIPOLAN,TP_DTLEITU,TP_HORA,TP_POSCONT,TP_ACUMCON "
		cQuery    += " FROM " + RetSQLName("STP")
		cQuery    += " WHERE TP_CODBEM     = '"+cFROTA+"' "
		cQuery    += " 		AND D_E_L_E_T_   <>'*' "
		cQuery 	  += " 			AND TP_DTLEITU   < " + DtoS(dData)
		cQuery    += " ORDER BY TP_DTLEITU || TP_HORA DESC "

		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

	EndIf

	While !EoF()

		//Atribui a filial do registro encontrado
		cFilSTP := (cAliasQry)->TP_FILIAL
		Exit

	End

	(cALIASQRY)->( dbCloseArea() )

Return cFilSTP

//----------------------------------------------------------------
/*/{Protheus.doc} NGACERMANS()
Atualiza a manutencao padrao e/ou a ser substituida.

@author Inacio Luiz Kolling
@since 25/05/2011

@param cCBem: Código do bem (obrigatório)
@param cServ: Código do seviço (obrigatório)
@param cSeq: Sequencias da manutencao (obrigatório)
@param dDulM: Data da ultima manutenção (não obrigatório)
@param nCoAm: Acumulado do ultima manutenção (não obrigatório)

/*/
//----------------------------------------------------------------
Function NGACERMANS(cCBem,cServ,cSeq,dDulM,nCoAM,cFila)

	Local nFl := 0

	vStrSubs := NGMANCASCATA(cCBem,cServ,cSeq)

	For nFl := 1 To Len(vStrSubs)
		cSeqS  := vStrSubs[nFl]
		NGACEPROCMAN(cCBem,cServ,cSeqS,dDulM,nCoAM,cFila)
	Next nFl

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NGACERMANSUB³ Autor ³Inacio Luiz Kolling    ³ Data ³25/05/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualiza a manutencao padrao e/ou a ser substituida           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cCBem - Codigo do bem                            - Obrigatorio³±±
±±³          ³cServ - Codigo do sevico                         - Obrigatorio³±±
±±³          ³cSeq  - Sequencias da manutencao                 - Obrigatorio³±±
±±³          ³dDulM - Data da ultima manutencao                - Nao Obrig. ³±±
±±³          ³nCoAm - Acumulado do ultima manutencao           - Nao Obrig. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ NGACERTOMANU,NGACERMANSUB                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGACEPROCMAN(cCBem,cServ,cSeq,dDulM,nCoAM,cFila)

	Local cFilASTJ := NGTROCAFILI("STJ",cFilA),cAliasQry := GetNextAlias()
	Local cFilASTP  := NGTROCAFILI("STP",cFilA)

	If NGIFDBSEEK("STF",cCBem+cServ+cSeq,1,.F.) .And. STF->TF_ATIVO = "S"
		cQuery := " SELECT TJ_DTULTMA,TJ_DTMRFIM,TJ_HOMRFIM,TJ_COULTMA,TJ_HORACO1,TJ_HORACO2 FROM "+RetSqlName("STJ")
		cQuery += " WHERE TJ_FILIAL = '" + cFilASTJ + "' AND TJ_CODBEM  = '" + cCBem + "' AND TJ_SERVICO = '" + cServ + "' AND "
		cQuery += " TJ_SEQRELA = '" + cSeq + "' AND  TJ_SITUACA =  'L' AND  TJ_TERMINO = 'S' AND TJ_TIPOOS = 'B' AND "
		cQuery += "  D_E_L_E_T_ <> '*'"
		cQuery += " ORDER BY TJ_DTMRFIM||TJ_HOMRFIM DESC "
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
		DbSelectArea("STF")
		RecLock("STF",.F.)
		If !Eof() .And. !Empty((cAliasQry)->TJ_DTMRFIM)
			If STF->TF_TIPACOM <> "T"
				nTipoC     := If(STF->TF_TIPACOM = "S",2,1)
				cFilASTP := If(nTipoC = 1,cFilASTP,NGTROCAFILI("TPP",cFilA))
				dDataA  := (cAliasQry)->TJ_DTMRFIM
				HoraA  := If(nTipoC = 1,(cAliasQry)->TJ_HORACO1,(cAliasQry)->TJ_HORACO2)
				vRetHist := NGACUMEHIS(cCBem,Stod(dDataA),HoraA,nTipoC,"E",cFilASTP)
				If !Empty(vRetHist[2])
					STF->TF_CONMANU := vRetHist[2]
				EndIf
			EndIf
			If dDulM = NIL
				STF->TF_DTULTMA := Stod((cAliasQry)->TJ_DTMRFIM)
			Else
				If Stod((cAliasQry)->TJ_DTMRFIM) < dDulM   // = E HORA?????
					STF->TF_DTULTMA := Stod((cAliasQry)->TJ_DTMRFIM)
				EndIf
			EndIf
		Else
			STF->TF_DTULTMA := If(dDulM = NIL,STJ->TJ_DTULTMA,dDulM)
			STF->TF_CONMANU := If(nCoAM = NIL,STJ->TJ_COULTMA,nCoAM)
		EndIf
		DbSelectArea("STF")
		STF->(MsUnLock())
		(cAliasQry)->(DbCloseArea())
	EndIf

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} NGPACONT
Pesquisa e atualiza o contador nas tabelas relacionadas

@param cBem: bem a ser pesquisado na tabela
@param dData: Data do registro a ser alterado
@param cHora: Hora do registro a ser alterado
@param cCont: Valor novo do contador
@param TpAcumcon: Contador acumulado da STP (utilizado para consistência da ST9)
@author Wexlei Silveira
@since 13/07/2016
@version P11
@return
/*/
//---------------------------------------------------------------------
Function NGPACONT(cCodBem, dData, cHora, cCont, TpAcumcon)

Local aTabelas := {}
Local nI := 0

aArea := GetArea()

aAdd(aTabelas, {"TQN", "TPN", "ST9", "STJ", "STS", "STW", "STY", "STZ",; //Tabelas que deverão ser verificadas
				"TPW", "TQ2", "TQA", "TQB", "TR9", "TTI", "TUZ", "HTJ"})//acumulado ST9 com acumulado da STP

For nI := 1 To Len(aTabelas[1])
	If AliasInDic(aTabelas[1][nI])
		fVerTab(aTabelas[1][nI], cCodBem, dData, cHora, cCont, TpAcumcon)
	EndIf
Next nI

RestArea(aArea)

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fVerTab
Verifica se o bem possui algum registro inserido na tabela

@param cTabela: tabela a ser verificada
@param cBem: bem a ser pesquisado na tabela
@param dData: Data do registro a ser alterado
@param cHora: Hora do registro a ser alterado
@param cCont: Valor novo do contador
@param TpAcumcon: Contador acumulado da STP (utilizado para consistência da ST9)
@author Wexlei Silveira
@since 13/07/2016
@version P11
@return
/*/
//---------------------------------------------------------------------
Function fVerTab(cTabela, cBem, dData, cHora, cCont, TpAcumcon)

    Local aCampos := {}
    Local aAnd    := {}

    dbSelectArea(cTabela)

    If(cTabela == "TQ2") .And. NGSX2MODO("ST9") == "E"
        Aadd(aCampos, {"TQ2_FILIAL", "TQ2_CODBEM", "TQ2_DATATR DTCNT", "TQ2_HORATR HORA"})
        Aadd(aAnd, {"TQ2_POSCON > 0"})
        fUpdCnt(aCampos, "TQ2", cBem, aAnd, "TQ2_POSCON", dData, cHora, cCont)
    ElseIf(cTabela == "HTJ")
        Aadd(aCampos, {"HTJ_FILIAL", "HTJ_CODBEM", "HTJ_DTORIG DTCNT", "HTJ_HRCO1 HORA"})
        Aadd(aAnd, {"HTJ_POSCON > 0"}) // Se for igual a zero, não atualiza a tabela
        fUpdCnt(aCampos, "HTJ", cBem, aAnd, "HTJ_POSCON", dData, cHora, cCont)
    ElseIf(cTabela == "ST9")
        dbSelectArea("ST9")
        dbSetOrder(1)
        If dbSeek(xFilial("ST9") + cBem)
            If(ST9->T9_CONTACU == TpAcumcon)
                RecLock("ST9", .F.)
                ST9->T9_POSCONT := cCont
            EndIf
        EndIf
    ElseIf(cTabela == "STJ")
        Aadd(aCampos, {"TJ_FILIAL", "TJ_CODBEM", "TJ_TERMINO", "TJ_DTMRFIM DTCNT", "TJ_HOMRFIM HORA", "TJ_DTORIGI DTCNT2", "TJ_HORACO1 HORA2"})
        Aadd(aAnd, {"TJ_POSCONT > 0", "TJ_SITUACA = 'L'"})
        fUpdCnt(aCampos, "STJ", cBem, aAnd, "TJ_POSCONT", dData, cHora, cCont)
    ElseIf(cTabela == "STS")
        Aadd(aCampos, {"TS_FILIAL", "TS_CODBEM", "TS_DTORIGI DTCNT", "TS_HOPPINI HORA"})
        Aadd(aAnd, {"TS_POSCONT > 0", "TS_SITUACA = 'L'"})
        fUpdCnt(aCampos, "STS", cBem, aAnd, "TS_POSCONT", dData, cHora, cCont)
    ElseIf(cTabela == "STW")
        Aadd(aCampos, {"TW_FILIAL", "TW_CODBEM", "TW_DTORIGI DTCNT", "TW_HORAC1 HORA"})
        fUpdCnt(aCampos, "STW", cBem, , "TW_POSCONT", dData, cHora, cCont)
    ElseIf(cTabela == "STY")
        Aadd(aCampos, {"TY_FILIAL", "TY_CODBEM", "TY_DATAINI DTCNT", "TY_HORAINI HORA"})
        fUpdCnt(aCampos, "STY", cBem, aAnd, "TY_POSFIM1", dData, cHora, cCont)
    ElseIf(cTabela == "STZ")
        Aadd(aCampos, {"TZ_FILIAL", "TZ_CODBEM", "TZ_DATAMOV DTCNT", "TZ_HORACO1 HORA"})
        fUpdCnt(aCampos, "STZ", cBem,, "TZ_POSCONT", dData, cHora, cCont)
    ElseIf(cTabela == "TPN")
        Aadd(aCampos, {"TPN_FILIAL", "TPN_CODBEM", "TPN_DTINIC DTCNT", "TPN_HRINIC HORA"})
        Aadd(aAnd, {"TPN_POSCON > 0"})
        fUpdCnt(aCampos, "TPN", cBem, aAnd, "TPN_POSCON", dData, cHora, cCont)
    ElseIf(cTabela == "TPW")
        Aadd(aCampos, {"TPW_FILIAL", "TPW_CODBEM", "TPW_DTORIG DTCNT", "TPW_HORA HORA"})
        Aadd(aAnd, {"TPW_POSCON > 0"})
        fUpdCnt(aCampos, "TPW", cBem, aAnd, "TPW_POSCON", dData, cHora, cCont)
    ElseIf(cTabela == "TQA")
        Aadd(aCampos, {"TQA_FILIAL", "TQA_CODBEM", "TQA_DTORIG DTCNT", "TQA_HORAC1 HORA"})
        Aadd(aAnd, {"TQA_RETORN = 'S'", "TQA_POSCON > 0"})
        fUpdCnt(aCampos, "TQA", cBem, aAnd, "TQA_POSCON", dData, cHora, cCont)
    ElseIf(cTabela == "TQB")
        Aadd(aCampos, {"TQB_FILIAL", "TQB_CODBEM", "TQB_DTABER DTCNT", "TQB_HOABER HORA"})
        Aadd(aAnd, {"TQB_POSCON > 0"})
        fUpdCnt(aCampos, "TQB", cBem, aAnd, "TQB_POSCON", dData, cHora, cCont)
    ElseIf(cTabela == "TQN")
        Aadd(aCampos, {"TQN_FILIAL", "TQN_FROTA", "TQN_DTABAS DTCNT", "TQN_HRABAS HORA"})
        Aadd(aAnd, {"TQN_HODOM > 0"})
        fUpdCnt(aCampos, "TQN", cBem, aAnd, "TQN_HODOM", dData, cHora, cCont)
    ElseIf(cTabela == "TR9")
        Aadd(aCampos, {"TR9_FILIAL", "TR9_FROTA", "TR9_DTDIGI DTCNT", "TR9_HRDIGI HORA"})
        Aadd(aAnd, {"TR9_KMATU > 0"})
        fUpdCnt(aCampos, "TR9", cBem, aAnd, "TR9_KMATU", dData, cHora, cCont)
    ElseIf(cTabela == "TTI")
        Aadd(aCampos, {"TTI_FILIAL", "TTI_CODVEI", "TTI_DTENT DTCNT", "TTI_HRENT HORA"})
        fUpdCnt(aCampos, "TTI", cBem,,"TTI_POS1EN", dData, cHora, cCont)
    ElseIf(cTabela == "TUZ")
        Aadd(aCampos, {"TUZ_FILIAL", "TUZ_CODBEM", "TUZ_DATAIN DTCNT", "TUZ_HORAIN HORA"})
        Aadd(aAnd, {"TUZ_POSCON > 0"})
        fUpdCnt(aCampos, "TUZ", cBem, aAnd, "TUZ_POSCON", dData, cHora, cCont)
    EndIf

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fUpdCnt
Cria uma query que verifica a existência do registro de histórico do
contador da TRB

@sample
fUpdCnt(aCampos, cTabela, cBem, aAnd, cField, dData, cHora, cCont)

@param aCampos: array de campos do select. Com excessão da filial e do bem, todos os campos devem vir com apelido [Obrigatório]
@param cTabela: nome da tabela do select [Obrigatório]
@param cBem: código do bem a ser filtrado [Obrigatório]
@param aAnd: array com os filtros (AND) do select [não Obrigatório]
@param cField: nome do campo de Posição do contador [Obrigatório]
@param dData: Data do registro a ser alterado
@param cHora: Hora do registro a ser alterado
@param cCont: Valor novo do contador
@author Wexlei Silveira
@since 13/07/2016
@version P11
@return
/*/
//---------------------------------------------------------------------
Static Function fUpdCnt(aCampos, cTabela, cBem, aAnd, cField, dData, cHora, cCont)

    Local cQrySel
    Local cQryUpd
    Local Ni
	Local cAliasVl  := GetNextAlias()

	cQrySel := "SELECT R_E_C_N_O_, "
	cQrySel += If(cTabela == "TQ2", "TQ2_FILORI, TQ2_FILDES, ", "")
	For Ni := 1 to Len(aCampos[1])
		cQrySel += aCampos[1][Ni]//Adiciona os campos que serão trazidos no SELECT
		If(Right(aCampos[1][Ni], 6) == "FILIAL")
			cQrySel += " FILIAL"
		ElseIf(Right(aCampos[1][Ni], 6) == "CODBEM" .Or. Right(aCampos[1][Ni], 6) == "_FROTA" .Or. Right(aCampos[1][Ni], 6) == "CODVEI")
		   cQrySel += " BEM"
		EndIf
		If(Ni < Len(aCampos[1]), cQrySel += ", ", "")//Adiciona a vírgula entre os campos, exceto no último
	Next Ni

	cQrySel += ", " + cField + " POSCON"
	cQrySel += "  FROM " + RetSQLName(cTabela)
	cQrySel += " WHERE " + aCampos[1][2] + " = " + ValToSQL(cBem)

	If(cTabela == "STJ")
		If(aCampos[1,3] == "S")
			cQrySel += "   AND " + StrTran(aCampos[1,6]," DTCNT2","") + " = '" + DToS(dData) + "'"
			cQrySel += "   AND " + StrTran(aCampos[1,7]," HORA2","") + " = '" + cHora + "'"
		Else
			cQrySel += "   AND " + StrTran(aCampos[1,4]," DTCNT","") + " = '" + DToS(dData) + "'"
			cQrySel += "   AND " + StrTran(aCampos[1,5]," HORA","") + " = '" + cHora + "'"
		EndIf
	Else
		cQrySel += "   AND " + StrTran(aCampos[1,3]," DTCNT","") + " = '" + DToS(dData) + "'"
		cQrySel += "   AND " + StrTran(aCampos[1,4]," HORA","") + " = '" + cHora + "'"
	EndIf
	If(!Empty(aAnd))
		For Ni := 1 to Len(aAnd[1])
			cQrySel += "   AND " + aAnd[1][Ni]
		Next Ni
	EndIf
	cQrySel += "   AND D_E_L_E_T_ <> '*'"

	dbUseArea(.T., "TOPCONN", TcGenQry(,, cQrySel), cAliasVl, .F., .T.)

	dbSelectArea(cAliasVl)
	dbGoTop()

	If (cAliasVl)->(!Eof())

		cQryUpd := "UPDATE " + RetSQLName(cTabela)
		cQryUpd += "   SET " + cField + " = " + cValToChar(cCont)
		cQryUpd += " WHERE " + aCampos[1,1] + " = " + ValToSQL(xFilial(cTabela))
		cQryUpd += "   AND " + aCampos[1,2] + " = " + ValToSQL(cBem)
		If(cTabela == "STJ")
			If(aCampos[1,3] == "S")
				cQryUpd += "   AND " + StrTran(aCampos[1,6]," DTCNT2","") + " = '" + DToS(dData) + "'"
				cQryUpd += "   AND " + StrTran(aCampos[1,7]," HORA2","") + " = '" + cHora + "'"
			Else
				cQryUpd += "   AND " + StrTran(aCampos[1,4]," DTCNT","") + " = '" + DToS(dData) + "'"
				cQryUpd += "   AND " + StrTran(aCampos[1,5]," HORA","") + " = '" + cHora + "'"
			EndIf
		Else
			cQryUpd += "   AND " + StrTran(aCampos[1,3]," DTCNT","") + " = '" + DToS(dData) + "'"
			cQryUpd += "   AND " + StrTran(aCampos[1,4]," HORA","") + " = '" + cHora + "'"
		EndIf
		If(!Empty(aAnd))
			For Ni := 1 to Len(aAnd[1])
				cQryUpd += "   AND " + aAnd[1][Ni]
				Next Ni
		EndIf
		cQryUpd += "   AND D_E_L_E_T_ <> '*'"

		If (TCSQLExec(cQryUpd) < 0)
			cErro := TCSQLError()
			MsgError("Ocorreu um erro ao atualizar a tabela " + cTabela + ":" + cValToChar(TCSQLError()))
		EndIf

	EndIf

	(cAliasVl)->(dbCloseArea())

Return
//----------------------------------------------------------------
/*/{Protheus.doc} NGTpCont()
When dos campos de contador que retorna o último contador informado,
considerando Quebra e Virada.

@param cCobBem: Código do bem (não obrigatório)
@param dData: Data do registro que está sendo inserido (não obrigatório)
@param cHora: Hora do registro que está sendo inserido (não obrigatório)
@param nAtuCont: Valor atual do contador (não obrigatório)
@author Wexlei Silveira
@since 10/05/2016

@return nCont
/*/
//----------------------------------------------------------------
Function NGTpCont(cCobBem, dData, cHora, nAtuCont)

	Local nLoop := 0
	Local cTpLanLt := ""
	Local cQuery := ""
	Local nCont := -1
	Local nSizeFil := If(FindFunction("FWSizeFilial"),FwSizeFilial(),Len(SX6->X6_FIL))
	Local cTipoLan := SuperGetMv("MV_NGLANEX",.F.,"-1",Space(nSizeFil)) //Se nao existir, retorna "-1"
	Local cAliasSTP := GetNextAlias()

	aArea := GetArea()

	Default cCobBem := ""
	Default dData := CToD("")
	Default cHora := ""
	Default nAtuCont := 0

	If cTipoLan == "-1" .Or. Empty(Alltrim(cTipoLan))//Se o parâmetro não existir ou estiver vazio, não busca o contador.
		If IsInCallStack("mnta291")
			Return M->TQB_POSCON
		ElseIf Type("M->TJ_POSCONT") != "U"
			Return M->TJ_POSCONT
		Else
			Return 0
		EndIf
	EndIf

	If (IsInCallStack("MNTA400") .Or. IsInCallStack("MNTA435")) .And.;
	   (Type("M->TJ_CODBEM") != "U" .And. Type("M->TJ_DTORIGI") != "U" .And. Type("M->TJ_HORACO1") != "U")
		cCobBem := M->TJ_CODBEM
		dData := IIf(!Empty(M->TJ_DTMRFIM), M->TJ_DTMRFIM, M->TJ_DTORIGI)
		cHora := M->TJ_HORACO1
		nAtuCont := M->TJ_POSCONT
	EndIf

	If cTipoLan != '-1' .And. Len(cTipoLan) > 1// Forma uma lista separada por vírgula dos tipos de contadores a serem listados. Ex.: "A, C"
		For nLoop := 1 to Len(cTipoLan)
			cTpLanLt += SubStr(cTipoLan,nLoop,1)
			cTpLanLt += If(nLoop < Len(cTipoLan), ', ','')
		Next nLoop
	Else
		cTpLanLt := cTipoLan
	EndIf
	//TODO quando for implementado mais de um tipo de contador para o parâmetro MV_NGLANEX,
	//será necessário saber qual tipo de contador (A,C, etc.) deve ser considerado no SELECT abaixo.
	//Provavelmente a variável cTpLanLt deverá conter apenas uma letra, referente ao tipo do contador que será filtrado.
	cQuery := "SELECT TP_POSCONT, TP_DTLEITU, TP_HORA"+;
			"  FROM " + RetSqlName("STP")+;
			" WHERE TP_FILIAL = "+ ValToSQL(xFilial("STP")) +;
			"   AND TP_CODBEM = "+ ValToSQL(cCobBem) +;
			"   AND TP_TIPOLAN IN('" + cTpLanLt + "','Q','V','I')"+;
			"   AND D_E_L_E_T_ <> '*'"+;
			" ORDER BY TP_DTLEITU+TP_HORA DESC"

	dbUseArea(.T., "TOPCONN", TcGenQry(,, cQuery), cAliasSTP, .F., .T.)
	dbSelectArea(cAliasSTP)
	dbGoTop()

	While !Eof()

		If (((cAliasSTP)->TP_DTLEITU+(cAliasSTP)->TP_HORA <= DToS(dData)+cHora) .Or. (Empty(cHora) .And. (cAliasSTP)->TP_DTLEITU <= DToS(dData)))

			nCont := (cAliasSTP)->TP_POSCONT

			Exit

		EndIf

		(cAliasSTP)->(dbSkip())

	EndDo

	(cAliasSTP)->(dbCloseArea())

	RestArea(aArea)

Return IIF(nCont == -1, nAtuCont, nCont)
//----------------------------------------------------------------
/*/{Protheus.doc} NGBlCont()
Bloqueia o campo de contador caso o parâmetro MV_NGLANEX exista e
contenha o valor correspondente ao tipo de contador a ser bloqueado.

@author Wexlei Silveira
@since 10/05/2016

@return lRet .F. para bloquear o campo ou .T. para não bloquear
/*/
//----------------------------------------------------------------
Function NGBlCont()

Local nSizeFil := If(FindFunction("FWSizeFilial"),FwSizeFilial(),Len(SX6->X6_FIL))
Local cMV_Lanex := SuperGetMv("MV_NGLANEX",.F.,"-1",Space(nSizeFil)) //Se nao existir, retorna "-1"

//Retorna .F. se o conteúdo for A, bloqueando o campo de contador nas rotinas não relacionadas a abastecimento
lRet := If(cMV_Lanex $ "A", .F., .T.)

If Type("TIPOACOM") != "U"
	lRet := lRet .And. TIPOACOM
EndIf

Return lRet