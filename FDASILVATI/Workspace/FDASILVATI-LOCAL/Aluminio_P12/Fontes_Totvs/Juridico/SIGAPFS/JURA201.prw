#INCLUDE "JURA201.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMBROWSE.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "FWEVENTVIEWCONSTS.CH"

//Para desativar a emissão de pré-fatura por thread, mudar a variável "Static THREAD" para .F. e
//comentar a linha WinExec(cRmtExe).
//ATENÇÃO: ao fazer o commit certifique-se para que essas alterações não subam!!!

Static LOG          := .F.
Static THREAD       := .T.
Static cFileTMP     := ""
Static lIntegracao
Static lIntRevis

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA201
Emissão da Pré-Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA201(lAutomato, cTestCase)

//Local aCbxResult := { STR0001, STR0002, STR0056, STR0057, STR0058, STR0059 } //"Impressora", "Tela", "PDF",  "Excel", "Word", "Nenhum"
Local aCbxResult := { STR0001, STR0002, STR0058, STR0059 } //"Impressora", "Tela", "Word", "Nenhum"
Local aCbxSituac := {}
Local aCbxTipGer := { STR0007, STR0008  } //"Somente conferência"###"Geração da Pré-Fatura"

Local lIsTop     := .T.
Local lOk        := .F.
Local cRet       := '0'  // 0 - problemas na emissão; 1 - não encontrou dados para emissão; 2 - emitida com exito
Local RetFAdic   := FAdic := 0

Local oChkPenden, oChkAdi, oSocio, oMoeda, oEscrit, oTipoTS, oTipRel
Local oChkApagar, oChkDes, oChkTS, oChkNaoCob, oChkNaoImp, oChkTab
Local oGetGrup, oTipoDes, oDlg, oPnl

Local oGrid
Local oCbxResult
Local oCbxSituac

Local oLkUpSA1	:= Nil
Local lTudPend	:= SuperGetMV( 'MV_JTDPEND',, .T. )  // Habilita o campo "Emitir tudo pendente"

Local cSession	:= cEmpAnt+cFilAnt+FunName()
Local cThreadID	:= AllTrim(Str(ThreadID()))

Local aStruct		:= {}
Local aRetAuto	:= {}

Private cGetCaso		:= Space( 240 )
Private cCbxResult	:= Space( 25 )
Private cCbxSituac	:= '2'
Private cGetClie		:= Criavar( 'A1_COD'    , .F. )
Private cContratos	:= Space( 250 )//Criavar( 'NT0_COD'   , .F. )
Private cEscrit	:= Criavar( 'NS7_COD'   , .F. )
Private cExceto	:= Space( 230 )
Private cGetGrup	:= Criavar( 'ACY_GRPVEN', .F. )
Private cGetLoja	:= Criavar( 'A1_LOJA'   , .F. )
Private cMoeda	:= Criavar( 'CTO_MOEDA' , .F. )
Private cSocio	:= Criavar( 'RD0_SIGLA' , .F. )
Private cTipRel	:= Criavar( 'NRJ_COD'   , .F. )
Private cTipoDes	:= Space( 250 )
Private cTipoTS	:= Criavar( 'NRD_COD'   , .F. )

Private dDtIniHon	:= CToD( '01/01/1900' )
Private dDtFinHon	:= dDataBase

Private dDtIniDes	:= CToD( '01/01/1900' )
Private dDtFinDes	:= dDataBase

Private dDtIniTab	:= CToD( '01/01/1900' )
Private dDtFinTab	:= dDataBase

Private dDtFinAdi	:= CToD( '  /  /  ' )
Private dDtIniAdi	:= CToD( '  /  /  ' )

Private lChkTS	:= .T.
Private lChkDes	:= .T.
Private lChkTab	:= .T.

Private lChkHon	:= .F.
Private lChkDesF	:= .T.
Private lChkTabF	:= .T.

Private lChkAdi		:= .F.
Private lChkApagar	:= .T.

Private lChkNaoImp	:= .F.
Private lChkPenden	:= .F.

Private lChkTdCont	:= .F.
Private lChkTdCaso	:= .F.

Private oGetCaso, oGetClie, oContratos, oGetLoja, oDtFinAdi, oDtFinDes
Private oChkTdCont, oChkTdCaso, oChkHon, oChkTabF, oChkDesF
Private oDtFinTab, oDtInAdi, oDtIniDes, oDtIniHon, oDtIniTab, oDtFinHon, oExceto

Default lAutomato := .F.
Default cTestCase := "JURA201TestCase"

lIntegracao  := (SuperGetMV("MV_JFSINC",.F.,'2') == '1') //Adicionado para não afetar a performance da tela quando o parâmetro de fila de integração está desativado
lIntRevis    := lIntegracao .And. (SuperGetMV("MV_JREVILD",.F.,'2') == '1') //Controla a integracao da revisão de pré-fatura com o Legal Desk

If lIntRevis
	aCbxSituac := { JurSitGet("1"), JurSitGet("2"), JurSitGet("4"), JurSitGet("5"), JurSitGet("9"), JurSitGet("C") } //"Conferência"###"Análise"###"Emitir Fatura"###"Emitir Minuta" ### Minuta Sócio ###Em Revisão
Else
	aCbxSituac := { JurSitGet("1"), JurSitGet("2"), JurSitGet("4"), JurSitGet("5"), JurSitGet("9") } //"Conferência"###"Análise"###"Emitir Fatura"###"Emitir Minuta" ### Minuta Sócio
EndIf

PtRunInSession( "MAIN_THREAD", "MDISetLogOff(.F.,'"+cSession+"','"+cThreadID+"')" )
SetCloseThread(.F.)

#IFDEF TOP
	lIsTop := .T.
#ELSE
	lIsTop := .F.
#ENDIF

If !MayIUseCode( 'JURA201' + __cUserId )
	ApMsgStop( STR0053 ) //"Esta rotina so pode ser executada apenas uma vez por usuário."
	Return NIL
EndIf

SetKEY(VK_F9,  {|| J201F9() })
SetKEY(VK_F11, {|| J201SaveLOG(LOG := !LOG), MsgInfo(STR0076+IIF(LOG, STR0079, STR0080)) }) // "O log de emissão esta: " e "ligado" "desligado"

J201StartBG(lAutomato)

