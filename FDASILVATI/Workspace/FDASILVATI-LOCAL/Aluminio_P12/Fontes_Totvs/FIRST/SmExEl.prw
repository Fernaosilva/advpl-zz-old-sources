#Include 'Protheus.ch'
#Include 'FWMVCDEF.CH'
#Include 'ISAMQry.CH'
#Include 'SDIC.CH'

//AJUSTES E DESAGENDAMENTOS Z01
#Define AD_TPREG 01			//Tipo de Registro
#Define AD_DTARQ 02			//Data de geração do arquivo
#Define AD_SEQMOV 03			//Sequencia do movimento
#Define AD_AGENCIA 04		//Agencia
#Define AD_AUT 05				//Numero da autorização
#Define AD_BANCO 06			//Número do Banco
#Define AD_BAND 07			//Codigo da bandeira
#Define AD_BANDORI 08		//Codigo da bandeira de origem
#Define AD_CARTAO 09			//Codigo do Cartao
#Define AD_COMP 10			//Meio de compensação
#Define AD_CONTA 11			//Número da conta-corrente
#Define AD_DATA 12			//Data
#Define AD_DEBCRED 13		//D = Debito C = Credito
#Define AD_DTCV 14			//Data da transação
#Define AD_DTMOV 15			//Data do movimento
#Define AD_DTRVORI 16		//Data do RV de origem
#Define AD_DTSOL 17			//Data da solicitação
#Define AD_MESREF 19			//Mes de referencia
#Define AD_MOTI 20			//Codigo do Motivo
#Define AD_NETDES 21			//N = Ajuste NET D = Desagendamento
#Define AD_NRETEN 22			//Número de processo de retenção
#Define AD_NSU 23				//Número Sequencial Unico
#Define AD_NUMCB 24			//Número do processo de chargeback
#Define AD_NUMDOC 25			//Número da ordem de débito
#Define AD_NUMPV 26			//Número do ponto de venda
#Define AD_RVORI 27			//Número do Resumo
#Define AD_PARCELA 28		//Número da parcela
#Define AD_PEND 29			//Valor pendente
#Define AD_PVORI 30			//Número do PV original
#Define AD_REF 31				//Número de referência da carta/fax
#Define AD_RVORI 32			//Número do RV Original
#Define AD_TIPODEB 33		//Típo de Débito
#Define AD_TOTDEB 34			//Valor do Débito total
#Define AD_VALCANC 35		//Valor do cancelamento solicitado
#Define AD_VALCV 36			//Valor da transação original
#Define AD_VALOR 37			//Valor do lançamento
#Define AD_VALORI 38			//Valor Original
#Define AD_VALPC 39			//Valor da parcela
#Define AD_VALPCOR 40		//Valor original da parcela
#Define AD_CODREQ 42			//Código do Request
#Define AD_DTLIM 43			//Data limite de envio dos documentos
#Define AD_DESCAJ 44			//Descrição do ajuste
#Define AD_NSU 45				//Numero do comprovante de vendas

//LANCAMENTOS FINANCEIROS SZW
#Define LF_TPREG 01			//Tipo de Registro
#Define LF_DTARQ 02			//Data de geração do arquivo
#Define LF_SEQMOV 03			//Sequencia do movimento
#Define LF_AGENCIA 04		//Agencia
#Define LF_BANCO 05			//Número do Banco
#Define LF_BAND 06			//Codigo da bandeira
#Define LF_CONTA 07			//Número da conta-corrente
#Define LF_DEBCRED 08		//D = Debito C = Credito
#Define LF_DTLANC 09			//Data que será realizado o lançamento no domicílio bancário
#Define LF_DTMOV 10			//Data do movimento
#Define LF_DTRV 11			//Data do RV
#Define LF_NUMDOC 12			//Número da Ordem de Credito
#Define LF_NUMPV 13			//Número do Ponto de Venda
#Define LF_NUMRV 14			//Número do RV
#Define LF_PARCELA 15		//Parcela/Total
#Define LF_PVORI 16			//Número do PV de origem
#Define LF_STATUS 17			//Status do crédito
#Define LF_TPTRANS 18		//Tipo de transação
#Define LF_VALBRUT 19		//Valor Bruto
#Define LF_VALDESC 20		//Valor do desconto
#Define LF_VALOR 21			//Valor do lançamento
#Define LF_VALORI 22			//Valor Original
#Define LF_VENCORI 23		//Vencimento Original
#Define LF_QTDCV 24			//Quantidade de Comprovantes
#Define LF_GORJETA 25		//Valor da gorjeta
#Define LF_RJTADO 26			//Valor rejeitado
#Define LF_TXEMB 27			//Valor da taxa de embarque
#Define LF_BAIXA 28			//Status da baixa

//Comprovantes de Vendas - Z02
#Define CV_TPREG 01			//Tipo de Registro
#Define CV_DTARQ 02			//Data de geração do arquivo
#Define CV_SEQMOV 03			//Sequencia do movimento
#Define CV_BAND 04			//Codigo da bandeira
#Define CV_BILHET1 05		//Numero do bilhete (Companhias aereas)
#Define CV_BILHET2 06		//Numero do bilhete (Companhias aereas)
#Define CV_BILHET3 07		//Numero do bilhete (Companhias aereas)
#Define CV_BILHET4 08		//Numero do bilhete (Companhias aereas)
#Define CV_CARTAO 09			//Codigo do Cartao
#Define CV_COTACAO 10		//Valor da cotação do dolar
#Define CV_DTCOT 11			//Data da cotação
#Define CV_DTCV 12			//Data do comprovante
#Define CV_DTMOV 13			//Data da movimentação bancária (recebimento)
#Define CV_GORJETA 14		//Valor da gorjeta ou outros serviços
#Define CV_HRTRANS 15		//Hora da transação
#Define CV_NSU 16				//Numero do comprovante
#Define CV_NUMAUT 17			//Número da autorização
#Define CV_NUMPV 18			//Número do ponto de venda
#Define CV_NUMRV 19			//Numero do RV
#Define CV_PAIS 20			//País
#Define CV_NPARCEL 21		//Numero da parcela
#Define CV_REF 22				//Número de referência da carta/fax
#Define CV_STATUS 23			//Status do comprovante
#Define CV_TERM 24			//Número do terminal
#Define CV_TPCAPT 25			//Tipo de captura
#Define CV_VAL1PAR 26		//Valor da primeira parcela
#Define CV_VALBRUT 27		//Valor bruto
#Define CV_VALDESC 28		//Valor do desconto
#Define CV_VALOR 29			//valor liquido
#Define CV_VALPARC 30		//valor das demais parcelas
#Define CV_TXEMB 31			//valor da taxa de embarque
#Define CV_BAIXA 32			//status da baixa do comprovante (1- valor não recebido, 2- valor recebido, 3- título baixado)


//Totalizadores EEFI
#Define	TP_EFIVLCN	1		//valor total de creditos normais
#Define	TP_EFIVLRA	2		//valor total antecipado
#Define	TP_EFIVAJC	3		//valor total de ajustes a credito
#Define	TP_EFIVAJD	4		//valor total de ajustes a debito

#Define	TT_EFINMAT	1		//tot matr
#Define	TT_EFINREG	2		//tot reg
#Define	TT_EFIVLCN	3		//valor total de creditos normais
#Define	TT_EFIVLRA	4		//valor total antecipado
#Define	TT_EFIVAJC	5		//valor total de ajustes a credito
#Define	TT_EFIVAJD	6		//valor total de ajustes a debito

//Totalizadores EVC
#Define	TP_EVCVBRT	1		//vlr tot bruto
#Define	TP_EVCVREJ	2		//vlr tot rej
#Define	TP_EVCVROT	3		//vlr tot rot
#Define	TP_EVCVPAR	4		//vlr tot parc
#Define	TP_EVCVIAT	5		//valor tot parc iata
#Define	TP_EVCVDLR	6		//vlr tot dlr
#Define	TP_EVCVDSC	7		//vlr tot desc 
#Define	TP_EVCVLIQ	8		//vlr tot liq
#Define	TP_EVCVGRJ	9		//vlr tot gorj
#Define	TP_EVCVEMB	10		//vlr tot tx emb

#Define	TT_EVCQMAT	1		//qtde matr
#Define	TT_EVCQREG	2		//qtde reg
#Define	TT_EVCVBRT	3		//vlr tot bruto
#Define	TT_EVCVREJ	4		//vlr tot rej
#Define	TT_EVCVROT	5		//vlr tot rot
#Define	TT_EVCVPAR	6		//vlr tot parc
#Define	TT_EVCVIAT	7		//valor tot parc iata
#Define	TT_EVCVDLR	8		//vlr tot dlr
#Define	TT_EVCVDSC	9		//vlr tot desc 
#Define	TT_EVCVLIQ	10		//vlr tot liq
#Define	TT_EVCVGRJ	11		//vlr tot gorj
#Define	TT_EVCVEMB	12		//vlr tot tx emb

//Totalizadores EVD
#Define	TP_EVDRV	1			//tot rv
#Define	TP_EVDCV	2			//tot cv
#Define	TP_EVDBRT	3				//tot brut
#Define	TP_EVDDSC	4				//tot desc
#Define	TP_EVDLIQ	5				//tot liq
#Define	TP_EVDPRE	6				//tot pre
#Define	TP_EVDDSCP	7				//tot desc pre
#Define	TP_EVDLIQP	8				//tot liq pre

#Define	TM_EVDRV	1				//tot rv
#Define	TM_EVDCV	2				//tot cv
#Define	TM_EVDBRT	3				//tot brut
#Define	TM_EVDDSC	4				//tot desc
#Define	TM_EVDLIQ	5				//tot liq
#Define	TM_EVDPRE	6				//tot pre
#Define	TM_EVDDSCP	7				//tot desc pre
#Define	TM_EVDLIQP	8				//tot liq pre					

#Define	TT_EVDRV	1				//tot rv
#Define	TT_EVDCV	2				//tot cv
#Define	TT_EVDBRT	3				//tot brut
#Define	TT_EVDDSC	4				//tot desc
#Define	TT_EVDLIQ	5				//tot liq
#Define	TT_EVDPRE	6				//tot pre
#Define	TT_EVDDSCP	7				//tot desc pre
#Define	TT_EVDLIQP	8				//tot liq pre
#Define	TT_EVDQREG	9				//tot reg

/*/{Protheus.doc} SmExEl
Função principal do extrato eletrônico.

@author Paulo Vinicius Santos Barbosa
@since 06/02/2015
@version 1.0
/*/
Function SmExEl()
Local oBrowse
Local cDir    := Space(250)
Local aFiles := {}
local nCount := 0
local nX     := 0
local lCopied
Local aErros := {}
Local cArqErr	:= ""

//Ao abrir a rotina pela primeira vez, a tela de configurações será exibida.
If Empty(GetMv("MV_REDEDIR"))
	RedeCfg()
EndIf

cDir := GetMv("MV_REDEDIR")

//Pesquisar diretório padrão de arquivos rede atras de arquivos do extrato eletrônico,
//e fazer a importação automatica, caso o parâmetro MV_REDEAI seja .T.
If !Empty(cDir) .And. GetMV("MV_REDEAI") == .T.

	if substr(cdir,len(cdir),1) != '\'
		cDir := Alltrim(cdir) + '\'
	EndIf
	aDir(cDir + "*.TXT", aFiles )
	aFilSel := SelFiles(aFiles, cDir)

	nCount := Len( aFilSel )
	FwMSGRun(, {|nX| AutoImp(nCount, @nX, @aErros, aFilSel, cDir)}, "Importando arquivos do Extrato Eletrônico."/* Arquivo: " + alltrim(str(nX)) + " de " + alltrim(str(ncount))*/)
	If Len(aErros)>0
		For nX:= 1 to Len(aErros)
			cArqErr += aErros[nX][1]+ IIF(aErros[nX][2]=="1", " - SEQUÊNCIA INVÁLIDA ", IIF(aErros[nX][2]=="2", " - ARQUIVO NÃO RECONHECIDO ", " - INCONSISTÊNCIA NOS TOTALIZADORES ")) +;
			 	IIF(nX==Len(aErros), ".", IIF(nX==Len(aErros)-1, " e "+ Chr(13) + Chr(10), ", "+ Chr(13) + Chr(10)))  
		Next nX
		cArqErr += Chr(13) + Chr(10)
		Aviso('Atenção',"Um ou mais arquivos não foram importados, são eles: " +cArqErr,{'Ok'})
	EndIf
EndIf

If !Empty(cDir)

	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias('SZZ')
	oBrowse:SetDescription('Resumo de Vendas')
	oBrowse:AddLegend( "ZZ_VALRES==0.AND.ZZ_VALOR==ZZ_VALREC", "RED", "Resumo de Vendas Baixado"  )
	oBrowse:AddLegend( "ZZ_VALREC>0", "YELLOW", "Resumo de Vendas Pago"  )
	oBrowse:AddLegend( "ZZ_VALREC==0", "GREEN", "Resumo de Vendas Recebido"  )
	oBrowse:DisableDetails()
	oBrowse:Activate()

Else
	MsgAlert("Configure os parâmetros para acessar a rotina!")
Endif


Return NIL

/*/{Protheus.doc} AutoImp
Função que gerencia a importação dos arquivos

@author Paulo Vinicius Santos Barbosa
@since 06/02/2015
@version 1.0
/*/
Function AutoImp(nCount, nX, aErros, aFilSel, cDir)
Local lCopied   := .F.
Local cImport   := ""

