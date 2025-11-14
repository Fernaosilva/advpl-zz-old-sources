//TODO Ajustar menu que chama as rotinas de manipula็ใo do XML 

#Include 'Protheus.ch'
#include 'Fileio.ch'

#Define F_BLOCK  512
#DEFINE PDTE_VALID     "1" // Pendente Valida็ใo
#DEFINE VALIDO         "2" // Valido
#DEFINE INVALIDO       "3" // Invแlido
#DEFINE ENV_ANS        "4" // Enviado ANS
#DEFINE CRIT_ANS       "5" // Criticado ANS
#DEFINE ACAT_ANS       "6" // Acatado ANS
#DEFINE CANCELADO      "7" // Cancelado

#DEFINE SIB_INCLUIR    "1" // Incluir
#DEFINE SIB_RETIFIC    "2" // Retificar
#DEFINE SIB_MUDCONT    "3" // Mud.Contrat
#DEFINE SIB_CANCELA    "4" // Cancelar
#DEFINE SIB_REATIVA    "5" // Reativar

STATIC cNamCab := "cabsib.xml"
STATIC cNamTmp := "tmpsib.xml"
STATIC cNmHash := "hashsib.tmp"
STATIC cNomPLS := "Microsiga Protheus Plano de Saude - SIGAPLS"
STATIC cFabApl := "TOTVS SA"
STATIC MATRIPLS := "@R !!!!.!!!!.!!!!!!.!!-!"

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLCNXMLSIB

Gera o arquivo XML para o SIB 

@param cCodOpe		Numero de registro da operadora na ANS
@param cCodObr		Chave da obrigacao
@param cCodComp		Chave do compromisso
@param cAno			Ano do compromisso

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLCNXMLSIB(cCodOpe,cCodObr,cCodComp,cAno,cTipo)

Local cTexto		:= ""
Local cDirSib    	:= ""

Local lOk			:= .T.

Default cTipo := ""
	
Private cArqLog := "PLSSIB_" + Dtos(dDataBase) + "_" + Replace(Time(),":","") + ".LOG" // Nome do arquivo de log da execucao
If cTipo="2" //Sib
	If Pergunte("PLSSIBXML",.T.)
	
		//Valido se os XSDs estใo na pasta do SIB
		if !existDir("\sib")
			nRet := makeDir( "\sib" )
			if nRet != 0
				lAdminEmp := .T.
				lOk := .F.
				cTexto := "Nใo foi possํvel criar o diret๓rio " + GetPvProfString(cEnvServ, "RootPath", "C:\MP811\Protheus_Data", GetADV97()) + "\sib" + " "  //"Nใo foi possํvel criar o diret๓rio \cfglog no servidor"###"C:\MP811\Protheus_Data"
				cTexto += Replicate("-",30) + Chr(13)
				cTexto += Replicate("-",30) + Chr(13)
			endIf
		endif
		
		
		if lOk
			
			cDirSib := "\sib"
		
			cArq := ""
			aArqSch := directory(cDirSib + "\sib.xsd")
			If Len(aArqSch) == 0
				cArq := "sib.xsd"
			EndIf
			
			If !Empty(cArq)
				cTexto += "O arquivo "+ cDirSib +"\" + cArq + " nใo foi encontrado no servidor." + Chr(13)
				cTexto += Replicate("-",30) + Chr(13)
				cTexto += Replicate("-",30) + Chr(13)
				LogGerArq(cTexto)
			Else
				//Organiza o XML para envio.
				Processa( {||MontaSIBXml(cCodOpe,cCodObr,cCodComp,cAno) } , "Processando" , "Aguarde gera็ใo do XML SIB" , .F. )
			EndIf
		Else
			LogGerArq(cTexto)
		EndIf
	EndIf	
Else

	Alert("Opera็ใo nใo disponํvel para este tipo de obriga็ใo.")

EndIf

Return .T.
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MontaSIBXml

Monta as mensagens do SIB XML

@param cSequen		Sequencial do arquivo

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function MontaSIBXml(cCodOpe,cCodObr,cCodComp,cAno)

Local cSeqArq		:= "" // Numero sequencial do arquivo
Local cNamArq		:= "" // Nome do Arquivo
Local cMsg		  	:= "" // Mensagem a ser apresentada no log e ao termino do processamento
Local cSequen 	:= ""

Local dDatDe      := Ctod("  /  /  ") // Movimento de
Local dDatAte     := Ctod("  /  /  ") // Movimento ate

Local cSqlInc	  := ""

Local aRet	  	  := {}

Local nRegua	  := 0 // tamanho da regua
Local nRegInc	  := 0 // Contador de registros de inclusao
Local nRegAlt	  := 0 // Contador de registros de alteracao
Local nRegExc	  := 0 // Contador de registros de cancelamento
Local nRegRei	  := 0 // Contador de registros de reinclusao
Local nRegMud   := 0 // Contador de registros de mudanca de plano
Local nRegNao   := 0 // Contador de registros de mudanca de plano

Local lCriaLog  := .F. // Gerar aquivo log
Local lIncrem  := .F. // Incrementar sequencial
Local lCriouArq := .F.

Private cDir      := "" // Diretorio

//bBlock := ErrorBlock( { |e| ChecErro(e) } )