If !lAutomato

	oLkUpSA1   := __FWLookUp('SA1NUH')
	oLkUpSA1:SetRetFunc( { |x,y| LKRetSA1(x, y, @cGetClie, @cGetLoja  ) } )

	oGrid := JURTHREAD():New()
	oGrid:SetFunction("JA201AEmi")
	oGrid:SetTimeOut(10000)
	oGrid:SetLog({|| J201ReadLOG() })

	If GetVersao(.F.) == "11" // Isto somente é necessário na V11.
		// Parametros da JA201AEmi - Isto é necessário para informar a Thread de como são os parametros q ela irá receber! - Felipe Conti
		Aadd( aStruct, {"cSerialize" ,"M",10,0}) // cSerialize
		Aadd( aStruct, {"cFileTMP" ,"C",20,0}) // cFileTMP
		Aadd( aStruct, {"cCbxResult" ,"C", 1,0}) // cCbxResult
		Aadd( aStruct, {"nCodThread" ,"N", 4,0}) // nCodThread
		oGrid:SetParams(aStruct)
	EndIf

	J201NewLOG()

	Define MsDialog oDlg Title STR0009 FROM 176, 188  To 600, 974 Pixel //"Emissão de Pré Fatura"

	oPnl := tPanel():New(0,0,'',oDlg,,,,,,0,0)
	oPnl:Align := CONTROL_ALIGN_ALLCLIENT

	/*****************************************************************************************/
	//Hora
	@ 002, 002  To  122, 45 Label STR0033 Pixel Of oPnl //" Hora "
	/*****************************************************************************************/

	@ 010, 005 Say STR0010 Size 040, 008 Pixel Of oPnl //( Time-Sheet )

	//Honorários
	@ 030, 011 CheckBox oChkTS Var lChkTS Prompt STR0011 Size 040, 008 Pixel Of oPnl; //"Ativar"
	On Change LmpDatas( oDtIniHon, oDtFinHon, @dDtIniHon, @dDtFinHon, lChkTS, lChkHon ,0,oChkAdi,oChkTS,oChkDes,oChkTab,oChkHon,oChkDesF,oChkTabF )
	//Despesas
	@ 066, 011 CheckBox oChkDes Var lChkDes Prompt STR0011 Size 040, 008 Pixel Of oPnl; //"Ativar"
	On Change LmpDatas( oDtIniDes, oDtFinDes, @dDtIniDes, @dDtFinDes, lChkDes, lChkDesF,0,oChkAdi,oChkTS,oChkDes,oChkTab,oChkHon,oChkDesF,oChkTabF )
	//Tabelado
	@ 102, 011 CheckBox oChkTab Var lChkTab Prompt STR0011 Size 040, 008 Pixel Of oPnl; //"Ativar"
	On Change LmpDatas( oDtIniTab, oDtFinTab, @dDtIniTab, @dDtFinTab, lChkTab, lChkTabF,0,oChkAdi,oChkTS,oChkDes,oChkTab,oChkHon,oChkDesF,oChkTabF )

	/*****************************************************************************************/
	// Demais Casos
	@ 002, 47  To  122, 90 Label STR0018 Pixel Of oPnl //" Demais Casos "
	/*****************************************************************************************/
	@ 010, 054 Say STR0071 Size 040, 008 Pixel Of oPnl //( Parcelas )

	//Honorários
	@ 030, 058 CheckBox oChkHon Var lChkHon Prompt STR0011 Size 040, 008 Pixel Of oPnl; //"Ativar"
	On Change LmpDatas( oDtIniHon, oDtFinHon, @dDtIniHon, @dDtFinHon, lChkTS, lChkHon ,0,oChkAdi,oChkTS,oChkDes,oChkTab,oChkHon,oChkDesF,oChkTabF )
	//Despesas
	@ 066, 058 CheckBox oChkDesF Var lChkDesF Prompt STR0011 Size 040, 008 Pixel Of oPnl; //"Ativar"
	On Change LmpDatas( oDtIniDes, oDtFinDes, @dDtIniDes, @dDtFinDes, lChkDes, lChkDesF,0,oChkAdi,oChkTS,oChkDes,oChkTab,oChkHon,oChkDesF,oChkTabF )
	//Tabelado
	@ 102, 058 CheckBox oChkTabF Var lChkTabF Prompt STR0011 Size 040, 008 Pixel Of oPnl; //"Ativar"
	On Change LmpDatas( oDtIniTab, oDtFinTab, @dDtIniTab, @dDtFinTab, lChkTab, lChkTabF,0,oChkAdi,oChkTS,oChkDes,oChkTab,oChkHon,oChkDesF,oChkTabF )

	/*****************************************************************************************/
	// Datas dos lançamentos
	@ 006, 92  To  122, 225 Pixel Of oPnl

	/*****************************************************************************************/
	//Honorários
	/*****************************************************************************************/
	@ 010, 096 Say STR0067 Size 040, 008 Pixel Of oPnl //( Honorários )

	@ 020, 096 Say STR0012 Size 050, 008 Pixel Of oPnl //"Data Inicial"
	@ 030, 096 MsGet oDtIniHon Var dDtIniHon Size 060, 009 Pixel Of oPnl;
	Valid IIf( dDtIniHon > dDtFinHon, JurMsgErro( STR0013 ), .T.) HasButton//"Data inicial não pode ser maior que data inicial."

	@ 020, 160 Say STR0014 Size 050, 008 Pixel Of oPnl //"Data Final"
	@ 030, 160 MsGet oDtFinHon Var dDtFinHon Size 060, 009 Pixel Of oPnl;
	Valid IIf( dDtIniHon > dDtFinHon, JurMsgErro( STR0015   ), .T.) HasButton//"Data final não pode ser menor que data inicial."

	/*****************************************************************************************/
	//Despesas
	/*****************************************************************************************/
	@ 045, 095 Say STR0016 Size 040, 008 Pixel Of oPnl //" Despesas "

	@ 056, 096 Say STR0012 Size 060, 008 Pixel Of oPnl //"Data Inicial"
	@ 066, 096 MsGet oDtIniDes Var dDtIniDes Size 060, 009 Pixel Of oPnl;
	Valid IIf( dDtIniDes > dDtFinDes, JurMsgErro( STR0013 ), .T.) HasButton//"Data inicial não pode ser maior que data inicial."

	@ 056, 160 Say STR0014 Size 060, 008 Pixel Of oPnl //"Data Final"
	@ 066, 160 MsGet oDtFinDes Var dDtFinDes Size 060, 009 Pixel Of oPnl;
	Valid IIf( dDtIniDes > dDtFinDes, JurMsgErro( STR0015 ), .T.) HasButton//"Data final não pode ser menor que data inicial."

	/*****************************************************************************************/
	// Tabelado
	/*****************************************************************************************/
	@ 083, 095 Say STR0017 Size 040, 008 Pixel Of oPnl //" Lanc. Tabelado "

	@ 092, 096 Say STR0012 Size 060, 008 Pixel Of oPnl //"Data Inicial"
	@ 102, 096 MsGet oDtIniTab Var dDtIniTab Size 060, 009 Pixel Of oPnl;
	Valid IIf( dDtIniTab > dDtFinTab, JurMsgErro( STR0013 ), .T.) HasButton//"Data inicial não pode ser maior que data inicial."

	@ 092, 160 Say STR0014 Size 060, 008 Pixel Of oPnl //"Data Final"
	@ 102, 160 MsGet oDtFinTab Var dDtFinTab Size 060, 009 Pixel Of oPnl;
	Valid IIf( dDtIniTab > dDtFinTab, JurMsgErro( STR0015 ), .T.) HasButton//"Data final não pode ser menor que data inicial."

	/*****************/
	// Filtros
	@ 002, 227  To  122, 392 Label STR0021 Pixel Of oPnl //" Filtro "

	@ 10, 232 Say STR0022 Size 070, 008 Pixel Of oPnl //"Sócio"
	@ 18, 232 MsGet oSocio Var cSocio   Size 075, 009 When !lChkPenden Pixel Of oPnl F3 'RD0REV';
	Valid ( Empty( cSocio ) .OR. ExistCpo( 'RD0', cSocio, 9)  ) HasButton
	oSocio:bF3 := {|| JbF3LookUp('RD0REV', oSocio, @cSocio)}

	@ 10, 315 Say STR0023 Size 070, 008 Pixel Of oPnl //"Moeda"
	@ 18, 315 MsGet oMoeda Var cMoeda   Size 075, 009 Pixel Of oPnl F3 'CTO';
	Valid ( Empty( cMoeda ) .OR. ExistCpo( 'CTO', cMoeda )  ) HasButton
	oMoeda:bF3 := {|| JbF3LookUp('CTO', oMoeda, @cMoeda)}

	@ 31, 232 Say STR0027 Size 021, 008 Pixel Of oPnl //"Contrato"
	@ 31, 270 CheckBox oChkTdCont Var lChkTdCont Prompt STR0068 Size 040, 008 Pixel Of oPnl // Todos On Change
	@ 39, 232 MsGet oContratos Var cContratos Size 075, 009 Pixel Of oPnl F3 'NT0';
	Valid ((Empty( cContratos ) .OR. J201VldCnt(cContratos)) .AND. JA201VLC()) HasButton
	oContratos:bF3 := {|| JbF3LUpMul('NT0', oContratos, @cContratos)}
	oContratos:bSetGet := {|u| if(Pcount()>0, cContratos := PADR(u, 250, " "), PADR(cContratos, 250, " ")) }


	@ 31, 315 Say STR0026 Size 060, 008 Pixel Of oPnl //"Grupo de Clientes"
	@ 39, 315 MsGet oGetGrup Var cGetGrup Size 075, 009 Pixel Of oPnl  F3 'ACY';
	Valid ( JA201VGCLC('Grupo', cGetGrup,  cGetClie, cGetLoja, cGetCaso)  ) HasButton
	oGetGrup:bF3 := {|| JbF3LookUp('ACY', oGetGrup, @cGetGrup)}

	@ 51, 232 Say STR0024 Size 060, 008 Pixel Of oPnl          //"Cliente"
	@ 59, 232 MsGet oGetClie Var cGetClie Size 055, 009 Pixel Of oPnl F3 'SA1NUH';
	Valid {|| ( JA201VGCLC('Cliente', cGetGrup,  cGetClie, cGetLoja, cGetCaso) ) .and. JA201VLC() .and. ;
	J201VldFaCs(lChkAdi,@oChkTdCaso, @lChkTdCaso, cGetClie, cGetLoja, cGetCaso) } HasButton
	oGetClie:bF3 := {|a,b,c| Iif(oLkUpSA1:Activate(cGetClie+cGetLoja),;
	(oLkUpSA1:ExecuteReturn(oGetClie),oGetClie:lModified := .T.,oGetLoja:lModified := .T.,oGetLoja:Refresh());
	,Nil),oLkUpSA1:DeActivate()}

	@ 59, 287 MsGet oGetLoja     Var cGetLoja    Size 020, 009 Pixel Of oPnl;
	Valid {|| ( JA201VGCLC('Loja', cGetGrup,  cGetClie, cGetLoja, cGetCaso) ) .and.  JA201VLC() .and. ;
	J201VldFaCs(lChkAdi,@oChkTdCaso, @lChkTdCaso, cGetClie, cGetLoja, cGetCaso)} HasButton

	@ 51, 315 Say STR0025 Size 060, 008 Pixel Of oPnl //"Caso"
	@ 51, 355 CheckBox oChkTdCaso Var lChkTdCaso Prompt STR0068 Size 040, 008 Pixel Of oPnl // Todos On Change
	@ 59, 315 MsGet oGetCaso Var cGetCaso Size 075, 009 Pixel Of oPnl F3 'NVEPRE';
	Valid {|| (JA201VGCLC('Caso', cGetGrup, @cGetClie, @cGetLoja, cGetCaso)) .and. JA201VLC() .and. ;
	J201VldFaCs(lChkAdi,@oChkTdCaso, @lChkTdCaso, cGetClie, cGetLoja, cGetCaso) }  When JA202WC(cGetClie, cGetLoja, @cGetCaso, cContratos) HasButton
	oGetCaso:bF3  := {|| JbF3LUpMul('NVEPRE', oGetCaso, @cGetCaso)}
	oGetCaso:bSetGet := {|u| if(Pcount()>0, cGetCaso := PADR(u, 250, " "), PADR(cGetCaso, 250, " ")) }

	@ 71, 232 Say STR0028 Size 060, 008 Pixel Of oPnl //"Exceto Clientes"
	@ 79, 232 MsGet oExceto Var cExceto Size 075, 009 Pixel Of oPnl F3 'SA1PR2' ;
	Valid ((Empty( cExceto ) .OR. J201VExCli(cExceto) ) ) HasButton
	oExceto:bF3  := {|| JbF3LUpMul('SA1PR2', oExceto, @cExceto)}

	@ 71, 315 Say STR0029 Size 060, 008 Pixel Of oPnl //"Escritório"
	@ 79, 315 MsGet oEscrit Var cEscrit Size 075, 009 Pixel Of oPnl F3 'NS7';
	Valid ( Empty( cEscrit ) .OR. ExistCpo( 'NS7', cEscrit )  ) HasButton
	oEscrit:bF3 := {|| JbF3LookUp('NS7', oEscrit, @cEscrit)}

	@ 91, 232 Say STR0030 Size 060, 008 Pixel Of oPnl //"Tipo de Despesas"
	@ 98, 232 MsGet oTipoDes Var cTipoDes Size 075, 009 Pixel Of oPnl F3 'NRH' ;
	Valid ((Empty( cTipoDes ) .OR. ExistCpo( 'NRH', cTipoDes )) ) HasButton
	oTipoDes:bF3  := {|| JbF3LUpMul('NRH', oTipoDes, @cTipoDes)}

	// Tipo Cobrança
	@ 91, 315 Say STR0036 Size 100, 008 Pixel Of oPnl //"Tipo de Honorários"
	@ 98, 315 MsGet oTipoTS Var cTipoTS Size 075, 009 Pixel Of oPnl F3 'NRA' ;
	Valid ((Empty( cTipoTS ) .OR. ExistCpo( 'NRA', cTipoTS )) ) HasButton
	oTipoTS:bF3  := {|| JbF3LUpMul('NRA', oTipoTS, @cTipoTS)}

	@ 112, 232 CheckBox oChkPenden Var lChkPenden Prompt STR0031 Size 060, 008 Pixel Of oPnl; //"Emitir tudo pendente"
	On Change ( IIf(  lChkPenden , (;
	cSocio	 := Criavar( 'RD0_SIGLA', .F. ), cMoeda     := Criavar( 'CTO_MOEDA', .F. ),;
	cGetClie := Criavar( 'A1_COD'    , .F. ), cGetLoja      := Criavar( 'A1_LOJA'  , .F. ),;
	cGetCaso	 := Space( 250 )                , cContratos := Space( 250 )/*Criavar( 'NT0_COD'  , .F. )*/,;
	cGetGrup	 := Criavar( 'ACY_GRPVEN', .F. ), cExceto	 := Space( 250 )               ,;
	cEscrit	 := Criavar( 'NS7_COD'   , .F. ), cTipoDes   := Space( 250 )               ,;
	cTipoTS    := Criavar( 'NRD_COD'   , .F. ),;
	oSocio:Disable() , oMoeda:Disable() , oGetClie:Disable()  ,;
	oGetLoja:Disable()  , oGetCaso:Disable() , oContratos:Disable(),;
	oExceto:Disable(), oEscrit:Disable(), oTipoDes:Disable()  ,;
	oGetGrup:Disable(), oTipoTS:Disable()  ,oDlg:Refresh();
	), ( oSocio:Enable() , oMoeda:Enable() , oGetClie:Enable()  ,;
	oGetLoja:Enable()  , oGetCaso:Enable() , oContratos:Enable(),;
	oExceto:Enable(), oEscrit:Enable(), oTipoDes:Enable()  ,;
	oGetGrup:Enable(), oTipoTS:Enable()  ,oDlg:Refresh() ) ) )

	If lTudPend
		oChkPenden:Enable()
	Else
		oChkPenden:Disable()
	EndIf
	//Outros

	//" Faturamento Adicional "
	@ 124, 002  To  160, 225 Label STR0019 Pixel Of oPnl

	@ 140, 011 CheckBox oChkAdi Var lChkAdi Prompt STR0011 Size 040, 008 Pixel Of oPnl; //"Ativar"
	On Change (LmpDatas( oDtInAdi, oDtFinAdi, @dDtIniAdi, @dDtFinAdi, lChkAdi, lChkAdi ,1 ,oChkAdi,oChkTS,oChkDes,oChkTab,oChkHon,oChkDesF,oChkTabF ),;
	J201VldFaCs(lChkAdi,@oChkTdCaso, @lChkTdCaso, cGetClie, cGetLoja, cGetCaso,"1"))

	@ 134, 096 Say STR0012 Size 060, 008 Pixel Of oPnl //"Data Inicial"
	@ 144, 096 MsGet oDtInAdi Var dDtIniAdi Size 060, 009 Pixel Of oPnl;
	Valid IIf( dDtIniAdi > dDtFinAdi, JurMsgErro( STR0013 ), .T.) HasButton//"Data inicial não pode ser maior que data inicial."

	@ 134, 160 Say STR0014 Size 060, 008 Pixel Of oPnl //"Data Final"
	@ 144, 160 MsGet oDtFinAdi Var dDtFinAdi Size 060, 009 Pixel Of oPnl ;
	Valid IIf( dDtIniAdi > dDtFinAdi, JurMsgErro( STR0015 ), .T.) HasButton//"Data final não pode ser menor que data inicial."

	/*//"Tipo de Relatório"
	@ 127, 232 Say STR0039 Size 060, 008 Pixel Of oPnl
	@ 136, 232 MsGet oTipRel Var cTipRel Size 075, 009 Pixel Of oPnl F3 'NRJ' HasButton
	oTipRel:bF3 := {|| JbF3LookUp('NRJ', oTipRel, @cTipRel)}
	*/ //chamado 5273

	//"Situação da Pré Fatura"
	@ 127, 232 Say STR0038 Size 060, 008 Pixel Of oPnl
	//@ 145, 295 ComboBox cCbxSituac Items aCbxSituac Size 095, 010 Pixel Of oPnl

	oCbxSituac := TComboBox():New(136,232,{|u|if(PCount()>0,cCbxSituac:=u,cCbxSituac)},aCbxSituac,75,10,oPnl,,{||},,,,.T.,,,,,,,,,'cCbxSituac') //"Situação da Pré Fatura"
	cCbxSituac := aCbxSituac[2]  //"Situação da Pré Fatura"

	//"Resultado"
	@ 127, 315 Say STR0037 Size 060, 008 Pixel Of oPnl
	@ 136, 315 ComboBox cCbxResult Items aCbxResult Size 078, 010 Pixel Of oPnl

	@ 170, 011 CheckBox oChkNaoImp Var lChkNaoImp Prompt STR0040 Size 150, 008 Pixel Of oPnl //"Não imprimir observação dos casos no relátorio"

	@ 190, 011 CheckBox oChkApagar Var lChkApagar Prompt STR0041 Size 150, 008 Pixel Of oPnl //"Apagar/Substituir pré-faturas existentes neste(s) caso(s) "

	// Botoes
	Define SButton From 190, 332 Type 1 Enable Of oPnl  Action ( IIf( lOk := TudoOk( lChkAdi, lChkDes, lChkTS, lChkTab, lChkDesF, lChkHon, lChkTabF,;
	cExceto, cGetClie, cGetLoja, cGetCaso, cSocio, cMoeda, cContratos, cGetGrup, cEscrit, cTipoDes, cTipoTS, lChkPenden ), JA201end(lOk, lIsTop, aCbxResult, aCbxSituac, cRet, oGrid, cFileTMP), ) )
	Define SButton From 190, 364 Type 2 Enable Of oPnl  Action ( IIf( ApMsgYesNo( STR0042 ) ,(lOk := .F., oDlg:End() ), ) ) //"Sair ?"

	oDlg:lEscClose := .F.

	oDtInAdi:Disable()
	oDtFinAdi:Disable()

	Activate MsDialog oDlg Centered

	oGrid:Destroy()

Else

	If FindFunction("GetParAuto")
		aRetAuto	:= GetParAuto(cTestCase)
	EndIf

	cCbxSituac	:= aRetAuto[1][1]
	cCbxResult	:= aRetAuto[1][2]
	lChkAdi	:= aRetAuto[1][3]
	lChkDes	:= aRetAuto[1][4]
	lChkTS		:= aRetAuto[1][5]
	lChkTab	:= aRetAuto[1][6]
	lChkDesF	:= aRetAuto[1][7]
	lChkHon	:= aRetAuto[1][8]
	lChkTabF	:= aRetAuto[1][9]
	cExceto	:= aRetAuto[1][10]
	cGetClie	:= aRetAuto[1][11]
	cGetLoja	:= aRetAuto[1][12]
	cGetCaso	:= aRetAuto[1][13]
	cSocio		:= aRetAuto[1][14]
	cMoeda		:= aRetAuto[1][15]
	cContratos	:= aRetAuto[1][16]
	cGetGrup	:= aRetAuto[1][17]
	cEscrit	:= aRetAuto[1][18]
	cTipoDes	:= aRetAuto[1][19]
	cTipoTS	:= aRetAuto[1][20]
	lChkPenden	:= aRetAuto[1][21]

	dDtIniHon	:= Iif( Empty(aRetAuto[1][22]), dDtIniHon, aRetAuto[1][22] )
	dDtFinHon	:= Iif( Empty(aRetAuto[1][23]), dDtFinHon, aRetAuto[1][23] )

	dDtIniDes	:= Iif( Empty(aRetAuto[1][24]), dDtIniHon, aRetAuto[1][24] )
	dDtFinDes	:= Iif( Empty(aRetAuto[1][25]), dDtFinTab, aRetAuto[1][25] )
	
	dDtIniTab	:= Iif( Empty(aRetAuto[1][26]), dDtIniTab, aRetAuto[1][26] )
	dDtFinTab	:= Iif( Empty(aRetAuto[1][27]), dDtFinTab, aRetAuto[1][27] )

	dDtFinAdi	:= Iif( Empty(aRetAuto[1][28]), dDtIniTab, aRetAuto[1][28] )
	dDtIniAdi	:= Iif( Empty(aRetAuto[1][29]), dDtFinTab, aRetAuto[1][29] )


	lOk := TudoOk( lChkAdi, lChkDes, lChkTS, lChkTab, lChkDesF, lChkHon, lChkTabF, cExceto, cGetClie, cGetLoja,;
	               cGetCaso, cSocio, cMoeda, cContratos, cGetGrup, cEscrit, cTipoDes, cTipoTS, lChkPenden )

	JA201end(lOk, lIsTop, aCbxResult, aCbxSituac, cRet, oGrid, cFileTMP)

