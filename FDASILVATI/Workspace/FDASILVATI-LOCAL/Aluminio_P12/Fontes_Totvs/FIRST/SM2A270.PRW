#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SM2A270.CH"
#INCLUDE "ISAMQRY.CH"
#INCLUDE "SDIC.CH"
#DEFINE TAMARQNCM 12000
//-------------------------------------------------------------------
/*/{Protheus.doc} SM2A270
Cadastro de NCM e NBS

@author Thiago Oliveira Santos
@since 27/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function SM2A270()
Local aRotina    := MenuDef()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetAlias("SYD")
oBrowse:SetaRotina(aRotina)

//Abre o Video de Treinamento da rotina
M2A270Video(.F.)

// Titulo da Browse
oBrowse:SetDescription(STR0008) //"Cadastro de NCM e NBS"

// Remove os botões de navegação na edição ou visualização do model
oBrowse:SetUseCursor(.F.)

oBrowse:Activate() 

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDEF
MenuDef
@author Thiago Oliveira Santos
@since 27/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef() 
Local aRet       := {}

// Utilizando um menu que ja existe em outra aplicacao 
ADD OPTION aRet TITLE STR0001 	ACTION 'VIEWDEF.SM2A270' OPERATION 2  ACCESS 0 //"Visualizar"
ADD OPTION aRet TITLE STR0002   ACTION 'VIEWDEF.SM2A270' OPERATION 3  ACCESS 0 //"Incluir"
ADD OPTION aRet TITLE STR0003   ACTION 'VIEWDEF.SM2A270' OPERATION 4  ACCESS 0 //"Alterar"
ADD OPTION aRet TITLE STR0012   ACTION 'VIEWDEF.SM2A270' OPERATION 5  ACCESS 0 //"Excluir"
ADD OPTION aRet TITLE STR0004   ACTION 'ImpNCMNBS()'	 OPERATION 3  ACCESS 0 //"Importar CSV" 
ADD OPTION aRet TITLE STR0018   ACTION 'M2A270Video(.T.)' OPERATION 3  ACCESS 0 //"Vídeo de Treinamento"
Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
ModelDef
@author Thiago Oliveira Santos
@since 27/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
// Cria a estrutura a ser usada no Modelo de Dados
Local oStruSYD := FWFormStruct( 1, "SYD", /*bAvalCampo*/,/*lViewUsado*/ )
Local oModel 
Local cCest
 
// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New("SM2A270", {|oMdl|A270Pre(oMdl,@cCest)}, {|oMdl|A270TudoOK(oMdl,cCest)}, /*bCommit*/, /*bCancel*/ )

// Adiciona ao modelo uma estrutura de formulário de edição por campo
oModel:AddFields( "SYDMASTER", /*cOwner*/, oStruSYD, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )

// Adiciona a descricao do Modelo de Dados
oModel:SetDescription(STR0007)

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( "SYDMASTER" ):SetDescription(STR0007)

Return oModel 

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
ViewDef
@author Thiago Oliveira Santos
@since 27/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oModel   := FWLoadModel( "SM2A270" )
// Cria a estrutura a ser usada na View
Local oStruSYD := FWFormStruct( 2, "SYD" )
Local oView  
Local cCampos := {}

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_SYD_VEND", oStruSYD, "SYDMASTER" )

// Força o fechamento da tela ao salvar o model
oView:SetCloseOnOk({|| .T.})

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ImpNCMNBS
Importa o arquivo de NCM/NBS do IBPT

@return Verdadeiro se a importação foi bem sucedida, falso caso contrário
@author thiago.santos
@since 04/06/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function ImpNCMNBS()
Local cFile
Local lRet := .T.
Local aCont
Local lFinish := .F.
Local nOpcA
Local aCadFil   := FWFilManut( cFilAnt )
Private cCodMun:= aCadFil[3][1][16]
Private cVerNCMNBS := ""
Private cLogNCMNBS := ""
Private nCntNCMNBS := 0
Private aCampos := {"CODIGO", "EX", "TIPO", "DESCRICAO", "NACIONALFEDERAL", "IMPORTADOSFEDERAL", "ESTADUAL", "MUNICIPAL"}
Private aPosicao:= {1, 2, 3, 4, 5, 6, 7, 8}

