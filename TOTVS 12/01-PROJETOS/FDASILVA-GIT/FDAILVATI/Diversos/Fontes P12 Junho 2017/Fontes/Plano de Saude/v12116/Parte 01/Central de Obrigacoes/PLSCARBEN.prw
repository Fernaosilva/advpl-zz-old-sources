#include 'totvs.ch'
#include 'FWMVCDEF.CH'
#DEFINE ARQUIVO_LOG "job_carrega_beneficiarios.log"
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSCARBEN

Funcao criada para chamar a carga de beneficiarios (BA1) para a central de obrigacoes (B3K)

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSCARBEN()
Local aSay		:= {}
Local aButton	:= {}
Local nOpc		:= 0
Local Titulo	:= 'Importacao de Beneficiários'
Local cDesc1	:= 'Esta rotina fará a importação de beneficiarios para o núcleo de informações '
Local cDesc2	:= 'e obrigações.'
Local cDesc3	:= ''
Local lOk		:= .T.
Local cRegANS	:= "" //Codigo de registro da operadora
Local cDatBloq	:= "" //Data limite de bloqueio dos beneficiarios a serem importados
Local lGerRepas	:= .F. //Indica se gera T. ou nao .F. para beneficiario de repasse
Local lCriticado:= .F. //Indica se importara .T. ou nao .F. registros criticados

aAdd( aSay, cDesc1 )
aAdd( aSay, cDesc2 )
aAdd( aSay, cDesc3 )

aAdd( aButton, { 5, .T., { || nOpc := 5, Pergunte('PLSCARBEN',.T.,Titulo,.F.) } } )
aAdd( aButton, { 1, .T., { || nOpc := 2, Iif( ValidaPergunta(), FechaBatch(), nOpc := 0 ) } } )
aAdd( aButton, { 2, .T., { || FechaBatch()            } } )

FormBatch( Titulo, aSay, aButton )

If nOpc == 2
	
	cRegANS		:= mv_par01
	cDatBloq	:= Iif(!Empty(mv_par02),DTOS(mv_par02),"")
	lGerRepas	:= AllTrim(Str(mv_par03)) == '1'
	lCriticado	:= AllTrim(Str(mv_par04)) == '2'
	
	If !Empty(cRegANS)
		Processa( { || lOk := ImportaBeneficiarios(nOpc,cRegANS,cDatBloq,lGerRepas,lCriticado) },'Aguarde','Processando...',.F.)
	Else
		MsgInfo("Para confirmar o processamento selecione a operadora.","TOTVS")
	EndIf
	
EndIf

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ImportaBeneficiarios

Funcao de importacao de beneficiarios do PLS para o NIO - B3K

@param nOpc		Opcao de processamento 4-Carga inicial, 5-Reimporta criticados

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ImportaBeneficiarios(nOpc,cRegANS,cDatBloq,lGerRepas,lCriticado)

Local nArquivo	:= 0 //handle do arquivo/semaforo
Local nRegua	:= 0 //Tamanho da regua
Local nRegInc	:= 0 //Contador de registros incluidos
Local nRegAlt	:= 0 //Contador de registros incluidos
Local nRegPro	:= 0 //Contador de registros processados
Local aGraPar	:= {} 
Local cWhere	:= ""
Default nOpc	:= 2 //4-Importar carga incial; 5-Reimportar criticados
Default cRegANS	:= "" //Codigo de registro da operadora
Default cDatBloq	:= "" //Data limite de bloqueio dos beneficiarios a serem importados
Default lGerRepas	:= .F. //Indica se gera T. ou nao .F. para beneficiario de repasse
Default lCriticado	:= .F. //Indica se importara .T. ou nao .F. registros criticados

PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Inicio PLSCARBEN",ARQUIVO_LOG)

//abrir semaforo
nArquivo := Semaforo('A',0)

