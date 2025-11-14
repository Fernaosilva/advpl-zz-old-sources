#INCLUDE "ubac006.ch"
#INCLUDE "protheus.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "totvs.ch"

Static oArqTemp := Nil

// -------------------------------------------------------------------------------------
/*/{Protheus.doc} UBAC006
Consulta Geral de Fardos

@param: Nil
@author: Cleber Maldonado
@since: 11/09/2012
@Uso: UBA
/*/
// -------------------------------------------------------------------------------------
Function UBAC006()
Local oColumn   := Nil
Local oDlg      := Nil
Local aRet		:= {}
Local aCoors	:= FWGetDialogSize( oMainWnd )
Local bKeyF12	:= {|| If( Pergunte("UBAC006", .T.), ( cAliasTRB := UBAC006TRB()[1], oBrowse:Refresh()), .T. ) }
Private cAliasTRB := ""               
Private nQtdReg := 0
Private aTotais := {0,0}
Private oBrowse	:= Nil
SetKey( VK_F12, bKeyF12)

If .NOT.(IsV12("12")) //-- Somente para versão 11 --//

    AjustSX1()

EndIf

If !Pergunte("UBAC006",.T.)
	Return
EndIf
	
	
Count to nQtdReg
Processa({||aRet := UBAC006TRB()})
cAliasTRB 	:= aRet[1] // Arquivo temporario
aArqTemp 	:= aRet[2] // Estrutura do arquivo temporario