//BEGIN SEQUENCE

	Pergunte('PLSSIBXML',.F.)
	dDatDe   	:= dtos(mv_par01)
	dDatAte  	:= dtos(mv_par02)
	cDir     	:= AllTrim(mv_par03)
	lCriaLog 	:= If(mv_par04 == 1,.T.,.F.)
	cCodOpe 	:= Alltrim(mv_par05)
	lIncrem 	:= If(mv_par06 == 1,.T.,.F.)
	lCrit 		:= If(mv_par07 == 1,.T.,.F.)
	lPdteAnt	:= If(mv_par08 == 1,.T.,.F.)
	
	If lIncrem
		cSequen := B3R->(GetSX8Num("B3R","B3R_SEQARQ"))
	Else
		cSequen := GetNewPar("MV_PLSEQSIB","000000000001")
	EndIf
	
	cSeqArq  	:= Alltrim(Str(Val(cSequen)))
	
	If lCriaLog // Cabecalho do log
		cMsg := "Gera็ใo do arquivo do SIB - Inํcio: " + Dtos(dDatabase) + " " + Time() + CRLF
		cMsg += "Parโmetros informados para processamento: " + CRLF
	
		cMsg += "Movimento de: " + dDatDe + CRLF
		cMsg += "Movimento at้: " + dDatAte + CRLF
		cMsg += "N๚mero seq. arquivo: " + cSeqArq + CRLF
		cMsg += "Diret๓rio: " + cDir + CRLF
		cMsg += "Gera arquivo log: " + If(lCrialog,"Sim","Nใo") + CRLF
		PlsLogFil(cMsg,cArqLog)
	EndIf
	
	nRegua := 13 //Nบ de incproc que tem no fonte
	ProcRegua(nRegua)
	IncProc("Processando os beneficiแrios incluํdos...")
	
	aRet := DadosSIB(dDatDe,dDatAte,lCriaLog,cCodOpe,lCrit,;
						lPdteAnt) 
	cSqlInc := aRet[2]
	lCriouArq := ASIBSBX(cDir,cSeqArq,lCriaLog,@nRegInc,@nRegAlt,;
						@nRegExc,@nRegRei,@nRegMud,cCodOpe,@cNamArq)// Gravacao do arquivo SBX 
	
	nRegNao := InvalSIB(dDatDe,dDatAte,lCriaLog,cCodOpe,lCrit,;
						lPdteAnt)
	
	TRBSIB->(dbCloseArea())
	
	If lCriouArq
		IncProc("Gravando arquivo SBX a ser enviado ...")
		
		AtuNomArq(Strtran(cNamArq,cDir,""),cSqlInc,cCodOpe,cCodObr,cAno,cCodComp,;
							cSeqArq,lIncrem)
	
	
		// Resumo do processamento	
		cMsg := "Arquivo gerado com sucesso - " + cNamArq + CRLF
		cMsg += "Qtde registros inclusใo: " + AllTrim(Str(nReginc)) + CRLF
		cMsg += "Qtde registros retifica็ใo: " + AllTrim(Str(nRegAlt)) + CRLF
		cMsg += "Qtde registros cancelamento: " + AllTrim(Str(nRegExc)) + CRLF
		cMsg += "Qtde registros reinclusใo: " + AllTrim(Str(nRegRei)) + CRLF
		cMsg += "Qtde registros mudan็a contratual: " + AllTrim(Str(nRegMud)) + CRLF
		cMsg += "Qtde registros nใo enviados: " + AllTrim(Str(nRegNao)) + CRLF
		cMsg += "Gera็ใo do arquivo do SIB - T้rmino: " + Dtos(dDatabase) + " - " + Time()
		
		If lCriaLog
			PlsLogFil(cMsg,cArqLog)
		EndIf
			
		MsgAlert(cMsg,"Informativo")
	EndIf

//END SEQUENCE

//ErrorBlock(bBlock)
	
Return .T.

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} AtuNomArq

Atualiza a tabela de hist๓rico de altera็๕es marcando o que foi enviado no arquivo com o nome do arquivo.

@param cNamArq Nome do arquivo gerado
@param cSqlInc Query dos registros incluํdos
@param cSqlAlt Query dos registros alterados
@param cSqlExc Query dos registros bloqueados
@param cSqlMud Query dos registros com mudan็a contratual
@param cCodOpe Registro da operadora na ANS
@param cCodObr C๓digo da Obriga็ใo
@param cAno 	 Ano do compromisso
@param cCodComp C๓digo do compromisso

@author TOTVS PLS Team
@since 11/04/2016
/*/
//--------------------------------------------------------------------------------------------------
STATIC FUNCTION AtuNomArq(cNamArq,cSqlInc,cCodOpe,cCodObr,cAno,cCodComp,;
							cSeqArq,lIncrem)
Local lRet	:= .T.
Local cSql	:= ""
Local nRet := 0

//Cria registro do arquivo que foi enviado para a ANS
If B3R->(RecLock("B3R",.T.))
	
	B3R->B3R_FILIAL := xFilial("B3R")
	B3R->B3R_CODOPE := cCodOpe
	B3R->B3R_CDOBRI := cCodObr
	B3R->B3R_ANO := cAno
	B3R->B3R_CDCOMP := cCodComp
	B3R->B3R_ARQUIV := cNamArq
	B3R->B3R_SEQARQ := cSeqArq
	If lIncrem
		B3R->(ConfirmSx8())
	EndIf
	B3R->(msUnLock())
	
	
	//Atualiza็ใo para registros Incluidos
	If !Empty(cSqlInc)
		cSql := " UPDATE " + RetSqlName('B3X') + " SET "
		cSql += " B3X_ARQUIV ='" + cNamArq + "', "
		cSql += " B3X_STATUS ='" + ENV_ANS + "'"
		cSql += " WHERE "
		cSql += "	R_E_C_N_O_ IN (SELECT B3X.R_E_C_N_O_ " + cSqlInc + ")"
		
		nRet := TCSQLEXEC(cSql)
		If nRet >= 0 .AND. SubStr(Alltrim(Upper(TCGetDb())),1,6) == "ORACLE"
			nRet := TCSQLEXEC("COMMIT")
		Endif
	EndIf
	
ElseIf lIncrem
    RollbackSx8()
EndIf

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ChecErro
Funcao criada para capturar o erro e pilha de chamado atulizando as variaveis __cError e __cCallStk
As variaveis devem ser definidas como private nas rotinas que irao ter o controle SEQUENCE implementado

@param e objeto erro

@author TOTVS PLS Team
@since 11/04/2016
/*/
//--------------------------------------------------------------------------------------------------
STATIC FUNCTION ChecErro(e)

	__cError := e:Description
	__cCallStk := e:ErrorStack
	BREAK

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ChecErro

Funcao criada para capturar o erro e pilha de chamado atulizando as variaveis __cError e __cCallStk
As variaveis devem ser definidas como private nas rotinas que irao ter o controle SEQUENCE implementado

@param e objeto erro

@author TOTVS PLS Team
@since 11/04/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function LogGerArq(cTexto)

Local oDlg
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"

	cTexto := "Log da atualiza็ใo "+CHR(13)+CHR(10)+cTexto 
	
	__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
	
	DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
	
	DEFINE MSDIALOG oDlg TITLE "XML SIB." From 3,0 to 340,417 PIXEL
	
	@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
	
	oMemo:bRClicked := {||AllwaysTrue() } 
	
	oMemo:oFont:=oFont
	
	DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
	
	DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
	
	ACTIVATE MSDIALOG oDlg CENTER
	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  | IncluiSIBบAutor  ณMicrosiga           บ Data ณ  16/02/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se o registro posicionado de TRBSIB sera enviado coบฑฑ
ฑฑบ          ณmo inclusao                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAPLS                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function DadosSIB(dDatDe,dDatAte,lCriaLog,cCodOpe,lCrit,;
						lPdteAnt)
//---------------------------------
Local cSqlSIB			:= ""
Local cWhere			:= ""
Local cStmSIB 			:= ""
Local lRet				:= .F.

