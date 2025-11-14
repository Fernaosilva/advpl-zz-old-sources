#Include "Protheus.ch"
#include "TopConn.ch"
#include "RwMake.ch"
#include "TbIconn.ch"
#Include "FwAdapterEAI.ch"

#Define OK 1
#Define ERROR 2

Function INTXATU01()

Return

/*/{Protheus.doc} Integdef
Mensagem única responsável pela criação do de/para utilizado pela Mensagem Única TOTVS.

@author Mateus Gustavo de Freitas e Silva
@since 18/02/2014
@version P11 R9

@param cXML, caracter, XML da mensagem única para envio/recebimento
@param nTypeTrans, numerico, Tipo de transacao. (0-Recebimento, 1-Envio)
@param cTypeMessage, numerico, Tipo de transação da Mensagem. (20-Business, 21-Response, 22-Receipt)

@return array, Array de duas posições sendo a primeira o resultado do processamento e a segunda o texto de resposta.
/*/
Static Function Integdef(cXml, nTypeTrans, cTypeMessage, cAdpVersao)
   Local aRet := {}

   aRet := INTIATU01(cXml, nTypeTrans, cTypeMessage, cAdpVersao)
Return aRet

/*/{Protheus.doc} RMSolumLog
Programa para visualizar o log da conversão da integração Protheus x TOP

@description
O programa lista os registros recebidos exibindo o InternalID gerado, o InternalID externo recebido,
o código utilizado para pesquisar o registro na base, a data dor ecebimento, a hora do recebeminto,
o status do processamento, o UUID da mensagem e a mensagem de resposta para os registros com erro.
Os registros são divididos por ID de execução.


@author Mateus Gustavo de Freitas e Silva
@since 03/03/2014
@version P11 R9
/*/
User Function RMSolumLog()

Local cData		:= ""
Local cArquivo	:= ""
Local cTpArq		:= ""
Local cLine		:= ""
Local aTpArq		:= {"TODOS","1 - OK","2 - ERRO"}
Local aData		:= {}
Local aArquivo	:= {}
Local aAreaSM0	:= {}
Local aCabec 		:= {"ARQUIVO","ID","DATA","EMPRESA","FILIAL","ENTITY","INTID","INTRM","INTPR","STATUS","MESSAGEM"}
Local aTam 		:= {30,5,10,10,10,15,30,30,30,1,200}
Local aLista		:= {}
Local nI			:= 0
Local bBloco		:= Nil

Private oBrw		:= Nil
Private oLayer	:= Nil

If Type("nModulo") == "U"
	If !MyOpenSm0Ex()
		__Quit()
	EndIf

	DbSelectArea("SM0")
	aAreaSM0 := SM0->(GetArea())
	SM0->(dbSetOrder(1))
	SM0->(dbGoTop())
	If SM0->(!EOF())
		cEmpStart := AllTrim(SM0->M0_CODIGO)
		cFilStart := AllTrim(SM0->M0_CODFIL)
	Endif

	RestArea(aAreaSM0)
	
	PREPARE ENVIRONMENT EMPRESA cEmpStart FILIAL cFilStart
Endif

aData := BuscaData()

If Len(aData) == 0
	Aviso("Atenção","Não possui nenhum arquivo a ser lido",{"Ok"})
	Return .F.
Endif

oLayer := FWLayer():new()

