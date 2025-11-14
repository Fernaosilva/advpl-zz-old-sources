#INCLUDE "PROTHEUS.CH"
#INCLUDE "FileIO.CH"
#INCLUDE "RwMake.CH"
#INCLUDE "TopConn.CH"
#INCLUDE "XMLXFUN.CH"

#DEFINE STR0001 " O arquivo "
#DEFINE STR0002 " nao pode ser executado! VerIFique os parametros."
#DEFINE STR0003 " Atenção! "
#DEFINE STR0004 " Falha ao gerar Objeto XML : "

#DEFINE Z1_LAYOUT  01  
#DEFINE Z1_DESC    02  
#DEFINE Z1_ADAPT   03  
#DEFINE Z1_TABLE   04  
#DEFINE Z1_DESTAB  05  
#DEFINE Z1_ORDER   06  
#DEFINE Z1_MVCOPT  07  
#DEFINE Z1_MVCMET  08  
#DEFINE Z1_CHANELS 09

#DEFINE Z2_CHANEL  01  
#DEFINE Z2_SEQ     02  
#DEFINE Z3_CHANEL  03  
#DEFINE Z3_DESC    04  
#DEFINE Z3_IDOUT   05  
#DEFINE Z3_OCCURS  06  
#DEFINE Z3_FIELDS  07 

#DEFINE Z4_SEQ     01  
#DEFINE Z4_FIELD   02  
#DEFINE Z4_DESC    03  
#DEFINE Z4_TYPFLD  04  
#DEFINE Z4_SOURCE  05  
#DEFINE Z4_EXEC    06  


//------------------------------------------------------------------
/*/{Protheus.doc} TAFImpDic
PARA UTILIZACAO DO PROJETO TAF - E-SOCIAL 
Compatibiliza dicionario gerado via AtuSX \ATUSX_TAF\ com dicionario local

@author Dema De Los Rios
@since 21/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
USER Function TAFDicES()            

Local cDirAtSx	:= "\ATUSX_TAF\bra\"				// Local onde gerou os DBFs via AtuSX             
Local cDirCont	:= "\ATUSX_TAF\autocontidas\"				// Local onde gerou os DBFs das tabelas autocontidas
        
Local aArquivos	:= Directory( cDirAtSX+"*.dbf" )
Local cContempla:= "SIX|SX1|SX2|SX3|SX6|SX7|SX9|SXA|SXB|SXG|SXQ|SXR|SXS"   
Local cTabsGrup := "SX7|SX9|SXA|SXB|SXQ|SXR"
Local cAlias	:= ""  
Local cDBFAlias	:= ""
Local cCpoChv	:= ""  
Local cChave	:= ""
Local aStru		:= {} 
Local aNewStru	:= {} 
Local nCont		:= 1     
Local lAchou	:= .F.  
Local nX		:= 0
Local nPos		:= 0
Local nPos2		:= 0  
Local nErro		:= 0
Local cSpaceCon	:= Space(5) 
Local xRet		:= NIL       
Local aErros    := {} 
Local _cTAFEmp 	:= "99"
Local _cTAFFil 	:= "01"
Local _lTAFGCorp	:= .F. 

Local cTCBuild  	:= "TCGetBuild" 			// Nome da funcao para verificao da Build                       

Conout(CRLF+CRLF)
Conout(Replicate("*",60))
Conout("-- INICIANDO TAFDicES() "+Time()+" --")
Conout(Replicate("*",60))   
       
If MsgYesNo("Está utilizando GESTÃO CORPORATIVA?")
	_cTAFEmp := "T1"
	_cTAFFil := "D MG 01 "  
	_lTAFGCorp := .T.
EndIf 
Conout(cSpaceCon+"*** TAFDicES -> Preparando ambiente...")
RpcSetType( 3 )
RpcSetEnv( _cTAFEmp , _cTAFFil )         

//Faz carga da tabela ST1
If MsgYesNo( "Carrega informações na tabela ST1 (ERP)  ? " ) 

	// Verificação da Build  para tratamento de campo CLOB            
	If FindFunction(cTCBuild)
		cTopBuild := &cTCBuild.()
	EndIf

	// Prepara informacoes das tabelas compartilhadas                
	cST1Alias	:= GetNextAlias()
	cST2Alias	:= GetNextAlias()	
	
		aTABDados	:= {{"TAFST1",cST1Alias},{"TAFST2",cST2Alias}} 
		aTabConf 	:= xTAFGetStru("TAFST2") 	// Chama funcao de retorno da estrutura das tabelas compartilhadas     	
			
		//-----------------------------------------------------------------------
		// Verifica Conexoes/Tabela atraves da funcao TAFCONN()    
		lTAFConn := TAFConn(1,0,aTABDados,aTabConf,@aErros,{},cTopBuild)

        If lTAFConn                   	
			FCargaST( cST1Alias )  
		Else
		    MsgAlert( "Erro no processamento da carga" )
		EndIf
	
	If !MsgYesNo( "Deseja seguir para as parametrizações de ambiente  ? " ) 
		Return ( Nil )
	EndIf
EndIf  

Conout(CRLF)
Conout(cSpaceCon+"1. "+Replicate("-",37))
Conout(cSpaceCon+"--  AJUSTANDO DBFs GERADOS  --")
Conout(cSpaceCon+Replicate("-",40))     

// *********************************************************************                  
// 1.1 Ajsuta SX2 - add empresa no nome da tabela    
// *********************************************************************                        
Conout(cSpaceCon+cSpaceCon+"1.1 - Ajsutando SX2 - add empresa no nome da tabela  ")    
OpenSxs(,,,,,"SX2__","SX2",,.F.,,,.F.)
While SX2__->( !Eof())
	RecLock( 'SX2__' , .F. )
		SX2__->X2_ARQUIVO 	:=	SX2__->X2_CHAVE + Iif(_lTAFGCorp,'T10','990')		
	MsUnLock()
	SX2__->( dbSkip() )
End
SX2__->(DbCloseArea())  

// *********************************************************************                  
// 1.2 Ajsuta SX3 - ajusta campo filial para tamanho 8      
// *********************************************************************      
If _lTAFGCorp      
	Conout(cSpaceCon+cSpaceCon+"1.2 - Ajsuta SX3 - ajusta campo filial para tamanho 8  ")  
	OpenSxs(,,,,,"SX3__","SX3",,.F.,,,.F.)
	While SX3__->( !Eof())
		If SX3__->X3_GRPSXG == '033' 
			RecLock( 'SX3__' , .F. )
				SX3__->X3_TAMANHO 	:=	8
			MsUnLock()
		EndIf                                            
		SX3__->( dbSkip() )
	End
	SX3__->(DbCloseArea())
Endif       
// *********************************************************************                  
// 2. Ajustando estrutura das tabelas no dicionario    
// ********************************************************************* 

Conout(CRLF)
Conout(cSpaceCon+"2. "+Replicate("-",37))
Conout(cSpaceCon+"--  COMPATIBILIZANDO DICIONARIO  --")
Conout(cSpaceCon+Replicate("-",40))       

For nCont := 1 To Len( aArquivos )                                                      
	
	cAlias := AllTrim(Upper(SubStr(aArquivos[nCont,1],1,3)))
	
	If cAlias$cContempla

		cDBFAlias	:= GetNextAlias()	
		Conout(cSpaceCon+cSpaceCon+"Compatibilizando tabela: "+cAlias)	
		
		dbUseArea( .T. , __LocalDriver , cDirAtSx+aArquivos[ nCont , 1 ] , cDBFAlias )
		aStru	:=	(cAlias)->(dbStruct())   
		cCpoChv	:= FRetChv(cAlias)
		
		While !(cDBFAlias)->(Eof())    		
			                              
			cChave := (cDBFAlias)->&(cCpoChv)
			lAchou := (cAlias)->(MsSeek(  Iif(cAlias$"SX6",Space(Iif(_lTAFGCorp,8,2)),"") + cChave) )			
			
			// ------------------------------------------------------------------------------------------
			// Tratamento para cTabsGrup -> Quando encontrar -> Exclui todo grupo para incluir novamente			
			// ------------------------------------------------------------------------------------------   
			If cAlias$cTabsGrup .AND. lAchou         
				
				// Exclui todo o grupo 
				While (cAlias)->(!EOF()) .AND.  (cAlias)->&(cCpoChv)==cChave   
					If Reclock( cAlias , !lAchou ) 
						(cAlias)->(dbDelete())   
						(cAlias)->(MsUnLock())
					EndIf 
					(cAlias)->(dbSkip())
				EndDo

				// Inclui todo o grupo
			  	While (cDBFAlias)->(!EOF()) .AND.  (cDBFAlias)->&(cCpoChv)==cChave 
			  		If Reclock( cAlias , lAchou )  
						For nX:=1 To Len(aStru)
							nPos 	:= (cAlias)->(FieldPos(aStru[nX,1])) 
							nPos2 	:= (cDBFAlias)->(FieldPos(aStru[nX,1]))           
							(cAlias)->(FieldPut(nPos,(cDBFAlias)->(FieldGet(nPos2))))
						Next nX
						(cAlias)->(MsUnLock())
						(cAlias)->(DbCommit())
					EndIf           			  	
			  		(cDBFAlias)->( dbSkip() )
			  	EndDo 	  
			  	
			// ------------------------------------------------------------------------------------------
			// Tratamento Comum 			
			// ------------------------------------------------------------------------------------------
			Else      			
				If Reclock( cAlias , !lAchou )  
					For nX:=1 To Len(aStru)
						nPos 	:= (cAlias)->(FieldPos(aStru[nX,1])) 
						nPos2 	:= (cDBFAlias)->(FieldPos(aStru[nX,1]))           
						(cAlias)->(FieldPut(nPos,(cDBFAlias)->(FieldGet(nPos2))))
					Next nX
					(cAlias)->(MsUnLock())
					(cAlias)->(DbCommit())
				EndIf  
				(cDBFAlias)->( dbSkip() )	
			
			EndIf    							
		EndDo  	
		(cDBFAlias)->( dbCloseArea() )   
	EndIf 
		
Next nCont           

// *********************************************************************                  
// 3. Atualizando tabelas no Banco                
// ********************************************************************* 
 
Conout(CRLF)
Conout(cSpaceCon+"3. "+Replicate("-",37))
Conout(cSpaceCon+"--  COMPATIBILIZANDO DIC X TOP (BANCO)  --")
Conout(cSpaceCon+Replicate("-",40))  

OpenSxs(,,,,,"SX2__","SX2",,.F.,,,.F.)
OpenSxs(,,,,,"SX3__","SX3",,.F.,,,.F.)
aNewStru	:=	{}  

While SX2__->( !Eof())    
                           
	cAlias	:=	SX2__->X2_CHAVE
	
   If !(cAlias$"FR1|MGO|MGP")
	
		Conout(cSpaceCon+cSpaceCon+"Atualizando estrutura da tabela: "+cAlias)
		
		dbSelectArea(cAlias)
		aStru := (cAlias)->(dbStruct())
		aNewStru := {}
		(cAlias)->(dbCloseArea())
		
		dbSelectArea("SX3")
		dbSetOrder(1)                                                   
		If SX3->(dbSeek(cAlias))
			While SX3->(!EOF()) .AND. SX3->X3_ARQUIVO==cAlias
				If SX3->X3_CONTEXT != "V"
		    		Aadd(aNewStru,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
				EndIf 
				SX3->(dbSkip())
			EndDo
				 
			// Faz alteração no banco
			TCALTER(RetSqlName(cAlias),aStru,aNewStru,@nErro)
		EndIf 
		
		If nErro != 0
			Conout(cSpaceCon+cSpaceCon+" *** ERRO TOP ->  Alias: " + cAlias )
		Endif
	
	EndIf

	SX2__->( dbSkip() )
End
SX2__->(DBcLOSEaREA())                         

// *********************************************************************                  
// 4. Atualizando AutoContidas   
// *********************************************************************  
/*
Conout(CRLF)
Conout(cSpaceCon+"4. "+Replicate("-",37) )
Conout(cSpaceCon+"--  IMPORTANDO AUTOCONTIDAS --")
Conout(cSpaceCon+Replicate("-",40))      

aArquivos	:= Directory( cDirCont+"*.dbf" ) 
cDBFAlias	:= GetNextAlias()

For nCont := 1 To Len( aArquivos )                                                      
	
	cAlias := AllTrim(Upper(SubStr(aArquivos[nCont,1],1,3)))
	dbSelectArea(cAlias)
	                
	aStru	:=	(cAlias)->(dbStruct()) 
	   
	dbUseArea( .T. , __LocalDriver , cDirCont+aArquivos[ nCont , 1 ] , cDBFAlias )  
	Conout(cSpaceCon+cSpaceCon+"Importando tabela: "+cAlias)
    
    // Verifica se tabela esta vazia para limpa-la
	If (cAlias)->(RecCount())<>0  
		While (cAlias)->(!EOF()) 
			If Reclock( cAlias , .F. ) 
				(cAlias)->(dbDelete())   
				(cAlias)->(MsUnLock())
			EndIf 
			(cAlias)->(dbSkip())
		EndDo
	EndIf    
	
	// Inclui
	While (cDBFAlias)->(!EOF())
		If Reclock( cAlias , .T. )  
			For nX:=1 To Len(aStru)       
				nPos 	:= (cAlias)->(FieldPos(aStru[nX,1]))      
				
				// Tratamento para FILIAL
				If SubSTR(aStru[nX,1],4, Len(aStru[nX,1])) == "_FILIAL"
					(cAlias)->(FieldPut(nPos, xFilial(cAlias))) 		
					
				// Tratamento para ID
				ElseIf SubSTR(aStru[nX,1],4, Len(aStru[nX,1])) == "_ID"  
					(cAlias)->(FieldPut(nPos, GetSx8Num(cAlias,aStru[nX,1])   )) 			
				    (cAlias)->(ConfirmSX8())
				    
				// Generico
				Else    
					nPos2 	:= (cDBFAlias)->(FieldPos(aStru[nX,1]))    
					(cAlias)->(FieldPut(nPos,(cDBFAlias)->(FieldGet(nPos2))))    
				EndIf
			Next nX
			
			(cAlias)->(MsUnLock())
			(cAlias)->(DbCommit())
		EndIf                    
		
		(cDBFAlias)->(DbSkip())
	EndDo       	

	(cDBFAlias)->(DbCloseArea())  
Next nCont
*/ 
           