//Se abriu o semaforo e carregou os beneficiarios do PLS
If nArquivo > 0 .And. CarregaBeneficiarios(nOpc,cRegANS,cDatBloq,lGerRepas,lCriticado,;
												aGraPar,@cWhere)
	
	//Inicializa tamanho da regua
	nRegua := Regua(cWhere)
	ProcRegua(nRegua)
	IncProc("Consultando beneficiarios a serem processados...")
		
	While !TRBBEN->(Eof())

		nRegPro++
		AtualizaRegua(@nRegPro,@nRegua)
		If PlSibEnvANS(TRBBEN->BA3_TIPOUS,TRBBEN->BA1_CODINT,TRBBEN->BA1_CODEMP,TRBBEN->BA1_CONEMP,TRBBEN->BA1_VERCON,;
						TRBBEN->BA1_SUBCON,TRBBEN->BA1_VERSUB,TRBBEN->BA1_INFANS)
			If !lCriticado .And. !ExisteBeneficiario()
	
				If IncluiBeneficiario(MODEL_OPERATION_INSERT,aGraPar)
					nRegInc++
				EndIf
	
			Else
	
				If IncluiBeneficiario(MODEL_OPERATION_UPDATE,aGraPar)
					nRegAlt++
				Else
					msgalert("Erro.")
				EndIf
	
			EndIf
		EndIf
		
		TRBBEN->(dbSkip())

	EndDo

EndIf

TRBBEN->(dbCloseArea())

//Fecha semaforo
nArquivo := Semaforo('F',nArquivo)

PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] PLSCARBEN: " + AllTrim(Str(nRegInc)) + " beneficiarios " + Iif(lCriticado,"alterados","incluidos"),ARQUIVO_LOG)
PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Termino PLSCARBEN. Total Reg. Proc.: " + Alltrim(str(nRegPro)),ARQUIVO_LOG) 

MsgInfo("Processamento concluido." + Chr(13) + Chr(10) + AllTrim(Str(nRegInc)) + " beneficiarios incluidos" + " e " + AllTrim(Str(nRegAlt)) + " beneficiarios alterados de " +  AllTrim(Str(nRegPro)) + " processados.")

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Semaforo

Funcao criada para abrir e fechar semaforo em arquivo

@param cOpcao		A-abrir; F-Fechar
@param nArquivo		Handle do arquivo no disco

@return nArquivo	Handle do arquivo criado o zero quando fechar

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function Semaforo(cOpcao,nArquivo)
Local cArquivo		:= 'job_beneficiarios.smf'
Default nArquivo	:= 0
Default cOpcao		:= 'A'

Do Case

Case cOpcao == 'A' //Vou criar/abrir o semaforo/arquivo

	nArquivo := FCreate(cArquivo)

Case cOpcao == 'F' //Vou apagar/fechar o semaforo/arquivo

	If FClose(nArquivo)
		nArquivo := 0
	EndIf

EndCase

Return nArquivo

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CarregaBeneficiarios

Funcao cria a area de trabalho TRBBEN com as informacoes de todos os beneficarios (BA1)

@param	nOpc		4-Importar carga incial; 5-Reimportar criticados

@return lRet		Indica se foi .T. ou nao .F. encontrado beneficiario no PLS

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function CarregaBeneficiarios(nOpc,cRegANS,cDatBloq,lGerRepas,lCriticado,;
										aGraPar,cWhere)
Local cSql		:= ''
Local lRet		:= .F.
Local lOracle		:= SubStr(Alltrim(Upper(TCGetDb())),1,6) == "ORACLE"
Local cLisReps		:= GetNewPar("MV_PLSGEIN ","0050")
Default nOpc	:= 4
Default cRegANS	:= "000000"
Default cDatBloq	:= ""
Default cWhere	:= ""
Default lGerRepas	:= .F.
Default lCriticado	:= .F.

//Grau de parentesco
BRP->(dbSetOrder(1))
BRP->(dbSeek(xFilial("BRP")))
While !BRP->(Eof()) .And. BRP->BRP_FILIAL == xFilial("BRP")
	If !Empty(BRP->BRP_CODSIB)
		aAdd(aGraPar,{BRP->BRP_CODIGO,BRP->BRP_CODSIB})
	EndIf
	BRP->(dbSkip())
EndDo