EndIf

If FILE(cFileTMP+GetDbExtension())
	If Select(cFileTMP)==0
		DbUseArea(.T.,"DBFCDX",cFileTMP,cFileTMP,.T.,.F.)
		If NetErr()
			ConOut("JURA201: Problema ao abrir tabela temporaria")
		EndIf
	EndIf
	// Grava mensagem de ultimo registro
	RecLock(cFileTMP,.T.)
	(cFileTMP)->CPRE   := "E_X_I_T_"
	(cFileTMP)->(MsUnlock())
	(cFileTMP)->(dbCloseArea())
	//ConOut("JURA201: Gravou o E_X_I_T_ no arquivo: "+cFileTMP)
EndIF

J201DelLOG()

PtRunInSession( "MAIN_THREAD", "MDISetLogOff(.T.,'"+cSession+"','"+cThreadID+"')" )

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} J201VldFaCs
Validação para emissão dos casos da fatura adicional.

@Params  lChkAdi 	 - variável lógica do checkbox da FA
		 oChkTdCaso  - Objeto do checkbox de Casos (por referência)
		 lChkTdCaso	 - variável lógica do checkbox de Casos (por referência)
		 cGetClie	 - Cliente
		 cGetLoja    - Loja
		 cGetCaso 	 - Caso
		 cOrigem	 - Campo de origem: 1 = FA;
		 								2 = Outros;

@Return  .T.

@author Luciano Pereira dos Santos
@since 15/08/12
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J201VldFaCs(lChkAdi, oChkTdCaso, lChkTdCaso, cGetClie, cGetLoja, cGetCaso, cOrigem)
Local lRet := .T.
Default cOrigem := '2'

If lChkAdi .and. (!Empty(cGetClie) .or. !Empty(cGetLoja) .or. !Empty(cGetCaso))
	oChkTdCaso:Disable()
	lChkTdCaso := .T.
ElseIf (!lChkAdi .and. cOrigem = '1') .or. (Empty(cGetClie) .and. Empty(cGetLoja) .and. Empty(cGetCaso))
	oChkTdCaso:Enable()
	lChkTdCaso := .F.
EndIf

oChkTdCaso:Refresh()

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA202WC()
Modo de edição do campo Caso de emissão de pré-fatura

@author Luciano Pereira dos Santos
@since 13/06/12
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA202WC(cGetClie, cGetLoja, cGetCaso, cContratos)
Local lRet := .T.
Local cParCaso := GetMV('MV_JCASO1',, '1')

If cParCaso == '1'
	lRet := !(Empty(cGetClie) .OR. Empty(cGetLoja))
	If !lRet
		cGetCaso := Space( 250 )
	EndIf
ElseIf cParCaso == '2' .and. !Empty(cContratos)
	cGetCaso := Space( 250 )
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA201VGCLC
Valida Grupo / Cliente / Loja e Caso

@author David Fernandes
@since 13/04/12
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA201VGCLC(cCampo, cGetGrup,  cGetClie, cGetLoja, cGetCaso)
Local lRet      := .F.
Local nCont     := 0
Local cCopyCaso := ""
Local cParCaso  := GetMV('MV_JCASO1',, '1')  // Seqüência da numeração do caso (1 - Por cliente / 2 - Independente)
Local aArea     := GetArea()

If cCampo == "Grupo"
	lRet := (Empty( cGetGrup ) .OR. ExistCpo( 'ACY', cGetGrup )) .AND. JA201VLTRA('1', cGetGrup, cGetClie, cGetLoja, cGetCaso)
ElseIf cCampo == "Cliente"
	lRet := (Empty( cGetClie ) .OR. ExistCpo( 'SA1', cGetClie ))
ElseIf cCampo == "Loja"
	If (Empty( cGetClie ) .AND. Empty( cGetLoja )) .Or. Empty( cGetLoja )
		lRet := .T.
	Else
		lRet := ExistCpo( 'SA1', cGetClie + cGetLoja ) .AND. JA201VLTRA('2', cGetGrup, cGetClie, cGetLoja, cGetCaso)

	EndIf
	If lRet .AND. !Empty(cGetClie) .AND. !Empty(cGetLoja)
		lRet := JurGetDados('NUH',1,xFilial('NUH')+cGetClie + cGetLoja,'NUH_PERFIL') == '1'
	EndIf
ElseIf cCampo == 'Caso'
	DbSelectArea("NVE")
	If !Empty(cGetCaso)
		If (len(alltrim(cGetCaso))<(TamSX3('NVE_NUMCAS')[1]))
			lRet := .F.
		Else
			aCasos := JurSToA(alltrim(cGetCaso), ";", .T.)

			For nCont := 1 to len(acasos)
				cCopyCaso := acasos[nCont]

				If Len(cCopyCaso) != TamSX3('NVE_NUMCAS')[1]
					lRet := .F.
					Exit
				Else
					If (cParCaso == '1') .Or. ((cParCaso == '2') .And. !Empty(cGetClie) .AND. !Empty(cGetLoja))
						DbSetOrder(1)
						If DbSeek(xFilial('NVE')+cGetClie+cGetLoja+cCopyCaso)
							lRet := .T.
						ElseIf (cParCaso == '2') .And. !Empty(cGetClie) .AND. !Empty(cGetLoja)
							DbSetOrder(3)
							If DbSeek(xFilial('NVE')+cCopyCaso )
								lRet := .T.
								If (Len(alltrim(cGetCaso)) <= (TamSX3('NVE_NUMCAS')[1])+1)
									cGetClie := NVE->NVE_CCLIEN
									cGetLoja := NVE->NVE_LCLIEN
								EndIf
							Else
								lRet := .F.
								Exit
							EndIf
						Else
							lRet := .F.
							Exit
						EndIf

						If (cParCaso == '2') .And. (len(alltrim(cGetCaso)) > (TamSX3('NVE_NUMCAS')[1]+1))
							DbSetOrder(3)
							If DbSeek(xFilial('NVE')+cCopyCaso )
								cGetClie := Criavar('A1_COD'  , .F. )
								cGetLoja := Criavar('A1_LOJA' , .F. )
							Else
								lRet := .F.
								Exit
							EndIf
						EndIf
					ElseIf (cParCaso == '2') .And. ((Empty(cGetClie) .AND. Empty(cGetLoja)) .OR. (!Empty(cGetClie) .AND. !Empty(cGetLoja)))
						DbSetOrder(3)
						If DbSeek(xFilial('NVE')+cCopyCaso )
							lRet := .T.
							If (Len(alltrim(cGetCaso)) <= (TamSX3('NVE_NUMCAS')[1])+1)
								cGetClie := NVE->NVE_CCLIEN
								cGetLoja := NVE->NVE_LCLIEN
							EndIf
						Else
							lRet := .F.
							Exit
						EndIf
					EndIf
				EndIf

			Next nCont

		EndIf
	Else
		lRet := .T.
	EndIf

	If !lRet
		JurMsgErro(STR0064)
	EndIf
EndIf

RestArea(aArea)

Return lRet


function JA201end(lOk, lIsTop, aCbxResult, aCbxSituac, cRet, oGrid, cFileTMP)
Local cSvSet4  := Set(4,"dd/mm/yyyy")
Local cParams  := ""
Local lRet     := .T.
Local aRet     := {}

Local lAutomato := Iif(IsBlind(),.T.,.F.)

// ------------------------
// retorna o padrão de data
// ------------------------
Set(4,cSvSet4)

If !lOk
	Return NIL
EndIf

// Conversao de alguns campos

If Type(cCbxResult) <> "N"
	cCbxResult := AllTrim( Str( aScan( aCbxResult, cCbxResult ) ) )
EndIf
If Type(cCbxSituac) <> "N"
	cCbxSituac := AllTrim( Str( aScan( aCbxSituac, cCbxSituac ) ) )
EndIf
//verifica se existem Time-Sheets com particiapante sem categoria, em positivo retorna o numero do TS para gerar o Relatório
If lChkTS
	Processa( { || aRet := JA201TsZr(cFileTMP) }, STR0043, STR0044, .F. ) //"Aguarde"###"Emitindo pré-faturas ..."
Else
	aRet := {.T., ''}
EndIF

If aRet[1]
	If !lAutomato
		Processa( { || cRet := Runproc(oGrid, cFileTMP) }, STR0043, STR0044, .F. ) //"Aguarde"###"Emitindo pré-faturas ..."
	Else
		Processa( { || cRet := Runproc(, cFileTMP) }, STR0043, STR0044, .F. ) //"Aguarde"###"Emitindo pré-faturas ..."
	EndIf
Else
	If !Empty(aRet[2])
		ApMsgStop(aRet[2])
	EndIf
	cRet := '4'
EndIF

Do case
Case cRet == '0'
	ApMsgStop( STR0046 ) //"Emissão terminada com problemas."
Case cRet == '1'
	ApMsgInfo( STR0065 ) //"Não foram encontrados dados para emissão da Pré-Fatura."
Case cRet == '2'
	ApMsgInfo( STR0045 ) //"Emissão terminada."
Case cRet == '3'
	//ApMsgInfo( STR0074 ) // "Contrato selecionado já esta sendo emitido! Verifique."
	Alert( STR0094 )  //"O contrato " / "está sendo processado por outra rotina, tente novamente em alguns instantes."
Case cRet == '4'
	// Sem msg, enviado para thread.
EndCase

FreeUsedCode()

Return lRet

//----------------------
Static Function TudoOk( lChkAdi, lChkDes, lChkTS, lChkTab, lChkDesF, lChkHon, lChkTabF, cExceto, cGetClie, cGetLoja, cGetCaso, cSocio, cMoeda, cContratos, cGetGrup, cEscrit, cTipoDes, cTipoTS, lChkPenden )
Local lRet        := .T.

If lRet .AND. (Empty(cGetClie) .Or. Empty(cGetLoja)) .and. !Empty(cGetCaso) .AND. SuperGetMV( 'MV_JCASO1',, '1' ) == "1"
	JurMsgErro(STR0063) //"Como a sequência dos códigos dos casos é por cliente, é necessário informar o cliente."
	lRet := .F.
EndIf

If lRet .AND. lChkAdi .AND. (lChkTS  .OR. lChkDes .OR. lChkTab .Or. lChkDesF .Or. lChkHon .Or. lChkTabF)
	JurMsgErro(STR0060) //Para emitir pré-fatura de fatura adicional é necessário desmarcar os outros tipos
	lRet := .F.
EndIf

If lRet .AND. !Empty( cExceto ) .AND. !Empty( cGetClie )
	JurMsgErro( STR0047 ) //"Para emissão de um cliente especifico não é permitido informar exceções"
	lRet := .F.
EndIf

If lRet .AND. !( lChkAdi .OR. lChkDes .OR. lChkTS .OR. lChkTab .Or. lChkDesF .Or. lChkHon .Or. lChkTabF)
	JurMsgErro( STR0048 ) //"Deve haver pelo menos um filtro selecionado."
	lRet := .F.
EndIf

If lRet
	If !lChkPenden
		If 	Empty(cExceto) .And. Empty(cGetClie) .And. Empty(cGetLoja) .And. Empty(cGetCaso) .And. Empty(cSocio) .And. ;
				Empty(cMoeda) .And. Empty(cContratos) .And. Empty(cGetGrup) .And. Empty(cEscrit) .And. Empty(cTipoDes) .And. Empty(cTipoTS)
			lRet := .F.
			JurMsgErro(STR0091) //"Deve haver pelo menos um campo preenchido, Verifique!"
		EndIf
	Else
		lRet := ApMsgYesNo( STR0092 ) //"Confirma a emissão das pré-faturas de TUDO PENDENTE?"
	EndIf
EndIf

Return lRet


//----------------------
Static Function RangeExpr(cRange,cExp,cType,lTop,nCpoSize)
Local aRange    := StrTokArr(cRange,';')
Local cRangeExp := ''
Local cExpIn    := ''
Local cChar
Local cExp1
Local cExp2
Local nI, nX

Default lTop     := .F.
Default cType    := 'C'
Default nCpoSize := 0

cChar := If(cType $ 'CD',"'",'')
cExp  := AllTrim(cExp)

If Subs(cExp,1,1) == '&'
	cExp := &(Subs(cExp,2))
EndIf

If !lTop .and. cType == 'D'
	cExp := 'Dtos('+cExp+')'
EndIf

For nI := 1 To Len(aRange)
	If !Empty(aRange[ni])
		aRange[ni] := Trim(aRange[ni])

		// Verificação realizada para o uso do caracter '-' em códigos de registros de tabela
		// EX.: O código do produto pode ser: '1001-1234'
		aRange[ni] := HideHifen(aRange[ni], .T.)

		nAt := At('-',aRange[ni])
		If nAt > 0
			cExp1 := Subs(aRange[ni],1,nAt-1)
			cExp2 := Subs(aRange[ni],nAt+1)

			If cType == 'D'
				cExp1 := Dtos(Ctod(cExp1))
				cExp2 := Dtos(Ctod(cExp2))
			ElseIf nCpoSize > 0
				cExp1 := PadR(cExp1+Space(nCpoSize),nCpoSize)
				cExp2 := PadR(cExp2+Space(nCpoSize),nCpoSize)
			EndIf

			If lTop
				If !Empty(cRangeExp)
					cRangeExp += ' OR '
				EndIf

				cRangeExp += cExp + ' BETWEEN ' + cChar + cExp1 + cChar + ' AND ' + cChar + cExp2 + cChar
			Else
				If !Empty(cRangeExp)
					cRangeExp += ' .OR. '
				EndIf

				cRangeExp += '(' + cExp + ' >= ' + cChar + cExp1 + cChar + ' .AND. ' + cExp + ' <= ' + cChar + cExp2 + cChar + ')'
			EndIf
		Else
			If !Empty(cExpIn)
				cExpIn += ','
			EndIf

			If nCpoSize > 0
				cExp1 := PadR(aRange[ni]+Space(nCpoSize),nCpoSize)
			Else
				cExp1 := aRange[ni]
			EndIf

			If cType == 'D'
				cExp1 := Dtos(Ctod(cExp1))
			EndIf

			// Retira a substituição do caracter '-', que foi utilizada para
			// montar a expressão
			cExp1 := HideHifen(cExp1, .F.)

			If lTop
				cExpIn += cChar + cExp1 + cChar
			Else
				cExpIn += cExp1
			EndIf
		EndIf
	EndIf
