#INCLUDE "APWEBSRV.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "WSLOJ700.CH"


//-------------------------------------------------------------------
/*/{Protheus.doc} Struct
Estrutura para dados referentes a Transaçoes

@author  Varejo
@since   24/06/2014
@version 1.0
/*/
//-------------------------------------------------------------------
WSSTRUCT Struct

	WSDATA paste As String
	
	WSDATA error As String

ENDWSSTRUCT

//-------------------------------------------------------------------
/*/{Protheus.doc} ListArchive
Estrutura para listar os arquivos

@author  Varejo
@since   24/06/2014
@version 1.0
/*/
//-------------------------------------------------------------------
WSSTRUCT ListArchive

	WSDATA name As String
	WSDATA size As String
	WSDATA lastDate As Date
	WSDATA lastTime As String
	WSDATA error  As String

ENDWSSTRUCT

//-------------------------------------------------------------------
/*/{Protheus.doc} ClearPaste
Estrutura para limpar os registros da pasta

@author  Varejo
@since   24/06/2014
@version 1.0
/*/
//-------------------------------------------------------------------
WSSTRUCT ClearPaste

	WSDATA name As String
	WSDATA size As String
	WSDATA lastDate As Date OPTIONAL
	WSDATA success As String OPTIONAL
	WSDATA lastTime As String 
	WSDATA error  As String 
	
ENDWSSTRUCT

//-------------------------------------------------------------------
/*/{Protheus.doc} getArchive
Estrutura para retornar o arquivo

@author  Varejo
@since   24/06/2014
@version 1.0
/*/
//-------------------------------------------------------------------
WSSTRUCT getArchive

	WSDATA name As String
	WSDATA size As String
	WSDATA lastDate As Date OPTIONAL
	WSDATA success As String OPTIONAL
	WSDATA lastTime As String 
	WSDATA archive  As String
	WSDATA error  As String 

	WSMETHOD NEW
	WSMETHOD INIT

ENDWSSTRUCT

//-------------------------------------------------------------------
/*/{Protheus.doc} New
Metodo construtor da classe

@author  Varejo
@since   24/06/2014
@version 1.0
/*/
//-------------------------------------------------------------------
WSMETHOD NEW WSCLIENT getArchive
	::Init()
Return Self

//-------------------------------------------------------------------
/*/{Protheus.doc} Init


@author  Varejo
@since   24/06/2014
@version 1.0
/*/
//-------------------------------------------------------------------
WSMETHOD INIT WSCLIENT getArchive

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} WSINTEGRARMS
Webservice WSINTEGRARMS

@author  Varejo
@since   24/06/2014
@version 1.0
/*/
//-------------------------------------------------------------------
WSSERVICE WSINTEGRARMS DESCRIPTION STR0001 NAMESPACE 'http://192.168.1.10:8001/' //"Integração RMS x Protheus"

WSMETHOD GravaArquivo DESCRIPTION STR0002 //"Método para receber cadastros básicos"
WSMETHOD ListaDiretorio DESCRIPTION STR0003 //"Lista as pastas que existem dentro do diretório \tsmstartimp\"
WSMETHOD ListaArquivo DESCRIPTION STR0004 //"Lista os arquivos de acordo com a pasta informada"
WSMETHOD PegaArquivo DESCRIPTION STR0005 //"Método que retorna o arquivo selecionado do servidor"
WSMETHOD DeletaArquivo DESCRIPTION STR0006 //"Método para deletar o arquivo"
WSMETHOD LimpaPasta DESCRIPTION STR0007 //"Método para limpar o conteudo do diretorio"
WSMETHOD Connection DESCRIPTION STR0008 //"Método para teste de conexão"


WSDATA usuario	    As string
WSDATA senha		    As string
WSDATA arquivo	    As string
WSDATA nome		    As string OPTIONAL
WSDATA lreturn	    As string
WSDATA pasta		    As string
WSDATA nomeArquivo    As string
WSDATA aDiretory As Array of Struct
WSDATA aList	   As Array of ListArchive
WSDATA aClear	   As Array of ClearPaste
WSDATA handle 	As string OPTIONAL

WSDATA getArchive As getArchive OPTIONAL

ENDWSSERVICE

//-------------------------------------------------------------------
/*/{Protheus.doc} GravaArquivo
Método para gravar um arquivo
           /