If Select(cAliasTRB) > 0

	(cAliasTRB)->(DbSetOrder(1))                                
	//- Coordenadas da area total da Dialog
	oSize := FWDefSize():New(.T.)
	oSize:AddObject('DLG',100,100,.T.,.T.)    
	oSize:SetWindowSize(aCoors)
	oSize:lProp 	:= .T.      
	oSize:Process()
	DEFINE MSDIALOG oDlg FROM oSize:aWindSize[1], oSize:aWindSize[2] TO oSize:aWindSize[3], oSize:aWindSize[4] OF oMainWnd PIXEL	
		//	Instancia o layer
		oFWL := FWLayer():New()
	
		// Inicia o Layer
		oFWL:init(oDlg,.F.)
	
		// Cria uma linha unica para o Layer
		oFWL:addLine('SUP',85,.F.)
		oFWL:addLine('INF',15,.F.)
	
		// Cria colunas 
		oFWL:addCollumn('COL', 100, .T., 'INF')
	
		// Cria Janela
		oFWL:addWindow('COL','Wnd1',' ',100,.F.,.T.,,'INF')  
    
		oPnlCol  := oFWL:getLinePanel('SUP')
		oPnlWnd1 := oFWL:getWinPanel('COL','Wnd1','INF')
		
		//-------------------------------------------------------------------
		// Define o Browse
		//-------------------------------------------------------------------
		DEFINE FWFORMBROWSE oBrowse DATA TABLE ALIAS cAliasTRB DESCRIPTION STR0001 OF oPnlCol  //"Consulta Geral de Fardos"
		
			cCostelado     := "AGRTxtBox(&(aArqTemp[6,1]), 'DXI_COSTEL')" //costelado
			
			oBrowse:SetTemporary(.T.)
			oBrowse:SetFieldFilter(CriaArray())
			oBrowse:SetdbFFilter(.T.)
			oBrowse:SetUseFilter(.T.)
			oBrowse:DisableDetails()
			oBrowse:BVLDEXECFILTER := {|| UBAC006RT()}
			// Adiciona colunas do browse
			oBrowse:AddButton("Sair",{||oDlg:End()},,,,,,'10')
			ADD COLUMN oColumn DATA { || &(aArqTemp[1,1]) } TITLE STR0002						  SIZE aArqTemp[1,3]   	;
			PICTURE PesqPict("DXI","DXI_CODIGO")	TYPE TamSX3("DXI_CODIGO")[3]		OF oBrowse //"Numero do Fardo"
			ADD COLUMN oColumn DATA { || &(aArqTemp[2,1]) } TITLE STR0003						  SIZE aArqTemp[2,3]   	;
			PICTURE PesqPict("DXI","DXI_PSLIQU") 	TYPE TamSX3("DXI_PSLIQU")[3]		OF oBrowse //"Peso"
			ADD COLUMN oColumn DATA { || &(aArqTemp[3,1]) } TITLE STR0004						  SIZE aArqTemp[3,3]   	;
			PICTURE PesqPict("DXI","DXI_PRDTOR") 	TYPE TamSX3("DXI_PRDTOR")[3]		OF oBrowse //"Produtor"
			ADD COLUMN oColumn DATA { || &(aArqTemp[4,1]) } TITLE STR0017 						  SIZE aArqTemp[4,3]	  	;
			PICTURE PesqPict("NN2","NN2_CODIGO") 	TYPE TamSX3("NN2_CODIGO")[3]		OF oBrowse //"Fazenda"
			ADD COLUMN oColumn DATA { || &(aArqTemp[5,1]) } TITLE STR0005						  SIZE aArqTemp[5,3]   	;
			PICTURE PesqPict("DXI","DXI_PRENSA") 	TYPE TamSX3("DXI_PRENSA")[3]		OF oBrowse //"Maquina"
			ADD COLUMN oColumn DATA { || &(cCostelado)    } TITLE AGRTITULO("DXI_COSTEL")	  SIZE aArqTemp[6,3]   	;
			PICTURE PesqPict("DXI","DXI_COSTEL") 	TYPE TamSX3("DXI_COSTEL")[3]		OF oBrowse //"Maquina"
			ADD COLUMN oColumn DATA { || &(aArqTemp[7,1]) } TITLE AGRTITULO("DXI_DATA")        SIZE aArqTemp[7,3] 	;
			PICTURE PesqPict("DXI","DXI_DATA")	 	TYPE TamSX3("DXI_DATA")[3]			OF oBrowse //"Data "
			ADD COLUMN oColumn DATA { || &(aArqTemp[19,1])} TITLE AGRTITULO("DXI_HORA")  	  SIZE aArqTemp[19,3]  	;
			PICTURE PesqPict("DXI","DXI_HORA")	 	TYPE TamSX3("DXI_HORA")[3]			OF oBrowse //"HORA
			ADD COLUMN oColumn DATA { || &(aArqTemp[18,1])} TITLE AGRTITULO("DXL_DTBEN")  	  SIZE aArqTemp[18,3]  	;
			PICTURE PesqPict("DXL","DXL_DTBEN") 	TYPE TamSX3("DXL_DTBEN")[3]			OF oBrowse //"Data Benef."			
			ADD COLUMN oColumn DATA { || &(aArqTemp[8,1]) } TITLE STR0007						  SIZE aArqTemp[8,3]   	;
			PICTURE PesqPict("DXL","DXL_TALHAO") 	TYPE TamSX3("DXL_TALHAO")[3]		OF oBrowse //"Talhão"
			ADD COLUMN oColumn DATA { || &(aArqTemp[9,1]) } TITLE STR0008						  SIZE aArqTemp[9,3]   	;
			PICTURE PesqPict("DXL","DXL_CODIGO") 	TYPE TamSX3("DXL_CODIGO")[3]		OF oBrowse //"Fardão"
			ADD COLUMN oColumn DATA { || &(aArqTemp[10,1])} TITLE STR0009						  SIZE aArqTemp[10,3]  	;
			PICTURE PesqPict("DXD","DXD_CODIGO") 	TYPE TamSX3("DXD_CODIGO")[3]		OF oBrowse //"Bloco"
			ADD COLUMN oColumn DATA { || &(aArqTemp[11,1])} TITLE STR0010						  SIZE aArqTemp[11,3]  	;
			PICTURE PesqPict("SF2","F2_DOC")	  	TYPE TamSX3("F2_DOC")[3]				OF oBrowse //"Nota Fiscal"
			ADD COLUMN oColumn DATA { || &(aArqTemp[12,1])} TITLE STR0011						  SIZE aArqTemp[12,3]  	;
			PICTURE PesqPict("DXI","DXI_DATA")	 	TYPE TamSX3("DXI_DATA")[3]			OF oBrowse //"Data de Saída"
			ADD COLUMN oColumn DATA { || &(aArqTemp[13,1])} TITLE STR0012						  SIZE aArqTemp[13,3]  	;
			PICTURE PesqPict("ADA","ADA_NUMCTR") 	TYPE TamSX3("ADA_NUMCTR")[3]		OF oBrowse //"Contrato"
			ADD COLUMN oColumn DATA { || &(aArqTemp[14,1])} TITLE AGRTITULO("DXI_CLAVIS") 	  SIZE aArqTemp[14,3]  	;
			PICTURE PesqPict("DXI","DXI_CLAVIS") 	TYPE TamSX3("DXI_CLAVIS")[3]		OF oBrowse //"Classificação Visual"
			ADD COLUMN oColumn DATA { || &(aArqTemp[15,1])} TITLE AGRTITULO("DXI_CLACOM") 	  SIZE aArqTemp[14,3]  	;
			PICTURE PesqPict("DXI","DXI_CLACOM") 	TYPE TamSX3("DXI_CLACOM")[3]		OF oBrowse //"Classificação Comercial"
			ADD COLUMN oColumn DATA { || &(aArqTemp[16,1])} TITLE STR0016 						  SIZE aArqTemp[15,3]  	;
			PICTURE PesqPict("SA1","A1_COD") 	 	TYPE TamSX3("A1_COD")[3]				OF oBrowse //"Cliente Destino"
			ADD COLUMN oColumn DATA { || &(aArqTemp[17,1])} TITLE AGRTITULO("DXI_CODTUR")      SIZE aArqTemp[16,3]  	;
			PICTURE PesqPict("DXI","DXI_CODTUR") 	TYPE TamSX3("DXI_CODTUR")[3]		OF oBrowse //"Turno"
			ADD COLUMN oColumn DATA { || &(aArqTemp[20,1])} TITLE STR0064					   SIZE aArqTemp[19,3]  	;
			PICTURE PesqPict("DXI","DXI_ETIQ")	  	TYPE TamSX3("DXI_ETIQ")[3]			OF oBrowse //"Etiqueta"
			ADD COLUMN oColumn DATA { || &(aArqTemp[21,1])} TITLE STR0069					   SIZE aArqTemp[20,3]  	;
			PICTURE PesqPict("DXJ","DXJ_CODIGO")	TYPE TamSX3("DXJ_CODIGO")[3]		OF oBrowse //"Rom Clas"
			ADD COLUMN oColumn DATA { || &(aArqTemp[22,1])} TITLE STR0070	        		   SIZE aArqTemp[21,3]  	;
			PICTURE PesqPict("DXJ","DXJ_CODIGO")	TYPE TamSX3("DXJ_CODIGO")[3]		OF oBrowse //"Tipo Rom Clas"
			ADD COLUMN oColumn DATA { || &(aArqTemp[23,1])} TITLE STR0071					   SIZE aArqTemp[22,3]  	;
			PICTURE PesqPict("DXP","DXP_CODIGO")	TYPE TamSX3("DXP_CODIGO")[3]		OF oBrowse //"Reserva"
			ADD COLUMN oColumn DATA { || &(aArqTemp[24,1])} TITLE STR0072					   SIZE aArqTemp[23,3]  	;
			PICTURE PesqPict("DXT","DXT_NUMIE")	TYPE TamSX3("DXT_NUMIE")[3]		OF oBrowse //"Instr. Embarque"
						
		
			@ 0,233 SAY STR0020 SIZE 60, 7 PIXEL OF oPnlWnd1  //"Total Fardos"
			@ 0,275 MSGET oTotLona VAR aTotais[1] SIZE (10*4), 10 WHEN .F. PICTURE "@E 9999999999" PIXEL OF oPnlWnd1 
   
			@ 0,370 SAY STR0021 SIZE 60, 7 PIXEL OF oPnlWnd1 //"Peso Fardos"
			@ 0,425 MSGET oTotLiqu VAR aTotais[2] SIZE (TamSX3("DXM_PSLIQU")[1]*4), 10 WHEN .F. PICTURE PesqPict("DXM","DXM_PSLIQU") PIXEL OF oPnlWnd1
			 
		//-------------------------------------------------------------------
		// Ativação do Browse
		//-------------------------------------------------------------------
		ACTIVATE FWFORMBROWSE oBrowse
		
	ACTIVATE MSDIALOG oDlg CENTER
	
	(cAliasTRB)->(DbCloseArea())
