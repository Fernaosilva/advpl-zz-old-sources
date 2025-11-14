#INCLUDE "AP5MAIL.CH" 
#INCLUDE "Protheus.ch"
#INCLUDE "TBICONN.CH"
#INCLUDE  "SSIMJOB.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SSIMJOB   ºAutor  ³Claudio L. Chabes   º Data ³  03/04/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³JOB.											              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/          
User Function CallRobo()

If MsgYesNo("Executa JOB do Robo de compilaçao ?")
	While .T.
		Processa({||U_SSIMJOB()},"ROBOPATCH")
		Sleep(18000)
	EndDo
EndIF

Return

User Function SSIMJOB(_lJob)

DEFAULT _lJob := .T.

//U_OurConOut("Montando Ambiente empresa 00 filial 01...")
//PREPARE ENVIRONMENT EMPRESA "00" FILIAL "01" MODULO "TMK" TABLES "ADE","ADF","SB1","SA1","SU5","SUH","SU9","SUQ","SU7","SU0","SX2","SX3"
OPENSM0()
RpcSetType(2)
RpcSetEnv('00', '01', "SIGA3009"+SPACE(17), "3009"+SPACE(16) , "TMK")
//RpcSetEnv('00', '01', "SIGA3009", "3009" )

//u_FechaPenCli()
u_EnviaPatch()
u_EnviaFonte()
u_CompEmerg()
u_CompD1()
u_EnviaPosAt()

U_OurConOut("Desmontando ambiente...")
RpcClearEnv()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FechaPenCliºAutor  ³Claudio L. Chabes   º Data ³  03/04/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Fecha Pendênca do CLiente.					               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FechaPenCli()
Local _nDias 	  := GETMV("PS_PENDCLI",,15) // Determina a quantidade de dias que o cliente tem para responder suas pendências
Local _cAlias     := ""
Local _cQuery 	  := ""
Local _aParamBox  := {}
Local _aRetPB 	  := {}
Local _lContinua  := .T.

Private cCadastro := "SSIM"

If !IsBlind()
	aAdd(_aParamBox,{1,STR0001,Space(10),"","NaoVazio()","ZL0006","",0,.F.}) //"Departamento?"
	aAdd(_aParamBox,{1,STR0002,Space(2),"","","SU0","",0,.F.}) //"Grupo de?"
	aAdd(_aParamBox,{1,STR0003,"ZZ","","","SU0","",0,.F.}) //"Grupo até?"
	aAdd(_aParamBox,{1,STR0004,dDataBase-_nDias,"","","","",0,.F.}) //"Data de corte"

	_lContinua := ParamBox(_aParamBox,STR0025,@_aRetPB) //"Finalizar chamdos sem FeedBack"
EndIf

If _lContinua

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Select para pegar todos os chamados que estão com pendencia de respostas do cliente. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_cAlias := GetNextAlias()
	_cQuery := "SELECT ADF_CODIGO FROM "
	_cQuery += "   (SELECT ADF_CODIGO, MAX(ADF_DATA) MAXDATA FROM "+RetSqlName('ADF')+" WHERE "
	_cQuery += "   ADF_FILIAL = '"+xFilial("ADF")+"' AND "
	_cQuery += "   ADF_CODIGO IN "
	_cQuery += "      (SELECT ADE_CODIGO FROM "+RetSqlName('ADE')+" ADE, "+RetSqlName('SU0')+" SU0 WHERE "
	_cQuery += "      ADE.ADE_FILIAL = '"+xFilial("ADE")+"' AND  "
	_cQuery += "      SU0.U0_FILIAL = '"+xFilial("SU0")+"' AND "
	_cQuery += "      ADE.ADE_STATUS = '2' AND "
	_cQuery += "      ADE.ADE__ENTPE = '20' AND "
	_cQuery += "      ADE.ADE_GRUPO BETWEEN '"+If(!IsBlind(),_aRetPB[2]," ")+"' AND '"+If(!IsBlind(),_aRetPB[3],"ZZ")+"' AND "
	_cQuery += "      ADE.D_E_L_E_T_ <> '*'  AND "
	_cQuery += "      SU0.D_E_L_E_T_ <> '*'  AND "
	_cQuery += "      ADE.ADE_GRUPO = SU0.U0_CODIGO "
	If(!IsBlind(),_cQuery += "AND SU0.U0__DPTO LIKE '"+AllTrim(_aRetPB[1])+"%' ",)
	_cQuery += "      ORDER BY ADE_FILIAL, ADE_CODIGO) "
	_cQuery += "   AND D_E_L_E_T_ <> '*' GROUP BY ADF_CODIGO  ORDER BY ADF_CODIGO) TRB WHERE "
	_cQuery += "MAXDATA <= '"+If(!IsBlind(),DtoS(_aRetPB[4]),DtoS(dDataBase-_nDias))+"'"
	
	_cQuery := ChangeQuery(_cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,_cQuery),_cAlias, .F., .T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso exista algum chamado, chama rotina automática SIMROTAUTO passando a tabela temporária e o parametro 1 - Fecha Pendênca do Cliente. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (_cAlias)->(!EOF())
		SIMROTAUTO(_cAlias,1)
	Else
		If !IsBlind()
			Aviso(STR0020,"Não existe nenhum chamado para encerrar com as configurações selecionadas" ,{"Ok"},1,"Nenhum chamado encontrado") //"TeleAtendimento SSIM"###"Não foi possível restaurar esta ocorrência, pois uma nova ocorrência já foi incluida"###"Restauração de Ocorrência"
		EndIf 
	EndIf
	
	(_cAlias)->( dbCloseArea() )
EndIf

Return     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³EnviaPatch ºAutor  ³Claudio L. Chabes   º Data ³  03/04/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Envio de patch.								               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function EnviaPatch()
Local _cAlias := ""
Local _cQuery := ""
Local _aSUQEnvPat  := StrTokArr(GetMv("PS_SUQENVP"),";")
Local _nI	  := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Select para pegar todos os chamados possuem pendencia de envio de patch. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_cAlias := GetNextAlias()
_cQuery := "SELECT ADF_FILIAL,ADF_CODIGO,ADF_CODSUQ,ADF_ITEM FROM "+RetSqlName('ADF')+ " WHERE "
_cQuery += "ADF_FILIAL = '" + xFilial('ADF')+ "' AND ("
For _nI := 1 to Len(_aSUQEnvPat)
	_cQuery += "ADF_CODSUQ = '"+_aSUQEnvPat[_nI]+"'"+If(_nI != Len(_aSUQEnvPat)," OR ",") AND ")
Next _nI
_cQuery += "ADF__HRFIM = '' AND "
_cQuery += "D_E_L_E_T_ = ' '"

_cQuery := ChangeQuery(_cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,_cQuery),_cAlias, .F., .T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso exista algum chamado, chama rotina automática SIMROTAUTO passando a tabela temporária e o parametro 2 - Envio de patch. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (_cAlias)->(!EOF())	
	SIMROTAUTO(_cAlias,2)
EndIf
(_cAlias)->( dbCloseArea() )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³EnviaFonte ºAutor  ³Claudio L. Chabes   º Data ³  03/04/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Envio de fontes de relatório.					               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function EnviaFonte()
Local _cAlias := ""
Local _cQuery := ""
Local _aSUQEnvFon  := StrTokArr(GetMv("PS_SUQENVF"),";")
Local _nI	  := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Select para pegar todos os chamados possuem pendencia de envio de fontes. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_cAlias := GetNextAlias()
_cQuery := "SELECT ADF_FILIAL,ADF_CODIGO, ADF_ITEM FROM "+RetSqlName('ADF')+ " WHERE "
_cQuery += "ADF_FILIAL = '" + xFilial('ADF')+ "' AND ("
For _nI := 1 to Len(_aSUQEnvFon)
	_cQuery += "ADF_CODSUQ = '"+_aSUQEnvFon[_nI]+"'"+If(_nI != Len(_aSUQEnvFon)," OR ",") AND ")
Next _nI
_cQuery += "ADF__HRFIM = '' AND "
_cQuery += "D_E_L_E_T_ = ' '"

_cQuery := ChangeQuery(_cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,_cQuery),_cAlias, .F., .T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso exista algum chamado, chama rotina automática SIMROTAUTO passando a tabela temporária e o parametro 3 - Envio de Fontes de Relatorio. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (_cAlias)->(!EOF())	
	SIMROTAUTO(_cAlias,3)
EndIf
(_cAlias)->( dbCloseArea() )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CompEmerg  ºAutor  ³Claudio L. Chabes   º Data ³  02/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Compilação de patches emergenciais.			               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function CompEmerg()
Local _cAlias := ""
Local _cQuery := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Select para pegar todos os chamados possuem pendencia de envio de fontes. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_cAlias := GetNextAlias()
_cQuery := "SELECT ZLN_FILIAL,ZLN_VERSAO, ZLN_CODIGO, ZLN_DIRPCT FROM "+RetSqlName('ZLN')+ " WHERE "
_cQuery += "ZLN_FILIAL = '" + xFilial('ZLN')+ "' AND "
_cQuery += "ZLN_STATUS = '1' AND "
_cQuery += "D_E_L_E_T_ = ' ' "
_cQuery += "ORDER BY ZLN_FILIAL,ZLN_VERSAO"