Conout(CRLF+CRLF)
Conout(Replicate("*",60))
Conout("-- FINALIZANDO TAFDicES() "+Time()+" --")
Conout(Replicate("*",60))   
Conout(CRLF+CRLF)

Return Nil  


//-------------------------------------------------------------------
/*/{Protheus.doc} FRetChv

PARA UTILIZACAO DO PROJETO TAF - E-SOCIAL 
Retorna chave da tabela    

Parametros:
        cTabela	-> Identificacao/Alias da tabela
Retorno:
		cRet	-> String da chave da tabela a ser utilizada	

@author Dema De Los Rios
@since 21/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function FRetChv(cTabela)
    
Local cRet:= ""   

// Seta INDICE default
(cTabela)->(dbSetOrder(1))    

If "SIX"$cTabela
	cRet := "INDICE+ORDEM"    
ElseIf "SX1"$cTabela 
	cRet := "X1_GRUPO+X1_ORDEM"
ElseIf "SX2"$cTabela                                                                         
	cRet := "X2_CHAVE"                                                                                        
ElseIf "SX3"$cTabela 
	(cTabela)->(dbSetOrder(2))
	cRet := "X3_CAMPO"      
ElseIf "SX6"$cTabela                                                                         
	cRet := "X6_VAR"   
ElseIf "SX7"$cTabela                                                                         
	cRet := "X7_CAMPO"   
ElseIf "SX9"$cTabela 
	cRet := "X9_DOM"  
ElseIf "SXA"$cTabela                                                                         
	cRet := "XA_ALIAS"    
ElseIf "SXB"$cTabela                                                                         
	cRet := "XB_ALIAS"  
ElseIf "SXG"$cTabela                                                                         
	cRet := "XG_GRUPO"  
ElseIf "SXQ"$cTabela                                                                         
	cRet := "XQ_ALIAS"   
ElseIf "SXR"$cTabela                                                                         
	cRet := "XR_ALIAS"   
ElseIf "SXS"$cTabela                                                                         
	cRet := "XS_PROGRAMA"
EndIf
	
Return cRet      


User Function TAFConvert()
TAFConvert()
Return

Function TAFConvert()
Local	aWizard	:=	{}

RpcSetType(3)
RpcSetEnv("T1","D MG 01 ")

If ImpWizard( "TAFImport" ) .And. XFUNLoadProf( "TAFImport" , @aWizard )
	CSV2DBF( aWizard )
	
EndIf

Static Function CSV2DBF( aWizard )
Local	lFirst	:=	.T.
Local	aTemp	:=	{}
Local	nI		:=	0
Local  cSepar	:=	aWizard[1,2]

If File( aWizard[1,1] )
	If FT_FUse ( aWizard[1,1] ) <> -1

		FT_FGoTop ()
		While ( !FT_FEof () )
			cLinha	:=	FT_FReadLn ()
			If lFirst
				aTemp	:=	CriaEstr( cLinha , cSepar )
				lFirst	:=	.F.
			Else
			
				aInfo	:=	ProcLinha( cLinha , .F. , cSepar )
				RecLock(aTemp[1],.T.)
				
				For nI := 1 To Len( aTemp[3] )
					 
						(aTemp[1])->( FieldPut ( nI , aInfo[nI,1] ) )
					
				Next nI
				
				MsUnLock()
				
			EndIf
			FT_FSkip ()
		Enddo		
		FT_FUse ()
		
		__CopyFIle(aTemp[2]+".dbf",StrTran(aWizard[1,1],".csv",".dbf"))
		
		MSGALERT("Gerado!!!")	 
	EndIf
EndIf
Return

Static Function CriaEstr( cLinha , cSepar )
Local	nI		:=	0
Local	cChar	:=	""
Local	aCmp	:=	{}
Local	cAlias	:=	"TRB"

aCmp	:=	ProcLinha( cLinha , .T. , cSepar )

cArq	:=	CriaTrab (aCmp)
DbUseArea (.T., __LocalDriver, cArq, cAlias)

Return {cAlias, cArq, aCmp}

Static Function ProcLinha( cLinha , lFirst , cSepar)
Local	nI		:=	0
Local	aInf	:=	{}
Local	cChar	:=	""
Local	nCol	:=	1
Local	cTam	:=	""

If Right( cLinha , 1 ) == cSepar
	cLinha	+=	" "
EndIf
If Left( cLinha , 1 ) == cSepar
	cLinha	:=	" "+cLinha
EndIf

For nI := 1 To Len( cLinha )

	If	SubStr( cLinha , nI , 1) <> cSepar
			If nCol <= 3 .And. lFirst
				cTam	+=	SubStr( cLinha , nI , 1)
			Else	
				cChar	+=	SubStr( cLinha , nI , 1)
			EndIf
			nCol++
			
			If nI == Len( cLinha )
				aAdd (aInf, {AllTrim(NoAcento(cChar)),		"C", 	Val( cTam ),		0})
				cChar	:=	""
				cTam	:=	""
				nCol	:=	1
			EndIf
	Else
		aAdd (aInf, {AllTrim(NoAcento(cChar)),		"C", 	Val( cTam ),		0})
		cChar	:=	""
		cTam	:=	""
		nCol	:=	1
	EndIf 

Next nI
Return aInf

Static Function ImpWizard ( cNomWiz )
Local	aTxtApre		:=	{}
Local	aPaineis		:=	{}
Local	cTitObj1		:=	""
Local	lRet			:=	.T.

aAdd ( aTxtApre , "CSV To DBF" )
aAdd ( aTxtApre , "" )	
aAdd ( aTxtApre , "Preencha corretamente as informações solicitadas." )
aAdd ( aTxtApre , "Informações necessárias para a importação do arquivo texto." )

//ÚÄÄÄÄÄÄÄÄ¿
//³Painel 0³
//ÀÄÄÄÄÄÄÄÄÙ	
aAdd ( aPaineis , {} )
nPos	:=	Len ( aPaineis )
aAdd ( aPaineis[nPos] , "Preencha corretamente as informações solicitadas." )
aAdd ( aPaineis[nPos] , "Parâmetros da importação" )
aAdd ( aPaineis[nPos] , {} )

aAdd (aPaineis[nPos][3], {0,,,,,,,});							aAdd (aPaineis[nPos][3], {0,,,,,,,})
aAdd (aPaineis[nPos][3], {0,,,,,,,});							aAdd (aPaineis[nPos][3], {0,,,,,,,})
aAdd (aPaineis[nPos][3], {0,,,,,,,});							aAdd (aPaineis[nPos][3], {0,,,,,,,})

cTitObj1	:=	"Selecione o arquivo: "				
aAdd (aPaineis[nPos][3], {1,cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {2,,,1,,,,,,.T.})
aAdd (aPaineis[nPos][3], {0,,,,,,,});							aAdd (aPaineis[nPos][3], {0,,,,,,,})
aAdd (aPaineis[nPos][3], {0,,,,,,,});							aAdd (aPaineis[nPos][3], {0,,,,,,,})

cTitObj1	:=	"Separador";										aItens1	:=	{}
																	aAdd (aItens1, ";")
																	aAdd (aItens1, "|")
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});				aAdd (aPaineis[nPos][3], {3,,,,,aItens1,,})

lRet	:=	XFUNWizard ( aTxtApre , aPaineis , cNomWiz )

Return lRet


USER Function TAFImport()
Local	aWizard	:=	{}
Local	aArquivos	:=	Directory( "\ATUSX_TAF\bra\*.dbf" )
Local	cAlias		:=	""
Local	nX, nI, nPos, nPos2, nErro
       
Conout("*** TAFImport -> Preparando ambiente...")
RpcSetType( 3 )
RpcSetEnv( "T1" , "D MG 01 " )

If MsgYesNo("ATENÇÃO: " + CRLF + CRLF + "Deseja compatibilizar os SX'S (dicionário de dados) e atualizar as tabelas no banco ? ") 

	//--------------------compatibilizacao dos sxs
	Conout("---------------------------------")
	Conout("-- COMPATIBILIZANDO DICIONARIO --")
	Conout("---------------------------------")
	OpenSxs(,,,,,"SX2__","SX2",,.F.,,,.F.)
	While SX2__->( !Eof())
		RecLock( 'SX2__' , .F. )
			SX2__->X2_ARQUIVO 	:=	SX2__->X2_CHAVE + 'T10'		
		MsUnLock()
		SX2__->( dbSkip() )
	End
	SX2__->(DBcLOSEaREA())
	
	OpenSxs(,,,,,"SX3__","SX3",,.F.,,,.F.)
	While SX3__->( !Eof())
		If SX3__->X3_GRPSXG == '033' 
			RecLock( 'SX3__' , .F. )
				SX3__->X3_TAMANHO 	:=	8
			MsUnLock()
		EndIf
		SX3__->( dbSkip() )
	End
	SX3__->(DBcLOSEaREA())
	
	For nI := 1 To Len( aArquivos )
		cAlias	:=	SubStr( aArquivos[ nI , 1 ]	, 1 , 3 )
	
		Conout("Importando tabela: "+cAlias)	
	
		dbUseArea( .T. , __LocalDriver , "\ATUSX_TAF\bra\"+aArquivos[ nI , 1 ] , cAlias+"2" )
			
		aStru	:=	( cAlias )->( dbStruct() )
		While !( cAlias+"2" )->( Eof() )
			Reclock( cAlias , .T. )
			For nX := 1 To Len( aStru )
				nPos := ( cAlias )->( FieldPos( aStru[ nX , 1 ] ) )
				nPos2 := ( cAlias+"2" )->( FieldPos( aStru[ nX , 1 ] ) )
				( cAlias )->( FieldPut( nPos , ( cAlias+"2" )->( FieldGet( nPos2 ) ) ) )
			Next nX
			MsUnLock()
			dbCommit()
				
			( cAlias+"2" )->( dbSkip() )
		End
		
		(cAlias+"2")->( dbCloseArea() )
	Next nI

	Conout("----------------------------------")
	Conout("-- ATUALIZANDO TABELAS NO BANCO --")
	Conout("----------------------------------")
	OpenSxs(,,,,,"SX2__","SX2",,.F.,,,.F.)
	OpenSxs(,,,,,"SX3__","SX3",,.F.,,,.F.)
	aNewStru	:=	{}
	While SX2__->( !Eof())
		cAlias	:=	SX2__->X2_CHAVE
		Conout("Atualizando estrutura da tabela: "+cAlias)
		
		dbSelectArea(cAlias)
		aStru := (cAlias)->(dbStruct())
		aNewStru := {}
		(cAlias)->(dbCloseArea())
		
		dbSelectArea("SX3")
		dbSetOrder(1)
		If SX3->(dbSeek(cAlias))
			While SX3->(!EOF()) .AND. SX3->X3_ARQUIVO==cAlias
				If SX3->X3_CONTEXT != "V"
		    		Aadd(aNewStru,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
				EndIf 
				SX3->(dbSkip())
			EndDo
				 
			// Faz alteração no banco
			TCALTER(RetSqlName(cAlias),aStru,aNewStru,@nErro)
		EndIf 
		
		If nErro != 0
			Conout("ERRO TOP ->  Alias: " + cAlias )
		Endif 
	
		SX2__->( dbSkip() )
	End
	SX2__->(DBcLOSEaREA())           
	
EndIf

//----------------------------------
Conout("------------------------------")
Conout("-- ATUALIZANDO AUTOCONTIDAS --")
Conout("------------------------------")

aArquivos	:=	Directory( "\ATUSX_TAF\*.dbf" )
For nI := 1 To Len( aArquivos )
	cAlias	:=	SubStr( aArquivos[ nI , 1 ]	, 1 , 3 )

	Conout("Importando tabela: "+cAlias)	
	dbUseArea( .T. , "TOPCONN" , cAlias )
	If ( cAlias )->( RecCount() ) > 0
		ConOut( "     -> Falhou. Tabela jah com conteudo!!! " )
		Loop
	EndIf

	dbUseArea( .T. , __LocalDriver , "\ATUSX_TAF\"+aArquivos[ nI , 1 ] , cAlias+"2" )
		
	aStru	:=	( cAlias )->( dbStruct() )
	For nX := 1 To Len( aStru )
		nPos := ( cAlias )->( FieldPos( aStru[ nX , 1 ] ) )
		nPos2 := ( cAlias+"2" )->( FieldPos( aStru[ nX , 1 ] ) )
					
		If !( nPos > 0 .And. nPos2 > 0 )			
			ConOut( "     -> Falhou. Campo nao existe: "+aStru[ nX , 1 ] )
			Exit
		EndIf	
	Next nX
	
	If nPos > 0 .And. nPos2 > 0
		While !( cAlias+"2" )->( Eof() )
			Reclock( cAlias , .T. )
			For nX := 1 To Len( aStru )
				nPos := ( cAlias )->( FieldPos( aStru[ nX , 1 ] ) )
				nPos2 := ( cAlias+"2" )->( FieldPos( aStru[ nX , 1 ] ) )
							
				If nPos > 0 .And. nPos2 > 0			
					( cAlias )->( FieldPut( nPos , ( cAlias+"2" )->( FieldGet( nPos2 ) ) ) )
				Else
					ConOut( "     -> Falhou. Campo nao existe: "+aStru[ nX , 1 ] )
					Exit
				EndIf	
			Next nX
			MsUnLock()
			dbCommit()
			
			( cAlias+"2" )->( dbSkip() )
		End
	EndIf
	
	(cAlias+"2")->( dbCloseArea() )
Next nI

Conout("----------------------------------------")
Conout("-- ENCERRAMENTO DAS COMPATIBILIZACOES --")
Conout("----------------------------------------")

Return

Function FCargaST(cAlias)    

Local cMvDimpTAF 	:= "Layout_TAF\xmls_eSoc\" //Alltrim( GetNewPar( "MV_DIMPTAF", "" ) )     
Local cXmlString 	:= ""
Local aArq 			:= Directory( cMvDimpTAF + "*.xml" )	
Local nCont 		:= 0    
Local nCont2 		:= 0    
Local cFile 		:= ""
Local oXml			:= NIL   
Local cError     	:= ""
Local cWarning 		:= ""        

//For nCont2:=1 to 40
    
	Conout(StrZero(nCont2,3))
	For nCont:=1 to Len(aArq)
	
		cFile :=  cMvDimpTAF+aArq[nCont,01]
		
		If File(cFile)
	
			oXml := XmlParserFile( cFile, "_", @cError, @cWarning )       
			cXmlString:= XmlSaveStr(oXml)

			If RecLock(cAlias,.T.)   
				
				Replace (cAlias)->TAFFIL  	With '001' 
				Replace (cAlias)->TAFCODMSG	With "2" 
				Replace (cAlias)->TAFSEQ		With "001"
				Replace (cAlias)->TAFTPREG	With SubStr( AllTrim(aArq[nCont,1]),1, (Len(AllTrim(aArq[nCont,1]))-4)  )
				Replace (cAlias)->TAFKEY 	With (DToS(dDataBase)+Time()+(cAlias)->TAFTPREG)+StrZero(nCont2,4)+StrZero(nCont,4)
				Replace (cAlias)->TAFMSG		With cXmlString
			 	Replace (cAlias)->TAFSTATUS	With "1"
				
				(cAlias)->(MsUnLock())
			EndIf          
			
		EndIf 
	                         
	Next nCont           
	
//Next nCont2 
	                                                
Alert("Carga Completa em " + cAlias )  


Return NIl

//-------------------------------------------------------------------
/*{Protheus.doc} MileToDef()
@author Alexandre Inacio Lemes
@since 04/04/2014
@version 1.0
*/ 
//-------------------------------------------------------------------   
Function MileToDef()

