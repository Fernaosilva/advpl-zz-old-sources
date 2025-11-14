#INCLUDE "Protheus.ch"
#INCLUDE "GPEM810.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ GPEM810  ณ Autor ณAlberto Deviciente		ณ Data ณ29/Dez/08 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Rotina para geracao das tabelas SRC (Movimento do Periodo) ณฑฑ
ฑฑณ          ณ e SRO (Movimento de Tarefas) referente a integracao entre  ณฑฑ
ฑฑณ          ณ os sistemas Protheus e RM Classis Net (RM Sistemas).       ณฑฑ
ฑฑณ          ณ 															  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ                                                       	  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณChamadoณ  Motivo da Alteracao                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณClaudinei S.ณ11/09/13ณ THTRQ4ณAjuste na _IntVldAti para nao gerar errorณฑฑ
ฑฑณ            ณ        ณ       ณquando o MV_RMCLASS == .T. e nao existir ณฑฑ
ฑฑณ            ณ        ณ       ณa tabela de integracao INT_ATIVIDADE.    ณฑฑ
ฑฑณClaudinei S.ณ23/09/13ณ THVDUVณAjuste na GPM810Cmpo para nao gerar errorณฑฑ
ฑฑณ            ณ        ณ       ณlog quando o Banco de dados for DB2.     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/   
Function GPEM810()
Local dDt1Mat       := cTod( Space(8) )
Local dDt2Mat       := cTod( Space(8) )
Local cQuery		:= ""
Local aCodSimula 	:= {}
Local oChk 			
Local cMsgAlert		:= ""

Private oWizard		
Private oDt1Mat		
Private oDt2Mat   	
Private oSay1
Private oCodSimula	
Private oGetMatriI,oGetMatriF,oGetCCusto,oGetCCustF,oBrowse4,oGetSitFun,oGetProcDe,oGetProcAt
Private cGetMatriI  := Space(TamSX3("RA_MAT")[1]) 
Private cGetMatriF  := Replicate("Z",TamSX3("RA_MAT")[1])
Private cGetCCustI  := Space(TamSX3("CTT_CUSTO")[1])
Private cGetCCustF  := Space(TamSX3("CTT_CUSTO")[1])
Private cGetSitFun  := Space(10)
Private cSitFunAnt  := ""
Private lChk        := .T. //Guarda o valor do objeto - marca todos os professores
Private oNoMarked  	:= LoadBitmap( GetResources(),'LBNO')
Private oMarked	  	:= LoadBitmap( GetResources(),'LBOK')
Private nOper       := 1
Private nCurrent    := 0 
Private aBrowse 	:= {}
Private oBrowse     := Nil
Private aBrowse4 	:= {}
Private lMSSQL	   	:= "MSSQL"$Upper(TCGetDB())
Private	lOracle		:= "ORACLE"$Upper(TCGetDB())
Private	lDB2		:= "DB2"$Upper(TCGetDB())
Private	lMySQL		:= "MYSQL"$Upper(TCGetDB())
Private cCodSimula  := ""
Private cCodSimAnt  := ""
Private aInconsSR5	:= {}

Static lUsaContex  := .F. //Variavel que controla a existencia do Campo "Tipo Curso" (Contexto) na tabela SIGAGPE (X59)
Static lTarTIPOATV := .F.

lTarTIPOATV := GPM810Cmpo("INT_TAREFA", "TAR_TIPOATV") //Verifica se existe o campo TAR_TIPOATV na base de dados

dbSelectArea("SRC")
dbSelectArea("SRO")

//Verifica se existe o Campo Tipo Curso (Contexto) na tabela SIGAGPE (X59)
dbSelectArea("SR5")
dbSetOrder(1)
lUsaContex := SR5->( dbSeek("  "+"X59"+"0214") ) .and. GPM810Cmpo("INT_TAREFA", "TAR_CONTEXTO") //Verifica se existe o campo CONTEXTO na base de dados

if cPaisLoc == "MEX"
	Private cProcDe		:= Space(TamSx3('RCH_PROCESS')[1])
	Private cProcAt		:= Space(TamSx3('RCH_PROCESS')[1])
	Private cProcDeAnt	:= Space(TamSx3('RCH_PROCESS')[1])
	Private cProcAtAnt	:= Space(TamSx3('RCH_PROCESS')[1])
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAntes de iniciar a rotina faz algumas verificacoes necessarias.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if !GetNewPar("MV_RMCLASS", .F.) 			//Verifica se Integracao Protheus X RM Classis Net (RM Sistemas) estah ativa
	cMsgAlert := STR0001 + CHR(10)+CHR(10) //"Esta rotina somente pode ser utilizada se a integra็ใo entre os sistemas Protheus x RM Classis Net estiver ativa."
	cMsgAlert += STR0002 					//"Esta integra็ใo nใo estแ ativa."
elseif !TCCanOpen("INT_ATIVIDADE") 			//Verifica se a tabela INT_ATIVIDADE existe.
	cMsgAlert := STR0003 + CHR(10)+CHR(10) //"A tabela INT_ATIVIDADE nใo foi encontrada na base de dados." 
	cMsgAlert += STR0004					//"A instala็ใo da Integra็ใo entre os sistemas Protheus x RM Classis Net nใo foi feita corretamente."
elseif !TCCanOpen("INT_TAREFA") 			//Verifica se a tabela INT_TAREFA existe
	cMsgAlert := STR0005 + CHR(10)+CHR(10)	//"A tabela INT_TAREFA nใo foi encontrada na base de dados."
	cMsgAlert += STR0006					//"A instala็ใo da Integra็ใo entre os sistemas Protheus x RM Classis Net nใo foi feita corretamente."
/*
elseif SRC->( FieldPos( "RC_ITEM" )) == 0 	//Verifica se o campo "RC_ITEM" existe na base
	cMsgAlert := STR0007 + CHR(10)+CHR(10)  //"Nใo foi encontrado o campo RC_ITEM na tabela SRC."
	cMsgAlert += STR0008 					//"ษ necessแrio executar o update para cria็ใo deste campo."
elseif SRC->( FieldPos( "RC_CLVL" )) == 0 	//Verifica se o campo "RC_CLVL" existe na base
	cMsgAlert := STR0009 + CHR(10)+CHR(10)	//"Nใo foi encontrado o campo RC_CLVL na tabela SRC."
	cMsgAlert += STR0008					//"ษ necessแrio executar o update para cria็ใo deste campo."
elseif SRC->( FieldPos( "RO_ITEM" )) == 0 	//Verifica se o campo "RO_ITEM" existe na base
	cMsgAlert := STR0010 + CHR(10)+CHR(10)	//"Nใo foi encontrado o campo RO_ITEM na tabela SRO."
	cMsgAlert += STR0008					//"ษ necessแrio executar o update para cria็ใo deste campo."
elseif SRC->( FieldPos( "RO_CLVL" )) == 0 	//Verifica se o campo "RO_CLVL" existe na base
	cMsgAlert := STR0011 + CHR(10)+CHR(10)	//"Nใo foi encontrado o campo RO_CLVL na tabela SRO."
	cMsgAlert += STR0008					//"ษ necessแrio executar o update para cria็ใo deste campo."
*/
endif

if !empty(cMsgAlert)
	MsgStop(cMsgAlert)
	Return
endif

// Montagem de Wizard de Integracao de Folha de pagamento
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPrimeiro painelณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oWizard := APWizard():New(STR0012 /*<chTitle>*/, ""/*<chMsg>*/, STR0013,/*<cTitle>*/ STR0014+STR0015/*<cText>*/, {|| .T. }/*<bNext>*/, {|| .T.}/*<bFinish>*/, ,,, )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSegundo painel ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oWizard:NewPanel( STR0016/*<chTitle>*/, STR0017 /*<chMsg>*/,{ ||.T.}/*<bBack>*/, {|| GPM810VPn2(@dDt1Mat,@dDt2Mat) .and. GPM810Fil(@oChk) }/*<bNext>*/, {|| .T.}/*<bFinish>*/,/*<.lPanel.>*/, {|| .T.}/*<bExecute>*/ )

TSay():New( 005, 007, {|| STR0018 }		, oWizard:oMPanel[2], , , , , , .T., , , 200, 08, , , , , , ) 			//"C๓digo da Simula็ใo:" 	
TSay():New( 020, 007, {|| STR0019 }		, oWizard:oMPanel[2], , , , , , .T., , , 200, 08, , , , , , ) 			//"Dt. Inicial"	
TSay():New( 020, 130, {|| STR0020 } 		, oWizard:oMPanel[2], , , , , , .T., , , 200, 08, , , , , , ) 			//"Dt. Final"
TSay():New( 035, 007, {|| STR0021 }		, oWizard:oMPanel[2], , , , , , .T., , , 200, 08, , , , , , ) 			//"Matrํcula Inicial"
TSay():New( 035, 130, {|| STR0022 } 		, oWizard:oMPanel[2], , , , , , .T., , , 200, 08, , , , , , ) 			//"Matrํcula Final"	
TSay():New( 050, 007, {|| STR0023 }     	, oWizard:oMPanel[2], , , , , , .T., , , 200, 08, , , , , , ) 			//"Centro de Custo Inicial"	
TSay():New( 050, 130, {|| STR0024 } 		, oWizard:oMPanel[2], , , , , , .T., , , 200, 08, , , , , , ) 			//"Centro de Custo Final"	
TSay():New( 065, 007, {|| STR0066 } 		, oWizard:oMPanel[2], , , , , , .T., CLR_HBLUE, , 200, 08, , , , , , )	//"Situa็๕es a Considerar"
If cPaisLoc == 'MEX
	TSay():New( 080, 007, {|| STR0076 } 		, oWizard:oMPanel[2], , , , , , .T.,CLR_HBLUE, , 200, 08, , , , , , )//"C๓d. Processo De:"
	TSay():New( 080, 130, {|| STR0077 } 		, oWizard:oMPanel[2], , , , , , .T.,CLR_HBLUE, , 200, 08, , , , , , )//"C๓d Processo Ate:"
endif

//Busca a lista de Simulacoes relativas a gera็ใo da Folha de Pagamento na tabela INT_TAREFA
GPM810Simu(@aCodSimula)


//Combo - Lista das Simulacoes existentes na tabela INT_TAREFA
oCodSimula := TCOMBOBOX():Create(oWizard:oMPanel[2])
oCodSimula:cName := "oCodSimula"
oCodSimula:nLeft := 135
oCodSimula:nTop := 11
oCodSimula:nWidth := 180
oCodSimula:nHeight := 19
oCodSimula:lShowHint := .F.
oCodSimula:lReadOnly := .F.
oCodSimula:Align := 0 
oCodSimula:cVariable := "cCodSimula"
oCodSimula:bSetGet := {|u| If(PCount()>0,cCodSimula:=u,cCodSimula) }
oCodSimula:lVisibleControl := .T.
oCodSimula:nAt := nOper      
oCodSimula:aItems := aCodSimula
oCodSimula:bValid := {|| .T. }
oCodSimula:bWhen  := {|| AllwaysTrue() }
oCodSimula:bChange := {|| GPM810CPn1(@dDt1Mat, @dDt2Mat) } 

@019,067 MsGet oDt1Mat Var dDt1Mat Size 040,008 pixel OF oWizard:oMPanel[2] when .F.
@019,185 MsGet oDt2Mat Var dDt2Mat Size 040,008 pixel OF oWizard:oMPanel[2] when .F.

oGetMatriI := TGET():Create(oWizard:oMPanel[2])
oGetMatriI:cName := "oGetMatriI"
oGetMatriI:nLeft := 135
oGetMatriI:nTop := 67
oGetMatriI:nWidth := 70
oGetMatriI:nHeight := 19
oGetMatriI:lShowHint := .F.
oGetMatriI:lReadOnly := .F.
oGetMatriI:Align := 0   
oGetMatriI:cF3   := "SRA"
oGetMatriI:cVariable := "cGetMatriI"
oGetMatriI:bSetGet := {|u| If(PCount()>0,cGetMatriI:=u,cGetMatriI) }
oGetMatriI:lVisibleControl := .T.
oGetMatriI:lPassword := .F.
oGetMatriI:lHasButton := .F.
oGetMatriI:bWhen  := {|| .F. }

oGetMatriF := TGET():Create(oWizard:oMPanel[2])
oGetMatriF:cName := "oGetMatriF"
oGetMatriF:nLeft := 370
oGetMatriF:nTop := 67
oGetMatriF:nWidth := 70
oGetMatriF:nHeight := 19
oGetMatriF:lShowHint := .F.
oGetMatriF:lReadOnly := .F.
oGetMatriF:Align := 0   
oGetMatriF:cF3   := "SRA"
oGetMatriF:cVariable := "cGetMatriF"
oGetMatriF:bSetGet := {|u| If(PCount()>0,cGetMatriF:=u,cGetMatriF) }
oGetMatriF:lVisibleControl := .T.
oGetMatriF:lPassword := .F.
oGetMatriF:lHasButton := .F.
oGetMatriF:bWhen  := {|| .F. }

oGetCCusto := TGET():Create(oWizard:oMPanel[2])
oGetCCusto:cName := "oGetCCusto"
oGetCCusto:nLeft := 135
oGetCCusto:nTop := 100
oGetCCusto:nWidth := 90
oGetCCusto:nHeight := 19
oGetCCusto:lShowHint := .F.
oGetCCusto:lReadOnly := .F.
oGetCCusto:Align := 0   
oGetCCusto:cF3   := "CTT"
oGetCCusto:cVariable := "cGetCCustI"
oGetCCusto:bSetGet := {|u| If(PCount()>0,cGetCCustI:=u,cGetCCustI) }
oGetCCusto:lVisibleControl := .T.
oGetCCusto:lPassword := .F.
oGetCCusto:lHasButton := .F.
oGetCCusto:bWhen  := {|| .F. }

oGetCCustF := TGET():Create(oWizard:oMPanel[2])
oGetCCustF:cName := "oGetCCustF"
oGetCCustF:nLeft := 370
oGetCCustF:nTop := 100
oGetCCustF:nWidth := 90
oGetCCustF:nHeight := 19
oGetCCustF:lShowHint := .F.
oGetCCustF:lReadOnly := .F.
oGetCCustF:Align := 0   
oGetCCustF:cF3   := "CTT"
oGetCCustF:cVariable := "cGetCCustF"
oGetCCustF:bSetGet := {|u| If(PCount()>0,cGetCCustF:=u,cGetCCustF) }
oGetCCustF:lVisibleControl := .T.
oGetCCustF:lPassword := .F.
oGetCCustF:lHasButton := .F.
oGetCCustF:bWhen  := {|| .F. }

