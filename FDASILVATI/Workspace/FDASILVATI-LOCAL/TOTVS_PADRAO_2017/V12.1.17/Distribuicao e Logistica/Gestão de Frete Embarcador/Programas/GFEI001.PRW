#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "FILEIO.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEI001
Integração de Nota Fiscal de Saída

@author Israel A. Possoli
@since 20/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEI001()
	Local nCont
	Private cAliasGW1, aStructGW1							// Nota Fiscal / Documento de Carga
	Private cAliasGW8, cAliasGW8Grid, aStructGW8			// Itens da Nota Fiscal / Documento de Carga
	Private cAliasGWU, cAliasGWUGrid, aStructGWU			// Trachos da Nota Fiscal / Documento de Carga
	Private cAliasTrechos, aCamposTrechos, aStructTrechos
	Private cTextLog 	:= ""	// Armazenamento do Log
	Private cLogOp  	:= 1
	
	If GetMv("MV_ERPGFE") != "1"
		Help( ,, 'HELP',, "Este programa é exclusivo para integração com Datasul", 1, 0)
		Return .F.
	EndIf

	
	CriaTab()
	
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias(cAliasGW1)
	oBrowse:SetMenuDef("GFEI001")
	oBrowse:SetDescription("Importação de Nota Fiscal de Saída")
	
	//&("{|| GFEX100TAB((cAlias)->" + aStruct[nCont][2] + ")}"),;		// Code-Block de carga dos dados
	
	
	For nCont := 1 to Len( aStructGW1 )
		If aStructGW1[nCont][12]
			oBrowse:AddColumn( {;
				aStructGW1[nCont][1],;  					   			// Título da coluna
				&("{|| (cAliasGW1)->" + aStructGW1[nCont][2] + "}"),;	// Code-Block de carga dos dados
				aStructGW1[nCont][3],;                       			// Tipo de dados
				aStructGW1[nCont][6],;                       			// Máscara
				aStructGW1[nCont][9],;					   				// Alinhamento (0=Centralizado, 1=Esquerda ou 2=Direita)
				aStructGW1[nCont][4],;                       			// Tamanho
				aStructGW1[nCont][5],;                       			// Decimal
				.T.,;                                       			// Indica se permite a edição
				{||.T.},;                                   			// Code-Block de validação da coluna após a edição
				aStructGW1[nCont][7],;                       			// Indica se exibe imagem
				IIF(aStructGW1[nCont][2] != "NF_STATUS", {|| InverteSelecao()}, .T. ),; // Code-Block de execução do duplo clique
				NIL,;                                       			// Variável a ser utilizada na edição (ReadVar)
				{||.T.},;                                   			// Code-Block de execução do clique no header
				.F.,;                                       			// Indica se a coluna está deletada
				.T.,;                     				   				// Indica se a coluna será exibida nos detalhes do Browse
				aStructGW1[nCont][8]};		                			// Opções de carga dos dados (Ex: 1=Sim, 2=Não)
			)
		EndIf
		
		If aStructGW1[nCont][2] == "NF_STATUS"
			oBrowse:AddLegend("NF_STATUS=='1'", "WHITE"	, SUBSTR(aStructGW1[nCont][8][1],3))	// Pronto para importar
			oBrowse:AddLegend("NF_STATUS=='2'", "RED" 	, SUBSTR(aStructGW1[nCont][8][2],3))	// Erro de inconsistência
			oBrowse:AddLegend("NF_STATUS=='3'", "BLUE",  SUBSTR(aStructGW1[nCont][8][3],3))		// Já importado
			oBrowse:AddLegend("NF_STATUS=='4'", "GREEN"	, SUBSTR(aStructGW1[nCont][8][4],3))	// Processado
			oBrowse:ACOLUMNS[nCont]:CTITLE := "Sit."
		EndIf		
	Next
	
	oBrowse:Activate()
	
	GFEDelTab(cAliasGW1)
	GFEDelTab(cAliasGW8)
	GFEDelTab(cAliasGW8Grid)
	GFEDelTab(cAliasGWU)
	GFEDelTab(cAliasGWUGrid)
	
Return (Nil)

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu

@author Israel A. Possoli
@since 20/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
	Local aRotina := {}
	ADD OPTION aRotina TITLE "Importar" 		            	ACTION "GFEI001IMP()"    	OPERATION 3  ACCESS 0	
	ADD OPTION aRotina TITLE "Implantar" 		    	    	ACTION "GFEI001EFT()"    	OPERATION 3  ACCESS 0	
	ADD OPTION aRotina TITLE "Visualizar" 		    	     	ACTION "GFEI001VIS()"		OPERATION 4  ACCESS 0	
	ADD OPTION aRotina TITLE "Visualizar Doc. Carga"        	ACTION "GFEI001VDC()"    	OPERATION 10  ACCESS 0
	ADD OPTION aRotina TITLE "Retirar Processados"     			ACTION "GFEI001SEL(1)"		OPERATION 11  ACCESS 0
	ADD OPTION aRotina TITLE "Retirar Existentes" 	    		ACTION "GFEI001SEL(2)"		OPERATION 11  ACCESS 0
	ADD OPTION aRotina TITLE "Sel. Somente Notas a Processar" 	ACTION "GFEI001SEL(3)"		OPERATION 11  ACCESS 0
	ADD OPTION aRotina TITLE "Selecionar Tudo" 					ACTION "GFEI001SEL(4)"		OPERATION 11  ACCESS 0
	ADD OPTION aRotina TITLE "Limpar Seleção" 					ACTION "GFEI001SEL(5)"		OPERATION 11  ACCESS 0

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
ModelDef

@author Israel A. Possoli
@since 20/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
	Local oModel
	Local oStructGW1  := GetStruct(1, "NF") 
	Local oStructGW8  := GetStruct(1, "IT")
	Local oStructGWU  := GetStruct(1, "TR")

	oModel := MPFormModel():New("NFI001", /*bPre*/, /* bPos */, /*bCommit*/, /*bCancel*/)
	oModel:AddFields("GFEI001_NF", Nil, oStructGW1,/*bPre*/,/*bPost*/,/*bLoad*/)
	oModel:SetPrimaryKey({"NF_CODESTA", "NF_SERIE", "NF_NRNOTA"})
	
	oModel:AddGrid("GFEI001_IT","GFEI001_NF", oStructGW8,/*bLinePre*/,,/*bPre*/,/*bPost*/,{|oGrid| LoadGridIT(oGrid)})
	oModel:AddGrid("GFEI001_TR","GFEI001_NF", oStructGWU,/*bLinePre*/,,/*bPre*/,/*bPost*/,{|oGrid| LoadGridTR(oGrid)})
		
Return oModel


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
ModelDef

@author Israel A. Possoli
@since 20/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
	Local oModel     := FWLoadModel("GFEI001")
	Local oView      := Nil 
	Local oStructGW1  := GetStruct(2, "NF")
	Local oStructGW8  := GetStruct(2, "IT")
	Local oStructGWU  := GetStruct(2, "TR")

	oStructGW1:AddGroup("GrpNF" , "Nota Fiscal", "1", 2)
	oStructGW1:AddGroup("GrpGW1", "Documento de Carga", "1", 2)

	oStructGW1:SetProperty("NF_CODESTA", MVC_VIEW_GROUP_NUMBER, "GrpNF")
	oStructGW1:SetProperty("NF_SERIE",   MVC_VIEW_GROUP_NUMBER, "GrpNF")
	oStructGW1:SetProperty("NF_NRNOTA",  MVC_VIEW_GROUP_NUMBER, "GrpNF")
	oStructGW1:SetProperty("NF_CODEMIT", MVC_VIEW_GROUP_NUMBER, "GrpNF")
	oStructGW1:SetProperty("NF_ESPDOC",  MVC_VIEW_GROUP_NUMBER, "GrpNF")
	oStructGW1:SetProperty("NF_CIDADE",  MVC_VIEW_GROUP_NUMBER, "GrpNF")
	oStructGW1:SetProperty("NF_NOMETRP", MVC_VIEW_GROUP_NUMBER, "GrpNF")
	oStructGW1:SetProperty("NF_NOMETRR", MVC_VIEW_GROUP_NUMBER, "GrpNF")
	oStructGW1:SetProperty("NF_CIDADER", MVC_VIEW_GROUP_NUMBER, "GrpNF")
	oStructGW1:SetProperty("NF_QTDRED",  MVC_VIEW_GROUP_NUMBER, "GrpNF")
	
	oStructGW1:SetProperty("GW1_CDTPDC", MVC_VIEW_GROUP_NUMBER, "GrpGW1")
	oStructGW1:SetProperty("GW1_EMISDC", MVC_VIEW_GROUP_NUMBER, "GrpGW1")
	oStructGW1:SetProperty("GW1_SERDC",  MVC_VIEW_GROUP_NUMBER, "GrpGW1")
	oStructGW1:SetProperty("GW1_NRDC",   MVC_VIEW_GROUP_NUMBER, "GrpGW1")
	oStructGW1:SetProperty("GW1_CDREM",  MVC_VIEW_GROUP_NUMBER, "GrpGW1")

	oView := FWFormView():New()
	oView:SetModel(oModel)
	oView:AddField("GFEI001_NF", oStructGW1)
	oView:AddGrid("GFEI001_IT" , oStructGW8)
	oView:AddGrid("GFEI001_TR" , oStructGWU)

	oView:CreateHorizontalBox( "MASTER" , 55)
	oView:CreateHorizontalBox( "DETAIL" , 45)
	oView:CreateFolder("IDFOLDER","DETAIL")
	oView:AddSheet("IDFOLDER", "IDSHEET01", "Itens")
	oView:AddSheet("IDFOLDER", "IDSHEET02", "Trechos")
	oView:CreateHorizontalBox("DETAIL_IT", 100,,,"IDFOLDER", "IDSHEET01")
	oView:CreateHorizontalBox("DETAIL_TR", 100,,,"IDFOLDER", "IDSHEET02")
	
	oView:SetOwnerView("GFEI001_NF" , "MASTER")
	oView:SetOwnerView("GFEI001_IT" , "DETAIL_IT")
	oView:SetOwnerView("GFEI001_TR" , "DETAIL_TR")
Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} LoadGridIT
LoadGrid

@author Israel A. Possoli
@since 20/03/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function LoadGridIT( oGrid )
	Local aRet := {}
	
	dbSelectArea(cAliasGW8Grid)
	ZAP
	
    dbSelectArea((cAliasGW8))
    dbGoTop()
    dbSetOrder(1)
	If dbSeek((cAliasGW1)->NF_CODESTA + (cAliasGW1)->NF_SERIE + (cAliasGW1)->NF_NRNOTA)
		While !(cAliasGW8)->(EOF()) .AND. ;
		 	   (cAliasGW8)->IT_CODESTA == (cAliasGW1)->NF_CODESTA .AND. ;
		 	   (cAliasGW8)->IT_SERIE   == (cAliasGW1)->NF_SERIE   .AND. ;  
		 	   (cAliasGW8)->IT_NRNOTA  == (cAliasGW1)->NF_NRNOTA
		 	   
		 	   RecLock(cAliasGW8Grid, .T.)
				(cAliasGW8Grid)->GW8_FILIAL := (cAliasGW8)->GW8_FILIAL
				(cAliasGW8Grid)->GW8_EMISDC := (cAliasGW8)->GW8_CDTPDC
				(cAliasGW8Grid)->GW8_SERDC 	:= (cAliasGW8)->GW8_SERDC
				(cAliasGW8Grid)->GW8_NRDC 	:= (cAliasGW8)->GW8_NRDC
				(cAliasGW8Grid)->GW8_SEQ 	:= (cAliasGW8)->GW8_SEQ
				(cAliasGW8Grid)->GW8_ITEM 	:= (cAliasGW8)->GW8_ITEM
				(cAliasGW8Grid)->GW8_QTDE 	:= (cAliasGW8)->GW8_QTDE
				(cAliasGW8Grid)->GW8_VALOR 	:= (cAliasGW8)->GW8_VALOR
				(cAliasGW8Grid)->GW8_PESOR 	:= (cAliasGW8)->GW8_PESOR
		 	   MsUnlock()
		 	   
		 	   dbSelectArea((cAliasGW8))
		 	   dbSkip()
		EndDo
	EndIf
		 	   
	aRet := FWLoadByAlias( oGrid, cAliasGW8Grid )

Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} LoadGridTR
LoadGrid do Trecho