Local cError	:= ""
Local cWarning	:= ""
Local cFile     := GetSrvProfString("Startpath","")+"LAYOUT.DEF"

Local nHdl      := FCreate(cFile)
Local nX		:= 0
Local nY		:= 0
Local nFieldsXZ4:= 0

Local oXml		:= Nil

PRIVATE oXZ1      := Nil
PRIVATE oXZ2      := Nil
PRIVATE oXZ4      := Nil
PRIVATE oXZ4Field := Nil

If nHdl == -1
	MsgAlert(STR0001+cFile+STR0002,STR0003)
	Return
EndIf

dbSelectArea("SX3") 
SX3->(dbSetOrder(2))

dbSelectArea("XXJ")
XXJ->(dbSetOrder(1))
XXJ->(dbGoTop())

ProcRegua(RecCount())

While !XXJ->(Eof())
	
	IncProc()
	
	oXml := XmlParser(XXJ->XXJ_LAYOUT,"_",@cError,@cWarning)
	
	If (oXml == NIL )
		MsgStop(STR0004+cError+" / "+cWarning)
		Exit
	EndIf
	
	FWrite(nHdl,"["+oXml:_CFGA600:_XZ1MASTER:_XZ1_DESC:_VALUE:TEXT+"]"+CRLF)
	
	oXZ1 := oXml:_CFGA600:_XZ1MASTER

	If Type("oXZ1:_XZ1_LAYOUT")<> "U";FWrite(nHdl,oXZ1:_XZ1_LAYOUT:REALNAME+"="+oXZ1:_XZ1_LAYOUT:_VALUE:TEXT+CRLF); EndIf
	If Type("oXZ1:_XZ1_DESC")  <> "U";FWrite(nHdl,oXZ1:_XZ1_DESC:REALNAME  +"="+oXZ1:_XZ1_DESC:_VALUE:TEXT+CRLF)  ; EndIf
	If Type("oXZ1:_XZ1_ADAPT") <> "U";FWrite(nHdl,oXZ1:_XZ1_ADAPT:REALNAME +"="+oXZ1:_XZ1_ADAPT:_VALUE:TEXT+CRLF) ; EndIf
	If Type("oXZ1:_XZ1_TABLE") <> "U";FWrite(nHdl,oXZ1:_XZ1_TABLE:REALNAME +"="+oXZ1:_XZ1_TABLE:_VALUE:TEXT+CRLF) ; EndIf
	If Type("oXZ1:_XZ1_DESTAB")<> "U";FWrite(nHdl,oXZ1:_XZ1_DESTAB:REALNAME+"="+oXZ1:_XZ1_DESTAB:_VALUE:TEXT+CRLF); EndIf
	If Type("oXZ1:_XZ1_ORDER") <> "U";FWrite(nHdl,oXZ1:_XZ1_ORDER:REALNAME +"="+oXZ1:_XZ1_ORDER:_VALUE:TEXT+CRLF) ; EndIf
	If Type("oXZ1:_XZ1_MVCOPT")<> "U";FWrite(nHdl,oXZ1:_XZ1_MVCOPT:REALNAME+"="+oXZ1:_XZ1_MVCOPT:_VALUE:TEXT+CRLF); EndIf
	If Type("oXZ1:_XZ1_MVCMET")<> "U";FWrite(nHdl,oXZ1:_XZ1_MVCMET:REALNAME+"="+oXZ1:_XZ1_MVCMET:_VALUE:TEXT+CRLF); EndIf

	FWrite(nHdl,CRLF)
		
	oXZ2 := oXml:_CFGA600:_XZ1MASTER:_XZ2DETAIL:_ITEMS
	
	If Type("oXZ2:_ITEM") <> "U"
		
		For nX := 1 To Len(oXZ2:_ITEM)
			
			If ValType("oXZ2:_ITEM[nX]:_XZ2_CHANEL")            <> "U" ; FWrite(nHdl,oXZ2:_ITEM[nX]:_XZ2_CHANEL:REALNAME+"="+oXZ2:_ITEM[nX]:_XZ2_CHANEL:TEXT+CRLF)                              ; EndIf
			If ValType("oXZ2:_ITEM[nX]:_XZ2_SEQ")               <> "U" ; FWrite(nHdl,oXZ2:_ITEM[nX]:_XZ2_SEQ:REALNAME+"="+oXZ2:_ITEM[nX]:_XZ2_SEQ:TEXT+CRLF)                                    ; EndIf
			If ValType("oXZ2:_ITEM[nX]:_XZ3DETAIL:_XZ3_CHANEL") <> "U" ; FWrite(nHdl,oXZ2:_ITEM[nX]:_XZ3DETAIL:_XZ3_CHANEL:REALNAME+"="+oXZ2:_ITEM[nX]:_XZ3DETAIL:_XZ3_CHANEL:_VALUE:TEXT+CRLF) ; EndIf
			If ValType("oXZ2:_ITEM[nX]:_XZ3DETAIL:_XZ3_DESC")   <> "U" ; FWrite(nHdl,oXZ2:_ITEM[nX]:_XZ3DETAIL:_XZ3_DESC:REALNAME+"="+oXZ2:_ITEM[nX]:_XZ3DETAIL:_XZ3_DESC:_VALUE:TEXT+CRLF)     ; EndIf
			If ValType("oXZ2:_ITEM[nX]:_XZ3DETAIL:_XZ3_IDOUT")  <> "U" ; FWrite(nHdl,oXZ2:_ITEM[nX]:_XZ3DETAIL:_XZ3_IDOUT:REALNAME+"="+oXZ2:_ITEM[nX]:_XZ3DETAIL:_XZ3_IDOUT:_VALUE:TEXT+CRLF)   ; EndIf
			If ValType("oXZ2:_ITEM[nX]:_XZ3DETAIL:_XZ3_OCCURS") <> "U" ; FWrite(nHdl,oXZ2:_ITEM[nX]:_XZ3DETAIL:_XZ3_OCCURS:REALNAME+"="+oXZ2:_ITEM[nX]:_XZ3DETAIL:_XZ3_OCCURS:_VALUE:TEXT+CRLF) ; EndIf
			
			FWrite(nHdl,CRLF)

			oXZ4 := oXml:_CFGA600:_XZ1MASTER:_XZ2DETAIL:_ITEMS:_ITEM[nX]:_XZ4DETAIL
			
			If Type("oXZ4:_ITEMS") <> "U"
				
				If Type("oXZ4:_ITEMS:_ITEM") == "A"
					nFieldsXZ4 := Len(oXZ4:_ITEMS:_ITEM)  
				Else
					nFieldsXZ4 := 1
				EndIf
  				
				For nY := 1 To nFieldsXZ4
					
					If Type("oXZ4:_ITEMS:_ITEM") == "A"
						oXZ4Field := oXml:_CFGA600:_XZ1MASTER:_XZ2DETAIL:_ITEMS:_ITEM[nX]:_XZ4DETAIL:_ITEMS:_ITEM[nY]
					Else
						oXZ4Field := oXml:_CFGA600:_XZ1MASTER:_XZ2DETAIL:_ITEMS:_ITEM[nX]:_XZ4DETAIL:_ITEMS:_ITEM
					EndIf

					If Type("oXZ4Field:_XZ4_SEQ")  <> "U" ; FWrite(nHdl,oXZ4Field:_XZ4_SEQ:REALNAME+"="+oXZ4Field:_XZ4_SEQ:TEXT+CRLF)      ; EndIf
					If Type("oXZ4Field:_XZ4_FIELD")<> "U" ; FWrite(nHdl,oXZ4Field:_XZ4_FIELD:REALNAME+"="+oXZ4Field:_XZ4_FIELD:TEXT+CRLF)  ; EndIf
					If Type("oXZ4Field:_XZ4_DESC") <> "U" ; FWrite(nHdl,oXZ4Field:_XZ4_DESC:REALNAME+"="+oXZ4Field:_XZ4_DESC:TEXT+CRLF)    ; EndIf

					If Type("oXZ4Field:_XZ4_TYPFLD") <> "U"
						FWrite(nHdl,oXZ4Field:_XZ4_TYPFLD:REALNAME+"="+oXZ4Field:_XZ4_TYPFLD:TEXT+CRLF)
					Else
						IIf( SX3->(dbSeek(AllTrim(oXZ4Field:_XZ4_FIELD:TEXT))) , FWrite(nHdl,"XZ4_TYPFLD"+"="+SX3->X3_TIPO+CRLF) , FWrite(nHdl,"XZ4_TYPFLD= "+CRLF) )
					EndIf

					If Type("oXZ4Field:_XZ4_SOURCE") <> "U" ; FWrite(nHdl,oXZ4Field:_XZ4_SOURCE:REALNAME+"="+oXZ4Field:_XZ4_SOURCE:TEXT+CRLF); EndIf

					If Type("oXZ4Field:_XZ4_EXEC") <> "U" 
						FWrite(nHdl,oXZ4Field:_XZ4_EXEC:REALNAME+"="+oXZ4Field:_XZ4_EXEC:TEXT+CRLF)    
                    Else
						FWrite(nHdl,"XZ4_EXEC= "+CRLF)
					EndIf
					
					FWrite(nHdl,CRLF)
					
				Next nY
				
			EndIF
			
		Next nX
		
	EndIf
	
	FWrite(nHdl,"###"+CRLF)
	
	FWrite(nHdl,CRLF)
	
	XXJ->(dbSkip())
	