Next

If !Empty(cExpIn)
	If lTop
		If !Empty(cRangeExp)
			cRangeExp += ' OR '
		EndIf

		cRangeExp += cExp + ' IN(' + cExpIn + ')'
	Else
		If !Empty(cRangeExp)
			cRangeExp += ' .OR. '
		EndIf

		cRangeExp += '('+Iif(nCpoSize>0,'','Trim')+'('
		If !(cType $ 'CD')
			cRangeExp += 'cValToChar(' + cExp + ')'
		Else
			cRangeExp += cExp
		EndIf

		cRangeExp += ") $ '" + cExpIn + "')"
	EndIf
EndIf

If !Empty(cRangeExp)
	cRangeExp := '(' +cRangeExp + ')'
EndIf
Return cRangeExp

//----------------------
Static Function HideHifen( cExp, lConvert )
Local cChar := ''
Local cTmp := ''

Local lTransf := .F.

Local nX := 0

If lConvert

	For nX := 1 To Len(cExp)

		cChar := Subs( cExp, nX, 1 )

		If cChar == "'"
			lTransf := !lTransf
		Else
			If cChar == '-' .AND. lTransf
				cTmp += '*@*'
			Else
				cTmp += cChar
			EndIf
		EndIf

	Next nX

Else

	cTmp := StrTran( cExp, '*@*', '-' )

EndIf

Return cTmp

/*
//----------------------
Static Function LKRetMult( oLookUp, oObj, cVar )
Local oSXB     := oLookUp:GetCargo()
Local aReturns := oSXB:GetReturnFields()
Local cKey     := oLookUp:GetKey()
Local xValue   := ''
Local nI       := 0

//aEval( aReturns, { |x| xValue += Eval( & ( '{||' + x[2] + '}' ) ) } )
aEval( aReturns, { |x| xValue += Eval( & ( '{||' + x + '}' ) ) } )

cVar := AllTrim( cVar ) + AllTrim( xValue ) + ';'

oObj:Refresh()

Return NIL
*/

//----------------------
/*Static Function LKRetSimp( oLookUp, oObj, cVar )
Utilizada também no fonte JURA063

Local oSXB     := oLookUp:GetCargo()
Local aReturns := oSXB:GetReturnFields()
Local cKey     := oLookUp:GetKey()
Local xValue   := ''
Local nI       := 0

//aEval( aReturns, { |x| xValue += Eval( & ( '{||' + x[2] + '}' ) ) } )
aEval( aReturns, { |x| xValue += Eval( & ( '{||' + x + '}' ) ) } )

cVar := AllTrim( xValue )

oObj:Refresh()

Return NIL
*/
//----------------------
Function LKRetSA1( oLookUp, oObj, cCli, CLoja )
Local oSXB     := oLookUp:GetCargo()
Local aReturns := oSXB:GetReturnFields()
Local cKey     := oLookUp:GetKey()
Local xValue   := ''
Local nI       := 0

cCli := PadR(Eval(& ('{||' + aReturns[1] + '}')), Len(cCli))
cLoja := PadR(Eval(& ('{||' + aReturns[2] + '}')), Len(cLoja))

oObj:Refresh()

Return NIL

//----------------------
/*
funcao para validar o  botao do tipo de faturamento escolhido para faturamento

oDtIni obj data inicial
, oDtFin obj data final
, dDtIni data inicial
, dDtFin data final
, lTravar botao clicado
,fadic var de controle para identificar o botao faturamento adicional (1)
, oChkAd	 i,oChkTS,oChkDes,oChkTab,oChkFixo,oChkExi (objetos dos botoes)
*/

Static Function LmpDatas( oDtIni, oDtFin, dDtIni, dDtFin, lHon, lOut,fadic,oChkAdi,oChkTS,oChkDes,oChkTab,oChkHon,oChkDesF,oChkTabF )
Local dbranco :=  CToD( '  /  /  ' )
Default fadic := 0

If (!lHon .AND. !lOut)
	dDtIni := CToD( '  /  /  ' )
	dDtFin := CToD( '  /  /  ' )
	oDtIni:Refresh()
	oDtFin:Refresh()
	oDtIni:Disable()
	oDtFin:Disable()
Else
	If (lHon .OR. lOut)  .AND. Empty(dDtIni)
		dDtIni := CToD( '01/01/1900' )
		dDtFin := dDataBase
		oDtIni:Refresh()
		oDtFin:Refresh()
		oDtIni:Enable()
		oDtFin:Enable()
	EndIf
EndIf


if FAdic == 1 // Se Faturamento Adicional desabilita os outros itens

	if lChkAdi

		lChkTS	   := .F.
		lChkDes	   := .F.
		lChkTab	   := .F.
		lChkHon    := .F.
		lChkTabF   := .F.
		lChkDesF   := .F.

		oDtIniHon:Disable()
		oDtFinHon:Disable()
		oDtIniDes:Disable()
		oDtFinDes:Disable()
		oDtInitab:Disable()
		oDtFinTab:Disable()

		dDtFinDes  := dBranco
		dDtFinHon  := dBranco
		dDtFinTab  := dBranco

		dDtIniDes  := dBranco
		dDtIniHon  := dBranco
		dDtIniTab  := dBranco

	endif

else  //Se for outros faturamento desmarca o fat adicional

	if 	lChkTS  .or. lChkDes .or. lChkTab .or. 	lChkHon  .or. lChkDesF .or. lChkTabF
		lChkAdi	   := .F.
		oDtInAdi:Disable()
		oDtFinadi:Disable()
		dDtFinAdi  := dBranco
		dDtIniAdi  := dBranco
	endif

endif

oChkTS:Refresh()
oChkDes:Refresh()
oChkTab:Refresh()
oChkAdi:Refresh()
oChkHon:Refresh()
oChkDesF:Refresh()
oChkTabF:Refresh()

oDtFinDes:Refresh()
oDtFinTab:Refresh()
oDtFinAdi:Refresh()
oDtFinHon:Refresh()

oDtIniDes:Refresh()
oDtIniTab:Refresh()
oDtInAdi:Refresh()
oDtIniHon:Refresh()

Return NIL


//----------------------
Static Function Runproc(oGrid, cFileTMP)
Local cRet		:= "0"//0 - problemas na emissão; 1 - não encontrou dados para emissão; 2 - emitida com exito; 3 - Thread
Local aResult 	:= aResult := {.T., ""}
Local cTipo   	:= "1"
Local aArea  	:= GetArea()
Local cCPreFt 	:= "0"
Local cTpDesp	:= ""
Local nCodThread
Local aContr	:= {}
Local lIsTop	:= .T.
Local cCodPart	:= IIf( !Empty(cSocio) .And. ExistCPO( 'RD0', cSocio, 9), AllTrim(JurGetDados('RD0',9,xFilial('RD0')+cSocio,'RD0_CODIGO' )), '')
Local dDtEmit
Local aRet	    := {}
Local lRet      := .T.


If Valtype(aRet := JURA203G( 'FT', Date(), 'FATEMI'  )) = "A"
	If aRet[2] == .T.
		dDtEmit := aRet[1]
	Else
		lRet := aRet[2]
		cRet := "0"
	EndIf
Else
	dDtEmit := JURA203G( 'FT', Date(), 'FATEMI'  )
EndIf

If lRet

#IFDEF TOP
	lIsTop := .T.
#ELSE
	lIsTop := .F.
#ENDIF

ProcRegua( 0 )
IncProc()
IncProc()
IncProc()
IncProc()
IncProc()

oParams := TJPREFATPARAM():New()
oParams:SetCodUser(__CUSERID)

cTpDesp  := RangeExpr( cTipoDes, 'NRD_COD'        , 'C', lIsTop, 0 )
cTpDesp   := IIf( Empty( cTpDesp ), cTpDesp, StrTran( SubStr( cTpDesp, At( 'IN(', cTpDesp ) + 2 ), '))', ')'  ) )

oParams:SetFltrHH	(	lChkTS  	) // Honorários Por Hora
oParams:SetFltrHO	(	lChkHon		) // Honorários Outros Tipos
oParams:SetDIniH	(	dDtIniHon	) // Referência Inicial de Honorários
oParams:SetDFinH	(	dDtFinHon	) // Referêncis Final   de Honorários

oParams:SetFltrDH	(	lChkDes		) // Despesas de Faturamento Por hora
oParams:SetFltrDO	(	lChkDesF	) // Despesas de Outros Tipos
oParams:SetDIniD	(	dDtIniDes	) // Referência Inicial de Despesas
oParams:SetDFinD	(	dDtFinDes	) // Referêncis Final   de Despesas

oParams:SetFltrTH	(	lChkTab		) // Serviços Tabelados de Faturamento Por hora
oParams:SetFltrTO	(	lChkTabF	) // Serviços Tabelados de Outros Tipos
oParams:SetDIniT	(	dDtIniTab	) // Referência Inicial de Serviços Tabelados
oParams:SetDFinT	(	dDtFinTab	) // Referêncis Final   de Serviços Tabelados

oParams:SetFltrFA	(	lChkAdi		)
oParams:SetDInIFA	(	dDtIniAdi	)
oParams:SetDFinFA	(	dDtFinAdi	)

oParams:SetSocio	(	cCodPart	)
oParams:SetMoeda	(	cMoeda		)
oParams:SetContrato	(	cContratos	)
oParams:SetTDContr	(	lChkTdCont	)
oParams:SetGrpCli	(	cGetGrup	)
oParams:SetCliente	(	cGetClie	)
oParams:SetLoja		(	cGetLoja	)
oParams:SetCasos	(	cGetCaso	)
oParams:SetTDCasos	(	lChkTdCaso	)
oParams:SetExceto	(	cExceto		)
oParams:SetEScrit	(	cEscrit		)
oParams:SetTipoDP	(	cTpDesp	)
oParams:SetTipoHon	(	cTipoTS		)
oParams:SetChkPend	(	lChkPenden	)
oParams:SetTipRel	(	cTipRel		)
oParams:SetChkApaga(	lChkApagar	)
oParams:SetSituac	(	cCbxSituac	)

oParams:SetTpExec	(	cTipo		)
oParams:SetDEmi		(	dDtEmit		)
oParams:SetPreFat	(	cCPreFt		)

oParams:SetNameFunction("JA201AEmi")

aContr := oParams:LockContratos()
If Empty(aContr[2])
	cRet := "1" // "Não foram encontrados dados para emissão da Pré-Fatura."
Else

	If aContr[1] .And. J201LockContrLocal( oParams, cFileTMP, aContr[2] )

		oParams:UnLockContratos() // Libero novamente pois a JA201AEmi irá "lockar".
		// (Isto é necessário para saber se o lock já foi feito e ser liberado ao termino da emissão da 201A).
		If FILE(cFileTMP+GetDbExtension())
			If Select(cFileTMP)==0
				DbUseArea(.T.,"DBFCDX",cFileTMP,cFileTMP,.T.,.F.)
				If NetErr()
					ConOut("Runproc: Problema ao abrir tabela temporaria")
				EndIf
			EndIF

			// Grava o registro desta pré
			RecLock(cFileTMP,.T.)
			(cFileTMP)->TIPO   := cCbxResult
			(cFileTMP)->STATUS := "2" // Pendente
			(cFileTMP)->NAOIMP := lChkNaoImp
			(cFileTMP)->TSZERO := .F.
			(cFileTMP)->(MsUnlock())
			(cFileTMP)->(dbCommitAll())

			nCodThread := (cFileTMP)->(Recno())

			oParams:SetIsThread(THREAD)
			If !THREAD

				aResult := JA201AEmi(oParams:Serialize(), cFileTMP, cCbxResult, nCodThread)
				If !aResult[1]
					If !aResult[2] == "JA201AEmi: Empty"
						cRet := "0"  //0 - problemas na emissão; 1 - não encontrou dados para emissão; 2 - emitida com exito; 3 - Contrato já emitindo
						JurMsgErro(aResult[2])
					else
						cRet := "1"  //0 - problemas na emissão; 1 - não encontrou dados para emissão; 2 - emitida com exito; 3 - Contrato já emitindo
					EndIf
				Else
					cRet := "2"  //0 - problemas na emissão; 1 - não encontrou dados para emissão; 2 - emitida com exito; 3 - Contrato já emitindo
					While __lSX8
						ConfirmSX8()
					EndDo
				EndIf

			Else
				If GetVersao(.F.) == "11" // Para a versão 11 o parametro deve ser um array.
					oGrid:Go( {oParams:Serialize(), cFileTMP, cCbxResult, nCodThread } )
				Else
					oGrid:Go( oParams:Serialize(), cFileTMP, cCbxResult, nCodThread )
				EndIf
				cRet := "4"  //0 - problemas na emissão; 1 - não encontrou dados para emissão; 2 - emitida com exito; 3 - Contrato já emitindo
			EndIf

		EndIf
	Else
		cRet := "3" // "Contrato selecionado já esta sendo emitido! Verifique."
	EndIf
EndIF
EndIf
RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA201VLTRA()
Rotina de validação e preenchimento dos campos Grupo,Cliente,Loja e Caso na tela de transferência

@Param    cTipo   Tipo da Ação: 1 = Grupo / 2 = Cliente/Loja / 3 = Caso

@author Jacques Alves Xavier
@since 25/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA201VLTRA(cTipo, cGetGrup, cGetClie, cGetLoja, cGetCaso)
Local lRet  := .T.
Local cCaso := GETMV('MV_JCASO1')

If cTipo == '1' .And. !Empty(cGetGrup)
	lRet := ExistCPO( 'ACY', cGetGrup ) .Or. Vazio()
	If lRet
		cGetClie := Criavar( 'NX0_CCLIEN' )
		cGetLoja := Criavar( 'NX0_CLOJA' )
		cGetCaso := Criavar( 'NX2_CCASO' )
	EndIf