cSqlSIB := "SELECT B3X_OPERA,B3X_CAMPO,B3K.R_E_C_N_O_ B3KRECNO,B3K_CODOPE,B3K_CODCCO,B3K_MATRIC,B3K_MATANT,"
cSqlSIB += " B3K_NOMBEN,B3K_DATNAS,B3K_DATINC,B3K_DATBLO,B3K_UF,"
cSqlSIB += " B3K_CODPRO,B3K_ATUCAR,B3K_STASIB,B3K_DTINVL,B3K_HRINVL,"
cSqlSIB += " B3K_DTTEVL,B3K_HRTEVL,B3K_DTINSI,B3K_HRINSI,B3K_DTTESI,"
cSqlSIB += " B3K_HRTESI,B3K_SEXO,B3K_PISPAS,B3K_NOMMAE,B3K_DN,"
cSqlSIB += " B3K_CNS,B3K_ENDERE,B3K_NR_END,B3K_COMEND,B3K_BAIRRO,"
cSqlSIB += " B3K_CODMUN,B3K_MUNICI,B3K_CEPUSR,B3K_TIPEND,B3K_RESEXT,"
cSqlSIB += " B3K_TIPDEP,B3K_CODTIT,B3K_SUSEP,B3K_SCPA,B3K_PLAORI,"
cSqlSIB += " B3K_COBPAR,B3K_CNPJCO,B3K_CEICON,B3K_TRAORI,B3K_TRADES,"
cSqlSIB += " B3K_OPESIB,B3K_CPF,B3K_ITEEXC,B3J_FORCON,B3K_CPFMAE,"
cSqlSIB += " B3K_CPFPRE,B3X_DATA,B3X_HORA,B4W_DATA,B4W_MOTBLO "

cWhere += " FROM " + RetSqlName("B3K") + " B3K "
cWhere += " LEFT JOIN " + RetSqlName("B3J") + " B3J ON B3J_CODIGO = B3K_CODPRO "
cWhere += " LEFT JOIN " + RetSqlName("B3X") + " B3X ON B3K.R_E_C_N_O_ = B3X.B3X_BENEF "
cWhere += " LEFT JOIN " + RetSqlName("B4W") + " B4W ON B4W_MATRIC = B3K_MATRIC "
cWhere += " AND B4W_DATA = B3X_DATA "
cWhere += " AND B4W_HORA = B3X_HORA "
cWhere += " AND B4W_STATUS = '1' "
cWhere += " AND B4W_FILIAL = '" + xFilial("B4W") + "' "
cWhere += " AND B4W.D_E_L_E_T_ = ' ' "

cWhere += " WHERE "
cWhere += " B3K_FILIAL = '" + xFilial("B3K") + "' "
cWhere += " AND B3J_FILIAL = '" + xFilial("B3J") + "' "
cWhere += " AND B3X_FILIAL = '" + xFilial("B3X") + "' "

cWhere += " AND B3J_CODIGO = B3K_CODPRO "
cWhere += " AND B3K.R_E_C_N_O_ = B3X.B3X_BENEF "

cWhere += " AND B3K_CODOPE = '" + cCodOpe + "' "
//cWhere += " AND B3X_OPERA = '1' " //1-INCLUIR
//Olha pela data de inclusใo ou se foi criticado no retorno da ANS
cWhere += " AND ("
If lPdteAnt //Esta op็ใo envia todos os pendentes com data menor que a dataAte
	cWhere += "(B3X.B3X_DATA <= '" + dDatAte + "' "
	cWhere += " AND B3X_STATUS = '"+VALIDO+"' )"
Else
	cWhere += "(B3X_DATA BETWEEN '" + dDatDe + "' AND '" + dDatAte + "' "
	cWhere += " AND B3X_STATUS = '"+VALIDO+"' )"
EndIf

If lCrit //Esta op็ใo reenvia tamb้m quem esta criticado pela ANS 
	cWhere += " OR (B3X_STATUS='"+CRIT_ANS+"') "
EndIf

cWhere += " ) "

cWhere += " AND B3K.D_E_L_E_T_ = ' ' "
cWhere += " AND B3J.D_E_L_E_T_ = ' '"
cWhere += " AND B3X.D_E_L_E_T_ = ' '"

cSqlSIB += cWhere

// Preciso do order by pois ocorreu de ir no arquivo inclusao de dependente antes do titular, isso da critica na ANS
cSqlSIB += " ORDER BY B3X_DATA,B3X_HORA"

cStmSIB := ChangeQuery(cSqlSIB)

If select('TRBSIB') > 0
	TRBSIB->(dbCloseArea())
EndIf
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cStmSIB),"TRBSIB",.F.,.T.)

If lCrialog
	PlsLogFil("Query SIB: " + cStmSIB,cArqlog)
EndIf

If TRBSIB->(Eof())
	lRet := .F.
Else
	lRet := .T.
EndIf

Return {lRet,cWhere}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |InvalSIB บAutor  ณMicrosiga           บ Data ณ  18/02/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se o registro posicionado de TRBSIB sera enviado coบฑฑ
ฑฑบ          ณmo exclusao                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAPLS                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function InvalSIB(dDatDe,dDatAte,lCriaLog,cCodOpe,lCrit,;
						lPdteAnt)

Local cSqlSIB			:= ""
Local cWhere			:= ""
Local cStmSIB 			:= ""
Local lRet				:= .F.

cSqlSIB := "SELECT COUNT(1) QTD "
cWhere += " FROM " + RetSqlName("B3K") + " B3K, " + RetSqlName("B3X") + " B3X "
cWhere += " WHERE "

cWhere += " B3K_FILIAL = '" + xFilial("B3K") + "' "
cWhere += " AND B3X_FILIAL = '" + xFilial("B3X") + "' "

cWhere += " AND B3K.R_E_C_N_O_ = B3X.B3X_BENEF "

cWhere += " AND B3K_CODOPE = '" + cCodOpe + "' "

//Filtra por data ou criticado no retorno da ANS
cWhere += " AND ("
If lPdteAnt
	cWhere += " (B3X.B3X_DATA <= '" + dDatAte + "' "
	cWhere += " AND B3X_STATUS IN ('"+INVALIDO+"','"+PDTE_VALID+"')  )"
Else
	cWhere += " (B3X.B3X_DATA BETWEEN '" + dDatDe + "' AND '" + dDatAte + "' " //Nใo ้ a origem de uma transfer๊ncia
	cWhere += " AND B3X.B3X_STATUS IN ('"+INVALIDO+"','"+PDTE_VALID+"') )"
EndIf

cWhere += " ) "

cWhere += " AND B3K.D_E_L_E_T_ = ' '"
cWhere += " AND B3X.D_E_L_E_T_ = ' '"

cSqlSIB += cWhere