DEFINE MSDIALOG oDlg FROM 000, 000  TO 680, 1000 PIXEL

	//Inicializa o FWLayer com a janela que ele pertencera e se sera exibido o botão de fechar
	oLayer:init(oDlg,.T.)
	
	//Cria as colunas do Layer
	oLayer:addCollumn('Col01',100,.F.)
		
	//Adiciona Janelas as colunas
	oLayer:addWindow('Col01','C1_Win01','Arquivo',20,.T.,.F.,,,)
	oLayer:addWindow('Col01','C1_Win02','Detalhe',80,.T.,.T.,,,)
	
	oPanel1 := oLayer:GetWinPanel('Col01','C1_Win01')
	oPanel2 := oLayer:GetWinPanel('Col01','C1_Win02')

	oDt		:= tSay():New(010,005,{||"Data: "},oPanel1,,,,,,.T.,,,,)
	oCbo1	:= tComboBox():New(008,035,{|u|if(PCount()>0,cData:=u,cData)},aData,050,010,oPanel1,,{|| MudaData(cData,cTpArq,@aArquivo,@cArquivo,@aLista)},,,,.T.,,,,,,,,,"cData")
	
	oOpc	:= tSay():New(010,105,{||"Status: "},oPanel1,,,,,,.T.,,,,)
	oCbo3	:= tComboBox():New(008,135,{|u|if(PCount()>0,cTpArq:=u,cTpArq)},aTpArq,050,010,oPanel1,,{|| MudaData(cData,cTpArq,@aArquivo,@cArquivo,@aLista)},,,,.T.,,,,,,,,,"cTpArq")

	oArq	:= tSay():New(010,205,{||"Arquivo: "},oPanel1,,,,,,.T.,,,,)
	oCbo2	:= tComboBox():New(008,235,{|u|if(PCount()>0,cArquivo:=u,cArquivo)},aArquivo,150,010,oPanel1,,{|| Lista(cData,cTpArq,{},@aLista,cArquivo)},,,,.T.,,,,,,,,,"cArquivo")
	oCbo2:Disable()
	
	oBrw	:= TWBrowse():New(02,02,485,235,,aCabec,aTam,oPanel2,,,,,,,,,,,,.F.,,.T.,,,,.T.,.T.)
	oBrw:SetArray(aLista)
	
	For nI := 1 To Len(aLista)
		If nI == Len(aLista[nI])
			cLine += "aLista[oBrw:nAt," + AllTrim(Str(nI))+"]"
			bBloco := &("{|| {" + cLine + "}}")
		Else
			cLine += "aLista[oBrw:nAt," + AllTrim(Str(nI))+"], "
		EndIf
	Next nI
		
	oBrw:bLine := bBloco
	
	MudaData(cData,cTpArq,@aArquivo,@cArquivo,@aLista)

ACTIVATE MSDIALOG oDlg CENTERED

If Type("nModulo") == "U"
	RESET ENVIRONMENT
Endif

Return

/*/{Protheus.doc} BuscaData
@description
Busca por data no nome dos arquivos gerados

@author Rodrigo Machado Pontes
@since 10/11/15
@version P11 R9
/*/

Static Function BuscaData()

Local aRet		:= {}
Local aArqAll	:= {}
Local aAux		:= {}
Local aAux1	:= {}
Local cDirLog	:= SuperGetMv("MV_DIRLOG",,"")
Local nI		:= 0
Local nPos		:= 0

If Empty(cDirLog)
	cDirLog := GetSrvProfString("StartPath", "\undefined")+"logs\CargaSolum"
Endif

If SubStr(cDirLog,Len(AllTrim(cDirLog)),1) <> "\"
	cDirLog	+= "\"
Endif

aArqAll := DIRECTORY(cDirLog + "*.txt","D")

If Len(aArqAll) > 0
	aAdd(aRet,"TODOS")
	For nI := 1 To Len(aArqAll)
		aAux 		:= Separa(aArqAll[nI,1],"_")
		aAux[2] 	:= StrTran(aAux[2],".TXT","")
				
		nPos := aScan(aAux1,{|x| x == aAux[2]})
		If nPos == 0
			aAdd(aAux1,aAux[2])
		Endif
	Next nI
	
	For nI := 1 To Len(aAux1)
		aAdd(aRet,DtoC(StoD(aAux1[nI])))
	Next nI
Endif

Return aRet

/*/{Protheus.doc} MudaData
@description
Lista os arquivos correspondente a data escolhida

@param cData		Data escolhida
@param cTpArq		Tipo de arquivo a ser visualizado (Todos, OK, Erro)
@param aArquivo	Lista com os arquivos
@param cArquivo	Arquivo selecionado
@param aLista		Registros do arquivo

@author Rodrigo Machado Pontes
@since 10/11/15
@version P11 R9
/*/

Static Function MudaData(cData,cTpArq,aArquivo,cArquivo,aLista)

Local aRet		:= {}
Local aAux		:= {}
Local cDirLog	:= SuperGetMv("MV_DIRLOG",,"")
Local nI		:= 0

If Empty(cDirLog)
	cDirLog := GetSrvProfString("StartPath", "\undefined")+"logs\CargaSolum"
Endif

If SubStr(cDirLog,Len(AllTrim(cDirLog)),1) <> "\"
	cDirLog	+= "\"
Endif

aArqAll := DIRECTORY(cDirLog + "*.TXT","D")

If cData == "TODOS"
	oCbo2:Disable()
Else
	oCbo2:Enable()
Endif

If Len(aArqAll) > 0
	For nI := 1 To Len(aArqAll)
		aAux 		:= Separa(aArqAll[nI,1],"_")
		aAux[2] 	:= StrTran(aAux[2],".TXT","")
				
		If cData == "TODOS"
			If Len(aRet) == 0
				aAdd(aRet,"")
			Endif
			aAdd(aRet,aArqAll[nI,1])
		Else
			If StoD(aAux[2]) == CtoD(cData)
				aAdd(aRet,aArqAll[nI,1])
			Endif
		Endif
	Next nI
