#include "Protheus.ch"
#include "SMNewCNAB.ch"
#INCLUDE "SDIC.CH"


//-------------------------------------------------------------------
/*/{Protheus.doc} SMNewCNAB
Apresenta nova tela de configuração CNAB

@author Felipe Leno
@since 07/01/2013
*/
//-------------------------------------------------------------------
Function SMNewCNAB()

Local cFile      := GetFilePath()

Local lExist     := File(cFile)

Local aLayout    := {} //Segmentos presentes no arquivo.
Local aDetalhe   := {} //Linhas de detalhe no arquivo.

Local lRemessa   := mv_par02==1 //Trata-se de configuração de remessa?

//Define as posições de campos importantes no aHeader
Private IDENTIFICACAO := 1
Private DESC_SEG      := 2 //Descrição do Segmento
If lRemessa
	Private DESC_DET   := 3 //Descrição nos campos de Detalhe
	Private INICIO     := 4
	Private FIM        := 5
	Private DECIMAL    := 6
	Private CONTEUDO   := 7
Else
	Private DESC_DET   := 2 //Descrição nos campos de Detalhe
	Private INICIO     := 3
	Private FIM        := 4
	Private DECIMAL    := 5
	Private CONTEUDO   := 6
EndIf
Private TIPO           := 2


//Carrega as informações do Layout.
If lExist
	OpenLayout(cFile,@aLayout,@aDetalhe,lRemessa)
EndIf

//Preenche campos de segmento com um conteúdo inicial.
If Empty(aLayout)
	aLayout := GetIniLine(.F.,,lRemessa) //Conteúdo inicial pros campos de segmento
EndIf
 
// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³MV_PAR01 : Carteira       ? Receber/Pagar³
// ³MV_PAR02 : Tipo           ? Envio/Retorno³
// ³MV_PAR03 : Nome do Arquivo?              ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CfgCNAB(cFile,aLayout,aDetalhe,lRemessa)


Return

//-------------------------------------------------------------------
/*/{Protheus.doc} CfgCNAB
Método para controlar a configuração CNAB

@param cFile Tipo: CHARACTER Caminho do arquivo a ser salvo
@param aLayout Tipo: ARRAY Array com os dados de segmento carregados
do arquivo de origem
@param aDetalhe Tipo: ARRAY Dados das linhas da configuração, carregado
do arquivo ou em branco para novas inclusões
@param lRemessa Tipo: BOOLEAN Trata-se de configuração de Remessa?

@author Felipe Leno
@since 08/01/2013
*/
//-------------------------------------------------------------------
Static Function CfgCNAB(cFile,aLayout,aDetalhe,lRemessa)

Local aHeaderSeg := GetHeadSeg() //Cabeçalho do get dados dos segmentos
Local aColsSeg   := aLayout      //aCols dos Segmentos

Local aHeaderDet := GetHeadDet(lRemessa) //Cabeçalho do get dados de detalhe

Local lGrava     := .T.

//Apresenta tela de configuração CNAB em que o usuário fará todas as configurações, volta neste método
//apenas após clicar em OK ou cancelar
lGrava := ShowTela(cFile,aHeaderSeg,aHeaderDet,@aColsSeg,@aDetalhe,lRemessa)

//-----------------------------------------------------------
// Caso o usuário clique em OK, grava no arquivo os dados
//-----------------------------------------------------------
If lGrava
	GravArq(cFile,aColsSeg,aDetalhe,lRemessa)
EndIf


Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ShowTela
Mostra a tela de configuração do CNAB para o usuário

@param cFile Tipo: CHARACTER Caminho do arquivo a ser salvo
@param aHeaderSeg Tipo: ARRAY AHeader dos campos de Segmento
@param aHeaderDet Tipo: ARRAY AHeader dos campos de Detalhe
@param aColsSeg Tipo: ARRAY ACols dos campos de Segmento
@param aDetalhe Tipo: ARRAY Dados das linhas da configuração, carregado
do arquivo ou em branco para novas inclusões
@param lRemessa Tipo: BOOLEAN Trata-se de configuração de Remessa?

@author Felipe Leno
@since 08/01/2013
@return .T. se clicar em confirmar, .F. caso contrário.
*/
//-------------------------------------------------------------------
Static Function ShowTela(cFile,aHeaderSeg,aHeaderDet,aColsSeg,aDetalhe,lRemessa)