cSql := "SELECT "
cSql += " BA1_CODINT, BA1_CODEMP,BA1_CONEMP,BA1_VERCON,BA1_SUBCON,BA1_VERSUB, BA1_MATRIC,BA1_MATANT, BA1_TIPREG, BA1_DIGITO, BA1_CODCCO, BA1_DATNAS, BA1_DATINC, "
cSql += " BA1_DATBLO, BA3_DATBLO, BA1_ESTADO, BA3_ESTADO, BA1_CODPLA, BA1_VERSAO, BA1_SEXO, BA3_CODPLA,BA3_GRPFAM, "
cSql += " BA3_VERSAO, BA1_DATCAR, BA0_SUSEP, BA1_PLPOR, BA1_NOMUSR, BA1_OPEORI, BA1_CPFUSR, BA1_MAE, BA1_ENDERE, "
cSql += " BA1_CEPUSR, BA1_TRADES, BA1_TRAORI, BA1_MUNICI, BA1_ESTADO, BA1_NR_END, BA1_COMEND, BA1_BAIRRO, BA1_CODMUN, "
cSql += Iif(BA1->(FieldPos('BA1_TIPEND')) > 0,'BA1_TIPEND, BA1_RESEXT, BA1_MUNRES, ',' ')  
cSql += " BA1_CPFPRE, BA1_CPFMAE, BA1_GRAUPA, BA1_TIPUSU, BA1_LOCSIB, BA3_PLPOR, BA3_TIPOUS, "
cSql += " BTS_PISPAS, BTS_NRCRNA, BTS_DENAVI, BA1_LOCSIB,BA3_CODCLI,BA3_LOJA,BA1_EXCANS,BA1_MOTBLO,BA1_INFANS"

If lCriticado //re-importacao de beneficiarios criticados
	cWhere := " FROM " + RetSqlName('BA1') + " BA1, " + RetSqlName('BA3') + " BA3, " + RetSqlName('BG9') + " BG9, " + RetSqlName('BA0') + " BA0, " + RetSqlName("B3K") + " B3K, " + RetSqlName('BTS') + " BTS "
	cWhere += " WHERE BA1_FILIAL = '" + xFilial('BA1') + "' AND BA3_FILIAL = '" + xFilial('BA3') + "' AND BG9_FILIAL = '" + xFilial('BG9') + "' AND BA0_FILIAL = '" + xFilial('BA0') + "' AND B3K_FILIAL = '" + xFilial("B3K") + "' AND BTS_FILIAL = '" + xFilial("BTS") + "' "
	cWhere += " AND BA1_CODINT = BA3_CODINT "
	cWhere += " AND BA1_CODEMP = BA3_CODEMP "
	cWhere += " AND BA1_MATRIC = BA3_MATRIC "
	cWhere += " AND BA1_CODINT = BG9_CODINT "
	cWhere += " AND BA1_CODEMP = BG9_CODIGO "
	cWhere += " AND BA1_CODINT = BA0_CODIDE||BA0_CODINT "
	cWhere += " AND BA1_CODINT||BA1_CODEMP||BA1_MATRIC||BA1_TIPREG||BA1_DIGITO = B3K_MATRIC "
	cWhere += " AND BA0_SUSEP = '" + cRegANS + "' "
	cWhere += " AND BA1_INFANS <> '0' "
	cWhere += " AND (B3K_STATUS = '3' OR B3K_STASIB = '3' OR B3K_STAESP = '3') "
	cWhere += " AND BA1_MATVID = BTS_MATVID "
	If !lGerRepas
		cWhere += "AND BG9_CODIGO NOT IN ('" + StrTran(cLisReps,",","','") + "') "
	EndIf	
	If !Empty(cDatBloq)
		cWhere += " AND ( BA1_DATBLO = '' OR BA1_DATBLO >= '" + cDatBloq + "') "
	EndIf
	cWhere += " AND BA1.D_E_L_E_T_ = ' ' "
	cWhere += " AND BA3.D_E_L_E_T_ = ' ' "
	cWhere += " AND BG9.D_E_L_E_T_ = ' ' "
	cWhere += " AND BA0.D_E_L_E_T_ = ' ' "
	cWhere += " AND B3K.D_E_L_E_T_ = ' ' "
	cWhere += " AND BTS.D_E_L_E_T_ = ' ' "
	