oGetSitFun := TGET():Create(oWizard:oMPanel[2])
oGetSitFun:cName := "oGetSitFun"
oGetSitFun:nLeft := 135
oGetSitFun:nTop := 130
oGetSitFun:nWidth := 90
oGetSitFun:nHeight := 19
oGetSitFun:lShowHint := .F.
oGetSitFun:lReadOnly := .F.
oGetSitFun:Align := 0   
oGetSitFun:cVariable := "cGetSitFun"
oGetSitFun:bSetGet := {|u| If(PCount()>0,cGetSitFun:=u,cGetSitFun) }
oGetSitFun:lVisibleControl := .T.
oGetSitFun:lPassword := .F.
oGetSitFun:lHasButton := .F.
oGetSitFun:bValid := {|| GPM810SitF(.T.) }
oGetSitFun:BGOTFOCUS:= {|| GPM810SitF(.F.) }

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria os combos Cod processo De e Ateณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if cPaisLoc == "MEX"
	oGetProcDe := TGET():Create(oWizard:oMPanel[2])
	oGetProcDe:cName 			:= "oGetProcDe"
	oGetProcDe:nLeft 			:= 135
	oGetProcDe:nTop 			:= 160
	oGetProcDe:nWidth 			:= 90
	oGetProcDe:nHeight 			:= 19
	oGetProcDe:lShowHint 		:= .F.
	oGetProcDe:lReadOnly 		:= .F.
	oGetProcDe:Align 			:= 0   
	oGetProcDe:cVariable 		:= "cProcDe"
	oGetProcDe:cF3				:= "RCJ"
	oGetProcDe:bSetGet 			:= {|u| If(PCount()>0,cProcDe:=u,cProcDe) }
	oGetProcDe:lVisibleControl 	:= .T.
	oGetProcDe:lPassword 		:= .F.
	oGetProcDe:lHasButton 		:= .F.
	oGetProcDe:bValid 	  		:= {||.T. }
	//oGetProcDe:bGoTFocus	 	:= {|| .T. }

	oGetProcAt := TGET():Create(oWizard:oMPanel[2])
	oGetProcAt:cName 			:= "oGetProcAt"
	oGetProcAt:nLeft 			:= 370
	oGetProcAt:nTop 			:= 160
	oGetProcAt:nWidth 			:= 90
	oGetProcAt:nHeight 			:= 19
	oGetProcAt:lShowHint 		:= .F.
	oGetProcAt:lReadOnly 		:= .F.
	oGetProcAt:Align 			:= 0   
	oGetProcAt:cVariable 		:= "cProcAt"
	oGetProcAt:cF3				:= "RCJ"
	oGetProcAt:bSetGet 			:= {|u| If(PCount()>0,cProcAt:=u,cProcAt) }
	oGetProcAt:lVisibleControl 	:= .T.
	oGetProcAt:lPassword 		:= .F.
	oGetProcAt:lHasButton 		:= .F.
	oGetProcAt:bValid 	  		:= {||.T. }	
	//oGetProcAt:bGoTFocus	 	:= {|| .T. }
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTerceiro painelณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oWizard:NewPanel( STR0025 /*<chTitle>*/, STR0026 + STR0027 /*<chMsg>*/,{ || GPM810BkPn3() }/*<bBack>*/, {|| GPM810VPn3() .and. GPM810Proc() .and. GPM810Brow() }/*<bNext>*/, {|| .T.}/*<bFinish>*/, /*<.lPanel.>*/, {|| .T.}/*<bExecute>*/ )

oChk := TCHECKBOX():Create(oWizard:oMPanel[3])
oChk:cName := "oChk"
oChk:cCaption := STR0028 //"Selecionar todos registros"
oChk:nLeft := 005
oChk:nTop := 002
oChk:nWidth := 190
oChk:nHeight := 17
oChk:lShowHint := .F.
oChk:lReadOnly := .F.
oChk:Align := 0
oChk:cVariable := "lChk"
oChk:bSetGet := {|u| If(PCount()>0,lChk:=u,lChk) }
oChk:lVisibleControl := .T.
oChk:bChange := {|| GPM810CkAll() }

if len(aBrowse) == 0
	AAdd(aBrowse ,{.F.,Space(5),Space(5),Space(5),Space(3),Space(3),Space(3)} ) 
endif
oBrowse := VCBrowse():New( 013 , 002, 250, 108,,{'',STR0029,STR0030,STR0031,STR0032,STR0033,STR0034},{20,30,30}, oWizard:oMPanel[3], ,,,,{|| .T.},,,,,,,.F.,,.T.,,.F.,,, )
oBrowse:SetArray(aBrowse)
oBrowse:bLine := {||{ If(aBrowse[oBrowse:nAt,01],oMarked,oNoMarked),;
											aBrowse[oBrowse:nAt,02],;
											aBrowse[oBrowse:nAt,03],;
											aBrowse[oBrowse:nAt,04],;
											aBrowse[oBrowse:nAt,05],;
											aBrowse[oBrowse:nAt,06],;
											aBrowse[oBrowse:nAt,07] } }
oBrowse:BLDBLCLICK:= {|| GPM810CkPr(@oChk) }


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณQuarto painel  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู                                                                                                                                                        
oWizard:NewPanel( STR0035 /*<chTitle>*/, ""/*<chMsg>*/, /*<bBack>*/, /*<bNext>*/, /*<bFinish>*/, /*<.lPanel.>*/, {|| oWizard:OCANCEL:LVISIBLECONTROL:=.F.}/*<bExecute>*/ )

TSay():New( 25, 002, {|| STR0036 }, oWizard:oMPanel[4],,,,,, .T.,,, 200, 08,,,,,, )	  //"Gera็ใo da Folha de Pagamento concluํda. Clique em <Finalizar>."

oSay1 := TSay():New( 002, 002, {|| STR0037 }, oWizard:oMPanel[4],,,,,, .T.,,, 350, 08,,,,,, ) //"Lista de Inconsist๊ncias:"	 

if len(aBrowse4) == 0
	AAdd(aBrowse4 ,{Space(200)} ) 
endif
aBrowse4 := aClone(aBrowse4) 
oBrowse4:= VCBrowse():New( 013 , 002, 250, 108,,{STR0038},{200}, oWizard:oMPanel[4], ,,,,{|| .T.},,,,,,,.F.,,.T.,,.F.,,, )
oBrowse4:SetArray(aBrowse4)
oBrowse4:bLine := {||{ aBrowse4[oBrowse4:nAt,01] } }

oWizard:Activate(.T.,,,)

Return  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |GPM810Fil บAutor  ณAlberto Deviciente  บ Data ณ 29/Dez/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua filtro Buscando os registros na tabela INT_TAREFA.   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GPM810Fil(oChk)

if alltrim(cCodSimAnt) <> alltrim(cCodSimula) .or. alltrim(cSitFunAnt) <> alltrim(cGetSitFun) .or. ;
	(cPaisLoc == "MEX" .and. (alltrim(cProcDeAnt) <> alltrim(cProcDe) .or. alltrim(cProcAtAnt) <> alltrim(cProcAt)))
	MsgRun(STR0039,STR0040,{|| GPM810ExFi(@oChk) })
endif

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPM810ExFiบAutor  ณAlberto Deviciente  บ Data ณ 29/Dez/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta filtro Buscando os registros na tabela INT_TAREFA.  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GPM810ExFi(oChk)
Local cQuery     := ""
Local cArqTrb 	 := GetNextAlias()
Local cNumRows
Local cSitsFunc  := rtrim(cGetSitFun)
Local cSitFunIN  := ""
Local nInd		 := 0

for nInd:=1 to len(cSitsFunc)
	cSitFunIN += "'"+SubStr(cSitsFunc,nInd,1)+"',"
next nInd
//Tira a ultima virgula
cSitFunIN := SubStr(cSitFunIN,1,len(cSitFunIN)-1)

aBrowse := {}

cQuery := " select TAR_COLIGADA, TAR_FILIAL, TAR_CODPROF, TAR_TITULACAO, TAR_CCUSTO, " 
if lMSSQL
	cQuery += " convert(varchar(8),TAR_DATAINI,112) TAR_DATAINI, "
	cQuery += " convert(varchar(8),TAR_DATAFIM,112) TAR_DATAFIM "
else                                                                          
	cQuery += " to_char(TAR_DATAINI,'YYYYMMDD') TAR_DATAINI, "
	cQuery += " to_char(TAR_DATAFIM,'YYYYMMDD') TAR_DATAFIM "
endif
cQuery += "  from INT_TAREFA, "+RetSQLName("SRA")
cQuery += " where TAR_COLIGADA = "+alltrim(str(val(SM0->M0_CODIGO)))
cQuery += "   and TAR_FILIAL = '"+SM0->M0_CODFIL+"'"
cQuery += "   and RA_FILIAL = '"+xFilial("SRA")+"'"
cQuery += "   and TAR_CODSIMULAC = '"+Rtrim(cCodSimula)+"'"
cQuery += "   and TAR_STATUSIMPORT IN ('1','3') " //Somente registros que ainda nao foram processados
cQuery += "   and TAR_CODPROF = RA_MAT"
cQuery += "   and RA_SITFOLH in ("+cSitFunIN+")" //Filtra apenas os Funcionarios cuja Situacao esta dentro das Situacoes informadas na tela
cQuery += "   and D_E_L_E_T_ = ' ' "
if cPaisLoc == "MEX"
	//Se for mexico, so entra os funcionarios dos processos de/ate especificados
	cQuery += " and RA_PROCES BETWEEN '" + cProcDe + "' AND '" + cProcAt + "'" 
endif
cQuery += " group by TAR_COLIGADA, TAR_FILIAL, TAR_CODPROF, TAR_TITULACAO, TAR_CCUSTO, TAR_DATAINI, TAR_DATAFIM"
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )

(cArqTrb)->( dbgotop() )
while (cArqTrb)->( !eof() )
	
	if (aScan(aBrowse,{|x| x[2] == (cArqTrb)->TAR_CODPROF})) == 0
	
		//Verifica se o professor em questao possui Hora Aula
		cQuery := " select count(*) QTDH from INT_TAREFA "
		cQuery += "  where TAR_COLIGADA = "+alltrim(str(val(SM0->M0_CODIGO)))
		cQuery += "    and TAR_FILIAL = '"+SM0->M0_CODFIL+"'"
		cQuery += "    and TAR_CODSIMULAC = '"+Rtrim(cCodSimula)+"'"
		cQuery += "    and TAR_TIPOTAREFA = 'H' "
		cQuery += "    and TAR_CODPROF = ('"+(cArqTrb)->TAR_CODPROF+"') "
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRH", .F., .F. )
		
		//Verifica se o professor em questao possui Atividades/Projetos
		cQuery := " select count(*) QTDP from INT_TAREFA "
		cQuery += "  where TAR_COLIGADA = "+alltrim(str(val(SM0->M0_CODIGO)))
		cQuery += "    and TAR_FILIAL = '"+SM0->M0_CODFIL+"'"
		cQuery += "    and TAR_CODSIMULAC = '"+Rtrim(cCodSimula)+"'"
		cQuery += "    and TAR_TIPOTAREFA = 'P' "
		cQuery += "    and TAR_CODPROF = ('"+(cArqTrb)->TAR_CODPROF+"') "
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRP", .F., .F. )
		
		//Verifica se o professor em questao possui Faltas
		cQuery := " select count(*) QTDF from INT_TAREFA "
		cQuery += "  where TAR_COLIGADA = "+alltrim(str(val(SM0->M0_CODIGO)))
		cQuery += "    and TAR_FILIAL = '"+SM0->M0_CODFIL+"'"
		cQuery += "    and TAR_CODSIMULAC = '"+Rtrim(cCodSimula)+"'"	
		cQuery += "    and TAR_TIPOTAREFA = 'F' "
		cQuery += "    and TAR_CODPROF = ('"+(cArqTrb)->TAR_CODPROF+"') "
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRF", .F., .F. )
		
		aAdd(aBrowse ,{ .T., (cArqTrb)->TAR_CODPROF,;
						Left(Posicione("SRA",1,xFilial("SRA")+(cArqTrb)->TAR_CODPROF,"RA_NOME"),50),;
						alltrim(Tabela("FF",StrZero(val((cArqTrb)->TAR_TITULACAO),2),.F.)),;
						iif(TRH->QTDH>0,STR0041,STR0042),;
						iif(TRP->QTDP>0,STR0041,STR0042),;
						iif(TRF->QTDF>0,STR0041,STR0042) } )
		
		TRH->( dbclosearea() )
		TRP->( dbclosearea() )
		TRF->( dbclosearea() )
		
	endif
	
	(cArqTrb)->( dbskip() )
end
(cArqTrb)->( dbclosearea() )

if len(aBrowse) == 0
	AAdd(aBrowse ,{.F.,Space(5),Space(5),Space(5),Space(3),Space(3),Space(3)} )
endif

oBrowse:SetArray(aBrowse)
oBrowse:bLine := {||{ If(aBrowse[oBrowse:nAt,01],oMarked,oNoMarked),;
											aBrowse[oBrowse:nAt,02],;
											aBrowse[oBrowse:nAt,03],;
											aBrowse[oBrowse:nAt,04],;
											aBrowse[oBrowse:nAt,05],;
											aBrowse[oBrowse:nAt,06],;
											aBrowse[oBrowse:nAt,07] } }
oBrowse:Refresh()

if len(aBrowse) > 0 .and. !empty(aBrowse[1,1])
	cNumRows := len(aBrowse)
endif
oNumRows := TGET():Create(oWizard:oMPanel[3])
oNumRows:cName := "oNumRows"
oNumRows:nLeft := 005
oNumRows:nTop := oBrowse:nHeight+30
oNumRows:nWidth := 30
oNumRows:nHeight := 19
oNumRows:lShowHint := .F.
oNumRows:lReadOnly := .F.
oNumRows:Align := 0
oNumRows:cVariable := "cNumRows"
oNumRows:bSetGet := {|u| If(PCount()>0,cNumRows:=u,cNumRows) }
oNumRows:lVisibleControl := .T.
oNumRows:lPassword := .F.
oNumRows:lHasButton := .F.
oNumRows:bValid := {|| .T. }
oNumRows:bWhen  := {|| .F. }

TSay():New( 123, oNumRows:nWidth-10, {|| STR0043 }, oWizard:oMPanel[3],,,,,, .T.,,, 200, 08,,,,,, ) //"Total de registros"

lChk := .T.
oChk:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPM810SimuบAutor  ณAlberto Deviciente  บ Data ณ 29/Dez/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณListando as Simulacoes relativas a gera็ใo da Folha de      บฑฑ
ฑฑบ          ณde Pagamento na tabela INT_TAREFA.                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GPM810Simu(aCodSimula)                                                     
Local cAlias 	:= GetNextAlias()
Local cQuery 	:= ""  

aCodSimula := {}
Aadd(aCodSimula,STR0044) //"Selecione a Simula็ใo..."

cQuery := "select TAR_CODSIMULAC "
cQuery += "  from INT_TAREFA "
cQuery += " where TAR_COLIGADA = "+alltrim(str(val(SM0->M0_CODIGO)))
cQuery += "   and TAR_FILIAL = '"+SM0->M0_CODFIL+"'"
cQuery += "   and TAR_STATUSIMPORT IN ('1','3')" //Somente registros que ainda nao foram processados (1=Nao Processado; 3=Inconsistente)
cQuery += " group by TAR_CODSIMULAC, TAR_DATAINI "
cQuery += " order by TAR_DATAINI DESC"
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

while (cAlias)->( !EoF() )
	Aadd( aCodSimula, (cAlias)->TAR_CODSIMULAC )
	(cAlias)->( dbskip() )
end
(cAlias)->( dbCloseArea() )

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPM810CPn1บAutor  ณAlberto Deviciente  บ Data ณ 29/Dez/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCarga Inicial dos dados relativos ao primeiro painel.       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GPM810CPn1(dDt1Mat, dDt2Mat)
Local cSQL 		:= ""
Local cAlias 	:= GetNextAlias()

dDt1Mat    	:= Ctod("  /  /  ")
dDt2Mat  	:= Ctod("  /  /  ")
cGetMatriI 	:= Space(6)
cGetMatriF 	:= Space(6)
cGetCCustI 	:= Space(9)
cGetCCustF 	:= Space(9)

//Efetuando filtros relativos a simula็ใo selecionada
cSQL := "select "
if lMSSQL
	cSQL += " MAX(convert(varchar(8),TAR_DATAINI,112)) DTI "