_cQuery := ChangeQuery(_cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,_cQuery),_cAlias, .F., .T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso exista algum chamado, chama rotina automática SIMROTAUTO passando a tabela temporária e o parametro 3 - Envio de Fontes de Relatorio. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (_cAlias)->(!EOF())	
	u_ConAtuSXCh(,,,"atusx-r4","D:\MP8\PatchEmer\RoboPatch\MP811\Include\")
	u_ConAtuSXCh(,,,"atusx-p10r1.3","D:\MP8\PatchEmer\RoboPatch\MP912\Include\")
	SIMROTAUTO(_cAlias,4)
EndIf
(_cAlias)->( dbCloseArea() )

Return          


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CompD1     ºAutor  ³Claudio L. Chabes   º Data ³  02/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Compilação de patches no repositório D-1.		               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function CompD1()
Local _cAlias := ""
Local _cQuery := ""
Local _nI     := 0
Local _cHoraIni    := GetMv("PS_ROBOHIN")
Local _cHoraFim    := GetMv("PS_ROBOHFI")
Local _aVerCompD1  := StrTokArr(GetMv("PS_ROBOD1"),";")

If Time() > _cHoraIni .And. Time() < _cHoraFim
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Select para pegar todos os chamados possuem pendencia de envio de fontes. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_cAlias := GetNextAlias()
	_cQuery := "SELECT ZLN_FILIAL,ZLN_VERSAO, ZLN_CODIGO, ZLN_DIRPCT FROM "+RetSqlName('ZLN')+ " WHERE "
	_cQuery += "ZLN_FILIAL = '" + xFilial('ZLN')+ "' AND "
	_cQuery += "ZLN_STATUS = '8' AND ("
	For _nI := 1 to Len(_aVerCompD1)
		_cQuery += "ZLN_VERSAO = '"+_aVerCompD1[_nI]+"'"+If(_nI != Len(_aVerCompD1)," OR ",") AND ")
	Next _nI
	_cQuery += "D_E_L_E_T_ = ' ' "
	_cQuery += "ORDER BY ZLN_FILIAL,ZLN_VERSAO"
	
	_cQuery := ChangeQuery(_cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,_cQuery),_cAlias, .F., .T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso exista algum chamado, chama rotina automática SIMROTAUTO passando a tabela temporária e o parametro 3 - Envio de Fontes de Relatorio. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (_cAlias)->(!EOF())	
		SIMROTAUTO(_cAlias,5)
	EndIf
	(_cAlias)->( dbCloseArea() )
EndIf

Return                     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³EnviaPosAt ºAutor  ³Aline Correa do Valeº Data ³  11/06/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Envia posicao de atendimento de chamados do cliente		   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function EnviaPosAt()
Local _cAlias := ""
Local _cQuery := ""

//Select para pegar todos os chamados possuem pendencia de envio de posicao de atendimento
_cAlias := GetNextAlias()

_cQuery := "SELECT ADF_FILIAL,ADF_CODIGO,ADF_ITEM,ADF_CODOBS FROM "+RetSqlName('ADF')+ " WHERE "
_cQuery += "ADF_FILIAL = '" + xFilial('ADF')+ "' AND "
_cQuery += "ADF_CODSU9 = '000001' AND "
_cQuery += "ADF_CODSUQ = '000040' AND "
_cQuery += "ADF__HRFIM = '' AND "
_cQuery += "D_E_L_E_T_ = ' '"

_cQuery := ChangeQuery(_cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,_cQuery),_cAlias, .F., .T.)

//Caso exista algum chamado, chama rotina automática SIMROTAUTO passando a tabela temporária e o parametro 2
If (_cAlias)->(!EOF())	
	SIMROTAUTO(_cAlias,6)
EndIf
(_cAlias)->( dbCloseArea() )

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SIMROTAUTO ºAutor  ³Claudio L. Chabes   º Data ³  03/04/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina de atendimento automatico para as pendencias do       º±± 
±±º		     ³sistema.											           º±±
±±º		     ³													           º±±
±±º		     ³_nTipo == 1 - Fecha Pendênca do Cliente			           º±±
±±º		     ³_nTipo == 2 - Envio de patch						           º±±
±±º		     ³_nTipo == 3 - Envio de Fontes de Relatorio		           º±±                    
±±º		     ³_nTipo == 4 - Compilação de patches emergenciais.	           º±±
±±º		     ³_nTipo == 5 - Compilação de patches no repositório D-1.      º±±
±±º		     ³_nTipo == 6 - Envio de posicao de atendimento de chamado     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SIMROTAUTO(_cAlias,_nTipo)
Local _SrvPat	  := GETMV("MV_SRVPATC")
Local _cGrupo     := GETMV("PS_GRPSIS")
Local _cUser	  := GETMV("PS_USRSIS")
Local _lGravou	  := .F. // Validação da rotina automatica do TMK para alteração de chamados
Local _aCabec 	  := {}  // Array com dados do cabeçalho do chamado que será alterado
Local _aLinha 	  := {}  // Array com a informação da linha a ser alterada.
Local _aItens 	  := {}  // Array que contem todas as linhas que serão alteradas
Local _cLog		  := ""  // Variável utilizada para verificar se houve erros durante o processamento
Local _cAnexo	  := ""  // Caminho + nome do anexo do e-mail
Local _cMaiorLn   := "000" // Guarda o numero da maior linha para definir o numero de novas linhas
Local _cVersao	  := ""	 // Versão da FNC.
Local _aBasId	  := {}	 // Array com as bases de dados/idiomas que serão compilados.
Local _nI		  := 0
Local _cMails     := ""
Local _aAreaAtual := {}
Local _aAreaADF   := {}
Local _aAreaADE   := {}
Local _aAreaZL5   := {}
Local _oRobo	  := Nil //Utilizado pelo robô de compilação.
Local _cAliasTmp  := GetNextAlias()
Local _aParametros:= {}
Local _cQuery     := ""
Local _cSubject   := ""
Local _cBody	  := ""
Local _cDirHTM    := GETMV("PS_DIRHTM")
Local _cFnc   	  := ""
Local _cRevFnc	  := ""
Local _cPlano  	  := ""
Local _cRevPlano  := ""
Local _cObs       := ""
Local _cStsPct    := ""

Do Case
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³_nTipo == 1 - Fecha Pendência do Cliente. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case _nTipo == 1 
		(_cAlias)->(dbGoTop())
		_aAreaAtual := GetArea()
		While (_cAlias)->(!EOF())

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Reinicia variáveis a cada processamento. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			_aCabec := {}
			_aItens := {}
			_aLinha := {}
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posiciona no chamado para pegar o conteudo do Incidente. Este posicionamento é feito	 ³
			//³porque o campo ADE_INCIDE é obrigatorio para o funcionamento da rotina automatica do  ³
			//³TMK, porém seu conteudo não pode ser alterado.										 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("ADE")
			_aAreaADE := ADE->(GetArea())
			ADE->(DbSetOrder(1))
			If ADE->(MsSeek(xFilial("ADE")+(_cAlias)->ADF_CODIGO)) 
				aAdd(_aCabec,{"ADE_CODIGO" ,(_cAlias)->ADF_CODIGO	,Nil})
				aAdd(_aCabec,{"ADE_INCIDE" ,MSMM(ADE->ADE_CODINC,,,,3),Nil})
				If Empty(_aCabec[2][2])
					_aCabec[2][2] := ADE->ADE_PLVCHV
				EndIf
				If Empty(ADE->ADE_EMAIL)
					aAdd(_aCabec,{"ADE_EMAIL" ,"protheus.patch@totvs.com.br",Nil})
				EndIf
			EndIf
			RestArea(_aAreaADE)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Inicializa o array aItens com todos as linhas do chamado. Sem esta inicialização, a ³
			//³rotina automatica do TMK não inclui uma nova linha. 								   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("ADF")
			_aAreaADF := ADF->(GetArea())
			ADF->(DbSetOrder(1))
			If ADF->(DbSeek(xFilial("ADF")+(_cAlias)->ADF_CODIGO))
				While ADF->(!EOF()) .AND. ADF->ADF_CODIGO == (_cAlias)->ADF_CODIGO
					aAdd(_aLinha,{"LINPOS","ADF_ITEM",ADF->ADF_ITEM})
					aAdd(_aLinha,{"AUTDELETA","N",Nil})					
					aAdd(_aLinha,{"ADF_REC_WT"	, ADF->(RecNo())		,Nil})		
					aAdd(_aLinha,{"ADF_ALIAS_WT"	,"ADF"		,Nil})				
					
					aadd(_aItens,_aLinha)
					_aLinha := {}
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Guarda o valor da maior linha para definir o valor da linha nova, caso seja incluida. ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					_cMaiorLn := ADF->ADF_ITEM
					ADF->(DbSkip())
				EndDo
			EndIf
			RestArea(_aAreaADF)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Adciona uma linha de encerramento ao chamado. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aadd(_aLinha,{"ADF_ITEM"		,StrZero((Val(_cMaiorLn)+1),3), NIL})
			aadd(_aLinha,{"ADF_CODSU9"	,"000007"	,Nil})
			aadd(_aLinha,{"ADF_CODSUQ"	,"003000"	,Nil})
			aadd(_aLinha,{"ADF_CODSU7"	,If(IsBlind(),_cUser,TKOPERADOR())	    ,Nil})
			aadd(_aLinha,{"ADF_CODSU0"	,If(IsBlind(),_cGrupo,POSICIONE('SU7', 1, xFilial('SU7')+ TKOPERADOR(),'U7_POSTO'))	,Nil})
			aadd(_aLinha,{"ADF_OBS"		,STR0007+DtoC(Date())+STR0008,Nil})//"Chamado encerrado em "  //" devido falta de retorno do cliente"
			aadd(_aLinha,{"ADF_DATA"   	,Date()	,Nil})
			aadd(_aLinha,{"ADF_HORA"   	,Time()		,Nil})
			aadd(_aLinha,{"ADF__DTFIM"  	,Date() 	,Nil})
			aadd(_aLinha,{"ADF__HRFIM"  	,Time()		,Nil})
			aAdd(_aLinha,{"ADF_REC_WT"	, 0		,Nil})		
			aAdd(_aLinha,{"ADF_ALIAS_WT"	,"ADF"		,Nil})				
			
			aadd(_aItens,_aLinha)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Executa rotina automática para alterar o chamado. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			U_OurConOut(STR0009+(_cAlias)->ADF_CODIGO+": "+Time()) //"Inicio da Alteracao do chamado "
			_lGravou := MSExecAuto({|x,y,z| TMKA503A(x,y,z)},_aCabec, _aItens, 4)
			If _lGravou
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se não ouve problema na alteração do chamado, roda rotina SIMAltSts para alterar o 	   ³
				//³status e a entidade da pendencia do chamado para os conteudos cadastrados na tabela SUR.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				u_SIMAltSts((_cAlias)->ADF_CODIGO)
				U_OurConOut(STR0005 +(_cAlias)->ADF_CODIGO+ STR0010) //"Chamado " //" alterado com sucesso!"
			Else
				U_OurConOut(STR0011+(_cAlias)->ADF_CODIGO+" !")  //"Erro na alteracao do chamado"
			EndIf
			U_OurConOut(STR0012+(_cAlias)->ADF_CODIGO+": "+Time())  //"Fim da Alteracao do chamado"
			U_OurConOut(Repl("-",80))

			(_cAlias)->(dbSkip())
		EndDo
		RestArea(_aAreaAtual)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³_nTipo == 2 - Envio de patch. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case _nTipo == 2 
		(_cAlias)->(dbGoTop())
		While (_cAlias)->(!EOF())
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Reinicia variáveis a cada processamento. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			_aCabec := {}
			_aItens := {}
			_aLinha := {}
			_cLog 	:= ""
			_cFnc   := ""
			_cMails := ""                                                                   
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Define o caminho + nome do anexo atravéz da rotina FNC2ZIP(). ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			_cAnexo := u_FNC2ZIP((_cAlias)->ADF_CODIGO,@_cFnc,,,,@_cLog)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se não ocorreu problema na geração do pacote, envia-o por e-mail para todas as contas ³
			//³registradas no campo ADE_EMAIL. 														 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Empty(_cLog) .And. File(_cAnexo,1)
				_cMails     := Posicione("ADE",1,xFilial("ADE")+(_cAlias)->ADF_CODIGO,"ADE_EMAIL")
				If !Empty(_cMails)
					_cMails     += ";protheus.patch@totvs.com.br"
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Extrai o conteudo do arquivo HTM. ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If (_cAlias)->ADF_CODSUQ == "120000"
						_cSubject := "Envio de Patch emergencial referente ao chamado "+(_cAlias)->ADF_CODIGO 
						_cBody	  := u_ExtractHTM(_cDirHTM+"saida.htm")
					ElseIf (_cAlias)->ADF_CODSUQ == "140000"
						_cSubject := "Envio de Patch homologado pela qualidade referente ao chamado "+(_cAlias)->ADF_CODIGO 
						_cBody	:= u_ExtractHTM(_cDirHTM+"saidahomologado.htm")
					Else
						DbSelectArea("ZLN")
						ZLN->(DbSetOrder(4))
						If ZLN->(DbSeek(xFilial("ZLN")+"QI2"+xFilial("QI2")+_cFnc))
							_cStsPct := ZLN->ZLN_STATUS
						EndIf
						If _cStsPct == "3"
							_cSubject := "Envio do patch emergencial solicitado no chamado "+(_cAlias)->ADF_CODIGO 
							_cBody	  := u_ExtractHTM(_cDirHTM+"saida.htm")
						Else
							_cSubject := "Envio do patch homologado solicitado no chamado "+(_cAlias)->ADF_CODIGO 
							_cBody	:= u_ExtractHTM(_cDirHTM+"saidahomologado.htm")
						EndIf				
					EndIf
					_cBody := 	STRTRAN(_cBody,"__FNC",_cFnc)				
					_cBody := 	STRTRAN(_cBody,"__VERSAO",ADE->ADE__VERSA)
					u_SIMMail(_cSubject,_cBody,_cMails,_cAnexo,,@_cLog)
				EndIf
			ElseIf !File(_cAnexo,1)
				_cLog += STR0013 + CRLF //"Falha na geração do pacote"
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Apaga o anexo após o envio. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FErase(_cAnexo)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se não houve problema, registra o envio no chamado. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Empty(_cLog) .Or. "Erro 001" $ _cLog
				_aAreaAtual := GetArea()

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Inicializa o array aItens com todos as linhas do chamado. Sem esta inicialização, a ³
				//³rotina automatica do TMK não inclui uma nova linha. 								   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea("ADF")
				_aAreaADF := ADF->(GetArea())
				ADF->(DbSetOrder(1))
				If ADF->(DbSeek(xFilial("ADF")+(_cAlias)->ADF_CODIGO))
					While ADF->(!EOF()) .AND. ADF->ADF_CODIGO == (_cAlias)->ADF_CODIGO
						aAdd(_aLinha,{"LINPOS","ADF_ITEM",ADF->ADF_ITEM})
						aAdd(_aLinha,{"AUTDELETA","N",Nil})
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Se a linha for a linha que originou o envio, registra o envio. ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If ADF->ADF_ITEM == (_cAlias)->ADF_ITEM
							aadd(_aLinha,{"ADF__DTFIM"  	,Date() 	,Nil})
							aadd(_aLinha,{"ADF__HRFIM"  	,Time()		,Nil})
							If "Erro 001" $ _cLog
								aadd(_aLinha,{"ADF_OBS"			,"Chamdo não possui pacote valido para envio.",Nil})  //"Patch Enviado"
							Else
								aadd(_aLinha,{"ADF_OBS"			,If(Empty(_cMails),"Nenhum e-mail cadastrado para envio",STR0014),Nil})  //"Patch Enviado"
							EndIf
						EndIf
						aAdd(_aLinha,{"ADF_REC_WT"	, ADF->(RecNo())		,Nil})		
						aAdd(_aLinha,{"ADF_ALIAS_WT"	,"ADF"		,Nil})				
						aadd(_aItens,_aLinha)
						_aLinha := {}
			
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Guarda o valor da maior linha para definir o valor da linha nova, caso seja incluida. ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						_cMaiorLn := ADF->ADF_ITEM 
						ADF->(DbSkip())
					EndDo
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Posiciona no chamado para pegar o conteudo do Incidente. Este posicionamento é feito	 ³
				//³porque o campo ADE_INCIDE é obrigatorio para o funcionamento da rotina automatica do  ³
				//³TMK, porém seu conteudo não pode ser alterado.										 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea("ADE")
				_aAreaADE := ADE->(GetArea())
				ADE->(DbSetOrder(1))
				If ADE->(MsSeek(xFilial("ADE")+(_cAlias)->ADF_CODIGO)) 
					aAdd(_aCabec,{"ADE_CODIGO" ,(_cAlias)->ADF_CODIGO	,Nil})
					aAdd(_aCabec,{"ADE_INCIDE" ,MSMM(ADE->ADE_CODINC,,,,3),Nil})
					If Empty(_aCabec[2][2])
						_aCabec[2][2] := ADE->ADE_PLVCHV
					EndIf
					If Empty(_cMails)
						aAdd(_aCabec,{"ADE_EMAIL" ,"protheus.patch@totvs.com.br",Nil})
					EndIf
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se a pendência for do sistema, inclui uma linha de solução para o chamado. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ADE->ADE__ENTPE == "40"
					DbSelectArea("QI9")
					QI9->(DbSetOrder(2))
					_cFnc := Alltrim(_cFnc)
					If QI9->(DbSeek(xFilial("QI9")+_cFnc))
						While QI9->(!EOF()) .And. AllTrim(QI9->QI9_FNC) == _cFnc
                            _cFnc   	  := QI9->QI9_FNC
							_cRevFnc	  := QI9->QI9_REVFNC
							_cPlano   	  := QI9->QI9_CODIGO
							_cRevPlano	  := QI9->QI9_REV
							QI9->(DbSkip())
						EndDo
						DbSelectArea("QI2")
						_cObs := Posicione("QI2",2,xFilial("QI2")+_cFnc+_cRevFnc,"QI2_COMEN")
						_cObs := MSMM(_cObs,,,,3)
						
						If Empty(_cObs)
							DbSelectArea("QI3")
							_cObs := Posicione("QI3",2,xFilial("QI3")+_cFnc+_cRevFnc,"QI3_RESATI")
							_cObs := MSMM(_cObs,,,,3)                              
						EndIf
					EndIf
					
					aadd(_aLinha,{"ADF_ITEM"	,StrZero((Val(_cMaiorLn)+1),3), NIL})
					aadd(_aLinha,{"ADF_CODSU9"	,"000007"	,Nil})
					aadd(_aLinha,{"ADF_CODSUQ"	,"000019"	,Nil})
					aadd(_aLinha,{"ADF_CODSU7"	,_cUser		,Nil})
					aadd(_aLinha,{"ADF_CODSU0"	,_cGrupo	  	,Nil})
					If !Empty(_cObs)
						aadd(_aLinha,{"ADF_OBS"		,_cObs,Nil})  //"Patch Enviado"
					Else
						aadd(_aLinha,{"ADF_OBS"		,If(Empty(_cMails),"Nenhum e-mail cadastrado para envio",STR0014),Nil})  //"Patch Enviado"
					EndIf
					aadd(_aLinha,{"ADF_DATA"   	,Date()	,Nil})
					aadd(_aLinha,{"ADF_HORA"   	,Time()	,Nil})
					aadd(_aLinha,{"ADF__DTFIM"  ,Date()	,Nil})
					aadd(_aLinha,{"ADF__HRFIM"  ,Time()	,Nil})
					aAdd(_aLinha,{"ADF_REC_WT"	, 0		,Nil})		
					aAdd(_aLinha,{"ADF_ALIAS_WT"	,"ADF"		,Nil})				
					
					aadd(_aItens,_aLinha)
				EndIf
				ADE->(RestArea(_aAreaADE))
				ADF->(RestArea(_aAreaADF))
				RestArea(_aAreaAtual)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Executa rotina automática para alterar o chamado. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				U_OurConOut(STR0009+(_cAlias)->ADF_CODIGO+": "+Time()) //"Inicio da Alteracao do chamado "
				_lGravou := MSExecAuto({|x,y,z| TMKA503A(x,y,z)},_aCabec, _aItens, 4)
				If _lGravou
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Se não ouve problema na alteração do chamado e uma nova linha foi incluida, roda rotina ³
					//³SIMAltSts para alterar o status e a entidade da pendencia do chamado para os conteudos  ³
					//³cadastrados na tabela SUR.															   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If ADE->ADE__ENTPE == "40"
						u_SIMAltSts((_cAlias)->ADF_CODIGO)
					EndIf
					U_OurConOut(STR0005 +(_cAlias)->ADF_CODIGO+ STR0010)  //"Chamado " //" alterado com sucesso!"
				Else
					U_OurConOut(STR0011+(_cAlias)->ADF_CODIGO+" !")  //"Erro na alteracao do chamado"
				EndIf
				U_OurConOut(STR0012+(_cAlias)->ADF_CODIGO+": "+Time())  //"Fim da Alteracao do chamado"
				U_OurConOut(Repl("-",80))
			Else
				U_OurConOut(_cLog)
			EndIf
			
			(_cAlias)->(dbSkip())
		EndDo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³_nTipo == 3 - Envio de Fontes de Relatorio.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case _nTipo == 3 
		(_cAlias)->(dbGoTop())
		While (_cAlias)->(!EOF())
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Reinicia variáveis a cada processamento. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			_aCabec := {}
			_aItens := {}
			_aLinha := {}
			_cLog 	:= ""                                                                   
			_cMails := ""  
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Define o caminho + nome do anexo atravéz da rotina FREL2ZIP().³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			_cAnexo := u_FREL2ZIP((_cAlias)->ADF_CODIGO,(_cAlias)->ADF_ITEM,@_cLog)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se não ocorreu problema na geração do pacote, envia-o por e-mail para todas as contas ³
			//³registradas no campo ADE_EMAIL. 														 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Empty(_cLog) .And. File(_cAnexo,1)
				_cMails   := Posicione("ADE",1,xFilial("ADE")+(_cAlias)->ADF_CODIGO,"ADE_EMAIL")
				If !Empty(_cMails)
					_cMails     += ";protheus.patch@totvs.com.br"
					_cSubject := "Envio de Fontes de Relatório solicitado no chamado "+(_cAlias)->ADF_CODIGO 
					_cBody	  := u_ExtractHTM(_cDirHTM+"saidafontes.htm")
					_cBody 	  := 	STRTRAN(_cBody,"__CHAMADO",(_cAlias)->ADF_CODIGO)
					u_SIMMail(_cSubject,_cBody,_cMails,_cAnexo,,@_cLog)
				EndIf
			ElseIf !File(_cAnexo,1)
				_cLog += STR0013 + CRLF //"Falha na geração do pacote"
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Apaga o anexo após o envio. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FErase(_cAnexo)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se não houve problema, registra o envio no chamado. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Empty(_cLog) .Or. "Rotina não pode ser enviada." $ _cLog
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Inicializa o array aItens com todos as linhas do chamado. Sem esta inicialização, a ³
				//³rotina automatica do TMK não inclui uma nova linha. 								   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				_aAreaAtual := GetArea()
				DbSelectArea("ADF")
				_aAreaADF := ADF->(GetArea())
				ADF->(DbSetOrder(1))
				If ADF->(DbSeek(xFilial("ADF")+(_cAlias)->ADF_CODIGO))
					While ADF->(!EOF()) .AND. ADF->ADF_CODIGO == (_cAlias)->ADF_CODIGO
						aAdd(_aLinha,{"LINPOS","ADF_ITEM",ADF->ADF_ITEM})
						aAdd(_aLinha,{"AUTDELETA","N",Nil})

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Se a linha for a linha que originou o envio, registra o envio. ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If ADF->ADF_ITEM == (_cAlias)->ADF_ITEM
							aadd(_aLinha,{"ADF__DTFIM"  	,Date() 	,Nil})
							aadd(_aLinha,{"ADF__HRFIM"  	,Time()		,Nil})
						EndIf
						aAdd(_aLinha,{"ADF_REC_WT"	, ADF->(RecNo())		,Nil})		
						aAdd(_aLinha,{"ADF_ALIAS_WT"	,"ADF"		,Nil})									
						aadd(_aItens,_aLinha)
						_aLinha := {}

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Guarda o valor da maior linha para definir o valor da linha nova, caso seja incluida. ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						_cMaiorLn := ADF->ADF_ITEM 
						ADF->(DbSkip())
					EndDo
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Posiciona no chamado para pegar o conteudo do Incidente. Este posicionamento é feito	 ³
				//³porque o campo ADE_INCIDE é obrigatorio para o funcionamento da rotina automatica do  ³
				//³TMK, porém seu conteudo não pode ser alterado.										 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea("ADE")
				_aAreaADE := ADE->(GetArea())
				ADE->(DbSetOrder(1))
				If ADE->(MsSeek(xFilial("ADE")+(_cAlias)->ADF_CODIGO)) 
					aAdd(_aCabec,{"ADE_CODIGO" ,(_cAlias)->ADF_CODIGO	,Nil})
					aAdd(_aCabec,{"ADE_INCIDE" ,MSMM(ADE->ADE_CODINC,,,,3),Nil})
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se a pendência for do sistema, inclui uma linha de solução para o chamado. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ADE->ADE__ENTPE == "40"
					aadd(_aLinha,{"ADF_ITEM"		,StrZero((Val(_cMaiorLn)+1),3), NIL})
					aadd(_aLinha,{"ADF_CODSU9"	,"000007"	,Nil})
					aadd(_aLinha,{"ADF_CODSUQ"	,"000019"	,Nil})
					aadd(_aLinha,{"ADF_CODSU7"	,_cUser		,Nil})
					aadd(_aLinha,{"ADF_CODSU0"	,_cGrupo	  	,Nil})
					If "Rotina não pode ser enviada." $ _cLog
						aadd(_aLinha,{"ADF_OBS"		,_cLog ,Nil}) //"Fonte Enviado"
					Else
						aadd(_aLinha,{"ADF_OBS"		,If(Empty(_cMails),"Nenhum e-mail cadastrado para envio",STR0015),Nil}) //"Fonte Enviado"
					EndIf

					aadd(_aLinha,{"ADF_DATA"   	,Date()	,Nil})
					aadd(_aLinha,{"ADF_HORA"   	,Time()		,Nil})
					aadd(_aLinha,{"ADF__DTFIM"  	,Date() 	,Nil})
					aadd(_aLinha,{"ADF__HRFIM"  	,Time()		,Nil})
					aAdd(_aLinha,{"ADF_REC_WT"	, 0		,Nil})		
					aAdd(_aLinha,{"ADF_ALIAS_WT"	,"ADF"		,Nil})						
					aadd(_aItens,_aLinha)
				EndIf
				ADE->(RestArea(_aAreaADE))
				ADF->(RestArea(_aAreaADF))
				RestArea(_aAreaAtual)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Executa rotina automática para alterar o chamado. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				U_OurConOut(STR0009+(_cAlias)->ADF_CODIGO+": "+Time())  //"Inicio da Alteracao do chamado "
				_lGravou := MSExecAuto({|x,y,z| TMKA503A(x,y,z)},_aCabec, _aItens, 4)
				If _lGravou

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Se não ouve problema na alteração do chamado e uma nova linha foi incluida, roda rotina ³
					//³SIMAltSts para alterar o status e a entidade da pendencia do chamado para os conteudos  ³					
					//³cadastrados na tabela SUR.															   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If ADE->ADE__ENTPE == "40"
						u_SIMAltSts((_cAlias)->ADF_CODIGO)
					EndIf
					U_OurConOut(STR0005 +(_cAlias)->ADF_CODIGO+ STR0010)  //"Chamado "  //" alterado com sucesso!"
				Else
					U_OurConOut(STR0011+(_cAlias)->ADF_CODIGO+" !") //"Erro na alteracao do chamado"
				EndIf
				U_OurConOut(STR0012+(_cAlias)->ADF_CODIGO+": "+Time()) //"Fim da Alteracao do chamado"
				U_OurConOut(Repl("-",80))
			Else
				U_OurConOut(_cLog)
			EndIf
			
			(_cAlias)->(dbSkip())
		EndDo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³_nTipo == 4 - Compilação de patches emergenciais.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case _nTipo == 4
		oRobo := SIMROBO():New()
		(_cAlias)->(dbGoTop())
 		While (_cAlias)->(!EOF())
 			_cLog := ""
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Sempre que mudar a versão, carrega as bases de dados/idiomas cadastrados nas configurações do robô(ZL5).  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 			If _cVersao <> (_cAlias)->ZLN_VERSAO
 				_cVersao := (_cAlias)->ZLN_VERSAO
 				_aBasId  := {}
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Carrega todas as Bases/Idiomas cadastradas na tabela de configuração do robo(ZL5). ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 				DbSelectArea("ZL5")
 			    _aAreaZL5 := ZL5->(GetArea())
 			    ZL5->(DbSetOrder(1))
 			    If ZL5->(DbSeek(xFilial("ZL5")+(_cAlias)->ZLN_VERSAO))
 			    	While ZL5->(!Eof()) .And. ZL5->ZL5_VERSAO == (_cAlias)->ZLN_VERSAO
						aAdd(_aBasId,ZL5->ZL5_BASE+ZL5->ZL5_IDIOMA)
						ZL5->(DbSkip())
 			    	EndDo

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se não encontrar nenhuma configuração desta versão no robô, grava no log e registra erro de compilação. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			  	Else
 			  		_cLog := STR0016+AllTrim((_cAlias)->ZLN_VERSAO)+STR0017 + CRLF  //"Não existe configuração para a versão "  //" no cadastro do robô (ZL5)."
 			    EndIf
 			EndIf
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posiciona no item a ser compilado. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 			DbSelectArea("ZLN")
		 	ZLN->(DbSetOrder(3))
		 	If ZLN->(DbSeek(xFilial("ZLN")+(_cAlias)->ZLN_VERSAO+(_cAlias)->ZLN_CODIGO))

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Chama o método GerPEmerg da classe SIMROBO para compilar e gerar o patch emergencial em³
				//³todas as bases/idiomas carregados no array _aBasId.									  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 				If Empty(_cLog) .And. oRobo:GerPEmerg((_cAlias)->ZLN_VERSAO,AllTrim((_cAlias)->ZLN_CODIGO),u_RBar(AllTrim(_SrvPat+(_cAlias)->ZLN_DIRPCT)),_aBasId,@_cLog)
 			 		BEGIN TRANSACTION
 			 		RecLock("ZLN",.F.)
 			 		ZLN->ZLN_DTCOMP := dDatabase
 			 		ZLN->ZLN_HORACO := Time()
 			 		ZLN->ZLN_STATUS := "3"                                                        
 			 		MSMM(,Len(_cLog),,_cLog,1,,,"ZLN","ZLN_OBS")
			 		ZLN->(MsUnlock())
 			 		END TRANSACTION
	 			Else
 					If !Empty(_cLog)
 			 			BEGIN TRANSACTION
 				 		RecLock("ZLN",.F.)
	 			 		ZLN->ZLN_STATUS := "0" 				 		
 				 		MSMM(,Len(_cLog),,_cLog,1,,,"ZLN","ZLN_OBS")
 				 		END TRANSACTION
	 				Else
 				 		BEGIN TRANSACTION
					 	RecLock("ZLN",.F.)
 				 		ZLN->ZLN_STATUS := "0"
 				 		MSMM(,19,,STR0018,1,,,"ZLN","ZLN_OBS")  //"Erro de compilação."
 					 	END TRANSACTION
 			 		EndIf
	 			EndIf
	 		EndIf
 			(_cAlias)->(dbSkip())
    	EndDo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³_nTipo == 5 - Compilação de patches no repositório D-1.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case _nTipo == 5
		oRobo := SIMROBO():New()
		(_cAlias)->(dbGoTop())
 		While (_cAlias)->(!EOF())
 			_cLog := ""
 			If _cVersao <> (_cAlias)->ZLN_VERSAO
 				_cVersao := (_cAlias)->ZLN_VERSAO
 				_aBasId  := {}
 				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Carrega todas as Bases/Idiomas cadastradas na tabela de configuração do robo(ZL5). ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 				DbSelectArea("ZL5")
 			    _aAreaZL5 := ZL5->(GetArea())
 			    ZL5->(DbSetOrder(1))
 			    If ZL5->(DbSeek(xFilial("ZL5")+(_cAlias)->ZLN_VERSAO))
 			    	While ZL5->(!Eof()) .And. ZL5->ZL5_VERSAO == (_cAlias)->ZLN_VERSAO
						aAdd(_aBasId,ZL5->ZL5_BASE+ZL5->ZL5_IDIOMA)
						ZL5->(DbSkip())
 			    	EndDo
 			  	Else
 			  		_cLog := STR0016+AllTrim((_cAlias)->ZLN_VERSAO)+STR0017 + CRLF  //"Não existe configuração para a versão "  //" no cadastro do robô (ZL5)."
 			    EndIf
 			EndIf
 			DbSelectArea("ZLN")
		 	ZLN->(DbSetOrder(3))
		 	If ZLN->(DbSeek(xFilial("ZLN")+(_cAlias)->ZLN_VERSAO+(_cAlias)->ZLN_CODIGO))
 				If Empty(_cLog) .And. oRobo:CompilaD1((_cAlias)->ZLN_VERSAO,AllTrim((_cAlias)->ZLN_CODIGO),u_RBar(AllTrim(_SrvPat+(_cAlias)->ZLN_DIRPCT)),_aBasId,@_cLog)
 			 		BEGIN TRANSACTION
 			 		RecLock("ZLN",.F.)
 			 		ZLN->ZLN_DTAOFI := dDatabase
 			 		ZLN->ZLN_HOROFI := Time()
 			 		ZLN->ZLN_STATUS := "4"
 			 		MSMM(,Len(_cLog),,_cLog,1,,,"ZLN","ZLN_OBS")
			 		ZLN->(MsUnlock())
 			 		END TRANSACTION
	 			Else
 					If !Empty(_cLog)
 			 			BEGIN TRANSACTION
 				 		RecLock("ZLN",.F.)
	 			 		ZLN->ZLN_STATUS := "9" 				 		
 				 		MSMM(,Len(_cLog),,_cLog,1,,,"ZLN","ZLN_OBS")
 				 		END TRANSACTION
	 				Else
 				 		BEGIN TRANSACTION
					 	RecLock("ZLN",.F.)
 				 		ZLN->ZLN_STATUS := "9"
 				 		MSMM(,19,,STR0018,1,,,"ZLN","ZLN_OBS") //"Erro de compilação."
 					 	END TRANSACTION
 			 		EndIf
	 			EndIf
	 		EndIf
 			(_cAlias)->(dbSkip())
    	EndDo	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³_nTipo == 6 - Envio de posicao de atendimento por email  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case _nTipo == 6
		/* Conteudo do ADF_OBS
		1=POSICAO-AT: CP_CLIENTE: 99999|
		2=CP_EMAIL: email@totvs.com.br|
		3=CP_PERIODO: 15|
		4=CP_STATUS: |
		5=CP_VERSAO: |
		6=CP_AREA: |
		7=CP_FORMATO: S|
		
		1=POSICAO-AT:CP_CLIENTE: 99999|
		2=CP_EMAIL: email@totvs.com.br|
		3=CP_PERIODO: 60|
		4=CP_STATUS: |
		5=CP_VERSAO: |
		6=CP_AREA: N1-MAT|
		7=CP_FORMATO: A|
		8=CP_MATRICULA: TI0000|*/
		(_cAlias)->(dbGoTop())
		While (_cAlias)->(!EOF())

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Reinicia variáveis a cada processamento. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			_aCabec := {}
			_aItens := {}
			_aLinha := {}
			_cLog 	:= ""                                                                   
			_cMails := ""
			_cBody  := ""  

			ADF->(dbSeek(xFilial("ADF")+(_cAlias)->ADF_CODIGO+(_cAlias)->ADF_ITEM))
			_cMemo  := MSMM(ADF->ADF_CODOBS,,,,3)
			_aParametros := Separa( MSMM(ADF->ADF_CODOBS,,,,3),"|" )
			
			If Len(_aParametros) > 6
				If "MATRICULA:" $ _cMemo
					_aParametros[1] := subs(_aparametro[7],10)
					_aParametros[3] := subs(_aparametro[2],10)
					_aParametros[2] := POSICIONE("ADE",1,xFilial("ADE")+(_cAlias)->ADF_CODIGO,"ADE_EMAIL")
					_aParametros[4] := subs(_aparametro[4],9)
					_aParametros[5] := subs(_aparametro[5],9)
					_aParametros[6] := subs(_aparametro[6],7)
					_aParametros[7] := subs(_aparametro[8],10)			
				Else
					_aParametros[1] := subs(_aparametro[1],22)
					_aParametros[2] := subs(_aparametro[2],8)
					_aParametros[3] := subs(_aparametro[3],10)
					_aParametros[4] := subs(_aparametro[4],9)
					_aParametros[5] := subs(_aparametro[5],9)
					_aParametros[6] := subs(_aparametro[6],7)
					_aParametros[7] := subs(_aparametro[7],10)
				EndIf
					
				_cQuery := " SELECT ADE_CODIGO "
				_cQuery += " FROM " +RetSQLName('ADE') + " ADE "
				_cQuery += " WHERE ADE_FILIAL = '" + xFilial('ADE') + "' AND"
				_cQuery += " ADE_DATA > '"+DtoS(Date() - Val(_aParametros[3]))+"' AND "
				_cQuery += " ADE_CHAVE LIKE '" + _aParametro[1] + "%' AND"
				_cQuery += " D_E_L_E_T_ = ' '"			
				
				If!(Empty(_aparametro[4]))
					_cQuery += " AND ADE_STATUS = '"+ _aparametro[4] + "'"
				EndIf
				If!(empty(_aparametro[5]))
					_cQuery += " AND ADE__VERSA = '" + _aparametro[5] + "'"
				Endif
				If!(Empty(_aparametro[6]))
					_cQuery += " AND ADE_GRUPO = '" + _aparametro[6] + "'"
				EndIf
	
				_cQuery := ChangeQuery(_cQuery)
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,_cQuery),_cAliasTmp, .F., .T.)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³MONTA CORPO DO E-MAIL³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea("ADE")
				ADE->(DbSetOrder(1))
				DbSelectArea("ADF")
				ADF->(DbSetOrder(1))
				(_cAliasTmp)->(dbGoTop())
				If _aparametro[7] == "A" // Se tipo analitico envia este e-mail
					_cBody += '<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">'
					_cBody += '<html xmlns="http://www.w3.org/1999/xhtml">'
					_cBody += '	<style type="text/css">'
					_cBody += '		.tituloPag { FONT-SIZE: 20px; COLOR: #666699; FONT-FAMILY: Arial, Helvetica, sans-serif; TEXT-DECORATION: none; font-weight: bold; }'
					_cBody += '		.formulario { FONT-SIZE: 10px; COLOR: #000000; FONT-FAMILY: Verdana, Arial, Helvetica, sans-serif; TEXT-DECORATION: none; font-weight: bold; }'
					_cBody += '		.formulario2{ FONT-SIZE: 11px; COLOR: #333333; FONT-FAMILY: Verdana, Arial, Helvetica, sans-serif; TEXT-DECORATION: none; }'
					_cBody += '		.formularioTit { FONT-SIZE: 13px; COLOR: #000000; FONT-FAMILY: Verdana, Arial, Helvetica, sans-serif; TEXT-DECORATION: none; font-weight: bold; }'
					_cBody += '	</style>'
					_cBody += '	<head>'
					_cBody += '		<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />'
					_cBody += '		<title class="tituloPag">'+ STR0064 + '</title>'    //Posição de Atendimento
					_cBody += '	</head>'
					_cBody += '	<body>'
					While (_cAliasTmp)->(!EOF())
						ADE->(DbSeek(xFilial("ADE")+(_cAliasTmp)->ADE_CODIGO))
						_cBody += '		<table width="95%" border="0" align="center">'
						_cBody += '			<tr>'
						_cBody += '				<td colspan="4" bgcolor="#C5D1CB"><div align="center"><span class="formularioTit">' + STR0006 + Alltrim(ADE->ADE_CODIGO) + '</span></div></td>' //-- "Chamado: "
						_cBody += '			</tr>'
						_cBody += '			<tr>'
						_cBody += '				<td colspan="4">&nbsp;</td>'
						_cBody += '			</tr>'
						_cBody += '			<tr>'
						_cBody += '				<td colspan="4" bgcolor="#C5D1CB"><div align="center"><span class="formulario">' + STR0033 + '</span></div></td>' // DADOS CADASTRAIS
						_cBody += '			</tr>'
						_cBody += '			<tr>'
						_cBody += '				<td width="12%" bgcolor="#ECF0EE" class="formulario">' + STR0034 + '</td>' //Codigo
						_cBody += '				<td width="34%" bgcolor="#F7F9F8" class="formulario2">' + Alltrim(ADE->ADE_CHAVE) + '</td>'
						_cBody += '				<td width="12%" bgcolor="#ECF0EE" class="formulario">' + STR0035 + '</td>' //Razão Social
						_cBody += '				<td width="34%" bgcolor="#F7F9F8" class="formulario2">' + Alltrim(TKENTIDADE(ADE->ADE_ENTIDAD,ADE->ADE_CHAVE,1)) + '</td>'
						_cBody += '			</tr>'
						_cBody += '			<tr>'
						_cBody += '				<td bgcolor="#ECF0EE"><span class="formulario">' + STR0043 + '</span></td>' //-- "Contato:"
						_cBody += '				<td bgcolor="#F7F9F8"><span class="formulario2">' + Alltrim(Posicione("SU5",1,xFilial("SU5")+ADE->ADE_CODCON,"U5_CONTAT")) + '</td>'
						_cBody += '				<td bgcolor="#ECF0EE"><span class="formulario">' + STR0044 + '</span></td>' //-- "Tipo do Problema:"
						_cBody += '				<td bgcolor="#F7F9F8"><span class="formulario2">' + Alltrim(ADE->ADE_SEVCOD) + '</td>'
						_cBody += '			</tr>'
						_cBody += '			<tr>'
						_cBody += '				<td>&nbsp;</td>
						_cBody += '			</tr>'
						_cBody += '			<tr>'
						_cBody += '				<td colspan="4" bgcolor="#C5D1CB"><div align="center"><span class="formulario">' + STR0045 + '</span></div></td>' //-- "DADOS TECNICOS"
						_cBody += '			</tr>'
						_cBody += '			<tr>'
						_cBody += '				<td bgcolor="#ECF0EE" class="formulario">' + STR0046 + '</td>' //-- "Versao:"
						_cBody += '				<td bgcolor="#F7F9F8" class="formulario2">' + Alltrim(ADE->ADE__VERSA) + '</td>'
						_cBody += '			</tr>'
						_cBody += '			<tr>'
						_cBody += '				<td bgcolor="#ECF0EE" class="formulario">' + STR0047 + '</td>' //-- "Banco de Dados:"
						_cBody += '				<td bgcolor="#F7F9F8" class="formulario2">' + Alltrim(ADE->ADE__BASED) + '</td>'
						_cBody += '				<td bgcolor="#ECF0EE" class="formulario">' + STR0048 + '</td>' //-- "Build Topconn.:"
						_cBody += '				<td bgcolor="#F7F9F8" class="formulario2">' + Alltrim(ADE->ADE__BUILT) + '</td>'
						_cBody += '			</tr>'
						_cBody += '			<tr>'
						_cBody += '				<td bgcolor="#ECF0EE" class="formulario">' + STR0049 + '</td>' //-- "Build Sistema:"
						_cBody += '				<td bgcolor="#F7F9F8" class="formulario2">' + Alltrim(ADE->ADE__BUILS) + '</td>'
						_cBody += '				<td bgcolor="#ECF0EE" class="formulario">' + STR0050 + '</td>' //-- "Sist. Op. Topconn.:"
						_cBody += '				<td bgcolor="#F7F9F8" class="formulario2">' + Alltrim(ADE->ADE__SOTOP)+ '</td>'
						_cBody += '			</tr>'
						_cBody += '			<tr>'
						_cBody += '				<td bgcolor="#ECF0EE" class="formulario">' + STR0051 + '</td>' //-- "Modulo:"
						_cBody += '				<td bgcolor="#F7F9F8" class="formulario2">' + Alltrim(ADE->ADE_CODSB1) + '</td>'
						_cBody += '				<td bgcolor="#ECF0EE"><span class="formulario">' + STR0052 + '</span></td>' //-- "Sist. Op. Server:"
						_cBody += '				<td bgcolor="#F7F9F8" class="formulario2">' + Alltrim(ADE->ADE__SOSRV) + '</td>'
						_cBody += '			</tr>'
						_cBody += '			<tr>'
						_cBody += '				<td bgcolor="#ECF0EE" class="formulario">' + STR0053 + '</td>' //-- "Rotina:"
						_cBody += '				<td bgcolor="#F7F9F8" class="formulario2">' + Alltrim(ADE->ADE__ZLCRO) + '</td>'
						_cBody += '				<td bgcolor="#ECF0EE"><span class="formulario">' + STR0054 + '</span></td>' //-- "Sist. Op. Remote:"
						_cBody += '				<td bgcolor="#F7F9F8" class="formulario2">' + Alltrim(ADE->ADE__SOCLI) + '</td>'
						_cBody += '			</tr>'
						_cBody += '			<tr>'
						_cBody += '				<td bgcolor="#ECF0EE" class="formulario">' + STR0055 + '</td>' //-- "Idioma:"
						_cBody += '				<td bgcolor="#F7F9F8" class="formulario2">' + Alltrim(ADE->ADE__IDIOP) + '</td>'
						_cBody += '				<td bgcolor="#ECF0EE"><span class="formulario">' + STR0056 + '</span></td>' //-- "Sist. Op. Banco de Dados:"
						_cBody += '				<td bgcolor="#F7F9F8" class="formulario2">' + Alltrim(ADE->ADE__SODB) + '</td>'
						_cBody += '			</tr>'
						_cBody += '	    </table>'
						_cBody += '		<br>'
						
						//-- Itens do chamado...
						ADF->(DbSeek(xFilial("ADF")+(_cAliasTmp)->ADE_CODIGO))
						
						_cBody += '<table width="95%" border="1" align="center" cellpadding="0" cellspacing="0" bordercolor="#cccccc" class="formulario2">'
						_cBody += '		<tr bgcolor="#336699">'
	        			_cBody += '			<td width="5%"  bgcolor="#C5D1CB" class="formulario">' + STR0057 + '</td>'  //Item
	            		_cBody += '			<td width="10%" bgcolor="#C5D1CB" class="formulario">' + STR0058 + '</td>'  //Area
			            _cBody += '			<td width="15%" bgcolor="#C5D1CB" class="formulario">' + STR0059 + '</td>'  //Tipo de ocorrencia
			            _cBody += '			<td width="45%" bgcolor="#C5D1CB" class="formulario">' + STR0060 + '</td>'  //Descricao
			           	_cBody += ' 		<td width="10%" bgcolor="#C5D1CB" class="formulario">' + STR0062 + '</td>'  //Analista alocado
			            _cBody += '			<td width="10%" bgcolor="#C5D1CB" class="formulario">' + STR0063 + '</td>'  //Data ocorrencia
		        		_cBody += '		</tr>'
		        		
						While ADF->(!EOF()) .And. ADF->ADF_CODIGO == ADE->ADE_CODIGO
							If Posicione("SUQ",1,xFilial("SUQ")+ADF->ADF_CODSUQ,"UQ_VISIVEL") == "1"
								_cBody += '	<tr bgcolor="#336699">'
								_cBody += '		<td width="5%"  bgcolor="#F7F9F8" class="formulario2">' + Alltrim(ADF->ADF_ITEM) + '</td>' 			 //-- "Item"
								_cBody += '		<td width="10%" bgcolor="#F7F9F8" class="formulario2">' + Alltrim(POSICIONE('SU0',1,xFilial('SU0')+ POSICIONE('SU7', 1, xFilial('SU7')+ ADF->ADF_CODSU7,'U7_POSTO'),'U0_NOME')) + '</td>' 		 //-- "Area"
								_cBody += '		<td width="15%" bgcolor="#F7F9F8" class="formulario2">' + Alltrim(SUQ->UQ_DESC) + '</td>' 			 //-- "Ocorr."
								_cBody += '		<td width="45%" bgcolor="#F7F9F8" class="formulario2">' + Alltrim(MSMM(ADF->ADF_CODOBS,,,,3))+ '</td>'//-- "Descricao"
								_cBody += '		<td width="10%" bgcolor="#F7F9F8" class="formulario2">' + Alltrim(ADF->ADF_CODSU7) + '</td>' 			 //-- "Analist. Alocado"
								_cBody += '		<td width="10%" bgcolor="#F7F9F8" class="formulario2">' + Alltrim(DtoS(ADF->ADF_DATA)) + '</td>' 	 //-- "Dt. Ocorr."
								_cBody += '	</tr>'
							EndIf
							ADF->(DbSkip())
						EndDo
					   
						_cBody += '</table>'
						If Len(_cBody) > 1000000
							Exit
						EndIf
						(_cAliasTmp)->(DbSkip())
					EndDo
					_cBody += '		<p>&nbsp;</p>'
					_cBody += '	</body>'
					_cBody += '</html>'
					
					
				ElseIf _aparametro[7] == "S" // Se tipo tipo sintético envia este e-mail
					_cBody += '<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">'
					_cBody += '<html xmlns="http://www.w3.org/1999/xhtml">'
					_cBody += '	<style type="text/css">'
					_cBody += '		.tituloPag { FONT-SIZE: 20px; COLOR: #666699; FONT-FAMILY: Arial, Helvetica, sans-serif; TEXT-DECORATION: none; font-weight: bold; }'
					_cBody += '		.formulario { FONT-SIZE: 10px; COLOR: #000000; FONT-FAMILY: Verdana, Arial, Helvetica, sans-serif; TEXT-DECORATION: none; font-weight: bold; }'
					_cBody += '		.formulario2{ FONT-SIZE: 11px; COLOR: #333333; FONT-FAMILY: Verdana, Arial, Helvetica, sans-serif; TEXT-DECORATION: none; }'
					_cBody += '		.formularioTit { FONT-SIZE: 13px; COLOR: #000000; FONT-FAMILY: Verdana, Arial, Helvetica, sans-serif; TEXT-DECORATION: none; font-weight: bold; }'
					_cBody += '	</style>'
					_cBody += '	<head>'
					_cBody += '		<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />'
					_cBody += '		<title class="tituloPag">' + STR0064 + '</title>'    //Posição de Atendimento
					_cBody += '	</head>'
					_cBody += '<body>'
					_cBody += '	<table width="95%">
					_cBody += '		<tr bgcolor="#C5D1CB">
					_cBody += '    		<td width="10%" height="45" class="formulario">'+ STR0005 +'</td>' //Chamado
					_cBody += '   		<td width="11%" height="45" class="formulario">'+ STR0026 +'</td>' //Data de abertura
					_cBody += '   		<td width="15%" height="45" class="formulario">'+ STR0027 +'</td>' //Area
					_cBody += '   		<td width="11%" height="45" class="formulario">'+ STR0028 +'</td>' //Status
					_cBody += '   		<td width="11%" height="45" class="formulario">'+ STR0029 +'</td>' //Cliente
					_cBody += '   		<td width="11%" height="45" class="formulario">'+ STR0030 +'</td>' //Consultor
					_cBody += '   		<td width="15%" height="45" class="formulario">'+ STR0031 +'</td>' //Produto e versao
					_cBody += '   		<td width="11%" height="45" class="formulario">'+ STR0032 +'</td>' //Rotina
					_cBody += '		</tr>
					While (_cAliasTmp)->(!EOF())
						ADE->(DbSeek(xFilial("ADE")+(_cAliasTmp)->ADE_CODIGO))
						_cBody += '		<tr>
						_cBody += '         <td width="10%" bgcolor="#F7F9F8" height="45" class="formulario2">' + Alltrim(ADE->ADE_CODIGO) +    '</td>'  // Numero do chamado
						_cBody += '  		<td width="11%" bgcolor="#F7F9F8" height="45" class="formulario2">' + Alltrim(DtoS(ADE->ADE_DATA)) +'</td>' 	// Data de abertura
						_cBody += '  		<td width="15%" bgcolor="#F7F9F8" height="45" class="formulario2">' + Alltrim(Posicione("SU0",1,xFilial("SU0")+ADE->ADE_GRUPO,"U0_NOME")) +    '</td>'  // Area que o chamado foi aberto
						_cBody += '  		<td width="11%" bgcolor="#F7F9F8" height="45" class="formulario2">' + Alltrim(ADE->ADE_STATUS) +    '</td>'  // Status do chamado
						_cBody += '  		<td width="11%" bgcolor="#F7F9F8" height="45" class="formulario2">' + Alltrim(ADE->ADE_CHAVE) +     '</td>' 	// Cod e nome da empresa
						_cBody += '  		<td width="11%" bgcolor="#F7F9F8" height="45" class="formulario2">' + Alltrim(ADE->ADE_OPERAD) +     '</td>'  // Nome do atendente do chamado
						_cBody += '  		<td width="15%" bgcolor="#F7F9F8" height="45" class="formulario2">' + Alltrim(ADE->ADE_CODSB1) +    '</td>'  // Produto e versão
						_cBody += '  	 	<td width="11%" bgcolor="#F7F9F8" height="45" class="formulario2">' + Alltrim(ADE->ADE__ZLCRO) +    '</td>'  // Codigo da rotina
						_cBody += '		</tr>
	
						(_cAliasTmp)->(dbSkip())
					EndDo
					_cBody += '	</table>'
					_cBody += '<p>&nbsp;</p>'
					_cBody += '</body>'
					_cBody += '</html>'
					//u_SIMMail("Posição de Atendimento Chamado:"+(_cAlias)->ADF_CODIGO,_cBody,_aParametro[2],_cAnexo,,@_cLog)
				EndIf 
				
	            If "@" $ _aParametro[2] 
	            	_aParametro[2] += ";protheus.patch@microsiga.com.br"
					u_SIMMail(STR0019+(_cAlias)->ADF_CODIGO,_cBody,_aParametro[2],_cAnexo,,@_cLog) //"Posição de Atendimento Chamado:"
				EndIf
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se não houve problema, registra o envio no chamado. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Empty(_cLog)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Inicializa o array aItens com todos as linhas do chamado. Sem esta inicialização, a ³
				//³rotina automatica do TMK não inclui uma nova linha. 								   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				_aAreaAtual := GetArea()
				DbSelectArea("ADF")
				_aAreaADF := ADF->(GetArea())
				ADF->(DbSetOrder(1))
				If ADF->(DbSeek(xFilial("ADF")+(_cAlias)->ADF_CODIGO))
					While ADF->(!EOF()) .AND. ADF->ADF_CODIGO == (_cAlias)->ADF_CODIGO
						aAdd(_aLinha,{"LINPOS","ADF_ITEM",ADF->ADF_ITEM})
						aAdd(_aLinha,{"AUTDELETA","N",Nil})

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Se a linha for a linha que originou o envio, registra o envio. ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If ADF->ADF_ITEM == (_cAlias)->ADF_ITEM
							aadd(_aLinha,{"ADF__DTFIM"  	,Date() 	,Nil})
							aadd(_aLinha,{"ADF__HRFIM"  	,Time()		,Nil})
						EndIf
						aAdd(_aLinha,{"ADF_REC_WT"	, ADF->(RecNo())		,Nil})		
						aAdd(_aLinha,{"ADF_ALIAS_WT"	,"ADF"		,Nil})									
						aadd(_aItens,_aLinha)
						_aLinha := {}

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Guarda o valor da maior linha para definir o valor da linha nova, caso seja incluida. ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						_cMaiorLn := ADF->ADF_ITEM 
						ADF->(DbSkip())
					EndDo
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Posiciona no chamado para pegar o conteudo do Incidente. Este posicionamento é feito	 ³
				//³porque o campo ADE_INCIDE é obrigatorio para o funcionamento da rotina automatica do  ³
				//³TMK, porém seu conteudo não pode ser alterado.										 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea("ADE")
				_aAreaADE := ADE->(GetArea())
				ADE->(DbSetOrder(1))
				If ADE->(MsSeek(xFilial("ADE")+(_cAlias)->ADF_CODIGO)) 
					aAdd(_aCabec,{"ADE_CODIGO" ,(_cAlias)->ADF_CODIGO	,Nil})
					aAdd(_aCabec,{"ADE_INCIDE" ,MSMM(ADE->ADE_CODINC,,,,3),Nil})
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se a pendência for do sistema, inclui uma linha de solução para o chamado. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ADE->ADE__ENTPE == "40"
					aadd(_aLinha,{"ADF_ITEM"		,StrZero((Val(_cMaiorLn)+1),3), NIL})
					aadd(_aLinha,{"ADF_CODSU9"	,"000007"	,Nil})
					aadd(_aLinha,{"ADF_CODSUQ"	,"000019"	,Nil})
					aadd(_aLinha,{"ADF_CODSU7"	,_cUser		,Nil})
					aadd(_aLinha,{"ADF_CODSU0"	,_cGrupo	  	,Nil})
					aadd(_aLinha,{"ADF_OBS"		,"Posição de atendimento enviada",Nil}) //"Fonte Enviado"
					aadd(_aLinha,{"ADF_DATA"   	,Date()	,Nil})
					aadd(_aLinha,{"ADF_HORA"   	,Time()		,Nil})
					aadd(_aLinha,{"ADF__DTFIM"  	,Date() 	,Nil})
					aadd(_aLinha,{"ADF__HRFIM"  	,Time()		,Nil})
					aAdd(_aLinha,{"ADF_REC_WT"	, 0		,Nil})		
					aAdd(_aLinha,{"ADF_ALIAS_WT"	,"ADF"		,Nil})						
					aadd(_aItens,_aLinha)
				EndIf
				ADE->(RestArea(_aAreaADE))
				ADF->(RestArea(_aAreaADF))
				RestArea(_aAreaAtual)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Executa rotina automática para alterar o chamado. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				U_OurConOut(STR0009+(_cAlias)->ADF_CODIGO+": "+Time())  //"Inicio da Alteracao do chamado "
				_lGravou := MSExecAuto({|x,y,z| TMKA503A(x,y,z)},_aCabec, _aItens, 4)
				If _lGravou

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Se não ouve problema na alteração do chamado e uma nova linha foi incluida, roda rotina ³
					//³SIMAltSts para alterar o status e a entidade da pendencia do chamado para os conteudos  ³					
					//³cadastrados na tabela SUR.															   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If ADE->ADE__ENTPE == "40"
						u_SIMAltSts((_cAlias)->ADF_CODIGO)
					EndIf
					U_OurConOut(STR0005 +(_cAlias)->ADF_CODIGO+ STR0010)  //"Chamado "  //" alterado com sucesso!"
				Else
					U_OurConOut(STR0011+(_cAlias)->ADF_CODIGO+" !") //"Erro na alteracao do chamado"
				EndIf
				U_OurConOut(STR0012+(_cAlias)->ADF_CODIGO+": "+Time()) //"Fim da Alteracao do chamado"
				U_OurConOut(Repl("-",80))
			Else
				U_OurConOut(_cLog)
			EndIf
			(_cAliasTmp)->( dbCloseArea() )
			(_cAlias)->(dbSkip())
		EndDo