Else 
	cWhere := " FROM " + RetSqlName('BA1') + " BA1, " + RetSqlName('BA3') + " BA3, " + RetSqlName('BG9') + " BG9, " + RetSqlName('BA0') + " BA0, " + RetSqlName('BTS') + " BTS "
	cWhere += " WHERE BA1_FILIAL = '" + xFilial('BA1') + "' AND BA3_FILIAL = '" + xFilial('BA3') + "' AND BG9_FILIAL = '" + xFilial('BG9') + "' AND BA0_FILIAL = '" + xFilial('BA0') + "' "
	cWhere += " AND BTS_FILIAL = '" + xFilial("BTS") + "' "
	cWhere += " AND BA1_MATVID = BTS_MATVID " 
	cWhere += " AND BA1_CODINT = BA3_CODINT "
	cWhere += " AND BA1_CODEMP = BA3_CODEMP "
	cWhere += " AND BA1_MATRIC = BA3_MATRIC "
	cWhere += " AND BA1_CODINT = BG9_CODINT "
	cWhere += " AND BA1_CODEMP = BG9_CODIGO "
	cWhere += " AND BA1_CODINT = BA0_CODIDE||BA0_CODINT "
	cWhere += " AND BA1_INFANS <> '0' "
	cWhere += " AND BA1.D_E_L_E_T_ = ' ' "
	cWhere += " AND BA3.D_E_L_E_T_ = ' ' "
	cWhere += " AND BG9.D_E_L_E_T_ = ' ' "
	cWhere += " AND BA0.D_E_L_E_T_ = ' ' "
	cWhere += " AND BTS.D_E_L_E_T_ = ' ' "
	If !lGerRepas
		cWhere += "AND BG9_CODIGO NOT IN ('" + StrTran(cLisReps,",","','") + "') "
	EndIf
	If !Empty(cDatBloq)
		cWhere += "AND ( BA1_DATBLO = '' OR BA1_DATBLO <= '" + cDatBloq + "') "
	EndIf
	cWhere += " AND BA1.D_E_L_E_T_ = ' ' AND BA3.D_E_L_E_T_ = ' ' AND BG9.D_E_L_E_T_ = ' ' AND BA0.D_E_L_E_T_ = ' ' AND BTS.D_E_L_E_T_ = ' '"
EndIf

cSql := ChangeQuery(cSql+cWhere)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBBEN",.F.,.T.)

If TRBBEN->(Eof())
	lRet := .F.
Else
	lRet := .T.
EndIf

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ExisteBeneficiario

Verifica se um beneficiario ja se encontra cadastrado na tabela B3K da Central de Obrigacoes

@return lRet	Retorna .T. se encontrou a matricula senao retorna .F.

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ExisteBeneficiario()
Local lRet	:= .T.
Local cSql	:= ""

cSql := "SELECT R_E_C_N_O_ FROM " + RetSqlName('B3K') + " WHERE B3K_FILIAL = '" + xFilial('B3K') + "' AND B3K_CODOPE = '" + TRBBEN->BA0_SUSEP + "' "
cSql += " AND B3K_MATRIC = '" + TRBBEN->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO) + "' AND D_E_L_E_T_ = ' '" 
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBT",.F.,.T.)

If !TRBT->(Eof())
	lRet := .T.
Else
	lRet := .F.
EndIf

TRBT->(dbCloseArea())

Return lRet
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlSibEnvANS

Verifica se o beneficiario pode ser enviado para a ANS SIB ou SIP
Verifica os campos do Contrato, Subcontrato e Beneficiário.

@return lRet	Retorna .T. se envia para a ANS senao retorna .F.

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PlSibEnvANS(cTipo,cInt,cEmp,cConEmp,cVerCon,;
						cSubCon,cVerSub,cInfSIB)
Local lRet	:= .T.
Local cSql	:= ""
Default cInfSIB := "1"

If cTipo == '1' //Pessoa Física
	lRet := cInfSIB == '1' //1=Sim;0=Nao
Else
	cSql := "SELECT "
	cSql += " BT5_INFANS,"
	cSql += " BQC_INFANS "
	cSql += " FROM " + RetSqlName('BT5') + " BT5 "
	cSql += " , " + RetSqlName('BQC') + " BQC "
	cSql += " WHERE "
	cSql += " BT5_FILIAL = '" + xFilial('B3K') + "' "
	cSql += " AND BT5_CODINT = '" + cInt + "' "
	cSql += " AND BT5_CODIGO = '" + cEmp + "' "
	cSql += " AND BT5_NUMCON = '" + cConEmp + "' "
	cSql += " AND BT5_VERSAO = '" + cVerCon + "' "
	cSql += " AND BQC_FILIAL = '" + xFilial('B3K') + "' "
	cSql += " AND BQC_CODIGO = BT5_CODINT+BT5_CODIGO "
	cSql += " AND BQC_NUMCON = BT5_NUMCON "
	cSql += " AND BQC_VERCON = BT5_VERSAO "
	cSql += " AND BQC_SUBCON = '" + cSubCon + "' "
	cSql += " AND BQC_VERSUB = '" + cVerSub + "' "
	
	cSql += " AND BT5.D_E_L_E_T_ = ' '" 
	cSql += " AND BQC.D_E_L_E_T_ = ' '"
	
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBT",.F.,.T.)
	
	If !TRBT->(Eof())
		lRet := TRBT->BT5_INFANS == '1' .AND. TRBT->BQC_INFANS == '1'
	Else
		lRet := .T.
	EndIf
	
	TRBT->(dbCloseArea())
	
