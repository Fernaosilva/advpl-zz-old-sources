#INCLUDE "PROTHEUS.CH"
#INCLUDE "VDFXFUN.CH"
 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³			ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.			  			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ FNC			 ³  Motivo da Alteracao 					³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcos Perei³01/07/15³PCREQ-5342      ³Inclusao fonte							³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/



//------------------------------------------------------------------------------
/*/{Protheus.doc} VDFINITFUN()
Função executada na entrada do módulo SIGAVDF
@return		.T.
@author	    Fabricio Amaro
@since		11/12/2013
@version	P11.8
/*/
//------------------------------------------------------------------------------
Function VDFINITFUN()
If !fUsaGFP()
	MsgAlert(STR0036) //"Para utilizar o módulo Vida Funcional corretamente, deverá utilizar também o módulo Gestão de Folha Pública (parâmetro MV_SIGAGFP)."
EndIf 
If !CompTabVDF()
	Final(STR0037) //"Realize os ajustes solicitados na tela anterior."
EndIf
Return Nil


//------------------------------------------------------------------------------
/*/{Protheus.doc} CompTabVDF()
Função que compara o compartilhamento das tabelas
@return		lRet
@author	    Fabricio Amaro
@since		11/12/2013
@version	P11.8
/*/
//------------------------------------------------------------------------------
Function CompTabVDF()
	Local cEnt		:= chr(13) + chr(10)
	Local i 		:= 0
	Local x 		:= 0
	Local aTabs 	:= {'REW','REV','RI7','REX','REY','REZ','RI5','RI6'}
	Local aComp		:= {}
	Local cTabs		:= ''
	Local lDiverg 	:= .f.
	Local aArea		:= GetArea()
	Local lRet		:= .t.

	dbSelectArea("SX2")
	dbSetOrder(1)

	For i := 1 to Len(aTabs)
		dbSeek(aTabs[i])
		cComp := SX2->X2_MODO + '-' + SX2->X2_MODOUN + '-' + SX2->X2_MODOEMP
		aadd(aComp,{aTabs[i],cComp})
		If !lDiverg .and. i > 1 .and. cComp <> aComp[i-1,2]
			lDiverg := .t.
		EndIf
	Next i
	
	If lDiverg
		For x := 1 To Len(aComp)
			cTabs += aComp[x,1] + " - " + aComp[x,2] + cEnt
		Next x
		MsgAlert( STR0019 + cEnt + cEnt; 			//'As tabelas abaixo devem estar todas com o mesmo Compartilhamento.'
		 + cTabs + cEnt + cEnt + STR0020, STR0021 ) //'Avise o Administrador do sistema'###'Compartilhamentos'
		lRet := .f.
	EndIf	
	
	aTabs 	:= {'SRJ','SQ3'}
	lDiverg := .f.
	cTabs	:= ''
	aComp 	:= {}
	For i := 1 to Len(aTabs)
		dbSeek(aTabs[i])
		cComp := SX2->X2_MODO + '-' + SX2->X2_MODOUN + '-' + SX2->X2_MODOEMP
		aadd(aComp,{aTabs[i],cComp})
		If !lDiverg .and. i > 1 .and. cComp <> aComp[i-1,2]
			lDiverg := .t.
		EndIf
	Next i
	
	If lDiverg
		For x := 1 To Len(aComp)
			cTabs += aComp[x,1] + " - " + aComp[x,2] + cEnt
		Next x
		MsgAlert( STR0019 + cEnt + cEnt; 			//'As tabelas abaixo devem estar todas com o mesmo Compartilhamento.'
		 + cTabs + cEnt + cEnt + STR0020, STR0021 ) //'Avise o Administrador do sistema'###'Compartilhamentos'
		lRet := .f.
	EndIf	
	
RestArea(aArea)

Return(lRet)