EndIf	

SetKey( VK_F12, Nil)
    //Elimina a tabela temporária, se houver
    AGRDLTPTB(oArqTemp)


Return

Static Function CriaArray()
	Local aCampos := {}
	Local aCmpsTam := {}
	
	aCmpsTam := TamSX3("DXI_CODIGO");AAdd(aCampos,{"FARDO"     ,STR0063    ,aCmpsTam[3],aCmpsTam[1],aCmpsTam[2],""})
	aCmpsTam := TamSX3("DXI_PSLIQU");AAdd(aCampos,{"PESO"      ,STR0062     ,aCmpsTam[3],aCmpsTam[1],aCmpsTam[2],""})
	aCmpsTam := TamSX3("DXI_PRDTOR");AAdd(aCampos,{"PRODUTOR"  ,STR0061 ,aCmpsTam[3],aCmpsTam[1],aCmpsTam[2],""})
	aCmpsTam := TamSX3("NN2_CODIGO");AAdd(aCampos,{"FAZ"       ,STR0060     ,aCmpsTam[3],aCmpsTam[1],aCmpsTam[2],""})
	aCmpsTam := TamSX3("DXI_PRENSA");AAdd(aCampos,{"MAQUINA"   ,STR0059  ,aCmpsTam[3],aCmpsTam[1],aCmpsTam[2],""})
	aCmpsTam := TamSX3("DXI_COSTEL");AAdd(aCampos,{"COSTELADO" ,STR0058  ,aCmpsTam[3],aCmpsTam[1],aCmpsTam[2],""})
	aCmpsTam := {8  ,0  ,"D"       };AAdd(aCampos,{"DAT_BENEF" ,AGRTITULO("DXI_DATA"),aCmpsTam[3],aCmpsTam[1],aCmpsTam[2],""})
	aCmpsTam := TamSX3("NN3_TALHAO");AAdd(aCampos,{"TALHAO"    ,STR0057   ,aCmpsTam[3],aCmpsTam[1],aCmpsTam[2],""})
	aCmpsTam := TamSX3("DXL_CODIGO");AAdd(aCampos,{"FARDAO"    ,STR0056   ,aCmpsTam[3],aCmpsTam[1],aCmpsTam[2],""})
	aCmpsTam := TamSX3("DXD_CODIGO");AAdd(aCampos,{"BLOCO"     ,STR0055    ,aCmpsTam[3],aCmpsTam[1],aCmpsTam[2],""})
	aCmpsTam := TamSX3("F2_DOC"    );AAdd(aCampos,{"NF"        ,STR0054       ,aCmpsTam[3],aCmpsTam[1],aCmpsTam[2],""})
	aCmpsTam := {8  ,0  ,"D"       };AAdd(aCampos,{"DT_SAIDA"  ,AGRTITULO("DXS_DATA") ,aCmpsTam[3],aCmpsTam[1],aCmpsTam[2],""})
	aCmpsTam := TamSX3("ADA_NUMCTR");AAdd(aCampos,{"CONTRATO"  ,STR0053 ,aCmpsTam[3],aCmpsTam[1],aCmpsTam[2],""})
	aCmpsTam := TamSX3("DXI_CLAVIS");AAdd(aCampos,{"DXI_CLAVIS",AGRTITULO("DXI_CLAVIS"),aCmpsTam[3],aCmpsTam[1],aCmpsTam[2],""})
	aCmpsTam := TamSX3("DXI_CLACOM");AAdd(aCampos,{"DXI_CLACOM",AGRTITULO("DXI_CLACOM"),aCmpsTam[3],aCmpsTam[1],aCmpsTam[2],""})
	aCmpsTam := TamSX3("A1_COD"    );AAdd(aCampos,{"CLIENTE"   ,STR0052  ,aCmpsTam[3],aCmpsTam[1],aCmpsTam[2],""})
	aCmpsTam := TamSX3("DXI_CODTUR");AAdd(aCampos,{"TURNO"     ,STR0051  ,aCmpsTam[3],aCmpsTam[1],aCmpsTam[2],""})
	aCmpsTam := TamSX3("DXL_DTBEN" );AAdd(aCampos,{"DXL_DTBEN" ,AGRTITULO("DXL_DTBEN"),aCmpsTam[3],aCmpsTam[1],aCmpsTam[2],""})	
	aCmpsTam := TamSX3("DXI_HORA" ) ;AAdd(aCampos,{"DXI_HORA"  ,AGRTITULO("DXI_HORA"),aCmpsTam[3],aCmpsTam[1],aCmpsTam[2],""})
	aCmpsTam := TamSX3("DXI_ETIQ" ) ;AAdd(aCampos,{"DXI_ETIQ"  ,STR0050,aCmpsTam[3],aCmpsTam[1],aCmpsTam[2],""})
	aCmpsTam := TamSX3("DXJ_CODIGO");AAdd(aCampos,{"ROMCLAV"   ,STR0065,aCmpsTam[3],aCmpsTam[1],aCmpsTam[2],""})
	aCmpsTam := TamSX3("DXJ_CODIGO");AAdd(aCampos,{"ROMCLAH"   ,STR0066,aCmpsTam[3],aCmpsTam[1],aCmpsTam[2],""})
	aCmpsTam := TamSX3("DXP_CODIGO");AAdd(aCampos,{"DXP_CODIGO",STR0067,aCmpsTam[3],aCmpsTam[1],aCmpsTam[2],""})
	aCmpsTam := TamSX3("DXT_NUMIE") ;AAdd(aCampos,{"DXT_NUMIE" ,STR0068,aCmpsTam[3],aCmpsTam[1],aCmpsTam[2],""})
	
	
