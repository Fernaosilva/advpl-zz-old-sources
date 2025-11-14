#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TAFTICKET.CH"
#INCLUDE "TAFTCKDEF.CH"  
#INCLUDE "TAFCSS.CH"

//----------------------------------------------------------------------
/*/{Protheus.doc} TAFTicket

Gerenciador de informações de integração e validação.

@Param		lInteg	 ->	Informa se rotina foi chamada via Job 2.
			lValid	 ->	Informa se rotina foi chamada via Job 3.
			lFirstTime -> Variavel de controle para identificar quando a
						rotina  é chamada pelo botão de parâmetros das visões
						de Integração e Validação.
@Author	Felipe C. Seolin
@Since		06/04/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Function TAFTicket( lInteg, lValid  ,lFirstTime)

Local aParamT 		as array
Local oCombo		as object
Local cValorCmb 		as char
Local lCloseDlg 		as logical

Private aCodErro		as array
Private oFather		as objetc
Private oTFMonitor 	as object 
Private oTFVisao		as object
Private oTableG		as object
Private lMarkAll		as logical
	
Default lInteg		:=	.F.
Default lValid		:=	.F.
Default lFirstTime 	:=  .T. 

aParamT 		:= Array(5)
oCombo			:= Nil
cValorCmb 		:= ""
lCloseDlg 		:= .F.
aCodErro		:=	TAFCodErr()
lMarkAll		:= .F.


If lFirstTime 
	aParamT[1] := FirstDate(dDataBase)		//paramDataInicio
	aParamT[2] := dDataBase					//paramDataFinal   	
	aParamT[3] := .T.							//paramMIntegracao
	aParamT[4] := .T.							//paramMValidacao
	aParamT[5] := 1							//paramVisaoTicket
Else
	If !FLoadProf(@aParamT)
		aParamT[1] := FirstDate(dDataBase)		
		aParamT[2] := dDataBase				 	
		aParamT[3] := .T.							
		aParamT[4] := .T.						
		aParamT[5] := 1						
	EndIf
EndIf

Define MsDialog oDlg From 0,0 To 290,500 Pixel Title OemToAnsi(STR0104 + " - " + STR0002) //'Gerenciador de Integração - Filtros'  
	
	oFont1 := TFont():New("Tahoma",,-12,.T.)
	oFont1:Bold  
	
  	oPanel := TPanel():New(000,000,'',oDlg,,.F.,.F.,,CLR_WHITE,000,000,.F.,.F.)
  	oPanel:Align := CONTROL_ALIGN_ALLCLIENT

  	oGetDtDe 	:= TGet():New(12,15,{|u|If( PCount()==0,aParamT[1],aParamT[1] := u )},oPanel,065,009,"@!",,,,,,,.T.,,,,,,,.F.,.F.,,,,,,.T.,,,STR0009,1,,CLR_BLUE) //"Data De:"
	oGetDtAte 	:= TGet():New(35,15,{|u|If( PCount()==0,aParamT[2],aParamT[2] := u )},oPanel,065,009,"@!",,,,,,,.T.,,,,,,,.F.,.F.,,,,,,.T.,,,STR0010,1,,CLR_BLUE) //"Data Até:"
  	
  	oTSay1 	:= TSay():New(12,170,{||STR0105},oPanel,,oFont1,,,,.T.,CLR_BLUE,,100,030,,,,,,.T.) //"Método de Visualização"
  	
  	oTcMonIn := TCheckBox():New(027,170,STR0005,,oPanel,100,210,,,,,,,,.T.,,,) //"Monitor de Integração"
  	oTcMonIn:bSetGet 	 	:= {|| aParamT[3] } 
  	oTcMonIn:bLClicked 	:= {|| aParamT[3]:= !aParamT[3]} 
  	oTcMonIn:bWhen 		:= {||.T.} 
  	
  	oTcMonVl := TCheckBox():New(039,170,STR0006,,oPanel,100,210,,,,,,,,.T.,,,) //"Monitor de Validação"
  	oTcMonVl:bSetGet 	 	:= {|| aParamT[4] } 
  	oTcMonVl:bLClicked 	:= {|| aParamT[4]:= !aParamT[4]} 
  	oTcMonVl:bWhen 		:= {||.T.} 
  	
	oTSay2 	:= TSay():New(70,15,{||STR0107},oPanel,,oFont1,,,,.T.,CLR_BLUE,,200,030,,,,,,.T.) //"Escolha abaixo a visão à ser aplicada no monitor de integração"
  	
	aItems:= {STR0108,STR0109} //'Visão por cadastro do TAF'#'Visão por status de integração (Integrado / Não Integrado)'
	oCombo := TComboBox():New(80,15,{|u|if(PCount()>0,cValorCmb:=u,cValorCmb)},aItems,170,20,oPanel,,{||aParamT[5] := oCombo:nAt},,,,.T.,,,,{||aParamT[3]},,,,,'aParamT[5]')
  	oCombo:Select(aParamT[5])

Activate MsDialog oDlg Centered On Init Enchoicebar (oDlg	,{||IIf(ValParam(aParamT),(lCloseDlg := .T.,oDlg:End()),.F.)};
																	,{||IIf(lFirstTime,(oDlg:End(),lCloseDlg := .F.),(lCloseDlg := .T.,oDlg:End()) ) };
																	,,,,,.F.,.F.,.F.,.T.,.F.)  
If lCloseDlg																	
	FWMsgRun(,{||xMonContainer(aParamT)},STR0104,STR0111) //"Gerenciador de Integração"#	"Carregando Monitor ..."																
EndIf																 
	
Return Nil 

/*/{Protheus.doc} ValParam
Função para validação dos parâmetros