//------------------------------------------------------------------------------
/*/{Protheus.doc} FPD_S106()
Codição do Gatilho FSALDODIA para ativar seu disparo.
@sample                      
@param		aParametro - Função
@return		L
@author	    Everson S P	Junior		
@since		28/08/2013
@version	P11.8
/*/
//------------------------------------------------------------------------------
Function FPD_S106()
Local lRet   := .F.
Local nX     := 0
Local oModel 
Local oMdlRIA
Local cPD    
Local dDTBAS     
Local dDTFIM     

If !IsInCallStack("gp051Mnt")
	oModel := FWModelActive()
	oMdlRIA:= oModel:GetModel('RIADETAIL')
	cPD    := oModel:GetValue('SRFDETAIL', 'RF_PD')
	dDTBAS := oModel:GetValue('SRFDETAIL', 'RF_DATABAS')    
	dDTFIM := oModel:GetValue('SRFDETAIL', 'RF_DATAFIM')    
	
	
	If ALLTRIM(cPD) == AllTRIM(FDESCRCC("S106",cPD,057,003,057,003))
		If !Empty(dDTBAS) .AND. !Empty(dDTFIM)
			lRet := .T.
		EndIf	
	EndIf
	If !Empty(dDTBAS)
		For nX:= 1 To oMdlRIA:Length() 
			oMdlRIA:GoLine(nX)
			oModel:SetValue( 'RIADETAIL','RIA_DTINPA',dDTBAS) 	
		Next
	EndIf
EndIf
Return lRet


//------------------------------------------------------------------------------
/*/{Protheus.doc} WHEN_S106()
@sample                      
@param		aParametro - Função
@return		N
@author	    Everson S P	Junior		
@since		16/08/2013
@version	P11.8
/*/
//------------------------------------------------------------------------------
Function WHEN_S106()
Local nInde   := 0
Local lRet   := .T.
Local oModel
Local cPD   

If !IsInCallStack("gp051Mnt")
	oModel := FWModelActive()
	cPD    := oModel:GetValue('SRFDETAIL', 'RF_PD')
	
	nInde:= VAL(AllTRIM(FDESCRCC("S106",cPD,057,003,053,001)))
	
	lRet := IIF(nInde == 1,.T.,.F.)
EndIf

Return lRet


//------------------------------------------------------------------------------
/*/{Protheus.doc} RI6NOMERLC()
Função específica para o Inic. Padrão.
@sample                      
@param		aParametro - cRet
@return		C
@author	    Everson S P	Junior		
@since		10/09/2013
@version	P11.8
/*/
//------------------------------------------------------------------------------
Function RI6NOMERLC()
	cRet  := ''
	
	cRet := Iif(Type('INCLUI') <> 'U' .AND. INCLUI,"",Iif(!Empty(RI6_FILMAT+RI6_MAT),Posicione("SRA",1,RI6->(RI6_FILMAT+RI6_MAT),"RA_NOME"),;
	Posicione("SQG",3,xFilial("SQG")+RI6->RI6_CPF,"QG_NOME")))// Função específica para o Inic. Padrão.
	