Return aCampos

// -------------------------------------------------------------------------------------
/*/{Protheus.doc} UBAC006TRB
Cria arquivo de trabalho com dados para exibição da consulta

@param: Nil
@author: Cleber Maldonado
@since: 23/07/2013
@Uso: UBA
/*/
// -------------------------------------------------------------------------------------

Function UBAC006TRB()
Local aArqTemp 	:= {} 
Local aIndex    := {}
Local cAlias	:= ""
Local cArqTemp	:= ""
Local cIndTemp1 := ""
Local cIndTemp2 := ""
Local cWhere	:= ""
Local cJoinDXL	:= "" 
Local cJoinDXP  := ""
Local cJoinDXS  := ""
Local aCmpsTab  := {}
Local nReg      := 0  
                         
If (!Empty(cAliasTRB)) .AND. (Select(cAliasTRB) > 0)
   (cAliasTRB)->(dbCloseArea())
EndIf	

// Cria arquivo de trabalho
aCmpsTab := TamSX3("DXI_CODIGO");AADD(aArqTemp,{"FARDO"		  ,aCmpsTab[3],aCmpsTab[1],aCmpsTab[2]})
aCmpsTab := TamSX3("DXI_PSLIQU");AADD(aArqTemp,{"PESO"		  ,aCmpsTab[3],aCmpsTab[1],aCmpsTab[2]})
aCmpsTab := TamSX3("DXI_PRDTOR");AADD(aArqTemp,{"PRODUTOR"  ,aCmpsTab[3],aCmpsTab[1],aCmpsTab[2]})
aCmpsTab := TamSX3("NN2_CODIGO");AADD(aArqTemp,{"FAZ"		  ,aCmpsTab[3],aCmpsTab[1],aCmpsTab[2]})
aCmpsTab := TamSX3("DXI_PRENSA");AADD(aArqTemp,{"MAQUINA"	  ,aCmpsTab[3],aCmpsTab[1],aCmpsTab[2]})
aCmpsTab := TamSX3("DXI_COSTEL");AADD(aArqTemp,{"COSTELADO" ,aCmpsTab[3],aCmpsTab[1],aCmpsTab[2]})
aCmpsTab := {8     ,0     , "D"};AADD(aArqTemp,{"DAT_BENEF" ,aCmpsTab[3],aCmpsTab[1],aCmpsTab[2]})
aCmpsTab := TamSX3("NN3_TALHAO");AADD(aArqTemp,{"TALHAO"	  ,aCmpsTab[3],aCmpsTab[1],aCmpsTab[2]})
aCmpsTab := TamSX3("DXL_CODIGO");AADD(aArqTemp,{"FARDAO"	  ,aCmpsTab[3],aCmpsTab[1],aCmpsTab[2]})
aCmpsTab := TamSX3("DXD_CODIGO");AADD(aArqTemp,{"BLOCO"		  ,aCmpsTab[3],aCmpsTab[1],aCmpsTab[2]})
aCmpsTab := TamSX3("F2_DOC"    );AADD(aArqTemp,{"NF"			  ,aCmpsTab[3],aCmpsTab[1],aCmpsTab[2]})
aCmpsTab := {8     ,0     , "D"};AADD(aArqTemp,{"DT_SAIDA"  ,aCmpsTab[3],aCmpsTab[1],aCmpsTab[2]})
aCmpsTab := TamSX3("ADA_NUMCTR");AADD(aArqTemp,{"CONTRATO"	,aCmpsTab[3],aCmpsTab[1],aCmpsTab[2]})
aCmpsTab := TamSX3("DXI_CLAVIS");AADD(aArqTemp,{"DXI_CLAVIS"	,aCmpsTab[3],aCmpsTab[1],aCmpsTab[2]})
aCmpsTab := TamSX3("DXI_CLACOM");AADD(aArqTemp,{"DXI_CLACOM"	,aCmpsTab[3],aCmpsTab[1],aCmpsTab[2]})
aCmpsTab := TamSX3("A1_COD"    );AADD(aArqTemp,{"CLIENTE"		,aCmpsTab[3],aCmpsTab[1],aCmpsTab[2]})
aCmpsTab := TamSX3("DXI_CODTUR");AADD(aArqTemp,{"TURNO"			,aCmpsTab[3],aCmpsTab[1],aCmpsTab[2]})
aCmpsTab := TamSX3("DXL_DTBEN") ;AADD(aArqTemp,{"DXL_DTBEN" ,aCmpsTab[3],aCmpsTab[1],aCmpsTab[2]})
aCmpsTab := TamSX3("DXI_HORA")  ;AADD(aArqTemp,{"DXI_HORA" ,aCmpsTab[3],aCmpsTab[1],aCmpsTab[2]})
aCmpsTab := TamSX3("DXI_ETIQ")  ;AADD(aArqTemp,{"DXI_ETIQ" ,aCmpsTab[3],aCmpsTab[1],aCmpsTab[2]})
aCmpsTab := TamSX3("DXJ_CODIGO");AADD(aArqTemp,{"ROMCLAV",aCmpsTab[3],aCmpsTab[1],aCmpsTab[2]})
aCmpsTab := TamSX3("DXJ_CODIGO");AADD(aArqTemp,{"ROMCLAH",aCmpsTab[3],aCmpsTab[1],aCmpsTab[2]})
aCmpsTab := TamSX3("DXP_CODIGO");AADD(aArqTemp,{"DXP_CODIGO",aCmpsTab[3],aCmpsTab[1],aCmpsTab[2]})
aCmpsTab := TamSX3("DXT_NUMIE") ;AADD(aArqTemp,{"DXT_NUMIE",aCmpsTab[3],aCmpsTab[1],aCmpsTab[2]})

