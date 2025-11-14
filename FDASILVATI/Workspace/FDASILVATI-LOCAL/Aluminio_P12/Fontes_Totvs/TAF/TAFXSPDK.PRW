#Include 'Protheus.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} TafxSpdK

Realiza a Geracao do Bloco K do Sped Fiscal

@param	aWizard		->	Wizard de geracao do Arquivo
		cFilSel		->	Variavel com as Filiais escolhidas pelo Usuario
		

@author Vitor Ferreira
@since 03/08/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function TafxSpdK( aWizard, cFilSel, lConv115, cPerfilSPD, cTabSped, cJobAux ) 

Local  cTxtSys	 := CriaTrab(,.F.)+".TXT"
Local  cFilBkp	 :=	cFilAnt	//Backup da filial antes do inicio do processamento
Local  nI		 :=	0    
Local  nlI       := 0 
Local  nTotReg   := 1
Local  lSave	 :=	.F.
Local  aCmps	 :=	DistrCmps()                    
Local  aFilSel   := Separa( StrTran( cFilSel, "'", "" ), "," )

Local  cStrTxt	 :=	''
Local  aMacro   := {}

Local  dDataIni  := aWizard[1][1]
Local  dDataFim  := aWizard[1][2]  
Local  lGerK001  := .F.

Local lFound := .T.
Local oError := ErrorBlock( { |Obj| Conout( "Mensagem de Erro: " + Chr(10)+ Obj:Description ) } )                            

Private aTotRegK  := {}
Private aInfoGrv  := {}

//Deve ser private para geracao dos registros do bloco 0 gerados durante
//o processamento dos movimentos
Private aWizardBc  := aWizard
Private cFilSelBc  := cFilSel
Private cTabSpd    := cTabSped

Default cJobAux := ""

//Tratamento para que caso ocorra Erro durante o processamento não estoure na tela
//é exibida uma mensagem tratada do erro para o usuário final
Begin Sequence 

	//No caso do Sped Fiscal apenas pode ser gerada uma filial por processamento, sendo assim, antes de iniciar a execução dos blocos
	//eu seto a filial onde ocorrera o processamento
	//cFilAnt := Substr( cFilSelBc, 2, 2 ) 
	
	//Array com as informações a serem geradas na tabela compartilhada
	//Filial + Data Inicio + Data Final + Bloco + Sequencializador
	aInfoGrv := { cFilAnt , DToS( aWizardBc[1,1] ), DToS( aWizardBc[1,2] ), "K", 0 }
		
	BlocoK( dDataIni , dDataFim , aCmps, @lGerK001, aWizard, cFilSel, cTabSped  )        
	
	/*----------------------------------------------------------------------
	Caso nao tenha sido gerado o registro K001 ( Pois nao Houve Movimento )
	realizao a sua emissao agora
	-----------------------------------------------------------------------*/	
	If !lGerK001	
		aMacro	:=	{}
		aAdd( aMacro , "1" )
		
		cStrTxt := ""
		LoadString( 'K001' , aCmps , @cStrTxt, , , aMacro )
		
		aInfoGrv[5]++
		WrtStrTxt(  , @cStrTxt, .T., @aInfoGrv )                
		
		//Conta os registros para totalizar no bloco 9
		TaFContBlc("K001",aTotRegK)			
	
	EndIf     
	
	For nlI := 1 To Len( aTotRegK )
		nTotReg += aTotRegK[nlI][2]
	Next           
	
	aMacro	:=	{}
	aAdd( aMacro , nTotReg )
	
	Reg990Spd( "K", cTabSped, cFilSel, aWizard ) 
	
	//Restauro a Filial salva no inicio do processamento
	cFilAnt	:=	cFilBkp

Recover
	lFound := .F. 
		
End Sequence

//Tratamento para quando ocorrer erros durante o processamento
ErrorBlock( oError )

If !lFound
	//Status 9 - Indico Que ocorreu Erro no processamento
	PutGlbValue( cJobAux , "9" )
	GlbUnlock()
	
Else
	//Status 1 - Indico que o bloco foi encerrado corretamente para processamento Mult Thread
	PutGlbValue( cJobAux , "1" )
	GlbUnlock()

	//Altera o Status da tabela de controle para 2, indicando que o bloco foi processado
	xTafCtlObr( "2", "K", aWizardBc, cFilSelBc, , "TAFGERCTL", "SPEDFIS" )	