// Preciso do order by pois ocorreu de ir no arquivo inclusao de dependente antes do titular, isso da critica na ANS
//cSqlSIB += " ORDER BY B3X_DATA,B3X_HORA"

cStmSIB := ChangeQuery(cSqlSIB)

If select('TRBSIB') > 0
	TRBSIB->(dbCloseArea())
EndIf
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cStmSIB),"TRBSIB",.F.,.T.)

If lCrialog
	PlsLogFil("Nใo enviados SIB: " + cStmSIB,cArqlog)
EndIf
nQtd := TRBSIB->QTD

Return nQtd


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑฑ
ฑฑณFuncao    ณ AcerCep ณ Autor ณ Tulio Cesar            ณ Data ณ 02.10.00 ณฑฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑฑ
ฑฑณDescricao ณ Exportacao de dados para o Ministerio da Saude.            ณฑฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function AcerCep(cCep)
cRet := StrTran(cCep,"-","") 
cRet := StrTran(cCep,".","")
cCep := AllTrim(Str(Val(cRet)))
nLen := Len(cCep)

If nLen < 8
	nRes := 8-nLen
	cRes := Replicate("0",nRes)
	cRet := cCep+cRes
	cCep := cRet
EndIf

Return(cCep)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ A782XML  บAutor  ณMicrosiga           บ Data ณ  02/22/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gravacao do arquivo SBX de envio do SIB                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAPLS                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ASIBSBX(	cDir,cSeqArq,lCriaLog,nRegInc,nRegAlt,;
							nRegExc,nRegRei,nRegMud,cCodOpe,cNamArq)
	Local cTmpXml := "" // Conteudo temporario
	Local nTmpXml := FCreate(cDir+cNamTmp,0,,.F.) // Arquivo temporario
	Local cCabXml := "" // cabecalho do arquivo SBX
	Local nCabXml := FCreate(cDir+cNamCab,0,,.F.) // Arquivo temporario
	Local nArqSib := 0 // Arquivo SBX
	Local cDtHr   := ASibFmtData(DTOS(dDataBase)) + "T" + Time() + "Z" //2001-12-17T09:30:47.0Z
	Local cVerApl := GetBuild() // Versao da BUILD

	Local cHash	  := "" // Hash do arquivo SBX
	Local cBuffer := Space(F_BLOCK)
	Local lFinal  := .F.
	Local nBytes  := 0
	Local lGerouArq := .T.

	Local aPos := {{"B3K_CCO",12,'cco'},{"B3K_MATRIC",30,'codigoBeneficiario'},{"B3K_NOMBEN",70,'nome'},{"B3K_DATNAS",10,'dataNascimento'},{"B3K_SEXO",1,'sexo'},;
					{"B3K_CPF",11,'cpf'},{"B3K_PISPAS",11,'pisPasep'},{"B3K_NOMMAE",70,'nomeMae'},{"B3K_DN",11,'dn'},{"B3K_CNS",15,'cns'},;
					{"B3K_CODTIT",30,'codigoBeneficiarioTitular'},{"B3K_TIPEND",1,'tipoEndereco'},{"B3K_ENDERE",50,'logradouro'},{"B3K_NR_END",5,'numero'},{"B3K_COMEND",15,'complemento'},;
					{"B3K_BAIRRO",30,'bairro'},{"B3K_CODMUN",6,'codigoMunicipio'},{"B3K_CEPUSR",8,'cep'},{"B3K_RESEXT",1,'resideExterior'},{"B3K_MUNICI",6,'codigoMunicipioResidencia'},;
					{"B3K_SUSEP",9,'numeroPlanoANS'},{"B3K_SCPA",20,'numeroPlanoOperadora'},{"B3K_PLAORI",9,'numeroPlanoPortabilidade'},{"B3K_DATINC",10,'dataContratacao'},{"B3K_DATBLO",10,'dataCancelamento'},;
					{"B3K_MOTBLO",2,'motivoCancelamento'},{"B3K_DTREAT",10},{"B3K_COBPAR",1,'coberturaParcialTemporaria'},{"B3K_ITECPT",1,'itensExcluidosCobertura'},{"B3K_CNPJCO",14,'cnpjEmpresaContratante'},;
					{"B3K_CEICON",12,'ceiEmpresaContratante'},{"B3K_TIPDEP",2,'relacaoDependencia'} }

	Local xValor := ""

	Private nNmHash := 0//FCreate(cNmHash,0,,.F.) // Arquivo para calculo do hash

	cCabXml := '<?xml version="1.0" encoding="ISO-8859-1" standalone="no"?>' + CRLF 
	cCabXml += '<mensagemSIB xmlns:ansSIB="http://www.ans.gov.br/padroes/sib/schemas" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://www.ans.gov.br/padroes/sib/schemas http://www.ans.gov.br/padroes/sib/schemas/sib.xsd">' + CRLF

	If nCabXml > 0 // Vou gravar um temporario com o cabecalho
		FWrite(nCabXml,cCabXml)
		FClose(nCabXml)
	Else
		MsgInfo("Nใo foi possํvel gravar o arquivo de cabe็alho " + cNamCab)
		lGerouArq := .F.
	EndIf

	If lGerouArq
		nNmHash := FCreate(cDir+cNmHash,0,,.F.) // Arquivo para calculo do hash
		If nNmHash <= 0 // arquivo temporario para calculo do HASH
			MsgInfo("Nใo foi possํvel gravar o arquivo do hash " + cNmHash)
			lGerouArq :=  .F.
		EndIf
	EndIf
	If lGerouArq
		FWrite(nNmHash,'http://www.ans.gov.br/padroes/sib/schemas http://www.ans.gov.br/padroes/sib/schemas/sib.xsd')

		If nTmpXml > 0 // vou escrever no arquivo temporario

			cTmpXml := ASIBTag(2,'cabecalho','',.T.,.F.,.T.) // Cabecalho - inicio
			cTmpXml += ASIBTag(4,'identificacaoTransacao','',.T.,.F.,.T.) 
			cTmpXml += ASIBTag(6,'tipoTransacao',"SIB",.T.,.T.,.F.,.F.)
			cTmpXml += ASIBTag(6,'sequencialTransacao',cSeqArq,.T.,.T.,.F.)
			cTmpXml += ASIBTag(6,'dataHoraRegistroTransacao',cDtHr,.T.,.T.,.F.,.F.)
			cTmpXml += ASIBTag(4,'identificacaoTransacao','',.F.,.T.,.T.)
			cTmpXml += ASIBTag(4,'origem','',.T.,.F.,.T.)
			cTmpXml += ASIBTag(6,'registroANS',cCodOpe,.T.,.T.,.F.)
			cTmpXml += ASIBTag(4,'origem','',.F.,.T.,.T.)
			cTmpXml += ASIBTag(4,'destino','',.T.,.F.,.T.)
			cTmpXml += ASIBTag(6,'cnpj','03589068000146',.T.,.T.,.F.)
			cTmpXml += ASIBTag(4,'destino','',.F.,.T.,.T.)
			cTmpXml += ASIBTag(4,'versaoPadrao','1.1',.T.,.T.,.F.,.F.)
			cTmpXml += ASIBTag(4,'identificacaoSoftwareGerador','',.T.,.F.,.T.)
			cTmpXml += ASIBTag(6,'nomeAplicativo',cNomPLS,.T.,.T.,.F.,.F.)
			cTmpXml += ASIBTag(6,'versaoAplicativo',cVerApl,.T.,.T.,.F.,.F.)
			cTmpXml += ASIBTag(6,'fabricanteAplicativo',cFabApl,.T.,.T.,.F.,.F.)
			cTmpXml += ASIBTag(4,'identificacaoSoftwareGerador','',.F.,.T.,.T.)
			cTmpXml += ASIBTag(2,'cabecalho','',.F.,.T.,.T.)
			cTmpXml += ASIBTag(0,'mensagem','',.T.,.F.,.T.)
			cTmpXml += ASIBTag(2,'operadoraParaANS','',.T.,.F.,.T.)
			FWrite(nTmpXml,cTmpXml) // Cabecalho - termino

			cTmpXml := ASIBTag(4,'beneficiarios','',.T.,.F.,.T.)
			Do While !TRBSIB->(Eof())
			
				If TRBSIB->B3X_OPERA == SIB_INCLUIR // Inclusao - inicio
			
					IncProc("Escrevendo registros de inclusao no arquivo")
			
					cTmpXml += ASIBTag(6,'inclusao','',.T.,.F.,.T.)
					cTmpXml += ASIBTag(8,'identificacao','',.T.,.F.,.T.)

					cTmpXml += ASIBTag(10,'cpf',TRBSIB->B3K_CPF,.T.,.T.,.F.)
					cTmpXml += ASIBTag(10,'pisPasep',TRBSIB->B3K_PISPAS,.T.,.T.,.F.)
					// Numero da Declaracao de Nascido Vivo
					If !Empty(TRBSIB->B3K_DN) .And. TRBSIB->B3K_DATNAS >= "20100101"
						cDn := AllTrim(TRBSIB->B3K_DN)
					Else
						cDn := ""
					EndIf
					cTmpXml += ASIBTag(10,'dn',cDn,.T.,.T.,.F.)
					cTmpXml += ASIBTag(10,'cns',Alltrim(TRBSIB->B3K_CNS),.T.,.T.,.F.)
					cTmpXml += ASIBTag(10,'nome',AllTrim(SubStr(TRBSIB->B3K_NOMBEN+Space(70),1,70)),.T.,.T.,.F.)
					cTmpXml += ASIBTag(10,'sexo',TRBSIB->B3K_SEXO,.T.,.T.,.F.)
					cTmpXml += ASIBTag(10,'dataNascimento',ASibFmtData(TRBSIB->B3K_DATNAS),.T.,.T.,.F.)
					cTmpXml += ASIBTag(10,'nomeMae',AllTrim(SubStr(TRBSIB->B3K_NOMMAE+Space(70),1,70)),.T.,.T.,.F.)

					cTmpXml += ASIBTag(8,'identificacao','',.F.,.T.,.T.)
					cTmpXml += ASIBTag(8,'endereco','',.T.,.F.,.T.)

					cTmpXml += ASIBTag(10,'logradouro',AllTrim(SubStr(TRBSIB->B3K_ENDERE + Space(50),1,50)),.T.,.T.,.F.)
					cTmpXml += ASIBTag(10,'numero',AllTrim(SubStr(TRBSIB->B3K_NR_END + Space(05),1,05)),.T.,.T.,.F.)
					cTmpXml += ASIBTag(10,'complemento',AllTrim(SubStr(TRBSIB->B3K_COMEND + Space(15),1,15)),.T.,.T.,.F.)
					cTmpXml += ASIBTag(10,'bairro',AllTrim(SubStr(TRBSIB->B3K_BAIRRO + Space(30),1,30)),.T.,.T.,.F.)
					cTmpXml += ASIBTag(10,'codigoMunicipio',ASibTamCmp(6,AllTrim(TRBSIB->B3K_CODMUN)),.T.,.T.,.F.)
					cTmpXml += ASIBTag(10,'codigoMunicipioResidencia',ASibTamCmp(6,AllTrim(TRBSIB->B3K_MUNICI)),.T.,.T.,.F.)
					cTmpXml += ASIBTag(10,'cep',AcerCEP(TRBSIB->B3K_CEPUSR),.T.,.T.,.F.)
					cTmpXml += ASIBTag(10,'tipoEndereco',TRBSIB->B3K_TIPEND,.T.,.T.,.F.)
					cTmpXml += ASIBTag(10,'resideExterior',TRBSIB->B3K_RESEXT,.T.,.T.,.F.)

					cTmpXml += ASIBTag(8,'endereco','',.F.,.T.,.T.)
					cTmpXml += ASIBTag(8,'vinculo','',.T.,.F.,.T.)

					//Matricula
					If GetNewPar("MV_PLMATAN",.F.)
						If Empty(TRBSIB->B3K_MATANT)
							cMatricula := AllTrim(TRBSIB->B3K_MATRIC)
						Else
							cMatricula := AllTrim(TRBSIB->B3K_MATANT)
						EndIf
					Else
						cMatricula := AllTrim(TRBSIB->B3K_MATRIC)
					EndIf
					
					cTmpXml += ASIBTag(10,'codigoBeneficiario',cMatricula,.T.,.T.,.F.)
					cTmpXml += ASIBTag(10,'relacaoDependencia',TRBSIB->B3K_TIPDEP,.T.,.T.,.F.)
					// Codigo de identificacao do beneficiario titular na operadora para beneficiarios informados como dependentes
					If TRBSIB->B3K_TIPDEP $ "1,01"
						cCodTit := ""
					Else
						cCodTit := TRBSIB->B3K_CODTIT
					EndIf
					cTmpXml += ASIBTag(10,'codigoBeneficiarioTitular',cCodTit,.T.,.T.,.F.)
					cTmpXml += ASIBTag(10,'dataContratacao',ASibFmtData(TRBSIB->B3K_DATINC),.T.,.T.,.F.)
					cTmpXml += ASIBTag(10,'numeroPlanoANS',AllTrim(TRBSIB->B3K_SUSEP),.T.,.T.,.F.)
					cTmpXml += ASIBTag(10,'numeroPlanoOperadora',AllTrim(TRBSIB->B3K_SCPA),.T.,.T.,.F.,.F.)
					cTmpXml += ASIBTag(10,'numeroPlanoPortabilidade',AllTrim(TRBSIB->B3K_PLAORI),.T.,.T.,.F.)
					
					// Numero do CNPJ da pessoa juridica contratante do plano coletivo
					If TRBSIB->B3J_FORCON $ "2,3" //Forma de contrata็ใo empresarial
						If !Empty(TRBSIB->B3K_CNPJCO)
							cCnpj := TRBSIB->B3K_CNPJCO
							cCei := ""
						Else
							cCnpj := "" // Vou informar o CEI e nao o CNPJ
							cCei := AllTrim(TRBSIB->B3K_CEICON)
						EndIf
					Else
						cCnpj := ""
						cCei := ""
					EndIf
									
					
					If !Empty(cCnpj)
						cTmpXml += ASIBTag(10,'cnpjEmpresaContratante',cCnpj,.T.,.T.,.F.)
					ElseIf!Empty(cCei)
						cTmpXml += ASIBTag(10,'ceiEmpresaContratante',cCei,.T.,.T.,.F.)
					EndIf

					cTmpXml += ASIBTag(8,'vinculo','',.F.,.T.,.T.)
					cTmpXml += ASIBTag(6,'inclusao','',.F.,.T.,.T.)
					FWrite(nTmpXml,cTmpXml)
					cTmpXml := ""
					nRegInc++
				ElseIf TRBSIB->B3X_OPERA == SIB_RETIFIC// Alteracao - inicio
			
					IncProc("Escrevendo registros de retifica็ใo no arquivo")
				
					cCampo := Alltrim(TRBSIB->B3X_CAMPO)
						
					nPos := aScan(aPos,{|x| x[1] == cCampo})
					
					If nPos > 0 
						xValor :=  AllTrim(&("TRBSIB->"+cCampo))
						nTam :=  aPos[nPos,2]
						cTag :=  aPos[nPos,3]
						
						If cCampo $ "B3K_DATNAS,B3K_DATINC,B3K_DATBLO,B3K_DTREAT"
							xValor := If(!Empty(xValor),;
									ASibFmtData(xValor),;
									ASibFmtData(StrZero(0,8,0)))
						ElseIf cCampo $ "B3K_CNPJCO, B3K_CEICON"
							If TRBSIB->B3J_FORCON $ "2,3" .AND. !Empty(xValor) //Forma de contrata็ใo empresarial
								xValor := ASibTamCmp(nTam,xValor,.F.)	
							EndIf
						Else
							xValor := ASibTamCmp(nTam,xValor,.F.)	
						EndIf
					EndIf
					If !Empty(xValor)
						If cTag $ "cpf,pisPasep,dn,cns,nome,sexo,dataNascimento,nomeMae"
							cTmpXml += ASIBTag(6,'retificacao','',.T.,.F.,.T.)
							cTmpXml += ASIBTag(8,'cco',ASibTamCmp(12,TRBSIB->B3K_CODCCO,.F.),.T.,.T.,.F.)
							cTmpXml += ASIBTag(8,'identificacao','',.T.,.F.,.T.)
							cTmpXml += ASIBTag(10,cTag,xValor,.T.,.T.,.F.)
							cTmpXml += ASIBTag(8,'identificacao','',.F.,.T.,.T.)
							cTmpXml += ASIBTag(8,'endereco','',.T.,.F.,.T.,,.T.)
							cTmpXml += ASIBTag(8,'endereco','',.F.,.T.,.T.,,.T.)
							cTmpXml += ASIBTag(8,'vinculo','',.T.,.F.,.T.,,.T.)
							cTmpXml += ASIBTag(8,'vinculo','',.F.,.T.,.T.,,.T.)
							cTmpXml += ASIBTag(6,'retificacao','',.F.,.T.,.T.,,.T.)
						ElseIf cTag $ "logradouro,numero,complemento,bairro,codigoMunicipio,codigoMunicipioResidencia,cep,tipoEndereco,resideExterior"
							cTmpXml += ASIBTag(6,'retificacao','',.T.,.F.,.T.)
							cTmpXml += ASIBTag(8,'cco',ASibTamCmp(12,TRBSIB->B3K_CODCCO,.F.),.T.,.T.,.F.)
							cTmpXml += ASIBTag(8,'identificacao','',.T.,.F.,.T.)
							cTmpXml += ASIBTag(8,'identificacao','',.F.,.T.,.T.)
							cTmpXml += ASIBTag(8,'endereco','',.T.,.F.,.T.,,.T.)
							cTmpXml += ASIBTag(10,cTag,xValor,.T.,.T.,.F.)
							cTmpXml += ASIBTag(8,'endereco','',.F.,.T.,.T.,,.T.)
							cTmpXml += ASIBTag(8,'vinculo','',.T.,.F.,.T.,,.T.)
							cTmpXml += ASIBTag(8,'vinculo','',.F.,.T.,.T.,,.T.)
							cTmpXml += ASIBTag(6,'retificacao','',.F.,.T.,.T.,,.T.)
						ElseIf cTag $ "codigoBeneficiario,relacaoDependencia,codigoBeneficiarioTitular,dataContratacao,"+;
										"dataCancelamento,motivoCancelamento,numeroPlanoANS,numeroPlanoOperadora,numeroPlanoPortabilidade,cnpjEmpresaContratante"
							cTmpXml += ASIBTag(6,'retificacao','',.T.,.F.,.T.)
							cTmpXml += ASIBTag(8,'cco',ASibTamCmp(12,TRBSIB->B3K_CODCCO,.F.),.T.,.T.,.F.)
							cTmpXml += ASIBTag(8,'identificacao','',.T.,.F.,.T.)
							cTmpXml += ASIBTag(8,'identificacao','',.F.,.T.,.T.)
							cTmpXml += ASIBTag(8,'endereco','',.T.,.F.,.T.,,.T.)
							cTmpXml += ASIBTag(8,'endereco','',.F.,.T.,.T.,,.T.)
							cTmpXml += ASIBTag(8,'vinculo','',.T.,.F.,.T.,,.T.)
							cTmpXml += ASIBTag(10,cTag,xValor,.T.,.T.,.F.)
							cTmpXml += ASIBTag(8,'vinculo','',.F.,.T.,.T.,,.T.)
							cTmpXml += ASIBTag(6,'retificacao','',.F.,.T.,.T.,,.T.)
						EndIf	
						If !Empty(cTmpXml)
							FWrite(nTmpXml,cTmpXml)
							cTmpXml := ""
							nRegAlt++
						EndIf
					EndIf
				ElseIf TRBSIB->B3X_OPERA == SIB_CANCELA // Cancelamento - inicio
			
					IncProc("Escrevendo registros de cancelamento no arquivo")
					cCodCCO := ASibTamCmp(12,TRBSIB->B3K_CODCCO,.F.)
					cDatBlo := IIf(!Empty(AllTrim(TRBSIB->B4W_DATA)),ASibFmtData(TRBSIB->B4W_DATA),"")
					cMotBlo := TRBSIB->B4W_MOTBLO
					
					If !Empty(cCodCCO) .And. !Empty(cDatBlo) .And. !Empty(cMotBlo)

						cTmpXml += ASIBTag(6,'cancelamento','',.T.,.F.,.T.)
						cTmpXml += ASIBTag(8,'cco',cCodCCO,.T.,.T.,.F.)
						cTmpXml += ASIBTag(8,'dataCancelamento',cDatBlo,.T.,.T.,.F.)
						cTmpXml += ASIBTag(8,'motivoCancelamento',cMotBlo,.T.,.T.,.F.)
						cTmpXml += ASIBTag(6,'cancelamento','',.F.,.T.,.T.)
						FWrite(nTmpXml,cTmpXml)
						cTmpXml := ""
					
					EndIf
					nRegExc++
				ElseIf TRBSIB->B3X_OPERA == SIB_REATIVA// Reativacao - inicio
			
					IncProc("Escrevendo registros de reativa็ใo no arquivo")
			
					cCodCCO := ASibTamCmp(12,TRBSIB->B3K_CODCCO,.F.)
					cDtBlq := TRBSIB->B4W_DATA
					cDtBlq := Iif(!Empty(cDtBlq),ASibFmtData(cDtBlq),"")
					
					If !Empty(cCodCCO) .And. !Empty(cDtBlq)

						cTmpXml += ASIBTag(6,'reativacao','',.T.,.F.,.T.)
						cTmpXml += ASIBTag(8,'cco',cCodCCO,.T.,.T.,.F.)
						cTmpXml += ASIBTag(8,'dataReativacao',cDtBlq,.T.,.T.,.F.)
						cTmpXml += ASIBTag(6,'reativacao','',.F.,.T.,.T.)
						FWrite(nTmpXml,cTmpXml)
						cTmpXml := ""
				
					EndIf
					nRegRei++
					
				ElseIf TRBSIB->B3X_OPERA == SIB_MUDCONT// Mudanca contratual - inicio
			
					IncProc("Escrevendo registros de mudan็a contratual no arquivo")
			
					cTmpXml += ASIBTag(6,'mudancaContratual','',.T.,.F.,.T.)
					cTmpXml += ASIBTag(8,'cco',ASibTamCmp(12,TRBSIB->B3K_CODCCO,.F.),.T.,.T.,.F.)
					cTmpXml += ASIBTag(8,'relacaoDependencia',TRBSIB->B3K_TIPDEP,.T.,.T.,.F.)
					If TRBSIB->B3K_TIPDEP $ "1,01"
						cCodTit := ""
					Else
						cCodTit := TRBSIB->B3K_CODTIT
					EndIf
					cTmpXml += ASIBTag(8,'codigoBeneficiarioTitular',cCodTit,.T.,.T.,.F.)
					cTmpXml += ASIBTag(8,'dataContratacao',ASibFmtData(TRBSIB->B3K_DATINC),.T.,.T.,.F.)
					cTmpXml += ASIBTag(8,'numeroPlanoANS',AllTrim(TRBSIB->B3K_SUSEP),.T.,.T.,.F.)
					cTmpXml += ASIBTag(8,'numeroPlanoOperadora',AllTrim(TRBSIB->B3K_SCPA),.T.,.T.,.F.,.F.)
					cTmpXml += ASIBTag(8,'numeroPlanoPortabilidade',AllTrim(TRBSIB->B3K_PLAORI),.T.,.T.,.F.)
					// Numero do CNPJ da pessoa juridica contratante do plano coletivo
					If TRBSIB->B3J_FORCON $ "2,3" //Forma de contrata็ใo empresarial
						If !Empty(TRBSIB->B3K_CNPJCO)
							cCnpj := TRBSIB->B3K_CNPJCO
							cCei := ""
						Else
							cCnpj := "" // Vou informar o CEI e nao o CNPJ
							cCei := AllTrim(TRBSIB->B3K_CEICON)
						EndIf
					Else
						cCnpj := ""
						cCei := ""
					EndIf
									
					
					If !Empty(cCnpj)
						cTmpXml += ASIBTag(8,'cnpjEmpresaContratante',cCnpj,.T.,.T.,.F.)
					ElseIf!Empty(cCei)
						cTmpXml += ASIBTag(8,'ceiEmpresaContratante',cCei,.T.,.T.,.F.)
					EndIf
					cTmpXml += ASIBTag(6,'mudancaContratual','',.F.,.T.,.T.)
					FWrite(nTmpXml,cTmpXml)
					cTmpXml := ""
					nRegMud++			
				EndIf // Mudanca contratual - termino
			
				TRBSIB->(DbSkip())
				
			EndDo
			If (nRegInc > 0) .Or. (nRegAlt > 0) .Or. (nRegExc > 0) .Or. (nRegRei > 0) .Or. (nRegMud > 0)
				cTmpXml := ASIBTag(4,'beneficiarios','',.F.,.T.,.T.)
			Else
				cTmpXml := StrTran(cTmpXml,'<beneficiarios>','',1)// Retiro a tag <beneficiarios>
				cTmpXml += ASIBTag(4,'naoEnvioBeneficiarios','',.T.,.F.,.T.)
				cTmpXml += ASIBTag(6,'motivoNaoEnvioBeneficiarios','62',.T.,.T.,.F.)
				cTmpXml += ASIBTag(4,'naoEnvioBeneficiarios','',.F.,.T.,.T.)
			EndIf

			cTmpXml += ASIBTag(2,'operadoraParaANS','',.F.,.T.,.T.)
			cTmpXml += ASIBTag(0,'mensagem','',.F.,.T.,.T.)
			FWrite(nTmpXml,cTmpXml)
			FClose(nTmpXml)	
		Else
			MsgInfo("Nใo foi possํvel gerar o arquivo xml " + cNamTmp)
			Return .F.
		EndIf

		If lCrialog
			PlsLogFil("Escrita do arquivo SBX utilizou ponto de entrada",cArqLog)
		EndIf
		FClose(nNmHash)
		cNamArq := cDir + cCodOpe + Dtos(dDataBase) + Replace(Time(),":","") + ".SBX" // Nome do arquivo de envio do SIB a ser gerado
		nArqSib := FCreate(cNamArq,0,,.F.) // criacao do arquivo SBX
		If nArqSib <= 0
			MsgInfo("Nใo foi possํvel criar o arquivo " + cDir+cNamArq)
			Return .F.
		EndIf

		nCabXml := FOpen(cDir+cNamCab,FO_READ) // arquivo de cabecalho
		If nCabXml <= 0
			MsgInfo("Nใo foi possํvel abrir o arquivo " + cDir+cNamCab)
			Return .F. 
		EndIf

		nTmpXml := FOpen(cDir+cNamTmp,FO_READ) // arquivo temporario
		If nTmpXml <= 0
			MsgInfo("Nใo foi possํvel abrir o arquivo " + cDir+cNamTmp)
			Return .F. 
		EndIf

		Do While !lFinal // Vou apendar o cabecalho no arquivo arquivo SBX
			nBytes := FRead(nCabXml, @cBuffer, F_BLOCK)
			If FWrite(nArqSib,cBuffer,nBytes) < nBytes
				lFinal := .T.
			Else
				lFinal := (nBytes == 0)
			EndIf
		EndDo
		FClose(nCabXml)
		FErase(cDir+cNamCab)

		lFinal := .F. // Vou apendar o arquivo temporario no arquivo SBX
		Do While !lFinal
			nBytes := FRead(nTmpXml, @cBuffer, F_BLOCK)
			If FWrite(nArqSib,cBuffer,nBytes) < nBytes
				lFinal := .T.
			Else
				lFinal := (nBytes == 0)
			EndIf
		EndDo
		FClose(nTmpXml)
		FErase(cDir+cNamTmp)

		FSeek(nArqSib, 0, FS_END) // Posiciona no final do arquivo
		cHash := ASIBHash(cDir+cNmHash,lCriaLog) // Efetuo o calculo do hash
		FErase(cDir+cNmHash)

		cTmpXml := ASIBTag(0,'epilogo','',.T.,.F.,.T.)
		cTmpXml += ASIBTag(2,'hash',Upper(cHash),.T.,.T.,.T.)
		cTmpXml += ASIBTag(0,'epilogo','',.F.,.T.,.T.)
		cTmpXml += ASIBTag(0,'mensagemSIB','',.F.,.T.,.T.)
		FWrite(nArqSib,cTmpXml)
		FClose(nArqSib)
	EndIf