cArqTemp := GetNextAlias()
aAdd(aIndex, {"", "FARDO,PRODUTOR"})
aAdd(aIndex, {"", "PRODUTOR,FARDO"})
aAdd(aIndex, {"", "CLIENTE,FARDO"})
oArqTemp := AGRCRTPTB(cArqTemp, {aArqTemp, aIndex })
cAliasTRB := cArqTemp	
		
cAlias := GetNextAlias()
cQry := " SELECT DXI_CODIGO,DXI_PSLIQU,DXI_PRDTOR,DXI_PRENSA,DXI_DATA,DXI_FARDAO,DXI_BLOCO,DXI_CLAVIS, " 
cQry += "DXI_CLACOM,DXS_NUMNFS,DXS_DATA,DXS_CODCTP,DXS_CLIENT,"
cQry += "DXL_FAZ,DXL_TALHAO,DXI_CODTUR,DXI_COSTEL,DXL_DTBEN,DXI_HORA,DXI_ETIQ,DXP_CODIGO,DXT_NUMIE," 
cQry += " NVL((select DXJ.DXJ_CODIGO " 
cQry += " from "  +RetSqlName("DXK") +" DXK "   
cQry += " LEFT JOIN " + RetSqlName("DXJ") + " DXJ ON DXJ.D_E_L_E_T_ =  ' ' "
cQry += "  AND DXJ.DXJ_FILIAL  = DXK.DXK_FILIAL "
cQry += "  AND DXJ.DXJ_CODIGO  = DXK.DXK_CODROM "
cQry += "  AND DXJ.DXJ_SAFRA   = DXK.DXK_SAFRA  "
cQry += " where DXJ.DXJ_TIPO  = '1'   AND DXK.D_E_L_E_T_ =  ' ' " 
cQry += "   AND DXK.DXK_FILIAL    = DXI.DXI_FILIAL "
cQry += "   AND DXK.DXK_SAFRA     = DXI.DXI_SAFRA  "
cQry += "  AND DXK.DXK_ETIQ      = DXI.DXI_ETIQ "
cQry += " ),'') AS ROMCLAV, "
cQry += " NVL((select DXJ.DXJ_CODIGO " 
cQry += " from "  +RetSqlName("DXK") +" DXK "   
cQry += " LEFT JOIN " + RetSqlName("DXJ") + " DXJ ON DXJ.D_E_L_E_T_ =  ' ' "
cQry += "  AND DXJ.DXJ_FILIAL  = DXK.DXK_FILIAL "
cQry += "  AND DXJ.DXJ_CODIGO  = DXK.DXK_CODROM "
cQry += "  AND DXJ.DXJ_SAFRA   = DXK.DXK_SAFRA  "
cQry += " where DXJ.DXJ_TIPO  = '2'   AND DXK.D_E_L_E_T_ =  ' ' "
cQry += "   AND DXK.DXK_FILIAL    = DXI.DXI_FILIAL "
cQry += "   AND DXK.DXK_SAFRA     = DXI.DXI_SAFRA  "
cQry += "   AND DXK.DXK_ETIQ      = DXI.DXI_ETIQ   "
cQry += " ),' ') AS ROMCLAH "
cQry += " FROM " +RetSqlName("DXI")+ " DXI "
cQry += " INNER JOIN " +RetSqlName("DXL")+ " DXL ON DXL.D_E_L_E_T_  = ' '"
cQry += " AND DXL.DXL_SAFRA = DXI.DXI_SAFRA AND DXL.DXL_CODIGO = DXI.DXI_FARDAO AND DXL.DXL_PRDTOR = DXI.DXI_PRDTOR AND DXI.DXI_LJPRO = DXL.DXL_LJPRO"
cQry += " AND DXI.DXI_FAZ = DXL.DXL_FAZ"


If !Empty(ALLTRIM(MV_PAR15)) // Nota Fiscal de Saída
   cJoinDXS  := "S"
   cQry += " LEFT JOIN "+RetSqlName("DXS")+" DXS ON DXS.D_E_L_E_T_ = ' ' AND " 
   cQry += " DXS.DXS_FILIAL = '"+xFilial("DXS")+"' AND DXS.DXS_CODIGO = DXI.DXI_ROMSAI"
   cQry += " AND DXS.DXS_NUMNFS = '"+mv_par15+"'"
   cQry += " LEFT JOIN " + RetSqlName("DXT") + " DXT ON DXT.D_E_L_E_T_ = ' ' AND "
   cQry += " DXT.DXT_FILIAL = '"+xFilial("DXT")+"' AND DXT.DXT_CODIGO = DXI.DXI_ROMSAI"  	
   cQry += " AND DXT.DXT_BLOCO = DXI.DXI_BLOCO "
   
EndIf

If !Empty(ALLTRIM(MV_PAR20)) .AND. !Empty(ALLTRIM(MV_PAR21)) //Cliente
	cJoinDXP  := "S"
  	cQry += " LEFT JOIN "+RetSqlName("DXP")+" DXP ON DXP.D_E_L_E_T_ = ' ' AND " 
  	cQry += " DXP.DXP_FILIAL = '"+xFilial("DXP")+"' AND DXP.DXP_CODIGO = DXI.DXI_CODRES"
  	cQry += " AND DXP.DXP_CLIENT = '"+MV_PAR19+"' AND DXP.DXP_LJCLI = '"+MV_PAR20+"'"	
EndIf	

