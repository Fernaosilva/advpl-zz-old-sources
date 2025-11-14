#include 'protheus.ch'
#INCLUDE "TBICONN.CH"

/*
Programa responsável pelo sincronismo dos registros do cadastro de cadastros do Protheus to  OFFLINE:

usuario   	- USR
conjunto  	- DXE
fardao    	- DXL
fardos    	- DXI
fazenda   	- NN2
variedade 	- NNV
produtor  	- DX8
turno		- SH7

*/  
Function AGRA781()		
	Local aArea	    := GetArea()
	Local aTabsOff    := {"DX6","SB1","NN1","NN2","SH7","NNV","DX8"}
	Private cTPConect := "TCPIP" 						// Tipo de conexao que sera usada
	
	If .NOT.(IsV12("12")) //-- Somente para versão 11 --//
	 	
	    AjustaSX1()											// Cria as Perguntas se nao Existirem no Banco de Dados
	
	EndIf
	
	if isblind()  
    	SchedDef()											// Chama Pergunte pelo Schedule
    else
    	if !Pergunte('AGRA780',.T.) 					// Chama e exibe perguntas
    		return  
    	endif
    endif      
															// Dados do servidor On-Line													
	Private cBDon			:= ALLTRIM(MV_PAR01) 	// Comunicacao com BD Protheus On-Line. Usado na funcao //TCLINK.
	Private cIPSrvOn		:= ALLTRIM(MV_PAR02)		// IP do servidor de aplicacoes
	Private nPortTopOn		:= 7890  					// Porta TCP/IP do TOPCONNECT/DBAccess para aplicação On - LINE
	Private _ConnProtheus 	:= 0 						// Identificador numero da conexão
	Private cUB				:= ALLTRIM(MV_PAR05)		//Unidade de Beneficiamento	 													
															// Dados do servidor Off-Line
														
	Private cBDOff	        := ALLTRIM(MV_PAR03) 			// Comunicacao com BD Protheus OFF-Line. Usado na funcao //TCLINK.
	Private cIPSrvOff       := ALLTRIM(MV_PAR04) 			// IP do servidor de aplicacoes
	Private nPortTopOf      := 7890   						// Porta TCP/IP do TOPCONNECT/DBAccess para aplicação OFF - LINE
	Private _ConnOffline    := 0 								// Identificador numero da conexão
	Private aCamposOff	    := {}	
	TCCONTYPE(cTPConect)
	
	_ConnProtheus	:= TCLink(cBDon,cIPSrvOn,nPortTopOn)  	// conexao com Protheus On-line
	_ConnOffline	:= TCLink(cBDOff,cIPSrvOff,nPortTopOf) // conexao com Protheus Off-line

	cPortOn := cValToChar(nPortTopOn)
	cPortOf := cValToChar(nPortTopOf)

	If _ConnProtheus < 0
		Conout("Erro ao tentar conexão com o banco de dados " + cBDon + " através do TopConnect/DBAcces localizado no servidor de aplicações: " + cIPSrvOn + " Porta TCP/IP" + cPortOn)
	ElseIf _ConnOffline < 0
		Conout("Erro ao tentar conexão com o banco de dados " + cBDOff + " através do TopConnect/DBAcces localizado no servidor de aplicações "+ cIPSrvOff + " Porta TCP/IP" + cPortOf)
	Else
		Conout("conexão TopConnect/DBAcces OK! Conexao: "+cBDOff)

		// Buscas as informações de balança, prensa, fardões e as atualiza no banco offline
		lOkOff =  AGRIntgrOnOff(aTabsOff,_ConnProtheus, _ConnOffline) 
		
	EndIf

	TCUnlink ( _ConnProtheus )
	TCUnlink ( _ConnOffline )

	RestArea( aArea )
Return( Nil )

Static Function SchedDef()

Return { "P", "AGRA780", "", {}, "" }

/**
**
** Função de Integração de Banco Online (Protheus) com Offline (MySQL)
** -> As informações das tabelas DX5, DX6, DXC, DXE e DXL são buscas no banco online e atualizadas no
**    offline 
****/
Static Function AGRIntgrOnOff(aTabsOff, _ConnProtheus, _ConnOffline)
	Local nX		  := 0
	Local cAlias	  := ""	
	local lRet      :=.T.
	
	For nX := 1 to Len( aTabsOff )

		//conectando com o Protheus Online
		TCSETCONN(_ConnProtheus)	
				
		//Verifica se existem registros para ser importados para a base Offline
		if aTabsOff[nX] == "DXE"
			cAlias:= AGRDXELoadBaseOn(aTabsOff[nX])
		elseif  aTabsOff[nX] == "SB1"
			cAlias:= AGRSB1LoadBaseOn(aTabsOff[nX])
		elseif  aTabsOff[nX] == "SH7"
			cAlias:= "SH7"
		elseif  aTabsOff[nX] == "DX6"
			cAlias:= AGRDX6LoadBaseOn(aTabsOff[nX])	
		elseif  aTabsOff[nX] == "DX8"
			cAlias:= AGRDX8LoadBaseOn(aTabsOff[nX])					
		else
			cAlias:= AGRLoadBaseOn(aTabsOff[nX])
		endif
		 
		While (cAlias)->(!Eof())

			Begin Transaction
			//Importa os registro para a base Offline
				TCSETCONN(_ConnProtheus)
				//Grava os registros na base Offline.
				lRet:= AGRUpdateOff(cAlias, aTabsOff[nX], _ConnProtheus, _ConnOffline) 
			        	            
			End Transaction
			
			If !lRet
				ConOut("Erro na sincronizacao da " + aTabsOff[nX])
				Mostraerro("c:\temp\","UBAlog.log")
			EndIf

			(cAlias)->(DbSkip())
                
		EndDo

		(cAlias)->(DbCloseArea())
	Next nX

Return (lRet)
/*---------------------------------------------------------------------**/



/****
**
** Função para carregamento dos registros da base OFF-LINE
**
****/
Static Function AGRLoadReg(cTab)
	Local cQry		  := ""
	Local cAliasQry := ""

	cAliasQry:= GetNextAlias( )
	
	if (cTab == "DXL")		
		//Seleciona os registros que ainda não foram sincronizados
		cQry := "SELECT CODFILIAL,FARDAO,PERCENTUAL,STATUSFARDAO,CODFAZENDA,CODPRODUTO,CODLOJA,"
		cQry += "CODPRODUTOR,CODSAFRA,CODVARIEDADE,CONJUNTO_COD AS CONJUNTO,PESOLIQUIDO AS PESO"
		cQry += " FROM FARDAO"		
	ELSEIF (cTab == "DXI")   
		//Seleciona os registros que ainda não foram sincronizados
		cQry := "SELECT etiqueta as etiqueta,codfilial,constelado,"
		cQry += "date_format(data,'%Y%m%d') as data,date_format(data,'%H:%i') as hora,fardo,pesobruto," //FORMATO NACIONAL
	//	cQry += "date_format(data,'%Y-%m-%d') as data,date_format(data,'%H:%i') as hora,fardo,pesobruto," //FORMATO INTERNACIONAL
		cQry += "pesoliquido,prensa,conjunto_cod,fardao_fardao,codsafra,turno_cod,codproduto as produto,codvariedade,"
		cQry += "codprodutor_codprodutor as codprodutor,codprodutor_codloja as codloja,codfazenda"
		cQry += " FROM fardo"
	ELSEIF(cTab == "DX6")
		cQry := "SELECT * from balancadousuario"
	endif 
		
	cQry := ChangeQuery( cQry )
	
	dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .F., .T. )
	DbGoTop()