EndIf

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} BlocoK

Monta a Estrutura de Geracao dos Registros referentes ao Bloco K

@param	dDataIni	-> 	Data inicial do periodo
		dDataFim	->	Data final do periodo
		aCmps		->	Array de depara de campos das tabelas do TAF para a estrutura do EFD
		lGerK001    ->  Informa se ja foi gerado o Registro K001 
		
@return NIL

@author Vitor Ferreira
@since 03/08/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function BlocoK( dDataIni , dDataFim , aCmps, lGerK001, aWizard, cFilSel, cTabSped )

Local 	cAliasQry 	 	:=  GetNextAlias()
Local	cStrTxt	     	:=	''
Local	nRWStrTxt	 	:=	0
Local	cQuery			:=	''
Local	aMacro			:=	{}
Local	aSelect			:=	Array( 04 )
Local	aJoin		 	:=	Array( 04 )
Local	aWhere		 	:=	Array( 04 )
Local	cOrderBy    	:= ""
Local   cChaveAntK100 	:= ""
Local   aChaveAntK230 	:= Array( 02 )
Local   aChaveAntK250 	:= Array( 02 )


//SELECT PARA COMPOR OS REGISTROS K100 E K200//
	aSelect[1] := " DISTINCT T18.T18_FILIAL, T18.T18_ID T18_ID, T18.T18_DTINI, T18.T18_DTFIN, 'K200' REG,"
	aSelect[1] += " T19.T19_FILIAL FILIAL, T19.T19_ID ID, T19.T19_DTEST, C1L.C1L_CODIGO T19_CODITE, T19.T19_QTDEST, T19.T19_INDEST, C1H.C1H_CODPAR T19_CODPAR," 
	aSelect[1] += " Null T20_DTMOV , ' ' T20_CODITO , ' ' T20_CODITD, 0 T20_QTDMOV, Null T21_DTINIO, Null T21_DTFINO, ' ' T21_CODOP, ' ' T21_CODITE, 0 T21_QTDPRO,"
	aSelect[1] += " ' '  T22_CODOP , Null T22_DTSAID, ' ' T22_CODINS, 0 T22_QTDCON, ' ' T22_INSSUB ,"
	aSelect[1] += " Null T23_DTPROD, ' ' T23_CODITE , 0 T23_QTDPRO,"
	aSelect[1] += " Null T24_DTPROD, ' ' T24_CODITE , Null T24_DTCONS,' ' T24_ITECON, 0 T24_QTDINS,' ' T24_INSSUB"
	
	aJoin[1]   := RetSqlName("T18") + " T18 " 
  	aJoin[1]   += " LEFT JOIN " + RetSqlName("T19") + " T19  ON ( T19.T19_FILIAL = '" + xFilial("T19") + "'  AND T19.T19_ID = T18.T18_ID   AND T19.D_E_L_E_T_ = ' ' ) "
	aJoin[1]   += " LEFT JOIN " + RetSqlName("C1L") + " C1L  ON ( C1L.C1L_FILIAL = " + Iif( FWModeAccess( "C1L" , 3 ) == "C" , "'" + xFilial( "C1L" ) + "'" , "T19.T19_FILIAL" ) + " AND T19.T19_CODITE = C1L.C1L_ID   	 		 AND C1L.D_E_L_E_T_ = ' ' ) "
	aJoin[1]   += " LEFT JOIN " + RetSqlName("C1H") + " C1H  ON ( C1H.C1H_FILIAL = " + Iif( FWModeAccess( "C1H" , 3 ) == "C" , "'" + xFilial( "C1H" ) + "'" , "T19.T19_FILIAL" ) + " AND T19.T19_CODPAR = C1H.C1H_ID   	 		 AND C1H.D_E_L_E_T_ = ' ' ) "	
   	 	
	aWhere[1]  := "  T18.T18_FILIAL = '"     + xFilial("T18") + "' " 
	aWhere[1]  += "  AND T18.T18_DTINI >= '" + DTOS(dDataIni) + "' AND T18.T18_DTFIN <='" + DTOS(dDataFim) + "' AND T18.D_E_L_E_T_ = ' '" 
	