EndIf

Return lRet
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} IncluiBeneficiario

Funcao inclui / altera beneficiario no nucleo de informacoes e obrigacoes - tabela B3K

@param nOpcMVC	3-Incluir, 4-Alterar

@return lRet	Indica se concluiu .T. ou nao .F. a operacao

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function IncluiBeneficiario(nOpcMVC,aGraPar)
Local lRet			:= .F.
Local lCodPla		:= .T.

Local cCodProd	:= ""
Local cUF			:= ""
Local cSexo		:= ""
Local cPlaPor		:= ""
Local cGrauPa		:= ""
Local cCEI			:= ""
Local cCNPJ		:= ""
Local cMatTit		:= ""
Local cDN			:= ""
Local cCodTit   	:= GetNewPar("MV_PLCDTIT","T")
Local cGrauTit	:= GetNewPar("MV_PLTRTIT",'00') //Codigo do Grau de Parentesco do Titular.
Local cSUSEP 		:= ""
Local cSCPA		:= ""
Local cDatRea		:= ""
Local cSitANS		:= ""
Local cTipEnd		:= ""
Local cMunRes		:= ""
Local cResExt		:= ""
Local cMotBlo		:= ""

Local nFor			:= 0
Local nLen			:= 0

Local aRetBlq		:= {}

Default nOpcMVC	:= MODEL_OPERATION_INSERT

If !Empty(alltrim(TRBBEN->BA1_CODPLA)) .AND. !Empty(alltrim(TRBBEN->BA1_VERSAO))
	cCodProd := TRBBEN->(BA1_CODPLA+BA1_VERSAO)
ElseIf !Empty(TRBBEN->(BA3_CODPLA+BA3_VERSAO))
	cCodProd := TRBBEN->(BA3_CODPLA+BA3_VERSAO)
EndIf

If !Empty(TRBBEN->BA1_ESTADO)
	cUF := TRBBEN->BA1_ESTADO
ElseIf !Empty(TRBBEN->BA3_ESTADO)
	cUF := TRBBEN->BA3_ESTADO
EndIf

If !Empty(TRBBEN->BA1_SEXO)
	If TRBBEN->BA1_SEXO == "1"
		cSexo := "1"
	ElseIf TRBBEN->BA1_SEXO == "2"
		cSexo := "3"
	EndIf
EndIf

//Plano origem (Portabilidade)
If !Empty(TRBBEN->BA3_PLPOR) .Or. !Empty(TRBBEN->BA1_PLPOR)
	If !Empty(TRBBEN->BA1_PLPOR)
		cPlaPor := AllTrim(TRBBEN->BA1_PLPOR)
	Else
		cPlaPor := AllTrim(TRBBEN->BA3_PLPOR)
	EndIf
Else
	cPlaPor := ''
EndIf

// Numero do CNPJ da pessoa juridica contratante do plano coletivo
If TRBBEN->BA3_TIPOUS <> "1" //Beneficiario PJ
	BQC->(dbSetOrder(1))
	If BQC->(dbSeek(xFilial("BQC")+TRBBEN->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
		If !Empty(BQC->BQC_CNPJ)
			cCNPJ := BQC->BQC_CNPJ
			If BQC->(FieldPos('BQC_CEINSS')) >0
				cCEI := BQC->BQC_CEINSS
			EndIf
		Else
			If SA1->(dbSeek(xFilial("SA1")+BQC->(BQC_CODCLI+BQC_LOJA)))
				cCNPJ := SA1->A1_CGC
				cCEI := SA1->A1_CEINSS
			Else
				aRetCli := PLSRETNCB(TRBBEN->BA1_CODINT,TRBBEN->BA1_CODEMP,TRBBEN->BA1_MATRIC,TRBBEN->BA1_OPEORI)
				If aRetCli[1]
					If SA1->(msSeek(xFilial("SA1")+TRBBEN->(BA3_CODCLI+BA3_LOJA)))
						cCNPJ := SA1->A1_CGC
						cCEI := SA1->A1_CEINSS
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf
Else
	cCNPJ := ""
	cCEI := "" 
EndIf

//Declaração Nascido Vivo
If TRBBEN->BA1_DATNAS >= "20100101"
	cDN := AllTrim(TRBBEN->BTS_DENAVI)
Else
	cDN := ""
EndIf

// Relacao de dependencia
cGrauPa := PLSGrauPa(TRBBEN->BA1_GRAUPA,TRBBEN->BA3_GRPFAM,TRBBEN->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO))

//Matricula Titular
cMatFam := TRBBEN->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)
If Empty(TRBBEN->BA3_GRPFAM) .AND. TRBBEN->BA1_TIPUSU == cCodTit
	cMatTit := ""
