#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"	
#INCLUDE "GPEM023.CH"

Static nOrdemMult	:= 0
Static lTemGC		:= fIsCorpManage( FWGrpCompany() ) // verifica se a empresa tem gestao corporativa

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GPEM023E ³ Autor ³ Marcia Moura                                ³ Data ³ 10/11/2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de Envio de Eventos - Funcionarios                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEM023E()                                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista     ³ Data     ³ FNC/Requisito  ³ Chamado ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcia Moura |01/12/2015|                |TTHNTA   |Integracao do registro S-2100 com o TAF    ³±±
±³Christiane V.|11/12/2015|                 |TTTTA0   |Correção na função fGM23Vinc() para excluir³±±
±±³             |          |                |         |campos não utilizados da tabela RFZ.       ³±±
±±³Marcia Moura |15/06/2016|                |TVFSO4   |Adaptacao para o leiaute 2.2.3             ³±±
±±³Marcia Moura |19/08/2016|                |TVMRZU   |Utilizacao do codigo unico do SRA para     ³±± 
±±³             |          |                |         |identificacao do funcionario no TAf         ³±
±±³Marcia Moura |26/08/2016|                |TVMRZU   |Tratamento para o Novo Status da TafGetStat³±±
±±³             |          |                |         |-1, que significa registro não encontrado  ³±±
±±³Marcia Moura |12/09/2016|                |TVXAE2   |Inclusao   tratamento para a Lei de Anistia³±±
±±³             |          |                |         |anteriormente o campo era um combo e na    ³±±
±±³             |          |                |         |ultima versao esocial (2.2) o campo passa  ³±±
±±³             |          |                |         |a ser um campo de 13 caracteres livre digi-³±±
±±³             |          |                |         |cao, atualizaremos o campo na Carga Inicial³±±
±±³Marcos Cout. |26/04/2017|  DRHESOCP-     |         |Realizar a implantação da geração do Vínculo±±
±±³             |          |                |         |Inicial do trabalhado (S-2100)             ³±±
±±³Marcos Cout. |11/05/2017|  DRHESOCP-237  |         |Realizar ajustes na função fGM23DEP() para *±±
±±³             |          |                |         |adequar a geração do evento S-2300         ³±±
±±³Marcia Moura |12/05/2017|  DRHESOCP-222  |         |Realizar ajustes na função fGM23Tur() para *±±
±±³             |          |                |         |adequar a geração do evento S-2206         ³±±
±±³Marcia Moura |02/06/2017|DRHESOCP-316    |         |Pacote para Atendimento                    ³±±
±±³Marcos Cout  ³12/06/2017³DRHESOCP-389    ³         ³War Room + Merge                           ³±±
±±³             ³          ³                ³         ³Subir fontes para release superior (17)    ³±±
±±³Marcos Cout  |12/06/2017|DRHESOCP-398    |         ³Realizar ajustes na função que valida os   ³±±
±±³             |          |                |         ³campos do eSocial                          ³±±
±±³MArcia Moura ³23/06/2017³DRHESOCP-470    ³         ³Inclusao de novos campos para temporario   ³±±
±±³MArcia Moura ³05/07/2017³DRHESOCP-569    ³         ³Correcao do campo ra_ctpcd na query        ³±±
±±³MArcia Moura ³05/07/2017³DRHESOCP-554    ³         ³Correcao no relatorio de inconsistencia    ³±±
±±³MArcia Moura ³07/07/2017³DRHESOCP-576    ³         ³Correcao no codigo unico, data de nasciment³±±
±±³             ³          ³                ³         ³e relatorio de inconsistencias             ³±±
±±³Marcia Moura ³07/07/2017³DRHESOCP-567    ³         ³Correcao na geracao de horarios para seq.  ³±±
±±³             ³          ³                ³         ³com o dom.trabalhado. Gravaremos como dia 8³±±
±±³Oswaldo L    ³19/07/2017³DRHESOCP- 635   ³         ³Ajuste do DE\PARA da tabela de dependente  ³±±
±±³             ³          ³                ³         ³do e-Social para o protheus                ³±±
±±³Oswaldo L    ³19/07/2017³DRHESOCP-635    ³         ³Ajuste conversao de campo data             ³±±
±±³Oswaldo L    ³19/07/2017³DRHESOCP-646    ³         ³Gerar tipo 08 da tabela de depend do TAF   ³±±
±±³Oswaldo L    ³27/07/2017³DRHESOCP-697    ³         ³Ajuste  func comissionado e correção  do   ³±±
±±³             ³          ³                ³         ³posicionamento do ponteiro  SRA            ³±±
±±³Oswaldo L    ³27-07-2017³DRHESOCP-699    ³         ³Unificar opções da Tag undSalFixo          ³±±
±±³Marcos Cout  ³28/07/2017³DRHESOCP-703    ³         ³Realizar ajustes estéticos e padronizados  ³±±
±±³             ³          ³                ³         ³no relatório de Carga Inicial dos Eventos  ³±±
±±³Oswaldo L    ³27-07-2017³ DRHESOCP-592   ³         ³Unificar a lista de opções da Tag          ³±±
±±³             ³          ³ SubTask 709    ³         ³<estCiv>                                   ³±±
±±³Eduardo Vic  ³04/08/2017³DRHESOCP-772    ³         ³Inclusão de laço pra envio de dados de 	  ³±±
±±³             ³          ³                ³         ³todas as filiais, ajustes de conversão de  ³±± 
±±³             ³          ³                ³         ³data de nascimento de dependentes          ³±±
±±³Eduardo Vic  ³08/08/2017³DRHESOCP-781    ³         ³Ajustes da query e condicional para buscade³±± 
±±³             ³          ³                ³         ³filial posicionada                         ³±±
±±³Eduardo V    ³11/08/2017³DRHESOCP-781    ³         ³Correções de erros apontadas a issue 592   ³±±
±±³Eduardo V    ³21/08/2017³DRHESOCP-899    ³         ³Trat. no campo RA_TPCONTR, onde em caso  do³±±
±±³Eduardo V    ³          ³                ³         ³mesmo esteja vazio,preencher com "1" o xml.³±±
±±³Marcos Cout  |29/08/2017|DRHESOCP-708    |         |Realizar a tratativa da TAG <estCiv> para  ³±±
±±³             |          |                |         |tratar a estado "União Estavel"            ³±±
±±|Marcos Cout. |08/09/2017|DRHESOCP-887    |         |Unificação das rotinas de integração dos   |±±
±±|             |          |                |         |trabalhadores. Ajustada rotina fintAdmiss  |±±
±±|Claudinei S. |11/09/2017|DRHESOCP-729    |         |Leiaute 2.3,ajuste em n fCargVI() adequação|±±
±±|             |          |                          |do XML para os funcionários temporários    |±±
±±|             |          |                          |tabela RBW.                                |±±
±±³Marcos Cout  |14/09/2017|DRHESOCP-1018   |         |Realizando o ajuste necessário para que o  ³±±
±±³             |          |                |         |sistema realize a validação do layout dispo³±±
±±³             |          |                |         |_nível no ambiente para fazer a integração ³±±
±±³             |          |                |         |entre o SIGAGPE e o SIGATAF                ³±±
±±³Cecilia C.   |24/10/2017|DRHESOCP-1592   |         |Ajuste para leiaute 2.4 na geração da tag  ³±±
±±³             |          |                |         |<tmpPar> dos eventos S-2200 e A-2206.      ³±±
±±³Cecilia C.   |03/11/2017|DRHESOCP-1766   |         |Ajuste para leiautes 2.3 e 2.4 na carga ini³±±
±±³             |          |                |         |cial tag <localTrabGeral> do evento S-2200.³±±
±±³Cecilia C.   |06/11/2017|DRHESOCP-1802   |         |Ajuste para leiaute 2.4 na geração da tag  ³±±
±±³             |          |                |         |<sucessaoVinc> do evento S-2200, tag       ³±±
±±³             |          |                |         |<tpRegTrab> do S-2206.                     ³±±
±±³Marcos Cout. |28/12/2017|DRHESOCP-2631   |         |Ajustes no retorno do campo RA_DEMISSAO    ³±±
±±³             |          |                |         |Converter de data para string              ³±±
±±³Cecília Carv |08/01/2018|DRHESOCP-2682   |         |Ajuste para geração de contrato intermiten-³±±
±±³             |          |                |         |te - evento S-2200.                        ³±±
±±³Julio Silva  |29/01/2018|MPRIMESP-12929  |         |Ajuste para que seja importado o dependente³±±
±±³             |          |                |         |corretamente no envento  S-2200.           ³±±
±±³Marcos Cout. |09/02/2017|DRHESCOP-2924   |         |Realizado ajuste na função responsavel por ³±±
±±³             |          |                |         |retornar os dados dos dependenes fGM23Dep  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fCargVI   ³ Autor ³ Glaucia Messina       ³ Data ³21/03/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Realiza carga S-2100- Trabalhadores no TAF                  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³fCargVI()                                             	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023						                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function fCargVI(nPar1, aLogProc, nPar2, aDados, aPar3,nPar4,cVersEnvio)

