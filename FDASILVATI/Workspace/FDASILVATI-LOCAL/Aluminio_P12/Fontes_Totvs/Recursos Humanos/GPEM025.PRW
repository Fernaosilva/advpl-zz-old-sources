#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "GPEM025.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "SCOPECNT.CH"

#DEFINE TAMIMP 120


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    	³ GPEM025    ³ Autor ³ Claudinei Soares         	  ³ Data ³06/03/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao 	³ CNIS                           										³±±
±±³             ³ Rotina utilizada para importar o arquivo de retorno do CNIS.      	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   	³ GPEM025()                                                    			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      	³ Generico (DOS e Windows)                                   			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.               			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador  ³ Data     ³ FNC			³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Claudinei S. ³06/03/2015³ TRFQL1         ³ Criacao do novo fonte.                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GPEM025()

Local cArquivo
Local nOpca := 0

Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia

Local aRegs	   		:= {}
Local aHelpPor		:= {}

Private cPerg		:= "GPEM025"
Private lAbortPrint := .F.
Private cArqDados 	:= ""
cCadastro := OemToAnsi(STR0001) //"Leitura do Arquivo de Retorno do CNIS"

fGp25Sx1(cPerg)

Pergunte(cPerg,.F.)

AADD(aSays,OemToAnsi(STR0002) )	//Esta rotina faz a leitura do arquivo de retorno do CNIS, e a gravacao do PIS no cadastro do  
AADD(aSays,OemToAnsi(STR0021) )	//funcionario.