Local cTitle    := ""
Local nOpc      := 0
Local lRet      := .T.

Local aButtons  := {} //Botões adicionais na enchoiceBar

Local bF4       := {|| If(ValidF4(oGet),TelaDetail(oGet,@aDetalhe,aHeaderDet,lRemessa),) }

Local oDlg

//Variáveis criadas para fazer o cálculo automático de dimensões da Tela
Local aSize 	:= MsAdvSize()
Local aObjs 	:= {}
Local aPosObj := {}
Local aInfo	:={ aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ],0,0}

//--------------------------------------------------
//Cálculo Automático das Dimensões da Janela        
//--------------------------------------------------  

Aadd(aObjs,{100,100,.T.,.T.})   
aPosObj:=MsObjSize(aInfo,aObjs,.F.,.F.)

//Necessário ser private para utilização nas funções LinhaOK e TudoOk
Private oGet

cTitle := STR0020+"[ "+If(MV_PAR01==1,STR0021,STR0022)+" ] "+cFile //"Configuração CNAB [ Receber/Pagar ] + cam. arquivo
//Atalhos para apresentar as linhas de detalhe
SetKey(VK_F4, bF4)   
Aadd(aButtons,{, bF4, STR0008}) //"Alterar"
Aadd(aButtons,{, {||Pergunte("M1G049",.T.),Pergunte("CFG049",.F.)}, "Parâmetros"}) //"Parâmetros"

DEFINE MSDIALOG oDlg TITLE cTitle FROM aSize[7],0 TO aSize[6],aSize[5] Pixel 

//---------------------------------
//Montagem inicial do GetDados
//----------------------------------
oGet:= MsGetDados():New(aPosObj[1][1],aPosObj[1][2],aPosObj[1][3],aPosObj[1][4],aHeaderSeg,4,,,"CNABLinOk","CNABTudoOk")
oGet:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
oGet:aCols := aColsSeg
oGet:refresh()

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| Iif(CNABTudoOK(),(nOpc:=1,oDlg:End()),.F.)},{||nOpc:=2,oDlg:End()},,aButtons)

lRet := nOpc==1

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} TelaDetail
Apresenta a tela para o usuário preencher os campos de detalhe da conf.
CNAB.

@param oGet Tipo: CHARACTER GetDados dos campos de Segmento
@param aHeaderDet Tipo: ARRAY AHeader dos campos de Detalhe
@param aDetalhe Tipo: ARRAY Dados das linhas da configuração, carregado
do arquivo ou em branco para novas inclusões
@param lRemessa Tipo: BOOLEAN Trata-se de configuração de Remessa?

@author Felipe Leno
@since 08/01/2013
*/
//-------------------------------------------------------------------
Static Function TelaDetail(oGet,aDetalhe,aHeaderDet,lRemessa)

Local nPosic      := oGet:oBrowse:nAt//Posição atual do GetDados de  Segmentos
Local cChav       := oGet:aCols[nPosic,IDENTIFICACAO] //Código do Segmento atual
Local cNomSeg     := oGet:aCols[nPosic,DESC_SEG] //Nome do Segmento
Local bSetKey     := SetKey(VK_F4) //Salva atalho do F4
Local cTitle      := ""
Local aColsDet    := BuildColsD(aDetalhe,cChav)

Local nOpc        := 0

Local nI          := 0

Local oDlg

//Variáveis criadas para fazer o cálculo automático de dimensões da Tela
Local aSize 	:= MsAdvSize()
Local aObjs 	:= {}
Local aPosObj := {}
Local aInfo	:={ aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ],0,0}

//--------------------------------------------------
//Cálculo Automático das Dimensões da Janela        
//--------------------------------------------------  
Aadd(aObjs,{100,100,.T.,.T.})   
aPosObj:=MsObjSize(aInfo,aObjs,.F.,.F.)


//Necessário ser private para utilização nas funções linhaOK e tudoOK
Private oGetDet

cTitle := cChav + " - " + cNomSeg 

//Apaga temporariamente o atalho do F4
SetKey(VK_F4,Nil)

//------------------------------------------------------------
// Constroi a tela de detalhe dos itens da conf.
//------------------------------------------------------------
DEFINE MSDIALOG oDlg TITLE cTitle FROM aSize[7],0 TO aSize[6],aSize[5] Pixel 