Return lGerouArq

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ASIBTag  บ Autor ณ Microsiga          บ Data ณ  04/18/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Formata a TAG XML a ser escrita no arquivo                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAPLS                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
nSpc    = espaco para identar o arquivo
cTag    = nome da tab
cVal    = valor da tag
lIni    = abertura de tag
lFin    = fechamento de tag
lPerNul = permitido nulo na tag
lRetPto = retira caracteres especiais
*/
Static Function ASIBTag(nSpc,cTag,cVal,lIni,lFin,lPerNul,lRetPto,lEnvTag)
Local cRetTag := "" // Tag a ser gravada no arquivo texto
Default lRetPto := .T.
Default lEnvTag := .T.

If !Empty(cVal) .Or. lPerNul

	If lIni // Inicializa a tag ?
		cRetTag += '<' + cTag + '>'
		cRetTag += AllTrim(cVal)
	EndIf

	If lFin // Finaliza a tag ?
		cRetTag += '</' + cTag + '>'
	EndIf

	If lEnvTag .And. nNmHash > 0 // Escreve conteudo da tag no temporario pra calculo do hash
		FWrite(nNmHash,AllTrim(cVal))
	EndIf

	cRetTag := Space(nSpc) + cRetTag + CRLF // Identa o arquivo

EndIf