EndDo()

FClose(nHdl)

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} U_FRotMenu
Verifica o Menu e exibe os itens faltantes na TAFAINTEG, TAFROTINAS
e TAFA500

@Author Evandro dos Santos Oliveira

@since 16/06/2015
@version 1.0
/*/
//-------------------------------------------------------------------
User Function FRotMenu()

	Local cArquivo := ""
	Local cDir     := "C:\" 
	Local cError	 := ""
	Local cWarning := ""
	Local aRotinas := {}
	Local oHash	 := {}
	Local xValue   := Nil
	Local cLog		 := ""
	Local nX 		 := 1
	Local aFalTRot := {}
	Local aFalTInt := {}
	Local aFalT500 := {}
	Local aTafInt  := {}
	Local aTafIEcf := {}
	Local aTafIFis := {}
	Local aTafIEso := {}	
	Local aTaf500  := {}
	Local oTafRot  := Nil 
	Local oTafInt	 := Nil
	Local oAutoCon := Nil 
	Local oESocial := Nil 
	
	cArquivo := cGetFile ('*.XNU|*.XNU','Importar Arquivo de Menu',1,cDir,.F.,GETF_LOCALHARD)
	
	//Busca Arrays do TAFAINTEG
	aTafIEcf := TAFRtECF()
	aTafIFis := TAFRtFis()
	aTafIEso := TAFRtEso()
	
	AEval(aTafIEcf, {|x|aAdd(aTafInt,{Substr( LTrim(x[2]),4,3),"TAFA" + Substr( LTrim(x[2]),4,3)})})
	AEval(aTafIFis, {|x|aAdd(aTafInt,{Substr( LTrim(x[2]),4,3),"TAFA" + Substr( LTrim(x[2]),4,3)})})
	AEval(aTafIEso, {|x|aAdd(aTafInt,{Substr( LTrim(x[2]),4,3),"TAFA" + Substr( LTrim(x[2]),4,3)})})
	
	//Cria Objeto Hash com as rotinas dos Arrays da TAFAINTEG
	oTafInt := aToHM(aTafInt,1,3)
	
	//Cria Objeto Hash das tabelas autocontidas
	oAutoCon := aToHM(TAFRotinas(,,.T.,4),1,3) 
	//Cria Objeto Hash das tabelas do e-Social
	oESocial := aToHM(TAFRotinas(,,.T.,2),1,3)

	//Busca Array do TAFROTINAS e cria o objeto Hash
	oTafRot := aToHM(TAFRotinas(,,.T.),1,3)
	
	
	aTaf500 := FArrT500()
	
	//Array com Rotinas encontradas no Menu
	aRotinas := FRetFunc(cArquivo)
	
	For nX := 1 To Len(aRotinas)
	
		//Procura Menu no Hash do TAFAROTINAS
		If !(HMGet( oTafRot , aRotinas[nX][1] , @xValue ))
			aAdd(aFalTRot,aRotinas[nX])
		EndIf
		xValue := Nil 
		
		//Procura Menu no Hash do TAFAINTEG
		If !(HMGet( oTafInt ,Substr(aRotinas[nX][1],5,3),@xValue ))
			xValue := Nil 
			//Desconsidero as tabelas AutoContidas
			If !(HMGet(oAutoCon ,aRotinas[nX][1],@xValue ))
				aAdd(aFalTInt,aRotinas[nX],)
			EndIf
		EndIf
		
		//Procura Menu no Array da TAFA500 não foi possivel utilizar Hash por que o Array é Unidimensional
		If aScan( aTaf500, { |x| x == aRotinas[nX][1] } ) == 0	
			If (!(HMGet(oAutoCon ,aRotinas[nX][1],@xValue ))) .And. (!(HMGet(oESocial ,aRotinas[nX][1],@xValue )))	
				aAdd(aFalT500,aRotinas[nX])
			EndIf
		EndIf
		
	Next nX 
	
	TAFShowLog(aFalTRot,aFalTInt,aFalT500)
	
	
Return NIL 

//-------------------------------------------------------------------
/*/{Protheus.doc} FRetFunc
Retorna Fontes do Menu

@param	 - Path do Arquivo
@return - aRotMenu - Array com os Fontes do Menu

@Author Evandro dos Santos Oliveira

@obs - São desconsiderados os fontes que não Iniciam com "TAFA" e
		que não tem o quinto caracter (do nome do fonte) numérico.

@since 16/06/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function FRetFunc(cArquivo)

	Local cString  := ""
	Local cNomeMn	 := ""
	Local nTot     := 0
	Local aRotMenu := {}
	Local nPos		 := 0
	Local nPosIni  := 0
	Local nPosFim  := 0
	Local nX		 := 0 
	
	If FT_Fuse(cArquivo) == -1
		MsgStop('Erro de abertura : FERROR '+str(ferror(),4))
	Else
	
		nTot := FT_FLastRec() //Implementar barra de progresso
		
		FT_FGotop()
		
		While !FT_FEof()
			cLinha := FT_FREADLN()
			cLinha := AllTrim(cLinha)
			For nX := 1 To Len(cLinha)
			
				If (AT('<MenuItem',cLinha)) > 0
					//Armazeno o Nome do Menu, ele vem sempre antes da função.
					FT_FSkip()
					cLinha  := FT_FREADLN()
					cLinha  := AllTrim(cLinha)
					nPosIni := AT(">",cLinha)
					nPosIni++
					nPosFim := AT("</",cLinha)
					If (AT('"pt"',cLinha)) > 0
						cNomeMn := Substr(cLinha,nPosIni,nPosFim-nPosIni)
					Else
						cNomeMn := ""
					EndIf
					nX := Len(cLinha)++
				Else
					nPos := AT('<Function>',cLinha)
					If nPos > 0
						nPosIni := nPos+10
						If Substr(cLinha,nPosIni,4) == "TAFA" .And. IsDigit(Substr(cLinha,nPosIni+5,1))
							nPosFim := AT("</",cLinha)
							aAdd(aRotMenu,{Substr(cLinha,nPosIni,nPosFim-nPosIni),cNomeMn})
						EndIf
						nX := Len(cLinha)++ //Quando encontro a função estouro o array
					EndIf
				EndIf
			Next nX
			
			FT_FSkip()		
		EndDo
	
		FT_FUse()
	EndIf
	
Return (aRotMenu)