DEFINE MSDIALOG oDlg FROM  135,300 TO 280,610 TITLE OemToAnsi("Importar tabela ncm/nbs") PIXEL	//"Liberar CQ" Adalto
	@ 022,017 SAY OemtoAnsi("Código IBGE")	SIZE 40,7 	OF oDlg PIXEL //"Produto"
	@ 021,060 MSGET oCodMun VAR cCodMun Picture FieldDic("YD_CODMUN",SD_FPICTURE,"SYD") SIZE 68,09 OF oDlg PIXEL
	// --------------------------------------------------------------
	// Cria a consulta padrão para o objeto
	// --------------------------------------------------------------
	FstLookUp("MUN2", cCodMun, oCodMun)
	@ 040,041 BUTTON "OK" SIZE 35 ,11  FONT oDlg:oFont ACTION (nOpcA:=1,oDlg:End()) OF oDlg PIXEL  //'OK'
	@ 040,081 BUTTON "Cancelar" SIZE 35 ,11  FONT oDlg:oFont ACTION (nOpcA:=0,oDlg:End()) OF oDlg PIXEL  //'Cancelar'
	ACTIVATE MSDIALOG oDlg CENTERED
	
If nOpcA == 1
	cFile:=cGetFile("Arquivo CSV (*.CSV)  |*.CSV |","CSV(CSV)",1,"",.T.)
	If !Empty(cFile)
		Processa({||;
			ProcRegua( TAMARQNCM ),; //Não se sabe a quantidade de registros
			aCont := ImpDelim(cFile, ";", "SYD", ;
					{|aLine, nLine, cTabela| VldNCMNBS(aLine, nLine, @lFinish) },;
					{|| !@lFinish },;
					@lFinish);
		})
		lRet := (aCont[1] == 0)
		If lRet .And. !lFinish
			MsgInfo(STR0013)
		Else
			VisLog(STR0014, cLogNCMNBS)
		EndIf
	EndIf
EndIf	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} VldNCMNBS
Validação para cada linha do arquivo CSV do IBPT

@param aLine Linha a ser analisada
@param nLine Número da linha no arquivo

@return Return
@author thiago.santos
@since 28/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function VldNCMNBS(aLine, nLine, lFinish)
Local lRet      := .T.
Local nI        := 0
Local nPos      := 0
Local cCodigo   := ""
Local cTipo     := ""
Local cExTIPI   := ""
Local nAliqNac  := 0
Local nAliqImp  := 0
Local nAliqEst  := 0
Local nAliqMun  := 0
Local cLinhaTxt := ""
Local cError    := ""
Local oErr

TRY

	If nLine == 1
		For nI := 1 To 8 // 8 É o numero de colunas que importa para nós até a versão atual. Não precisamos ler além disso.
			If (nPos := aScan(aCampos, cCodigo := Upper(aLine[nI]))) <= 0
				cLogNCMNBS += cCodigo+": "+STR0009+CRLF
				lRet := .F.
			Else
				aPosicao[nPos] := nI
			EndIf
		Next
	EndIf
	
	If nLine == 2 //A partir da versão 14.2.a, temos informações como versão e prazo de vigência na segunda linha do arquivo.
		cVerNCMNBS := aLine[11]
		If !(CtoD(aLine[9]) <= Date() .And. CtoD(aLine[10]) >= Date())
			SmHELP(2, STR0019, STR0020, STR0021)
			cLogNCMNBS += STR0020+CRLF
			lFinish := .T.
		EndIf
	EndIf

CATCH TO oErr
	SmHelp(2, "ARQINVALID", STR0022, STR0023) //"Formato do arquivo inválido"###"Caso esteja tentando importar o arquivo correto, entre em contato com o suporte técnico"
ENDTRY

//-------------------------------------------------------------------------
//Caso exista diferenças no layout das próximas versões, incluir um novo IF
//para tratamento com a condição no formato: cVerNCMNBS >= "VERSAO"
//------------------------------------------------------------------------- 
If empty(oErr)
	If !lFinish .And. nLine >= 2
		nCntNCMNBS++
		If !SYDGet("CODIGO", @aLine, @aCampos, @cCodigo, @cError, @lFinish) .Or. ;
			!SYDGet("TIPO", @aLine, @aCampos, @cTipo, @cError, @lFinish) .Or. ;
			!SYDGet("EX", @aLine, @aCampos, @cExTIPI, @cError, @lFinish) .Or. ;
			!SYDGet("NACIONALFEDERAL", @aLine, @aCampos, @nAliqNac, @cError, @lFinish) .Or. ;
			!SYDGet("IMPORTADOSFEDERAL", @aLine, @aCampos, @nAliqImp, @cError, @lFinish) .Or. ;
			!SYDGet("ESTADUAL", @aLine, @aCampos, @nAliqEst, @cError, @lFinish) .Or. ;
			!SYDGet("MUNICIPAL", @aLine, @aCampos, @nAliqMun, @cError, @lFinish)
			//
			If Len(cLogNCMNBS) < 10000
				cLogNCMNBS += STR0006+Str(nLine, 10,0)+", "+cError+CRLF
			ElseIf Len(cLogNCMNBS) < 10003
				cLogNCMNBS += "..."
			Endif
			lRet := .F.
		Else
			cLinhaTxt := STR0011+" "+Str(nLine,10,0)+": "+cCodigo+", "+	cTipo+", "+	cExTIPI
			IncProc(cLinhaTxt)	//"Importando: ###"
			If ncNTncmnbs >= TAMARQNCM
				ncNTncmnbs := 0
				ProcRegua(TAMARQNCM) //Se passar o tamanho estimado reseta regua
			EndIf
	
			dbSelectArea("SYD")
			dbSetOrder(1)
			If !dbSeek(xFilial("SYD")+cCodigo+cTipo+cExTIPI+cCodMun)
				RecLock("SYD",.T.)
				YD_FILIAL := xFilial("SYD")
				YD_CODIGO := cCodigo
				YD_TIPO := cTipo
				YD_EXTIPI := cExTIPI
				YD_CODMUN := cCodMun
			Else
				RecLock("SYD",.F.)
			EndIf
			YD_ALIQNAC := nAliqNac
			YD_ALIQIMP := nAliqImp
			YD_ALIQEST := nAliqEst
			YD_ALIQMUN := nAliqMun
			MSUnLock()
		EndIf
	EndIf