Else
	cMatTit := PLSMatTit(cMatFam,cGrauTit,AllTrim(TRBBEN->BA3_GRPFAM))
EndIf

If nOpcMVC == 4 //Posiciono no beneficiário do SIP 

	B3K->(dbSetOrder(1)) //B3K_FILIAL+B3K_CODOPE+B3K_MATRIC
	B3K->(dbSeek(xFilial("B3K")+TRBBEN->(BA0_SUSEP)+TRBBEN->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)))

EndIf

//Registro do Plano
If !BI3->(dbSeek(xFilial("BI3")+TRBBEN->(BA1_CODINT+BA1_CODPLA+BA1_VERSAO))) // Produto no usuario
	If !BI3->(dbSeek(xFilial("BI3")+TRBBEN->(BA1_CODINT+BA3_CODPLA+BA3_VERSAO))) // Produto na familia
		If TRBBEN->BA3_TIPOUS <> "1" // Beneficiario PJ
			BQC->(dbSeek(TRBBEN->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB))) // Posicona o BQC
			If !BT6->(dbSeek(xFilial("BT6")+BQC->(BQC_CODINT+BQC_CODEMP+BQC_NUMCON+BQC_VERCON+BQC_SUBCON+BQC_VERSUB))) // Produto no Sub-contrato
				lCodPla := .F.
			Else
				If !BI3->(dbSeek(xFilial("BI3")+BT6->(BT6_CODINT+BT6_CODPRO+BT6_VERSAO)))
					lCodPla := .F.
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

If lCodPla
	cSUSEP := If(BI3->BI3_APOSRG == "1",AllTrim(BI3->BI3_SUSEP),"")
	cSCPA  := If(BI3->BI3_APOSRG == "1","",AllTrim(BI3->BI3_SCPA))
Else
	cSUSEP := StrZero(0,9,0)
	cSCPA  := StrZero(0,20,0)
EndIf

//Situação ANS
If Empty(STOD(TRBBEN->BA1_DATBLO))
	cSitAns := "A"
Else
	cSitAns := "I"
EndIf
//Tipo endereço
If BA1->(FieldPos('BA1_TIPEND')) > 0
	cTipEnd := TRBBEN->BA1_TIPEND
Else
	cTipEnd := "2"
EndIf 

// Indicacao se a residencia do beneficiario e no Brasil (0) ou no exterior(1)
If BA1->(FieldPos('BA1_RESEXT')) > 0
	cResExt := TRBBEN->BA1_RESEXT
Else
	cResExt := "0"
EndIf

// Codigo do municipio de residencia do beneficiario, caso o endereco informado seja indicado como endereco profissional
If BA1->(FieldPos('BA1_RESEXT')) > 0
	cMunRes := A782TamCmp(6,AllTrim(TRBBEN->BA1_MUNRES))
Else
	cMunRes := ""
EndIf

cMotBlo := PlMotBloANS("U",TRBBEN->BA1_MOTBLO)

oModel	:= FWLoadModel( 'PLSMVCBENE' )
oModel:SetOperation( nOpcMVC )
oModel:Activate()
oModel:SetValue( 'B3KMASTER', 'B3K_FILIAL'	, xFilial('B3K') )
oModel:SetValue( 'B3KMASTER', 'B3K_CODOPE'	, TRBBEN->BA0_SUSEP )
oModel:SetValue( 'B3KMASTER', 'B3K_CODCCO'	, TRBBEN->BA1_CODCCO )
oModel:SetValue( 'B3KMASTER', 'B3K_MATRIC'	, TRBBEN->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO) )
oModel:SetValue( 'B3KMASTER', 'B3K_DATNAS'	, STOD(TRBBEN->BA1_DATNAS) )
oModel:SetValue( 'B3KMASTER', 'B3K_DATINC'	, STOD(TRBBEN->BA1_DATINC) )
oModel:SetValue( 'B3KMASTER', 'B3K_DATBLO'	, STOD(TRBBEN->BA1_DATBLO) )
oModel:SetValue( 'B3KMASTER', 'B3K_UF'		, cUF )
oModel:SetValue( 'B3KMASTER', 'B3K_CODPRO'	, cCodProd )
oModel:SetValue( 'B3KMASTER', 'B3K_ATUCAR'	, '1' )
oModel:SetValue( 'B3KMASTER', 'B3K_STATUS'	, '1' )
oModel:SetValue( 'B3KMASTER', 'B3K_STASIB'	, '1' )
oModel:SetValue( 'B3KMASTER', 'B3K_STAESP'	, '1' )
oModel:SetValue( 'B3KMASTER', 'B3K_SEXO'	, cSexo )
			