//-------------------------------------------------------------------
/*/{Protheus.doc} TAFShowLog
Exibe fontes faltantes

@aNTafRot	 - Fontes não encontrados no TAFAROTINAS
@aNTafInt	 - Fontes não encontrados no TAFAINTEG 
aFalT500	 - Fontes não encontrados no TAFA500

@return 	 - Nil

@Author Evandro dos Santos Oliveira

@since 16/06/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function TAFShowLog(aNTafRot,aNTafInt,aFalT500)
	
	Local cTxt      := ""
	Local cFileLog  := ""
	Local cTxtIntro := ""
	Local cFile     := ""
	Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
	
	Local nX        := 0
	Local nY        := 0
	
	Local oDlgLog   := Nil
	Local oMemo     := Nil
	
	
	cTxt += Chr( 13 ) + Chr( 10 )
	cTxt += "Tabelas não encontras no TAFROTINAS: (E-Social,Fiscal,ECF e Auto-Contidas)" + Chr( 13 ) + Chr( 10 )	
	cTxt += Chr( 13 ) + Chr( 10 )
	For nY := 1 To Len(aNTafRot)			
		cTxt += aNTafRot[nY][1] + " - " +  aNTafRot[nY][2] 
		cTxt += Chr( 13 ) + Chr( 10 )
	Next		
	cTxt += Chr( 13 ) + Chr( 10 )
	
	cTxt += "Tabelas não encontras no TAFAINTEG: (E-Social,Fiscal e ECF)" + Chr( 13 ) + Chr( 10 )
	cTxt += Chr( 13 ) + Chr( 10 )	
	For nY := 1 To Len(aNTafInt)			
		cTxt += aNTafInt[nY][1] + " - " +  aNTafInt[nY][2] 
		cTxt += Chr( 13 ) + Chr( 10 )
	Next
	cTxt += Chr( 13 ) + Chr( 10 )
	
	cTxt += "Tabelas não encontras no TAFA500: (Fiscal e ECF)" + Chr( 13 ) + Chr( 10 )	
	cTxt +=  Chr( 13 ) + Chr( 10 )
	For nY := 1 To Len(aFalT500)			
		cTxt += aFalT500[nY][1] + " - " +  aFalT500[nY][2] 
		cTxt += Chr( 13 ) + Chr( 10 )
	Next
	cTxt += Chr( 13 ) + Chr( 10 )
	
	If (Len(aNTafRot) > 0 ) .And. Len(aNTafInt) > 0 .And. Len(aFalT500) > 0
		cTxt += "* Corrigir o TAFROTINAS e executar essa função novamente para obter um resultado preciso dos fontes que"
		If Len(aNTafInt) > 0 .And. Len(aFalT500) > 0
			cTxt += " faltam nas rotinas TAFAINTEG e TAFA500"
		ElseIf Len(aNTafInt) > 0
			cTxt += " faltam na rotina TAFAINTEG."
		Else
			cTxt += " que faltam na rotina TAFA500."
		EndIf	
		cTxt += Chr( 13 ) + Chr( 10 )
	EndIf
	cTxt += "* Foram desconsiderados todos os fontes que não começam com 'TAFA' e não tem o quinto caracter numérico"
	cTxt += Chr( 13 ) + Chr( 10 )
	cTxt += "* Verificar se os fontes que faltam são fontes de processamento ou views, nesse caso desconsidere."
	cTxt += Chr( 13 ) + Chr( 10 )

	cTxt += Replicate( '=', 100 ) + Chr( 13 ) + Chr( 10 )
	
	If !Empty( cTxt )                                 
	
		cFileLog := MemoWrite( Criatrab( , .F. ) + ".Log", cTxt )
		
		cTxtIntro += "<table width='100%' border=2 cellpadding='15' cellspacing='5'>"
		cTxtIntro += "<tr>"
		cTxtIntro += "<td align='center'>"
		cTxtIntro += "<font face='Tahoma' size='+1'><b>Verificação das Rotinas do MENU</b></font>"
		cTxtIntro += "</td>"
		cTxtIntro += "</tr>"
		cTxtIntro += "<tr>"
		cTxtIntro += "<td>teste"
		cTxtIntro += "<br><br><br><br><br><br><br><br><br>"
		cTxtIntro += "<br><br><br><br><br><br><br><br><br>"
		cTxtIntro += "</td>"
		cTxtIntro += "</tr>"
		cTxtIntro += "</table>"
		
		Define MsDialog oDlgLog Title "Log do Processamento" From 00,00 To 500,700 Pixel	                   
		
			TSay():New( 005, 005, {|| cTxtIntro }, oDlgLog , , , , , , .T., , , 340, 200, , , , .T., , .T. )	
			@045,015 Get oMemo Var cTxt Memo Size 320,150 Of oDlgLog Pixel ReadOnly
			TButton():New( 220, 180, '&Salvar...', oDlgLog, {|| cFile := cGetFile( cMask, "" ), If( cFile = "", .T., MemoWrite( cFile, cTxt ) ) }, 075, 015, , , ,.T., , , , , , )
			TButton():New( 220, 270, '&Ok', oDlgLog,{|| oDlgLog:End() }, 075, 015, , , , .T., , , , , , )	
			
		Activate MsDialog oDlgLog Centered
		
	EndIf

Return ( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TAFIMPTXT  ºAutor  ³Evandro S. Oliveira º Data ³  27/11/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Faz a Leitura em um arquivo de Texto importa os dados para º±±
±±º          ³ um Array para atualização do plano de compras              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºPalavras Chaves: ³ exportacao, arquivo, plano                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function TAFIMPTXT()

Local oDlg			:=	Nil
Local cEmp			:=	Space( 2 )
Local cFil			:=	Space( 8 )
Local lSetEnv		:= .F.
Local bProcessar	:=	{ || Processa( { || lSetEnv := RPCSetEnv( cEmp, cFil ) } ), Iif( lSetEnv, ( FParam( cEmp, cFil ), oDlg:End() ), MsgStop( "Ambiente não disponível!" ) ) }
Local bSair		:=	{ || oDlg:End() }
Local bWhen		:=	{ || !Empty( cEmp ) .and. !Empty( cFil ) }

RPCSetType( 3 )

Define MsDialog oDlg From 000,000 to 175,300 Title "Importação Autocontida" Pixel

	TGroup():New( 010, 005, 065, 145, "", oDlg,,, .T. )

		TSay():New( 020, 010, { || "Empresa" }, oDlg,,,,,, .T.,,, 040, 010 )
		TSay():New( 045, 010, { || "Filial" } , oDlg,,,,,, .T.,,, 040, 010 )

		@020,055 MsGet cEmp Picture "@!" Size 085,010 Of oDlg Pixel
		@045,055 MsGet cFil Picture "@!" Size 085,010 Of oDlg Pixel

	TButton():New( 070, 050, "Processar", oDlg, bProcessar, 045, 015,,,, .T.,,,, bWhen )
	TButton():New( 070, 100, "Sair"     , oDlg, bSair     , 045, 015,,,, .T. )

Activate MsDialog oDlg Centered

RPCClearEnv()

Return()

//---------------------------------------------------------------------------
/*/{Protheus.doc} FParam



@Author	Felipe de Carvalho Seolin
@Since		20/07/2015
@Version	1.0
/*/
//----------------------------------------------------------------------------
Static Function FParam( cEmp, cFil )

Local oDlg			:=	Nil
Local cDir			:=	"C:\"	//Colocar função para retornar drive
Local cAlias		:=	Space( 3 )
Local cIndice		:=	Space( 1 )
Local cArquivo	:=	""
Local cDelimit	:=	""
Local aDelimit	:=	{}
Local aHeader		:=	{}
Local aBrowse		:=	{}
Local bAlias		:=	{ || cAlias := FGetAlias() }
Local bIndice		:=	{ || cIndice := FGetInd( cAlias ) }
Local bArquivo	:=	{ || cArquivo := cGetFile( "*.*|*.*", "Importar Plano", 1, cDir, .F., GETF_LOCALHARD + GETF_LOCALFLOPPY ) }
Local bProcessar	:=	{ || Iif( GeraBrowse( @aHeader, @aBrowse, cDelimit, cArquivo ), ( Tela( aHeader, aBrowse, cAlias, cIndice ), oDlg:End() ), oDlg:End() ) }
Local bSair		:=	{ || oDlg:End() }

Define MsDialog oDlg From 000,000 to 270,300 Title "Importação Autocontida" Pixel

	TGroup():New( 010, 005, 115, 145, "", oDlg,,, .T. )

		TSay():New( 020, 010, { || "Delimitador" }, oDlg,,,,,, .T.,,, 040, 010 )

		aDelimit := { ";", "|" }
		cDelimit := aDelimit[1]
		TComboBox():Create( oDlg, { |x| Iif( PCount() > 0, cDelimit := x, cDelimit ) }, 020, 055, aDelimit, 085, 010,,,,,, .T.,,,,,,,,, "cDelimit" )

		TButton():New( 045, 010, "Alias", oDlg, bAlias, 040, 010,,,, .T. )
		@045,055 MsGet cAlias Picture "@!" Size 085,010 When .F.  Of oDlg Pixel

		TButton():New( 070, 010, "Índice Chave", oDlg, bIndice, 040, 010,,,, .T.,,,, { || !Empty( cAlias ) } )
		@070,055 MsGet cIndice Picture "@!" Size 085,010 When .F. Of oDlg Pixel

		TButton():New( 095, 010, "Arquivo", oDlg, bArquivo, 040, 010,,,, .T. )
		@095,055 MsGet cArquivo Picture "@!" Size 085,010 When .F. Of oDlg Pixel

	TButton():New( 120, 050, "Processar", oDlg, bProcessar, 045, 015,,,, .T.,,,, { || !Empty( cDelimit ) .and. !Empty( cAlias ) .and. !Empty( cArquivo ) } )
	TButton():New( 120, 100, "Sair"     , oDlg, bSair     , 045, 015,,,, .T. )

Activate MsDialog oDlg Centered

Return()

//---------------------------------------------------------------------------
/*/{Protheus.doc} FGetAlias



@Author	Felipe de Carvalho Seolin
@Since		20/07/2015
@Version	1.0
/*/
//----------------------------------------------------------------------------
Static Function FGetAlias()

Local oDlg			:=	Nil
Local oListBox	:=	Nil
Local oOk			:=	LoadBitmap( GetResources(), "LBOK" )
Local oNo			:=	LoadBitmap( GetResources(), "LBNO" )
Local cPesq		:=	Space( 3 )
Local cRet			:=	""
Local nPos			:=	0
Local nI			:=	0
Local aSX2			:=	{}
Local bDblClick	:=	{ || DblClick( aSX2 := FDblClick( oListBox:nAt, aSX2 ), oListBox:Refresh() ) }

DBSelectArea( "SX2" )
SX2->( DBGoTop() )
While SX2->( !Eof() )
	If SX2->X2_MODULO == 84 .or. SX2->X2_MODULO = 09
		nPos ++
		aAdd( aSX2, { .F., SX2->X2_CHAVE, SX2->X2_NOME, nPos } )
	EndIf
	SX2->( DBSkip() )
EndDo

Define MsDialog oDlg From 000,000 to 300,595 Title "Tela de Seleção" Pixel

	TSay():New( 010, 180, { || "Pesquisar" }, oDlg,,,,,, .T.,,, 040, 010 )
	@010,215 MsGet cPesq Picture "@!" Size 075,010 Valid FChgList( oListBox, cPesq, 2, 3 ) Of oDlg Pixel

	TGroup():New( 025, 005, 125, 290, "", oDlg,,, .T. )

		@035,010 ListBox oListBox Fields Header "", "Alias", "Descrição" Size 273,090 On DblClick( aSX2 := FDblClick( oListBox:nAt, aSX2 ), oListBox:Refresh() ) NoScroll Of oDlg Pixel
			oListBox:SetArray( aSX2 )
			oListBox:bLine := { || { Iif( aSX2[oListBox:nAt,1], oOk, oNo ), aSX2[oListBox:nAt,2], aSX2[oListBox:nAt,3] } }

	TButton():New( 129, 245, "Ok", oDlg, { || oDlg:End() }, 045, 015,,,, .T. )

Activate MsDialog oDlg Centered

For nI := 1 to Len( aSX2 )
	If aSX2[nI,1]
		cRet := aSX2[nI,2]
	EndIf
Next nI

Return( cRet )

//---------------------------------------------------------------------------
/*/{Protheus.doc} FGetInd



@Author	Felipe de Carvalho Seolin
@Since		20/07/2015
@Version	1.0
/*/
//----------------------------------------------------------------------------
Static Function FGetInd( cAlias )

Local oDlg			:=	Nil
Local oListBox	:=	Nil
Local oOk			:=	LoadBitmap( GetResources(), "LBOK" )
Local oNo			:=	LoadBitmap( GetResources(), "LBNO" )
Local cPesq		:=	Space( 1 )
Local cRet			:=	""
Local nPos			:=	0
Local nI			:=	0
Local aSIX			:=	{}
Local bDblClick	:=	{ || DblClick( aSIX := FDblClick( oListBox:nAt, aSIX ), oListBox:Refresh() ) }

DBSelectArea( "SIX" )
If SIX->( MSSeek( cAlias ) )
	While SIX->( !Eof() ) .and. SIX->INDICE == cAlias
		nPos ++
		aAdd( aSIX, { .F., SIX->INDICE, SIX->ORDEM, SIX->CHAVE, nPos } )
		SIX->( DBSkip() )
	EndDo
EndIf

Define MsDialog oDlg From 000,000 to 300,595 Title "Tela de Seleção" Pixel

	TSay():New( 010, 180, { || "Pesquisar" }, oDlg,,,,,, .T.,,, 040, 010 )
	@010,215 MsGet cPesq Picture "9" Size 075,010 Valid FChgList( oListBox, cPesq, 3, 3 ) Of oDlg Pixel

	TGroup():New( 025, 005, 125, 290, "", oDlg,,, .T. )

		@035,010 ListBox oListBox Fields Header "", "Alias", "Índice", "Chave" Size 273,090 On DblClick( aSIX := FDblClick( oListBox:nAt, aSIX ), oListBox:Refresh() ) NoScroll Of oDlg Pixel
			oListBox:SetArray( aSIX )
			oListBox:bLine := { || { Iif( aSIX[oListBox:nAt,1], oOk, oNo ), aSIX[oListBox:nAt,2], aSIX[oListBox:nAt,3], aSIX[oListBox:nAt,4] } }

	TButton():New( 129, 245, "Ok", oDlg, { || oDlg:End() }, 045, 015,,,, .T. )

Activate MsDialog oDlg Centered

For nI := 1 to Len( aSIX )
	If aSIX[nI,1]
		cRet := aSIX[nI,3]
	EndIf
Next nI

Return( cRet )

//---------------------------------------------------------------------------
/*/{Protheus.doc} FDblClick