Return Iif(lEnvTag,cRetTag,"")

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณASibTamCmpบAutor  ณMicrosiga           บ Data ณ  27/05/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ajusta o tamanho da string retornada para o tamanho que de-บฑฑ
ฑฑบ          ณ ve ser enviado no arquivo                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAPLS                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ASibTamCmp(nTam,cVal,lZero)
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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณASibTamCmpบAutor  ณMicrosiga           บ Data ณ  27/05/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ajusta o tamanho da string retornada para o tamanho que de-บฑฑ
ฑฑบ          ณ ve ser enviado no arquivo                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAPLS                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ASibFmtData(cData)
Local cValor :=  ""

cValor := SubStr(cData,1,4) + "-" + SubStr(cData,5,2) + "-" + SubStr(cData,7,2)

Return cValor

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณASIBHash  บAutor  ณMicrosiga           บ Data ณ  06/10/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao criada para calculo do hash do arquivo SBX           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAPLS                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ASIBHash(cHashFile,lCriaLog)
Local cRetHash    := "" // Hash calculado do arquivo SBX
Local cBuffer	  := "" // Buffer lido
Local cHashBuffer := "" // Buffer do hash calculado 
Local cFnHash     := "MD5File" // Definicao da fun็ใo MD5File
Local nBytesRead  := 0 // Quantidade de bytes lidos no arquivo
Local nTamArq	  := 0 // Tamanho do arquivo em bytes
Local nFileHash	  := 0 // Arquivo de hash
Local aPatch      := {} // Conteudo do diretorio