@author Israel A. Possoli
@since 20/03/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function LoadGridTR( oGrid )
	Local aRet := {}
	
	dbSelectArea(cAliasGWUGrid)
	ZAP
	
    dbSelectArea((cAliasGWU))
    dbGoTop()
    dbSetOrder(1)
	If dbSeek((cAliasGW1)->NF_CODESTA + (cAliasGW1)->NF_SERIE + (cAliasGW1)->NF_NRNOTA)
		While !(cAliasGWU)->(EOF()) .AND. ;
		 	   (cAliasGWU)->TR_CODESTA == (cAliasGW1)->NF_CODESTA .AND. ;
		 	   (cAliasGWU)->TR_SERIE   == (cAliasGW1)->NF_SERIE   .AND. ;
		 	   (cAliasGWU)->TR_NRNOTA  == (cAliasGW1)->NF_NRNOTA
		 	   
		 	   RecLock(cAliasGWUGrid, .T.)
				(cAliasGWUGrid)->GWU_FILIAL := (cAliasGWU)->GWU_FILIAL
				(cAliasGWUGrid)->GWU_EMISDC := (cAliasGWU)->GWU_EMISDC
				(cAliasGWUGrid)->GWU_SERDC 	:= (cAliasGWU)->GWU_SERDC
				(cAliasGWUGrid)->GWU_NRDC 	:= (cAliasGWU)->GWU_NRDC
				(cAliasGWUGrid)->GWU_SEQ 	:= (cAliasGWU)->GWU_SEQ
				(cAliasGWUGrid)->GWU_CDTRP 	:= (cAliasGWU)->GWU_CDTRP
				(cAliasGWUGrid)->GWU_NRCIDD	:= (cAliasGWU)->GWU_NRCIDD
				(cAliasGWUGrid)->TR_CIDADE	:= (cAliasGWU)->TR_CIDADE
				(cAliasGWUGrid)->TR_DESTRP	:= (cAliasGWU)->TR_DESTRP
		 	   MsUnlock()
		 	   
		 	   dbSelectArea((cAliasGWU))
		 	   dbSkip()
		EndDo
	EndIf
		 	   
	aRet := FWLoadByAlias( oGrid, cAliasGWUGrid )

Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} InverteSelecao
Inverte seleção no evento de duplo clique no browse

@author Israel A. Possoli
@since 20/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function InverteSelecao()
	If !(cAliasGW1)->NF_STATUS $ "12"
		Help( ,, 'HELP',, "Esta nota não pode ser selecionada.", 1, 0)
		Return .F.
	EndIf
	
	RecLock((cAliasGW1), .F.)
	If (cAliasGW1)->NF_MARK == "LBNO"
		(cAliasGW1)->NF_MARK := "LBOK"
	Else
		(cAliasGW1)->NF_MARK := "LBNO"
	EndIf
	MsUnlock((cAliasGW1))
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEI001SEL
Função de seleção e limpeza dos dados importados.
1: Limpa as notas processadas
2: Limpa as notas já existentes no GFE
3: Seleciona notas a processar
4: Selecionar todos
5: Limpar seleção

@author Israel A. Possoli
@since 20/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEI001SEL(nOP)
	Local aArea := (cAliasGW1)->( GetArea() )
	dbSelectArea((cAliasGW1))
	dbSetOrder(1)
	dbGoTop()
	While !EOF()
		
		// Limpa os processados
		If nOP == 1 .AND. (cAliasGW1)->NF_STATUS == "4"
			RecLock((cAliasGW1), .F.)
			dbDelete()
			MsUnlock()
		EndIf
		
		// Limpa as notas existentes no GFE
		If nOP == 2 .AND. (cAliasGW1)->NF_STATUS == "3"
			RecLock((cAliasGW1), .F.)
			dbDelete()
			MsUnlock()
		EndIf   
		
		// Selecionar notas a processar
		If nOP == 3 .AND. (cAliasGW1)->NF_STATUS == "1"
			RecLock((cAliasGW1), .F.)
			(cAliasGW1)->NF_MARK := "LBOK"
			MsUnlock()
		EndIf
		
		// Selecionar tudo
		If nOP == 4 .AND. (cAliasGW1)->NF_STATUS $ "12"
			RecLock((cAliasGW1), .F.)
			(cAliasGW1)->NF_MARK := "LBOK"
			MsUnlock()		
		EndIF
		
		// Limpar seleção
		If nOP == 5
			RecLock((cAliasGW1), .F.)
			(cAliasGW1)->NF_MARK := "LBNO"
			MsUnlock()		
		EndIF
		
		dbSelectArea((cAliasGW1))
		dbSkip()	
	EndDo
	
	dbSelectArea((cAliasGW1))
	dbSetOrder(1)
	dbGoTop()
	
	RestArea(aArea)

Return .F.

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEI001VDC
Visualização da Nota Fiscal

@author Israel A. Possoli
@since 27/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEI001VIS()
	If (cAliasGW1)->NF_STATUS $ "34"
		Help( ,, 'HELP',, "Nota fiscal já foi implantada no Frete Embarcador.", 1, 0)
		Return .F.
	EndIf
	
	FWExecView("Frete Embarcador",'GFEI001', MODEL_OPERATION_VIEW, , {|| .F. },{|| .F.},,,{|| .T.})
Return