oGetDet:= MsGetDados():New(aPosObj[1][1],aPosObj[1][2],aPosObj[1][3],aPosObj[1][4],aHeaderDet,4,,,"CNABLinOKD","CNABTudOKD")
oGetDet:aCols   := aColsDet

//Adiciona uma linha inicial no Acols caso o segmento seja novo
If ( Empty(oGetDet:aCols) )
	oGetDet:aCols:=GetIniLine(.T.,cChav,lRemessa)
Endif

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| Iif(CNABTudOKD(),(nOpc:=1,oDlg:End()),.F.)},{||nOpc:=2,oDlg:End()})

//------------------------------------------------------------------------------
//Ordena os campos informados de acordo com a posição inicial dos campos no
// arquivo CNAB
//-------------------------------------------------------------------------------
aSort(oGetDet:aCols,,,{|x,y| x[INICIO] < y[INICIO] })

//--------------------------------------------------------------------------------------
// Caso o usuário tenha confirmado, inclui os dados preenchidos no array que contem
// todos os dados da configuração;
//--------------------------------------------------------------------------------------
If ( nOpc == 1 )
	AddDetCols(@aDetalhe,oGetDet:aCols)
Endif

//Restaura atalho salvo anteriormente
SetKey(VK_F4,bSetKey)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GetHeadSeg
Constroi o AHeader para os campos de Segmento

@author Felipe Leno
@since 08/01/2013
*/
//-------------------------------------------------------------------
Static Function GetHeadSeg()
Local aHeader := {}

aadd(aHeader,{OemToAnsi(STR0001),"CODSEG"   ,"@!" ,03,0,".T.",,"C","","","","",.T.,.F.,".T.",{}})	//"Identificação"
aadd(aHeader,{OemToAnsi(STR0002),"DESCRICAO","@!" ,30,0,".T.",,"C","","","","",.T.,.F.,".T.",{}})	//"Descrição"

Return aHeader

//-------------------------------------------------------------------
/*/{Protheus.doc} GetHeadSeg
Constroi o AHeader para os campos de Detalhe
@param lRemessa Tipo: BOOLEAN Trata-se de configuração de Remessa?

@author Felipe Leno
@since 08/01/2013
*/
//-------------------------------------------------------------------
Static Function GetHeadDet(lRemessa)

Local aHeader    := {}

Local cBanco     := Left(mv_par03,3) //Código do Banco

//Inicializador padrao do tipo de segmento
Local cIniPadSeg := "oGetDet:aCols[1]["+cValToChar(IDENTIFICACAO)+"]"

//Validação do campo de Tipo
Local cValidTipo := ""

//Validação do Conteúdo, caso seja tipo recuperado, valida se existe campo correspondente.
Local cValidCont := ""

Local cConPadC   := "" //Consulta padrão inicial do conteúdo

//Algumas validações apenas valem para remessa
If lRemessa
	//Se digitado aceita, senão valida se existe campo de configuração.
	cValidCont := "Empty(M->CONTEUDOGET) .Or. If(oGetDet:aCols[oGetDet:nAt]["+cValToChar(TIPO)+"]=='1',.T.,ExistCpo('SZ6','"+cBanco+"'+Left(M->CONTEUDOGET,4)))"
	cConPadC   := "SZ6"
Else
	//Verifica se existe tabela genérica correspondente
	cValidCont := 'Empty(M->CONTEUDOGET) .Or. ExistCpo("SX5","89         " + Left(M->CONTEUDOGET,2))'
	cConPadC   := "X052"
EndIf

aadd(aHeader,{OemToAnsi(STR0001),"CODSEGGET"   ,"@!" ,03 ,0,".T.",,"C","","","",cIniPadSeg,.T.,.T.,".T.",{}})	//"Identificação"

//Campo não criado se for retorno
If lRemessa 
	aadd(aHeader,{OemToAnsi(STR0003),"TIPOGET"  ,""   ,01 ,0,cValidTipo,,"C","","",STR0024,"'1'",.T.,.F.,".T.",{}})	//"Tipo" # "1=Digitado;2=Recuperado"