else
	cSQL += " MAX(to_char(TAR_DATAINI,'YYYYMMDD')) DTI "
endif
cSQL += "  from INT_TAREFA "
cSQL += " where TAR_COLIGADA = "+alltrim(str(val(SM0->M0_CODIGO)))
cSQL += "   and TAR_FILIAL = '"+SM0->M0_CODFIL+"'"
cSQL += "   and TAR_CODSIMULAC = '"+Rtrim(cCodSimula)+"'"

cSQL := ChangeQuery( cSQL )
dbUseArea( .T., "TopConn", TCGenQry(,,cSQL), cAlias, .F., .F. )
if (cAlias)->( !eof() )
	dDt1Mat := StoD((cAlias)->DTI) 
endif
(cAlias)->( dbCloseArea() )

cSQL := "select "
if lMSSQL
	cSQL += " MAX(convert(varchar(8),TAR_DATAFIM,112)) DTF "
else
	cSQL += " MAX(to_char(TAR_DATAFIM,'YYYYMMDD')) DTF "
endif
cSQL += "  from INT_TAREFA "
cSQL += " where TAR_COLIGADA = "+alltrim(str(val(SM0->M0_CODIGO)))
cSQL += "   and TAR_FILIAL = '"+SM0->M0_CODFIL+"'"
cSQL += "   and TAR_CODSIMULAC = '"+Rtrim(cCodSimula)+"'"
cSQL := ChangeQuery( cSQL )
dbUseArea( .T., "TopConn", TCGenQry(,,cSQL), cAlias, .F., .F. )
if (cAlias)->( !eof() ) 
	dDt2Mat := StoD((cAlias)->DTF) 
endif
(cAlias)->( dbCloseArea() )

cSQL := "select MIN(TAR_CODPROF) MATI from INT_TAREFA "
cSQL += " where TAR_COLIGADA = "+alltrim(str(val(SM0->M0_CODIGO)))
cSQL += "   and TAR_FILIAL = '"+SM0->M0_CODFIL+"'"
cSQL += "   and TAR_CODSIMULAC = '"+Rtrim(cCodSimula)+"'"
cSQL := ChangeQuery( cSQL )
dbUseArea( .T., "TopConn", TCGenQry(,,cSQL), cAlias, .F., .F. )                       
if (cAlias)->( !eof() )
	cGetMatriI := (cAlias)->MATI 
endif
(cAlias)->( dbCloseArea() )

cSQL := "select MAX(TAR_CODPROF) MATF from INT_TAREFA "
cSQL += " where TAR_COLIGADA = "+alltrim(str(val(SM0->M0_CODIGO)))
cSQL += "   and TAR_FILIAL = '"+SM0->M0_CODFIL+"'"
cSQL += "   and TAR_CODSIMULAC = '"+Rtrim(cCodSimula)+"'"
cSQL := ChangeQuery( cSQL )
dbUseArea( .T., "TopConn", TCGenQry(,,cSQL), cAlias, .F., .F. )
if (cAlias)->( !eof() )
	cGetMatriF := (cAlias)->MATF
endif
(cAlias)->( dbCloseArea() )

cSQL := "select MIN(TAR_CCUSTO) CCUSI from INT_TAREFA "
cSQL += " where TAR_COLIGADA = "+alltrim(str(val(SM0->M0_CODIGO)))
cSQL += "   and TAR_FILIAL = '"+SM0->M0_CODFIL+"'"
cSQL += "   and TAR_CODSIMULAC = '"+Rtrim(cCodSimula)+"'"
cSQL := ChangeQuery( cSQL )
dbUseArea( .T., "TopConn", TCGenQry(,,cSQL), cAlias, .F., .F. )
if (cAlias)->( !eof() )
	cGetCCustI := (cAlias)->CCUSI
endif
(cAlias)->( dbCloseArea() )

cSQL := "select MAX(TAR_CCUSTO) CCUSF from INT_TAREFA "
cSQL += " where TAR_COLIGADA = "+alltrim(str(val(SM0->M0_CODIGO)))
cSQL += "   and TAR_FILIAL = '"+SM0->M0_CODFIL+"'"
cSQL += "   and TAR_CODSIMULAC = '"+Rtrim(cCodSimula)+"'"
cSQL := ChangeQuery( cSQL )
dbUseArea( .T., "TopConn", TCGenQry(,,cSQL), cAlias, .F., .F. )
if (cAlias)->( !eof() ) 
	cGetCCustF := (cAlias)->CCUSF
endif
(cAlias)->( dbCloseArea() )

oDt1Mat:Refresh()
oDt2Mat:Refresh()
oGetMatriI:Refresh()
oGetMatriF:Refresh()
oGetCCusto:Refresh()
oGetCCustF:Refresh() 
oCodSimula:SetFocus()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPM810CkPrบAutor  ณAlberto Deviciente  บ Data ณ 29/Dez/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMarca o Professor.                                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GPM810CkPr(oChk)
Local nCount := 0

if !empty(oBrowse:AARRAY[oBrowse:nAt,2])
	oBrowse:AARRAY[oBrowse:nAt,1] := !oBrowse:AARRAY[oBrowse:nAt,1]
	aBrowse := aClone(oBrowse:AARRAY)
	oBrowse:Refresh()
else
	lChk := .F.
endif

aEval( aBrowse, { |x| nCount += iif( x[1], 1, 0 ) } )

if len(aBrowse) == nCount
	lChk := .T.
else
	lChk := .F.
endif

oChk:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma ณGPM810CkAllบAutor  ณAlberto Deviciente  บ Data ณ 29/Dez/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMarca todos os registros.                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GPM810CkAll()

if len(oBrowse:AARRAY) == 1 .and. empty(oBrowse:AARRAY[1][2])
	Return
endif

aEval( oBrowse:AARRAY, { |x| x[1] := lChk } )

aBrowse := aClone(oBrowse:AARRAY)
oBrowse:Refresh()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPM810VPn2บAutor  ณAlberto Deviciente  บ Data ณ 29/Dez/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida dados digitados no painel 2                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GPM810VPn2(dDtIni,dDtFim)
Local lRet := .T.
Local cMesAno := GetMv("MV_FOLMES")


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se foi selecionada a simulacaoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if alltrim(cCodSimula) == "Selecione a Simula็ใo..."
	MsgStop(STR0045) //"Selecione a simula็ใo."
	lRet := .F.
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se foi selecionada Situacoes de Funcionarios   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lRet .and. empty(cGetSitFun)
	MsgStop(STR0067) //"As Situa็๕es de Funcionแrios a considerar no processamento devem ser informadas."
	lRet := .F.
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se o Mes e Ano que esta sendo processado eh valido de acordo com o conceito do parametro da folha: MV_FOLMES ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lRet .and. !empty(cMesAno)
	if cMesAno <> AnoMes(dDtIni)
		Aviso( STR0068, STR0069 + SubStr(cMesAno,5,2)+"/"+SubStr(cMesAno,1,4), { "Ok"} )
		lRet := .F.
	elseif cMesAno <> AnoMes(dDtFim)
		Aviso( STR0068, STR0070 + SubStr(cMesAno,5,2)+"/"+SubStr(cMesAno,1,4), { "Ok"} )
		lRet := .F.
	endif
endif


Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPM810VPn3บAutor  ณAlberto Deviciente  บ Data ณ 29/Dez/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida dados informados no painel 3                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GPM810VPn3()
Local lRet := .F.
Local nInd := 0

for nInd := 1 to len(oBrowse:AARRAY)
	if oBrowse:AARRAY[nInd,1]
		lRet := .T.
		Exit
	endif
next nInd

if !lRet
	MsgStop(STR0046) //"Ao menos um professor deve ser selecionado."
endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPM810ProcบAutor  ณAlberto Deviciente  บ Data ณ 29/Dez/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณChama a execucao do processamento.                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GPM810Proc()

if cPaisLoc == "BRA"
	Processa( { |lEnd| GPM810ExBR() }, STR0047 ) //"Processando..."
elseif cPaisLoc == "MEX"
	Processa( { |lEnd| GPM810ExMX() }, STR0047 ) //"Processando..."
endif

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPM810ExBrบAutor  ณAlberto Deviciente  บ Data ณ 30/Dez/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta o processamento da FOLHA BRASIL                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function GPM810ExBR()
Local cQuery  		:= ""   
Local nMVSeman 		:= GetNewPar('MV_ACSEMAN', 4.5) //Para calculo exclusivo da Folha de Pagamento
Local cArqTRB 		:= ""
Local cInd1TRB 		:= ""
Local aCampoTRB 	:= {}
Local cIDAtivid 	:= ""
Local nQtdHoras 	:= 0
Local nQtdFaltas 	:= 0
Local nVlrTot		:= 0
Local nQtdSemanas 	:= 0
Local nVlrTarefa 	:= 0
Local lOk 			:= .T.
Local nCount 		:= 0
Local cCountTot		:= ""
Local nCountReg		:= 0
Local cINProfs 		:= ""
Local cMsgSR5 		:= ""
Local nDiasMes 		:= 30 //Qtde. de dias a ser considerado no Mes Comercial
Local nDiasPeriodo 	:= 0
Local nFator		:= 0
Local cTitulacao   	:= ""
Local lSeekTaref    := .F.
Local cChave    	:= ""
Local cContexto     := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define os campos do Arquivo de Trabalho    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aCampoTRB := {	{ "TRB_TAREFA"	, "C",  3, 0 },;
				{ "TRB_DESCRI"	, "C", 30, 0 },;
				{ "TRB_VALOR" 	, "N", 12, 4 },;
				{ "TRB_VERBA"	, "C",  3, 0 },;
				{ "TRB_CODTIT"	, "C",  2, 0 },;
				{ "TRB_TIPFAL"	, "C",  1, 0 },;
				{ "TRB_CODATV"	, "C", 15, 0 } }

if lUsaContex
	aAdd( aCampoTRB, { "TRB_CONTEX"	, "C", 2, 0 } )
endif

if Select("TRB") > 0
	dbSelectArea("TRB")
	dbCloseArea()
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria o Arquivo de Trabalho  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cArqTRB := CriaTrab(aCampoTRB, .T.)
dbUseArea(.T.,,cArqTRB,"TRB",.F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria Indice 1 do Arquivo de Trabalho  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cInd1TRB := CriaTrab(Nil, .F.)
IndRegua("TRB",cInd1TRB,"TRB_CODTIT + TRB_TIPFAL + TRB_CODATV"+if(lUsaContex," + TRB_CONTEX",""),,,STR0048) //"Indexando Arquivo de Trabalho"
dbClearIndex()

//Abre o indice do Arquivo de Trabalho
dbSetIndex(cInd1TRB + OrdBagExt())

//Alimenta o TRB com as tarefas/verbas, titulacao cadastradas na tabela SRX conforme campos da tabela SR5 (SIGAGPE)
GPM810TaVe(aCampoTRB)

//Filtra somente os professores selecionados
aEval( aBrowse, { |x| cINProfs += iif(x[1] .and. !(alltrim(x[2]) $ cINProfs), "'"+alltrim(x[2])+"',", "" ) } )

//Retira a ultima virgula
cINProfs := SubStr(cINProfs,1,len(cINProfs)-1)

cQuery := "SELECT TAR_COLIGADA, TAR_FILIAL, TAR_CODPROF, TAR_TITULACAO, TAR_CCUSTO, "
if lMSSQL
	cQuery += " convert(varchar(8),TAR_DATAINI,112) TAR_DATAINI, "
	cQuery += " convert(varchar(8),TAR_DATAFIM,112) TAR_DATAFIM, "
else                                                                          
	cQuery += " to_char(TAR_DATAINI,'YYYYMMDD') TAR_DATAINI, "
	cQuery += " to_char(TAR_DATAFIM,'YYYYMMDD') TAR_DATAFIM, "
endif
cQuery += " TAR_AULASEMANA, TAR_QTDNOT, TAR_VALORFIXO, TAR_VALORHORA, TAR_QTDHORA, TAR_CODGRUPOATIV, TAR_IDATIVIDADE, "
cQuery += " TAR_TIPOFALTA, TAR_QTDFALTA, TAR_TIPOTAREFA, TAR_ID, TAR_ITEMCONTABIL, TAR_CLASSEVALOR "
if lUsaContex
	cQuery += ", TAR_CONTEXTO "
endif
if lTarTIPOATV
	cQuery += ", TAR_TIPOATV "
endif

cQuery += "  FROM INT_TAREFA "
cQuery += " where TAR_COLIGADA = "+alltrim(str(val(SM0->M0_CODIGO)))
cQuery += "   and TAR_FILIAL = '"+SM0->M0_CODFIL+"'"
cQuery += "   and TAR_CODSIMULAC = '"+Rtrim(cCodSimula)+"'"
cQuery += "   and TAR_CODPROF in ("+cINProfs+")"
cQuery += "   and TAR_STATUSIMPORT IN ('1','3')" //Somente registros que ainda nao foram processados
cQuery += " order by TAR_CODPROF, TAR_TIPOTAREFA"
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "PROFS", .F., .F. )

PROFS->( dbEval( {|| nCount++ } ) )
PROFS->( dbGoTop() )

if GetNewPar("MV_GPRMCME", .F.) //Descosidera o calculo do periodo processado (Data Inicial / Data Final). Neste caso Subentende-se que o periodo que sera processado sera sempre mensal (padrao 30 dias)
	//Considera o Fator (conforme parametro MV_ACSEMAN) a ser aplicado no Calculo de horas para o periodo padrao de 30 dias ao Mes
	nFator := nMVSeman
else
	//Calcula qtos dias serao considerados no periodo Inicial e Final
	nDiasPeriodo := (sTod(PROFS->TAR_DATAFIM) - sTod(PROFS->TAR_DATAINI))+1

	//Calcula o Fator a ser aplicado no Calculo de horas de acordo com o Numero de Dias considerado no periodo Inicial e Final
	nFator := (nMVSeman / nDiasMes) * nDiasPeriodo
endif

cCountTot := alltrim(str(nCount))

dbSelectArea("SRA")
SRA->( dbSetOrder(1) ) //RA_FILIAL+RA_MAT

TRB->(dbSetOrder(1)) //"TRB_CODTIT + TRB_TIPFAL + TRB_CODATV + TRB_CONTEX"

ProcRegua( nCount )

aInconsSR5 := {}