For nX := 1 to nCount
	lCopied := .F.
	cImport := ImpArqEE(cDir+aFilSel[nX], .F.)
	If cImport $ "EEVC|EEVD|EEFI|"
		lCopied := 	__CopyFile( cDir+aFilSel[nX] , cDir+"\importados\" + aFilSel[nX] )
	ElseIf cImport $ "123"
		lCopied := 	__CopyFile( cDir+aFilSel[nX] , cDir+"\Erros\" + aFilSel[nX] )
		AAdd(aErros, {aFilSel[nX], cImport})
	Endif

	If lCopied
		FErase (cDir+aFilSel[nX])
		IF FERROR() <> 0
			CONOUT("O Arquivo " + aFilSel[nX] + " não foi movido. Erro: " + STR(FERROR()))
		ENDIF
	EndIf
	
Next nX

Return


/*/{Protheus.doc} RedeCfg
Chama as configurações da rotina de Extrato Eletrônico Rede

@author Paulo Vinicius Santos Barbosa
@since 06/02/2015
@version 1.0
/*/
Function RedeCfg()
Local cDir    := IIF(!Empty(GetMV("MV_REDEDIR")), PADR(GetMV("MV_REDEDIR"), 250), PADR("C:\Extrato_eletronico", 250))
Local oDlg
Local lChk    := GetMV("MV_REDEAI")
local oChk		:= Nil
Local aPath
Local aCat    := Split(AllTrim(GetMV("MV_REDECAT")), ",")
Local cCat1   := PADR(aCat[1], 250)
Local cCat2   := IIF(len(aCat) == 2, PADR(aCat[2], 250), SPACE(250))

	//+-------------------------------------
	//| Definição da janela e seus conteúdos
	//+-------------------------------------
	DEFINE MSDIALOG oDlg TITLE "Rede" FROM 0,0 TO 280,530 OF oDlg PIXEL


	//+-----------------------
	//| Campos da pasta Buscas
	//+-----------------------
	@ 10, 10 SAY "Bem vindo ao Extrato Eletrônico Rede!" SIZE  150, 8 PIXEL OF oDlg
	@ 20, 10 SAY "Para utilizar a rotina, informe o local onde serão salvos os arquivos." SIZE  200, 8 PIXEL OF oDlg
	@ 30, 10 SAY "Caso o caminho não exista, ele será criado."   SIZE  150, 8 PIXEL OF oDlg
	@ 40, 10 MSGET cDir SIZE 180,10 PIXEL OF oDlg
	@ 60, 10 SAY "Categoria Financeira para receitas" SIZE  150, 8 PIXEL OF oDlg
	@ 70, 10 MSGET cCat1 SIZE 100,10 PIXEL OF oDlg
	@ 90, 10 SAY "Categoria Financeira para despesas" SIZE  150, 8 PIXEL OF oDlg
	@ 100, 10 MSGET cCat2 SIZE 100,10 PIXEL OF oDlg

	//+-------------------
	//| Botoes da MSDialog
	//+-------------------
	@ 013,220 BUTTON "&Ok"       SIZE 36,16 PIXEL ACTION {|| IIF(SetParam(@cDir, lChk, cCat1, cCat2), oDlg:End(), .F.)}
	@ 033,220 BUTTON "&Cancelar" SIZE 36,16 PIXEL ACTION oDlg:End()


	ACTIVATE MSDIALOG oDlg CENTER
	//Criar diretórios padrões de Extratos Eletrônicos, caso ainda não exista.
	If !empty(cDir)
		If Subst(cDir,2,2) <> ":"
			cDir := "C:\" + cDir
		EndIf
		aPath := Directory(cDir, "D")
		If Len(aPath) == 0
			If !ExistDir(cDir)
				If MakeDir(cDir) <> 0
					MsgAlert("Não foi possível criar o caminho especificado.")
				EndIF
			EndIf
		EndIf
		if substr(cdir,len(cdir),1) != '\'
			cDir := Alltrim(cdir) + '\'
		EndIf
		aPath := Directory(cDir+"importados\", "D")
		If Len(aPath) == 0
			If !ExistDir(cDir+"importados\")
				If MakeDir(cDir+"importados\") <> 0
					MsgAlert("Não foi possível criar o caminho especificado.")
				EndIF
			EndIf
		EndIf
		aPath := Directory(cDir+"Erros\", "D")
		If Len(aPath) == 0
			If !ExistDir(cDir+"Erros\")
				If MakeDir(cDir+"Erros\") <> 0
					MsgAlert("Não foi possível criar o caminho especificado.")
				EndIf
			EndIF
		EndIf
	EndIf
Return

//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina TITLE 'Visualizar' ACTION 'SmExElVis' OPERATION 2 ACCESS 0
//ADD OPTION aRotina TITLE 'Importar Arquivo'	  	ACTION "SmImpEE"        OPERATION 3  ACCESS 0
ADD OPTION aRotina TITLE 'Vincular Títulos'	  	ACTION "RedeRec"        OPERATION 7  ACCESS 0
ADD OPTION aRotina TITLE 'Baixar Títulos'	  	ACTION "RedeBx"        OPERATION 7  ACCESS 0
ADD OPTION aRotina TITLE 'Configurações'	  	ACTION "RedeCfg"        OPERATION 3  ACCESS 0

Return aRotina

//-------------------------------------------------------------------
Static Function ModelDef()
Local oModel
Local oStr1:= FWFormStruct(1,'SZZ')
Local oStr2:= FWFormStruct(1,'SZW')
Local oStr3:= FWFormStruct(1,'Z01')
Local oStr4:= FWFormStruct(1,'Z02')

oModel := MPFormModel():New('MVC_SZZ')

oModel:addFields('SZZMASTER',,oStr1)

oModel:addGrid('Z02DETAIL','SZZMASTER',oStr4)
oModel:addGrid('Z01DETAIL','SZZMASTER',oStr3)
oModel:addGrid('SZWDETAIL','SZZMASTER',oStr2)

oModel:SetRelation('Z02DETAIL', { { 'Z02_FILIAL', 'ZZ_FILIAL' }, { 'Z02_DTCV', 'ZZ_DTRV' }, { 'Z02_NUMRV', 'ZZ_NUMRV' } }, Z02->(IndexKey(1)) )
oModel:SetRelation('Z01DETAIL', { { 'Z01_FILIAL', 'ZZ_FILIAL' }, { 'Z01_DTRVOR', 'ZZ_DTRV' }, { 'Z01_RVORI', 'ZZ_NUMRV' } }, Z01->(IndexKey(1)) )
oModel:SetRelation('SZWDETAIL', { { 'ZW_FILIAL', 'ZZ_FILIAL' }, { 'ZW_DTRV', 'ZZ_DTRV' }, { 'ZW_NUMRV', 'ZZ_NUMRV' } }, SZW->(IndexKey(1)) )

oModel:SetDescription('Resumo de Vendas')

oModel:getModel('Z01DETAIL'):SetDescription('Ajustes e Desagendamentos')
oModel:getModel('SZWDETAIL'):SetDescription('Parcelas do RV')
oModel:getModel('Z02DETAIL'):SetUseOldGrid(.T.)
oModel:getModel('SZWDETAIL'):SetUseOldGrid(.T.)
oModel:getModel('Z01DETAIL'):SetUseOldGrid(.T.)

Return oModel

Static Function ViewDef()
Local oView
Local oModel := ModelDef('MVC_SZZ')
Local lParcela  := SZZ->ZZ_TIPO == "4" //indica se o Resumo de Vendas é do tipo "crédto parcelado".
Local nTamW      := 0
Local nTamX      := 0
Local nTamY      := 0
Local oStr1:= FWFormStruct(2, 'SZZ')
Local oStr2:= FWFormStruct(2, 'SZW')
Local oStr3:= FWFormStruct(2, 'Z01')
Local oStr4:= FWFormStruct(2, 'Z02')

//Resumos de venda parcelados tem uma grid a mais, fazendo com que
//haja a necessidade de que o tamanho das demais grids seja diferente
If lParcela
	nTamW := 30
	nTamX := 25
	nTamY := 20
	ApplyFilter("SZW->ZW_TPREG $ '014|020'", "SZW", 1)
Else
	nTamX := 25
	nTamY := 50
EndIf

oView := FWFormView():New()

oView:SetModel(oModel)
oView:AddField('FORM1' , oStr1,'SZZMASTER' )
oView:EnableTitleView('FORM1' , 'Resumos de Vendas' )
oView:CreateHorizontalBox( 'BOXFORM1', 20)
oView:SetOwnerView('FORM1','BOXFORM1')

oView:AddGrid('FORM2' , oStr4,'Z02DETAIL')
oView:CreateHorizontalBox( 'BOXFORM2', nTamY)
oView:EnableTitleView('FORM2' , 'Comprovantes de Vendas' )
oView:SetOwnerView('FORM2','BOXFORM2')

//Para resumos de venda parcelados, é necessário adicionar uma grid apresentando as parcelas
If lParcela
	oView:AddGrid('FORM3' , oStr2,'SZWDETAIL')
	oView:CreateHorizontalBox( 'BOXFORM3', nTamW)
	oView:EnableTitleView('FORM3' , 'Parcelas do RV' )
	oView:SetOwnerView('FORM3','BOXFORM3')
	oStr2:RemoveField('ZW_AGENCIA')
	oStr2:RemoveField('ZW_BANCO')
	oStr2:RemoveField('ZW_BAND')
	oStr2:RemoveField('ZW_CONTA')
	oStr2:RemoveField('ZW_DEBCRED')
	oStr2:RemoveField('ZW_DTARQ')
	oStr2:RemoveField('ZW_DTLANC')
	oStr2:RemoveField('ZW_DTMOV')
	oStr2:RemoveField('ZW_DTRV')
	oStr2:RemoveField('ZW_NUMDOC')
	oStr2:RemoveField('ZW_NUMPV')
	oStr2:RemoveField('ZW_NUMRV')
	oStr2:RemoveField('ZW_PVORI')
	oStr2:RemoveField('ZW_STATUS')
	oStr2:RemoveField('ZW_TPREG')
	oStr2:RemoveField('ZW_TPTRANS')
	oStr2:RemoveField('ZW_VENCORI')
	oStr2:RemoveField('ZW_QTDCV')
	oStr2:RemoveField('ZW_RJTADO')
	
	
	oStr2:RemoveField('ZW_SEQMOV')
	//oStr2:SetProperty( 'ZW_DTARQ' , MVC_VIEW_ORDEM,"1")
EndIf

oView:AddGrid('FORM4' , oStr3,'Z01DETAIL')
oView:CreateHorizontalBox( 'BOXFORM4', nTamX)
oView:SetOwnerView('FORM4','BOXFORM4')
oView:EnableTitleView('FORM4' , 'Ajustes e Desagendamentos' ) 

oView:SetUseCursor( .T. )
oView:EnableControlBar( .T. )

Return oView

/*/{Protheus.doc} SmExElVis
Chama a tela de visualização dos Resumos de Venda

@author Paulo Vinicius Santos Barbosa
@since 06/02/2015
@version 1.0
/*/
Function SmExElVis()
Local aAreaSZW   := SZW->( GetArea() )
FWExecView('Visualizacao','SmExEl', , , { || .T. } )

Return .t.

/*/{Protheus.doc} SmImpEE
Chama função de importação dos arquivos de Extrato Eletrônico,
pedindo para que o usuário especifique o arquivo a ser importado,
para que a função seja chamada no modo "visual"

@author Paulo Vinicius Santos Barbosa
@since 06/02/2015
@version 1.0
/*/
Function SmImpEE()
Local cFile := cGetFile("*.TXT|*.TXT",OemToAnsi("Abrir Arquivo..."),,GetMv("MV_REDEDIR"),.T.,GETF_LOCALHARD,.T.)
Local cImport := ""
Local cDir := GetMv("MV_REDEDIR")
If !Empty(cFile)
	cImport := ImpArqEE(cFile, .T.)
	If cImport $ "EEVC|EEVD|EEFI|"
		FRENAME( cFile,  cDir + "\importados" +Substr(cFile, RAT("\", cFile)) )
	ElseIf cImport == "1"
		FRENAME( cFile,  cDir + "\Erros" +Substr(cFile, RAT("\", cFile)) )
	Endif
EndIf

Return

/*/{Protheus.doc} ImpArqEE
Função responsável pela leitura dos arquivos de Extrato Eletrônico.

@param cFile, string, caminho e nome do arquivo que será importado.
@param lVisual, boolean, indica se a importação será de forma visual, e demonstre avisos ao usuário.

@author Paulo Vinicius Santos Barbosa
@since 06/02/2015
@version 1.0
/*/
Function ImpArqEE(cFile, lVisual)
Local oReader
Local cTpArq	:= "" //1 = EEFI 2= EEVC 3=EEVD
Local cHeader	:= ""
Local lContinua	:= .F.
Local aLinha	:= {}
Local nX		:= 0
Local cTpReg	:= ""
Local nRegs		:= 0
Local cReg		:= ""
Local dDtArq	:= StoD("")
Local cSeq		:= ""
Local cTpProc	:= ""
Local cVer		:= ""
Local cPVMat	:= ""
Local aDados	:= {{},{},{},{}}
Local lValid	:= .T.
Local nReg		:= 0
Local aRV		:= {}
Local aTot		:= {}
Local cTpRV		:= ""
Local cArqImp	:= ""
Local lMove 	:= .F.
Local cTotParc	:= ""
Local cAtuPar  := ""

oReader := BufferedReader():New(cFile)

If !oReader:EndOfStream()
	cHeader := oReader:ReadLine()
	If substr(cHeader, 0, 3) == "030" //EEFI
		cTpArq := "1"
		aRV			:= {}
		aTot := {{0,0,0,0},{0,0,0,0,0,0}}
		dDtArq    	:= StrData(substr(cHeader, 4, 8)) //Num. - Data de emissão (DDMMAAAA)
		cSeq      	:= substr(cHeader, 76, 6) //Num. - Sequência do movimento
		cTpProc   	:= substr(cHeader, 91, 15) //Alfa - Tipo de processamento
		cVer      	:= substr(cHeader, 106, 20) //Alfa - Versão do arquivo
		aTot[2][TT_EFINREG]	++	//tot reg
		lContinua := .T.
	ElseIf substr(cHeader, 0, 3) == "002" //EEVC
		cTpArq := "2"
		aTot := {{0,0,0,0,0,0,0,0,0,0},{0,0,0,0,0,0,0,0,0,0,0,0}}
		dDtArq    	:= StrData(substr(cHeader, 4, 8)) //Num. - Data de emissão (DDMMAAAA)
		cSeq      	:= substr(cHeader, 72, 6) //Num. - Sequência do movimento
		cTpProc   	:= substr(cHeader, 87, 15) //Alfa - Tipo de processamento
		cVer      	:= substr(cHeader, 102, 20) //Alfa - Versão do arquivo
		aTot[2][TT_EVCQREG]	++		//qtde reg		
		lContinua := .T.
	ElseIf substr(cHeader, 0, 3) == "00," //EEVD
		cTpArq := "3"
		aTot := {{0,0,0,0,0,0,0,0},{0,0,0,0,0,0,0,0},{0,0,0,0,0,0,0,0,0}}
		aReg := Split(cHeader, ",")
		dDtArq    := StrData(aReg[3]) //Num. - Data de emissão (DDMMAAAA)
		cSeq      := aReg[8] //Num. - Sequência do movimento
		cTpProc   := aReg[9] //Alfa - Tipo de processamento
		aTot[3][TT_EVDQREG]	++	
		lContinua := .T.
	EndIf
EndIf

If lContinua
	If cTpArq == "1"    //EEFI
		While !oReader:EndOfStream()
			cReg := oReader:ReadLine()
			cTpReg := substr(cReg, 0, 3)
			If cTpReg == "032" //Header do Solicitante
				aTot[2][TT_EFINMAT]	++	//tot matr
				aTot[2][TT_EFINREG]	++	//tot reg			
			ElseIf cTpReg == "034" //Ordem de Crédito
				aTot[2][TT_EFINREG] ++		//tot reg

				aTot[1][TP_EFIVLCN]	+= VAL(substr(cReg, 32, 15))/100		//valor total de creditos normais

				BxPre("1", dDtArq, cSeq, GeraReg({{"034", LF_TPREG},;
								{dDtArq, LF_DTARQ},;
								{cSeq,LF_SEQMOV},;
								{substr(cReg, 51, 6), LF_AGENCIA},;
								{substr(cReg, 48, 3), LF_BANCO},;
								{substr(cReg, 93, 1), LF_BAND},;
								{substr(cReg, 57, 11), LF_CONTA},;
								{"C", LF_DEBCRED},;
								{StrData(substr(cReg, 24, 8)), LF_DTLANC},;
								{StrData(substr(cReg, 68, 8)), LF_DTMOV},;
								{StrData(substr(cReg, 85, 8)), LF_DTRV},;
								{substr(cReg, 13, 11), LF_NUMDOC},;
								{substr(cReg, 4, 9), LF_NUMPV},;
								{substr(cReg, 76, 9), LF_NUMRV},;
								{substr(cReg, 125, 5), LF_PARCELA},;
								{substr(cReg, 132, 9), LF_PVORI},;
								{substr(cReg, 130, 2), LF_STATUS},;
								{substr(cReg, 94, 1), LF_TPTRANS},;
								{VAL(substr(cReg, 95, 15))/100, LF_VALBRUT},;
								{VAL(substr(cReg, 110, 15))/100, LF_VALDESC},;
								{VAL(substr(cReg, 32, 15))/100, LF_VALOR}}, 1))
	
				ElseIf cTpReg == "035" //Ajustes Net e Desagendamento
				aTot[2][TT_EFINREG] ++		//tot reg
				AADD(aLinha, GeraReg({{"035", AD_TPREG},;
								{dDtArq, AD_DTARQ},;
								{cSeq, AD_SEQMOV},;
								{substr(cReg, 251, 6), AD_AUT},;
								{substr(cReg, 300, 1), AD_BAND},;
								{substr(cReg, 299, 1), AD_BANDORI},; 
								{substr(cReg, 76, 16), AD_CARTAO},;
								{StrData(substr(cReg, 22, 8)), AD_DATA},;
								{"D", AD_DEBCRED},;
								{StrData(substr(cReg, 92, 8)), AD_DTCV},;
								{StrData(substr(cReg, 171, 8)), AD_DTMOV},;
								{StrData(substr(cReg, 147, 8)), AD_DTRVORI},;
								{StrData(substr(cReg, 124, 8)), AD_DTSOL},;
								{substr(cReg, 132, 6), AD_MESREF},;
								{substr(cReg, 46, 2), AD_MOTI},;
								{substr(cReg, 48, 28), AD_DESCAJ},;
								{substr(cReg, 170, 1), AD_NETDES},; 
								{substr(cReg, 239, 12), AD_NSU},;
								{substr(cReg, 258, 11), AD_NUMDOC},;
								{substr(cReg, 4, 9), AD_NUMPV},;
								{substr(cReg, 13, 9), AD_RVORI},;
								{VAL(substr(cReg, 284, 15))/100, AD_PEND},;
								{substr(cReg, 138, 9), AD_PVORI},;
								{substr(cReg, 109, 15), AD_REF},;
								{substr(cReg, 100, 9), AD_RVORI},;
								{substr(cReg, 257, 1), AD_TIPODEB},;
								{VAL(substr(cReg, 269, 15))/100, AD_TOTDEB},;
								{VAL(substr(cReg, 224, 15))/100, AD_VALCANC},;
								{VAL(substr(cReg, 155, 15))/100, AD_VALCV},;
								{VAL(substr(cReg, 30, 15))/100, AD_VALOR},;
								{VAL(substr(cReg, 209, 15))/100, AD_VALORI},;
								{VAL(substr(cReg, 179, 15))/100, AD_VALPC},;
								{VAL(substr(cReg, 194, 15))/100,	AD_VALPCOR}}, 2))	

	
			ElseIf cTpReg == "036" //RAV - Resumo Antecipado de Vendas
				aTot[2][TT_EFINREG] ++		//tot reg

				aTot[1][TP_EFIVLRA]	+= VAL(substr(cReg, 32, 15))/100	//valor total antecipado

				BxPre("1", dDtArq, cSeq, GeraReg({{"036", LF_TPREG},;
								{dDtArq, LF_DTARQ},;
								{cSeq, LF_SEQMOV},;
								{substr(cReg, 51, 6), LF_AGENCIA},;
								{substr(cReg, 48, 3), LF_BANCO},;
								{substr(cReg, 152, 1), LF_BAND},;
								{substr(cReg, 57, 11), LF_CONTA},;
								{"C", LF_DEBCRED},;
								{StrData(substr(cReg, 24, 8)), LF_DTLANC},;
								{StrData(substr(cReg, 77, 8)), LF_DTRV},;
								{substr(cReg, 13, 11), LF_NUMDOC},;
								{substr(cReg, 4, 9), LF_NUMPV},;
								{substr(cReg, 68, 9), LF_NUMRV},;
								{substr(cReg, 108, 5), LF_PARCELA},;
								{substr(cReg, 143, 9), LF_PVORI},;
								{VAL(substr(cReg, 113, 15))/100, LF_VALBRUT},;
								{VAL(substr(cReg, 128, 15))/100, LF_VALDESC},;
								{VAL(substr(cReg, 32, 15))/100,	LF_VALOR},;
								{VAL(substr(cReg, 85, 15))/100,	LF_VALORI},;
								{StrData(substr(cReg, 100, 8)),	LF_VENCORI}}, 1))

			ElseIf cTpReg == "037" //Totalizador de Créditos (normais e antecipados)
				aTot[2][TT_EFINREG] ++		//tot reg
				//tot cr
				//tot cr ant
	
			ElseIf cTpReg == "038" //Ajustes a Débito (via Banco)
				SmExElAju(cReg, cTpReg)
				aTot[2][TT_EFINREG] ++		//tot reg
				aTot[1][TP_EFIVAJD]	+= VAL(substr(cReg, 32, 15))/100	//valor total de ajustes a debito

				AADD(aLinha, GeraReg({{"038",AD_TPREG},;                                        	
								{dDtArq,AD_DTARQ},;                                     	
								{cSeq,AD_SEQMOV},;                                       	
								{substr(cReg, 51, 6),AD_AGENCIA},;
								{substr(cReg, 266, 6),AD_AUT},;
								{substr(cReg, 48, 3),AD_BANCO},;
								{substr(cReg, 301, 1),AD_BANDORI},;
								{substr(cReg, 130, 16),AD_CARTAO},;
								{substr(cReg, 57, 11),AD_CONTA},;
								{StrData(substr(cReg, 24, 8)),AD_DATA},;
								{"D",AD_DEBCRED},;
								{StrData(substr(cReg, 214, 8)),AD_DTCV},;
								{StrData(substr(cReg, 243, 8)),AD_DTMOV},;
								{StrData(substr(cReg, 77, 8)),AD_DTRVORI},;
								{StrData(substr(cReg, 167, 8)),AD_DTSOL},;
								{substr(cReg, 161, 6),AD_MESREF},;
								{substr(cReg, 100, 2),AD_MOTI},;
								{substr(cReg, 102, 28),AD_DESCAJ},;
								{substr(cReg, 222, 12),AD_NSU},;
								{substr(cReg, 190, 15),AD_NUMCB},;
								{substr(cReg, 13, 11),AD_NUMDOC},;
								{substr(cReg, 4, 9),AD_NUMPV},;
								{substr(cReg, 234, 9),AD_RVORI},;
								{VAL(substr(cReg, 288, 15))/100,AD_PEND},;
								{substr(cReg, 205, 9),AD_PVORI},;
								{substr(cReg, 146, 15),AD_REF},;                      		
								{substr(cReg, 68, 9),AD_RVORI},;
								{substr(cReg, 272, 1),AD_TIPODEB},;
								{VAL(substr(cReg, 273, 15))/100,AD_TOTDEB},;
								{VAL(substr(cReg, 175, 15))/100,AD_VALCANC},;
								{VAL(substr(cReg, 85, 15))/100,AD_VALCV},;
								{VAL(substr(cReg, 32, 15))/100,AD_VALOR},;
								{VAL(substr(cReg, 251, 15))/100,AD_VALORI}}, 2))

			ElseIf cTpReg == "040" //Serasa – Identifica detalhes das consultas Serasa
				aTot[2][TT_EFINREG] ++		//tot reg
			ElseIf cTpReg == "041" //AVS – Identifica detalhes das consultas AVS
				aTot[2][TT_EFINREG] ++		//tot reg
			ElseIf cTpReg == "042" //SecureCode – identifica detalhes das consultas SecureCode
				aTot[2][TT_EFINREG] ++		//tot reg
			ElseIf cTpReg == "043" //Ajustes a Crédito
				aTot[2][TT_EFINREG] ++		//tot reg
				aTot[1][TP_EFIVAJC]	:= VAL(substr(cReg, 49, 15))/100
				SmExElAju(cReg, cTpReg)
				AADD(aLinha,  GeraReg({{"043",AD_TPREG},;                                 	
								{dDtArq,AD_DTARQ},;                              	
								{cSeq,AD_SEQMOV},;                                	
								{substr(cReg, 68, 6),AD_AGENCIA},;								                                  		
								{substr(cReg, 65, 3),AD_BANCO},;
								{substr(cReg, 115, 1),AD_BAND},;									
								{substr(cReg, 74, 11),AD_CONTA},; 	
								{StrData(substr(cReg, 33, 8)), AD_DATA},; 	
								{"C",  AD_DEBCRED},;								 	
								{StrData(substr(cReg, 41, 8)), AD_DTMOV },;
								{substr(cReg, 85, 2),AD_MOTI 	},;
								{substr(cReg, 87, 28),AD_DESCAJ 	},;
								{substr(cReg, 22, 11),AD_NUMDOC },;	
								{substr(cReg, 4, 9),  AD_NUMPV 	},;
								{substr(cReg, 13, 9), AD_RVORI },;
								{VAL(substr(cReg, 49, 15))/100,      AD_VALOR }}, 2))
								
			ElseIf cTpReg == "044" //Débitos Pendentes
				aTot[2][TT_EFINREG] ++		//tot reg
				AADD(aLinha, GeraReg({{"044",AD_TPREG},;
								{dDtArq,AD_DTARQ},;
								{cSeq,AD_SEQMOV},;
								{substr(cReg, 113, 6),AD_AUT},;	
								{substr(cReg, 77, 16),AD_CARTAO},;
								{substr(cReg, 257, 2),AD_COMP},;
								{StrData(substr(cReg, 24, 8)),AD_DATA},;
								{StrData(substr(cReg, 105, 8)),AD_DTCV},;
								{StrData(substr(cReg, 219, 8)),AD_DTMOV},;
								{StrData(substr(cReg, 143, 8)),AD_DTRVORI},;
								{StrData(substr(cReg, 175, 8)),AD_DTSOL},;
								{substr(cReg, 198, 6),AD_MESREF},;
								{substr(cReg, 242, 15),AD_NRETEN},;
								{substr(cReg, 93, 12),AD_NSU},;	
								{substr(cReg, 183, 15),AD_NUMCB},;
								{substr(cReg, 13, 11),AD_NUMDOC},;
								{substr(cReg, 4, 9),AD_NUMPV},;
								{substr(cReg, 151, 9),AD_PVORI},;
								{substr(cReg, 160, 15),AD_REF},;	
								{substr(cReg, 134, 9),AD_RVORI},;
								{VAL(substr(cReg, 204, 15))/100,AD_TOTDEB},;
								{VAL(substr(cReg, 119, 15))/100,AD_VALCV},;
								{VAL(substr(cReg, 32, 15))/100,AD_VALOR},;
								{VAL(substr(cReg, 227, 15))/100,AD_PEND},;
								{substr(cReg, 47, 2),AD_MOTI},;
								{substr(cReg, 49, 28),AD_DESCAJ}}, 2))

			ElseIf cTpReg == "045" //Débitos Liquidados
				aTot[2][TT_EFINREG] ++		//tot reg
				AADD(aLinha, GeraReg({{"045",AD_TPREG},;
								{dDtArq,AD_DTARQ},;
								{cSeq,AD_SEQMOV},;
								{substr(cReg, 113, 6),AD_AUT},;	
								{substr(cReg, 77, 16),AD_CARTAO},;
								{substr(cReg, 242, 2),AD_COMP},;
								{StrData(substr(cReg, 24, 8)),AD_DATA},;
								{StrData(substr(cReg, 105, 8)),AD_DTCV},;
								{StrData(substr(cReg, 219, 8)),AD_DTMOV},;
								{StrData(substr(cReg, 143, 8)),AD_DTRVORI},;
								{StrData(substr(cReg, 175, 8)),AD_DTSOL},;
								{Val(substr(cReg, 32, 15))/100,AD_VALOR},;
								{substr(cReg, 198, 6),AD_MESREF},;
								{substr(cReg, 47, 2),AD_MOTI},;
								{substr(cReg, 49, 28),AD_DESCAJ},;
								{substr(cReg, 227, 15),AD_NRETEN},;
								{substr(cReg, 93, 12),AD_NSU},;	
								{substr(cReg, 183, 15),AD_NUMCB},;
								{substr(cReg, 13, 11),AD_NUMDOC},;
								{substr(cReg, 4, 9),AD_NUMPV},;
								{substr(cReg, 151, 9),AD_PVORI},;
								{substr(cReg, 160, 15),AD_REF},;	
								{substr(cReg, 134, 9),AD_RVORI},;
								{VAL(substr(cReg, 204, 15))/100,AD_TOTDEB},;
								{VAL(substr(cReg, 119, 15))/100,AD_VALCV}}, 2))

			ElseIf cTpReg == "049" //Desagendamento das Parcelas com informações complementares ad
				aTot[2][TT_EFINREG] ++		//tot reg
				AADD(aLinha, GeraReg({{"049",AD_TPREG},;
								{substr(cReg, 4, 9),AD_PVORI},; 		//Num. - Número do PV original
								{substr(cReg, 13, 9),AD_RVORI},; 		//Num. - Número do RV original
								{substr(cReg, 22, 15),AD_REF},; 		//Num. - Número de referência
								{StrData(substr(cReg, 37, 8)),AD_DTMOV},; 		//Num. - Data do crédito
								{Val(substr(cReg, 45, 15))/100,AD_VALPC},; 		//9(13)V99 - Novo valor da parcela
								{Val(substr(cReg, 60, 15))/100,AD_VALPCOR},; 	//9(13)V99 - Valor original da parcela alterada
								{Val(substr(cReg, 75, 15))/100, AD_VALOR},;		//9(13)V99 - Valor do Ajuste
								{StrData(substr(cReg, 90, 8)), AD_DATA},;		//Num. - Data do cancelamento
								{Val(substr(cReg, 98, 15))/100,AD_VALORI},;		//9(13)V99 - Valor do RV original
								{Val(substr(cReg, 113, 15))/100,AD_VALCANC},;	//9(13)V99 - Valor do cancelamento solicitado
								{substr(cReg, 128,16),AD_CARTAO},;		//Num. - Número do cartão
								{StrData(substr(cReg, 144, 8)), AD_DTCV},;	//Num. - Data da transação
								{substr(cReg, 152, 12), AD_NSU},;		//Num. - NSU
								{substr(cReg, 164, 1),AD_TIPODEB},;		//Num. - Tipo de débito
								{substr(cReg, 165, 2),AD_PARCELA},;		//Num. - Número da parcela
								{substr(cReg, 167, 1),AD_BANDORI}}, 2))	//Alfa - Bandeira do RV de origem

			ElseIf cTpReg == "050" //Totalizador do Solicitante
				aTot[2][TT_EFINREG] ++		//tot reg
				If 	aTot[1][TP_EFIVLCN]	== Val(substr(cReg, 19, 15))/100 .And.;	//valor total de creditos normais
						aTot[1][TP_EFIVLRA]	== Val(substr(cReg, 40, 15))/100 .And.;	//valor total antecipado
						aTot[1][TP_EFIVAJC]	== Val(substr(cReg, 59, 15))/100 .And.;	//valor total de ajustes a credito
						aTot[1][TP_EFIVAJD]	== Val(substr(cReg, 80, 15))/100	//valor total de ajustes a debito
					lvalid := .T.
					aTot[2][TT_EFIVLCN]	+= 	aTot[1][TP_EFIVLCN]		//valor total de creditos normais
					aTot[2][TT_EFIVLRA]	+= 	aTot[1][TP_EFIVLRA]		//valor total antecipado
					aTot[2][TT_EFIVAJC]	+= 	aTot[1][TP_EFIVAJC]		//valor total de ajustes a credito
					aTot[2][TT_EFIVAJD]	+= 	aTot[1][TP_EFIVAJD]		//valor total de ajustes a debito

					aTot[1][TP_EFIVLCN]	:= 0	//valor total de creditos normais
					aTot[1][TP_EFIVLRA]	:= 0	//valor total antecipado
					aTot[1][TP_EFIVAJC]	:= 0	//valor total de ajustes a credito
					aTot[1][TP_EFIVAJD]	:= 0	//valor total de ajustes a debito

				Else
					lValid := .F.
					If lVisual
						MsgAlert("O arquivo possui diferença em seus totalizadores!")	
					EndIf
					Exit			
				EndIf
			ElseIf cTpReg == "052".And. lValid  //Trailer do Arquivo
				aTot[2][TT_EFINREG] ++		//tot reg
				If aTot[2][TT_EFINMAT]	== Val(substr(cReg, 4, 4)).And.;	//tot matr
						aTot[2][TT_EFINREG]	== Val(substr(cReg, 8, 6)).And.;	//tot reg
						aTot[2][TT_EFIVLCN]	== Val(substr(cReg, 27, 15))/100 .And.;	//valor total de creditos normais
						aTot[2][TT_EFIVLRA]	== Val(substr(cReg, 48, 15))/100 .And.;	//valor total antecipado
						aTot[2][TT_EFIVAJC]	== Val(substr(cReg, 67, 15))/100 .And.;	//valor total de ajustes a credito
						aTot[2][TT_EFIVAJD]	== Val(substr(cReg, 86, 15))/100	//valor total de ajustes a debito
					lValid := .T.
				Else
					lValid := .F.
					If lVisual
						MsgAlert("O arquivo possui diferença em seus totalizadores!")	
					EndIf
					Exit			
				EndIf
			EndIf
		End
		If lValid
			For nX := 1 to Len(aLinha)
				If aLinha[nX][1] $ "034|036" //lancamentos financeiros
					AADD(aDados[1],{{"ZW_FILIAL", xFilial("SZW")},;
									{"ZW_TPREG", aLinha[nX][LF_TPREG]},;
									{"ZW_DTARQ", aLinha[nX][LF_DTARQ]},;
									{"ZW_SEQMOV", aLinha[nX][LF_SEQMOV]},;
									{"ZW_AGENCIA", aLinha[nX][LF_AGENCIA]},;
									{"ZW_BANCO", aLinha[nX][LF_BANCO]},;
									{"ZW_BAND", aLinha[nX][LF_BAND]},;
									{"ZW_CONTA", aLinha[nX][LF_CONTA]},;
									{"ZW_DEBCRED", aLinha[nX][LF_DEBCRED]},;
									{"ZW_DTLANC", aLinha[nX][LF_DTLANC]},;
									{"ZW_DTMOV", aLinha[nX][LF_DTMOV]},;
									{"ZW_DTRV", aLinha[nX][LF_DTRV]},;
									{"ZW_NUMDOC", aLinha[nX][LF_NUMDOC]},;
									{"ZW_NUMPV", aLinha[nX][LF_NUMPV]},;
									{"ZW_NUMRV", aLinha[nX][LF_NUMRV]},;
									{"ZW_PARCELA", aLinha[nX][LF_PARCELA]},;
									{"ZW_PVORI", aLinha[nX][LF_PVORI]},;
									{"ZW_STATUS", aLinha[nX][LF_STATUS]},;
									{"ZW_TPTRANS", aLinha[nX][LF_TPTRANS]},;
									{"ZW_VALBRUT", aLinha[nX][LF_VALBRUT]},;
									{"ZW_VALDESC", aLinha[nX][LF_VALDESC]},;
									{"ZW_VALOR", aLinha[nX][LF_VALOR]},;
									{"ZW_VALORI", aLinha[nX][LF_VALORI]},;
									{"ZW_QTDCV", aLinha[nX][LF_QTDCV]},;
									{"ZW_VENCORI", aLinha[nX][LF_VENCORI]},;
									{'ZW_GORJETA', aLinha[nX][LF_GORJETA]},;
									{'ZW_BAIXA', aLinha[nX][LF_BAIXA]};
									})
				ElseIf aLinha[nX][1] $ "035|038|043|044|045|049" //ajustes e desagendamentos
					AADD(aDados[2],{{"Z01_FILIAL", xFilial("Z01")},;
									{"Z01_TPREG ", aLinha[nX][AD_TPREG]},;
									{"Z01_DTARQ", aLinha[nX][AD_DTARQ]},;
									{"Z01_SEQMOV", aLinha[nX][AD_SEQMOV]},;
									{"Z01_AGENCI", aLinha[nX][AD_AGENCIA]},;
									{"Z01_AUT", aLinha[nX][AD_AUT]},;
									{"Z01_BANCO", aLinha[nX][AD_BANCO]},;
									{"Z01_BAND", aLinha[nX][AD_BAND]},;
									{"Z01_BANDOR", aLinha[nX][AD_BANDORI]},;
									{"Z01_CARTAO", aLinha[nX][AD_CARTAO]},;
									{"Z01_COMP", aLinha[nX][AD_COMP]},;
									{"Z01_CONTA", aLinha[nX][AD_CONTA]},;
									{"Z01_DATA", aLinha[nX][AD_DATA]},;
									{"Z01_DEBCRD", aLinha[nX][AD_DEBCRED]},;
									{"Z01_DTCV", aLinha[nX][AD_DTCV]},;
									{"Z01_DTMOV", aLinha[nX][AD_DTMOV]},;
									{"Z01_DTRVOR", aLinha[nX][AD_DTRVORI]},;
									{"Z01_DTSOL", aLinha[nX][AD_DTSOL]},;
									{"Z01_MESREF", aLinha[nX][AD_MESREF]},;
									{"Z01_MOTI", aLinha[nX][AD_MOTI]},;
									{"Z01_CODREQ", aLinha[nX][AD_CODREQ]},;
									{"Z01_NETDES", aLinha[nX][AD_NETDES]},;
									{"Z01_NRETEN", aLinha[nX][AD_NRETEN]},;
									{"Z01_NSU", aLinha[nX][AD_NSU]},;
									{"Z01_NUMCB", aLinha[nX][AD_NUMCB]},;
									{"Z01_NUMDOC", aLinha[nX][AD_NUMDOC]},;
									{"Z01_NUMPV", aLinha[nX][AD_NUMPV]},;
									{"Z01_RVORI", aLinha[nX][AD_RVORI]},;
									{"Z01_PARCEL", aLinha[nX][AD_PARCELA]},;
									{"Z01_PEND", aLinha[nX][AD_PEND]},;
									{"Z01_PVORI", aLinha[nX][AD_PVORI]},;
									{"Z01_REF", aLinha[nX][AD_REF]},;
									{"Z01_RVORI", aLinha[nX][AD_RVORI]},;
									{"Z01_TIPODB", aLinha[nX][AD_TIPODEB]},;
									{"Z01_TOTDEB", aLinha[nX][AD_TOTDEB]},;
									{"Z01_VALCAN", aLinha[nX][AD_VALCANC]},;
									{"Z01_VALCV", aLinha[nX][AD_VALCV]},;
									{"Z01_VALOR", aLinha[nX][AD_VALOR]},;
									{"Z01_VALORI", aLinha[nX][AD_VALORI]},;
									{"Z01_VALPC", aLinha[nX][AD_VALPC]},;
									{"Z01_NSU", aLinha[nX][AD_NSU]};
									})
				EndIf
			Next nX
			GrvDados(aDados, "1")
			If lVisual
				MsgInfo("Arquivo importado com sucesso!")
			EndIf
			cArqImp := "EEFI"
			lMove := .T.
		Else
			If lVisual
				MsgInfo("Arquivo com inconsistências!")
			EndIf
			cArqImp := "3"
		EndIf
	ElseIf cTpArq == "2"

		While !oReader:EndOfStream()
			cReg := oReader:ReadLine()
			cTpReg := substr(cReg, 0, 3)
			If cTpReg == "002"
				aTot[2][TT_EVCQREG]	++		//qtde reg			
			ElseIf cTpReg == "004"
				aTot[2][TT_EVCQREG]	++		//qtde reg			
				aTot[2][TT_EVCQMAT]	++		//qtde matr
			ElseIf cTpReg == "005"
				aTot[2][TT_EVCQREG]	++		//qtde reg	
				AADD(aLinha, GeraReg({{"005", AD_TPREG},;
						{dDtArq, AD_DTARQ},;
						{cSeq, AD_SEQMOV},;
						{substr(cReg, 4, 9), AD_NUMPV},;
						{substr(cReg, 13, 9), AD_RVORI},;
						{substr(cReg, 22, 16), AD_CARTAO},;
						{Val(substr(cReg, 38, 15))/100, AD_VALOR},;
						{StrData(substr(cReg, 53, 8)), AD_DTRVORI},;
						{substr(cReg, 61, 15), AD_REF},;
						{substr(cReg, 76, 15), AD_NUMCB},;
						{substr(cReg, 91, 12), AD_NSU},;
						{substr(cReg, 103, 6), AD_AUT},;
						{substr(cReg, 109, 4), AD_CODREQ},;
						{StrData(substr(cReg, 113, 8)), AD_DTLIM},;
						{substr(cReg, 121, 1), AD_BAND}}, 2))
				nReg	+= 1
			ElseIf cTpReg == "006"
				aTot[2][TT_EVCQREG]	++		//qtde reg		

				aTot[1][TP_EVCVBRT]	+= Val(substr(cReg, 54, 15))/100		//vlr tot bruto
				aTot[1][TP_EVCVREJ]	+= Val(substr(cReg, 84, 15))/100		//vlr tot rej
				aTot[1][TP_EVCVROT]	+= Val(substr(cReg, 54, 15))/100		//vlr tot rot
				aTot[1][TP_EVCVDSC]	+= Val(substr(cReg, 99, 15))/100		//vlr tot desc 
				aTot[1][TP_EVCVLIQ]	+= Val(substr(cReg, 114, 15))/100		//vlr tot liq
				aTot[1][TP_EVCVGRJ]	+= Val(substr(cReg, 69, 15))/100		//vlr tot gorj
				AADD(aLinha, GeraReg({{"006", LF_TPREG},;
						{dDtArq, LF_DTARQ	},;
						{cSeq, LF_SEQMOV },;			
						{substr(cReg, 25, 5), LF_AGENCIA	},;
						{substr(cReg, 22, 3), LF_BANCO },;
						{substr(cReg, 137, 1), LF_BAND},;
						{substr(cReg, 30, 11), LF_CONTA},;
						{StrData(substr(cReg, 129, 8)), LF_DTMOV},;
						{StrData(substr(cReg, 41, 8)), LF_DTRV},;
						{substr(cReg, 4, 9), LF_NUMPV},;
						{substr(cReg, 13, 9), LF_NUMRV},;
						{Val(substr(cReg, 54, 15))/100, LF_VALBRUT},;
						{Val(substr(cReg, 69, 15))/100, LF_GORJETA},;
						{Val(substr(cReg, 84, 15))/100, LF_RJTADO},;
						{Val(substr(cReg, 99, 15))/100, LF_VALDESC},;
						{Val(substr(cReg, 114, 15))/100, LF_VALOR},;
						{substr(cReg, 49, 5), LF_QTDCV}}, 1))
				AAdd(aRV, {substr(cReg, 13, 9),; //numero da rv
							StrData(substr(cReg, 41, 8)),;  //data rv
							VAL(substr(cReg, 54, 15))/100,;  //valor bruto
							(Val(substr(cReg, 84, 15))/100 + VAL(substr(cReg, 99, 15))/100 -Val(substr(cReg, 69, 15))/100),; //valor desconto
							VAL(substr(cReg, 114, 15))/100,;	 //valor liquido	
							"3",; //tipo de RV
							substr(cReg, 22, 3),; //Banco
							substr(cReg, 25, 5),; //Agencia
							substr(cReg, 30, 11),; //Conta
							substr(cReg, 4, 9); //Numero do PV
							}) 
				nReg	+= 1
			ElseIf cTpReg == "008"
				aTot[2][TT_EVCQREG]	++		//qtde reg		

				AADD(aLinha, GeraReg({{"008", CV_TPREG},;
						{dDtArq, CV_DTARQ	},;
						{cSeq, CV_SEQMOV },;
						{'1', CV_BAIXA},;
						{dDtArq, CV_DTMOV},;
						{Substr(cReg, 230, 1)	,CV_BAND},;
						{Substr(cReg, 139, 16)	,CV_BILHET1},;
						{Substr(cReg, 155, 16)	,CV_BILHET2},;
						{Substr(cReg, 171, 16)	,CV_BILHET3},;
						{Substr(cReg, 187, 16)	,CV_BILHET4},;
						{Substr(cReg, 68, 16)	,CV_CARTAO},;
						{StrData(Substr(cReg, 22, 8))	,CV_DTCV},;
						{Val(Substr(cReg, 53, 15))/100	,CV_GORJETA},;
						{Substr(cReg, 133, 2) + ":" +	Substr(cReg, 135, 2) + ":" + Substr(cReg, 137, 2),CV_HRTRANS},;
						{Substr(cReg, 87, 12)	,CV_NSU},;
						{Substr(cReg, 127, 6)	,CV_NUMAUT},;
						{Substr(cReg, 4, 9)	,CV_NUMPV},;
						{Substr(cReg, 13, 9)	,CV_NUMRV},;
						{Substr(cReg, 227, 3)	,CV_PAIS},;
						{Substr(cReg, 99, 13)	,CV_REF},;
						{Substr(cReg, 84, 3)	,CV_STATUS},;
						{Substr(cReg, 219, 8)	,CV_TERM},;
						{Substr(cReg, 203, 1)	,CV_TPCAPT},;
						{Val(Substr(cReg, 38, 15))/100	,CV_VALBRUT},;
						{Val(Substr(cReg, 112, 15))/100	,CV_VALDESC},;
						{Val(Substr(cReg, 204, 15))/100	,CV_VALOR}}, 3))
				nReg	+= 1		
			ElseIf cTpReg == "010"
				aTot[2][TT_EVCQREG]	++		//qtde reg		

				aTot[1][TP_EVCVBRT]	+= Val(Substr(cReg, 54, 15))/100		//vlr tot bruto
				aTot[1][TP_EVCVREJ]	+= Val(Substr(cReg, 84, 15))/100		//vlr tot rej
				aTot[1][TP_EVCVPAR]	+= Val(Substr(cReg, 54, 15))/100		//vls tot parc
				aTot[1][TP_EVCVDSC]	+= Val(Substr(cReg, 99, 15))/100		//vlr tot desc 
				aTot[1][TP_EVCVLIQ]	+= Val(Substr(cReg, 114, 15))/100		//vlr tot liq
				aTot[1][TP_EVCVGRJ]	+= Val(Substr(cReg, 69, 15))/100		//vlr tot gorj

				AADD(aLinha, GeraReg({{"010", LF_TPREG},;
						{dDtArq, LF_DTARQ	},;
						{cSeq, LF_SEQMOV },;
						{Substr(cReg, 25, 5)	,LF_AGENCIA},;
						{Substr(cReg, 22, 3)	,LF_BANCO},;
						{Substr(cReg, 137, 1)	,LF_BAND},;
						{Substr(cReg, 30, 11)	,LF_CONTA},;
						{StrData(Substr(cReg, 129, 8))	,LF_DTMOV},;
						{StrData(Substr(cReg, 41, 8))	,LF_DTRV},;
						{Substr(cReg, 4, 9)	,LF_NUMPV},;
						{Substr(cReg, 13, 9)	,LF_NUMRV},;
						{Val(Substr(cReg, 54, 15))/100	,LF_VALBRUT},;
						{Val(Substr(cReg, 99, 15))/100	,LF_VALDESC},;
						{Val(Substr(cReg, 114, 15))/100	,LF_VALOR},;
						{Substr(cReg, 49, 5), LF_QTDCV},;
						{Val(Substr(cReg, 69, 15))/100	,LF_GORJETA},;
						{Val(Substr(cReg, 84, 15))/100	,LF_RJTADO}}, 1))
				AAdd(aRV, {substr(cReg, 13, 9),; //numero da rv
							StrData(substr(cReg, 41, 8)),;  //data rv
							VAL(substr(cReg, 54, 15))/100,;  //valor bruto
							(VAL(substr(cReg, 99, 15))/100 + Val(Substr(cReg, 84, 15))/100 -Val(Substr(cReg, 69, 15))/100),; //valor desconto
							VAL(substr(cReg, 114, 15))/100,;
							"4",; //valor liquido
							Substr(cReg, 22, 3),; //Banco
							Substr(cReg, 25, 5),; //Agencia
							Substr(cReg, 30, 11),; //Conta
							Substr(cReg, 4, 9); //Número do PV
							})
				nReg	+= 1			
			ElseIf cTpReg == "011"
				aTot[2][TT_EVCQREG]	++		//qtde reg		

				AADD(aLinha, GeraReg({{"011", AD_TPREG},;
						{dDtArq, AD_DTARQ	},;
						{cSeq, AD_SEQMOV },;
						{substr(cReg, 72, 6)	,AD_AGENCIA},;
						{substr(cReg, 69, 3)	,AD_BANCO},;
						{substr(cReg, 119, 1)	,AD_BAND},;
						{substr(cReg, 78, 11)	,AD_CONTA},;
						{StrData(substr(cReg, 22, 8))	,AD_DATA},;
						{StrData(substr(cReg, 45, 8))	,AD_DTMOV},;
						{substr(cReg, 89, 2)	,AD_MOTI},;
						{substr(cReg, 4, 9)	,AD_NUMPV},;
						{substr(cReg, 13, 9)	,AD_RVORI},;
						{Val(substr(cReg, 30, 15))/100	,AD_VALCANC},;
						{Val(substr(cReg, 53, 15))/100	,AD_VALOR},;
						{substr(cReg, 91, 28)	,AD_DESCAJ}}, 2))
				nReg	+= 1	
			ElseIf cTpReg == "012"
				aTot[2][TT_EVCQREG]	++		//qtde reg	
				cTotParc := substr(cReg, 87, 2)
				AADD(aLinha, GeraReg({{"012", CV_TPREG},;
						{dDtArq, CV_DTARQ	},;
						{cSeq, CV_SEQMOV },;
						{'1', CV_BAIXA},;
						{dDtArq, CV_DTMOV},;						
						{substr(cReg, 262, 1)	,CV_BAND},;
						{substr(cReg, 141, 16)	,CV_BILHET1},;
						{substr(cReg, 157, 16)	,CV_BILHET2},;
						{substr(cReg, 173, 16)	,CV_BILHET3},;
						{substr(cReg, 189, 16)	,CV_BILHET4},;
						{substr(cReg, 68, 16)	,CV_CARTAO},;
						{StrData(substr(cReg, 22, 8))	,CV_DTCV},;
						{Val(substr(cReg, 53, 15))/100	,CV_GORJETA},;
						{substr(cReg, 135, 2) + ":" + substr(cReg, 137, 2) + ":" + substr(cReg, 139, 2),CV_HRTRANS},;
						{substr(cReg, 89, 12)	,CV_NSU},;
						{substr(cReg, 129, 6)	,CV_NUMAUT},;//						{substr(cReg, 87, 2)	,CV_NUMPARC},;
						{substr(cReg, 4, 9)	,CV_NUMPV},;
						{substr(cReg, 13, 9)	,CV_NUMRV},;
						{substr(cReg, 259, 3)	,CV_PAIS},;
						{substr(cReg, 101, 13)	,CV_REF},;
						{substr(cReg, 84, 3)	,CV_STATUS},;
						{substr(cReg, 251, 8)	,CV_TERM},;
						{substr(cReg, 205, 1)	,CV_TPCAPT},;
						{substr(cReg, 87, 2)	,CV_NPARCEL},;
						{Val(substr(cReg, 221, 15))/100	,CV_VAL1PAR},;
						{Val(substr(cReg, 38, 15))/100	,CV_VALBRUT},;
						{Val(substr(cReg, 114, 15))/100	,CV_VALDESC},;
						{Val(substr(cReg, 206, 15))/100	,CV_VALOR},;
						{Val(substr(cReg, 236, 15))/100	,CV_VALPARC}}, 3))
				nReg	+= 1				
			ElseIf cTpReg == "014" //lf
				aTot[2][TT_EVCQREG]	++		//qtde reg

				AADD(aLinha, GeraReg({{"014", LF_TPREG},;
						{dDtArq, LF_DTARQ	},;
						{cSeq, LF_SEQMOV },;
						{StrData(substr(cReg, 85, 8))	,LF_DTMOV},;
						{StrData(substr(cReg, 22, 8))	,LF_DTRV},;
						{substr(cReg, 4, 9)	,LF_NUMPV},;
						{substr(cReg, 13, 9)	,LF_NUMRV},;
						{substr(cReg, 38, 2) + "/" + cTotParc	,LF_PARCELA},;
						{Val(substr(cReg, 40, 15))/100	,LF_VALBRUT},;
						{Val(substr(cReg, 55, 15))/100	,LF_VALDESC},;
						{Val(substr(cReg, 70, 15))/100	,LF_VALOR}}, 1))

				nReg	+= 1			                                                                                                                                                                                                                                                                                                         
			ElseIf cTpReg == "016"
				aTot[2][TT_EVCQREG]	++		//qtde reg		

				aTot[1][TP_EVCVBRT]	+= Val(Substr(cReg, 54, 15))/100		//vlr tot bruto
				aTot[1][TP_EVCVREJ]	+= Val(Substr(cReg, 84, 15))/100		//vlr tot rej
				aTot[1][TP_EVCVIAT]	+= Val(Substr(cReg, 54, 15))/100		//valor tot parc iata
				aTot[1][TP_EVCVDSC]	+= Val(Substr(cReg, 99, 15))/100		//vlr tot desc 
				aTot[1][TP_EVCVLIQ]	+= Val(Substr(cReg, 114, 15))/100		//vlr tot liq
				aTot[1][TP_EVCVEMB]	+= Val(Substr(cReg, 69, 15))/100		//vlr tot tx emb

				AADD(aLinha, GeraReg({{"016", LF_TPREG},;
						{dDtArq, LF_DTARQ	},;
						{cSeq, LF_SEQMOV },;
						{Substr(cReg, 25, 5)	,LF_AGENCIA},;
						{Substr(cReg, 22, 3)	,LF_BANCO},;
						{Substr(cReg, 137, 1)	,LF_BAND},;
						{Substr(cReg, 30, 11)	,LF_CONTA},;
						{StrData(Substr(cReg, 129, 8))	,LF_DTMOV},;
						{StrData(Substr(cReg, 41, 8))	,LF_DTRV},;
						{Substr(cReg, 4, 9)	,LF_NUMPV},;
						{Substr(cReg, 13, 9)	,LF_NUMRV},;
						{Val(Substr(cReg, 54, 15))/100	,LF_VALBRUT},;
						{Val(Substr(cReg, 99, 15))/100	,LF_VALDESC},;
						{Val(Substr(cReg, 114, 15))/100	,LF_VALOR},;
						{Substr(cReg, 49, 5)	,LF_QTDCV},;
						{Val(Substr(cReg, 84, 15))/100	,LF_RJTADO},;
						{Val(Substr(cReg, 69, 15))/100	,LF_TXEMB}}, 1))
				AAdd(aRV, {substr(cReg, 13, 9),; //numero da rv
							StrData(substr(cReg, 41, 8)),;  //data rv
							VAL(substr(cReg, 54, 15))/100,;  //valor bruto
							VAL(substr(cReg, 99, 15))/100 ,; //valor desconto
							VAL(substr(cReg, 114, 15))/100,;
							"4",; //valor liquido
							Substr(cReg, 22, 3),; //Banco
							Substr(cReg, 25, 5),; //Agencia
							Substr(cReg, 30, 11),; //Conta
							Substr(cReg, 4, 9); //Número do PV
							})
				nReg	+= 1			
			ElseIf cTpReg == "017"
				aTot[2][TT_EVCQREG]	++		//qtde reg			
			ElseIf cTpReg == "018"
				aTot[2][TT_EVCQREG]	++		//qtde reg	
				cTotParc := substr(cReg, 87, 2)
				AADD(aLinha, GeraReg({{"018", CV_TPREG},;
						{dDtArq, CV_DTARQ	},;
						{cSeq, CV_SEQMOV },;
						{'1', CV_BAIXA},;
						{dDtArq, CV_DTMOV},;						
						{Substr(cReg, 261, 1)	,CV_BAND},;
						{Substr(cReg, 141, 16)	,CV_BILHET1},;
						{Substr(cReg, 157, 16)	,CV_BILHET2},;
						{Substr(cReg, 173, 16)	,CV_BILHET3},;
						{Substr(cReg, 189, 16)	,CV_BILHET4},;
						{Substr(cReg, 68, 16)	,CV_CARTAO},;
						{StrData(Substr(cReg, 22, 8))	,CV_DTCV},;
						{Substr(cReg, 135, 2) + ":" + Substr(cReg, 137, 2) + ":" + Substr(cReg, 139, 2),CV_HRTRANS},;
						{Substr(cReg, 89, 12)	,CV_NSU},;
						{Substr(cReg, 129, 6)	,CV_NUMAUT},;
						{Substr(cReg, 4, 9)	,CV_NUMPV},;
						{Substr(cReg, 13, 9)	,CV_NUMRV},;
						{Substr(cReg, 258, 3)	,CV_PAIS},;
						{Substr(cReg, 87, 2)	,CV_NPARCEL},;
						{Substr(cReg, 101, 13)	,CV_REF},;
						{Substr(cReg, 84, 3)	,CV_STATUS},;
						{Substr(cReg, 251, 8)	,CV_TERM},;
						{Substr(cReg, 205, 1)	,CV_TPCAPT},;
						{Val(Substr(cReg, 221, 15))/100	,CV_VAL1PAR},;
						{Val(Substr(cReg, 38, 15))/100	,CV_VALBRUT},;
						{Val(Substr(cReg, 114, 15))/100	,CV_VALDESC},;
						{Val(Substr(cReg, 206, 15))/100	,CV_VALOR},;
						{Val(Substr(cReg, 236, 15))/100	,CV_VALPARC},;
						{VAL(Substr(cReg, 53, 15))/100	,CV_TXEMB}}, 3))
				nReg	+= 1					
			ElseIf cTpReg == "019"
				aTot[2][TT_EVCQREG]	++		//qtde reg			
			ElseIf cTpReg == "020" //lf
				aTot[2][TT_EVCQREG]	++		//qtde reg
				AADD(aLinha, GeraReg({{"020", LF_TPREG},;
						{dDtArq, LF_DTARQ	},;
						{cSeq, LF_SEQMOV },;
						{StrData(Substr(cReg, 85, 8))	,LF_DTMOV},;
						{StrData(Substr(cReg, 22, 8))	,LF_DTRV},;
						{Substr(cReg, 38, 2)+ "/" +cTotParc	,LF_PARCELA},;
						{Substr(cReg, 4, 9)	,LF_NUMPV},;
						{Substr(cReg, 13, 9)	,LF_NUMRV},;
						{Val(Substr(cReg, 40, 15))/100	,LF_VALBRUT},;
						{Val(Substr(cReg, 55, 15))/100	,LF_VALDESC},;
						{Val(Substr(cReg, 70, 15))/100	,LF_VALOR}}, 1))
				nReg	+= 1					
			ElseIf cTpReg == "021"
				aTot[2][TT_EVCQREG]	++		//qtde reg			
			ElseIf cTpReg == "022"
				aTot[2][TT_EVCQREG]	++		//qtde reg

				aTot[1][TP_EVCVBRT]	+= Val(Substr(cReg, 54, 15))/100		//vlr tot bruto
				aTot[1][TP_EVCVREJ]	+= Val(Substr(cReg, 84, 15))/100		//vlr tot rej
				aTot[1][TP_EVCVDLR]	+= Val(Substr(cReg, 54, 15))/100			//vlr tot dlr
				aTot[1][TP_EVCVDSC]	+= Val(Substr(cReg, 99, 15))/100		//vlr tot desc 
				aTot[1][TP_EVCVLIQ]	+= Val(Substr(cReg, 114, 15))/100		//vlr tot liq
				aTot[1][TP_EVCVGRJ]	+= Val(Substr(cReg, 69, 15))/100		//vlr tot gorj

				AADD(aLinha, GeraReg({{"022", LF_TPREG},;
						{dDtArq, LF_DTARQ	},;
						{cSeq, LF_SEQMOV },;
						{Substr(cReg, 25, 5)	,LF_AGENCIA},;
						{Substr(cReg, 22, 3)	,LF_BANCO},;
						{Substr(cReg, 137, 1)	,LF_BAND},;
						{Substr(cReg, 30, 11)	,LF_CONTA},;
						{StrData(Substr(cReg, 129, 8))	,LF_DTMOV},;
						{strData(Substr(cReg, 41, 8))	,LF_DTRV},;
						{Substr(cReg, 4, 9)	,LF_NUMPV},;
						{Substr(cReg, 13, 9)	,LF_NUMRV},;
						{Val(Substr(cReg, 54, 15))/100	,LF_VALBRUT},;
						{Val(Substr(cReg, 99, 15))/100	,LF_VALDESC},;
						{Val(Substr(cReg, 114, 15))/100	,LF_VALOR},;
						{Substr(cReg, 49, 5)	,LF_QTDCV},;
						{Val(Substr(cReg, 69, 15))/100	,LF_GORJETA},;
						{Val(Substr(cReg, 84, 15))/100	,LF_RJTADO}}, 1))
				AAdd(aRV, {substr(cReg, 13, 9),; //numero da rv
							StrData(substr(cReg, 41, 8)),;  //data rv
							VAL(substr(cReg, 54, 15))/100,;  //valor bruto
							(VAL(substr(cReg, 99, 15))/100 + Val(Substr(cReg, 84, 15))/100 - Val(Substr(cReg, 69, 15))/100 ),; //valor desconto
							VAL(substr(cReg, 114, 15))/100,;
							"3",; //valor liquido
							Substr(cReg, 22, 3),;
							Substr(cReg, 25, 5),;
							Substr(cReg, 30, 11),;
							Substr(cReg, 4, 9);
							})
				nReg	+= 1				
			ElseIf cTpReg == "024"
				aTot[2][TT_EVCQREG]	++		//qtde reg

				AADD(aLinha, GeraReg({{"024", CV_TPREG},;
						{dDtArq, CV_DTARQ},;
						{cSeq, CV_SEQMOV},;
						{'1', CV_BAIXA},;
						{dDtArq, CV_DTMOV},;						
						{Substr(cReg, 168, 1), CV_BAND},;
						{Substr(cReg, 68, 16), CV_CARTAO},;
						{Val(Substr(cReg, 87, 9))/100, CV_COTACAO},;
						{StrData(Substr(cReg, 96, 8)), CV_DTCOT},;
						{StrData(Substr(cReg, 22, 8)), CV_DTCV},;
						{Val(Substr(cReg, 53, 15))/100, CV_GORJETA},;
						{Substr(cReg, 150, 2) + ":" + Substr(cReg, 152, 2) + ":" + Substr(cReg, 154, 2), CV_HRTRANS},;
						{Substr(cReg, 104, 12)	,CV_NSU},;
						{Substr(cReg, 144, 6)	,CV_NUMAUT},;
						{Substr(cReg, 4, 9)	,CV_NUMPV},;
						{Substr(cReg, 13, 9)	,CV_NUMRV},;
						{Substr(cReg, 165, 3)	,CV_PAIS},;
						{Substr(cReg, 116, 13)	,CV_REF},;
						{Substr(cReg, 84, 3)	,CV_STATUS},;
						{Substr(cReg, 156, 8)	,CV_TERM},;
						{Substr(cReg, 164, 1)	,CV_TPCAPT},;
						{Val(Substr(cReg, 38, 15))/100	,CV_VALBRUT},;
						{Val(Substr(cReg, 129, 15))/100	,CV_VALDESC}}, 3))
				nReg	+= 1			
			ElseIf cTpReg == "026"
				aTot[2][TT_EVCQREG]	++		//qtde reg

				If  Val(Substr(cReg, 13, 15))/100 == aTot[1][TP_EVCVBRT].And.;		 	//vlr tot bruto
						Val(Substr(cReg, 34, 15))/100 == aTot[1][TP_EVCVREJ].And.;			//vlr tot rej
						Val(Substr(cReg, 49, 15))/100 == aTot[1][TP_EVCVROT].And.;			//vlr tot rot
						Val(Substr(cReg, 64, 15))/100 == aTot[1][TP_EVCVPAR].And.;			//vls tot parc
						Val(Substr(cReg, 79, 15))/100 == aTot[1][TP_EVCVIAT].And.;			//valor tot parc iata
						Val(Substr(cReg, 94, 15))/100 == aTot[1][TP_EVCVDLR].And.;			//vlr tot dlr
						Val(Substr(cReg, 109, 15))/100 == aTot[1][TP_EVCVDSC].And.;			//vlr tot desc 
						Val(Substr(cReg, 124, 15))/100 == aTot[1][TP_EVCVLIQ].And.;			//vlr tot liq
						Val(Substr(cReg, 139, 15))/100 == aTot[1][TP_EVCVGRJ].And.;			//vlr tot gorj
						Val(Substr(cReg, 154, 15))/100 == aTot[1][TP_EVCVEMB]			//vlr tot tx emb
					lValid := .T.
					
					aTot[2][TT_EVCVBRT]	+= aTot[1][TP_EVCVBRT]
					aTot[2][TT_EVCVROT]	+= aTot[1][TP_EVCVROT]
					aTot[2][TT_EVCVPAR]	+= aTot[1][TP_EVCVPAR]
					aTot[2][TT_EVCVIAT]	+= aTot[1][TP_EVCVIAT]
					aTot[2][TT_EVCVDLR]	+= aTot[1][TP_EVCVDLR]
					aTot[2][TT_EVCVDSC]	+= aTot[1][TP_EVCVDSC]
					aTot[2][TT_EVCVLIQ]	+= aTot[1][TP_EVCVLIQ]
					aTot[2][TT_EVCVGRJ]	+= aTot[1][TP_EVCVGRJ]
					aTot[2][TT_EVCVEMB]	+= aTot[1][TP_EVCVEMB]

					aTot[1][TP_EVCVBRT] := 0		 	//vlr tot bruto
					aTot[1][TP_EVCVREJ] := 0			//vlr tot rej
					aTot[1][TP_EVCVROT] := 0			//vlr tot rot
					aTot[1][TP_EVCVPAR] := 0			//vls tot parc
					aTot[1][TP_EVCVIAT] := 0			//valor tot parc iata
					aTot[1][TP_EVCVDLR] := 0			//vlr tot dlr
					aTot[1][TP_EVCVDSC] := 0			//vlr tot desc 
					aTot[1][TP_EVCVLIQ] := 0			//vlr tot liq
					aTot[1][TP_EVCVGRJ] := 0			//vlr tot gorj
					aTot[1][TP_EVCVEMB] := 0			//vlr tot tx emb
				Else
					lValid := .F.
					If lVisual
						MsgAlert("O arquivo possui diferença em seus totalizadores!")
					EndIf
					Exit
				EndIf


			ElseIf cTpReg == "028" .And. lValid
				aTot[2][TT_EVCQREG]	++		//qtde reg

				If	aTot[2][TT_EVCQMAT] == Val(Substr(cReg, 4, 4)) .And.;
						aTot[2][TT_EVCQREG] == Val(Substr(cReg, 8, 6)) .And.; 	
						aTot[2][TT_EVCVBRT]	== Val(Substr(cReg, 23, 15))/100 .And.;
						aTot[2][TT_EVCVROT]	== Val(Substr(cReg, 59, 15))/100 .And.;
						aTot[2][TT_EVCVPAR]	== Val(Substr(cReg, 74, 15))/100 .And.;
						aTot[2][TT_EVCVIAT]	== Val(Substr(cReg, 89, 15))/100 .And.;
						aTot[2][TT_EVCVDLR]	== Val(Substr(cReg, 104, 15))/100 .And.;
						aTot[2][TT_EVCVDSC]	== Val(Substr(cReg, 119, 15))/100 .And.;
						aTot[2][TT_EVCVLIQ]	== Val(Substr(cReg, 134, 15))/100 .And.;
						aTot[2][TT_EVCVGRJ]	== Val(Substr(cReg, 149, 15))/100 .And.;
						aTot[2][TT_EVCVEMB]	== Val(Substr(cReg, 164, 15))/100
					lValid := .T.
				Else
					lValid := .F.
					If lVisual
						MsgAlert("O arquivo possui diferença em seus totalizadores!")		
					EndIf
					Exit		
				EndIf
			EndIf
		End
		
		If lValid
			For nX := 1 to Len(aLinha)
				If aLinha[nX][1] $ "006|010|014|016|020|022"
					AADD(aDados[1],{{"ZW_FILIAL", xFilial("SZW") },;
									{"ZW_TPREG", aLinha[nX][LF_TPREG]},;
									{"ZW_DTARQ", aLinha[nX][LF_DTARQ]},;
									{"ZW_SEQMOV", aLinha[nX][LF_SEQMOV]},;
									{"ZW_AGENCIA", aLinha[nX][LF_AGENCIA]},;
									{"ZW_BANCO", aLinha[nX][LF_BANCO]},;
									{"ZW_BAND", aLinha[nX][LF_BAND]},;
									{"ZW_CONTA", aLinha[nX][LF_CONTA]},;
									{"ZW_DEBCRED", aLinha[nX][LF_DEBCRED]},;
									{"ZW_DTLANC", aLinha[nX][LF_DTLANC]},;
									{"ZW_DTMOV", aLinha[nX][LF_DTMOV]},;
									{"ZW_DTRV", aLinha[nX][LF_DTRV]},;
									{"ZW_NUMDOC", aLinha[nX][LF_NUMDOC]},;
									{"ZW_NUMPV", aLinha[nX][LF_NUMPV]},;
									{"ZW_NUMRV", aLinha[nX][LF_NUMRV]},;
									{"ZW_PARCELA", aLinha[nX][LF_PARCELA]},;
									{"ZW_PVORI", aLinha[nX][LF_PVORI]},;
									{"ZW_STATUS", aLinha[nX][LF_STATUS]},;
									{"ZW_TPTRANS", aLinha[nX][LF_TPTRANS]},;
									{"ZW_VALBRUT", aLinha[nX][LF_VALBRUT]},;
									{"ZW_VALDESC", aLinha[nX][LF_VALDESC]},;
									{"ZW_VALOR", aLinha[nX][LF_VALOR]},;
									{"ZW_VALORI", aLinha[nX][LF_VALORI]},;
									{"ZW_VENCORI", aLinha[nX][LF_VENCORI]},;
									{"ZW_QTDCV", aLinha[nX][LF_QTDCV]},;
									{'ZW_GORJETA', aLinha[nX][LF_GORJETA]},;
									{'ZW_BAIXA', aLinha[nX][LF_BAIXA]};
									})
				ElseIf aLinha[nX][1] $ "005|011"
					AADD(aDados[2],{{"Z01_FILIAL", xFilial("Z01")},;
									{"Z01_TPREG ", aLinha[nX][AD_TPREG]},;
									{"Z01_DTARQ", aLinha[nX][AD_DTARQ]},;
									{"Z01_SEQMOV", aLinha[nX][AD_SEQMOV]},;
									{"Z01_AGENCI", aLinha[nX][AD_AGENCIA]},;
									{"Z01_AUT", aLinha[nX][AD_AUT]},;
									{"Z01_BANCO", aLinha[nX][AD_BANCO]},;
									{"Z01_BAND", aLinha[nX][AD_BAND]},;
									{"Z01_BANDOR", aLinha[nX][AD_BANDORI]},;
									{"Z01_CARTAO", aLinha[nX][AD_CARTAO]},;
									{"Z01_COMP", aLinha[nX][AD_COMP]},;
									{"Z01_CONTA", aLinha[nX][AD_CONTA]},;
									{"Z01_DATA", aLinha[nX][AD_DATA]},;
									{"Z01_DEBCRD", aLinha[nX][AD_DEBCRED]},;
									{"Z01_DTCV", aLinha[nX][AD_DTCV]},;
									{"Z01_DTMOV", aLinha[nX][AD_DTMOV]},;
									{"Z01_DTRVOR", aLinha[nX][AD_DTRVORI]},;
									{"Z01_DTSOL", aLinha[nX][AD_DTSOL]},;
									{"Z01_MESREF", aLinha[nX][AD_MESREF]},;
									{"Z01_MOTI", aLinha[nX][AD_MOTI]},;
									{"Z01_CODREQ", aLinha[nX][AD_CODREQ]},;
									{"Z01_NETDES", aLinha[nX][AD_NETDES]},;
									{"Z01_NRETEN", aLinha[nX][AD_NRETEN]},;
									{"Z01_NSU", aLinha[nX][AD_NSU]},;
									{"Z01_NUMCB", aLinha[nX][AD_NUMCB]},;
									{"Z01_NUMDOC", aLinha[nX][AD_NUMDOC]},;
									{"Z01_NUMPV", aLinha[nX][AD_NUMPV]},;
									{"Z01_RVORI", aLinha[nX][AD_RVORI]},;
									{"Z01_PARCEL", aLinha[nX][AD_PARCELA]},;
									{"Z01_PEND", aLinha[nX][AD_PEND]},;
									{"Z01_PVORI", aLinha[nX][AD_PVORI]},;
									{"Z01_REF", aLinha[nX][AD_REF]},;
									{"Z01_RVORI", aLinha[nX][AD_RVORI]},;
									{"Z01_TIPODB", aLinha[nX][AD_TIPODEB]},;
									{"Z01_TOTDEB", aLinha[nX][AD_TOTDEB]},;
									{"Z01_VALCAN", aLinha[nX][AD_VALCANC]},;
									{"Z01_VALCV", aLinha[nX][AD_VALCV]},;
									{"Z01_VALOR", aLinha[nX][AD_VALOR]},;
									{"Z01_VALORI", aLinha[nX][AD_VALORI]},;
									{"Z01_VALPC", aLinha[nX][AD_VALPC]},;
									{"Z01_NSU", aLinha[nX][AD_NSU]};
									})
				ElseIf aLinha[nX][1] $ "008|012|018|024"
					AADD(aDados[3],{{"Z02_FILIAL", xFilial("Z02")},;
									{"Z02_TPREG", aLinha[nX][CV_TPREG]},;
									{"Z02_DTARQ", aLinha[nX][CV_DTARQ]},;
									{"Z02_SEQMOV", aLinha[nX][CV_SEQMOV]},;
									{"Z02_BAND", aLinha[nX][CV_BAND]},;
									{"Z02_BILHE1", aLinha[nX][CV_BILHET1]},;
									{"Z02_BILHE2", aLinha[nX][CV_BILHET2]},;
									{"Z02_BILHE3", aLinha[nX][CV_BILHET3]},;
									{"Z02_BILHE4", aLinha[nX][CV_BILHET4]},;
									{"Z02_CARTAO", aLinha[nX][CV_CARTAO]},;
									{"Z02_COTACA", aLinha[nX][CV_COTACAO]},;
									{"Z02_DTCOT", aLinha[nX][CV_DTCOT]},;
									{"Z02_DTCV", aLinha[nX][CV_DTCV]},;
									{"Z02_DTMOV", aLinha[nX][CV_DTMOV]},;
									{"Z02_GORJET", aLinha[nX][CV_GORJETA]},;
									{"Z02_HRTRAN", aLinha[nX][CV_HRTRANS]},;
									{"Z02_NSU", aLinha[nX][CV_NSU]},;
									{"Z02_NUMAUT", aLinha[nX][CV_NUMAUT]},;
									{"Z02_NUMPV", aLinha[nX][CV_NUMPV]},;
									{"Z02_NUMRV", aLinha[nX][CV_NUMRV]},;
									{"Z02_PAIS", aLinha[nX][CV_PAIS]},;
									{"Z02_NPARCE", aLinha[nX][CV_NPARCEL]},;
									{"Z02_REF", aLinha[nX][CV_REF]},;
									{"Z02_STATUS", aLinha[nX][CV_STATUS]},;
									{"Z02_TERM", aLinha[nX][CV_TERM]},;
									{"Z02_TPCAPT", aLinha[nX][CV_TPCAPT]},;
									{"Z02_VAL1PA", aLinha[nX][CV_VAL1PAR]},;
									{"Z02_VALBRT", aLinha[nX][CV_VALBRUT]},;
									{"Z02_VALDSC", aLinha[nX][CV_VALDESC]},;
									{"Z02_VALOR", aLinha[nX][CV_VALOR]},;
									{"Z02_VALPAR", aLinha[nX][CV_VALPARC]},;
									{"Z02_TXEMB", aLinha[nX][CV_TXEMB]},;
									{"Z02_BAIXA", aLinha[nX][CV_BAIXA]};
									})
				EndIf
			Next nX
			For nX := 1 to Len(aRV)
				AADD(aDados[4],{{"ZZ_FILIAL", xFilial("SZZ")},;
									{"ZZ_NUMRV", aRV[nX][1]},;
									{"ZZ_DTRV", aRV[nX][2]},;
									{"ZZ_VALBRUT", aRV[nX][3]},;
									{"ZZ_VALDESC", aRV[nX][4]},;
									{"ZZ_VALOR", aRV[nX][5]},;
									{"ZZ_TIPO", aRV[nX][6]},;
									{"ZZ_BANCO", aRV[nX][7]},;
									{"ZZ_AGENCIA", aRV[nX][8]},;
									{"ZZ_CONTA", aRV[nX][9]},;
									{"ZZ_NUMPV", aRV[nX][10]};
									})
			Next nX
			GrvDados(aDados, "2")
			If lVisual
				MsgInfo("Arquivo importado com sucesso!")
			EndIf
			lMove := .T.
			cArqImp := "EEVC"						
		Else
			If lVisual
				MsgInfo("Arquivo com inconsistências!")
			EndIf
			cArqImp := "3"	
		EndIf

	ElseIf cTpArq == "3"
		nx:=1
		While !oReader:EndOfStream()
			//Recebe proxima linha do arquivo
			aReg := Split(oReader:ReadLine(), ",")
			cTpReg := aReg[1]
			If cTpReg == "01" //resumo de vendas
				aTot[3][TT_EVDQREG]	++	
				aTot[1][TP_EVDRV] ++		
				aTot[1][TP_EVDCV] += Val(aReg[6])
				
				If Val(aReg[4])<>0
					aTot[1][TP_EVDBRT] += Val(aReg[7])/100
					aTot[1][TP_EVDDSC] += Val(aReg[8])/100
					aTot[1][TP_EVDLIQ] += Val(aReg[9])/100
				Else
					aTot[1][TP_EVDPRE] += Val(aReg[7])/100
					aTot[1][TP_EVDDSCP] += Val(aReg[8])/100
					aTot[1][TP_EVDLIQP] += Val(aReg[9])/100
				EndIf
				cTpRV := aReg[10]
				AADD(aLinha, GeraReg({{aReg[1], LF_TPREG},;
						{cSeq, LF_SEQMOV},;
						{aReg[2], LF_NUMPV},;
						{StrData(aReg[3]), LF_DTLANC},;
						{StrData(aReg[4]), LF_DTRV },;
						{aReg[5], LF_NUMRV},;
						{aReg[6], LF_QTDCV},;
						{Val(aReg[7])/100, LF_VALBRUT},;
						{Val(aReg[8])/100, LF_VALDESC},;
						{Val(aReg[9])/100, LF_VALOR},;
						{cTpRV, LF_TPTRANS},;
						{aReg[11], LF_BANCO},;
						{aReg[12], LF_AGENCIA},;
						{aReg[13], LF_CONTA},;
						{aReg[14], LF_BAND},;
						{"2",LF_BAIXA},;
						{"C", LF_DEBCRED}}, 1))
				AAdd(aRV, {aReg[5],; //numero da rv
						StrData(aReg[4]),; //data rv
						Val(aReg[7])/100,; //valor bruto
						Val(aReg[8])/100,; //valor desconto
						Val(aReg[9])/100,; //valor liquido
						IIF(cTpRV == "P", "2", "1"),; //Tipo do RV
						aReg[11],; //Banco
						aReg[12],; //Agencia
						aReg[13],; //Conta
						aReg[2]}) //Num PV
			ElseIf cTpReg == "02" //total do ponto de venda
				aTot[3][TT_EVDQREG]	++	
				
				If aTot[1][TP_EVDRV] ==	Val(aReg[3]) .And.;	
						aTot[1][TP_EVDCV] ==	Val(aReg[4]) .And.;		
						aTot[1][TP_EVDBRT] ==	Val(aReg[5])/100 .And.;
						aTot[1][TP_EVDDSC] ==	Val(aReg[6])/100 .And.;
						aTot[1][TP_EVDLIQ] ==	Val(aReg[7])/100 .And.;
						aTot[1][TP_EVDPRE] ==	Val(aReg[8])/100 .And.;
						aTot[1][TP_EVDDSCP] ==	Val(aReg[9])/100 .And.;
						aTot[1][TP_EVDLIQP] ==	Val(aReg[10])/100			
					lValid := .T.
					aTot[2][TM_EVDRV]	+= aTot[1][TP_EVDRV]	
					aTot[2][TM_EVDCV]	+= aTot[1][TP_EVDCV]	
					aTot[2][TM_EVDBRT]  += aTot[1][TP_EVDBRT]
					aTot[2][TM_EVDDSC]  += aTot[1][TP_EVDDSC]
					aTot[2][TM_EVDLIQ]  += aTot[1][TP_EVDLIQ]
					aTot[2][TM_EVDPRE]  += aTot[1][TP_EVDPRE]
					aTot[2][TM_EVDDSCP] += aTot[1][TP_EVDDSCP]
					aTot[2][TM_EVDLIQP] += aTot[1][TP_EVDLIQP]
					
					aTot[1][TP_EVDRV] := 0	
					aTot[1][TP_EVDCV] := 0		
					aTot[1][TP_EVDBRT] := 0
					aTot[1][TP_EVDDSC] := 0
					aTot[1][TP_EVDLIQ] := 0
					aTot[1][TP_EVDPRE] := 0
					aTot[1][TP_EVDDSCP] := 0
					aTot[1][TP_EVDLIQP] := 0	
				Else
					lValid := .F.
					If lVisual
						MsgAlert("O arquivo possui diferença em seus totalizadores!")	
					EndIf
					Exit	
				EndIf
			ElseIf cTpReg == "03" .And. lValid  //total da matriz
				aTot[3][TT_EVDQREG]	++	
	
				If aTot[2][TM_EVDRV] ==	Val(aReg[3]) .And.; 	
						aTot[2][TM_EVDCV] ==	Val(aReg[4]) .And.;	
						aTot[2][TM_EVDBRT] ==	Val(aReg[5])/100 .And.;
						aTot[2][TM_EVDDSC] ==	Val(aReg[6])/100 .And.;
						aTot[2][TM_EVDLIQ] ==	Val(aReg[7])/100 .And.;
						aTot[2][TM_EVDPRE] ==	Val(aReg[8])/100 .And.;
						aTot[2][TM_EVDDSCP] ==	Val(aReg[9])/100 .And.;
						aTot[2][TM_EVDLIQP] ==	Val(aReg[10])/100
					lValid := .T.
					aTot[3][TT_EVDRV]	+=aTot[2][TM_EVDRV]	
					aTot[3][TT_EVDCV]	+=aTot[2][TM_EVDCV]	
					aTot[3][TT_EVDBRT]	+=aTot[2][TM_EVDBRT]
					aTot[3][TT_EVDDSC]  +=aTot[2][TM_EVDDSC]
					aTot[3][TT_EVDLIQ]  +=aTot[2][TM_EVDLIQ]
					aTot[3][TT_EVDPRE]  +=aTot[2][TM_EVDPRE]
					aTot[3][TT_EVDDSCP] +=aTot[2][TM_EVDDSCP]
					aTot[3][TT_EVDLIQP] +=aTot[2][TM_EVDLIQP]
					
					aTot[2][TM_EVDRV] := 0 	
					aTot[2][TM_EVDCV] := 0	
					aTot[2][TM_EVDBRT] := 0
					aTot[2][TM_EVDDSC] := 0
					aTot[2][TM_EVDLIQ] := 0
					aTot[2][TM_EVDPRE] := 0
					aTot[2][TM_EVDDSCP] := 0
					aTot[2][TM_EVDLIQP] := 0
				Else
					lValid := .F.
					If lVisual
						MsgAlert("O arquivo possui diferença em seus totalizadores!")	
					EndIf
					Exit	
				EndIf
		
			ElseIf cTpReg == "04" .And. lValid //total do arquivo
				aTot[3][TT_EVDQREG]	++	
				If aTot[3][TT_EVDRV] ==	Val(aReg[3]) .And. ;
						aTot[3][TT_EVDCV] == Val(aReg[4]) .And. ;
						aTot[3][TT_EVDBRT] == Val(aReg[5])/100 .And. ;
						aTot[3][TT_EVDDSC] == Val(aReg[6])/100 .And. ;
						aTot[3][TT_EVDLIQ] == Val(aReg[7])/100 .And. ;
						aTot[3][TT_EVDPRE] == Val(aReg[8])/100 .And. ;
						aTot[3][TT_EVDDSCP] == Val(aReg[9])/100 .And. ;
						aTot[3][TT_EVDLIQP] == Val(aReg[10])/100 .And. ;
						aTot[3][TT_EVDQREG] == Val(aReg[11])
						lValid := .T.
				Else
					lValid := .F.
					If lVisual
						MsgAlert("O arquivo possui diferença em seus totalizadores!")		
					EndIf
					Exit
				EndIf
			ElseIf cTpReg == "05"  //detalhamento dos comprovantes
				aTot[3][TT_EVDQREG]	++	
				AADD(aLinha, GeraReg({{aReg[1], CV_TPREG},;
						{cSeq, AD_SEQMOV},;
						{aReg[2], CV_NUMPV},;
						{aReg[3], CV_NUMRV},;
						{strData(aReg[4]), CV_DTCV},;
						{Val(aReg[5])/100, CV_VALBRUT},;
						{Val(aReg[6])/100, CV_VALDESC},;
						{Val(aReg[7])/100, CV_VALOR},;
						{aReg[8], CV_CARTAO},;
						{aReg[10], CV_NSU},;
						{StrData(aReg[11]), CV_DTMOV},;
						{aReg[12], CV_STATUS},;
						{SUBSTR(aReg[13], 1, 2) + ":" + SUBSTR(aReg[13], 3, 2) + ":" + SUBSTR(aReg[13], 3, 2), CV_HRTRANS},;
						{aReg[14], CV_TERM},;
						{aReg[15], CV_TPCAPT},;
						{aReg[19], CV_BAND},;
						{IIf(Len(aReg)==20,aReg[20], ""), CV_NUMAUT},;
						{dDtArq, CV_DTARQ},;
						{IIF(cTpRV == "D", "2", "1"), CV_BAIXA}}, 3))
			ElseIf cTpReg == "06" //resumo redeshop/maestro suspensos para pagto
				aTot[3][TT_EVDQREG]	++	
				AADD(aLinha, GeraReg({{"06", AD_TPREG},;
						{dDtArq, AD_DTARQ},;
						{cSeq, AD_SEQMOV},;
						{aReg[2], AD_NUMPV},;
						{aReg[3], AD_RVORI},;
						{StrData(aReg[5]), AD_DTRVORI},;
						{StrData(aReg[7]), AD_DATA},;
						{val(aReg[8])/100, AD_VALBRUT},;
						{Val(aReg[9])/100, AD_VALCANC},;
						{aReg[10], AD_VALOR},;
						{aReg[11], AD_BANCO},;
						{aReg[12], AD_AGENCIA},;
						{aReg[13], AD_CONTA},;
						{aReg[15], AD_BAND}},2))
			ElseIf cTpReg == "07" //resumo redeshop/maestro liberados para pagto
				aTot[3][TT_EVDQREG]	++	
				AADD(aLinha, GeraReg({{"07", AD_TPREG},;
						{dDtArq, AD_DTARQ},;
						{cSeq, AD_SEQMOV},;
						{aReg[2], AD_NUMPV},;
						{aReg[3], AD_RVORI},;
						{StrData(aReg[5]), AD_DTRVORI},;
						{StrData(aReg[7]), AD_DATA},;
						{val(aReg[8])/100, AD_VALBRUT},;
						{Val(aReg[9])/100, AD_VALCANC},;
						{aReg[10], AD_VALOR},;
						{aReg[11], AD_BANCO},;
						{aReg[12], AD_AGENCIA},;
						{aReg[13], AD_CONTA},;
						{aReg[14], AD_BAND}},2))
			ElseIf cTpReg == "08" //desagendamento de vendas pre datadas
				aTot[3][TT_EVDQREG]	++	
				AADD(aLinha, GeraReg({{"08", AD_TPREG},;
						{dDtArq, AD_DTARQ},;
						{cSeq, AD_SEQMOV },;
						{aReg[2], AD_NUMPV},;
						{aReg[3], AD_RVORI},;
						{StrData(aReg[4]), AD_DTRVORI},;
						{aReg[5], AD_NSU},;
						{val(aReg[6])/100, AD_VALCV},;
						{Val(aReg[7])/100, AD_VALCANC},;
						{aReg[8], AD_NUMCB},;
						{Strdata(aReg[9]), AD_DATA},;
						{Val(aReg[10])/100, AD_VALOR}},2))
			ElseIf cTpReg == "09" //transacoes predatadas liquidadas
				aTot[3][TT_EVDQREG]	++	
				BxPre("3", dDtArq, cSeq, aReg)
			ElseIf cTpReg == "10" //trans pre datadas nao liquidadas
				aTot[3][TT_EVDQREG]	++	
				AADD(aLinha, GeraReg({{"10", AD_TPREG},;
						{dDtArq, AD_DTARQ},;
						{cSeq, AD_SEQMOV },;
						{aReg[2], AD_NUMPV},;
						{aReg[3], AD_NSU},;
						{StrData(aReg[4]), AD_DTCV},;
						{StrData(aReg[5]), AD_DTLIM},;
						{Val(aReg[6])/100, AD_VALOR},;
						{Val(aReg[7])/100, AD_VALCV},;
						{aReg[8], AD_MOTI},;
						{aReg[9], AD_DESCAJ},;
						{aReg[10], AD_BAND}},2))
			ElseIf cTpReg == "11" //Ajustes Net
				aTot[3][TT_EVDQREG]	++	
				AADD(aLinha, GeraReg({{'11', AD_TPREG},;
						{dDtArq, AD_DTARQ},;
						{cSeq, AD_SEQMOV},;
						{aReg[2], AD_NUMPV},;
						{aReg[3], AD_RVORI},;
						{StrData(aReg[4]), AD_DATA},;
						{Val(aReg[5])/100, AD_VALOR},;
						{aReg[6], AD_DEBCRED},;
						{aReg[7], AD_MOTI},;
						{aReg[8], AD_DESCAJ},;
						{aReg[9], AD_CARTAO},;
						{StrData(aReg[10]), AD_DTCV},;
						{aReg[11], AD_RVORI},;
						{aReg[12], AD_REF},;
						{StrData(aReg[13]), AD_DTSOL},;
						{aReg[15], AD_PVORI},;
						{StrData(aReg[16]), AD_DTRVORI},;
						{Val(aReg[17])/100, AD_VALCV},;
						{aReg[18], AD_NETDES},;
						{StrData(aReg[19]), AD_DTMOV},;
						{Val(aReg[20])/100, AD_VALORI},;
						{Val(aReg[21])/100, AD_VALCANC},;
						{aReg[22], AD_NSU},;
						{aReg[23], AD_AUT},;
						{aReg[25], AD_NUMDOC},;
						{Val(aReg[26])/100, AD_TOTDEB},;
						{Val(aReg[27])/100, AD_PEND},;
						{aReg[28], AD_BANDORI},;
						{aReg[29], AD_BAND}},2))
			ElseIf cTpReg == "12" //Request
				aTot[3][TT_EVDQREG]	++	
				AADD(aLinha, GeraReg({{'12', AD_TPREG},;
						{dDtArq, AD_DTARQ},;
						{cSeq, AD_SEQMOV},;
						{aReg[2], AD_NUMPV},;
						{aReg[3], AD_RVORI},;
						{aReg[4], AD_CARTAO},;
						{Val(aReg[5])/100, AD_VALOR},;
						{StrData(aReg[6]), AD_DTRVORI},;
						{aReg[7], AD_REF},;
						{aReg[8], AD_NUMCB},;
						{aReg[9], AD_NSU},;
						{aReg[10], AD_AUT},;
						{aReg[11], AD_CODREQ},;
						{StrData(aReg[12]), AD_DTLIM},;
						{aReg[13], AD_BAND}},2))
			EndIf
		End
		If lValid
			For nX := 1 to Len(aLinha)
				If aLinha[nX][1] == "01"
					AADD(aDados[1],{{"ZW_FILIAL", xFilial("SZW")},;
									{"ZW_TPREG", aLinha[nX][LF_TPREG]},;
									{"ZW_DTARQ", aLinha[nX][LF_DTARQ]},;
									{"ZW_SEQMOV", aLinha[nX][LF_SEQMOV]},;
									{"ZW_AGENCIA", aLinha[nX][LF_AGENCIA]},;
									{"ZW_BANCO", aLinha[nX][LF_BANCO]},;
									{"ZW_BAND", aLinha[nX][LF_BAND]},;
									{"ZW_CONTA", aLinha[nX][LF_CONTA]},;
									{"ZW_DEBCRED", aLinha[nX][LF_DEBCRED]},;
									{"ZW_DTLANC", aLinha[nX][LF_DTLANC]},;
									{"ZW_DTMOV", aLinha[nX][LF_DTMOV]},;
									{"ZW_DTRV", aLinha[nX][LF_DTRV]},;
									{"ZW_NUMDOC", aLinha[nX][LF_NUMDOC]},;
									{"ZW_NUMPV", aLinha[nX][LF_NUMPV]},;
									{"ZW_NUMRV", aLinha[nX][LF_NUMRV]},;
									{"ZW_PARCELA", aLinha[nX][LF_PARCELA]},;
									{"ZW_PVORI", aLinha[nX][LF_PVORI]},;
									{"ZW_STATUS", aLinha[nX][LF_STATUS]},;
									{"ZW_TPTRANS", aLinha[nX][LF_TPTRANS]},;
									{"ZW_VALBRUT", aLinha[nX][LF_VALBRUT]},;
									{"ZW_VALDESC", aLinha[nX][LF_VALDESC]},;
									{"ZW_VALOR", aLinha[nX][LF_VALOR]},;
									{"ZW_VALORI", aLinha[nX][LF_VALORI]},;
									{"ZW_VENCORI", aLinha[nX][LF_VENCORI]},;
									{"ZW_QTDCV", aLinha[nX][LF_QTDCV]},;
									{'ZW_GORJETA', aLinha[nX][LF_GORJETA]},;
									{'ZW_BAIXA', aLinha[nX][LF_BAIXA]};
									})
				ElseIf aLinha[nX][1] $ "06|07|08|10|11"
					AADD(aDados[2],{{"Z01_FILIAL", xFilial("Z01")},;
									{"Z01_TPREG ", aLinha[nX][AD_TPREG]},;
									{"Z01_DTARQ", aLinha[nX][AD_DTARQ]},;
									{"Z01_SEQMOV", aLinha[nX][AD_SEQMOV]},;
									{"Z01_AGENCI", aLinha[nX][AD_AGENCIA]},;
									{"Z01_AUT", aLinha[nX][AD_AUT]},;
									{"Z01_BANCO", aLinha[nX][AD_BANCO]},;
									{"Z01_BAND", aLinha[nX][AD_BAND]},;
									{"Z01_BANDOR", aLinha[nX][AD_BANDORI]},;
									{"Z01_CARTAO", aLinha[nX][AD_CARTAO]},;
									{"Z01_COMP", aLinha[nX][AD_COMP]},;
									{"Z01_CONTA", aLinha[nX][AD_CONTA]},;
									{"Z01_DATA", aLinha[nX][AD_DATA]},;
									{"Z01_DEBCRD", aLinha[nX][AD_DEBCRED]},;
									{"Z01_DTCV", aLinha[nX][AD_DTCV]},;
									{"Z01_DTMOV", aLinha[nX][AD_DTMOV]},;
									{"Z01_DTRVOR", aLinha[nX][AD_DTRVORI]},;
									{"Z01_DTSOL", aLinha[nX][AD_DTSOL]},;
									{"Z01_MESREF", aLinha[nX][AD_MESREF]},;
									{"Z01_MOTI", aLinha[nX][AD_MOTI]},;
									{"Z01_CODREQ", aLinha[nX][AD_CODREQ]},;
									{"Z01_NETDES", aLinha[nX][AD_NETDES]},;
									{"Z01_NRETEN", aLinha[nX][AD_NRETEN]},;
									{"Z01_NSU", aLinha[nX][AD_NSU]},;
									{"Z01_NUMCB", aLinha[nX][AD_NUMCB]},;
									{"Z01_NUMDOC", aLinha[nX][AD_NUMDOC]},;
									{"Z01_NUMPV", aLinha[nX][AD_NUMPV]},;
									{"Z01_RVORI", aLinha[nX][AD_RVORI]},;
									{"Z01_PARCEL", aLinha[nX][AD_PARCELA]},;
									{"Z01_PEND", aLinha[nX][AD_PEND]},;
									{"Z01_PVORI", aLinha[nX][AD_PVORI]},;
									{"Z01_REF", aLinha[nX][AD_REF]},;
									{"Z01_RVORI", aLinha[nX][AD_RVORI]},;
									{"Z01_TIPODB", aLinha[nX][AD_TIPODEB]},;
									{"Z01_TOTDEB", aLinha[nX][AD_TOTDEB]},;
									{"Z01_VALCAN", aLinha[nX][AD_VALCANC]},;
									{"Z01_VALCV", aLinha[nX][AD_VALCV]},;
									{"Z01_VALOR", aLinha[nX][AD_VALOR]},;
									{"Z01_VALORI", aLinha[nX][AD_VALORI]},;
									{"Z01_VALPC", aLinha[nX][AD_VALPC]},;
									{"Z01_NSU", aLinha[nX][AD_NSU]};
									})
				Else
					AADD(aDados[3],{{"Z02_FILIAL", xFilial("Z02")},;
									{"Z02_TPREG", aLinha[nX][CV_TPREG]},;
									{"Z02_DTARQ", aLinha[nX][CV_DTARQ]},;
									{"Z02_SEQMOV", aLinha[nX][CV_SEQMOV]},;
									{"Z02_BAND", aLinha[nX][CV_BAND]},;
									{"Z02_BILHE1", aLinha[nX][CV_BILHET1]},;
									{"Z02_BILHE2", aLinha[nX][CV_BILHET2]},;
									{"Z02_BILHE3", aLinha[nX][CV_BILHET3]},;
									{"Z02_BILHE4", aLinha[nX][CV_BILHET4]},;
									{"Z02_CARTAO", aLinha[nX][CV_CARTAO]},;
									{"Z02_COTACA", aLinha[nX][CV_COTACAO]},;
									{"Z02_DTCOT", aLinha[nX][CV_DTCOT]},;
									{"Z02_DTCV", aLinha[nX][CV_DTCV]},;
									{"Z02_DTMOV", aLinha[nX][CV_DTMOV]},;
									{"Z02_GORJET", aLinha[nX][CV_GORJETA]},;
									{"Z02_HRTRAN", aLinha[nX][CV_HRTRANS]},;
									{"Z02_NSU", aLinha[nX][CV_NSU]},;
									{"Z02_NUMAUT", aLinha[nX][CV_NUMAUT]},;
									{"Z02_NUMPV", aLinha[nX][CV_NUMPV]},;
									{"Z02_NUMRV", aLinha[nX][CV_NUMRV]},;
									{"Z02_PAIS", aLinha[nX][CV_PAIS]},;
									{"Z02_NPARCE", aLinha[nX][CV_NPARCEL]},;
									{"Z02_REF", aLinha[nX][CV_REF]},;
									{"Z02_STATUS", aLinha[nX][CV_STATUS]},;
									{"Z02_TERM", aLinha[nX][CV_TERM]},;
									{"Z02_TPCAPT", aLinha[nX][CV_TPCAPT]},;
									{"Z02_VAL1PA", aLinha[nX][CV_VAL1PAR]},;
									{"Z02_VALBRT", aLinha[nX][CV_VALBRUT]},;
									{"Z02_VALDSC", aLinha[nX][CV_VALDESC]},;
									{"Z02_VALOR", aLinha[nX][CV_VALOR]},;
									{"Z02_VALPAR", aLinha[nX][CV_VALPARC]},;
									{"Z02_TXEMB", aLinha[nX][CV_TXEMB]},;
									{"Z02_BAIXA", aLinha[nX][CV_BAIXA]};
									})
				EndIf
			Next nX
			For nX := 1 to Len(aRV)
				AADD(aDados[4],{{"ZZ_FILIAL", xFilial("SZZ")},;
									{"ZZ_NUMRV", aRV[nX][1]},;
									{"ZZ_DTRV", aRV[nX][2]},;
									{"ZZ_VALBRUT", aRV[nX][3]},;
									{"ZZ_VALDESC", aRV[nX][4]},;
									{"ZZ_VALOR", aRV[nX][5]},;
									{"ZZ_VALREC", aRV[nX][5]},;
									{"ZZ_VALRES", aRV[nX][5]},;
									{"ZZ_TIPO", aRV[nX][6]},;
									{"ZZ_BANCO", aRV[nX][7]},;
									{"ZZ_AGENCIA", aRV[nX][8]},;
									{"ZZ_CONTA", aRV[nX][9]},;
									{"ZZ_NUMPV", aRV[nX][10]};
									})
			Next nX
			GrvDados(aDados, "3")
			If lVisual
				MsgInfo("Arquivo importado com sucesso!")
			EndIf
			lMove := .T.
			cArqImp := "EEVD"			
		Else
			If lVisual
				MsgInfo("Arquivo com inconsistências!")
			EndIf
			cArqImp := "3"	
		EndIf
		
	Else
		If lVisual
			msgalert("Arquivo não reconhecido")
		EndIf
		cArqImp := "2"
	EndIf
Else
	cArqImp := "1"
Endif

oReader:Close()

Return cArqImp

/*/{Protheus.doc} StrData
Transforma conteúdo da string contendo data no formato DDMMAAAA em conteúdo do tipo data

@param cDat, string, string contendo a data a ser convertida

@return dDat, data convertida.

@author Paulo Vinicius Santos Barbosa
@since 06/02/2015
@version 1.0
/*/
Static Function StrData(cDat)
Local dDat

cDat := substr(cDat, 1, 2) + "/" + substr(cDat, 3, 2) + "/" + substr(cDat, 5)
dDat := CtoD(cDat)

Return dDat

/*/{Protheus.doc} GrvDados
Recebe array contendo os registros dos arquivos importados e grava no banco de dados.

@param aDados, array, array com dados a serem gravados no banco de dados.

@author Paulo Vinicius Santos Barbosa
@since 06/02/2015
@version 1.0
/*/
Static Function GrvDados(aDados, cTpArq)
Local aArea		:= GetArea()
Local aAreaSZW	:= SZW->(GetArea())
Local aAreaSZZ	:= SZZ->(GetArea())
Local aAreaZ01	:= Z01->(GetArea())
Local aAreaZ02	:= Z02->(GetArea())
Local nX	:= 0
Local nY	:= 0	
Local nZ	:= 0
Local lNovo	:= .F.

IIf(cTpArq$"23", lNovo := .T., lNovo := .F.)

Begin Transaction

	If Len(aDados[1]) > 0
		DbSelectArea("SZW")
		DbSetOrder(1)		
		For nX := 1 to Len(aDados[1])//DTOS(ZW_DTRV)+ZW_NUMRV+ZW_PARCELA
			lNovo := !SZW->(dbSeek(xFilial("SZW") + DtoS(aDados[1][nX][12][2]) + aDados[1][nX][15][2] + aDados[1][nX][16][2]))
			If lNovo .And. cTpArq=="1"
				Loop
			EndIf
			RecLock("SZW",lNovo)
				For nY := 1 to Len(aDados[1][nX])
					SZW->&(aDados[1][nX][nY][1]) := aDados[1][nX][nY][2]
				Next nY
			SZW->( MsUnlock() )
		Next nX
	EndIf

	If Len(aDados[2]) > 0
		DbSelectArea("Z01")
		DbSetOrder(1)
		For nX := 1 to Len(aDados[2]) //'Z01_FILIAL+DTOS(Z01_DTRVOR)+Z01_RVORI'
			lNovo := !Z01->(dbSeek(xFilial("Z01") + DtoS(aDados[2][nX][17][2]) + aDados[2][nX][28][2]))
			RecLock("Z01",lNovo)
				For nY := 1 to Len(aDados[2][nX])
					Z01->&(aDados[2][nX][nY][1]) := aDados[2][nX][nY][2]
				Next nY
			Z01->( MsUnlock() )
		Next nX
	EndIf

	If Len(aDados[3]) > 0
		DbSelectArea("Z02")
		DbSetOrder(1)
		For nX := 1 to Len(aDados[3]) //Z02_FILIAL+DTOS(Z02_DTCV)+Z02_NUMRV+Z02_NSU
			lNovo := !Z02->(dbSeek(xFilial("Z02") + DtoS(aDados[3][nX][13][2]) + aDados[3][nX][20][2] + aDados[3][nX][17][2]))
			RecLock("Z02",lNovo)
				For nY := 1 to Len(aDados[3][nX])
					Z02->&(aDados[3][nX][nY][1]) := aDados[3][nX][nY][2]
				Next nY
			Z02->( MsUnlock() )
		Next nX
	EndIf

	If Len(aDados[4]) > 0
		DbSelectArea("SZZ")
		DbSetOrder(2)
		For nX := 1 to Len(aDados[4])//'ZZ_FILIAL+ZZ_NUMRV+ZZ_NUMPV+DTOS(ZZ_DTRV)'
			lNovo := !SZZ->(dbSeek(xFilial("SZZ") + aDados[4][nX][2][2] + aDados[4][nX][11][2] + DtoS(aDados[4][nX][3][2])))
			If lNovo .And. cTpArq=="1"
				Loop
			EndIf
			RecLock("SZZ",lNovo)
				For nY := 1 to Len(aDados[4][nX])
					SZZ->&(aDados[4][nX][nY][1]) := aDados[4][nX][nY][2]
				Next nY
			SZZ->( MsUnlock() )
		Next nX
	EndIf

End Transaction

RestArea(aAreaSZW)
RestArea(aAreaSZZ)
RestArea(aAreaZ01)
RestArea(aAreaZ02)
RestArea(aArea)

Return

/*/{Protheus.doc} GeraReg
Preenche array com dados a serem gravados no banco de dados, preenchendo valores que não foram passados com valores padrões.

@param aRegs, array, array com dados a serem gravados no banco de dados.
@param nTipo, numerico, Tipo do registro sendo recebido

@author Paulo Vinicius Santos Barbosa
@since 06/02/2015
@version 1.0
/*/
Static Function GeraReg(aRegs, nTipo)
Local nX        := 0
Local aPad      := {}

If nTipo == 1 //LF
	aPad := {"", 	StoD(""), "", "", "", "", "", "", StoD(""), StoD(""), StoD(""),;
							"", "", "", "", "", "", "", 0, 0, 0, 0, StoD(""), "", 0, 0, 0, "1"}
ElseIf nTipo == 2  //AD
	aPad := {"",	StoD(""), "",	"",	"", "", "", "", "", "", "", StoD(""), "", StoD(""),;
							StoD(""), StoD(""), StoD(""), StoD(""), "", "", "", "", "", "", "", "",;
							"", "", 0, "", "", "", "", 0, 0, 0, 0, 0, 0, 0, "", "", StoD(""), "", ""}
ElseIf nTipo == 3 //CV
	aPad := {"", StoD(""), "", "", "", "", "", "", "", 0, StoD(""), StoD(""), StoD(""), 0,;
							"", "", "", "", "", "", "01", "", "", "", "", 0, 0, 0, 0, 0, 0, "1"}
EndIf
For nX := 1 to Len(aRegs)
	aPad[aRegs[nX][2]] := aRegs[nX][1]
Next nX

Return aPad

Static Function SetParam(cDir,lRedeAI, cCat1, cCat2)
Local lRet := .F.
Local cCatPar := ""

If !(alltrim(cCat1) == "") .And. !(alltrim(cCat2) == "")
	If !empty(cDir)
		If ExElVldCat(cCat1, "1") .And. ExElVldCat(cCat2, "2")
			If Subst(cDir,2,2) <> ":"
				cDir := "C:\" + cDir
			EndIf
			If Subst(cDir,2,2) <> ":"
				cDir := "C:\" + cDir
			EndIf
			cCatPar := alltrim(cCat1) + "," + alltrim(cCat2)
			PutMv("MV_REDEAI",lRedeAI)
			PutMv("MV_REDECAT", cCatPar)
			PutMv("MV_REDEDIR",cDir)
			lRet := .T.
		Else
			lRet := .F.
		EndIf
	Else
		msgInfo("Informe o caminho onde os arquivos serão armazenados!")
	EndIf
Else
	msgInfo("Categoria não informada")
	lRet := .F.
EndIf

Return lRet

/*/{Protheus.doc} RedeRec
Função utilizada para verificar e vincular os comprovantes de vendas com títulos do Sistema

@author Paulo Vinicius Santos Barbosa
@since 06/02/2015
@version 1.0
/*/
Function RedeRec()
Local aArea     := GetArea()
Local aAreaSZW  := SZW->(GetArea())
Local aAreaSE1  := SE1->(GetArea())
Local aAreaZ02  := Z02->(GetArea())
Local oOk       := LoadBitMap(GetResources(), "LBTIK")
Local oNo       := LoadBitMap(GetResources(), "LBNO")
Local aExtrato  := {}
Local lVinculo  := .T.
Local cTitulo   := ""
Local nX        := 0
Local nNumParc  := 0

DbSelectArea("Z02")
Z02->(DbSetOrder(1))
ApplyFilter("Z02->Z02_DTCV == SZZ->ZZ_DTRV .And. Z02->Z02_NUMRV == SZZ->ZZ_NUMRV .And. Z02->Z02_BAIXA != '3'", "Z02", 1)

DbSelectArea("SE1")
SE1->(DbSetOrder(17))

While Z02->( !EOF() )
	If Z02->Z02_NPARCE == "01"
		lVinculo := SE1->(DbSeek(xFilial("SE1")+DtoS(Z02->Z02_DTCV)+Z02->Z02_NSU+Z02->Z02_NUMPV))
		If lVinculo
			If SE1->E1_SALDO == 0
				Z02->( DbSkip() )
				Loop
			Else
				cTitulo := ((xFilial("SE1"))+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_PESSOA+SE1->E1_SERIE)
			EndIf
		Else
			cTitulo := ""
		EndIf
		AADD(aExtrato, {lVinculo, Z02->Z02_VALBRT,"01/01", Z02->Z02_NSU, Z02->Z02_DTCV, Z02->Z02_NUMPV, cTitulo, VAL(Z02->Z02_NPARCEL)})
	Else
		nNumParc := Val(Z02->Z02_NPARCE )
		For nX := 1 to nNumParc
			lVinculo := SE1->(DBSeek(xFilial("SE1")+DtoS(Z02->Z02_DTCV)+Z02->Z02_NSU+Z02->Z02_NUMPV+StrZero(nX, 2)))
			
			If lVinculo
				lVinculo := IIF(Val(SE1->E1_PARCELA) != nX, !lVinculo, lVinculo)
				If SE1->E1_SALDO == 0
					Loop
				ElseIf lVinculo
					cTitulo := ((xFilial("SE1"))+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_PESSOA+SE1->E1_SERIE)
				Else
					cTitulo := ""
				EndIf
			Else
				cTitulo := ""
			EndIf
			AADD(aExtrato, {lVinculo,IIf(nX==1, Round(Z02->Z02_VALBRT/VAL(Z02->Z02_NPARCE), 2) + ABS(Z02->Z02_VALBRT - Round(Z02->Z02_VALBRT / VAL(Z02->Z02_NPARCE), 2) * VAL(Z02->Z02_NPARCE)), NoRound(Z02->Z02_VALBRT /VAL(Z02->Z02_NPARCE), 2)), StrZero(nX, 2)+ "/" +Z02->Z02_NPARCE ,Z02->Z02_NSU, Z02->Z02_DTCV, Z02->Z02_NUMPV, cTitulo, VAL(Z02->Z02_NPARCE)})
		Next nX
	EndIf
	Z02->( DbSkip() )
End

If Len(aExtrato) > 0
	DEFINE MSDIALOG oDlg FROM 40,168 TO 480,730 TITLE "Rede" Of oMainWnd PIXEL
	DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
	
		@ 006, 010 SAY "Vincular Comprovantes" of oDlg SIZE 80,9 PIXEL FONT oBold
		@ 013, 008 TO 15,330 Label '' Of oDlg PIXEL
		@ 020, 008 BITMAP oBitmap1 SIZE 205, 166 OF oDlg FILENAME "rede85x30.jpg" NOBORDER PIXEL
	
		oListBox := TWBrowse():New( 45,10,260,160,,{"","Valor","Parcela","Número do Comprovante","Data do Comprovante","Número do PV"},,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
		oListBox:SetArray(aExtrato)
		oListBox:bLine := { || {If(aExtrato[oListBox:nAt,1],oOk,oNo),AllTrim(Transform(aExtrato[oListBox:nAT][2], "@E 99,999,999.99")),aExtrato[oListBox:nAT][3],aExtrato[oListBox:nAT][4],DtoC(aExtrato[oListBox:nAT][5]);
			,aExtrato[oListBox:nAT][6]}	 }
		oListBox:bLDblClick := { || CVMark(aExtrato[oListBox:nAT])}
	
	   @210,240 BUTTON "Ok" SIZE 35 ,10   FONT oDlg:oFont ACTION (If(RedeVinc(aExtrato),(lRet:=.T.,oDlg:End()),Nil))  OF oDlg PIXEL
	   @210,200 BUTTON "Cancelar" SIZE 35 ,10   FONT oDlg:oFont ACTION (lRet:=.F.,oDlg:End())  OF oDlg PIXEL
	
	ACTIVATE MSDIALOG oDlg CENTERED
Else
	MsgInfo("Esse Resumo de Vendas já foi finalizado")
EndIf

Z02-> ( DbClearFilter() )
SE1-> ( DbClearFilter() )

RestArea(aAreaSZW)
RestArea(aAreaSE1)
RestArea(aAreaZ02)
RestArea(aArea)
Return

/*/{Protheus.doc} CVMark
Marca os títulos que serão vinculados ao comprovante selecionado.

@param aExtrato, array, Array contendo as informações do comprovante selecionado.

@author Paulo Vinicius Santos Barbosa
@since 06/02/2015
@version 1.0
/*/
Static Function CVMark(aExtrato)
Local oOk       := LoadBitMap(GetResources(), "LBTIK")
Local oNo       := LoadBitMap(GetResources(), "LBNO")
Local aArea		:= GetArea()
Local aAreaE1   := SE1->(GetArea())
Local aListE1   := {}
Local nX		:= 0
Local aExAux    := aExtrato
Local lMark     := .F.
Local cFilter   := ""

DbSelectArea("SE1")
SE1->(DbSetOrder(1))

cFilter := "(SE1->E1_RDNUMPV == '" + aExAux[6]
cFilter += "' .Or. Empty(SE1->E1_RDNUMPV)) .And. SE1->E1_SALDO > 0 .And. DtoS(SE1->E1_EMISSAO) == '"
cFilter += DtoS(aExAux[5]) + "' .And. SE1->E1_VALOR == " + AllTrim(Str(aExAux[2]))
If SZZ->ZZ_TIPO == "4" //Parcelado
	cFilter += ".And. SE1->E1_PARCELA == '" + SubStr(aExtrato[3], 1, 2) + "'"
EndIf
ApplyFilter(cFilter , "SE1", 1)

While SE1->( !EOF() )
	lMark := (aExAux[7] == xFilial("SE1")+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_PESSOA+SE1->E1_SERIE)
	AADD(aListE1, {lMark, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_PESSOA, SE1->E1_VALOR, SE1->E1_SERIE, SE1->E1_TIPO})
	SE1->( dbskip() )
End

SE1->( DbClearFilter() )
If !Empty(aListE1)
	DEFINE MSDIALOG oDlg2 FROM 40,168 TO 480,730 TITLE "Rede" Of oMainWnd PIXEL
	DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD

		@ 006, 010 SAY "Selecione o(s) título(s) a ser(em) vinculado(s)." of oDlg2 SIZE 150,9 PIXEL FONT oBold
		@ 013, 008 TO 15,330 Label '' Of oDlg2 PIXEL
		@ 020, 008 BITMAP oBitmap1 SIZE 205, 166 OF oDlg2 FILENAME "rede85x30.jpg" NOBORDER PIXEL

		oListBox2 := TWBrowse():New( 45,10,260,160,,{"","Número do Título","Valor","Parcela","Pessoa"},,oDlg2,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
		oListBox2:SetArray(aListE1)
		oListBox2:bLine := { || {IF(aListE1[oListBox2:nAt,1],oOk,oNo), aListE1[oListBox2:nAt,2], AllTrim(Transform(aListE1[oListBox2:nAt,5], "@E 99,999,999.99")), aListE1[oListBox2:nAt,3], aListE1[oListBox2:nAt,4]}}
		oListBox2:bLDblClick := { || VincTit(@aExAux, @aListE1[oListBox2:nAT])}

		@210,240 BUTTON "Ok" SIZE 35 ,10   FONT oDlg:oFont ACTION (oDlg2:End())  OF oDlg2 PIXEL

	ACTIVATE MSDIALOG oDlg2 CENTERED
Else
	SmHelp(2, "COMPROVANTE", "Não foram encontrados títulos que possam ser atrelados a esse comprovante", "Inclua um título referente a esse CV na rotina de Contas a Receber")
EndIf

aExtrato := aExAux

If !Empty(aExtrato[7])
	aExtrato[1] := .T.
Else
	aExtrato[1] := .F.
EndIf

RestArea(aAreaE1)
Restarea(aArea)

Return

/*/{Protheus.doc} VincTit
Função que irá demarcar os títulos como selecionados no arquivo temporário.
Os comprovantes serão vinculados ao título apenas após o usuário clicar no botão "Ok".

@param aExtrato, array, Array contendo dados do comprovante selecionado.
@param aListE1, array, Array contendo lista de títulos que podem ser vinculados ao comprovante selecionado.

@author Paulo Vinicius Santos Barbosa
@since 06/02/2015
@version 1.0
/*/
Static Function VincTit(aExtrato, aListE1)
Local nPos      := 0

If empty(aExtrato[7]) .Or. aListE1[1]
	If aListE1[1]
		aExtrato[7] := ""
		aListE1[1] := .F.
	Else
		aExtrato[7] := xFilial("SE1")+aListE1[2]+aListE1[3]+aListE1[7]+aListE1[4]+aListE1[6]
		aListE1[1] := .T.
	EndIf
Else
	MsgInfo("Selecione apenas um título para esse comprovante")
EndIf

Return

/*/{Protheus.doc} RedeVinc
Grava informações do comprovante no título, para marcá-lo como vinculado ao comprovante.

@param aExtrato, array, Array contendo dados do comprovante selecionado.

@author Paulo Vinicius Santos Barbosa
@since 06/02/2015
@version 1.0
/*/
Static Function RedeVinc(aExtrato)
Local aArea		:= GetArea()
Local aAreaSE1	:= SE1->(GetArea())
Local lRet      := .T.
Local nX        := 0
Local nY        := 0

DbSelectArea("SE1")

For nX := 1 to len(aExtrato)

	Begin Transaction
//incluir validacao de parcela e de selecionado
		DbSetOrder(17)
		While SE1->(dbSeek(xFilial("SE1")+DtoS(aExtrato[nX][5])+aExtrato[nX][4]+aExtrato[nX][6])) .And.;
			!aExtrato[nX][1].And. IIF(SZZ->ZZ_TIPO == "4", Val(SE1->E1_PARCELA)== Val(Substr(aExtrato[nX][3], 1, 2)), .T.)
				RecLock('SE1',.F.)
					SE1->E1_RDNUMCV := ""
					SE1->E1_RDDTCV  := StoD("")
					SE1->E1_RDNUMPV := ""
				MsUnlock()			
		EndDo
		If !empty(aExtrato[nX][7]) .And. aExtrato[nX][1] == .T.
			DbSetOrder(1)
			SE1->(dbSeek(aExtrato[nX][7]))
			RecLock('SE1',.F.)
				SE1->E1_RDNUMCV := aExtrato[nX][4]
				SE1->E1_RDDTCV  := aExtrato[oListBox:nAT][5]
				SE1->E1_RDNUMPV := aExtrato[nX][6]
				SE1->E1_BANCO   := SZZ->ZZ_BANCO
				SE1->E1_AGENCIA := SZZ->ZZ_AGENCIA
				SE1->E1_CONTA   := SZZ->ZZ_CONTA
			MsUnlock()
		EndIf
	End Transaction

Next nX
RestArea(aAreaSE1)
RestArea(aArea)
Return lRet

/*/{Protheus.doc} RedeBx
Efetua a baixa dos títulos que ja foram vinculados com o Resumo de Vendas selecionado.

@author Paulo Vinicius Santos Barbosa
@since 06/02/2015
@version 1.0
/*/
Function RedeBx()
Local aArea     := GetArea()
Local aAreaSZZ  := SZZ->(GetArea())
Local aAreaSZW  := SZW->(GetArea())
Local aAreaSE1  := SE1->(GetArea())
Local aAreaSE5  := SE5->(GetArea())
Local aAreaZ02  := Z02->(GetArea())
Local lRet      := .T.
Local nCount    := 0
Local lBaixado  := .F.
Local nDesp     := 0
Local nVal      := 0
Local nTotParc  := 0
Local aCodCat   := Split(AllTrim(GetMV("MV_REDECAT")), ",")
Local cCatDes   := aCodCat[2]

If SZZ->ZZ_TIPO != "4" //Comprovantes não parcelados
	DbSelectArea("Z02")
	DbSetOrder(1)
	ApplyFilter("Z02->Z02_FILIAL == SZZ->ZZ_FILIAL .And. Z02->Z02_DTCV == SZZ->ZZ_DTRV .And. Z02->Z02_NUMRV == SZZ->ZZ_NUMRV .And. Z02->Z02_BAIXA == '2'", "Z02", 1)

	DbSelectArea("SE1")
	DbSetOrder(17)

	Begin Transaction

		While Z02->( !EOF() )
			If SE1->(DbSeek(xFilial("SE1")+DtoS(Z02->Z02_DTCV)+Z02->Z02_NSU+Z02->Z02_NUMPV))
				RecLock("SE1",.F.)
					SE1->E1_SALDO   -= Z02->Z02_VALBRT
				MsUnlock()
	
				RecLock("SE5",.T.)
					SE5->E5_FILIAL	:= xFilial("SE5")
					SE5->E5_DATA		:= Z02->Z02_DTMOV
					SE5->E5_CODCAT	:= SE1->E1_CODCAT
					SE5->E5_BANCO		:= SZZ->ZZ_BANCO
					SE5->E5_AGENCIA 	:= SZZ->ZZ_AGENCIA
					SE5->E5_CONTA		:= SZZ->ZZ_CONTA
					SE5->E5_RECPAG	:= "R"
					SE5->E5_NUM		:= SE1->E1_NUM
					SE5->E5_PARCELA	:= SE1->E1_PARCELA
					SE5->E5_TIPO		:= SE1->E1_TIPO
					SE5->E5_PESSOA	:= SE1->E1_PESSOA
					SE5->E5_HISTORI	:= "Baixa por Extrato Eletronico - RV Nº: " + Z02->Z02_NUMRV
					SE5->E5_NUMCHEQ	:= ""
					SE5->E5_VALPAG	:= Z02->Z02_VALBRT
					SE5->E5_DTDIGIT	:= dDataBase()
					SE5->E5_SERIE		:= SE1->E1_SERIE
					SE5->E5_MOVBCO	:= "1"
					SE5->E5_FILORIG	:= SE1->E1_FILORIG
					SE5->E5_FLUXO		:= "1"
					SE5->E5_CTRCOM	:= SmGetSX8("SE5", "E5_CTRCOM", 12)
					SE5->E5_DTCRED	:= Z02->Z02_DTMOV
					SE5->(ConfirmSx8())
				MsUnlock()
//-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera registro na movimenta‡„o ³
				//³ bancaria.                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Reclock( "SE5" , .T. )
					SE5->E5_FILIAL := xFilial("SE5")
					SE5->E5_DATA   := Z02->Z02_DTMOV
					SE5->E5_VALPAG := Z02->Z02_VALDSC
					SE5->E5_CODCAT:= cCatDes
					SE5->E5_RECPAG := "P"
					SE5->E5_DTDIGIT:= dDataBase
					SE5->E5_BANCO  := SZZ->ZZ_BANCO
					SE5->E5_AGENCIA:= SZZ->ZZ_AGENCIA
					SE5->E5_CONTA  := SZZ->ZZ_CONTA
					SE5->E5_SERIE	 := SE1->E1_SERIE
					SE5->E5_NUM := SE1->E1_NUM
					SE5->E5_PARCELA:= SE1->E1_PARCELA
					SE5->E5_TIPO   := SE1->E1_TIPO
					SE5->E5_PESSOA := SE1->E1_PESSOA
					SE5->E5_HISTORI := "Tarifa do Recebimento, baixado por Extrato Eletronico, RV Nº: " + Z02->Z02_NUMRV + " CV Nº: " + Z02->Z02_NSU
					SE5->E5_MOVBCO	:= "1"
					SE5->E5_DTCRED	:= Z02->Z02_DTMOV				
				MsUnlock()				
				SmAtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DATA,SE5->E5_VALPAG,"-", SE5->E5_DTCRED)
				dbSelectArea("SE5")

//-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-
	
				RecLock("Z02",.F.)
					Z02->Z02_BAIXA		:= "3"
				MsUnlock()
				
				nCount++
				RecLock("SZZ",.F.)
					SZZ->ZZ_VALRES	-= Z02->Z02_VALOR
				MsUnlock()
			EndIf
			Z02->( DbSkip() )

		EndDo

		Z02->( DbClearFilter() )

	End Transaction
Else //Comprovantes parcelados
	DbSelectArea("SZW")
	SZW->(DbSetOrder(1))
	ApplyFilter("SZW->ZW_FILIAL == SZZ->ZZ_FILIAL .And. SZW->ZW_DTRV == SZZ->ZZ_DTRV .And. SZW->ZW_NUMRV == SZZ->ZZ_NUMRV .And. (SZW->ZW_TPREG=='014'.Or. SZW->ZW_TPREG=='018')", "SZW", 1)

	Begin Transaction

		While SZW->( !EOF() )

			DbSelectArea("Z02")
			Z02->(DbSetOrder(1))
			ApplyFilter("Z02->Z02_FILIAL == SZW->ZW_FILIAL .And. Z02->Z02_DTCV == SZW->ZW_DTRV .And. Z02->Z02_NUMRV == SZW->ZW_NUMRV", "Z02", 1)

			DbSelectArea("SE1")
			SE1->(DbSetOrder(17)) //'E1_FILIAL+DTOS(E1_RDDTCV)+E1_RDNUMCV+E1_RDNUMPV'

			While Z02->( !EOF() )
				If SZW->ZW_BAIXA == "2" .And. Alltrim(SZW->ZW_PARCELA) != "" 
					If SE1->(DbSeek(xFilial("SE1")+DtoS(Z02->Z02_DTCV)+Z02->Z02_NSU+Z02->Z02_NUMPV))
						
						nTotParc := VAL(Z02->Z02_NPARCE)
						
						
						While SE1->( !EOF() ) .And. Dtos(SE1->E1_RDDTCV)== DtoS(Z02->Z02_DTCV) .And. Z02->Z02_NSU == SE1->E1_RDNUMCV .And. Z02->Z02_NUMPV == SE1->E1_RDNUMPV
							If SE1->E1_PARCELA == Substr(SZW->ZW_PARCELA,1,2)
								RecLock("SE1",.F.)
									SE1->E1_SALDO -= IIF(SE1->E1_PARCELA =='01', Round(Z02->Z02_VALBRT/nTotParc, 2) + ABS(Z02->Z02_VALBRT - Round(Z02->Z02_VALBRT/nTotParc, 2)*nTotParc), NoRound(Z02->Z02_VALBRT/nTotParc, 2))
								MsUnlock()

//E1_RDPARCE
								RecLock("SE5",.T.)
									SE5->E5_FILIAL	:= xFilial("SE5")
									SE5->E5_DATA	:= Z02->Z02_DTMOV
									SE5->E5_CODCAT	:= SE1->E1_CODCAT
									SE5->E5_BANCO	:= SZZ->ZZ_BANCO
									SE5->E5_AGENCIA := SZZ->ZZ_AGENCIA
									SE5->E5_CONTA	:= SZZ->ZZ_CONTA
									SE5->E5_RECPAG	:= "R"
									SE5->E5_NUM		:= SE1->E1_NUM
									SE5->E5_PARCELA	:= SE1->E1_PARCELA
									SE5->E5_TIPO	:= SE1->E1_TIPO
									SE5->E5_PESSOA	:= SE1->E1_PESSOA
									SE5->E5_HISTORI	:= "Baixa por Extrato Eletronico - RV Nº: " + Z02->Z02_NUMRV
									SE5->E5_NUMCHEQ	:= ""
									SE5->E5_VALPAG	:= SE1->E1_VALOR
									SE5->E5_DTDIGIT	:= dDataBase()
									SE5->E5_SERIE	:= SE1->E1_SERIE
									SE5->E5_MOVBCO	:= "1"
									SE5->E5_FILORIG	:= SE1->E1_FILORIG
									SE5->E5_FLUXO	:= "1"
									SE5->E5_CTRCOM	:= SmGetSX8("SE5", "E5_CTRCOM", 12)
									SE5->E5_DTCRED	:= Z02->Z02_DTMOV
									SE5->(ConfirmSx8())
								MsUnlock()
								
								nVal := SE5->E5_VALPAG
	//-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-
		
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Gera registro na movimenta‡„o ³
								//³ bancaria.                     ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								Reclock( "SE5" , .T. )
									SE5->E5_FILIAL := xFilial("SE5")
									SE5->E5_DATA   := Z02->Z02_DTMOV
									SE5->E5_VALPAG := IIF(SE1->E1_PARCELA =='01', Round(Z02->Z02_VALDSC/nTotParc, 2) + ABS(Z02->Z02_VALDSC - Round(Z02->Z02_VALDSC/nTotParc, 2)*nTotParc), NoRound(Z02->Z02_VALDSC/nTotParc, 2))
									SE5->E5_CODCAT:= cCatDes
									SE5->E5_RECPAG := "P"
									SE5->E5_DTDIGIT:= dDataBase
									SE5->E5_BANCO  := SZZ->ZZ_BANCO
									SE5->E5_AGENCIA:= SZZ->ZZ_AGENCIA
									SE5->E5_CONTA  := SZZ->ZZ_CONTA
									SE5->E5_SERIE	 := SE1->E1_SERIE
									SE5->E5_NUM := SE1->E1_NUM
									SE5->E5_PARCELA:= SE1->E1_PARCELA
									SE5->E5_TIPO   := SE1->E1_TIPO
									SE5->E5_PESSOA := SE1->E1_PESSOA
									SE5->E5_HISTORI := "Tarifa do Recebimento, baixado por Extrato Eletronico, RV Nº: " + Z02->Z02_NUMRV + " CV Nº: " + Z02->Z02_NSU
									SE5->E5_MOVBCO	:= "1"
									SE5->E5_DTCRED	:= Z02->Z02_DTMOV				
								MsUnlock()				
								SmAtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DATA,SE5->E5_VALPAG,"-", SE5->E5_DTCRED)
								dbSelectArea("SE5")
		
								nDesp := SE5->E5_VALPAG
		
								lBaixado := .T.
	//-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-
								nCount++
								Exit
							EndIf
							SE1->( DbSkip() )
						EndDo

					EndIf
					If nVal > 0
						RecLock("SZZ",.F.)
							SZZ->ZZ_VALRES	-= nVal-nDesp
							nVal := 0
							nDesp := 0
						MsUnlock()
					EndIf
				EndIf
	
				Z02->( DbSkip() )
			EndDo
		If lBaixado
			RecLock("SZW",.F.)
				SZW->ZW_BAIXA := "3"
			MsUnlock()
			lBaixado := .F.
		EndIf	
		SZW->( DbSkip() )
	
		EndDo

	End Transaction
	
	Z02->( DbClearFilter() )
	SZW->( DbClearFilter() )
	
EndIf

If nCount > 0
	MsgInfo("Foram baixados " + AllTrim(Str(nCount)) + " Títulos")
Else
	MsgInfo("Nenhum dos comprovantes selecionados do Resumo de Vendas " + SZZ->ZZ_NUMRV + " pode ser baixado, ou nenhum comprovante foi selecionado")
EndIf

RestArea(aAreaSZZ)
RestArea(aAreaSZW)
RestArea(aAreaSE1)
RestArea(aAreaSE5)
RestArea(aAreaZ02)
RestArea(aArea)

Return lRet

/*/{Protheus.doc} BxPre

@author Eduardo Hubsch
@since 24/03/2015
@version P 11.8
@param cTipArq, dDtArq, cSeq, aReg
@return nil, return_description
@example
(examples)
@see (links_or_references)
/*/
Static Function BxPre(cTpArq, dDtArq, cSeq, aReg)
Local aArea     := GetArea()
Local aAreaSZW  := SZW->(GetArea())
Local aAreaZ01  := Z01->(GetArea())
Local aAreaZ02  := Z02->(GetArea())
Local aAreaSZZ  := SZZ->(GetArea())
Local lNovo     := .F.
Local cNumRV    := ""
Local dDtRV     := nil
Local lBxZ02	:= .T.
Local nVlrDesc	:= 0

cNumRV	:= aReg[LF_NUMRV]
dDtRV	:= aReg[LF_DTRV]

Begin Transaction
If cTpArq == "1"
	SZW->(DBSetorder(1)) //ZW_FILIAL+DTOS(ZW_DTRV)+ZW_NUMRV
	If SZW->(DBSeek(xFilial("SZW") + DtoS(aReg[LF_DTRV]) + cNumRV )) 
		While !EOF() .And. SZW->ZW_NUMRV ==aReg[LF_NUMRV]  .And. SZW->ZW_DTRV == aReg[LF_DTRV] 
			If SZW->ZW_PARCELA == aReg[LF_PARCELA] .Or. Alltrim(SZW->ZW_PARCELA) == "" 
				RecLock("SZW", .F.)
					SZW->ZW_VALLANC	+= aReg[LF_VALOR]
					SZW->ZW_BAIXA := "2"			
				SZW->( MsUnlock() )	
				nVlrDesc	:= SZW->ZW_VALDESC			
			Else
				If SZW->ZW_BAIXA == "1"
					lBxZ02 :=.F.
				EndIf
			EndIf
			SZW->(DBSkip())
		EndDo
		If lBxZ02
			Z02->(DBSetOrder(1))  //'Z02_FILIAL+DTOS(Z02_DTCV)+Z02_NUMRV+Z02_NSU'
			If Z02->(DBSeek(xFilial("Z02") + Dtos(aReg[LF_DTRV])+aReg[LF_NUMRV] ))
				While !EOF() .And. Z02->Z02_DTCV==aReg[LF_DTRV] .AND. Z02->Z02_NUMRV == aReg[LF_NUMRV]
					If Val(Z02->Z02_NPARCE) == Val(Substr(aReg[LF_PARCELA],1, 2)) 
						RecLock("Z02", .F.)
							Z02->Z02_BAIXA := "2"
						Z02->( MsUnlock() )
					EndIf
					Z02->(DBSkip())
				EndDo
			EndIf
		EndIf
		If SZZ->(DBSeek(xFilial("SZW") + DtoS(dDtRV) + cNumRV )) //ZZ_FILIAL+DTOS(ZZ_DTRV)+ZZ_NUMRV
			RecLock("SZZ", .F.)
				SZZ->ZZ_VALREC	+= aReg[LF_VALOR]
				SZZ->ZZ_VALRES	+= aReg[LF_VALOR]
			SZZ->( MsUnlock() )
		EndIf		
	EndIf	
ElseIf cTpArq == "3"
	Z02->(DBSetOrder(2))  //'Z02_FILIAL+DTOS(Z02_DTCV)+Z02_NSU+Z02_NUMPV'
	If Z02->(DBSeek(xFilial("Z02") + Dtos(aReg[6])+ aReg[5] + aReg[2]))
		RecLock("Z02", .F.)
			Z02->Z02_BAIXA := "2"
		Z02->( MsUnlock() )
		cNumRV	:= Z02->Z02_NUMRV			
		SZW->(DBSetorder(2)) //ZW_FILIAL+ZW_NUMRV+DTOS(ZW_DTLANC)
		If SZW->(DBSeek(xFilial("SZW") + cNumRV + DtoS(aReg[6]) ))
			RecLock("SZW", .F.)
				SZW->ZW_VALLANC	+= aReg[4]
				//SZW->			
			SZW->( MsUnlock() )
			dDtRV	:= SZW->ZW_DTRV			
			If SZZ->(DBSeek(xFilial("SZW") + DtoS(dDtRV) + cNumRV )) //ZZ_FILIAL+DTOS(ZZ_DTRV)+ZZ_NUMRV
				RecLock("SZZ", .F.)
					SZZ->ZZ_VALREC	+= aReg[9]
					SZZ->ZZ_VALRES	+= aReg[9]
				SZZ->( MsUnlock() )
			EndIf
		EndIf
	EndIf
EndIf
End Transaction 

RestArea(aAreaSZW)
RestArea(aAreaZ01)
RestArea(aAreaZ02)
RestArea(aAreaSZZ)
RestArea(aArea)
Return

/*/{Protheus.doc} SelFiles
Faz a validação dos arquivos elegiveis para serem importados
@author Eduardo Hubsch
@since 24/03/2015
@version P 11.8
@param aFiles, cDir
@return aRet, Array contendo os nomes dos arquivos a serem utilizados
@example
(examples)
@see (links_or_references)
/*/
Static function SelFiles(aFiles, cDir)
Local oReader	:= nil
Local aRet		:= {}
Local aErros	:= {{}}
Local aDet		:={}
Local nX		:= 0
Local nY		:= 0
Local nZ		:= 0
Local lContinua	:= .F.
Local cTpArq	:= ''
Local cDtArq	:= ''
Local cSeq		:= ""
Local cTpProc	:= ""
Local aReg		:= {}
Local lReproc	:= .F.

For nX := 1 to Len(aFiles)
	oReader := BufferedReader():New(cDir + aFiles[nX])
	If !oReader:EndOfStream()
		cHeader := oReader:ReadLine()
		If substr(cHeader, 0, 3) == "030" //EEFI
			cTpArq := "1"
			cDtArq    	:= DtoS(StrData(substr(cHeader, 4, 8))) //Num. - Data de emissão (DDMMAAAA)
			cSeq      	:= substr(cHeader, 76, 6) //Num. - Sequência do movimento
			cTpProc   	:= substr(cHeader, 91, 15) //Alfa - Tipo de processamento
		ElseIf substr(cHeader, 0, 3) == "002" //EEVC
			cTpArq := "2"
			cDtArq    	:= DtoS(StrData(substr(cHeader, 4, 8))) //Num. - Data de emissão (DDMMAAAA)
			cSeq      	:= substr(cHeader, 72, 6) //Num. - Sequência do movimento
			cTpProc   	:= substr(cHeader, 87, 15) //Alfa - Tipo de processamento
		ElseIf substr(cHeader, 0, 3) == "00," //EEVD
			cTpArq := "3"
			aReg := Split(cHeader, ",")
			cDtArq    := DtoS(StrData(aReg[3])) //Num. - Data de emissão (DDMMAAAA)
			cSeq      := aReg[8] //Num. - Sequência do movimento
			cTpProc   := aReg[9] //Alfa - Tipo de processamento
		EndIf
		If AllTrim(cTpProc)=="DIARIO"
			AADD(aDet, {aFiles[nX], cDtArq, cSeq, cTpArq})
		ElseIf AllTrim(cTpProc)=="REPROCESSAMENTO"
			lReproc	:= .T.
		EndIf
	EndIf
	oReader:Close()
Next nX

/*
If lReproc
	MsgAlert("Existem um ou mais arquivos de reprocessamento. Para este tipo de arquivo, utilize a inclusão manual")
EndIf
*/

ASort(aDet,,, {|x, y| x[2]+x[3] < y[2]+y[3]})

For nX:= 1 to Len(aDet)
	If nX == Len(aDet) .Or. (aDet[nX][1] + aDet[nX][2] + aDet[nX][3]) != (aDet[nX+1][1] + aDet[nX+1][2] + aDet[nX+1][3])
		aAdd(aRet, aDet[nX][1])
	EndIf
Next nX

Return aRet

/*/{Protheus.doc} SmExElAju
Função utilizada para criar movimentos bancários relacionados a ajustes de débito e crédito.
Necessário para registros onde o movimento não é vinculado a nenhum RV

@param cReg, character, contem o registro a ser tratado
@param cTpReg, character, contem o tipo do registro a ser tratado

@author Paulo Vinicius Santos Barbosa
@since 06/02/2015
@version 1.0
/*/
Function SmExElAju(cReg, cTpReg)
Local aArea		:= GetArea()
Local aAreaSE5	:= SE5->(GetArea())
Local aCat      := Split(alltrim(GetMV("MV_REDECAT")), ",")

If len(aCat) == 2
	If cTpReg == "038"
		cCat := aCat[1]
		Reclock( "SE5" , .T. )
			SE5->E5_FILIAL := xFilial("SE5")
			SE5->E5_DATA   := StrData(substr(cReg, 243, 8))
			SE5->E5_VALPAG := VAL(substr(cReg, 32, 15))/100
			SE5->E5_CODCAT := aCat[1]
			SE5->E5_RECPAG := "P"
			SE5->E5_DTDIGIT:= dDataBase
			SE5->E5_BANCO  := substr(cReg, 48, 3)
			SE5->E5_AGENCIA:= substr(cReg, 51, 6)
			SE5->E5_CONTA  := substr(cReg, 57, 11)
			SE5->E5_HISTORI:= "Ajuste a Débito - Extrato Eletrônico"
			SE5->E5_MOVBCO := "1"
			SE5->E5_DTCRED := StrData(substr(cReg, 243, 8))
		MsUnlock()				
	ElseIf cTpReg == "043"
		Reclock( "SE5" , .T. )
			SE5->E5_FILIAL := xFilial("SE5")
			SE5->E5_DATA   := StrData(substr(cReg, 41, 8))
			SE5->E5_VALPAG := VAL(substr(cReg, 49, 15))/100
			SE5->E5_CODCAT := aCat[2]
			SE5->E5_RECPAG := "R"
			SE5->E5_DTDIGIT:= dDataBase
			SE5->E5_BANCO  := substr(cReg, 65, 3)
			SE5->E5_AGENCIA:= substr(cReg, 68, 6)
			SE5->E5_CONTA  := substr(cReg, 74, 11)
			SE5->E5_HISTORI:= "Ajuste a Crédito - Extrato Eletrônico"
			SE5->E5_MOVBCO := "1"
			SE5->E5_DTCRED := StrData(substr(cReg, 41, 8))
		MsUnlock()
	EndIf
EndIf

RestArea(aAreaSE5)
RestArea(aArea)
Return

/*/{Protheus.doc} ExElVldCat
Função utilizada para criar movimentos bancários relacionados a ajustes de débito e crédito.
Necessário para registros onde o movimento não é vinculado a nenhum RV

@param aExtrato, array, Array contendo dados do comprovante selecionado.

@author Paulo Vinicius Santos Barbosa
@since 06/02/2015
@version 1.0
/*/
Function ExElVldCat(cCateg, cTipo)
Local aArea		:= GetArea()
Local aAreaSED := SED->( GetArea() )
Local lRet := .T.
Local cTpCat := ""

Do Case
	Case cTipo == "1"
		cTipo := "1/7"
		cTpCat := "receita"
	Case cTipo == "2"
		cTipo := "2/3/4/5/6/8/9/0"
		cTpCat := "despesa"
EndCase

SED->( DbSetOrder(1) )
If SED->( MsSeek(xFilial("SED")+cCateg) )
	If !SED->ED_TPCART $ cTipo
		lRet := .F.
	EndIf
Else
	lRet := .F.
EndIf

If lRet == .F.
	MsgInfo("Categoria de " + cTpCat + " inválida.")
EndIf

RestArea(aAreaSED)
RestArea(aArea)
Return lRet