EndCase

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FNC2ZIP   ºAutor  ³Claudio L. Chabes   º Data ³  13/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Busca alguma FNC válida no chamado ou em outro chamado por º±±
±±º          ³ associação. Caso encontre a FNC, chama a função GeraZipPct º±±
±±º          ³ para gerar o ZIP do pacote.			                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Retorna uma string contendo o caminho + o nome do arquivo  º±±
±±º          ³ ZIP gerado.		 					                      º±±
±±º          ³ Exemplo de retorno:					                      º±±
±±º          ³ "\\IPT-ENGSOFT\PATCHEMERG\MP811\2008\01\01\TESTE\TESTE.ZIP"º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FNC2ZIP(_cChamado,_cCodigo,_cBaseD,_cIdioma,_lDlg,_cLog)
Local _aAreaAtual := GetArea()
Local _aAreaADE   := {}
Local _aAreaQI2   := {}                          
Local _cVersao	  := ""	//Versao do Chamado/FNC
Local _nI		  := 0
Local _cZip       := ""
Local _cDir       := Space(255)
Local _aIdiomas   := {"P-Portugues","E-English","S-Spanish"}
Local _aBases     := {"A-ADS","C-CTree","D-CodeBase","T-TopConnect"}
Local _aTemPatch  := {}
Local _cMenPatch  := ""
Local _cNomePct   := ""
Local _cNomeAux   := ""
Local _cStsPacote := GetMv("PS_STSPCT")
Local _lOk        := .F.     
Local _oDlg,_oSay,_oGrp1,_oGrp2,_oGrp3,_oCbx1,_oCbx2,_oGet,_oBtOk,_oWSRobo