@type function
@author Evandro dos Santos O. Teixeira
@since 25/07/2016
@version 1.0
@param aParamT - Parametros da tela de filtro
@return lRetorno - Informa de os parâmetros são válidos ou não.
@obs Os parâmetros também podem ser identificados das Strings definidas
no Include TAFMONDEF.CH
/*/
Static Function ValParam(aParamT)

Local lRetorno  as logical
Local cMsg	    as char

lRetorno  := .F.
cMsg	  := ""
	
If Empty(AllTrim(DTOS(paramDataInicio)))
	cMsg := STR0112 //"Data Inicial não Informada."
ElseIf Empty(AllTrim(DTOS(paramDataFinal)))
	cMsg := STR0113 //"Data Final não Informada."
ElseIf paramDataInicio > paramDataFinal
	cMsg := STR0114 //"Data Inicial não pode ser maior que a Data Final."
ElseIf paramDataFinal < paramDataInicio
	cMsg := STR0115 //"Data Final não pode ser menor que a Data Inicial."
ElseIf (!paramMIntegracao .And. !paramMValidacao)
	cMsg := STR0116 //"Selecionar pelo meno 1 método de visualização."
Else
	lRetorno := .T.
EndIf

If !lRetorno
	MsgStop(cMsg)
Else
	FSalvProf(aParamT)
EndIf
	
Return lRetorno

/*/{Protheus.doc} xMonContainer
Função Principal que cria os Folders e define quais objetos
devem ser criados em cada 1 conforme parâmetros.