@Author	Felipe de Carvalho Seolin
@Since		20/07/2015
@Version	1.0
/*/
//----------------------------------------------------------------------------
Static Function FDblClick( nIt, aArray )

Local nI		:=	0
Local lValid	:=	.T.

For nI := 1 to Len( aArray )

	If nI <> nIt
		If aArray[nI,1]
			lValid := .F.
			Exit
		EndIf
	EndIf

Next nI

If lValid
	aArray[nIt,1] := !aArray[nIt,1]
Else
	MsgStop( "Já existe outro item selecionado", "Aviso" )
EndIf

Return( aArray )

//---------------------------------------------------------------------------
/*/{Protheus.doc} FChgList



@Author	Felipe de Carvalho Seolin
@Since		20/07/2015
@Version	1.0
/*/
//----------------------------------------------------------------------------
Static Function FChgList( oListBox, cPesq, nPesq, nTrim )

Local oHash	:=	AToHM( oListBox:aArray, nPesq, nTrim )
Local xVal		:=	Nil

If HMGet( oHash, cPesq, @xVal )
	oListBox:nAt := xVal[1,Len( xVal[1] )]
	oListBox:Refresh()
EndIf

Return()

//---------------------------------------------------------------------------
/*/{Protheus.doc} GeraBrowse



@Author	Felipe de Carvalho Seolin
@Since		20/07/2015
@Version	1.0
/*/
//----------------------------------------------------------------------------
Static Function GeraBrowse( aHeader, aBrowse, cDelimit, cArquivo )

Local cLinha		:=	""
Local cAux			:=	""
Local nTot			:=	0
Local nI			:=	0
Local nLinha		:=	0
Local nColuna		:=	0
Local lRet			:=	.T.

If FT_FUse( cArquivo ) == - 1

	MsgStop( "Erro de abertura : FError " + Str( FError(), 4 ) )

	lRet := .F.

Else

	nTot := FT_FLastRec()

	FT_FGoTop()

	While !FT_FEof()

		cLinha := FT_FReadLN()
		cAux := ""
		nLinha ++
		nColuna := 1

		For nI := 1 to Len( cLinha )
			If SubStr( cLinha, nI, 1 ) == cDelimit
				If nLinha == 1
					aAdd( aHeader, cAux )
					cAux := ""
				Else
					aBrowse[nLinha,nColuna] := cAux
					cAux := ""
					nColuna ++
				EndIf
			Else
				cAux := cAux + SubStr( cLinha, nI, 1 )
			EndIf
		Next nI

		If nLinha == 1
			aAdd( aHeader, cAux )
			aBrowse := Array( nTot, Len( aHeader ) )
		Else
			aBrowse[nLinha,nColuna] := cAux
		EndIf

		FT_FSkip()

	EndDo

	FT_FUse() //Fecha o arquivo

	aDel( aBrowse, 1 )
	aSize( aBrowse, nTot - 1 )

EndIf

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma   ³Tela      ºAutor  ³Evandro S. Oliveira º Data ³  24/06/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.      ³ Importa os Dados para o Objeto TWBROWSE                    º±±
±±º           ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParamentros³ aHeader:c - Titulo (Descricao) dos Campos                  º±±
±±º           ³ aTamcp:c  - Tamanho dos Campos                             º±±
±±º           ³ aBrowse:c - Itens do Arquivo						       	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno    ³ Nil                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºPalavras Chaves ³ Tela, Grid, Browse                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Tela( aHeader, aBrowse, cAlias, cIndice )

Local oDlg		:=	Nil
Local oBrowse	:=	Nil
Local cBloco	:=	""
Local cBLine	:=	""
Local cSep		:=	""
Local nI		:=	0
Local nSeq		:=	0

Define MsDialog oDlg From 000,000 to 520,600 Title "Importação Autocontida" Pixel

	oBrowse := TWBrowse():New( 030, 000, 300, 230,, aHeader,, oDlg,,,,,,,,,,,,,, .T.,,,, .T., .T. )
	oBrowse:SetArray( aBrowse )

	cBLine := "{ || { "
	For nI := 1 to Len( aHeader )
		cBLine += cSep + "aBrowse[oBrowse:nAt," + AllTrim( Str( nI ) ) + "]"
		cSep := ","
	Next nI
	cBLine += " } }"
	oBrowse:bLine := &( cBLine )

Activate MsDialog oDlg Centered On Init Enchoicebar( oDlg, { || Processa( { || FSalva( aBrowse, aHeader, cAlias, cIndice ) } ), oDlg:End() }, { || oDlg:End() } )

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma   ³FSalva    ºAutor  ³Evandro S. Oliveira º Data ³  28/06/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.      ³                                                            º±±
±±º           ³                                                            º±± 
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParamentros³ 										                   		  º±±
±±º           ³                        								         º±±
±±º           ³ 					 								      			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno    ³ Nil                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºPalavras Chaves ³ Barra, EnchoiceBar, Salva                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSalva( aBrowse, aHeader, cAlias, cIndice )

Local cChave		:=	""
Local cRecno		:=	""
Local cSintax		:=	""
Local cQuery		:=	GetNextAlias()
Local nI			:=	0
Local nJ			:=	0
Local nPos			:=	0
Local aSX3			:=	{}
Local aChave		:=	{}
Local aRecno		:=	{}
Local aAllRecno 	:=  {}
Local aRec 			:=  {}
Local lLock	    	:= .T.
Local xValor	    :=	Nil

Local nX3CAMPO	    :=	1
Local nX3TIPO		:=	2
Local nX3TAMANHO	:=	3
Local nX3POSHEAD	:=	4
Local nX3VALOR	    :=	5

If SX3->( MsSeek( cAlias ) )
	While SX3->( !Eof() ) .and. SX3->X3_ARQUIVO == cAlias
		If SX3->X3_CONTEXT <> "V"
			aAdd( aSX3, { SX3->X3_CAMPO, SX3->X3_TIPO, SX3->X3_TAMANHO, Nil, Nil } )
		EndIf
		SX3->( DBSkip() )
	EndDo
EndIf

If SIX->( MSSeek( cAlias + cIndice ) )
	cChave := SIX->CHAVE
	cChave := StrTran( cChave, "DTOS(", "" )
	cChave := StrTran( cChave, ")", "" )
	aChave := StrToKarr( cChave, "+" )   
EndIf

For nI := 1 to Len( aHeader )
	If ( nPos := aScan( aSX3, { |x| AllTrim( x[nX3CAMPO] ) == AllTrim( aHeader[nI] ) } ) ) > 0
		aSX3[nPos,nX3POSHEAD] := nI
	EndIf
Next nI

DBSelectArea( cAlias )
DBSetOrder( Val( cIndice ) )

For nI := 1 to Len( aBrowse )

	cChave := ""

	For nJ := 1 to Len( aSX3 )
		If AllTrim( SubStr( aSX3[nJ,nX3CAMPO], At( "_", aSX3[nJ,nX3CAMPO] ) ) ) == "_FILIAL"
			aSX3[nJ,nX3VALOR] := xFilial( cAlias )
		ElseIf AllTrim( SubStr( aSX3[nJ,nX3CAMPO], At( "_", aSX3[nJ,nX3CAMPO] ) ) ) == "_ID"
			aSX3[nJ,nX3VALOR] := TAFGeraID( "TAF" )
		ElseIf aSX3[nJ,nX3POSHEAD] <> Nil
			aSX3[nJ,nX3VALOR] := aBrowse[nI,aSX3[nJ,nX3POSHEAD]]
		EndIf
	Next nJ

	For nJ := 1 to Len( aChave )
		If ( nPos := aScan( aSX3, { |x| AllTrim( x[nX3CAMPO] ) == AllTrim( aChave[nJ] ) } ) ) > 0
			cChave += PadR( aSX3[nPos,nX3VALOR], aSX3[nPos,nX3TAMANHO] )
		Else
			cChave += Space( TamSX3( aChave[nJ] )[1] )
		EndIf
	Next nJ

	If ( cAlias )->( MsSeek( cChave ) )
		lLock := .F.
		ConOut( "Registro Alterado: " + cChave )
	Else
		lLock := .T.
		ConOut( "Registro Incluido: " + cChave )
	EndIf

	If RecLock( cAlias, lLock )
		
		For nJ := 1 to Len( aSX3 )

			If !( !lLock .and. AllTrim( SubStr( aSX3[nJ,nX3CAMPO], At( "_", aSX3[nJ,nX3CAMPO] ) ) ) == "_ID" )

				If aSX3[nJ,nX3VALOR] == Nil
					xValor := ""
				Else
					xValor := aSX3[nJ,nX3VALOR]
				EndIf

				If aSX3[nJ,nX3TIPO] == "C"
					xValor := xValor
				ElseIf aSX3[nJ,nX3TIPO] == "D"
					xValor := SToD( xValor )
				ElseIf aSX3[nJ,nX3TIPO] == "N"
					xValor := Val( xValor )
				ElseIf aSX3[nJ,nX3TIPO] == "M"
					xValor := xValor
				ElseIf aSX3[nJ,nX3TIPO] == "L"
					xValor := xValor
				EndIf
				
				/*----------------------------------------------------------
					Realiza a inclusão e alteração dos registros 
				----------------------------------------------------------*/
				( cAlias )->( FieldPut( FieldPos( aSX3[nJ,nX3CAMPO] ), xValor ) )

			EndIf

		Next nJ

		( cAlias )->( MsUnlock() )
		
		aAdd( aRec, AllTrim( Str( ( cAlias )->( Recno() ) ) ) )
		cRecno += AllTrim( Str( ( cAlias )->( Recno() ) ) ) + ","
		
		If Len( cRecno ) > 1000

			If SubStr( cRecno, Len( cRecno ), 1 ) == ","
				cRecno := SubStr( cRecno, 1, Len( cRecno ) - 1 )
			EndIf

			aAdd( aRecno, cRecno )
			cRecno := ""
			
		//Pega os ultimos registros que forem menor que 1000 caracters
		ElseIf	Len( cRecno ) < 1000 .AND. nI == Len( aBrowse )
				aAdd( aRecno, cRecno )
		EndIf

	EndIf

Next nI


/*----------------------------------------------------------
	Busca todos os RECNOS Cadastrados
----------------------------------------------------------*/
cSintax	:=	"SELECT R_E_C_N_O_ RECNO "
cSintax	+=	"FROM " + RetSqlName( cAlias ) + " "

DbUseArea( .T. , "TOPCONN" , TcGenQry( , , cSintax), cQuery,.T.,.T. )

cRecno := ""

While ( cQuery )->( !Eof() )
	aAdd(aAllRecno, AllTrim( Str( ( cQuery )->( RECNO ) ) ))
	(cQuery )->( DBSkip() )
EndDo

( cQuery )->( DBCloseArea() )

/*----------------------------------------------------------
	Realiza a exclusão dos registros 
----------------------------------------------------------*/
For nI := 1 to Len( aAllRecno )
	If AScan(aRec, aAllRecno[nI]) == 0
		TCSQLExec( "DELETE FROM " + RetSqlName( cAlias ) + " WHERE R_E_C_N_O_ = " + aAllRecno[nI])
		ConOut( "Registro Excluído: " + aAllRecno[nI] )
	EndIf
Next nI

/*-------------------------------------------------------------
  Altera todos os CHA_IDCTAS para o id de cada conta superior
-------------------------------------------------------------*/
If AllTrim( cAlias ) == "CHA"
	UPDCTASUP()
EndIf

Return()

//---------------------------------------------------------------------------
/*/{Protheus.doc} NoAcento

Normaliza String retirando acentuação

@Param		cString - String a ser normalizada

@Return	cString - String normalizada

@Author Evandro dos Santos Oliveira
@Since 24/03/2014
@Version 1.0
/*/
//----------------------------------------------------------------------------
Static Function NoAcento( cString )

