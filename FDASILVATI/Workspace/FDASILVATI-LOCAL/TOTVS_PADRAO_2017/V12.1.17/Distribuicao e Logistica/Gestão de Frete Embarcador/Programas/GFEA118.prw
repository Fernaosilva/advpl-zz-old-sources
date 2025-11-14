#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "XMLXFUN.CH"
#include "FILEIO.CH"
 
#DEFINE DIRXML  "XMLNFE\"
#DEFINE DIRALER "NEW\"
#DEFINE DIRLIDO "OLD\"
#DEFINE DIRERRO "ERR\"
#DEFINE TOTVS_COLAB_ONDEMAND 3100
#DEFINE SB2 Replicate(' ', 2)
#DEFINE SB4 Replicate(' ', 4)
#DEFINE SB6 Replicate(' ', 6)
#DEFINE SB8 Replicate(' ', 8)
#DEFINE SB15 Replicate(' ', 15)

Static __lCpoSr := Nil
Static s_INTTMS	:= SuperGetMv("MV_INTTMS", .F., .F.)

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA118

Importação do Documento de Frete  através do Totvs Colaboração

@author Felipe rafael mendes
@since 23/06/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEA118()
	Private oBrowse115

	oBrowse115 := FWMarkBrowse():New()
	oBrowse115:SetAlias("GXG")
	oBrowse115:SetMenuDef("GFEA118")
	oBrowse115:SetFieldMark("GXG_MARKBR")
	oBrowse115:SetDescription( "Recebimento de Documento de Frete")		// "Recebimento de Documento de Frete"
	oBrowse115:SetAllMark({|| GFEA118MARK()})

	oBrowse115:SetFilterDefault("GXG_ORIGEM == '2'")

	oBrowse115:AddLegend("GXG_EDISIT == '1'", "BLUE"   	, "Importado" )          // "Importado"
	oBrowse115:AddLegend("GXG_EDISIT == '2'", "YELLOW"	, "Importado com erro" )// "Criado"
	oBrowse115:AddLegend("GXG_EDISIT == '3'", "RED"    	, "Rejeitado" )          // "Rejeitado"
	oBrowse115:AddLegend("GXG_EDISIT == '4'", "GREEN"	, "Processado" )         // "Modificado"
	oBrowse115:AddLegend("GXG_EDISIT == '5'", "BLACK"	, "Erro Impeditivo" )

	oBrowse115:Activate()

Return(Nil)


//-------------------------------/*//*/--------------------------------//
//-------------------------------------------------------
//	MenuDef
//-------------------------------------------------------
Static Function MenuDef()
	Local aRotina := {}
	ADD OPTION aRotina TITLE "Pesquisar"    	  	ACTION "AxPesqui"            	OPERATION 1 ACCESS 0 	// "Pesquisar"
	ADD OPTION aRotina TITLE "Visualizar" 			ACTION "VIEWDEF.GFEA118" 		OPERATION 2 ACCESS 0 	// "Visualizar"
	ADD OPTION aRotina TITLE "Importar"			ACTION "GFEA118IMP()"      		OPERATION 3 ACCESS 0 	// "Importar"
	ADD OPTION aRotina TITLE "Alterar" 			ACTION "VIEWDEF.GFEA118" 		OPERATION 4 ACCESS 0 	// "Alterar"
	ADD OPTION aRotina TITLE "Processar"			ACTION "GFEA115PRO('3')"    	OPERATION 4 ACCESS 0 	// "Processar"
	ADD OPTION aRotina TITLE "Excluir" 			ACTION "VIEWDEF.GFEA118" 		OPERATION 5 ACCESS 0 	// "Excluir"
	ADD OPTION aRotina TITLE "Exc. Selecionados"	ACTION "GFEA118EXC()"        	OPERATION 5 ACCESS 0 	// "Excluir Todos"
	ADD OPTION aRotina TITLE "Selecionar todos"	ACTION "GFEA118MKT()"        	OPERATION 5 ACCESS 0 	// "Selecionar todos"
	ADD OPTION aRotina TITLE "Imprimir"			ACTION "VIEWDEF.GFEA118" 		OPERATION 8 ACCESS 0		// "Imprimir"
Return aRotina
//-------------------------------------------------------
//Função ModelDef
//-------------------------------------------------------
Static Function ModelDef()
	Local oModel
	Local oStructGXG := FWFormStruct(1,"GXG")
	Local oStructGXH := FWFormStruct(1,"GXH")

	oStructGXH:SetProperty("GXH_NRIMP", MODEL_FIELD_INIT, {|a,b,c| FWInitCpo(a,b,c),lRetorno:= GXG->GXG_NRIMP,FWCloseCpo(a,b,c,.t.),lRetorno } )
	oModel := MPFormModel():New("GFEA118", /*bPre*/,/*{ |oX| GFEA115PS( oX ) }*//*bPost*/, /*bCommit*/, /*bCancel*/)
	oModel:AddFields("GFEA118_GXG", Nil, oStructGXG,/*bPre*/,/*bPost*/,/*bLoad*/)
	oModel:AddGrid("GFEA118_GXH","GFEA118_GXG",oStructGXH,/*bLinePre*/,/*{ | oX | GFE103BW( oX ) }*/,/*bLinePost*/,/*bPre*/,/*bPost*/,/*bLoad*/)
	oModel:SetRelation("GFEA118_GXH",{{"GXH_FILIAL",'GXG_FILIAL'},{"GXH_NRIMP","GXG_NRIMP"}},"GXH_NRIMP+GXH_SEQ")
	oModel:GetModel("GFEA118_GXH"):SetDelAllLine(.T.)
	oModel:SetOptional("GFEA118_GXH", .T. )

Return oModel

//-------------------------------------------------------
//Função ViewDef
//-------------------------------------------------------
Static Function ViewDef()
	Local oModel := FWLoadModel("GFEA118")
	Local oView
	Local oStructGXG := FWFormStruct(2,"GXG")
	Local oStructGXH := FWFormStruct(2,"GXH")

	oStructGXG:SetProperty( "GXG_ALTER"  , MVC_VIEW_CANCHANGE ,.F.)
	oStructGXG:SetProperty( "GXG_ACAO"   , MVC_VIEW_CANCHANGE ,.F.)
	oStructGXG:RemoveField("GXG_MARKBR")
	oStructGXH:RemoveField("GXH_CNPJEM")

	oView := FWFormView():New()
	oView:SetModel(oModel)

	oView:AddField( "GFEA118_GXG" , oStructGXG )
	oView:AddGrid( "GFEA118_GXH" , oStructGXH )

	oView:CreateHorizontalBox( "MASTER" , 55 )
	oView:CreateHorizontalBox( "DETAIL" , 45 )

	oView:CreateFolder("IDFOLDER","DETAIL")
	oView:AddSheet("IDFOLDER","IDSHEET01","Doc Carga")

	oView:CreateHorizontalBox( "DETAILFAI"  , 100,,,"IDFOLDER","IDSHEET01" )
	oStructGXH:RemoveField("GXH_NRIMP")

	oView:AddIncrementField("GFEA118_GXH","GXH_SEQ")

	oView:SetOwnerView( "GFEA118_GXG" , "MASTER" )
	oView:SetOwnerView( "GFEA118_GXH" , "DETAILFAI" )

	oView:SetCloseOnOk({|| GFEA118PS(oModel, oView)})
	oView:AddUserButton( 'Consultar Doc Frete', 'MAGIC_BMP', {|oModel| GFEA118GW3(FwFldGet("GXG_CTE"))} )
Return oView
//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA115PS
Rotina de Pos validação
Uso Geral.

@author Felipe Rafael Mendes
@since 22/06/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GFEA118PS(oModel, oView)
	Local nOpc := (oModel:GetOperation())

	If nOpc == MODEL_OPERATION_UPDATE .And. oView:lModify
		RecLock("GXG",.F.)
			GXG->GXG_ALTER := "1"
		MsUnlock("GXG")
	EndIf

Return .F.

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA118EXC
Eliminação dos registros importados selecionados

@author Israel A. Possoli
@since 26/06/12
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEA118EXC()
	If !MsgYesNo("Excluir os registros importados selecionados?")
		Return Nil
	EndIf

	dbSelectArea("GXG")
	dbGoTop()
	While !GXG->( EOF() )
		If oBrowse115:IsMark(oBrowse115:Mark())
			GFEA118DEL()//Excluí gxg posicionado
		EndIf
		GXG->( dbSkip() )
	EndDo
Return

Function GFEA118DEL()
	dbSelectArea("GXH")
	dbSeek(GXG->GXG_FILIAL + GXG->GXG_NRIMP)
	While !GXH->( EOF() ) .AND.;
		GXH->GXH_FILIAL = GXG->GXG_FILIAL .AND. ;
		GXH->GXH_NRIMP  = GXG->GXG_NRIMP
		RecLock("GXH", .F.)
		dbDelete()
		MsUnlock("GXH")

		dbSelectArea("GXH")
		dbSkip()
	EndDo

	dbSelectArea("GXG")
	RecLock("GXG", .F.)
	dbDelete()
	MsUnlock("GXG")
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA118IMP

Chamada para importação

@author Ana Claudia da Silva
@since 30/09/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEA118IMP()

	If IsBlind()
		GFEA1181P1()
	Else
		Processa({|| GFEA1181P1()},"Importando arquivos", "")
	EndIf
Return .T.
//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA1181P1

Verica o caminho que esta sendo importado, e se é um arquivo nao valido
coloca o nome do arquivo num relatório de erro ao final da importação