DEFAULT cHashFile	:= "sibhashfile.txt"

IncProc("Calculando hash do arquivo SBX a ser enviado")      

aPatch := Directory(cHashFile,"F")

If Len(aPatch) > 0
	nTamArq := aPatch[1,2]/1048576

	If lCriaLog
		PlsLogFil("Atributos: " + aPatch[1,5] + " - Tamanho: " + AllTrim(Str(aPatch[1,2])),cArqlog)
	EndIf

	If nTamArq > 0.9
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Utilizado a macro-execucao por solicitacao da tecnologia, para evitar    ณ  
		//ณ erro na funcao MD5File decorrente a utilizacao de binarios mais antigos  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cRetHash := &(cFnHash+"('"+cHashFile+"')")

		If lCriaLog
			PlsLogFil("MD5File: " + cRetHash,cArqlog)
		EndIf
	Else
		cBuffer   := Space(F_BLOCK)
		nFileHash := FOpen(cHashFile, FO_READ)
		nTamArq   := aPatch[1,2]//Tamnho em bytes

		Do While nTamArq > 0
			nBytesRead := FRead(nFileHash, @cBuffer, F_BLOCK)
			nTamArq    -= nBytesRead
			cHashBuffer	+= cBuffer
		EndDo

		FClose(nFileHash)
		FErase(cHashFile)
		cRetHash := MD5(cHashBuffer,2)

		If lCriaLog
			PlsLogFil("MD5: " + cRetHash,cArqlog)
		EndIf
	EndIf
Else
	MsgInfo("O arquivo " + cHashFile + " nใo foi encontrado ou nใo estแ acessํvel." + CRLF + "Hash do arquivo nใo pode ser calculado!")
EndIf

Return cRetHash