Return cRet

                             
//------------------------------------------------------------------------------
/*/{Protheus.doc} VDFTPDOC()
Valida o tipo de documento, de acordo com o fonte que chamou.
@sample                      
@param		aParametro - 	[1] - Nome do Fonte
						  	[2]- Tipo do documento
@return	.T. ou .F.
@author	Nivia Ferreira		
@since		20/09/2013
@version	P11.8
/*/
//------------------------------------------------------------------------------
Function VDFTPDOC(aParametro)

	Local aArea   	:= GetArea() 		   	
	Local cQuery  	:= ''                 	// Variavel da query
	Local xRet		:= .T.    
    Local nZ        := 0
	
	Private lSubsTp 	:= "MSSQL" $ AllTrim( Upper( TcGetDb() ) ) .Or. AllTrim( Upper( TcGetDb() ) ) == 'SYBASE'  

	For nZ := 1 to len(aParametro[2])
		If !(LETTERORNUM(substr(aParametro[2],nZ,1))) //verifica se digitado caracter invalido na classificacao
			MsgInfo(STR0001, '')//"Tipo de Documento invalido."   
		    xRet := .F.
		    exit     
		EndIf
	Next nZ
	
	If xRet
	
		If Select("TRB")>0
		   TRB->( dbCloseArea() )
		Endif      
		
		cQuery  += "SELECT " 
		If lSubsTp
			cQuery  += " DISTINCT (SUBSTRING(RCC.RCC_CONTEU,1,3)) CODIGO,"
			cQuery  += " SUBSTRING(RCC.RCC_CONTEU,4,30) DESCRI "
		Else
			cQuery  += " DISTINCT (SUBSTR(RCC.RCC_CONTEU,1,3)) CODIGO,"
			cQuery  += " SUBSTR(RCC.RCC_CONTEU,4,30) DESCRI "
		EndIf
		cQuery  += " FROM " + RetSqlName( 'RCC' ) + " RCC " 
		cQuery  += " LEFT JOIN " + RetSqlName( 'RCC' ) + " RCC1 ON RCC1.D_E_L_E_T_=' '"
		cQuery  += " AND RCC1.RCC_CODIGO='S101' "  
		IF !Empty(aParametro[1])
			cQuery  += " AND RCC1.RCC_CONTEU LIKE('%"+ aParametro[1] +"%')"
		Endif	
		cQuery  += " WHERE RCC.RCC_CODIGO='S100' "
		cQuery  += " AND RCC.D_E_L_E_T_=' ' "
		If lSubsTp
			cQuery  += " AND SUBSTRING(RCC.RCC_CONTEU,1,3) = SUBSTRING(RCC1.RCC_CONTEU,33,3) "
			cQuery  += " AND SUBSTRING(RCC.RCC_CONTEU,1,3) = '"+ aParametro[2] +"'"
		Else
			cQuery  += " AND SUBSTR(RCC.RCC_CONTEU,1,3) = SUBSTR(RCC1.RCC_CONTEU,33,3) "
		    cQuery  += " AND SUBSTR(RCC.RCC_CONTEU,1,3) = '"+ aParametro[2] +"'"
		EndIf	
		cQuery  += " Order By CODIGO "
		
		If Select("TRB") > 0
			TRB->(DbCloseArea())
		EndIf
		dbUseArea(.T.,"TOPCONN", TCGenQry(,,cQuery),"TRB", .F., .T.)
		dbSelectArea("TRB")
		If TRB->(EOF())
			MsgInfo(STR0001, '')//'Tipo de Documento invalido.'
		    xRet := .F.     
		Endif
		TRB->( dbCloseArea() )
	
	EndIf
		
	RestArea( aArea )
Return (xRet)