Local cDadosFunc
Local cSitQuery		:= "%"
Local cAliasfun		:= "SRA"
Local CodUnico		:= ""
Local cAliasSRA		:= GetNextAlias()
Local cEstb			:= ""
Local cFilQry		:= ""
Local cQryFil		:= ""
Local cFilEnv		:= ""
Local cTrabVincu	:= "%'101','102','103','104','105','106','111','301','302','303','306','307','309'%" //Trabalhador com vinculo

Local nHrInicio
Local nHrFim
Local nX 			:= 0
Local nI			:= 0
Local nK			:= 0
Local nTamFil		:= 0
Local nContador		:= 0
Local nContErr		:= 0
Local nOpcaP		:= 0

Local lPosVarAux    := .F.
Local lGeraTAF		:= .T.
Local lTemRegs		:= .F.

Local aErros		:= {}
Local aArea		 	:= GetArea()
Local aEstb			:= {}
Local aFilTAF		:= ""
Local aAreaQuery	:= ""
Local aAuxDados		:= {}
Local aConcat		:= {}
Local aFilial		:= {}
Local aArrayFil		:= {}

Default cSituacao 	:= " ADFT"
Default cVersEnvio 	:= "2.2"
Default nPar1 		:= ""
Default nPar2 		:= date()
Default nPar4 		:= 1
Default aPar3 		:= {}