EndIf
aadd(aHeader,{OemToAnsi(STR0002),"DESCRICAO","@!" ,15 ,0,".T.",,"C","","","","",.T.,.F.,".T.",{}})	//"Descrição"
aadd(aHeader,{OemToAnsi(STR0004),"INICIOGET"   ,"999",03 ,0,".T.",,"C","","","","",.F.,.F.,".T.",{}})	//"Inicio"
aadd(aHeader,{OemToAnsi(STR0005),"FIMGET"      ,"999",03 ,0,".T.",,"C","","","","",.F.,.F.,".T.",{}})	//"Fim"
aadd(aHeader,{OemToAnsi(STR0006),"DECIMALGET"  ,"9"  ,01 ,0,".T.",,"C","","","","'0'",.F.,.F.,".T.",{}})	//"Dec"
aadd(aHeader,{OemToAnsi(STR0007),"CONTEUDOGET" ,"@"  ,474,0,cValidCont,,"C",cConPadC,"","","",.F.,.F.,".T.",{}})	//"Conteúdo"

Return aHeader 


//-------------------------------------------------------------------
/*/{Protheus.doc} CNABLinOK
Validação LinhaOK dos campos de Segmento.

@obs É possível referenciar à aHeader e aCols, já que a lib
cria essas variaveis como Private

@author Felipe Leno
@since 08/01/2013
*/
//-------------------------------------------------------------------
Function CNABLinOk()

Local aCols      := oGet:aCols
Local N          := oGet:nAt
Local lRet       := .T.
Local lDeleted   := aCols[N][Len(aCols[N])] //Linha Excluída?

Local cId        := aCols[N,IDENTIFICACAO]
Local cDesc      := aCols[N,DESC_SEG]



If !lDeleted
	//Identificação ou descrição em branco
	If(Empty(cID) .Or. Empty(cDesc))
		lRet := .F.
		Help(2,"LINHAOK",STR0009,STR0010) //"A Descrição e a identificação do campo devem ser preenchidas"#"Preencha os campos obrigatórios"
	EndIf
	
	//Verificação de Identificação
	If (lRet .And. !Substr(cId,2,1) $ "HDT")
		lRet := .F.
		Help(2,"LINHAOK",STR0011,STR0012) //"A Identificação do Segmento não está preenchida corretamente"#"O segundo caracter deve ser H(Header), D(Detalhe) ou T(Trailler)"
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CNABTudoOk
Validação TudoOk dos campos de Segmento.

@obs É possível referenciar à aHeader e aCols, já que a lib
cria essas variaveis como Private

@author Felipe Leno
@since 08/01/2013
*/
//-------------------------------------------------------------------
Function CNABTudoOk()

Local lRet       := .T.
Local nI         := 0
Local N          := oGet:nAt
Local cIdent     := ""

Local aCols      := oGet:aCols

Local lDeleted := aCols[N,Len(aCols[N])]

//Executa linhaOK na ultima linha
lRet := IIf(lDeleted,.T.,CNABLinOK())

If lRet
	//Ordena por ID
	aSort(oGet:aCols,,,{|x,y|x[IDENTIFICACAO] <= y[IDENTIFICACAO] })
	
	//Verifica se existem Segmentos com o mesmo código
	For nI := 1 To Len(aCols)
		//A linha está deletada?
		If ( !aCols[nI,Len(aCols[nI])] )
			If ( cIdent == oGet:aCols[nI,IDENTIFICACAO] )
				Help(2,"TUDOOK",STR0013,STR0014) //"Existem Segmentos com o mesmo código"#"O código do Segmento deve ser único"
				lRetorno := .F.
			EndIf
			cIdent := aCols[nI,IDENTIFICACAO]
		EndIf
	Next 
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CNABLinOKD
Validação LinhaOK dos campos de Detalhe

@obs É possível referenciar à aHeader e aCols, já que a lib
cria essas variaveis como Private

@author Felipe Leno
@since 08/01/2013
*/
//-------------------------------------------------------------------
Function CNABLinOKD()

Local aCols    := oGetDet:aCols
Local N        := oGetDet:nAt

Local lRet     := .T.
Local lDeleted := aCols[N,Len(aCols[N])]

Local cBanco   := Left(mv_par03,3)
Local cTipo    := aCols[N,TIPO]
Local cCont    := aCols[N,CONTEUDO]
Local cDesc    := aCols[N,DESC_DET]
Local nInic    := aCols[N,INICIO]
Local nFim     := aCols[N,FIM]