//Campos inseridos a partir da implementação do SIB

oModel:SetValue( 'B3KMASTER', 'B3K_NOMBEN', AllTrim(SubStr(TRBBEN->BA1_NOMUSR+Space(70),1,70)) )
oModel:SetValue( 'B3KMASTER', 'B3K_MATANT', TRBBEN->BA1_MATANT )
oModel:SetValue( 'B3KMASTER', 'B3K_PISPAS', AllTrim(TRBBEN->BTS_PISPAS))
oModel:SetValue( 'B3KMASTER', 'B3K_NOMMAE', AllTrim(SubStr(TRBBEN->BA1_MAE+Space(70),1,70)) )
oModel:SetValue( 'B3KMASTER', 'B3K_DN', cDN ) // Numero da Declaracao de Nascido Vivo
oModel:SetValue( 'B3KMASTER', 'B3K_CNS', AllTrim(TRBBEN->BTS_NRCRNA))
oModel:SetValue( 'B3KMASTER', 'B3K_ENDERE', AllTrim(TRBBEN->BA1_ENDERE))
oModel:SetValue( 'B3KMASTER', 'B3K_NR_END', AllTrim(TRBBEN->BA1_NR_END))
oModel:SetValue( 'B3KMASTER', 'B3K_COMEND', AllTrim(TRBBEN->BA1_COMEND))
oModel:SetValue( 'B3KMASTER', 'B3K_BAIRRO', AllTrim(TRBBEN->BA1_BAIRRO))
oModel:SetValue( 'B3KMASTER', 'B3K_CODMUN', AllTrim(TRBBEN->BA1_CODMUN))
oModel:SetValue( 'B3KMASTER', 'B3K_MUNICI', cMunRes)
oModel:SetValue( 'B3KMASTER', 'B3K_CEPUSR', AllTrim(TRBBEN->BA1_CEPUSR))
oModel:SetValue( 'B3KMASTER', 'B3K_TIPEND', cTipEnd)
oModel:SetValue( 'B3KMASTER', 'B3K_RESEXT', cResExt)
oModel:SetValue( 'B3KMASTER', 'B3K_TIPDEP', cGrauPa )
oModel:SetValue( 'B3KMASTER', 'B3K_CODTIT', cMatTit )
oModel:SetValue( 'B3KMASTER', 'B3K_SUSEP'	, cSUSEP )
oModel:SetValue( 'B3KMASTER', 'B3K_SCPA'	, cSCPA )
oModel:SetValue( 'B3KMASTER', 'B3K_PLAORI', cPlaPor )
oModel:SetValue( 'B3KMASTER', 'B3K_COBPAR', PLSIBCPT(dDataBase,TRBBEN->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)) )
oModel:SetValue( 'B3KMASTER', 'B3K_ITEEXC', "0" )
oModel:SetValue( 'B3KMASTER', 'B3K_CNPJCO', cCNPJ)
oModel:SetValue( 'B3KMASTER', 'B3K_CEICON', IIf(Empty(cCNPJ),cCEI,""))
oModel:SetValue( 'B3KMASTER', 'B3K_TRAORI', AllTrim(TRBBEN->BA1_TRAORI))
oModel:SetValue( 'B3KMASTER', 'B3K_TRADES', AllTrim(TRBBEN->BA1_TRADES))
oModel:SetValue( 'B3KMASTER', 'B3K_CPF'	, AllTrim(TRBBEN->BA1_CPFUSR))
oModel:SetValue( 'B3KMASTER', 'B3K_CPFMAE', AllTrim(TRBBEN->BA1_CPFMAE))
oModel:SetValue( 'B3KMASTER', 'B3K_CPFPRE', AllTrim(TRBBEN->BA1_CPFPRE))
oModel:SetValue( 'B3KMASTER', 'B3K_MOTBLO', cMotBlo)
oModel:SetValue( 'B3KMASTER', 'B3K_DATREA', CtoD(cDatRea))
oModel:SetValue( 'B3KMASTER', 'B3K_SITANS', SubStr(cSitANS,1,1))
		