Local cChar	:=	""
Local cVogal	:=	"aeiouAEIOU"
Local cAgudo	:=	"áéíóú"+"ÁÉÍÓÚ"
Local cCircu	:=	"âêîôû"+"ÂÊÎÔÛ"
Local cTrema	:=	"äëïöü"+"ÄËÏÖÜ"
Local cCrase	:=	"àèìòù"+"ÀÈÌÒÙ"
Local cTio		:=	"ãõÃÕ"
Local cCecid	:=	"çÇ"
Local cMaior	:=	"&lt;"
Local cMenor	:=	"&gt;"
Local cAspas	:=	'"'
Local nX		:=	0
Local nY		:=	0

For nX := 1 to Len( cString )

	cChar := SubStr( cString, nX, 1 )

	If cChar $ cAgudo + cCircu + cTrema + cCecid + cTio + cCrase + cAspas

		nY := At( cChar, cAgudo )
		If nY > 0
			cString := StrTran( cString, cChar, SubStr( cVogal, nY, 1 ) )
		EndIf

		nY := At( cChar, cCircu )
		If nY > 0
			cString := StrTran( cString, cChar, SubStr( cVogal, nY, 1 ) )
		EndIf

		nY := At( cChar, cTrema )
		If nY > 0
			cString := StrTran( cString, cChar, SubStr( cVogal, nY, 1 ) )
		EndIf

		nY := At( cChar, cCrase )
		If nY > 0
			cString := StrTran( cString, cChar, SubStr( cVogal, nY, 1 ) )
		EndIf

		nY := At( cChar, cTio )
		If nY > 0
			cString := StrTran( cString, cChar, SubStr( "aoAO", nY, 1 ) )
		EndIf

		nY := At( cChar, cCecid )
		If nY > 0
			cString := StrTran( cString, cChar, SubStr( "cC", nY, 1 ) )
		EndIf

		/*
		nY := At( cChar, cAspas )
		If nY > 0
			cString := StrTran( cString, cChar, "" )
		EndIf
		*/

	EndIf

Next nX

If cMaior $ cString
	cString := StrTran( cString, cMaior, "" )
EndIf

If cMenor $ cString
	cString := StrTran( cString, cMenor, "" )
EndIf

cString := StrTran( cString, CRLF, " " )

For nX := 1 to Len( cString )
	cChar := SubStr( cString, nX, 1 )
	If ( Asc( cChar ) < 32 .or. Asc( cChar ) > 123 ) .and. !cChar $ "|"
		cString := StrTran( cString, cChar, "." )
	EndIf
Next nX

Return( cString )

//---------------------------------------------------------------------------
/*/{Protheus.doc} UPDCTASUP

Gera o ID da Conta Superior

@Author	Felipe de Carvalho Seolin
@Since		24/03/2014
@Version	1.0
/*/
//----------------------------------------------------------------------------
Static Function UPDCTASUP()

Local cAliasQry	:=	GetNextAlias()
Local cSelect		:=	""
Local cFrom		:=	""
Local cWhere		:=	""
Local cCodCta		:=	""
Local nRecno		:=	0

RPCSetType( 3 )
RPCSetEnv( "T1", "D MG 01 " )

ConOut( "Início Processo" )

DBSelectArea( "CHA" )

cSelect := "R_E_C_N_O_ RECNO "
cFrom   := RetSqlName( "CHA" ) + " CHA "
cWhere  := "CHA.D_E_L_E_T_ = '' "

cSelect  := "%" + cSelect  + "%"
cFrom    := "%" + cFrom    + "%"
cWhere   := "%" + cWhere   + "%"

BeginSql Alias cAliasQry

	SELECT
		%Exp:cSelect%
	FROM
		%Exp:cFrom%
	WHERE
		%Exp:cWhere%

EndSql

CHA->( DBSetOrder( 2 ) )

While ( cAliasQry )->( !Eof() )

	nRecno := ( cAliasQry )->RECNO

	CHA->( DBGoTo( nRecno ) )

	If !Empty( CHA->CHA_IDCTAS )

		cCodCta := CHA->CHA_CODREG + CHA->CHA_CODIGO
		cCodCta := SubStr( cCodCta, 1, Len( AllTrim( cCodCta ) ) - 3 )

		CHA->( MsSeek( xFilial( "CHA" ) + cCodCta ) )
		cIdCtaSup := CHA->CHA_ID

		CHA->( DBGoTo( nRecno ) )

		If RecLock( "CHA", .F. )
			CHA->CHA_IDCTAS := cIdCtaSup
			CHA->( MsUnlock() )
		EndIf

	EndIf

	( cAliasQry )->( DBSkip() )
EndDo

( cAliasQry )->( DBCloseArea() )

ConOut( "Fim Processo" )

Return()

//---------------------------------------------------------------------------
/*/{Protheus.doc} CargaCont

Rotina de carga nos fontes cadastrais com o novo processo de autocontidas.

@Author	Felipe de Carvalho Seolin
@Since		24/11/2015
@Version	1.0
/*/
//----------------------------------------------------------------------------
Main Function CargaCont()

Local oDlg			:=	Nil
Local cEmp			:=	Space( 2 )
Local cFil			:=	Space( FWGetTamFilial )
Local lSetEnv		:= .F.
Local bProcessar	:=	{ || Processa( { || lSetEnv := RPCSetEnv( cEmp, cFil ) } ), Iif( lSetEnv, ( FAutParam(), oDlg:End() ), MsgStop( "Ambiente não disponível!" ) ) }
Local bSair		:=	{ || oDlg:End() }
Local bWhen		:=	{ || !Empty( cEmp ) .and. !Empty( cFil ) }

RPCSetType( 3 )

Define MsDialog oDlg From 000,000 to 175,300 Title "Carga Autocontida" Pixel

	TGroup():New( 010, 005, 065, 145, "", oDlg,,, .T. )

		TSay():New( 020, 010, { || "Empresa" }, oDlg,,,,,, .T.,,, 040, 010 )
		TSay():New( 045, 010, { || "Filial" } , oDlg,,,,,, .T.,,, 040, 010 )

		@020,055 MsGet cEmp Picture "@!" Size 085,010 Of oDlg Pixel
		@045,055 MsGet cFil Picture "@!" Size 085,010 Of oDlg Pixel

	TButton():New( 070, 050, "Processar", oDlg, bProcessar, 045, 015,,,, .T.,,,, bWhen )
	TButton():New( 070, 100, "Sair"     , oDlg, bSair     , 045, 015,,,, .T. )

Activate MsDialog oDlg Centered

RPCClearEnv()

Return()

//---------------------------------------------------------------------------
/*/{Protheus.doc} FAutParam

Seleção de parâmetros para carga em fontes de autocontidas.

@Author	Felipe de Carvalho Seolin
@Since		24/11/2015
@Version	1.0
/*/
//----------------------------------------------------------------------------
Static Function FAutParam()

Local oDlg			:=	Nil
Local cDir			:=	"C:\Users\felipe.seolin\Documents\TDS\Workspace\V12\TAF\"
Local cAlias		:=	""
Local aSX2			:=	{}
Local lSetProc	:=	.F.
Local lOk			:=	.F.
Local bAlias		:=	{ || lSetProc := FAutAlias( @aSX2 ), cAlias := Iif( lSetProc, "Tabelas selecionadas", "" ) }
Local bDir			:=	{ || cDir := cGetFile( "*.*|*.*",, 1,, .T., GETF_RETDIRECTORY + GETF_LOCALHARD ) }
Local bProcessar	:=	{ || lOk := FGerPrw( cDir, aSX2 ), oDlg:End() }
Local bSair		:=	{ || oDlg:End() }

Define MsDialog oDlg From 000,000 to 175,300 Title "Parâmetros" Pixel

	TGroup():New( 010, 005, 065, 145, "", oDlg,,, .T. )

		TButton():New( 020, 010, "Alias", oDlg, bAlias, 040, 010,,,, .T. )
		@020,055 MsGet cAlias Picture "@!" Size 085,010 When .F.  Of oDlg Pixel

		TButton():New( 045, 010, "Diretório", oDlg, bDir, 040, 010,,,, .T. )
		@045,055 MsGet cDir Picture "@!" Size 085,010 When .F. Of oDlg Pixel

	TButton():New( 070, 050, "Processar", oDlg, bProcessar, 045, 015,,,, .T.,,,, { || !Empty( cAlias ) .and. !Empty( cDir ) } )
	TButton():New( 070, 100, "Sair"     , oDlg, bSair     , 045, 015,,,, .T. )

Activate MsDialog oDlg Centered

If lOk
	FAviso( "Processo concluído!", "Sucesso!", "Carga finalizada com sucesso." )
Else
	FAviso( "Falha no processo!", "Atenção!", "Erro no processo de carga, verifique mais informações no console do server." )
EndIf

Return()

//---------------------------------------------------------------------------
/*/{Protheus.doc} FAutAlias

Interface de seleção de tabelas a serem carregadas.

@Param		aSX2	-	Array contendo autocontidas

@Return	lRet	-	Indica se houve seleção de opção

@Author	Felipe de Carvalho Seolin
@Since		24/11/2015
@Version	1.0
/*/
//----------------------------------------------------------------------------
Static Function FAutAlias( aSX2 )

Local oDlg			:=	Nil
Local oListBox	:=	Nil
Local oCheckBox	:=	Nil
Local oOk			:=	LoadBitmap( GetResources(), "LBOK" )
Local oNo			:=	LoadBitmap( GetResources(), "LBNO" )
Local cPesq		:=	Space( 3 )
Local nI			:=	0
Local aAutCon		:=	TAFRotinas( ,,, 4 )
Local lRet			:=	.F.

Local nJ			:=	0

For nI := 1 to Len( aAutCon )
	aAdd( aSX2, { .F., aAutCon[nI,3], aAutCon[nI,1], nI } )
Next nI

Define MsDialog oDlg From 000,000 to 300,595 Title "Tela de Seleção" Pixel

	TSay():New( 010, 180, { || "Pesquisar" }, oDlg,,,,,, .T.,,, 040, 010 )
	@010,215 MsGet cPesq Picture "@!" Size 075,010 Valid FAutChgLst( oListBox, cPesq, 2, 3 ) Of oDlg Pixel

	TGroup():New( 025, 005, 125, 290, "", oDlg,,, .T. )

		@030,010 CheckBox oCheckBox Prompt "Inverte Seleção" Size 50,10 Of oDlg Pixel On Click( aEval( aSX2, { |x| x[1] := Iif( x[1] == .T., .F., .T. ) } ), oListBox:Refresh( .F. ) )

		@045,010 ListBox oListBox Fields Header "", "Alias", "Fonte" Size 273,070 On DblClick( aSX2 := FAutDblClk( oListBox:nAt, aSX2 ), oListBox:Refresh() ) NoScroll Of oDlg Pixel
			oListBox:SetArray( aSX2 )
			oListBox:bLine := { || { Iif( aSX2[oListBox:nAt,1], oOk, oNo ), aSX2[oListBox:nAt,2], aSX2[oListBox:nAt,3] } }

	TButton():New( 129, 245, "Ok", oDlg, { || oDlg:End() }, 045, 015,,,, .T. )

Activate MsDialog oDlg Centered

For nI := 1 to Len( aSX2 )
	If aSX2[nI,1]
		lRet := .T.
		Exit
	EndIf
Next nI

Return( lRet )

//---------------------------------------------------------------------------
/*/{Protheus.doc} FAutDblClk

Inverte marcação do conteúdo desejado.

@Param		nIt		-	Item posicionado
			aArray	-	Array contendo informações

@Return	aArray	-	Array contendo informações que sofrerá a ação

@Author	Felipe de Carvalho Seolin
@Since		24/11/2015
@Version	1.0
/*/
//----------------------------------------------------------------------------
Static Function FAutDblClk( nIt, aArray )

aArray[nIt,1] := !aArray[nIt,1]

Return( aArray )