Return(cAliasQry)
	/**-------------------------------------------------------------**/

/****
**
** Função para o carregamento dos registros da base ONLINE
**
****/
Static Function AGRLoadBaseOn(cTab)
	Local cQry		  := ""
	Local cAliasQry := ""
	
	TCSETCONN(_ConnProtheus)
		
	cAliasQry:= GetNextAlias( )
	
	//Seleciona os registros que ainda não foram sincronizados
	cQry := "SELECT (R_E_C_N_O_) RECNO, " + cTab + ".* FROM "
	cQry += RetSqlName(cTab) +" "+ cTab
	cQry += " WHERE " + cTab + "_FILIAL = '"+xFilial(cTab)+"'"
	cQry += " AND D_E_L_E_T_ <> '*'"
	cQry := ChangeQuery( cQry )
	
	dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .F., .T. )
	DbGoTop()
Return(cAliasQry)
/**------------------------------------------------------------**/
/****
**
** Função para o carregamento dos registros de Produtores da base ONLINE
**
****/
Static Function AGRDX8LoadBaseOn(cTab)
	Local cQry		  := ""
	Local cAliasQry := ""

	cAliasQry:= GetNextAlias( )
	
	//Seleciona os registros que ainda não foram sincronizados
	cQry := "SELECT DX8_FILIAL,DX8_CODIGO,DX8_LOJA,DX8_NOME,CC2_MUN,CC2_EST FROM "
	cQry += RetSqlName(cTab) +" "+ cTab
	cQry += " LEFT JOIN "+RetSqlName('CC2')+" ON DX8_COD_MU=CC2_CODMUN AND DX8_EST=CC2_EST"
	cQry += " WHERE " + cTab + "_FILIAL = '"+xFilial(cTab)+"'"
	cQry += " AND DX8.D_E_L_E_T_ <> '*'"	
	cQry := ChangeQuery( cQry )
	
	dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .F., .T. )
	DbGoTop()

Return(cAliasQry)
/**------------------------------------------------------------**/
/****
**
** Função para o carregamento dos registros de Balanças da base ONLINE
**
****/
Static Function AGRDX6LoadBaseOn(cTab, cod_Usuario)
	Local cQry		  := ""
	Local cAliasQry := ""

	cAliasQry:= GetNextAlias( )
	
	//Seleciona os registros que ainda não foram sincronizados
	cQry := "SELECT DX6_CODUSU, DX6_CODBAL, DX6_MODAL, DX5_TIPVEL, DX5_NBITDA, "
	cQry += "DX5_DESCRI, DX5_CONFLU, DX5_MARCA, DX5_MODELO, DX5_TIPPAR, DX6_FILIAL, "
	cQry += "DX5_TIPPOR, DX5_STATUS, DX5_NBITPA, DX5_TIMOUT"
	cQry += " FROM " + RetSqlName(cTab) 
    cQry += " LEFT JOIN " + RetSqlName('DX5') +" ON DX6_CODBAL=DX5_CODIGO  and DX6_FILIAL = DX5_FILIAL "
	cQry += " WHERE " + cTab + "_FILIAL = '"+xFilial(cTab)+"' AND "
	cQry += RetSqlName(cTab) + ".D_E_L_E_T_ <> '*'"	
	
	cQry := ChangeQuery( cQry )
	
	dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .F., .T. )
	DbGoTop()

Return(cAliasQry)


/****
**
** Função para o carregamento dos registros da base ONLINE
**
****/
Static Function AGRSB1LoadBaseOn(cTab)
	Local cQry		  := ""
	Local cAliasQry := ""

	cAliasQry:= GetNextAlias( )
	
	//Seleciona os registros que ainda não foram sincronizados
	
	cQry := "SELECT DISTINCT B1_FILIAL,B1_COD,B1_DESC FROM "
	cQry += RetSqlName(cTab) +" "+ cTab
	cQry +=+" INNER JOIN " + RetSqlName('DXL') +" ON B1_COD=DXL_CODPRO"
	cQry += " WHERE B1_FILIAL = '"+ALLTRIM(xFilial(cTab)) +"'"
	cQry += " union "
	cQry += "SELECT DISTINCT B1_FILIAL,B1_COD,B1_DESC FROM "
	cQry += RetSqlName(cTab) +" "+ cTab
	cQry +=+" INNER JOIN " + RetSqlName('DXE') +" ON B1_COD=DXE_CODPRO"
	cQry += " WHERE B1_FILIAL = '"+ALLTRIM(xFilial(cTab)) +"'"		
	cQry := ChangeQuery( cQry )
	
	dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .F., .T. )
	DbGoTop()

Return(cAliasQry)
	/**------------------------------------------------------------**/	


/****
**
** Função para o carregamento dos registros da base ONLINE
**
****/
Static Function AGRRecNOSB1LoadBaseOn(cTab,cProduto)
	Local cQry		  := ""
	Local cAliasQry := ""

	cAliasQry:= GetNextAlias( )
	
	//Seleciona os registros que ainda não foram sincronizados
	cQry := "SELECT B1_FILIAL, B1_COD, B1_DESC FROM "
	cQry += RetSqlName(cTab) +" "+ cTab
	cQry += " WHERE B1_FILIAL = '"+xFilial(cTab)+"'"
	cQry += " AND B1_COD = '" +ALLTRIM(cProduto)+"'"
	cQry += " AND D_E_L_E_T_ <> '*'"
	cQry := ChangeQuery( cQry )
	
	dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .F., .T. )
	DbGoTop()