Else
	cLogNCMNBS := STR0022 //"Formato do arquivo inválido"
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SYDGet
Trata linha do arquivo de importação de Movimento de associações comerciais,
e a adequa para o padrão do Sistema

@param aLine Matriz com a linha
@param nI Posição a tratar

@return Valor tratado
@author thiago.santos
@since 27/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SYDGet(cCampo, aValores, aCampos, uValor, cError, lFinish)
//Deve-se manter uRet como nil caso o valor não deva ser aplicado
//Deve-se preencher cError se houver problema na validação
Local lRet       := .T.
Local nI         := aScan(aCampos, cCampo := Upper(cCampo))
Local oerr
If nI == 0
	cError := cCampo+": "+STR0010
	lRet := .F.
Else
	//-------------------------------------------------------------------------
	//Caso exista diferenças no layout das próximas versões, incluir um novo IF
	//para tratamento com a condição no formato: cVerNCMNBS >= "VERSAO"
	//-------------------------------------------------------------------------

	TRY
		Do Case
			Case cCampo == "EX" //Se tem excessão de TIPI
				uValor := PadL(Alltrim(aValores[aPosicao[nI]]), TamSX3("YD_EXTIPI")[1], "0")
			Case cCampo == "TIPO" //Tipo: se é NCM ou NBS 
				uValor := PadR(IIF(aValores[aPosicao[nI]] == "0", "1", "2"), TamSX3("YD_TIPO")[1])
			Case cCampo == "CODIGO" //Campo 1 é o código do NCM
				uValor := PadR(aValores[aPosicao[nI]], TamSX3("YD_CODIGO")[1])
			Case cCampo $ "NACIONALFEDERAL;IMPORTADOSFEDERAL;ESTADUAL;MUNICIPAL"
				uValor := Val(aValores[aPosicao[nI]])
		EndCase
	CATCH TO oErr
		MsgInfo(oErr:ErrorStack)
	ENDTRY
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} m2a270VTip
Validação do campo Ex TIPI

@return Verdadeiro se o campo é válido, falso se não
@author thiago.santos
@since 27/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function m2a270VTip()
Local lRet       := .T.

If M->YD_EXTIPI != PADL(ALLTRIM(M->YD_EXTIPI), Len(SYD->YD_EXTIPI), "0")
	HELP(2,"EXTIPI",STR0016,STR0017)
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M2A270Video(lForce)
Faz chamada ao youtube abrindo o vídeo de treinamento da rotina

@Param lForce, lógico, Se .T. força a abertura do vídeo sem a verificar a tabela USRWIZ

@author Janaina Jesus
@since 06/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function M2A270Video(lForce)
Local aPage := {}

Default lForce     := .F.

aPage:= {STR0008, "SMWIZARDCOMPONENT", "001",{ ;
			{"URL", "www.youtube.com/embed/6PGTWZHDCsM"},;
			{"SHARE","http://www.youtube.com/watch?v=6PGTWZHDCsM"},;
			{"FORCE",lForce}}}

WizVideo(aPage)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M2A270CEST()
Adiciona alguns CEST padrões para tabela de NCM. Também atualiza o CEST de produtos
que tenham algum desses NCMs
@author Mateus Boiani
@since 19/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function M2A270CEST()
Local aArea := GetArea()
Local aCEST := {}
Local nX := 0

