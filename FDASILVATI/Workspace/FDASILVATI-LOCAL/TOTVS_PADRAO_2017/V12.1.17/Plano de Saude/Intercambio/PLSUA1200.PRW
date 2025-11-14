#INCLUDE "PROTHEUS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSUA1200
Exportacao do PTU A1200 - Pacotes
@author Lucas Nonato
@since 11/05/2016
@version P12
/*/
//-------------------------------------------------------------------

Function PLSUA1200
Local cPerg := "PLSU1200"
    
If Pergunte(cPerg,.T.)
	cCodLay   	:= mv_par01
	cUnimed   	:= mv_par02	
	cDirNov  	:= mv_par03
	cPacDe  	:= mv_par04
	cPacAte   	:= mv_par05 	
	cEmpDe    	:= mv_par06
	cEmpAte   	:= mv_par07
	

	If 'A1200' $ AllTrim(cCodLay)
		Processa({||GeraA1200()},"Geração do arquivo do PTU A1200","Processando...",.T.)
	EndIf	
EndIf

Return  
     
//-------------------------------------------------------------------
/*/{Protheus.doc} GeraA1200
Gera arquivo A1200 
@author Lucas Nonato
@since 11/05/2016
@version P12
/*/
//-------------------------------------------------------------------
Function GeraA1200()  
Local aStru201   := {}  
Local aStru202   := {} 
Local aStru203   := {}
Local aStru204   := {}
Local aStru205   := {}
Local aStru210   := {}
Local aStru211   := {}
Local aStru215   := {}
Local cOpcAnt
Local cR201      := ""            
Local cR202      := ""       
Local cR203      := ""  
Local cR204      := ""  
Local cR205		 := ""
Local cR210      := ""  
Local cR211      := ""   
Local cR215      := ""
Local cSeq		 := "01"
Local oTempR01
Local oTempR02
Local oTempR03
Local oTempR04
Local oTempR05
Local oTempR10
Local oTempR11
Local oTempR15

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis registro 201	     			                                 	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cCD_UNI_ORI 	:= ""
Local cDT_GERACAO 	:= ""
Local cTP_CARGA	 	:= ""
Local cTP_INF			:= ""
Local cNR_VER_TRA		:= ""
     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis registro 202	     			                                 	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cCD_PACOTE 		:= ""
Local cNM_PACOTE 		:= ""
Local cDT_NEGOCIACAO 	:= ""
Local cDT_PUBLICACAO 	:= ""
Local cTP_ACOMODACAO 	:= ""
Local cTP_PACOTE 		:= ""
Local cCD_ESPEC 		:= ""
Local cDT_INI_VIGENCIA 	:= ""
Local cDT_FIM_VIGENCIA 	:= ""
Local cTP_INTERNACAO	:= ""        
Local cVL_TAXAS 		:= 0
Local cVL_DIARIAS 		:= 0
Local cVL_GASES 		:= 0
Local cVL_OPME 			:= 0
Local cVL_MAT 			:= 0
Local cVL_MED 			:= 0
Local cVL_PROC  		:= 0
Local cVL_SOMA			:= 0
Local cVersao			:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis registro 203	     			                                 	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDS_OBSERV 		:= ""
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis registro 204	     			                                 	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cTP_ITEM   		:= ""
Local cTP_TAB_PTU    	:= ""
Local cCD_SERVICO    	:= ""
Local cID_SERV  		:= ""
Local cID_HONOR   		:= ""
Local cQT_SERV   		:= ""
Local cVL_SERV			:= ""
Local cDesc				:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis registro 205	     			                                 	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cCD_UNI_PRE 		:= ""
Local cCD_PRE			:= ""
Local cNM_PREST 		:= ""
Local cCNES				:= ""
Local cCGC				:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis registro 215	     			                                 	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cSqlBLZ 	:= ""
Local cSqlBLY	:= ""
Local nReg201 	:= 0
Local nReg202 	:= 0
Local nReg203 	:= 0
Local nReg204 	:= 0
Local nReg205 	:= 0
Local nReg210 	:= 0
Local nReg211 	:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procura o layout³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DBSelectArea("DE9")
DE9->(DBSetOrder(1))
DE0->(DBSetOrder(1))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se todos os campos foram informados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cCodLay).Or. Empty(cUnimed) .Or.  Empty(cPacAte) .Or. Empty(cDirNov) .Or. Empty(cEmpAte)
	MsgInfo("Preencha todos os campos.")		
	Return	PLSUA1200()
EndIf 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o Layout foi importado					                        	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !MsSeek(xFilial("DE9")+cCodLay)
	MsgStop("Layout "+cCodLay+" não encontrado.")
	Return
EndIF  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo temporario 201			                                 		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DE0->(MsSeek(xFilial("DE0")+cCodLay+'R201'))
aadd(aStru201,{"Campo" ,"C",DE0->DE0_TAMREG,0}) 

//--< Criação do objeto FWTemporaryTable >---
oTempR01 := FWTemporaryTable():New( "R01" )
oTempR01:SetFields( aStru201 )
oTempR01:AddIndex( "INDR01",{ "CAMPO" } )

if( select( "R01" ) > 0 )
	R01->( dbCloseArea() )
endIf

oTempR01:Create()
DbSelectArea("R01")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo temporario 202				                                 	³	
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DE0->(MsSeek(xFilial("DE0")+cCodLay+'R202'))
aadd(aStru202,{"Chave","C",008,0})
aadd(aStru202,{"Campo" ,"C",DE0->DE0_TAMREG,0})  

//--< Criação do objeto FWTemporaryTable >---
oTempR02 := FWTemporaryTable():New( "R02" )
oTempR02:SetFields( aStru202 )
oTempR02:AddIndex( "INDR02",{ "CHAVE" } )

if( select( "R02" ) > 0 )
	R02->( dbCloseArea() )
endIf

oTempR02:Create()
DbSelectArea("R02")
R02->(DbSetorder(1))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo temporario 203				                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DE0->(MsSeek(xFilial("DE0")+cCodLay+'R203'))
aadd(aStru203,{"Chave","C",008,0})
aadd(aStru203,{"Campo" ,"C",DE0->DE0_TAMREG,0})

//--< Criação do objeto FWTemporaryTable >---
oTempR03 := FWTemporaryTable():New( "R03" )
oTempR03:SetFields( aStru203 )
oTempR03:AddIndex( "INDR03",{ "CHAVE" } )

if( select( "R03" ) > 0 )
	R03->( dbCloseArea() )
endIf

oTempR03:Create()
DbSelectArea("R03")
R03->(DbSetorder(1))
  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo temporario 204				                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DE0->(MsSeek(xFilial("DE0")+cCodLay+'R204'))
aadd(aStru204,{"Chave","C",008,0})
aadd(aStru204,{"Campo" ,"C",DE0->DE0_TAMREG,0})

//--< Criação do objeto FWTemporaryTable >---
oTempR04 := FWTemporaryTable():New( "R04" )
oTempR04:SetFields( aStru204 )
oTempR04:AddIndex( "INDR04",{ "CHAVE" } )

if( select( "R04" ) > 0 )
	R04->( dbCloseArea() )
endIf

oTempR04:Create()
DbSelectArea("R04")
R04->(DbSetorder(1))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo temporario 205    		                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DE0->(MsSeek(xFilial("DE0")+cCodLay+'R205'))
aadd(aStru205,{"Chave","C",008,0})
aadd(aStru205,{"Campo" ,"C",DE0->DE0_TAMREG,0})

//--< Criação do objeto FWTemporaryTable >---
oTempR05 := FWTemporaryTable():New( "R05" )
oTempR05:SetFields( aStru205 )
oTempR05:AddIndex( "INDR05",{ "CHAVE" } )

if( select( "R05" ) > 0 )
	R05->( dbCloseArea() )
endIf

oTempR05:Create()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo temporario 210				                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DE0->(MsSeek(xFilial("DE0")+cCodLay+'R210'))
aadd(aStru210,{"CHAVE","C",008,0})
aadd(aStru210,{"CAMPO" ,"C",DE0->DE0_TAMREG,0})

//--< Criação do objeto FWTemporaryTable >---
oTempR10 := FWTemporaryTable():New( "R10" )
oTempR10:SetFields( aStru210 )
oTempR10:AddIndex( "INDR10",{ "CHAVE" } )

if( select( "R10" ) > 0 )
	R10->( dbCloseArea() )
endIf

oTempR10:Create()
DbSelectArea("R10")
R10->(DbSetorder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo temporario 211				                                 	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DE0->(MsSeek(xFilial("DE0")+cCodLay+'R211'))
aadd(aStru211,{"CHAVE","C",008,0})
aadd(aStru211,{"CAMPO" ,"C",DE0->DE0_TAMREG,0})

//--< Criação do objeto FWTemporaryTable >---
oTempR11 := FWTemporaryTable():New( "R11" )
oTempR11:SetFields( aStru211 )
oTempR11:AddIndex( "INDR11",{ "CHAVE" } )

if( select( "R11" ) > 0 )
	R11->( dbCloseArea() )
endIf

oTempR11:Create()
DbSelectArea("R11")
R11->(DbSetorder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo temporario 215				                                 	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DE0->(MsSeek(xFilial("DE0")+cCodLay+'R215'))
aadd(aStru215,{"CAMPO" ,"C",DE0->DE0_TAMREG,0})

//--< Criação do objeto FWTemporaryTable >---
oTempR15 := FWTemporaryTable():New( "R15" )
oTempR15:SetFields( aStru215 )
oTempR15:AddIndex( "INDR15",{ "CAMPO" } )

if( select( "R15" ) > 0 )
	R15->( dbCloseArea() )
endIf

oTempR15:Create()
DbSelectArea("R15")

  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                      
//³ Setando os indices que serao utilizados										³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA1->(DbGoTop()) 
BLZ->(DbSetOrder(1))//BTS_FILIAL + BTS_MATVID

BRP->(DbSetOrder(1))//BRP_FILIAL + BRP_CODIGO
BG9->(DbSetOrder(1))//BG9_FILIAL + BG9_CODINT + BG9_CODIGO + BG9_TIPO
BI3->(DbSetOrder(1))//BI3_FILIAL + BI3_CODINT + BI3_CODIGO + BI3_VERSAO   
BI4->(DbSetOrder(1))//BI4_FILIAL + BI4_CODACO
BI6->(DbSetOrder(1))//BI6_FILIAL + BI6_CODSEG
BA3->(DbSetOrder(1))//BA3_FILIAL + BA3_CODINT + BA3_CODEMP + BA3_MATRIC + BA3_CONEMP + BA3_VERCON + BA3_SUBCON + BA3_VERSUB
BIL->(DbSetOrder(1))//BIL_FILIAL + BIL_CODIGO + BIL_VERSAO + DTOS(BIL_DATINI)
BF7->(DbSetOrder(1))//BF7_FILIAL + BF7_CODORI      
BG3->(DbSetOrder(1))//BG3_FILIAL + BG3_CODBLO
BG1->(DbSetOrder(1))//BG1_FILIAL + BG1_CODBLO + BG1_TIPBLO
BC9->(DbSetOrder(1))//BC9_FILIAL + BC9_CEP
B18->(DbSetOrder(1))//B18_FILIAL + B18_CODIGO
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verificar Todos os pacotes	    													³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQLBLZ := "SELECT BLZ_CODPRO, BLZ_CODPAD, BLZ_CODRDA, BLZ_DTNEGO, BLZ_DTPUBL,BLZ_VERSAO FROM " + RetSqlName('BLZ') 
cSQLBLZ += " WHERE BLZ_CODINT = '" + cUnimed  + "'"  
cSQLBLZ += " AND BLZ_CODRDA >= '" + cEmpDe    + "'" 
cSQLBLZ += " AND BLZ_CODRDA <= '" + cEmpAte   + "'" 
cSQLBLZ += " AND BLZ_CODPRO >= '" + cPacDe    + "'" 
cSQLBLZ += " AND BLZ_CODPRO <= '" + cPacAte   + "'" 
cSQLBLZ += " AND D_E_L_E_T_ <> '*'" 
cSQLBLZ	+= " ORDER BY BLZ_CODPRO "

cSQLBLZ := ChangeQuery(cSQLBLZ)     
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQLBLZ),"TRBBLZ",.F.,.T.)
TRBBLZ->( DbGoTop() )

cCD_UNI_ORI 	:= PlsIntPad()
cDT_GERACAO 	:= DToS(Date())
cTP_CARGA		:= '1'
cTP_INF			:= '1'
cNR_VER_TRA		:= '02'

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravacao dos registros no arquivo temporario 			                 	³
//³ ------------------------------------------------------------------------ ³
//³ Grava R201 do arquivo temporario...						                 	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
cR201 := Space(8)  					// 01 Sequencial
cR201 += Space(3)   				// 02 Tipo de Registro  
cR201 += cCD_UNI_ORI				// 03 Codigo UNIMED que gerou o arquivo
cR201 += cDT_GERACAO				// 04 Data de geração do arquivo de envio
cR201 += cTP_CARGA	             	// 05 Tipo de carga
cR201 += cTP_INF		         	// 06 Tipo de Informação
cR201 += cNR_VER_TRA             	// 07 Numero da versão da transacao


R01->(Reclock("R01",.T.))
	R01->Campo  := cR201
R01->(MsUnlock())  
nReg201 ++

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava R202 do arquivo temporario...						                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
BLZ->(dbSetOrder(1)) // BLZ_FILIAL, BLZ_CODINT, BLZ_CODRDA, BLZ_CODPAD, BLZ_CODPRO
BAU->(dbSetOrder(1)) // BAU_FILIAL, BAU_CODIGO

While !TRBBLZ->(EOF())
	cCD_PACOTE		:= Substr(TRBBLZ->BLZ_CODPRO,1,8)
	cNM_PACOTE		:= Posicione("BR8",1,xFilial("BR8")+TRBBLZ->(BLZ_CODPAD+BLZ_CODPRO),"BR8_DESCRI")     
	cDT_NEGOCIACAO 	:= TRBBLZ->BLZ_DTNEGO
	cDT_PUBLICACAO 	:= TRBBLZ->BLZ_DTPUBL
	cTP_ACOMODACAO 	:= "C" 
	
	cCD_UNI_PRE		:= PlsIntPad()	          
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verificar Todos os procedimentos      											³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSQLBLY := "SELECT BLY_CODRDA, BLY_CODPRO, BLY_CODOPC, BLY_TIPO, BLY_CPADOC, BLY_PRINCI, BLY_VALCH, BLY_VALFIX FROM " + RetSqlName('BLY') 
	cSQLBLY += " WHERE BLY_CODINT = '" + cUnimed + "'"  
	cSQLBLY += " AND BLY_CODRDA = '" + TRBBLZ->BLZ_CODRDA    + "'" 
	cSQLBLY += " AND BLY_CODPRO = '" + TRBBLZ->BLZ_CODPRO    + "'" 
	cSQLBLY += " AND BLY_CODPAD = '" + TRBBLZ->BLZ_CODPAD    + "'" 
	cSQLBLY += " AND D_E_L_E_T_ <> '*'" 
	cSQLBLY := ChangeQuery(cSQLBLY) 
	
	If Select('TRBBLY') > 0
		TRBBLY->(dbCloseArea())
	EndIf 
	    
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQLBLY),"TRBBLY",.F.,.T.)
	TRBBLY->( DbGoTop() )
	
	cTP_PACOTE 			:= Space(2)
	cCD_ESPEC 			:= Space(2)
	cDT_INI_VIGENCIA	:= getVigencia(TRBBLY->BLY_CODRDA, TRBBLY->BLY_CODPRO, '1')
	cDT_FIM_VIGENCIA	:= getVigencia(TRBBLY->BLY_CODRDA, TRBBLY->BLY_CODPRO, '2')
	cTP_INTERNACAO		:= Space(1)	
	cVersao				:= TRBBLZ->(BLZ_VERSAO)
	
	cVL_PROC 	:= 	SomaProc(TRBBLY->BLY_CODRDA, TRBBLY->BLY_CODPRO, '0') 	
	cVL_MAT 	:= 	SomaProc(TRBBLY->BLY_CODRDA, TRBBLY->BLY_CODPRO, '1') 	
	cVL_MED 	:= 	SomaProc(TRBBLY->BLY_CODRDA, TRBBLY->BLY_CODPRO, '2') 	
	cVL_TAXAS 	:= 	SomaProc(TRBBLY->BLY_CODRDA, TRBBLY->BLY_CODPRO, '3') 	
	cVL_DIARIAS := 	SomaProc(TRBBLY->BLY_CODRDA, TRBBLY->BLY_CODPRO, '4') 	
	cVL_OPME 	:= 	SomaProc(TRBBLY->BLY_CODRDA, TRBBLY->BLY_CODPRO, '5') 	
	cVL_GASES 	:= 	SomaProc(TRBBLY->BLY_CODRDA, TRBBLY->BLY_CODPRO, '7') 
	
	cVL_SOMA := cVL_PROC + cVL_MAT + cVL_MED + cVL_TAXAS + cVL_DIARIAS + cVL_OPME + cVL_GASES
	
	If !Empty(TRBBLY->BLY_VALCH)
		cID_HONOR	:= 'S'
	Else
		cID_HONOR   := 'N'
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava R202 do arquivo temporario...						                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	cR202 := Space(8)											// 01 Sequencial
	cR202 += Space(3)											// 02 Tipo de Registro
	cR202 += PadR(cCD_PACOTE,8) 								// 03 Codigo do Pacote
	cR202 += PadR(SubStr(cNM_PACOTE,1,60),60) 					// 04 Nome do Pacote
	cR202 += Space(4)											// 05 Codigo da Unimed do Prestador
	cR202 += Space(8)          									// 06 Codigo do Prestador
	cR202 += Space(40)											// 07 Nome do Prestador		
	cR202 += PadR(cDT_NEGOCIACAO,8) 	       					// 08 Data de Negociacao do Pacote
	cR202 += PadR(cDT_PUBLICACAO,8) 	     					// 09 Data de Publicacao do Pacote
	cR202 += PadR(cTP_ACOMODACAO,2) 	    					// 10 Tipo de acomodacao
	cR202 += PadR(cTP_PACOTE,2) 			       				// 11 Tipo de Pacote
	cR202 += PadR(cCD_ESPEC,2) 			  						// 12 Codigo da Especialidade Medica
	cR202 += PadR(cDT_INI_VIGENCIA,8) 	      					// 13 Data de Inicio da Vigencia do Pacote
	cR202 += PadR(cDT_FIM_VIGENCIA,8) 	      					// 14 Data de Fim da Vigencia do Pacote
	cR202 += PadR(cTP_INTERNACAO,1)	    	  					// 15 Tipo de Internação
	cR202 += PadL(cValToChar(cVL_TAXAS),14,'0') 			   	// 16 Valor total de Taxas  
	cR202 += PadL(cValToChar(cVL_DIARIAS),14,'0') 		   		// 17 Valor total de diarias  
	cR202 += PadL(cValToChar(cVL_GASES),14,'0') 		    	// 18 Valor total de gases    
	cR202 += PadL(cValToChar(cVL_MAT),14,'0') 			   		// 19 Valor total de materiais
	cR202 += PadL(cValToChar(cVL_MED),14,'0') 			   		// 20 Valor total de medicamentos
	cR202 += PadL(cValToChar(cVL_PROC),14,'0')  			   	// 21 Valor total de procedimentos  
	cR202 += PadL(cValToChar(cVL_OPME),14,'0')  			   	// 22 Valor total de OPMEs
	cR202 += PadL(cValToChar(cVL_SOMA),14,'0')  			   	// 23 Valor Total do Pacote
	cR202 += PadR(cID_HONOR,1)  			   					// 24 Identifica se o honorário está incluso
	cR202 += Space(1) 			   								// 25 Tipo de Rede conforme Manual do Intercâmbio Nacional
	cR202 += PadR(cVersao,3)  			   						// 26 Versão do Pacote
	
	
	R02->(Reclock("R02",.T.))
		R02->Chave := PadR(cCD_PACOTE,8)
		R02->Campo  := cR202
	R02->(MsUnlock())
	nReg202 ++ 
	
	
	BLZ->(dbCloseArea())
	
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava R203 do arquivo temporario...						                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	BR8->(dbSetOrder(1))
	If BR8->(dbSeek(xFilial('BR8') + TRBBLZ->BLZ_CODPAD + cCD_PACOTE))  
		cDS_OBSERV := BR8->BR8_INFPRO
	EndIf
	If !Empty(cDS_OBSERV)
		cR203 :=	Space(8)						   	// 01 Sequencial
		cR203 += 	Space(3)						   	// 02 Tipo de Registro
		cR203 +=  cCD_PACOTE 							// 03 Codigo do Pacote    
		cR203 +=  cDS_OBSERV 							// 04 Observacao
		
		R03->(Reclock("R03",.T.))
		   	R03->Chave := PadR(cCD_PACOTE,8)
		   	R03->Campo  := cR203
		R03->(MsUnlock())    
		nReg203 ++
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava R204 do arquivo temporario...						                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	While !TRBBLY->(Eof()) .AND. cTP_INF == '1' 
		If cOpcAnt == TRBBLY->BLY_CODOPC // Caso tenha dois procedimentos iguais gravo apenas um.
			TRBBLY->(dbSkip())
		EndIf
		Do Case
			Case TRBBLY->BLY_TIPO = '0'	//Procedimentos 
				cTP_ITEM  := 	'6' 		
			Case TRBBLY->BLY_TIPO = '1'   	//Materiais
				cTP_ITEM  := 	'4'			
			Case TRBBLY->BLY_TIPO = '2'   	//Medicamentos
				cTP_ITEM  := 	'5'			
			Case TRBBLY->BLY_TIPO = '3'   	//Taxas
				 cTP_ITEM 		:= 	'1'  	
			Case TRBBLY->BLY_TIPO = '4'    //Diarias
				cTP_ITEM 		:= 	'2'		
			Case TRBBLY->BLY_TIPO = '7'    //Gases
				cTP_ITEM  	:= 	'3' 		
			Case TRBBLY->BLY_TIPO = '5'	//OPME 
				cTP_ITEM  := 	'7' 		
		EndCase
		
		If BR8->(dbSeek(xFilial('BR8') + TRBBLY->BLY_CPADOC + AllTrim(TRBBLY->BLY_CODOPC)))  
			cDesc := BR8->BR8_DESCRI
			If BR8->BR8_TPPROC == '0' .OR. Empty(BR8->BR8_TPPROC) // 0 - Procedimentos
				cTP_TAB_PTU := '0'
			ElseIf BR8->BR8_TPPROC == '1' // 1 - Material
				cTP_TAB_PTU := '2'
			ElseIf BR8->BR8_TPPROC == '2' // 2 - Medicamento
				cTP_TAB_PTU := '3'
			Else
				cTP_TAB_PTU := '1'
			EndIf
		Else
			cDesc := "PROCEDIMENTO NAO ENCONTRADO"
		EndIf
		
		If TRBBLY->BLY_PRINCI == '0' .or. Empty(TRBBLY->BLY_PRINCI)
			cID_SERV 	:= '2'
		Else
		    cID_SERV 	:= '1'
		EndIf
		
		cCD_SERVICO 	:= TRBBLY->BLY_CODOPC
		
		cQT_SERV   	:= getQtdProc(TRBBLY->BLY_CODRDA, TRBBLY->BLY_CODPRO, TRBBLY->BLY_CODOPC )
		
		If !Empty(TRBBLY->BLY_VALCH)
			cVL_SERV	:= TRBBLY->BLY_VALCH			
		Else
			cVL_SERV	:= TRBBLY->BLY_VALFIX
		EndIf
		
		cR204 := Space(8)					    			// 01 Sequencial
		cR204 += Space(3)					    	   		// 02 Tipo de Registro
		cR204 += PadR(cTP_ITEM,1)					    	// 03 Tipo do Item
		cR204 += PadR(cTP_TAB_PTU,1)      	             	// 04 Tipo de Tabela utilizado no Servico Medico 
		cR204 += PadR(SubStr(cCD_SERVICO,1,8),8)        	// 05 Codigo do Servico     
		cR204 += PadR(cID_SERV,1)                  		// 06 Indica se o Serviço é o Principal
		cR204 += Space(1)   	                 			// 07 Reservado   
		cR204 += Space(1)                     			// 08 Reservado
		cR204 += PadL(cQT_SERV,8,'0')   	    	 		// 09 Quantidade de um servico
		cR204 += PadL(cValToChar(cVL_SERV),14,'0') 			// 10 Valor do Servico
		cR204 += PadR(cDesc,80)							// 11 Descricao do Servico
		 
		R04->(Reclock("R04",.T.))
		   	R04->Chave := PadR(cCD_PACOTE,8)
		   	R04->Campo  := cR204
		R04->(MsUnlock())    
		nReg204 ++ 
		cOpcAnt := TRBBLY->BLY_CODOPC
		TRBBLY->(dbSkip())
		
		
	EndDo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava R205 do arquivo temporario...						                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	While cCD_PACOTE == Substr(TRBBLZ->BLZ_CODPRO,1,8)
		cCD_PRE         := AllTrim(TRBBLZ->BLZ_CODRDA)
		If BAU->(MsSeek(xFilial("BAU")+TRBBLZ->BLZ_CODRDA))
			cNM_PREST	:= BAU->BAU_NOME
			cCNES		:= BAU->BAU_CNES
			
			
			cR205 := Space(8)					    			// 01 Sequencial
			cR205 += Space(3)					    	   		// 02 Tipo de Registro
			cR205 += PadR(cCD_UNI_PRE,4)						// 03 Código da Unimed do Prestador
			cR205 += PadR(cCD_PRE,8)      	             		// 04 Código do Prestador
			cR205 += PadR(SubStr(cNM_PREST,1,70),70)        	// 05 Nome do Prestador   
			cR205 += PadR(cID_SERV,1)                  			// 06 CNPJ ou CPF do Prestador
			cR205 += Space(1)   	                 			// 07 Código Nacional de Estabelecimento de Saúde   
		EndIf
		
		If BLZ->(dbSeek(xFilial('BLZ') + cCD_UNI_PRE + cCD_PRE + cCD_PACOTE  ))
			BLZ->(Reclock("BLZ",.T.))
				BLZ->BLZ_EXPORT := '1'
			BLZ->(MsUnlock())		
		EndIf
		R05->(Reclock("R05",.T.))
		   	R05->Chave := PadR(cCD_PACOTE,8)
		   	R05->Campo  := cR205
		R05->(MsUnlock())  
		TRBBLZ->(dbSkip())
		nReg205 ++ 
	EndDo
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava R210 do arquivo temporario...						                 	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	While !TRBBLY->(Eof()) .AND. cTP_INF == '2' 
		cR210 := Space(8)						// 01 Sequencial
		cR210 += Space(3)						// 02 Tipo de Registro
		cR210 += cCD_UNI_PRE                	// 03 Codigo da Unimed do Prestador
		cR210 += cCD_PRE                    	// 04 Codigo do Prestador
		cR210 += cNM_PREST                	// 05 Nome do Prestador
		cR210 += cDT_NEGOCIACAO              	// 06 Data da Negociação da Tabela Contratualizada
		cR210 += cDT_PUBLICACAO              	// 07 Data de Publicacao da Tabela Contratualizada
		
		
		R10->(Reclock("R10",.T.))
		   R10->Campo  := cR210
		R10->(MsUnlock())    
		nReg210 ++
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava R211 do arquivo temporario...						                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
		cR211 := Space(8)						// 01 Sequencial
		cR211 += Space(3)						// 02 Tipo de Registro
		cR211 += ""		  		           	// 03 Tipo do Item
		cR211 += ""	  	             			// 04 Tipo de Tabela Utilizado no Servico Medico
		cR211 += cCD_SERVICO					// 05 Codigo do Servico
		cR211 += cVL_SERV   	  	         	// 06 Valor do Servico
		
		R11->(Reclock("R11",.T.))
		R11->Campo  := cR211
		R11->(MsUnlock())    
		nReg211 ++		
	EndDo
	TRBBLZ->(dbSkip())
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava R215 do arquivo temporario...						                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
cR215 := Space(8)					   							// 01 Sequencial
cR215 += Space(3)						   						// 02 Tipo de Registro
cR215 += PadL(cValToChar(nReg202),5,"0")	           		// 03 Total de registros 202
cR215 += PadL(cValToChar(nReg203),5,"0")          				// 04 Total de registros 203
cR215 += PadL(cValToChar(nReg204),5,"0")						// 05 Total de registros 204
cR215 += PadL(cValToChar(nReg210),5,"0")						// 06 Total de registros 210
cR215 += PadL(cValToChar(nReg211),5,"0")                    	// 07 Total de registros 211
cR215 += PadL(cValToChar(nReg205),5,"0")						// 08 Total de registros 205
R15->(Reclock("R15",.T.))
   	R15->Campo  := cR215
R15->(MsUnlock())    


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Ajusta o ponteiro dos arquivos temporarios 	  						    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
R01->(DbGoTop())     
R02->(DbGoTop())      
R03->(DbGoTop())
R04->(DbGoTop())
R05->(DbGoTop())
R10->(DbGoTop())
R11->(DbGoTop())
R15->(DbGoTop())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Verifica o nome que o arquivo sera gerado   								³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
cArqNom := "PC"+Substr(Dtos(dDataBase),7,2)+Substr(Dtos(dDataBase),5,2)+Substr(Dtos(dDataBase),3,2)+ cSeq +"."+Substr(PlsIntPad(),2,3) 
While File(Alltrim(cDirNov)+cArqNom)
	cSeq := Soma1(cSeq)
	cArqNom := "PC"+Substr(Dtos(dDataBase),7,2)+Substr(Dtos(dDataBase),5,2)+Substr(Dtos(dDataBase),3,2)+ cSeq +"."+Substr(PlsIntPad(),2,3) 
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Gera o arquivo A1200														³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PlsPTU(PadR(cCodLay, 6),cArqNom,cDirNov,.F.)     

MsgInfo("Arquivo gerado: "+Alltrim(cDirNov)+cArqNom)    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha arquivo temporario...                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if( select( "R01" ) > 0 )
	oTempR01:Delete()
endIf

if( select( "R02" ) > 0 )
	oTempR02:Delete()
endIf

if( select( "R03" ) > 0 )
	oTempR03:Delete()
endIf

if( select( "R04" ) > 0 )
	oTempR04:Delete()
endIf

if( select( "R05" ) > 0 )
	oTempR05:Delete()
endIf

if( select( "R10" ) > 0 )
	oTempR10:Delete()
endIf

if( select( "R11" ) > 0 )
	oTempR11:Delete()
endIf

if( select( "R15" ) > 0 )
	oTempR15:Delete()
endIf
TRBBLZ->(dbCloseArea())
If Select('TRBBLY') > 0
	TRBBLY->(dbCloseArea())
EndIf 
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} SomaProc
Soma o valor total dos procedimentos
@author Lucas Nonato
@since 11/05/2016
@version P12
/*/
//-------------------------------------------------------------------