if PROFS->( !EoF())
	while PROFS->( !EoF()) //Percorre todos os professores selecionados
		
		lOk := .T.
		nCountReg++
		
		IncProc(STR0049 +alltrim(str(nCountReg))+STR0050+cCountTot)
		
		//Busca a Titulacao do Professor
		SRA->( dbSeek(xFilial("SRA")+PROFS->TAR_CODPROF) )
		cTitulacao := SRA->RA_CODTIT
		
		if PROFS->TAR_TIPOTAREFA == "H" //Tratamento para HORA AULA
			
			cIDAtivid := Space(15)
			cChave := StrZero(val(PROFS->TAR_TITULACAO),2) + PROFS->TAR_TIPOFALTA + cIDAtivid
			
			TRB->(dbGoTop())
			if lUsaContex
				cContexto := cValToChar(PROFS->TAR_CONTEXTO)
				//Tenta encontrar a tarefa com Contexto Primeiro, se nao encontrar, tenta de novo sem considerar o contexto
				//Mesmo se for valor hora nativo do RM, precisa posicionar para coletar a verba a ser utilizada.
				lSeekTaref := TRB->( dbSeek( cChave + cContexto ) ) .or. TRB->( dbSeek( cChave + Space(2) ) )
			else
				lSeekTaref := TRB->( dbSeek( cChave ) )
			endif
			
			if lSeekTaref
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณFaz o calculo do valor das HORAS AULA trabalhadas    ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				nQtdSemanas	:= 0
				
				//Qtd. hora/aula considerada no periodo para o professor = Qtde. Hora Aula Semanal * Fator
				nQtdHoras := Round(PROFS->TAR_QTDHORA,2) * nFator
				
 				if PROFS->TAR_VALORFIXO > 0
	 				//Valor Fixo
 					nVlrTot := PROFS->TAR_VALORFIXO
					
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณInclui ou altera registro na tabela SRC       ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					GPM810SRC(alltrim(PROFS->TAR_CODPROF),alltrim(TRB->TRB_VERBA),alltrim(PROFS->TAR_CCUSTO),;
						alltrim(PROFS->TAR_ITEMCONTABIL),alltrim(PROFS->TAR_CLASSEVALOR),PROFS->TAR_DATAINI,;
						PROFS->TAR_DATAFIM,nQtdHoras,nVlrTot)					
 				Else
					//Coleta o valor Hora do Professor
					//O mesmo pode estar presente no RM ou no Protheus. Vide Documenta็ใo.
					If PROFS->TAR_VALORHORA > 0
						//Valor da RM
						nVlrTarefa := PROFS->TAR_VALORHORA
					else                                             
                       //Valor do Protheus
       	 				nVlrTarefa 	:= TRB->TRB_VALOR
				    endif
 
 					//Calcula o valor
					nVlrTot := Round(nVlrTarefa * nQtdHoras,2)

					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณInclui ou altera registro na tabela SRO       ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					GPM810SRO(alltrim(PROFS->TAR_CODPROF),alltrim(TRB->TRB_TAREFA),alltrim(PROFS->TAR_CCUSTO),;
						alltrim(PROFS->TAR_ITEMCONTABIL),alltrim(PROFS->TAR_CLASSEVALOR),PROFS->TAR_DATAINI,PROFS->TAR_DATAFIM,;
						PROFS->TAR_TIPOTAREFA,nQtdSemanas,nQtdHoras,nVlrTarefa,nVlrTot,alltrim(TRB->TRB_VERBA),PROFS->TAR_AULASEMANA)
				endif
				
			else
				//Se nao encontrou a tarefa cadastrada, entao exibe LOG informando a inconsistencia
				cMsgSR5 := STR0051+PROFS->TAR_TITULACAO + ")"
				if aScan(aInconsSR5, cMsgSR5 ) == 0
					aAdd(aInconsSR5, cMsgSR5 )
				endif
				lOk := .F.
			endif
			
		elseif PROFS->TAR_TIPOTAREFA == "P" //Tratamento para ATIVIDADES EXTRAS
			
			cQuery := "SELECT ATI_ID "
			cQuery += "  FROM INT_ATIVIDADE "
			cQuery += " WHERE ATI_IDATIVIDADE = "+alltrim(str(PROFS->TAR_IDATIVIDADE))
			if lTarTIPOATV
				cQuery += "   AND ATI_TIPOATV = '"+PROFS->TAR_TIPOATV+"'"
			else
				cQuery += "   AND ATI_TIPOATV = '"+PROFS->TAR_CODGRUPOATIV+"'"
			endif
			cQuery := ChangeQuery( cQuery )
			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "ATIVID", .F., .F. )
			
			cIDAtivid := PadR(alltrim(Str(ATIVID->ATI_ID)),15)
			ATIVID->( dbCloseArea() )
			
			cChave := StrZero(val(PROFS->TAR_TITULACAO),2) + PROFS->TAR_TIPOFALTA + cIDAtivid
			
			TRB->(dbGoTop())
			if lUsaContex
				cContexto := cValToChar(PROFS->TAR_CONTEXTO)
				//Tenta encontrar a tarefa com Contexto Primeiro, se nao encontrar, tenta de novo sem considerar o contexto
				//Mesmo se for valor hora nativo do RM, precisa posicionar para coletar a verba a ser utilizada.
				lSeekTaref := TRB->( dbSeek( cChave + cContexto ) ) .or. TRB->( dbSeek( cChave + Space(2) ) )
			else
				lSeekTaref := TRB->( dbSeek( cChave ) )
			endif
			
			if lSeekTaref
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณFaz o calculo do valor das ATIVIDADES  ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				nQtdSemanas	:= 0
				
				//Coleta o valor Hora do Professor
				//O mesmo pode estar presente no RM ou no Protheus. Vide Documenta็ใo.
				If PROFS->TAR_VALORHORA > 0
					//Valor da RM
					nVlrTarefa := PROFS->TAR_VALORHORA
				else                                             
                    //Valor do Protheus
					nVlrTarefa 	:= TRB->TRB_VALOR
			    endif
								
				//Qtde. de Horas
				nQtdHoras := Round(PROFS->TAR_QTDHORA,2)
				
				//Calcula o valor
				nVlrTot := Round(nVlrTarefa * nQtdHoras,2) 
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณInclui ou altera registro na tabela SRO       ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				GPM810SRO(alltrim(PROFS->TAR_CODPROF),alltrim(TRB->TRB_TAREFA),alltrim(PROFS->TAR_CCUSTO),;
					alltrim(PROFS->TAR_ITEMCONTABIL),alltrim(PROFS->TAR_CLASSEVALOR),PROFS->TAR_DATAINI,PROFS->TAR_DATAFIM,;
					PROFS->TAR_TIPOTAREFA,nQtdSemanas,nQtdHoras,nVlrTarefa,nVlrTot,alltrim(TRB->TRB_VERBA),PROFS->TAR_AULASEMANA)
			else
				//Se nao encontrou a tarefa cadastrada, entao exibe LOG informando a inconsistencia
				cMsgSR5 := STR0052 +PROFS->TAR_TITULACAO + ")"
				if aScan(aInconsSR5, cMsgSR5 ) == 0
					aAdd(aInconsSR5, cMsgSR5 )
				endif
				lOk := .F.
				
			endif

		elseif PROFS->TAR_TIPOTAREFA == "F" //Tratamento para FALTAS
			
			cIDAtivid := Space(15)
			
			cChave := StrZero(val(PROFS->TAR_TITULACAO),2) + PROFS->TAR_TIPOFALTA + cIDAtivid
			
			TRB->(dbGoTop())
			if lUsaContex
				cContexto := cValToChar(PROFS->TAR_CONTEXTO)
				//Tenta encontrar a tarefa com Contexto Primeiro, se nao encontrar, tenta de novo sem considerar o contexto
				//Mesmo se for valor hora nativo do RM, precisa posicionar para coletar a verba a ser utilizada.
				lSeekTaref := TRB->( dbSeek( cChave + cContexto ) ) .or. TRB->( dbSeek( cChave + Space(2) ) )
			else
				lSeekTaref := TRB->( dbSeek( cChave ) )
			endif
			
			if lSeekTaref
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณFaz o calculo do valor das FALTAS  ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				nQtdSemanas	:= 0
						
				//Coleta o valor Hora do Professor
				//O mesmo pode estar presente no RM ou no Protheus. Vide Documenta็ใo.
				If PROFS->TAR_VALORHORA > 0
					//Valor da RM
					nVlrTarefa := PROFS->TAR_VALORHORA
				else                                             
                    //Valor do Protheus
                    nVlrTarefa 	:= TRB->TRB_VALOR
			    endif
								
				//Qtde. de faltas
				nQtdFaltas 	:= Round(PROFS->TAR_QTDFALTA,2)
				
				//Calcula o valor
				nVlrTot := Round(nVlrTarefa * nQtdFaltas,2)
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณInclui ou altera registro na tabela SRO       ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				GPM810SRO(alltrim(PROFS->TAR_CODPROF),alltrim(TRB->TRB_TAREFA),alltrim(PROFS->TAR_CCUSTO),;
					alltrim(PROFS->TAR_ITEMCONTABIL),alltrim(PROFS->TAR_CLASSEVALOR),PROFS->TAR_DATAINI,PROFS->TAR_DATAFIM,;
					PROFS->TAR_TIPOTAREFA,nQtdSemanas,nQtdFaltas,nVlrTarefa,nVlrTot,alltrim(TRB->TRB_VERBA),PROFS->TAR_AULASEMANA)
			else
				//Se nao encontrou a tarefa cadastrada, entao exibe LOG informando a inconsistencia
				cMsgSR5 := STR0053 + PROFS->TAR_TITULACAO + ")"
				if aScan(aInconsSR5, cMsgSR5 ) == 0
					aAdd(aInconsSR5, cMsgSR5 )
				endif
				lOk := .F.
			endif

		else
			cMsgSR5 := STR0054 + PROFS->TAR_TIPOTAREFA + ")"
			if aScan(aInconsSR5, cMsgSR5 ) == 0
				aAdd(aInconsSR5, cMsgSR5 )
			endif
			lOk := .F.
		endif
		
		if lOk //Atualiza a tabela INT_TAREFA com TAR_STATUSIMPORT -> "2=Processado"
			GPM810AtINT(alltrim(Str(PROFS->TAR_ID)))
		endif
		
		PROFS->( dbSkip())
	end
	
	PROFS->( dbCloseArea() )
	
else
	MsgStop(STR0055) //"Nenhum registro foi encontrado para processamento na tabela INT_TAREFA."
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Apaga o Arquivo de Trabalho TRB e o Indice.                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
TRB->(dbCloseArea())

FErase(cArqTRB  + ".DBF")
FErase(cInd1TRB + OrdBagExt())

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPM810TaVeบAutor  ณAlberto Deviciente  บ Data ณ 30/Dez/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca as tarefas/verbas, titulacao cadastradas na tabela SRXบฑฑ
ฑฑบ          ณconforme campos da tabela SR5 (SIGAGPE)                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GPM810TaVe(aCampoTRB)
Local cQuery := ""
Local aSR5 := {}
Local nX
Local cCmpsSR5 := ""
Local lSkip := .T.

//Campos que serao considerados da tabela SR5 (SIGAGPE)
cCmpsSR5 := "'X59_CODTA1','X59_DESCRI','X59_VALUNI','X59_CODVER','X59_CODTIT','X59_TIPFAL','X59_CODATV'"
if lUsaContex
	cCmpsSR5 += ",'X59_CONTEX'"
endif

//Procura registros na tabela SR5 (SIGAGPE), para pegar a estrutura dos campos conforme cadastrado
cQuery := "select R5_DEONDE, R5_DE, R5_QUANTOS, R5_REG "
cQuery += "  from SIGAGPE "
cQuery += " where R5_FILIAL = '"+xFilial("SR5")+"'"
cQuery += "   and R5_ARQUIVO = 'X59'" //X59=Tarefas
cQuery += "   and R5_CAMPO IN ( "+cCmpsSR5+" )"
cQuery += "   and R5_POSICAO <> ( '"+Space(TamSX3("R5_POSICAO")[1])+"' )"
cQuery += "   and D_E_L_E_T_ = ' '"
cQuery += " order by R5_ORDEM"
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TMPSR5", .F., .F. )

while TMPSR5->( !EoF() )
	aAdd( aSR5, { SubStr(alltrim(TMPSR5->R5_DEONDE),1,6), TMPSR5->R5_DE, TMPSR5->R5_QUANTOS, TMPSR5->R5_REG} )
	TMPSR5->( dbSkip() )
end

TMPSR5->( dbCloseArea() )

cQuery := "select RX_COD, RX_TXT"
cQuery += "  from "+RetSQLName("SRX")
cQuery += " where RX_FILIAL = '"+xFilial("SRX")+"'"
cQuery += "   and RX_TIP = '59'" //59=Tarefas
cQuery += "   and D_E_L_E_T_ = ' '"
cQuery += " order by RX_COD"
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TMPSRX", .F., .F. )

while TMPSRX->( !EoF() )
	lSkip := .T.
	RecLock("TRB", .T.)
	for nX := 1 to len(aSR5)
		if aSR5[nX][4] == "02" .and. lSkip
			TMPSRX->( dbSkip() )
			lSkip := .F.
		endif
		if aCampoTRB[nX][1] == "TRB_VALOR"
			TRB->&(aCampoTRB[nX][1]) := Val(SubStr(TMPSRX->&(aSR5[nX][1]),aSR5[nX][2],aSR5[nX][3]))
		else
			TRB->&(aCampoTRB[nX][1]) := SubStr(TMPSRX->&(aSR5[nX][1]),aSR5[nX][2],aSR5[nX][3])
		endif
	next nX
	TRB->( MsUnLock() )
	
	TMPSRX->( dbSkip() )
end

TMPSRX->( dbCloseArea() )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPM810SRC บAutor  ณAlberto Deviciente  บ Data ณ 30/Dez/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInclui ou altera registro na tabela SRC                     บฑฑ
ฑฑบ          ณ (Valor Fixo por periodo)                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GPM810SRC(cMatPrf,cVerba,cCCusto,cItemCTB,cClassVL,cDtIni,cDtFim,nQtdHoras,nValor)
Local cQuery 	:= ""

dbSelectArea("SRC")

//Verificando se ja existe registro incluso na tabela SRC
cQuery := "select R_E_C_N_O_ RECSRC"
cQuery += "  from "+RetSQLName("SRC")
cQuery += " where RC_FILIAL	 = '"+xFilial("SRC")+"'"
cQuery += "   and RC_MAT	 = '"+cMatPrf+"'"
cQuery += "   and RC_PD		 = '"+cVerba+"'"
cQuery += "   and RC_CC		 = '"+cCCusto+"'"
cQuery += "   and D_E_L_E_T_ = ' '"
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRYSR", .F., .F. )

if QRYSR->( EoF() ) //Nao encontrou, entao inclui
	RecLock("SRC", .T.)
	SRC->RC_FILIAL	:= xFilial("SRC")
	SRC->RC_MAT		:= cMatPrf
	SRC->RC_PD		:= cVerba
	SRC->RC_CC		:= cCCusto
	SRC->RC_PARCELA	:= 1
	SRC->RC_TIPO1	:= "V" //H=Horas; V=Valor; D=Dias
	SRC->RC_TIPO2	:= "G"
	SRC->RC_HORAS	:= nQtdHoras
	SRC->RC_VALOR	:= nValor
	SRC->RC_DATA	:= sToD(cDtIni)
	SRC->RC_ITEMCTB	:= cItemCTB
	SRC->RC_CLASSVL	:= cClassVL
	SRC->( MsUnlock() )
else
	SRC->( dbGoTo(QRYSR->RECSRC) )
	RecLock("SRC", .F.)
	SRC->RC_PARCELA	:= 1
	SRC->RC_TIPO1	:= "V"
	SRC->RC_TIPO2	:= "G"
	SRC->RC_HORAS	:= nQtdHoras
	SRC->RC_VALOR	:= nValor
	SRC->RC_DATA	:= sToD(cDtIni)
	SRC->( MsUnlock() )
endif

QRYSR->( dbCloseArea() )

dbSelectArea("SRC")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPM810SRO บAutor  ณAlberto Deviciente  บ Data ณ 30/Dez/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInclui ou altera registro na tabela SRO                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GPM810SRO(cMatPrf,cTarefa,cCCusto,cItemCTB,cClassVL,cDtIni,cDtFim,cTipoTar,nQtdSemanas,nQtdHoras,nVlrTarefa,nVlrTot,cVerba,nAulaSem)
Local cQuery 	:= ""
Local cTipo	 	:= "2" //1=Fixa; 2=Variavel

dbSelectArea("SRO")

