#INCLUDE "OGR250.ch"
#include "protheus.ch"

/*
+--------+--------------------------------------------------------------+
| Funcao | OGR250( )                                                    |
| Autor  | Equipe Agroindustria                                               |
| Data   | 10/05/2012                                              |
| Descri | Imprime romaneio de carga e ou descarga em formulario.       |
+--------+--------------------------------------------------------------+
*/
Function OGR250( cAlias, nReg, nAcao )
	Local cDesc1			:= STR0001 //"Este programa tem como objetivo imprimir relatorio "
	Local cDesc2			:= STR0002 //"de acordo com os parametros informados pelo usuario."
	Local cDesc3			:= STR0003 //" -Romaneio- "
	Local cPict				:= ""
	Local titulo			:= STR0004 //"Romaneio"
	Local nLin				:= 80
	Local Cabec1			:= ""
	Local Cabec2			:= ""
	Local imprime			:= .T.
	Local aOrd				:= {}
	
	Private lEnd			:= .F.
	Private lAbortPrint		:= .F.
	Private limite			:= 80
	Private tamanho			:= "P"
	Private nomeprog		:= "OGR250"
	Private nTipo			:= 18
	Private aReturn			:= { STR0005, 1, STR0006, 2, 2, 1, "", 1} //"Zebrado"###"Administracao"
	Private nLastKey		:= 0
	Private cbtxt			:= Space(10)
	Private cbcont			:= 00
	Private CONTFL			:= 01
	Private m_pag			:= 01
	Private cPerg			:= PadR( "OGR250", 10 )
	Private wnrel			:= "OGR250"
	Private cString			:= "NJJ"
	Private cCodigo			:= NJJ->( NJJ_CODROM )
	Private cModelImp		:= 1
	Private lDireto			:= .F.
	
	dbSelectArea("NJJ")
	NJJ->( dbSetOrder( 1 ) )
	
	// Se estiver tentando imprimir um romaneio sem pesagem
	If NJJ->( NJJ_STSPES ) == '0' 
		If ! MsgNoYes( STR0059 + Chr(10) + Chr(13) + STR0060, STR0058 )  //"--- ROMANEIO SEM PESAGEM ---"+"Confirma a impressão do romaneio?"###"A T E N Ç Ã O ! ! !"
			Return( NIL )
		EndIf
	EndIf
	
	AjustaSX1()
	
	Pergunte( cPerg, .f. )
	
	If FunName() $ "OGA250|OGA251|OGA255"
		cPerg := ""
		lDireto := .t.
	EndIf
	
	wnrel := SetPrint( cString, NomeProg, cPerg, @titulo, cDesc1, cDesc2, cDesc3, .f., aOrd, .f., Tamanho, , .t. )
	
	If nLastKey == 27
		Return( Nil )
	Endif
	
	SetDefault( aReturn, cString )
	
	If nLastKey == 27
		Return( Nil )
	Endif
	
	RptStatus( {|| RunReport( Cabec1, Cabec2, Titulo ) }, Titulo )
Return( NIL )