@type function
@author Evandro dos Santos O. Teixeira
@since 25/07/2016
@version 1.0
@param aParamT - Array de Parâmetros
@return Nil 
/*/
Static Function xMonContainer(aParamT)

Local oSize 	   		as object
Local aSizeDlg		as array
Local aFolders		as array
Local aFolMon			as array
Local cTitulo			as char
Local nI				as numeric
Local aSize			as array
Local aSizeMV			as array
Local aErros  		as array
Local cFVIndiv		as char
Local nFI				as numeric
Local nFV		  		as numeric
Local lBackPar		as logical
Local aButtons		as array
Local oPanelLeft		as object
Local oPanelRight		as object
Local oPanelDown		as object
Local cCodFil			as character

Private oChart01		as object
Private oChart02		as object
Private oBrowse01		as object
Private oBrowse02		as object

Private cST2Alias		as char
Private cXERPAlias	as char
Private aArqTemp		as array
Private aIndTemp		as array

Private oBrowseLay 	as object
Private oBrowseKey	as object 
Private oBrowseHis	as object 
Private oHashLay		as object


oSize 	   		:= FwDefSize():New(.F.)
aSizeDlg		:= {}
aFolders		:= {}
aFolMon		:= {}
cTitulo		:= ""
nI				:= 0
aSize			:=	{}
aSizeMV		:= {}
aErros  		:=	{}
cFVIndiv		:= ""
cCodFil 		:= TafC1EFil()
nFI				:= 0
nFV		  		:= 0
lBackPar		:= .F.
aButtons		:= {}
oPanelLeft		:= Nil 
oPanelRight	:= Nil 
oPanelDown		:= Nil 

oChart01		:=	Nil
oChart02		:=	Nil
oBrowse01		:=	Nil
oBrowse02		:=	Nil

cST2Alias	:=	GetNextAlias()
cXERPAlias	:=	GetNextAlias()
aArqTemp	:=	{}
aIndTemp	:=	{}	

oBrowseLay 	:= Nil
oBrowseKey		:= Nil 
oBrowseHis		:= Nil 
oHashLay		:= Nil 


If Select(cST2Alias) == 0
	xTAFCriaTB(,,"TAFST2" ,cST2Alias,,,,,,,,@aErros )
EndIf
If Select(cXERPAlias) == 0
	xTAFCriaTB(,,"TAFXERP",cXERPAlias,,,,,,,,@aErros )
EndIf

If !Empty( aErros )
	Aviso( STR0012, aErros[1,6], { STR0013 }, 3 ) //##"Erro Encontrado" ##"Ok"
Else	

	Define MsDialog oDlgMon Title STR0104 From oSize:aWindSize[1],oSize:aWindSize[2] To oSize:aWindSize[3],oSize:aWindSize[4]  Pixel //"Gerenciador de Integração"
	
	If paramMIntegracao .And. paramMValidacao
		aFolMon	:= {STR0005,STR0006} //"Monitor de Integração"#"Monitor de Validação"
		nFI	:= 1
		nFV	:= 2
	ElseIf paramMIntegracao
		aFolMon	:= {STR0005} //"Monitor de Integração"
		nFI	:= 1
	ElseIf paramMValidacao
		aFolMon	:= {STR0006} //"Monitor de Validação"
		nFV	:= 1
	EndIf
	
	oTFMonitor := TFolder():New( 0,0,aFolMon,,oDlgMon,,,,.T.,,oSize:aWindSize[4]/2,oSize:aWindSize[3]/2)
	oTFMonitor:Align := CONTROL_ALIGN_ALLCLIENT
	
	If paramMIntegracao
	
		oFather := oTFMonitor:aDialogs[1]
	
		//*Folder Monitor de Integração
		aFolders := {STR0117,STR0118} //"Visão por lote"#"Visão individualizada"
		oTFVisao := TFolder():New( 0,0,aFolders,,oFather,,,,.T.,,oSize:aWindSize[4]/2,oSize:aWindSize[3]/2)
		oTFVisao:Align := CONTROL_ALIGN_ALLCLIENT
		
		//**Sub Folder Visão Por Lote
		TafMonVLote(.T.,.F.,oTFVisao:aDialogs[1],aParamT,oDlgMon,@lBackPar,cCodFil)
		
		//**Sub Folder Visão Individualizada (pode ser por cadastro ou status, depende da parametrização)
		cFVIndiv := IIf(paramVisaoTicket == 1,STR0119,STR0120) //"Por Cadastro"#"Por Status"
		oTFVisaoI := TFolder():New( 0,0,{cFVIndiv},,oTFVisao:aDialogs[2],,,,.T.,,oSize:aWindSize[4]/2,oSize:aWindSize[3]/2)
		oTFVisaoI:Align := CONTROL_ALIGN_ALLCLIENT
		//Panel da Visâo Individualizada
		aSize := FWGetDialogSize( oTFMonitor:aDialogs[1] )
		oPanVInd := TPanel():New(00,00,"",oTFVisaoI:aDialogs[1],,.F.,.F.,,,0,0,.F.,.F.) 
		oPanVInd:Align = CONTROL_ALIGN_ALLCLIENT
		TafMonVInd(oPanVInd,aParamT,@lBackPar,oDlgMon,@oPanelLeft,@oPanelRight,@oPanelDown,cCodFil)  
		
	EndIf
	
	If paramMValidacao
		//*Folder Monitor de Validação
		TafMonVLote(.F.,.T.,oTFMonitor:aDialogs[nFV],aParamT,oDlgMon,@lBackPar,cCodFil)
	EndIf
	
	Aadd( aButtons, {"",{||IIf(nFV == 1 .Or. (Len(aFolMon) == 2 .And. oTFMonitor:nOption == 2),Processa( { || FUpdPanel( ,,, .T.,aParamT,cCodFil), STR0007, STR0020 } )/*Atualização Monitor de Validação"*/; 
						 	, IIf(oTFVisao:nOption == 2,/*Atualização Monitor de Integração */; 
								(FWMsgRun(oPanelLeft ,{||oBrowseLay:RefazDadosTrb()},,STR0121); //"Atualizando Browse..."
								,FWMsgRun(oPanelRight,{||oBrowseKey:RefazDadosTrb()},,STR0121); //"Atualizando Browse..."
								,FWMsgRun(oPanelDown ,{||oBrowseHis::RefazDadosTrb()},,STR0121)); //"Atualizando Browse..."
								,Processa( { || FUpdPanel( ,, .T.,,aParamT,cCodFil), STR0007, STR0020 } )))},STR0121,STR0019, {||.T.}} ) //"Atualizando Browse..."#"Atualizar"
	
	Aadd( aButtons, {"",{||oDlgMon:End(),lBackPar := .T.},,STR0122, {||.T.}} ) //"Parâmetros"
	
	Activate MsDialog oDlgMon Centered	 On Init Enchoicebar (oDlgMon,,{||oDlgMon:End()},,@aButtons,,,.F.,.F.,.F.,.F.,.F.)  
	
	
	
	(cST2Alias)->(dBCloseArea())
	(cXERPAlias)->(dBCloseArea())
	
	//----------------------------
	// Apaga arquivos temporários
	//----------------------------
	For nI := 1 to Len( aArqTemp )
		If Select(aArqTemp[nI][3]) > 0
			(aArqTemp[nI][3])->(dBCloseArea())
		EndIf
		If aArqTemp[nI][2] != Nil 
			aArqTemp[nI][2]:Delete() 
		EndIf
	Next nI
	
	TAFEncArr(@aSize)
	TAFEncArr(@aErros)
	TAFEncArr(@aArqTemp)
	TAFEncArr(@aIndTemp) 
	
	If paramMIntegracao
		oBrowseLay:LimpaTrb()
		oBrowseKey:LimpaTrb()
		oBrowseHis:LimpaTrb()
	EndIf
	
	If lBackPar
		TAFTicket(,,.F.)
	EndIf