EndIf

If cTipo == '2' .And. !Empty(cGetClie) .And. !Empty(cGetLoja)
	lRet := ExistCPO( 'SA1', cGetClie + cGetLoja) .Or. (Empty(cGetClie) .And. Empty(cGetLoja) )
	If lRet
		cGetGrup := JurGetDados('SA1',1,xFilial('SA1')+cGetClie+cGetLoja,'A1_GRPVEN')
	EndIf
EndIf

If cTipo == '3' .And. !Empty(cGetCaso)
	If cCaso == '1' .And. !Empty(cGetClie) .And. !Empty(cGetLoja)
		lRet := ExistCPO( 'NVE', cGetClie + cGetLoja + cGetCaso)
	ElseIf cCaso == '2'
		lRet := ExistCPO( 'NVE', cGetCaso,3)
		If lRet
			cGetGrup := JurGetDados('NVE',3,xFilial('NVE')+cGetCaso,'NVE_CGRPCL')
			cGetClie := JurGetDados('NVE',3,xFilial('NVE')+cGetCaso,'NVE_CCLIEN')
			cGetLoja := JurGetDados('NVE',3,xFilial('NVE')+cGetCaso,'NVE_LCLIEN')
		EndIf
	Else
		lRet := .F.
		cGetCaso := Criavar( 'NX2_CCASO' )
		JurMsgErro(STR0054) // "Preencher corretamente as informações"
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA202F3
Rotina genérica para pesquisa de Cliente/Loja e Caso

@Param   cTipo      Indica qual o tipo de pesquisa: 1 = Cliente e Loja / 2 = Caso
@Param   cGetGrup   Código do grupo para o filtro
@Param   cGetClie   Código do cliente para o filtro
@Param   cGetLoja   Código da loja para o filtro

@author Jacques Alves Xavier
@since 24/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA201F3(cTipo)
Local cRet := "@#@#"

If cTipo == '1'
	cRet := IIF(Empty(cGetGrup), "@#@#", "@#SA1->A1_GRPVEN == '" + cGetGrup + "'@#")
Else
	IF !Empty(cGetClie) .And. !Empty(cGetLoja)
		cRet := "@#NVE->NVE_CCLIEN == '" + cGetClie + "' .And. NVE->NVE_LCLIEN == '" + cGetLoja + "' @#"
	EndIf
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J203MvRela
Função utilizada para mover o relatório da pasta do crystal para a pasta do faturamento.

OBS Configurar o crysini.ini com a pasta spool do protheus
"EXPORT=C:\SigaJuri\Protheus_Data\spool"

@author Felipe Bonvicini Conti
@since 16/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J201MvRela(cArquivo, cPreFt)
Local cPastaCry  := SuperGetMV("MV_JCRYPAS",,"")
Local cPastaDest := J201GetPFat(cPreFt) //SuperGetMV("MV_JPASPRE",,"")
Local nVezes     := 0
Local lArqGerado := .F.
Local cRootIni   := GetSrvProfString( "RootPath", "" )

cPastaCry := IIf(Left(cPastaCry, 1 ) == '\', cPastaCry, "\" + cPastaCry)
cPastaCry := IIf(Right(cPastaCry, 1) == '\', cPastaCry, cPastaCry + "\")

If ExistDir(cRootIni+cPastaCry)
	ConOut("JURA201: - Exist Orig Root+Pasta -  " + cRootIni+cPastaCry  )
	cPastaCry := cRootIni+cPastaCry
	If ExistDir(cRootIni+cPastaDest)
		cPastaDest := cRootIni+cPastaDest
	Else
		MakeDir( cRootIni+cPastaDest )
	EndIf
	ConOut("JURA201: - Exist Dest Root+Pasta -  " + cRootIni+cPastaDest  )
ElseIf ExistDir(cPastaCry)
	ConOut("JURA201: - Exist Orig Pasta -  " + cPastaCry  )
	cPastaCry := cPastaCry
	If ExistDir(cPastaDest)
		cPastaDest := cPastaDest
	Else
		MakeDir( cPastaDest )
	EndIF
	ConOut("JURA201: - Exist Dest Pasta -  " + cPastaDest  )
EndIf

While !lArqGerado .AND. nVezes <= 10
	ConOut("JURA201: - Gerar Arquivo: " + cPastaCry + cArquivo )
	lArqGerado := File( cPastaCry + cArquivo, 0, .T.)  //nome arquivo, local de pesquisa: 0 -indicado pelo nome / 1 - appserver / 2 - local, .T. - pesquisa mínusculo / .F. - como foi digitado
	if !lArqGerado
		Sleep(5000)
		nVezes += 1
	EndIf
EndDo


if lArqGerado
	ConOut("JURA201: __COPYFILE - " + cPastaCry + cArquivo + " -> " + cPastaDest + cArquivo )
	If File(cPastaDest + cArquivo)
		FErase(cPastaDest + cArquivo)
	EndIf
	If __COPYFILE( cPastaCry + cArquivo , cPastaDest + cArquivo )
		FErase( cPastaCry + cArquivo )
	EndIF
Else
	ConOut("JURA201: " + STR0055 + " - " + cPastaCry + cArquivo)
	JurMsgErro(STR0055 + " - " + GetSrvProfString("RootPath","")+cPastaCry + cArquivo) //"Arquivo não localizado em:"
EndIf

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} JA201Casos
Função utilizada para buscar os demais casos existentes no contrato
e os casos dos contratos da junção, retornando filtro em String Sql para
ser usada com subQuery.

@param      cCaso       Código do caso
@param      cCasoCl     Código do cleinte do caso
@param      cCasoLj     Código da loja do caso
@param		lGenQuery	.T. = casos/(cliente+loja+casos) do contrato e/ou contratos da junção concatenados por ';'
						.F. = Query com os casos/(cliente+loja+casos) do contrato e/ou contratos da junção

@param		cMvJcaso	"1" = Retorna os casos do contrato e/ou contratos da junção
						"2" = Retorna a chave (cliente+loja+casos) do contrato e/ou contratos da junção


@author Luciano Pereira dos Santos
@since 03/02/11
@version 1.1
/*/
//-------------------------------------------------------------------

Function JA201Casos(cCaso,cCasoCl,cCasoLj,lGenQuery, cMvJcaso)
Local cAliasQry   := ""
Local cCasosRet   := ""
Local cQuery      := ""
Local cCasos      := ""
Local aValid      := {}
Local aAux        := {}
Local nCont       := 1

Default lGenQuery := .F.
Default cMvJcaso  := "1"

cCasos := alltrim(StrTran(cCaso, "'", ""))
cCasos := alltrim(StrTran(cCasos, ",", ";"))

If !Empty(cCaso)

	aAux := Str2Arr(cCasos,";")

	For nCont := 1 To Len(aAux)

		If Len(aAux[nCont]) == TamSX3('NVE_NUMCAS')[1]
			aAdd(aValid,aAux[nCont])
		EndIf

	Next nCont

	cCasos := ""

	For nCont := 1 To Len(aValid)

		cCasos += IIf(Empty(cCasos),"",";") + aValid[nCont]

	Next nCont

	cCasos := FormatIn(cCasos,";")

EndIf

If !Empty(cCasos) .or. !Empty(cCasoCl)

	If cMvJcaso == "1"
		cQuery := " SELECT DISTINCT NUT.NUT_CCLIEN||NUT.NUT_CLOJA||NUT.NUT_CCASO "+CRLF
	ElseIf cMvJcaso == "2"
		cQuery := " SELECT DISTINCT NUT.NUT_CCASO "+CRLF
	EndIF
	cQuery +=    " FROM " + RetSqlName("NUT") + " NUT "+CRLF
	/*cQuery +=    " WHERE EXISTS (SELECT '1' "+CRLF */
	cQuery +=    " WHERE EXISTS (SELECT NW3a.R_E_C_N_O_ "+CRLF
	cQuery +=                    " FROM " + RetSqlName("NW3") + " NW3a "+CRLF
	cQuery +=                    " WHERE EXISTS (SELECT NUTa.R_E_C_N_O_ "+CRLF
	cQuery +=                                    " FROM " + RetSqlName("NUT") + " NUTa, " + RetSqlName("NW3") + " NW3b "+CRLF
	cQuery +=                                      " WHERE NUTa.NUT_FILIAL = '" + xFilial("NUT") + "' "+CRLF
	If !Empty(cCasos)
		cQuery +=                                    " AND NUTa.NUT_CCASO IN " + cCasos + CRLF
	EndIf
	If !Empty(cCasoCl)
		cQuery +=                                    " AND NUTa.NUT_CCLIEN = '" + cCasoCl + "' "+CRLF
		If !Empty(cCasoLj)
			cQuery +=                                " AND NUTa.NUT_CLOJA = '" + cCasoLj + "' "+CRLF
		EndIf
	EndIf
	cQuery +=                                      " AND NUTa.D_E_L_E_T_ = ' ' "+CRLF
	cQuery +=                                      " AND NUTa.NUT_CCONTR = NW3b.NW3_CCONTR "+CRLF
	cQuery +=                                      " AND NW3b.D_E_L_E_T_ = ' ' "+CRLF
	cQuery +=                                      " AND NW3b.NW3_FILIAL = '" + xFilial("NW3") + "' "+CRLF
	cQuery +=                                      " AND NW3b.NW3_CJCONT = NW3a.NW3_CJCONT) "+CRLF
	cQuery +=                      " AND NW3a.D_E_L_E_T_ = ' ' "+CRLF
	cQuery +=                      " AND NW3a.NW3_FILIAL = '" + xFilial("NW3") + "' "+CRLF
	cQuery +=                      " AND NW3a.NW3_CCONTR = NUT.NUT_CCONTR) "+CRLF
	/*cQuery +=       " OR EXISTS (SELECT '1' "+CRLF */
	cQuery +=       " OR EXISTS (SELECT NUTb.R_E_C_N_O_ "+CRLF
	cQuery +=                    " FROM " + RetSqlName("NUT") + " NUTb "+CRLF
	cQuery +=                    " WHERE NUTb.NUT_FILIAL = '" + xFilial("NUT") + "' "+CRLF
	If !Empty(cCasos)
		cQuery +=                  " AND NUTb.NUT_CCASO IN "+ cCasos + CRLF
	EndIf
	If !Empty(cCasoCl)
		cQuery +=                  " AND NUTb.NUT_CCLIEN = '" + cCasoCl + "' "+CRLF
		If !Empty(cCasoLj)
			cQuery +=              " AND NUTb.NUT_CLOJA = '" + cCasoLj + "' "+CRLF
		EndIf
	EndIf
	cQuery +=                      " AND NUTb.D_E_L_E_T_ = ' ' "+CRLF
	cQuery +=                      " AND NUTb.NUT_CCONTR = NUT.NUT_CCONTR) "+CRLF
	cQuery +=      " AND NUT.D_E_L_E_T_ = ' ' "+CRLF
	cQuery +=      " AND NUT.NUT_FILIAL = '" + xFilial("NUT") + "' "+CRLF

Else
	cQuery :="' '"
EndIf

If lGenQuery
	cAliasQry := GetNextAlias()
	cCasosRet := ""

	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)

	While !(cAliasQry)->( Eof() )

		cCasosRet += IIf(Empty(cCasosRet),"",";") + AllTrim((cAliasQry)->NUT_CCASO)

		(cAliasQry)->( dbSkip() )
	EndDo

	(cAliasQry)->( dbCloseArea() )
EndIf

Return IIf(lGenQuery,cCasosRet,cQuery)


//-------------------------------------------------------------------
/*/{Protheus.doc} JA201Contr
Função utilizada para buscar os contratos pertencentes a junção,
e se não existir
retornando um filtro em string Sql para ser usada como subquery

@param  	cContrato  	Código do contrato

@author Juliana Iwayama Velho
@since 14/02/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA201Contr(cContrato)
Local cQuery     := " "

If !Empty(cContrato)
	cQuery := " SELECT DISTINCT NT0.NT0_COD "+CRLF
	cQuery +=    " FROM "+ RetSqlName("NT0") + " NT0 "+CRLF
	cQuery +=    " INNER JOIN "+ RetSqlName("NW3") +" NW3 ON (NW3.NW3_FILIAL = '" + xFilial("NUT") + "' AND "+CRLF
	cQuery +=                                               " NW3.NW3_CCONTR = NT0.NT0_COD AND "+CRLF
	cQuery +=                                               " NW3.D_E_L_E_T_ = ' ') "+CRLF
	cQuery +=    " INNER JOIN "+ RetSqlName("NW3")+" NW3a ON (NW3a.NW3_FILIAL = '" + xFilial("NUT") + "' AND "+CRLF
	cQuery +=                                               " NW3a.NW3_CCONTR = '" +cContrato+ "' AND "+CRLF
	cQuery +=                                               " NW3a.NW3_CJCONT = NW3.NW3_CJCONT AND "+CRLF
	cQuery +=                                               " NW3a.D_E_L_E_T_ = ' ') "+CRLF
	cQuery +=    " WHERE NT0.NT0_FILIAL = '" + xFilial("NT0") + "' "+CRLF
	cQuery +=      " AND NT0.D_E_L_E_T_ = ' ' "+CRLF
Else
	cQuery := "' '"

EndIf

return (cQuery)


//-------------------------------------------------------------------
/*/{Protheus.doc} JA201VLC()
Função utilizada validação do preenchimento dos campos contrato, caso,
cliente e loja na tela de emissão de pré-fatura.