//-------------------------------------------------------------------
/*/{Protheus.doc} GFEI001VDC
Visualização do Documento de Carga.

@author Israel A. Possoli
@since 20/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEI001VDC()
	If !(cAliasGW1)->NF_STATUS $ "34"
		Help( ,, 'HELP',, "Documento de Carga não existe no Frete Embarcador.", 1, 0)
		Return .F.
	EndIf
	
	dbSelectArea("GW1")
	dbSetOrder(1)
	If dbSeek((cAliasGW1)->GW1_FILIAL + (cAliasGW1)->GW1_CDTPDC + (cAliasGW1)->GW1_EMISDC + (cAliasGW1)->GW1_SERDC + (cAliasGW1)->GW1_NRDC)
		FWExecView("Frete Embarcador",'GFEC040', MODEL_OPERATION_VIEW, , {|| .F. },{|| .F.},,,{|| .T.})
	EndIf
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} GFEI001ALT
Alteração da Nota

@author Israel A. Possoli
@since 20/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEI001ALT()
	If (cAliasGW1)->NF_STATUS $ "34"
		Help( ,, 'HELP',, "Nota já foi implantada no Frete Embarcador.", 1, 0)
		Return .F.
	EndIf
	
	FWExecView("Nota Fiscal de Saída",'GFEI001', MODEL_OPERATION_UPDATE, , {|| .T. },{|| .T.},,,{|| .T.})
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} GFEI001IMP
Alteração da Nota

@author Israel A. Possoli
@since 29/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEI001IMP()
	Private cServidor  	:= "localhost"
	Private cDriver   	:= "ODBC"
	Private cDriverMov	:= "gfemov"
	Private cDriverCad	:= "gfecad"
	Private cEstabIni
	Private cEstabFim
	Private cSerieIni
	Private cSerieFim
	Private cNumeroIni
	Private cNumeroFim
	Private dDataEmIni
	Private dDataEmFim
	
	// Verifica se existe registros importados e pede confirmação do usuário
	dbSelectArea((cAliasGW1))
    dbSetorder(1)    
    dbGoTop()
    If (cAliasGW1)->(RecCount()) > 0
		If !MsgYesNo("Os registros importados que não foram implantados serão descartados. Continuar?", "Importação de Notas Fiscais.")
		    Return .F.
		EndIf
    EndIf
	
	If !Pergunte("GFEI001")
		Return .F.
	EndIf
	
	// Limpa as tabelas temporárias
	dbSelectArea((cAliasGW1))
	ZAP
	dbSelectArea((cAliasGW8))
	ZAP
	dbSelectArea((cAliasGWU))
	ZAP
	
	
	cServidor  	:= ALLTRIM(MV_PAR01)
	cDriverCad	:= ALLTRIM(MV_PAR02)
	cDriverMov 	:= ALLTRIM(MV_PAR03)
	cEstabIni	:= MV_PAR04
	cEstabFim	:= MV_PAR05
	cSerieIni	:= MV_PAR06
	cSerieFim	:= MV_PAR07
	cNumeroIni  := MV_PAR08
	cNumeroFim  := MV_PAR09
	dDataEmIni  := MV_PAR10
	dDataEmFim  := MV_PAR11
	cLogOp		:= MV_PAR12
	
	GFEAddLog("Servidor.....: " + ALLTRIM(cServidor), 		 cLogOp, .T.)
	GFEAddLog("Driver movdis: " + ALLTRIM(cDriverMov), 		 cLogOp, .T.)
	GFEAddLog("Driver mgadm.: " + ALLTRIM(cDriverCad), 		 cLogOp, .T.)
	GFEAddLog("Estabel Ini..: " + ALLTRIM(cEstabIni), 		 cLogOp, .T.)
	GFEAddLog("Estabel Ini..: " + ALLTRIM(cEstabFim), 		 cLogOp, .T.)
	GFEAddLog("Serie Ini....: " + ALLTRIM(cSerieIni), 		 cLogOp, .T.)
	GFEAddLog("Serie Fim....: " + ALLTRIM(cSerieFim), 		 cLogOp, .T.)
	GFEAddLog("Número Ini...: " + ALLTRIM(cNumeroIni), 		 cLogOp, .T.)
	GFEAddLog("Número Fim...: " + ALLTRIM(cNumeroFim), 		 cLogOp, .T.)
	GFEAddLog("Data Inicial.: " + ALLTRIM(DTOC(dDataEmIni)), cLogOp, .T.)
	GFEAddLog("Data Final...: " + ALLTRIM(DTOC(dDataEmFim)), cLogOp, .T.)
	GFEAddLog(CRLF, cLogOp)
	
	Processa({|| Importacao()},"Importando", "")
	
   	GFESaveLog("Importacao_NotaSaida", "Importaçao de Nota Fiscal de Saída - Datasul 11 x Frete Embarcador", cLogOp)
   	
   	dbSelectArea((cAliasGW1))
   	dbGoTop()

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} GFEI001IMP
Alteração da Nota

@author Israel A. Possoli
@since 29/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Importacao()
	Local cQuery            
	Local aCampos
	Local aWhereNF
	Local cWhere := ""
	Private oDBCnxMov
	Private oDBCnxCad
	Private cAliasNF		// Nota-Fiscal
	Private cAliasEmEs		// Emitente x Estabelecimento Nota-fiscal
	Private cAliasItem		// Itens da Nota Fiscal
	Private cAliasTrechos	// Itens da Nota Fiscal
	Private aCamposItem		// Campos 
	
	// Private cAliasEmCl		// Emitente do Cliente/Fornecedor da Nota (nome-ab-cli)
	
	
	ProcRegua(0)
	
	cAliasNF 	:= GetNextAlias()
	cAliasEmEs 	:= GetNextAlias()
	cAliasItem 	:= GetNextAlias()
	cAliasTrechos := GetNextAlias()
	
	GFEconout("INFO", Time() + " - " + 'Conectando [' +  cDriver + "]: Database: " + cDriverMov  + " em " +  cServidor)

	IncProc("Buscando estrutura das tabelas")
	GFEAddLog("Buscando estrutura das tabelas", cLogOp, .T.)
	// ------------------------------
	// Conexão na movdis
	GFEAddLog(" - Conexão com " + ALLTRIM(cDriverMov), cLogOp, .T.)
	oDBCnxMov := FwDBAccess():New( cDriver + "/" + cDriverMov, cServidor)
	oDBCnxMov :SetConsoleError( .T. )
	If !oDBCnxMov:OpenConnection()
		cMsg  := AllTrim( Str( oDBCnxMov:Handle() ) ) + ' (' + cDriverMov + ') Message: [' + AllTrim( oDBCnxMov:ErrorMessage() ) + ']
		MsgStop( cMsg )
		Return .F.
	EndIf
	If oDBCnxMov:HasError()
		MsgStop(AllTrim( Str( oDBCnxMov:SqlError() ) ) + '] (' + cDriverMov + ') Message: [' + AllTrim( oDBCnxMov:ErrorMessage() ) + ']')
	EndIf
	// ------------------------------

	// ------------------------------
	// Conexão na mgadm
	GFEAddLog(" - Conexão com " + ALLTRIM(cDriverCad), cLogOp)
	oDBCnxCad := FwDBAccess():New( cDriver + "/" + cDriverCad, cServidor)
	oDBCnxCad :SetConsoleError( .T. )
	If !oDBCnxCad:OpenConnection()
		cMsg  := AllTrim( Str( oDBCnxCad:Handle() ) ) + ' (' + cDriverCad + ') Message: [' + AllTrim( oDBCnxCad:ErrorMessage() ) + ']
		MsgStop( cMsg )
		Return .F.
	EndIf
	If oDBCnxCad:HasError()
		MsgStop(AllTrim( Str( oDBCnxCad:SqlError() ) ) + '] (' + cDriverCad + ') Message: [' + AllTrim( oDBCnxCad:ErrorMessage() ) + ']')
	EndIf
	// ------------------------------
	
	
	// ------------------------------
	// Busca estabelecimento x emitente	
	GFEAddLog(" - Buscando Estabelecimento x Emitente", cLogOp)
	cQuery := 'SELECT "PUB"."estabelec"."cod-estabel" ES_CODESTA, "PUB"."emitente"."cod-emitente" ES_CODEMIT FROM "PUB"."emitente" LEFT JOIN "PUB"."estabelec" ON "PUB"."estabelec"."cgc" = "PUB"."emitente"."cgc" WHERE "PUB"."estabelec"."cod-estabel" <> ' + "'NULL'"
	               
	oDBCnxCad:NewAlias( cQuery, cAliasEmEs )
	If oDBCnxCad:HasError()
		cMsg  := AllTrim( Str( oDBCnxCad:SqlError() ) ) + ']' + ' Message: [' + AllTrim( oDBCnxCad:ErrorMessage() ) + ']'
		MsgStop( cMsg )
	EndIf
	
	If (cLogOp == 3)
		dbSelectArea(cAliasEmEs)
		dbGoTop()
		GFEAddLog(Space(4) + "Estab | Emitente", cLogOp)
		While !(cAliasEmEs)->(EOF())
			GFEAddLog(Space(4) + PADL(FormatValue((cAliasEmEs)->ES_CODESTA), 3) + " | " +  FormatValue((cAliasEmEs)->ES_CODEMIT), cLogOp)
			// GFEAddLog(Space(4) + "> Emitente: " + FormatValue((cAliasEmEs)->ES_CODEMIT), cLogOp)
			dbSkip()
		EndDo
		GFEAddLog("", cLogOp)
	EndIf	
	// ------------------------------	
	
	// ------------------------------
	// Busca estrutura dos campos dos Itens
	aWhereNFCampo := { {"cod-estabel"  , "IT_CODESTA"},;
	                   {"serie"        , "IT_SERIE"},;
	                   {"nr-nota-fis"  , "IT_NRNOTA"},;
	                   {"nr-seq-fat"   , "IT_NRSEQ"},;
	                   {"it-codigo"    , "IT_CODIGO"},;
	                   {"qt-faturada"  , "IT_QTFATUR"},;
	                   {"vl-tot-item"  , "IT_VLTOTIT"},;
	                   {"peso-bruto"   , "IT_PESOBRU"}}
	                   
	aCamposItem := getDbFields( "it-nota-fisc", aWhereNFCampo, oDBCnxMov )
	// ------------------------------	
	
	// ------------------------------
	// Busca estrutura dos campos dos Trechos
	aWhereNFCampo := { {"cod-estab"  		, "TR_CODESTA"},;
	                   {"cod-ser-nf"   		, "TR_SERIE"},;
	                   {"cod-nota-fisc"		, "TR_NRNOTA"},;
	                   {"cdn-redesp"   		, "TR_CODRED"},;
	                   {"num-cidad-redesp"	, "TR_NUMCID"}}
	                   
	aCamposTrechos := getDbFields( "nota-fisc-redesp", aWhereNFCampo, oDBCnxMov )
	// ------------------------------
	
	// ------------------------------
	// Busca da nota-fiscal
	// TODO: Mudar a busca da nota e o fechamento da conexão após a conexão com os bancos (limitação da base local com 2 usuários para o DBAccess)
	cWhere := ""
	// Estabelecimento
	If !Empty(cEstabIni) .AND. !Empty(cEstabFim)
		If !Empty(cWhere)
			cWhere += " AND "
		EndIf
		cWhere += '"cod-estabel" >= ' + SQLWhereCampo(cEstabIni) + ' AND "cod-estabel" <= ' + SQLWhereCampo(cEstabFim)
	EndIf
	
	// Serie
	If !Empty(cSerieIni) .AND. !Empty(cSerieFim)
		If !Empty(cWhere)
			cWhere += " AND "
		EndIf
		cWhere += '"serie" >= ' + SQLWhereCampo(cSerieIni) + ' AND "serie" <= ' + SQLWhereCampo(cSerieFim)
	EndIf
	
	// Número da nota fiscal
	If !Empty(cNumeroIni) .AND. !Empty(cNumeroFim)
		If !Empty(cWhere)
			cWhere += " AND "
		EndIf
		cWhere += '"nr-nota-fis" >= ' + SQLWhereCampo(cNumeroIni) + ' AND "nr-nota-fis" <= ' + SQLWhereCampo(cNumeroFim)
	EndIf
	                  
	// Data de emissão
	If !Empty(dDataEmIni) .AND. !Empty(dDataEmFim)
		If !Empty(cWhere)
			cWhere += " AND "
		EndIf
		cWhere += '"dt-emis-nota" >= ' + SQLWhereCampo(dDataEmIni, "D") + ' AND "dt-emis-nota" <= ' + SQLWhereCampo(dDataEmFim, "D")
	EndIf
	                  
	aWhereNFCampo := { {"cod-estabel"  , "NF_CODESTA"},;
					   {"esp-docto"    , "NF_ESPDOC"},;
					   {"cod-emitente" , "NF_CODEMIT"},;
	                   {"serie"        , "NF_SERIE"},;
	                   {"nr-nota-fis"  , "NF_NRNOTA"},;
	                   {"dt-emis-nota" , "NF_DTEMISN"},;
	                   {"nr-embarque"  , "NF_NREMBAR"},;
	                   {"nome-tr-red"  , "NF_NOMETRR"},;
	                   {"nome-ab-cli"  , "NF_NOMEABC"},;
	                   {"endereco"     , "NF_ENDEREC"},;
	                   {"bairro"	   , "NF_BAIRRO"},;
	                   {"cidade"	   , "NF_CIDADE"},;
	                   {"estado"	   , "NF_ESTADO"},;
	                   {"cep"	       , "NF_CEP"},;
	                   {"pais"	       , "NF_PAIS"},;
	                   {"cidade-cif"   , "NF_CIDADEC"},;
	                   {"nome-transp"  , "NF_NOMETRP"}}
	                   
	                   
	GFEAddLog(" - Buscando Notas Fiscais", cLogOp)
	aCampos := getDbFields( "nota-fiscal", aWhereNFCampo, oDBCnxMov )
	readData(oDBCnxMov, "nota-fiscal", aCampos, @cAliasNF, cWhere)
	// ------------------------------	
	
	// Preenche a tabela temporária cAliasGW1 com os dados na nota-fiscal
	CarregaDados()
	
	GFEDelTab(cAliasNF)
	GFEDelTab(cAliasEmEs)
	GFEDelTab(cAliasItem)
	GFEDelTab(cAliasTrechos)
	
	oDBCnxCad:CloseConnection()
	oDBCnxCad:Finish()
	
	oDBCnxMov:CloseConnection()
	oDBCnxMov:Finish()	
	
Return

/*----------------------------------------------------------------------------
Retorna os campos da tabela do TMS 4.01
----------------------------------------------------------------------------*/
Static Function getDbFields( cTabela, aCamposBusca, oCnx )
	Local aArea := GetArea()
	Local aCampos := {}
	Local cMsg := ""   
	Local cCol
	Local cAlias
	Local cQuery := "SELECT COL, COLTYPE FROM SYSCOLUMNS, SYSTABLES WHERE SYSCOLUMNS.TBL = SYSTABLES.TBL AND SYSTABLES.TBL = '" + cTabela + "'"
	
	cAlias := GetNextAlias();
	
	// Obtem os campos da tabela
	oCnx:NewAlias( cQuery, cAlias )
	If oCnx:HasError()
		cMsg  := AllTrim( Str( oCnx:SqlError() ) ) + ']' + ' Message: [' + AllTrim( oCnx:ErrorMessage() ) + ']'
		MsgStop( cMsg )      
		Return NIL
	EndIf
	
	//IncProc()
	                                                                                         
	// Por limitações do Protheus, trata os nomes dos campos, trocando hifen (-) por sublinhado (_)
	dbSelectArea(cAlias)
	dbGoTop()
	While !Eof()
		processaCampo := AScan (aCamposBusca,  {|x| x[1] == ALLTRIM((cAlias)->COL) })
		If (processaCampo > 0)
			aAdd( aCampos, { AllTrim( (cAlias)->COL ), ALLTRIM(aCamposBusca[processaCampo, 2]), AllTrim((cAlias)->COLTYPE) })
		EndIF
		dbSkip()
	EndDo
	(cAlias)->( dbCloseArea() )
	RestArea( aArea )
	
	GFEDelTab(cAlias)
Return aCampos

/*----------------------------------------------------------------------------
Carrega os dados da tabela do TMS 4.01 para uso no Frete Embarcador
----------------------------------------------------------------------------*/
Static Function readData(oDBCnx, cNomeTab, aCampos, cAlias, cWhere)
	Local   cQuery := ""
	Local   cMsg   := ""
	Default cWhere := ""
	
	If !Empty(cWhere)
		cWhere := " WHERE " + cWhere
	EndIf
	
	cQuery := 'SELECT '
	aEval( aCampos , {|x| cQuery += getSQLField(x) } )
	cQuery := Left( cQuery, Len( cQuery ) - 1 )
	cQuery += ' FROM "PUB"."' + cNomeTab + '" ' + cWhere
	
	oDBCnx:NewAlias( cQuery, cAlias )
	If oDBCnx:HasError()
		cMsg  := AllTrim( Str( oDBCnx:SqlError() ) ) + ']' + ' Message: [' + AllTrim( oDBCnx:ErrorMessage() ) + ']'
		//"Erro na selecao dos dados - Erro: ["
		//AddToLog( cMsg )
		MsgStop( cMsg )
	EndIf

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} GetCodEmissor
Retorna o código do remetente através do código do estabelecimento