//------------------------------------------------------------------------------
/*/{Protheus.doc} VDFCLASSIF()
Valida a classificação, de acordo com o tipo de documento.
@sample                      
@param		aParametro - 	[1]- Nome do Fonte
						  	[2]- Tipo do documento
						  	[3]- Categoria do funcionario
						  	[4]- Tipo da classificação

@return	.T. ou .F.

@author	Nivia Ferreira			
@since		20/09/2013
@version	P11.8
/*/
//------------------------------------------------------------------------------
Function VDFCLASSIF(aParametro)

	Local aArea   	:= GetArea() 		   	
	Local cQuery  	:= ''                 	// Variavel da query
	Local xRet		:= .T.    
	Local nZ        := 0
	
	Private lSubsTp := "MSSQL" $ AllTrim( Upper( TcGetDb() ) ) .Or. AllTrim( Upper( TcGetDb() ) ) == 'SYBASE'
	
	For nZ := 1 to len(aParametro[4])
		If !(LETTERORNUM(substr(aParametro[4],nZ,1))) //verifica se digitado caracter invalido na classificacao
			MsgInfo(STR0002, '')//'Classificação invalida.'
		    xRet := .F.
		    exit     
		EndIf
	Next nZ
	
	If xRet
	
		If Select("TRB")>0
		   TRB->( dbCloseArea() )
		Endif      
		
		cQuery  += "SELECT "
		If lSubsTp
			cQuery  += "DISTINCT (SUBSTRING(RCC.RCC_CONTEU,1,2)) CODIGO,"
			cQuery  += " SUBSTRING(RCC.RCC_CONTEU,3,30) DESCRI "
		Else
			cQuery  += "DISTINCT (SUBSTR(RCC.RCC_CONTEU,1,2)) CODIGO,"	
			cQuery  += " SUBSTR(RCC.RCC_CONTEU,3,30) DESCRI "
		EndIf
		cQuery  += " FROM " + RetSqlName( 'RCC' ) + " RCC " 
		cQuery  += " WHERE RCC.RCC_CODIGO='S101'"
		cQuery  += " AND RCC.D_E_L_E_T_=' '"       
		If aParametro[3]== '1'
		   	If lSubsTp
		   		cQuery  += " AND SUBSTRING(RCC.RCC_CONTEU,36,3) ='"+aParametro[2]+"'"
		   		cQuery  += " AND SUBSTRING(RCC.RCC_CONTEU,01,2) ='"+aParametro[4]+"'"   		    	
		   	Else
		 		cQuery  += " AND SUBSTR(RCC.RCC_CONTEU,36,3) ='"+aParametro[2]+"'"    	  	
		        cQuery  += " AND SUBSTR(RCC.RCC_CONTEU,01,2) ='"+aParametro[4]+"'" 		
		   	EndIf	
		Else	
			If lSubsTp	
				cQuery  += " AND SUBSTRING(RCC.RCC_CONTEU,33,3) ='"+aParametro[2]+"'"    
		        cQuery  += " AND SUBSTRING(RCC.RCC_CONTEU,01,2) ='"+aParametro[4]+"'"		
			Else
				cQuery  += " AND SUBSTR(RCC.RCC_CONTEU,33,3) ='"+aParametro[2]+"'"    		
		        cQuery  += " AND SUBSTR(RCC.RCC_CONTEU,01,2) ='"+aParametro[4]+"'"		
			EndIf
		Endif	
		cQuery  += " AND RCC_CONTEU LIKE('%"+ aParametro[1] +"%')"
		cQuery  += " Order By CODIGO"
		
		If Select("TRB") > 0
			TRB->(DbCloseArea())
		EndIf
		dbUseArea(.T.,"TOPCONN", TCGenQry(,,cQuery),"TRB", .F., .T.)
		dbSelectArea("TRB")
		If TRB->(EOF())
			MsgInfo(STR0002, '')//'Classificação invalida.'
		    xRet := .F.     
		Endif
		TRB->( dbCloseArea() )
	
	EndIf
		
	RestArea( aArea )
Return (xRet)