If Empty(cJoinDXP)
	cQry += " LEFT JOIN "+RetSqlName("DXP")+" DXP ON DXP.D_E_L_E_T_ = ' ' AND " 
	cQry += " DXP.DXP_FILIAL = '"+xFilial("DXP")+"' AND"
	cQry += " DXP.DXP_CODIGO = DXI.DXI_CODRES"
EndIf

If Empty(cJoinDXS)
	cQry += " LEFT JOIN "+RetSqlName("DXS")+" DXS ON DXS.D_E_L_E_T_ = ' ' AND " 
	cQry += " DXS.DXS_FILIAL = '"+xFilial("DXS")+"' AND"
	cQry += " DXS.DXS_CODIGO = DXI.DXI_ROMSAI"
	cQry += " LEFT JOIN " + RetSqlName("DXT") + " DXT ON DXT.D_E_L_E_T_ = ' ' AND "
    cQry += " DXT.DXT_FILIAL = '"+xFilial("DXT")+"' AND DXT.DXT_CODIGO = DXI.DXI_ROMSAI"
	cQry += " AND DXT.DXT_BLOCO = DXI.DXI_BLOCO "
	
EndIf


//Filtra por filial
cQry += " WHERE DXI_FILIAL = '"+xFilial("DXI")+"'" 
cQry += " AND DXL_FILIAL = '"+xFilial("DXL")+"'"

If !Empty(MV_PAR28)  
	cQry += " AND DXI_CODUNB = '" + MV_PAR28 + "'"
Endif	

cQry += " AND DXI.D_E_L_E_T_ = ' '"
cQry += " AND DXI.DXI_SAFRA = '" +MV_PAR01+"'"

If !Empty(ALLTRIM(MV_PAR02)) .and. !Empty(ALLTRIM(MV_PAR03)) //Produtor
	cQry += " AND DXI.DXI_PRDTOR = '" + MV_PAR02 + "'" + " AND DXI.DXI_LJPRO = '" + MV_PAR03 + "'"
EndIf
		
If !Empty(ALLTRIM(MV_PAR04)) //Fazenda
	cQry += " AND DXI.DXI_FAZ = '" + MV_PAR04 + "'"
EndIf

if !Empty(ALLTRIM(DtoS(MV_PAR06))) .and. !Empty(ALLTRIM(DtoS(MV_PAR07))) // Data de - Data Até
	cQry += " AND DXL.DXL_DTBEN BETWEEN '"+DTOS(MV_PAR06)+"' AND '"+DTOS(MV_PAR07)+"'" 	
endif

If !Empty(ALLTRIM(MV_PAR08)) //Turno 
   cQry += " AND DXL.DXL_CODTUR = '"+MV_PAR08+"'"
EndIf

If !Empty(ALLTRIM(MV_PAR09)) //Fardao 
   cQry += " AND DXI.DXI_FARDAO = '"+MV_PAR09+"'"
EndIf

If !Empty(ALLTRIM(MV_PAR10))// Bloco
	cQry += " AND DXI_BLOCO = '"+MV_PAR10+"'" 
EndIf	
   
If !Empty(ALLTRIM(MV_PAR11))// Talhao
	cQry += " AND DXL_TALHAO = '"+MV_PAR11+"'" 
EndIf	

If !Empty(ALLTRIM(MV_PAR12)) //Prensa
	cQry += " AND DXI_PRENSA = '"+MV_PAR12+"'"
EndIf

If !Empty(ALLTRIM(MV_PAR13)) .AND. !Empty(ALLTRIM(MV_PAR14)) // Laboratorio
	cQry += " and DXI_SAFRA || DXI_ETIQ IN (SELECT DX7_SAFRA || DX7_ETIQ FROM "+RetSqlName("DX7")+" DX7"
	cQry += " WHERE DX7.DX7_FILIAL = '"+xFilial("DX7")+"' AND DX7_ATIVO = '1'"
	cQry += " AND DX7.DX7_LAB = '"+MV_PAR13+"' AND DX7.DX7_UNI = '"+MV_PAR14+"'"
	cQry += " AND DX7.D_E_L_E_T_ = ' '  )"
EndIf
	         
If !Empty(ALLTRIM(MV_PAR16)) //Classificação visual 
	cQry += " AND DXI_CLAVIS = '"+MV_PAR16+"'"
EndIf

If !Empty(ALLTRIM(MV_PAR17)) //Classificação Comercial 
	cQry += " AND DXI_CLACOM = '"+MV_PAR17+"'"
EndIf	

if !Empty(ALLTRIM(MV_PAR18)) .and. !Empty(ALLTRIM(MV_PAR19))
	cQry += " AND DXI_CODIGO BETWEEN '"+MV_PAR18+"' AND '"+MV_PAR19+"'" // Fardo de - Fardo Até
endif	

If 		MV_PAR22 = 1 			//Costelado
  cQry += " AND DXI_COSTEL = '2'"
ElseIf	MV_PAR22 = 2 			//Costelado 
  cQry += " AND DXI_COSTEL = '1'"	
EndIf		

If 		MV_PAR23 = 1 			//Class. Visual
  cQry += " AND DXI_CLAVIS <> ''"
ElseIf	MV_PAR23 = 2 			//Class. Visual
  cQry += " AND DXI_CLAVIS = ''"	
EndIf		

If 		MV_PAR24 = 1 // Class. HVI
	cQry += " and DXI_SAFRA || DXI_ETIQ IN (SELECT DX7_SAFRA || DX7_ETIQ FROM "+RetSqlName("DX7")+" DX7"
	cQry += " WHERE DX7.DX7_FILIAL = '"+xFilial("DX7")+"' AND DX7_ATIVO = '1'"
	cQry += " AND DX7.D_E_L_E_T_ = ' '  )"
ElseIf	MV_PAR24 = 2 // Class. HVI
	cQry += " and DXI_SAFRA || DXI_ETIQ NOT IN (SELECT DX7_SAFRA || DX7_ETIQ FROM "+RetSqlName("DX7")+" DX7"
	cQry += " WHERE DX7.DX7_FILIAL = '"+xFilial("DX7")+"' AND DX7_ATIVO = '1'"
	cQry += " AND DX7.D_E_L_E_T_ = ' '  )"