If ( !lDeleted )
	If (Empty(cDesc).Or.Val(nInic)==0.Or.Val(nFim)==0.Or.;
			Val(nFim)<Val(nInic))
		Help(2,"LINHAOK",STR0015,STR0016)//"Os dados desta linha estão preenchidos incorretamente"#"Verifique os campos Descrição, Início e Fim"
		lRet := .F.
	EndIf
	
	//Verificação se o conteúdo está preenchido corretamente
	If(!Empty(cCont) .And. cTipo=="2")
		lRet :=ExistCpo('SZ6',cBanco+Left(cCont,4))
	EndIf
	
EndIf

aCols[n,INICIO] := StrZero(Val(aCols[n,INICIO]),3)
aCols[n,FIM] := StrZero(Val(aCols[n,FIM]),3)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CNABLinOKD
Validação LinhaOK dos campos de Detalhe

@obs É possível referenciar à aHeader e aCols, já que a lib
cria essas variaveis como Private

@author Felipe Leno
@since 08/01/2013
*/
//-------------------------------------------------------------------
Function CNABTudOKD()

Local aCols    := oGetDet:aCols
Local N        := oGetDet:nAt

Local lRet     := .T.
Local lDeleted := aCols[N,Len(aCols[N])]

//Executa linhaOK na ultima linha
lRet := IIf(lDeleted,.T.,CNABLinOKD())

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetFilePath
Retorna o caminho do arquivo que será aberto/gravado


@author Felipe Leno
@since 08/01/2013
*/
//-------------------------------------------------------------------
Static Function GetFilePath()
Local cPath := ""

cPath := "\CFG_CNAB\"+AllTrim(MV_PAR03) +;
			 If(MV_PAR01==1,"C","P") +;   
			 If(MV_PAR02==1,"E","R") +;
			 ".2"+If(MV_PAR01==1,"R","P")+If(MV_PAR02==1,"E","R")
Return cPath

//-------------------------------------------------------------------
/*/{Protheus.doc} GetIniLine
Retorna uma linha em branco para o aCols dos campos de configuração

@param lDetalhe Tipo: BOOLEAN Indica se é necessário uma linha de segmento ou detalhe
@param cChave Tipo: CHARACTER No caso de linha de detalhe, indica o segmento pai.
@param lRemessa Tipo: BOOLEAN Trata-se de configuração de Remessa?

@author Felipe Leno
@since 09/01/2013
*/
//-------------------------------------------------------------------
Static Function GetIniLine(lDetalhe,cChave,lRemessa)
Local aRet      := {}

If lDetalhe //Linha para Grid de detalhe?
	If lRemessa
		Aadd(aRet,{cChave,"1",space(15),"000","000","0",Space(474),.F.})
	Else
		Aadd(aRet,{cChave,space(15),"000","000","0",Space(474),.F.})
	EndIf 
Else
	AAdd(aRet,{ "0H ",PADR(STR0017,30),.F. })	//"Header de Arquivo"
	Aadd(aRet,{ "0D ",PADR(STR0018,30),.F. })	//"Linha Detalhe"
	Aadd(aRet,{ "0T ",PADR(STR0019,30),.F. })	//"Trailler de Arquivo"
EndIf


Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} OpenLayout
Abre Layouts já existentes

@param cFile    Tipo: CHARACTER Caminho do arquivo
@param aLayout  Tipo: ARRAY Conterá os campos de Segmento
@param aDetalhe Tipo: ARRAY Conterá os campos de Detalhe
@param lRemessa Tipo: BOOLEAN Trata-se de configuração de Remessa?

@author Felipe Leno
@since 09/01/2013
*/
//-------------------------------------------------------------------
Static Function OpenLayout(cFile,aLayout,aDetalhe,lRemessa)

Local nHandle    := 0
Local lOk        := .F. //Carregamento Ok?
Local cBuffer    := ""
Local lContinua  := .T.
Local lDigitado  := .T.