Static Function SomaProc(cCodRda, cCodPro, cTipo)
Local cSQL := ""
Local cRet
cSQL := "SELECT BLY_TIPO, SUM(BLY_VALFIX) VALFIX, SUM(BLY_VALCH) VALCH FROM " + RetSqlName('BLY') 
cSQL += " WHERE BLY_CODINT = '" + cUnimed + "'"  
cSQL += " AND BLY_CODRDA = '" + cCodRda    + "'" 
cSQL += " AND BLY_CODPRO = '" + cCodPro    + "'" 
cSQL += " AND BLY_TIPO = '" + cTipo    + "'" 
cSQL += " AND D_E_L_E_T_ <> '*' " 
cSQL += " GROUP BY BLY_TIPO "
cSQL := ChangeQuery(cSQL)     

dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TRBSUM",.F.,.T.)
If !Empty(TRBSUM->VALFIX)
	cRet := TRBSUM->VALFIX
Else
	cRet := TRBSUM->VALCH
EndIf

TRBSUM->(dbCloseArea())

Return  cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} getVigencia
Pega uma data de vigencia que todos os procedimentos estão inclusos.
@author Lucas Nonato
@since 11/05/2016
@version P12
/*/
//-------------------------------------------------------------------

Static Function getVigencia(cCodRda, cCodPro, cTipo)
Local cSQL := ""
Local cRet

If cTipo == '1'
	cSQL := "SELECT Max(BLY_VIGDE) VIG FROM " + RetSqlName('BLY')  //Seleciono a data maxima da 'Vigencia De', pois todas as outras estarão inclusas nessa data
Else
	cSQL := "SELECT  Min(BLY_VIGATE) VIG FROM " + RetSqlName('BLY')  //Seleciono a data minima da 'Vigencia Ate', pois todas as outras estarão inclusas nessa data
EndIf
cSQL += " WHERE BLY_CODINT = '" + cUnimed + "'"  
cSQL += " AND BLY_CODRDA = '" + cCodRda    + "'" 
cSQL += " AND BLY_CODPRO = '" + cCodPro    + "'" 
cSQL += " AND D_E_L_E_T_ <> '*' " 
cSQL := ChangeQuery(cSQL)     

dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TRBVIG",.F.,.T.)
cRet := TRBVIG->VIG

TRBVIG->(dbCloseArea())

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} getQtdProc
Pega uma data de vigencia que todos os procedimentos estão inclusos.
@author Lucas Nonato
@since 11/05/2016
@version P12
/*/
//-------------------------------------------------------------------
Static Function getQtdProc(cCodRda, cCodPro, cCodOpc)
Local cSql := ""
Local cRet := ""
cSql := " SELECT BLY_CODOPC , Count(*) Qtd FROM " + RetSqlName('BLY') 
cSQL += " WHERE BLY_CODINT = '" + cUnimed + "'"  
cSQL += " AND BLY_CODRDA = '" + cCodRda    + "'" 
cSQL += " AND BLY_FILIAL = '" + xFilial('BLY') + "'" 
cSQL += " AND BLY_CODPRO = '" + cCodPro + "'" 
cSQL += " AND BLY_CODOPC = '" + cCodOpc + "'" 
cSQL += " AND D_E_L_E_T_ <> '*' "     
cSql += " GROUP BY BLY_CODOPC "

cSQL := ChangeQuery(cSQL) 
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TRBPROC",.F.,.T.)
cRet := cValToChar(TRBPROC->Qtd)
TRBPROC->(dbCloseArea())
Return cRet