Return(cAliasQry)
/**------------------------------------------------------------**/	

	

/****
**
** Função para o carregamento dos registros da tabela DXL da base ONLINE
**
****/
Static Function AGRDXCLoadBaseOn(cTab,cCodigo)
	Local cQry		  := ""
	Local cAliasQry := ""

	cAliasQry:= GetNextAlias( )
	
	//Seleciona os registros que ainda não foram sincronizados
	cQry := "SELECT (R_E_C_N_O_) RECNO, " + cTab + ".* FROM "
	cQry += RetSqlName(cTab) +" "+ cTab
	cQry += " WHERE " + cTab + "_FILIAL = '"+xFilial(cTab)+"'"
	cQry += " AND D_E_L_E_T_ <> '*'"
	cQry += " AND DXC_CODIGO = '"+cCodigo+"'"
	cQry += " AND DXC_PLUMA = '1'"
		
	cQry := ChangeQuery( cQry )
	
	dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .F., .T. )
	DbGoTop()

Return(cAliasQry)
	/**------------------------------------------------------------**/
	
/****
**
** Função para o carregamento dos registros da tabela DXF da base ONLINE
**
****/
Static Function AGRDXFLoadBaseOn(cTab,cCodigo)
	Local cQry		  := ""
	Local cAliasQry := ""

	cAliasQry:= GetNextAlias( )
	
	//Seleciona os registros que ainda não foram sincronizados
	cQry := "SELECT (R_E_C_N_O_) RECNO, " + cTab + ".* FROM "
	cQry += RetSqlName(cTab) +" "+ cTab
	cQry += " WHERE " + cTab + "_FILIAL = '"+xFilial(cTab)+"'"
	cQry += " AND D_E_L_E_T_ <> '*'"
	cQry += " AND DXF_CODIGO = '"+cCodigo+"'"		
	cQry := ChangeQuery( cQry )	
	dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .F., .T. )
	DbGoTop()
	
Return(cAliasQry)
	/**------------------------------------------------------------**/	
/****
**
** Função para o carregamento dos registros da tabela DXE da base ONLINE
**
****/
Static Function AGRDXELoadBaseOn(cTab)
	Local cQry		  := ""
	Local cAliasQry := ""

	cAliasQry:= GetNextAlias( )
	
	//Seleciona os registros que ainda não foram sincronizados
	cQry := "SELECT (R_E_C_N_O_) RECNO, " + cTab + ".* FROM "
	cQry += RetSqlName(cTab) +" "+ cTab
	cQry += " WHERE " + cTab + "_FILIAL = '"+xFilial(cTab)+"'"
	cQry += " AND D_E_L_E_T_ <> '*'"
		
	cQry := ChangeQuery( cQry )
	
	dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .F., .T. )
	DbGoTop()

Return(cAliasQry)	
	


/****
**
** Função para gravação dos registro na base ONLINE
**
****/
Static Function AGRUpdate(cAlias, cTab)
	Local aArea 	    := GetArea()
	Local aChave	    := {}
	Local cStatusFardao := ""
	Local aChaveOff   := {}
	Local aCampos  := {}
	
	Local nX, nY	    := 0
	Local cChave	    := ""
	Local cSeek		:= ""
	Local nDifPsLqu	:= 0
	Local nOperac	    := 0
	Local lRet		    := .T.
	Local lUpdate	    := .F.
	Local Valid 		:= .F.
	Local cAliasBenef := ""	
	
	dbSelectArea(cTab)
	dbSetOrder( 1 )
	

		
	if (cTab == "DXL")
		IF ALLTRIM((cAlias)->STATUSFARDAO) = "EMBENEFICIAMENTO" .or. ALLTRIM((cAlias)->STATUSFARDAO) = "BENEFICIADO"  
			//INDEX =  DXL_FILIAL+DXL_CODIGO+DXL_SAFRA+DXL_PRDTOR+DXL_LJPRO+DXL_FAZ		
			aChaveOff   := {"codFilial","FARDAO","codSafra","codProdutor","codLoja","codFazenda"}
			aCamposOff  := {"codFilial","FARDAO","PERCENTUAL" , "STATUSFARDAO" ,"codFazenda","codProdutor","codSafra","codVariedade","CONJUNTO",""}
			aCampos	 := {"DXL_FILIAL","DXL_CODIGO", "DXL_RDMTO" , "DXL_STATUS"  ,"DXL_FAZ","DXL_PRDTOR","DXL_SAFRA","DXL_CODVAR","DXL_CODCNJ","DXL_DTBEN"}
			Valid := .T.
			cAliasBenef := DtBenefiFardo(cAlias)
			dbSelectArea(cTab)
			dbSetOrder( 1 )
		ENDIF						
	else 
		//INDEX = DXI_FILIAL+DXI_SAFRA+DXI_ETIQ
		aChaveOff := {"codFilial","CODSAFRA","ETIQUETA"}
		aCamposOff  := {"codFilial","CODSAFRA","FARDO","CONSTELADO","DATA","ETIQUETA","PESOBRUTO","PESOLIQUIDO","FARDAO_FARDAO","CONJUNTO_COD","PRENSA","PRODUTO","CODVARIEDADE","CODPRODUTOR","CODLOJA","CODFAZENDA","HORA","TURNO_COD"}		
		aCampos	 := {"DXI_FILIAL","DXI_SAFRA","DXI_CODIGO","DXI_COSTEL","DXI_DATA","DXI_ETIQ","DXI_PSBRUT","DXI_PSLIQU","DXI_FARDAO","DXI_CODCNJ","DXI_PRENSA","DXI_CODPRO","DXI_CODVAR","DXI_PRDTOR","DXI_LJPRO","DXI_FAZ","DXI_HORA","DXI_CODTUR"}
		Valid := .T.									
	endif
		if Valid
			cChave := (cTab)->(IndexKey())
	aChave := StrTokArr(cChave,"+")
	
	nDifPsLqu 	:= 0
	lUpdate	:= .F.

	
	For nY := 1 To (Len(aChave))
		cSeek += PadR( (cAlias)->&(aChaveOff[nY]),TamSx3((aChave[nY]))[1])
	Next nY


	If DbSeek(cSeek)
		lUpdate := .T.
		RecLock(cTab,.F.)
	Else
		IF (cTab <> "DXL") 
			RecLock(cTab,.T.)
		else 
			Return(.T.)
		endif	
	EndIf
			
	For nX:= 1 To Len(aCampos)
	        
		if ((aCampos[nX]) ==  "DXL_DTBEN")										
				If !(cAliasBenef)->(Bof()) .And. !(cAliasBenef)->(Eof())
					vVetRet := ARGULTMDHCALE(sTod((cAliasBenef)->DXI_DATA) ,(cAliasBenef)->DXI_CODTUR)
					cHoraIT := vVetRet[2]
					dDataTu := If( (cAliasBenef)->DXI_HORA < cHoraIT, sTod((cAliasBenef)->DXI_DATA)-1,sTod((cAliasBenef)->DXI_DATA) )						
					Replace &("DXL_DTBEN")  With dDataTu				
					Replace &("DXL_CODTUR") With (cAliasBenef)->&("DXI_CODTUR")						
				endif		        
			Elseif  Valtype(&(aCampos[nX])) == "D" .And. ValType((cAlias)->&(aCamposOff[nX])) == "C"
				Replace &(aCampos[nX]) With sTod((cAlias)->&(aCamposOff[nX]))
			Elseif ((aCamposOff[nX]) ==  "CONSTELADO")					
				Replace &(aCampos[nX]) With Iif((cAlias)->&(aCamposOff[nX]) == 0,"1","2")		
			Elseif ((aCamposOff[nX]) ==  "STATUSFARDAO")				
				DO case
				case (AllTrim((cAlias)->&(aCamposOff[nX])) == "PREVISTO")				
					cStatusFardao := "1"	
				case (AllTrim((cAlias)->&(aCamposOff[nX])) == "EMROMANEIO")				
					cStatusFardao := "2"	
				case (AllTrim((cAlias)->&(aCamposOff[nX])) == "DISPONIVEL")				
					cStatusFardao := "3"										
				case ( AllTrim((cAlias)->&(aCamposOff[nX])) == "EMBENEFICIAMENTO")
					cStatusFardao := "4"
				case (AllTrim((cAlias)->&(aCamposOff[nX])) == "BENEFICIADO") 	
					cStatusFardao := "5"
				EndCase			
				Replace &(aCampos[nX]) With cStatusFardao
			else
				Replace &(aCampos[nX]) With (cAlias)->&(aCamposOff[nX])
			EndIf
		Next nX
	Endif
	
	Conout("Atualizando  dados do  "+cTab+" , " + cBDon )	    	    
	MsUnlock()
	
	RestArea(aArea)
		