nOpcaP := nPar1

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

cFilEnv := aPar3[nPar4,2]
aFilTAF := fGM23Fil(aPar3,nPar4)

Aadd(aFilial,{aPar3,aArrayFil,cFilEnv})

If nOpcAP == 1

	//Pre-Cargas
	nHrInicio	:= Seconds()
	aEstb		:= fGM23SM0(.T., .T.) 
	nTamFil		:= Len(aEstb[1,1])

	For nI := 1 To Len(aEstb)
        cEstb := aEstb[nI,1]
        If cEstb >= Alltrim(cFilDe) .And. cEstb <= Alltrim(cFilAte) .And. !aEstb[nI,4]  
            cFilQry += cEstb
            If aScan(aDados, {|x| OemToAnsi(STR0219) $ x }) == 0
                aAdd( aDados, "")
                aAdd( aDados, OemToAnsi(STR0219)) //"Funcionários devem estar vinculados a uma filial ou obra própria da empresa. Verifique Dados da Filial - Módulo SIGACFG"
                aAdd( aDados, OemToAnsi(STR0220)) //"Os funcionários da(s) filial(is) abaixo estão vinculados a uma sub-empreitada ou ou os dados da obra não foram encontrados na tabela F0F, por isso não serão integrados:"
            Endif
            If aScan(aDados, {|x| OemToAnsi(STR0086) + " : " +cEstb $ x }) == 0
                Aadd(adados, OemToAnsi(STR0086) + " : " +cEstb)
            Endif
        Endif
    Next nI		 

	aAdd( aDados, "")

	cFilQry := fSqlIN( cFilQry, nTamFil)
	
	If Empty(cFilQry)
		cFilQry := "''"
	Endif
	
	//Busca informacoes SRA-Funcionarios 
	
	If !ExeInAs400()
		cQryFil	:= '% SRA.RA_FILIAL NOT IN ('+ cFilQry + ') %'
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
				SRA.RA_FILIAL IN(%exp:aFilTAF[1]%) AND
				SRA.RA_FILIAL >= (%exp: cFilDe%) AND SRA.RA_FILIAL <= (%exp: cFilAte%)
				AND SRA.RA_MAT >= (%exp: cMatDe%) AND SRA.RA_MAT <= (%exp: cMatAte%)
				AND SRA.RA_CC >= (%exp: cCCDe%) AND SRA.RA_CC <= (%exp: cCCAte%)
				AND SRA.RA_SITFOLH IN ( %exp:cSitQuery% )
				AND SRA.RA_CATEFD IN ( %exp:cTrabVincu% ) 
				AND %exp:cQryFil%
				AND SRA.%notDel% 
			ORDER BY 
			SRA.RA_FILIAL, SRA.RA_MAT
		EndSql
		dbSelectArea(cAliasSRA)
		lPosVarAux    := .T.
	EndIf

	//Posiciona no inicio do arquivo
	(cAliasSRA)->(dbGoTop())
	nK := 0

	While (cAliasSRA)->(!EOF())
		lTemRegs := .T.
		ProcRegua(nK++)
		
		If lPosVarAux
			//na funcao fG17VSRA sistema carrega o conteúdo do ponteiro SRA para a memória, mas no caso da query ter sido aberta com um Alias Auxiliar, o SRA oficial não estara posicionado
			dbselectArea(cAliasFun)	
			DbSetOrder( 1 )
			DbSeek((cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_MAT)
		EndIf
		
		aAuxDados := {}
		lGeraTAF:= fG17VSRA(cAliasSRA, 2,/*nopc*/,@aAuxDados)	
		//Consistir os parâmetros informados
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
			If DbSeek((cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_MAT)
				IF  SRA->( RecLock( "SRA" , .F. ) ) 
					If	SRA->( FieldPos( "RA_CODUNIC" ) ) > 0 
						IF EMPTY(SRA->RA_CODUNIC)
							SRA->RA_CODUNIC := fRACodUnic()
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
			
			//Layout 2.3 do eSocial
			If( cVersEnvio >= "2.3" )
				lRet:= fIntAdmiss(cAliasSRA,/*lAltCad*/,3,"S2200",/*cTFilial*/,/*aDep*/,CodUnico,/*oModel*/, "CRG", @aErros, cVersEnvio,,aFilial)
			EndIf//Layout 2.3
			//Filial/Mat.: - CPF
			cDadosFunc := OemToAnsi(STR0143) + " " + (cAliasSRA)->RA_FILIAL + "/" + (cAliasSRA)->RA_MAT + " - " + OemToAnsi(STR0088) +": " + (cAliasSRA)->RA_CIC + " - " + (cAliasSRA)->RA_NOMECMP
					
			If Len( aErros ) <= 0
				//--------------------------------------------------------------
				//| Os erros serão impressos alinhados | Tamanho cabecalho: 132
				//| Colunas: Eventos (25+1) | Item/Registro (77+1) | Status (26)
				//| PADR("Eventos", 25) + " " + PADR("ITEM/REGISTRO", 77) + " " + PADR("STATUS", 26))
				//------------------------------------------------------------------------------------------------------------------------------------
				//Trabalhador               XYZABC1230                                                                    Enviada ao TAF com sucesso."
				aAdd( aDados, PADR(OemToAnsi(STR0166), 25) + " " + PADR(cDadosFunc, 77) + " " + PADR(OemToAnsi(STR0030), 26) )

				//Tratativa do estado civil do trabalhador
				If ( (cAliasSRA)->RA_ESTCIVI $ "M|O")
					aAdd( aDados, OemToAnsi(STR0168) ) //"O registro foi integrado, entretanto sem a tag <estCiv>. O Est. Civil do trab. não corresponde a nenhuma categoria válida do eSocial."
					aAdd(aDados, "" )
				EndIf

				nContador++
			Else
				//Le o erro e quebra num array de acordo com a quantidade de enter
				aConcat := StrTokArr(aErros[1], chr(13)+chr(10))
				
				//Adiciona cabeçalho do erro (Filial + Matricula - Não enviado ao TAF)
				//------------------------------------------------------------------------------------------------------------------------------------
				//Trabalhador               XYZABC1230                                                                    Nâo Enviada ao TAF         "
				//Comentario do erro
				//
				//------------------------------------------------------------------------------------------------------------------------------------
				aAdd( aDados, PADR(OemToAnsi(STR0166), 25) + " " + PADR(cDadosFunc, 77) + " " + PADR(OemToAnsi(STR0029), 26) )
				
				//Atribui o erro no aDados para impressão em tela
				If( Len(aErros) == 1 )
					//Se o erro for referente ao afastamento #32#
					If(aErros[1] == "AFAST")
						aErros := {}
						aAdd( aDados, OemToAnsi(STR0172)) //"Não sera possivel efetuar a integração. O trabalhador possui afastamento com o tipo '32'. Verifique a situação e tente novamente."
					
					//Se o erro for referente ao tipo de jornada
					ElseIf(aErros[1] == "TPJORN")
						aErros := {}
						aAdd( aDados, OemToAnsi(STR0173)) //"Não será possível efetuar a integração. O trabalhador possui um turno de trabalho descontinuado ou inválido para o eSocial."
					//Se o erro for referente a um erro qualquer
					Else
						aAdd(aDados, aErros[1] )
					EndIf
				Else
					For nX := 2 To len(aConcat) step 2
						aAdd(aDados, aConcat[nX] )
					Next
				EndIf 

				//Atribui o erro no aDados para impressão em tela
				For nX := 1 To len(aAuxDados)
					aAdd(aDados, aAuxDados[nX] )
				Next 
				nContErr++
				aAdd(aDados, "" )
			EndIf
		Else
			nContErr++
			//Filial/Mat.: - CPF
			cDadosFunc := OemToAnsi(STR0143) + " " + (cAliasSRA)->RA_FILIAL + "/" + (cAliasSRA)->RA_MAT + " - " + OemToAnsi(STR0088) +": " + (cAliasSRA)->RA_CIC + " - " + (cAliasSRA)->RA_NOMECMP
			
			aAdd( aDados, PADR(OemToAnsi(STR0166), 25) + " " + PADR(cDadosFunc, 77) + " " + PADR(OemToAnsi(STR0029), 26) )
			
			//Atribui o erro no aDados para impressão em tela
			For nX := 1 To len(aAuxDados)
				aAdd(aDados, aAuxDados[nX] )
			Next
			aAdd(aDados, "" ) 
		EndIf
					
		//Incrementa regua
		IncProc(OemToAnsi(STR0069) + " " +(cAliasSRA)->RA_FILIAL+ "-" +(cAliasSRA)->RA_MAT) //##"Gerando o registro de: "
								
		(cAliasSRA)->(DBSKIP())	 
	EndDo

	If lTemRegs	
		aAdd(aDados,"")
		aAdd(aDados,(OemToAnsi(STR0111)+" "+ OemToAnsi(STR0110) + " " + OemToAnsi(STR0166) ))	//"Resumo" ###"Carga Inicial" "Trabalhador"
		aAdd(aDados, OemToAnsi(STR0009)+": " +  SecsToTime(nHrInicio))							//Inicio Processamento: A
		nHrFim := SecsToTime(Seconds())
		aAdd(aDados,+OemToAnsi(STR0010)+":    " + nHrFim)											//Fim Processamento:    A   
		aAdd(aDados,"")
		aAdd(aDados,OemToAnsi(STR0077)+": " + SecsToTime(Seconds() - nHrInicio))		//Duracao do Processamento
		aAdd(aDados,OemToAnsi(STR0078)+": "+ ALLTRIM(STR(nContador)))						//Quantidade Registro(s) enviado(s) ao TAF
		aAdd(aDados,OemToAnsi(STR0151)+": "+ ALLTRIM(STR(nContErr)))						//Quantidade Registros Não Enviados ao TAF
		aAdd(aDados,"")
		aAdd(aDados,"")
	Endif
ElseIf nOpcAP == 2
	fGM23IncVI(cTrabVincu,"2100",aLogProc,aFilTAF,cVersEnvio)
EndIf
	
RestArea(aArea)

Return()

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fM23Pais  ³ Autor ³ Glaucia Messina       ³ Data ³25/03/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Transforma o cod Pais de 5 digitos para 3 digitos           ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³fM23Pais()                                             	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³ cPais com 5 digitos - IBGE e todo ERP                      ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cPais com 3 digitos - Tab 22 eSocial                       ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³GPEM023- fCargVI	    		                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Function fM23Pais(cPaisIBGE)
Local aArea		:= GetArea()
Local cPaisRFB := cPaisIBGE

If len(cPaisIBGE) == 5
    cPaisRFB := SUBSTR(cPaisIBGE,2,3)
    //Retirado o tratamento pois o leiaute prevê o pais com 3 dígitos e a tabela 06 Paises não remove o 0(zero).
    //If LEFT(cPaisRFB,1) == "0"
    //cPaisRFB := SUBSTR(cPaisRFB,2,2)
    //EndIf
EndIf

RestArea(aArea)
Return cPaisRFB


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fGM23Dep    ºAutor  ³Glaucia Messina     º Data ³  25/03/14 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se há dependentes e carrega Array para Carga      º±±
±±º          ³ trabalhador                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM023- GPEM026                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fGM23Dep(cFilTrab, cMatTrab)
Local aArea := GetArea()
Local aDep := {}
Local nPosDpInc := SRB->(ColumnPos("RB_INCT"))
Local cIncTrab := "N"

dbSelectArea("SRB")
SRB->(DbSetOrder(1))
SRB->(MsSeek(cFilTrab + cMatTrab))

While !SRB->(Eof()) .And. (cFilTrab + cMatTrab == SRB->RB_FILIAL + SRB->RB_MAT)
   	If ((SRB->RB_DTBAIXA == CToD("  /  /  ") .OR. SRB->RB_DTBAIXA > dDataBase) .AND. !EMPTY(SRB->RB_TPDEP))
   	
   		If(nPosDpInc > 0)
   			cIncTrab := Iif( SRB->RB_INCT $ " |1","N","S" )
   		EndIf
   	
			Aadd(aDep,{	SRB->RB_TPDEP,;
						AllTrim(SRB->RB_NOME),;
						DtoS(SRB->RB_DTNASC),;
						AllTrim(SRB->RB_CIC),;
						Iif(SRB->RB_TIPIR   == "4","N","S"),;
						Iif(SRB->RB_TIPSF   == "3","N","S"),;
						Iif(SRB->RB_PLSAUDE == "1","S","N"),;
						AllTrim(SRB->RB_COD),;
						cIncTrab})
	EndIf
	SRB->(dbSkip())
Enddo

RestArea(aArea)
Return(aDep)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fGM23Vinc   ºAutor  ³Glaucia Messina     º Data ³  26/03/14 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se ha cadastro especifico para vinculo  e devolve º±±
±±º          ³ os dados em formato de array.                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM023- GPEM026                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fGM23Vinc(cFil,cMat,cVersEnvio,oMdl)
Local aArea      := GetArea()
Local aVinculo   := {}
Local AliasRFZ   := "RFZ"
Local lRfzCmp    := RFZ->( ColumnPos( "RFZ_DTTRA" ) ) > 0
Local cRFZtpadm  := ""
Local cRFZindadm := ""
Local cRFZindpem := ""
Local cRFZcnpjan := ""
Local cRFZmatant := ""
Local cRFZdtadn  := Ctod("  /  /    ")
Local cRFZobsvan := ""
Local cRFZdttra  := Ctod("  /  /    ")

Default cVersEnvio := "2.2"
Default oMdl := Nil

If Upper(AllTrim(FunName())) == "GPEA926"
	cRFZtpadm  := oMdl:GetValue("RFZ_TPADM")
	cRFZindadm := oMdl:GetValue("RFZ_INDADM")	
	cRFZindpem := oMdl:GetValue("RFZ_INDPEM")
	cRFZcnpjan := oMdl:GetValue("RFZ_CNPJAN")
	cRFZmatant := oMdl:GetValue("RFZ_MATANT")
	cRFZdtadn  := oMdl:GetValue("RFZ_DTADAN")
	cRFZobsvan := oMdl:GetValue("RFZ_OBSVAN")
	If lRfzCmp .And. cVersEnvio >= "2.4"
	    cRFZdttra := oMdl:GetValue("RFZ_DTTRA")
   EndIf 
   	Aadd(aVinculo,{;
   		cRFZtpadm,;
   		cRFZindadm,;
   		IIf(cRFZindpem=="S","1","2"),;
       cRFZcnpjan,;
       cRFZmatant,;
       cRFZdtadn,;
       ALLTRIM(SUBSTR(cRFZobsvan,1,254)),;
       cRFZdttra})   
Else
	dbSelectArea(AliasRFZ)
	RFZ->(DbSetOrder(1))
	RFZ->(MsSeek(cFil + cMat))
	
	While !RFZ->(Eof()) .And. (cFil + cMat == RFZ->RFZ_FILIAL + RFZ->RFZ_MAT)
	   	If !(EMPTY(RFZ->RFZ_TPADM)) .AND. !(EMPTY(RFZ->RFZ_INDADM)) .AND. !(EMPTY(RFZ->RFZ_INDPEM))
	   	   	Aadd(aVinculo,{;
		   		RFZ->RFZ_TPADM,;
		   		RFZ->RFZ_INDADM,;
		   		IIf(RFZ->RFZ_INDPEM=="S","1","2"),;
		       RFZ->RFZ_CNPJAN,;
		       RFZ->RFZ_MATANT,;
		       RFZ->RFZ_DTADAN,;
		       ALLTRIM(SUBSTR(RFZ->RFZ_OBSVAN,1,254)),;
		       Iif(cVersEnvio >= "2.4" .And. lRfzCmp,RFZ->RFZ_DTTRA,Ctod("  /  /    "))})
		EndIf
		RFZ->(dbSkip())
    Enddo
EndIf

RestArea(aArea)
Return(aVinculo)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fGM23Sind   ºAutor  ³Glaucia Messina     º Data ³  27/03/14 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carga de Sindicatos                                        º±±
±±º          ³ devolve em formato de array.                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM023- fCargVI                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fGM23Func   ºAutor  ³Glaucia Messina     º Data ³  28/03/14 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carga de Funcao e CBO                                      º±±
±±º          ³ devolve em formato de Logica                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM023- fCargVI                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fGM23IncVI  ºAutor  ³Glaucia Messina     º Data ³  28/03/14 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera Inconsistencias do SRA para TopConnect                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM023- fCargVI                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fGM23IncVI(cCateg,cEvento, aLogProc, aFilTAF, cVersEnvio)
Local aArea 	:= GetArea()
Local cAliasSRA	:= GetNextAlias()
Local nI		:= 0
Local cMenIni	:= ""
Local cTitulo	:= ""
Local cSitQuery	:= "%"
Local cQryWhere	:= "%"
Local lOk		:= .T.
Local cTrabSVinc:= "201202305308401410701711712721722723731734738741751761771781901902903"
Local cTSV		:= "%"
Local cQryTSV	:= ""

Private  aCIC	:= {}

Default cEvento		:= "2100"
Default cSituacao	:= " ADFT"
Default cVersEnvio	:= "2.2"

//-- Modifica variaveis para a Query
For nI:=1 to Len(cSituacao)
	cSitQuery += "'"+Subs(cSituacao,nI,1)+"'"
	If ( nI+1 ) <= Len(cSituacao)
		cSitQuery += "," 
	Else
		cSitQuery += "%" 
	Endif
Next nI


cTSV := fSqlIN( cTrabSVinc, 3 )


aFilTAF[1]:= SubStr(aFilTaf[1],2,Len(aFilTaf[1])-2) 	
cQryWhere := '% SRA.RA_FILIAL IN ('+ aFilTAF[1] + ') %'
cQryTSV	:= '% SRA.RA_CATEFD NOT IN ('+ cTSV + ') %'


If !ExeInAs400()

	//Query para buscar informacoes Trabalhadores		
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
			%exp:cQryTSV%  AND
			SRA.%notDel% AND SRA.RA_SITFOLH IN ( %exp:cSitQuery% ) AND %exp:cQryWhere% 
		ORDER BY 
			SRA.RA_FILIAL, SRA.RA_MAT
	EndSql
	dbSelectArea(cAliasSRA)
EndIf

//Posiciona no inicio do arquivo
(cAliasSRA)->(dbGoTop())

aAdd(aLogProc, "")

While (cAliasSRA)->(!EOF())  

	//Consistir os parâmetros informados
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
		cTitulo:= OemToAnsi(STR0066)	// S-2100 ou S-2200 Cadastramento Inicial de Vinculo"
		If  Empty(cMenIni)
			cMenIni := OemToAnsi(STR0084)+": "+ If(cVersEnvio >= "2.3", OemToAnsi(STR0170), OemToAnsi(STR0118) ) + " " + cTitulo 	//##Inconsistências					
			aAdd(aLogProc, cMenIni)
			aAdd(aLogProc, "")
			aAdd(aLogProc, "")  
			aAdd(aLogProc, OemToAnsi(STR0085)) //##"Devido as inconsistencias abaixo: campos sem conteudo ou Trabalhadores com Multiplos Vinculos, os registros não serão enviados ao TAF:"
		EndIf
	Endif
	(cAliasSRA)->(dbSkip())						
EndDo

aAdd(aLogProc, "")

RestArea(aArea)
Return(aLogProc)







/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fGM23CC     ºAutor  ³Glaucia Messina     º Data ³  03/04/14 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carga de Lotacao do Funcionario.                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM023- fCargVI                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
	If (!EMPTY(CTT->CTT_CUSTO) .AND. CTT->CTT_TPLOT == "01" )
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
					CTT->CTT_TPLOT,;
					CTT->CTT_NOME,;
					CTT->CTT_CLASSE})
	EndIf	
	CTT->(dbSkip())