//Verifica se ja existe o registro incluso na tabela SRO
cQuery := "select R_E_C_N_O_ RECSRO "
cQuery += "  from "+RetSQLName("SRO")
cQuery += " where RO_FILIAL	 = '"+xFilial("SRO")+"'"
cQuery += "   and RO_MAT	 = '"+cMatPrf+"'"
cQuery += "   and RO_DATA between '"+cDtIni+"' and '"+cDtIni+"'"
cQuery += "   and RO_CODTAR	 = '"+cTarefa+"'"
cQuery += "   and RO_CC	 = '"+cCCusto+"'"
cQuery += "   and D_E_L_E_T_ = ' '"
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRYSR", .F., .F. )

if QRYSR->( EoF() ) //Nao encontrou, entao inclui
	RecLock("SRO", .T.)
	SRO->RO_FILIAL	:= xFilial("SRO")
	SRO->RO_MAT		:= cMatPrf
	SRO->RO_TIPO	:= cTipo
	SRO->RO_DATA	:= sToD(cDtIni)
	SRO->RO_DATAATE	:= sToD(cDtFim)
	SRO->RO_CODTAR	:= cTarefa
	SRO->RO_QTDSEM	:= nQtdSemanas
	SRO->RO_QUANT	:= nQtdHoras
	SRO->RO_VALOR	:= nVlrTarefa
	SRO->RO_VALTOT	:= nVlrTot
	SRO->RO_CC		:= cCCusto
	SRO->RO_VERBA	:= cVerba
	SRO->RO_ITEMCTB	:= cItemCTB
	SRO->RO_CLASSVL := cClassVL

	//Grava a quantidade de aulas por semana.
	//Por enquanto esta coletando o valor atraves da Gp810GetAu pois RM nao esta gravando em TAR_AULASEMANA 
	If alltrim(cTipoTar) == "H"
		If nAulaSem <= 0
			//Se na INT_TAREFA valor eh zero, entao busca na base da RM ### TEMPORARIAMENTE_SIGA3286
			nAulaSem := ClsGetAula(cMatPrf,cDtIni,cDtFim)
		EndIf
		SRO->RO_QTDSEM := nAulaSem
	EndiF
	
	SRO->( MsUnlock() )
else //Atualiza registro existente
	SRO->( dbGoTo(QRYSR->RECSRO) )
	RecLock("SRO", .F.)
	SRO->RO_TIPO	:= cTipo
	SRO->RO_DATA	:= sToD(cDtIni)
	SRO->RO_DATAATE	:= sToD(cDtFim)
	SRO->RO_QTDSEM	:= nQtdSemanas
	SRO->RO_QUANT	:= nQtdHoras
	SRO->RO_VALOR	:= nVlrTarefa
	SRO->RO_VALTOT	:= nVlrTot
	SRO->RO_CC		:= cCCusto
	SRO->RO_VERBA	:= cVerba
	SRO->RO_ITEMCTB	:= cItemCTB
	SRO->RO_CLASSVL := cClassVL
	
	//Grava a quantidade de aulas por semana.
	//Por enquanto esta coletando o valor atraves da Gp810GetAu pois RM nao esta gravando em TAR_AULASEMANA 
	If alltrim(cTipoTar) == "H"
		If nAulaSem <= 0
			//Se na INT_TAREFA valor eh zero, entao busca na base da RM ### TEMPORARIAMENTE_SIGA3286
			nAulaSem := ClsGetAula(cMatPrf,cDtIni,cDtFim)
		EndIf
		SRO->RO_QTDSEM := nAulaSem
	EndiF
	
	SRO->( MsUnlock() )
endif

QRYSR->( dbCloseArea() )

dbSelectArea("SRO")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma ณGPM810AtINTบAutor  ณAlberto Deviciente  บ Data ณ 30/Dez/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza tabela INT_TAREFA para Status "2=Processado"       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GPM810AtINT(cTAR_ID)
Local cQuery 	:= ""

cQuery := "UPDATE INT_TAREFA SET TAR_STATUSIMPORT = '2', TAR_OBSIMPORT = ' '"
cQuery += " WHERE TAR_ID = "+cTAR_ID
if TCSQLExec( cQuery ) < 0
	MsgStop( STR0057 + STR0056 + TcSqlError()) //"Ocorreu erro ao tentar atualizar a tabela INT_TAREFA. "
else
	TcSqlExec("commit") 
endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma ณGPM810BkPn3บAutor  ณAlberto Deviciente  บ Data ณ 05/Jan/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Guarda o codigo da simulacao anterior.                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GPM810BkPn3()
cCodSimAnt:=cCodSimula
cSitFunAnt:=cGetSitFun
cProcDeAnt:=cProcDe
cProcAtAnt:=cProcAt
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPM810BrowบAutor  ณAlberto Deviciente  บ Data ณ 29/Dez/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao para preenchimento de Browse de Log de Inconsistenciaบฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GPM810Brow()      
Local nInd := 0
Local cQuery := ""

aBrowse4 := {}

TcSqlExec('delete from INT_SR5INCOSNSIS') 
TcSqlExec("commit") 

for nInd:=1 to len(aInconsSR5)
	//Antes de inserir verifica se jah existe
	cQuery := "select count(*) QTD "
	cQuery += "  from INT_SR5INCOSNSIS "
	cQuery += " where ltrim(rtrim(R5I_OBSITEM)) = '"+ Replace(aInconsSR5[nInd],"'","") +"'"
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "INTSR5", .F., .F. )
	
	if INTSR5->QTD == 0
		cQuery := " insert into INT_SR5INCOSNSIS "
		cQuery += " (R5I_OBSITEM, R5I_DATA, R5I_HORA) "
		cQuery += " VALUES('" + Replace(aInconsSR5[nInd],"'","") +"','"+dToS(Date())+"','"+Time()+"') "
		if TCSQLExec( cQuery ) < 0
			MsgStop(STR0058 + STR0056 +  TcSqlError())  //"Ocorreu erro ao tentar inserir registro na tabela INT_SR5INCOSNSIS."
		else
			TcSqlExec("commit") 
		endif
	endif
	INTSR5->( dbCloseArea() )
next nInd

cQuery := "select R5I_OBSITEM from INT_SR5INCOSNSIS order by R5I_ID"
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "R5I", .F., .F. )
R5I->( dbgotop() )
while R5I->( !EoF() ) 
	aAdd(aBrowse4 ,{ R5I->R5I_OBSITEM } )
	R5I->( dbskip() )	
end

if len(aBrowse4) == 0
	AAdd(aBrowse4 ,{Space(200)} )
	oSay1:LVISIBLECONTROL := .F.
	oBrowse4:LVISIBLECONTROL := .F.
	oWizard:OBACK:LVISIBLE := .F.
endif

aBrowse4 := aClone(aBrowse4)
oBrowse4:SetArray(aBrowse4)
oBrowse4:bLine := {||{ aBrowse4[oBrowse4:nAt,01] } }
oBrowse4:Refresh()
R5I->( dbclosearea() )

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณIntSxbAtivบAutor  ณAlberto Deviciente  บ Data ณ 11/Jan/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSXB especifico para Integracao entre Protheus e RM          บฑฑ
ฑฑบ          ณ															  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function IntSxbAtiv()

local oPesquisa
local oList13
local cFiltrAti    := Space(15)
local lNota
local oTOk
local oCancela
local nCont        := 0
local nRecno       := 0 
Local cArqTRB      := "" 
Local cInd1TRB     := ""
Local cInd2TRB     := ""
Local aCampoTRB    := {}
Local aCpoTRBRet    := {}
Local aHeader    := {}
Local lseek
Local i			   := 0		
local lMSSQL	   := "MSSQL"$Upper(TCGetDB())							//Variaveis para tratamento de Banco de dados
local nPosCol	   := 0
	
private aCols      := {}

private nUsado     := 3
private oDlg
private oFiltrAti
private aColsTmp1  := {} 
private lFirstLoad := .f. 
private oGetFiltro 
private cGetFiltro := Space(30)
private oGet 
private cGetFilAnt := "" 
private nRecIncic  := 0 
private nRecnoFim  := 0    
private cValTop    := " "
private cLimit     := " "
private cTopWhere  := " " 
Private cIDAtiAnt	:= Space(15)


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define os campos do Arquivo de Trabalho    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aCampoTRB := {	{ "TRB_IDATI"	, "C",  15, 0 },;
				{ "TRB_CODATI"	, "C",  15, 0 },;
				{ "TRB_DESC"	, "C",  30, 0 } }

//Colunas da tela
aHeader := {	{ "TRB_IDATI"	,, "ID"		, "@!" },;
				{ "TRB_CODATI"	,, STR0060	, "@!" },; //"C๓digo"
				{ "TRB_DESC"	,, STR0061	, "@!" } } //"Descri็ใo"
				
if Select("TRBATI") > 0
	dbSelectArea("TRBATI")
	dbCloseArea()
endif

if Select("TRBRETATV") > 0
	dbSelectArea("TRBRETATV")
	dbCloseArea()
endif

aCpoTRBRet := {{ "TRB_RETID", "C",  15, 0 } }

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria o Arquivo de Trabalho (TRBRETATI) apenas para armazenar o Retorno da cunsulta  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cArqTRB := CriaTrab(aCpoTRBRet, .T.)
dbUseArea(.T.,,cArqTRB,"TRBRETATV",.F.)
RecLock("TRBRETATV",.T.)
If cPaisLoc == "BRA"
	TRBRETATV->TRB_RETID := M->X59_CODATV
	cIDAtiAnt := M->X59_CODATV
else
	TRBRETATV->TRB_RETID := M->CODATIVID
	cIDAtiAnt := M->CODATIVID
endif
TRBRETATV->( MsUnLock() )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria o Arquivo de Trabalho (TRBATI) para armazenar as Atividades Existente na tabela INT_ATIVIDADE  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cArqTRB := CriaTrab(aCampoTRB, .T.)
dbUseArea(.T.,,cArqTRB,"TRBATI",.F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria Indice 1 do Arquivo de Trabalho  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cInd1TRB := CriaTrab(Nil, .F.)
IndRegua("TRBATI",cInd1TRB,"TRB_CODATI",,,STR0048 ) //"Indexando Arquivo de Trabalho")
dbClearIndex()


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria Indice 2 do Arquivo de Trabalho  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cInd2TRB := CriaTrab(Nil, .F.)
IndRegua("TRBATI",cInd2TRB,"TRB_DESC",,,STR0048 ) //"Indexando Arquivo de Trabalho")
dbClearIndex()

//Abre os indices do Arquivo de Trabalho
dbSetIndex(cInd1TRB + OrdBagExt())
dbSetIndex(cInd2TRB + OrdBagExt())

//Alimenta o TRBATI com as Atividades existentes na tabela INT_ATIVIDADE
cQuery := " select "
cQuery += "  cast(ATI_ID as varchar(15)) as ATI_ID,"
cQuery += "  cast(ATI_IDATIVIDADE as varchar(15)) as ATI_IDATIVIDADE,"
cQuery += "  ATI_DESCRICAO "
cQuery += "  from INT_ATIVIDADE "
cQuery += " where ATI_FILIAL in ( '00', '"+SM0->M0_CODFIL+"' ) " 
cQuery += " order by ATI_IDATIVIDADE " 
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRYATI", .F., .F. )

while QRYATI->( !EoF() )
	RecLock("TRBATI", .T.)
	TRBATI->TRB_IDATI	:= QRYATI->ATI_ID
	TRBATI->TRB_CODATI	:= QRYATI->ATI_IDATIVIDADE
	TRBATI->TRB_DESC 	:= Upper(QRYATI->ATI_DESCRICAO)
	TRBATI->( MsUnLock() )
	QRYATI->( dbSkip() )
end
QRYATI->( dbCloseArea() )

TRBATI->( dbGoTop() )

oDlg := MSDIALOG():Create()
oDlg:cName := "oDlg"
oDlg:cCaption := STR0059 //"Consulta Integracao - Atividades"
oDlg:nLeft := 0
oDlg:nTop := 0
oDlg:nWidth := 555
oDlg:nHeight := 448
oDlg:lShowHint := .F.
oDlg:lCentered := .t.

oFiltrAti := TCOMBOBOX():Create(oDlg)
oFiltrAti:cName := "oFiltrAti"
oFiltrAti:nLeft := 11
oFiltrAti:nTop := 6
oFiltrAti:nWidth := 460
oFiltrAti:nHeight := 21
oFiltrAti:lShowHint := .F.
oFiltrAti:lReadOnly := .F.
oFiltrAti:Align := 0
oFiltrAti:cVariable := "cFiltrAti"
oFiltrAti:bSetGet := {|u| If(PCount()>0, cFiltrAti:=u, cFiltrAti) }
oFiltrAti:lVisibleControl := .T.
oFiltrAti:aItems := {STR0060,STR0061}//{"C๓digo","Descri็ใo"}
oFiltrAti:nAt := 1
oFiltrAti:bChange := {|| GPM810Pos1(aHeader,cArqTRB,cInd1TRB,cInd2TRB) }

oPesquisa := TBUTTON():Create(oDlg)
oPesquisa:cName := "oPesquisa"
oPesquisa:cCaption := STR0062 //"Pesquisar"
oPesquisa:nLeft := 476
oPesquisa:nTop := 4
oPesquisa:nWidth := 70
oPesquisa:nHeight := 22
oPesquisa:lShowHint := .F.
oPesquisa:lReadOnly := .F.
oPesquisa:Align := 0
oPesquisa:lVisibleControl := .T.
oPesquisa:bAction := {|| .t.,GPM810Pes1(Rtrim(cGetFiltro)) } 

oGetFiltro := TGET():Create(oDlg)
oGetFiltro:cName := "oGetFiltro"
oGetFiltro:nLeft := 11
oGetFiltro:nTop := 29
oGetFiltro:nWidth := 460
oGetFiltro:nHeight := 21
oGetFiltro:lShowHint := .F.
oGetFiltro:lReadOnly := .F.
oGetFiltro:Align := 0
oGetFiltro:lVisibleControl := .T.
oGetFiltro:lPassword := .F.
oGetFiltro:lHasButton := .F.
oGetFiltro:cVariable := "cGetFiltro"
oGetFiltro:bSetGet := {|u| If(PCount()>0,cGetFiltro:=u,cGetFiltro) }
oGetFiltro:Picture := "@!"

oTOk := TBUTTON():Create(oDlg)
oTOk:cName := "oTOk"
oTOk:cCaption := "OK"
oTOk:nLeft := 2
oTOk:nTop := 400
oTOk:nWidth := 65
oTOk:nHeight := 22
oTOk:lShowHint := .F.
oTOk:lReadOnly := .F.
oTOk:Align := 0
oTOk:lVisibleControl := .T.
oTOk:bAction := {|| GPM810RtAt("1",cArqTRB,cInd1TRB,cInd2TRB) }

oCancela := TBUTTON():Create(oDlg)
oCancela:cName := "oCancela"
oCancela:cCaption := STR0063 //"Cancelar"
oCancela:nLeft := oTOk:nLeft+oTOk:nWidth+2
oCancela:nTop := 400
oCancela:nWidth := 65
oCancela:nHeight := 22
oCancela:lShowHint := .F.
oCancela:lReadOnly := .F.
oCancela:Align := 0
oCancela:lVisibleControl := .T.
oCancela:bAction := {|| GPM810RtAt("2",cArqTRB,cInd1TRB,cInd2TRB) }

dbSelectArea("TRBATI")

oGet := MsSelect():New( "TRBATI", , , aHeader, , , { 035, 005, 185, 270 } ,,, oDlg )
oGet:oBrowse:BLDBLCLICK := {|| GPM810RtAt("3",cArqTRB,cInd1TRB,cInd2TRB) }
dbSelectArea("TRBATI")

oDlg:Activate()

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPM810Pos1บAutor  ณAlberto Deviciente  บ Data ณ 11/Jan/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica posi็ใo relativa ao filtro das colunas conforme    บฑฑ
ฑฑบ          ณaltera็๕es no combo de filtros                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿  
*/
Static Function GPM810Pos1(aHeader,cArqTRB,cInd1TRB,cInd2TRB) 

//Ordena o TRB de acordo com o filtro escolhido
dbSelectArea("TRBATI")
dbSetOrder(oFiltrAti:nAt)
TRBATI->( dbGoTop() )

//Destroi o objeto
MsFreeObj(oGet:oBrowse,.F.)
oGet := Nil

//Recria o objeto atualizado
oGet := MsSelect():New( "TRBATI", , , aHeader, , , { 035, 005, 185, 270 } ,,, oDlg )
oGet:oBrowse:BLDBLCLICK := {|| GPM810RtAt("3",cArqTRB,cInd1TRB,cInd2TRB) }
oGet:oBrowse:Refresh()
CursorArrow()
CursorArrow()
CursorArrow()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPM810Pes1บAutor  ณAlberto Deviciente  บ Data ณ 11/Jan/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFiltrando registros ap๓s filtro pelo campo Get              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GPM810Pes1(cGet)
Local nRenoAnt := TRBATI->( Recno() )

if !TRBATI->( dbSeek(cGet) )
	MsgAlert(STR0064) //"Atividade nใo encontrada."
	TRBATI->( dbGoTo(nRenoAnt) )
endif

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPM810RtAtบAutor  ณAlberto Deviciente  บ Data ณ 11/Jan/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o ID da Atividade e fecha a tela de consulta.       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GPM810RtAt(cOper,cArqTRB,cInd1TRB,cInd2TRB)

if cOper == "1" //OK
	RecLock("TRBRETATV",.F.)
	TRBRETATV->TRB_RETID := Padr(TRBATI->TRB_IDATI,15)
	TRBRETATV->( MsUnlock() )
elseif cOper == "2" //Cancelar
	RecLock("TRBRETATV",.F.)
	TRBRETATV->TRB_RETID := Padr(cIDAtiAnt,15)
	TRBRETATV->( MsUnlock() )
else //Duplo Click
	RecLock("TRBRETATV",.F.)
	TRBRETATV->TRB_RETID := Padr(TRBATI->TRB_IDATI,15)
	TRBRETATV->( MsUnlock() )
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Apaga o Arquivo de Trabalho TRBATI e os Indices.                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
TRBATI->(dbCloseArea())

FErase(cArqTRB  + ".DBF")
FErase(cInd1TRB + OrdBagExt())
FErase(cInd2TRB + OrdBagExt())

oDlg:End() //Fecha janela da Consulta padrao

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ_IntVldAtiบAutor  ณAlberto Deviciente  บ Data ณ 12/Jan/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida se o ID da Atividade informado eh valido.           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function _IntVldAti(cIdAtivi)
Local lRet 		:= .T.
Local cQuery 	:= ""

If TcCanOpen("INT_ATIVIDADE")
	if !empty(cIdAtivi)
		cQuery := "SELECT count(*) QTD "
		cQuery += "  FROM INT_ATIVIDADE"
		cQuery += " WHERE ATI_ID = "+alltrim(cIdAtivi)
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "_QRYATV", .F., .F. )
		
		if _QRYATV->QTD == 0
			lRet := .F.
			MsgAlert(STR0065) //"O ID da atividade informado nใo ้ vแlido."
		endif
		_QRYATV->( dbCloseArea() )
	endif