EndIf
	
Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFGTicket

Geração do código do Ticket.

@Return	cTicket	->	Código do Ticket

@Author	Felipe C. Seolin
@Since		19/03/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Function TAFGTicket()

Local cTicket as char

cTicket	:=	FWUUID( "TICKET" )

Return( cTicket ) 

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFCodErr

Identifica os códigos e descrições de erro para integração.

@Return	aCodErro	->	Array com código e descrição de erro para integração.

@Author	Felipe C. Seolin
@Since		15/04/2015
@Version	1.0

@Altered By Luccas Curcio
 - 22/05/2017
 	Criação da posição [3] no array de retorno desta função, que contém as flags
 		'Q' - Indica que esta ocorrência de erro na integração é passível de retorno do registro para
 		a fila de integração.
 		'R' - Indica que esta ocorrência de erro na integração não é passível de retorno do registro para
 		a fila de integração, ou seja, o registro deve ser rejeitado imediatamente.
/*/
//---------------------------------------------------------------------
Function TAFCodErr()

Local aCodErro as array

aCodErro := {}

aAdd( aCodErro, { "000001", STR0043 , 'R' } ) //"Erro de estrutura, favor verificar o Layout TAF."
aAdd( aCodErro, { "000002", STR0044 , 'R' } ) //"Filial não cadastrada no Cadastro de Complemento de Empresa do TAF."
aAdd( aCodErro, { "000003", STR0045 , 'R' } ) //"Erro na exclusão do registro."
aAdd( aCodErro, { "000004", STR0046 , 'R' } ) //"Erro de integridade, registro não pode ser excluído."
aAdd( aCodErro, { "000005", STR0053 , 'R' } ) //"Erro de duplicidade de registro. Clique em Depurar para mais informações!"
aAdd( aCodErro, { "000006", STR0057 , 'R' } ) //"Ambiente Desatualizado, o cadastro referente ao evento não existe no repositório de dados do ambiente."
aAdd( aCodErro, { "000007", STR0058 , 'Q' } ) //"A operação solicitada no XML está em desacordo com o cenário do registro na base do TAF"
aAdd( aCodErro, { "000008", STR0059 , 'R' } ) //"Existem TAG´s do XML com informações duplicadas, a integração não será realizada"
aAdd( aCodErro, { "000009", STR0089 , 'R' } ) //"Registro não integrado. Duplo clique para mais informações!"
aAdd( aCodErro, { "000010", STR0061 , 'Q' } ) //'Para a integração dos eventos de alteração S-2205 ou S-2206, é necessário que exista o evento S-2100 ou S-2200 correspondente ao evento de alteração do trabalhador.'
aAdd( aCodErro, { "000011", STR0062 , 'Q' } ) //'Para a integração do evento de alteração S-2305 ou término S-2399, é necessário que exista o evento S-2300 correspondente ao evento de alteração ou término do trabalhador sem vínculo.'
aAdd( aCodErro, { "000012", STR0063 , 'R' } ) //'O evento de alteração do trabalhador integrado, S-2205 ou S-2206, possui um evento pai S-2100 ou S-2200 rejeitado pelo Governo.'
aAdd( aCodErro, { "000013", STR0064 , 'R' } ) //'O evento de alteração ou término do trabalhador sem vínculo integrado, S-2305 (Trabalhador Sem Vínculo - Alteração Contratual) ou S-2399 (Trabalhador Sem Vínculo - Término), possui o evento pai S-2300 (Trabalhador Sem Vínculo - Início) rejeitado pelo Governo.'
aAdd( aCodErro, { "000014", STR0060 , 'R' } ) //'Existe um registro com essa mesma chave e com data término em branco'
aAdd( aCodErro, { "000015", STR0097 , 'R' } ) //"Existem campos da chave que não foram enviados na mensagem, não foi possível realizar a integração deste registro"                                                                                                                                                                                                                                                                                                                                                                                                 
aAdd( aCodErro, { "000016", STR0098 , 'Q' } ) //'Ocorreu um erro interno do sistema durante a integração deste registro, tente novamente'
aAdd( aCodErro, { "000017", STR0100 , 'R' } ) //'Não é possível integrar um evento de Alteração quando houver uma Finalização ativa.'
aAdd( aCodErro, { "000018", STR0101 , 'R' } ) //'Não é possível integrar este evento, pois existe um 'Cancelamento' ativo para este Afastamento.'
aAdd( aCodErro, { "000019", STR0095 , 'Q' } ) //'Não é permitido a integração deste evento, enquanto houver outra alteração pendente de transmissão'
aAdd( aCodErro, { "000020", STR0099 , 'R' } ) //'Não é possível integrar um evento de retificação, referente ao Início do Afastamento, quando houver uma Alteração ou Finalização ativa'
aAdd( aCodErro, { "000021", STR0154 , 'Q' } ) //"Erro de Concorrência - Não foi possível realizar a gravação do registro pois estava reservado por outro usuário'   
aAdd( aCodErro, { "000022", STR0165 , 'R' } ) //'Erro de chave duplicada, favor verificar as informações que estão sendo integradas.'
aAdd( aCodErro, { "000023", STR0183 , 'Q' } ) //'O evento de alteração ou término do trabalhador sem vínculo integrado, S-2305 ou S-2399, possui o evento pai S-2300 aguardando retorno do Governo.' 
aAdd( aCodErro, { "000024", STR0184 , 'Q' } ) //'O evento de alteração do trabalhador integrado, S-2205 ou S-2206, possui um evento pai S-2100 ou S-2200 aguardando retorno do Governo.'
aAdd( aCodErro, { "000025", STR0189 , 'Q' } ) //'Não é permitido a integração deste evento, enquanto outro estiver pendente de transmissão.' 

Return( aCodErro )

//---------------------------------------------------------------------
/*/{Protheus.doc} TafGrvTick