Return(.T.)

/****
**
** Função para o carregamento dos registros da base ONLINE
**
****/
Static Function DtBenefiFardo(cAlias)
	Local cQry		  := ""
	Local cAliasQry := ""
	local ncount := 0 
	TCSETCONN(_ConnProtheus)
	
	cAliasQry:= GetNextAlias( )
	
	//Seleciona os registros que ainda não foram sincronizados
	cQry := "SELECT MIN(DXI.DXI_DATA) DXI_DATA,MIN(DXI.DXI_HORA) DXI_HORA,  DXI_CODTUR  FROM "
	cQry += RetSqlName("DXI") +" DXI "
	cQry += " WHERE DXI_FILIAL = '"+xFilial("DXI")+"'"
	cQry += " AND D_E_L_E_T_ <> '*' and DXI_FARDAO = '"+Alltrim((cAlias)->&("FARDAO"))+"'"
	cQry += "group by DXI.DXI_DATA, DXI.DXI_HORA, DXI_CODTUR"
	cQry += "order by MIN(DXI.DXI_DATA), MIN(DXI.DXI_HORA) "
	cQry := ChangeQuery( cQry )
	
	dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .T., .T. )	
	DbGoTop()	
		
Return(cAliasQry)


/*	/**-------------------------------------------------------------------**/

/***
**
** Função para a gravação dos registros na base OFFLINE
**
**/