@author Israel A. Possoli
@since 07/03/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetCodEmissor(cCodEstab)
	Local	cRet   := ""
	
	If Select(cAliasEmEs) == 0
	    Return ""
	EndIf
		
	
	dbSelectArea(cAliasEmEs)
	dbGoTop()
	While !EOF() .AND. Empty(cRet)
		If ALLTRIM(UPPER((cAliasEmEs)->ES_CODESTA)) == ALLTRIM(UPPER(cCodEstab))
			cRet := (cAliasEmEs)->ES_CODEMIT
		EndIf
		dbSkip()
	EndDo
	
Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} GetItens
Retorna o emitente do cliente/fornecedor da nota

@author Israel A. Possoli
@since 07/03/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetItens(cCodEstab, cSerie, cNrNotaFis)
	Local cRet   := ""
	
	GFEAddLog(" - Buscando Itens",  cLogOp)
	
	cWhere := '"cod-estabel" = ' + SQLWhereCampo(cCodEstab) + ' AND "serie" = ' + SQLWhereCampo(cSerie) + ' AND "nr-nota-fis" = ' + SQLWhereCampo(cNrNotaFis)
	readData(oDBCnxMov, "it-nota-fisc", aCamposItem, @cAliasItem, cWhere)
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} GetRedespachantes
Retorna o emitente do cliente/fornecedor da nota

@author Israel A. Possoli
@since 07/03/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetRedespachantes(cCodEstab, cSerie, cNrNotaFis)
	Local cRet   := ""
	Local cWhere := ""
	
	GFEAddLog(" - Buscando Redespachantes",  cLogOp)
	
	cWhere := '"PUB"."nota-fisc-redesp"."cod-estab" = ' + SQLWhereCampo(cCodEstab) + ' AND "PUB"."nota-fisc-redesp"."cod-ser-nf" = ' + SQLWhereCampo(cSerie)  + ' AND "PUB"."nota-fisc-redesp"."cod-nota-fisc" = ' + SQLWhereCampo(cNrNotaFis)
	readData(oDBCnxMov, "nota-fisc-redesp", aCamposTrechos, @cAliasTrechos, cWhere)
Return



//-------------------------------------------------------------------
/*/{Protheus.doc} QuerySQL
Monta Query SQL baseado nos campos

Valores baseados na include: i03in218.i

@author Israel A. Possoli
@since 07/03/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function QuerySQL(cTabela, aCampos, cWhere)
	Local cRet := ""
	Local cQuery := ""
	Default cWhere := ""
	
	If !Empty(cWhere)
		cWhere := " WHERE " + cWhere
	EndIF
	
	cQuery := 'SELECT '
	aEval( aCampos , {|x| cQuery += getSQLField(x) } )
	cQuery := Left( cQuery, Len( cQuery ) - 1 )
	cQuery += ' FROM "PUB"."' + cTabela + '"' + cWhere	

Return cQuery



//-------------------------------------------------------------------
/*/{Protheus.doc} Espec2TpDc
Retorna o código da natureza do documento com base no código da espécie

Valores baseados na include: i03in218.i

@author Israel A. Possoli
@since 07/03/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Espec2TpDc(nCodNature)
	Local aNatureza := {}
	
	aNatureza := {"ACA","ACT","NU1","DD ","DEV","DIV","DRM","CAC","EGF","BIE","NU2","NU3","NU4","BR1","INV","IPL","MOB","NC ","FT ","FTD","FTE","FTS","FTT","NU5","REF","RCS","RDD","REQ","RFS","RM ","RRQ","BR2","TRA","ZZZ","SOB","CDD","VAR","DSC"}

	If nCodNature == 0 .OR. nCodNature > len(aNatureza)
		return 0
	EndIf
	
Return ALLTRIM(aNatureza[nCodNature])


//-------------------------------------------------------------------
/*/{Protheus.doc} SQLWhereCampo
Retorna o formato correspondente SQL do valor do campo para a cláusula Where

Valores baseados na include: i03in218.i

@author Israel A. Possoli
@since 07/03/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SQLWhereCampo(oValor, cTipo)
	Local cRet
	Local cAux
	Local cFormat := "'yyyy-mm-dd'"
	
	If (cTipo == "D")
		// O TopConnect não lê campos Date diretamente. É necessário converter para caracter usando a função SQL "TO_CHAR()"
		// Exemplo de resultado => TO_CHAR("dt-criacao",'yyyymmdd'),
		cAux := DTOS(oValor)
		cAux := SubStr(cAux,1, 4) + "-" + SubStr(cAux,5, 2) + "-" + SubStr(cAux,7, 2)
		cRet := "TO_CHAR('" + cAux + "'," + cFormat + ")"
		         // TO_CHAR('2006-01-01','yyyy-mm-dd')
	Else
		cRet := "'" + oValor + "'"
	EndIf

Return cRet



/*----------------------------------------------------------------------------
Retorna a string do campo para ser usada no comando SQL
----------------------------------------------------------------------------*/
Static Function getSQLField( aCampo )
           
	Local cAux
	Local cFormat := "'yyyymmdd'"
	               
	If !("cod-unid-negoc" $ aCampo[1])
		If Len(aCampo) >= 3 .AND. aCampo[3] == "date"                                 
			// O TopConnect não lê campos Date diretamente. É necessário converter para caracter usando a função SQL "TO_CHAR()"
			// Exemplo de resultado => TO_CHAR("dt-criacao",'yyyymmdd'),
			cAux := ( 'TO_CHAR("' + aCampo[1] + '",' + cFormat + ') ' + aCampo[2] + ',' )
		Else
			cAux := ( '"' + aCampo[1] + '" ' + aCampo[2] + ',' )
		EndIf
	Else 
		cAux := ""
	Endif

Return cAux         

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEI001EFT
Início do processo de implantação das notas importadas
Cria os Documentos de Cargas com base nas Notas Fiscais importadas

@author Israel A. Possoli
@since 23/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEI001EFT()
	Local aArea 	 := (cAliasGW1)->( GetArea() )
	Local nContTotal := 0
	
	cTextLog := ""	// Zera variável de log
	
	If Select(cAliasGW1) == 0
		MsgAlert("Nenhuma nota fiscal foi importada para realizar a implantação.", "Implantação")
		Return .F.
	EndIf
	
	If Select(cAliasGW8) == 0
		MsgAlert("Nenhum item da nota fiscal foi importado.", "Implantação")
		Return .F.
	EndIf
	
	// Calcula quantos registros foram selecionados
	dbSelectArea((cAliasGW1))
	dbSetOrder(2)
	If dbSeek("LBOK")
		While !EOF() .AND. (cAliasGW1)->NF_MARK == "LBOK"
			nContTotal++
			dbSelectArea((cAliasGW1))
			dbSkip()	
		EndDo
	EndIf
	
	If nContTotal == 0
		Help( ,, 'HELP',, "Nenhuma nota fiscal selecionada.", 1, 0)
		Return
	EndIf
	
	GFEAddLog("Notas Selecionadas: " + ALLTRIM(STR(nContTotal)), cLogOp)
	
	If MsgYesNo("Deseja gerar log?" + CRLF + CRLF + "Formato do arquivo: implantacao_importacao_notasaida_*.log", "Implantação dos documentos de carga.")
		cLogOp := 2
	Else
		cLogOp := 1
	EndIf
		
	Processa({|| RunProc(nContTotal)},"Implantando Documentos de Cargas", "")
	
	GFESaveLog("Implantacao_Importacao_NotaSaida", "Importaçao de Nota Fiscal de Saída - Datasul 11 x Frete Embarcador: Implantação do Documento de Carga", cLogOp)
	
	RestArea(aArea)
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} RunProc
Implantação das notas
Cria os Documentos de Cargas com base nas Notas Fiscais importadas

@author Israel A. Possoli
@since 23/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RunProc(nContTotal)
	Local nCont 	 := 0
	
	// Busca todas as notas selecionadas
	dbSelectArea((cAliasGW1))
	dbSetOrder(2)
	dbGoTop()
	ProcRegua(nContTotal)
	If dbSeek("LBOK")
		While !(cAliasGW1)->( EOF() ) .AND. (cAliasGW1)->NF_MARK == "LBOK"
			If (cAliasGW1)->NF_STATUS $ "12"
				nCont++
				IncProc("Série: " + ALLTRIM((cAliasGW1)->GW1_SERDC) + ". Número: " + ALLTRIM((cAliasGW1)->GW1_NRDC))
				GFEAddLog(CRLF + "------------------------------------------------------------------------------------------------------", cLogOp)
				GFEAddLog("Nota Fiscal " + ALLTRIM(STR(nCont)) + "/" + ALLTRIM(STR(nContTotal)), cLogOp)
				GravaModelDC()
			EndIf
			
			dbSelectArea((cAliasGW1))
			dbSkip()
		EndDo
	EndIF
	
Return	