AADD(aButtons, { 5,.T.,{|| Pergunte("GPEM025",.T. ) } } )
aAdd(aButtons, { 1,.T.,{|o| nOpcA := 1,IF(gpconfOK(),FechaBatch(),nOpcA:=0) }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

IF nOpcA == 1
	Processa({|lEnd| GPM25Proce(),STR0001})  //"Leitura do Arquivo de Retorno do CNIS"
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GPM25Proce³ Autor ³ Claudinei Soares    ³ Data ³ 06/03/2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Leitura Arquivo de Retorno do CNIS.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function GPM25Proce()

// ----- Variaveis que receberao os campos do arquivo de retorno -----
Local cLinha	:= ""		//Linha que o registro esta localizado no arquivo.
Local cTipoReg	:= ""		//Tipo de Registro(00-Header Geral, 01-Header Parcial, 02-Registro Detalhe, 98-Trailer Parcial, 99-Trailer Geral).
Local cCodCampo	:= ""		//Codigo do campo (Identificara de que informacao se trata a linha).
Local cSeqCampo	:= ""		//Sequencial do campo.
Local cVlCampo	:= ""		//Conteudo do campo.
Local cPIS		:= ""		//Conteudo do campo que podera ter o PIS em caso de retorno positivo.
Local cMsgRet	:= ""		//Codigo do erro/mensagem de retorno.
Local lQualific	:= .F.		//Identifica se o Tipo do carga foi qualificacao.
Local cPISOK	:= ""		//Numero do PIS gerado em caso de retorno positivo.  

Local lGravaPIS := .F.
Local lCPF 		:= .F.
Local cNome 	:= ""

// ----------------------------------------------

Local cNomEmpFil	:= ""
Local nTregs		:= 0
Local nM_Mult		:= 0
Local nHandle		:= 0
Local nBytes		:= 0
Local nSize			:= 0
Local nCount		:= 0
Local aInfoFile		:= {}

Private aTitle		:= {}
Private aLog		:= {}
Private cArq1		:= ""
Private cCond		:= "" 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carregando variaveis mv_par?? para Variaveis do Sistema.     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArquivo	:=	AllTrim(mv_par01)		//-- Nome do Aquivo Texto 

If !File(cArquivo)
	Help(" ",1,"A210NOPEN")
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo Temporario      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Cria_TMPC()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre arquivo texto informado ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nHandle := fOpen( cArquivo, 64)
If Ferror() # 0 .or. nHandle < 0
    Help(" ",1,"A210NOPEN")
    Return( Nil )
Endif

aInfoFile	:= Directory( cArquivo )
nSize		:= aInfoFile[1,2]

TXT		:= fReadStr( nHandle, nSize )	//?-256
nBytes	:= (At( CHR(13)+CHR(10),TXT )) + 1
nLinhas	:= Int(nSize/nBytes)

fSeek( nHandle,0,0 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria a Regua de processamento de registros              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTregs = nLinhas-1
nM_Mult=1
If nTregs>0
    nM_Mult=70/nTregs
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona SRA na Ordem 1                                     |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SRA->(dbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega Regua Processamento	                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua(nLinhas)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia a leitura das linhas do arquivo de retorno            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nCount := 1 To nLinhas

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Move Regua Processamento	                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProc(STR0001) //"Importacao de Valores Variaveis" 

    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Lˆ cada linha do arquivo texto ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    TXT := fReadStr( nHandle,nBytes )

    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Faz a leitura dos campos no arquivo e a ³
    //³ atribuicao nas variaveis para gravacao. ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	cLinha		:= Alltrim(SubStr( TXT,1,11))  	//Linha que o registro esta localizado no arquivo
	cTipoReg	:= SubStr( TXT,41,2)				//Tipo de Registro(00-Header Geral, 01-Header Parcial, 02-Registro Detalhe, 98-Trailer Parcial, 99-Trailer Geral)
	cCodCampo	:= SubStr( TXT,46,4)				//Codigo do campo (Identifica de que informacao se trata a linha)
	cSeqCampo	:= SubStr( TXT,50,2)				//Sequencial do campo
	cVlCampo	:= Alltrim(SubStr( TXT,54,115))	//Conteudo do campo
	cPIS		:= SubStr( TXT,266,11)				//Numero do PIS em caso de retorno positivo
	cMsgRet		:= SubStr( TXT,277,4)				//Codigo do erro/mensagem de retorno.

	Do Case
		Case cCodCampo == "0313"
			cNomEmpFil := cVlCampo //Codigo que identifica o nome da Empesa/Filial
		Case cCodCampo == "0104"
			//Se existir o campo 0104 (Nome da empresa do header parcial) o tipo da estrutura sera Completa
			//Portanto o nome real da empresa nao estara no campo 0313 e sim no 0104.
			cNomEmpFil := cVlCampo		
		Case cCodCampo == "0902" 
			If SubStr( TXT,30,11) != "00000000000" //NIS para qualificacao
				lQualific := .T.
			Elseif cPIS != "00000000000"
				cPISOK := cPIS
				lGravaPIS := .T.
			Endif			
		Case cCodCampo == "0195"
		    cNome := cVlCampo
		Case cCodCampo == "0370"
			cCPF := cVlCampo
			lCPF := .T.
	EndCase
	
	If cPIS == "00000000000" .And. cMsgRet != "0000"
			//inclui log de erros encontrados
			aAdd( aLog , {  "1ERRO"			, ;
				    		cLinha	    	, ;
							cCodCampo		, ;
				    		cSeqCampo		, ;
				    		cMsgRet			} )
	Endif

	If lGravaPIS .and. lCPF
		//Grava o PIS gerado na SRA
	 	fTRPPIS( cCPF, cPISOK, cNome )
		lGravaPIS := .F.
		lCPF := .F.
		cNome := ""
	Endif
	
	If cCodCampo == "0292" 
		lGravaPIS := .F.
		lCPF := .F.
		cNome := ""
	Endif

Next nCount

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetua Gravacao dos dados           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
fGravaSRA() 


fClose(nHandle)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama rotina de Log de Ocorrencias. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
fLogCNIS(aLog)

dbSelectArea("TRP")
dbCloseArea()
FErase(cArq1+GetDBExtension())
FErase(cArq1+OrdBagExt())
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³Cria_TMPC ³ Autor ³ Claudinei Soares      ³ Data ³06/03/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria Arquivo Temporario                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Gpem025  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function Cria_TMPC()

Local aStru[03]    

cCond := "NUM_CPF+NUM_PIS"
aStru[01] := {"NUM_CPF","C"		,11		,0}
aStru[02] := {"NUM_PIS"	,"C"	,11		,0}
aStru[03] := {"NOMEFUN","C"		,70		,0}

cArq1 	:= CriaTrab(aStru, .T. )
dbUseArea(.T.,,cArq1,"TRP",.F.,.F.)

IndRegua("TRP",cArq1,cCond)						//--"Selecionando Registros ..."

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³fTRPPIS	³ Autor ³ Claudinei Soares      ³ Data ³06/03/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua Gravacao dos dados                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ GPEM025  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function fTRPPIS( cCPF, cPISOK, cNome )
dbSelectArea("TRP") 

RecLock("TRP",.T. )

TRP->NUM_CPF	:= cCPF
TRP->NUM_PIS	:= cPISOK
TRP->NOMEFUN	:= cNome

MsUnlock()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³fGravaSRA	³ Autor ³ Claudinei Soares      ³ Data ³06/03/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua Gravacao dos dados                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Gpea210  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function  fGravaSRA() 

Local cChave		:= "" 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta o registro                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SRA") 
DbSelectArea("TRP")
TRP->(DbGoTop()) 
Begin Transaction 
	While !TRP->( EOF() ) 
		("SRA")->( DbSetOrder( RetOrder( "SRA", "RA_CIC+RA_FILIAL+RA_MAT" )))
		cChave := TRP->(NUM_CPF)
		IF ("SRA")->(dbSeek(cChave)) 
			While cChave == SRA->RA_CIC
				If Empty(SRA->RA_PIS)
					RecLock( "SRA",.F. )
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				    //³ Efetua Gravacao                                   ³
				    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				  	&( "SRA->RA_PIS" ) := TRP->NUM_PIS 
					MsUnlock()
					//inclui log de funcionarios gravados
					aAdd( aLog , {  "4FUNGRAV"		, ;
						    		SRA->RA_FILIAL 	, ;
									SRA->RA_MAT		, ;
						    		TRP->NOMEFUN	, ;
						    		TRP->NUM_CPF	, ;
			                		TRP->NUM_PIS 	} )   
			   	Else   
					//inclui log de funcionarios nao gravados por ja estarem com pis preenchido
					aAdd( aLog , {  "2FUNCOMPIS"	, ;
						    		SRA->RA_FILIAL 	, ;
									SRA->RA_MAT		, ;
						    		TRP->NOMEFUN	, ;
						    		TRP->NUM_CPF	, ;
		        	        		TRP->NUM_PIS 	} )			
				Endif
		    	SRA->( dbSkip() )    
		    Enddo
		Else
			//inclui no log de funcionario nao gravados por CPF nao ter sido encontrado
			aAdd( aLog , {  "3FUNNAOCPF"	, ;
				    		TRP->NOMEFUN	, ;
				    		TRP->NUM_CPF	, ;
			           		TRP->NUM_PIS 	} )	
		Endif
		TRP->( dbSkip() )      
	Enddo 
End Transaction  	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GetDireLerºAutor  ³ Claudinei Soares   º Data ³ 06/03/2015  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Usado no Pergunte para indicar o diretorio a ser gerado o  º±±
±±º          ³ arquivo texto.                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEM024                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GetDireLer()

Local mvRet:=Alltrim(ReadVar())
Local cFile                                                    

oWnd   := GetWndDefault()
cFile 		:= cGetFile(OemToAnsi(STR0022),OemToAnsi(STR0023), ,,.T.,GETF_LOCALHARD + GETF_LOCALFLOPPY)  // "Arquivo Texto" "Selecione o arquivo "

If Empty(cFile)
	Return(.F.)
Endif

cDrive := Alltrim(Upper(cFile))

&mvRet := cFile

If oWnd != Nil
	GetdRefresh()
EndIf

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fLogCNIS  ºAutor  ³ Claudinei Soares   º Data ³ 06/03/2015  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Emissao do Log de Ocorrencias                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ aLog -> Log com as Ocorrencias Encontradas       		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEM025                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fLogCNIS( aLog )
Local aNewLog	:= {}
Local nLenLog	:= Len(aLog)
Local nLoop		:= 1
Local nPosGrav	:= 0
Local cGrupo	:= ""

//-- Ordena por Ocorrencias
aSort( @aLog , NIL , NIL , { |x,y| ( x[1]+x[2]+x[3] < y[1]+y[2]+y[3] ) } )                      

//-- Corre todas as Ocorrencias e as trata conforme os tipos identificados
For nLoop:= 1 to nLenLog     
	If aLog[nLoop,1] == "1ERRO" //Registros com mensagens
			If cGrupo <> "1ERRO" 
	    		cGrupo	:= "1ERRO" 
			    AADD(aNewLog, "")
			    AADD(aNewLog, "")
			    AADD(aNewLog, Space(2) + STR0007) // "Registros retornados com avisos, favor verificar o Anexo IV do leiaute do CNIS"
			    AADD(aNewLog, "") 
			    AADD(aNewLog, Space(2) + STR0012 + Space(12) + STR0013 + Space(5) + STR0014 + Space(4) + STR0015 +Space(1) ) // "Linha + Campo + Sequencia + Num. Mensagem"
			Endif	
	    AADD(aNewLog, Space(2) + aLog[nLoop, 2] + Space(7) + aLog[nLoop, 3]+ Space(6) + aLog[nLoop, 4]+ Space(10) + aLog[nLoop, 5] )
	ElseIf aLog[nLoop,1] == "2FUNCOMPIS" //Funcionarios que ja possuiam PIS cadastrados na SRA   
			If cGrupo <> "2FUNCOMPIS" 
	    		cGrupo	:= "2FUNCOMPIS" 
			    AADD(aNewLog, "")
			    AADD(aNewLog, "")
			    AADD(aNewLog, Space(2) + STR0008 ) // "Funcionarios com PIS retornado no arquivo, mas que não foram importados por já possuirem número de PIS cadastrado"
			    AADD(aNewLog, "") 
			    AADD(aNewLog, Space(2) + STR0016 + Space(8) + STR0017 + Space(3) + STR0018 + Space(71) + STR0019 + Space(13) + STR0020  ) //Filial + Matricula + Nome + CPF + PIS
		    Endif	
		    AADD(aNewLog, Space(2) + aLog[nLoop, 2] + Space(6) + aLog[nLoop, 3]+ Space(6) +aLog[nLoop, 4]+ Space(5) +aLog[nLoop, 5]+ Space(5)+aLog[nLoop, 6] )
	ElseIf aLog[nLoop,1] == "3FUNNAOCPF" //Numero de CPF nao encontrado na tabela SRA   
			If cGrupo <> "3FUNNAOCPF" 
	    		cGrupo	:= "3FUNNAOCPF" 
			    AADD(aNewLog, "")
			    AADD(aNewLog, "") 
			    AADD(aNewLog, Space(2) + STR0009) // "Funcionários com PIS retornado no arquivo, mas que não foram importados, CPF informado no arquivo não encontrado na tabela SRA"
			    AADD(aNewLog, "") 
			    AADD(aNewLog, Space(2) + STR0018 + Space(72) + STR0019 + Space(13) + STR0020  ) // "Nome + CPF + PIS
			Endif	
	    AADD(aNewLog, Space(2) + aLog[nLoop, 2] + Space(6) + aLog[nLoop, 3]+ Space(6) +aLog[nLoop, 4] )
 	ElseIf aLog[nLoop,1] == "4FUNGRAV"  // Funcionarios com PIS gravados com sucesso   
	    If cGrupo <> "4FUNGRAV" 
	    	cGrupo	:= "4FUNGRAV" 
		    AADD(aNewLog, "")
		    AADD(aNewLog, "")
		    AADD(aNewLog, Space(2) + STR0010 ) // Funcionarios com PIS retornado no arquivo e gravados com sucesso
		    AADD(aNewLog, "") 
		    AADD(aNewLog, Space(2) + STR0016 + Space(8) + STR0017 + Space(3) + STR0018 + Space(71) + STR0019 + Space(13) + STR0020  ) // "Filial + Matrícula + Nome + CPF + PIS"
	    Endif	
		    AADD(aNewLog, Space(2) + aLog[nLoop, 2] + Space(6) + aLog[nLoop, 3]+ Space(6) +aLog[nLoop, 4]+ Space(5) +aLog[nLoop, 5]+ Space(5)+aLog[nLoop, 6] )
 	Endif      
Next nLoop

nPosGrav := aScan(aLog, { |x| x[1] $ "4FUNGRAV"})
If nPosGrav == 0
	AADD(aNewLog, "")
    AADD(aNewLog, "")
    AADD(aNewLog, Space(2) + STR0011 ) // "Nenhum PIS foi importado para a tabela SRA"	
Endif

aLog:= {}

If !Empty(aNewLog)
	AAdd(aLog, aClone(aNewLog) )
    fMakeLog( aLog , aTitle  ,       ,     ,"GPEM025"   ,OemToAnsi(STR0003), "M", "P",, .F.)   //"Log de Ocorrencias - CNIS"
EndIf

Return( NIL )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³fGP25Sx1  ³ Autor ³ Claudinei Soares      | Data ³06/03/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Ajuste de Pergunte.   				            		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ < Vide Parametros Formais >							 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nao aplica.                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ GPEM024									                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function fGp25Sx1()

Local aSaveArea := GetArea(cPerg)
Local aHelpEng 	:= {}
Local aHelpPor 	:= {}
Local aHelpSpa 	:= {}

SX1->(dbSetOrder(1))

	//     cGrupo cOrdem  cPergunt		cPerSpa         cPerEng     cVar     	cTipo nTamanho	nDecimal	nPresel	cGSC	cValid								cF3,	cGrpSx	cPyme	cVar01		cDef01	cDefSpa1	cDefEng1 	cCnt01	cDef02 	cDefSpa2	cDefEng2	cDef03	cDefSpa3	cDefEng3	cDef04	cDefSpa4	cDefEng4 	cDef05 	cDefSpa5	cDefEng5	aHelpPor	aHelpEng	aHelpSpa	cHelp
	PutSx1(cPerg, "01",	  "Arquivo?", 	"¨Archivo?", 	"File?",	"MV_CH0", 	"C",  99, 		00,			00,		"G",	"GetDireLer() .and. NaoVazio()",	" ", 	" ",	"S", 	"MV_PAR01",	"", 	"", 		"",			"",		"",		"", 		"", 		"",		"",		 	"",	  		"",	 	"",			"",			"",		"",			"",			{},			{},			{},			".RHARQUIV.")
	//Adiciona helps das perguntas

	aHelpPor := {}
	aHelpSpa := {}
	aHelpEng := {}

	//Portugues
	aAdd(aHelpPor,"Selecione o arquivo de retorno do CNIS  ")
	aAdd(aHelpPor,"para realizar a leitura.       			")

	PutSX1Help("P"+".RHARQUIV.", aHelpPor, aHelpEng, aHelpSpa,.T.) 

RestArea(aSaveArea)

Return Nil