If ( File(cFile) )  //Existe arquivo?
	nHandle := FOpen(cFile,0) //Abre arquivo
	While ( lContinua )
		cBuffer := FreadStr(nHandle,502)
		If ( !Empty(cBuffer) ) //Acabou caracteres para leitura?
			//Compara o primeiro caracter da linha, que indica se é um campo de segmento ou detalhe
			If ( SubStr(cBuffer,1,1)=="1" )
				//Carrega campo de Segmento
				aadd(aLayOut,{	SubStr(cBuffer,02,03),;
									SubStr(cBuffer,05,30),;
									.F.;
						       })
			Else
				//Só necessita verificar se é digitado se for de remessa
				If lRemessa
					//Verifica se há campos cadastrados
					lDigitado := IsDigitado(SubStr(cBuffer,27,474))
				EndIf
				//Se for remessa busca na SZ6, retorno na SX5
				If lRemessa
					If lDigitado
						//Adiciona linha Digitada
						aadd(aDetalhe,{ 	SubStr(cBuffer,02,03),; //Codigo do Segmento
											"1",; //Digitado
								 			SubStr(cBuffer,05,15),; //Descrição
											SubStr(cBuffer,20,03),; //Inicio
											SubStr(cBuffer,23,03),; //Fim
											SubStr(cBuffer,26,01),; //Decimal
											SubStr(cBuffer,27,474),; //Conteúdo
											.F.;
										})
					Else
						//Adiciona linha recuperada
						aadd(aDetalhe,{ 	SubStr(cBuffer,02,03),; //Codigo do Segmento
											"2",; //Recuperado
								 			SubStr(cBuffer,05,15),; //Descrição
											SubStr(cBuffer,20,03),; //Inicio
											SubStr(cBuffer,23,03),; //Fim
											SubStr(cBuffer,26,01),; //Decimal
											Padr(SZ6->(Z6_COD+" - "+Z6_DESC),474),; //Conteúdo (Codigo+Descrição do Campo)
											.F.;
										})
					EndIf
				Else
					aadd(aDetalhe,{ 		SubStr(cBuffer,02,03),; //Codigo do Segmento
											SubStr(cBuffer,05,15),; //Descrição
											SubStr(cBuffer,20,03),; //Inicio
											SubStr(cBuffer,23,03),; //Fim
											SubStr(cBuffer,26,01),; //Decimal
											GetRetCon(SubStr(cBuffer,27,474)),; //Conteúdo (Codigo+Descrição do Campo)
											.F.;
										})
				
				EndIf
				
			EndIf
		Else
			lContinua := .F.
			lOk := .T.
		EndIf
	EndDo
	FClose(nHandle)
EndIf

If !lOk
	Help(2,"ERROARQ",STR0025,STR0026) //"Problemas na abertura do arquivo"# "Verifique o arquivo selecionado"
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} IsDigitado
Verifica se existe algum campo na SZ6 com conteúdo identico

@param cCont   Tipo: CHARACTER Conteúdo

@author Felipe Leno
@since 09/01/2013
*/
//-------------------------------------------------------------------
Static Function IsDigitado(cCont)
Local lRet       := .T.

Local cBanco     := Left(mv_par03,3) //Código do Banco

SZ6->(DBSetOrder(1))

//Se encontrou alguma configuração para este banco
If SZ6->(DBSeek(xFilial("SZ6")+cBanco))
	//Enquanto não encontrar e se tratar de registros desse banco
	While lRet .And. SZ6->(Z6_BANCO==cBanco .And. !EOF())
		//Compara os conteúdos
		If AllTrim(SZ6->Z6_CONT) == AllTrim(cCont)
			lRet := .F.
		EndIf
		
		If lRet
			SZ6->(DBSkip())
		EndIf
	EndDo
EndIf


Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} BuildColsD
Constroi ACols para a linha de Segmento selecionada

@param aDetalhe   Tipo: ARRAY Todas as linhas existentes
@param cChav      Tipo: CHARACTER Chave do segmento

@author Felipe Leno
@since 09/01/2013
*/
//-------------------------------------------------------------------
Static Function BuildColsD(aDetalhe,cChav)

Local nI         := 0
Local aRet       :={}
//---------------------------------------------------------------------------
// Faz a carga inicial do ACols do get dados, comparando no array que contem
// todos os dados para verificar se pertence ao segmento posicionado.
//----------------------------------------------------------------------------
For nI := 1 To Len(aDetalhe)
	If ( cChav == aDetalhe[nI,IDENTIFICACAO] )
		Aadd(aRet,aDetalhe[nI])
	EndIf
Next

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GravArq
Efetua a gravação do arquivo de layout CNAB.

@param cFile Tipo: CHARACTER Caminho do arquivo
@param aColsSeg Tipo: ARRAY  Array com os campos de segmento
@param aDetalhe Tipo: ARRAY Array com as linhas de detalhe da configuração
@param lRemessa Tipo: BOOLEAN Trata-se de configuração de Remessa?