AADD(aCEST,{"3815.12.10","01.001.00"})
AADD(aCEST,{"3815.12.90","01.001.00"})
AADD(aCEST,{"3918.10.00","01.003.00"})
AADD(aCEST,{"3923.30.00","01.004.00"})
AADD(aCEST,{"3926.30.00","01.005.00"})
AADD(aCEST,{"5910.00.00","01.006.00"})
AADD(aCEST,{"4016.93.00","01.007.00"})
AADD(aCEST,{"4016.10.10","01.008.00"})
AADD(aCEST,{"4016.99.90","01.009.00"})
AADD(aCEST,{"5705.00.00","01.009.00"})
AADD(aCEST,{"5903.90.00","01.010.00"})
AADD(aCEST,{"5909.00.00","01.011.00"})
AADD(aCEST,{"6506.10.00","01.013.00"})
AADD(aCEST,{"7007.11.00","01.015.00"})
AADD(aCEST,{"7007.21.00","01.015.00"})
AADD(aCEST,{"7009.10.00","01.016.00"})
AADD(aCEST,{"7014.00.00","01.017.00"})
AADD(aCEST,{"7311.00.00","01.018.00"})
AADD(aCEST,{"7311.00.00","01.019.00"})
AADD(aCEST,{"8007.00.90","01.023.00"})
AADD(aCEST,{"8302.10.00","01.026.00"})
AADD(aCEST,{"8302.30.00","01.026.00"})
AADD(aCEST,{"8414.10.00","01.033.00"})
AADD(aCEST,{"8413.91.90","01.035.00"})
AADD(aCEST,{"8414.90.10","01.035.00"})
AADD(aCEST,{"8414.90.39","01.035.00"})
AADD(aCEST,{"8421.23.00","01.037.00"})
AADD(aCEST,{"8421.29.90","01.038.00"})
AADD(aCEST,{"8424.10.00","01.040.00"})
AADD(aCEST,{"8421.31.00","01.041.00"})
AADD(aCEST,{"8421.39.20","01.042.00"})
AADD(aCEST,{"8425.42.00","01.043.00"})
AADD(aCEST,{"8431.10.10","01.044.00"})
AADD(aCEST,{"8433.90.90","01.045.00"})
AADD(aCEST,{"8481.10.00","01.046.00"})
AADD(aCEST,{"8481.80.92","01.048.00"})
AADD(aCEST,{"8507.10.00","01.053.00"})
AADD(aCEST,{"8512.90.00","01.055.00"})
AADD(aCEST,{"8517.12.13","01.056.00"})
AADD(aCEST,{"8518.50.00","01.058.00"})
AADD(aCEST,{"8525.60.10","01.060.00"})
AADD(aCEST,{"8527.21.90","01.062.00"})
AADD(aCEST,{"8521.90.90","01.062.00"})
AADD(aCEST,{"8529.10.90","01.063.00"})
AADD(aCEST,{"8534.00.00","01.064.00"})
AADD(aCEST,{"8536.10.00","01.066.00"})
AADD(aCEST,{"8536.20.00","01.067.00"})
AADD(aCEST,{"8536.50.90","01.070.00"})
AADD(aCEST,{"8544.20.00","01.073.00"})
AADD(aCEST,{"8544.30.00","01.074.00"})
AADD(aCEST,{"8716.90.90","01.078.00"})
AADD(aCEST,{"9030.33.21","01.082.00"})
AADD(aCEST,{"9031.80.40","01.083.00"})
AADD(aCEST,{"9104.00.00","01.085.00"})
AADD(aCEST,{"9401.20.00","01.086.00"})
AADD(aCEST,{"9401.90.90","01.086.00"})
AADD(aCEST,{"9613.80.00","01.087.00"})
AADD(aCEST,{"4504.90.00","01.089.00"})
AADD(aCEST,{"6812.99.10","01.089.00"})
AADD(aCEST,{"4823.40.00","01.090.00"})
AADD(aCEST,{"3919.10.00","01.091.00"})
AADD(aCEST,{"3919.90.00","01.091.00"})
AADD(aCEST,{"8708.29.99","01.091.00"})
AADD(aCEST,{"8412.31.10","01.092.00"})
AADD(aCEST,{"8413.19.00","01.093.00"})
AADD(aCEST,{"8413.50.90","01.093.00"})
AADD(aCEST,{"8413.81.00","01.093.00"})
AADD(aCEST,{"8413.60.19","01.094.00"})
AADD(aCEST,{"8413.70.10","01.094.00"})
AADD(aCEST,{"8414.59.10","01.095.00"})
AADD(aCEST,{"8414.59.90","01.095.00"})
AADD(aCEST,{"8421.39.90","01.096.00"})
AADD(aCEST,{"8501.10.19","01.097.00"})
AADD(aCEST,{"8501.31.10","01.098.00"})
AADD(aCEST,{"8504.50.00","01.099.00"})
AADD(aCEST,{"8512.30.00","01.101.00"})
AADD(aCEST,{"9027.10.00","01.103.00"})
AADD(aCEST,{"4008.11.00","01.104.00"})
AADD(aCEST,{"5601.22.19","01.105.00"})
AADD(aCEST,{"5703.20.00","01.106.00"})
AADD(aCEST,{"5703.30.00","01.107.00"})
AADD(aCEST,{"5911.90.00","01.108.00"})
AADD(aCEST,{"6903.90.99","01.109.00"})
AADD(aCEST,{"7007.29.00","01.110.00"})
AADD(aCEST,{"7314.50.00","01.111.00"})
AADD(aCEST,{"7315.11.00","01.112.00"})
AADD(aCEST,{"7315.12.10","01.113.00"})
AADD(aCEST,{"8418.99.00","01.114.00"})
AADD(aCEST,{"8424.90.90","01.116.00"})
AADD(aCEST,{"8425.49.10","01.117.00"})
AADD(aCEST,{"8431.41.00","01.118.00"})
AADD(aCEST,{"8501.61.00","01.119.00"})
AADD(aCEST,{"8531.10.90","01.120.00"})
AADD(aCEST,{"9014.10.00","01.121.00"})
AADD(aCEST,{"9025.19.90","01.122.00"})
AADD(aCEST,{"9025.90.10","01.123.00"})
AADD(aCEST,{"9032.10.10","01.125.00"})
AADD(aCEST,{"9032.10.90","01.126.00"})
AADD(aCEST,{"9032.20.00","01.127.00"})
AADD(aCEST,{"2208.90.00","02.002.00"})
AADD(aCEST,{"2208.40.00","02.004.00"})
AADD(aCEST,{"2206.00.90","02.005.00"})
AADD(aCEST,{"2208.90.00","02.005.00"})
AADD(aCEST,{"2208.20.00","02.006.00"})
AADD(aCEST,{"2206.00.90","02.007.00"})
AADD(aCEST,{"2208.90.00","02.007.00"})
AADD(aCEST,{"2208.50.00","02.008.00"})
AADD(aCEST,{"2206.00.90","02.009.00"})
AADD(aCEST,{"2208.90.00","02.009.00"})
AADD(aCEST,{"2208.70.00","02.010.00"})
AADD(aCEST,{"2208.20.00","02.011.00"})
AADD(aCEST,{"2208.40.00","02.012.00"})
AADD(aCEST,{"2206.00.90","02.013.00"})
AADD(aCEST,{"2208.90.00","02.014.00"})
AADD(aCEST,{"2208.90.00","02.015.00"})
AADD(aCEST,{"2208.60.00","02.018.00"})
AADD(aCEST,{"2208.90.00","02.019.00"})
AADD(aCEST,{"2208.20.00","02.021.00"})
AADD(aCEST,{"2206.00.10","02.022.00"})
AADD(aCEST,{"2206.00.90","02.023.00"})
AADD(aCEST,{"2208.90.00","02.023.00"})
AADD(aCEST,{"2106.90.10","03.009.00"})
AADD(aCEST,{"2202.90.00","03.010.00"})
AADD(aCEST,{"2203.00.00","03.012.00"})
AADD(aCEST,{"2202.90.00","03.013.00"})
AADD(aCEST,{"2203.00.00","03.014.00"})
AADD(aCEST,{"3826.00.00","06.010.00"})
AADD(aCEST,{"2710.20.00","06.012.00"})
AADD(aCEST,{"2716.00.00","07.001.00"})
AADD(aCEST,{"4016.99.90","08.001.00"})
AADD(aCEST,{"4417.00.10","08.002.00"})
AADD(aCEST,{"4417.00.90","08.002.00"})
AADD(aCEST,{"8202.20.00","08.005.00"})
AADD(aCEST,{"8202.91.00","08.006.00"})
AADD(aCEST,{"8209.00.11","08.015.00"})
AADD(aCEST,{"9017.20.00","08.021.00"})
AADD(aCEST,{"9017.90.90","08.021.00"})
AADD(aCEST,{"9025.11.90","08.022.00"})
AADD(aCEST,{"9025.90.10","08.022.00"})
AADD(aCEST,{"9025.90.90","08.023.00"})
AADD(aCEST,{"8504.10.00","09.003.00"})
AADD(aCEST,{"8543.70.99","09.005.00"})
AADD(aCEST,{"3824.50.00","10.002.00"})
AADD(aCEST,{"3214.90.00","10.003.00"})
AADD(aCEST,{"3925.10.00","10.015.00"})
AADD(aCEST,{"3925.10.00","10.017.00"})
AADD(aCEST,{"3925.20.00","10.018.00"})
AADD(aCEST,{"3925.30.00","10.019.00"})
AADD(aCEST,{"6810.19.00","10.022.00"})
AADD(aCEST,{"6901.00.00","10.025.00"})
AADD(aCEST,{"6906.00.00","10.029.00"})
AADD(aCEST,{"6912.00.00","10.032.00"})
AADD(aCEST,{"7007.19.00","10.036.00"})
AADD(aCEST,{"7007.29.00","10.037.00"})
AADD(aCEST,{"7214.20.00","10.040.00"})
AADD(aCEST,{"7308.90.10","10.041.00"})
AADD(aCEST,{"7214.20.00","10.042.00"})
AADD(aCEST,{"7308.90.10","10.043.00"})
AADD(aCEST,{"7217.10.90","10.044.00"})
AADD(aCEST,{"7308.30.00","10.047.00"})
AADD(aCEST,{"7308.40.00","10.048.00"})
AADD(aCEST,{"7308.40.00","10.049.00"})
AADD(aCEST,{"7308.90.90","10.050.00"})
AADD(aCEST,{"7313.00.00","10.052.00"})
AADD(aCEST,{"7315.11.00","10.054.00"})
AADD(aCEST,{"7315.12.90","10.055.00"})
AADD(aCEST,{"7315.82.00","10.056.00"})
AADD(aCEST,{"7411.10.10","10.064.00"})
AADD(aCEST,{"7418.20.00","10.067.00"})
AADD(aCEST,{"7607.19.90","10.068.00"})
AADD(aCEST,{"7609.00.00","10.070.00"})
AADD(aCEST,{"7615.20.00","10.072.00"})
AADD(aCEST,{"8302.41.00","10.074.00"})
AADD(aCEST,{"8302.10.00","10.076.00"})
AADD(aCEST,{"2828.90.11","11.001.00"})
AADD(aCEST,{"2828.90.19","11.001.00"})
AADD(aCEST,{"3206.41.00","11.001.00"})
AADD(aCEST,{"3808.94.19","11.001.00"})
AADD(aCEST,{"3401.20.90","11.002.00"})
AADD(aCEST,{"3402.20.00","11.005.00"})
AADD(aCEST,{"3924.10.00","11.009.00"})
AADD(aCEST,{"3924.90.00","11.009.00"})
AADD(aCEST,{"6805.30.10","11.009.00"})
AADD(aCEST,{"6805.30.90","11.009.00"})
AADD(aCEST,{"7323.10.00","11.011.00"})
AADD(aCEST,{"7413.00.00","12.006.00"})
AADD(aCEST,{"4015.11.00","13.010.00"})
AADD(aCEST,{"4015.19.00","13.010.00"})
AADD(aCEST,{"4014.10.00","13.011.00"})
AADD(aCEST,{"3926.90.90","13.014.00"})
AADD(aCEST,{"9018.90.99","13.014.00"})
AADD(aCEST,{"4813.10.00","14.003.00"})
AADD(aCEST,{"3924.10.00","15.003.00"})
AADD(aCEST,{"4011.50.00","16.005.00"})
AADD(aCEST,{"4013.20.00","16.009.00"})
AADD(aCEST,{"1704.90.10","17.001.00"})
AADD(aCEST,{"1806.31.10","17.002.00"})
AADD(aCEST,{"1806.31.20","17.002.00"})
AADD(aCEST,{"1806.32.10","17.003.00"})
AADD(aCEST,{"1806.32.20","17.003.00"})
AADD(aCEST,{"1806.90.00","17.004.00"})
AADD(aCEST,{"1806.90.00","17.005.00"})
AADD(aCEST,{"1806.90.00","17.006.00"})
AADD(aCEST,{"1704.90.90","17.007.00"})
AADD(aCEST,{"1806.90.00","17.008.00"})
AADD(aCEST,{"2202.90.00","17.009.00"})
AADD(aCEST,{"2202.10.00","17.010.00"})
AADD(aCEST,{"2202.90.00","17.011.00"})
AADD(aCEST,{"2202.10.00","17.016.00"})
AADD(aCEST,{"1901.10.20","17.018.00"})
AADD(aCEST,{"1901.10.10","17.019.00"})
AADD(aCEST,{"1901.10.90","17.020.00"})
AADD(aCEST,{"1901.10.30","17.020.00"})
AADD(aCEST,{"0401.10.10","17.021.00"})
AADD(aCEST,{"0401.20.10","17.021.00"})
AADD(aCEST,{"0401.10.10","17.021.01"})
AADD(aCEST,{"0401.20.10","17.021.01"})
AADD(aCEST,{"0401.40.10","17.022.00"})
AADD(aCEST,{"0401.50.10","17.022.00"})
AADD(aCEST,{"0401.10.90","17.023.00"})
AADD(aCEST,{"0401.20.90","17.023.00"})
AADD(aCEST,{"0402.21.30","17.024.00"})
AADD(aCEST,{"0402.29.30","17.024.00"})
AADD(aCEST,{"0402.29.20","17.024.02"})
AADD(aCEST,{"0403.90.00","17.027.00"})
AADD(aCEST,{"0405.10.00","17.030.00"})
AADD(aCEST,{"1517.10.00","17.031.00"})
AADD(aCEST,{"1516.20.00","17.033.00"})
AADD(aCEST,{"1901.90.20","17.034.00"})
AADD(aCEST,{"1904.10.00","17.035.00"})
AADD(aCEST,{"1904.90.00","17.035.00"})
AADD(aCEST,{"1905.90.90","17.036.00"})
AADD(aCEST,{"2005.20.00","17.037.00"})
AADD(aCEST,{"2103.20.10","17.039.00"})
AADD(aCEST,{"2103.90.21","17.040.00"})
AADD(aCEST,{"2103.90.91","17.040.00"})
AADD(aCEST,{"2103.10.10","17.041.00"})
AADD(aCEST,{"2103.30.10","17.042.00"})
AADD(aCEST,{"2103.30.21","17.043.00"})
AADD(aCEST,{"2103.90.11","17.044.00"})
AADD(aCEST,{"2103.20.10","17.046.00"})
AADD(aCEST,{"1704.90.90","17.047.00"})
AADD(aCEST,{"1904.20.00","17.047.00"})
AADD(aCEST,{"1904.90.00","17.047.00"})
AADD(aCEST,{"1806.31.20","17.048.00"})
AADD(aCEST,{"1806.32.20","17.048.00"})
AADD(aCEST,{"1806.90.00","17.048.00"})
AADD(aCEST,{"1101.00.10","17.049.00"})
AADD(aCEST,{"1101.00.20","17.050.00"})
AADD(aCEST,{"1901.20.00","17.051.00"})
AADD(aCEST,{"1901.90.90","17.051.00"})
AADD(aCEST,{"1902.30.00","17.052.00"})
AADD(aCEST,{"1902.40.00","17.053.01"})
AADD(aCEST,{"1905.20.90","17.056.00"})
AADD(aCEST,{"1905.20.10","17.057.00"})
AADD(aCEST,{"1905.90.20","17.061.00"})
AADD(aCEST,{"1905.90.10","17.065.00"})
AADD(aCEST,{"1905.90.90","17.067.00"})
AADD(aCEST,{"1905.10.00","17.068.00"})
AADD(aCEST,{"1905.90.90","17.069.00"})
AADD(aCEST,{"1507.90.11","17.071.00"})
AADD(aCEST,{"1510.00.00","17.074.00"})
AADD(aCEST,{"1512.19.11","17.075.00"})
AADD(aCEST,{"1512.29.10","17.075.00"})
AADD(aCEST,{"1515.19.00","17.077.00"})
AADD(aCEST,{"1515.29.10","17.078.00"})
AADD(aCEST,{"1512.29.90","17.079.00"})
AADD(aCEST,{"1517.90.10","17.080.00"})
AADD(aCEST,{"1601.00.00","17.083.00"})
AADD(aCEST,{"0210.20.00","17.089.00"})
AADD(aCEST,{"0210.99.00","17.089.00"})
AADD(aCEST,{"2006.00.00","17.097.01"})
AADD(aCEST,{"1211.90.90","17.101.00"})
AADD(aCEST,{"2106.90.90","17.101.00"})
AADD(aCEST,{"1701.99.00","17.103.00"})
AADD(aCEST,{"1701.91.00","17.104.02"})
AADD(aCEST,{"2008.19.00","17.110.00"})
AADD(aCEST,{"1901.90.90","17.113.00"})
AADD(aCEST,{"2101.11.90","17.113.00"})
AADD(aCEST,{"2101.12.00","17.113.00"})
AADD(aCEST,{"6911.10.10","18.001.00"})
AADD(aCEST,{"6911.10.90","18.002.00"})
AADD(aCEST,{"6912.00.00","18.003.00"})
AADD(aCEST,{"3213.10.00","19.001.00"})
AADD(aCEST,{"3916.20.00","19.002.00"})
AADD(aCEST,{"3926.10.00","19.003.00"})
AADD(aCEST,{"3926.90.90","19.005.00"})
AADD(aCEST,{"4802.20.90","19.006.00"})
AADD(aCEST,{"4811.90.90","19.006.00"})
AADD(aCEST,{"4802.54.99","19.008.00"})
AADD(aCEST,{"4802.57.99","19.008.00"})
AADD(aCEST,{"4816.20.00","19.008.00"})
AADD(aCEST,{"3703.10.10","19.010.00"})
AADD(aCEST,{"3703.10.29","19.010.00"})
AADD(aCEST,{"3703.20.00","19.010.00"})
AADD(aCEST,{"3703.90.10","19.010.00"})
AADD(aCEST,{"3704.00.00","19.010.00"})
AADD(aCEST,{"4802.20.00","19.010.00"})
AADD(aCEST,{"4810.13.90","19.011.00"})
AADD(aCEST,{"4816.10.00","19.012.00"})
AADD(aCEST,{"3920.20.19","19.013.00"})
AADD(aCEST,{"4806.20.00","19.014.00"})
AADD(aCEST,{"4808.10.00","19.015.00"})
AADD(aCEST,{"4810.22.90","19.016.00"})
AADD(aCEST,{"4820.10.00","19.019.00"})
AADD(aCEST,{"4820.20.00","19.020.00"})
AADD(aCEST,{"4820.30.00","19.021.00"})
AADD(aCEST,{"4820.40.00","19.022.00"})
AADD(aCEST,{"4820.50.00","19.023.00"})
AADD(aCEST,{"4820.90.00","19.024.00"})
AADD(aCEST,{"4909.00.00","19.025.00"})
AADD(aCEST,{"9608.10.00","19.026.00"})
AADD(aCEST,{"9608.20.00","19.027.00"})
AADD(aCEST,{"9608.30.00","19.028.00"})
AADD(aCEST,{"1211.90.90","20.001.00"})
AADD(aCEST,{"2712.10.00","20.002.00"})
AADD(aCEST,{"2814.20.00","20.003.00"})
AADD(aCEST,{"2847.00.00","20.004.00"})
AADD(aCEST,{"3006.70.00","20.005.00"})
AADD(aCEST,{"3303.00.10","20.007.00"})
AADD(aCEST,{"3303.00.20","20.008.00"})
AADD(aCEST,{"3304.10.00","20.009.00"})
AADD(aCEST,{"3304.20.10","20.010.00"})
AADD(aCEST,{"3304.20.90","20.011.00"})
AADD(aCEST,{"3304.30.00","20.012.00"})
AADD(aCEST,{"3304.91.00","20.013.00"})
AADD(aCEST,{"3304.99.10","20.014.00"})
AADD(aCEST,{"3304.99.90","20.016.00"})
AADD(aCEST,{"3305.10.00","20.017.00"})
AADD(aCEST,{"3305.20.00","20.018.00"})
AADD(aCEST,{"3305.30.00","20.019.00"})
AADD(aCEST,{"3305.90.00","20.021.00"})
AADD(aCEST,{"3306.10.00","20.023.00"})
AADD(aCEST,{"3306.20.00","20.024.00"})
AADD(aCEST,{"3306.90.00","20.025.00"})
AADD(aCEST,{"3307.10.00","20.026.00"})
AADD(aCEST,{"3307.20.10","20.027.00"})
AADD(aCEST,{"3307.20.90","20.029.00"})
AADD(aCEST,{"3307.30.00","20.031.00"})