EndIf

If 		MV_PAR25 = 1 			//Blocados
  cQry += " AND DXI_BLOCO <> ''"
ElseIf	MV_PAR25 = 2 			//Blocados
  cQry += " AND DXI_BLOCO = ''"	
EndIf		

If 		MV_PAR26 = 1 			//Reservados
  cQry += " AND DXI_CODRES <> ''"
ElseIf	MV_PAR26 = 2 			//Reservados
  cQry += " AND DXI_CODRES = ''"	
EndIf		

If 		MV_PAR27 = 1 			//Embarcados
  cQry += " AND DXI_ROMSAI <> ''"
ElseIf	MV_PAR27 = 2 			//Embarcados
  cQry += " AND DXI_ROMSAI = ''"	
EndIf		


If !Empty(ALLTRIM(MV_PAR05)) //Contrato
	cQry += " AND DXP_CODCTP = '"+MV_PAR05+"'"
EndIf
cQry += '  Order by DXI_CODIGO '
cQry := ChangeQuery(cQry)
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQry),cAlias,.F.,.T.) 
Count to nQtdReg

aTotais[1] := 0
aTotais[2] := 0  
DbSelectArea(cAlias)
Dbgotop()  
While (cAlias)->(!Eof())
	nReg ++ 
	IncProc(STR0019+" "+Alltrim(Str(nReg,7))+" / "+Alltrim(Str(nQtdReg,7)))	
	// Atualiza arquivo temporário com o resultado da Query
	Reclock(cAliasTRB, .T.)
	Replace FARDO     	With      (cAlias)->DXI_CODIGO
	Replace PESO      	With      (cAlias)->DXI_PSLIQU
	Replace PRODUTOR  	With      (cAlias)->DXI_PRDTOR
	Replace MAQUINA   	With      (cAlias)->DXI_PRENSA
	Replace COSTELADO	With      (cAlias)->DXI_COSTEL
	Replace DAT_BENEF 	With STOD((cAlias)->DXI_DATA)
	Replace FARDAO    	With      (cAlias)->DXI_FARDAO
	Replace BLOCO     	With      (cAlias)->DXI_BLOCO
	Replace DXI_CLAVIS 	With      (cAlias)->DXI_CLAVIS
	Replace DXI_CLACOM 	With      (cAlias)->DXI_CLACOM
	Replace FAZ       	With      (cAlias)->DXL_FAZ
	Replace TALHAO    	With      (cAlias)->DXL_TALHAO
	Replace NF        	With      (cAlias)->DXS_NUMNFS
	Replace DT_SAIDA  	With STOD((cAlias)->DXS_DATA)
	Replace CONTRATO  	With      (cAlias)->DXS_CODCTP
	Replace CLIENTE  	With      (cAlias)->DXS_CLIENT
	Replace TURNO   	With 	  (cAlias)->DXI_CODTUR
	Replace DXL_DTBEN 	With STOD((cAlias)->DXL_DTBEN)
	Replace DXI_HORA 	With      (cAlias)->DXI_HORA    
	Replace DXI_ETIQ   	With      (cAlias)->DXI_ETIQ
	Replace ROMCLAV    	With      (cAlias)->ROMCLAV
	Replace ROMCLAH    	With      (cAlias)->ROMCLAH
	Replace DXP_CODIGO 	With      (cAlias)->DXP_CODIGO
	Replace DXT_NUMIE  	With      (cAlias)->DXT_NUMIE
	
	aTotais[1] += 1
	aTotais[2] += (cAlias)->DXI_PSLIQU
	Msunlock(cAliasTRB)
	(cAlias)->( dbSkip() )
Enddo

(cAlias)->(dbCloseArea())
(cAliasTRB)->(dbGoTop())
Return({cAliasTRB, aArqTemp})


// -------------------------------------------------------------------------------------
/*/{Protheus.doc} AjustSx1
Insere novas perguntas ao SX1

@param: Nil
@author: Cleber Maldonado
@since: 23/07/2013
@Uso: UBAC006
/*/
// -------------------------------------------------------------------------------------
Static Function AjustSX1( )  