//------------------------------------------------------------------------------
/*/{Protheus.doc} INIDATPAG()
Inicializador padrao do campo RIA_DATPAG
será gravada respeitando-se a data de corte do mês (hoje, dia 15)
consultando a tabela RCH campo RCH_DCORTE.
@return		cRet
@author	    Everson S P Junior
@since		23/09/2013
@version	P11.8
/*/
//------------------------------------------------------------------------------
/*
Fabricio 20/12/2013
	dData = Data do período que deseja pesquisar
	lVerProx = Indica se deseja ou não verificar o próximo período, caso o próximo esteja fechado ou a data de corte já foi atingida
	cProcesso = Processo do Funcionário
	cRoteiro = Opcional
	dIniPer = Data do Inicio do Período aberto
	Ajustes:
	- Verifica se a data de corte foi atingida
	- Retorna a data do Inicio do Periodo 
*/
Function INIDATPAG(dData,lVerProx,cProcesso,cRoteiro,dIniPer)
	Local dRet        
	Local aPerAberto  := {}
	Local aPerFechado := {}
	Local aPerTodos   := {}
	
	Default dData 	  := Date()
	Default lVerProx  := .F.
	Default cProcesso := ""
	Default cRoteiro  := ""
	Default dIniPer   := stod("")
	
	//-aAdd(aPerAberto, RCH->({RCH_PER, RCH_NUMPAG, RCH_MES, RCH_ANO, RCH_DTINI, RCH_DTFIM, RCH_PROCES, RCH_ROTEIR, RCH_DTPAGO, RCH_DTCORT}))
	fRetPerComp( STRZERO(Month(dData),2)			,;	// Obrigatorio - Mes para localizar as informacoes
						Alltrim(STR(Year(dData)))	,;	// Obrigatorio - Ano para localizar as informacoes
						FwxFilial('RCH')			,;	// Opcional - Filial a Pesquisar
						cProcesso					,;	// Obrigatorio - Filtro por Processo
						cRoteiro					,;	// Opcional - Filtro por Roteiro
						@aPerAberto					,;	// Por Referencia - Array com os periodos Abertos
						@aPerFechado				,;	// Por Referencia - Array com os periodos Fechados
						@aPerTodos    				 ;	// Por Referencia - Array com os periodos Abertos e Fechados em Ordem Crescente
						 )
	
	If !Empty(aPerAberto)
		dRet  	:= aPerAberto[1][9]	
		dIniPer := aPerAberto[1][5] //RCH_DTINI
		//Verifica data de corte
		If dData >= aPerAberto[1][5] .AND. dData <= aPerAberto[1][6] //RCH_DTCORT
			dRet := INIDATPAG(aPerAberto[1][6]+1,.T.,cProcesso,,@dIniPer)
		EndIf
	ElseIf !Empty(aPerFechado)
		If lVerProx
			dRet := INIDATPAG(aPerFechado[1][6]+1,.T.,cProcesso,,@dIniPer)
		Else
			dRet 	:= aPerFechado[1][9]
			dIniPer := aPerFechado[1][5] //RCH_DTINI
		EndIf
	EndIf

Return dRet


//------------------------------------------------------------------------------
/*/{Protheus.doc} fSaldo_Dia()
Gatilho RF_PD RF_DATABAS + RF_DATAFIM
Tem como Objetivo Gatilhar o campo RF_DIASDIR e RF_DFERVAT
@sample                      
@param		aParametro - Função
@return		N
@author	    Everson S P	Junior		
@since		16/08/2013
@version	P11.8
/*/
//------------------------------------------------------------------------------
Function fSaldo_Dia()
Local nRet   := 0
Local oModel 
Local cPD    
Local dDTBAS     
Local dDTFIM
   
If !IsInCallStack("gp051Mnt")
	oModel := FWModelActive()
	cPD    := oModel:GetValue('SRFDETAIL', 'RF_PD')
	dDTBAS := oModel:GetValue('SRFDETAIL', 'RF_DATABAS')    
	dDTFIM := oModel:GetValue('SRFDETAIL', 'RF_DATAFIM') 	
	nRet:= (((dDTFIM-dDTBAS)+1)*VAL(AllTRIM(FDESCRCC("S106",cPD,057,003,051,001))))
EndIf	
Return nRet


//------------------------------------------------------------------------------
/*/{Protheus.doc} REYWHEN()
Validação When Dos campos da Tabela REY
onde status diferente de M os campos não poderão ser
editados em tela.
@sample REYWHEN()                     
@param		aParametro - Função
@return		L
@author	    Everson S P			
@since		16/08/2013
@version	P11.8
/*/
//------------------------------------------------------------------------------
Function REYWHEN()
	Local lRet := .F.
	Local oModel := FWModelActive()
	Local oModelREY := oModel:GetModel( 'REYDETAIL' )
	
	If oModelREY:Length() > 0
		If !IsInCallStack("VDFM010")
			lSTATUS := .F. 
		EndIf
	
		If oModel:GetValue('REYDETAIL', 'REY_STATUS') == 'M' .Or. lSTATUS
			lRet := .T.
		EndIF
	EndIf
Return lRet   