/*
+--------+--------------------------------------------------------------+
| Funcao | RunReport()                                                  |
| Autor  | Equipe Agroindustria                                               |
| Data   | 10/05/2012                                              |
| Descri | Impressao do relatorio.                                      |
+--------+--------------------------------------------------------------+
*/
Static Function RunReport( Cabec1, Cabec2, Titulo )
	Local nLin		:= 0 //Linha inicial da pagina
	Local nCol		:= 0 //Coluna inicial da pagina
	Local cInscr  	:= ""
	Local cCGC 		:= ""
	Local cTpPessoa := "" 
	Local cTipoRes	:= ""
	Local cClass    := ""
	Local cPeso3    := ""
	
	@ nLin, nCol PSay AvalImp( 80 )
	
	If .Not. lDireto
		cCodigo 	:= MV_PAR01
		cModelImp 	:= MV_PAR02
	EndIf
	
	dbSelectArea( 'NJJ' ) // Romaneio
	dbSetOrder( 1 )
	dbSeek( xFilial( 'NJJ' ) + cCodigo )
	
	dbSelectArea( 'NJM' ) // Comercializações do romaneio
	dbSetOrder( 1 )
	dbSeek( xFilial( 'NJM' ) + NJJ->( NJJ_CODROM ) )
	
	While .Not. NJM->( Eof( ) ) .And. NJM->( NJM_FILIAL ) + NJM->( NJM_CODROM ) == xFilial( 'NJM' ) + NJJ->( NJJ_CODROM )
	
		nLin := 0
		nCol := 0
	
		SetPrc( nLin, nCol )
	
		dbSelectArea( "NJ0" ) // Entidade
		dbSetOrder( 1 )
		dbSeek( xFilial( "NJ0" ) + NJM->( NJM_CODENT ) + NJM->( NJM_LOJENT ) )
	
		dbSelectArea( "SA1" ) // Cliente
		dbSetOrder( 1 )
		dbSeek( xFilial( "SA1" ) + NJ0->( NJ0_CODCLI ) + NJ0->( NJ0_LOJCLI ) )
	
		dbSelectArea( "SA2" ) // Fornecedor
		dbSetOrder( 1 )
		dbSeek( xFilial( "SA2" ) + NJ0->( NJ0_CODFOR ) + NJ0->( NJ0_LOJFOR ) )
	
		dbSelectArea( "SX5" ) // Tabelas genéricas - K5: descriçao do tipo de romaneio
		dbSetOrder( 1 )
		dbSeek( xFilial( "SX5" ) + "K5" + NJJ->( NJJ_TIPO ) ) 
	
		dbSelectArea( "NJU" ) // Safra
		dbSetOrder( 1 )
		dbSeek( xFilial( "NJU" ) + NJJ->( NJJ_CODSAF ) )
	
		dbSelectArea( "NJR" ) // Contrato
		dbSetOrder( 1 )
		dbSeek( xFilial( "NJR" ) + NJM->( NJM_CODCTR ) )
		
		If NJJ->( NJJ_TPCLAS ) = "1" .Or. NJJ->( NJJ_TPCLAS ) = ""
			cClass := STR0063
		Else
			cClass := STR0063
		EndIf
		
		cAux1 := STR0007 //"[ Dados da Empresa ]"
		@ nLin, nCol   PSay OemToAnsi( cAux1 ) + Replicate( "-", 80 - Len( cAux1 ) ); nLin++
		@ nLin, nCol+3 PSay AllTrim( SM0->( M0_NOMECOM ) ); nLin++
		@ nLin, nCol+3 PSay AllTrim( SM0->( M0_ENDENT ) ); nLin++
		@ nLin, nCol+3 PSay AllTrim( SM0->( M0_CEPENT ) ) + " - " + AllTrim( SM0->( M0_CIDENT ) ) + " - " + AllTrim( SM0->( M0_ESTENT ) ); nLin++
		@ nLin, nCol+3 PSay STR0008 + AllTrim( SM0->( M0_CGC ) ) + STR0009 + AllTrim( SM0->( M0_INSC ) ); nLin++ 			//"CNPJ.: "###"   IE.: "
		@ nLin, nCol+3 PSay STR0010 + SM0->( M0_TEL ); nLin++ 																//"Telefone.: "
		
		nLin++
		cAux1 := STR0011 //"[ Dados da Operacao e Produto ]"
		@ nLin, nCol    PSay OemToAnsi( cAux1 ) + Replicate( "-", 80 - Len( cAux1 ) ); nLin++
		@ nLin, nCol+3  PSay STR0012 + NJJ->( NJJ_CODROM ) 														//"Romaneio.: "
		@ nLin, nCol+40 PSay STR0013 + NJJ->( NJJ_TIPO ) + "  - " + SX5->( X5Descri( ) ); nLin++				//"Tipo.: "
		@ nLin, nCol+3  PSay STR0014 + AllTrim( NJU->( NJU_DESCRI ) ) 											//"Safra....: "
		@ nLin, nCol+40 PSay "Local: " + AllTrim( NJM->( NJM_LOCAL ) ) + " - " + AllTrim( Posicione('NNR',1,xFilial('NNR')+NJM->(NJM_LOCAL),'NNR_DESCRI')) ; nLin++	//"Local....: "	
		@ nLin, nCol+3  PSay STR0015 + AllTrim( Posicione('SB1',1,xFilial('SB1')+NJJ->(NJJ_CODPRO),'B1_DESC')) 	//"Produto.: "
		@ nLin, nCol+72 PSay STR0016 + NJJ->( NJJ_UM1PRO ); nLin++ 												//"UM.: "
		@ nLin, nCol+3  PSay STR0061 + cClass //"Class...: "
		
		nLin++
		cAux1 := STR0017 //"[ Dados da Pesagem e Classificacao ]"
		@ nLin, nCol    PSay OemToAnsi( cAux1 ) + Replicate( "-", 80 - Len( cAux1 ) ); nLin++
		
		If NJJ->( NJJ_STSPES ) == '0' 
			@ nLin, nCol    PSay __PrtCenter( STR0058 ); nLin++ 												//"A T E N Ç Ã O ! ! !"
			@ nLin, nCol    PSay __PrtCenter( STR0059 ); nLin++; nLin++											//"--- ROMANEIO SEM PESAGEM ---"
		EndIf
		
		@ nLin, nCol+3  PSay STR0018  																			//"Primeira Pesagem..: "
		@ nLin, nCol+22 PSay Transform( NJJ->( NJJ_PESO1 ), PesqPict('NJJ',"NJJ_PESO1") )+" Kg"
		@ nLin, nCol+40 PSay STR0019 + DtoC( NJJ->( NJJ_DATPS1 ) ) + STR0020 + NJJ->( NJJ_HORPS1 ) 				//"Data.: "###" Hora.: "
		nLin++
	
		@ nLin, nCol+3  PSay STR0021 																			//"Segunda Pesagem...: "
		@ nLin, nCol+22 PSay Transform( NJJ->( NJJ_PESO2 ), PesqPict('NJJ',"NJJ_PESO2") )+" Kg"
		@ nLin, nCol+40 PSay STR0019 + DtoC( NJJ->( NJJ_DATPS2 ) ) + STR0020 + NJJ->( NJJ_HORPS2 ) 				//"Data.: "###" Hora.: "
		nLin++
		
		@ nLin, nCol+3  PSay STR0022 																			//"Sub Total.........: "
		@ nLin, nCol+22 PSay Transform( NJJ->( NJJ_PSSUBT ), PesqPict('NJJ',"NJJ_PSSUBT") )+" Kg"
		nLin++
		
		@ nLin, nCol+3 PSay STR0062 + cPeso3                                                                    //"Qtd. Física.......: "
		@ nLin, nCol+22 PSay Transform( NJJ->( NJJ_PESO3 ), PesqPict('NJJ',"NJJ_PESO3") )+" Kg"
		nLin++
		
		dbSelectArea( "NJK" )
		dbSetOrder( 1 )
		dbSeek( xFilial( "NJK" ) + NJJ->( NJJ_CODROM ) )
		While .Not. Eof( ) .And. NJK_FILIAL = xFilial( "NJK" ) .And. NJK_CODROM = NJJ->( NJJ_CODROM )
			
			cAux1 := AllTrim( SubStr( POSICIONE('NNH',1,XFILIAL('NNH')+NJK->(NJK_CODDES),'NNH_DESCRI') , 1, 14 ) )
			@ nLin, nCol+3 PSay "(-) " + cAux1 + Replicate( ".", 14 - Len( cAux1 ) ) + ": " 	
			If cModelImp = 1 .Or. lDireto
				@ nLin, nCol+22 PSay Transform( NJK->( NJK_QTDDES ), PesqPict( "NJK", "NJK_QTDDES" ) )+" Kg"	
				
				cTipoRes := Posicione( "NNJ", 1, xFilial("NNJ") + NJJ->NJJ_TABELA + NJK->NJK_CODDES, "NNJ_TIPRES" )			
				//-- Se o Tipo do Resultado for Faixa [F]
				If cTipoRes == "F"
					@ nLin, nCol+40 PSay Transform( NJK->( NJK_PERDES ), PesqPict( "NJK", "NJK_PERDES" ) )
				//-- Se o Tipo do Resultado for Percentual [P]
				Else
					@ nLin, nCol+40 PSay Transform( NJK->( NJK_PERDES ), PesqPict( "NJK", "NJK_PERDES" ) ) + " %"
					
				EndIf
				@ nLin, nCol+49 PSay SubStr( NJK->( NJK_DESRES ), 1, 31 )
			Else
				@ nLin, nCol+40 PSay Replicate( "_", 10 ) + " %"
			EndIf
			nLin++
			
			dbSelectArea( "NJK" )
			dbSkip()
		EndDo
		dbSelectArea( "NJJ" )
		
		@ nLin, nCol+3  PSay STR0054 																						//"Total de Descontos: "
		@ nLin, nCol+22 PSay Transform( NJJ->( NJJ_PSSUBT ) - NJJ->( NJJ_PSBASE ), PesqPict( "NJJ", "NJJ_PSSUBT" ) )+" Kg"
		nLin++
		@ nLin, nCol+3  PSay STR0023 																						//"Base..............: "
		@ nLin, nCol+22 PSay Transform( NJJ->( NJJ_PSBASE ), PesqPict( "NJJ", "NJJ_PSBASE" ) )+" Kg"
		nLin++
		@ nLin, nCol+3  PSay STR0025 																						//"(-) Extras........: "
		@ nLin, nCol+22 PSay Transform( NJJ->( NJJ_PSEXTR ), PesqPict( "NJJ", "NJJ_PSEXTR" ) )+" Kg"
		nLin++
		@ nLin, nCol+3  PSay STR0026 																						//"Liquido...........: "
		@ nLin, nCol+22 PSay Transform( NJJ->( NJJ_PSLIQU ), PesqPict( "NJJ", "NJJ_PSLIQU" ) )+" Kg"
		@ nLin, nCol+40 PSay STR0027 + NJJ->( NJJ_TKTCLA ) 																	//"Ticket Classificacao.: "
		nLin++
		
		//Retorna o Cliente ou Fornecedor, conforme o tipo do movimento do romaneio
		aRetClFr 	:= OGA250ClFr( NJM->( NJM_CODENT ), NJM->( NJM_LOJENT ), NJM->( NJM_TES ), NJM->( NJM_TIPO ), NJM->( NJM_QTDFIS ) )
		cTipo		:= aRetClFr[ 1 ]
		cCliFor	:= aRetClFr[ 2 ]
		cLoja 		:= aRetClFr[ 3 ]
		cAliasClFr	:= aRetClFr[ 4 ]
		
		If cAliasClFr == "SA1" // Cliente
			cEnd	 	:= SA1->( A1_END )
			cEndComp	:= SA1->( A1_COMPLEM )
			cMunic		:= SA1->( A1_MUN )
			cEst		:= SA1->( A1_EST )
			cCEP		:= SA1->( A1_CEP )
			cInscr 	:= SA1->( A1_INSCR )
			cCGC		:= SA1->( A1_CGC )
			cTpPessoa	:= SA1->( A1_PESSOA )
		Else // Fornecedor
			cEnd	 	:= SA2->( A2_END )
			cEndComp	:= SA2->( A2_ENDCOMP )
			cMunic		:= SA2->( A2_MUN )
			cEst		:= SA2->( A2_EST )
			cCEP		:= SA2->( A2_CEP )
			cInscr 	:= SA2->( A2_INSCR )
			cCGC		:= SA2->( A2_CGC )
			cTpPessoa	:= SA2->( A2_TIPO )
		EndIf
	
		nLin++
		cAux1 := STR0028 //"[ Dados Da Entidade / Contrato ]"
		@ nLin, nCol    PSay OemToAnsi( cAux1 ) + Replicate( "-", 80 - Len( cAux1 ) ); nLin++
		@ nLin, nCol+3  PSay STR0029  + NJ0->( NJ0_CODENT ) + "-" + NJ0->( NJ0_LOJENT ) + " - " + AllTrim( NJ0->( NJ0_NOME ) ); nLin++ 					//"Entidade.: "
		@ nLin, nCol+3  PSay Space( Len( STR0029 + NJ0->( NJ0_CODENT ) + "-" + NJ0->( NJ0_LOJENT ) + " - ") ) + AllTrim( NJ0->( NJ0_NOMLOJ ) ); nLin++ 
		@ nLin, nCol+3  PSay STR0030 + AllTrim( cEnd ) + " - " + AllTrim( cEndComp ); nLin++ 															//"Endereço.: "
		@ nLin, nCol+3  PSay STR0031 + AllTrim( cMunic ) + " - " + cEst  																				//"Municipio: "
		@ nLin, nCol+40 PSay STR0032 + cCEP; nLin++ 																									//" Cep.: "
		If cTpPessoa = 'F'
			@ nLin, nCol+3  PSay STR0051 + cCGC 					//"CPF......: "
			@ nLin, nCol+40 PSay STR0053 + cInscr; nLin++ 			//" I.E.: "
		ElseIf cTpPessoa = 'J'
			@ nLin, nCol+3  PSay STR0052 + cCGC 					//"CNPJ.....: "
			@ nLin, nCol+40 PSay STR0053 + cInscr; nLin++ 			//" I.E.: "
		EndIf
		
		nLin++
		@ nLin, nCol+3  PSay STR0033 + NJM->( NJM_CODCTR ) + STR0034 + Posicione( "NJR", 1, xFilial( "NJR" ) + NJM->( NJM_CODCTR ), "NJR_DESCRI" ); nLin++ 	//"Contrato.: "###" Descricao.: "
		@ nLin, nCol+3  PSay STR0055 + Transform( NJM->( NJM_PERDIV ), PesqPict( "NJM", "NJM_PERDIV" ) ) 													//"% de Rateio: "
		@ nLin, nCol+33 PSay STR0056 + Alltrim( Transform( NJM->( NJM_QTDFIS ), PesqPict( "NJM", "NJM_QTDFIS" ) ) )+" Kg"; nLin++ 							//"Qtd. Fisica: "
		
		nLin++
		cAux1 := STR0036 //"[ Dados Fiscais ]"
		@ nLin, nCol     PSay OemToAnsi( cAux1 ) + Replicate( "-", 80 - Len( cAux1 ) ); nLin++
		@ nLin, nCol+3   PSay STR0037 + Alltrim( NJM->( NJM_DOCNUM ) ) + "/" + AllTrim( NJM->( NJM_DOCSER ) );nLin++ 			//"Nota Fiscal / Série: "
		@ nLin, nCol+3   PSay STR0038 + Alltrim( Transform( NJM->( NJM_QTDFIS ), PesqPict( "NJM", "NJM_QTDFIS" ) ) )+" Kg" 		//"Qtd. Fiscal: "
		@ nLin, pCol()+5 PSay STR0039 + Alltrim( Transform( NJM->( NJM_VLRUNI ), PesqPict( "NJM", "NJM_VLRUNI" ) ) )		 	//"V.Uni.: "
		@ nLin, pCol()+5 PSay STR0040 + Alltrim( Transform( NJM->( NJM_VLRTOT ), PesqPict( "NJM", "NJM_VLRTOT" ) ) ); nLin++ 	//"V.Tot.: "
		If .Not. Empty( NJM->( NJM_NFPNUM ) )
			@ nLin, nCol+3  PSay STR0041 	+ Alltrim( NJM->( NJM_NFPNUM ) ) + "/" + AllTrim( NJM->( NJM_NFPSER ) );nLin++ 		//"Nota Fiscal do Produtor (No./S.).: "
		EndIf
		
		nLin++
		cAux1 := STR0042 //"[ Dados Complementares ]"
		@ nLin, nCol    PSay OemToAnsi( cAux1 ) + Replicate( "-", 80 - Len( cAux1 ) ); nLin++
		@ nLin, nCol+3  PSay STR0043 + NJJ->( NJJ_PLACA ) 																								//"Placa.: "
		@ nLin, nCol+22 PSay STR0050 + NJJ->( NJJ_CODTRA ) + " - " + AllTrim( POSICIONE('SA4',1,XFILIAL('SA4')+NJJ->( NJJ_CODTRA ),'A4_NOME')); nLin++ 	//"Transport.: "
		@ nLin, nCol+3  PSay STR0044 + NJJ->( NJJ_CODMOT ) + " - " + AllTrim( POSICIONE('DA4',1,XFILIAL('DA4')+NJJ->( NJJ_CODMOT ),'DA4_NOME')); nLin++ //"Motorista.: "
		@ nLin, nCol+3  PSay STR0045 + NJJ->( NJJ_OBS );nLin++ 																							//"Observ...: "
		nLin++
		cAux1 := STR0046 + UsrRetName(RetCodUsr()) + " ]" //"[ Responsavel...: "
		@ nLin, nCol    PSay cAux1 + Replicate( "_", 80 - Len( cAux1 ) ); nLin++
		
		Eject
		
		NJM->( dbSkip() )
	EndDo
	
	Set Device To Screen
	
	If aReturn[ 5 ] == 1
		dbCommitAll( )
		Set Printer To
		OurSpool( wnrel )
	Endif
	MS_FLUSH()