//---------------------------------------------------------------------------
/*/{Protheus.doc} FAutChgLst

Busca e posiciona em informação desejada.

@Param		oListBox	-	Objeto contendo informação a ser pesquisada
			cPesq		-	Conteúdo a ser pesquisado
			nPesq		-	Posição a ser comparada com a pesquisa
			nTrim		-	Tipo de tratamento do conteúdo de pesquisa

@Return	Nil

@Author	Felipe de Carvalho Seolin
@Since		24/11/2015
@Version	1.0
/*/
//----------------------------------------------------------------------------
Static Function FAutChgLst( oListBox, cPesq, nPesq, nTrim )

Local oHash		:=	Nil
Local cVersion	:=	SubStr( GetRpoRelease(), 1, 2 )
Local xVal			:=	Nil

If cVersion == "12"
	oHash := AToHM( oListBox:aArray, nPesq, nTrim )

	If HMGet( oHash, cPesq, @xVal )
		oListBox:nAt := xVal[1,Len( xVal[1] )]
		oListBox:Refresh()
	EndIf
Else
	If ( xVal := aScan( oListBox:aArray, { |x| AllTrim( x[nPesq] ) == AllTrim( cPesq ) } ) ) > 0
		oListBox:nAt := xVal
		oListBox:Refresh()
	EndIf
EndIf

Return()

//---------------------------------------------------------------------------
/*/{Protheus.doc} FAviso

Interface de exibição de conclusão do processamento.

@Param		cDialog	-	Texto a ser exibido na Dialog
			cGroup		-	Texto a ser exibido no Group
			cMensagem	-	Texto a ser exibido no Say

@Return	Nil

@Author	Felipe de Carvalho Seolin
@Since		24/11/2015
@Version	1.0
/*/
//----------------------------------------------------------------------------
Static Function FAviso( cDialog, cGroup, cMensagem )

Local oDlg			:=	Nil
Local bSair		:=	{ || oDlg:End() }

Define MsDialog oDlg From 000,000 to 175,300 Title cDialog Pixel

	TGroup():New( 010, 005, 065, 145, cGroup, oDlg,,, .T. )

		TSay():New( 020, 015, { || cMensagem }, oDlg,,,,,, .T.,,, 120, 035 )

	TButton():New( 070, 100, "Sair", oDlg, bSair, 045, 015,,,, .T. )

Activate MsDialog oDlg Centered

Return()

//---------------------------------------------------------------------------
/*/{Protheus.doc} FGerPrw

Rotina para adicionar nova funcionalidade de autocontidas nos fontes e
diretório selecionado.

@Param		cDir	-	Diretório onde se encontram os fontes
			aSX2	-	Array com as tabelas e fontes a serem manipulados

@Return	lRet	-	Indica status final do processamento

@Author	Felipe de Carvalho Seolin
@Since		24/11/2015
@Version	1.0
/*/
//----------------------------------------------------------------------------
Static Function FGerPrw( cDir, aSX2 )

Local cFile		:=	""
Local cAlias		:=	""
Local cLine		:=	""
Local cVersion	:=	""
Local cQuery		:=	""
Local cCampos		:=	""
Local cAliasQry	:=	""
Local nHandle		:=	0
Local nError		:=	0
Local nI			:=	0
Local nJ			:=	0
Local aStruct		:=	{}
Local lRet			:=	.T.

For nI := 1 to Len( aSX2 )

	If aSX2[nI,1]

		cFile := cDir + aSX2[nI,3] + ".PRW"

		nHandle := FOpen( cFile, FO_READWRITE )

		If nHandle > 0

			FSeek( nHandle, 0, FS_END )

			cAlias := aSX2[nI,2]

			If cAlias $ "C0B|C0C|C0D|C0E|C0F|C0G|C0H|C0I|C0J|C0K|C0L|C0M|C0N|C0O|C0S|C0U|C0V|C0X|C0Y|C0Z|C01|C1A|C1B|C1C|C1D|C1Q|C1S|C1T|C1U|C1V|C1W|C1X|C1Y|C02|C2M|C2Q|C2R|C03|C3D|C3E|C3P|C3S|C3T|C3U|C3V|C3X|C3Z|C04|C4D|C4K|C4Z|C05|C5D|C5P|C5V|C5X|C06|C6C|C6R|C6S|C6T|C6U|C08|C09|C10|C11|C12|C13|C14|C15|C16|C17|C18|C19|C41|C42|C52|C86|C89|CA0|CAH|CFL|CFM|CFU|CGN|CH0|CHY|CMM|CMY|CUA|CUB|CUC|CUE|CUF|CUM|CUN|CUQ|CUR|CUV|CUY|CUZ|CW4|CW5|CW9"
				cVersion := "1003"
			ElseIf cAlias $ "C1R"
				cVersion := "1004"
			ElseIf cAlias $ "C8D|C8S|C8T|C8U|CH6|CH8|CHI|CHW|CMH|CMI|CW6|CZS|CZT|CZU|CZV|T12|T13"
				cVersion := "1005"
			ElseIf cAlias $ "C0A"
				cVersion := "1005.01"
			ElseIf cAlias $ "C07"
				cVersion := "1005.02"
			ElseIf cAlias $ "C8A|C8C|C8E|C8F|C8G|C8H|C8I|C8J|C8K|C8L|C8M|C8N|C8O|C8P|C8Z|C87|C88|C94|C95|C96|C97|C98|CAX"
				cVersion := "1005.03"
			ElseIf cAlias $ "CHK"
				cVersion := "1005.04"
			ElseIf cAlias $ "CHA|CHJ|T26"
				cVersion := "1005.05"
			ElseIf cAlias $ "CAJ|CAK|CAL"
				cVersion := "1006"
			Else
				FAviso( "Falha no processo!", "Atenção!", "Alias não cadastrado: " + cAlias )
			EndIf

			cLine := Chr( 13 ) + Chr( 10 )
			cLine += Chr( 13 ) + Chr( 10 )
			cLine += "//-------------------------------------------------------------------" + Chr( 13 ) + Chr( 10 )
			cLine += "/*/{Protheus.doc} FAtuCont" + Chr( 13 ) + Chr( 10 ) + Chr( 13 ) + Chr( 10 )
			cLine += "Rotina para carga e atualização da tabela autocontida." + Chr( 13 ) + Chr( 10 ) + Chr( 13 ) + Chr( 10 )
			cLine += "@Param		nVerEmp	-	Versão corrente na empresa" + Chr( 13 ) + Chr( 10 )
			cLine += "			nVerAtu	-	Versão atual ( passado como referência )" + Chr( 13 ) + Chr( 10 ) + Chr( 13 ) + Chr( 10 )
			cLine += "@Return	aRet		-	Array com estrutura de campos e conteúdo da tabela" + Chr( 13 ) + Chr( 10 ) + Chr( 13 ) + Chr( 10 )
			cLine += "@Author	Felipe de Carvalho Seolin" + Chr( 13 ) + Chr( 10 )
			cLine += "@Since		24/11/2015" + Chr( 13 ) + Chr( 10 )
			cLine += "@Version	1.0" + Chr( 13 ) + Chr( 10 )
			cLine += "/*/" + Chr( 13 ) + Chr( 10 )
			cLine += "//-------------------------------------------------------------------" + Chr( 13 ) + Chr( 10 )
			cLine += "Static Function FAtuCont( nVerEmp, nVerAtu )"
			cLine += Chr( 13 ) + Chr( 10 )
			cLine += Chr( 13 ) + Chr( 10 )
			cLine += "Local aHeader	:=	{}" + Chr( 13 ) + Chr( 10 )
			cLine += "Local aBody	:=	{}" + Chr( 13 ) + Chr( 10 )
			cLine += "Local aRet		:=	{}" + Chr( 13 ) + Chr( 10 )
			cLine += Chr( 13 ) + Chr( 10 )
			cLine += "nVerAtu := " + cVersion + Chr( 13 ) + Chr( 10 )
			cLine += Chr( 13 ) + Chr( 10 )
			cLine += "If nVerEmp < nVerAtu" + Chr( 13 ) + Chr( 10 )

			nError := FWrite( nHandle, cLine )

			If nError < 0
				MsgStop( "Falha na gravação - " + cFile + Chr( 13 ) + Chr( 10 ) + "Código do Erro: " + AllTrim( Str( FError() ) ) )
				lRet := .F.
				Exit
			EndIf

			cLine := ""

			aStruct := ( cAlias )->( DBStruct() )

			cCampos := ""

			For nJ := 1 to Len( aStruct )
				cLine := '	aAdd( aHeader, "' + aStruct[nJ,1] + '" )' + Chr( 13 ) + Chr( 10 )

				nError := FWrite( nHandle, cLine )

				If nError < 0
					MsgStop( "Falha na gravação - " + cFile + Chr( 13 ) + Chr( 10 ) + "Código do Erro: " + AllTrim( Str( FError() ) ) )
					lRet := .F.
					Exit
				EndIf

				If aStruct[nJ,2] == "M"
					If At( "R_E_C_N_O_", cCampos ) <= 0
						cCampos += "R_E_C_N_O_, "
					EndIf
				Else
					cCampos += aStruct[nJ,1] + ", "
				EndIf

			Next nJ

			cLine := Chr( 13 ) + Chr( 10 )

			nError := FWrite( nHandle, cLine )

			If nError < 0
				MsgStop( "Falha na gravação - " + cFile + Chr( 13 ) + Chr( 10 ) + "Código do Erro: " + AllTrim( Str( FError() ) ) )
				lRet := .F.
				Exit
			EndIf

			cLine := ""

			cAliasQry := GetNextAlias()

			cQuery := "SELECT " + SubStr( cCampos, 1, Len( cCampos ) - 2 ) + " "
			cQuery += "FROM " + RetSqlName( cAlias ) + " "
			cQuery += "WHERE D_E_L_E_T_ = '' "
			cQuery += "ORDER BY R_E_C_N_O_ "

			TCQuery cQuery New Alias &cAliasQry

			( cAliasQry )->( DBGoTop() )

			While ( cAliasQry )->( !Eof() ) .and. lRet
				For nJ := 1 to Len( aStruct )
					If aStruct[nJ,2] == "M"
						DBSelectArea( cAlias )
						( cAlias )->( DBGoTo( ( cAliasQry )->R_E_C_N_O_ ) )
						cLine += '"' + AllTrim( ( cAlias )->&( aStruct[nJ,1] ) ) + '", '
						( cAlias )->( DBCloseArea() )
					ElseIf aStruct[nJ,2] == "N"
						cLine += '"' + AllTrim( Str( ( cAliasQry )->&( aStruct[nJ,1] ) ) ) + '", '
					Else
						cLine += '"' + AllTrim( ( cAliasQry )->&( aStruct[nJ,1] ) ) + '", '
					EndIf
				Next nJ

				If !Empty( cLine )
					cLine := SubStr( cLine, 1, Len( cLine ) - 2 )
					cLine := "	aAdd( aBody, { " + cLine + " } )" + Chr( 13 ) + Chr( 10 )

					nError := FWrite( nHandle, cLine )

					If nError < 0
						MsgStop( "Falha na gravação - " + cFile + Chr( 13 ) + Chr( 10 ) + "Código do Erro: " + AllTrim( Str( FError() ) ) )
						lRet := .F.
						Exit
					EndIf

					cLine := ""
				EndIf

				( cAliasQry )->( DBSkip() )
			EndDo

			( cAliasQry )->( DBCloseArea() )

			cLine := Chr( 13 ) + Chr( 10 )
			cLine += "	aAdd( aRet, { aHeader, aBody } )" + Chr( 13 ) + Chr( 10 )
			cLine += "EndIf" + Chr( 13 ) + Chr( 10 )
			cLine += Chr( 13 ) + Chr( 10 )
			cLine += "Return( aRet )"

			nError := FWrite( nHandle, cLine )

			If nError < 0
				MsgStop( "Falha na gravação - " + cFile + Chr( 13 ) + Chr( 10 ) + "Código do Erro: " + AllTrim( Str( FError() ) ) )
				lRet := .F.
				Exit
			EndIf

			cLine := ""

			FClose( nHandle )
		Else
			MsgStop( "Falha na abertura - " + cFile + Chr( 13 ) + Chr( 10 ) + "Código do Erro: " + AllTrim( Str( FError() ) ) )
			lRet := .F.
			Exit
		EndIf

	EndIf

Next nI

Return( lRet )