//-------------------------------------------------------------------
/*/{Protheus.doc} GravaModelDC
Utiliza o model para a gravação do registro de Documento de Carga.
Uso interno.

@author Israel A. Possoli
@since 23/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GravaModelDC()
	Local aArea 	 := (cAliasGW1)->( GetArea() )
	Local oModel    := FWLoadModel("GFEA044")
	Local oModelGW8 := oModel:GetModel("GFEA044_GW8")
	Local oModelGWU := oModel:GetModel("GFEA044_GWU")
	Local cFilialAtual := cFilAnt
	
	oModel:SetOperation(MODEL_OPERATION_INSERT)
	oModel:Activate()
	
	cFilAnt := (cAliasGW1)->GW1_FILIAL
	oModel:LoadValue( 'GFEA044_GW1', 'GW1_FILIAL', (cAliasGW1)->GW1_FILIAL)
	oModel:SetValue( 'GFEA044_GW1', 'GW1_CDTPDC', (cAliasGW1)->GW1_CDTPDC)
	oModel:SetValue( 'GFEA044_GW1', 'GW1_EMISDC', (cAliasGW1)->GW1_EMISDC)
	oModel:SetValue( 'GFEA044_GW1', 'GW1_SERDC',  (cAliasGW1)->GW1_SERDC)
	oModel:SetValue( 'GFEA044_GW1', 'GW1_NRDC',   (cAliasGW1)->GW1_NRDC)
	oModel:SetValue( 'GFEA044_GW1', 'GW1_DTEMIS', (cAliasGW1)->GW1_DTEMIS)
	oModel:SetValue( 'GFEA044_GW1', 'GW1_CDREM',  (cAliasGW1)->GW1_CDREM)
	oModel:SetValue( 'GFEA044_GW1', 'GW1_CDDEST', (cAliasGW1)->GW1_CDDEST)
	oModel:SetValue( 'GFEA044_GW1', 'GW1_TPFRET', (cAliasGW1)->GW1_TPFRET)
	
	GFELogValor(CRLF + "> Filial.......:", (cAliasGW1)->GW1_FILIAL, cLogOp)
	GFELogValor("> Tipo Doc.....:", (cAliasGW1)->GW1_CDTPDC, cLogOp)
	GFELogValor("> Emissor......:", (cAliasGW1)->GW1_EMISDC, cLogOp)
	GFELogValor("> Serie........:", (cAliasGW1)->GW1_SERDC, cLogOp)
	GFELogValor("> Nr Doc. Carga:", (cAliasGW1)->GW1_NRDC, cLogOp)
	GFELogValor("> Data Emissão.:", DTOS((cAliasGW1)->GW1_DTEMIS), cLogOp)
	GFELogValor("> Remetente....:", (cAliasGW1)->GW1_CDREM, cLogOp)
	GFELogValor("> Destinatario.:", (cAliasGW1)->GW1_CDDEST, cLogOp)
	GFELogValor("> Tipo Frete...:", (cAliasGW1)->GW1_TPFRET, cLogOp)
	
	// Itens
	GFEAddLog(CRLF + "- Itens", cLogOp)
	GFEAddLog(SPACE(2) + "  Seq | Item             | Valor       | Volume      | Peso Real     | Peso Cubado", cLogOp)
	GFEAddLog(SPACE(2) + "------|------------------|-------------|-------------|---------------|---------------", cLogOp)
	dbSelectArea((cAliasGW8))
	dbSetOrder(1)
	dbSeek((cAliasGW1)->NF_CODESTA+(cAliasGW1)->NF_SERIE+(cAliasGW1)->NF_NRNOTA)
	While !EOF() .AND. ;
		   (cAliasGW8)->IT_CODESTA == (cAliasGW1)->NF_CODESTA .AND. ;
		   (cAliasGW8)->IT_SERIE   == (cAliasGW1)->NF_SERIE   .AND. ;
		   (cAliasGW8)->IT_NRNOTA  == (cAliasGW1)->NF_NRNOTA
		   
		oModelGW8:AddLine()
		oModelGW8:SetValue('GW8_FILIAL' , (cAliasGW1)->GW1_FILIAL)
		oModelGW8:SetValue('GW8_CDTPDC' , (cAliasGW1)->GW1_CDTPDC)
		oModelGW8:SetValue('GW8_EMISDC' , (cAliasGW1)->GW1_EMISDC)
		oModelGW8:SetValue('GW8_SERDC' 	, (cAliasGW1)->GW1_SERDC)
		oModelGW8:SetValue('GW8_NRDC' 	, (cAliasGW1)->GW1_NRDC)
		
		oModelGW8:SetValue('GW8_SEQ' 	, (cAliasGW8)->GW8_SEQ)
		oModelGW8:SetValue('GW8_ITEM' 	, (cAliasGW8)->GW8_ITEM)
		oModelGW8:SetValue('GW8_VALOR' 	, (cAliasGW8)->GW8_VALOR)
		oModelGW8:SetValue('GW8_VOLUME' , (cAliasGW8)->GW8_VOLUME)
		oModelGW8:SetValue('GW8_PESOR' 	, (cAliasGW8)->GW8_PESOR)
		oModelGW8:SetValue('GW8_PESOC' 	, (cAliasGW8)->GW8_PESOC)
		
		cValor := ALLTRIM(STR((cAliasGW8)->GW8_VALOR))
		
		GFEAddLog(SPACE(2) + PADL(ALLTRIM((cAliasGW8)->GW8_SEQ), 5)     + " | " + ;
							 PADR((cAliasGW8)->GW8_ITEM, 16)   + " | " + ;
							 PADR(cValor, 11)  				   + " | " + ;
							 PADR((cAliasGW8)->GW8_VOLUME, 11) + " | " + ;
							 PADR((cAliasGW8)->GW8_PESOR, 13)  + " | " + ;
							 PADR((cAliasGW8)->GW8_PESOC, 13) ;
							 , cLogOp)
		
		dbSelectArea((cAliasGW8))
		dbSkip()
	EndDo
	
	// Trechos
	GFEAddLog(CRLF + "- Trechos", cLogOp)
	GFEAddLog(SPACE(2) + "  Seq | Cod Transp.", cLogOp)
	GFEAddLog(SPACE(2) + "------|-------------", cLogOp)
	dbSelectArea((cAliasGWU))
	dbSetOrder(1)
	dbSeek((cAliasGW1)->NF_CODESTA + (cAliasGW1)->NF_SERIE + (cAliasGW1)->NF_NRNOTA)
	While !EOF() .AND. ;
		   (cAliasGWU)->TR_CODESTA == (cAliasGW1)->NF_CODESTA .AND. ;
		   (cAliasGWU)->TR_SERIE   == (cAliasGW1)->NF_SERIE   .AND. ;
		   (cAliasGWU)->TR_NRNOTA  == (cAliasGW1)->NF_NRNOTA

		oModelGWU:AddLine()
		oModelGWU:SetValue('GWU_FILIAL' , (cAliasGW1)->GW1_FILIAL)
		oModelGWU:SetValue('GWU_CDTPDC' , (cAliasGW1)->GW1_CDTPDC)
		oModelGWU:SetValue('GWU_EMISDC' , (cAliasGW1)->GW1_EMISDC)
		oModelGWU:SetValue('GWU_SERDC' 	, (cAliasGW1)->GW1_SERDC)
		oModelGWU:SetValue('GWU_NRDC' 	, (cAliasGW1)->GW1_NRDC)
		
		oModelGWU:SetValue('GWU_SEQ' 	, (cAliasGWU)->GWU_SEQ)
		oModelGWU:SetValue('GWU_CDTRP' 	, (cAliasGWU)->GWU_CDTRP)
		
		GFEAddLog(SPACE(2) + PADL(ALLTRIM((cAliasGWU)->GWU_SEQ), 5)     + " | " +  (cAliasGWU)->GWU_CDTRP + " | " + (cAliasGWU)->GWU_EMISDC, cLogOp)

		dbSelectArea((cAliasGWU))
		dbSkip()
	EndDo	
	
	If oModel:VldData()
		oModel:CommitData()
		RecLock((cAliasGW1), .F.)
		(cAliasGW1)->NF_STATUS := "4"
		MsUnlock()
	Else
		RecLock((cAliasGW1), .F.)
		(cAliasGW1)->NF_STATUS := "2"
		(cAliasGW1)->NF_MSGRES := oModel:GetErrorMessage()[4] + ": " + oModel:GetErrorMessage()[6]
		(cAliasGW1)->NF_MSG    := "Campo: " + oModel:GetErrorMessage()[4] + ". Problema: " + oModel:GetErrorMessage()[6] + CRLF
		MsUnlock()
		GFEAddLog(CRLF + "- Implantação Cancelada:" + CRLF + (cAliasGW1)->NF_MSG, cLogOp)
	EndIf
	oModel:Deactivate()
	
	cFilAnt := cFilialAtual
	
	RestArea(aArea)
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} GetStruct
Retorna umo alias da tabela principal

@author Israel A. Possoli
@since 20/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetStruct(nOP, cTab)
	Local nCont
	Local nOrdem := 0
	Local aUniqueIndex := {}
	Local aIndex := {}
	Local cAlias
	Local oStructTab
	
	Do Case
		Case cTab == "NF"
			aUniqueIndex := {"NF_CODESTA","NF_SERIE","NF_NRNOTA"}
			aIndex := {1,"1",	"NF_CODESTA+NF_SERIE+NF_NRNOTA", "Estabelecimento|Serie|Número"}
			cAlias := cAliasGW1
			oStructTab := aStructGW1
		Case cTab == "IT"
			aUniqueIndex := {"IT_CODESTA","IT_SERIE","IT_NRNOTA"}
			aIndex := {1,"1",	"IT_CODESTA+IT_SERIE+IT_NRNOTA", "Estabelecimento|Serie|Número"}
			cAlias := cAliasGW8Grid
			oStructTab := aStructGW8
		Case cTab == "TR"
			aUniqueIndex := {"TR_CODESTA","TR_SERIE","TR_NRNOTA"}
			aIndex := {1,"1",	"TR_CODESTA+TR_SERIE+TR_NRNOTA", "Estabelecimento|Serie|Número"}
			cAlias := cAliasGWUGrid
			oStructTab := aStructGWU
		Otherwise 
			Return Nil
	EndCase
	
	
	If nOP == 1
		oStruct := FWFormModelStruct():New()
		
		oStruct:AddTable(;
			cAlias , ;       			// [01] Alias da tabela
			aUniqueIndex, ;  				// [02] Array com os campos que correspondem a primary key
			"Integração Nota Fiscal Saída")	// [03] Descrição da tabela
				
		//-------------------------------------------------------------------
		// Indices
		//-------------------------------------------------------------------
		oStruct:AddIndex( ;
			aIndex[1]  , ;          // [01] Ordem do indice
			aIndex[2]  , ;          // [02] ID
			aIndex[3]  , ;          // [03] Chave do indice
			aIndex[4]  , ;          // [04] Descrição do indice //"Calculo01"
			''         , ;          // [05] Expressão de lookUp dos campos de indice
			''         , ;     		// [06] Nickname do indice
			.T.)                 	// [07] Indica se o indice pode ser utilizado pela interface   
		
		//-------------------------------------------------------------------
		// Campos
		//-------------------------------------------------------------------
		For nCont := 1 To Len(oStructTab)
			oStruct:AddField(;
				oStructTab[nCont][1] , ;          // [01] Titulo do campo
				oStructTab[nCont][1] , ;          // [02] ToolTip do campo
				oStructTab[nCont][2] , ;          // [03] Id do Field
				oStructTab[nCont][3] , ;          // [04] Tipo do campo
				oStructTab[nCont][4] , ;          // [05] Tamanho do campo
				oStructTab[nCont][5] , ;          // [06] Decimal do campo
				{|| .T.}             , ;          // [07] Code-block de validação do campo
				oStructTab[nCont][13]  , ;        // [08] Code-block de validação When do campo
				{}                   , ;          // [09] Lista de valores permitido do campo
				.F.				     , ;          // [10] Indica se o campo tem preenchimento obrigatório
				NIL                  , ;          // [11] Code-block de inicializacao do campo
				.F.                  , ;          // [12] Indica se trata-se de um campo chave
				.F.                  , ;          // [13] Indica se o campo pode receber valor em uma operação de update.
				.F.)                		      // [14] Indica se o campo é virtual
		End
	EndIf
	
	If nOP == 2
		nOrdem := 0
		oStruct := FWFormViewStruct():New()
		
		For nCont := 1 To len(oStructTab)
			If oStructTab[nCont][11]
				oStruct:AddField(;
					oStructTab[nCont][2]       	 , ;         // [01] Campo
					Alltrim(STR(++nOrdem))       , ;         // [02] Ordem
					oStructTab[nCont][1]  	     , ;         // [03] Titulo
					oStructTab[nCont][1]         , ;         // [04] Descricao
					NIL                          , ;         // [05] Help
					oStructTab[nCont][10]        , ;         // [06] Tipo do campo   COMBO, Get ou CHECK
					oStructTab[nCont][6]         , ;         // [07] Picture
					NIL                          , ;         // [08] PictVar
					NIL                   		 , ;         // [09] F3
					.T.	   	 					 , ;         // [10] Editavel
					NIL               			 , ;         // [11] Folder
					NIL               			 , ;         // [12] Group
					oStructTab[nCont][8]         , ;         // [13] Lista Combo
					NIL                    		 , ;         // [14] Tam Max Combo
					NIL                			 , ;         // [15] Inic. Browse
					.F.)              						 // [16] Virtual
			EndIf
		End
	EndIf
	
Return oStruct


//-------------------------------------------------------------------
/*/{Protheus.doc} CriaTab
Retorna umo alias da tabela principal