Else
	cMsgAlert := STR0003 + CHR(10)+CHR(10) //"A tabela INT_ATIVIDADE nใo foi encontrada na base de dados." 
	cMsgAlert += STR0004					//"A instala็ใo da Integra็ใo entre os sistemas Protheus x RM Classis Net nใo foi feita corretamente."
	MsgStop(cMsgAlert)
	lRet := .F.
	MsgAlert(STR0065) //"O ID da atividade informado nใo ้ vแlido."
Endif
dbSelectArea("SRA")

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPM810SitFบAutor  ณAlberto Deviciente  บ Data ณ 27/Ago/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Seleciona ou valida as Situacoes de Funcionario.           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GPM810SitF(lValid)
Local xRet
Local cSitSX5 := ""
Local nInd
Local lEncont

dbSelectArea("SX5")

if lValid //Validacao
	lEncont := .T.
	if dbSeek(xFilial("SX5")+"31")
		while SX5->( !EoF() ) .and. SX5->X5_TABELA == "31"
			cSitSX5 += "|"+Left(SX5->X5_CHAVE,1)+"|"
			SX5->( dbSkip() )
		end
		for nInd:=1 to len(rtrim(cGetSitFun))
			if SubStr(cGetSitFun,nInd,1) <> "*" .and. !(SubStr(cGetSitFun,nInd,1) $ cSitSX5)
				MsgStop(STR0071+SubStr(cGetSitFun,nInd,1)+STR0072)
				lEncont := .F.
				exit
			endif
		next nInd
		
		if !lEncont
			//Chama a funcao padrao do SIGAGPE
			xRet := fSituacao() //Tela padrao para selecionar as Situacoes
		endif
	else
		xRet := .T.
	endif
else
	//Chama a funcao padrao do SIGAGPE
	xRet := fSituacao() //Tela padrao para selecionar as Situacoes
endif

Return xRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPM810Sxb2บAutor  ณAlberto Deviciente  บ Data ณ 09/Dez/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ SXB especifico para Integracao entre Protheus e RM.        บฑฑ
ฑฑบ          ณ Exibe os Tipos de Cursos do RM Classis Net (RM).           บฑฑ
ฑฑบ          ณ															  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GPM810Sxb2()
Local oPesquisa    	
Local cFilTipCur    := Space(2)
Local oTOk         	
Local oCancela     	
Local cArqTRB      	:= "" 
Local cInd1TRB     	:= ""
Local cInd2TRB     	:= ""
Local aCampoTRB    	:= {}
Local aCpoTRBRet   	:= {}
Local aHeader    	:= {}
Local i			   	:= 0
Local nDBProtheus, nDBRMClass
Local lTopOk
	
Private oDlgRM1
Private oFilTipCur
Private oGetFiltro 
Private cGetFiltro := Space(30)
Private oGet 
Private cTipCurso  := Space(2)

//Busca conexao com as bases de dados (Protheus e RM)
lTopOk := _IntRMTpCon(@nDBProtheus,@nDBRMClass)

if !lTopOk
	Return .F.
endif

// Alterna o TOP para a Base do RM Classis Net (RM)
TCSetConn( nDBRMClass )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define os campos do Arquivo de Trabalho    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aCampoTRB := {	{ "TRB_TIPCUR"	, "C",  2, 0 },;
				{ "TRB_DESC"	, "C",  60, 0 } }

//Colunas da tela
aHeader := {	{ "TRB_TIPCUR"	,, STR0060	, "99" },; //"C๓digo"
				{ "TRB_DESC"	,, STR0061	, "@!" } } //"Descri็ใo"
				
if Select("TRBRM1") > 0
	dbSelectArea("TRBRM1")
	dbCloseArea()
endif

if Select("TRBRETCXT") > 0
	dbSelectArea("TRBRETCXT")
	dbCloseArea()
endif

aCpoTRBRet := {{ "TRB_RET", "C",  2, 0 } }

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria o Arquivo de Trabalho (TRBRETATI) apenas para armazenar o Retorno da cunsulta  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cArqTRB := CriaTrab(aCpoTRBRet, .T.)
dbUseArea(.T.,,cArqTRB,"TRBRETCXT",.F.)
RecLock("TRBRETCXT",.T.)
If cPaisLoc == "BRA"
	TRBRETCXT->TRB_RET := M->X59_CONTEX
	cTipCurso := M->X59_CONTEX
else
	TRBRETCXT->TRB_RET := M->CONTEXT
	cTipCurso := M->CONTEXT
endif
TRBRETCXT->( MsUnLock() )


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria o Arquivo de Trabalho (TRBRM1) para armazenar os Tipos de Cursos Existentes na tabela STIPOCURSO da Base do RMณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cArqTRB := CriaTrab(aCampoTRB, .T.)
dbUseArea(.T.,,cArqTRB,"TRBRM1",.F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria Indice 1 do Arquivo de Trabalho  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cInd1TRB := CriaTrab(Nil, .F.)
IndRegua("TRBRM1",cInd1TRB,"TRB_TIPCUR",,,STR0048 ) //"Indexando Arquivo de Trabalho")
dbClearIndex()


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria Indice 2 do Arquivo de Trabalho  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cInd2TRB := CriaTrab(Nil, .F.)
IndRegua("TRBRM1",cInd2TRB,"TRB_DESC",,,STR0048 ) //"Indexando Arquivo de Trabalho")
dbClearIndex()

//Abre os indices do Arquivo de Trabalho
dbSetIndex(cInd1TRB + OrdBagExt())
dbSetIndex(cInd2TRB + OrdBagExt())


//Alimenta o TRBRM1 com os Tipos de Cursos existentes na tabela STIPOCURSO da base do RM
cQuery := " select CODTIPOCURSO CODTIPCUR, NOME"
cQuery += "  from STIPOCURSO "
cQuery += " where CODCOLIGADA = "+alltrim(str(val(SM0->M0_CODIGO)))
cQuery += " order by CODTIPOCURSO " 
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRYRM1", .F., .F. )

while QRYRM1->( !EoF() )
	RecLock("TRBRM1", .T.)
	TRBRM1->TRB_TIPCUR	:= cValToChar(QRYRM1->CODTIPCUR)
	TRBRM1->TRB_DESC 	:= Upper(QRYRM1->NOME)
	TRBRM1->( MsUnLock() )
	QRYRM1->( dbSkip() )
end
QRYRM1->( dbCloseArea() )

TRBRM1->( dbGoTop() )

oDlgRM1 := MSDIALOG():Create()
oDlgRM1:cName := "oDlgRM1"
oDlgRM1:cCaption := STR0073 //"Consulta Integra็ใo - Tipo de Curso"
oDlgRM1:nLeft := 0
oDlgRM1:nTop := 0
oDlgRM1:nWidth := 555
oDlgRM1:nHeight := 448
oDlgRM1:lShowHint := .F.
oDlgRM1:lCentered := .t.

oFilTipCur := TCOMBOBOX():Create(oDlgRM1)
oFilTipCur:cName := "oFilTipCur"
oFilTipCur:nLeft := 11
oFilTipCur:nTop := 6
oFilTipCur:nWidth := 460
oFilTipCur:nHeight := 21
oFilTipCur:lShowHint := .F.
oFilTipCur:lReadOnly := .F.
oFilTipCur:Align := 0
oFilTipCur:cVariable := "cFilTipCur"
oFilTipCur:bSetGet := {|u| If(PCount()>0, cFilTipCur:=u, cFilTipCur) }
oFilTipCur:lVisibleControl := .T.
oFilTipCur:aItems := {STR0060,STR0061}//{"C๓digo","Descri็ใo"}
oFilTipCur:nAt := 1
oFilTipCur:bChange := {|| GPM810Pos2(aHeader,cArqTRB,cInd1TRB,cInd2TRB) }

oPesquisa := TBUTTON():Create(oDlgRM1)
oPesquisa:cName := "oPesquisa"
oPesquisa:cCaption := STR0062 //"Pesquisar"
oPesquisa:nLeft := 476
oPesquisa:nTop := 4
oPesquisa:nWidth := 70
oPesquisa:nHeight := 22
oPesquisa:lShowHint := .F.
oPesquisa:lReadOnly := .F.
oPesquisa:Align := 0
oPesquisa:lVisibleControl := .T.
oPesquisa:bAction := {|| .t.,GPM810Pes2(Rtrim(cGetFiltro)) } 

oGetFiltro := TGET():Create(oDlgRM1)
oGetFiltro:cName := "oGetFiltro"
oGetFiltro:nLeft := 11
oGetFiltro:nTop := 29
oGetFiltro:nWidth := 460
oGetFiltro:nHeight := 21
oGetFiltro:lShowHint := .F.
oGetFiltro:lReadOnly := .F.
oGetFiltro:Align := 0
oGetFiltro:lVisibleControl := .T.
oGetFiltro:lPassword := .F.
oGetFiltro:lHasButton := .F.
oGetFiltro:cVariable := "cGetFiltro"
oGetFiltro:bSetGet := {|u| If(PCount()>0,cGetFiltro:=u,cGetFiltro) }
oGetFiltro:Picture := "@!"

oTOk := TBUTTON():Create(oDlgRM1)
oTOk:cName := "oTOk"
oTOk:cCaption := "OK"
oTOk:nLeft := 2
oTOk:nTop := 400
oTOk:nWidth := 65
oTOk:nHeight := 22
oTOk:lShowHint := .F.
oTOk:lReadOnly := .F.
oTOk:Align := 0
oTOk:lVisibleControl := .T.
oTOk:bAction := {|| GPM810RtTC("1",cArqTRB,cInd1TRB,cInd2TRB) }

oCancela := TBUTTON():Create(oDlgRM1)
oCancela:cName := "oCancela"
oCancela:cCaption := STR0063 //"Cancelar"
oCancela:nLeft := oTOk:nLeft+oTOk:nWidth+2
oCancela:nTop := 400
oCancela:nWidth := 65
oCancela:nHeight := 22
oCancela:lShowHint := .F.
oCancela:lReadOnly := .F.
oCancela:Align := 0
oCancela:lVisibleControl := .T.
oCancela:bAction := {|| GPM810RtTC("2",cArqTRB,cInd1TRB,cInd2TRB) }

dbSelectArea("TRBRM1")

oGet := MsSelect():New( "TRBRM1", , , aHeader, , , { 035, 005, 185, 270 } ,,, oDlgRM1 )
oGet:oBrowse:BLDBLCLICK := {|| GPM810RtTC("3",cArqTRB,cInd1TRB,cInd2TRB) }
dbSelectArea("TRBRM1")

oDlgRM1:Activate()

if lTopOk
	TCUNLINK(nDBRMClass) // Finaliza a conexao do TOP com o ambiente RM Classis Net (RM)
endif

// Alterna o TOP para a Base do Protheus
TCSetConn( nDBProtheus )

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPM810Pos2บAutor  ณAlberto Deviciente  บ Data ณ 09/Dez/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica posi็ใo relativa ao filtro das colunas conforme    บฑฑ
ฑฑบ          ณaltera็๕es no combo de filtros                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿  
*/
Static Function GPM810Pos2(aHeader,cArqTRB,cInd1TRB,cInd2TRB) 

//Ordena o TRB de acordo com o filtro escolhido
dbSelectArea("TRBRM1")
dbSetOrder(oFilTipCur:nAt)
TRBRM1->( dbGoTop() )

//Destroi o objeto
MsFreeObj(oGet:oBrowse,.F.)
oGet := Nil

//Recria o objeto atualizado
oGet := MsSelect():New( "TRBRM1", , , aHeader, , , { 035, 005, 185, 270 } ,,, oDlgRM1 )
oGet:oBrowse:BLDBLCLICK := {|| GPM810RtTC("3",cArqTRB,cInd1TRB,cInd2TRB) }
oGet:oBrowse:Refresh()
CursorArrow()
CursorArrow()
CursorArrow()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPM810Pes2บAutor  ณAlberto Deviciente  บ Data ณ 09/Dez/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFiltrando registros ap๓s filtro pelo campo Get              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GPM810Pes2(cGet)
Local nRecnoAnt := TRBRM1->( Recno() )

if !TRBRM1->( dbSeek(cGet) )
	MsgAlert(STR0074) //"Tipo de Curso nใo encontrado."
	TRBRM1->( dbGoTo(nRecnoAnt) )
endif

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPM810RtTCบAutor  ณAlberto Deviciente  บ Data ณ 09/Dez/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o Tipo de Curso e fecha a tela de consulta.         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GPM810RtTC(cOper,cArqTRB,cInd1TRB,cInd2TRB)

if cOper == "1" //OK
	RecLock("TRBRETCXT",.F.)
	TRBRETCXT->TRB_RET := TRBRM1->TRB_TIPCUR
	TRBRETCXT->( MsUnlock() )
elseif cOper == "2" //Cancelar
	RecLock("TRBRETCXT",.F.)
	TRBRETCXT->TRB_RET := cTipCurso
	TRBRETCXT->( MsUnlock() )
else //Duplo Click
	RecLock("TRBRETCXT",.F.)
	TRBRETCXT->TRB_RET := TRBRM1->TRB_TIPCUR
	TRBRETCXT->( MsUnlock() )
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Apaga o Arquivo de Trabalho TRBRM1 e os Indices.                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
TRBRM1->(dbCloseArea())

FErase(cArqTRB  + ".DBF")
FErase(cInd1TRB + OrdBagExt())
FErase(cInd2TRB + OrdBagExt())

oDlgRM1:End() //Fecha janela da Consulta padrao

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPM810VldCบAutor  ณAlberto Deviciente  บ Data ณ 09/Dez/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida se o Tipo de Curso informado eh valido.             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GPM810VldC(cTpCur)
Local lRet 			:= .T.
Local cQuery 		:= ""
Local nDBProtheus, nDBRMClass
Local lTopOk

if !empty(cTpCur)
	
	if SubStr(cTpCur,1,1) == "0" //Nao permite que o primeiro digito seja "0" (zero)
		MsgAlert(STR0075) //"O Tipo de Curso informado nใo ้ vแlido."
		Return .F.
	endif
	
	//Busca conexao com as bases de dados (Protheus e RM)
	lTopOk := _IntRMTpCon(@nDBProtheus,@nDBRMClass)
	
	if !lTopOk
		Return .F.
	endif
	
	// Alterna o TOP para a Base do RM Classis Net (RM)
	TCSetConn( nDBRMClass )
	
	cQuery := "SELECT count(*) QTD "
	cQuery += "  FROM STIPOCURSO"
	cQuery += " WHERE CODCOLIGADA = "+alltrim(str(val(SM0->M0_CODIGO)))
	cQuery += "   AND CODTIPOCURSO = "+alltrim(cTpCur)
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "_QRYTIPCUR", .F., .F. )
	
	if _QRYTIPCUR->QTD == 0
		lRet := .F.
		MsgAlert(STR0075) //"O Tipo de Curso informado nใo ้ vแlido."
	endif
	_QRYTIPCUR->( dbCloseArea() )
	
	if lTopOk
		TCUNLINK(nDBRMClass) // Finaliza a conexao do TOP com o ambiente RM Classis Net (RM)
		
		// Alterna o TOP para a Base do Protheus
		TCSetConn( nDBProtheus )
	endif
	