Executa a gravação de dados na tabela TAFXERP.

@Param		cXERPAlias	->	Alias referente à tabela TAFXERP 
			cOper		->	Indica a operação à ser realizada
			cKey		->	Código da Chave
			cTicket	->	Código do Ticket
			cAlias		->	Alias referente ao cadastro do TAF
			nRecno		->	Registro referente ao Alias do cadastro do TAF
			cStatus	->	Informa o status do registro
			cCodErro	->	Indica o código de erro para registros inconsistentes
			cErro		->	Mensagem de erro referente a falha na integração

@Author	Felipe C. Seolin
@Since		20/03/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Function TafGrvTick( cXERPAlias, cOper, cKey, cTicket, cAlias, nRecno, cStatus, cCodErro, cErro )

Local lLock	as logical

lLock	:=	Iif( cOper == "1", .T., .F. )

//Inclusão
If cOper == "1"

	If RecLock( cXERPAlias, lLock )

		( cXERPAlias )->TAFDATA		:=	Date()
		//Caso seja uma integração nativa eu gravo a hora 00:00:00 para manter um único ticket para todas as integrações na mesma data.
		( cXERPAlias )->TAFHORA		:=	If(Type('lIntTAF') == 'L' .and. lIntTAF,"00:00:00",Time()) 
		( cXERPAlias )->TAFKEY		:=	cKey
		( cXERPAlias )->TAFTICKET	:=	cTicket
		( cXERPAlias )->TAFALIAS		:=	cAlias
		( cXERPAlias )->TAFRECNO		:=	nRecno
		( cXERPAlias )->TAFSTATUS	:=	cStatus
		( cXERPAlias )->TAFCODERR	:=	cCodErro
		( cXERPAlias )->TAFERR		:=	cErro

		( cXERPAlias )->( MsUnLock() )

	EndIf