//SELECT PARA COMPOR OS REGISTROS K100 E K220//
	aSelect[2] := " DISTINCT T18.T18_FILIAL, T18.T18_ID T18_ID, T18.T18_DTINI, T18.T18_DTFIN, 'K220' REG,"
	aSelect[2] += " T20.T20_FILIAL FILIAL, T20.T20_ID ID, Null T19_DTEST, ' ' T19_CODITE, 0 T19_QTDEST, ' ' T19_INDEST, ' ' T19_CODPAR,"
	aSelect[2] += " T20.T20_DTMOV  , C1L.C1L_CODIGO T20_CODITO, C1L2.C1L_CODIGO T20_CODITD, T20.T20_QTDMOV," 
	aSelect[2] += " Null T21_DTINIO, Null T21_DTFINO, ' ' T21_CODOP , ' ' T21_CODITE, 0 T21_QTDPRO," 
	aSelect[2] += " ' ' T22_CODOP  , Null T22_DTSAID, ' ' T22_CODINS, 0 T22_QTDCON  , ' ' T22_INSSUB,"
	aSelect[2] += " Null T23_DTPROD, ' ' T23_CODITE , 0 T23_QTDPRO,"
	aSelect[2] += " Null T24_DTPROD, ' ' T24_CODITE , Null T24_DTCONS, ' ' T24_ITECON, 0 T24_QTDINS, ' ' T24_INSSUB"
  
	aJoin[2] := RetSqlName("T18") + " T18 " 
  	aJoin[2] += " LEFT JOIN " + RetSqlName("T20") +  " T20   ON  ( T20.T20_FILIAL = '" + xFilial("T20")  + "'  AND T20.T20_ID = T18.T18_ID   AND T20.D_E_L_E_T_ = ' ' ) "
	aJoin[2] += " LEFT JOIN " + RetSqlName("C1L") +  " C1L   ON  ( C1L.C1L_FILIAL = " + Iif( FWModeAccess( "C1L" , 3 ) == "C" , "'" + xFilial( "C1L" ) + "'" , "T20.T20_FILIAL" ) + " AND T20.T20_CODITO =      C1L.C1L_ID            AND C1L.D_E_L_E_T_ = ' ' ) "
	aJoin[2] += " LEFT JOIN " + RetSqlName("C1L2") + " C1L2  ON  ( C1L2.C1L_FILIAL = " + Iif( FWModeAccess( "C1L" , 3 ) == "C" , "'" + xFilial( "C1L" ) + "'" , "T20.T20_FILIAL" ) + " AND T20.T20_CODITD =      C1L2.C1L_ID           AND C1L2.D_E_L_E_T_ = ' ' ) "	
	 	
	aWhere[2] := "  T18.T18_FILIAL = '"     + xFilial("T18") + "' " 
	aWhere[2] += "  AND T18.T18_DTINI >= '" + DTOS(dDataIni) + "' AND T18.T18_DTFIN <='" + DTOS(dDataFim) + "' AND T20.D_E_L_E_T_ = ' ' AND T20.T20_ID IS NOT NULL "
	
	