endif

dbSelectArea("SRA")

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPM810CmpoบAutor  ณAlberto Deviciente  บ Data ณ 10/Dez/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se existe o campo na base de dados para as tabelasบฑฑ
ฑฑบ          ณ de integracao.                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GPM810Cmpo(cTabela, cCampo)
Local aArea := GetArea()
Local lRet := .F.
Local cQuery := ""

if lOracle
	cQuery := " SELECT COUNT(*) QTD FROM ALL_TAB_COLUMNS "
	cQuery += "  WHERE TABLE_NAME = '"+cTabela+"' AND COLUMN_NAME = '"+cCampo+"'"
Elseif lDB2
	cQuery := "SELECT COUNT(*) QTD FROM SYSCAT.COLUMNS campos, SYSCAT.TABLES tabelas "
	cQuery += " WHERE campos.COLNAME = '"+cCampo+"' AND tabelas.TABNAME = '"+cTabela+"' "
Elseif lMySQL
	cQuery := " SELECT COUNT(*) QTD FROM INFORMATION_SCHEMA.COLUMNS "
	cQuery += "  WHERE TABLE_NAME = '"+cTabela+"' AND COLUMN_NAME = '"+cCampo+"'"
Else //Sql Server
	cQuery := "SELECT COUNT(*) QTD FROM dbo.syscolumns campos, dbo.sysobjects tabelas "
	cQuery += " WHERE campos.name = '"+cCampo+"' AND tabelas.name = '"+cTabela+"' "
	cQuery += " AND campos.id = tabelas.id "
Endif

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "_INTCAMPO", .F., .F.)

if _INTCAMPO->QTD > 0
	lRet := .T.
endif

_INTCAMPO->( dbCloseArea() )

RestArea(aArea)

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPM810ExMxบAutor  ณCesar A. Bianchi    บ Data ณ 11/06/10    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta o processamento da FOLHA MEXICO                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function GPM810ExMx()
Local cQuery  		:= ""   
Local nQtdDias		:= 0
Local nVlrTot		:= 0
Local nValor		:= 0
Local lOk 			:= .T.
Local nCount 		:= 0
Local cCountTot		:= ""
Local nCountReg		:= 0
Local cINProfs 		:= ""
Local cMsgSR5 		:= ""
Local nFator		:= 0
Local cTitulacao   	:= ""
Local lPerOk		:= .F.
Local cRoteiro		:= ""
Local cLastPer 		:= ""
Local cLastNroPagto := ""
Local cLastAnoMes   := ""
Local cTitula		:= ""
Local nLinS024		:= 0
Local aSeek			:= {}
Local cTipoRGB		:= ""
Local nHoras		:= 0
Local cVerba		:= ""
Local nTamContext 	:= 0 //Tamanho do campo Contexto  na S024
Local nTamCodTit 	:= 0 //Tamanho do campo Titulacao na S024
Local nTamCodAtivid := 0 //Tamanho do campo Atividade na S024
Local nTamDescri 	:= 0 //Tamanho do campo Descricao na S024
Local nTamVerba  	:= 0 //Tamanho do campo Verba na S024
Local nTamTipFalta  := 0 //Tamanho do campo Tipo Falta na S024


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAdiciona a matricula dos professores marcados numa string e retira a ultima virgulaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aEval( aBrowse, { |x| cINProfs += iif(x[1] .and. !(alltrim(x[2]) $ cINProfs), "'"+alltrim(x[2])+"',", "" ) } )
cINProfs := SubStr(cINProfs,1,len(cINProfs)-1)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca os apontamentos da INT_TAREFA dos professores marcadosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT TAR_COLIGADA, TAR_FILIAL, TAR_CODPROF, TAR_TITULACAO, TAR_CCUSTO, TAR_FILIAL, "
cQuery += " TAR_AULASEMANA, TAR_QTDNOT, TAR_VALORFIXO, TAR_VALORHORA, TAR_QTDHORA, TAR_CODGRUPOATIV, TAR_IDATIVIDADE, "
cQuery += " TAR_TIPOFALTA, TAR_QTDFALTA, TAR_TIPOTAREFA, TAR_ID, TAR_ITEMCONTABIL, TAR_CLASSEVALOR, TAR_TIPOATV, "
If ClsVersion("TAR_CONTEXTO")
	cQuery += " TAR_CONTEXTO, "
EndIf
if lMSSQL                                                                      
	cQuery += " convert(varchar(8),TAR_DATAINI,112) TAR_DATAINI, "
	cQuery += " convert(varchar(8),TAR_DATAFIM,112) TAR_DATAFIM "
else                                                                          
	cQuery += " to_char(TAR_DATAINI,'YYYYMMDD') TAR_DATAINI, "
	cQuery += " to_char(TAR_DATAFIM,'YYYYMMDD') TAR_DATAFIM "
endif
cQuery += "  FROM INT_TAREFA "
cQuery += " WHERE TAR_COLIGADA = " + alltrim(str(val(SM0->M0_CODIGO)))
cQuery += "   AND TAR_FILIAL = '" + SM0->M0_CODFIL + "'"
cQuery += "   AND TAR_CODSIMULAC = '" + alltrim(cCodSimula) + "'"   	//Somente do lote selecionado
cQuery += "   AND TAR_CODPROF in ("+cINProfs+")"						//Somente os professores marcados
cQuery += "   AND TAR_STATUSIMPORT IN ('1','3')" 						//Somente registros que ainda nao foram processados
cQuery += " ORDER BY TAR_CODPROF, TAR_TIPOTAREFA "
cQuery := ChangeQuery( cQuery )
iif(Select("PROFS")>0,PROFS->(dbCloseArea()),Nil)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "PROFS", .F., .F. )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a regua de processamentoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
PROFS->(dbEval({|| nCount++ }))
PROFS->(dbGoTop())
ProcRegua(nCount)
cCountTot := alltrim(str(nCount))

dbSelectArea("SRA")
SRA->( dbSetOrder(1) ) 
aInconsSR5 := {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณColeta os tamanhos dos campos da S024 na RCBณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := " SELECT RCB_CAMPOS NOME, RCB.RCB_TAMAN TAM FROM " + retsqlname('RCB') + " RCB "
cQuery += " WHERE RCB.RCB_FILIAL = '" + xFilial('RCB') + "'" 
cQuery += " 	AND RCB.RCB_CODIGO = 'S024'" 
cQuery += " 	AND RCB.RCB_VERSAO = (SELECT MAX(RCB2.RCB_VERSAO) VERSAO FROM "
cQuery += 		  						retsqlname('RCB') + " RCB2 "
cQuery += " 							WHERE RCB2.RCB_FILIAL = RCB.RCB_FILIAL "
cQuery += " 								AND RCB2.RCB_CODIGO = RCB.RCB_CODIGO "
cQuery += " 								AND RCB2.RCB_CAMPOS = RCB.RCB_CAMPOS "
cQuery += " 								AND RCB2.D_E_L_E_T_ = ' ' )"
cQuery += " 	AND RCB.D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY RCB.RCB_ORDEM ASC "
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)
If TCQ->(!Eof())
	While TCQ->(!Eof())
		Do Case
			Case alltrim(TCQ->NOME) == "CONTEXT"
				nTamContext := TCQ->TAM
			Case alltrim(TCQ->NOME) == "CODTIT"
		        nTamCodTit := TCQ->TAM
		 	Case alltrim(TCQ->NOME) == "CODATIVID"
		        nTamCodAtivid := TCQ->TAM		 	
		 	Case alltrim(TCQ->NOME) == "TIPFALTA"
			    nTamTipFalta := TCQ->TAM		 	
		 	Case alltrim(TCQ->NOME) == "DESCRI"
		        nTamDescri := TCQ->TAM
		 	Case alltrim(TCQ->NOME) == "VERBA"	
		        nTamVerba := TCQ->TAM		 	
		EndCase	
		TCQ->(dbSkip())
	EndDo
else
	cMsgSR5 := STR0078 //"Nใo existem registros validos na tabela S024 (GPE). Processo abortado"
	if aScan(aInconsSR5, cMsgSR5 ) == 0
		aAdd(aInconsSR5, cMsgSR5 )
	endif
	Return .T.