@author Luciano Pereira dos Santos
@since 16/02/11
@version 1.0
/*/
//-------------------------------------------------------------------


Static Function JA201VLC()
Local lret := .T.

IF(!Empty( cGetClie ) .OR. !Empty( cGetLoja ) .OR. !Empty( cGetCaso ))
	cContratos := Space( 250 )//Criavar( 'NT0_COD'   , .F. )
	lChkTdCont := .F.
	oContratos:Disable()
	oChkTdCont:Disable()
Else
	oContratos:Enable()
	oChkTdCont:Enable()
	oContratos:Refresh()
	oChkTdCont:Refresh()
EndIf

IF Empty( cGetClie )
	cGetLoja := Criavar( 'A1_LOJA'    , .F. )
	oGetLoja:Refresh()
EndIf

IF(!Empty(cContratos))
	cGetCaso := Space( 240 )
	cGetClie := Criavar( 'A1_COD'    , .F. )
	cGetLoja := Criavar( 'A1_LOJA'    , .F. )
	lChkTdCaso:= .F.
	oGetCaso:Disable()
	oGetClie:Disable()
	oGetLoja:Disable()
	oChkTdCaso:Disable()
Else
	oGetCaso:Enable()
	oGetClie:Enable()
	oGetLoja:Enable()
	oGetCaso:Refresh()
	oGetClie:Refresh()
	oGetLoja:Refresh()
	oChkTdCaso:Enable()
EndIF

Return (lret)


//-------------------------------------------------------------------
/*/{Protheus.doc} JA201CntCs(cContr)
Função utilizada para buscar os casos do contrato fornecido,
retornando um filtro em string Sql para ser usada como subquery

@param  	cContr   Código do contrato

@author Luciano Pereira dos Santos
@since 28/02/11
@version 1.1
/*/
//-------------------------------------------------------------------
Function JA201CntCs(cContr)
Local cQuery     := ""

If !Empty(cContr)
	cQuery := " SELECT DISTINCT NUT.NUT_CCASO  "+CRLF
	cQuery += "		FROM " + RetSqlName("NUT") + " NUT "+CRLF
	cQuery += "		WHERE NUT.NUT_CCONTR IN (SELECT NW3.NW3_CCONTR "+CRLF
	cQuery += "									FROM " + RetSqlName("NW3") + " NW3 "+CRLF
	cQuery += "									WHERE NW3_CJCONT IN (SELECT NW3_CJCONT "+CRLF
	cQuery += "															FROM " + RetSqlName("NW3") + " NW3 "+CRLF
	cQuery += "															WHERE NW3.NW3_CCONTR ='" + cContr +"' "+CRLF
	cQuery += "															AND NW3.D_E_L_E_T_=' ' "+CRLF
	cQuery += "															AND NW3.NW3_FILIAL = '" + xFilial("NW3") + "' ) "+CRLF
	cQuery += "									AND NW3.D_E_L_E_T_ = ' ' "+CRLF
	cQuery += "									AND NW3.NW3_FILIAL = '" + xFilial("NW3") + "') "+CRLF
	cQuery += "		OR NUT.NUT_CCONTR = '" + cContr + "' "+CRLF
	cQuery += "		AND NUT.D_E_L_E_T_= ' ' "+CRLF
	cQuery += " 	AND NUT.NUT_FILIAL ='" + xFilial("NUT") + "' "+CRLF
Else
	cQuery := "' '"

EndIf

Return (cQuery)

//-------------------------------------------------------------------
/*/{Protheus.doc} JA201TsZr()
Função utilizada para verificar se existem Time Sheets com participante sem valor de honrário
e emitir relatório desse participantes.
@param  	cFileTMP  Alias da tambela temporaria de emissão do relatorio em thread


@author Luciano Pereira dos Santos
@since 28/02/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA201TsZr(cFileTMP)
Local aRet       := {.T., ''}
Local lRet       := .T.
Local cTipo      := "1"
Local aArea      := GetArea()
Local cQryRes    := GetNextAlias()
Local cQuery     := ""
Local cTpDesp    := ""
Local lIsTop     := .T.
Local cCodPart   := IIf(!Empty(cSocio) .And. ExistCPO( 'RD0', cSocio, 9), AllTrim(JurGetDados('RD0',9,xFilial('RD0')+cSocio,'RD0_CODIGO' )), '')
Local dDtEmit    := Date()
Local cCodPre    := ""
Local cNVVCOD    := ""
Local cNW2COD    := ""
Local cNT0COD    := ""
Local cNT0CRELAT := ""
Local cNVECCLIEN := ""
Local cNVELCLIEN := ""
Local cNVENUMCAS := ""
Local cTEMTS     := ""
Local cTEMLT     := ""
Local cTEMDP     := ""
Local cTEMFX     := ""
Local cTEMFA     := ""
Local nCount     := 0
Local lFirstApag := .T.
Local cCodFixo   := ""


If Valtype(aDtEmit := JURA203G( 'FT', Date(), 'FATEMI'  )) = "A"
	If aDtEmit[2]
		dDtEmit := aDtEmit[1]
	Else
		lRet := aDtEmit[2]
	EndIf
Else
	dDtEmit := JURA203G( 'FT', Date(), 'FATEMI'  )
EndIf

If lRet

	#IFDEF TOP
		lIsTop := .T.
	#ELSE
		lIsTop := .F.
	#ENDIF

	ProcRegua( 0 )
	IncProc()

	oParams := TJPREFATPARAM():New()
	oParams:SetCodUser(__CUSERID)

	cTpDesp  := RangeExpr( cTipoDes, 'NRD_COD' , 'C', lIsTop, 0 )
	cTpDesp   := IIf( Empty( cTpDesp ), cTpDesp, StrTran( SubStr( cTpDesp, At( 'IN(', cTpDesp ) + 2 ), '))', ')'  ) )

	oParams:SetFltrHH( lChkTS  ) // Honorários Por Hora
	oParams:SetFltrHO(.F.) // Honorários Outros Tipos
	oParams:SetDIniH( dDtIniHon	) // Referência Inicial de Honorários
	oParams:SetDFinH( dDtFinHon	) // Referêncis Final   de Honorários

	oParams:SetFltrDH(.F.) // Despesas de Faturamento Por hora
	oParams:SetFltrDO(.F.) // Despesas de Outros Tipos
	oParams:SetDIniD( dDtIniDes	) // Referência Inicial de Despesas
	oParams:SetDFinD( dDtFinDes	) // Referêncis Final   de Despesas

	oParams:SetFltrTH(.F.) // Serviços Tabelados de Faturamento Por hora
	oParams:SetFltrTO(.F.) // Serviços Tabelados de Outros Tipos
	oParams:SetDIniT( dDtIniTab ) // Referência Inicial de Serviços Tabelados
	oParams:SetDFinT( dDtFinTab ) // Referêncis Final   de Serviços Tabelados

	oParams:SetFltrFA(.F.)
	oParams:SetDInIFA( dDtIniAdi )
	oParams:SetDFinFA( dDtFinAdi )

	oParams:SetSocio( cCodPart)
	oParams:SetMoeda( cMoeda)
	oParams:SetContrato( cContratos	)
	oParams:SetTDContr( lChkTdCont	)
	oParams:SetGrpCli( cGetGrup	)
	oParams:SetCliente( cGetClie	)
	oParams:SetLoja( cGetLoja )
	oParams:SetCasos( cGetCaso )
	oParams:SetTDCasos( lChkTdCaso )
	oParams:SetExceto( cExceto )
	oParams:SetEScrit( cEscrit )
	oParams:SetTipoDP( cTpDesp )
	oParams:SetTipoHon( cTipoTS )
	oParams:SetChkPend( lChkPenden )
	oParams:SetTipRel( cTipRel )
	oParams:SetChkApaga( lChkApagar )
	oParams:SetSituac( "1" ) //conferencia

	oParams:SetTpExec( cTipo )
	oParams:SetDEmi( dDtEmit )

	oParams:SetTsZero(.T.)
	oParams:SetNameFunction("JA201AEmi")

	aRet := oParams:LockContratos()

	If aRet[1]
		cQuery := " SELECT A.NVV_COD,"
		cQuery +=        " A.NW2_COD,"
		cQuery +=        " A.NT0_COD,"
		cQuery +=        " A.NT0_CRELAT,"
		cQuery +=        " A.NVE_CCLIEN,"
		cQuery +=        " A.NVE_LCLIEN,"
		cQuery +=        " A.NVE_NUMCAS,"
		cQuery +=        " MIN(A.TEMTS) TEMTS,"
		cQuery +=        " MIN(A.TEMLT) TEMLT,"
		cQuery +=        " MIN(A.TEMDP) TEMDP,"
		cQuery +=        " MIN(A.TEMFX) TEMFX,"
		cQuery +=        " MIN(A.TEMFA) TEMFA,"
		cQuery +=        " A.SEPARA "+CRLF
		cQuery +=  " FROM ( "+oParams:GetQueryPre() + " ) A"
		cQuery +=  " GROUP BY A.NVV_COD,"
		cQuery +=           " A.NW2_COD,"
		cQuery +=           " A.NT0_COD,"
		cQuery +=           " A.NT0_CRELAT,"
		cQuery +=           " A.NVE_CCLIEN,"
		cQuery +=           " A.NVE_LCLIEN,"
		cQuery +=           " A.NVE_NUMCAS,"
		cQuery +=           " A.SEPARA "
		cQuery += " ORDER BY A.NVV_COD,"
		cQuery +=           " A.NW2_COD,"
		cQuery +=           " A.SEPARA DESC,"
		cQuery +=           " A.NT0_COD,"
		cQuery +=           " A.NT0_CRELAT,"
		cQuery +=           " A.NVE_CCLIEN,"
		cQuery +=           " A.NVE_LCLIEN,"
		cQuery +=           " A.NVE_NUMCAS"

		cQuery := ChangeQuery(cQuery, .F.)

		dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )

		If !(cQryRes)->(EOF()) .And. !ApMsgYesNo( STR0072 ) //"Existem participantes sem valor na tabela de honorário, deseja continuar a emitir a(s) pré-fatura(s)?"
			IncProc(STR0104) //"Gerando o relatório relatório..."

			cFileTMP := AllTrim( cFileTMP )
			If Select(cFileTMP)==0
				DbUseArea(.T.,,cFileTMP,cFileTMP,.T.,.F.)
				If NetErr()
					ConOut("JA201AEmi: Problema ao abrir tabela temporaria")
				EndIf
			EndIf

			While aRet[1] .And. !(cQryRes)->(EOF())

				oParams:PtInternal(STR0027 +" "+(cQryRes)->NT0_COD)

				lAguarda := .T.
				nVezes   := 0

				While lAguarda .and. nVezes <= 2000

					lAguarda := J201AWaitDel("JA201AEmi: Erasing")
					If !lAguarda

						oParams:PtInternal("Erasing")
						aRet := JA201JApag( oParams, ;
							(cQryRes)->NVV_COD, ;
							(cQryRes)->NW2_COD, ;
							(cQryRes)->NT0_COD, ;
							(cQryRes)->NVE_CCLIEN, ;
							(cQryRes)->NVE_LCLIEN, ;
							(cQryRes)->NVE_NUMCAS,  ;
							Alltrim((cQryRes)->TEMTS),; //Tratamento para banco POSTGRES
						Alltrim((cQryRes)->TEMLT),;
							Alltrim((cQryRes)->TEMDP),;
							Alltrim((cQryRes)->TEMFX),;
							Alltrim((cQryRes)->TEMFA),;
							cCodPre,;
							STR0034 ) // #Cancelamento por emissão de pré-fatura
						oParams:PtInternal("Working")

					Else
						If nVezes == 0 .And. lFirstApag
							oParams:EventInsert(1, STR0100) // "Aguardando outras emissões de pré-faturas terminarem de substituir prés antigas."
							lFirstApag := .F.
						EndIf
						oParams:PtInternal("Waiting erase ("+Str(nVezes)+")")
						Sleep(10)
						nVezes++
					EndIf
				EndDo

				If nVezes == 2000
					aRet := {.F., "JA201AEmi: JA201JApag - "+STR0101+"."}
					oParams:EventInsert(1, STR0101, 2) // "Tempo de espera por outras emissões de pré-faturas foi esgotado! Favor Gerar novamente"
				EndIF

				If aRet[1]
					If nCount == 0
						//Pega o primeiro numero de Pre Fatura

						BeginTran() // MUDANÇA NO CONTROLE DE TRANSAÇÕES

							cCodPre := JurGetNum("NX0", "NX0_COD")
						EndIf

						// Se não forem:
						//		Casos do mesmo Contrato
						//		ou
						//		Contratos da mesma Junção
						//		ou
						//		Casos da mesma Fatura Adicional
						If nCount > 0
							If 	aRet[1].AND. ;
									!(;
									(	Empty(cNVVCOD) .AND. Empty(cNW2COD)	.AND. ;
									(cNVVCOD		== (cQryRes)->NVV_COD   ) .AND. ;
									(cNW2COD		== (cQryRes)->NW2_COD   ) .AND. ;
									(cNT0COD		== (cQryRes)->NT0_COD   ) .AND. ;
									(cNT0CRELAT		== (cQryRes)->NT0_CRELAT) .AND. ;
									(cNVECCLIEN		== (cQryRes)->NVE_CCLIEN) .AND. ;
									(cNVELCLIEN		== (cQryRes)->NVE_LCLIEN) ;
									) ;
									.OR.;
									(	Empty(cNVVCOD) .AND. !Empty(cNW2COD)	.AND.;
									(cNW2COD		== (cQryRes)->NW2_COD ) ;
									) ;
									.OR.;
									(	;
									(cNT0COD		== (cQryRes)->NT0_COD   ) .AND. ;
									(	Empty(cNVVCOD) .OR.;
									( cNVVCOD = (cQryRes)->NVV_COD )  ;
									);
									);
									) .OR.;
									((cQryRes)->SEPARA == '1')

								If !Empty(cNW2COD)
									cNT0COD := ""
								EndIf

								If aRet[1]
									oParams:PtInternal(STR0044) //"Emitindo pré-faturas ..."
									aRet    := JA201CEmi(oParams, cCodPre, cNVVCOD, cNW2COD, cNT0COD)
								EndIf

								// MUDANÇA NO CONTROLE DE TRANSAÇÕES
								IF !aRet[1]
									DisarmTransaction()
									While __lSX8  //Libera os registros usados na transação
										RollBackSX8()
									EndDo
								Else
								EndTran()
								While __lSX8
									ConfirmSX8()
								EndDo

								If NX0->(DbSeek( xFilial("NX0") + cCodPre ) )
									RecLock(cFileTMP,.T.)
									(cFileTMP)->CPRE   := cCodPre
									(cFileTMP)->STATUS := "1"
									(cFileTMP)->TSZERO := .T.
									(cFileTMP)->(MsUnlock())
								EndIf

							EndIf

							oParams:PtInternal() // "Working"
							lEmitiu := .T.

							BeginTran() // MUDANÇA NO CONTROLE DE TRANSAÇÕES

								cCodPre := JurGetNum("NX0", "NX0_COD")

							EndIf
						EndIf

						If aRet[1]
							cNVVCOD    := (cQryRes)->NVV_COD
							cNW2COD    := (cQryRes)->NW2_COD
							cNT0COD    := (cQryRes)->NT0_COD
							cNT0CRELAT := (cQryRes)->NT0_CRELAT
							cNVECCLIEN := (cQryRes)->NVE_CCLIEN
							cNVELCLIEN := (cQryRes)->NVE_LCLIEN
							cNVENUMCAS := (cQryRes)->NVE_NUMCAS
							cTEMTS     := Alltrim((cQryRes)->TEMTS) //Tratamento para banco POSTGRES
							cTEMLT     := Alltrim((cQryRes)->TEMLT)
							cTEMDP     := Alltrim((cQryRes)->TEMDP)
							cTEMFX     := Alltrim((cQryRes)->TEMFX)
							cTEMFA     := Alltrim((cQryRes)->TEMFA)

							//Vincula lanctos do caso atual
							oParams:PtInternal(STR0103) //"Vinculando lançamentos na pré-fatura"
							aRet       := JA201BVinc(oParams, cCodFixo, cCodPre, cNVVCOD, cNW2COD, cNT0COD, cNVECCLIEN, cNVELCLIEN, cNVENUMCAS, cTEMTS, cTEMLT, cTEMDP, cTEMFX, cTEMFA  )
							oParams:PtInternal() // "Working"
							lEmitiu    := .F.
						EndIf

						(cQryRes)->(DbSkip())
						nCount := nCount + 1

						If aRet[1] .AND. (cQryRes)->(Eof()) .AND. !lEmitiu
							// verifica se há categorias não cadastradas na Tab hon.
							oParams:PtInternal(STR0044) //"Emitindo pré-faturas ..."
							aRet 	:= JA201CEmi(oParams, cCodPre, cNVVCOD, cNW2COD, cNT0COD)

							// MUDANÇA NO CONTROLE DE TRANSAÇÕES
							If !aRet[1]
								DisarmTransaction()
								While __lSX8  //Libera os registros usados na transação
									RollBackSX8()
								EndDo
							Else
							EndTran()
							While __lSX8
								ConfirmSX8()
							EndDo
							aRet := {.F., ''} //Emite o relatorio no lugar da pré-fatura

							If NX0->(DbSeek( xFilial("NX0") + cCodPre ) )
								RecLock(cFileTMP,.T.)
								(cFileTMP)->CPRE   := cCodPre
								(cFileTMP)->STATUS := "1"
								(cFileTMP)->TSZERO := .T.
								(cFileTMP)->(MsUnlock())
							EndIf

							oParams:PtInternal() // "Working"
							lEmitiu	:= .T.

						EndIf
					Else
						nCount := -1 // tratamento para não exibir mensagem de "sem dados para emissão" erronemente
					EndIf
				EndIf
			EndDo
			(cQryRes)->(DbCloseArea())
		Else
			aRet := {.T., ''} //Emite direto a pré-fatura
		EndIf

		oParams:UnLockContratos()

	ElseIf Empty(aRet[2])
		aRet := {.T., ''} //Não existem inconsistências na tabela de honorários e emite direto a pré-fatura
	Else
		aRet := {.F., STR0102} //"Pelo menos um contrato do filtro selecionado já esta sendo emitido por outro usuário."
	EndIf

	RestArea(aArea)