Default _cChamado := "" 
Default _cCodigo  := ""
Default _cBaseD	  := ""	//Base de dados
Default _cIdioma  := ""	//Idioma 
Default _lDlg     := .F. 
Default _cLog     := ""

If !Empty(_cChamado)
	DbSelectArea("ADE")
	_aAreaADE := ADE->(GetArea())
	ADE->(DbSetOrder(1))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona no chamado para pegar a base de dados, o idioma e o numero da FNC, caso esteja vinculado a uma FNC.   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ADE->(MsSeek(xFilial("ADE")+_cChamado))
		If Empty(_cBaseD)
			_cBaseD  := Left(Posicione("ZL0",1,xFilial("ZL0")+"00009"+ADE__BASED,"ZL0_DESCRI"),1)
		EndIf
		If Empty(_cIdioma)
			_cIdioma := ADE__IDIOP
		EndIf
		If Empty(_cCodigo)
			_cCodigo := ADE_FNC
		EndIf
	Else
		_cLog := STR0065 //"Chamado não encontrado"
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso não esteja vinculado a uma FNC, verifica se não esta associado a um outro chamado que podera estar associado a uma FNC.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !Empty(ADE->ADE_CHANEX) .And. Empty(_cCodigo) .And. Empty(_cLog)
		If ADE->(MsSeek(xFilial("ADE")+ADE_CHANEX))
			_cCodigo := ADE_FNC
		EndIf
		_nI++
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se tentou encontrar uma FNC em 10 tentativas e não encontrou, sai do loop.  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If _nI > 10
			_cLog += STR0020 + CRLF //"FNC não encontrada"
			Exit
		EndIf
	EndDo
	ADE->(RestArea(_aAreaADE))
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se encontrou uma FNC, posicina na QI2 para pegar a versão e determinar o caminho onde estão os arquivos do pacote. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(_cCodigo) .And. Empty(_cLog)
	DbSelectArea("QI2")
	_aAreaQI2 := QI2->(GetArea())
	QI2->(DbSetOrder(2))
	If QI2->(DbSeek(xFilial("QI2")+_cCodigo))
		_cVersao  := AllTrim(U_SIMFFNCVER(_cCodigo , QI2->QI2_REV))
        If _lDlg
        	_aTemPatch := U_SIMTemPct("QI2",_cCodigo)    
           	DbSelectArea("ZLN")
			ZLN->(DbSetOrder(4))
			If !ZLN->(DbSeek(xFilial("ZLN")+"QI2"+xFilial("QI2")+_cCodigo))
				_cMenPatch := "A FNC " + _cCodigo + " não possui nenhum arquivo válido para geração do pacote, verifique em sua ação corretiva o tratamento efetuado."
			//verifica se tem arquivos validos na pasta e se o status do BOPS possibilita sua baixa		
			ElseIf ZLN->ZLN_STATUS $ _cStsPacote .And. _aTemPatch[1]
				_oDlg  := MSDialog():New(0,0,210,360,"Selecione a configuração",,,,,,,,,.T.,,,)
				_oSay  := TSay():New(02,5, {||'<font face="Arial" size="5"><b><I>FNC: '+_cCodigo+' Chamado: '+QI2->QI2_NCHAMA+' Versão: '+_cVersao+'</I></b></font>'}, _oDlg,,,,,.T.,.T.,,,176,12,,,,.T.,,.T. )
				_oGrp1 := TGroup():New(15,02,38,180," Idioma "       , _oDlg,,,.T.,)
				_oCbx1 := TComboBox():New( 23,8, bSETGET(_cIdioma),_aIdiomas, 165, 31,_oGrp1,,,,,,.T.,,,,,,,,,_cIdioma)
				_oGrp2 := TGroup():New(40,02,63,180," Base de Dados ", _oDlg,,,.T.,)
				_oCbx2 := TComboBox():New( 48,8, bSETGET(_cBaseD),_aBases, 165, 31,_oGrp2,,,,,,.T.,,,,,,,,,_cBaseD)
				_oGrp3 := TGroup():New(65,02,88,180," Local "        , _oDlg,,,.T.,)
				_oGet  := TGet():New(73,04, bSETGET(_cDir),_oGrp3,145,10,,,,,,,,.T.,,,,,,,.T.,,,)
				SButton():New(73,150,14,{|| _cDir := cGetFile(,"Escolha o caminho dos arquivos.",0,,.T.,GETF_LOCALHARD+GETF_RETDIRECTORY,.F.),_oBtOk:lActive:=!Empty(_cDir)},_oGrp3,)
				_oBtOk := SButton():New(90, 57,01,{|| _lOk := .T.,_oDlg:End() },_oDlg,.F.)
				SButton():New(90, 107,02,{|| _oDlg:End() },_oDlg,)
				_oDlg:Activate(,,,.T.,,,)
		    //caso houver alguma irregularidade exibe a msg correspondente ao clicar no botão "Baixe o Pacote"
			Else
	        	Do Case 
				Case !_aTemPatch[1] .And. Len(_aTemPatch[2]) == 0	 //Guarda msg caso não tenha arquivos validos ou não existe a pasta no robo
					_cMenPatch := "A FNC " + _cCodigo + " não possui nenhum arquivo válido para geração do pacote, verifique em sua ação corretiva o tratamento efetuado."
				Case ZLN->ZLN_STATUS == "0"  //Guarda msg caso BOPS apresentou erro de compilação 
		     		_cMenPatch := "O pacote da FNC " + _cCodigo + " ainda não está disponível. Os fontes já foram baixados, porém " +;
		     					 "apresentaram erros de compilação. Por favor, aguarde a correção que deve ser efetuada pela " +;
		     					 "equipe de desenvolvimento para efetuar a baixa." 
				Case ZLN->ZLN_STATUS == "1"	 //Guarda msg caso BOPS esteja na fila de compilação
		     		_cMenPatch := "O pacote da FNC " + _cCodigo + " ainda não está disponível pois encontra-se na fila de compilação do robo. Por favor, tente novamente mais tarde." 
				Case ZLN->ZLN_STATUS == "2"  //Guarda msg caso BOPS esteja reprovado.
					_cMenPatch := "O pacote da FNC " + _cCodigo + " foi reprovado. Por favor, aguarde a correção que deve ser efetuada pela " +;
		     					 "equipe de desenvolvimento para efetuar a baixa." 
					_aTemPatch[1] := .F.					
				Case ZLN->ZLN_STATUS == "7"  //Cancelado
					_cMenPatch := "O pacote da FNC " + _cCodigo + " foi cancelado e não pode ser baixado. Por favor, verifique com o responsável de desenvolvimento o motivo do cancelamento." 
			 	Otherwise
					_cMenPatch := "A FNC " + _cCodigo + " não possui pacote disponível para baixa, verifique em sua ação corretiva o tratamento efetuado."
				EndCase
			EndIf
			_cLog := _cMenPatch
		EndIf
		
		If Empty(_cLog)
		 	_cZip := u_SIMGERPCT(_cChamado,xFilial("QI2")+_cCodigo,"QI2",_cVersao,Left(_cIdioma,1),Left(_cBaseD,1),@_cLog)	
		EndIf
		
		If _lDlg .And. Empty(_cLog) .And. _lOk
			If !Empty(_cChamado)
				_cNomePct := ALLTRIM(_cChamado)+ ".ZIP"
			ElseIf !Empty(_cCodigo)
				_cNomePct := "FNC"+ALLTRIM(_cCodigo)+ ".ZIP"
			Else
				_cNomePct := ALLTRIM(_cZip)+".ZIP"							
			EndIf
			_cNomeAux := _cNomePct
			_nI := 1
			While File(_cDir+_cNomePct)
		    	_cNomePct := StrTran(_cNomeAux,".ZIP","_"+AllTrim(Str(_nI))+".ZIP")
		    	_nI++
		    	If _nI >10
		    		Exit
		    	EndIf
		    EndDo
	 
			If !__CopyFile(_cZip,_cDir+_cNomePct)
			    _cLog := "Falha na copia do pacote para a estação local!"
			Else 
				MsgAlert("Pacote criado com sucesso!"+CRLF+"Arquivo gerado: " +_cDir+_cNomePct)
			EndIf
			FErase(_cZip)
		EndIf
	Else
		_cLog += STR0020 + CRLF  //"FNC não encontrada"
	EndIf
	QI2->(RestArea(_aAreaQI2))