EndDo
RestArea(aArea)
Return(aCTT)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fGM23SM0    ºAutor  ³Glaucia Messina     º Data ³  03/04/14 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carga de Estabelecimentos                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM023- fCargVI                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function fGM23SM0(lCAEPF, lGrupo)
Local aArea			:= GetArea()
Local aAreaSM0		:= SM0->(GetArea())
Local aEstabele		:= {}
Local cCNPJ			:= ""
Local cFilialLot	:= ""
Local cTipo			:= ""
Local cCodigo		:= ""
Local cGrupo		:= FWGrpCompany()
Local lRetSM0		:= .T.

Default lCAEPF := .F.
Default lGrupo := .F.

// Preenche um array com as filiais
DbSelectArea("SM0")
SM0->(DbGoTop())
While SM0->(!EOF())
	
	If SM0->(ColumnPos("M0_CODIGO"))
		If lGrupo .And. cGrupo <> SM0->M0_CODIGO
			SM0->(dbSkip())
			Loop
		Endif
	Endif
	
	lRetSM0 := .T.
	cCNPJ	:= ""
	cTipo	:= ""
	cFilialLot := SM0->M0_CODFIL
	cCodigo := SM0->M0_CODIGO
	If SM0->M0_TPINSC == 1 	//CEI
		If lCAEPF .And. SM0->M0_PRODRUR == "1"
			lRetSM0 := fBuscaCAEPF( cFilialLot, @cCNPJ)
			If lRetSM0
				cTipo := "3"
			Endif
		Else
			lRetSM0:= fBuscaOBRA(cFilialLot,@cCNPJ)
			cTipo := "4"
		EndIf
	ElseIf SM0->M0_TPINSC == 2 //CNPJ
		cCNPJ:= SM0->M0_CGC
		cTipo:= "1"
	ElseIf SM0->M0_TPINSC == 3 //CPF
		If lCAEPF
			lRetSM0:= fBuscaCAEPF( cFilialLot, @cCNPJ)
			If lRetSM0
				cTipo := "3"
			Endif
		EndIf
	EndIf
	
	Aadd(aEstabele, {ALLTRIM(cFilialLot),; 
					cCNPJ,;
					cTipo,;
					lRetSM0,;
					cCodigo})
	SM0->(dbSkip())