endif

                                                                                      
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณProcessa os professores encontradosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If PROFS->( !EoF())
	While PROFS->(!EoF())
		
		//Posiciona na SRA
		SRA->(dbSeek(xFilial("SRA")+PROFS->TAR_CODPROF))
                
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณColeta o roteiro			   ณ	
		//ณ(Sempre sera NORMA ORDINARIAณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
		cRoteiro := fGetCalcRot("1")
           	    
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณObtem o prox periodo em abertoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		lPerOk := fGetLastPer(@cLastPer        	,;             // Por referencia, retorna o ultimo periodo em aberto
		       		            @cLastNroPagto 	,;             // Por referencia, retorna o Nro. de Pagamento do Ultimo Periodo em aberto
		              	   		SRA->RA_PROCES 	,;             // Processo a ser pesquisado - Obrigatorio
		                   		cRoteiro       	,;             // Roteiro a ser pesquisado - Obrigatorio
		                	    .F.		      	,;             // Se deve validar se o proximo periodo apos o encontrado em aberto esta fechado.
		                  		.F. 	       	,;             // Se deve mostrar a mensagem com o erro encontrado 
		                  		@cLastAnoMes   	)              // Retorna a competencia a que se refere o ultimo periodo aberto
		
		If lPerOk
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณColeta qual o fator de multiplica็ใo de acordo com o tamanho do periodoณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
			if lMsSql
				cQuery := "SELECT (CONVERT(INT,RCH_DTFIM) - CONVERT(INT,RCH_DTINI)) QTDDAY FROM " + retsqlname('RCH') + " RCH "
			else
				cQuery := "SELECT (TO_NUMBER(RCH_DTFIM) - TO_NUMBER(RCH_DTINI)) QTDDAY FROM " + retsqlname('RCH') + " RCH "
			endif
			cQuery += "WHERE RCH.RCH_FILIAL = '" + xFilial('RCH') + "'"
			cQuery += "	AND RCH.RCH_PER = '" + alltrim(cLastPer) + "'"
			cQuery += " AND RCH.RCH_NUMPAG = '" + alltrim(cLastNroPagto) + "'"
			cQuery += " AND RCH.RCH_PROCES = '" + SRA->RA_PROCES + "'"
			cQuery += " AND RCH.RCH_ROTEIR = '" + cRoteiro + "'"
			cQuery += " AND RCH.D_E_L_E_T_ = ' ' "
			cQuery := ChangeQuery(cQuery)
			iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
  			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)
			nQtdDias := TCQ->QTDDAY
			nFator := Round(nQtdDias/7  ,2) 
			TCQ->(dbCloseArea())
				
			//Busca a Titulacao do Professor		
			cTitulacao := SRA->RA_CODTIT
			
			if PROFS->TAR_TIPOTAREFA == "H" //Tratamento para AULA NORMAL
		   		//Posiciona na S024 - Chave eh Filial, Contexto, Titulacao, Tipo de Falta, Tipo de Atividade
		   	    aSeek := {}
		   	    aAdd(aSeek,{Gp810Conca(xFilial('RGB') ,2) ,"==",1	}) 					//Filial
		   	    aAdd(aSeek,{Gp810Conca(PROFS->TAR_CONTEXTO,nTamContext),"=="	,4	}) 	//Contexto (Tipo Curso)
		   	    aAdd(aSeek,{Gp810Conca(cTitulacao,nTamCodTit) ,"==" ,5 }) 				//Titulacao
		   	    aAdd(aSeek,{Gp810Conca(" ",nTamTipFalta) ,"=="	,6 	}) 					//Tipo de Falta
		   	    aAdd(aSeek,{Gp810Conca(" ",nTamCodAtivid),"=="	,7 	}) 					//Tipo de Atividade
		  	    nLinS024 := Gp810Seek(aSeek) 	 					   	    			//Busca na S024
	            
				if nLinS024 > 0
			        cVerba  	:= fTabela("S024",nLinS024,10)			//Coleta a verba
			      	cTitula   	:= alltrim(PROFS->TAR_TITULACAO)	    //Coleta a titulacao
	       			cContexto 	:= alltrim(PROFS->TAR_CONTEXTO)	       	//Coleta o contexto
					cCCusto 	:= alltrim(PROFS->TAR_CCUSTO)			//Coleta o Centro de Custo
					cItemCTB 	:= alltrim(PROFS->TAR_ITEMCONTABIL)		//Coleta Item Contabil
					cClassVL 	:= alltrim(PROFS->TAR_CLASSEVALOR)		//Coleta Classe de Valor
		    		  			
					//Verifica se eh Hora Aula ou Valor Fixo
					If PROFS->TAR_VALORFIXO > 0 .and. PROFS->TAR_VALORHORA <= 0
				   		//Coleta o total de horas
				   		cTipoRGB := "V"
				   		nHoras 	 := 0
	
				   		//Coleta o valor total
				   		nVlrTot := PROFS->TAR_VALORFIXO
					else
						//Coleta o valor Hora do Professor
						//O mesmo pode estar presente no RM ou no Protheus. Vide Documenta็ใo.
						If PROFS->TAR_VALORHORA > 0
							//Valor da RM
							nValor := PROFS->TAR_VALORHORA
						else                                             
	                        //Valor do Protheus
	                        nValor := fTabela("S024",nLinS024,9)
					    endif
	    				//Coleta o total de horas
	    				nHoras := Round(nFator * PROFS->TAR_QTDHORA,2)
						cTipoRGB := "H"
						
	    				//Coleta o valor total a pagar
	    				nVlrTot := Round(nValor * nHoras,2)
					endif		
						
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณInclui ou altera registro na tabela RGB       ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					GPM810RGB(SRA->RA_MAT,cLastPer,"01",cRoteiro,cVerba,cTipoRGB,nHoras,cCCusto,cItemCTB,cClassVL,nVlrTot)					
					lOk := .T.
				else
					cMsgSR5 := STR0079 + cTitulacao +  STR0080 //"Nao foram encontrados registros do tipo de Valor Hora/Fixo para a titula็ใo: "  + xxx + " na tabela S024. Item desconsiderado"
					if aScan(aInconsSR5, cMsgSR5 ) == 0
						aAdd(aInconsSR5, cMsgSR5 )
					endif
					lOk := .F.
				endif
			elseif PROFS->TAR_TIPOTAREFA == "P" //Tratamento para ATIVIDADES EXTRAS
				//Busca a atividade na INT_ATIVIDADE
				cQuery := "SELECT ATI_ID ID "
				cQuery += "  FROM INT_ATIVIDADE "
				cQuery += " WHERE ATI_IDATIVIDADE = "+alltrim(str(PROFS->TAR_IDATIVIDADE))
				//cQuery += "   AND ATI_TIPOATV = '"+PROFS->TAR_TIPOATV+"'"
				cQuery := ChangeQuery( cQuery )
				dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TCQ", .F., .F. )
				
				If !Empty(TCQ->ID)       		   		
       		   		//Posiciona na S024 - Chave eh Filial, Contexto, Titulacao, Tipo de Falta, Tipo de Atividade
			   	    aSeek := {}
			   	    aAdd(aSeek,{Gp810Conca(xFilial('RGB') ,2) ,"==",1	}) 						//Filial
			   	    aAdd(aSeek,{Gp810Conca(PROFS->TAR_CONTEXTO,nTamContext),"=="	,4	}) 		//Contexto (Tipo Curso)
			   	    aAdd(aSeek,{Gp810Conca(cTitulacao,nTamCodTit) ,"==" ,5 }) 					//Titulacao
			   	    aAdd(aSeek,{Gp810Conca(" ",nTamTipFalta) ,"=="	,6 	}) 						//Tipo de Falta
			   	    aAdd(aSeek,{Gp810Conca(TCQ->ID,nTamCodAtivid),"=="	,7 	}) 					//Tipo de Atividade
			  	    nLinS024 := Gp810Seek(aSeek) 	 					   	    				//Busca na S024
		            
					If nLinS024 > 0
				        cVerba  	:= fTabela("S024",nLinS024,10)			//Coleta a verba
				      	cTitula   	:= alltrim(PROFS->TAR_TITULACAO)		//Coleta a titulacao
		       			cContexto 	:= alltrim(PROFS->TAR_CONTEXTO)		    //Coleta o contexto
						cCCusto 	:= alltrim(PROFS->TAR_CCUSTO)			//Coleta o Centro de Custo
						cItemCTB 	:= alltrim(PROFS->TAR_ITEMCONTABIL)		//Coleta Item Contabil
						cClassVL 	:= alltrim(PROFS->TAR_CLASSEVALOR)		//Coleta Classe de Valor
	                    
		                //Verifica se eh Hora Aula ou Valor Fixo
						If PROFS->TAR_VALORFIXO > 0 .and. PROFS->TAR_VALORHORA <= 0
					   		//Coleta o total de horas
					   		cTipoRGB := "V"
					   		nHoras 	 := 0
		
					   		//Coleta o valor total
					   		nVlrTot := PROFS->TAR_VALORFIXO
						Else
							//Coleta o valor Hora do Professor
							//O mesmo pode estar presente no RM ou no Protheus. Vide Documenta็ใo.
							If PROFS->TAR_VALORHORA > 0
								//Valor da RM
								nValor := PROFS->TAR_VALORHORA
							else                                             
		                        //Valor do Protheus
		                        nValor := fTabela("S024",nLinS024,9)
						    endif
		    				//Coleta o total de horas
		    				nHoras := PROFS->TAR_QTDHORA
							cTipoRGB := "H"
							
		    				//Coleta o valor total a pagar
		    				nVlrTot := Round(nValor * nHoras,2)
						Endif		
							
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณInclui ou altera registro na tabela RGB       ณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
						GPM810RGB(SRA->RA_MAT,cLastPer,"01",cRoteiro,cVerba,cTipoRGB,nHoras,cCCusto,cItemCTB,cClassVL,nVlrTot)
						lOk := .T.
                  Else
   						cMsgSR5 := STR0081 + cTitulacao + STR0080 //"Nao foram encontrados registros do Tipo de Atividades para a titula็ใo: " + xxx + " na tabela S024. Item desconsiderado"
						If aScan(aInconsSR5, cMsgSR5 ) == 0
							aAdd(aInconsSR5, cMsgSR5 )
						Endif
						lOk := .F.
                  Endif
                Else
               		cMsgSR5 := STR0082  + alltrim(str(PROFS->TAR_IDATIVIDADE)) + STR0083 //"A Atividade: " + xxx + " nใo foi encontrada na INT_ATIVIDADE. Registro Ignorado "
					If aScan(aInconsSR5, cMsgSR5 ) == 0
						aAdd(aInconsSR5, cMsgSR5 )
					Endif
                Endif 
					
			Elseif PROFS->TAR_TIPOTAREFA == "F" //Tratamento para FALTAS
		      	
		      	//Posiciona na S024 - Chave eh Filial, Contexto, Titulacao, Tipo de Falta, Tipo de Atividade
		   	    aSeek := {}
		   	    aAdd(aSeek,{Gp810Conca(xFilial('RGB') ,2) ,"==",1	}) 					//Filial
		   	    aAdd(aSeek,{Gp810Conca(PROFS->TAR_CONTEXTO,nTamContext),"=="	,4	}) 	//Contexto (Tipo Curso)
		   	    aAdd(aSeek,{Gp810Conca(cTitulacao,nTamCodTit) ,"==" ,5 }) 				//Titulacao
		   	    aAdd(aSeek,{Gp810Conca(PROFS->TAR_TIPOFALTA,nTamTipFalta) ,"==",6 	}) 	//Tipo de Falta
		   	    aAdd(aSeek,{Gp810Conca(" ",nTamCodAtivid),"=="	,7 	}) 					//Tipo de Atividade
		  	    nLinS024 := Gp810Seek(aSeek) 	 					   	    			//Busca na S024
	            
				If nLinS024 > 0
			        cVerba  	:= fTabela("S024",nLinS024,10)			//Coleta a verba
			      	cTitula   	:= alltrim(PROFS->TAR_TITULACAO)		//Coleta a titulacao
	       			cContexto 	:= alltrim(PROFS->TAR_CONTEXTO)	       	//Coleta o contexto
					cCCusto 	:= alltrim(PROFS->TAR_CCUSTO)			//Coleta o Centro de Custo
					cItemCTB 	:= alltrim(PROFS->TAR_ITEMCONTABIL)		//Coleta Item Contabil
					cClassVL 	:= alltrim(PROFS->TAR_CLASSEVALOR)		//Coleta Classe de Valor
                     
	                //Verifica se eh Hora Aula ou Valor Fixo
					If PROFS->TAR_VALORFIXO > 0 .and. PROFS->TAR_VALORHORA <= 0
				   		//Coleta o total de horas
				   		cTipoRGB := "V"
				   		nHoras 	 := 0
	
				   		//Coleta o valor total
				   		nVlrTot := Round(PROFS->TAR_VALORFIXO * PROFS->TAR_QTDFALTA,2)
					else
						//Coleta o valor Hora do Professor
						//O mesmo pode estar presente no RM ou no Protheus. Vide Documenta็ใo.
						If PROFS->TAR_VALORHORA > 0
							//Valor da RM
							nValor := PROFS->TAR_VALORHORA
						else                                             
	                        //Valor do Protheus
	                        nValor := fTabela("S024",nLinS024,9)
					    endif
						cTipoRGB := "V"
						
	    				//Coleta o valor total a pagar
	    				nVlrTot := Round(nValor * PROFS->TAR_QTDFALTA,2)
					endif		
						
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณInclui ou altera registro na tabela RGB       ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					GPM810RGB(SRA->RA_MAT,cLastPer,"01",cRoteiro,cVerba,cTipoRGB,0,cCCusto,cItemCTB,cClassVL,nVlrTot)
					lOk := .T.
				else
					cMsgSR5 := STR0084  + cTitulacao + STR0080 //"Nao foram encontrados registros do Tipo de Faltas para a titula็ใo: " + xxx + " na tabela S024. Item desconsiderado"
					if aScan(aInconsSR5, cMsgSR5 ) == 0
						aAdd(aInconsSR5, cMsgSR5 )
					endif
					lOk := .F.
				endif				
			else
				cMsgSR5 := STR0054 + PROFS->TAR_TIPOTAREFA + ")"
				if aScan(aInconsSR5, cMsgSR5 ) == 0
					aAdd(aInconsSR5, cMsgSR5 )
				endif
				lOk := .F.
			endif
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza a tabela INT_TAREFA com TAR_STATUSIMPORT -> "2=Processado"ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู			
			if lOk 
				GPM810AtINT(alltrim(Str(PROFS->TAR_ID)))
			endif	
		else
			cMsgSR5 := STR0085 + alltrim(SRA->RA_MAT) + STR0086 //"Nao encontrou o periodo em aberto para a Matricula: " + xxx + ". Item desconsiderado"
			if aScan(aInconsSR5, cMsgSR5 ) == 0
				aAdd(aInconsSR5, cMsgSR5 )
			endif
		EndiF
		
		//Proximo registro
		PROFS->( dbSkip())
		IncProc(STR0049 +alltrim(str(nCountReg))+STR0050+cCountTot)
		lOk := .F.
	 EndDO
	 PROFS->(dbCloseArea())
else
	MsgStop(STR0055) //"Nenhum registro foi encontrado para processamento na tabela INT_TAREFA."
endif

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPM810RGB บAutor  ณCesar A. Bianchi    บ Data ณ 11/06/2010  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInclui ou altera registro na tabela RGB                     บฑฑ
ฑฑบ          ณ (Valor periodo Mexico)                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function GPM810RGB(cMatPrf,cPeriodo,cSemana,cRoteiro,cVerba,cTipo,nHoras,cCCusto,cItemCTB,cClassVL,nValor)
Local aArea := getArea()
Local cQuery := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณColeta qual o proximo ID disponivelณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := " SELECT MAX(RGB.RGB_SEQ) SEQ FROM " + retsqlname('RGB') + " RGB "
cQuery += " WHERE RGB.RGB_FILIAL = '" + xFilial('RGB') + "'"
cQuery += " 	AND RGB.RGB_PROCES = '" + Posicione('SRA',1,xFilial('SRA')+cMatPrf,'RA_PROCES') + "'"
cQuery += "		AND RGB.RGB_PERIOD = '" + cPeriodo + "'"
cQuery += " 	AND RGB.RGB_SEMANA = '" + cSemana + "'"
cQuery += "		AND RGB.RGB_ROTEIR = '" + cRoteiro + "'"
cQuery += " 	AND RGB.RGB_MAT = '" + cMatPrf + "'"
cQuery += " 	AND RGB.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGrava na RGBณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤู
RecLock("RGB",.T.)
RGB->RGB_FILIAL		:= xFilial("RGB")
RGB->RGB_PROCES		:= alltrim(Posicione('SRA',1,xFilial('SRA')+cMatPrf,'RA_PROCES'))
RGB->RGB_PERIOD   	:= cPeriodo
RGB->RGB_SEMANA  	:= cSemana
RGB->RGB_ROTEIR    	:= cRoteiro
RGB->RGB_MAT       	:= cMatPrf
RGB->RGB_PD        	:= cVerba
RGB->RGB_TIPO1     	:= cTipo
RGB->RGB_HORAS     	:= nHoras
RGB->RGB_VALOR     	:= nValor
RGB->RGB_DTREF     	:= Date()
RGB->RGB_CC        	:= cCCusto
RGB->RGB_ITEM      	:= cItemCTB
RGB->RGB_CLVL      	:= cClassVL
RGB->RGB_PARCEL    	:= 1
RGB->RGB_TIPO2     	:= "C"
RGB->RGB_SEQ       	:= Soma1(TCQ->SEQ)
RGB->RGB_CODFUN    	:= Posicione('SRA',1,xFilial('SRA')+cMatPrf,'RA_CODFUNC')
RGB->RGB_POSTO		:= Posicione('SRA',1,xFilial('SRA')+cMatPrf,'RA_POSTO')
RGB->RGB_DEPTO		:= Posicione('SRA',1,xFilial('SRA')+cMatPrf,'RA_DEPTO')
RGB->(MsUnlock())
TCQ->(dbCloseArea())
			
RestArea(aArea)
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGP810Seek บAutor  ณCesar A. Bianchi    บ Data ณ  15/06/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza consecutivas execucoes da funcao fPosTab, ate localiบฑฑ
ฑฑบ          ณzar o registro informado atraves da chave passada como paramบฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Gp810Seek(aSeek)
Local nLin 		:= 0
Local nX		:= 0
Local cValor	:= ""
Local cOper 	:= ""
Local nCol		:= 0
Local nLastLine := 0

For nX := 1 to len(aSeek)
	cValor 	:= aSeek[nX,1]
	cOper	:= aSeek[nX,2]
	nCol	:= aSeek[nX,3]
	
	nLin := fPosTab("S024",cValor,cOper,nCol,/*cValor2*/,/*cOper2*/,/*nCol2*/,/*nColRet*/,nLastLine)
	nLastLine := iif(nLin > 0,nLin,nLastLine)
Next nX


Return nLin

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGp810ConcaบAutor  ณCesar A. Bianchi	 บ Data ณ  15/06/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza a concatenacao de espacos em branco uma string de   บฑฑ
ฑฑบ          ณacordo com seu tamanho passado como parametro.              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso      ณ Integracao Protheus x RM Classis Net (RM) - Folha de Pagto.บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Gp810Conca(cString,nTam)
Local cRet := ""

//Converte parametro para numerico caso seja string
if ValType(cString) == 'N'
	cString := alltrim(str(cString))
endif

cString := alltrim(cString)
cRet := cString + Replicate(" ",nTam-len(cString))
Return cRet