//SELECT PARA COMPOR OS REGISTROS K100 E K230/K235//
	aSelect[3] := " DISTINCT T18.T18_FILIAL, T18.T18_ID T18_ID, T18.T18_DTINI, T18.T18_DTFIN, 'K230' REG,
	aSelect[3] += " T21.T21_FILIAL FILIAL, T21.T21_ID ID, Null T19_DTEST, ' ' T19_CODITE, 0 T19_QTDEST, ' ' T19_INDEST, ' ' T19_CODPAR,"
	aSelect[3] += " Null T20_DTMOV , ' ' T20_CODITO, ' ' T20_CODITD, 0 T20_QTDMOV,"
	aSelect[3] += " T21.T21_DTINIO , T21.T21_DTFINO, T21.T21_CODOP, C1L.C1L_CODIGO T21_CODITE, T21.T21_QTDPRO,"
	aSelect[3] += " T22.T22_CODOP  , T22.T22_DTSAID, C1L2.C1L_CODIGO T22_CODINS, T22.T22_QTDCON, C1L3.C1L_CODIGO T22_INSSUB,"
    aSelect[3] += " Null T23_DTPROD, ' ' T23_CODITE, 0 T23_QTDPRO,"
	aSelect[3] += " Null T24_DTPROD, ' ' T24_CODITE, Null T24_DTCONS, ' ' T24_ITECON, 0 T24_QTDINS, ' ' T24_INSSUB"
  
	aJoin[3] := RetSqlName("T18") + " T18 " 
  	aJoin[3] += " LEFT JOIN " + RetSqlName("T21") +  " T21   ON ( T21.T21_FILIAL = '" + xFilial("T21") + "'  AND T21.T21_ID  = T18.T18_ID  AND T21.D_E_L_E_T_ = ' ' )"
	aJoin[3] += " LEFT JOIN " + RetSqlName("T22") +  " T22   ON ( T22.T22_FILIAL = '" + xFilial("T22") + "'  AND T22.T22_ID  = T21.T21_ID  AND T22_CODOP = T21_CODOP AND T22_CODITE  = T21_CODITE  AND T22.D_E_L_E_T_ = ' ' )" 
	aJoin[3] += " LEFT JOIN " + RetSqlName("C1L") +  " C1L   ON ( C1L.C1L_FILIAL = " + Iif( FWModeAccess( "C1L" , 3 ) == "C" , "'" + xFilial( "C1L" ) + "'" , "T21.T21_FILIAL" ) + " AND T21.T21_CODITE = C1L.C1L_ID      AND C1L.D_E_L_E_T_ = ' ' ) "
	aJoin[3] += " LEFT JOIN " + RetSqlName("C1L2") + " C1L2  ON ( C1L2.C1L_FILIAL = " + Iif( FWModeAccess( "C1L" , 3 ) == "C" , "'" + xFilial( "C1L" ) + "'" , "T22.T22_FILIAL" ) + " AND T22.T22_CODINS = C1L2.C1L_ID     AND C1L2.D_E_L_E_T_ = ' ' ) "	
	aJoin[3] += " LEFT JOIN " + RetSqlName("C1L3") + " C1L3  ON ( C1L3.C1L_FILIAL = " + Iif( FWModeAccess( "C1L" , 3 ) == "C" , "'" + xFilial( "C1L" ) + "'" , "T22.T22_FILIAL" ) + " AND T22.T22_INSSUB = C1L3.C1L_ID     AND C1L3.D_E_L_E_T_ = ' ' ) "	
	 	
	aWhere[3] := "  T18.T18_FILIAL = '"     + xFilial("T18") + "' " 
	aWhere[3] += "  AND T18.T18_DTINI >= '" + DTOS(dDataIni) + "' AND T18.T18_DTFIN <='" + DTOS(dDataFim) + "' AND T21.D_E_L_E_T_ = ' ' AND T21.T21_ID IS NOT NULL "