EndDo	
RestArea(aAreaSM0)
RestArea(aArea)
Return(aEstabele)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fGM23Memo   ºAutor  ³Glaucia Messina     º Data ³  07/04/14 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carga Campo Memo Carga Trabalhadores                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM023- fCargVI e fCargTSV                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
		((cAliasSRA)->RA_ESTCIVI $ GpeEstCivi("3")) .AND. ;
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
		((cAliasSRA)->RA_ESTCIVI $ GpeEstCivi("3")) .AND. ;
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fGM23Tur    ºAutor  ³Glaucia Messina     º Data ³  09/04/14 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carga Campo Turno/Horario Trabalhadores com Vinculo        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM023- fCargVI                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fGM23Tur(cAliasSRA,cTurno,cRegra,cSeqT,cFilEnv)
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
Default cFilEnv	:= ""

dbSelectArea("SR6")
dbSelectArea("SPJ")	
dbSelectArea("SPA")
DbSelectArea("SPF")

SR6->(dbSetOrder(1))
SPA->(dbSetOrder(1))
SPJ->(dbSetOrder(1))
SPF->(dbSetOrder(1))
SR6->(dbGoTop()) 

If FindFunction("fBuscUltTurn") .And. FunName()!= "PONA160"
    fBuscUltTurn((cAliasSRA)->RA_MAT,cFilEnv,@cTurno,@cRegra)