EndIf

Return aRet





//-------------------------------------------------------------------
/*/{Protheus.doc} J201StartBG
Cria a tabela temporaria de gera??o de pr? em thread.

@author Felipe Bonvicini Conti
@since 25/08/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J201StartBG(lAutomato)
Local cParams 	:= ""
Local cCommand  := ""
Local lP10    	:= (GetVersao(.F.) == 'P10')
Local cRmtExe   := ""

Default lAutomato := .F.

J201GetTmp()

cParams := cFileTMP +"||"+__cUserID+"||"+cEmpAnt+"||"+cFilAnt

If lP10
	cCommand := "TOTVSSMARTCLIENT.exe"
Else
	cCommand := "SMARTCLIENT.exe"
EndIf

cCommand += " -Q -P=U_J201GeraRpt -E=" + GetEnvServer() + " -A=" + cParams + " -M" // Multiplas Instancias

cRmtExe	:= GetRemoteIniName()

If ( GetRemoteType() == 2 )
	cRmtExe := Subs(cRmtExe, At(':', cRmtExe)+1 )
	cRmtExe := Subs(cRmtExe, 1, Rat('/', cRmtExe) ) + cCommand
Else
	cRmtExe := Subs(cRmtExe, 1, Rat('\', cRmtExe) ) + cCommand
EndIf

If !lAutomato
	WinExec(cRmtExe)
EndIf

Return nil

//-------------------------------------------------------------------
/*/{Protheus.doc} J201GetTmp
Obtém a tabela temporaria para a geração das prés em thread

@author David Fernandes
@since 13/03/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J201GetTmp()

If Empty(cFileTMP)
	cFileTMP := J201CriaTb()
Else
	If File(cFileTMP+GetDbExtension())
		If Select(cFileTMP)==0
			DbUseArea(.T.,"DBFCDX",cFileTMP,cFileTMP,.T.,.F.)
			If NetErr()
				cFileTMP := J201CriaTb()
			EndIf
		Else
			cFileTMP := J201CriaTb()
		EndIF
	Else
		cFileTMP := J201CriaTb()
	EndIf
EndIf

Return cFileTMP
//-------------------------------------------------------------------
/*/{Protheus.doc} J201CriaTb
Cria a tabela temporaria de gera??o de pr? em thread.

@author Felipe Bonvicini Conti
@since 25/08/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function J201CriaTb()
Local cTmpFile := ""
Local aStruct := {}

Aadd(aStruct,{"TIPO",      "C", 1, 0}) // 1="Impressora"; 2="Tela"; 3="Nenhum"
Aadd(aStruct,{"STATUS",    "C", 1, 0}) // 1="Concluído"; 2="Pendente"
Aadd(aStruct,{"HH",        "L", 1, 0}) // Time-Sheet
Aadd(aStruct,{"HHO",       "L", 1, 0}) // Time-Sheet Parcela de fixo
Aadd(aStruct,{"DH",        "L", 1, 0}) // Despesa
Aadd(aStruct,{"DHO",       "L", 1, 0}) // Despesa Parcela de fixo
Aadd(aStruct,{"TH",        "L", 1, 0}) // Tabelado
Aadd(aStruct,{"THO",       "L", 1, 0}) // Tabelado Parcela de fixo
Aadd(aStruct,{"FA",        "L", 1, 0}) // Fatura Adicional
Aadd(aStruct,{"NAOIMP",    "L", 1, 0}) // Não imprime a observação do caso no relatório
Aadd(aStruct,{"CPRE",      "M",10, 0})
Aadd(aStruct,{"CONTRATOS", "M",10, 0}) // Contratos sendo emitidos
Aadd(aStruct,{"TSZERO",    "L", 1, 0}) // Emite relatório de timeSheets com categoria sem valor

cTmpFile := CriaTrab(,.F.)
dbCreate( cTmpFile+GetDbExtension(), aStruct )

Return cTmpFile
//-------------------------------------------------------------------
/*/{Protheus.doc} J201GeraRpt
Emiss?o de relat?rios por SmartClient secund?rio.

@author Felipe Bonvicini Conti
@since 25/08/11
@version 1.0
/*/
//-------------------------------------------------------------------
User Function J201GeraRpt(cParams)
Local lExit    := .F.
Local nVezes   := 0
Local cTMPFile := J201GetTmp()
Local cUser    := ""
Local aParam
Local nNext
Local cEmpAux
Local cFilAux, nI
Local cMessage := ""
Local cPtInternal := "J201GeraRpt:		"

PtInternal(1, cPtInternal+"Start " )

aParam := StrToArray(cParams, "||")

cTMPFile   := aParam[1]
cUser      := aParam[2]
cEmpAux    := aParam[3]
cFilAux    := aParam[4]

RpcSetType(3)
RpcSetEnv(cEmpAux, cFilAux)

__cUserId	:= cUser

cPtInternal := "J201GeraRpt: "+JurUsrName(cUser)+"		"

If File(cTMPFile+GetDbExtension())
	DbUseArea(.T.,"DBFCDX",cTMPFile,cTMPFile,.T.,.F.)
	If NetErr()
		ConOut(cPtInternal+" Problema ao abrir tabela temporaria")
	EndIf
EndIf

While !KillApp()

	PtInternal(1, cPtInternal+" GetNext on " + cTMPFile )
	nNext := GetNext(cTMPFile)
	IIF(J201ReadLOG(), ConOut(cPtInternal+" On KillApp() / TIME() == "+TIME()+" / cNext == "+AllTrim(Str(nNext))+" / cTMPFile == "+cTMPFile), )
	If nNext > 0
		(cTMPFile)->(dbGoto(nNext))

		IIF(J201ReadLOG(), ConOut(cPtInternal+" On KillApp() / (cTMPFile)->CPRE == "+(cTMPFile)->CPRE), )
		If AllTrim((cTMPFile)->CPRE) == "E_X_I_T_"
			lExit := .T.
		Else
			PtInternal(1, cPtInternal+" Print pré - "+(cTMPFile)->CPRE )
			If J201Imprimi((cTMPFile)->CPRE, (cTMPFile)->TIPO, cUser, (cTMPFile)->NAOIMP, (cTMPFile)->TSZERO)
				// Imprimiu
			Else
				cMessage := STR0081 // "O relatório não foi impresso pois a pré-fatura foi substituida, Verifique!"
				EventInsert( FW_EV_CHANEL_ENVIRONMENT, FW_EV_CATEGORY_MODULES, "054", FW_EV_LEVEL_ERROR, ""/*cCargo*/, STR0082, cMessage, .F. ) // "Impressão de Pré-Fatura"
			EndIf
		EndIf
		RecLock(cTMPFile,.F.)
		(cTMPFile)->(dbDelete())
		(cTMPFile)->(MsUnlock())

	Else
		PtInternal(1, cPtInternal+" Idle " )
		Sleep(500)
	EndIF

	If lExit
		PtInternal(1, cPtInternal+" Out " )
		Exit
	EndIf

	nVezes += 1
	IIF(J201ReadLOG(), ConOut(cPtInternal+" On KillApp() / nVezes == "+Str(nVezes)), )
EndDo

(cTMPFile)->(dbCloseArea())

For nI := 1 to 100

	PtInternal(1, cPtInternal+" Try Erase "+cTMPFile+".fpt" )
	FErase(cTMPFile+".fpt")
	If FCLOSE( FOpen(cTMPFile+GetDbExtension() , 264 ) ) .And. FErase(cTMPFile+GetDbExtension()) == -1
		ConOut('Falha na deleção do Arquivo ( FError'+str(ferror(),4)+') - ' + allTrim(Str(nI)))
	Else
		IIF(J201ReadLOG(), ConOut(cPtInternal+" On KillApp() / Deve ter matado!"), )
		Exit
	Endif
	PtInternal(1, cPtInternal+" Try Erase again! "+cTMPFile+".fpt" )
	Sleep(10000)
Next

PtInternal(1, cPtInternal+" Finish " )

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J201Imprimi
Emiss?o de relat?rios por SmartClient secund?rio.

@author Felipe Bonvicini Conti
@since 25/08/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J201Imprimi(cPre, cTipoImp, cUser, lChkNaoImp, lTsZero)
Local lOriginal := (SuperGetMV("MV_JPFORIG",.F.,'2') == '1')
Local cArquivo  := ""
Local cParams   := ""
Local cOptions  := ""
Local lRet      := .T.
Local aPres     := {}
Local ni        := 0
Local aTables   := {'CTO','NS7','NVE','NVV','NX0','NX1','NX8','RD0','SA1'}
Local lExpFSrv  := .T.

aPres := STRToArray(cPre, ',')

For ni := 1 to len(aPres)

	If  !lTsZero
		cArquivo  := "prefatura_"+aPres[nI]

		IF !J201IsDelPre(aPres[nI]) .And. !JurIN( JurGetDados("NX0",1,XFILIAL("NX0")+aPres[nI],"NX0_SITUAC"), {"8", " "} ) // Diferente de substituida ou em branco
			/*
			CALLCRYS (rpt , params, options), onde:
			rpt = Nome do relat?rio, sem o caminho.
			params = Par?metros do relat?rio, separados por v?rgula ou ponto e v?rgula. Caso seja marcado este par?metro, ser?o desconsiderados os par?metros marcados no SX1.
			options = Op??es para n?o se mostrar a tela de configura??o de impress?o , no formato x;y;z;w ,onde:
			x = Impress?o em V?deo(1), Impressora(2), Impressora(3), Excel (4), Excel Tabular(5), PDF(6) e?Texto?(7)?.
			y = Atualiza Dados  ou n?o(1)
			z = N?mero de C?pias, para exporta??o este valor sempre ser? 1.
			w =T?tulo do Report, para exporta??o este ser? o nome do arquivo sem extens?o.
			*/
			Do Case

				//1 - "Impressora", 2 - "Tela", 3 - Word, 4 - "Nenhum"
			Case cTipoImp == '1'  //Impressora
				cOptions := '2'

			Case cTipoImp == '2'  //Tela
				cOptions := '1'

			Case cTipoImp == '3'  //Word
				cOptions := '8'

			Otherwise 					 //Tela
				cOptions := '1'
			EndCase

			cOptions := cOptions + ';0;1;'

			cParams  := aPres[nI] + ';' + IIf( lChkNaoImp, 'N', 'S' )+';'+cUser+';'+SuperGetMv('MV_JMOENAC',,'01' )+;
				';' + IF(SuperGetMv('MV_JVINCTS',,.T.), '1', '2') +';' + IF(SuperGetMv('MV_JURTS8',,.T.), '1', '2') +';'

			If cTipoImp != '4' // Diferente de Nenhum
				If cTipoImp == '3' // Word
					JCallCrys('JU201',cParams,cOptions + cArquivo,.T.,.F.,.T.,aTables)
					J201MvRela(cArquivo+".doc", aPres[nI])
				Else
					JCallCrys('JU201',cParams,cOptions + cArquivo,.T.,.F.,.F.,aTables)
				EndIf
			EndIf

			JCallCrys('JU201',cParams,'6;0;1;' + cArquivo,.T.,.F.,lExpFSrv,aTables)
			If lOriginal
				JCallCrys('JU201',cParams,'6;0;1;' + cArquivo+"_ORIGINAL",.T.,.F.,lExpFSrv,aTables)
				J201MvRela(cArquivo+"_ORIGINAL"+".pdf", aPres[nI])
			EndIf

		Else
			lRet := .F.
		EndIf
	Else
		JCallCrys( 'JU201A', aPres[nI], '1;0;1;' + "RelCatVal_(USR_"+__CUSERID+")", .T., .F.,.F. ) //"Relatorio de Categoria sem valor"
	EndIf