@author Israel A. Possoli
@since 20/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function CriaTab()
	Local nCont
	Local aAreaSX3 := SX3->( GetArea() )
	Local aCamposGW1 := {}
	Local aCamposItens := {}
	Local aCamposTrechos := {}
	
	// [1] Título
	// [2] Campo
	// [3] Tipo
	// [4] Tamanho
	// [5] Decimal
	// [6] Picture
	// [7] Imagem?
	// [8] Opções para combobox
	// [9] Alinhamento (0=Centralizado, 1=Esquerda ou 2=Direita)
	// [10] Tipo de Campos (GET, COMBO, CHECK)
	// [11] Visível na visualização/edição
	// [12] Visível no Browse
	// [13] Validação When
	/***********************************************************/
	/*                      Nota Fiscal                        */
	/***********************************************************/
	aStructGW1 := {{""  		    		, "NF_MARK"  , "C", 04                      , 0, "@BMP", .T., {}, 0, "GET", .F., .T., {||.F.}},;
					/* Cabeçalho */     ;
				   {"Estab."  	, "NF_CODESTA", "C", 06 , 0, "@!", .F., {}, 1, "GET", .T., .T., {||.F.}},;
				   {"Serie"		    	, "NF_SERIE"  , "C", 05 , 0, "@!", .F., {}, 1, "GET", .T., .T., {||.F.}},;
				   {"Nr Nf"		    	, "NF_NRNOTA" , "C", 16 , 0, "@!", .F., {}, 1, "GET", .T., .T., {||.F.}},;
				   {"Emissor"	    	, "NF_CODEMIT", "C", 16 , 0, "@!", .F., {}, 1, "GET", .T., .T., {||.F.}},;
				   {"Espécie"			, "NF_ESPDOC" , "C", 5  , 0, "@!", .F., {}, 1, "GET",  .T., .T., {||.F.}},;
				   {"Transportador"		, "NF_NOMETRP", "C", 12 , 0, "@!", .F., {}, 1, "GET", .T., .T., {||.F.}},;
				   {"Cidade Nota" 		, "NF_CIDADE" , "C", 25 , 0, "@!", .F., {}, 1, "GET", .T., .T., {||.F.}},;
   				   {"Quantidade Trechos", "NF_QTDRED" , "C", 01 , 0, "@!", .F., {"1=Indefinido","2=Trecho Simples","3=Trecho com Redespacho", "4=Multiplos Redespachos"} ,1, "COMBO", .T., .T., {||.F.}},;
				   /* Campos auxiliares */ ;
				   {"Status"	    	, "NF_STATUS" , "C", 01 , 0, "@!", .F., {"1=Pronto para Importar","2=Erro de consistência","3=Existente no GFE","4=Processado"} ,1, "COMBO", .F., .F., {||.F.}},;
				   {"Redespachante"		, "NF_NOMETRR", "C", 12 , 0, "@!", .F., {}, 1, "GET", .T., .F., {||.F.}},;
				   {"Cod. Cidade Redesp", "NF_CIDADER", "C", 7  , 0, "@!", .F., {}, 1, "GET", .T., .F., {||.F.}},;
				   {"Mensagem"	    	, "NF_MSGRES" , "C", 255, 0, "@!", .F., {}, 1, "GET", .F., .T., {||.F.}},;
				   {"Mensagem"	    	, "NF_MSG"	  , "M", 10 , 0, "@!", .F., {}, 1, "GET", .T., .F., {||.F.}};
				  }
	
	BuscarStructSX3("GW1", @aStructGW1, {'GW1_CDTPDC', 'GW1_EMISDC','GW1_SERDC','GW1_NRDC','GW1_CDREM'})

	For nCont := 1 To Len(aStructGW1)
		aADD(aCamposGW1, {aStructGW1[nCont][2], aStructGW1[nCont][3], aStructGW1[nCont][4], aStructGW1[nCont][5] })
	Next
	cAliasGW1 := GFECriaTab({aCamposGW1, {"NF_CODESTA+NF_SERIE+NF_NRNOTA","NF_MARK","NF_STATUS"}})
	
	
	/***********************************************************/
	/*                      Itens                        	   */
	/***********************************************************/
	aStructGW8 := {{"Estab"		    	, "IT_CODESTA", "C", 06, 0, "@!"  , .F., {}, 1, "GET", .F., .F., {||.F.}},;
    			   {"Serie"		    	, "IT_SERIE"  , "C", 05, 0, "@!"  , .F., {}, 1, "GET", .F., .F., {||.F.}},;
				   {"Nr Nf"		    	, "IT_NRNOTA" , "C", 16, 0, "@!"  , .F., {}, 1, "GET", .F., .F., {||.F.}},;
				   {"Nr Seq Fat"    	, "IT_NRSEQ"  , "N", 10, 0, "@!"  , .F., {}, 1, "GET", .F., .F., {||.F.}},;
				   {"Item Código"    	, "IT_CODIGO" , "C", 30, 0, "@!"  , .F., {}, 1, "GET", .F., .F., {||.F.}};
				  }
				  
	BuscarStructSX3("GW8", @aStructGW8, {'GW8_EMISDC','GW8_SEQ','GW8_ITEM','GW8_QTDE','GW8_VALOR','GW8_PESOR'})
	
	For nCont := 1 To Len(aStructGW8)
		aADD(aCamposItens, {aStructGW8[nCont][2], aStructGW8[nCont][3], aStructGW8[nCont][4], aStructGW8[nCont][5] })
	Next
	
	cAliasGW8 := GFECriaTab({aCamposItens,{"IT_CODESTA+IT_SERIE+IT_NRNOTA"}})
	cAliasGW8Grid := GFECriaTab({aCamposItens,{"IT_CODESTA+IT_SERIE+IT_NRNOTA"}})
	
	/***********************************************************/
	/*                      Trechos                        	   */
	/***********************************************************/
	aStructGWU := {{"Estab"		    	, "TR_CODESTA", "C", 06, 0, "@!", .F., {}, 1, "GET", .F., .T., {||.F.}},;
				   {"Emissor"	    	, "TR_EMISDC" , "C", 20, 0, "@!", .F., {}, 1, "GET", .F., .T., {||.F.}},;
				   {"Serie"		    	, "TR_SERIE"  , "C", 05, 0, "@!", .F., {}, 1, "GET", .F., .T., {||.F.}},;
				   {"Nr Nf"		    	, "TR_NRNOTA" , "C", 16, 0, "@!", .F., {}, 1, "GET", .F., .T., {||.F.}},;
				   {"Seq"		    	, "TR_NRSEQ"  , "C", 10, 0, "@!", .F., {}, 1, "GET", .F., .T., {||.F.}},;
				   {"Transportador"    	, "TR_CDTRP"  , "C", 20, 0, "@!", .F., {}, 1, "GET", .F., .T., {||.F.}},;
				   {"Descrição Transp."	, "TR_DESTRP" , "C", 20, 0, "@!", .F., {}, 1, "GET", .T., .T., {||.F.}};
				   }
	
	BuscarStructSX3("GWU", @aStructGWU, {'GWU_SEQ', 'GWU_CDTRP', 'GWU_NRCIDD'})
	
	aADD(aStructGWU, {"Descrição Cidade", "TR_CIDADE", "C", 30, 0, "@!", .F., {}, 1, "GET", .T., .T., {||.F.}})
	
	For nCont := 1 To Len(aStructGWU)
		aADD(aCamposTrechos, {aStructGWU[nCont][2], aStructGWU[nCont][3], aStructGWU[nCont][4], aStructGWU[nCont][5] })
	Next
	
	cAliasGWU := GFECriaTab({aCamposTrechos,{"TR_CODESTA+TR_SERIE+TR_NRNOTA"}})
	cAliasGWUGrid := GFECriaTab({aCamposTrechos,{"TR_CODESTA+TR_SERIE+TR_NRNOTA"}})
	
	RestArea(aAreaSX3)
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} BuscarStrucSX3
Função auxiliar para buscar os campos do SX3 de uma tabela e retornar um array

@author Israel A. Possoli
@since 24/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function BuscarStructSX3(cTabela, aStruct, aCamposView)
	Local lInView := .T.
	Local cTipoC  := "GET"
	Local cCombo  := ""
	Default aCamposView := {}
	
	dbSelectArea("SX3")
	SX3->(dbSetOrder(1))
	SX3->(dbSeek(cTabela))
	While !SX3->(EOF()) .AND. SX3->X3_ARQUIVO == cTabela
		// [1] Título
		// [2] Campo
		// [3] Tipo
		// [4] Tamanho
		// [5] Decimal
		// [6] Picture
		// [7] Imagem?
		// [8] Opções para combobox
		// [9] Alinhamento (0=Centralizado, 1=Esquerda ou 2=Direita)
		// [10] Tipo de Campos (GET, COMBO, CHECK)
		// [11] Visível na visualização/edição
		// [12] Visível no Browse
		// [13] Validação When

		If AScan (aCamposView,  {|x| x == ALLTRIM(SX3->X3_CAMPO) }) > 0
			lInView := .T.
		Else
			lInView := .F.
		EndIf
		
		If Empty(SX3->X3_CBOX)
			cTipoC := "GET"
			cCombo := {}
		Else
			cTipoC := "COMBO"
			cCombo := StrTokArr(SX3->X3_CBOX, ";")
		EndIf
		
		aADD(aStruct,;
			{SX3->X3_TITULO , ALLTRIM(SX3->X3_CAMPO), SX3->X3_TIPO, SX3->X3_TAMANHO , SX3->X3_DECIMAL, SX3->X3_PICTURE , .F., cCombo, 1, cTipoC, lInView, .F., {||.F.}};
		)
		SX3->(dbSkip())
	EndDo

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} CarregaDados
Carrega os dados com base na tela de parâmetros