//SELECT PARA COMPOR OS REGISTROS K100 E K250/K255//
	aSelect[4] := " DISTINCT T18.T18_FILIAL, T18.T18_ID T18_ID, T18.T18_DTINI, T18.T18_DTFIN, 'K250' REG, "
	aSelect[4] += " T23.T23_FILIAL FILIAL, T23.T23_ID ID, Null T19_DTEST, ' ' T19_CODITE, 0 T19_QTDEST, ' ' T19_INDEST, ' ' T19_CODPAR,"
	aSelect[4] += " Null T20_DTMOV ,  ' ' T20_CODITO , ' ' T20_CODITD, 0 T20_QTDMOV,"
	aSelect[4] += " Null T21_DTINIO,  Null T21_DTFINO, ' ' T21_CODOP ,  ' ' T21_CODITE, 0 T21_QTDPRO,"
	aSelect[4] += " ' ' T22_CODOP  ,  Null T22_DTSAID, ' ' T22_CODINS, 0 T22_QTDCON, ' ' T22_INSSUB,"
	aSelect[4] += " T23.T23_DTPROD , C1L.C1L_CODIGO T23_CODITE, T23.T23_QTDPRO, "
	aSelect[4] += " T24.T24_DTPROD , T24.T24_CODITE, T24.T24_DTCONS, C1L2.C1L_CODIGO T24_ITECON, T24.T24_QTDINS, C1L3.C1L_CODIGO T24_INSSUB"
  
	aJoin[4] := RetSqlName("T18") + " T18 " 
  	aJoin[4] += " LEFT JOIN " + RetSqlName("T23") +  " T23   ON  ( T23.T23_FILIAL = '" + xFilial("T23") + "'  AND T23.T23_ID  = T18.T18_ID  AND T23.D_E_L_E_T_ = ' ' )"
	aJoin[4] += " LEFT JOIN " + RetSqlName("T24") +  " T24   ON  ( T24.T24_FILIAL = '" + xFilial("T24") + "'  AND T24.T24_ID  = T23.T23_ID  AND T24_DTPROD = T23_DTPROD AND T24_CODITE = T23_CODITE AND T24.D_E_L_E_T_ = ' ')"
	aJoin[4] += " LEFT JOIN " + RetSqlName("C1L") +  " C1L   ON  ( C1L.C1L_FILIAL = " + Iif( FWModeAccess( "C1L" , 3 ) == "C" , "'" + xFilial( "C1L" ) + "'" , "T23.T23_FILIAL" ) + " AND T23.T23_CODITE = C1L.C1L_ID      AND C1L.D_E_L_E_T_ = ' ' ) "
	aJoin[4] += " LEFT JOIN " + RetSqlName("C1L2") + " C1L2  ON  ( C1L2.C1L_FILIAL = " + Iif( FWModeAccess( "C1L" , 3 ) == "C" , "'" + xFilial( "C1L" ) + "'" , "T24.T24_FILIAL" ) + " AND T24.T24_ITECON = C1L2.C1L_ID     AND C1L2.D_E_L_E_T_ = ' ' ) "	
	aJoin[4] += " LEFT JOIN " + RetSqlName("C1L3") + " C1L3  ON  ( C1L3.C1L_FILIAL = " + Iif( FWModeAccess( "C1L" , 3 ) == "C" , "'" + xFilial( "C1L" ) + "'" , "T24.T24_FILIAL" ) + " AND T24.T24_INSSUB = C1L3.C1L_ID     AND C1L3.D_E_L_E_T_ = ' ' ) "	
 	
	aWhere[4] := "  T18.T18_FILIAL = '"     + xFilial("T18") + "' " 
	aWhere[4] += "  AND T18.T18_DTINI >= '" + DTOS(dDataIni) + "' AND T18.T18_DTFIN <='" + DTOS(dDataFim) + "' AND T23.D_E_L_E_T_ = ' ' AND T23.T23_ID IS NOT NULL "

	cOrderBy := "T18_ID"         

	aSelect[1] := "%" + aSelect[1] + "%" 
	aSelect[2] := "%" + aSelect[2] + "%"
	aSelect[3] := "%" + aSelect[3] + "%"
	aSelect[4] := "%" + aSelect[4] + "%"
	
	aJoin[1]   := "%" + aJoin[1]   + "%"
	aJoin[2]   := "%" + aJoin[2]   + "%"
	aJoin[3]   := "%" + aJoin[3]   + "%"
	aJoin[4]   := "%" + aJoin[4]   + "%"
	
	aWhere[1]   := "%" + aWhere[1]   + "%"
	aWhere[2]   := "%" + aWhere[2]   + "%"
	aWhere[3]   := "%" + aWhere[3]   + "%"
	aWhere[4]   := "%" + aWhere[4]   + "%"
	
	cOrderBy := "%" + cOrderBy + "%

	BeginSql Alias cAliasQry     
	    SELECT							
		    %Exp:aSelect[1]%
	    FROM              	
	        %Exp:aJoin[1]%
		WHERE
			%EXP:aWhere[1]% 
		UNION
		SELECT
			%Exp:aSelect[2]%	 
		FROM
			%Exp:aJoin[2]%
		WHERE
			%EXP:aWhere[2]%  		           
		UNION
	    SELECT							
		    %Exp:aSelect[3]%
	    FROM              	
	        %Exp:aJoin[3]%
		WHERE
			%EXP:aWhere[3]% 
		UNION
	    SELECT							
		    %Exp:aSelect[4]%
	    FROM              	
	        %Exp:aJoin[4]%
		WHERE
			%EXP:aWhere[4]%											
		ORDER BY
			%Exp:cOrderBy%					
	EndSql