Static Function AGRUpdateOff (cAlias, cTab, _ConnProtheus, _ConnOffline)
	Local aArea 	      	:= GetArea()
	Local nSql          	:= 0
	Local cStatusFardao 	:= ""	
	Local NomeEmpresa 	:= FWEmpName(cEmpAnt)
	Local lRetorno       := .t.
	Local cOperacao		:= ""	
	Local cStatement 		:= ""
	If cTab == "DXE"
		cDXFAlias := AGRDXFLoadBaseOn("DXF",(cAlias)->DXE_CODIGO)			
		cDXCAlias := AGRDXCLoadBaseOn("DXC",(cAlias)->DXE_CODIGO)
		cProdAlias := AGRRecNOSB1LoadBaseOn("SB1",(cAlias)->DXE_CODPRO)
		If !(AGRFindOff("conjunto"," WHERE codConjunto = '" + cValToChar((cAlias)->DXE_CODIGO) + "'"	 ))
			cOperacao := "I"
			cStatement := "INSERT INTO conjunto(codFilial,codConjunto,codSAI,codUBA,descricao,empresa,percentualDeRendimento,pesoAdicional,pesoMaximo,pesoMinimo,codProduto)
			cStatement += "VALUES ("
			cStatement += "'" + cValToChar((cAlias)->DXE_FILIAL)  	+ "',"
			cStatement += "'" + cValToChar((cAlias)->DXE_CODIGO)  	+ "',"
			cStatement += "'" + cValToChar((cAlias)->DXE_CODSAI)  	+ "',"
			cStatement += "'" + cValToChar((cAlias)->DXE_UBA)     	+ "',"
			cStatement += "'" + cValToChar((cAlias)->DXE_DESCRI) 	+ "',"
			cStatement += "'" + cValToChar(NomeEmpresa)			  	+ "',"		
			cStatement += "'" + cValToChar((cDXCAlias)->DXC_PERC) 	+ "',"
			cStatement += "'" + cValToChar((cAlias)->DXE_PSBAL)    + "',"
			cStatement += "'" + cValToChar((cAlias)->DXE_PSMAX) 	+ "',"
			cStatement += "'" + cValToChar((cAlias)->DXE_PSMIN)    + "',"
			cStatement += "'" + cValToChar((cAlias)->DXE_CODPRO) 	+ "')"		
		else	
			cOperacao := "U"
			cStatement := "UPDATE conjunto SET "
			cStatement += "codSai = '" + cValToChar((cAlias)->DXE_CODSAI) + "',"
			cStatement += "codUBA = '" + cValToChar((cAlias)->DXE_UBA) + "',"
			cStatement += "descricao = '" + cValToChar((cAlias)->DXE_DESCRI) + "',"
			cStatement += "empresa = '" + cValToChar(NomeEmpresa) + "',"				
			cStatement += "pesoAdicional = '" +cValToChar((cAlias)->DXE_PSBAL) + "',"
			cStatement += "percentualDeRendimento = '" + cValToChar((cDXCAlias)->DXC_PERC) + "',"
			cStatement += "codProduto = '" + cValToChar((cAlias)->DXE_CODPRO) + "'"
			cStatement += " WHERE codConjunto = '" + cValToChar((cAlias)->DXE_CODIGO) + "'"		

		endif
			
		nSql := TcSqlExec(cStatement)			
		If nSql < 0
				lRetorno := .f.
				Conout(TcSqlERROR())
		elseIf cOperacao =  "U"
			Conout("Atualizando dados da tabela Conjunto. - Banco: "+cBDOff+" Registro: "+ cValToChar((cAlias)->DXE_CODIGO))
		elseIf cOperacao =  "I"	
			Conout("Inserindo dados na tabela Conjunto. - Banco: "+cBDOff+" Registro: "+ cValToChar((cAlias)->DXE_CODIGO))			
		endif
													
	Endif
		
	If cTab == "NN2"
		If !(AGRFindOff("fazenda"," WHERE CodFazenda = '" + cValToChar((cAlias)->NN2_CODIGO) + "'"	 ))
			cOperacao := "I"
			cStatement := "INSERT INTO fazenda VALUES ("
			cStatement += "'" + cValToChar((cAlias)->NN2_CODIGO) + "',"
			cStatement += "'" + CVALTOCHAR((CALIAS)->NN2_FILIAL)  + "',"
			cStatement += "'" + cValToChar((cAlias)->NN2_NOME) + "')"			
		else	
			cOperacao := "U"    
			cStatement := "UPDATE fazenda SET "
			cStatement += "descricao = ' " + cValToChar((cAlias)->NN2_NOME) + "'"
			cStatement += "WHERE codFazenda = '" + cValToChar((cAlias)->NN2_CODIGO) +"'"
		endif
		
		nSql := TcSqlExec(cStatement)			
		If nSql < 0
				lRetorno := .f.
				Conout(TcSqlERROR())
		elseIf cOperacao =  "U"
			Conout("Atualizando dados da tabela Fazenda. - Banco: "+cBDOff+" Registro: "+ cValToChar((cAlias)->NN2_CODIGO))
		elseIf cOperacao =  "I"	
			Conout("Inserindo dados na tabela Fazenda. - Banco: "+cBDOff+" Registro: "+ cValToChar((cAlias)->NN2_CODIGO))
		Endif				
	Endif


	If cTab == "SH7"	
		If !(AGRFindOff("turno"," WHERE codturno = '" + cValToChar((cAlias)->H7_CODIGO) + "'"	 ))
			cOperacao := "I"
			cStatement := "INSERT INTO turno VALUES ("
			cStatement += "'" + cValToChar((cAlias)->H7_CODIGO) + "',"
			cStatement += "'" + cValToChar((cAlias)->H7_DESCRI) + "')"
	    else 
	    	cOperacao := "U"  
			cStatement := "UPDATE turno SET "
			cStatement += "descricao = ' " + cValToChar((cAlias)->H7_DESCRI) + "'"
			cStatement += "WHERE codTurno = '" + cValToChar((cAlias)->H7_CODIGO) +"'"
		endif 
		
		nSql := TcSqlExec(cStatement)			
		If nSql < 0
				lRetorno := .f.
				Conout(TcSqlERROR())
		elseIf cOperacao =  "U"
			Conout("Atualizando dados da tabela Turno. - Banco: "+cBDOff+" Registro: "+ cValToChar((cAlias)->H7_CODIGO))	
		elseIf cOperacao =  "I"	
			 Conout("Inserindo dados na tabela Turno. - Banco: "+cBDOff+" Registro: "+ cValToChar((cAlias)->H7_CODIGO))	
		Endif					
	Endif
	
	If cTab == "NN1"
		If !(AGRFindOff("safra"," WHERE codsafra = '" + cValToChar((cAlias)->NN1_ANO+(cAlias)->NN1_SEQ) + "'"	 ))		
			cOperacao := "I"  
			cStatement := "INSERT INTO safra VALUES ("
			cStatement += "'" + cValToChar((cAlias)->NN1_ANO+(cAlias)->NN1_SEQ) + "',"
			cStatement += "'" + cValToChar((cAlias)->NN1_FILIAL)  + "',"		
			cStatement += "'" + cValToChar((cAlias)->NN1_DESCRI) + "')"	
		else
			cOperacao := "U"  
			cStatement := "UPDATE safra SET "
			cStatement += "descricao = ' " + cValToChar((cAlias)->NN1_DESCRI) + "'"
			cStatement += "WHERE codSafra = '" + cValToChar((cAlias)->NN1_ANO+(cAlias)->NN1_SEQ) +"'"	
		endif
		
		nSql := TcSqlExec(cStatement)			
		If nSql < 0
				lRetorno := .f.
				Conout(TcSqlERROR())
		elseIf cOperacao =  "U"
			Conout("Atualizando dados da tabela Safra. - Banco: "+cBDOff+" Registro: "+ cValToChar((cAlias)->NN1_ANO+(cAlias)->NN1_SEQ))	
		elseIf cOperacao =  "I"	
			 Conout("Inserindo dados na tabela Safra. - Banco: "+cBDOff+" Registro: "+ cValToChar((cAlias)->NN1_ANO+(cAlias)->NN1_SEQ))		
		Endif	  	
	Endif
	
	
	If cTab == "NNV"
		If !(AGRFindOff("variedade"," WHERE codvariedade = '" + cValToChar((cAlias)->NNV_CODIGO)+ "'"	 ))		
			cOperacao := "I"  
			cStatement := "INSERT INTO variedade VALUES ("
			cStatement += "'" + cValToChar((cAlias)->NNV_CODIGO) + "',"
			cStatement += "'" + cValToChar((cAlias)->NNV_FILIAL)  + "',"
			cStatement += "'" + cValToChar((cAlias)->NNV_DESCRI) + "')"
		else
			cOperacao := "U"  	
			cStatement := "UPDATE variedade SET "
			cStatement += "descricao = ' " + cValToChar((cAlias)->NNV_DESCRI) + "'"
			cStatement += "WHERE codVariedade = '" + cValToChar((cAlias)->NNV_CODIGO) +"'"
		endif
		
		nSql := TcSqlExec(cStatement)			
		If nSql < 0
				lRetorno := .f.
				Conout(TcSqlERROR())
		elseIf cOperacao =  "U"
			Conout("Atualizando dados da tabela Variedade. - Banco: "+cBDOff+" Registro: "+ cValToChar((cAlias)->NNV_CODIGO))
		elseIf cOperacao =  "I"	
			 Conout("Inserindo dados na tabela Variedade. - Banco: "+cBDOff+" Registro: "+ cValToChar((cAlias)->NNV_CODIGO))			
		Endif				
	Endif
		
	If cTab == "SB1"
		If !(AGRFindOff("produto"," WHERE codproduto= '" + cValToChar((cAlias)->B1_COD)+ "'"	 ))		
			cOperacao := "I"  			
			cStatement := "INSERT INTO produto VALUES ("		
			cStatement += "'" + cValToChar((cAlias)->B1_COD) + "',"
			cStatement += "'" + cValToChar((cAlias)->B1_FILIAL)  + "',"		
			cStatement += "'" + cValToChar((cAlias)->B1_DESC) + "')"
		else
			cOperacao := "U"  		
			cStatement := "UPDATE produto SET "
			cStatement += "descricao = '" + cValToChar((cAlias)->B1_DESC) + "'"	
			cStatement += "WHERE codProduto = '" + cValToChar((cAlias)->B1_COD) + "'"
		endif	
		
		nSql := TcSqlExec(cStatement)			
		If nSql < 0
				lRetorno := .f.
				Conout(TcSqlERROR())
		elseIf cOperacao =  "U"
			Conout("Atualizando dados da tabela Produto. - Banco: "+cBDOff+" Registro: "+ cValToChar((cAlias)->B1_COD))
		elseIf cOperacao =  "I"	
			 Conout("Inserindo dados na tabela Produto. - Banco: "+cBDOff+" Registro: "+ cValToChar((cAlias)->B1_COD))	
		Endif	
	Endif
	
	If cTab == "DX8"	
		If !(AGRFindOff("produtor"," WHERE codprodutor= '" + cValToChar((cAlias)->DX8_CODIGO)+ "' AND codLoja = '" + cValToChar((cAlias)->DX8_LOJA) + "'" ))	
			cOperacao := "I" 				
			cStatement := "INSERT INTO produtor (codFilial,codLoja,codProdutor,cidadeProdutor,descricao)"	
			cStatement += "VALUES ("
			cStatement += "'" + ALLTRIM(cFilAnt)  + "',"	//pega a filial logada
			cStatement += "'" + cValToChar((cAlias)->DX8_LOJA) + "',"
			cStatement += "'" + cValToChar((cAlias)->DX8_CODIGO) + "',"
			cStatement += "'" + AllTrim(cValToChar((cAlias)->CC2_MUN))  +"-"+ AllTrim(cValToChar((cAlias)->CC2_EST))  + "',"  //CIDADE DO PRODUTOR		
			cStatement += "'" + cValToChar((cAlias)->DX8_NOME) + "')"
		else
			cOperacao := "U"  		
			cStatement := "UPDATE produtor SET "
			cStatement += "descricao = '" + AllTrim(cValToChar((cAlias)->DX8_NOME)) + "',"
			cStatement += "cidadeprodutor =  '" + AllTrim(cValToChar((cAlias)->CC2_MUN))  +"-"+ AllTrim(cValToChar((cAlias)->CC2_EST))  + "' "
			cStatement += "WHERE codProdutor = '" + cValToChar((cAlias)->DX8_CODIGO) + "'"
			cStatement += "  and codLoja     = '" + cValToChar((cAlias)->DX8_LOJA) + "'"
			cStatement += "  and codFilial   = '" + ALLTRIM(cFilAnt)  + "'"	 
		endif
		
		nSql := TcSqlExec(cStatement)			
		If nSql < 0
				lRetorno := .f.
				Conout(TcSqlERROR())
		elseIf cOperacao =  "U"
			Conout("Atualizando dados da tabela Produtor. - Banco: "+cBDOff+" Registro: "+ cValToChar((cAlias)->DX8_CODIGO)+" - "+ cValToChar((cAlias)->DX8_LOJA))
		elseIf cOperacao =  "I"	
			 Conout("Inserindo dados na tabela Produtor. - Banco: "+cBDOff+" Registro: "+ cValToChar((cAlias)->DX8_CODIGO)+" - "+ cValToChar((cAlias)->DX8_LOJA))
		Endif	
	Endif
				
	If cTab == "DX6"
		If PswSeek((cAlias)->DX6_CODUSU)
			aUser := PswRet()
		endif
		If !(AGRFindOff("balancadousuario"," WHERE codUsuario= '" +  ALLTRIM(cValToChar((cAlias)->DX6_CODUSU)) + "' and codbalanca = '" + ALLTRIM(cValToChar((cAlias)->DX6_CODBAL))+ "'"	 ))
			If !(AGRFindOff("usuario"," WHERE codUsuario = '" + cValToChar((cAlias)->DX6_CODUSU) + "'"	 ))	
				cOperacao := "I" 			
				cStatement := "INSERT INTO usuario (codFilial,codUsuario,login) VALUES ("
				cStatement += "'" + cValToChar((cAlias)->DX6_FILIAL)  + "',"
				cStatement += "'" + cValToChar((cAlias)->DX6_CODUSU) + "',"
				cStatement += "'" + UsrRetName(cValToChar((cAlias)->DX6_CODUSU)) + "')"
				PswOrder(1)		
				nSql := TcSqlExec(cStatement)			
				If nSql < 0
						lRetorno := .f.
						Conout(TcSqlERROR())
				elseIf cOperacao =  "U"
					Conout("Atualizando dados na tabela Usuario. - Banco: "+cBDOff+" Registro: "+USRRETNAME(cValToChar((cAlias)->DX6_CODUSU))+" - balança :"+ ALLTRIM(cValToChar((cAlias)->DX5_DESCRI)))
				elseIf cOperacao =  "I"	
					 Conout("Inserindo dados na tabela Usuario. - Banco: "+cBDOff+" Registro: "+USRRETNAME(cValToChar((cAlias)->DX6_CODUSU))+" - balança :"+ ALLTRIM(cValToChar((cAlias)->DX5_DESCRI)))
				Endif	
				
			endif
			If lRetorno =  .T.
				cOperacao := "I" 		
				cStatement := "INSERT INTO balancadousuario(baudrate,codfilial,codbalanca,databits,descricao,flowcontrolmode,marca,"
				cStatement += "modalidade,modelo,parity,porta,status,stopbits,timeout,codUsuario)"
				cStatement += "VALUES ("
				cStatement += "'" + ALLTRIM(cValToChar((cAlias)->DX5_TIPVEL)) + "',"
				cStatement += "'" + ALLTRIM(cValToChar((cAlias)->DX6_FILIAL)) + "',"
				cStatement += "'" + ALLTRIM(cValToChar((cAlias)->DX6_CODBAL)) + "',"	
				cStatement += "'" + ALLTRIM(cValToChar((cAlias)->DX5_NBITDA)) + "',"
				cStatement += "'" + ALLTRIM(cValToChar((cAlias)->DX5_DESCRI)) + "',"
				cStatement += "'" + ALLTRIM(cValToChar((cAlias)->DX5_CONFLU)) + "',"
				cStatement += "'" + ALLTRIM(cValToChar((cAlias)->DX5_MARCA)) + "',"
				cStatement += "'" + ALLTRIM(cValToChar((cAlias)->DX6_MODAL)) + "',"
				cStatement += "'" + ALLTRIM(cValToChar((cAlias)->DX5_MODELO)) + "',"
				cStatement += "'" + ALLTRIM(cValToChar((cAlias)->DX5_TIPPAR)) + "',"
				cStatement += "'" + ALLTRIM(cValToChar((cAlias)->DX5_TIPPOR)) + "',"
				cStatement += "'" + ALLTRIM(cValToChar((cAlias)->DX5_STATUS)) + "',"
				cStatement += "'" + ALLTRIM(cValToChar((cAlias)->DX5_NBITPA)) + "',"
				cStatement += "'" + ALLTRIM(cValToChar((cAlias)->DX5_TIMOUT)) + "',"
				cStatement += "'" + ALLTRIM(cValToChar((cAlias)->DX6_CODUSU)) + "')"
			endif	
					
		else
			Operacao := "U" 
			cStatement := "UPDATE balancadousuario SET "
			cStatement += "baudrate  = '" 			+ ALLTRIM(cValToChar((cAlias)->DX5_TIPVEL)) + "',"
			cStatement += "databits  = '" 			+ ALLTRIM(cValToChar((cAlias)->DX5_NBITDA)) + "',"
			cStatement += "descricao  = '" 			+ ALLTRIM(cValToChar((cAlias)->DX5_DESCRI)) + "',"
			cStatement += "flowcontrolmode  = '" 	+ ALLTRIM(cValToChar((cAlias)->DX5_CONFLU)) + "',"
			cStatement += "marca  = '" 				+ ALLTRIM(cValToChar((cAlias)->DX5_MARCA)) + "',"
			cStatement += "modalidade  = '" 		+ ALLTRIM(cValToChar((cAlias)->DX6_MODAL)) + "',"
			cStatement += "modelo  = '" 			+ ALLTRIM(cValToChar((cAlias)->DX5_MODELO)) + "',"
			cStatement += "parity  = '" 			+ ALLTRIM(cValToChar((cAlias)->DX5_TIPPAR)) + "',"
			cStatement += "porta  = '" 				+ ALLTRIM(cValToChar((cAlias)->DX5_TIPPOR)) + "',"
			cStatement += "status  = '" 			+ ALLTRIM(cValToChar((cAlias)->DX5_STATUS)) + "',"
			cStatement += "stopbits  = '" 			+ ALLTRIM(cValToChar((cAlias)->DX5_NBITPA)) + "',"
			cStatement += "timeout  = '" 			+ ALLTRIM(cValToChar((cAlias)->DX5_TIMOUT)) + "' "
			cStatement += "where  codUsuario = '"	+ ALLTRIM(cValToChar((cAlias)->DX6_CODUSU)) + "' and codbalanca = '" + ALLTRIM(cValToChar((cAlias)->DX6_CODBAL)) + "'"			
		Endif
		
		if !Empty(cStatement)
			nSql := TcSqlExec(cStatement)			
			If nSql < 0
					lRetorno := .f.
					Conout(TcSqlERROR())
			elseIf cOperacao =  "U"
				Conout("Atualizando dados na tabela Balancadousuario. - Banco: "+cBDOff+" Registro: "+USRRETNAME(cValToChar((cAlias)->DX6_CODUSU))+" - balança :"+ ALLTRIM(cValToChar((cAlias)->DX5_DESCRI)))
			elseIf cOperacao =  "I"	
				 Conout("Inserindo dados na tabela Balancadousuario. - Banco: "+cBDOff+" Registro: "+USRRETNAME(cValToChar((cAlias)->DX6_CODUSU))+" - balança :"+ ALLTRIM(cValToChar((cAlias)->DX5_DESCRI)))
			Endif	
		endif			
	Endif		
		
			
	If cTab == "DXL"
		cStatusFardao := ""
		DO case
			case (cAlias)->DXL_STATUS == "1"
				cStatusFardao := "PREVISTO"		
			case (cAlias)->DXL_STATUS == "2"
				cStatusFardao := "EMROMANEIO"		
			case (cAlias)->DXL_STATUS == "3"
				cStatusFardao := "DISPONIVEL"		
			case (cAlias)->DXL_STATUS == "4"
				cStatusFardao := "EMBENEFICIAMENTO"
			case (cAlias)->DXL_STATUS == "5" 	
				cStatusFardao := "BENEFICIADO"
		EndCase

		If !(AGRFindOff("fardao"," WHERE FARDAO = '" +  cValToChar((cAlias)->DXL_CODIGO)+ "'"	 ))
			cOperacao := "I" 	
			cStatement := "INSERT INTO fardao(codFilial,FARDAO,PERCENTUAL, PESOLIQUIDO, PESOLIQUIDOFARDOS, QTD_FARDOS, STATUSFARDAO, "
			cStatement += "codFazenda,codProduto, codProdutor, codSafra, codVariedade, pesoPrevisto, codLoja ) " 
			cStatement += "VALUES ("
			cStatement += "'" + cValToChar( (cAlias)->DXL_FILIAL) + "',"  //filial		
			cStatement += "'" + cValToChar( (cAlias)->DXL_CODIGO) + "',"  //fardao
			cStatement += "'" + cValToChar( (cAlias)->DXL_RDMTO)  + "',"  //percentual
			cStatement += "'" + cValToChar( (cAlias)->DXL_PSLIQU) + "',"  //peso liquido
			cStatement += "'0',"                                          //qtd fardos -> no inicio ainda não tem fardos beneficiados
			cStatement += "'0',"                                          //Peso liquidos dos fardos -> no inicio ainda não tem fardos beneficiados
			cStatement += "'" + cStatusFardao + "',"  					    //status
			cStatement += "'" + cValToChar((cAlias)->DXL_FAZ)    + "',"    //fazenda
			cStatement += "'" + cValToChar((cAlias)->DXL_CODPRO) + "',"   //produto
			cStatement += "'" + cValToChar((cAlias)->DXL_PRDTOR) + "',"   //produtor
			cStatement += "'" + cValToChar((cAlias)->DXL_SAFRA)  + "',"   //safra		
			cStatement += "'" + cValToChar((cAlias)->DXL_CODVAR) + "',"   //variedade
			cStatement += "'" + cValToChar((cAlias)->DXL_PSESTI) + "',"   //Peso Previsto
			cStatement += "'" + cValToChar((cAlias)->DXL_LJPRO)  + "')"   //loja
		else 
			cOperacao := "U"
			cStatement := "UPDATE fardao SET "
			cStatement +="PERCENTUAL='"+cValToChar( (cAlias)->DXL_RDMTO)+"',"									
			cStatement +="PESOLIQUIDO='"+cValToChar( (cAlias)->DXL_PSLIQU)+"',"
			cStatement +="pesoPrevisto='"+cValToChar( (cAlias)->DXL_PSESTI)+"',"
			cStatement +="STATUSFARDAO='"+cStatusFardao+"' "
			cStatement += "WHERE FARDAO = '" + cValToChar((cAlias)->DXL_CODIGO) + "'"				
			cStatement += " AND STATUSFARDAO in ('PREVISTO','EMROMANEIO')"				
		endif
		
		nSql := TcSqlExec(cStatement)			
		If nSql < 0
				lRetorno := .f.
				Conout(TcSqlERROR())
		elseIf cOperacao =  "U"
			Conout("Atualizando dados da tabela Fardao. - Banco: "+cBDOff+" Registro: "+ cValToChar( (cAlias)->DXL_CODIGO))		
		elseIf cOperacao =  "I"	
			Conout("Inserindo dados na tabela Fardao. - Banco: "+cBDOff+" Registro: "+ cValToChar( (cAlias)->DXL_CODIGO))	
		Endif					
	Endif
	
	RestArea(aArea)