@author Israel A. Possoli
@since 20/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function CarregaDados()
	Local nCont
	Local nTreSeq := 0
	Local aQtFatur
	Local aTreRedesp
	Local aTreCidade
	Local cItemLog := ""
	Local lMultiRedesp
	Local cTrpNF
	Local cTrpRedesp
	Local cCodCidNF
	Local cCodCidRedesp
	Local cNomCidade
	Local cMsgLocal		/* Mensagem que será armazenada no log, resumida e completa */
	Local cMsgRes		/* Mensagem Resumida */
	Local cMsg			/* Mensagem completa */
	Local cQtdeTrechos
	
	GFEAddLog(CRLF + "Convertendo Notas Fiscais para Documento de Carga" + CRLF, cLogOp)
	
	dbSelectArea(cAliasNF)
	dbGoTop()
	While !Eof()
		IncProc("Nota Fiscal: " + ALLTRIM((cAliasGW1)->NF_NRNOTA))
		
		cMsgLocal := ""
		cMsgRes   := ""
		cMsg 	  := ""
		cQtdeTrechos := "1"
		
		// -----------------------------------------------------------------------
		// Nota Fiscal
		// -----------------------------------------------------------------------
		RecLock((cAliasGW1), .T.)
		// Cabecalho (Utilizado no Browse)
		(cAliasGW1)->NF_MARK	:= "LBNO"
		(cAliasGW1)->NF_STATUS	:= "1"
		(cAliasGW1)->NF_QTDRED	:= "1"
		(cAliasGW1)->NF_CODESTA := FormatValue((cAliasNF)->NF_CODESTA)
		(cAliasGW1)->NF_NRNOTA  := FormatValue((cAliasNF)->NF_NRNOTA)
		(cAliasGW1)->NF_ESPDOC  := FormatValue((cAliasNF)->NF_ESPDOC)
		(cAliasGW1)->NF_CODEMIT := FormatValue((cAliasNF)->NF_CODEMIT)
		(cAliasGW1)->NF_SERIE   := FormatValue((cAliasNF)->NF_SERIE)
		
		// Código do emitente para o nome do transportador da nota fiscal
		cTrpNF 		  := Posicione("GU3", 2, xFilial("GU3") + FormatValue((cAliasNF)->NF_NOMETRP), "GU3_CDEMIT")
		// código do emitente para o redespachante (nome abrev)
		cTrpRedesp 	  := Posicione("GU3", 3, xFilial("GU3") + FormatValue((cAliasNF)->NF_NOMETRR), "GU3_CDEMIT")
		// código da cidade pelo nome da cidade da nota
		cCodCidNF 	  := Posicione("GU7", 2, xFilial("GU7") + FormatValue((cAliasNF)->NF_CIDADE),  "GU7_NRCID")
		// código da cidade pelo nome abrev do redespachante
		cCodCidRedesp := Posicione("GU3", 3, xFilial("GU3") + FormatValue((cAliasNF)->NF_NOMETRR), "GU3_NRCID")
		
		(cAliasGW1)->NF_CIDADER := cCodCidRedesp
		(cAliasGW1)->NF_CIDADE  := (cAliasNF)->NF_CIDADE
		(cAliasGW1)->NF_NOMETRP := (cAliasNF)->NF_NOMETRP
		
		GFEAddLog("-----------------------------------------------------------------", cLogOp)
		GFEAddLog("Cabeçalho da Nota Fiscal:",  cLogOp, .T.)
		GFELogValor("> Cod Estabelecimento: ", (cAliasNF)->NF_CODESTA, cLogOp, .T.)
		GFELogValor("> Serie..............: ", (cAliasNF)->NF_SERIE,   cLogOp, .T.)
		GFELogValor("> Nota Fiscal........: ", (cAliasNF)->NF_NRNOTA,  cLogOp, .T.)
		GFELogValor("> Cod Emitente.......: ", (cAliasNF)->NF_CODEMIT, cLogOp, .T.)
		GFELogValor("> Espécie Documento..: ", (cAliasGW1)->NF_ESPDOC, cLogOp, .T.)
		GFEAddLog("",  cLogOp, .T.)
		
		(cAliasGW1)->GW1_FILIAL := FormatValue((cAliasGW1)->NF_CODESTA)
		(cAliasGW1)->GW1_CDTPDC := FormatValue(Espec2TpDc((cAliasNF)->NF_ESPDOC))
		(cAliasGW1)->GW1_EMISDC := FormatValue((cAliasGW1)->NF_CODEMIT)
		(cAliasGW1)->GW1_SERDC  := FormatValue((cAliasGW1)->NF_SERIE)
		(cAliasGW1)->GW1_NRDC   := FormatValue((cAliasGW1)->NF_NRNOTA)
		
		GFEAddLog("Cabeçalho do Documento de Carga:",  cLogOp)
		GFELogValor("> Filial.............: ", (cAliasGW1)->GW1_FILIAL, cLogOp)
		GFELogValor("> Tipo Documento.....: ", (cAliasGW1)->GW1_CDTPDC, cLogOp)
		GFELogValor("> Emissor............: ", (cAliasGW1)->GW1_EMISDC, cLogOp)
		GFELogValor("> Serie..............: ", (cAliasGW1)->GW1_SERDC,  cLogOp)
		GFELogValor("> Número.............: ", (cAliasGW1)->GW1_NRDC,   cLogOp)
		GFEAddLog("",  cLogOp)
		
		// Conversão da Nota para Documento de Carga
		GFEAddLog("Conversão Nota x Documento de Carga",  cLogOp, .T.)
		(cAliasGW1)->GW1_DTEMIS := FormatValue((cAliasNF)->NF_DTEMISN, "D")
		(cAliasGW1)->GW1_ORIGEM := "2"
		(cAliasGW1)->GW1_CDREM  := FormatValue(GetCodEmissor((cAliasNF)->NF_CODESTA))
		(cAliasGW1)->GW1_CDDEST := FormatValue((cAliasNF)->NF_CODEMIT)
		If (cAliasNF)->NF_NREMBAR > 0
			(cAliasGW1)->GW1_SIT := "4"
		Else
			(cAliasGW1)->GW1_SIT := "3"
		EndIf
		(cAliasGW1)->GW1_DTIMPL := FormatValue((cAliasNF)->NF_DTEMISN, "D")
		(cAliasGW1)->GW1_NRROM  := FormatValue((cAliasNF)->NF_NREMBAR)
		
		// Tipo de Frete
		If Empty((cAliasNF)->NF_CIDADEC) .OR. ALLTRIM(UPPER((cAliasNF)->NF_CIDADEC)) == "FOB" 	// Cidade Cif em branco ou com valor FOB
			// [ FOB ]
			(cAliasGW1)->GW1_TPFRET := "3"
		ElseIf !Empty((cAliasNF)->NF_NOMETRR)		// Nome do transportador de redespacho informado
			// [ CIF Redesp ]
			(cAliasGW1)->GW1_TPFRET := "2"
		Else
			// [ CIF ]
			(cAliasGW1)->GW1_TPFRET := "1"
		EndIf
		
		// Endereço de Entrega
		(cAliasGW1)->GW1_ENTEND := (cAliasNF)->NF_ENDEREC
		(cAliasGW1)->GW1_ENTBAI := (cAliasNF)->NF_BAIRRO
		(cAliasGW1)->GW1_ENTCEP := (cAliasNF)->NF_CEP
		
	   // Busca o Código da cidade com base no Nome. estado e pais
		dbSelectArea("GU7")
		dbSetOrder(3)
		If dbSeek(xFilial("GU7")+PADR(UPPER((cAliasNF)->NF_CIDADE),TamSX3("GU7_NMCID")[1], " ") + PADR(UPPER((cAliasNF)->NF_ESTADO),TamSX3("GU7_CDUF")[1], " "))
			(cAliasGW1)->GW1_ENTNRC := GU7->GU7_NRCID
		Else
			(cAliasGW1)->GW1_ENTNRC := "0"
		EndIf
		
		(cAliasGW1)->GW1_DTPSAI := FormatValue((cAliasNF)->NF_DTEMISN, "D")
		(cAliasGW1)->GW1_HRPSAI := "0000"
		(cAliasGW1)->GW1_DTPENT := FormatValue((cAliasNF)->NF_DTEMISN, "D")
		(cAliasGW1)->GW1_HRPENT := "0000"
		
		GFELogValor("> Data de Emissão....: ", (cAliasGW1)->GW1_DTEMIS,  cLogOp, .T.)
		GFELogValor("> Remetente..........: ", (cAliasGW1)->GW1_CDREM,   cLogOp, .T.)
		GFELogValor("> Destinatário.......: ", (cAliasGW1)->GW1_CDDEST,  cLogOp, .T.)
		GFELogValor("> Romaneio...........: ", (cAliasGW1)->GW1_NRROM,   cLogOp, .T.)
		GFELogValor("> Tipo de Frete......: ", (cAliasGW1)->GW1_TPFRET,  cLogOp, .T.)
		
		If cLogOp == 3
			GFELogValor("> Origem.............: ", (cAliasGW1)->GW1_ORIGEM,  cLogOp, .T.)
			GFELogValor("> Data Implantação...: ", (cAliasGW1)->GW1_ORIGEM,  cLogOp, .T.)
			GFELogValor("> Endereço Entrega...: ", (cAliasGW1)->GW1_ENTEND,  cLogOp, .T.)
			GFELogValor("> Bairro.............: ", (cAliasGW1)->GW1_ENTBAI,  cLogOp, .T.)
			GFELogValor("> CEP................: ", (cAliasGW1)->GW1_ENTCEP,  cLogOp, .T.)
			GFELogValor("> Data Prev. Saída...: ", (cAliasGW1)->GW1_DTPSAI,  cLogOp, .T.)
			GFELogValor("> Data Prev. Entrada.: ", (cAliasGW1)->GW1_DTPENT,  cLogOp, .T.)
		EndIf
		GFEAddLog("",  cLogOp)
		
		MsUnLock(cAliasGW1)
		
		// -----------------------------------------------------------------------
		// Item
		// -----------------------------------------------------------------------
		GFEAddLog(" - Itens",  cLogOp)
		GFEAddLog(SPACE(5) + "Seq  | Código         | Valor",  cLogOp)
		GFEAddLog(SPACE(5) + "-----|----------------|-------",  cLogOp)
		
		GetItens((cAliasNF)->NF_CODESTA, (cAliasNF)->NF_SERIE, (cAliasNF)->NF_NRNOTA)
		dbSelectArea(cAliasItem)
		dbGoTop()
		While !Eof()
		
			If !Empty((cAliasItem)->IT_QTFATUR)
			 	aQtFatur := StrTokArr((cAliasItem)->IT_QTFATUR, ";")
			EndIf
			
			RecLock(cAliasGW8,.T.)
			(cAliasGW8)->IT_CODESTA := (cAliasGW1)->NF_CODESTA
			(cAliasGW8)->IT_SERIE 	:= (cAliasGW1)->NF_SERIE
			(cAliasGW8)->IT_NRNOTA 	:= (cAliasGW1)->NF_NRNOTA
			(cAliasGW8)->IT_NRSEQ 	:= (cAliasItem)->IT_NRSEQ
			(cAliasGW8)->IT_CODIGO 	:= (cAliasItem)->IT_CODIGO
			
			(cAliasGW8)->GW8_FILIAL := (cAliasGW1)->GW1_FILIAL
			(cAliasGW8)->GW8_EMISDC := (cAliasGW1)->GW1_EMISDC
			(cAliasGW8)->GW8_SERDC 	:= (cAliasGW1)->GW1_SERDC
			(cAliasGW8)->GW8_NRDC 	:= (cAliasGW1)->GW1_NRDC
			(cAliasGW8)->GW8_SEQ 	:= FormatValue((cAliasItem)->IT_NRSEQ)
			(cAliasGW8)->GW8_ITEM 	:= (cAliasItem)->IT_CODIGO
			(cAliasGW8)->GW8_QTDE 	:= FormatValue(aQtFatur[1], "N")
			(cAliasGW8)->GW8_VALOR 	:= (cAliasItem)->IT_VLTOTIT
			(cAliasGW8)->GW8_PESOR 	:= (cAliasItem)->IT_PESOBRU
			(cAliasGW8)->GW8_RATEIO	:= "1"
			(cAliasGW8)->GW8_TRIBP 	:= "1"
			
			cItemLog := (cAliasGW8)->GW8_SEQ + "|"
			cItemLog += (cAliasGW8)->GW8_ITEM + "|"
			
			GFEAddLog(SPACE(5) + cItemLog,  cLogOp)
			
			MsUnLock(cAliasGW8)
			
			dbSelectArea(cAliasItem)
			dbSkip()
		EndDo
		GFEDelTab(cAliasItem)
		
		
		// -----------------------------------------------------------------------
		// Trechos
		// -----------------------------------------------------------------------
		GFEAddLog(CRLF + " - Trechos",  cLogOp)
		GetRedespachantes((cAliasNF)->NF_CODESTA, (cAliasNF)->NF_SERIE, (cAliasNF)->NF_NRNOTA)
		dbSelectArea(cAliasTrechos)
		dbGoTop()
		
		nTreSeq := 0
		
		// Validações do código do transpotador e código da cidade
		If Empty(cTrpNF) .OR. cTrpNF == "0"
			cMsgLocal := "Transportador '" + FormatValue((cAliasNF)->NF_NOMETRP) + "' inexistente. "
			cMsg      += cMsgLocal + CRLF
			GFEAddLog(" - " + cMsgLocal,  cLogOp)
		EndIf
			
		If Empty(cCodCidNf) .OR. cCodCidNf == "0"
			cMsgLocal := "Cidade '" + FormatValue((cAliasNF)->NF_CIDADE) + "' inexistente. "
			cMsg      += cMsgLocal + CRLF
			GFEAddLog(" - " + cMsgLocal,  cLogOp)
		EndIf
				
		
		lMultiRedesp := .F.
		If !(cAliasTrechos)->(EOF())
			lMultiRedesp := .T.
		EndIF
		
		While !Eof()
			aTreRedesp := StrTokArr((cAliasTrechos)->TR_CODRED, ";")
			aTreCidade := StrTokArr((cAliasTrechos)->TR_NUMCID, ";")
			
			//RecLock(cAliasGWU,.T.)
			//MsUnLock(cAliasGWU)
			
			dbSelectArea(cAliasTrechos)
			dbSkip()
		EndDo
		
		// Trecho com multiplos redespachos
		If lMultiRedesp
			cQtdeTrechos := "4"
			GFEAddLog(SPACE(3) + "- Trecho com Multiplos Redespachos",  cLogOp)
			GFEAddLog(SPACE(5) + "Transp. | Cidade ",  cLogOp)
			GFEAddLog(SPACE(5) + "--------|--------",  cLogOp)
			
	  		// Primeiro trecho: Transportador da nota até a primeira cidade do Redespachante
			CriaTrecho(STR(++nTreSeq), cTrpNF, aTreCidade[1])
			
			For nCont := 1 To Len(aTreRedesp) - 1
				CriaTrecho(STR(++nTreSeq), aTreRedesp[nCont], aTreCidade[nCont + 1])
			Next
			
	  		// Último trecho: Transportador do último Redespachante até a cidade da Nota Fiscal
			CriaTrecho(STR(++nTreSeq), aTreRedesp[Len(aTreRedesp)], cCodCidNF)
		Else
			// Trecho com redespacho
			// TRP: Transp Nota, CID: Cid Redesp
			// TRP: Redespacho , CID: Cidade da Nota
			If !Empty((cAliasNF)->NF_NOMETRR)
				cQtdeTrechos := "3"
				If Empty(cTrpRedesp) .OR. cTrpRedesp == "0"
					cMsgLocal := "Redespachante '" + FormatValue((cAliasNF)->NF_NOMETRR) + "' inexistente. "
					cMsg      += cMsgLocal + CRLF
					GFEAddLog(" - " + cMsgLocal,  cLogOp)
				EndIf
				
				If Empty(cCodCidRedesp) .OR. cCodCidRedesp == "0"
					cMsgLocal := "Cidade do redespachante '" + FormatValue((cAliasNF)->NF_NOMETRR) + "' inexistente. "
					cMsg      += cMsgLocal + CRLF
					GFEAddLog(" - " + cMsgLocal,  cLogOp)
				EndIf
				
				GFEAddLog(SPACE(3) + "- Trecho com redespacho",  cLogOp)
				GFEAddLog(SPACE(3) + "- Nome Abrev Redesp: " + (cAliasNF)->NF_NOMETRR,  cLogOp)
				GFEAddLog(SPACE(3) + "- Emitente Redesp..: " + cTrpNF,  cLogOp)
				GFEAddLog(SPACE(3) + "- Cidade Redesp....: " + cCodCidRedesp,  cLogOp)
				GFEAddLog(SPACE(5) + "Transp. | Cidade ",  cLogOp)
				GFEAddLog(SPACE(5) + "--------|--------",  cLogOp)
				CriaTrecho(STR(1), cTrpNF,     cCodCidRedesp)
				CriaTrecho(STR(2), cTrpRedesp, cCodCidNf)
			Else
				cQtdeTrechos := "2"
				// Somente um trecho
				// TRP: Transp Nota, CID: Cid da Nota
				GFEAddLog(SPACE(3) + "- Somente um trecho",  cLogOp)
				GFEAddLog(SPACE(5) + "Transp. | Cidade ",  cLogOp)
				GFEAddLog(SPACE(5) + "--------|--------",  cLogOp)
				CriaTrecho(STR(1), cTrpNF, cCodCidNf)
			EndIf
		EndIf
		
		RecLock((cAliasGW1), .F.)
		(cAliasGW1)->NF_QTDRED	:= cQtdeTrechos
		If (!Empty(cMsg))
			(cAliasGW1)->NF_STATUS	:= "2"
			(cAliasGW1)->NF_MSGRES  := StrTran(cMsg, CRLF, " ")
			(cAliasGW1)->NF_MSG 	:= cMsg
			GFEAddLog(CRLF + "Erros: " + CRLF + (cAliasGW1)->NF_MSG, cLogOp)
		EndIf
		MsUnlock(cAliasGW1)
		
		GFEDelTab(cAliasTrechos)
		
		dbSelectArea(cAliasNF)
		dbSkip()
		
	EndDo
	
	IncProc("Validando Notas")
	dbSelectArea((cAliasGW1))
	dbGoTop()
	While !(cAliasGW1)->(EOF())
		dbSelectArea("GW1")
		dbSetOrder(1)
		If dbSeek((cAliasGW1)->GW1_FILIAL + (cAliasGW1)->GW1_CDTPDC + (cAliasGW1)->GW1_EMISDC + (cAliasGW1)->GW1_SERDC + (cAliasGW1)->GW1_NRDC)
			RecLock((cAliasGW1), .F.)
			(cAliasGW1)->NF_STATUS := "3"
			MsUnlock()
		EndIf
		
		(cAliasGW1)->( dbSkip() )
	EndDo
	