@author Ana Claudia da Silva
@since 30/09/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GFEA1181P1()
	Local cXMLDir

	//TC 2.0
	Local lTC20 		:= GA118TC20() //Indica se Totvs Colaboração 2.0
	Local cDir20
	Local cDirLido20

	Local nCont
	Local aProc		:= {} , aErros := {}

	Private GFEResult	:= GFEViewProc():New()
	Private lImportaCte	:= .F.

	/*Verifica se é Totvs Colaboração 1.0 ou 2.0
	  Para TC 1.0 haverá diretórios de arquivos, lidos, e de erro.
	  Para TC 2.0 haverá diretórios de arquivos, e lidos.*/
	If lTC20
		//Verifica se a empresa tem licença pro TC 2.0
		If ((!FindFunction("FWLSEnable") .Or. !FWLSEnable(TOTVS_COLAB_ONDEMAND)) .And. !FwEmpTeste())
			Help( ,, 'HELP',, "Ambiente não licenciado para o modelo TOTVS Colaboração 2.0.", 1, 0,)
			Return
		EndIf

  		cDir20		:= GFEA118Bar(AllTrim(GetNewPar("MV_NGINN","\NeoGrid\IN\")))
    	cDirLido20	:= GFEA118Bar(AllTrim(GetNewPar("MV_NGLIDOS","\NeoGrid\LIDOS\")))

		If !GA118CrDir(cDir20)
 			Return
		EndIf
		If !GA118CrDir(cDirLido20)
 			Return
		EndIf

		aDirImpor := DIRECTORY(AllTrim(cDir20) + "214*.XML" ) //somente arquivos de recebimento de CTe
		aDirCanc  := DIRECTORY(AllTrim(cDir20) + "384*.XML" ) //somente arquivos de cancelamento de CTe por evento
		For nCont := 1 to Len(aDirCanc)
			AADD(aDirImpor, aDirCanc[nCont])
		Next aDirImpor

		If Len(aDirImpor) < 1
			Help( ,, 'HELP',, "Não foram encontrados arquivos XML válidos no diretório " + cDir20 + ".", 1, 0,)
			Return
		EndIf
	Else
		//Verifica e cria, se necessário, a estrutura de diretórios
		cXMLDir := GFEA118Bar(AllTrim(SuperGetMv("MV_XMLDIR", .F., "")))

		If Empty(cXMLDir)
			Help( ,, 'HELP',, "Não foi especificado um diretório para importação no parâmetro " + cParDir + ".",1,0)
			Return
		Else
			If !GA118CrDir(cXMLDIR)
	 			Return
			EndIf
			If !GA118CrDir(cXMLDIR + DIRLIDO)
				Return
			EndIf
			If !GA118CrDir(cXMLDIR + DIRERRO)
				Return
			EndIf
		EndIf

		aDirImpor := DIRECTORY(Alltrim(cXMLDir) + "*.XML" )
		If Len(aDirImpor) < 1
			Help( ,, 'HELP',, "Não foram encontrados arquivos XML no diretório " + cXMLDir + ".", 1, 0,)
			Return
		Endif
	EndIf

	If !IsBlind()
		ProcRegua(0)
	EndIf

	For nCont := 1 to Len(aDirImpor)
		If (lTC20, cXMLArq := cDir20 + aDirImpor[nCont][1], cXMLArq := cXMLDIR + aDirImpor[nCont][1])

		//Quando a tabela GXG for compartilhada o programa rodará normalmente.
		//Quando a tabela GXG for Exclusiva só será feita a importação dos arquivos que forem da
		//filial corrente, os arquivos que não forem da filial corrente não serão alterados.
		//Para TC 2.0:
		//Quando executado via GFEA118, o arquivo deverá existir. Assim, o GFEA118 moverá o arquivo para pasta lidos.
		//Quando executado via ComXCol, o Job ColAutoRead "consome" o arquivo, criando um registro na
		//tabela CKO, e move o arquivo para pasta lidos. O Job SchdComCol fará a leitura dos registros dessa tabela,
		//para então chamar o GFEA118, que não irá mover o arquivo, apenas criar os registros GXG e GXH.

		//Só retornará falso quando o arquivo for inválido
		If !GFEA118CHA(cXMLArq,@aProc,@aErros)
			If lTC20
				GA118MoveFile(cXMLArq, cDirLido20 + aDirImpor[nCont][1])
			Else
				GA118MoveFile(cXMLArq, cXMLDIR + DIRERRO + aDirImpor[nCont][1])
			EndIf
		EndIf

		If !IsBlind()
			IncProc(aDirImpor[nCont][1])
		EndIf
	Next nCont

	If SuperGetMV('MV_IMPPRO',,'1') == '2'
		GFEA115PRO()
	EndIf

	If Len(cXMLArq) > 0 .And. !lImportaCte
		MsgInfo("Não foram encontrados arquivos para a filial corrente. Para importar"+;
		" arquivos de todas as filiais altere o modo de acesso de filiais das tabelas GXG e GXH para compartilhado.")
	EndIf

	If !IsBlind() .And. !Empty(aErros)
		For nCont := 1 To Len(aErros)
			GFEResult:AddErro("Arquivo: " + aErros[nCont][1] + CRLF + aErros[nCont][2])
			GFEResult:AddErro(Replicate("-",50) + CRLF)
		Next nCont

		GFEResult:AddErro("Ocorreram erros na importação de um ou mais arquivos. Possíveis motivos:" + CRLF + "- Erros nos arquivos XML;" + CRLF + "- Arquivos incompatíveis com o formato XML;" + CRLF + "- Chave de CTE já importada/processada." + CRLF)
		GFEResult:Show("Importação de arquivos Ct-e", "Arquivos", "Erros", "Clique no botão 'Erros' para mais detalhes.")
	EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA118CHA

Verifica o caminho que está sendo importado, verifica se é valido ou nao se
for continua o processo se nao vai para lista de arquivos com erro.

@param cXMLFile caminho do arquivo que esta sendo importado
@param aErros  armazena o caminho dos aquivos com erro
@param aProc   array para guardar os arquivos processados (M-Mess)

@author Ana Claudia da Silva
@since 30/09/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEA118CHA(cXMLFile,aProc,aErros)
	Local cError   	:= ""
	Local cWarning 	:= ""
	Local nHandle 	:= 0
	Local lRet			:= .T.
	Default aProc   	:= {}
	Default aErros  	:= {}
	Private oXML 		:= NIL
	Private cBuffer 	:= ''
	Private nSize

	nHandle := FOpen(cXMLFile,FO_READ+FO_SHARED) //Parametros: Arquivo, Leitura - Escrita, Servidor
	If nHandle < 0
		Return .F.
	EndIf

	nSize := FSeek(nHandle,FS_SET,FS_END)
	FSeek(nHandle,0)
	FRead(nHandle,@cBuffer,nSize)

	oXML  := XmlParser( cBuffer , "_", @cError, @cWarning)
	FClose(nHandle)
	nHandle   := -1

	If ValType(oXML)=="O"
		If ValType(XmlChildEx(oXML,"_CTEPROC")) == "O" //-- Arquivo de RETORNO de Nota de transporte
			GFEA118XML(cXMLFile,@aProc,@aErros,oXML:_CTeProc:_Cte,.F.,oXML:_CTeProc:_ProtCte)
		ElseIf ValType(XmlChildEx(oXML,"_ENVICTE")) == "O" //-- Arquivo de Evento Cte
			GFEA118XML(cXMLFile,@aProc,@aErros,oXML:_enviCTe:_Cte,.F.)
		ElseIf ValType(XmlChildEx(oXML,"_CTE")) == "O" //-- Arquivo de REMESSA de Nota de transporte
			GFEA118XML(cXMLFile,@aProc,@aErros,oXML:_Cte,.F.)
		ElseIf ValType(XmlChildEx(oXML,"_PROCEVENTOCTE")) == "O" //-- Arquivo de RETORNO de Evento Cte/Cancelamento
			GFEA118XML(cXMLFile,@aProc,@aErros,oXML:_procEventoCTe,.F.)
		Else
			If cError = ''
				cError := 'Arquivo com tag principal inválida.'
			EndIf

			aAdd(aErros,{cXMLFile,"Erro >> Arquivo: " + cError + CHR(13)+CHR(10), ""})
			lRet := .F.
		EndIf
	EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA118XML

Validações do arquivo Cte

@param cXMLFile caminho do arquivo que esta sendo importado
@param aErros  armazena o caminho dos aquivos com erro
@param aProc   array para guardar os arquivos processados (M-Mess)
@param oXml: Objeto XML do CTE
@param lTotvsColab: se a chamada da função vem do COMXCOL (importação via TSS/Totvs Colaboração)


@author Ana Claudia da Silva
@since 30/09/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEA118XML(cXMLFile,aProc,aErros, oXML, lTotvsColab, oProtCte)
	Local aGXG            := Array(37)
	Local aGXH            := {}
	Local aGUT				 := Array(2)
	Local nCont, cFilEmit, cFilVal := ''
	Local nCountZerosNF   := 0
	Local lNrDf           := .F.
	Local nX              := 0
	Local nNF             := 0
	Local oInfNFE         // Tag infNFe
	Local oInfNF          // Tag infNF
	Local oinfOutros      // Tag infOutros
	Local aVldNF          := {} // Hierarquia de validação da tag NF
	Local cComp           := ""
	Local aTemp           := {}
	Local cChaveRel       := ""
	Local aOriDoc         := {'','',.F.} // Uso da substituição cte
	Local cCgcRem         := ""
	Local lApuIcm         := .F.
	Local nPossuiIcms     := 0
	Local dvlIcmsTRet     := 0
	Local dvCred          := ""
	Local codCidIni       := 0
	Local codCidFim       := 0
	Local aRetICMS        := Array(4)
	Local cVTPrest        := ''
	Local cVRec           := ''
	Local nVlTaxas        := 0
	Local cToma           := ""
	Local cCliDes         := ''
	Local cCliIdFed       := ''
	Local cCliDesFed      := ''
	Local lFindGW1
	Local lGravaGXG		 := .T.
	Local cEmi
	Local cLock
	Local cLockTime
	Local cQuery          := ""

	Local cDoc := ""
	Local cSerie := ""
	Local cObs := ""
	Local lTC20 			:= GA118TC20() //Indica se Totvs Colaboração 2.0

	Local lRetFuncao     := .T. //retorno desta função.
	Local lMoveArq	 	:= .T. //indica se deverá ser feita movimentação (cópia/exclusão) do arquivo.
	Local lProcArq		:= .T. //indica se deve continuar o processamento do arquivo. Serve para, mesmo após processar o arquivo, gravar logs e eliminar variáveis da memória
	Local lCteOutFil		:= .F. //indica se CTe é de outra filial.
	Local cUFOrigem      := "" 
	Local aRetDocTrechoPago[2]
	Local xMotivo

	Local nTipoXML
	Local lRetEdiSit := .T.
	Local lProtInv := .T.
	Local cStat
	Local cMV_GFEVPRT 	:= SuperGetMV('MV_GFEVPRT',,'1')
	Local lRetDocEnc	:= .F.
	Private cTpCte			:= ""
	Default lTotvsColab		:= .T. // Parametro não é informado passado na chamada pela função COMXCOL (Materiais)

	Default aProc				:= {}
	Default aErros			:= {}
	Private cMsgPreVal		:= ''
	Private cMsgAux
	Private oCTe
	Private cDIROK
	Private cDirDest

	Private GFELog118		:= GFELog():New("gfea118", "CTe Importação", SuperGetMV('MV_GFEEDIL',,'1'))

	oCTe  :=  oXML

	GFELog118:Add('HORA         MENSAGEM')
	GFELog118:Add(Replicate('-', 12) + ' ' + Replicate('-',107))
		
	cLock := 'GFEA118_' + GA118ExtDirOrFileName(cXMLFile,2) //inclui GFEA118_ para evitar uma possível concorrência com outros programas

	//Inclui semáforo para evitar de um arquivo ser importado mais de uma vez por processos executados em paralelo.
	If LockByName(cLock, .F., .F.)
		GFELog118:Add(GFENOW(.F.,,,':','.') + ' - Criação de semáforo para o arquivo ' + AllTrim(GA118ExtDirOrFileName(cXMLFile,2)) + '.')
	Else
		//1 de 2 pontos desta função em que o log é encerrado e retorna sem continuar até o fim da função.
		GFELog118:Add(GFENOW(.F.,,,':','.') + ' - Arquivo ' + AllTrim(GA118ExtDirOrFileName(cXMLFile,2)) + ' já está sendo importado.')
		GFELog118:EndLog()
		Return .F.
	EndIf

	//Inclusa esta verificação pois há casos, quando processado via schedule/ComXCol, em que duas threads importam
	//o mesmo arquivo com uma pequena diferença de tempo. Mesmo após a primeira gravar o registro e remover o 
	//semáforo, a segunda cria o semáforo mas não enxerga o registro na tabela GXG criado pela primeira.
	//Assim, optou-se por criar mais um controle por variável global e atraso de processamento. Somente após
	//determinado tempo um arquivo importado poderá ser importado novamente.

	ClearGlbValue('GFEA118*', 10) //Limpa todas as variáveis criadas por esta rotina que foram acessadas pela última vez há mais de 10s. 
	
	cLockTime := GetGlbValue(cLock)
	If Vazio(cLockTime) .Or. Val(GFENow(.T.,,'','','')) - Val(cLockTime) > 3000
		PutGlbValue(cLock, GFENow(.T.,,'','',''))
		GFELog118:Add(GFENOW(.F.,,,':','.') + ' - Criação de variável de controle de importação para ' + AllTrim(GA118ExtDirOrFileName(cXMLFile,2)) + '.')
	Else
		//2 de 2 pontos desta função em que o log é encerrado e retorna sem continuar até o fim da função.
		GFELog118:Add(GFENOW(.F.,,,':','.') + ' - Arquivo ' + AllTrim(GA118ExtDirOrFileName(cXMLFile,2)) + ' em processo de importação.')
		GFELog118:EndLog()
		UnLockByName(cLock, .F., .F.) //Tira o lock caso contrário numa possível importação posterior ocasionará trava indevida pelo semáforo.
		Return .F.
	EndIf
	
	GFELog118:Add(GFENOW(.F.,,,':','.') + SB2 + ' - Início da importação do arquivo.')

	If ExistBlock("GFEA1183")
		// quando retornar .F. o processo deve ser abortado.
		lRetFuncao := ExecBlock("GFEA1183",.F.,.F.,{oCTE})
		If !lRetFuncao
			GFELog118:Add(GFENOW(.F.,,,':','.') + SB4 + ' - Processo cancelado por chamada específica GFEA1183. Arquivo não importado.')
			lProcArq := .F.
		EndIf
	EndIf

	//Se for Evento de transporte, desvia para o tratamento
	//Atualmente é tratado somente o tipo evento de cancelamento
	If lProcArq
		If ValType(XmlChildEx(oCTe,"_EVENTOCTE")) == "O"
			nTipoXML := 3 //Arquivo de evento de cancelamento

			If !ValidSIX("GXG","5") .Or. !ValidSIX("GW3","E")
				If !IsBlind()
					MsgInfo("Para efetuar o cancelamento do CT-e, faz-se necessário aplicação do Update U_GFE11I37")
				EndIf

				GFELog118:Add(GFENOW(.F.,,,':','.') + ' - Falta aplicação do Update U_GFE11I37. Arquivo não importado.')
				lProcArq := .F.
				lMoveArq := .F.
			EndIf

			If lProcArq
				lRetFuncao := GFEA118ANU(cXMLFile,aProc,@cMsgPreVal, oCTE, lTotvsColab,XmlValid(oCTE,{"_EVENTOCTE","_INFEVENTO"},"_TPEVENTO"))[3]
				lProcArq := .F.
			EndIf
		EndIf
	EndIf

	If lProcArq
		cTpCte := XmlValid(oCTE,{"_INFCTE","_IDE"},"_TPCTE")
		
		If ValType(oProtCte) == "O" .And. XmlChildEx(oProtCte:_INFPROT,"_CSTAT") != Nil
			cStat  := XmlValid(oProtCte,{"_INFPROT"},"_CSTAT")
		EndIf
		
		If XmlChildEx(oCTE:_INFCTE,"_COMPL") != Nil .And. XmlChildEx(oCTE:_INFCTE:_COMPL,"_XOBS") != Nil
			cObs := XmlValid(oCTE,{"_INFCTE","_COMPL"},"_XOBS")
		EndIf

		// Se for Ct-e de anulação ou substituição, desvia para o tratamento de anulação/substituição
		If cTpCte $ '2;3' .Or. (cTpCte == '0' .And. cStat == '101')
			nTipoXML := 2 //Arquivo de CTe de anulação/substituição

			If !ValidSIX("GXG","5") .Or. !ValidSIX("GW3","E")
				If !IsBlind()
					MsgInfo("Para efetuar a anulação/substituição do CT-e, faz-se necessário aplicação do Update U_GFE11I37")
				EndIf

				lProcArq := .F.
				lMoveArq := .F.
				lRetFuncao := .F.
			EndIf

			If lProcArq
				aOriDoc := GFEA118ANU(cXMLFile,aProc,@cMsgPreVal, oCTE, lTotvsColab,cTpCte,cStat)
				If cTpCte == '2' .Or. (cTpCte == '0' .And. cStat == '101')
					lProcArq := .F.
					lRetFuncao := aOriDoc[3]
				EndIf
			EndIf
		EndIf
	EndIf

	If lProcArq
		nTipoXML := 1 //Arquivo de CTe normal

		GFELog118:Add(GFENOW(.F.,,,':','.') + SB4 + ' - Início da validação do conteúdo do arquivo.')

		//
		// Verificação para manter compatibilidade das versões.
		// Hierarquia das tags infNFe e infNF mudou na versão 2.0 do CT-e
		//
		If oCTe:_INFCTE:_VERSAO:TEXT >= "2.00"
			// Tag _INFCTENORM não existe em arquivos Ct-e de copmlemento de valores e anulação de valores
			If cTpCte $ "0;3"
     			oInfDoc := XmlChildEx(oCTe:_INFCTE:_INFCTENORM, "_INFDOC")
				If (oInfDoc != nil)
					oInfNFE		:= oCTe:_INFCTE:_INFCTENORM:_INFDOC
					oInfNF		:= oCTe:_INFCTE:_INFCTENORM:_INFDOC
					oinfOutros := oCTe:_INFCTE:_INFCTENORM:_INFDOC
				Else
					cMsgPreVal += "- "+"O arquivo CT-e importado não é válido."+CRLF
					cMsgPreVal += "- "+"A tag _INFDOC não foi encontrada."+CRLF
				EndIf
			EndIf

			aVldNF  := {"_INFCTE","_INFCTENORM","_INFDOC","_INFNF"}
		Else
			// Versão 1.04
			oInfNFE		:= oCTe:_INFCTE:_REM
			oInfNF		:= oCTe:_INFCTE:_REM
			oinfOutros := oCTe:_INFCTE:_REM
			aVldNF  := {"_INFCTE","_REM","_INFNF"}
		EndIf

		aGXG[2] :=  GetMv("MV_ESPDF3") //GXG->GXG_CDESP - (Especie de Documento)

		//Validação de Emissor
		If XmlValid(oCTe,{"_INFCTE","_EMIT","_CNPJ"},"TEXT",.T.)== 'CNPJ'
			cEmi := ValidEmis(11,xFilial("GU3")+XmlValid(oCTe,{"_INFCTE","_EMIT"},"_CNPJ"))
		Else
			cEmi := ValidEmis(11,xFilial("GU3")+XmlValid(oCTe,{"_INFCTE","_EMIT"},"_CPF"))
		EndIf

		If Empty(cEmi)
			If XmlValid(oCTe,{"_INFCTE","_EMIT","_CNPJ"},"TEXT",.T.)== 'CNPJ'
	  			cMsgPreVal += "- " + "Transportador não encontrado com o CNPJ: " + XmlValid(oCTe,{"_INFCTE","_EMIT"},"_CNPJ") + CRLF
	  		Else
	  			cMsgPreVal += "- " + "Transportador não encontrado com o CPF: " + XmlValid(oCTe,{"_INFCTE","_EMIT"},"_CPF") + CRLF
	  		EndIf
			aGXG[3] := ""
		Else
			aGXG[3] := cEmi  //GXG->GXG_EMISDF - (Emissor)
			If (GU3->GU3_CTE == "2" .Or. Empty(GU3->GU3_CTE)) .And. GU3->GU3_TRANSP == "1" //Emitente de transporte posicionado deve emitir CT-e
				RecLock("GU3",.F.)
				GU3->GU3_CTE := "1"
				MsUnlock("GU3")
			EndIf
		EndIf

		aGXG[4] :=  XmlValid(oCTe,{"_INFCTE","_IDE"},"_SERIE")	//GXG->GXG_SERDF - (Serie)
		aGXG[5] :=  XmlValid(oCTe,{"_INFCTE","_IDE"},"_NCT")  	//GXG->GXG_NRDF	 - (Numero do Conhecimento)

		//Nesse ponto será inclusa verificação de registro já existente nas tabelas GXG.
		//Isso para os casos de execução via schedule, em que o COLAUTOREAD lê o arquivo, grava na
		//tabela CKO e exclui o arquivo. Depois, em outro processo, o COMXCOL processa esse registro.
		//Com isso, o controle transacional que antes era feito verificando a existência do arquivo
		//não pode mais ser feito dessa forma.
		//Assim, para evitar a inclusão de registros repetidos, será feita uma busca na tabela
		//antes da inclusão.
		//Mesmo com a inclusão do semáforo, será mantida a busca pela chave.
		aGXG[33] := SubStr(oCTe:_INFCTE:_ID:TEXT,4,44)                //GXG->GXG_CTE

		dbSelectArea("GXG")
		GXG->(dbSetOrder(5))
		If GXG->(dbSeek(aGXG[33]))
			If GXG->GXG_ORIGEM == "2"
				GFELog118:Add(GFENOW(.F.,,,':','.') + SB6 + ' - Conhecimento com a chave "' + aGXG[33] + '" já foi importado. Registro: ' + GXG->GXG_NRIMP + '.')
				GFELog118:Add(SB15 + SB6 + 'Arquivo não será importado.')
				aAdd(aErros,{cXMLFile, 'Conhecimento com a chave "' + aGXG[33] + '" já foi importado. Registro: ' + GXG->GXG_NRIMP + '. Arquivo não será importado.', ""})
				lImportaCte := .T.
			Else
				GFELog118:Add(GFENOW(.F.,,,':','.') + SB6 + ' - Conhecimento com a chave "' + aGXG[33] + '" já foi importado via EDI através do programa "Importar Conemb". Registro: ' + GXG->GXG_NRIMP + '.')
				GFELog118:Add(SB15 + SB6 + 'Arquivo não será importado.')
				aAdd(aErros,{cXMLFile, 'Conhecimento com a chave "' + aGXG[33] + '" já foi importado via EDI através do programa "Importar Conemb". Registro: ' + GXG->GXG_NRIMP + '. Arquivo não será importado.', ""})
				lImportaCte := .T.
			EndIf
		Else

			//(Data da Emissão) - Formato CTe AAAA-MM-DDTHH:MM:DD
			dDtEmis := StoD( SUBSTRING(XmlValid(oCTe,{"_INFCTE","_IDE"},"_DHEMI"),1,4) + ;
						SUBSTRING(XmlValid(oCTe,{"_INFCTE","_IDE"},"_DHEMI"),6,2) + ;
						SUBSTRING(XmlValid(oCTe,{"_INFCTE","_IDE"},"_DHEMI"),9,2) )
			aGXG[6] := dDtEmis	//GXG->GXG_DTEMIS

			//Validação do Remetente e Destinatário
			If XmlValid(oCTe,{"_INFCTE","_REM","_CNPJ"},"TEXT",.T.) == 'CNPJ'
				aGXG[7] := POSICIONE("GU3",11,xFilial("GU3")+XmlValid(oCTe,{"_INFCTE","_REM"}, "_CNPJ") ,"GU3_CDEMIT")
				If Empty(aGXG[7])
					cMsgPreVal += "- " + "Remetente não encontrado com o CNPJ/CPF: " + XmlValid(oCTe,{"_INFCTE","_REM"}, "_CNPJ") + CRLF
				EndIf
			Else
				aGXG[7] := POSICIONE("GU3",11,xFilial("GU3")+XmlValid(oCTe,{"_INFCTE","_REM"}, "_CPF") ,"GU3_CDEMIT")
				If Empty(aGXG[7])
					cMsgPreVal += "- " + "Remetente não encontrado com o CNPJ/CPF: " + XmlValid(oCTe,{"_INFCTE","_REM"}, "_CPF") + CRLF
				EndIf
			EndIf

			If XmlValid(oCTe,{"_INFCTE","_DEST","_CNPJ"},"TEXT",.T.)== 'CNPJ'
				aGXG[8] := POSICIONE("GU3",11,xFilial("GU3")+XmlValid(oCTe,{"_INFCTE","_DEST"},"_CNPJ") ,"GU3_CDEMIT")
				If Empty(aGXG[8])
					cMsgPreVal += "- " + "Destinatário não encontrado com o CNPJ/CPF: " + XmlValid(oCTe,{"_INFCTE","_DEST"},"_CNPJ") + CRLF
				EndIf
			Else
				aGXG[8] := POSICIONE("GU3",11,xFilial("GU3")+XmlValid(oCTe,{"_INFCTE","_DEST"},"_CPF") ,"GU3_CDEMIT")
				If Empty(aGXG[8])
					cMsgPreVal += "- " + "Destinatário não encontrado com o CNPJ/CPF: " + XmlValid(oCTe,{"_INFCTE","_DEST"},"_CPF") + CRLF
				EndIf
			EndIf

			If cMV_GFEVPRT == '1'
				//- Verificar a existência da tag nProt. Caso não exista, gravar mensagem: "Não foi encontrado protocolo de autorização."
				If Valtype(oProtCte) != "O"
					cMsgPreVal += "- " + "Não foi encontrado protocolo de autorização." + CRLF
					aGXG[37] := '5'
				Else
					//  - Verificar a existência da tag DigestValue. Caso não exista, gravar mensagem: "Não foi encontrado chave de assinatura digital (DigestValue).";
					If XmlValid(oCTe,{"_SIGNATURE","_SIGNEDINFO","_REFERENCE"},"_DIGESTVALUE",.F.) == '' .Or. XmlValid(oCTe,{"_SIGNATURE","_SIGNEDINFO","_REFERENCE"},"_DIGESTVALUE",.F.) == Nil
						cMsgPreVal += "- " + "Não foi encontrado chave de assinatura digital (DigestValue)." + CRLF
						aGXG[37] := '5'
						lProtInv := .F.
					EndIf

					//  - Verificar a existência da tag digVal. Caso não exista, gravar mensagem: "Não foi encontrado chave de assinatura digital (digVal).";
					If XmlChildEx(oProtCte:_INFPROT,"_DIGVAL") == Nil
					//If XmlValid(oProtCte,{"_INFPROT"},"_DIGVAL",.F.) == '' .Or. XmlValid(oProtCte,{"_INFPROT"},"_DIGVAL",.F.) == Nil
						cMsgPreVal += "- " + "Não foi encontrado chave de assinatura digital (digVal)." + CRLF
						aGXG[37] := '5'
						lProtInv := .F.
					EndIf

					//  - Se ambas existirem, e forem diferentes gravar mensagem: "Chaves de assinatura digital DigestValue e digVal não podem ser diferentes.";
					If lProtInv
						If XmlValid(oCTe,{"_SIGNATURE","_SIGNEDINFO","_REFERENCE"},"_DIGESTVALUE",.F.) != XmlValid(oProtCte,{"_INFPROT"},"_DIGVAL",.F.) 
							cMsgPreVal += "- " + "Chaves de assinatura digital DigestValue e digVal não podem ser diferentes." + CRLF
							aGXG[37] := '5'
						EndIf
					EndIf
				EndIf
			EndIf

			// Além das regras padrão para tornar um CT-e com Erro Impeditivo, permitir que o cliente desenvolva regras, independente do parâmetro.
			If ExistBlock("GFEA1185")
				lRetEdiSit := ExecBlock("GFEA1185",.F.,.F.,{oCTE, oProtCte})

				If !lRetEdiSit
					cMsgPreVal += "- " + "Atribuída situação 'Erro Impeditivo' por chamada específica do GFEA1185." + CRLF
					GFELog118:Add(GFENOW(.F.,,,':','.') + " - Atribuída situação 'Erro Impeditivo' por chamada específica do GFEA1185.")
					aGXG[37] := '5'
				EndIf
			EndIf

			aGXG[10] :=  DDATABASE  	//GXG->GXG_DTENT - (Data de entrada)Data atual
			aGXG[11] :=  '' 			//GXG->GXG_CDCONS - Deixar em branco

			dbSelectArea("GU3")
			dbSetOrder(1)
			If dbSeek(XFILIAL("GU3") + cEmi)
				If GU3->GU3_APUICM == "4"
					lApuIcm := .T.
				EndIf
			EndIf

			//Tipo de Tributacao
			//1=Tributado;2=Isento/Não-tributado;3=Subs Tributária;4=Diferido;5=Reduzido;6=Outros;7=Presumido
			If XmlValid(oCTe,{"_INFCTE","_IMP","_ICMS","_ICMS00"},'',.T.) == 'ICMS00' .OR. ;
				XmlValid(oCTe,{"_INFCTE","_IMP","_ICMS","_ICMS20"},'',.T.) == 'ICMS20'       //Tributado
				aGXG[13] := '1' //GXG->GXG_TRBIMP - Tipo de Tributacao

				If XmlValid(oCTe,{"_INFCTE","_IMP","_ICMS","_ICMS00"},'',.T.) == 'ICMS00'
					aGXG[14] :=	 XmlValid(oCTe,{"_INFCTE","_IMP","_ICMS","_ICMS00"},"_VICMS")//GXG->GXG_VLIMP - Valor do Imposto
					aGXG[15] :=  XmlValid(oCTe,{"_INFCTE","_IMP","_ICMS","_ICMS00"},"_VBC")     //GXG->GXG_BASIMP - Base de Calculo Imposto
					aGXG[16] :=  XmlValid(oCTe,{"_INFCTE","_IMP","_ICMS","_ICMS00"},"_PICMS")   //GXG->GXG_PCIMP - Aliquota do Imposto
				Else
					aGXG[14] := XmlValid(oCTe,{"_INFCTE","_IMP","_ICMS","_ICMS20"},"_VICMS") //GXG->GXG_VLIMP - Valor do Imposto
					aGXG[15] := XmlValid(oCTe,{"_INFCTE","_IMP","_ICMS","_ICMS20"},"_VBC")   //GXG->GXG_BASIMP - Base de Calculo Imposto
					aGXG[16] := XmlValid(oCTe,{"_INFCTE","_IMP","_ICMS","_ICMS20"},"_PICMS") //GXG->GXG_PCIMP - Aliquota do Imposto
				EndIf
			ElseIf  XmlValid(oCTe , {"_INFCTE","_IMP","_ICMS","_ICMS40"} , '' , .T. ) == 'ICMS40'  .OR.;//Isento/Não Tributado
				XmlValid(oCTe , {"_INFCTE","_IMP","_ICMS","_ICMS41"} , '' , .T. ) == 'ICMS41'  .OR.;
				XmlValid(oCTe , {"_INFCTE","_IMP","_ICMS","_ICMS45"} , '' , .T. ) == 'ICMS45' 
				aGXG[13] := '2' 	//GXG->GXG_TRBIMP - Tipo de Tributacao
			ElseIf  XmlValid(oCTe , {"_INFCTE","_IMP","_ICMS","_ICMSSN"} , '' , .T. ) == 'ICMSSN'  //Simples Nacional
			    aGXG[13] := '6' 	//GXG->GXG_TRBIMP - Tipo de Tributacao
			    aGXG[15] := XmlValid(oCTe,{"_INFCTE","_VPREST"},"_VTPREST")			
			ElseIf XmlValid(oCTe,{"_INFCTE","_IMP","_ICMS","_ICMS51"},'',.T.) == 'ICMS51' //Diferido
				aGXG[13] := '4' 	//GXG->GXG_TRBIMP - Tipo de Tributacao
				aGXG[14] := XmlValid(oCTe,{"_INFCTE","_IMP","_ICMS","_ICMS51"},"_VICMS")  //GXG->GXG_VLIMP - Valor do Imposto
				aGXG[15] := XmlValid(oCTe,{"_INFCTE","_IMP","_ICMS","_ICMS51"},"_VBC")    //GXG->GXG_BASIMP - Base de Calculo Imposto
				aGXG[16] := XmlValid(oCTe,{"_INFCTE","_IMP","_ICMS","_ICMS51"},"_PICMS")  //GXG->GXG_PCIMP - Aliquota do Imposto
			ElseIf  XmlValid(oCTe,{"_INFCTE","_IMP","_ICMS","_ICMS60"},'',.T.) == 'ICMS60' .And. lApuIcm   //Subst. Tributaria e apuração do ICMS por parte do emitente do documento de frete igual a presumido
				aGXG[13] := '7' 	//GXG->GXG_TRBIMP - Tipo de Tributacao
				aGXG[14] := XmlValid(oCTe,{"_INFCTE","_IMP","_ICMS","_ICMS60"},"_vICMSSTRet") //GXG->GXG_VLIMP - Valor do Imposto
				aGXG[15] := XmlValid(oCTe,{"_INFCTE","_IMP","_ICMS","_ICMS60"},"_vBCSTRet")   //GXG->GXG_BASIMP - Base de Calculo Imposto
				aGXG[16] := XmlValid(oCTe,{"_INFCTE","_IMP","_ICMS","_ICMS60"},"_pICMSSTRet") //GXG->GXG_PCIMP - Aliquota do Imposto
				If aGXG[16] == '0.00' 
					codCidIni   := XmlValid(oCTe,{"_INFCTE","_IDE"},"_cMunIni")
					codCidFim   := XmlValid(oCTe,{"_INFCTE","_IDE"},"_cMunFim")
					aRetICMS := GFEFnIcms(aGXG[03], ; // Código do transportador
								aGXG[07], ; // Código do remetente
								aGXG[08],; // Código do destinatario
								codCidIni,; // Número da cidade de origem
								codCidFim,; // Número da cidade de destino
								"0", ; // Forma de utilização da mercadoria
								"0", ; // Tipo de item
								"0", ; // Classificação de frete
								"1", ; // Mercadoria é tributada de ICMS?
								"0",; //Tipo de Operação do Agrupador do Documento de Carga
								xFilial("GXG")) // Filial do cálculo - Usado no parâmetro MV_GFECRIC para as exceções das filiais que não tem direito a crédito

					
					aGXG[16] := (Transform((aRetICMS[1]), '@R 99.99'))  // Retorno do valor do percentual de ICMS 
					
					If aGXG[15] == "0.00"
					   aGXG[15] := XmlValid(oCTe,{"_INFCTE","_VPREST"},"_VTPREST")
					EndIf   
					      
					If aGXG[14] == "0.00"
						aGXG[14] := CValToChar(VAL(aGXG[15]) * VAL(aGXG[16]) / 100)
					EndIf
				Endif 
			
			ElseIf  XmlValid(oCTe,{"_INFCTE","_IMP","_ICMS","_ICMS60"},'',.T.) == 'ICMS60'   //Subst. Tributaria
				aGXG[13] := '3' 	//GXG->GXG_TRBIMP - Tipo de Tributacao
				aGXG[14] := XmlValid(oCTe,{"_INFCTE","_IMP","_ICMS","_ICMS60"},"_vICMSSTRet") //GXG->GXG_VLIMP - Valor do Imposto
				aGXG[15] := XmlValid(oCTe,{"_INFCTE","_IMP","_ICMS","_ICMS60"},"_vBCSTRet")   //GXG->GXG_BASIMP - Base de Calculo Imposto
				aGXG[16] := XmlValid(oCTe,{"_INFCTE","_IMP","_ICMS","_ICMS60"},"_pICMSSTRet") //GXG->GXG_PCIMP - Aliquota do Imposto
				If aGXG[16] == '0.00' 
					codCidIni   := XmlValid(oCTe,{"_INFCTE","_IDE"},"_cMunIni")
					codCidFim   := XmlValid(oCTe,{"_INFCTE","_IDE"},"_cMunFim")
					aRetICMS := GFEFnIcms(aGXG[03], ; // Código do transportador
								aGXG[07], ; // Código do remetente
								aGXG[08],; // Código do destinatario
								codCidIni,; // Número da cidade de origem
								codCidFim,; // Número da cidade de destino
								"0", ; // Forma de utilização da mercadoria
								"0", ; // Tipo de item
								"0", ; // Classificação de frete
								"1", ; // Mercadoria é tributada de ICMS?
								"0",; //Tipo de Operação do Agrupador do Documento de Carga
								xFilial("GXG")) // Filial do cálculo - Usado no parâmetro MV_GFECRIC para as exceções das filiais que não tem direito a crédito

					
					aGXG[16] := (Transform((aRetICMS[1]), '@R 99.99'))  // Retorno do valor do percentual de ICMS 
					If aGXG[15] == "0.00"
					   aGXG[15] := XmlValid(oCTe,{"_INFCTE","_VPREST"},"_VTPREST")
					EndIf
					If aGXG[14] == "0.00"
						aGXG[14] := CValToChar(VAL(aGXG[15]) * VAL(aGXG[16]) / 100)
					EndIf
				Endif 
			ElseIf XmlValid(oCTe,{"_INFCTE","_IMP","_ICMS","_ICMS90"},'',.T.) == 'ICMS90' //Outros
				aGXG[13] := '6' //GXG->GXG_TRBIMP - Tipo de Tributacao
				aGXG[14] := XmlValid(oCTe,{"_INFCTE","_IMP","_ICMS","_ICMS90"},"_VICMS")  //GXG->GXG_VLIMP - Valor do Imposto
				aGXG[15] := XmlValid(oCTe,{"_INFCTE","_IMP","_ICMS","_ICMS90"},"_VBC")    //GXG->GXG_BASIMP - Base de Calculo Imposto
				aGXG[16] := XmlValid(oCTe,{"_INFCTE","_IMP","_ICMS","_ICMS90"},"_PICMS")  //GXG->GXG_PCIMP - Aliquota do Imposto
			ElseIf XmlValid(oCTe,{"_INFCTE","_IMP","_ICMS","_ICMSOUTRAUF"},'',.T.) == 'ICMSOutraUF'//Outros
				aGXG[13] := '6'  //GXG->GXG_TRBIMP - Tipo de Tributacao
				aGXG[14] := XmlValid(oCte,{"_INFCTE","_IMP","_ICMS","_ICMSOUTRAUF"},"_vICMSOutraUF",.F.) //GXG->GXG_VLIMP - Valor do Imposto
				aGXG[15] := XmlValid(oCte,{"_INFCTE","_IMP","_ICMS","_ICMSOUTRAUF"},"_vBCOutraUF",  .F.) //GXG->GXG_BASIMP - Base de Calculo Imposto
				aGXG[16] := XmlValid(oCte,{"_INFCTE","_IMP","_ICMS","_ICMSOUTRAUF"},"_pICMSOutraUF",.F.) //GXG->GXG_PCIMP - Aliquota do Imposto
			EndIf

			lFindGW1 := .F.

			/******************/
			//Tratamento para transformar a tag de NF em um array, validando se é NF ou NFe ou Outros
			If !Empty(oInfNF) .And. ValType(XmlChildEx(oInfNF,"_INFNF")) $ "O/A"

					xMotivo := XmlValid(oCTe,{"_INFDOC","_INFOUTROS"}, "_NDOC")
				//Verifica as informações da nota vinculada
					
					If (XmlValid(oCTe,{"_INFDOC"}, "_INFOUTROS") # NIL .And. xMotivo == NIL)
						cMsgPreVal += "- Para nota complementar verifique a Tag _NDOC no CT-e Importado." + CRLF
					
						ElseIf ValType(XmlChildEx(oInfNF,"_INFNF")) == "O"
					XmlNode2Arr( oInfNF:_INFNF , "_INFNF" )
				EndIf

				aNF := oInfNF:_INFNF

				aGXG[18]  := XmlValid(oCTe,aVldNF,"_NPESO") //GXG->GXG_PESOR - Peso Real

				For nCont := 1 To Len(aNF)

					If XmlValid(oCTe,{"_INFCTE","_REM","_CNPJ"},"TEXT",.T.)== 'CNPJ'
						cCgcRem := XmlValid(oCTe,{"_INFCTE","_REM"}, "_CNPJ")
					Else
						cCgcRem := XmlValid(oCTe,{"_INFCTE","_REM"}, "_CPF")
					EndIf

					If XmlValid(oCTe,{"_INFCTE","_DEST","_CNPJ"},"TEXT",.T.)== 'CNPJ'
						cCgcDest := XmlValid(oCTe,{"_INFCTE","_DEST"}, "_CNPJ")
					Else
						cCgcDest := XmlValid(oCTe,{"_INFCTE","_DEST"},"_CPF")
					EndIf

					dbSelectArea("GU3")
					GU3->( dbSetOrder(11) )
					If GU3->( dbSeek(xFilial("GU3") + cCgcRem) )

						cDoc 	:= Replicate("0",nCountZerosNF) + aNF[nCont]:_NDOC:TEXT
						cSerie := PADR(Alltrim(aNF[nCont]:_SERIE:TEXT) , TamSX3("GXH_SERDC")[1],'')

						If IsInCallStack("COMXCOLImp") .OR. IsInCallStack("ImportCol")
							If !(ValidCFOP( cDoc,	; //cDoc
												 cSerie,	; //cSerie
												 cCgcRem,	; //cCliFor
												 cCgcDest,; //cCgcDest
												 "" ) )	  //NFE

								//Se a Faixa do CFOP NÃO Estiver como integra GFE
								//ou se Não Listado NÃO Estiver como Integra GFE então Retorna para integrar no ImpXML_CTe
								GFELog118:Add(GFENOW(.F.,,,':','.') + SB6 + ' - CFOP do documento de carga configurado para não integrar com GFE.')
								lProcArq := .F.
								Exit
							EndIf
						EndIf

						lNrDf := .F.

						While !GU3->(Eof()) .And. GU3->GU3_FILIAL == xFilial("GU3") .And. AllTrim(GU3->GU3_IDFED) ==  AllTrim(cCgcRem)
							If GU3->GU3_SIT == "1"
								cNumDC := CValToChar(val( aNF[nCont]:_NDOC:TEXT))
								nCountZerosNF := 0
									
								// Busca o Documento de Carga do CT-e
								// Se não encontrar, tenta procurar documentos com zeros a esquerda
								While nCountZerosNF <= 6
									cNumeroNF := Replicate("0",nCountZerosNF) + cNumDC
									aRetDocTrechoPago := BuscaDocTrechoPago("", GU3->GU3_CDEMIT, Upper(Alltrim(aNF[nCont]:_SERIE:TEXT)), AllTrim(cNumeroNF))
									If aRetDocTrechoPago[1]
										lFindGW1 := .T.
	
										aAdd(aGXH, {GW1->GW1_FILIAL,;
													Alltrim(STR(nCont)),;
													GW1->GW1_EMISDC, ;
													GW1->GW1_SERDC,;
													GW1->GW1_NRDC,;
													GW1->GW1_CDTPDC,;
													GW1->GW1_DANFE,;
													Posicione("GU3",1,xFilial("GU3")+GW1->GW1_EMISDC,"GU3_IDFED")})
	
										lNrDf := .T.
										Exit
									EndIf
	
									nCountZerosNF++
								EndDo
	
								If Len(aGXH) > 0
									Exit
								EndIf
							EndIf
							GU3->(dbSkip())
						EndDo
						
						If !lNrDf
							aAdd(aGXH, {"",;
								Alltrim(STR(nCont)),;
								"", ;
								Alltrim(aNF[nCont]:_SERIE:TEXT),;
								cValToChar(Val(cNumeroNF)),;
								"",;
								"",;
								cCgcRem/*cnpj do emissor da nota.*/})
								cMsgPreVal += "- " + "Não foi encontrado documento de carga com número " + aNF[1]:_NDOC:TEXT + " e série " + aNF[1]:_SERIE:TEXT + " ou foi encontrado mais de um documento de carga com mesmo número/série/emissor em filiais diferentes, todos com trecho não pago e motorista não informado." + CRLF
						EndIf
					EndIf
				Next nCont
				nNF := Len(aNF)
						
			ElseIf !Empty(oInfOutros) .And. ValType(XmlChildEx(oInfOutros,"_INFOUTROS")) $ "O/A"

				//Verifica as informações da nota vinculada
				If ValType(XmlChildEx(oInfOutros,"_INFOUTROS")) == "O"
					XmlNode2Arr( oInfOutros:_INFOUTROS , "_INFOUTROS" )
				EndIf

				aNF := oInfOutros:_INFOUTROS

				aGXG[18]  := XmlValid(oCTe,aVldNF,"_NPESO") //GXG->GXG_PESOR - Peso Real

				For nCont := 1 To Len(aNF)

					If XmlValid(oCTe,{"_INFCTE","_REM","_CNPJ"},"TEXT",.T.)== 'CNPJ'
						cCgcRem := XmlValid(oCTe,{"_INFCTE","_REM"}, "_CNPJ")
					Else
						cCgcRem := XmlValid(oCTe,{"_INFCTE","_REM"}, "_CPF")
					EndIf

					If XmlValid(oCTe,{"_INFCTE","_DEST","_CNPJ"},"TEXT",.T.)== 'CNPJ'
						cCgcDest := XmlValid(oCTe,{"_INFCTE","_DEST"}, "_CNPJ")
					Else
						cCgcDest := XmlValid(oCTe,{"_INFCTE","_DEST"},"_CPF")
					EndIf

					dbSelectArea("GU3")
					GU3->( dbSetOrder(11) )
					If GU3->( dbSeek(xFilial("GU3") + cCgcRem) )
								If (XmlValid(oCTe,{"_INFDOC"}, "_INFOUTROS") # NIL .And. xMotivo == NIL)
						cDoc 	:= Replicate("0",nCountZerosNF) + aNF[nCont]:_NDOC:TEXT
						cSerie := ""
								EndIf
						If IsInCallStack("COMXCOLImp") .OR. IsInCallStack("ImportCol")
							If !(ValidCFOP( cDoc,	; //cDoc
												 cSerie,	; //cSerie
												 cCgcRem,	; //cCliFor
												 cCgcDest,; //cCgcDest
												 "" ) )	  //NFE

								//Se a Faixa do CFOP NÃO Estiver como integra GFE
								//ou se Não Listado NÃO Estiver como Integra GFE então Retorna para integrar no ImpXML_CTe
								GFELog118:Add(GFENOW(.F.,,,':','.') + SB6 + ' - CFOP do documento de carga configurado para não integrar com GFE.')
								lProcArq := .F.
								Exit
							EndIf
						EndIf

						lNrDf := .F.

						While !GU3->(Eof()) .And. GU3->GU3_FILIAL == xFilial("GU3") .And. AllTrim(GU3->GU3_IDFED) ==  AllTrim(cCgcRem)
									If GU3->GU3_SIT == "1" .And. (XmlValid(oCTe,{"_INFDOC"}, "_INFOUTROS") # NIL .And. xMotivo == NIL)
								cNumDC := CValToChar(val( aNF[nCont]:_NDOC:TEXT))
								nCountZerosNF := 0
								lRetDocEnc := .F.
								// Busca o Documento de Carga do CT-e
								// Se não encontrar, tenta procurar documentos com zeros a esquerda
								While nCountZerosNF <= 6
									cNumeroNF := Replicate("0",nCountZerosNF) + cNumDC
										
									GW1->(dbSetOrder(8))
									If GW1->(dbSeek(xFilial("GW1")+cNumeroNF))
										If AllTrim(Posicione("GU3",1,xFilial("GU3")+GW1->GW1_EMISDC,"GU3_IDFED")) == AllTrim(cCgcRem)
											lRetDocEnc :=  .T.
										Endif
									Endif

									If lRetDocEnc
										lFindGW1 := .T.
	
										aAdd(aGXH, {GW1->GW1_FILIAL,;
													Alltrim(STR(nCont)),;
													GW1->GW1_EMISDC, ;
													GW1->GW1_SERDC,;
													GW1->GW1_NRDC,;
													GW1->GW1_CDTPDC,;
													GW1->GW1_DANFE,;
													Posicione("GU3",1,xFilial("GU3")+GW1->GW1_EMISDC,"GU3_IDFED")})
	
										lNrDf := .T.
										Exit
									EndIf
	
									nCountZerosNF++
								EndDo
	
								If Len(aGXH) > 0
									Exit
								EndIf
							EndIf
							GU3->(dbSkip())
						EndDo
						//Alltrim(aNF[nCont]:_SERIE:TEXT),;
								If !lNrDf .And. (XmlValid(oCTe,{"_INFDOC"}, "_INFOUTROS") # NIL .And. xMotivo == NIL)
							aAdd(aGXH, {"",;
								Alltrim(STR(nCont)),;
								"", ;
								"", ;
								cValToChar(Val(cNumeroNF)),;
								"",;
								"",;
								cCgcRem/*cnpj do emissor da nota.*/})
								cMsgPreVal += "- " + "Não foi encontrado documento de carga com número " + aNF[1]:_NDOC:TEXT + "  ou foi encontrado mais de um documento de carga com mesmo número/série/emissor em filiais diferentes, todos com trecho não pago e motorista não informado." + CRLF
						EndIf
					EndIf
				Next nCont
				nNF := Len(aNF)				
			ElseIf !Empty(oInfNFE) .And. ValType(XmlChildEx(oInfNFE,"_INFNFE")) $ "O/A"

				//Verifica as informações da nota vinculada
				If ValType(XmlChildEx(oInfNFE,"_INFNFE")) == "O"
					XmlNode2Arr( oInfNFE:_INFNFE  , "_INFNFE" )
				EndIf
				aNFe := oInfNFE:_INFNFE

				cDoc 	:= ""
				cSerie := ""

				If IsInCallStack("COMXCOLImp") .OR. IsInCallStack("ImportCol")
					If !( ValidCFOP( cDoc,			; // cDoc
										 cSerie,			; // cSerie
										 '',				; // cCliFor
										 '',				; // cCgcDest
										 aNFe[1]:_CHAVE:TEXT ) )// Chave NFE
						//Se a Faixa do CFOP NÃO Estiver como integra GFE
						//ou se Não Listado NÃO Estiver como Integra GFE então Retorna para integrar no ImpXML_CTe
						GFELog118:Add(GFENOW(.F.,,,':','.') + SB6 + ' - CFOP do documento de carga configurado para não integrar com GFE.')
						lProcArq := .F.
					EndIf
				EndIf

				If lProcArq
					For nCont := 1 To Len(aNFe)
						aRetDocTrechoPago := BuscaDocTrechoPago(aNFe[nCont]:_CHAVE:TEXT)

						If aRetDocTrechoPago[1]
							lFindGW1 := .T.

							aTemp := Array(8)
							aTemp[1] := GW1->GW1_FILIAL		//GXH_FILIAL
							aTemp[2] := nCont   				//GXH_SEQ
							aTemp[3] := GW1->GW1_EMISDC		//GXH_EMISDC
							aTemp[4] := GW1->GW1_SERDC 		//GXH_SERDC
							aTemp[5] := GW1->GW1_NRDC  		//GXH_NRDC
							aTemp[6] := GW1->GW1_CDTPDC		//GXH_TPDC
							aTemp[7] := GW1->GW1_DANFE		//GXH_TPDC
							aTemp[8] := Posicione("GU3",1,xFilial("GU3")+GW1->GW1_EMISDC,"GU3_IDFED")
							aADD(aGXH, aTemp)
						Else
							aTemp 		:= Array(8)
							aTemp[7] 	:= aNFe[nCont]:_CHAVE:TEXT

							AAdd(aGXH,aTemp)
							cMsgPreVal += "- " + "Documento de carga não encontrado com a chave da NFe: " + aNFe[nCont]:_CHAVE:TEXT + CRLF
						EndIf
					Next nCont

					nNF := Len(aNFe)
				EndIf
			Else
				//Verifica se o tipo do CTe for complementar
				If cTpCte == "1"

					If oCTe:_INFCTE:_VERSAO:TEXT < "3.00"
						cChaveRel := XmlValid(oCTe,{'_INFCTE','_INFCTECOMP'},'_CHAVE')
					Else
						cChaveRel := XmlValid(oCTe,{'_INFCTE','_INFCTECOMP'},'_CHCTE')
					EndIf
					//Ler o DC a partir do conhecimento normal.
					dbSelectArea("GW3")
					GW3->(dbSetOrder(14))
					If dbSeek(cChaveRel)
						aOriDoc[1] := GW3->GW3_SERDF 
						aOriDoc[2] := GW3->GW3_NRDF
						aOriDoc[3] := .T. 						
						dbSelectArea("GW4")
						GW4->(dbSetOrder(1))
						If GW4->(dbSeek(GW3->(GW3_FILIAL+GW3_EMISDF+GW3_CDESP+GW3_SERDF+GW3_NRDF)))
							dbSelectArea("GW1")
							GW1->(dbSetOrder(1))
							If GW1->(dbSeek(GW4->(GW4_FILIAL+GW4_TPDC+GW4_EMISDC+GW4_SERDC+GW4_NRDC)))
								lFindGW1 := .T.
							EndIf
						EndIf
					EndIf

					// Se não encontrar nos documentos de frete busca na GXG
					If !lFindGW1
						If Len(aGXH) == 0 .And. ValidSIX("GXG", "5")
							dbSelectArea("GXG")
							GXG->(dbSetOrder(5))
							If GXG->(dbSeek(cChaveRel))
								aOriDoc[1] := GXG->GXG_SERDF 
								aOriDoc[2] := GXG->GXG_NRDF
								aOriDoc[3] := .T. 						
								dbSelectArea("GXH")
								GXH->(dbSetOrder(1))
								If GXH->(dbSeek(GXG->GXG_FILIAL+GXG->GXG_NRIMP))
									dbSelectArea("GW1")
									GW1->(dbSetOrder(1))
									If GW1->(dbSeek(GXH->(GXH_FILDC+GXH_TPDC+GXH_EMISDC+GXH_SERDC+GXH_NRDC)))
										lFindGW1 := .T.
									EndIf
								EndIf
							EndIf
						EndIf
					EndIf
				EndIf
					EndIf							

			If lProcArq
				// Regra de preenchimento da filial: verifica o tomador e busca o cod da filial usando o CNPJ,
				// comparando com a filial do documento de carga, já que pode haver mais de uma filial com mesmo CNPJ.
				// A partir do layout 3.00 a tag TOMA03 foi alterada para TOMA3 (retiraram o zero), por isso o tratamento abaixo.
				If oCTe:_INFCTE:_VERSAO:TEXT < "3.00" .And. XmlValid(oCTe,{"_INFCTE","_IDE","_TOMA03"},"",.T.) == 'toma03'
					cToma := oCTe:_INFCTE:_IDE:_TOMA03:_TOMA:TEXT
				ElseIf oCTe:_INFCTE:_VERSAO:TEXT >= "3.00" .And. XmlValid(oCTe,{"_INFCTE","_IDE","_TOMA3"},"",.T.) == 'toma3'
					cToma := oCTe:_INFCTE:_IDE:_TOMA3:_TOMA:TEXT
				EndIf
				If !Empty(cToma)
					If cToma == '0'              // Remetente
						cCliDes := 'Remetente'

						If XmlValid(oCTe,{"_INFCTE","_REM","_CNPJ"},"TEXT",.T.) == 'CNPJ'
							cCliIdFed := oCTe:_INFCTE:_REM:_CNPJ:TEXT
							cCliDesFed := 'CNPJ'
						Else
							cCliIdFed := oCTe:_INFCTE:_REM:_CPF:TEXT
							cCliDesFed := 'CPF'
						EndIf
					ElseIf cToma == '1'          // Expedidor
						cCliDes := 'Expedidor'

						If XmlValid(oCTe,{"_INFCTE","_EXPED","_CNPJ"},"TEXT",.T.) == 'CNPJ'
							cCliIdFed := oCTe:_INFCTE:_EXPED:_CNPJ:TEXT
							cCliDesFed := 'CNPJ'
						Else
							cCliIdFed := oCTe:_INFCTE:_EXPED:_CPF:TEXT
							cCliDesFed := 'CPF'
						EndIf
					ElseIf cToma == '2'          // Recebedor
						cCliDes := 'Recebedor'

						If XmlValid(oCTe,{"_INFCTE","_RECEB","_CNPJ"},"TEXT",.T.) == 'CNPJ'
							cCliIdFed := oCTe:_INFCTE:_RECEB:_CNPJ:TEXT
							cCliDesFed := 'CNPJ'
						Else
							cCliIdFed := oCTe:_INFCTE:_RECEB:_CPF:TEXT
							cCliDesFed := 'CPF'
						EndIf
					ElseIf cToma == '3' 			// Destinatario
						cCliDes := 'Destinatário'

						If XmlValid(oCTe,{"_INFCTE","_DEST","_CNPJ"},"TEXT",.T.) == 'CNPJ'
							cCliIdFed := oCTe:_INFCTE:_DEST:_CNPJ:TEXT
							cCliDesFed := 'CNPJ'
						Else
							cCliIdFed := oCTe:_INFCTE:_DEST:_CPF:TEXT
							cCliDesFed := 'CPF'
						EndIf
					EndIf
				Else  //Outros
					cCliDes := 'Emitente outros'

					If XmlValid(oCTe,{"_INFCTE","_IDE","_TOMA4","_CNPJ"},"TEXT",.T.) == 'CNPJ'
						cCliIdFed := oCTe:_INFCTE:_IDE:_TOMA4:_CNPJ:TEXT
						cCliDesFed := 'CNPJ'
					Else
						cCliIdFed := oCTe:_INFCTE:_IDE:_TOMA4:_CPF:TEXT
						cCliDesFed := 'CPF'
					EndIf
				EndIf

				//Validação da filial do DF contra filial do DC.
				//Se for Exclusivo, será verificado se a filial selecionada em tela possui CNPJ do tomador do DF.
				//Se for Compartilhado, não há seleção de filial em tela e todos os XML serão importados. 
				//Assim, será verificado se a filial do DC possui CNPJ do tomador do DF.
				//Caso não seja encontrado no sistema nenhum dos DC existentes no XML, não será possível validar filiais. A importação será feita, mas com erro.
				If X2MODO("GXG") == "E"
					cFilVal := cFilAnt
				Else
					If lFindGW1
						cFilVal := GW1->GW1_FILIAL
					Else
						cFilVal := ''
					EndIf
				EndIf

				cFilEmit := GFEA115BF(cCliIdFed,.F.,cFilVal)

				If s_INTTMS == .T.
					If Empty(cFilEmit)
					cFilEmit := cFilAnt
					EndIf
					cMsgAux := "- Parâmetro (MV_INTTMS) habilitado, o arquivo será importado com os dados da filial corrente: " + cFilEmit
				Endif 
								
				If Empty(cFilEmit)
					If cFilVal == ''
						cMsgPreVal += "- Tomador do Frete (" + cCliDes + ") com " + cCliDesFed + " " + cCliIdFed + " não cadastrado como filial." + CRLF
					Else
						cMsgPreVal += "- Tomador do Frete (" + cCliDes + ") com " + cCliDesFed + " " + cCliIdFed + " não possui o mesmo " + cCliDesFed + " da filial '" + cFilVal + "'." + CRLF
					EndIf

					If X2MODO("GXG") == "E"
						//Verificar se o arquivo pertence a outra filial e não excluir da pasta. Assim:
						//1-Quando for schedule e a thread da filial do arquivo for executada, o arquivo será importado.
						//2-Quando for via ERP, será importado quando for selecionada a filial correta.

						If AllTrim(GFEA115BF (cCliIdFed)) == AllTrim('')
							cMsgAux := "Tomador do Frete (" + cCliDes + ") com " + cCliDesFed + " " + cCliIdFed + " não cadastrado como filial."
							cMsgAux += CRLF + SB15 + SB6 + "Arquivo não será importado."
						Else
							cMsgAux := "Tomador do Frete (" + cCliDes + ") com " + cCliDesFed + " " + cCliIdFed + " pertence a outra empresa/filial."
							If lTotvsColab
								cMsgAux += CRLF + SB15 + SB6 + "Aguarde o processamento da empresa/filial do documento para que a importação seja efetuada."
							EndIf
							lMoveArq := .F.
							lCteOutFil := .T.
						EndIf

						cMsgPreVal += "- " + cMsgAux
						GFELog118:Add(GFENOW(.F.,,,':','.') + SB6 + ' - ' + cMsgAux)

						lGravaGXG := .F. //erro que impede a importação
					EndIf
				Else
					aGXG[1] := If(X2MODO("GW3") == "E", cFilEmit, "")
				EndIf	

				If lGravaGXG
					//Se não achar nenhuma nota, indica que são notas de compras em que haverá somente o pagamento do frete.
					//Nesse caso deverá ser permitido importar com erro, para dar entrada nas notas posteriormente.
					If !lFindGW1
								cMsgPreVal += "- Nenhuma nota fiscal do CT-e encontrada como Documento de Carga. Não foi possível fazer comparação entre filiais do Documento de Carga e Documento de Frete." + CRLF + "- Para nota complementar verifique a Tag _NDOC no CT-e Importado." + CRLF
					Else
						If X2MODO("GW3") == "E" .And. cFilEmit <> GW1->GW1_FILIAL
							cMsgPreVal += "- " + "Filiais diferentes entre Documento de Carga: '" + GW1->GW1_FILIAL + "' e Documento de Frete: '" + cFilEmit + "'." + CRLF
							If X2MODO("GXG") == "E"
									cMsgAux := "Filiais diferentes entre Documento de Carga: '" + GW1->GW1_FILIAL + "' e Documento de Frete: '" + cFilEmit + "'."
									cMsgAux += CRLF + SB15 + SB6 + "Não será importado."
									GFELog118:Add(GFENOW(.F.,,,':','.') + SB6 + ' - ' + cMsgAux)

								lGravaGXG := .F. //erro que impede a importação
							EndIf
						EndIf
					EndIf
				EndIf

				If lGravaGXG
					aGXG[9] := CteTPDF(oCTE, aGXG, aGXH)

					// Complemento de Valores / Imposto
					If Len(aGXH) == 0 .And. cTpCte == "1"
						If oCTe:_INFCTE:_VERSAO:TEXT < "3.00"
							cChaveRel := XmlValid(oCTe,{'_INFCTE','_INFCTECOMP'},'_CHAVE')
						Else
							cChaveRel := XmlValid(oCTe,{'_INFCTE','_INFCTECOMP'},'_CHCTE')
						EndIf
						nCont     := 1

						If !Empty(cChaveRel)
							// Adicionar notas do CT-e relacionados
							dbSelectArea("GW3")

							If ValidSIX("GW3", "E")
								GW3->(dbSetOrder(14))

								If GW3->( dbSeek( cChaveRel ) )
									dbSelectArea("GW4")
									GW4->(dbSetOrder(1))
									If GW4->(dbSeek(GW3->GW3_FILIAL+GW3->GW3_EMISDF+GW3->GW3_CDESP+GW3->GW3_SERDF+GW3->GW3_NRDF))
										While GW4->(!Eof()) .And. ;
											GW3->GW3_FILIAL == GW4->GW4_FILIAL .And. ;
											GW3->GW3_EMISDF == GW4->GW4_EMISDF .And. ;
											GW3->GW3_CDESP == GW4->GW4_CDESP .And. ;
											GW3->GW3_SERDF == GW4->GW4_SERDF .And. ;
											GW3->GW3_NRDF == GW4->GW4_NRDF

											aTemp := Array(8)
											aTemp[1] := GW4->GW4_FILIAL		//GXH_FILIAL
											aTemp[2] := nCont   				//GXH_SEQ
											aTemp[3] := GW4->GW4_EMISDC		//GXH_EMISDC
											aTemp[4] := GW4->GW4_SERDC 		//GXH_SERDC
											aTemp[5] := GW4->GW4_NRDC  		//GXH_NRDC
											aTemp[6] := GW4->GW4_TPDC		//GXH_TPDC
											aTemp[7] := ""
											aTemp[8] := Posicione("GU3",1,xFilial("GU3")+GW4->GW4_EMISDC,"GU3_IDFED")
											aADD(aGXH,aTemp)

											nCont++
											GW4->(dbSkip())
										EndDo
									EndIf
								EndIf
							EndIf

							// Se não encontrar nos documentos de frete busca na GXG
							If Len(aGXH) == 0 .And. ValidSIX("GXG", "5")
								dbSelectArea("GXG")
								GXG->( dbSetOrder(5) )

								If GXG->( dbSeek( cChaveRel ) )

									dbSelectArea("GXH")
									GXH->( dbSetOrder(1) )

									If GXH->(dbSeek(GXG->GXG_FILIAL+GXG->GXG_NRIMP))
										While GXH->(!Eof()) .And. ;
											GXH->GXH_FILIAL == GXG->GXG_FILIAL .And. ;
								    		GXH->GXH_NRIMP == GXG->GXG_NRIMP

											aTemp := Array(8)
											aTemp[1] := GXH->GXH_FILDC		//GXH_FILDC - Deve ser do documento e não da importação
											aTemp[2] := nCont   				//GXH_SEQ
											aTemp[3] := GXH->GXH_EMISDC		//GXH_EMISDC
											aTemp[4] := GXH->GXH_SERDC 		//GXH_SERDC
											aTemp[5] := GXH->GXH_NRDC  		//GXH_NRDC
											aTemp[6] := GXH->GXH_TPDC		//GXH_TPDC
											aTemp[7] := GXH->GXH_DANFE
											aTemp[8] := Posicione("GU3",1,xFilial("GU3")+GW4->GW4_EMISDC,"GU3_IDFED")
											aADD(aGXH,aTemp)

											nCont++
											GXH->(dbSkip())
										EndDo
									EndIf
								EndIf
							EndIf
						EndIf
					EndIf

					//
					// Validação de Emissor
					//
					If Empty(cEmi)
						If XmlValid(oCTe,{"_INFCTE","_EMIT","_CNPJ"},"TEXT",.T.)== 'CNPJ'
							cEmi := A118EMIT("1",XmlValid(oCTe,{"_INFCTE","_EMIT"},"_CNPJ"),aGXH)//ValidEmis(11,xFilial("GU3")+XmlValid(oCTe,{"_INFCTE","_EMIT"},"_CNPJ"))
						Else
							cEmi := A118EMIT("1",XmlValid(oCTe,{"_INFCTE","_EMIT"},"_CPF"),aGXH)//ValidEmis(11,xFilial("GU3")+XmlValid(oCTe,{"_INFCTE","_EMIT"},"_CPF"))
						EndIf
						EndIf
					If Empty(cEmi)
						If XmlValid(oCTe,{"_INFCTE","_EMIT","_CNPJ"},"TEXT",.T.)== 'CNPJ'
		  					cMsgPreVal += "- " + "Não foi encontrado transportador válido com o CNPJ: " + XmlValid(oCTe,{"_INFCTE","_EMIT"},"_CNPJ") + CRLF
				  		Else
		  					cMsgPreVal += "- " + "Não foi encontrado transportador válido com o CPF: " + XmlValid(oCTe,{"_INFCTE","_EMIT"},"_CPF") + CRLF
		  				EndIf
						aGXG[3] := ""
					Else
						aGXG[3] := cEmi  //GXG->GXG_EMISDF - (Emissor)
						If (GU3->GU3_CTE == "2" .Or. Empty(GU3->GU3_CTE)) .And. GU3->GU3_TRANSP == "1" //Emitente de transporte posicionado deve emitir CT-e
							RecLock("GU3",.F.)
							GU3->GU3_CTE := "1"
							MsUnlock("GU3")
						EndIf
					EndIf

					//
					// Validação do Remetente e Destinatário
					//
					aGXG[7] := A118EMIT("2","",aGXH) //GXG->GXG_CDREM
					aGXG[8] := A118EMIT("3","",aGXH) //GXG->GXG_CDDEST

					If Empty(aGXG[7]) .And. Empty(aGXG[8])
						cMsgPreVal += "- " + "Remetente e Destinatário não definidos: Doc. Carga não encontrado. " + CRLF
					EndIf

					cComp := ""

					If XmlChildEx(oCTE:_INFCTE:_VPREST,"_COMP") != Nil
						cComp := oCTe:_INFCTE:_VPREST:_COMP
					EndIf

					aGXG[19] := "0"
					aGXG[20] := "0"
					aGXG[21] := "0"
					aGXG[22] := 0
					nVlTaxas := 0

					If !Empty(cComp) .And. ValType(cComp) == "O"
						If 'FRETE PESO' == UPPER(cComp:_XNOME:TEXT)
							aGXG[19] := cComp:_VCOMP:TEXT
						ElseIf 'FRETE VALOR' ==  UPPER(cComp:_XNOME:TEXT)
							aGXG[20] := cComp:_VCOMP:TEXT
						ElseIf 'PEDAGIO' $  UPPER(cComp:_XNOME:TEXT)
							aGXG[21] := cComp:_VCOMP:TEXT
						Else
							nVlTaxas := val(cComp:_VCOMP:TEXT) + nVlTaxas
						EndIf
					ElseIf !Empty(cComp) .And. ValType(cComp) == "A"
						For nX := 1 To Len(cComp)
							If 'FRETE PESO' ==  UPPER(cComp[nX]:_XNOME:TEXT)
								aGXG[19] := cComp[nX]:_VCOMP:TEXT// XmlValid(oCTe,{"_INFCTE","_VPREST","_COMP"},"_VCOMP")    GXG->GXG_FRPESO - Frete Peso
							ElseIf  'FRETE VALOR' ==  UPPER(cComp[nX]:_XNOME:TEXT)
								aGXG[20] := cComp[nX]:_VCOMP:TEXT//XmlValid(oCTe,{"_INFCTE","_INFCTECOMP","_VPRESCOMP","_COMPCOMP"},"_VCOMP")    //GXG->GXG_FRVAL - Frete Valor
							ElseIf  'PEDAGIO' $ UPPER(cComp[nX]:_XNOME:TEXT)
								aGXG[21] := cComp[nX]:_VCOMP:TEXT//XmlValid(oCTe,{"_INFCTE","_INFCTECOMP","_VPRESCOMP","_COMPCOMP"},"_VCOMP") //GXG->GXG_PEDAG - Pegadio
							Else
								nVlTaxas := val(cComp[nX]:_VCOMP:TEXT) + nVlTaxas // XmlValid(oCTe,{"_INFCTE","_INFCTECOMP","_VPRESCOMP","_COMPCOMP"},"_VCOMP")    //GXG->GXG_TAXAS - Taxas
							EndIf
						Next nX
					EndIf

					cVTPrest := XmlValid(oCTe,{"_INFCTE","_VPREST"},"_VTPREST")
					cVRec    := XmlValid(oCTE,{"_INFCTE","_VPREST"},"_VREC")

					aGXG[22] := Str(nVlTaxas)
					aGXG[23] := IIf(QtdComp(Val(cVTPrest)) >= QtdComp(Val(cVRec)), cVTPrest, cVRec) //GXG->GXG_VLDF
					aGXG[24] := aOriDoc[1]					//GXG->GXG_ORISER
					aGXG[25] := aOriDoc[2]					//GXG->GXG_ORINR
					aGXG[26] :='I'                //GXG->GXG_ACAO	- Inclusão
					aGXG[28] :=''					//GXG->GXG_EDIMSG
					aGXG[29] :=''					//GXG->GXG_EDINRL
					aGXG[30] :=''					//GXG->GXG_EDILIN
						aGXG[31] := cXMLFile                                           //GXG->GXG_EDIARQ
					aGXG[32] := DDATABASE			//GXG->GXG_DTIMP
						//aGXG[33] := SubStr(oCTe:_INFCTE:_ID:TEXT,4,44)                //GXG->GXG_CTE
					aGXG[34] := XmlValid(oCTe,{"_INFCTE","_IDE"},"_TPCTE")
					aGXG[35] := 0
					aGXG[36] := 0

					If (aGXG[13] == '7')
						dvlIcmsTRet := XmlValid(oCTe,{"_INFCTE","_IMP","_ICMS","_ICMS60"},"_vICMSSTRet")
						If XmlChildEx(oCTE:_INFCTE:_IMP:_ICMS:_ICMS60,"_vCred") != Nil
							dvCred 	  := XmlValid(oCTe,{"_INFCTE","_IMP","_ICMS","_ICMS60"},"_vCred")
						EndIf
						aGXG[35]    := VAL(dvlIcmsTRet)-VAL(dvCred)
						codCidIni   := XmlValid(oCTe,{"_INFCTE","_IDE"},"_cMunIni")
						codCidFim   := XmlValid(oCTe,{"_INFCTE","_IDE"},"_cMunFim")

						If (VAL(dvlIcmsTRet) <> 0)
							nPossuiIcms := 1
						Else
							nPossuiIcms := 2
						EndIf

						aRetICMS := GFEFnIcms(aGXG[03], ; // Código do transportador
								        		aGXG[07], ; // Código do remetente
								        		aGXG[08],; // Código do destinatario
								        		codCidIni,; // Número da cidade de origem
								        		codCidFim,; // Número da cidade de destino
								        		"0", ; // Forma de utilização da mercadoria
							    	    		"0", ; // Tipo de item
							       	 		"0", ; // Classificação de frete
							        			CHR(nPossuiIcms), ; // Mercadoria é tributada de ICMS?
								        		"0",; //Tipo de Operação do Agrupador do Documento de Carga
								        		xFilial("GXG")) // Filial do cálculo - Usado no parâmetro MV_GFECRIC para as exceções das filiais que não tem direito a crédito

						aGXG[36] := aRetICMS[4] // Retorno do valor do percentual de ICMS
					EndIf

//-------------------------------------------------------------------------------------------------------------
// Valida Valor do pedagio na Base de calculo de ICMS						
//-------------------------------------------------------------------------------------------------------------
						
						If 	aGXG[13] $ '2;3;4;6;7' .And. ;
							(XmlValid(oCTe,{"_INFCTE","_IMP","_ICMS","_ICMS90"},"_VBC") == "0.00" .Or. ;
							 XmlValid(oCte,{"_INFCTE","_IMP","_ICMS","_ICMSOUTRAUF"},"_vBCOutraUF") == "0.00" .Or. ;
							 XmlValid(oCTe,{"_INFCTE","_IMP","_ICMS","_ICMS60"},"_vBCSTRet") == "0.00")
						   
						   codCidIni  := XmlValid(oCTe,{"_INFCTE","_IDE"},"_cMunIni")
						   cUFOrigem  := Posicione("GU7",1,xFilial("GU7")+codCidIni,"GU7_CDUF")
							
							GUT->(dbSetOrder(1))
							If GUT->(dbSeek(xFilial("GUT")+cUFOrigem))
								aGUT[1]	:= GUT->GUT_UF
								aGUT[2]	:= GUT->GUT_ICMPDG
							EndIf

							   		If 	aGUT[2] == '2'
									aGXG[15] := CValToChar(VAL(aGXG[15]) - VAL(aGXG[21]))
									aGXG[14] := CValToChar(VAL(aGXG[15]) * VAL(aGXG[16]) / 100)
								Else 
									aGXG[15] := aGXG[23]								
								EndIf
						EndIf
					//Validações***********************************************************************

					//Formatação de valores
					If !Empty(aGXG[14]) ; aGXG[14] := VAL(Transform(VAL(aGXG[14]), '@R 99999.99'))        ;EndIf
					If !Empty(aGXG[15]) ; aGXG[15] := VAL(Transform(VAL(aGXG[15]), '@R 9999999999999.99'));EndIf
					If !Empty(aGXG[16]) ; aGXG[16] := VAL(Transform(VAL(aGXG[16]), '@R 99.99'))           ;EndIf
					If !Empty(aGXG[18]) ; aGXG[18] := VAL(Transform(VAL(aGXG[18]), '@R 99999.99'))        ;EndIf
					If !Empty(aGXG[19]) ; aGXG[19] := VAL(Transform(VAL(aGXG[19]), '@R 9999999999999.99'));EndIf
					If !Empty(aGXG[20]) ; aGXG[20] := VAL(Transform(VAL(aGXG[20]), '@R 9999999999999.99'));EndIf
					If !Empty(aGXG[21]) ; aGXG[21] := VAL(Transform(VAL(aGXG[21]), '@R 9999999999999.99'));EndIf
					If !Empty(aGXG[22]) ; aGXG[22] := VAL(Transform(VAL(aGXG[22]), '@R 9999999999999.99'));EndIf
					If !Empty(aGXG[23]) ; aGXG[23] := VAL(Transform(VAL(aGXG[23]), '@R 9999999999999.99'));EndIf

					//Fim Validações***********************************************************************

					GFELog118:Add(GFENOW(.F.,,,':','.') + SB6 + ' - Início da gravação dos registros de importação.')

					lImportaCte := .T.
					RecLock("GXG",.T.)
						//(Numero da Importação) - Busca o numero sequencial
						nNRIMP := GFE118ChSq() 
						
						GXG->GXG_NRIMP  :=  nNRIMP

						If !IsBlind()
							GXG->GXG_MARKBR := oBrowse115:Mark()
						EndIf
						GXG->GXG_FILIAL :=	xFilial("GXG")
						GXG->GXG_FILDOC :=	aGXG[01]
						GXG->GXG_CDESP  :=	aGXG[02]
						GXG->GXG_EMISDF :=	aGXG[03]
						GXG->GXG_SERDF  :=	aGXG[04]
						GXG->GXG_NRDF   :=	aGXG[05]
						GXG->GXG_DTEMIS :=	aGXG[06]
						GXG->GXG_CDREM  :=	aGXG[07]
						GXG->GXG_CDDEST :=	aGXG[08]

						GXG->GXG_DTENT  :=	aGXG[10]
						GXG->GXG_CDCONS :=	aGXG[11]
						GXG->GXG_CFOP   :=	aGXG[12]
						GXG->GXG_TRBIMP :=	aGXG[13]
						GXG->GXG_VLIMP  :=	SetField(aGXG[14] ,"GXG_VLIMP" )
						GXG->GXG_BASIMP := 	SetField(aGXG[15] ,"GXG_BASIMP")
						GXG->GXG_PCIMP  :=	SetField(aGXG[16] ,"GXG_PCIMP" )
						GXG->GXG_PESOR  :=	SetField(aGXG[18] ,"GXG_PESOR" )
						GXG->GXG_FRPESO :=	SetField(aGXG[19] ,"GXG_FRPESO")
						GXG->GXG_FRVAL  :=	SetField(aGXG[20] ,"GXG_FRVAL" )
						GXG->GXG_PEDAG  :=	SetField(aGXG[21] ,"GXG_PEDAG" )
						GXG->GXG_TAXAS  :=	SetField(aGXG[22] ,"GXG_TAXAS" )
						GXG->GXG_ORISER :=	aGXG[24]
						GXG->GXG_ORINR  :=	aGXG[25]
						GXG->GXG_ACAO   :=	aGXG[26]
						GXG->GXG_EDIARQ :=	aGXG[31]
						GXG->GXG_DTIMP  :=	aGXG[32]
						GXG->GXG_CTE    :=	aGXG[33]
						GXG->GXG_TPCTE  :=	aGXG[34]
						GXG->GXG_IMPRET :=	SetField(aGXG[35] ,"GXG_IMPRET")
						GXG->GXG_PCRET  :=	SetField(aGXG[36] ,"GXG_PCRET" )
						GXG->GXG_ORIGEM :=	'2' //CT-e
						GXG->GXG_ALTER  :=	'2'
						If GFEVerCmpo({"GXG_OBS"})
							GXG->GXG_OBS :=	cObs
						EndIf

						If aGXG[09] == '2' .and. SetField(aGXG[23] ,"GXG_VLDF"  ) == 0
							GXG->GXG_TPDF  :=	'3'
							GXG->GXG_VLDF   :=	GXG->GXG_BASIMP
						Else
							GXG->GXG_TPDF  :=	aGXG[09]
							GXG->GXG_VLDF   :=	SetField(aGXG[23] ,"GXG_VLDF"  )
							EndIf

						GXG->GXG_QTDCS  := nNF
						GXG->GXG_VLCARG := SetField(CalcVlCar(), "GXG_VLCARG")
						CalcVolum()

						If (aGXG[13] == '6')	.and. empty(GXG->GXG_BASIMP)
							GXG->GXG_BASIMP := GXG->GXG_VLDF
						EndIf

						If (aGXG[13] == '3')
							GXG->GXG_IMPRET := GXG->GXG_VLIMP
						EndIf

						If !Empty(cMsgPreVal)
							GXG->GXG_EDISIT := '2'
						Else
							GXG->GXG_EDISIT := '1'
						EndIf

						If aGXG[37] == '5'
							GXG->GXG_EDISIT := '5'
						EndIf

						GXG->GXG_EDIMSG := cMsgPreVal

					MsUnlock()

			 		For nCont := 1 To Len(aGXH)
						RecLock("GXH",.T.)
							GXH->GXH_FILIAL  := xFilial("GXH")
							GXH->GXH_FILDC   := aGXH[nCont][1]
							GXH->GXH_NRIMP   := nNRIMP
							GXH->GXH_SEQ     := PADL(Alltrim(Transform(nCont, '@R 99999')),5,"0")
							GXH->GXH_EMISDC  := aGXH[nCont][3]
							GXH->GXH_SERDC   := aGXH[nCont][4]
							GXH->GXH_NRDC    := aGXH[nCont][5]
							GXH->GXH_TPDC    := aGXH[nCont][6]
							GXH->GXH_DANFE := aGXH[nCont][7]
							GXH->GXH_CNPJEM := aGXH[nCont][8]
						MsUnlock()
					Next

					If ExistBlock("GFEA1181")
						ExecBlock("GFEA1181",.F.,.F.,{oCTE})
					EndIf

					GFELog118:Add(GFENOW(.F.,,,':','.') + SB6 + ' - Fim da gravação dos registros de importação.')
				EndIf
			EndIf
		EndIf

		GFELog118:Add(GFENOW(.F.,,,':','.') + SB4 + ' - Fim da validação do conteúdo do arquivo.')

	EndIf

	//Não deve mover o arquivo quando for CTe de outra filial ou houver problemas de falta de patch etc.
	If lMoveArq
		If lTotvsColab

			GFELog118:Add(GFENOW(.F.,,,':','.') + SB4 + ' - Início da movimentação do arquivo por COMXCOL.')

			If lTC20
				//Para TC 2.0:
				//Quando executado via GFEA118, o arquivo deverá existir. Assim, o GFEA118 moverá o arquivo para pasta lidos.
				//Quando executado via ComXCol, o Job ColAutoRead "consome" o arquivo, criando um registro na
				//tabela CKO, e move o arquivo para pasta lidos. O Job SchdComCol fará a leitura dos registros dessa tabela,
				//para então chamar o GFEA118, que não irá mover o arquivo, apenas criar os registros GXG e GXH.
				//No TC 2.0, sempre move para pasta de lidos, independente de haver erro ou não.
				//Neste ponto não há necessidade de manipulação de arquivo físico.

				GFELog118:Add(GFENOW(.F.,,,':','.') + SB6 + ' - Utilizando configuração do TOTVS COLABORACAO 2.0.')
				GFELog118:Add(SB15 + SB6 + 'Não há movimentação de arquivo.')
			Else
				If ExistBlock("GFEA1182")
					cDIROK := ExecBlock("GFEA1182",.F.,.F.)
				EndIf

				GFELog118:Add(GFENOW(.F.,,,':','.') + SB6 + ' - Utilizando configuração do TOTVS COLABORACAO 1.0.')

				If !Empty(cDIROK)
					GA118MoveFile(DIRXML+DIRALER+AllTrim(cXMLFile), cDIROK+AllTrim(cXMLFile), @GFELog118)
				Else
					GA118MoveFile(DIRXML+DIRALER+AllTrim(cXMLFile), DIRXML+DIRLIDO+AllTrim(cXMLFile), @GFELog118)
				EndIf
			EndIf

			//O programa sempre vai adicionar o XML mesmo se houver erros (cMsgPreVal)
			Do Case
				Case nTipoXML = 1
					aAdd(aProc,{aGXG[05],aGXG[04],aGXG[03]})
				Case nTipoXML = 2
					If XmlValid(oCTe,{"_INFCTE","_IDE","_NCT"},'TEXT',.T.) == 'NCT'

						If XmlValid(oCTe,{"_INFCTE","_EMIT","_CNPJ"},"TEXT",.T.)== 'CNPJ'
							cEmi := ValidEmis(11,xFilial("GU3")+XmlValid(oCTe,{"_INFCTE","_EMIT"},"_CNPJ"))
						Else
							cEmi := ValidEmis(11,xFilial("GU3")+XmlValid(oCTe,{"_INFCTE","_EMIT"},"_CPF"))
						EndIf
						aGXG[3] := ""
						aAdd(aProc,{ XmlValid(oCTe,{"_INFCTE","_IDE"},"_NCT"),XmlValid(oCTe,{"_INFCTE","_IDE"},"_SERIE"),cEmi})
					EndIf
				Case nTipoXML = 3
					If XmlValid(oCTE,{"_INFEVENTO","_CHCTE"},'TEXT',.T.) == 'CHCTE'
						If XmlValid(oCTe,{"_INFEVENTO","_CNPJ"},"TEXT",.T.)== 'CNPJ'
							cEmi := ValidEmis(11,xFilial("GU3")+XmlValid(oCTe,{"_INFEVENTO"},"_CNPJ"))
						Else
							cEmi := ValidEmis(11,xFilial("GU3")+XmlValid(oCTe,{"_INFEVENTO"},"_CPF"))
						EndIf
						// Não existem informações de número e série no xml do evento de cancelamento 2.00
						// Então são usadas do documento de frete localizado ou em branco caso não encontre o DF pela chave
						If lRetFuncao
							aAdd(aProc,{GXG->GXG_NRDF,GXG->GXG_SERDF,cEmi})
						Else
							aAdd(aProc,{" "," ",cEmi})
						EndIf
					EndIf
			EndCase

			GFELog118:Add(GFENOW(.F.,,,':','.') + SB4 + ' - Fim da movimentação do arquivo.')
		Else
			GFELog118:Add(GFENOW(.F.,,,':','.') + SB4 + ' - Início da movimentação do arquivo pelo GFEA118.')

			//No TC 2.0, move para pasta de lidos se for erro ou for importado.
			If lTC20
    			cDirDest := GFEA118Bar(AllTrim(GetNewPar("MV_NGLIDOS","\NeoGrid\LIDOS\")))
    			GA118MoveFile(cXMLFile, cDirDest+GA118ExtDirOrFileName(cXMLFile,2), @GFELog118)
			Else
				cDirDest := GFEA118Bar(AllTrim(SuperGetMv("MV_XMLDIR", .F., "")))

				If Empty(cMsgPreVal)
					GA118MoveFile(cXMLFile, cDirDest+DIRLIDO+GA118ExtDirOrFileName(cXMLFile,2), @GFELog118)
				Else
					GA118MoveFile(cXMLFile, cDirDest+DIRERRO+GA118ExtDirOrFileName(cXMLFile,2), @GFELog118)
				EndIf
			EndIf

			GFELog118:Add(GFENOW(.F.,,,':','.') + SB4 + ' - Fim da movimentação do arquivo.')
		EndIf
	EndIf

	GFELog118:Add(GFENOW(.F.,,,':','.') + SB2 + ' - Fim da importação do arquivo.')

	//Elimina o registro de controle de concorrência de importação
	UnLockByName(cLock, .F., .F.)
	GFELog118:Add(GFENOW(.F.,,,':','.') + ' - Exclusão de semáforo para o arquivo.')
	//Redefine a variável de forma a atualizar a hora em que ela teve o valor atribuído.
	PutGlbValue(cLock, GFENow(.T.,,'','',''))

	If !lTotvsColab
		// Parâmetros são passados pelo programa COMXCOL, não podem ser "limpos" aqui.
		FreeObj(oCte)

		aSize( aProc, 0 )
		aProc := Nil

		aSize( aTemp, 0 )
		aTemp := Nil
	EndIf

	aSize( aGXH, 0 )
	aGXH := Nil

	aSize( aGXG, 0 )
	aGXG := Nil

 	GFELog118:EndLog()

	If !Empty(cMsgPreVal)
		//Quando for CTe de outra filial, deve setar variável para vazio de forma que o ComXCol entenda que
		//esse arquivo deverá ser reprocessado.
		If lCteOutFil .And. lTotvsColab
			aErros := {}
		Else
			AAdd(aErros, {cXMLFile, cMsgPreVal, ""})
		EndIf

		lRetFuncao := .F.
	EndIf

Return lRetFuncao

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA118ANU

Validações do arquivo Cte ou evento de cancelamento
Cria registro de exclusão

@param cXMLFile caminho do arquivo que esta sendo importado
@param aErros  armazena o caminho dos aquivos com erro
@param aProc   array para guardar os arquivos processados (M-Mess)
@param oCTE: Objeto XML do CTE
@param lTotvsColb: se a chamada da função vem do COMXCOL (importação via TSS/Totvs Colaboração)
@param cTpCte: Indicando se é cTE de anulação,substituição ou evento de cancelamento
@author Siegklenes.Beulke
@since 25/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GFEA118ANU(cXMLFile,aProc,cMsgPreVal, oCTE, lTotvsColab,cTpCte, cStat)
	Local cChaveCte
	Local cStatCanc := ""
	Local nNRIMP
	Local aOriDoc := {'','',.T.} //Possui a refêrencia do documento anulado/subtituido
	Local aAreaGXG := GXG->(GetArea())
	Local lTemReg := .F.
	Local lExcIncl := .F.
	Local aAreaGW3 := GW3->(GetArea())
	Local nCont := 1
	Local cMsg
	Local cRetEvento
	Local xMotivo 

	If cTpCte == '2' .Or. cTpCte =='3' .Or. cTpCte == "110111" .Or. (cTpCte == '0' .And. cStat == '101') // Cte de Anulação/Substituição de Valores/Cancelamento

		If cTpCte == '2' // Anulação de valores
			cChaveCte := XmlValid(oCTE,{"_INFCTE","_INFCTEANU"},"_CHCTE")
		EndIf

		If cTpCte == '3' // Substituição de valores
			cChaveCte := XmlValid(oCTE,{"_INFCTE","_INFCTENORM","_INFCTESUB"},"_CHCTE")
		EndIf

		If cTpCte == "110111" // Evento de Cancelamento
			If oCTe:_EVENTOCTE:_VERSAO:TEXT == "2.00"
				cRetEvento := '_RETEVENTO'
			ElseIf oCTe:_EVENTOCTE:_VERSAO:TEXT >= "3.00"
				cRetEvento := '_RETEVENTOCTE'
			EndIf			
			
			cStatCanc := XmlValid(oCTE, {cRetEvento,"_INFEVENTO"},"_CSTAT")
			If cStatCanc == '135' //indica que o evento de cancelamento foi autorizado
				cChaveCte := XmlValid(oCTE,{"_EVENTOCTE","_INFEVENTO"},"_CHCTE")
			Else
				xMotivo := XmlValid(oCTE, {cRetEvento,"_INFEVENTO"},"_XMOTIVO")
				aOriDoc[3] := .F.
				cMsg := 'Cancelamento não autorizado. Motivo: ' + If(xMotivo == NIL, 'Arquivo de CT-e Inválido. Verifique se a versão do leiaute do CT-e corresponde as Tags utilizadas no arquivo. ', xMotivo)
				GFELog118:Add(GFENOW(.F.,,,':','.') + SB4 + ' - ' + cMsg)
				cMsgPreVal += '- ' + cMsg
			EndIf
		EndIf

		If cTpCte == '0' .And. cStat == '101'
			cChaveCte := SubStr(oCTe:_INFCTE:_ID:TEXT,4,44)
		EndIf
		
		If aOriDoc[3] == .T.
			If !Empty(cChaveCte)//Possui uma chave Ct-e
				dbSelectArea("GW3")
				GW3->(dbSetOrder(14))//GW3_CTE
				//Encontra o documento baseado na chave, se encontrar, faz uma cópia
				//para tabela intermediária, permitindo futura eliminação
				If GW3->(dbSeek(cChaveCte))
					// Caso o CT-e Anulado,Substituído ou cancelado exista na tabela de processamento
					// e ele está pendente, excluí o regístro
					dbSelectArea("GXG")
					GXG->(dbSetOrder(5))
					If GXG->(dbSeek(cChaveCte))
						While !GXG->(Eof()) .And. AllTrim(GXG->GXG_CTE) == AllTrim(cChaveCte)
						 	If GXG->GXG_EDISIT != '4'
								lImportaCTe := .T.
								GFELog118:Add(GFENOW(.F.,,,':','.') + SB4 + ' - Cancelamento ou substituição eliminou o registro pendente de processamento')
								GFELog118:Add(SB15 + SB4 + 'com a chave "' + cChaveCte + '".')
								GFEA118DEL()
							EndIf

							//Se já encontrar registro de exclusão, não precisa criar outro registro.
							If GXG->GXG_ACAO = 'E' .And. !(GXG->GXG_EDISIT $ '2;4')
								lTemReg := .T.
							EndIf
	
							GXG->(dbSkip())
						EndDo
					EndIf

					If !lTemReg
						lImportaCte := .T.
						//Faz um cópia do documento de frete para GXG
						RecLock("GXG",.T.)
							nNRIMP := GFE118ChSq()  	//(Numero da Importação) - Busca o numero sequencial
							
							GXG->GXG_NRIMP  :=  nNRIMP

							If !IsBlind()
								GXG->GXG_MARKBR := oBrowse115:Mark()
							EndIf
							GXG->GXG_FILIAL :=	xFilial("GXG")
							GXG->GXG_FILDOC :=	GW3->GW3_FILIAL
							GXG->GXG_CDESP  :=	GW3->GW3_CDESP
							GXG->GXG_EMISDF :=	GW3->GW3_EMISDF
							GXG->GXG_SERDF  :=	GW3->GW3_SERDF
							GXG->GXG_NRDF   :=	GW3->GW3_NRDF
							GXG->GXG_DTEMIS :=	GW3->GW3_DTEMIS
							GXG->GXG_CDREM  :=	GW3->GW3_CDREM
							GXG->GXG_CDDEST :=	GW3->GW3_CDDEST
							GXG->GXG_TPDF   :=	GW3->GW3_TPDF
							GXG->GXG_DTENT  :=	GW3->GW3_DTENT
							GXG->GXG_CDCONS :=	''
							GXG->GXG_CFOP   :=	GW3->GW3_CFOP
							GXG->GXG_TRBIMP :=	GW3->GW3_TRBIMP
							GXG->GXG_VLIMP  :=	GW3->GW3_VLIMP
							GXG->GXG_BASIMP :=	GW3->GW3_BASIMP
							GXG->GXG_PCIMP  :=	GW3->GW3_PCIMP
							GXG->GXG_PESOR  :=	GW3->GW3_PESOR
							GXG->GXG_PESOC  :=	GW3->GW3_PESOC
							GXG->GXG_FRPESO :=	GW3->GW3_FRPESO
							GXG->GXG_FRVAL  :=	GW3->GW3_FRVAL
							GXG->GXG_PEDAG  :=	GW3->GW3_PEDAG
							GXG->GXG_TAXAS  :=	GW3->GW3_TAXAS
							GXG->GXG_VLDF   :=	GW3->GW3_VLDF
							GXG->GXG_ORISER :=	GW3->GW3_ORISER
							GXG->GXG_ORINR  :=	GW3->GW3_ORINR
							GXG->GXG_ACAO   :=	'E' //Exclusão
							GXG->GXG_EDISIT :=	'1' //1=Importado com sucesso,2=Importado com erros
							GXG->GXG_EDIMSG :=	"" //Mensagem informativa
							GXG->GXG_EDIARQ :=	cXMLFile
							GXG->GXG_DTIMP  :=	DDATABASE
							GXG->GXG_CTE    :=	cChaveCte

							GXG->GXG_ORIGEM :=	'2' //CT-e
							GXG->GXG_ALTER  :=	'2'

							If Len(cTpCte) == 1
								GXG->GXG_TPCTE	:= cTpCte
							ElseIf cTpCte == "110111"
								GXG->GXG_TPCTE	:= "2"
							EndIf

							GXG->GXG_QTDCS  := GW3->GW3_QTDCS
							GXG->GXG_VLCARG := GW3->GW3_VLCARG
							GXG->GXG_VOLUM	:= GW3->GW3_VOLUM
							GXG->GXG_QTVOL	:= GW3->GW3_QTVOL
						MsUnlock()
						
						If GXG->GXG_TPCTE == '3' 
						   RecLock("GW3",.F.)
						   GW3->GW3_OBS += " #infctesub# Ct-e substituído conforme arquivo " + GXG->GXG_EDIARQ + "."
						   MsUnlock()
						EndIf
						   

						aOriDoc[1] := GW3->GW3_SERDF
						aOriDoc[2] := GW3->GW3_NRDF
						dbSelectArea("GW4")
						GW4->(dbSetOrder(1))

						If GW4->(dbSeek(GW3->GW3_FILIAL+GW3->GW3_EMISDF+GW3->GW3_CDESP+GW3->GW3_SERDF+GW3->GW3_NRDF))
							While GW4->(!Eof()) .And. ;
								GW3->GW3_FILIAL	== GW4->GW4_FILIAL	.And. ;
								GW3->GW3_EMISDF	== GW4->GW4_EMISDF	.And. ;
								GW3->GW3_CDESP	== GW4->GW4_CDESP	.And. ;
								GW3->GW3_SERDF	== GW4->GW4_SERDF	.And. ;
						  		GW3->GW3_NRDF		== GW4->GW4_NRDF

								RecLock("GXH",.T.)
									GXH->GXH_NRIMP	:= nNRIMP
									GXH->GXH_FILIAL	:= GXG->GXG_FILIAL	//GXH_FILIAL
									GXH->GXH_SEQ 		:= StrZero(nCont,5)	//GXH_SEQ
									GXH->GXH_EMISDC 	:= GW4->GW4_EMISDC	//GXH_EMISDC
									GXH->GXH_SERDC	:= GW4->GW4_SERDC 	//GXH_SERDC
									GXH->GXH_NRDC		:= GW4->GW4_NRDC  	//GXH_NRDC
									GXH->GXH_TPDC		:= GW4->GW4_TPDC		//GXH_TPDC
									GXH->GXH_FILDC	:= GW4->GW4_FILIAL
									nCont++
								MsUnLock("GXH")
								GW4->(dbSkip())
							EndDo
						EndIf
					EndIf

				Else // Não encontrou documento de frete para anular/substituir ou cancelar
					dbSelectArea("GXG")
					GXG->(dbSetOrder(5))

					//Procura registro intermediário com a mesma chave
					If GXG->(dbSeek(cChaveCte))
						While !GXG->(Eof()) .And. AllTrim(GXG->GXG_CTE) == AllTrim(cChaveCte)
					 		If GXG->GXG_EDISIT != '4' .And. GXG->GXG_ACAO == 'I'
								//Elimina registro não processado de inclusão
						 		lExcIncl := .T.
								GFELog118:Add(GFENOW(.F.,,,':','.') + SB4 + ' - Cancelamento ou substituição eliminou o registro de inclusão pendente de processamento')
								GFELog118:Add(SB15 + SB4 + 'com a chave "' + cChaveCte + '".')
						 		GFEA118DEL()
						 	ElseIf GXG->GXG_EDISIT != '4' .And. GXG->GXG_ACAO == 'E'
						 		If GXG->GXG_EDISIT != '2'
						 			lTemReg := .T.
						 		Else
									//Elimina registro importado com erro de exclusão
									GFELog118:Add(GFENOW(.F.,,,':','.') + SB4 + ' - Cancelamento ou substituição eliminou o registro de exclusão pendente de processamento')
									GFELog118:Add(SB15 + SB4 + 'com a chave "' + cChaveCte + '".')
						 			GFEA118DEL()
					 			EndIf
						 	EndIf
							GXG->(dbSkip())
						EndDo
					EndIf
					If lTemReg == .F.
						//Caso não exista será criado um regristro de exclusão com a chave do Conhecimento
						//para processamento futuro
						RecLock("GXG",.T.)
							nNRIMP := GFE118ChSq() 	//(Numero da Importação) - Busca o numero sequencial
							
							GXG->GXG_NRIMP  :=  nNRIMP

							If !IsBlind()
								GXG->GXG_MARKBR := oBrowse115:Mark()
							EndIf
							GXG->GXG_FILIAL :=	xFilial("GXG")
							GXG->GXG_ACAO   :=	'E' //Exclusão
							GXG->GXG_EDISIT :=	If(lExcIncl,'4','2') //1=Importado com sucesso,2=Importado com erros,4=Processado com sucesso
							GXG->GXG_CTE    :=	cChaveCte
							If lExcIncl
								GXG->GXG_EDIMSG :=	"Não existe o documento de frete com a Chave CT-e " + cChaveCte  + "." + CRLF + "Os conhecimentos relacionados, pendentes de processamento, foram eliminados." //Mensagem informativa
							Else
								GXG->GXG_EDIMSG :=	"Não existe o documento de frete com a Chave CT-e " + cChaveCte //Mensagem informativa
							EndIf
							GXG->GXG_EDIARQ :=	cXMLFile
							GXG->GXG_DTIMP  :=	DDATABASE
							GXG->GXG_ORIGEM :=	'2' //CT-e
							GXG->GXG_ALTER  :=	'2'
						MsUnlock()
					EndIf

					lImportaCte := .T.
	
				EndIf
			Else //Deveria possuir a chave ct-e anulada
				aOriDoc[3] := .F.
				cMsgPreVal += "- Chave do CTe não encontrada no arquivo."
			EndIf
		EndIf
	EndIf

	RestArea(aAreaGXG)
	RestArea(aAreaGW3)
Return aOriDoc

//-------------------------------------------------------------------
/*/{Protheus.doc} CteTPDF
Retorna qual o tipo de documento de frete a ser atribuído ao CT-e sendo importado.

O tipo é definido utilizando uma combinação das seguintes tags do arquivo Ct-e:
- tpCte
- tpServ
- xCaracAd
- vRec

@param oCte Arquivo Ct-e

@version 1.0
/*/
//-------------------------------------------------------------------
Static Function CteTPDF(oCTE, aGXG, aGXH)
	Local cTPDF 	:= '1'
	Local cTpCte	:= ''
	Local cTpServ	:= ''
	Local cXCaracAd	:= ''
	Local cVRec		:= ''
	Local aRet 		:= {.F., ''}

	cTpCte 		:= XmlValid(oCTE,{"_INFCTE","_IDE"},"_TPCTE")
	cTpServ 	:= XmlValid(oCTE,{"_INFCTE","_IDE"},"_TPSERV")
	cVRec 		:= XmlValid(oCTE,{"_INFCTE","_VPREST"},"_VREC")

	If XmlChildEx(oCTE:_INFCTE,"_COMPL") != Nil .And. XmlChildEx(oCTE:_INFCTE:_COMPL,"_XCARACAD") != Nil
		cXCaracAd := XmlValid(oCTE,{"_INFCTE","_COMPL"},"_XCARACAD")
	EndIf

	//Ponto de entrada
	//GFEA1184 - envia objeto CTE. Recebe array[2]
	If ExistBlock("GFEA1184")
		aRet := ExecBlock("GFEA1184",.F.,.F.,{oCTE})
	EndIf

	If aRet[1] == .T.
		cTPDF := aRet[2]
	Else
		Do Case
	  		// TPDF = Devolução
	  		Case cTpCte == '0' .And. cTpServ == '0' .And. Upper(cXCaracAd) $ 'DEVOLUCAO'
	  			cTPDF := '5'
	  
	  		// TPDF = Reentrega
	  		Case cTpCte == '0' .And. cTpServ == '0' .And. AT('REENTREGA', Upper(cXCaracAd)) <> 0
	  			cTPDF := '4'
	  
	  
	  		// TPDF = Redespacho
	  		Case cTpCte == '0' .And. cTpServ $ '1;2;3;4'
	  			cTPDF := "6" // Redespacho
	  		If  cTpServ == '1'
	  			dbSelectArea("GWH")
	  			dbSetOrder(2)
	  			If !Empty(aGXH)
	  				If !Empty(aGXH[1][1])
	  					If dbSeek(aGXH[1][1]+aGXH[1][6]+aGXH[1][3]+aGXH[1][4]+aGXH[1][5])
	  						dbSelectArea("GWU")
	  						GWU->( dbSetOrder(1) )
	  						GWU->( dbSeek(GWH->GWH_FILIAL +GWH->GWH_CDTPDC+GWH->GWH_EMISDC +GWH->GWH_SERDC+GWH->GWH_NRDC))
	  						While !GWU->( Eof() ) .And. GWU->GWU_FILIAL == GWH->GWH_FILIAL .And. GWU->GWU_CDTPDC == GWH->GWH_CDTPDC .And. ;
	  						GWU->GWU_EMISDC == GWH->GWH_EMISDC .And. GWU->GWU_SERDC == GWH->GWH_SERDC .And. ;
	  						GWU->GWU_NRDC == GWH->GWH_NRDC
	  							dbSelectArea("GWF")
	  							dbSetOrder(1)
	  							If dbSeek(xFilial("GWF")+GWH->GWH_NRCALC)
	  								If AllTrim(GWU->GWU_CDTRP) == AllTrim(aGXG[03])
	  									If GWU->GWU_SEQ == "01"
	  										cTPDF := "1" // Normal
	  									Else
	  										cTPDF := "6" // Redespacho
	  									EndIf
	  									Exit
	  								EndIf
	  								DbSelectArea("GWU")
	  								GWU->( DbSkip() )
	  							EndIf
	  						EndDo
	  					EndIf
	  				Endif
	  			Endif
	  		Endif
	  
	  		//TPDF Serviço
	  		Case cTpCte $ '0;1' .And. cTpServ == '0' .And. Upper(cXCaracAd) $ 'SERVICO'
	  			cTPDF := '7'
	  
	  		// CTE COMPLEMENTAR
	  		Case cTpCte == '1'
	  			If !Empty(cVRec) .And. !Empty(aGXG[14]) .And. Val(aGXG[14]) == Val(cVRec)
	  				// TPDF = Complementar Imposto
	  				cTPDF := '3'
	  			Else
	  				// TPDF = Complementar Valor
	  				cTPDF := '2'
	  			EndIf
	  
	  		// TPDF Padrão = Normal
	  		Otherwise
	  			cTPDF := '1'
	  
	  			//Chamado TQCIIG.
	  			//Ajuste para que em casos onde o CT-e venha com Tipo de Serviço normal, porém é tratado
	  			//no GFE como um redespacho, faz a alteração do Tipo de Serviço para Redespacho.
	  			//posiciona a GW1 com base na aGXH.
	  			If !(Upper(cXCaracAd) $ 'DEVOLUCAO') .Or. !(AT('REENTREGA', Upper(cXCaracAd)) <> 0)
	  				If !Empty(aGXH)
	  					If !Empty(aGXH[1][1])
	  						dbSelectArea("GW1")
	  						GW1->( dbSetOrder(1) )
	  						If GW1->( dbSeek(aGXH[1][1]+aGXH[1][6]+aGXH[1][3]+aGXH[1][4]+aGXH[1][5]) )
	  
	  							dbSelectArea("GWU")
	  							GWU->( DbSetOrder(1) )
	  							If GWU->( DbSeek(GW1->GW1_FILIAL + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC) )
	  
	  								 While !GWU->( Eof() ) .And. GWU->GWU_FILIAL == GW1->GW1_FILIAL .And. GWU->GWU_CDTPDC == GW1->GW1_CDTPDC .And. ;
	  									  GWU->GWU_EMISDC == GW1->GW1_EMISDC .And. GWU->GWU_SERDC == GW1->GW1_SERDC .And. ;
	  									  GWU->GWU_NRDC == GW1->GW1_NRDC
	  
	  									If AllTrim(GWU->GWU_CDTRP) == AllTrim(aGXG[03])
	  										If GWU->GWU_SEQ != "01"
	  												cTPDF := "6" // Redespacho
	  											EndIf
	  											Exit
	  									EndIf
	  
	  									DbSelectArea("GWU")
	  									GWU->( DbSkip() )
	  								EndDo
	  
	  							EndIf
	  						EndIf
	  					EndIf
	  				EndIf
	  			EndIf
	  
	  	EndCase
	EndIf

Return cTPDF

//-------------------------------------------------------------------
/*/{Protheus.doc} XmlValid

Função responsavel por validar se o caminho informado corresponde a um objeto valido no xml
Caso seja, ele grava a informação TEXT do XML no campos informado

@param cXMLDir caminho do arquivo que esta sendo importado
@param oXML     Objeto   - XML
@param cChild   Caracter - Caminho para validação

@version 1.0
/*/
//-------------------------------------------------------------------
Static Function XmlValid(oTEMP,aNode,cTag,lREALNAME)
Local nCont
Private oXML := oTEMP
Default lREALNAME := .F.

	//Navega dentro do objeto XML usando a variavel aNode como base, retornando o conteudo do TEXT ou o
	For nCont := 1 to Len(aNode)

		If ValType( XmlChildEx( oXML,aNode[nCont]  ) ) == 'O'
			oXML :=  XmlChildEx( oXML,aNode[nCont]  )
		Else
			Return
		Endif

		If nCont == Len(aNode)
			If !lREALNAME
				cReturn := &("oXML:"+cTag+':TEXT')
				Return cReturn
			Else
				cReturn := &("oXML:REALNAME")
				Return cReturn
			Endif
		EndIf

	Next nCont

	FreeObj(oXML)
	FreeObj(xRet)
	FreeObj(xRet1)

Return ''

//-------------------------------------------------------------------
/*/{Protheus.doc} A118EMIT

Busca remetente, destinatário ou transportador do CT-e/EDI no cadastro de emitentes do GFE (GU3)

@author Alan Victor Lamb
@since 12/05/2014
@param cTipo  1=Emitente/2=Remetente/3=Destinatário
@param cIDFED  CNPJ Ou CPF do emitente/remetente/destinatário
@param aGXH Array contendo as notas sendo importadas
			aGXH[n][1] //GXH_FILDC
			aGXH[n][2] //GXH_SEQ
			aGXH[n][3] //GXH_EMISDC
			aGXH[n][4] //GXH_SERDC
			aGXH[n][5] //GXH_NRDC
			aGXH[n][6] //GXH_TPDC
			aGXH[n][7] //GXH_NFE
			aGXH[n][8] //GXH_CNPJEM
@version 1.0
/*/
//-------------------------------------------------------------------
Function A118EMIT(cTipo, cIDFED, aGXH)
	Local cEmit     := ""
	Local lFound    := .F.
	Local cIdFedTmp := ""
	Local cVLCNPJ   := SuperGetMV('MV_VLCNPJ',,'1')
	Local aAreaGW1  := GW1->(GetArea())
	Local aAreaGWU  := GWU->(GetArea())
	Local aAreaGU3  := GU3->(GetArea())
	Local aRetDocTrechoPago[2]

	Default cIDFED := ""
	Default aGXH   := {}

	// Busca informações de emitentes pelo primeiro documento de carga
	If Len(aGXH) > 0

		aRetDocTrechoPago := BuscaDocTrechoPago(aGXH[1][7],,,,aGXH[1][1])
		lFound := aRetDocTrechoPago[1]

		If !lFound
			aRetDocTrechoPago := BuscaDocTrechoPago("", aGXH[1][3], aGXH[1][4], aGXH[1][5] ,aGXH[1][1])
			lFound := aRetDocTrechoPago[1]
		EndIf
		
		/*Chamado TVBYHQ - Força a busca por notas fiscais FOB para a importação de ocorrências.*/
		If IsInCallStack("GFEA117")
			
			If !lFound
		
				aRetDocTrechoPago := BuscaDocTrechoPago(aGXH[1][7],,,,,"2")
				lFound := aRetDocTrechoPago[1]
		
				If !lFound
					aRetDocTrechoPago := BuscaDocTrechoPago("", aGXH[1][3], aGXH[1][4], aGXH[1][5],,"2")
					lFound := aRetDocTrechoPago[1]
				EndIf
							
			EndIf
			
		EndIf

		If lFound
			Do Case
				Case cTipo == "1" // 1=Emitente
					// Busca o transportador dos trechos do doc carga com o CNPJ informado no CT-e
					dbSelectArea("GWU")
					GWU->(dbSetOrder(1))
					If GWU->(dbSeek(GW1->GW1_FILIAL+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC))
						While 	GWU->(!Eof()) .And.;
								GWU->GWU_FILIAL == GW1->GW1_FILIAL .And.;
								GWU->GWU_CDTPDC == GW1->GW1_CDTPDC .And.;
								GWU->GWU_EMISDC == GW1->GW1_EMISDC .And.;
								GWU->GWU_SERDC  == GW1->GW1_SERDC  .And.;
								GWU->GWU_NRDC   == GW1->GW1_NRDC

								cIdFedTmp := Posicione("GU3",1,xFilial("GU3")+GWU->GWU_CDTRP,"GU3_IDFED")

								If AllTrim(cIdFedTmp) == AllTrim(cIDFED)
									cEmit := GWU->GWU_CDTRP
									Exit
								Else
									// Continua procurando pois pode ter um transportador com o mesmo CNPJ em outro trecho
									// Caso não encontre com o CNPJ igual, usará o CNPJ com a mesma raiz
									If cVLCNPJ == "2"
										If SubStr(AllTrim(cIdFedTmp),1,8) == SubStr(AllTrim(cIDFED),1,8)
											cEmit := ValidEmis(11,xFilial("GU3")+cIDFED)
										EndIf
									EndIf
								EndIf

								GWU->(dbSkip())
						EndDo
					EndIf

				Case cTipo == "2" // 2=Remetente
					cEmit := GW1->GW1_CDREM

				Case cTipo == "3" // 3=Destinatário
					cEmit := GW1->GW1_CDDEST

			EndCase
		EndIf
	Else

		If cTipo == "1"
			cEmit := ValidEmis(11,xFilial("GU3")+cIDFED)
		EndIf

	EndIf

	RestArea(aAreaGW1)
	RestArea(aAreaGWU)
	RestArea(aAreaGU3)
Return cEmit

Static Function X2MODO(cTab)
	Local cRet := ''

	dbSelectArea("SX2")
	SX2->(dbSetOrder(1))
	If SX2->( dbSeek(cTab) )
		cRet := SX2->X2_MODO
	EndIf
Return cRet

//
// Busca emitente do tipo transportador e ativo na tabela GU3
// nIndi = Qual índice a ser usado na busca
// cChave = chave do índice
// Ex: ValidEmis(11,"000000000000") // Busca por CPF
//
Static Function ValidEmis(nIndi,cChave)
	dbSelectArea("GU3")
	GU3->( dbSetOrder(nIndi) )

	If GU3->( dbSeek(cChave) )
		While !GU3->( EoF() ) .And. AllTrim(&(GU3->(IndexKey(nIndi)))) == AllTrim(cChave)
			If GU3->GU3_TRANSP == '1' .And. GU3->GU3_SIT == "1"
				Return GU3->GU3_CDEMIT
			EndIf
			GU3->( dbSkip())
		EndDo
	EndIf
Return ""

/***********************************************************************************************************
Funçoes para buscar as informações no XML
 ***********************************************************************************************************/

Static Function CalcVolum()// Carrega os dois campos GXG_VOLUM e GXG_QTVOL com informações do XML
	Local oXml
	Local nX
	Local aPesos := {0,0,0,0,0} //1-Bruto;2-Cubado;3-Aferido;4-Declarado;5-Aforado

	// Tag _INFCTENORM não existe em arquivos Ct-e de copmlemento de valores e anulação de valores
	If cTpCte $ "1;2"
		Return
	EndIf

	oXml := oCTe:_INFCTE:_INFCTENORM:_INFCARGA:_INFQ

	If ValType(oXml) == "A"
		For nX := 1 To Len(oXml)
			If oXml[nX]:_CUNID:TEXT == '00' // Volume em M³
				GXG->GXG_VOLUM := SetField(Val(oXml[nX]:_QCARGA:TEXT), "GXG_VOLUM")
			ElseIf oXml[nX]:_CUNID:TEXT == '01' // KG
				If oXml[nX]:_TPMED:TEXT == 'PESO BRUTO'
					aPesos[1] := Val(oXml[nX]:_QCARGA:TEXT)
				ElseIf oXml[nX]:_TPMED:TEXT == 'PESO CUBADO'
					aPesos[2] := Val(oXml[nX]:_QCARGA:TEXT)
					GXG->GXG_PESOC := aPesos[2]
				ElseIf oXml[nX]:_TPMED:TEXT == 'PESO AFERIDO'
					aPesos[3] := Val(oXml[nX]:_QCARGA:TEXT)
				ElseIf oXml[nX]:_TPMED:TEXT == 'PESO DECLARADO'
					aPesos[4] := Val(oXml[nX]:_QCARGA:TEXT)
				ElseIf oXml[nX]:_TPMED:TEXT == 'PESO AFORADO'
					aPesos[5] := Val(oXml[nX]:_QCARGA:TEXT)
				EndIf
			ElseIf oXml[nX]:_CUNID:TEXT == '03' // Unidades
				GXG->GXG_QTVOL := SetField(NoRound(Val(oXml[nX]:_QCARGA:TEXT)), "GXG_VOLUM")
			EndIf
		Next nX
		If Empty(GXG->GXG_PESOR)
			For nX := 1 To Len(aPesos)
				If aPesos[nX] > 0
					GXG->GXG_PESOR := SetField(aPesos[nX], "GXG_PESOR")
					Exit
				EndIf
			Next nX
		EndIf
	ElseIf ValType(oXml) == "O"
		If oXml:_CUNID:TEXT == '00' // Volume em M³
			GXG->GXG_VOLUM := Val(oXml:_QCARGA:TEXT)
		ElseIf oXml:_CUNID:TEXT == '01' //KG
			If oXml:_TPMED:TEXT $ 'PESO BRUTO|PESO CUBADO|PESO AFERIDO|PESO DECLARADO|PESO AFORADO'
				GXG->GXG_PESOR := SetField(Val(oXml:_QCARGA:TEXT), "GXG_PESOR")
				If oXml:_TPMED:TEXT == 'PESO CUBADO'
					GXG->GXG_PESOC := SetField(Val(oXml:_QCARGA:TEXT), "GXG_PESOC")
				EndIf
			EndIf
		ElseIf oXml:_CUNID:TEXT == '03' // Unidades
			GXG->GXG_QTVOL := SetField(NoRound(Val(oXml:_QCARGA:TEXT)), "GXG_VOLUM")
		EndIf
	EndIf

Return

// ----
Static Function SetField(nValor, cCampo, lValid)
	Local cValor
	Local nRet
	Local aTamSX3 := TamSX3(cCampo)

	Default nValor := 0
	Default lValid := .T.

	cValor := cValToChar(Round(nValor, 0))
	cValor := StrTran(cValor, ".", "")
	cValor := StrTran(cValor, ",", "")

	If aTamSX3[2] > 0
		cValor := AllTrim(Transform(nValor, Replicate("9", aTamSX3[1]) + "." + Replicate("9", aTamSX3[2])))
	Else
		cValor := AllTrim(Transform(nValor, Replicate("9", aTamSX3[1])))
	EndIf


	If Len(cValor) > aTamSX3[1]

		If lValid
			cMsgPreVal += "- " + "Erro no campo: " + cCampo + ". Valor '" + cValToChar(nValor) + "' com formato inválido ou não suportado." + CRLF
		EndIf

		Return(0)

	EndIf

	nRet   := Val(cValor)

Return(nRet)

Static Function CalcVlCar()
	Local nVl

	If XmlValid(oCTe,{'_INFCTE','_INFCTENORM','_INFCARGA','_VCARGA'},'_VCARGA',.T.) == "vCarga"
		nVl := Val(XmlValid(oCTe,{'_INFCTE','_INFCTENORM','_INFCARGA'},'_VCARGA'))
	ElseIf XmlValid(oCTe,{'_INFCTE','_INFCTENORM','_INFCARGA','_VMERC'},'_VMERC',.T.) == "vMerc"
		nVl := Val(XmlValid(oCTe,{'_INFCTE','_INFCTENORM','_INFCARGA'},'_VMERC'))
	Else
		nVl := 0
	EndIf
Return nVl

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA118MARK

Marcações do browse
@author Ana Claudia da Silva
@since 26/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEA118MARK()
	Local aAreaGXG := GetArea()

	dbSelectArea("GXG")
	GXG->(dbGoTop())

	While GXG->(!Eof())
		If (GXG_MARKBR <> oBrowse115:Mark())
			RecLock("GXG", .F.)
				GXG->GXG_MARKBR := oBrowse115:Mark()
			GXG->(MsUnlock())
		ElseIf (GXG_MARKBR == oBrowse115:Mark())
			RecLock("GXG", .F.)
				GXG->GXG_MARKBR := "  "
			GXG->(MsUnlock())
		EndIf
		GXG->(dbSkip())
	EndDo

	RestArea(aAreaGXG)

	oBrowse115:Refresh()
	oBrowse115:GoTop()
Return Nil

/*****************************************************************************************************
Fim Das Validações do XML
 *****************************************************************************************************/

 // Verifica existência de um índice no dicionário
 Static Function ValidSIX(cTab, cOrdem)
 	dbSelectArea("SIX")
 	SIX->(dbSetOrder(1))
 	If SIX->(dbSeek(cTab+cOrdem))
 		Return .T.
 	EndIf
 Return .F.

 Function GFEA118GW3(cChaveCte)
 	Local aAreaGW3 := GW3->(GetArea())
 	dbSelectArea("GW3")
 	GW3->(dbSetOrder(14))
 	If Empty(cChaveCte)
 		Help(,,'HELP',,'Chave do CT-e não informado',1,0)
 	ElseIf !GW3->(dbSeek(cChaveCte))
 		Help(,,'HELP',,"Não existe o documento de frete com a Chave CT-e " + cChaveCte,1,0)
 	Else
 		FWExecView("Visualizar", "GFEC065", 1,, {||.T.})
 	EndIf
 	RestArea(aAreaGW3)
 Return


 // Consultar documento nas tabelas de Notas fiscais
 Static Function ValidCFOP( cDoc, cSerie, cCgcRem, cCgcDest, cNFE )
	Local lRet := .F.
	Local cQuery := ""

	Local cFil		:= xFilial("GW1")

	Local cQueryA:= ""
	Local cQueryB:= ""
	Local cRemet	:= ""
	Local cDestn	:= ""
	Local cLojaR	:= ""
	Local cLojaD	:= ""
	Local cInteg	:= ""
	Local cD1_CfOP  := ""
	Local cD2_CfOP  := ""
	Local lQ 		:= .F.

	If cCgcRem <> ""
		//Busca Codigo do Cliente/Fornecedor e da Loja na tabela SA2
		cQuery := "SELECT SA2.A2_COD, SA2.A2_LOJA "
		cQuery += " FROM " + RetSqlName("SA2") + " SA2 "
		cQuery += " WHERE SA2.A2_CGC = '" + cCgcRem + "' "

		cRemet := Ret1ValSql(cQuery, "A2_COD")
		cLojaR  := Ret1ValSql(cQuery, "A2_LOJA")
	EndIf

	//PESQUISAR NA TABELA SF1/SD1
	cQueryA := "SELECT SD1.D1_CF D1CFOP"
	cQueryA += " FROM " + RetSqlName("SF1") + " SF1 , " + RetSqlName("SD1") + " SD1 "
	cQueryA += " WHERE SF1.F1_FILIAL = SD1.D1_FILIAL "
	cQueryA += " AND SF1.F1_DOC = SD1.D1_DOC "
	cQueryA += " AND SF1.F1_SERIE = SD1.D1_SERIE "
	cQueryA += " AND SF1.F1_FORNECE = SD1.D1_FORNECE "
	cQueryA += " AND SF1.F1_LOJA = SD1.D1_LOJA "
	cQueryA += " AND SF1.F1_FILIAL = '" + cFil + "' "

	If (AllTrim(cDoc) != '')
		cQueryA += " AND SF1.F1_DOC = '" + cDoc+ "' "
		cQueryA += " AND SF1.F1_SERIE = '" + cSerie + "' "
		cQueryA += " AND SF1.F1_FORNECE = '" + cRemet + "' "
		cQueryA += " AND SF1.F1_LOJA = '" + cLojaR + "' "
	EndIf

	If AllTrim(cNFE) != ""
		cQueryA += " AND SF1.F1_CHVNFE = '" + cNFE + "' "
	EndIf

	cD1_CfOP := Ret1ValSql(cQueryA, "D1CFOP")

	If AllTrim(cD1_CfOP) != "" //Se encontrou registro na tabela SF1
		// Procura o CFOP na tabela GW0
		lRet := ValFxCFOP( cD1_CfOP, cFil, @cInteg )
	Else

		If cCgcDest <> ""
			//Busca Codigo do Cliente/Fornecedor e da Loja na tabela SA2
			cQuery := "SELECT SA2.A2_COD, SA2.A2_LOJA "
			cQuery += " FROM " + RetSqlName("SA2") + " SA2 "
			cQuery += " WHERE SA2.A2_CGC = '" + cCgcDest + "' "

			cDestn := Ret1ValSql(cQuery, "A2_COD")
			cLojaD  := Ret1ValSql(cQuery, "A2_LOJA")
		EndIf

		//PESQUISAR NA TABELA SF2/SD2
		cQueryB := "SELECT SD2.D2_CF D2CFOP "
		cQueryB += " FROM " + RetSqlName("SF2") + " SF2, " + RetSqlName("SD2") + " SD2 "
		cQueryB += " WHERE SF2.F2_FILIAL = SD2.D2_FILIAL "
		cQueryB += " AND SF2.F2_DOC = SD2.D2_DOC "
		cQueryB += " AND SF2.F2_SERIE = SD2.D2_SERIE "
		cQueryB += " AND SF2.F2_CLIENTE = SD2.D2_CLIENTE "
		cQueryB += " AND SF2.F2_LOJA = SD2.D2_LOJA "
		cQueryB += " AND SF2.F2_FILIAL = '" + cFil + "' "

		If (AllTrim(cDoc) != '')
			cQueryB += " AND SF2.F2_DOC = '" + cDoc+ "' "
			cQueryB += " AND SF2.F2_SERIE = '" + cSerie + "' "
			cQueryB += " AND SF2.F2_CLIENTE = '" + cDestn + "' "
			cQueryB += " AND SF2.F2_LOJA = '" + cLojaD + "' "
			lQ := .T.
		EndIf

		If AllTrim(cNFE) != ""
			cQueryB += " AND SF2.F2_CHVNFE = '" + cNFE + "' "
			lQ := .T.
		EndIf

		if lQ
			cD2_CfOP := Ret1ValSql(cQueryB, "D2CFOP")
		Else
			cD2_CfOP :=  ""
		EndIf

		If AllTrim(cD2_CfOP) != ""
			lRet := ValFxCFOP( cD2_CfOP, cFil, @cInteg )
		EndIf

	EndIf

	If lRet
		If cInteg = "G"
			//Então Integra GFE
			lRet := .T.
		Else
			//Então Integra Compras
			lRet := .F.
		EndIf
	Else
		//CFOP Não encontrado na tabela GW0 para a filial, Ver GW0_TABELA = 'INTTOTVSCOLAB'
		lRet := .T.
	EndIf

 Return lRet


// Verifica a Faixa de CFOP para integração
 Static Function ValFxCFOP( cCFOP, cFil, cInteg  )

	 //Valores para cInteg=> "C=>Compras", "G=>GFE"

	Local lRet := .T.
	Local cQuery := ""
	Local cCHAR01 := ""
	Local cCHAR02 := ""

	cQuery :=	"SELECT GW0.GW0_CHAR02 "
	cQuery +=	" From " + RetSqlName("GW0") + " GW0 "
	cQuery	+=	" where GW0.GW0_FILIAL = '" + cFil + "' "
	cQuery +=	" and GW0.GW0_TABELA = 'INTTOTVSCOLAB' "
	cQuery +=	" and '" + AllTrim(cCFOP) + "' between GW0.GW0_CHAR03 and GW0.GW0_CHAR04 "

	cCHAR02  := Ret1ValSql(cQuery, "GW0_CHAR02")

	If AllTrim(cChar02) != ""
		cInteg := AllTrim(cChar02)
	Else
		//Procurar o tipo de integração para "Não Listado"
		cQuery :=	"SELECT GW0.GW0_CHAR01 "
		cQuery +=	" From " + RetSqlName("GW0") + " GW0 "
		cQuery	+=	" where GW0.GW0_FILIAL = '" + cFil + "' "
		cQuery +=	" and GW0.GW0_TABELA = 'INTTOTVSCOLAB' "
		cQuery +=	" and RTrim(GW0.GW0_CHAVE) = '001' "

		cCHAR01  := Ret1ValSql(cQuery, "GW0_CHAR01")

		If AllTrim(cCHAR01) != ""
			cInteg := AllTrim(cCHAR01)
		Else
			cInteg := ""
			lRet := .F.
		EndIf
	EndIf

 Return lRet

 Static Function Ret1ValSql(cQuery, cCampo)

	local cRet := ""
	Local cAlias := GetNextAlias()

	cQuery := ChangeQuery(cQuery)
	DBUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAlias,.F.,.T.)

	dbSelectArea(cAlias)
	(cAlias)->( dbGoTop() )
	While !(cAlias)->( Eof() )
		cRet := (cAlias)->&(cCampo)
		dbSkip()
	Enddo
	(cAlias)->( DBCloseArea() )

Return cRet

//Indica se a forma de recebimento de arquivos de CTe será por TOTVS Colaboração 2.0
Function GA118TC20()

	Local cTotvsColab	:= SuperGetMV("MV_SPEDCOL", .F., "N")
	Local cTotvsCol20	:= Alltrim( SuperGetMv("MV_TCNEW", .F. ,"" ) )

	//Validação de utilização do Totvs Colaboração 2.0
	//A mesma regra existe nos GFEA065/GFEA118/GFEX000.
	//Lógica copiada da função ColabGeneric.prw
	If cTotvsColab == "S" .And. ( ("0" $ cTotvsCol20) .Or. ("6" $ cTotvsCol20)) //0-Todos / 6-Recebimento
		Return .T.
	EndIf

Return .F.

Static Function GA118CrDir(cDir)

	If !ExistDir(cDir)
		If MakeDir(cDir) <> 0
			Help( ,, 'HELP',, "Não foi possível criar diretório " + cDir + " (Erro " + cValToChar(FError()) + ").",1,0)
			Return .F.
		EndIf
	EndIf

Return .T.

//Inclui a barra ('/' ou '\') no fim do diretório, caso haja necessidade.
Static Function GFEA118Bar(cDir)

	Local cBarra := If(isSrvUnix(),"/","\")

	If SubStr(cDir, Len(cDir), 1) != '/' .And. SubStr(cDir, Len(cDir), 1) != '\'
		cDir += cBarra
	EndIf

return cDir



//--------------------------------------------------------------------
/* BuscaDocTrechoPago
Busca o documento de carga que possuir trecho pago em todas filiais.
Reposiciona a GW1 no documento encontrado.

Parâmetros:
	cDANFE, cEmisDC, cSerDC, cNrDc e cFilDC (opcional)

Retorno:
	Array[2]:
		[1] Sucesso
		[2] Filial do documento de carga
*/
//--------------------------------------------------------------------
Static Function BuscaDocTrechoPago(cDANFE, cEmisDC, cSerDC, cNrDc, cFilDC, cTpFrete)
	Local aRet[3]
	Local cAliasGW1 := GetNextAlias()
	Local cAliasGXP
	Local cQuery, cWhere
	Local nCount
	Local lGravaLog := IIf(IsInCallStack("GFEA118XML") .And. !IsInCallStack("A118EMIT"), .T., .F.) //Evita gravação de log na leitura de emissor, remetente e destinatário 
	Default cFilDC := ""
	Default cDANFE := ""
	Default cEmisDC := ""
	Default cSerDC := ""
	Default cNrDc := ""
	Default cTpFrete := "1"
	
	If __lCpoSr == Nil
		__lCpoSr   := TamSX3("GW1_SERDC")[1] == 14
	EndIf
	
	/*Verificar se há somente um documento com a chave ou número informado. Se houver, este será utilizado.
	  Do contrário, faz a regra de buscar o documento com trecho pago e transportador informado. */
	
	//Cláusula comum aos 2 SQLs
	cWhere := " WHERE GW1.D_E_L_E_T_ = ' '"
	If !Empty(cFilDC)
		cWhere += " AND GW1_FILIAL = '" + cFilDC + "'" 
	EndIf

	If !Empty(cDANFE)
		cWhere += " AND GW1_DANFE = '" + cDANFE + "'"
	Else
		cWhere += " AND GW1_EMISDC = '" + cEmisDC + "'" 
		If __lCpoSr .And. Len(AllTrim(cSerDC)) <= 3
			cWhere += " AND GW1_SDOC = '" + cSerDC + "'"
		Else
			cWhere += " AND GW1_SERDC = '" + cSerDC + "'"
		EndIf
		cWhere += " AND GW1_NRDC = '" + cNrDc + "'"
	EndIf
	
	//Contagem de documentos de carga	
	cQuery := "SELECT COUNT(*) GW1_COUNT FROM " + RetSQLName("GW1") + " GW1" + cWhere

	If lGravaLog
		GFELog118:Add(GFENOW(.F.,,,':','.') + SB6 + " - Busca documento com mesmo número. SQL: [" + cQuery + "]")
	EndIf

	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasGW1, .F., .T.)
	dbSelectArea(cAliasGW1)	
	nCount := (cAliasGW1)->GW1_COUNT 
	
	If nCount == 0
		
		If FindFunction("GF115GXPDC") == .T.
			cAliasGXP := GF115GXPDC(cEmisDC, cSerDC, cNrDc, cFilDC, cDANFE)
			
			If (cAliasGXP)->(Eof()) .Or. Empty((cAliasGXP)->R_E_C_N_O_)
				If lGravaLog
					GFELog118:Add(GFENOW(.F.,,,':','.') + SB6 + " - Busca documento com mesmo número não encontrou registro.")
				EndIf
		
				aRet[1] := .F.
				aRet[2] := ""
				aRet[3] := PadR(" ",Len(cSerDC))
				
			Else
				
				dbSelectArea("GW1")
				dbGoTo((cAliasGXP)->R_E_C_N_O_)		
		
				aRet[1] := .T.
				aRet[2] := (cAliasGXP)->GW1_FILIAL
				aRet[3] := GW1->GW1_SERDC
				
			EndIf
			
			(cAliasGXP)->(dbCloseArea())
		Else
			If lGravaLog
				GFELog118:Add(GFENOW(.F.,,,':','.') + SB6 + " - Busca documento com mesmo número não encontrou registro.")
			EndIf
	
			aRet[1] := .F.
			aRet[2] := ""
			aRet[3] := PadR(" ",Len(cSerDC))
		EndIf
		
	ElseIf nCount == 1		
		dbCloseArea(cAliasGW1) 
		cQuery := "SELECT GW1_FILIAL, R_E_C_N_O_ FROM " + RetSQLName("GW1") + " GW1" + cWhere
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasGW1, .F., .T.)
		dbSelectArea(cAliasGW1)
		(cAliasGW1)->(dbGoTop())		

		If lGravaLog
			GFELog118:Add(GFENOW(.F.,,,':','.') + SB6 + " - Busca documento com mesmo número encontrou 1 registro. Filial: " + (cAliasGW1)->GW1_FILIAL)
		EndIf

		dbSelectArea("GW1")
		dbGoTo((cAliasGW1)->R_E_C_N_O_)		

		aRet[1] := .T.
		aRet[2] := (cAliasGW1)->GW1_FILIAL
		aRet[3] := GW1->GW1_SERDC
	Else	
		//Verificação da filial que possui o documento de carga com trecho pago e transportador informado.
		
		If lGravaLog
			GFELog118:Add(GFENOW(.F.,,,':','.') + SB6 + " - Busca documento com mesmo número encontrou mais de 1 registro.")
		EndIf
		
		dbCloseArea(cAliasGW1) 
		
		cQuery := "SELECT GW1_FILIAL, GW1.R_E_C_N_O_ "
		cQuery += " FROM " + RetSQLName("GW1") + " GW1, " + RetSQLName("GWU") + " GWU "
		cQuery += cWhere
		cQuery += " AND GWU_FILIAL = GW1_FILIAL"
		cQuery += " AND GWU_CDTPDC = GW1_CDTPDC"
		cQuery += " AND GWU_EMISDC = GW1_EMISDC"
		cQuery += " AND GWU_SERDC  = GW1_SERDC"
		cQuery += " AND GWU_NRDC   = GW1_NRDC"
		cQuery += " AND GWU_PAGAR  = '" + cTpFrete + "' "
		cQuery += " AND GWU_CDTRP <> ' ' "
		cQuery += " AND GWU.D_E_L_E_T_ = ' ' ORDER BY GW1_DTEMIS DESC "
		cQuery := ChangeQuery(cQuery)
	
		If lGravaLog
			GFELog118:Add(GFENOW(.F.,,,':','.') + SB6 + " - Busca documento com trecho pago e transportador informado. SQL: [" + cQuery + "]")
		EndIf

		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasGW1, .F., .T.)
		dbSelectArea(cAliasGW1)
		(cAliasGW1)->( dbGoTop() )
		If !(cAliasGW1)->(Eof())
			dbSelectArea("GW1")
			dbGoTo((cAliasGW1)->R_E_C_N_O_)

			If lGravaLog
				GFELog118:Add(GFENOW(.F.,,,':','.') + SB6 + " - Busca documento com trecho pago e transportador informado. Filial: " + (cAliasGW1)->GW1_FILIAL)
			EndIf

			aRet[1] := .T.
			aRet[2] := (cAliasGW1)->GW1_FILIAL
			aRet[3] := GW1->GW1_SERDC
		Else
			//Apesar de encontrar mais de um documento, pode ser que em ambas as filiais estejam com transportador em branco ou tipo de frete não pago.

			If lGravaLog
				GFELog118:Add(GFENOW(.F.,,,':','.') + SB6 + " - Busca documento com trecho pago e transportador informado não encontrou registro.")
			EndIf

			aRet[1] := .F.
			aRet[2] := ""
			aRet[3] := PadR(" ",Len(cSerDC))
		EndIf
	EndIf

	(cAliasGW1)->(DBCloseArea())

Return aRet

//--------------------------------------------------------------------
/* GA118ExtDirOrFileName
Extrai o nome do arquivo de um caminho completo
Parâmetros:
	Char: caminho completo do arquivo
	Number: indica se retornará o caminho (1) ou o nome do arquivo (2).
Retorno:
	Char: nome do arquivo
*/
//--------------------------------------------------------------------
Static Function GA118ExtDirOrFileName(cFile,nRet)
	Local nPos

	nPos := RAt(IIf(IsSrvUnix(), '/', '\'), cFile)
	If nPos > 0
		If nRet = 1
			cFile := Substr(cFile, 1, nPos)
		Else
			cFile := Substr(cFile, nPos+1, Len(cFile))
		EndIf
	EndIf

Return cFile

/*-------------------------------------------------------------------
{Protheus.doc} GFEA118MKT
Selecionar Todos

@author Ana Claudia da Silva
@since 22/02/2016
@version 1.0
-------------------------------------------------------------------  */
Function GFEA118MKT()
	Local aAreaGXG := GetArea()

	dbSelectArea("GXG")
	GXG->(dbGoTop())

	While GXG->(!Eof())
		If (GXG_MARKBR <> oBrowse115:Mark())
			RecLock("GXG", .F.)
				GXG->GXG_MARKBR := oBrowse115:Mark()
			GXG->(MsUnlock())
		EndIf
		GXG->(dbSkip())
	EndDo

	RestArea(aAreaGXG)

	oBrowse115:Refresh()
	oBrowse115:GoTop()
Return Nil

//--------------------------------------------------------------------
/* GA118MoveFile
Move para um diretório destino.
Grava no log os textos.

Retorno:
	Boolean: indica se a exclusão foi efetuada com sucesso
*/
//--------------------------------------------------------------------

Static Function GA118MoveFile(cOrigem, cDestino, GFELog118)
	Local lRet := .T.

	//Só pode eliminar o arquivo caso consiga copiá-lo para pasta destino.
	IIf (GFELog118 <> nil, GFELog118:Add(GFENOW(.F.,,,':','.') + SB6 + ' - Tentativa de cópia do arquivo da pasta ' + GA118ExtDirOrFileName(cOrigem,1) + ' para ' + GA118ExtDirOrFileName(cDestino,1) + '.'), '')
	Copy File &(cOrigem) To &(cDestino)

	If FError() <> 0
		IIf (GFELog118 <> nil, GFELog118:Add(GFENOW(.F.,,,':','.') + SB6 + ' - Erro ao copiar arquivo (' + STR(FERROR()) + ').'), '')
	Else
		IIf (GFELog118 <> nil, GFELog118:Add(GFENOW(.F.,,,':','.') + SB6 + ' - Cópia efetuada com sucesso.'), '')

		If File(cDestino)
			IIf (GFELog118 <> nil, GFELog118:Add(GFENOW(.F.,,,':','.') + SB6 + ' - Arquivo ' + cDestino + ' encontrado.'), '')
		Else
			IIf (GFELog118 <> nil, GFELog118:Add(GFENOW(.F.,,,':','.') + SB6 + ' - Arquivo ' + cDestino + ' não encontrado.'), '')
		EndIf

		IIf (GFELog118 <> nil, GFELog118:Add(GFENOW(.F.,,,':','.') + SB6 + ' - Tentativa de exclusão do arquivo da pasta ' + GA118ExtDirOrFileName(cOrigem,1) + '.'), '')
		If FErase(cOrigem) == -1
			IIf (GFELog118 <> nil, GFELog118:Add(GFENOW(.F.,,,':','.') + SB6 + ' - Erro ao excluir arquivo (' + STR(FERROR()) + ').'), '')
			lRet := .F.
		Else
			IIf (GFELog118 <> nil, GFELog118:Add(GFENOW(.F.,,,':','.') + SB6 + ' - Exclusão efetuada com sucesso.'), '')
		EndIf
	EndIf

Return lRet

//--------------------------------------------------------------------
/* 
Ajusta a numeração do sequencial, pela formação de numeração única que não dependa de arquivos do dicionário de dados. 
*/
//--------------------------------------------------------------------

Function GFE118ChSq()
	Local nSeqChave	:= 0
	Local nNrImp		:= 0 		
	Local nResto
	Static nTamGXGNR
	
	If nTamGXGNR == Nil
		nTamGXGNR := TamSx3("GXG_NRIMP")[1]
	EndIf
	
	nNrImp := SubStr(DTOS(Date()),3) + (StrTran(StrZero(Seconds(),9,3),".",""))
	nResto := nTamGXGNR - Len(nNRIMP)
	nNrImp += StrZero(Randomize(0,10^nResto),nResto)
	
		
Return nNrImp