Return(lRetorno)

Static Function AGRFindOff(cTab,cwhere)
	Local aArea 	    := GetArea()
	Local cQry		  := ""
	Local cAliasQry := ""
	Local lFind	  := .F.
	TCSETCONN(_ConnOffline)	
	cAliasQry:= GetNextAlias( )
	cQry := " Select * from "+cTab+" "+cwhere
	cQry := ChangeQuery( cQry )
	dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .F., .T. )
	DbGoTop()
	
	if (cAliasQry)->(!Eof())
		lFind := .T.
	else 
		lFind := .F.
	endif		
	(cAliasQry)->(DbCloseArea())
RestArea(aArea)	
Return(lFind)

/*/{Protheus.doc} AGRA780 Integração de Dados Online<->UBA Offline
Cria Perguntas
@author: Joaquim Burjack
@since: 03/06/2014
@Uso: UBA
/*/
	
Static Function AjustaSX1() 
//(< cGrupo>, < cOrdem>, < cPergunt>      ,		 < cPergSpa>	  , 			< cPergEng>       , 		< cVar>, < cTipo>, < nTamanho>, [ nDecimal], [ nPreSel], < cGSC>, [ cValid], [ cF3]    ,[ cGrpSXG], [ cPyme], < cVar01>, [ cDef01], [ cDefSpa1], [ cDefEng1], [ cCnt01], [ cDef02], [ cDefSpa2], [ cDefEng2], [ cDef03], [ cDefSpa3], [ cDefEng3], [ cDef04], [ cDefSpa4], [ cDefEng4], [ cDef05], [ cDefSpa5], [ cDefEng5], [ aHelpPor]				      ,					 [ aHelpEng], [ aHelpSpa], [ cHelp])
PutSx1("AGRA780","01"      ,"Banco Online?"				,"Banco Online"				,"Banco Online"				,"mv_ch1","C"      ,99           ,0           ,0          ,"G"     ,""        ,"" 		,""        ,""       ,"mv_par01",     ""        ,""          ,""        ,""        ,""          ,""          ,""        ,""          ,""          ,""          ,""        ,""          ,""          ,""        ,""          ,""    ,{"Banco de Dados Protheus Online." 					 }, ""       ,""      ,		  )
PutSx1("AGRA780","02"      ,"Ip BD Online?" 				,"Ip BD Online"				,"Ip BD Online"				,"mv_ch2","C"      ,99           ,0           ,0          ,"G"     ,""        ,"" 		,""        ,""       ,"mv_par02",     ""        ,""          ,""        ,""        ,""          ,""          ,""        ,""          ,""          ,""          ,""        ,""          ,""          ,""        ,""          ,""    ,{"Endereço IP do Banco de Dados Protheus Online."  }  , ""       ,""      ,		  )
PutSx1("AGRA780","03"      ,"Banco Offline?"				,"Banco Offline"				,"Banco Offline"				,"mv_ch3","C"      ,99           ,0           ,0          ,"G"     ,""        ,"" 		,""        ,""       ,"mv_par03",     ""        ,""          ,""        ,""        ,""          ,""          ,""        ,""          ,""          ,""          ,""        ,""          ,""          ,""        ,""          ,""    ,{"Banco de Dados UBA Offline." 						 }, ""       ,""      ,		  )
PutSx1("AGRA780","04"      ,"Ip BD Offline?"				,"Ip BD Offline"				,"Ip BD Offline"				,"mv_ch4","C"      ,99           ,0           ,0          ,"G"     ,""        ,"" 		,""        ,""       ,"mv_par04",     ""        ,""          ,""        ,""        ,""          ,""          ,""        ,""          ,""          ,""          ,""        ,""          ,""          ,""        ,""          ,""    ,{"Endereço IP doBanco de Dados UBA Offline." 		 }, ""       ,""      ,		  )
PutSx1("AGRA780","05"      ,"Unidade Beneficiamento"  	,"Unidade Beneficiamento"	,"Unidade Beneficiamento"   ,"mv_ch5","C"      ,99           ,0           ,0          ,"G"     ,""        ,"DX3" 	,""        ,""   	    ,"mv_par05",     ""        ,""          ,""        ,""        ,""          ,""          ,""        ,""          ,""          ,""          ,""        ,""          ,""          ,""        ,""          ,""    ,{"Unidade de Beneficiamento." 		 }					  , ""       ,""      ,		  )
Return .T.