Local aPerg := {	;
		{STR0022	,TamSX3("DXI_SAFRA")[3]   	,TamSX3("DXI_SAFRA")[1]		,TamSX3("DXI_SAFRA")[2]    	,,'NN1'   ,'G',,'.UBAC00601.',,,,,,,'@!'},;
		{STR0023 	,TamSX3("DX8_CODIGO")[3] 	,TamSX3("DX8_CODIGO")[1]    ,TamSX3("DX8_CODIGO")[2] 	,,'DX8'   ,'G',,'.UBAC00602.',,,,,,,'@!'},;
		{STR0024	,TamSX3("DX8_LOJA")[3]   	,TamSX3("DX8_LOJA")[1]      ,TamSX3("DX8_LOJA")[2]   	,,        ,'G',,'.UBAC00603.',,,,,,,'@!'},;
		{STR0025	,TamSX3("NN2_CODIGO")[3] 	,TamSX3("NN2_CODIGO")[1]    ,TamSX3("NN2_CODIGO")[2] 	,,'NN2'   ,'G',,'.UBAC00604.',,,,,,,'@!'},;
		{STR0026	,TamSX3("ADB_NUMCTR")[3] 	,TamSX3("ADB_NUMCTR")[1]    ,TamSX3("ADB_NUMCTR")[2] 	,,'ADBDXR','G',,'.UBAC00605.',,,,,,,'@!'},;
		{STR0027	,'D'	                 	,8                          ,0                       	,,        ,'G',,'.UBAC00606.',,,,,,,'@!'},;
		{STR0028	,'D'	                 	,8                          ,0                       	,,        ,'G',,'.UBAC00607.',,,,,,,'@!'},;
		{STR0029	,TamSX3("H7_CODIGO")[3]  	,TamSX3("H7_CODIGO")[1]     ,TamSX3("H7_CODIGO")[2]  	,,'SH7'   ,'G',,'.UBAC00608.',,,,,,,'@!'},;
		{STR0030	,TamSX3("DXL_CODIGO")[3] 	,TamSX3("DXL_CODIGO")[1]    ,TamSX3("DXL_CODIGO")[2] 	,,'DXL'   ,'G',,'.UBAC00609.',,,,,,,'@!'},;
		{STR0031	,TamSX3("DXD_CODIGO")[3] 	,TamSX3("DXD_CODIGO")[1]    ,TamSX3("DXD_CODIGO")[2] 	,,'DXD'   ,'G',,'.UBAC00610.',,,,,,,'@!'},;
		{STR0032    ,TamSX3("NN3_TALHAO")[3] 	,TamSX3("NN3_TALHAO")[1]    ,TamSX3("NN3_TALHAO")[2] 	,,'NN3'   ,'G',,'.UBAC00611.',,,,,,,'@!'},;
		{STR0033	,TamSX3("DX4_PRENSA")[3] 	,TamSX3("DX4_PRENSA")[1]    ,TamSX3("DX4_PRENSA")[2] 	,,        ,'G',,'.UBAC00612.',,,,,,,'@!'},;
		{STR0034	,TamSX3("A2_COD")[3]     	,TamSX3("A2_COD")[1]        ,TamSX3("A2_COD")[2]     	,,'FOR'   ,'G',,'.UBAC00613.',,,,,,,'@!'},;
		{STR0024	,TamSX3("A2_LOJA")[3]    	,TamSX3("A2_LOJA")[1]       ,TamSX3("A2_LOJA")[2]    	,,        ,'G',,'.UBAC00614.',,,,,,,'@!'},;
		{STR0035	,TamSX3("F2_DOC")[3]     	,TamSX3("F2_DOC")[1]        ,TamSX3("F2_DOC")[2]     	,,'SF2'   ,'G',,'.UBAC00615.',,,,,,,'@!'},;
		{STR0036	,TamSX3("DXA_CODIGO")[3] 	,TamSX3("DXA_CODIGO")[1]    ,TamSX3("DXA_CODIGO")[2] 	,,'DXA'   ,'G',,'.UBAC00616.',,,,,,,'@!'},;
		{STR0073	,TamSX3("DXA_CODIGO")[3] 	,TamSX3("DXA_CODIGO")[1]    ,TamSX3("DXA_CODIGO")[2] 	,,'DXA'   ,'G',,'.UBAC00617.',,,,,,,'@!'},;
		{STR0037	,TamSX3("DXI_CODIGO")[3] 	,TamSX3("DXI_CODIGO")[1]    ,TamSX3("DXI_CODIGO")[2] 	,,'DXI'   ,'G',,'.UBAC00618.',,,,,,,'@!'},;
		{STR0038	,TamSX3("DXI_CODIGO")[3] 	,TamSX3("DXI_CODIGO")[1]    ,TamSX3("DXI_CODIGO")[2] 	,,'DXI'   ,'G',,'.UBAC00619.',,,,,,,'@!'},;
		{STR0039	,TamSX3("A1_COD")[3]     	,TamSX3("A1_COD")[1]        ,TamSX3("A1_COD")[2]     	,,'SA1'   ,'G',,'.UBAC00620.',,,,,,,'@!'},;
		{STR0024	,TamSX3("A1_LOJA")[3]    	,TamSX3("A1_LOJA")[1]       ,TamSX3("A1_LOJA")[2]    	,,        ,'G',,'.UBAC00621.',,,,,,,'@!'},;
		{STR0040	,'N'	                 	,1                          ,0                       	,,        ,'C',,'.UBAC00622.',,STR0041,STR0042,STR0043,,,'@!'},;
		{STR0044	,'N'	                 	,1                          ,0                       	,,        ,'C',,'.UBAC00623.',,STR0041,STR0042,STR0043,,,'@!'},;
		{STR0045	,'N'	                 	,1                          ,0                    	 	,,        ,'C',,'.UBAC00624.',,STR0041,STR0042,STR0043,,,'@!'},;
		{STR0046	,'N'	                 	,1                          ,0                       	,,        ,'C',,'.UBAC00625.',,STR0041,STR0042,STR0043,,,'@!'},;
		{STR0047	,'N'	                 	,1                          ,0                       	,,        ,'C',,'.UBAC00626.',,STR0041,STR0042,STR0043,,,'@!'},;
		{STR0048	,'N'	                 	,1                          ,0                       	,,        ,'C',,'.UBAC00627.',,STR0041,STR0042,STR0043,,,'@!'},;
		{STR0049	,TamSX3("DX3_CODIGO")[3]	,TamSX3("DX3_CODIGO")[1]	,TamSX3("DX3_CODIGO")[2]	,'VAZIO()  .OR. EXISTCPO("DX3")','DX3'	,'G',,'.UBAC00628.',,,,,,,'@!'}}

	AGRCRIASX1('UBAC006',Aperg)

Return .T.



/*
###################################################################################
# Função   : UBAC006RT                                                            #
# Descrição: Recalcula os totalizadores após confirmar o(s) filtro(s)             #
# Autor    : Inácio Luiz Kolling                                                  #
# Data     : 16/09/2014                                                           #  
###################################################################################
*/
Function UBAC006RT()
oBrowse:ExecuteFilter(.t.)
oBrowse:SetUseFilter(.T.)
aTotais := {0,0}
ARGSETIFARQUI(cAliasTRB)
While !Eof()
 	aTotais[1] += 1
	aTotais[2] += cAliasTRB->PESO
	DbSkip()
End
ARGSETIFARQUI(cAliasTRB)		
Return