//Alteração
ElseIf cOper == "2"

	If RecLock( cXERPAlias, lLock )
		( cXERPAlias )->TAFSTATUS	:=	cStatus
		( cXERPAlias )->( MsUnLock() )
	EndIf

//Exclusão
//ElseIf cOper == "3"

EndIf

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFExcKey

Rotina para verificar existência de registro na base de dados e excluí-lo.

@Param		cXERPAlias	->	Alias referente à tabela TAFXERP
			cLayout	->	Indica qual o Layout referente ao registro
			aLayDef	->	Array com a estrutura do arquivo Layout.def

@Return	lDel		->	Indica se a exclusão foi realizada com sucesso

@Author	Felipe C. Seolin
@Since		22/04/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Function TAFExcKey( cXERPAlias, cLayout, aLayDef )

Local cAlias	as char
Local cEscopo	as char
Local nRecno	as numeric
Local aArea		as array
Local aRegExc	as array
Local aCU0		as array
Local lDel		as logical

cAlias		:=	""
cEscopo		:=	""
nRecno		:=	0
aArea		:=	( cXERPAlias )->( GetArea() )
aRegExc		:=	{}
aCU0		:=	{}
lDel		:=	.F.

If ( cXERPAlias )->TAFSTATUS $ "1|2"

	cAlias := ( cXERPAlias )->TAFALIAS
	nRecno := ( cXERPAlias )->TAFRECNO

	cEscopo := TAFRotinas( cAlias, 3, .F., 0 )[5]

	aAdd( aRegExc, { cLayout, cAlias, nRecno, cEscopo } )

	TAFExcReg( ,, aRegExc, aLayDef, .T. )

	TafGrvTick( cXERPAlias, "2",,,,, "3" )

	aAdd( aCU0, { cAlias, nRecno } )
	GravaCU0( 3, aCU0 )

	lDel := .T.

EndIf

RestArea( aArea )

TAFEncArr( @aArea )
TAFEncArr( @aRegExc )
TAFEncArr( @aCU0 )

Return( lDel )

/*/{Protheus.doc} FSalvProf
Grava os Parâmentros em um arquivo de profile
@author evandro.oliveira
@since 07/04/2016
@version 1.0
@return ${boolean}, ${A função MemoWrite Retorna True ou False}
/*/
Static Function FSalvProf(aParamT)

Local 	nX			as numeric
Local 	cWrite		as char
Local	cBarra		as char
Local	lRet		as logical	    
Local	cUserName	as char
Local   cNomeProf 	as char

