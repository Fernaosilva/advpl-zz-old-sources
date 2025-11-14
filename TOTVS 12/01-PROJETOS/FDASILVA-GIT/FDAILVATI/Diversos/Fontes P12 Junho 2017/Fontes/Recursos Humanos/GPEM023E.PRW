#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"	
#INCLUDE "GPEM023.CH"

Static nOrdemMult	:= 0
Static lTemGC		:= fIsCorpManage( FWGrpCompany() ) // verifica se a empresa tem gestao corporativa

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥ GPEM023E ≥ Autor ≥ Marcia Moura                                ≥ Data ≥ 10/11/2015 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Rotina de Envio de Eventos - Funcionarios                                          ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ GPEM023E()                                                                         ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Generico                                                                           ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥                ATUALIZACOES SOFRIDAS DESDE A CONSTRUÄAO INICIAL                               ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Analista     ≥ Data     ≥ FNC/Requisito  ≥ Chamado ≥  Motivo da Alteracao                      ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Marcia Moura |01/12/2015|                |TTHNTA   |Integracao do registro S-2100 com o TAF    ≥±±
±≥Christiane V.|11/12/2015|                 |TTTTA0   |CorreÁ„o na funÁ„o fGM23Vinc() para excluir≥±±
±±≥             |          |                |         |campos n„o utilizados da tabela RFZ.       ≥±±
±±≥Marcia Moura |15/06/2016|                |TVFSO4   |Adaptacao para o leiaute 2.2.3             ≥±±
±±≥Marcia Moura |19/08/2016|                |TVMRZU   |Utilizacao do codigo unico do SRA para     ≥±± 
±±≥             |          |                |         |identificacao do funcionario no TAf       ≥±
±±≥Marcia Moura |26/08/2016|                |TVMRZU   |Tratamento para o Novo Status da TafGetStat≥±±
±±≥             |          |                |         |-1, que significa registro n„o encontrado  ≥±±
±±≥Marcia Moura |12/09/2016|                |TVXAE2   |Inclusao   tratamento para a Lei de Anistia≥±±
±±≥             |          |                |         |anteriormente o campo era um combo e na    ≥±±
±±≥             |          |                |         |ultima versao esocial (2.2) o campo passa  ≥±±
±±≥             |          |                |         |a ser um campo de 13 caracteres livre digi-≥±±
±±≥             |          |                |         |cao, atualizaremos o campo na Carga Inicial≥±±
±±≥Marcos Cout. |26/04/2017|  DRHESOCP-     |         |Realizar a implantaÁ„o da geraÁ„o do VÌnculo±±
±±≥             |          |                |         |Inicial do trabalhado (S-2100)             ≥±±
±±≥Marcos Cout. |11/05/2017|  DRHESOCP-237  |         |Realizar ajustes na funÁ„o fGM23DEP() para *±±
±±≥             |          |                |         |adequar a geraÁ„o do evento S-2300         ≥±±
±±≥Marcia Moura |12/05/2017|  DRHESOCP-222  |         |Realizar ajustes na funÁ„o fGM23Tur() para *±±
±±≥             |          |                |         |adequar a geraÁ„o do evento S-2206         ≥±±
±±≥Marcia Moura |02/06/2017|DRHESOCP-316    |         |Pacote para Atendimento                    ≥±±
±±≥Marcos Cout ≥12/06/2017 ≥DRHESOCP-389    ≥         ≥War Room + Merge                           ≥±±
±±≥            ≥           ≥                ≥         ≥Subir fontes para release superior (17)    ≥±±
±±≥Marcos Cout  |12/06/2017|DRHESOCP-398    |         ≥Realizar ajustes na funÁ„o que valida os   ≥±±
±±≥             |          |                |         ≥campos do eSocial                          ≥±±
±±≥MArcia Moura≥23/06/2017≥DRHESOCP-470     ≥         ≥Inclusao de novos campos para temporario   ≥±±
±±≥MArcia Moura≥05/07/2017≥DRHESOCP-569     ≥         ≥Correcao do campo ra_ctpcd na query        ≥±±
±±≥MArcia Moura≥05/07/2017≥DRHESOCP-554     ≥         ≥Correcao no relatorio de inconsistencia    ≥±±
±±≥MArcia Moura≥07/07/2017≥DRHESOCP-576     ≥         ≥Correcao no codigo unico, data de nascimento≥±±
±±≥            ≥          ≥                 ≥         ≥e relatorio de inconsistencias              ≥±±
±±≥Marcia Moura≥07/07/2017 ≥DRHESOCP-567    ≥         ≥Correcao na geracao de horarios para seq.  ≥±±
±±≥            ≥           ≥                ≥         ≥com o dom.trabalhado. Gravaremos como dia 8≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Function GPEM023E()

Local aArea		 	:= GetArea()
Local aAreaCR9  	:= {}
Local oProcesso	 	:= Nil
Local oDlgEven		:= Nil
Local cAliasTRB		:= GetNextAlias()
Local cProcesso		:= ""
Local nOpcX			:= 0
Local aSizeTel		:= MsAdvSize(.F.) 
Local aObjects		:= {}
Local aInfo			:= {}
Local aPosObj		:= {}
Local oFWLayer		:= FWLayer():New()
Local aBotoes  	 	:= {}




RestArea(aArea)

Return()

/* 
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±± 
±±≥Funcao    ≥fCargVI   ≥ Autor ≥ Glaucia Messina       ≥ Data ≥21/03/2014≥±± 
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±± 
±±≥Descricao ≥Realiza carga S-2100- Trabalhadores no TAF                  ≥±± 
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±± 
±±≥Sintaxe   ≥fCargVI()                                             	  ≥±± 
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±± 
±±≥Parametros≥                                                            ≥±± 
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±± 
±±≥ Uso      ≥ GPEM023						                              ≥±± 
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ */
Function fCargVI(nPar1, aLogProc, nPar2, aDados, aPar3,nPar4)


Local aArea		 	:= GetArea()
Local aAreaSR6 		
Local aAreaRBW		:= RBW->(GetArea())
Local aAreaSPA		:= SPA->(GetArea()) 
Local aAreaRFS		:= RFS->(GetArea()) 
Local aAreaRA0		:= RA0->(GetArea()) 

Local cAliasSRA 	:= GetNextAlias()
Local aIncons    	:= {}
Local cFilEnv    	:= ""
Local lSemFilial	:= .F.
Local aErros 		:= {}
Local cCargo		:= ""
Local cTrabVincu	:= "%'101','102','103','104','105','106','301','302','303','306','307','309'%" //Trabalhador com vinculo
Local cEstCivi		:= "%'S','C','Q','D','V','M'%"
Local aEstCivi		:= {{'S','1'},{'C','2'},{'Q','3'},{'D','4'},{'V','5'},{'M','2'}}
Local nPosEC 		:= 0
Local aRacaCor		:= {{'2','1'},{'4','2'},{'8','3'},{'6','4'},{'1','5'},{'9','6'}}
Local nRacaCor 		:= 0 
Local aInstrucao	:= {{'10','01'},{'20','02'},{'25','03'},{'30','04'},{'35','05'},{'40','06'},{'45','07'},;
						{'50','08'},{'55','09'},{'65','11'},{'75','12'},{'85','10'},{'95','12'}}
Local nPosInstr		:= 0
Local aTpRegTrab	:= {{'30','3'}}
Local nTpRegTrab	:= 0
Local aPagoFixo		:= {{'H','1'},{'D','2'},{'S','3'},{'M','5'},{'T','6'}}
Local nPagoFixo		:= 0
Local aCatCNH		:= {{'1','A'},{'2','B'},{'3','C'},{'4','D'},{'5','E'},{'6','AB'},{'7','AC'},{'8','AD'},{'9','AE'}}
Local nPosCCNH		:= 0
Local aCargo		:= {}
Local nPosSQ3CC		:= 0
Local nPosSQ3sCC	:= 0
Local aDependent	:= {}
Local aVinculoT		:= {}
Local aAfastam		:= {}
Local nI			:= 0
Local nK			:= 0
Local aSind			:= {}
Local aFuncao		:= {}
Local aCC			:= {}
Local nPosLot		:= 0
Local nPosSind		:= 0
Local nPosFunc		:= 0
Local nTotVinc		:= 0
Local nHrInicio
Local nContador		:= 0
Local nContErr		:= 0

Local lIncon		:= .F.
Local nContInc		:= 0
Local nContAlt		:= 0
Local cMenIni		:= ""
Local lGeraTAF 		:= .T.
Local lDataDBF		:= .F.
Local dOpcao
Local dAmissao
Local lGravaOpc		:= .T.
Local aEstb			:= {}
Local nPosEstb		:= 0
Local aMemoSRA		:= {}
Local nPosMemo		:= 0
Local lMemo			:= .F.
Local lSRA			:= .F.
Local lOk			:= .F.
Local aTurno		:= {}
Local nPosTurno		:= 0
Local nHrFim
Local cTpInscr		:= ""
Local cInscr		:= ""
Local cNomTrab		:= ""
Local cIdTAF		:= ""		
Local cIdAntTAF		:= ""		
Local aFilTAF		:= ""
Local cFilMatP		:= ""	
Local cFilMatA		:= ""		
Local cXml			:= ""
Local cLayout		:= ""
Local cObsDef		:= ""
Local cCodEstTAF	:= ""
Local cFonePrinc	:= ""
Local cFoneAltern	:= ""
Local cMotSubs		:= ""
Local cCPFSubs		:= ""
Local cMatrSubs		:= ""
Local cCCSubs		:= ""
Local cDscJorn		:= ""
Local cTpJorn		:= ""
Local cSitQuery		:= "%"
Local lFilFuncao := .T.
Local cAliasfun 	:= "SRA"
Local CodUnico := ""
Local aAreaQuery := ""
Local nOpcaP := ""
Local dDataRefP := ""
Local aFilIntafP := {}
Local nP:= ""
Local cDia := ""
local cSalario	:= ""
Local cChaveSR6	:= ""
Local cConv := ""

Local nX := 0
Local lCabecalho := .T. 

Default cSituacao := " ADFT"

Default nPar1 := ""
Default nPar2 := date()
Default aPar3 := {}
Default nPar4 := 1

nOpcaP := nPar1
dDataRefP := nPar2
//aFilIntafP := aPar3
//nP:= nPar4

//-- Modifica variaveis para a Query
If Len(cSituacao) > 0
	For nI:=1 to Len(cSituacao)
		cSitQuery += "'"+Subs(cSituacao,nI,1)+"'"
		If ( nI+1 ) <= Len(cSituacao)
			cSitQuery += "," 
		Else
			cSitQuery += "%" 
		Endif
	Next nI
Else
	cSitQuery += "'*'%"
EndIf

nI  := 0
lOk := .T.

cFilEnv := aPar3[nPar4,2]
cObsDef		:= ""
lSRA:=.T.
aFilTAF := fGM23Fil(aPar3,nPar4)
lFilFuncao:= fGM23Func() 