If !lGerK001
	If !( cAliasQry )->( Eof() )	
		
	    aMacro	:=	{}
		aAdd( aMacro , "0" )
										
		LoadString( 'K001' , aCmps , @cStrTxt, , , aMacro )
		
		aInfoGrv[5]++
		If( nRWStrTxt	:=	WrtStrTxt(  , @cStrTxt, .T., @aInfoGrv, "K001" ) ) >= 0                
		
			//Conta os registros para totalizar no bloco 9
			TaFContBlc("K001", aTotRegK)	
			
			lGerK001 := .T.
		EndIf
			
	EndIf
EndIf

/*-------------------------------------------------------------------------------------------------------
Laco Principal da Rotina para Realizar a Emissao dos Registros
--------------------------------------------------------------------------------------------------------*/
(cAliasQry)->(DbGoTop()) 
nCnt := 1
cTexto:= ""
While !( cAliasQry )->( Eof() )	
		
		/*----------------------------------------------------------
			Gravacao do registro K100 no arquivo texto
		----------------------------------------------------------*/	
		If (cAliasQry)-> T18_ID <> cChaveAntK100  	
		
			//Pega as informações da Query
			LoadString( 'K100' , aCmps , @cStrTxt, cAliasQry )
			aInfoGrv[5]++
			
			//Grava no arquivo txt as informações e soma para totalizar no bloco
			WrtStrTxt(  , @cStrTxt, .T., @aInfoGrv, "K100" )      	        
			TaFContBlc("K100",aTotRegK)			
			     
			//Salva o id do pai       
			cChaveAntK100	:= (cAliasQry)-> T18_ID
				
		EndIf
		
		/*----------------------------------------------------------
			Gravacao do registro K200 no arquivo texto
		----------------------------------------------------------*/
		If 	(cAliasQry) -> REG == 'K200' .AND. !Empty( (cAliasQry) ->ID )
			
			//Pega as informações da Query	
			LoadString( 'K200' , aCmps , @cStrTxt, cAliasQry )
			aInfoGrv[5]++
			
			//Grava no arquivo txt as informações e soma para totalizar no bloco
			WrtStrTxt(  , @cStrTxt, .T., @aInfoGrv, "K100" )	
			TaFContBlc("K200",aTotRegK)
			
			xGerBlc0("0200", AllTrim((cAliasQry)->T19_CODITE), cFilSel, aWizard, cTabSped,  )
			xGerBlc0("0150", AllTrim((cAliasQry)->T19_CODPAR), cFilSel, aWizard, cTabSped,  )
		/*----------------------------------------------------------
			Gravacao do registro K220 no arquivo texto
		----------------------------------------------------------*/		
		ElseIf (cAliasQry) -> REG == 'K220'	
			
			//Pega as informações da Query
			LoadString( 'K220' , aCmps , @cStrTxt, cAliasQry )
			aInfoGrv[5]++
			
			//Grava no arquivo txt as informações e soma para totalizar no bloco
			WrtStrTxt(  , @cStrTxt, .T., @aInfoGrv, "K100" )	
			TaFContBlc("K220",aTotRegK)
		
			xGerBlc0("0200", AllTrim((cAliasQry)->T20_CODITO), cFilSel, aWizard, cTabSped,  )
			xGerBlc0("0200", AllTrim((cAliasQry)->T20_CODITD), cFilSel, aWizard, cTabSped,  )
			
		/*----------------------------------------------------------
			Gravacao do registro K230 no arquivo texto
		----------------------------------------------------------*/
		ElseIf  (cAliasQry) -> REG == 'K230'
			
			//Verifica se ja foi impresso esse registro com essa chave e só deixa imprimir de n tiver sido impresso
			If cChaveAntK100 == (cAliasQry)-> T18_ID .AND. ((cAliasQry)-> T21_CODOP <> aChaveAntK230[1] .OR. (cAliasQry)-> T21_CODITE <> aChaveAntK230[2])
				
				//Pega as informações da Query
				LoadString( 'K230' , aCmps , @cStrTxt, cAliasQry )
				aInfoGrv[5]++
				
				//Grava no arquivo txt as informações e soma para totalizar no bloco
				WrtStrTxt(  , @cStrTxt, .T., @aInfoGrv, "K100" )	
				TaFContBlc("K230",aTotRegK)
				
				aChaveAntK230[1] := (cAliasQry)-> T21_CODOP
				aChaveAntK230[2] := (cAliasQry)-> T21_CODITE
				
				xGerBlc0("0200", AllTrim((cAliasQry)->T21_CODITE), cFilSel, aWizard, cTabSped,  )
			EndIf
			/*----------------------------------------------------------
				Gravacao do registro K23500 no arquivo texto
			----------------------------------------------------------*/
			If !Empty( (cAliasQry)->T22_DTSAID ) 
				
				//Pega as informações da Query
				LoadString( 'K235' , aCmps , @cStrTxt, cAliasQry )
				aInfoGrv[5]++
				
				//Grava no arquivo txt as informações e soma para totalizar no bloco
				WrtStrTxt(  , @cStrTxt, .T., @aInfoGrv, "K100" )	
				TaFContBlc("K235",aTotRegK)
				xGerBlc0("0200", AllTrim((cAliasQry)->T22_CODINS), cFilSel, aWizard, cTabSped,  )
			
			EndIf
		
		/*----------------------------------------------------------
			Gravacao do registro K250 no arquivo texto
		----------------------------------------------------------*/	
		ElseIf	(cAliasQry) -> REG == 'K250'
			
			//Verifica se ja foi impresso esse registro com essa chave e só deixa imprimir de n tiver sido impresso
			If cChaveAntK100 == (cAliasQry)-> T18_ID .AND. ((cAliasQry)-> T23_DTPROD <> aChaveAntK250[1] .OR. (cAliasQry)-> T23_CODITE <> aChaveAntK250[1])
				
				//Pega as informações da Query
				LoadString( 'K250' , aCmps , @cStrTxt, cAliasQry )
				aInfoGrv[5]++
				
				//Grava no arquivo txt as informações e soma para totalizar no bloco
				WrtStrTxt(  , @cStrTxt, .T., @aInfoGrv, "K100" )	
				TaFContBlc("K250",aTotRegK)
				
				
				aChaveAntK230[1] := (cAliasQry)-> T23_DTPROD
				aChaveAntK230[2] := (cAliasQry)-> T23_CODITE
				
				xGerBlc0("0200", AllTrim((cAliasQry)->T23_CODITE), cFilSel, aWizard, cTabSped,  )
				
			EndIf
			
			/*----------------------------------------------------------
				Gravacao do registro K255 no arquivo texto
			----------------------------------------------------------*/
			If !Empty( (cAliasQry)->T24_DTCONS ) 
				
				//Pega as informações da Query
				LoadString( 'K255' , aCmps , @cStrTxt, cAliasQry )
				aInfoGrv[5]++
				
				//Grava no arquivo txt as informações e soma para totalizar no bloco
				WrtStrTxt(  , @cStrTxt, .T., @aInfoGrv, "K100" )	
				TaFContBlc("K255",aTotRegK)			
				
				xGerBlc0("0200", AllTrim((cAliasQry)->T24_ITECON), cFilSel, aWizard, cTabSped,  )
			EndIf
			
		EndIf
					   
	          	
	( cAliasQry )->(DbSkip())
	nCnt++
