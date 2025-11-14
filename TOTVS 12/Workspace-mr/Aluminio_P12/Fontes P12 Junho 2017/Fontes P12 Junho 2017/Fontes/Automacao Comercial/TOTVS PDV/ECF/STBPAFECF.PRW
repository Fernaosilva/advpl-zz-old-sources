#INCLUDE "PROTHEUS.CH"  
#INCLUDE "AUTODEF.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "STBPAFECF.CH"

Static lPAFECF 	:= NIL
Static aVersaoPAF := {} 
Static cMD5		:= NIL
Static lHomolPAF  := NIL


//-------------------------------------------------------------------
// Funcao dumb
//-------------------------------------------------------------------
Function STBPAFECF(); Return


//-------------------------------------------------------------------
/*/{Protheus.doc} STBGetPath
Function Pega o Caminho do arquivo do PAFECF
@param   	cPath Caminho do arquivo do PAFECF
@author  Varejo
@version 	P11.8
@since   	13/06/2012
@return  	lRetValue - Caminho do arquivo
@obs     
@sample
/*/
//------------------------------------------------------------------- 
Function STBGerPath(cPath)

Local lRetValue 		:= .T.		// Retorna Valores
Local cSep 			:= Iif( GetRemoteType() <> REMOTE_LINUX, "\", "/" )	// Caminho p linux
Local cPathDefault 	:= Iif( GetRemoteType() <> REMOTE_LINUX, "C:\TOTVS PAF-ECF", "/totvs paf-ecf" ) // Caminho p linux

Default cPath 			:= ""        	// Define o Caminho onde serao gravados os arquivos do PAF-ECF

ParamType 0 Var 	cPath 	As Character	Default 	""

// Monta o path do arquivo de acordo com o SIGALOJA.INI
cPath := GetPvProfString("paf-ecf", "patharquivo", cPathDefault, GetClientDir() + "sigaloja.ini") 
cPath := AllTrim(cPath)  

If cPath == ""
	lRetValue := .F. 
Else
    If SubStr(cPath, Len(cPath), 1) <> cSep
    	cPath += cSep
    EndIf   

	 //Cria pasta para salvar arquivos Paf-Ecf.
    If !ExistDir(cPath)
    	lRetValue := (MakeDir(cPath) == 0)
    EndIf
    
EndIf

Return lRetValue         


//-------------------------------------------------------------------
/*/{Protheus.doc} STBIsPAF
Function  Verifica se e PAFECF
@param   	Nil
@author  Varejo
@version 	P11.8
@since   	13/06/2012
@return  	lPAFECF - eh Paf-ECF
@obs     
@sample
/*/
//------------------------------------------------------------------- 
Function STBIsPAF()

If lPAFECF == NIL
	//Realiza a validação pelo LOJANF
	If FindFunction("LjNfPafEcf")
		lPAFECF := LjNfPafEcf(SM0->M0_CGC) //LOJANF.PRW
	Else
		lPAFECF := SuperGetMV("MV_LJPAFEC", ,.F.) 
	EndIf
EndIf

Return lPAFECF     

//-------------------------------------------------------------------
/*/{Protheus.doc} STBHomolPaf
Function  Verifica se é homologação do PAF-ECF
@param   	Nil
@author  Varejo
@version 	P11.8
@since   	13/06/2012
@return  	lRet - eh Homologação
@obs     
@sample
/*/
//-------------------------------------------------------------------                                   
Function STBHomolPaf( )      

Local lRet := .F. //Retorno da funçao

//Nao executa quando Job
If !IsBlind()
	
	lRet := lRet .OR. IIf(File(GetClientDir()+"SIGALOJA.INI") .AND.; 
				 GetPvProfString( "HOMOLOGACAO","homolpaf","0",GetClientDir()+"SIGALOJA.INI") == "1",.T.,.F.)						
EndIf


Return lRet
  

//-------------------------------------------------------------------
/*/{Protheus.doc} STBModPaf
Function  Retorna a versão do Protheus
@param   	Nil
@author  Varejo
@version 	P11.8
@since   	13/06/2012
@return  	cString - Versão do Protheus
@obs     
@sample
/*/
//-------------------------------------------------------------------  
Function STBModPaf()
Return "Protheus "+ " " +  STBVerPAFECF("VERSAOAPLIC")


//-------------------------------------------------------------------
/*/{Protheus.doc} STBGrvMd5Ls
Function  Le o MD5 do arquivo PAFLista
@param   	Nil
@author  Varejo
@version 	P11.8
@since   	13/06/2012
@return  	Nil
@obs     
@sample
/*/
//-------------------------------------------------------------------    
Function STBGrvMd5Ls(lTotvsPdv)
Local nHandle 		:= 0 						// Handle para tratamento do arquivo criptografado a ser criado
Local cConteudo		:= 	""             		//Conteudo do arquivo
Local cPath			:= GetClientDir()
Local cArqLista		:= cPath + "paflista.txt" //Arquivo paflista
Local nSize			:= 0						//Tamanho
Local cBuffer		:= ""							//Buffer
Local nPos			:= 0   						//Posicao
Local lRet			:= .T.							//Retorno

Default lTotvsPdv	:= .F.

If !File(cPath+"SIGALOJA.VLD")
	lRet := .F.
	STFMessage("STBGRVMD5LS", "STOPPOPUP",STR0001 + cPath+"SIGALOJA.VLD")//"Não foi possível localizar o arquivo:"
	STFShowMessage("STBGRVMD5LS")
	
	LJGrvGT( "SIGALOJA.VLD" , lTotvsPdv )
	lRet := File(cPath + "SIGALOJA.VLD")
EndIf

//Atualiza MD5 do PAFlista
If lRet
	nHandle := fOpen(cPath+"SIGALOJA.VLD")
	
	If nHandle == -1
		lRet := .F.
		STFMessage("STBGRVMD5LS2", "STOPPOPUP",STR0002)//"Ocorreu um erro ao ler o arquivo criptografado."
		STFShowMessage("STBGRVMD5LS2") 
	EndIf
EndIf
                       
If lRet
	//Conteudo do arquivo
	nSize 	:= FSeek( nHandle, 0, 2 )
	FSeek( nHandle, 0 )
	cBuffer := Space( nSize )
	FRead( nHandle, @cBuffer, nSize )
	fClose(nHandle)
	
	//Pega conteudo da 1º linha: Numero de serie
	nPos		:= At(chr(10),cBuffer)                          
	cConteudo	:=  Substr(cBuffer,1,nPos)
	cBuffer	:= Substr(cBuffer,nPos+1,Len(cBuffer)-nPos)		
	
	//Pega Conteudo da 2º Linha
	nPos		:= At(chr(10),cBuffer)                          
	cConteudo	+= Substr(cBuffer,1,nPos)
	
	//Atualiza Arquivo
	fErase(cPath+"SIGALOJA.VLD")
	nHandle := fCreate(cPath+"SIGALOJA.VLD")
	
	cChaveMd5	:= STBMd5File( cArqLista )
	//MD5 PafLista.txt
	cConteudo   += Encript(AllTrim( cChaveMd5 ),0) + Chr(10)       
	
	fWrite(nHandle,cConteudo) // Criptografa			
	fClose(nHandle)
EndIf
	
Return Nil    

//-------------------------------------------------------------------
/*/{Protheus.doc} STBVerPAFECF
Function  Retorna informações da versão do PAF-ECF
@param   	cTipo - Tipo da Informação
@author  Varejo
@version 	P11.8
@since   	13/06/2012
@return  	cRet - Informação
@obs     
@sample
/*/
//------------------------------------------------------------------- 
Function STBVerPAFECF( cTipo )      

Local cRet	:= ""			//Retorna versao
Local cMD5	:= "" 			//MD5 do Executável
Local cPathSmart:= ""
Local lHomolPaf	:= .F.
 
//Carrega valores "default" evitando erro em modo Debug, so realiza esse trecho caso MsgRemoteLoja nao seja chamado na inicializacao
If Len(aVersaoPAF) == 0
	cPathSmart	:= GetClientDir()
	lHomolPaf	:= STBHomolPaf()
    cMD5 := IIf(lHomolPaf, Upper(STBMd5File(cPathSmart + 'SIGAPAF.EXE')),"0478C6F3F8B48837EC5631A95B78146E")
    
    aVersaoPAF	:= Array(4)
	aVersaoPAF[1] := "POL1892015" 		//Nr. do Laudo de Analise Funcional
	aVersaoPAF[2] := "02.03"  			//Versao da ER/Ato Coteep (Especificacao de Requisitos)
	aVersaoPAF[3] := cMD5   			//Codigo MD-5 do principal executavel(TOTVSPDV11.exe)	
	aVersaoPAF[4] := "POL1892015" 		//Versao Protheus da Homologacao
EndIf

If aVersaoPAF[1] == "POL3122013"
	aVersaoPAF[2] := "0201"  								//Versao da ER/Ato Coteep (Especificacao de Requisitos)
	aVersaoPAF[3] := "5EA2FAB8521FDB16EADD13EE59AAC501"   	//Codigo MD-5 do principal executavel(TOTVSPDV11.exe)	
	aVersaoPAF[4] := "11.8.1" 		//Versao Protheus da Homologacao

ElseIf aVersaoPAF[1] == "POL1722013" 
	aVersaoPAF[2] := "0113"  								//Versao da ER/Ato Coteep (Especificacao de Requisitos)	
	aVersaoPAF[3] := "CE9312EB7637F5D962720C1C96C52E49"   	//Codigo MD-5 do principal executavel(SIGAPAF11.EXE)	
	aVersaoPAF[4] := "R11.8" 		//Versao Protheus da Homologacao                

//Quando homologacao laudo POL2002011, realiza ajuste para Cupom Mania - RJ * Nao realiza essa verificacao na rotina MsgRemoteLoja devido a posicionamento da SM0
ElseIf aVersaoPAF[1] == "POL2002011" .AND. aVersaoPAF[2] <> "0109" .AND. LJAnalisaLeg(57)[1]
	aVersaoPAF[2] := "0109" 							//Versao da ER/Ato Coteep (Especificacao de Requisitos) especial Credenciada no RJ via Laudo POL2002011 para atender o decreto 43.437
	aVersaoPAF[3] := "EC28FFF525A8851AC2A3EAE572CCD26F"	//Codigo MD-5 do principal executavel(SIGAPAF11.EXE)
EndIf

//aVersaoPAF: [1]Nr. do Laudo de Analise Funcional, [2]Versao da ER/Ato Coteep (Especificacao de Requisitos), [3]Codigo MD-5 do principal executavel(SIGAPAF.EXE), [4]Versao Protheus da Homologacao
If Upper(cTipo) == "NUMLAUDO"
	cRet := aVersaoPAF[1]
ElseIf Upper(cTipo) == "ERPAFECF"
	cRet := aVersaoPAF[2]
ElseIf Upper(cTipo) == "MD5MASTER"
	cRet := aVersaoPAF[3]
ElseIf Upper(cTipo) == "VERSAOAPLIC"
	cRet := aVersaoPAF[4]
EndIf

Return cRet             


//-------------------------------------------------------------------
/*/{Protheus.doc} STBSetPAF
Function  Configura informações da versão do PAF-ECF
@author  Varejo
@version 	P11.8
@since   	13/06/2012
@return  	.t.
@obs     
@sample
/*/
//------------------------------------------------------------------- 
Function STBSetPAF(cLaudo)  

//Salva versao da Homologacao do PAF-ECF
If Empty(cLaudo)
	Aadd( aVersaoPAF, "POL1892015" ) 									//Nr. do Laudo de Analise Funcional
	Aadd( aVersaoPAF, "02.03" ) 										//Versao da ER/Ato Coteep (Especificacao de Requisitos)
	Aadd( aVersaoPAF , "0478C6F3F8B48837EC5631A95B78146E")	//Codigo MD-5 do principal executavel(SIGAPAF.EXE)
	Aadd( aVersaoPAF, "POL1892015" ) 									//Versao Protheus da Homologacao
Else
	If cLaudo == "POL3122013"
		Aadd( aVersaoPAF, cLaudo )			 						//Nr. do Laudo de Analise Funcional
		Aadd( aVersaoPAF, "02.01" ) 								//Versao da ER/Ato Coteep (Especificacao de Requisitos)
		Aadd( aVersaoPAF , "5ea2fab8521fdb16eadd13ee59aac501")	//Codigo MD-5 do principal executavel(TOTVSPDV11.EXE)
		Aadd( aVersaoPAF, "11.8.1" ) 								//Versao Protheus da Homologacao
			
	ElseIf cLaudo == "POL1722013" 
		Aadd( aVersaoPAF,  cLaudo)
		Aadd( aVersaoPAF,  "0113")  								//Versao da ER/Ato Coteep (Especificacao de Requisitos)	
		Aadd( aVersaoPAF,  "CE9312EB7637F5D962720C1C96C52E49")   	//Codigo MD-5 do principal executavel(SIGAPAF11.EXE)	
		Aadd( aVersaoPAF, "R11.8" )		//Versao Protheus da Homologacao                
	//Quando homologacao laudo POL2002011, realiza ajuste para Cupom Mania - RJ * Nao realiza essa verificacao na rotina MsgRemoteLoja devido a posicionamento da SM0
	ElseIf cLaudo == "POL2002011" 
		Aadd( aVersaoPAF, cLaudo)
		Aadd( aVersaoPAF,  "EC28FFF525A8851AC2A3EAE572CCD26F")	//Codigo MD-5 do principal executavel(SIGAPAF11.EXE)
		Aadd( aVersaoPAF,  "0109" )							//Versao da ER/Ato Coteep (Especificacao de Requisitos) especial Credenciada no RJ via Laudo POL2002011 para atender o decreto 43.437
		Aadd( aVersaoPAF, "R11.8" )		//Versao Protheus da Homologacao                
	EndIf
EndIf

Return .T.  


//-------------------------------------------------------------------
/*/{Protheus.doc} STBPerfPAF
Function  Configura informações da versão do PAF-ECF
@param   	cEstado - Estado
@author  Varejo
@version 	P11.8
@since   	13/06/2012
@return  	cRet - Perfil
@obs     
@sample
/*/
//------------------------------------------------------------------- 
Function STBPerfPAF(cEstado)  
Local cRet		:= "" //Retorno da função
Local nPosPER	:= 0   //Posicao do Período
Local aPrfReqPAF := { {"AC", "ND"},; //Perfil de Requisitos
					  {"AL", "ND"},;
					  {"AP", "ND"},;
					  {"AM", "W"},;
					  {"BA", "Z"},;
					  {"CE", "ND"},;
					  {"DF", "U"},;
					  {"ES", "Y"},;
					  {"GO", "W"},;
					  {"MA", "W"},;
					  {"MS", "V"},;
					  {"MG", "ND"},;
					  {"PA", "ND"},;
					  {"PB", "Y"},;
					  {"PR", "ND"},;
					  {"PE", "W"},;
					  {"PI", "ND"},;
					  {"RJ", "R"},;
					  {"RN", "S"},;
					  {"RS", "ND"},;
					  {"RO", "ND"},;
					  {"RR", "W"},;
					  {"SC", "V"},;
					  {"SP", "ND"},;
					  {"TO", "T"};
					  }	   
					    
Default cEstado 	:= SM0->M0_ESTCOB				// Estado de cobranca do SIGAMAT.EMP porque e o estado onde o cliente Microsiga sera tributado.
					  
If ( nPosPer := aScan(aPrfReqPAF, { |p| p[1] == cEstado} ) ) > 0
	cRet := aPrfReqPAF[nPosPer, 2] 
EndIf

Return cRet         


//--------------------------------------------------------
/*/{Protheus.doc}STBRETMD5
STBRETMD5 - Retorna o MD5 do Executável
@author  	Varejo
@version 	P11.8
@since   	03/05/2012
@return  	Nil
@obs     
@sample
/*/
//--------------------------------------------------------
Function STBRETMD5() 

If lHomolPAF == NIL
	lHomolPAF := STBHomolPaf()
EndIf

//PAF-ECF: MD-5 do Cupom Fiscal deve ser capturado do arquivo Criptografado, em producao armazena MD-5 em Static para otimizar processo de Emissao do Cupom Fiscal
If cMD5 == Nil .OR. lHomolPaf
	cMD5 := STBMd5CF() 	
EndIf

Return cMD5


//-------------------------------------------------------------------
/*/{Protheus.doc} STBPafNfce
Verifica se usa Paf com Nfce
@param   	Nil
@author  Varejo
@version 	P11.8
@since   	19/06/2015
@return  	lRet - Utiliza (S) ou (N)
@obs     
@sample
/*/
//-------------------------------------------------------------------                                   
Function STBPafNfce()
Local lRet		:= .F. 		//Retorno da funçao
Local cPath	:= ""
Local cEstacao:= ""
Local cCodiLG	:= ""
	
//Nao executa quando Job
If !IsBlind() .And. ( !oApp:lMDI .Or. Select("SLG") > 0 )
	cPath :=	GetClientDir()
	cCodiLG := LJGetStation("LG_CODIGO")
	
	If STBHomolPaf() .And. File(cPath+"SIGALOJA.INI")
		
		cEstacao := GetPvProfString("HOMOLOGACAO","estnfce","001",cPath+"SIGALOJA.INI")
		
		If cEstacao == cCodiLG
			lRet	:=	Iif(GetPvProfString("HOMOLOGACAO","pafnfce","0",cPath+"SIGALOJA.INI") == "1",.T.,.F.)
		EndIf
	EndIf
EndIf

Return lRet