If lSRA .and. lOk
	If nOpcAP == 1
	
	aRet:= TafExisEsc('S2100')
	if aRet[2] <> '2.2'
		Aviso(OemToAnsi(STR0036), OemToAnsi(STR0144), {OemToAnsi(STR0059)}) //"Atencao"##"A vers„o do TAF est· desatualizada, n„o ser· possivel efetuar o envio dos eventos."##"Ok"
		Return()
	EndIf
    	
		//Pre-Cargas
		nHrInicio := Seconds()
		aAdd(aDados,"")
		aAdd(aDados,OemtoAnsi(STR0110)+ " S-2100")	//"Carga Inicial"
		aSind	:= fGM23Sind() 
		aCC		:= fGM23CTT()	
		aEstb	:= fGM23SM0() 
		
								
		aAdd(aDados,"")
		//Busca informacoes SRA-Funcionarios 
		
		#IFDEF TOP
			If !ExeInAs400()
				//Query para buscar informacoes Trabalhadores		
				BeginSql alias cAliasSRA
					SELECT 
						RA_FILIAL, RA_MAT, RA_CIC, RA_PIS, RA_NOMECMP, RA_NOME, RA_SEXO, 
						RA_RACACOR, RA_ESTCIVI, RA_GRINRAI,
						RA_NASC, RA_CODMUNN, RA_NATURAL, RA_CPAISOR, RA_NACIONC,
						RA_MAE, RA_PAI, RA_NUMCP, RA_SERCP, RA_UFCP, 
						RA_NUMRIC,RA_EMISRIC , RA_DEXPRIC, RA_RG, RA_RGEXP,RA_DTRGEXP,
						RA_RNE, RA_RNEORG, RA_RNEDEXP, RA_CODIGO, RA_OCEMIS, RA_OCDTEXP, RA_OCDTVAL, 
						RA_HABILIT, RA_CNHORG, RA_CATCNH, RA_UFCNH, RA_DTEMCNH, RA_DTVCCNH, RA_RESEXT,
						RA_LOGRTP, RA_LOGRDSC, RA_LOGRNUM,RA_COMPLEM, RA_BAIRRO, RA_CEP, RA_CEPCXPO, 
						RA_CODMUN,RA_ESTADO, RA_PAISEXT, RA_CODMUN, RA_ESTADO, RA_MUNICIP,RA_CPOSTAL,
						RA_TELEFON, RA_DDDFONE, RA_NUMCELU, RA_DDDCELU,
						RA_DATCHEG, RA_DATNATU, RA_CASADBR, RA_FILHOBR,
						RA_PORTDEF, RA_EAPOSEN, RA_TPDEFFI, RA_CLASEST, 
						RA_TELEFON, RA_NUMCELU, RA_EMAIL, RA_EMAIL2,
						RA_ADMISSA, RA_DEMISSA, RA_VIEMRAI,RA_TPPREVI, 
						RA_TPJORNA, RA_TNOTRAB, RA_REGRA, RA_SEQTURN,
						RA_CATEFD, RA_TIPOADM, RA_SITFOLH, RA_HOPARC,
						RA_CODFUNC, RA_CARGO, RA_SALARIO, RA_CATFUNC, RA_TPCONTR, RA_DTFIMCT, RA_CTPCD,
						RA_CC, RA_HRSEMAN, RA_NJUD14, RA_ALTOPC, RA_OPCAO, RA_SINDICA, RA_CODUNIC,RA_NSOCIAL
					FROM 	
						%table:SRA% SRA 			
					WHERE
						SRA.RA_FILIAL >= (%exp: cFilDe%) AND SRA.RA_FILIAL <= (%exp: cFilAte%)
						AND SRA.RA_MAT >= (%exp: cMatDe%) AND SRA.RA_MAT <= (%exp: cMatAte%)
						AND SRA.RA_CC >= (%exp: cCCDe%) AND SRA.RA_CC <= (%exp: cCCAte%)
						AND SRA.RA_SITFOLH IN ( %exp:cSitQuery% )
 						AND SRA.RA_CATEFD IN ( %exp:cTrabVincu% ) 
 						AND SRA.%notDel% 
					ORDER BY 
		   			SRA.RA_FILIAL, SRA.RA_MAT
				EndSql
				dbSelectArea(cAliasSRA)
			EndIf
		#ELSE
			cAliasSRA := "SRA"
			dbSelectArea(cAliasSRA)
			lDataDBF := .T.		
		#ENDIF
		
		//Posiciona no inicio do arquivo
		(cAliasSRA)->(dbGoTop())
		nK := 0
			          		  			
		While (cAliasSRA)->(!EOF())
			lMemo		:= .F.
			cNomTrab 	:= ""
			cMotSubs	:= ""
			cCPFSubs	:= ""
			cMatrSubs	:= ""
			cCCSubs		:= ""
			cFonePrinc	:= ""
			cFoneAltern := ""
			cDscJorn	:= ""
			cTpJorn		:= ""
			ProcRegua(nK++)
			
			#IFNDEF TOP
				lGeraTAF := .F.
				If  ((cAliasSRA)->RA_SITFOLH $ cSitQuery) .AND. ;
					(cAliasSRA)->RA_FILIAL $ aFilTAF[2] .AND. ;
					(!(Empty((cAliasSRA)->RA_CIC)) .AND. !(Empty((cAliasSRA)->RA_PIS)) .AND.;
					(!(Empty((cAliasSRA)->RA_NOMECMP)) .OR. !(EMPTY((cAliasSRA)->RA_NOME))) .AND.;
					!(Empty((cAliasSRA)->RA_SEXO)) .AND. !(Empty((cAliasSRA)->RA_RACACOR)) .AND. ;
					!(Empty((cAliasSRA)->RA_GRINRAI)) .AND.;
					!(Empty((cAliasSRA)->RA_NASC)) .AND. !(Empty((cAliasSRA)->RA_CPAISOR)) .AND. ;
					!(Empty((cAliasSRA)->RA_NACIONC)) .AND. ;
					!(Empty((cAliasSRA)->RA_ADMISSA)) .AND. !(Empty((cAliasSRA)->RA_VIEMRAI)) .AND. ;
					!(Empty((cAliasSRA)->RA_TPPREVI)) .AND. ;																
					!(Empty((cAliasSRA)->RA_TPJORNA)) .AND. !(Empty((cAliasSRA)->RA_CARGO)) .AND. ;
					!(Empty((cAliasSRA)->RA_CODFUNC)) .AND. ;
					!(Empty((cAliasSRA)->RA_CATFUNC)) .AND. !(Empty((cAliasSRA)->RA_TPCONTR)) .AND. ;
					!(Empty((cAliasSRA)->RA_CC)) .AND. ;
					!(Empty((cAliasSRA)->RA_ESTCIVI)) .AND. ;
					!(Empty((cAliasSRA)->RA_OPCAO)) .AND. ;
					((cAliasSRA)->RA_ESTCIVI $ 'S|C|Q|D|V|M|') .AND. (cAliasSRA)->RA_CATEFD $ '|101|102|103|104|105|106|301|302|303|306|307|309|') 
					
					If nOpcAP == 1
						lGeraTAF := .T.
					EndIf
				EndIf
			#ENDIF
			
			lGeraTAF:= fG17VSRA(cAliasSRA, 2)	
			//lGeraTAF:= .T.
			//Consistir os par‚metros informados
			If !Empty(cCCAte)
				If (cAliasSRA)->RA_CC < cCCDe .Or. (cAliasSRA)->RA_CC > cCCAte
					(cAliasSRA)->(DBSKIP())	
					Loop
				Endif
			Endif
			If !Empty(cNomeAte)
				If (cAliasSRA)->RA_NOME < cNomeDe .Or. (cAliasSRA)->RA_NOME > cNomeAte
					(cAliasSRA)->(DBSKIP())
					Loop	
				Endif
			Endif
			If !Empty(cMatAte)
				If (cAliasSRA)->RA_MAT < cMatDe .Or. (cAliasSRA)->RA_MAT > cMatAte
					(cAliasSRA)->(DBSKIP())
					Loop	
				Endif
			Endif
			If !Empty(cFilAte)
				If (cAliasSRA)->RA_FILIAL < cFilDe .Or. (cAliasSRA)->RA_FILIAL > cFilAte
					(cAliasSRA)->(DBSKIP())
					Loop	
				Endif
			Endif
									
			If lGeraTAF //Somente carga
				aAreaQuery := GetArea()
				CodUnico := ""
				dbselectArea(cAliasFun)	
				DbSetOrder( 1 )
				if DbSeek((cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_MAT)
					IF  SRA->( RecLock( "SRA" , .F. ) ) 
	 					If	SRA->( FieldPos( "RA_CODUNIC" ) ) > 0 
							IF EMPTY(SRA->RA_CODUNIC)
								if lTemGC
									SRA->RA_CODUNIC := FWGrpCompany() + SRA->( RA_FILIAL + RA_MAT) + dToS( Date() ) + StrTran(Time(),':')	
								else
									SRA->RA_CODUNIC := FwCodEmp("SRA") + SRA->( RA_FILIAL + RA_MAT) + dToS( Date() ) + StrTran(Time(),':')	
								endif
							Endif
							CodUnico:= SRA->RA_CODUNIC 
						Endif 

						if Len(SRA->RA_NRLEIAN) == 1 
							if val(SRA->RA_NRLEIAN) == 1
								SRA->RA_NRLEIAN := "6683/1979" 
							Elseif val(SRA->RA_NRLEIAN) == 2
								SRA->RA_NRLEIAN := "8632/1993"  		
							Elseif val(SRA->RA_NRLEIAN) == 3
								SRA->RA_NRLEIAN := "8878/1994"  		
							Elseif val(SRA->RA_NRLEIAN) == 4
								SRA->RA_NRLEIAN := "10.559/2002"     	
							Elseif val(SRA->RA_NRLEIAN) == 5
								SRA->RA_NRLEIAN := "10.790/2003"
							Elseif val(SRA->RA_NRLEIAN) == 6
								SRA->RA_NRLEIAN := "11.282/2006"    
							Endif
						Endif		
						
						SRA->RA_MSBLQL := "2"
						SRA->( MsUnLock() )
					EndIF
				Endif	
				
				RestArea(aAreaQuery)			
				nPosEC 		:= 0
				nPosCBO 	:= 0
				
				//Efetua Carga
				cFilEnv:= ""
				cFilMatP:= ""	//Filial do Funcionario Proximo
				cFilMatA:= ""	//Filial do Funcionario Anterior
				Begin Transaction
					//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
					//≥Funcao para validar se a operacao desejada pode ser realizada≥
					//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
					cFilProx := (cAliasSRA)->RA_FILIAL
					If cFilMatA <> cFilProx
	 					cFilMatA:= cFilProx
						cFilEnv := aPar3[nPar4,2]
					EndIf
					
					//TRABALHADOR
					cNomTrab  := IIF(!EMPTY(ALLTRIM((cAliasSRA)->RA_NOMECMP)),SUBSTR((cAliasSRA)->RA_NOMECMP,1,60),ALLTRIM((cAliasSRA)->RA_NOME) )
					nPosEC	  := aScan(aEstCivi,{|x| Alltrim(x[1]) == (cAliasSRA)->RA_ESTCIVI})
					nPosInstr := aScan(aInstrucao,{|x| Alltrim(x[1]) == (cAliasSRA)->RA_GRINRAI})
					nPosRacaCor	  := aScan(aRacaCor,{|x| Alltrim(x[1]) == (cAliasSRA)->RA_RACACOR})
					
					//NASCIMENTO
					cPais	  := fM23Pais(ALLTRIM((cAliasSRA)->RA_CPAISOR))
					
					//DOCUMENTOS
					nPosCCNH  := aScan(aCatCNH,{|x| Alltrim(x[1]) == (cAliasSRA)->RA_CATCNH})
					
					//INFO DEFICI NCIA
					#IFNDEF TOP 
						If ALLTRIM((cAliasSRA)->RA_OBSDEFI) <> ""
							lMemo 	:= .T. 
							cObsDef := FSubst((cAliasSRA)->RA_OBSDEFI	)		
						EndIf
					#ENDIF	
					
					//DEPENDENTES
					aDependent:= {}
					aDependent:= fGM23Dep((cAliasSRA)->RA_FILIAL, (cAliasSRA)->RA_MAT)
					nI := 1								
					
					
					//CONTATO
					If !Empty((cAliasSRA)->RA_DDDFONE)
						cFonePrinc := ALLTRIM((cAliasSRA)->RA_DDDFONE) + SUBSTR((cAliasSRA)->RA_TELEFON,1,11) 													
					Else
						cFonePrinc := SUBSTR((cAliasSRA)->RA_TELEFON,1,13)
					EndIf
					cFonePrinc := "0"+AllTrim(StrTran(StrTran(cFonePrinc, "-",""), ".",""))
					
					If !Empty((cAliasSRA)->RA_DDDCELU)
						cFoneAltern := ALLTRIM((cAliasSRA)->RA_DDDCELU) + SUBSTR((cAliasSRA)->RA_NUMCELU,1,11) 													
					Else
						cFoneAltern := SUBSTR((cAliasSRA)->RA_NUMCELU,1,13)
					EndIf	
					cFoneAltern := "0"+ AllTrim(StrTran(StrTran(cFoneAltern, "-",""), ".",""))			
				
						
					//VINCULO
					dAdmissao   := IIf(lDataDBF,(cAliasSRA)->RA_ADMISSA,SToD((cAliasSRA)->RA_ADMISSA))
					nTpRegTrab	:= aScan(aTpRegTrab,{|x| Alltrim(x[1]) == (cAliasSRA)->RA_VIEMRAI})
					aVinculoT 	:= fGM23Vinc((cAliasSRA)->RA_FILIAL, (cAliasSRA)->RA_MAT)
					nTotVinc 	:= LEN(aVinculoT)	
					
					//FGTS
					If !empty((cAliasSRA)->RA_OPCAO)
						lGravaOpc := .T.
						dOpcao := IIf(lDataDBF,(cAliasSRA)->RA_OPCAO,CToD((cAliasSRA)->RA_OPCAO))
						
						If dAdmissao >= STOD('04/10/1988') .AND. (dAdmissao <> dOpcao)
							dOpcao := dAdmissao
							lGravaOpc := .T.
						EndIf
															
						If (cAliasSRA)->RA_CATEFD == '105' .AND. dOpcao < CTOD('22/01/1998')
							lGravaOpc := .F.
						EndIf
						
						If (cAliasSRA)->RA_CATEFD == '104' .AND. dOpcao < CTOD('01/03/2000')
							lGravaOpc := .F.
						EndIf
						
						If (cAliasSRA)->RA_CATEFD == '103' .AND. dOpcao < CTOD('20/12/2000')
							lGravaOpc := .F.
						EndIf
						
						If dOpcao < CTOD('01/01/1967')
							lGravaOpc := .F.
						EndIf
															
						//Optante pelo FGTS
						If 	dOpcao >= CTOD('04/10/1988')
							nOptante:= '1'
						Else
							nOptante := IIf((cAliasSRA)->RA_ALTOPC=='S','1','2')
						EndIf
					EndIf				
					
					
					//FUN«√O
					If !EMPTY((cAliasSRA)->RA_CODFUNC)
						nPosFunc := aScan(aFuncao,{|x| x[1] == FWxFilial("SRJ") .AND. x[2] == (cAliasSRA)->RA_CODFUNC})
					EndIf 
						
					//REMUNERACAO
					nPagoFixo := aScan(aPagoFixo,{|x| Alltrim(x[1]) == (cAliasSRA)->RA_CATFUNC})
					
					//LOCAL DE TRABALHO - conforme leiaute sempre levar do estabalecimento que esta vinculado
					//por isso retirado o controle por cento vamos sempre gerar pela Filial			
					cTpInscr	:= ""
					cInscr		:= ""
					
					If EMPTY(cTpInscr) .OR. EMPTY(cInscr)
						nPosEstb 	:= aScan(aEstb, {|x| x[1] == ALLTRIM((cAliasSRA)->RA_FILIAL)})
						If nPosEstb > 0
							cTpInscr	:= aEstb[nPosEstb,3]
							cInscr		:= aEstb[nPosEstb,2]
						EndIf
					EndIf				
					
					//TIPO DE JORNADA - HOR¡RIO CONTRATUAL
							aTurno	:= fGM23Tur(cAliasSRA) 
						//Procura Turno
						cTpJorn := ""
						cDscJorn := ""
							aAreaSR6		:= GetArea()
							dbSelectArea("SR6")
							SR6->(dbGoTop()) //Posiciona no inicio da tabela de regras
							IF empty(SR6->R6_FILIAL)
								cChaveSR6 := xFilial("SR6")+ (cAliasSRA)->RA_TNOTRAB
							Else
								cChaveSR6 := SR6->R6_FILIAL+ (cAliasSRA)->RA_TNOTRAB
							Endif
							if dbseek(cChaveSR6) // so gera se o turno for encontrado
								if val(SR6->R6_TPJORN) >1
									cTpJorn := "9"
								else
									cTpJorn := IIF(SR6->R6_TPJORN == "00", "1", "2")
								endif

								if SR6->R6_TPJORN == "02"
									cDscJorn := "ESCALA 12 X 36"
								endif 
							Endif	
							
							RestArea(aAreaSR6)
							
					//HORARIO CONTRATUAL
					nPosTurno := 0
					If (cAliasSRA)->RA_TPJORNA == "1" .AND. Len(aTurno) > 0 .AND. ;
						(!(EMPTY((cAliasSRA)->RA_TNOTRAB)) .AND.  !(EMPTY((cAliasSRA)->RA_REGRA)))
						nPosTurno := 1
					EndIf
					
					//AFASTAMENTO
					aAfastam 	:= fGM23Afast((cAliasSRA)->RA_FILIAL, (cAliasSRA)->RA_MAT, dDataRefP)					
					
					
//InÌcio da GeraÁ„o do XML				
					If !(EMPTY(cFilEnv))  
			 			cXml := '<eSocial>'
			 			cXml += '	<evtCadInicial>'
//TRABALHADOR			 			 					 										
						cXml += '		<trabalhador>'
				     	cXml += '			<cpfTrab>'    	+ ALLTRIM((cAliasSRA)->RA_CIC)	+ '</cpfTrab>'
				     	cXml += '			<nisTrab>'    	+ ALLTRIM((cAliasSRA)->RA_PIS)	+ '</nisTrab>'
				     	cConv := FSubst(cNomTrab)
				     	cXml += '			<nmTrab>'     	+ cConv   					+ '</nmTrab>'
				     	cXml += '			<sexo>'		  	+ (cAliasSRA)->RA_SEXO	 		+ '</sexo>'
				     	cXml += '			<racaCor>' 	 	+ IIf(nPosRacaCor> 0, aRacaCor[nPosRacaCor,2], "")    	+ '</racaCor>'
				     	cXml += '			<estCiv>' 		+ IIf(nPosEC > 0, aEstCivi[nPosEC,2], "") + '</estCiv>'
				     	cXml += '			<grauInstr>'	+ IIf(nPosInstr>0,aInstrucao[nPosInstr,2], "") + '</grauInstr>'
				     	cXml += '			<nmSoc>'		+ ALLTRIM((cAliasSRA)->RA_NSOCIAL) + '</nmSoc>'
//NASCIMENTO				     							
						cXml += '			<nascimento>' 
						cXml += '				<dtNascto>'    	+ (cAliasSRA)->RA_NASC			+ '</dtNascto>'
						If (cAliasSRA)->RA_CPAISOR=="01058" .AND. (cAliasSRA)->RA_NATURAL != "EX"
							cXml += '				<codMunic>'    	+ ALLTRIM((cAliasSRA)->RA_CODMUNN)+ '</codMunic>'
							cXml += '				<uf>' 			+ (cAliasSRA)->RA_NATURAL		+ '</uf>'
						Endif
						cXml += '				<paisNascto>' 	+ cPais 	  					+ '</paisNascto>'
						cXml += '				<paisNac>' 		+ fM23Pais(ALLTRIM((cAliasSRA)->RA_NACIONC))+ '</paisNac>'
						cConv := FSubst((cAliasSRA)->RA_MAE)
						cXml += '				<nmMae>'		+ cConv			+ '</nmMae>' 
						cConv := FSubst((cAliasSRA)->RA_PAI)
				     	cXml += '				<nmPai>'		+ cConv			+ '</nmPai>'
				     	cXml += '			</nascimento>'
//DOCUMENTOS				     	
				     	cXml += '			<documentos>' 
				     	cXml += '				<CTPS>'
				     	cXml += '					<nrCtps>'     + (cAliasSRA)->RA_NUMCP		+ '</nrCtps>'
				     	cXml += '					<serieCtps>'  + (cAliasSRA)->RA_SERCP		+ '</serieCtps>'
				     	cXml += '					<ufCtps>'     + (cAliasSRA)->RA_UFCP		+ '</ufCtps>'
				     	cXml += '				</CTPS>'
				     	cXml += '				<RIC>'
				     	cXml += '					<nrRic>'   	  + (cAliasSRA)->RA_NUMRIC		+ '</nrRic>'
				     	cXml += '					<orgaoEmissor>' + (cAliasSRA)->RA_EMISRIC  + '</orgaoEmissor>'
				     	cXml += '					<dtExped>'    + (cAliasSRA)->RA_DEXPRIC   	+ '</dtExped>'
				     	cXml += '				</RIC>'
				     	cXml += '				<RG>'
				     	cXml += '					<nrRg>'  	  + Substr(ALLTRIM((cAliasSRA)->RA_RG),1,14) + '</nrRg>'
				     	cXml += '					<orgaoEmissor>'+ (cAliasSRA)->RA_RGEXP		+ '</orgaoEmissor>'
				     	cXml += '					<dtExped>'	  + (cAliasSRA)->RA_DTRGEXP		+ '</dtExped>'
				     	cXml += '				</RG>'
				     	cXml += '				<RNE>'
				     	cXml += '					<nrRne>'  	  + (cAliasSRA)->RA_RNE			+ '</nrRne>'
				     	cXml += '					<orgaoEmissor>'+ (cAliasSRA)->RA_RNEORG		+ '</orgaoEmissor>'
				     	cXml += '					<dtExped>'    + (cAliasSRA)->RA_RNEDEXP		+ '</dtExped>'
				     	cXml += '				</RNE>'
				     	cXml += '				<OC>'
				     	cXml += '					<nrOc>'       + (cAliasSRA)->RA_CODIGO  	+ '</nrOc>' 			 				 			 		
						cXml += '					<orgaoEmissor>'+ (cAliasSRA)->RA_OCEMIS		+ '</orgaoEmissor>'
						cXml += '					<dtExped>'    + (cAliasSRA)->RA_OCDTEXP		+ '</dtExped>'
						cXml += '					<dtValid>' 	  + (cAliasSRA)->RA_OCDTVAL		+ '</dtValid>'		 					 		
						cXml += '				</OC>'
						cXml += '				<CNH>'
						cXml += '					<nrRegCnh>'		+ (cAliasSRA)->RA_HABILIT	+ '</nrRegCnh>'
						cXml += '					<dtExped>'		+ (cAliasSRA)->RA_DTEMCNH	+ '</dtExped>'
						cXml += '					<ufCnh>'		+ (cAliasSRA)->RA_UFCNH		+ '</ufCnh>'		 		
						cXml += '					<dtValid>'		+ (cAliasSRA)->RA_DTVCCNH 	+ '</dtValid>'										 					 								 								 								 						 									 						 								 			 			 			 												
						cXml += '					<dtPriHab>'		+ ""						+ '</dtPriHab>'										 					 								 								 								 						 									 						 								 			 			 			 												
						cXml += '					<categoriaCnh>'	+ IIf(nPosCCNH>0, aCatCNH[nPosCCNH,2], "")+ '</categoriaCnh>'										 					 								 								 								 						 									 						 								 			 			 			 												
						cXml += '				</CNH>'	
						cXml += '			</documentos>'
				     	cXml += '			<endereco>'
//ENDERE«O				     	
				     	If EMPTY((cAliasSRA)->RA_RESEXT) .OR. (cAliasSRA)->RA_RESEXT=='2'
					     	cXml += '				<brasil>'
					   		cXml += '					<tpLograd>'		+ (cAliasSRA)->RA_LOGRTP	+ '</tpLograd>'
							cConv := FSubst((cAliasSRA)->RA_LOGRDSC)
							cXml += '					<dscLograd>'		+ cConv	+ '</dscLograd>'
							cXml += '					<nrLograd>'		+ (cAliasSRA)->RA_LOGRNUM	+ '</nrLograd>'		 		
							cXml += '					<complemento>'	+ (cAliasSRA)->RA_COMPLEM 	+ '</complemento>'	
							cConv := FSubst((cAliasSRA)->RA_BAIRRO	)									 					 								 								 								 						 									 						 								 			 			 			 												
							cXml += '					<bairro>'		+ cConv	+ '</bairro>'										 					 								 								 								 						 									 						 								 			 			 			 												
							cXml += '					<cep>'			+ (cAliasSRA)->RA_CEP		+ '</cep>'
							cXml += '					<codMunic>'		+ AllTrim((cAliasSRA)->RA_CODMUN)+ '</codMunic>'		 		
							cXml += '					<uf>'			+ (cAliasSRA)->RA_ESTADO 	+ '</uf>'										     	
					     	cXml += '				</brasil>'
				     	Else
					     	cXml += '				<exterior>'
							cXml += '					<paisResid>'	+ fM23Pais(ALLTRIM((cAliasSRA)->RA_PAISEXT)) + '</paisResid>'
							cXml += '					<dscLograd>'		+ (cAliasSRA)->RA_LOGRDSC	+ '</dscLograd>'
							cXml += '					<nrLograd>'		+ (cAliasSRA)->RA_LOGRNUM	+ '</nrLograd>'	
							cConv := FSubst((cAliasSRA)->RA_COMPLEM 	)									 					 								 								 								 						 									 						 								 			 			 			 												
								 		
							cXml += '					<complemento>'	+ cConv	+ '</complemento>'										 					 								 								 								 						 									 						 								 			 			 			 												
							cXml += '					<bairro>'		+ (cAliasSRA)->RA_BAIRRO	+ '</bairro>'										 					 								 								 								 						 									 						 								 			 			 			 												
							cXml += '					<nmCid>'		+ (cAliasSRA)->RA_MUNICIP	+ '</nmCid>'
							cXml += '					<codPostal>'	+ (cAliasSRA)->RA_CPOSTAL 	+ '</codPostal>'										     	
					     	cXml += '				</exterior>'
				     	Endif 
				     	cXml += '			</endereco>'
//TRABALHADOR ESTRANGEIRO				     	
				     	cXml += '			<trabEstrangeiro>'
						cXml += '				<dtChegada>'	+ (cAliasSRA)->RA_DATCHEG   + '</dtChegada>'
						if val((cAliasSRA)->RA_CLASEST) == 0
							cXml += '				<classTrabEstrang>'+ '' + '</classTrabEstrang>'
			 			else						 
							cXml += '				<classTrabEstrang>'+alltrim(str(val((cAliasSRA)->RA_CLASEST))) + '</classTrabEstrang>'
						Endif
						cXml += '				<casadoBr>'		+ (cAliasSRA)->RA_CASADBR	+ '</casadoBr>'		 		
						cXml += '				<filhosBr>'		+ (cAliasSRA)->RA_FILHOBR 	+ '</filhosBr>'				     	
				     	cXml += '			</trabEstrangeiro>'
//INFO DEFICI NCIA				     	
						If (cAliasSRA)->RA_PORTDEF <> "******" 
							aAreaQuery := GetArea()
							dbselectArea(cAliasFun)	
							DbSetOrder( 1 )
							cObsDef := ""
							if DbSeek((cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_MAT)
								cObsDef := FSubst(SRA->RA_OBSDEFI)	
							Endif	
							RestArea(aAreaQuery)			
						
					     	cXml += '			<infoDeficiencia>'
					     	cXml += '				<defFisica>'		+ IIf (AT("1",(cAliasSRA)->RA_PORTDEF) > 0 , "S" , "N") + '</defFisica>'
					     	cXml += '				<defVisual>'		+ IIf (AT("3",(cAliasSRA)->RA_PORTDEF) > 0 , "S" , "N")	+ '</defVisual>'
					     	cXml += '				<defAuditiva>'	+ IIf (AT("2",(cAliasSRA)->RA_PORTDEF) > 0 , "S" , "N")	+ '</defAuditiva>'
					     	cXml += '				<defMental>'		+ IIf (AT("4",(cAliasSRA)->RA_PORTDEF) > 0 , "S" , "N")	+ '</defMental>'
					     	cXml += '				<defIntelectual>'	+ IIf (AT("5",(cAliasSRA)->RA_PORTDEF) > 0 , "S" , "N")	+ '</defIntelectual>'
					     	cXml += '				<reabReadap>'		+ IIf (AT("6",(cAliasSRA)->RA_PORTDEF) > 0 , "S" , "N") + '</reabReadap>'
							cXml += '<infoCota>'		+ 	IIF((cAliasSRA)->RA_CTPCD == '1','S','N')		 	+ '</infoCota>'
					     	cXml += '				<observacao>'		+ cObsDef			 	+ '</observacao>'
					     	cXml += '			</infoDeficiencia>'				     	 		
				     	Endif		
//DEPENDENTES			

				     	If Len(aDependent) > 0
				     		For nI:= 1 To Len(aDependent) 
						     	cXml += '			<dependente>'
						     	if val(aDependent[nI,1])<03 
							     	cXml += '				<tpDep>'+aDependent[nI,1]+'</tpDep>'
						     	elseif val(aDependent[nI,1])>=03 .and. val(aDependent[nI,1]) <=05
							     	cXml += '				<tpDep>03</tpDep>'
								elseif val(aDependent[nI,1])>=06 .and. val(aDependent[nI,1]) <=08							     	
							     	cXml += '				<tpDep>04</tpDep>'
								elseif val(aDependent[nI,1])==09
							     	cXml += '				<tpDep>05</tpDep>'
								elseif val(aDependent[nI,1])==10
							     	cXml += '				<tpDep>06</tpDep>'
								elseif val(aDependent[nI,1])==11
							     	cXml += '				<tpDep>07</tpDep>'
								elseif val(aDependent[nI,1])==12
							     	cXml += '				<tpDep>99</tpDep>'
						     	Endif
	 					     	cXml += '				<nmDep>'		+ aDependent[nI,2]	+ '</nmDep>'
						     	cXml += '				<dtNascto>'		+ DTOC(aDependent[nI,3])	+ '</dtNascto>'
						     	cXml += '				<cpfDep>'		+ aDependent[nI,4]	+ '</cpfDep>'
						     	cXml += '				<depIRRF>'		+ aDependent[nI,5]	+ '</depIRRF>'
						     	cXml += '				<depSF>'		+ aDependent[nI,6] + '</depSF>'
						     	cXml += '				<depPlan>'		+ aDependent[nI,7] + '</depPlan>'
						     	if val(aDependent[nI,1])==5 .or. val(aDependent[nI,1])==8 .or. val(aDependent[nI,1])== 11
							     	cXml += '				<incTrab>S</incTrab>'
							    else
							     	cXml += '				<incTrab>N</incTrab>'
								Endif						     	 
						     	cXml += '			</dependente>'
						     Next nI				     	
				     	Endif 	
//APOSENTADORIA				     	
				     	cXml += '			<aposentadoria>'
				     	cXml += '				<trabAposent>'		+ IIf((cAliasSRA)->RA_EAPOSEN=='1','S','N') + '</trabAposent>'
				     	cXml += '			</aposentadoria>'
//CONTATO				     																				 								 			
				     	cXml += '			<contato>'
				     	cXml += '				<fonePrinc>'		+ cFonePrinc				+ '</fonePrinc>'
				     	cXml += '				<foneAlternat>'		+ cFoneAltern				+ '</foneAlternat>'
				     	cXml += '				<emailPrinc>'		+ (cAliasSRA)->RA_EMAIL		+ '</emailPrinc>'
				     	cXml += '				<emailAlternat>'	+ (cAliasSRA)->RA_EMAIL2 	+ '</emailAlternat>'
				     	cXml += '			</contato>'		
						cXml += '		</trabalhador>'
//VINCULO						
						cXml += '		<vinculo>'
			     		cXml += '			<matricula>'    	+ CodUnico	+ '</matricula>'
						If nTpRegTrab > 0
							cXml += '			<tpRegTrab>'    	+ aTpRegTrab[nTpRegTrab,2]		+ '</tpRegTrab>'
						Else
							cXml += '			<tpRegTrab>'    	+ IIf((cAliasSRA)->RA_VIEMRAI # '30|35','1',"")	+ '</tpRegTrab>'
						Endif				     	
				     	cXml += '			<tpRegPrev>'     	+ (cAliasSRA)->RA_TPPREVI		+ '</tpRegPrev>'
//INFO REGIME TRABALHO
				     	cXml += '			<infoRegimeTrab>'
//INFO CELETISTA
					    cXml += '				<infoCeletista>'
					    cXml += '					<dtAdm>' 	  + (cAliasSRA)->RA_ADMISSA		+ '</dtAdm>'
					    cXml += '					<tpAdmissao>' + IIf(nTotVinc>0, aVinculoT[1,1],"1") + '</tpAdmissao>'
					    cXml += '					<indAdmissao>'+ IIf(nTotVinc>0, aVinculoT[1,2],"1") + '</indAdmissao>'
					    cXml += '					<tpRegJor>'	  + (cAliasSRA)->RA_TPJORNA		+ '</tpRegJor>'
     		 		    cXml += '					<natAtividade>'+IIf((cAliasSRA)->RA_VIEMRAI $ ('20|25|70|75'),'2','1') + '</natAtividade>'
						If !EMPTY((cAliasSRA)->RA_SINDICA) .AND. LEN(aSind) > 0
							nPosSind := aScan(aSind,{|x| x[1] == FWxFilial("RCE",(cAliasSRA)->RA_FILIAL) .AND. x[2] ==(cAliasSRA)->RA_SINDICA})
						    cXml += '					<dtBase>'	        + IIf (nPosSind > 0, aSind[nPosSind,4], "")	+ '</dtBase>'
						    cXml += '					<cnpjSindCategProf>'+ IIf (nPosSind > 0, aSind[nPosSind,3], "")	+ '</cnpjSindCategProf>'
					    Endif
//FGTS
					    cXml += '					<FGTS>'
					    cXml += '						<opcFGTS>' 	  + nOptante					+ '</opcFGTS>'
					    cXml += '						<dtOpcFGTS>'  + IIF(lGravaOpc, dTOS(dOpcao), "")	+ '</dtOpcFGTS>'
					    cXml += '					</FGTS>'
//TRABALHADOR TEMPOR¡RIO
						If (cAliasSRA)->RA_TPCONTR == '2' .AND. (cAliasSRA)->RA_CATEFD == '106'
							aAreaRBW := RBW->(GetArea())
							dbSelectArea("RBW")
							RBW->(dbSetOrder(1))
							if RBW->(dbSeek((cAliasSRA)->RA_FILIAL+(cAliasSRA)->RA_MAT))
							    cXml += '					<trabTemporario>'
																		
							    cXml += '						<hipLeg>' + RBW->RBW_MOTIVO				+ '</hipLeg>'
							    cXml += '						<justContr>' + RBW->RBW_JUST			+ '</justContr>'
							    cXml += '						<tpInclContr>' + RBW->RBW_TPCONT		+ '</tpInclContr>'
							    cXml += '						<ideTomadorServ>'
							    cXml += '							<tpInsc>' + RBW->RBW_TPINSC	+ '</tpInsc>'
							    cXml += '							<nrInsc>' + RBW->RBW_INSC	+ '</nrInsc>'
							    cXml += '						</ideTomadorServ>'
							    If RBW->RBW_MOTIVO == "1"
								    cXml += '						<ideTrabSubstituido>'
								    cXml += '							<cpfTrabSubst>' 	+ RBW->RBW_CPF	+ '</cpfTrabSubst>'
																				   
								    cXml += '						</ideTrabSubstituido>'						    
								Endif
							    cXml += '					</trabTemporario>'
						    EndIf
						    RestArea(aAreaRBW)	
						Endif
//APRENDIZ
						If (cAliasSRA)->RA_CATEFD == '103'
	   
									cXml += '					<aprend>'
							    	cXml += '						<tpInsc>1</tpInsc>'
							    	nPosEstb 	:= aScan(aEstb, {|x| x[1] == ALLTRIM((cAliasSRA)->RA_FILIAL)})
							    	cXml += '						<nrInsc>'+aEstb[nPosEstb][2]+'</nrInsc>'
						    		cXml += '					</aprend>'
							
						Endif

///TAG INFORMACOES CELETISTA
											    	  	  
					    cXml += '				</infoCeletista>'
				     	cXml += '			</infoRegimeTrab>'
//CONTRATO				     	
				     	cXml += '			<infoContrato>'
				     	if lFilFuncao // tem filial no cad funcao
					     	cXml += '				<codCargo>'  		+ SRJ->RJ_FILIAL+(cAliasSRA)->RA_CODFUNC + '</codCargo>' //No registro do cargo informamos a funÁ„o, conforme carga da tabela S-1030.
					    Else
					     	cXml += '				<codCargo>'  		+ (cAliasSRA)->RA_CODFUNC + '</codCargo>' //No registro do cargo informamos a funÁ„o, conforme carga da tabela S-1030.
					    Endif
				     	cXml += '				<codFuncao>'	+ ""						+ '</codFuncao>' //N„o geramos o registro S-1040.
				     	cXml += '				<codCateg>'  	+ (cAliasSRA)->RA_CATEFD	+ '</codCateg>'
//REMUNERA«√O				     	
				     	cXml += '				<remuneracao>'
				     	cSalario	:= transform((cAliasSRA)->RA_SALARIO,"@E 999999999.99")
  				     	cXml += '					<vrSalFx>' 	+ cSalario	+ '</vrSalFx>'
				     	cXml += '					<undSalFixo>'+ IIf(nPagoFixo>0,aPagoFixo[nPagoFixo,2],"")+ '</undSalFixo>'
				     	cXml += '					<dscSalVar>'+ ""						+ '</dscSalVar>'
				     	cXml += '				</remuneracao>'  
//DURA«√O				     	
				     	cXml += '				<duracao>'
				     	cXml += '					<tpContr>' 	+ (cAliasSRA)->RA_TPCONTR	+ '</tpContr>'
				     	cXml += '					<dtTerm>'	+ (cAliasSRA)->RA_DTFIMCT	+ '</dtTerm>'
				     	cXml += '				</duracao>'
//LOCAL DE TRABALHO				     	
				     	cXml += '				<localTrabalho>'
					    cXml += '					<localTrabGeral>'
				     	cXml += '						<tpInsc>' 	+ cTpInscr					+ '</tpInsc>'
				     	cXml += '						<nrInsc>'	+ cInscr					+ '</nrInsc>'
				     	cXml += '						<dscComp>'	+ ""						+ '</dscComp>'
				     	cXml += '					</localTrabGeral>'
				     	cXml += '				</localTrabalho>'  		
//HOR¡RIO CONTRATUAL				     	
				     	If (cAliasSRA)->RA_TPJORNA == "1" 
					     	cXml += '				<horContratual>'
					     	cXml += '					<qtdHrsSem>'+ Str(int((cAliasSRA)->RA_HRSEMAN)) + '</qtdHrsSem>'
					     	cXml += '					<tpJornada>'+ cTpJorn					+ '</tpJornada>'
					     	cXml += '					<dscTpJorn>'+ cDscJorn					+ '</dscTpJorn>'
					     	If (cAliasSRA)->RA_HOPARC == "1" 
					     		cXml += '					<tmpParc>S</tmpParc>'
							else
					     		cXml += '					<tmpParc>N</tmpParc>'
							endif
					     	For nI := 1 to Len(aTurno)
						    	cXml += '					<horario>'
			 			 		cDia = alltrim(str(val(aTurno[nI,2])-1))
					     		cXml += '						<dia>' 			+ cDia + '</dia>'
					     		cXml += '						<codHorContrat>'+ aTurno[nI,1] + '</codHorContrat>'
					     		cXml += '					</horario>'
					     	Next NI
					     	cXml += '				</horContratual>'
				     	Endif
//ALVARA JUDICIAL				     	
				     	If !EMPTY((cAliasSRA)->RA_NJUD14)
					     	cXml += '				<alvaraJudicial>'
					     	cXml += '					<nrProcJud>'+ (cAliasSRA)->RA_NJUD14	+ '</nrProcJud>'
					     	cXml += '				</alvaraJudicial>'
				     	Endif				     			     	  
				     	cXml += '			</infoContrato>'
//SUCESSAO DE VINCULOS	
						If Len(aVinculoT) > 0 .And. aVinculot[1,1] != "1"     	
				     		cXml += '			<sucessaoVinc>'
							cXml += '				<cnpjEmpregAnt>'	+ aVinculoT[1,4]	+ '</cnpjEmpregAnt>'
							cXml += '				<matricAnt>'		+ aVinculoT[1,5]	+ '</matricAnt>'
							cXml += '				<dtIniVinculo>'		+ aVinculoT[1,6]	+ '</dtIniVinculo>'
							cXml += '				<observacao>'		+ aVinculoT[1,7]	+ '</observacao>'				     	
				     		cXml += '			</sucessaoVinc>'
				     	Endif
//AFASTAMENTO				     	
				     	If Len(aAfastam) > 0
					     	cXml += '			<afastamento>'
					     	cXml += '				<dtIniAfast>'	+ aAfastam[1,1]	+ '</dtIniAfast>'
					     	cXml += '				<codMotAfast>'	+ aAfastam[1,2]	+ '</codMotAfast>'
					     	cXml += '			</afastamento>'
					    Endif
//DESLIGAMENTO
				     	If !Empty((cAliasSRA)->RA_DEMISSA)
					     	cXml += '			<desligamento>'
					     	cXml += '				<dtDeslig>'	+ (cAliasSRA)->RA_DEMISSA + '</dtDeslig>'
					     	cXml += '			</desligamento>'
					    Endif
						cXml += '		</vinculo>'
			 			cXml += '	</evtCadInicial>'						
			 			cXml += '</eSocial>'
//Fim do XML
						//Enviar como parametro a filial do Protheus na posiÁ„o 1 e o XML na posiÁ„o 2		
						//GrvTxtArq(cXml)	 							 	
					aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S2100")
					If Len( aErros ) <= 0
							If len(cNomTrab)>= 10
								cNomTrab := SUBSTR(cNomTrab,1,10)
				 			ElseIf Len(cNomTrab)<> 0
								cNomTrab := cNomTrab + space(10-len(cNomTrab))
							EndIf
												
							//Carrega array de controle de carga, para gerar impressao final
			 				aAdd(aDados, OemToAnsi("S-2100")+ " - " + "Fil Mat: " + (cAliasSRA)->RA_FILIAL + " " + ;
			 				(cAliasSRA)->RA_MAT + " - " + OemToAnsi(STR0088)+ ": "+ ;		//CPF
			 				(cAliasSRA)->RA_CIC + " - " + cNomTrab + " - "+ ;			//"Nome"
			 				OemToAnsi(STR0030)) 						//"Enviado ao TAF com sucesso."
			 				nContador++
	   				Else
							//Le o erro e quebra num array de acordo com a quantidade de enter
	   					aConcat := StrTokArr(aErros[1], chr(13)+chr(10))
	   					
	   					//Adiciona cabeÁalho do erro (Filial + Matricula - N„o enviado ao TAF)
	   					aAdd(aDados, OemToAnsi(STR0086) + ": " + (cAliasSRA)->RA_FILIAL + " - " + OemToAnsi(STR0087) + ": " +(cAliasSRA)->RA_MAT + " - " + OemToAnsi(STR0032)) //##"Filial XXXX  Matricula:" XXX -  ##"N„o enviada ao TAF."
	   					
	   					//Atribui o erro no aDados para impress„o em tela
	   					For nX := 2 To len(aConcat) step 2 
		   					aAdd(aDados, "Erro: " + aConcat[nX])
		   				Next 
	   					nContErr++		   							   					
   					EndIf			 			

					EndIf
		                                                                       
				End Transaction
			Else
				//aAdd(aDados, OemToAnsi(STR0143) + " - " + (cAliasSRA)->RA_FILIAL + " " +(cAliasSRA)->RA_MAT+" "+OemToAnsi(STR0029)+" "+OemToAnsi(STR0037)) //##"Fil Mat:" ##"N„o enviada ao TAF."
				nContErr++
			EndIf
			
			//Incrementa regua
			IncProc(OemToAnsi(STR0069) + " " +(cAliasSRA)->RA_FILIAL+ "-" +(cAliasSRA)->RA_MAT) //##"Gerando o registro de: "
									
			(cAliasSRA)->(DBSKIP())	 
		EndDo
		
		//De acordo com a quantidade de dados do array de Log (erro)
		For nX := 1 To Len(aLogProc)
			If Empty( aLogProc[nX] )
				lCabecalho := .T.
				Loop
			EndIf
			
			If (lCabecalho)
				aAdd(aDados, "" )
				aAdd(aDados, aLogProc[nX] + " - " + OemToAnsi(STR0029) + " " + OemToAnsi(STR0037) )
				lCabecalho := .F.
			Else
				aAdd(aDados, aLogProc[nX])
			EndIf
		Next
		
		aAdd(aDados,"")
		aAdd(aDados,(OemToAnsi(STR0111)+" "+ OemToAnsi(STR0110)+" S-2100"))	//"Resumo" ###"Carga Inicial"
		aAdd(aDados,"S-2100"+" "+OemToAnsi(STR0009)+":  " +  SecsToTime(nHrInicio))			//Inicio Processamento
		nHrFim := SecsToTime(Seconds())
		aAdd(aDados,"S-2100"+" "+OemToAnsi(STR0010)+":     " + nHrFim)			//Fim Processamento   
		aAdd(aDados,"")
		aAdd(aDados,"S-2100"+" "+OemToAnsi(STR0077)+": " + SecsToTime(Seconds() - nHrInicio))		//Duracao do Processamento
		aAdd(aDados,"S-2100"+" "+OemToAnsi(STR0078)+" : "+ ALLTRIM(STR(nContador)))			//Quantidade Registro(s) enviado(s) ao TAF
		aAdd(aDados,"S-2100"+" "+OemToAnsi(STR0151)+" : "+ ALLTRIM(STR(nContErr)))			//Quantidade Registros N„o Enviados ao TAF
		aAdd(aDados,"")	
	
	ElseIf nOpcAP == 2
		fGM23IncVI(cTrabVincu,"2100",aLogProc,aFilTAF)
	EndIf
EndIf
	
If !(lSRA)
	aAdd(aDados,"")
	aAdd(aDados,OemToAnsi(STR0066)+" - "+OemToAnsi(STR0082))			//"O par‚metro MV_FOLMES n„o possui conte˙do. Carga n„o realizada."
Endif

RestArea(aArea)

Return()


/* 
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±± 
±±≥Funcao    ≥fM23Pais  ≥ Autor ≥ Glaucia Messina       ≥ Data ≥25/03/2014≥±± 
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±± 
±±≥Descricao ≥Transforma o cod Pais de 5 digitos para 3 digitos           ≥±± 
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±± 
±±≥Sintaxe   ≥fM23Pais()                                             	  ≥±± 
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±± 
±±≥Parametros≥ cPais com 5 digitos - IBGE e todo ERP                      ≥±± 
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Retorno   ≥ cPais com 3 digitos - Tab 22 eSocial                       ≥±± 
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±± 
±±≥ Uso      ≥GPEM023- fCargVI	    		                              ≥±± 
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ */

Function fM23Pais(cPaisIBGE)
Local aArea		:= GetArea()
Local cPaisRFB := cPaisIBGE

If len(cPaisIBGE) == 5
	cPaisRFB := SUBSTR(cPaisIBGE,2,3)
	If LEFT(cPaisRFB,1) == "0"
		cPaisRFB := SUBSTR(cPaisRFB,2,2)
	EndIf
EndIf

RestArea(aArea)
Return cPaisRFB


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥fGM23Dep    ∫Autor  ≥Glaucia Messina     ∫ Data ≥  25/03/14 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Verifica se h· dependentes e carrega Array para Carga      ∫±±
±±∫          ≥ trabalhador                                                ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥GPEM023- GPEM026                                            ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function fGM23Dep(cFilTrab, cMatTrab)
Local aArea := GetArea()
Local aDep := {}

dbSelectArea("SRB")
SRB->(DbSetOrder(1))
SRB->(MsSeek(cFilTrab + cMatTrab))

While !SRB->(Eof()) .And. (cFilTrab + cMatTrab == SRB->RB_FILIAL + SRB->RB_MAT)
   	If (SRB->RB_DTBAIXA == CToD("  /  /  ")   .AND. !EMPTY(SRB->RB_TPDEP))
   		Aadd(aDep,{SRB->RB_TPDEP,;
   				ALLTRIM(SRB->RB_NOME),;
   				SRB->RB_DTNASC,;
              ALLTRIM(SRB->RB_CIC),;
              IIf(SRB->RB_TIPIR   == "4","N","S"),;
              IIf(SRB->RB_TIPSF   == "3","N","S"),;
              IIf(SRB->RB_PLSAUDE == "1","S","N")})
	EndIf
	SRB->(dbSkip())
Enddo

RestArea(aArea)
Return(aDep)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥fGM23Vinc   ∫Autor  ≥Glaucia Messina     ∫ Data ≥  26/03/14 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Verifica se ha cadastro especifico para vinculo  e devolve ∫±±
±±∫          ≥ os dados em formato de array.                              ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥GPEM023- GPEM026                                            ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function fGM23Vinc(cFil,cMat)
Local aArea := GetArea()
Local aVinculo := {}
Local AliasRFZ := "RFZ"

dbSelectArea(AliasRFZ)
RFZ->(DbSetOrder(1))
RFZ->(MsSeek(cFil + cMat))

While !RFZ->(Eof()) .And. (cFil + cMat == RFZ->RFZ_FILIAL + RFZ->RFZ_MAT)
   	If !(EMPTY(RFZ->RFZ_TPADM)) .AND. !(EMPTY(RFZ->RFZ_INDADM)) .AND. !(EMPTY(RFZ->RFZ_INDPEM))
   	   	Aadd(aVinculo,{;
	   		RFZ->RFZ_TPADM,;
	   		RFZ->RFZ_INDADM,;
	   		IIf(RFZ->RFZ_INDPEM=="S","1","2"),;
	       RFZ->RFZ_CNPJAN, RFZ->RFZ_MATANT, Dtos(RFZ->RFZ_DTADAN), ALLTRIM(SUBSTR(RFZ->RFZ_OBSVAN,1,254))})
	EndIf
	RFZ->(dbSkip())
Enddo


RestArea(aArea)
Return(aVinculo)


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥fGM23Sind   ∫Autor  ≥Glaucia Messina     ∫ Data ≥  27/03/14 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Carga de Sindicatos                                        ∫±±
±±∫          ≥ devolve em formato de array.                               ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥GPEM023- fCargVI                                            ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function fGM23Sind()
Local aArea := GetArea()
Local aSindicato := {}

dbSelectArea("RCE")
RCE->(DbSetOrder(1))
RCE->( dbGoTop() )

While !RCE->(Eof()) 
	If !EMPTY(RCE->RCE_CGC)
   		Aadd(aSindicato,{RCE->RCE_FILIAL,;
   						RCE->RCE_CODIGO,;
   						RCE->RCE_CGC,;
   						RCE->RCE_MESDIS})
   	EndIf
	RCE->(dbSkip())
Enddo

RestArea(aArea)
Return(aSindicato)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥fGM23Func   ∫Autor  ≥Glaucia Messina     ∫ Data ≥  28/03/14 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Carga de Funcao e CBO                                      ∫±±
±±∫          ≥ devolve em formato de Logica                               ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥GPEM023- fCargVI                                            ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function fGM23Func()
Local aArea := GetArea()
Local aFuncao := {}
Local cFuncao := ""
Local cAliasSRJ		:= "SRJ"
Local lnLeu := .F.
Local lTemFilial := .T.

(cAliasSRJ)->(dbGoTop())
	          		  				
While (cAliasSRJ)->(!EOF()) .AND. !lnLeu	
	IF EMPTY((cAliasSRJ)->RJ_FILIAL)
		lTemFilial := .F.
	ELSE
		lTemFilial := .T.
	EndIf
	lnLeu := .T.		
End

RestArea(aArea)
Return(lTemFilial)


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥fGM23IncVI  ∫Autor  ≥Glaucia Messina     ∫ Data ≥  28/03/14 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Gera Inconsistencias do SRA para TopConnect                ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥GPEM023- fCargVI                                            ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function fGM23IncVI(cCateg,cEvento, aLogProc, aFilTAF)
Local aArea 	:= GetArea()
Local cAliasSRA	:= GetNextAlias()
Local nI		:= 0
Local cMenIni	:= ""
Local cTitulo	:= ""
Local cSitQuery	:= "%"
Local cQryWhere	:= "%"
Local lOk := .T.

Private  aCIC	:= {}

Default cEvento := "2100"
Default cSituacao := " ADFT"

//-- Modifica variaveis para a Query
For nI:=1 to Len(cSituacao)
	cSitQuery += "'"+Subs(cSituacao,nI,1)+"'"
	If ( nI+1 ) <= Len(cSituacao)
		cSitQuery += "," 
	Else
		cSitQuery += "%" 
	Endif
Next nI

aFilTAF[1]:= SubStr(aFilTaf[1],2,Len(aFilTaf[1])-2) 	
cQryWhere := '% SRA.RA_FILIAL IN ('+ aFilTAF[1] + ') %'

If !ExeInAs400()

	//Query para buscar informacoes Trabalhadores		
	#IFDEF TOP
		BeginSql alias cAliasSRA
			SELECT 
				RA_FILIAL, RA_MAT, RA_CIC, RA_PIS, RA_NOMECMP, RA_NOME, RA_SEXO, 
				RA_RACACOR, RA_ESTCIVI, RA_GRINRAI,RA_TPDEFFI,RA_REGRA,RA_SEQTURN,
				RA_NASC, RA_CODMUNN, RA_NATURAL, RA_CPAISOR, RA_NACIONC,RA_TPPREVI,
				RA_MAE, RA_PAI, RA_NUMCP, RA_SERCP, RA_UFCP, RA_NJUD14,
				RA_NUMRIC,RA_EMISRIC , RA_DEXPRIC, RA_RG, RA_RGEXP,RA_DTRGEXP,
				RA_RNE, RA_RNEORG, RA_RNEDEXP, RA_CODIGO, RA_OCEMIS, RA_OCDTEXP, RA_OCDTVAL, RA_HABILIT,
				RA_CNHORG, RA_DTEMCNH, RA_DTVCCNH, RA_RESEXT,RA_VIEMRAI, RA_SITFOLH,
				RA_LOGRTP, RA_LOGRDSC, RA_LOGRNUM,RA_COMPLEM, RA_BAIRRO, RA_CEP, RA_CEPCXPO, RA_CODMUN,
				RA_ESTADO, RA_PAISEXT, RA_CODMUN, RA_ESTADO, RA_MUNICIP, RA_CPOSTAL, 
				RA_TELEFON, RA_DDDFONE, RA_NUMCELU, RA_DDDCELU,RA_EAPOSEN,
				RA_DATCHEG, RA_DATNATU, RA_CASADBR, RA_FILHOBR,RA_TPJORNA,
				RA_PORTDEF,RA_TELEFON, RA_NUMCELU, RA_EMAIL, RA_EMAIL2, RA_TPCONTR, 
				RA_ADMISSA, RA_DEMISSA, RA_CATEFD,RA_CODFUNC, RA_CARGO, RA_SALARIO,  
				RA_CATFUNC, RA_ALTOPC, RA_OPCAO, RA_CC, RA_CLASEST, RA_CATCNH, RA_UFCNH, RA_CODUNIC
			FROM 
				%table:SRA% SRA 			
			WHERE 
				SRA.%notDel% AND SRA.RA_SITFOLH IN ( %exp:cSitQuery% ) AND %exp:cQryWhere% 
			ORDER BY 
				SRA.RA_FILIAL, SRA.RA_MAT
		EndSql
		dbSelectArea(cAliasSRA)
	#ELSE 
		cAliasSRA := "SRA"
		dbSelectArea(cAliasSRA)
		lDataDBF:= .T.		
	#ENDIF
EndIf

//Posiciona no inicio do arquivo
(cAliasSRA)->(dbGoTop())

aAdd(aLogProc, "")

While (cAliasSRA)->(!EOF())  
	#IFNDEF TOP
		lInconsist:= .F.
		If ((cAliasSRA)->RA_SITFOLH $ cSitQuery) .AND. ;
			(cAliasSRA)->RA_FILIAL $ aFilTAF[2] .AND.;
			((cAliasSRA)->RA_CATEFD $ '101|102|103|104|105|106|301|302|303|305|306|309|701|711|') .OR. EMPTY((cAliasSRA)->RA_CATEFD)	
			lInconsist:= .T.
		EndIf
	#ENDIF
	         
	//Consistir os par‚metros informados
	If !Empty(cCCAte)
		If (cAliasSRA)->RA_CC < cCCDe .Or. (cAliasSRA)->RA_CC > cCCAte
			(cAliasSRA)->(DBSKIP())	
			Loop
		Endif
	Endif
	If !Empty(cNomeAte)
		If (cAliasSRA)->RA_NOME < cNomeDe .Or. (cAliasSRA)->RA_NOME > cNomeAte
			(cAliasSRA)->(DBSKIP())
			Loop	
		Endif
	Endif
	If !Empty(cMatAte)
		If (cAliasSRA)->RA_MAT < cMatDe .Or. (cAliasSRA)->RA_MAT > cMatAte
			(cAliasSRA)->(DBSKIP())
			Loop	
		Endif
	Endif
	If !Empty(cFilAte)
		If (cAliasSRA)->RA_FILIAL < cFilDe .Or. (cAliasSRA)->RA_FILIAL > cFilAte
			(cAliasSRA)->(DBSKIP())
			Loop	
		Endif
	Endif	                                       

	              
	lOk := fG17VSRA (cAliasSRA,2)
	
	if !lOk 
		cTitulo:= OemToAnsi(STR0066)	//"Carga Cadastramento Inicial de Vinculo"
		If  Empty(cMenIni)
			cMenIni := OemToAnsi(STR0084)+":"+" S-2100 "+cTitulo 	//##InconsistÍncias					
			aAdd(aLogProc, cMenIni)
			aAdd(aLogProc, "")
			aAdd(aLogProc, "")  
			aAdd(aLogProc, OemToAnsi(STR0085)) //##"Devido as inconsistencias abaixo: campos sem conteudo ou Trabalhadores com Multiplos Vinculos, os registros n„o ser„o enviados ao TAF:"
		EndIf
	Endif
	(cAliasSRA)->(dbSkip())						
EndDo

aAdd(aLogProc, "")

RestArea(aArea)
Return(aLogProc)







/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥fGM23CC     ∫Autor  ≥Glaucia Messina     ∫ Data ≥  03/04/14 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Carga de Lotacao do Funcionario.                           ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥GPEM023- fCargVI                                            ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Function fGM23CTT()
Local aArea			:= GetArea()
Local aCTT			:= {}
Local cCTT	 		:= ""
Local lSemFilial	:= .F.
Local aFilInTaf		:= {}
Local aArrayFil		:= {}



dbSelectArea("CTT")
CTT->(DbSetOrder(1))
CTT->( dbGoTop() )
	          		  				
While CTT->(!EOF()) 	
	If (!EMPTY(CTT->CTT_CUSTO) .AND. CTT->CTT_TPLOT == "02" )
		//Se CTT exclusiva valida filial
		if empty(CTT->CTT_FILIAL)
			cCTT := ALLTRIM(CTT->CTT_CUSTO)
		Else
			cCTT := ALLTRIM(CTT->CTT_FILIAL+CTT->CTT_CUSTO)
		endif
			
		Aadd(aCTT, {CTT->CTT_FILIAL,; 
					CTT->CTT_CUSTO,;
					CTT->CTT_TIPO2,;
					CTT->CTT_CEI2,;  
					cCTT,;
					CTT->CTT_TPLOT})
	EndIf	
	CTT->(dbSkip())
EndDo
RestArea(aArea)
Return(aCTT)


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥fGM23SM0    ∫Autor  ≥Glaucia Messina     ∫ Data ≥  03/04/14 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Carga de Estabelecimentos                                  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥GPEM023- fCargVI                                            ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Function fGM23SM0()
Local aArea			:= GetArea()
Local aAreaSM0		:= SM0->(GetArea())
Local aEstabele		:= {}
Local cCNPJ			:= ""
Local cFilialLot	:= ""
Local cTipo			:= ""

// Preenche um array com as filiais
DbSelectArea("SM0")
SM0->(DbGoTop())
While SM0->(!EOF())
	cCNPJ	:= ""
	cTipo	:= ""
	cFilialLot := SM0->M0_CODFIL
	If SM0->M0_TPINSC == 1 	//CEI
		cCNPJ:= SM0->M0_CEI
		cTipo:= "4"
	ElseIf SM0->M0_TPINSC == 2 //CNPJ
		cCNPJ:= SM0->M0_CGC
		cTipo:= "1"
	ElseIf SM0->M0_TPINSC ==3 //CPF
		cCNPJ:= SM0->M0_CGC
		cTipo:= "2"
	EndIf
	
	Aadd(aEstabele, {ALLTRIM(cFilialLot),; 
					cCNPJ,;
					cTipo})
	SM0->(dbSkip())
EndDo	
RestArea(aAreaSM0)
RestArea(aArea)
Return(aEstabele)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥fGM23Memo   ∫Autor  ≥Glaucia Messina     ∫ Data ≥  07/04/14 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Carga Campo Memo Carga Trabalhadores                       ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥GPEM023- fCargVI e fCargTSV                                 ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function fGM23Memo(cEvento)
Local aArea			:= GetArea()
Local aAreaSRA		:= SRA->(GetArea())
Local cAliasSRA		:= "SRA"
Local aMemoDefi		:= {}
Local lCargMemo 	:= .F.

// Preenche um array com as filiais
dbSelectArea(cAliasSRA)
(cAliasSRA)->(dbGoTop())
While (cAliasSRA)->(!EOF())
	lCargMemo := .F.
	If cEvento == '2600' .AND. (Empty((cAliasSRA)->RA_DEMISSA)) .AND. ;
	 	(!(Empty((cAliasSRA)->RA_CIC)) .AND. ;
		(!(Empty((cAliasSRA)->RA_NOMECMP)) .OR. !(EMPTY((cAliasSRA)->RA_NOME))) .AND.;
		!(Empty((cAliasSRA)->RA_SEXO)) .AND. !(Empty((cAliasSRA)->RA_RACACOR)) .AND. ;
		!(Empty((cAliasSRA)->RA_GRINRAI)) .AND.;
		!(Empty((cAliasSRA)->RA_NASC)) .AND. !(Empty((cAliasSRA)->RA_CPAISOR)) .AND. ;
		!(Empty((cAliasSRA)->RA_NACIONC)) .AND. ;
		!(Empty((cAliasSRA)->RA_ADMISSA)) .AND. ;
		!(Empty((cAliasSRA)->RA_ESTCIVI)) .AND. ;
		((cAliasSRA)->RA_ESTCIVI $ 'S|C|Q|D|V|') .AND. ;
		((cAliasSRA)->RA_CATEFD $ '201|202|203|304|401|721|722|731|732|734|735|736|741|901|')) .AND. ;
		!EMPTY((cAliasSRA)->RA_OBSDEFI)
		
		lCargMemo := .T.
	ElseIf 	cEvento == '2100' .AND.  (Empty((cAliasSRA)->RA_DEMISSA)) .AND. ;
		(!(Empty((cAliasSRA)->RA_CIC)) .AND. !(Empty((cAliasSRA)->RA_PIS)) .AND.;
		(!(Empty((cAliasSRA)->RA_NOMECMP)) .OR. !(EMPTY((cAliasSRA)->RA_NOME))) .AND.;
		!(Empty((cAliasSRA)->RA_SEXO)) .AND. !(Empty((cAliasSRA)->RA_RACACOR)) .AND. ;
		!(Empty((cAliasSRA)->RA_GRINRAI)) .AND.;
		!(Empty((cAliasSRA)->RA_NASC)) .AND. !(Empty((cAliasSRA)->RA_CPAISOR)) .AND. ;
		!(Empty((cAliasSRA)->RA_NACIONC)) .AND. ;
		!(Empty((cAliasSRA)->RA_ADMISSA)) .AND. !(Empty((cAliasSRA)->RA_VIEMRAI)) .AND. ;
		!(Empty((cAliasSRA)->RA_TPPREVI)) .AND. ;																
		!(Empty((cAliasSRA)->RA_TPJORNA)) .AND. !(Empty((cAliasSRA)->RA_CARGO)) .AND. ;
		!(Empty((cAliasSRA)->RA_CODFUNC)) .AND. ;
		!(Empty((cAliasSRA)->RA_CATFUNC)) .AND. !(Empty((cAliasSRA)->RA_TPCONTR)) .AND. ;
		!(Empty((cAliasSRA)->RA_CC)) .AND. ;
		!(Empty((cAliasSRA)->RA_ESTCIVI)) .AND. ;
		!(Empty((cAliasSRA)->RA_OPCAO)) .AND. ;
		((cAliasSRA)->RA_ESTCIVI $ 'S|C|Q|D|V|') .AND. ;
		(cAliasSRA)->RA_CATEFD $ '101|102|103|104|105|106|301|302|303|305|306|309|701|711|') .AND. ; 
		!EMPTY((cAliasSRA)->RA_OBSDEFI)
		
		lCargMemo := .T.
	EndIf
	
	If lCargMemo 
		Aadd(aMemoDefi,{;
   			(cAliasSRA)->RA_FILIAL,;
   			(cAliasSRA)->RA_MAT,;
   			(cAliasSRA)->RA_OBSDEFI})
   	EndIf
   	
	(cAliasSRA)->(dbSkip())
EndDo	
RestArea(aAreaSRA)
RestArea(aArea) 
Return(aMemoDefi)


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥fGM23Tur    ∫Autor  ≥Glaucia Messina     ∫ Data ≥  09/04/14 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Carga Campo Turno/Horario Trabalhadores com Vinculo        ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥GPEM023- fCargVI                                            ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function fGM23Tur(cAliasSRA,cTurno,cRegra,cSeqT)
Local aArea		:= GetArea()
Local aTurnos	:= {}
Local aAreaSR6  	:= SR6->(GetArea())
Local aAreaSPA  	:= SPA->(GetArea()) 
Local aAreaSPJ  	:= SPJ->(GetArea())
Local cCod			:= ""	
Local lSemFilial := .F.
lOCAL lRegra := .F.
Local lTurno := .F.
lOCAL cChaveSPA := ""
lOCAL cChaveSR6 := ""
Local cChaveSPJ := ""
Local cSeek := ""
Local nPosH := ""
Local cChave := ""
Local lErro := .F.
Local cDia  := ""


Default cTurno:=""
Default cRegra:=""
Default cSeqT:=""


dbSelectArea("SR6")
dbSelectArea("SPJ")	
dbSelectArea("SPA")

SR6->(dbSetOrder(1))
SPA->(dbSetOrder(1))
SPJ->(dbSetOrder(1))
SR6->(dbGoTop()) 

	if empty(cTurno)
		cTurno := (cAliasSRA)->RA_TNOTRAB
	endif
	if empty(cRegra)
		cRegra:=(cAliasSRA)->RA_REGRA
	Endif
	if empty(cSeqT)
		cSeqT:=(cAliasSRA)->RA_SEQTURN 
	Endif


		if empty(SR6->R6_FILIAL)
			lSemFilial := .T. 
		Endif
		
		//Procura Regra
		lRegra := .F. 
		dbSelectArea("SPA")
		SPA->(dbGoTop()) //Posiciona no inicio da tabela de regras
		if empty(spa->pa_filial) 
			cChaveSPA := xFilial("SPA")+ cRegra
		else
			cChaveSPA := spa->pa_filial +  cRegra
		Endif
		if dbseek(cChaveSPA) // so gera se a regra for encontrada
			lRegra := .T.
		Endif
		  
		//Procura Turno
		lTurno := .F.
		dbSelectArea("SR6")
		SR6->(dbGoTop()) //Posiciona no inicio da tabela de regras
		IF empty(SR6->R6_FILIAL)
			cChaveSR6 := xFilial("SR6")+ cTurno
		Else
			cChaveSR6 := SR6->R6_FILIAL+ cTurno
		Endif
		if dbseek(cChaveSR6) // so gera se o turno for encontrado
			lTurno := .T.
		Endif
		
		lErro := .F.
		if lTurno .and. lRegra 
			dbSelectArea("SPJ")
			SPJ->(dbGoTop()) //Posiciona no inicio do arquivo temporario
			IF empty(spj->pj_filial) 
				cChaveSPJ := xFilial("SPJ")+ cTurno + cSeqT + "1"
			else
				cChaveSPJ := spj->pj_filial + cTurno + cSeqT + "1"
			Endif			 
			if dbseek(cChaveSPJ) // so gera se o turno for encontrado
				While SPJ->(!EOF()) .AND.;
			 	(( empty(spj->pj_filial) .AND. cTurno + cSeqT == spj->PJ_TURNO + SPJ->PJ_SEMANA) .or.;
			  	( !empty(spj->pj_filial) .AND. xFilial("SPJ") +cTurno + cSeqT == spj->pj_filial + spj->PJ_TURNO + SPJ->PJ_SEMANA))

					//Controle para gravar o domingo
					cDia := SPJ->PJ_DIA
					if cDia == "1" 
						cDia := "8"
					Endif

					//Monta chave de busca									
					if Empty(SPJ->PJ_FILIAL)
						cSeek := SPJ->PJ_TURNO + SPA->PA_CODIGO + SPJ->PJ_SEMANA + cDia
					Else
						cSeek := SPJ->PJ_FILIAL + SPJ->PJ_TURNO + SPA->PA_CODIGO + SPJ->PJ_SEMANA + cDia
					Endif
					if (SPJ->PJ_SAIDA4 + SPJ->PJ_SAIDA3 + SPJ->PJ_SAIDA2 + SPJ->PJ_SAIDA1 == 0) .OR. (SPJ->PJ_TPDIA <> "S")
						lErro := .T.
					Endif
												
					nPosH 	:= aScan( aTurnos , { |x| x[2] == cSeek  } )
					if nPosH == 0 .and. !lErro 
						if Empty(SPJ->PJ_FILIAL)
							cChave := SPJ->PJ_TURNO + SPA->PA_CODIGO + SPJ->PJ_SEMANA + cDia
						Else
							cChave := SPJ->PJ_FILIAL + SPJ->PJ_TURNO + SPA->PA_CODIGO + SPJ->PJ_SEMANA + cDia
						Endif
						
						aAdd	( aTurnos ,{cChave,;						
											cDia})
					Endif
					SPJ->(dbSkip())
				Enddo 
			Endif
		Endif
	
	
RestArea(aAreaSR6)
RestArea(aAreaSPJ)
RestArea(aAreaSPA)
RestArea(aArea)

Return (aTurnos)


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥fGM23Afast   ∫Autor  ≥Glaucia Messina     ∫ Data ≥  26/03/14 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Verifica se ha cadastro especifico para vinculo  e devolve ∫±±
±±∫          ≥ os dados em formato de array.                              ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥GPEM023- GPEM026                                            ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function fGM23Afast(cFil,cMat,dDataRef)
Local aArea 	:= GetArea()
Local aAfastFun := {}

dbSelectArea("SR8")
SR8->(DbSetOrder(1))
SR8->(MsSeek(cFil + cMat))

While !SR8->(Eof()) .And. (cFil + cMat == SR8->R8_FILIAL + SR8->R8_MAT)
   If (SR8->R8_DATAINI <= dDataRef) .And. Empty(SR8->R8_DATAFIM)
   	   	Aadd(aAfastFun,{;
	   		dTos(SR8->R8_DATAINI),;
	   		SR8->R8_TPEFD })
	EndIf
	SR8->(dbSkip())
Enddo

RestArea(aArea)
Return(aAfastFun)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥ FSubst        ≥ Autor ≥ Cristina Ogura   ≥ Data ≥ 17/09/98 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao que substitui os caracteres especiais por espacos   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ FSubst()                                                   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ GPEM610                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function FSubst(cTexto)

Local aAcentos:={}
Local aAcSubst:={}
Local cImpCar := Space(01)
Local cImpLin :=""
Local cAux 	  :=""
Local cAux1	  :=""   
Local nTamTxt := Len(cTexto)	
Local j
Local nPos
  
// Para alteracao/inclusao de caracteres, utilizar a fonte TERMINAL no IDE com o tamanho
// maximo possivel para visualizacao dos mesmos.
// Utilizar como referencia a tabela ASCII anexa a evidencia de teste (FNC 807/2009).

aAcentos :=	{;
			Chr(199),Chr(231),Chr(196),Chr(197),Chr(224),Chr(229),Chr(225),Chr(228),Chr(170),;
			Chr(201),Chr(234),Chr(233),Chr(237),Chr(244),Chr(246),Chr(242),Chr(243),Chr(186),;
			Chr(250),Chr(097),Chr(098),Chr(099),Chr(100),Chr(101),Chr(102),Chr(103),Chr(104),;
			Chr(105),Chr(106),Chr(107),Chr(108),Chr(109),Chr(110),Chr(111),Chr(112),Chr(113),;
			Chr(114),Chr(115),Chr(116),Chr(117),Chr(118),Chr(120),Chr(122),Chr(119),Chr(121),;
			Chr(065),Chr(066),Chr(067),Chr(068),Chr(069),Chr(070),Chr(071),Chr(072),Chr(073),;
			Chr(074),Chr(075),Chr(076),Chr(077),Chr(078),Chr(079),Chr(080),Chr(081),Chr(082),;
			Chr(083),Chr(084),Chr(085),Chr(086),Chr(088),Chr(090),Chr(087),Chr(089),Chr(048),;
			Chr(049),Chr(050),Chr(051),Chr(052),Chr(053),Chr(054),Chr(055),Chr(056),Chr(057),;
			Chr(038),Chr(195),Chr(212),Chr(211),Chr(205),Chr(193),Chr(192),Chr(218),Chr(220),;
			Chr(213),Chr(245),Chr(227),Chr(252);
			}
			
aAcSubst :=	{;
			"C","c","A","A","a","a","a","a","a",;
			"E","e","e","i","o","o","o","o","o",;
			"u","a","b","c","d","e","f","g","h",;
			"i","j","k","l","m","n","o","p","q",;
			"r","s","t","u","v","x","z","w","y",;
			"A","B","C","D","E","F","G","H","I",;
			"J","K","L","M","N","O","P","Q","R",;
			"S","T","U","V","X","Z","W","Y","0",;
			"1","2","3","4","5","6","7","8","9",;
			"E","A","O","O","I","A","A","U","U",;
			"O","o","a","u";
			}

For j:=1 TO Len(AllTrim(cTexto))
	cImpCar	:=SubStr(cTexto,j,1)
	//-- Nao pode sair com 2 espacos em branco.
	cAux	:=Space(01)  
    nPos 	:= 0
	nPos 	:= Ascan(aAcentos,cImpCar)
	If nPos > 0
		cAux := aAcSubst[nPos]
	Elseif (cAux1 == Space(1) .And. cAux == space(1)) .Or. Len(cAux1) == 0
		cAux :=	""
	EndIf		
    cAux1 	:= 	cAux
	cImpCar	:=	cAux
	cImpLin	:=	cImpLin+cImpCar

Next j

//--Volta o texto no tamanho original
cImpLin := Left(cImpLin+Space(nTamTxt),nTamTxt)

Return cImpLin