@author Felipe Leno
@since 09/01/2013
*/
//-------------------------------------------------------------------
Static Function GravArq(cFile,aColsSeg,aDetalhe,lRemessa)

Local nHandle    := 0
Local nI         := 0
Local nX         := 0

Local cLine      := ""
Local cEOL       := Chr(13)+Chr(10) //Quebra de linha

Local lDeleted   := .F.

nHandle := FCreate(cFile,0) //Cria arquivo de Saída

//Criação OK?
If nHandle > -1
	//====================================================
	// Efetua a gravação de todas as linhas de segmentos
	//====================================================
	For nI := 1 To Len(aColsSeg)
		//Linha deletada?
		lDeleted := aColsSeg[nI,Len(aColsSeg[nI])]
		
		If (!lDeleted)
			cLine := "1" //Linhas de cabeçalho iniciam com "1" no Layout
			
			//Simplesmente grava no arquivo na mesma ordem do aCols
			For nX := 1 To Len(aColsSeg[nI])-1
				cLine += aColsSeg[nI,nX]
			Next
			
			//A linha deve conter 500 caracteres
			cLine := PadR(cLine,500)
			cLine += cEOL
			FWrite(nHandle,cLine,Len(cLine))
		Else
			//Tratamento para não gravar nenhuma linha de segmentos excluídos, o configurador antigo
			//não fazia este tratamento.
			ApagaCols(aDetalhe,aColsSeg[nI][IDENTIFICACAO])
		EndIf
	Next 
	
	//Grava a linha de detalhe
	For nI := 1 To Len(aDetalhe)
		
		//Linha deletada?
		lDeleted := aDetalhe[nI,Len(aDetalhe[nI])]
		
		If (!lDeleted)
			cLine := "2" //Linhas de detalhe iniciam com "2"
			
			cLine += aDetalhe[nI][IDENTIFICACAO] //Cod. do segmento
			cLine += aDetalhe[nI][DESC_DET] //Descrição
			cLine += aDetalhe[nI][INICIO] //Inicio
			cLine += aDetalhe[nI][FIM] //Fim
			cLine += aDetalhe[nI][DECIMAL] //Casas decimais
			cLine += GetCont(aDetalhe[nI],lRemessa) //Pega o conteúdo, pode ser o valor digitado ou um valor recuperado.
			
			cLine := PadR(cLine,500)
			cLine += cEOL
			FWrite(nHandle,cLine,Len(cLine))
		EndIf
	Next 
	
	FClose(nHandle)
	
Else
	Help(2,"ERROARQ",STR0027,STR0028)//"Problemas na gravação do arquivo"#"Verifique o caminho para gravação do arquivo"
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GetCont
Retorna o conteúdo a ser adicionado no arquivo de COnfiguração, pode 
ser de um campo digitado ou recuperado

@param aLine Tipo: ARRAY Linha do ACols
@param lRemessa Tipo: BOOLEAN Trata-se de configuração de Remessa?

@author Felipe Leno
@since 09/01/2013
*/
//-------------------------------------------------------------------
Static Function GetCont(aLine,lRemessa)

Local lDigitado := .T.
Local cConteudo := ""
Local cBanco    := Left(mv_par03,3) //Código do Banco
Local cCodCpo   := "" //Código do campo recuperado

//Se for de remessa pega o conteúdo de locais diferetes
If lRemessa
	lDigitado := aLine[TIPO] == "1"
	
	If  lDigitado
		cConteudo := aLine[CONTEUDO]
	Else
		//Recupera o código armazenado na descrição
		cCodCpo := Left(aLine[CONTEUDO],4)
		//Pega o conteúdo da tabela SZ6
		cConteudo := Posicione("SZ6",1,cBanco+cCodCpo,"Z6_CONT")
	EndIf
Else
	cCodCPO := Left(aLine[CONTEUDO],2)
	cConteudo := Posicione("SX5",1,"89         " + cCodCPO,"X5_DESCRI")
EndIf

Return cConteudo