Next nI

Return lRet

Static Function GetNext(cFileTMP)
Local nRecno     := 0
Local lPendente  := .F.
Local nRecnoEXIT := 0

//SET DELETED ON

(cFileTMP)->(dbSkip())
(cFileTMP)->(dbGotop())

IIF(J201ReadLOG(), ConOut("J201GeraRpt: "+__cUserId+"		 On GetNext() / RecCount() == "+AllTrim(Str((cFileTMP)->(RecCount())))), )
While (cFileTMP)->(!Eof())

	If !(cFileTMP)->(Deleted())

		If (cFileTMP)->CPRE == "E_X_I_T_"
			nRecnoEXIT := (cFileTMP)->(Recno())
		Else
			If (cFileTMP)->STATUS == "1" // Concluído
				nRecno := (cFileTMP)->(Recno())
				Exit
			Else
				lPendente := .T.
			EndIF
		EndIF

	EndIF
	(cFileTMP)->(dbSkip())

EndDo

If !lPendente .And. nRecnoEXIT > 0 .And. nRecno == 0
	nRecno := nRecnoEXIT
EndIF

//SET DELETED OFF

Return nRecno

Static Function J201NewLOG()
Local lRet    := .F.
Local nHdlLog := FCREATE("\"+CurDir()+"J201LOG"+__cUserId+".txt")

lRet := nHdlLog <> -1
If lRet
	FWrite(nHdlLog, LtoC(LOG))
	FClose(nHdlLog)
Else
	conout("J201: Erro ao criar arquivo \"+CurDir()+"J201LOG"+__cUserId+".txt - FError " + Str(Ferror()))
EndIf

Return lRet

Static Function J201SaveLOG(lLog)
Local lRet := .T.
Local nHdlLog := fopen("\"+CurDir()+"J201LOG"+__cUserId+".txt" , FO_READWRITE + FO_SHARED )

lRet := nHdlLog <> -1
If lRet
	FWrite(nHdlLog, LtoC(lLog))
	fclose(nHdlLog)
Else
	conout("J201: Erro de abertura \"+CurDir()+"J201LOG"+__cUserId+".txt - FError "+str(ferror(),4))
Endif

Return lRet

Function J201ReadLOG()
Local cRet := ".F."
Local cArq := "\"+CurDir()+"J201LOG"+__cUserId+".txt"
Local nHdlLog

If FILE(cArq)
	nHdlLog := fopen("\"+CurDir()+"J201LOG"+__cUserId+".txt" , FO_READWRITE + FO_SHARED )

	If nHdlLog <> -1
		FRead(nHdlLog, cRet, 3)
		fclose(nHdlLog)
	Else
		conout("J201: Erro de abertura \"+CurDir()+"J201LOG"+__cUserId+".txt - FError "+str(ferror(),4))
	Endif
EndIf

Return cRet == ".T."

Static Function J201DelLOG()
Local lRet := .F.
Local cArq := "\"+CurDir()+"J201LOG"+__cUserId+".txt"
Local lLog := J201ReadLOG()
Local nI

For nI := 1 to 10000
	If FILE(cArq)

		If FCLOSE( FOpen(cArq , 264 ))
			If FErase(cArq) == -1
				conout("J201: Falha na deleção do Arquivo. \"+CurDir()+"J201LOG"+__cUserId+".txt")
			Else
				IIF(lLog, conout("J201: Arquivo deletado com sucesso. \"+CurDir()+"J201LOG"+__cUserId+".txt"), )
				lRet := .T.
				Exit
			EndIf
		EndIF

	Else
		Exit
	EndIf
	Sleep(10000)
Next

Return lRet

Static Function J201LockContrLocal(oParams, cFileTMP, aContratos)
Local lRet  := .T.
Local lExit := .F.
Local nI

If File(cFileTMP+GetDbExtension())
	If Select(cFileTMP)==0
		DbUseArea(.T.,"DBFCDX",cFileTMP,cFileTMP,.T.,.F.)
		If NetErr()
			ConOut("J201LockContrLocal: Problema ao abrir tabela temporaria")
		EndIf
	EndIF
EndIf

(cFileTMP)->(dbSkip())
(cFileTMP)->(dbGotop())

While (cFileTMP)->(!Eof())

	If !(cFileTMP)->(Deleted()) .And. !Empty((cFileTMP)->CONTRATOS) .And. (cFileTMP)->STATUS != "1" //THHRCX - Não validar contrato de pré-fatura com emissão concluida

		IIF(J201ReadLOG(), ConOut("J201LockContrLocal: (cFileTMP)->CONTRATOS == "+(cFileTMP)->CONTRATOS), )
		IIF(J201ReadLOG(), ConOut("J201LockContrLocal: aContratos == "+AtoC(aContratos, ",")), )

		For nI := 1 to Len(aContratos)
			If aContratos[nI] $ (cFileTMP)->CONTRATOS
				Do Case
					Case oParams:GetFltrHH() .And. (cFileTMP)->HH
						Alert(STR0083+aContratos[nI]+" "+STR0084) // "O contrato " e "já esta sendo emitido para Time-Sheet, Verifique!"
						lExit := .T.
						Exit
					Case oParams:GetFltrHO() .And. (cFileTMP)->HHO
						Alert(STR0083+aContratos[nI]+" "+STR0085) // "O contrato " e "já esta sendo emitido parcelas de fixo, Verifique!"
						lExit := .T.
						Exit

					Case oParams:GetFltrDH() .And. (cFileTMP)->DH
						Alert(STR0083+aContratos[nI]+" "+STR0086) // "O contrato " e "já esta sendo emitido para Despesas, Verifique!"
						lExit := .T.
						Exit
					Case oParams:GetFltrDO() .And. (cFileTMP)->DHO
						Alert(STR0083+aContratos[nI]+" "+STR0087) // "O contrato " e "já esta sendo emitido Despesas de contratos fixos, Verifique!"
						lExit := .T.
						Exit

					Case oParams:GetFltrTH() .And. (cFileTMP)->TH
						Alert(STR0083+aContratos[nI]+" "+STR0088) // "O contrato " e "já esta sendo emitido para Tabelado, Verifique!"
						lExit := .T.
						Exit
					Case oParams:GetFltrTO() .And. (cFileTMP)->THO
						Alert(STR0083+aContratos[nI]+" "+STR0089) // "O contrato " e "já esta sendo emitido Tabelados de contratos fixos, Verifique!"
						lExit := .T.
						Exit

					Case oParams:GetFltrFA() .And. (cFileTMP)->FA
						Alert(STR0083+aContratos[nI]+" "+STR0090) // "O contrato " e "já esta sendo emitido para Fatura Adicional, Verifique!"
						lExit := .T.
						Exit
				EndCase

			EndIf
		Next

		If lExit
			lRet := .F.
			Exit
		EndIf

	EndIF
	(cFileTMP)->(dbSkip())

EndDo

Return lRet

Static Function J201IsDelPre(cPre)
Local lRet 			:= .F.
Local cRecnoNX0 := NX0->(Recno())

	NX0->(dbSetOrder(1))
	lRet := NX0->(dbSeek(xFilial("NX0")+cPre)) .And. NX0->(Deleted())
	NX0->(dbGoTo(cRecnoNX0))

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J201F9()
Função para habilitar/desabilitar a emissão de pré-fatura em Thread

@Return lRet .T.

@author Luciano Pereira dos Santos

@since 02/08/2012
@version 1.0

/*/
//-------------------------------------------------------------------
Function J201F9(lTHREAD, lAutomato)
Local lRet        := .T.

Default lTHREAD	  := .T.
Default lAutomato := .F.

If !lAutomato
	If MsgYesNo(I18N(STR0097, {Iif(THREAD,STR0099,STR0098)}) ) //#"Deseja #1 a emissão de pré-fatura em segundo plano?" ## "desabilitar" ### "habilitar"
		THREAD := !THREAD
		ApMsgInfo(STR0075 + Iif(THREAD, STR0077, STR0078)+".")
	EndIf
Else
	THREAD := lTHREAD
	ApMsgInfo(STR0075 + Iif(THREAD, STR0077, STR0078)+".")
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J201VldCasRev(oParams)
Função utilizada para validar se algum caso da emissão não esta revisado.

@author Felipe Bonvicini Conti
@since 10/11/12
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J201VldCasRev(oParams)
Local lRet   := .T.
Local cQry   := ""
Local aContr := oParams:GetCONTRS()

	If !Empty(aContr)
		cQry := " SELECT  COUNT('1') QTD "+CRLF
		cQry +=   " FROM " + RetSqlName("NUT") + " NUT (NOLOCK) "+CRLF
		cQry +=  " INNER JOIN " + RetSqlName("NVE") + " NVE (NOLOCK) ON (NVE.NVE_FILIAL = '" + xFilial("NVE") +"' AND "+CRLF
		cQry +=                                                        " NVE.NVE_CCLIEN = NUT.NUT_CCLIEN AND "+CRLF
		cQry +=                                                        " NVE.NVE_LCLIEN = NUT.NUT_CLOJA AND "+CRLF
		cQry +=                                                        " NVE.NVE_NUMCAS = NUT.NUT_CCASO AND "+CRLF
		cQry +=                                                        " NVE.NVE_REVISA = '2' AND "+CRLF // Casos não revisados
		cQry +=                                                        " NVE.D_E_L_E_T_ = ' ') "+CRLF
		cQry +=  " WHERE NUT.NUT_FILIAL = '" + xFilial("NUT") +"' "+CRLF
		cQry +=    " AND NUT.NUT_CCONTR IN ("+AtoC(aContr, ", ")+") "+CRLF
		cQry +=    " AND NUT.D_E_L_E_T_ = ' ' "+CRLF

		If JurSQL(cQry, "QTD")[1][1] > 0
			lRet := MsgYesNo(STR0093) // "Existem Casos nesta pré-fatura que foram Remanejados, mas ainda não foram revisados. Deseja prosseguir assim mesmo?"
		EndIF

	EndIf

Return lRet

Function J201GetPFat(cPreft)
Local cPastaDest := SuperGetMV("MV_JPASPRE",,"")
Local cPastaGrp	:= ""
Local cPastPF	:= SuperGetMV("MV_JPASGRP",,"") //NX0_CCLIEN + NX0_CLOJA"
Local aCampos	:= JurSToA( cPastPF , "+", .T. )

Local ni := 0

cPastaDest := IIf(Left(cPastaDest, 1 ) == '\', cPastaDest, "\" + cPastaDest)
cPastaDest := IIf(Right(cPastaDest, 1) == '\', cPastaDest, cPastaDest + "\")

	If !Empty(cPastPF) .AND. !Empty(cPreFt)
		dbSelectArea('NX0')
		NX0->( dbSetOrder(1) )
		If (NX0->( DbSeek( xFilial("NX0") + cPreFt ) ))
			nMax	:= len(aCampos)
			For ni := 1 to nMax
				cPastaGrp := cPastaGrp + NX0->&( aCampos[ni] )
				CONOUT( "Campo: '" +  NX0->&( aCampos[ni] ) +"'")
				If  ni < nMax
					cPastaGrp := cPastaGrp + "_"
				EndIf
			Next ni
			cPastaGrp := Alltrim(cPastaGrp) + "\"
			cPastaDest:= cPastaDest + cPastaGrp
		Else
			CONOUT( "Pré-fatura não encontrada: '" +  cPreFt +"'")
		EndIF
	EndIf


Return cPastaDest



//-------------------------------------------------------------------
/*/{Protheus.doc} J201VldCnt(oParams)
Função utilizada para validar os contratos na emissão.

@author Luciano Pereira dos Santos
@since 10/11/12
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J201VldCnt(cContratos)
Local lRet		:= .T.
Local aContrs	:= {}
Local aArea  	:= GetArea()
Local nCont		:= 0

If !Empty(cContratos)
	DbSelectArea("NT0")
	NT0->(DbSetOrder(1))

	If (len(alltrim(cContratos))<(TamSX3('NT0_COD')[1]))
		lRet := .F.
	Else
		aContrs := JurSToA(alltrim(cContratos), ";", .T.)
		For nCont := 1 to len(aContrs)
			If Len(aContrs[nCont]) == TamSX3('NT0_COD')[1]
				If !DbSeek(xFilial('NT0')+aContrs[nCont])
					lRet := .F.
					Exit
				EndIf
			Else
				lRet := .F.
				Exit
			EndIf
		Next nCont
	EndIf

	If !lRet
		JurMsgErro(STR0095) //#"Informe apenas contratos válidos."
	EndIf
EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J201VExCli(oParams)
Função utilizada para validar o codigo do Cliente
(SOMENTE O CODIGO DO CLIENTE E NÃO A CHAVE COMPLETA)

@author Rafael Rezende Coseta
@since 29/09/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J201VExCli(cCods)
Local lRet    := .T.
Local cTmpCod := ''
Local aArea   := GetArea()
Local aCClien := {}
Local nCont   := 0

If !Empty(cCods)

	DbSelectArea("SA1")
	DbSetOrder(1)

	If (Len(AllTrim(cCods))<(TamSX3('A1_COD')[1]))
		lRet := .F.
	Else
		aCClien := JurSToA(AllTrim(cCods), ";", .T.)

		For nCont := 1 to Len(aCClien)
			cTmpCod := aCClien[nCont]

			If Len(cTmpCod) != TamSX3('A1_COD')[1]
				lRet := .F.
				Exit
			Else
				lRet := DbSeek(xFilial("SA1") + cTmpCod)
			EndIF
		Next nCont
	EndIF
EndIf

If !lRet
	JurMsgErro( STR0096 ) // "Código de Cliente inválido, Verifique!"
EndIf

RestArea(aArea)

Return lRet