lRet := oModel:VldData()		
If lRet
	lRet := oModel:CommitData()
EndIf
If !lRet
	aErro := oModel:GetErrorMessage()
EndIf

oModel:DeActivate()
oModel:Destroy()
FreeObj(oModel)
oModel := Nil
DelClassInf()
			
Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Regua

Equaliza o status do PLS com o Status da ANS

@param cStatus		Status carregado do PLS

@return cStatus	Status compatível com a ANS

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function DecLocSib(cStatus)

Do Case

	Case cStatus == "0" //"N ENV"
		cStatus := "INATIVO"
	Case cStatus == "1" //"ATV"
		cStatus := "ATIVO"
	Case cStatus == "2" //"EXC"
		cStatus := "INATIVO"
	Case cStatus == "3" //"ENV INC"
		cStatus := "INATIVO"
	Case cStatus == "4" //"ENV ALT"
		cStatus := "ATIVO"
	Case cStatus == "5" //"ENV EXC"
		cStatus := "ATIVO"
	Case cStatus == "6" //"CRI INC"
		cStatus := "INATIVO"
	Case cStatus == "7" //"CRI ALT"
		cStatus := "ATIVO"
	Case cStatus == "8" //"CRI EXC"
		cStatus := "ATIVO"
	Case cStatus == "9" //"ENV MC"
		cStatus := "ATIVO"
	Case cStatus == "A" //"ENV REA"
		cStatus := "INATIVO"
	Case cStatus == "B" //"CRI MC"
		cStatus := "ATIVO"
	Case cStatus == "C" //"CRI REA"
		cStatus := "INATIVO"
	OtherWise
		cStatus := "Outro"

EndCase

Return cStatus

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Regua

Funcao criada para definir o tamanho da regua de progresso dos registros processados

@return nTamanho	Tamanho da regua de processamento

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function Regua(cWhere)
Local nTamanho	:= 0
Local cSql		:= ''

Default cWhere := ""

If !Empty(cWhere)
	cSql += "SELECT COUNT(1) QTDE " + cWhere 
	
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBR",.F.,.T.)
	
	If !TRBR->(Eof())
		nTamanho := TRBR->QTDE
	Endif
	
	TRBR->(dbCloseArea())
EndIf

Return nTamanho
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} AtualizaRegua

Funcao atualiza a regua de progresso de registros processados

@param nRegPro		Quantidade de registros processados
@param nRegua		Tamanho da regua de processamento

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function AtualizaRegua(nRegPro,nRegua)
Default nRegua	:= 0
Default nRegPro	:= 0

If nRegPro % 500 == 0// .Or. nRegPro == 1
	IncProc(AllTrim(Str(nRegPro)) +"/"+ AllTrim(Str(nRegua)) + " beneficiarios processados ")
EndIf

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} A782TamCmp

Funcao para ajustar o tamanho do dado com o tamanho do campo

@param nTam		Tamanho do campo
@param cVal		Valor que será informado no campo
@param lZero		Informa se deve preencher com zeros a esquerda

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function A782TamCmp(nTam,cVal,lZero)
Local cRet := ""
Default lZero = .F.

If Len(cVal) > nTam
	cRet := SubStr(cVal,1,nTam)
Else
	cRet := cVal
EndIf

If lZero // vou completar com zeros
	If ValType(cRet) == "N"
		cRet := StrZero(cRet,nTam)
	Else
		cRet := StrZero(Val(cRet),nTam)
	EndIf
EndIf

Return cRet
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ValidaPergunta

Funcao criada para verificar se as perguntas obrigatorias foram respondidas

@return lRet	Verdadeiro (.T.) se as perguntas foram respondidas, senao Falso (.F.)

@author timoteo.bega
@since 03/06/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ValidaPergunta()
Local lRet	:= .T.
Local cMsg	:= ""

If Empty(mv_par01)
	lRet := .F.
	cMsg += "Qual a operadora padrao ?" + CRLF
EndIf

If !lRet
	MsgInfo("Os seguintes parametros nao foram respondidos: " + CRLF + CRLF + cMsg ,"TOTVS")
EndIf

Return lRet