@author Varejo
@since 24/06/2014
@version 1.0
/*/
//-------------------------------------------------------------------
WSMETHOD GravaArquivo WSRECEIVE arquivo, usuario, senha, nome WSSEND lreturn WSSERVICE WSINTEGRARMS

Local nArq1      := 0 //nArq1
Local cArqLocal := IIF(!Empty(nome),nome+'.xml', "arquivo.xml") //Local do xml
Local pasta := 'receive' //Nome de diretorio

PswOrder(2) 

If PswSeek(AllTrim(usuario),.T.)
	
	CoNout(STR0017) //"Usuario encontrado"
	
	If PswName(senha)
		CoNout(STR0016) //"Senha encontrada"

		cPath1 := "\tsmstartimp\"+pasta+"\"

		Conout(cPath1)

		Conout(cPath1+cArqLocal)		
		
		nArq1  := FCreate(cPath1 +cArqLocal)

		If nArq1 == -1 
			Conout(STR0018) //"Nao conseguiu criar o arquivo!"
			Return
		EndIf 
		
		FWRITE(nArq1,arquivo)
		
		Conout(nArq1)
		
		If FCLOSE(nArq1)		
			::lreturn := "True"
		Else
			::lreturn := "False"
		EndIf

	Else
		::lreturn := "False"
	EndIf
Else
	::lreturn := "False"
EndIf  

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} ListaDiretorio
Método para listar todos os diretórios

@author Varejo
@since 24/06/2014
@version 1.0
/*/
//-------------------------------------------------------------------
WSMETHOD ListaDiretorio WSRECEIVE usuario, senha, pasta WSSEND aDiretory WSSERVICE WSINTEGRARMS
Local nX      := 0 //Variavel de loop
Local aArqDir := DIRECTORY("\tsmstartimp\"+pasta+"\*.*", "D") //Array com a estrutura dos diretorios
Local lRet    := .T. //Variavel de retorno

If !ValidUser(usuario,senha )
	lRet := .F.
	cErro:= STR0009 //"Usuario/Senha invalido"
EndIf

If lRet
	If !ExistDir("\tsmstartimp\"+pasta) .Or. Len(aArqDir) == 0
		lRet := .F.
		cErro := STR0010 + pasta //"Diretorio nao encontrado: "	
	Else
		For nX := 1 To Len(aArqDir)
			aAdd(::aDiretory,WSClassNew("Struct"))	
			::aDiretory[nX]:paste := aArqDir[nX][1]
			::aDiretory[nX]:error := ""
		Next nX
	EndIf
Else
	aAdd(::aDiretory,WSClassNew("Struct"))	
	::aDiretory[1]:paste := ""
	::aDiretory[1]:error := cErro
EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} Connection
Metodo para conexao

@author Varejo
@since 24/06/2014
@version 1.0
/*/
//-------------------------------------------------------------------
WSMETHOD Connection WSRECEIVE handle WSSEND lreturn WSSERVICE WSINTEGRARMS

If AllTrim(handle) == '1'
	::lreturn := "True"
Else
	::lreturn := "False"
EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} ListaArquivo
Método para listar os arquivos

@author Varejo
@since 24/06/2014
@version 1.0
/*/
//-------------------------------------------------------------------
WSMETHOD ListaArquivo WSRECEIVE usuario, senha, pasta WSSEND aList WSSERVICE WSINTEGRARMS
Local nX      := 0 //Variavel de loop
Local aArqDir := DIRECTORY("\tsmstartimp\"+pasta+"\*.*", "D") //Array com a estrutura dos diretorios
Local lRet    := .T. //Variavel de retorno
Local cErro   := "" //Mensagem de erro

If !ValidUser(usuario,senha )
	lRet := .F.
	cErro:= STR0009 //"Usuario/Senha invalido"
EndIf

If lRet 
	If !ExistDir("\tsmstartimp\"+pasta) .Or. Len(aArqDir) == 0
		lRet := .F.
		cErro:= STR0010 + pasta //"Diretorio nao encontrado: "
	EndIf
EndIf
	
If lRet
	For nX := 1 To Len(aArqDir)
		aAdd(::aList,WSClassNew("ListArchive"))	
		::aList[nX]:name := aArqDir[nX][1]//Nome
		::aList[nX]:size := Alltrim(Str(aArqDir[nX][2]))//tamanho
		::aList[nX]:lastDate := aArqDir[nX][3]//data
		::aList[nX]:lastTime := aArqDir[nX][4]//hora
		::aList[nX]:error := ""
	Next nX
Else
	aAdd(::aList,WSClassNew("ListArchive"))	
	::aList[1]:name := ""
	::aList[1]:size := ""
	::aList[1]:lastDate := date()
	::aList[1]:lastTime := ""
	::aList[1]:error := cErro
EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} PegaArquivo
Método para retornar o arquivo selecionado

@author Varejo
@since 24/06/2014
@version 1.0
/*/
//-------------------------------------------------------------------
WSMETHOD PegaArquivo WSRECEIVE usuario, senha, pasta, nomeArquivo WSSEND getArchive  WSSERVICE WSINTEGRARMS
Local lRet    := .T. //Variavel de retorno
Local nX      := 0 //Variavel de loop
Local aArqDir := DIRECTORY("\tsmstartimp\"+pasta+"\"+nomeArquivo, "D") //Estrutua de diretorios
Local cBuffer := "" //Buffer
Local cErro   := "" //Mensagem de erro
Local nTamanho:= 0 //Tamanho

If !ValidUser(usuario,senha )
	lRet := .F.
	cErro:= STR0009 //"Usuario/Senha invalido"
EndIf

If ExistDir("\tsmstartimp\"+pasta)

	nHandle := FOPEN("\tsmstartimp\"+pasta+"\"+nomeArquivo)
	
	If nHandle > 1
		nTamanho := Fseek(nHandle,0,2)
		FSEEK(nHandle, 0, 0)  
		nBytes  := FREAD(nHandle, @cBuffer, nTamanho)
		
		FCLOSE(nHandle)
		
		For nX := 1 To Len(aArqDir)
		
			oWsgetArchive:= getArchive():New()
			
			oWsgetArchive:name 			:= aArqDir[nX][1]//Nome
			oWsgetArchive:size			:= Alltrim(Str(aArqDir[nX][2]))//tamanho
			oWsgetArchive:lastDate		:= aArqDir[nX][3]//data
			oWsgetArchive:lastTime		:= aArqDir[nX][4]//hora
			oWsgetArchive:archive		:= cBuffer
			oWsgetArchive:error	       := ""
			
			::getArchive := oWsgetArchive
			
		Next nX
	ELse
		cErro := STR0011 + nomeArquivo //"Nao foi possivel abrir o arquivo: "
		lRet  := .F.
	EndIf
Else
	lRet := .F.
	cErro := STR0012 + pasta //"Nao foi possivel encontrar diretorio: "
EndIf

If !lRet 
	oWsgetArchive:= getArchive():New()
		
	oWsgetArchive:name 			:= ""
	oWsgetArchive:size			:= ""
	oWsgetArchive:lastDate		:= date()
	oWsgetArchive:lastTime		:= ""
	oWsgetArchive:archive		:= ""
	oWsgetArchive:error			:= cErro
	::getArchive := oWsgetArchive
EndIf
	
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} DeletaArquivo
Método para deletar arquivo selecionado

@author Varejo
@since 24/06/2014
@version 1.0
/*/
//-------------------------------------------------------------------
WSMETHOD DeletaArquivo WSRECEIVE usuario, senha, pasta, nomeArquivo WSSEND getArchive  WSSERVICE WSINTEGRARMS

Local lRet    := .T. //Variavel de retorno
Local aArqDir := DIRECTORY("\tsmstartimp\"+pasta+"\"+nomeArquivo, "D") //Estrutua de diretorio dos arquivos

If !ValidUser(usuario,senha )
	lRet := .F.
	cErro:= STR0009 //"Usuario/Senha invalido"
EndIf

If !ExistDir("\tsmstartimp\"+pasta)
	cErro := STR0010 + pasta //"Diretorio nao encontrado: "
	lRet := .F.
ElseIf  Len(aArqDir) == 0
	cErro := STR0013 + nomeArquivo //"Arquivo nao encontrado: "
	lRet := .F.
EndIf

If lRet
	If FERASE("\tsmstartimp\"+pasta+"\"+nomeArquivo) <> -1
		oWsgetArchive:= getArchive():New()

		oWsgetArchive:name 			:= aArqDir[1][1]//Nome
		oWsgetArchive:size			:= Alltrim(Str(aArqDir[1][2]))//tamanho
		oWsgetArchive:lastDate		:= aArqDir[1][3]//data
		oWsgetArchive:lastTime		:= aArqDir[1][4]//hora
		oWsgetArchive:archive		:= ""
		oWsgetArchive:error			:= ""
		oWsgetArchive:success		:= STR0014 + nomeArquivo //"Arquivo deletado com sucesso: "
		::getArchive := oWsgetArchive
	Else
		cErro := STR0015 + nomeArquivo //"Não foi possível deletar o arquivo: "
	EndIf
EndIf

If !lRet
	oWsgetArchive:= getArchive():New()
		
	oWsgetArchive:name 			:= ""
	oWsgetArchive:size			:= ""
	oWsgetArchive:lastDate		:= date()
	oWsgetArchive:lastTime		:= ""
	oWsgetArchive:archive		:= ""
	oWsgetArchive:error			:= cErro
	oWsgetArchive:success		:= ""
	::getArchive := oWsgetArchive
EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} LimpaPasta
Método para limpar a pasta selecionada

@author Varejo
@since 24/06/2014
@version 1.0
/*/
//-------------------------------------------------------------------
WSMETHOD LimpaPasta WSRECEIVE usuario, senha, pasta WSSEND aClear  WSSERVICE WSINTEGRARMS

Local lRet    := .T. //Variavel de retorno
Local nX      := 0 //Variave de loop
Local aArqDir := DIRECTORY("\tsmstartimp\"+pasta+"\*.*", "D") //Estrutua de diretorio dos arquivos

If !ValidUser(usuario,senha )
	lRet := .F.
	cErro:= STR0009 //"Usuario/Senha invalido"
EndIf

If lRet
	If !ExistDir("\tsmstartimp\"+pasta)
		cErro := STR0010 + pasta //"Diretorio nao encontrado: "
		lRet := .F.
	EndIf
EndIf
	
If lRet

	For nX := 1 To  Len(aArqDir)
		If FERASE("\tsmstartimp\"+pasta+"\"+aArqDir[nX][1]) <> -1

			aAdd(::aClear,WSClassNew("ClearPaste"))	
			::aClear[nX]:name			:= aArqDir[nX][1]//Nome
			::aClear[nX]:size			:= Alltrim(Str(aArqDir[nX][2]))//tamanho
			::aClear[nX]:lastDate	:= aArqDir[nX][3]//data
			::aClear[nX]:lastTime	:= aArqDir[nX][4]//hora
			::aClear[nX]:error 		:= ""
			::aClear[nX]:success		:= STR0014 + aArqDir[nX][1] //"Arquivo deletado com sucesso: "
		
		Else
			aAdd(::aClear,WSClassNew("ClearPaste"))	
			::aClear[nX]:name			:= aArqDir[nX][1]//Nome
			::aClear[nX]:size			:= Alltrim(Str(aArqDir[nX][2]))//tamanho
			::aClear[nX]:lastDate		:= aArqDir[nX][3]//data
			::aClear[nX]:lastTime		:= aArqDir[nX][4]//hora
			::aClear[nX]:error 		:= STR0015 + aArqDir[nX][1] //"Não foi possível deletar o arquivo: "
			::aClear[nX]:success	:= ""
		EndIf
	Next nX
EndIf

If !lRet

	aAdd(::aClear,WSClassNew("ClearPaste"))	
	::aClear[1]:name			:= ""
	::aClear[1]:size			:= ""
	::aClear[1]:lastDate		:= date()
	::aClear[1]:lastTime		:= ""
	::aClear[1]:error 		:= cErro
	::aClear[1]:success		:= ""

EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} ValidUser
Valida usuário/Senha

@author Varejo

@since 24/06/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ValidUser(cUser,cPass )

PswOrder(2) 

If PswSeek(AllTrim(cUser),.T.)

	If PswName(cPass)
		lRet := .T.
	Else
		lRet := .F.
	EndIf
Else
	lRet := .F.
EndIf  

Return lRet