//-------------------------------------------------------------------
/*/{Protheus.doc} AddDetCols
Função utilizada para adicionar o aCols atual no array de detalhe.
Utilizado ao clicar em Confirmar em qualquer GetDados de itens

@author Felipe Leno
@since 09/01/2013
*/
//-------------------------------------------------------------------
Static Function AddDetCols(aDetalhe,aCols)
Local cChav     := aCols[1][IDENTIFICACAO] //Chave do Segmento
Local nPosic    := 0
Local nI        := 0
 
//Ordena por Segmento
aSort(aDetalhe,,,{|x,y|x[IDENTIFICACAO] < y[IDENTIFICACAO] })

//Procura a primeira ocorrência deste segmento
nPosic := AScan(aDetalhe,{|x|x[IDENTIFICACAO]==cChav})

//Deleta todas as ocorrências antigas.
If nPosic <> 0
	//Enquanto se tratar deste segmento
	While nPosic <= Len(aDetalhe) .And. aDetalhe[nPosic][IDENTIFICACAO] == cChav 
		//Exclui posição atual
		ADel(aDetalhe,nPosic)
		ASize(aDetalhe,Len(aDetalhe)-1)
	EndDo
EndIf

//Adiciona as novas ocorrências
For nI := 1 To Len(aCols)
	//Somente adiciona linhas não excluídas.
	If !aCols[nI][Len(aCols[nI])]
		Aadd(aDetalhe,aCols[nI])
	EndIf
Next

//Faz uma última ordenação
aSort(aDetalhe,,,{|x,y|x[IDENTIFICACAO]+x[INICIO] < y[IDENTIFICACAO]+y[INICIO] })

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GetRetCon
Retorna como o conteúdo deverá ser apresentado na tela em conf. de 
retorno

@param cConteudo TIPO: CHARACTER String representando o conteúdo

@return caso ache um conteúdo na SX5 correspondente, retorna esse valor,
caso contrário, retorna uma string vazia

@author Felipe Leno
@since 11/01/2013
*/
//-------------------------------------------------------------------
Static Function GetRetCon(cConteudo)
Local cRet       := ""
//Se encontrou alguma tabela genérica
If SX5->(DBSeek(xFilial("SX5")+"89"))
	//Enquanto não encontrar e se tratar de registros dessa tabela
	While Empty(cRet) .And. SX5->(X5_TABELA=="89" .And. !EOF())
		//Compara os conteúdos
		If AllTrim(SX5->X5_DESCRI) == AllTrim(cConteudo)
			cRet := SX5->X5_ITEM + " - " + cConteudo
		EndIf
		SX5->(DBSkip())
	EndDo
EndIf

Return PadR(cRet,474)

//-------------------------------------------------------------------
/*/{Protheus.doc} ApagaCols
Apaga do Acols todas as linhas de Detalhe com este código.

@param cConteudo TIPO: CHARACTER String representando o conteúdo

@return caso ache um conteúdo na SX5 correspondente, retorna esse valor,
caso contrário, retorna uma string vazia

@obs o antigo configurador não fazia esse tratamento.

@author Felipe Leno
@since 11/01/2013
*/
//-------------------------------------------------------------------
Static Function ApagaCols(aDetalhe,cChave)
Local nPosic     := 0
//Ordena por Segmento
aSort(aDetalhe,,,{|x,y|x[IDENTIFICACAO] < y[IDENTIFICACAO] })

//Procura a primeira ocorrência deste segmento
nPosic := AScan(aDetalhe,{|x|x[IDENTIFICACAO]==cChave})

//Deleta todas as ocorrências antigas.
If nPosic <> 0
	//Enquanto se tratar deste segmento
	While nPosic <= Len(aDetalhe) .And. aDetalhe[nPosic][IDENTIFICACAO] == cChave
		//Exclui posição atual
		ADel(aDetalhe,nPosic)
		ASize(aDetalhe,Len(aDetalhe)-1)
	EndDo
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ValidF4
Verifica se o botão F4 está liberado (não permite se a linha do segmento estiver
apagada ou inválida)

@param oGet Tipo: OBJECT msgetdados

@author Felipe Leno
@since 21/01/2013
*/
//-------------------------------------------------------------------
Static Function ValidF4(oGet)
Local aCols    := oGet:aCols
Local N        := oGet:nAt

Local lRet     := .T.
Local lDeleted := aCols[N,Len(aCols[N])]

//Caso linha deletada, não abre F4, senao, verifica se a linha esta preenchida corretamente.
lRet := IIf(lDeleted,.F.,CNABLinOK())

Return lRet