Return    

//-------------------------------------------------------------------
/*/{Protheus.doc} CriaTrecho

@author Israel A. Possoli
@since 08/03/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function CriaTrecho(nSeq, cCdTrp, cNrCidDest)
	GFEAddLog(SPACE(5) + PADR(cCdTrp, 8) + "| " + PADR(cNrCidDest, 7),  cLogOp)
	
	Reclock(cAliasGWU, .T.)
		(cAliasGWU)->TR_CODESTA := (cAliasGW1)->NF_CODESTA
		(cAliasGWU)->TR_SERIE 	:= (cAliasGW1)->NF_SERIE
		(cAliasGWU)->TR_NRNOTA 	:= (cAliasGW1)->NF_NRNOTA
		(cAliasGWU)->TR_CIDADE  := Posicione("GU7",1,xFilial("GU7")+ALLTRIM(cNrCidDest), "GU7_NMCID")
		(cAliasGWU)->TR_DESTRP  := Posicione("GU3",1,xFilial("GU3")+ALLTRIM(cCdTrp), "GU3_NMEMIT")
		
		(cAliasGWU)->GWU_FILIAL := (cAliasGW1)->GW1_FILIAL
		(cAliasGWU)->GWU_EMISDC := (cAliasGW1)->GW1_EMISDC
		(cAliasGWU)->GWU_SERDC 	:= (cAliasGW1)->GW1_SERDC
		(cAliasGWU)->GWU_NRDC 	:= (cAliasGW1)->GW1_NRDC
		(cAliasGWU)->GWU_SEQ	:= FormatValue(nSeq)
		(cAliasGWU)->GWU_CDTRP  := FormatValue(cCdTrp)
		(cAliasGWU)->GWU_NRCIDD := FormatValue(cNrCidDest)
	MsUnlock()
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} FormataCampo
Formata o campo de acordo com o padrão protheus (Alltrim, Upper, etc)


@author Israel A. Possoli
@since 08/03/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function FormatValue(cValor, cTipo)
	Private cAux := cValor
	Default cTipo := "C"
	
	Do Case
		Case cTipo == "C"
			If Type("cAux") == "N"
				cAux := ALLTRIM(UPPER(STR(cValor)))
			Else
				cAux := ALLTRIM(UPPER(cValor))
			EndIf
			
			cAux := Transform(cAux, "@!")
		Case cTipo == "D"
			cAux := STOD(cValor)
		Case cTipo == "N"
			cAux := Val(ALLTRIM(cValor))
	EndCase
	
Return cAux

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEContLog
Adiciona uma mensagem de log na variável privada cLogContD

@param  cMsg  	   Mensagem
@param  cGerarLog  Opção da geração de Log (1=Não gerar, 2=Resumido, 3=Detalhado)
@param  lDetalhado Identifica se a mensagem a ser inserida no log é para o modo Detalhado
  				   Faz a validação junto com o cGerarLog, gerando ou não conforme o modo do log.

@author Israel A Possoli
@since 29/11/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GFEAddLog(cMsg, cGerarLog, lDetalhado)
	Default cGerarLog := 1
	Default lDetalhado = .F.
	
	If cGerarLog == 1 .OR. (cGerarLog == 2 .AND. lDetalhado)
		Return
	EndIf
	
	cTextLog += cMsg + CRLF
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} GFELogValor
Adiciona uma mensagem no log relacionado em valor, 
separa o valor entre "|" para melhor visualização dos espaços extras

@param  cMsg  	   Mensagem
#param  cGerarLog  Adiciona a mensagem no Log Sim/Não (Usado 

@author Israel A Possoli
@since 29/11/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GFELogValor(cMsg, cValor, cGerarLog, lDetalhado)
	GFEAddLog(cMsg + " |" + ALLTRIM(cValor) + "|", cGerarLog, lDetalhado)
Return



/*----------------------------------------------------------------------------
{Protheus.doc} SaveLog
Salva o log em um arquivo texto
Uso: SaveLog

@sample SaveLog()

@author Luciano de Araujo
@since 25/03/2010
@version 1.0
----------------------------------------------------------------------------*/
Static Function GFESaveLog(cFilename, cTitulo, cGerarLog)
	Local nHandle 		:= 0
	Local cArquivoLog
	Local cLock	  		:= ""		
	
	If cGerarLog == 1
		Return
	EndIf	
	
	If Empty(GetMv("MV_DRTLOG"))
		cArquivoLog := cFilename + "_" + Dtos(Date()) + "_" + StrTran(Time(),":","") + ".log"
	Else
		cArquivoLog := GetMv("MV_DRTLOG")+"\" + cFilename + "_" + Dtos(Date()) + "_" + StrTran(Time(),":","") + ".log"
	EndIf
	
	cLock := "GFEI001" + cArquivoLog
	
	cTextLog = cTitulo + CRLF + "Data de Geração: " + Dtoc(Date()) + " - " + Time() + CRLF + CRLF + cTextLog
	
	If LockByName(cLock, .F., .F.)
		If !File(cArquivoLog)  // Arquivo não existe
			// Cria o arquivo de log
			nHandle := FCreate(cArquivoLog,FC_NORMAL)
			FSeek(nHandle, 0)	// Posiciona no inicio do arquivo de log
		Else	// Arquivo existe
			nHandle := FOpen(cArquivoLog,FO_READWRITE)
			FSeek(nHandle, 0, FS_END)	// Posiciona no fim do arquivo de log
		EndIf
		
		FWrite(nHandle,cTextLog,len(cTextLog)) // Grava o conteudo da variavel no arquivo de log
		
		FClose(nHandle) // Fecha o arquivo de log
		
		UnLockByName(cLock, .F., .F.)
		ClearGlbValue('GFEI001*', 10)
	EndIf
	
	cTextLog := "" // "Zera" a variavel
Return