dbSelectArea("SYD")
DbSetOrder(1)

For nX := 1 to len(aCEST)
	DbClearFilter()
	DbGoTop()
	ApplyFilter("YD_FILIAL == '" +  xFilial('SYD') +;
				 "' .AND. YD_CODIGO == '" + DelChar(aCEST[nX][1],{"."}) + "  " + "'")
	While !EOF()
		RecLock("SYD",.F.)
		YD_CEST := DelChar(aCEST[nX][2],{"."})
		MsUnlock()
		M2A270Prod(SYD->YD_CODIGO,SYD->YD_CEST)
		DbSkip()
	EndDO
Next

RestArea(aArea)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M2A270Prod()
Altera o CEST de todos os produtos que tenham o NCM = cNCM.
Retorna a quantidade de produtos alterados.
@author Mateus Boiani
@since 19/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function M2A270Prod(cNCM,cCEST)

Local aArea := GetArea()
Local nQuant := 0
DbSelectArea("SB1")
DbClearFilter()
DbSetOrder(1)
DbGoTop()
ApplyFilter("B1_FILIAL == '" + xFilial('SB1') +;
			"' .AND. B1_NCM == '" + DelChar(cNCM,{"."}) + "'")

While !EOF()
	RecLock("SB1",.F.)
	B1_CEST := DelChar(cCEST,{"."})
	MsUnlock()
	DbSkip()
	nQuant++
EndDo
DbClearFilter()
RestArea(aArea)

Return nQuant

//-------------------------------------------------------------------
/*/{Protheus.doc} A270TudoOK()
Pós-validação. Verifica se a CEST foi alterada para atualizar tabela de produtos
@author Mateus Boiani
@since 19/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------

Function A270TudoOK(oMdl, cCest)
Local lRet := .T.
Local nQuant

If oMdl:GetModel("SYDMASTER"):GetValue("YD_CEST") != cCest
	If MsgYesNo(STR0024)
		nQuant := M2A270Prod(DelChar(M->YD_CODIGO,{"."}),DelChar(oMdl:GetModel("SYDMASTER"):GetValue("YD_CEST"),{"."}))
		MsgInfo(Alltrim(STR(nQuant)) + " registro(s) alterado(s)")
	EndIf
EndIf

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} A270Pre()
Pré-validação.
@author Mateus Boiani
@since 19/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------

Function A270Pre(oMdl, cCest)
Local lRet := .T.

cCest := SYD->YD_CEST

Return lRet