Endif

If Len(aRet) == 0
	aAdd(aRet,"")
	cArquivo := ""
Else
	cArquivo := Iif(Empty(cArquivo),aRet[1],cArquivo)
Endif

oCbo2:aItems := aClone(aRet)
aArquivo := aClone(aRet)

oCbo2:Refresh()
oDlg:Refresh()

Lista(cData,cTpArq,aRet,@aLista,cArquivo)

Return

/*/{Protheus.doc} NomArq
@description
Busca o nome do arquivo a ser lido

@param cArquivo	Arquivo selecionado

@author Rodrigo Machado Pontes
@since 10/11/15
@version P11 R9
/*/

Static Function NomArq(cArquivo)

Local cDirLog	:= SuperGetMv("MV_DIRLOG",,"")
Local cNomArq	:= ""

If Empty(cDirLog)
	cDirLog := GetSrvProfString("RootPath", "\undefined") + GetSrvProfString("StartPath", "\undefined")+"logs\CargaSolum"
Endif

If SubStr(cDirLog,Len(AllTrim(cDirLog)),1) <> "\"
	cDirLog	+= "\"
Endif

cNomArq := cDirLog + cArquivo

Return cNomArq

/*/{Protheus.doc} Lista
@description
Lista os registros do(s) arquivo(s) selecionado(s)

@param cData		Data escolhida
@param cTpArq		Tipo de arquivo a ser visualizado (Todos, OK, Erro)
@param aArqLista	Lista com os arquivos
@param aLista		Registros do arquivo
@param cArquivo	Arquivo selecionado

@author Rodrigo Machado Pontes
@since 10/11/15
@version P11 R9
/*/

Static Function Lista(cData,cTpArq,aArqLista,aLista,cArquivo)

Local nI		:= 0
Local nHdl		:= 0
Local cNomArq	:= ""
Local cLine	:= ""
Local cOpc		:= Iif(cTpArq=="TODOS","0",Iif(cTpArq=="1 - OK","1","2"))
Local aAux		:= {}
Local aRet		:= {}
Local bBloco	:= Nil

If !Empty(cArquivo)
	aArqLista := {cArquivo}
Endif

For nI := 1 To Len(aArqLista)
	cNomArq := NomArq(aArqLista[nI])
	nHdl := FOpen(cNomArq)
	
	If nHdl > 0
		Ft_FUse(cNomArq)
		Ft_FGoTop()
		Do While !Ft_FEoF()
			aAux := Separa(AllTrim(ft_FReadLn()),";")
			If cOpc <> "0"
				If cOpc == aAux[12]
					aAdd(aRet,{aArqLista[nI],aAux[1],aAux[2],aAux[4],aAux[5],aAux[7],aAux[8],aAux[9],aAux[10],aAux[12],aAux[13]})
				Endif
			Else
				aAdd(aRet,{aArqLista[nI],aAux[1],aAux[2],aAux[4],aAux[5],aAux[7],aAux[8],aAux[9],aAux[10],aAux[12],aAux[13]})
			Endif
			Ft_FSkip()
		EndDo
		Ft_FUse()
		FClose(nHdl)
	Endif
Next nI

If Len(aRet) == 0
	aAdd(aRet,{"","","","","","","","","","",""})
Endif

aLista := aClone(aRet)

oBrw:SetArray(aLista)
For nI := 1 To Len(aLista)
	If nI == Len(aLista[nI])
		cLine += "aLista[oBrw:nAt," + AllTrim(Str(nI))+"]"
		bBloco := &("{|| {" + cLine + "}}")
	Else
		cLine += "aLista[oBrw:nAt," + AllTrim(Str(nI))+"], "
	EndIf
Next nI
	
oBrw:bLine := bBloco

oBrw:Refresh()
oLayer:Refresh()

Return

/*/{Protheus.doc} MyOpenSM0Ex
@description
Abrir SM0 exclusiva

@author Rodrigo Machado Pontes
@since 10/11/15
@version P11 R9
/*/

Static Function MyOpenSM0Ex()

Local lOpen := .F. 
Local nLoop := 0 

For nLoop := 1 To 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 
	If !Empty( Select( "SM0" ) ) 
		lOpen := .T. 
		dbSetIndex("SIGAMAT.IND") 
		Exit	
	EndIf
	Sleep( 500 ) 
Next nLoop 

If !lOpen
	Aviso( "Atencao !", "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 ) 
EndIf                                 

Return( lOpen )