EndDo
(cAliasQry)->( DbCloseArea() )
    	
Return ( Nil )                        

//-------------------------------------------------------------------
/*/{Protheus.doc} DistrCmps

Funcao responsavel por definir um depara do layout do fisco para a tabela do TAF,
os campos armazenados no array serao utilizados na gravacao como macro execucao

@return aRet - Array com os campos por registros

@author Vitor Ferreira
@since 03/08/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DistrCmps

Local	aRet	:=	{}
Local	nI		:=	1

//ESTRUTURA DO REGISTRO K001
nI	:=	1
aAdd( aRet , { 'K001' , Array( 01 ) } )
aTail( aRet[ Len( aRet ) ] ) [ nI++ ] := {|| aMacro[ 1 ] }

//ESTRUTURA DO REGISTRO K100
nI	:=	1
aAdd( aRet , { 'K100' , Array( 02 ) } )
aTail( aRet[ Len( aRet ) ] ) [ nI++ ] := {|| Dt2Caract(T18_DTINI)  }
aTail( aRet[ Len( aRet ) ] ) [ nI++ ] := {|| Dt2Caract(T18_DTFIN)  }


//ESTRUTURA DO REGISTRO K200
nI	:=	1
aAdd( aRet , { 'K200' , Array( 05 ) } )
aTail( aRet[ Len( aRet ) ] ) [ nI++ ] := {|| Dt2Caract(T19_DTEST)   	}
aTail( aRet[ Len( aRet ) ] ) [ nI++ ] := {|| T19_CODITE    				}
aTail( aRet[ Len( aRet ) ] ) [ nI++ ] := {|| Val2Str(T19_QTDEST, 16, 3) }
aTail( aRet[ Len( aRet ) ] ) [ nI++ ] := {|| T19_INDEST					}
aTail( aRet[ Len( aRet ) ] ) [ nI++ ] := {|| T19_CODPAR			    	}


//ESTRUTURA DO REGISTRO K220
nI	:=	1
aAdd( aRet , { 'K220' , Array( 04 ) } )
aTail( aRet[ Len( aRet ) ] ) [ nI++ ] := {|| Dt2Caract(T20_DTMOV)   	}
aTail( aRet[ Len( aRet ) ] ) [ nI++ ] := {|| T20_CODITO			   	 	}
aTail( aRet[ Len( aRet ) ] ) [ nI++ ] := {|| T20_CODITD			    	}
aTail( aRet[ Len( aRet ) ] ) [ nI++ ] := {|| Val2Str(T20_QTDMOV, 16, 3) }


//ESTRUTURA DO REGISTRO K230
nI	:=	1
aAdd( aRet , { 'K230' , Array( 05 ) } )
aTail( aRet[ Len( aRet ) ] ) [ nI++ ] := {|| Dt2Caract(T21_DTINIO)  	   }
aTail( aRet[ Len( aRet ) ] ) [ nI++ ] := {|| Dt2Caract(T21_DTFINO)  	   }
aTail( aRet[ Len( aRet ) ] ) [ nI++ ] := {|| T21_CODOP			    	   }
aTail( aRet[ Len( aRet ) ] ) [ nI++ ] := {|| T21_CODITE			    	   }
aTail( aRet[ Len( aRet ) ] ) [ nI++ ] := {|| Val2Str(T21_QTDPRO, 16, 3)    }

//ESTRUTURA DO REGISTRO K235
nI	:=	1
aAdd( aRet , { 'K235' , Array( 04 ) } )
aTail( aRet[ Len( aRet ) ] ) [ nI++ ] := {|| Dt2Caract(T22_DTSAID)  	   }
aTail( aRet[ Len( aRet ) ] ) [ nI++ ] := {|| T22_CODINS			    	   }
aTail( aRet[ Len( aRet ) ] ) [ nI++ ] := {|| Val2Str(T22_QTDCON, 16, 3)    }
aTail( aRet[ Len( aRet ) ] ) [ nI++ ] := {|| T22_INSSUB 		           }


//ESTRUTURA DO REGISTRO K250
nI	:=	1
aAdd( aRet , { 'K250' , Array( 03 ) } )
aTail( aRet[ Len( aRet ) ] ) [ nI++ ] := {|| Dt2Caract(T23_DTPROD)  	}
aTail( aRet[ Len( aRet ) ] ) [ nI++ ] := {|| T23_CODITE			    	}
aTail( aRet[ Len( aRet ) ] ) [ nI++ ] := {|| Val2Str(T23_QTDPRO, 16, 3) }


//ESTRUTURA DO REGISTRO K255
nI	:=	1
aAdd( aRet , { 'K255' , Array( 04 ) } )
aTail( aRet[ Len( aRet ) ] ) [ nI++ ] := {|| Dt2Caract(T24_DTCONS)         }
aTail( aRet[ Len( aRet ) ] ) [ nI++ ] := {|| T24_ITECON			           }
aTail( aRet[ Len( aRet ) ] ) [ nI++ ] := {|| Val2Str(T24_QTDINS, 16, 3)    }
aTail( aRet[ Len( aRet ) ] ) [ nI++ ] := {|| T24_INSSUB			           }

//ESTRUTURA DO REGISTRO K990
nI	:=	1
aAdd( aRet , { 'K990' , Array( 1 ) } )
aTail( aRet[ Len( aRet ) ] ) [ nI++ ] := {|| Val2Str( aMacro[ 1 ], 16, 0 ) }

Return ( aRet )