Return( )

/*
+--------+--------------------------------------------------------------+
| Funcao | AjustaSX1()                                                  |
| Autor  | Equipe Agroindustria                                         |
| Data   | 10/05/2004                                                   |
| Descri | Ajusta dicionario de perguntas.                              |
+--------+--------------------------------------------------------------+
*/
Static Function AjustaSX1()
	Local sAlias		:= Alias()
	Local cPergunta	:= cPerg
	Local aRegs		:= {}
	Local i			:= 0
	Local j			:= 0
	
	dbSelectArea( 'SX1' )
	dbSetOrder( 1 )
	
	aAdd( aRegs, { cPergunta, '01', OemToAnsi(PadR(STR0047,19)+'?'), '', '', 'mv_cha', 'C', 6, 0, 0, 'G', '', 'mv_par01', ''        , '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'NJJ', '' } ) //'Romaneio'
	aAdd( aRegs, { cPergunta, '02', OemToAnsi(PadR(STR0048,19)+'?'), '', '', 'mv_chb', 'N', 1, 0, 0, 'C', '', 'mv_par02', STR0047, '', '', '', '', STR0049, '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', ''   , '' } ) //'Modelo'###'Romaneio'###'Pre-Romaneio'
	
	For i :=1 to Len( aRegs )
		If .Not. dbSeek( cPergunta + aRegs[ i, 2 ] )
			RecLock( 'SX1', .t. )
			For j := 1 to FCount()
				If j <= Len( aRegs[ i ] )
					FieldPut( j, aRegs[ i, j ] )
				EndIf
			Next
			MsUnlock()
		Endif
	Next
	
	dbSelectArea( sAlias )
Return( )