EndIf

If Empty(cTurno)
	cTurno := (cAliasSRA)->RA_TNOTRAB
Endif
If empty(cRegra)
	cRegra:=(cAliasSRA)->RA_REGRA
Endif
	
	

If empty(SR6->R6_FILIAL)
	lSemFilial := .T. 
Endif

//Procura Regra
lRegra := .F. 
dbSelectArea("SPA")
SPA->(dbGoTop()) //Posiciona no inicio da tabela de regras

cChaveSPA := xFilial("SPA",cFilEnv)+ cRegra

If dbseek(cChaveSPA) // so gera se a regra for encontrada
	lRegra := .T.
Endif
  
//Procura Turno
lTurno := .F.
dbSelectArea("SR6")
SR6->(dbGoTop()) //Posiciona no inicio da tabela de regras
cChaveSR6 := xFilial("SR6",cFilEnv)+ cTurno

If dbseek(cChaveSR6) // so gera se o turno for encontrado
	lTurno := .T.
Endif
		
If lTurno .and. lRegra 
	dbSelectArea("SPJ")
	SPJ->(dbGoTop()) //Posiciona no inicio do arquivo temporario
	If !Empty(cFilEnv)
		cFil:= Substr(cFilEnv,1 ,Len(ALLTRIM(xFilial("SPJ")))) + Space(TamSx3("PJ_FILIAL")[1]-Len(ALLTRIM(SPJ->PJ_FILIAL)))
	Else
		cFil:= xFilial("SPJ")
	EndIf
	If Empty(spj->pj_filial) 
		cChaveSPJ := cFil + cTurno
	Else
		cChaveSPJ := cFil + cTurno
	Endif			 
	If dbseek(cChaveSPJ) // so gera se o turno for encontrado
		While SPJ->(!EOF()) .AND.;
	 	(( EMPTY(SPJ->PJ_FILIAL) .AND. cTurno == SPJ->PJ_TURNO) .or.;
	  	( !EMPTY(SPJ->PJ_FILIAL) .AND. cFil+cTurno == SPJ->PJ_FILIAL + SPJ->PJ_TURNO ))

			//Controle para gravar o domingo
			cDia := SPJ->PJ_DIA
			If cDia == "1" 
				cDia := "8"
			Endif

			//Monta chave de busca									
			If Empty(SPJ->PJ_FILIAL)
				cSeek := SPJ->PJ_TURNO + SPA->PA_CODIGO + SPJ->PJ_SEMANA + cDia
			Else
				cSeek := SPJ->PJ_FILIAL + SPJ->PJ_TURNO + SPA->PA_CODIGO + SPJ->PJ_SEMANA + cDia
			Endif
			If (SPJ->PJ_SAIDA4 + SPJ->PJ_SAIDA3 + SPJ->PJ_SAIDA2 + SPJ->PJ_SAIDA1 == 0) .OR. (SPJ->PJ_TPDIA <> "S")
				lErro := .T.
			Endif
										
			nPosH 	:= aScan( aTurnos , { |x| x[2] == cSeek  } )
			If nPosH == 0 .and. !lErro 
				If Empty(SPJ->PJ_FILIAL)
					cChave := SPJ->PJ_TURNO + SPA->PA_CODIGO + SPJ->PJ_SEMANA + cDia
				Else
					cChave := SPJ->PJ_FILIAL + SPJ->PJ_TURNO + SPA->PA_CODIGO + SPJ->PJ_SEMANA + cDia
				Endif
				
				aAdd	( aTurnos ,{cChave,;						
									cDia})
			Endif
			lErro := .F.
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fGM23Afast   ºAutor  ³Glaucia Messina     º Data ³  26/03/14 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se ha cadastro especifico para vinculo  e devolve º±±
±±º          ³ os dados em formato de array.                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM023- GPEM026                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fGM23Afast(cFil,cMat,dDataRef)
Local aArea 	:= GetArea()
Local aAfastFun := {}

dbSelectArea("SR8")
SR8->(DbSetOrder(1))
SR8->(MsSeek(cFil + cMat))

While !SR8->(Eof()) .And. (cFil + cMat == SR8->R8_FILIAL + SR8->R8_MAT)
   If (SR8->R8_DATAINI <= dDataRef) .And. (Empty(SR8->R8_DATAFIM) .Or. (SR8->R8_DATAFIM >= dDataRef))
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
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FSubst        ³ Autor ³ Cristina Ogura   ³ Data ³ 17/09/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao que substitui os caracteres especiais por espacos   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FSubst()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GPEM610                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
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