nX			:=	0
cWrite		:= 	""
cBarra		:= 	If ( IsSrvUnix () , "/" , "\" )
lRet		:=	.F.	    
cUserName	:= __cUserID
cNomeProf 	:= ""

If !ExistDir ( cBarra + "PROFILE" + cBarra )
	MakeDir ( cBarra + "PROFILE" + cBarra )
EndIf

For nX := 1 to Len(aParamT)
	cWrite 	+= 	"{"+FConvType(aParamT[nX]) + ",'" + ValType(aParamT[nX]) + "'}" + CRLF
Next

cNomeProf	:=	FunName() +"_" +cUserName
	
Return (MemoWrite ( cBarra + "PROFILE" + cBarra + Alltrim ( cNomeProf ) + ".PRB" , cWrite ))

/*/{Protheus.doc} FConvType
Verifica o Tipo de dado do parâmetro e o retorna 
em uma String.
@author evandro.oliveira
@since 07/04/2016
@version 1.0
@param cPar, character, (Valor do Parâmetro)
@return ${string}, ${string com o tipo de dado}
/*/
Static Function FConvType(cPar)

Local cString as char

cString := ""

If ValType(cPar) == "L"
	cString := IIf(cPar,'.T.','.F.')
ElseIf ValType(cPar) == "D"
	cString := "'" + DTOC(cPar)	+ "'"
ElseIf ValType(cPar) == "N"
	cString := AllTrim(Str(cPar))
ElseIf ValType(cPar) == "C"
	cString := cPar
Else
	MsgInfo(STR0123) //"Problemas na tentativa de gravar o profile dos parâmetros."
EndIf
	
Return cString

/*/{Protheus.doc} FLoadProf
Lê o arquivo de profile e "alimenta" os parâmetros
@author evandro.oliveira
@since 07/04/2016
@version 1.0
@return ${lRetorno}, ${Informa se a rotina foi executada com sucesso}
/*/
Static Function FLoadProf(aParamT)

Local nJ			as numeric
Local cBarra 		as char
Local cUserName		as char
Local cNomeProf 	as char
Local aParLoad		as array
Local aAuxPar		as array
Local lRetorno		as logical

Private cLinha		as char

nJ			:=	0
cBarra 		:= 	Iif ( IsSrvUnix() , "/" , "\" )
cUserName	:= __cUserID
cNomeProf 	:= ""
aParLoad	:= {}
aAuxPar		:= {}
lRetorno	:= .F.

cLinha		:=	""

If !ExistDir ( cBarra + "PROFILE" + cBarra )
	Makedir ( cBarra + "PROFILE" + cBarra )
EndIf

cNomeProf	:=	FunName() +"_" +cUserName
If File ( cBarra + "PROFILE" + cBarra + Alltrim ( cNomeProf ) + ".PRB" )

	If FT_FUse ( cBarra + "PROFILE" + cBarra + Alltrim ( cNomeProf ) + ".PRB" ) <> -1

		FT_FGoTop ()
		While ( !FT_FEof () )
			cLinha := FT_FReadLn () 
			aAdd(aParLoad,&(cLinha))
			FT_FSkip ()
		Enddo		
		If FT_FUse() != -1
			lRetorno := .T.
		EndIf
		
		If Len(aParLoad) == Len(aParamT)
			For nJ := 1 To Len(aParLoad)		
				If aParLoad[nJ][2] == "D"
					aParamT[nJ] := CTOD(aParLoad[nJ][1])
				Else
					aParamT[nJ] := aParLoad[nJ][1]
				EndIf	
			Next nJ
		Else
			lRetorno := .F.
		EndIf
	EndIf
EndIf
Return (lRetorno)

/*/{Protheus.doc} TafC1EFil
Retorna o codigo das filiais cadastradas no complemento de empresa
@author evandro.oliveira
@since 05/06/2016
@version 1.0
@return ${cCodFil}, ${String contendo os codigos das filiais separados
por vígula}
/*/
Static Function TafC1EFil()

	Local cCodFil	as character
	Local nX		as numeric
	Local aCodFil	as array
	
	cCodFil	:=	""
	nX		:=	0
	aCodFil	:=	TAFCodFilErp()


	If Len( aCodFil ) == 0
		ConOut( ProcName() + " - " + STR0082 ) //"Tabela C1E sem cadastro de filiais."
		//Tratamento para evitar erro na Clausula IN ( SQL )
		cCodFil := Iif( Empty( AllTrim( cCodFil ) ), "''", cCodFil )
	Else
		//Atribuo as filiais ( TAFFIL ) relacionadas a empresa que executou
		//o Job a uma string que será utilizada na cláusula WHERE
		For nX := 1 to Len( aCodFil )
			cCodFil += "'" + AllTrim( aCodFil[nX] ) + "', "
		Next nX
		//Retiro os dois últimos caracteres ", "
		cCodFil := SubStr( cCodFil, 1, Len( cCodFil ) - 2 )
	EndIf
	
	aSize(aCodFil,0)

Return cCodFil