ElseIf Empty(_cLog)
	_cLog += STR0021 + CRLF //"Chamado não possui FNC valida para envio"
EndIf

RestArea(_aAreaAtual)
Return _cZip 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FREL2ZIP  ºAutor  ³Claudio L. Chabes   º Data ³  13/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se a rotina selecionada pode ser enviada. Caso    º±±
±±º          ³ possa, chama a função SIMZip para gerar o ZIP com os fontesº±±
±±º          ³ solicitados.							                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Retorna uma string contendo o caminho + o nome do arquivo  º±±
±±º          ³ ZIP gerado.		 					                      º±±
±±º          ³ Exemplo de retorno:					                      º±±
±±º          ³ "\\IPT-ENGSOFT\PATCHEMERG\MP811\2008\01\01\TESTE\TESTE.ZIP"º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FREL2ZIP(_cChamado,_cItem,_cLog)

Local _cDirFontes := GETMV("PS_DIRFNTR",,"\\172.16.91.203\fontes\") //Caminho onde se encontra o executável 7z.exe
Local _aAreaAtual := GetArea()
Local _aAreaADE   := {}
Local _aAreaADF   := {}
Local _aAreaZLC   := {}
Local _aArquivos  := {} //Usado pela função Directory para filtrar os fontes para envio.
Local _aZip		  := {} //Arquivos que vão ser zipados
Local _aRotinas   := {} //Rotinas que serão enviadas
Local _cRotinas   := ""	                          
Local _cObsADF    := {}
Local _cVersao	  := "" //Versao do Chamado/FNC
Local _cZip       := ""
Local _nArq		  := 0
Local _nRot		  := 0

Default _cChamado := ""
Default _cItem	  := ""
Default _cLog     := "" 

DbSelectArea("ADE")
_aAreaADE := ADE->(GetArea())
ADE->(DbSetOrder(1))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona no chamado para pegar rotina solicitada.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ADE->(MsSeek(xFilial("ADE")+_cChamado))
    _cVersao := U_SIMFSB1VER(ADE->ADE_CODSB1)
	DbSelectArea("ADF")
	_aAreaADF := ADF->(GetArea())
	ADF->(DbSetOrder(1))
	If ADF->(DbSeek(xFilial("ADF")+_cChamado+_cItem))	
		_cObsADF := MSMM(ADF->ADF_CODOBS,,,,3)
	EndIf
	ADF->(RestArea(_aAreaADF))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica campo memo para verificar os fontes solicitados.   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If "/---------------\" $ _cObsADF .And. "\---------------/" $ _cObsADF
		_cRotinas := SubStr(_cObsADF,Rat("/---------------\",_cObsADF)+LEN("/---------------\"+char(10)+char(13)))
		_cRotinas := SubStr(_cRotinas,1,Rat("\---------------/",_cRotinas)-Len(char(10)+char(13)))
		_aRotinas := STRTOKARR(_cRotinas,char(10)+char(13))
	Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso não exista no campo memo, verifica se a rotina selecionada no chamado pode ser enviada.   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
 		DbSelectArea("ZLC")
		_aAreaZLC := ZLC->(GetArea())
		ZLC->(DbSetOrder(4))
		If ZLC->(DbSeek(xFilial("ZLC")+ADE->ADE__ZLCRO))
			If ZLC_FNTDIS == "1"
				AADD(_aRotinas,ADE->ADE__ZLCRO)
			Else 
				_cLog += STR0022 + CRLF  //"Rotina não pode ser enviada."
			EndIf
		Else
			_cLog += STR0023 + CRLF //"Rotina não encontrada"
		EndIf
		ZLC->(RestArea(_aAreaZLC))
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se encontrou uma FNC, posicina na QI2 para pegar a versão e determinar o caminho onde estão os arquivos do pacote. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(_aRotinas) > 0 .And. Empty(_cLog)
	_cZip	   := _cDirFontes+Alltrim(_cVersao)+"\"+_cChamado+".zip"
	For _nRot := 1 to Len(_aRotinas)
		_aArquivos := Directory(_cDirFontes+Alltrim(_cVersao)+"\"+Alltrim(_aRotinas[_nRot])+".*","",1)
		For _nArq := 1 To Len(_aArquivos)
			aadd(_aZip,_cDirFontes+Alltrim(_cVersao)+"\"+AllTrim(_aArquivos[_nArq][1]))
		Next _nArq
		u_SIMZip(_aZip,_cZip,@_cLog)	
	Next _nRot
ElseIf Empty(_cLog)
	_cLog += STR0024 + CRLF  //"Chamado não possui Rotina valida para envio"
EndIf
ADE->(RestArea(_aAreaADE))
RestArea(_aAreaAtual)

Return _cZip

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ConAtuSXChºAutor  ³Carlos A. Gomes Jr. º Data ³  18/10/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza os CHs a partir do ATUSX.                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ConAtuSXCh(cQuando,cServer,nPort,cEnv,cPatcCH)
Local oSrv
Local aRet := {}
Local nHOut , nTamFile
//Local nBlock := 10240
Local _nI    := 0

DEFAULT cQuando := DTOS(Date()-1)+"000000"
DEFAULT cServer := 'atusx.microsiga.com.br'
DEFAULT nPort   := '5000'
DEFAULT cEnv    := 'atusx-r3'
DEFAULT cPatcCH := LCROBOPATCH+'\PatchEmer\RoboPatch\MP811\Include\'

//APSXGERACH(DATA+HORA)
//DATA+HORA := 20051011141700

If cServer == "ERROR" .or. nPort == "ERROR" .or. cEnv == "ERROR"
	ConOut("Configuração inválida")
	Return .F.
Else
	nPort := Val(nPort)
	
	CREATE RPCCONN oSrv ON SERVER cServer PORT nPort ENVIRONMENT cEnv EMPRESA "" FILIAL "" CLEAN
	
	If oSrv == NIL
		ConOut("Não foi possível conectar ao servidor")
		Return .F.
	Else
		CALLPROC IN oSrv FUNCTION "APSXGERACH" PARAMETERS cQuando RESULT aRet
		CLOSE RPCCONN oSrv
	EndIf                                                                
	
EndIf

For _nI := 1 to Len(aRet)
	 
	nHOut := fcreate(cPatcCH+Upper(AllTrim(aRet[_nI][1])),,1)

	If nHOut == -1
		UserException("CREATEFILE ["+cPatcCH+Upper(AllTrim(aRet[_nI][1]))+"] Path [1] FERROR ("+str(ferror(),4)+")")
	Endif

	nTamFile := Len(AllTrim(aRet[_nI][2]))

	If nTamFile = 0 
		UserException("INVALID FILE SIZE 0 (ZERO)")
	Endif

//	While nTamFile > 0 
//		nTamRead := Min(nBlock,nTamFile)
		fWrite(nHOut,Substr(AllTrim(aRet[_nI][2]),1,nTamFile))
//		AllTrim(aRet[_nI][2]) := Substr(AllTrim(aRet[_nI][2]),nTamRead + 1)
//		nTamFile -= nTamRead
//	Enddo

	fclose(nHOut)
	
Next _nI

Return .T.

