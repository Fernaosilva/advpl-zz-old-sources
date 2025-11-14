#INCLUDE "MNTA232.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWADAPTEREAI.CH" // Integração via Mensagem Única

#DEFINE _nVERSAO 57 //Versao do fonte

//Variaveis estaticas com as posicoes da array aShape
Static __IDPNEU__     := 1
Static __CODPNEU__    := 2
Static __IMGX__       := 3
Static __IMGY__       := 4
Static __TYPE__       := 5
Static __ARRTXT__     := 6
Static __IDTXT__      := 1
Static __VIDA__       := 1
Static __ESTEPE__     := 2
Static __INVISIBLE__  := 3
Static __INFO__       := 7
Static __TOOLTIP__    := 8
Static __TXTVISIBLE__ := 9

//Variaveis estaticas com as posicoes das arrays aPNEUSINI aPNEUSFIM
Static __LOCALIZ__ := 1
Static __CODBEM__  := 2
Static __CODFAMI__ := 3
Static __EIXO__    := 4
Static __TIPEIXO__ := 5
Static __MEDIDA__  := 6
Static __SULCO__   := 7
Static __BANDA__   := 8
Static __DOT__     := 9
Static __STATUS__  := 10
Static __SEQREL__  := 11
Static __MOTIVO__  := 12
Static __CODESTO__ := 13
Static __LOCPAD__  := 14
Static __USUARIO__ := 15
Static __CCUSTO__  := 16
Static __CENTRAB__ := 17

//Usadas no MNTA231
Static __LIVRE__   := 18 // Opcao Livre
Static __LOCALAM__ := 19 // Almoxarifado
Static __NUMLOTE__ := 20 // Sub_lote
Static __LOTECTL__ := 21 // Lote
Static __NUMSERI__ := 22 // Numero da serie
Static __LOCALIF__ := 23 // Localizacao fisica
Static __DATAVAL__ := 24 // Data de validade
Static __CODEANT__ := 25 // Codigo do produto no estoque antigo

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³  MNTA232  ³Autor ³ Vitor Emanuel Batista ³ Data ³02/06/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Novo esquema de Rodados Grafico                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cOrdem - Ordem de Servico                                   ³±±
±±³          ³cPlano - Plano da O.S                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
//Main ;
Function MNTA232(cOrdem,cPlano)
	//Bloco de codigo para abrir a empresa 99
	Local lOpened := .T.
	Local lTudOk  := .F.
	Local xPrepar := If(Type("oMainWnd")!="O",MsgRun( STR0001 , STR0002 , {|| lOpened := !AbreEmpresa() }),Nil)	 //"Preparando Variaveis"###"Aguarde..."

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Guarda conteudo e declara variaveis padroes ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO,"MNTA232",{},.T.,.T.)

	//Objetos na tela
	Local oDlg, oPanel, oScrollBox, oMenu
	Local oPnlBtn, oBtnVisual, oBtnSair, oBtnEntrada, oBtnHist
	Local oTCabecalho, oPnlInferior
	Local oTRodape, oPnlRodape
	Local oTCentro, oScrllCentro

	//Variaveis de caminhos para as imagens
	Local cBARRAS     := If(isSRVunix(),"/","\")
	Local cRootPath   := Alltrim(GetSrvProfString("RootPath",cBARRAS))
	Local cStartPath  := AllTrim(GetSrvProfString("StartPath",cBARRAS))
	Local cDirExe     := cRootPath+Substr(cStartPath,2,Len(cStartPath))

	//Variaveis de Largura/Altura da Janela
	Local aSize   := If(lOpened,MsAdvSize(,.F.,430),{0,0,0,0,(GetScreenRes()[1]-7),(GetScreenRes()[2]-85)})
	Private nLargura  := aSize[5]
	Private nAltura   := aSize[6]+If(PtGetTheme() = "MDI",120,0)

	//Variavel padrao com o diretoria das imagens
	Private cDirImg   := GetTempPath()+"rodados"+cBARRAS

	// Variável que indica se o sistema está utilizando mais Vidas de Pneus
	Private lMaisVidas := MNTA221Vds()

	//Seta INCLUI := .T.
	SetInclui()

	//Valida abertura do programa
	If !VldOpenRod(lOpened,cOrdem,cPlano)
		Return .F.
	EndIf

	//Variaveis do Cabecalho
	Private oDtMov
	Private lPai      := .F.
	Private lContPai  := .F.
	Private cBemPai   := ST9->T9_CODBEM
	Private cPaiEst   := "" //Quando cBemPai for filho, cPaiEst sera pai para atualizacao de contador
	Private cDescBem  := Trim(ST9->T9_CODBEM) + " - " + Trim(ST9->T9_NOME)
	Private cDesTipMod:= Trim(ST9->T9_TIPMOD) + " - " + Trim(NGSEEK("TQR",ST9->T9_TIPMOD,1,"TQR->TQR_DESMOD"))
	Private cTipMod   := ST9->T9_TIPMOD
	Private cDesCodFam:= Trim(ST9->T9_CODFAMI) + " - " + Trim(NGSEEK("ST6",ST9->T9_CODFAMI,1,"ST6->T6_NOME"))
	Private cCodFami  := ST9->T9_CODFAMI
	Private cNomBem   := ST9->T9_NOME
	Private cPlaca    := Trim(ST9->T9_PLACA)
	Private cLocal    := Trim(ST9->T9_UFEMPLA) + " - " + Trim(Substr(ST9->T9_CIDEMPL,1,15))
	Private dDTDATEM  := CtoD("  /  /  ")
	Private cHORALE1  := "  :  "
	Private cHORALE2  := "  :  "
	Private nPOSCONT  := 0
	Private nPOSCON2  := 0
	Private lTEMCONT  := fVerTpCont()
	Private lTEMCON2  := NGIFDICIONA("TPE",xFilial("TPE")+cBemPai,1)
	Private lWHENCONT := lWHENCON2 := .T. //Utilizado por ponto de entrada

	//Variaveis de controle dos shapes
	Private nId       := 0
	Private aShape    := {}
	Private aAllShape := {}
	Private aRodizio  := {}

	//Localiza codigo da imagem na estrutura
	Private cCodImg     := Trim(NGSEEK("TQ0",cCodFami+cTipMod,1,"TQ0->TQ0_CODEST"))
	Private aEstruturas :=	NGRETESTRU(cCodImg)
	Private nPosEstru   := 1

	//Variaveis do caminho das imagens
	Private cImgPlaca   := cDirImg+"NG_RODADOS_PLACA.PNG"
	Private cImgEstru   := cDirImg+"NG_ESTRUTURA_"+cCodImg+".PNG"
	Private cImgEstoque := cDirImg+"NG_RODADOS_ESTOQUE.PNG"
	Private cImgRecape  := cDirImg+"NG_RODADOS_RECAPE.PNG"
	Private cImgSucata  := cDirImg+"NG_RODADOS_SUCATA.PNG"
	Private cImgAnalise := cDirImg+"NG_RODADOS_ANALISE.PNG"

	//Variavel de Shape em Foco
	Private nFocus  := Nil
	Private oTFocus := Nil

	//Variaveis dos Status - Rodape
	Private nIdEstoque, nIdRecape, nIdSucata, nIdAnalise

	//Parametros utlizados
	Private cNGRODIZ  := AllTrim(GetMv("MV_NGRODIZ")) //Servico de Rodizio
	Private cNGSERPN  := AllTrim(GetMv("MV_NGSERPN")) //Servico de Movimentacao
	Private cNGSERCA  := AllTrim(GetMv("MV_NGSERCA")) //Servico de Canibalismo
	Private cUsaIntEs := AllTrim(GetMV("MV_NGMNTES")) //Integracao com estoque
	Private cMotivPad := AllTrim(GetMv("MV_NGMOROD")) //Motivo para Rodizio
	Private cNGSTEP   := AllTrim(GetMv("MV_NGSTEP" ))  //Identifica se podera ser movimentado o Stepe
	Private cNGGERPR  := AllTrim(GETMv("MV_NGGERPR")) //Gera O.S preventivas automaticamente
	Private nNGDIFSU  := GetMv("MV_NGDIFSU") //Identifica a diferenca de sulco entre eixos
	Private cNGSTATR  := AllTrim(GetMv("MV_NGSTATR")) //Status de Em transito
	Private cNGBEMTR  := AllTrim(GetMv("MV_NGBEMTR")) //Status de Bem Transferido
	Private cNGSTAPL  := AllTrim(GetMv("MV_NGSTAPL")) //Status de pneu Aplicado
	Private cNGSTACA  := AllTrim(GetMv("MV_NGSTACA")) //Status de Canibalismo
	Private cNGSTAAT  := AllTrim(GetMv("MV_NGSTAAT")) //Status de Analise Tecnica
	Private cNGSTARS  := AllTrim(GetMv("MV_NGSTARS")) //Status de Sulcata
	Private cNGSTAGR  := AllTrim(GetMv("MV_NGSTAGR")) //Status de Recape
	Private cNGSTAEU  := AllTrim(GetMv("MV_NGSTAEU")) //Status de Estoque Usado
	Private cNGSTAER  := AllTrim(GetMv("MV_NGSTAER")) //Status de Estoque Reformado
	Private cNGSTAEN  := AllTrim(GetMv("MV_NGSTAEN")) //Status de Estoque Novo
	Private cNGSTEST  := AllTrim(GetMv("MV_NGSTEST")) //Status de Estoque na Filial
	Private cNGSTAGC  := AllTrim(GetMv("MV_NGSTAGC")) //Status de Conserto


	//Variaveis do programa
	Private aPNEUSINI := {}
	Private aPNEUSFIM := {}
	Private aBEMLOC   := {}
	Private lRodizio  := AllTrim(STJ->TJ_SERVICO) == cNGRODIZ .And. AllTrim(STJ->TJ_SERVICO) != cNGSERPN
	Private lDisponi  := AllTrim(STJ->TJ_SERVICO) == cNGSERPN
	Private lCanibal  := AllTrim(STJ->TJ_SERVICO) == cNGSERCA
	Private lTZUser   := NGCADICBASE("TZ_USUARIO","D","STZ",.F.) //Campo que grava usuario da movimentacao
	Private lCATBEM   := NGCADICBASE('T9_CATBEM','A','ST9',.F.)
	Private lContEs   := NGCADICBASE('TQZ_ALMOX','A','TQZ',.F.) //Campos de histórico do status que controlam estoque
	Private cTZUser   := cUserName
	Private dDataOS   := STJ->TJ_DTMPINI, cHoraOS := If(AllTrim(STJ->TJ_HORACO1)==":",STJ->TJ_HOMPINI,STJ->TJ_HORACO1)
	Private dDataOR   := STJ->TJ_DTORIGI
	Private cHRTIME   := SubStr(Time(),1,5) //Hora do Sistema
	Private cHRTIME1M := MTOH(HTOM(cHRTIME)+1) //Hora do Sistema + 1 minuto para a troca de localizacao na estrutura
	Private cSemMov   := Alltrim(SubStr(Str(Year(dDTDATEM),4),3,2)+StrZero(NGSEMANANO(dDTDATEM),2)) //Validacao do DOT
	Private cNumOS    := STJ->TJ_ORDEM, cNumPL := STJ->TJ_PLANO
	Private cBem      := cBemPai
	Private cCALENB   := ST9->T9_CALENDA
	Private lFinalizaOs := .F.

	// NAO RETIRAR USADA NA CONSULTA NG1
	Private M->TP9_CCUSTO := Space(Len(ST9->T9_CCUSTO))

	//Variavel utilizada por pontos de entradas
	//sendo possivel aumentar a array para adicionar campos de usuario
	Private nTamTRB := 0

	//Variaveis de validacao do preenchimento do cabecalho
	Private lVldCabec   := .F.
	Private bVldCabec	:= {|| If(!lVldCabec,ValidCabec(oTCabecalho),.T.) }

	//Programa nao preparado para Multiempresa
	Private lTempMult := If(Type("lMultEmp") == "L",lMultEmp,.F.)
	Private lMultEmp  := .F.

	//Titulo do oDlg
	Private cCadastro := STR0003 + STJ->TJ_ORDEM + " - " + Trim(NGSEEK('ST4',STJ->TJ_SERVICO ,1,'ST4->T4_NOME')) //"Esquema de Rodados:.. O.S. "

	//CRIA TABELAS TEMPORARIAS
	Private cARQZ231, cIdz1231, cIdz2231
	Private cARQY231, cIdy1231,cIdy2231
	MNTA231TRB()

	DEFINE MSDIALOG oDlg TITLE cCadastro FROM 120,0 TO nAltura,nLargura Of oMainWnd COLOR CLR_BLACK,CLR_BLACK Pixel
		oDlg:lEscClose := .F.

		//Variaveis de Altura e Largura
		nAltCabec  := 110
		nAltRodape := If(lRodizio,If(PtGetTheme() = "MDI",92,72),105)
		nLargScrll := nLargura*(1-(250*1)/nLargura) + If(PtGetTheme()= "MDI",5,0)//Calcula tamanho para o Centro
		nAltCentro := nAltura/2 - nAltRodape - nAltCabec  //(Total - Rodape - Cabecalho)

		oTCabecalho  := TPaintPanel():new(0,0,nLargura/2,nAltCabec/2,oDlg,.F.)
		oTCabecalho:Align := CONTROL_ALIGN_TOP

		nImgWidth  := Val(aEstruturas[nPosEstru][2])
		nImgHeight := Val(aEstruturas[nPosEstru][3])

		//Medidas da Estrutura
		nLargEstru := nImgWidth //Largura da Estrutura (Verificar Tamanho da imagem)
		nAltEstru  := nImgHeight //Altura da Estrutura (Verificar Tamanho da imagem)

		//Barra Lateral Esquerda - Botoes
		oPnlBtn := TPanel():New(0,0,,oDlg,,,,,RGB(67,70,87),13,0,.T.,.T.)
			oPnlBtn:Align := CONTROL_ALIGN_LEFT

			oBtnVisual  := TBtnBmp():NewBar("ng_ico_visualizar","ng_ico_visualizar",,,,{|| NGCADBEM()},,oPnlBtn)
				oBtnVisual:cToolTip :=STR0004 //"Visualizar Bem"
				oBtnVisual:Align    := CONTROL_ALIGN_TOP

			oBtnHist  := TBtnBmp():NewBar("ng_ico_historico","ng_ico_historico",,,,{|| MNTA080HCO(If(nFocus==Nil,cBemPai,aShape[nFocus][__CODPNEU__]))},,oPnlBtn)
				oBtnHist:cToolTip := STR0005 //"Histórico do Contador"
				oBtnHist:Align    := CONTROL_ALIGN_TOP

			oBtnImp  := TBtnBmp():NewBar("ng_ico_imp","ng_ico_imp",,,,{|| MNTA231IMT(cBemPai,Nil,Nil,cTipMod)},,oPnlBtn)
				oBtnImp:cToolTip := STR0006 //"Imprimir Estrutura Inicial"
				oBtnImp:Align    := CONTROL_ALIGN_TOP

			oBtnFim  := TBtnBmp():NewBar("ng_os_marcada","ng_os_marcada",,,,{|| FinalizaOS(oDlg) },,oPnlBtn)
				oBtnFim:cToolTip := STR0007 //"Finalizar O.S"
				oBtnFim:Align    := CONTROL_ALIGN_TOP

			oBtnSair  := TBtnBmp():NewBar("ng_ico_final","ng_ico_final",,,,{|| If(MsgYesNo(STR0008,STR0009),oDlg:End(),.F.)},,oPnlBtn) //"Deseja realmente sair?"###"Atenção"
				oBtnSair:cToolTip := STR0010 //"Sair"
				oBtnSair:Align    := CONTROL_ALIGN_TOP

		/*IMPLEMENTACAO FUTURA
			oBtnFer  := TBtnBmp():NewBar("ng_ico_ferram","ng_ico_ferram",,,,{||},,oPnlBtn,,{||.T.},,,,,,)
				oBtnFer:cToolTip := "Ferramentas"
				oBtnFer:Align    := CONTROL_ALIGN_TOP
	      */

		//Panel da Estrutura e do Rodape
		oPnlInferior  := TPanel():New(0,0,,oDlg,,,,CLR_WHITE,,nLargScrll/2,nAltCentro,.F.,.F.)
			oPnlInferior:Align := CONTROL_ALIGN_LEFT

			oScrllCentro  := TScrollBox():New(oPnlInferior,72,12,nAltCentro,nLargScrll/2,.T.,.T.,.F.)
				oScrllCentro:Align := CONTROL_ALIGN_TOP
				oTCentro           := TPaintPanel():new(0,0,If(nLargScrll/2 > nLargEstru/2, nLargScrll/2,nLargEstru/2),;
																			If(nAltCentro > nAltEstru/2,nAltCentro,nAltEstru/2) ,oScrllCentro,.F.)
				//Se o tamanho da estrutura for menor que o centro(ScrollBox)
				If nLargEstru/2 < nLargScrll/2 .And. nAltEstru/2 < nAltCentro
					oTCentro:Align     := CONTROL_ALIGN_ALLCLIENT
				Else
					//oTCentro:Align     := CONTROL_ALIGN_TOP
				EndIf

			//Rodape
			oPnlRodape  := TPanel():New(0,0,,oPnlInferior,,,,CLR_WHITE,,nLargScrll/2,nAltRodape,.F.,.F.)
				oPnlRodape:Align := CONTROL_ALIGN_TOP
				oTRodape         := TPaintPanel():new(0,0,nLargScrll/2,100,oPnlRodape,.F.)
				oTRodape:Align   := CONTROL_ALIGN_ALLCLIENT

		//Barra Lateral Direita
		oPnlRodizio := TPanel():New(70,500,,oDlg,,,,,CLR_WHITE,(nLargura - nLargScrll)/2,nAltCentro+nAltRodape,.F.,.F.)
			oPnlRodizio:Align  := CONTROL_ALIGN_ALLCLIENT
			oTRodizio          := TPaintPanel():new(0,0,10,10,oPnlRodizio,.T.)
			oTRodizio:Align    := CONTROL_ALIGN_ALLCLIENT

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Cria Rodape   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CriaCabecalho(@oTCabecalho,nAltCabec,nLargura+ If(PtGetTheme()= "MDI",5,0))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Cria Centro   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CriaCentro(@oTCentro,nAltCentro,nLargScrll)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Cria Rodizio  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CriaRodizio(@oTRodizio,nLargura - nLargScrll - oTRodizio:nWidth)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Cria Rodape   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CriaRodape(@oTRodape,nLargScrll,nAltRodape*2)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Monta os Eventos do Click no shape³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RodPopUp(@oMenu)

		//Eventos do TPaintPanel Central (Estrutura/Pneus)
		oTCentro:blClicked   := {|x,y| DblClick(x,y,@oTCentro)}
		oTCentro:bRClicked   := {|x,y| RClick(x,y,oMenu,@oTCentro) }  //Botao direito
		oTCentro:bLDblClick  := {|x,y| DblClick(x,y,@oTCentro)}    //Duplo clique

		//Eventos do TPaintPanel Lateral (Rodizio/Pneus)
		oTRodizio:blClicked  := {|x,y|  DblClick(x,y,@oTRodizio,.T.,.T.)}
		oTRodizio:bLDblClick := {|x,y| DblClick(x,y,@oTRodizio,.T.,.T.)}
		oTRodizio:bRClicked  := {|x,y| RClick(x,y,oMenu,@oTRodizio) }

		//Eventos do TPaintPanel Inferior (Rodape)
		oTRodape:blClicked   := {|x,y| ClickRodape(x,y,@oTRodape)}
		oTRodape:blClicked   := {|x,y| ClickRodape(x,y,@oTRodape)}
		oTRodape:bLDblClick  := {|x,y| ClickRodape(x,y,@oTRodape)}

		//Seta no campo de Data Movimentacao
		oDtMov:SetFocus()
    ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(@oDlg,{|| lTudOk :=.T.,If(MNT232FIT(),oDlg:End(),lTudOk := .F.)},{||nopcmo:=1,oDlg:End()})

	If lTudOk
		MsgRun( STR0011 , STR0002 , { || MNTA232RET() })		 //"Aguarde"##"Processando informações..."
        NGDETRAVAROT("MNTA232FIM")
        NGDETRAVAROT("MNTA232RET")
	EndIf

	dbSelectArea("TRBY")
	USE
	FErase(cARQY231 + GetDbExtension())
	FErase(cIdy1231 + OrdBagExt())
	FErase(cIdy2231 + OrdBagExt())
	dbSelectArea("TRBZ")
	USE
	FErase(cARQZ231 + GetDbExtension())
	FErase(cIdz1231 + OrdBagExt())
	FErase(cIdz2231 + OrdBagExt())

	//RELEASE OBJECTS oTFocus

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retorna conteudo de variaveis padroes       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lMultEmp := lTempMult
	NGRETURNPRM(aNGBEGINPRM)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT232FIT ³ Autor ³ In cio Luiz Kolling   ³ Data ³10/10/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Travamento de acesso e validacao final                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA232                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT232FIT()
Local lRtetT,lTravF,lTravR
Store .F. To lRtetT,lTravF,lTravR
If NGTRAVAROT("MNTA232FIM")
   lTravF := .T.
   If NGTRAVAROT("MNTA232RET")
      lTravR := .T.
      lRetT := MNTA232FIM()
   EndIf
EndIf
If !lRetT .And. (lTravF .Or. lTravR)
   If lTravF
      NGDETRAVAROT("MNTA232FIM")
   EndIf
   If lTravR
      NGDETRAVAROT("MNTA232RET")
   EndIf
EndIf

Return lRetT

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NGCADBEM  ³Autor ³ Vitor Emanuel Batista ³ Data ³09/06/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Abre cadastro de Bens para visualizacao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA232                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function NGCADBEM()

	If nFocus == Nil
		cBem := cBemPai
	Else
		cBem := aShape[nFocus][__CODPNEU__]
	EndIf

	dbSelectArea("ST9")
	dbSetOrder(1)
	If dbSeek(xFilial("ST9")+cBem)
		MNTA080(cBem,.F.,Recno(),2)
	Else
		Help(" ",1,"REGNOIS")
		Return .F.
	EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ValidCabec ³Autor ³ Vitor Emanuel Batista ³ Data ³17/08/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valid campos do cabecalho                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³oPanel - Objeto que contem os Gets do cabecalho             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA232                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidCabec(oPanel)
	Local nX
	Local lRet  := .T.
	Local aArea := GetArea()

	For nX := 1 to Len(oPanel:oParent:aControls)
		If GetClassName(oPanel:oParent:aControls[nX]) == "TGET" .And. !Empty(oPanel:oParent:aControls[nX]:bValid)
			lRet := Eval(oPanel:oParent:aControls[nX]:bValid)
			If ValType(lRet) != "L"
				lRet := .T.
			EndIf
			If !lRet
				Exit
			EndIf
		EndIf
	Next nX

	RestArea(aArea)
Return lVldCabec := lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ DblClick  ³Autor ³ Vitor Emanuel Batista ³ Data ³09/06/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao chamada ao dar um duplo clique na Estrutura          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³x     - Posicao X do clique                                 ³±±
±±³          ³y     - Posicao Y do clique                                 ³±±
±±³          ³oPanel- Objeto TPaintPanel                                  ³±±
±±³          ³lTrocaPneu - Se outro pneu estiver em Foco sera trocado     ³±±
±±³          ³lAreaTrans - Se o duplo clique foi chamado na Area de Transf³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA232                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function DblClick(x,y,oPanel,lTrocaPneu,lAreaTrans)
	Local nShape     := 0
	Local nInvisible := 0
	Local nTempPos   := 0
	Local aTempPneu  := {}

	Default lTrocaPneu := .T.
	Default lAreaTrans := .F.

   //Valida campos do cabecalho
	If !Eval(bVldCabec)
		Return .F.
	EndIf

	//Clicou na Imagem Pneu
	nShape := aSCAN(aShape,{|x| (x[__IDPNEU__] == oPanel:ShapeAtu) .And. !aTail(X)[__INVISIBLE__]})
	If nShape == 0
		//Clicou no Texto do codigo so pneu
		nShape := aSCAN(aShape,{|x| (x[__ARRTXT__][__IDTXT__] == oPanel:ShapeAtu) .And. !aTail(X)[__INVISIBLE__]})

		//Verifica se shape eh o invisivel
		If nShape == 0
			//Clicou na Imagem Pneu
			nInvisible := aSCAN(aShape,{|x| (x[__IDPNEU__] == oPanel:ShapeAtu) })
			If nInvisible == 0
				//Clicou no Texto do codigo so pneu
				nInvisible := aSCAN(aShape,{|x| (x[__ARRTXT__][__IDTXT__] == oPanel:ShapeAtu)})
			EndIf
		EndIf
	EndIf

	//Se encontrou o shape
	If nShape > 0

		//Se nao existe outro pneu focado
		If nFocus == Nil
			NGClickPneu(@oPanel,nShape,.T.)
			nFocus  := Len(aShape)
			oTFocus := @oPanel
		Else
			//Se o pneu clicado for o mesmo que o setado, somente sera desabilitado o focus
			If nShape == nFocus
				NGClickPneu(@oPanel,nFocus,.F.)
				nFocus  := Nil
				oTFocus := Nil
			Else
				//Se for Stepe e estiver em Rodizio, nao sera permitida a movimentacao
				If lTrocaPneu
					If cNGSTEP == "N" .And. lRodizio .And. (aTail(aShape[nShape])[__ESTEPE__] .Or. If(nFocus == Nil, .F.,aTail(aShape[nFocus])[__ESTEPE__]))
						MsgStop(STR0012,STR0009) //"Segundo configurações, não será permitido movimentar Stepes quando o serviço for de Rodízio."##"Atenção"
						Return .F.
					EndIf
				EndIf

			 //Senao ira desabilitar o setado e habilitar o clicado
				If !lTrocaPneu
					NGClickPneu(@oTFocus,nFocus,.F.)
					NGClickPneu(@oPanel,nShape,.T.)
					nFocus  := Len(aShape)
					oTFocus := @oPanel
				Else
					If DLGPNEU(0,nFocus,nShape) .And. TrocaPneu(nFocus,oTFocus,nShape,oPanel)
						nFocus  := Nil
						oTFocus := Nil
					EndIf
				EndIf
			EndIf
		EndIf
	Else
		//Se nao encontrou mas ja ha um pneu focado para desabilita-lo
		If nFocus != Nil

			//Se for Stepe e estiver em Rodizio, nao sera permitida a movimentacao
			If lTrocaPneu
				If cNGSTEP == "N" .And. lRodizio .And. aTail(aShape[nFocus])[__ESTEPE__]
					MsgStop(STR0012,STR0009) //"Segundo configurações, não será permitido movimentar Stepes quando o serviço for de Rodízio."#"Atenção"
					Return .F.
				EndIf
			EndIf

			//Se nao foi clicado no Panel do Rodizio
			If !lAreaTrans
				If nInvisible == 0
					NGClickPneu(@oTFocus,nFocus,.F.)
					nFocus  := Nil
					oTFocus := Nil
				Else
					/*If (nTempPos := aSCAN(aRodizio,{|aArray| aArray[1] == aShape[nFocus][__CODPNEU__] }) > 0
						aTempPneu := aClone(aPNEUSFIM[])
					EndIf*/

					If DLGPNEU(0,nFocus,nInvisible) .And. TrocaPneu(nFocus,oTFocus,nInvisible,oPanel)
						nFocus  := Nil
						oTFocus := Nil
					EndIf
				EndIf
			Else
				//Se o Pneu focado ja nao esta em Rodizio
				If aSCAN(aRodizio,{|aArray| aArray[1] == aShape[nFocus][__CODPNEU__] }) == 0
					If DLGPNEU(0,nFocus,,.T.)
						nTempPos  := aSCAN(aPNEUSFIM,{|aArray| aArray[__CODBEM__] == aShape[nFocus][__CODPNEU__]})

						//Localiza a primeira posicao vazia no aRodizio
						nRodPos := aSCAN(aRodizio,{|aArray| Empty(aArray[1]) })
						SetPosition(oTFocus,nFocus,oPanel,aRodizio[nRodPos][2],aRodizio[nRodPos][3])
						aRodizio[nRodPos][1] := aTail(aShape)[__CODPNEU__]
						aRodizio[nRodPos][4] := aClone(aPNEUSFIM[nTempPos])
						aRodizio[nRodPos][4][__LOCALIZ__] := aTail(aShape)[7][2]
						aRodizio[nRodPos][4][__LOCALIZ__] := STR0013 //"Área de Transferência"
						aPNEUSFIM[nTempPos][__CODBEM__] := Space(Len(aPNEUSFIM[nTempPos][__CODBEM__]))
						aPNEUSFIM[nTempPos][__MOTIVO__] := Space(Len(aPNEUSFIM[nTempPos][__MOTIVO__]))
						aPNEUSFIM[nTempPos][__SULCO__]  := 0
						aTail(aShape)[7][2] := STR0013//"Área de Transferência"
						nFocus  := Nil
						oTFocus := Nil
					EndIf
				Else
					NGClickPneu(@oTFocus,nFocus,.F.)
					nFocus  := Nil
					oTFocus := Nil
				EndIf
			EndIf
		Else
			//Abre consulta F3 para adicionar pneu
			If nInvisible > 0
				EntraPneu(oPanel,nInvisible)
			EndIf
		EndIf
	EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SetPosition³Autor ³ Vitor Emanuel Batista ³ Data ³06/08/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Troca a posicao do shape no mesmo TPaintPanel ou em outro   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nPnlOrig - Objeto TPaintPanel do pneu de origem             ³±±
±±³          ³nShape   - Posicao na array aShape do pneu                  ³±±
±±³          ³oPnlDest - Objeto TPaintPanel do pneu de destino            ³±±
±±³          ³nPosX    - Posicao X que pneu ficara no novo TPaintPanel    ³±±
±±³          ³nPosY    - Posicao Y que pneu ficara no novo TPaintPanel    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³RODADOS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SetPosition(oPnlOrig,nShape,oPnlDest,nPosX,nPosY)

	Local cCodPneu   := aShape[nShape][__CODPNEU__]
	Local aInfo      := aClone(aShape[nShape][__INFO__])
	Local cToolTip   := aShape[nShape][__TOOLTIP__]
	//Local cType      := aShape[nShape][__TYPE__]
	Local nVida      := aTail(aShape[nShape])[__VIDA__]
	Local lStepe     := .F.
	Local lClick     := .F.
	Local lInvisible := .F.

	NGClickPneu(@oPnlOrig,nShape,lClick,!lInvisible)
	NGCriaPneu(@oPnlDest,nPosX,nPosY,"1",cCodPneu,nVida,lStepe,lClick,lInvisible,aInfo,cToolTip)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TrocaPneu  ³Autor ³ Vitor Emanuel Batista ³ Data ³26/06/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Faz a troca entre dois pneus na estrutura                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nOrigem - Posicao na array aShape do pneu de Origem         ³±±
±±³          ³nPnlOrig - Objeto TPaintPanel do pneu de origem             ³±±
±±³          ³nDestino - Posicao na array aShape do pneu de Destino       ³±±
±±³          ³oPnlDest - Objeto TPaintPanel do pneu de destino            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³RODADOS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TrocaPneu(nOrigem,oPnlOrig,nDestino,oPnlDest)
	Local nRodPos1, nRodPos2
	Local nIdPneuOri := aShape[nOrigem][__IDPNEU__]
	Local nIdPneuDes := aShape[nDestino][__IDPNEU__]

	//Array contendo informacoes adicionario sobre o penu
	Local aInfoOri   := aClone(aShape[nOrigem][__INFO__])
	Local aInfoDes   := aClone(aShape[nDestino][__INFO__])

	//Codigo do Pneu
	Local cCodPneuOri := aShape[nOrigem][__CODPNEU__]
	Local cCodPneuDes := aShape[nDestino][__CODPNEU__]

	//Posicao X e Y do pneu de origem
	Local nImgXOri := aShape[nOrigem][__IMGX__]
	Local nImgYOri := aShape[nOrigem][__IMGY__]

	//Posicao X e Y do pneu de destino
	Local nImgXDes := aShape[nDestino][__IMGX__]
	Local nImgYDes := aShape[nDestino][__IMGY__]

	//Id do shape do Txt dos Pneus
	Local nIdTxtOri := aShape[nOrigem][__ARRTXT__][__IDTXT__]
	Local nIdTxtDes := aShape[nDestino][__ARRTXT__][__IDTXT__]

	//Vida dos Pneus
	Local nVidaOri := aTail(aShape[nOrigem])[__VIDA__]
	Local nVidaDes := aTail(aShape[nDestino])[__VIDA__]

	//Se os pneus sao Estepe ou nao
	Local lEstepeOri := aTail(aShape[nOrigem])[__ESTEPE__]
	Local lEstepeDes := aTail(aShape[nDestino])[__ESTEPE__]

	//Se o pneu de destino esta invisivel
	Local lInvisible := aTail(aShape[nDestino])[__INVISIBLE__]

	Local cToolTipOri   := aShape[nOrigem][__TOOLTIP__]
	Local cToolTipDes   := aShape[nDestino][__TOOLTIP__]

	//Codigo do tipo do pneu
	Local cTypeOri      := aShape[nOrigem][__TYPE__]
	Local cTypeDes      := aShape[nDestino][__TYPE__]

	//Faz a troca dos pneus se eles estiverem em Rodizio
	nRodPos1 := aSCAN(aRodizio,{|aArray| aArray[1] == cCodPneuOri })
	nRodPos2 := aSCAN(aRodizio,{|aArray| aArray[1] == cCodPneuDes })
	If nRodPos1 > 0
		aRodizio[nRodPos1][1] := cCodPneuDes
	EndIf
	If nRodPos2 > 0
		aRodizio[nRodPos2][1] := cCodPneuOri
	EndIf

	//Se o pneu de destino estiver invisivel, Pneu Origem fica invisivel e Pneu Destino fica ativo
	If lInvisible
		NGClickPneu(@oPnlOrig,nOrigem,.F.,.T.)
		NGCriaPneu(@oPnlDest,nImgXDes,nImgYDes,cTypeDes,cCodPneuOri,nVidaOri,lEstepeDes,.F.,.F.,aInfoDes,cToolTipOri)

		aDel( aShape, nDestino )
		aSize( aShape, Len( aShape ) - 1 )

		oPnlDest:DeleteItem(nIdPneuDes)
		oPnlDest:DeleteItem(nIdTxtDes)
	Else
		aDel( aShape, nDestino )
		aDel( aShape, nOrigem )
		aSize( aShape, Len( aShape ) - 2 )

		oPnlDest:DeleteItem(nIdPneuDes)
		oPnlDest:DeleteItem(nIdTxtDes)

		oPnlOrig:DeleteItem(nIdPneuOri)
		oPnlOrig:DeleteItem(nIdTxtOri)

		NGCriaPneu(@oPnlOrig,nImgXOri,nImgYOri,cTypeOri,cCodPneuDes,nVidaDes,lEstepeOri,.F.,.F.,aInfoDes,cToolTipDes)
		NGCriaPneu(@oPnlDest,nImgXDes,nImgYDes,cTypeDes,cCodPneuOri,nVidaOri,lEstepeDes,.F.,.F.,aInfoOri,cToolTipOri)
	EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGClickPneu³Autor ³ Vitor Emanuel Batista ³ Data ³02/06/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao chamada ao dar um duplo clique sobre um pneu         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³oPanel   - Objeto TPaintPanel                               ³±±
±±³          ³nDestino - Posicao na array aShape do pneu                  ³±±
±±³          ³lMarca   - Indica se pneu estara marcado (mais claro)       ³±±
±±³          ³lInvisible - Indica se pneu devera ficar invisivel          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³RODADOS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGClickPneu(oPanel,nShape,lMarca,lInvisible)
	Local nIdPneu  := aShape[nShape][__IDPNEU__]
	Local cCodPneu := aShape[nShape][__CODPNEU__]
	Local nImgX    := aShape[nShape][__IMGX__]
	Local nImgY    := aShape[nShape][__IMGY__]
	Local nIdTxt   := aShape[nShape][__ARRTXT__][__IDTXT__]
	Local nVida    := aTail(aShape[nShape])[__VIDA__]
	Local lEstepe  := aTail(aShape[nShape])[__ESTEPE__]
	Local aInfo    := aClone(aShape[nShape][__INFO__])
	Local cToolTip := aShape[nShape][__TOOLTIP__]
	Local cType    := aShape[nShape][__TYPE__]
	Local lVisibleText := aShape[nShape][__TXTVISIBLE__]
	Local nPosRod

	Default lMarca := .T.
	Default lInvisible := .F.

	cToolTip := If(!lInvisible,cToolTip,"")
	aDel( aShape, nShape )
	aSize( aShape, Len( aShape ) - 1 )

	oPanel:DeleteItem(nIdPneu)
	oPanel:DeleteItem(nIdTxt)

	NGCriaPneu(@oPanel,nImgX,nImgY,cType,cCodPneu,nVida,lEstepe,lMarca,lInvisible,aInfo,cToolTip,lVisibleText)

	If lInvisible .And. Type("aRodizio") == "A"
		nPosRod := aSCAN(aRodizio,{|aArray| aArray[1] == cCodPneu })
		If nPosRod > 0
			aRodizio[nPosRod][1] := ""
		EndIf
	EndIf

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³  RClick   ³Autor ³ Vitor Emanuel Batista ³ Data ³02/06/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao chamada ao dar um clique da direita sobre pneu       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³x     - Posicao X do clique                                 ³±±
±±³          ³y     - Posicao Y do clique                                 ³±±
±±³          ³oMenu - Objeto TMenu                                        ³±±
±±³          ³oPanel- Objeto TPaintPanel                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³RODADOS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RClick(x,y,oMenu,oPanel)
	Local nShape
	Local lTrocaPneu := .F.

   //Valida campos do cabecalho
	If !Eval(bVldCabec)
		Return .F.
	EndIf

	//Clicou no Pneu
	nShape := aSCAN(aShape,{|x| (x[__IDPNEU__] == oPanel:ShapeAtu) .And. !aTail(X)[__INVISIBLE__] })
	If nShape == 0
		//Clicou no Texto
		nShape := aSCAN(aShape,{|x| (x[__ARRTXT__][__IDTXT__] == oPanel:ShapeAtu) .And. !aTail(X)[__INVISIBLE__] })
	EndIf

	If nShape > 0
		If nFocus == Nil .Or. nFocus != nShape
			DblClick(x,y,@oPanel,lTrocaPneu)
		EndIf
		oMenu:Activate(x,y,@oPanel)
	EndIf

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CriaCabecalho³Autor ³Vitor Emanuel Batista ³Data ³02/06/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria todos os objetos do cabecalho do programa              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³oPanel   - Objeto TPaintPanel                               ³±±
±±³          ³nAltura  - Altura para o cabecalho                          ³±±
±±³          ³nLargura - Largura para o cabecalho                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³RODADOS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CriaCabecalho(oPanel,nAltura,nLargura)

	Local nCabecX  := 20
	Local nCabecY  := 13

	Local nPlacaX := nCabecX+730
	Local nPlacaY := nCabecY-11

	Local cIdShapBem := ""
	Local cIdShapCT1 := ""

	oPanel:addShape(	"id="+RetId()+";type=1;left=0;top=0;width="+Str(nLargura)+";height=600;"+;
							"gradient=1,0,0,0,0,0.0,#eeeeee;pen-width=0;"+;
							"pen-color=#ffffff;is-container=1;")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Bem           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cIdShapBem := RetId()
	oPanel:addShape("id="+cIdShapBem+";type=7;left="+Str(nCabecX)+";top="+Str(nCabecY)+";width=200;height=30;"+;
						 "text="+STR0014+";font=Verdana,08,0,0,1;pen-color=#000000;pen-width=1;is-container=0") //"Bem:"
	@ nCabecY-009,nCabecX+025 MsGet cDescBem Of oPanel Picture '@!' When .F. Size 150,08 Pixel

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Dt Mov.       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPanel:addShape("id="+RetId()+";type=7;left="+Str(nCabecX+380)+";top="+Str(nCabecY)+";width=200;height=30;"+;
						 "text="+STR0015+";font=Verdana,08,0,0,1;pen-color=#0000FF;pen-width=1;is-container=0")						  //"Data Mov.:"
	@ nCabecY-009,nCabecX+220 MsGet oDtMov Var dDTDATEM Of oPanel Valid MNTA231DL() .And. If(NGFUNCRPO("U_MNTA2316",.F.),NGPONTOENTR("MNTA2316",.T.,{dDTDATEM,cHORALE1,0}),.T.) .And. fVerBemPai(oPanel,nCabecX,nCabecY,cIdShapBem,cIdShapCT1) Picture '99/99/9999' Size 45,08 HASBUTTON Pixel

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Esquema       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPanel:addShape(	"id="+RetId()+";type=7;left="+Str(nCabecX)+";top="+Str(nCabecY+27)+;
							";width=200;height=30;text="+STR0016+";font=Verdana,08,0,0,1;pen-color=#000000;pen-width=1;is-container=0") //"Esquema:"
	@ nCabecY+006,nCabecX+025 MsGet cDesCodFam Of oPanel Picture '@!' When .F. Size 150,08 Pixel

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Hr. Leitura   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPanel:addShape(	"id="+RetId()+";type=7;left="+Str(nCabecX+380)+";top="+Str(nCabecY+27)+;
							";width=200;height=30;text="+STR0017+";font=Verdana,08,0,0,1;pen-color=#0000FF;pen-width=1;is-container=0") //"Hora Leitura:"
	@ nCabecY+006,nCabecX+220 MsGet cHORALE1 Of oPanel Picture '99:99' Valid fValHrL1(cHORALE1) .And. NGVALHORA(cHORALE1,.T.) .And. MNTA231HL(cHORALE1,1,dDTDATEM) .And. If(NGFUNCRPO("U_MNTA2316",.F.),NGPONTOENTR("MNTA2316",.T.,{dDTDATEM,cHORALE1,1}),.T.) .And. fVerBemPai(oPanel,nCabecX,nCabecY,cIdShapBem,cIdShapCT1) Size 20,08 Pixel

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Contador 1    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cIdShapCT1 := RetId()
	oPanel:addShape(	"id="+cIdShapCT1+";type=7;left="+Str(nCabecX+525)+";top="+Str(nCabecY+27)+;
							";width=200;height=30;text="+STR0018+";font=Verdana,08,0,0,1;pen-color=#"+If(lTEMCONT,"0000FF","000000")+";pen-width=1;is-container=0") //"Contador 1:"
	@ nCabecY+006,nCabecX+290 MsGet nPOSCONT Of oPanel Picture '@E 999,999,999' Valid Positivo(nPOSCONT) Size 60,08 HASBUTTON When lTEMCONT .And. lWHENCONT Pixel

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Modelo        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPanel:addShape(	"id="+RetId()+";type=7;left="+Str(nCabecX)+";top="+Str(nCabecY+57)+;
							";width=200;height=30;text="+STR0019+";font=Verdana,08,0,0,1;pen-color=#000000;pen-width=1;is-container=0") //"Modelo:"
	@ nCabecY+021,nCabecX+025 MsGet cDesTipMod Of oPanel Picture '@!' When .F. Size 150,08 Pixel

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Hr. Leitura   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPanel:addShape(	"id="+RetId()+";type=7;left="+Str(nCabecX+380)+";top="+Str(nCabecY+57)+;
							";width=200;height=30;text="+STR0017+";font=Verdana,08,0,0,1;pen-color=#"+If(lTEMCON2,"0000FF","000000")+";pen-width=1;is-container=0") //"Hora Leitura:"
	@ nCabecY+021,nCabecX+220 MsGet cHORALE2 Of oPanel Picture '99:99' Valid If(lTEMCON2,NGVALHORA(cHORALE2,.T.) .And. MNTA231HL(cHORALE2,2,dDTDATEM) .And. NGPONTOENTR("MNTA2316",.T.,{dDTDATEM,cHORALE2,2}),.T.) Size 20,08 When lTEMCON2 Pixel

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Contador 2    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	oPanel:addShape(	"id="+RetId()+";type=7;left="+Str(nCabecX+525)+";top="+Str(nCabecY+57)+;
							";width=200;height=30;text="+STR0020+";font=Verdana,08,0,0,1;pen-color=#"+If(lTEMCON2,"0000FF","000000")+";pen-width=1;is-container=0") //"Contador 2:"
	@ nCabecY+021,nCabecX+290 MsGet nPOSCON2 Of oPanel Picture '@E 999,999,999' Valid Positivo(nPOSCON2) Size 60,08 HASBUTTON When lTEMCON2 .And. lWHENCON2 Pixel

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria Placa    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(cPlaca)
		oPanel:addShape(	"id="+RetId()+";type=8;left="+Str(nPlacaX)+";top="+Str(nPlacaY)+";width=85;height=38;image-file="+;
								lower(cImgPlaca)+";can-move=0;can-deform=0;can-mark=0;is-container=1")
		oPanel:addShape(	"id="+RetId()+";type=7;left="+Str(nPlacaX+38)+";top="+Str(nPlacaY+17)+";width=175;height=60;text="+;
								cLocal+";font=Verdana,10,1,0,3;pen-color=#000000;pen-width=1;is-container=0")
		oPanel:addShape(	"id="+RetId()+";type=7;left="+Str(nPlacaX+10)+";top="+Str(nPlacaY+34)+";width=230;height=50;text="+;
								cPlaca+";font=Verdana,30,1,0,3;pen-color=#000000;pen-width=1;is-container=0")
	EndIf

	//Container com Gradient
	oPanel:addShape(	"id="+RetId()+";type=1;left=0;top="+Str(nAltura-10)+";width="+Str(nLargura)+";height=5;"+;
							"gradient=1,0,0,0,180,1.0,#849CB6,0.1,#849CB6,0.1,#849CB6;pen-width=0;"+;
							"pen-color=#849CB6;can-move=0;can-mark=0;is-container=1;")

	oPanel:addShape(	"id="+RetId()+";type=1;left=0;top="+Str(nAltura-5)+";width="+Str(nLargura)+";height=5;"+;
							"gradient=1,0,0,0,180,1.0,#849CB6,0.1,#EAEAEA,0.0,#849CB6;pen-width=0;"+;
							"pen-color=#FFFFFF;can-move=0;can-mark=0;is-container=1;")
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³  RetId    ³Autor ³ Vitor Emanuel Batista ³ Data ³02/06/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Incrementa Id do Shape                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³RODADOS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RetId()
	//Se estiver no MNTA221 porem utilizando funcao do MNTA232
	If cPrograma == "MNTA221"
		Return StaticCall(MNTA221,RetId)
	EndIf
Return AllTrim(Str(++nId))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CriaCentro ³Autor ³ Vitor Emanuel Batista ³ Data ³02/06/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria todos os objetos do centro do programa                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³oPanel   - Objeto TPaintPanel                               ³±±
±±³          ³nAltura  - Altura para o centro                             ³±±
±±³          ³nLargura - Largura para o centro                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³RODADOS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CriaCentro(oPanel,nAltura,nLargura)
	Local nY, nX
	Local nWidth  := Val(aEstruturas[nPosEstru][2])
	Local nHeight := Val(aEstruturas[nPosEstru][3])
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posicao X e Y de toda a estrutura e Pneus³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Local nTop  := (nAltura - nHeight/2)
	Local nLeft := (nLargura - nWidth)/2

	//Se der valores negativos, zera
	nTop  := If(nTop < 0,0,nTop)
	nLeft := If(nLeft < 0,0,nLeft)

	aBEMLOC   := {}
	aPNEUSINI := {}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria Container³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPanel:addShape(	"id="+RetId()+";type=1;left=0;top=0;width="+Str(If(nLargura > nWidth,nLargura,nWidth)+10)+";height="+Str(If(nAltura*2 > nHeight,nAltura*2,nHeight))+";"+;
							"gradient=1,0,0,0,0,0.0,#FFFFFF;pen-width=0;"+;
							"pen-color=#FFFFFF;can-move=0;can-mark=0;is-container=1;")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria Estrutura³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPanel:addShape(	"id=12;type=8;left="+Str(nLeft)+";top="+Str(nTop)+";width="+Str(nWidth)+";height="+Str(nHeight)+;
							";image-file="+lower(cImgEstru)+";can-move=0;can-deform=0;can-mark=0;is-container=1")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria Pneus    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	dbSelectArea("STC")
	dbSetOrder(1)
	If dbSeek(xFilial("STC")+cBemPai)
		While !Eof() .And. xFilial("STC") == STC->TC_FILIAL .And. STC->TC_CODBEM == cBemPai
			If STC->TC_TIPOEST = "B" .And. ST9->(dbSeek(xFilial("ST9")+STC->TC_COMPONE))
				aAdd(aBEMLOC,{STC->TC_LOCALIZ,STC->TC_COMPONE,Space(Len(STZ->TZ_CAUSA)),ST9->T9_CODFAMI,STC->TC_CODBEM})
			EndIf
			dbSkip()
		EndDo
	EndIf

	dbSelectArea("TQ0")
	dbSetOrder(1)
	dbSeek(xFilial("TQ0")+cCodFami+cTipMod)

	//Adiciona Stepes na Estrutura
	For nY := 1 To Len(aEstruturas[nPosEstru][5])

		lReserva := .F.
		dbSelectArea("TQ1")
		dbSetOrder(1)
		dbSeek(xFilial("TQ1")+cCodFami+cTipMod)
		While !Eof() .And. xFilial("TQ1") == TQ1->TQ1_FILIAL .And. TQ1->TQ1_DESENH == cCodFami ;
							.And. TQ1->TQ1_TIPMOD == cTipMod
			If TQ1->TQ1_EIXO = STR0021 //"RESERVA"
				lReserva := .T.
				Exit
			EndIf
			dbSkip()
		EndDo

		If lReserva
			CriaEixo(oPanel,.T.,nY,nTop,nLeft)
		EndIf

	Next nY

	//Adiciona Pneus na Estrutura
	For nX := 1 to Len(aEstruturas[nPosEstru][4])

		cEixo   := cValToChar(nX)

		dbSelectArea("TQ1")
		dbSetOrder(1)
		dbSeek(xFilial("TQ1")+TQ0->TQ0_DESENH+TQ0->TQ0_TIPMOD+Str(nX,3))

   	CriaEixo(oPanel,.F.,nX,nTop,nLeft)
	Next nX

	//Faz copia do aPNEUSINI para o aPNEUSFIM
	aPNEUSFIM := aCLONE(aPNEUSINI)
	nTamTRB   := Len(aPNEUSINI[1]) //Nao retirar, utilizado por pontos de entrada
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CriaEixo  ³Autor ³ Vitor Emanuel Batista ³ Data ³06/08/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria eixo com todos os pneus                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³oTPanel  - Objeto TPaintPanel                               ³±±
±±³          ³lStepe   - Indica que eixo sera de Stepes                   ³±±
±±³          ³nAtu     - Numero do eixo atual a ser criado                ³±±
±±³          ³nTop     - Posicao Y inicial que pneu sera criado           ³±±
±±³          ³nLeft    - Posicao X inicial que pneu sera criado           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³RODADOS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CriaEixo(oTPanel,lStepe,nAtu,nTop,nLeft)

	Local nY, nPos
	Local nEstru := If(lStepe,5,4) //Posicao
	Local nVida := 1
	Local cCodPneu := ""
	Local cLocaliz, cPneuFam
	Local cPneuX, cPneuY
	Local lInvisible := .F.
	//Feito a verificacao da variavel, pois havia erro log na rotina MNTC125, que seguia a pilha de chamada:
	//IMPRODADOS(MNTC125.PRW) -> MNTA232IMP(MNTA232.PRW) -> CRIACENTRO(MNTA232.PRW)
	If Type("lContEs") == "U"
		lContEs := NGCADICBASE('TQZ_ALMOX','A','TQZ',.F.) //Campos de histórico do status que controlam estoque
	EndIf

	For nY := 1 To Len(aEstruturas[nPosEstru][nEstru][nAtu])
		cCodType := aEstruturas[nPosEstru][nEstru][nAtu][nY][1]
		nPneuX := nLeft+Val(aEstruturas[nPosEstru][nEstru][nAtu][nY][2])
		nPneuY := nTop+Val(aEstruturas[nPosEstru][nEstru][nAtu][nY][3])
		cPneuX := cValToChar(nPneuX)
		cPneuY := cValToChar(nPneuY)
		cCodPneu := ""

		//Adiciona na ultima posicao o numero do Eixo
		If lStepe
			aAdd(aEstruturas[nPosEstru][nEstru][nAtu][nY],0)
		EndIf

		cLocaliz := &("TQ1->TQ1_LOCPN"+cValToChar(nY))
		cPneuFam := &("TQ1->TQ1_FAMIL"+cValToChar(nY))
		nPos     := aSCAN(aBEMLOC,{|aArray| aArray[1]+aArray[4] == cLocaliz+cPneuFam })

		If !lStepe .Or. (lStepe .And. TQ0->TQ0_STEPES != "N" .And. Val(TQ0->TQ0_STEPES) >= nY)
			cCodPneu := If(nPos>0,aBEMLOC[nPos][2],Space(TAMSX3("T9_CODBEM")[1]))
			dbSelectArea("ST9")
			dbSetOrder(1)
			dbSeek(xFilial("ST9")+cCodPneu)
			dbSelectArea("TQS")
			dbSetOrder(1)
			dbSeek(xFilial("TQS")+cCodPneu)

			lInvisible := Empty(cCodPneu)
			cToolTip   := If(!lInvisible, Trim(cCodPneu) + " - " + Trim(NGSEEK("ST9",cCodPneu,1,"ST9->T9_NOME")),"")
			//cToolTip += "|"+Trim(cLocaliz) + " - " + Trim(NGSEEK("TPS",cLocaliz,1,"TPS->TPS_NOME"))

			NGCriaPneu( oTPanel,;
							nPneuX,; //Posicao X
							nPneuY,; //Posicao Y
							cCodType,;
							cCodPneu,; //Codigo que sera impresso no pneu
							Val(TQS->TQS_BANDAA),; //Vida do pneu
							lStepe,; //Estepe
							.F.,; //Clicado
							lInvisible,; //Invisivel
							{ cPneuFam, cLocaliz },;//aEstruturas[nPosEstru][nEstru][nAtu][nY],;
							cToolTip) //Tipo Bem

			aAdd(aPNEUSINI,Array(25))
			aTail(aPNEUSINI)[__LOCALIZ__] := cLocaliz			//[01] LOCALIZACAO
			aTail(aPNEUSINI)[__CODBEM__]  := cCodPneu			//[02] CODBEM - PNEU
			aTail(aPNEUSINI)[__CODFAMI__] := cPneuFam			//[03] CODIGO FAMILIA
			aTail(aPNEUSINI)[__EIXO__]    :=  Val(TQ1->TQ1_SEQREL)	//[04] EIXO
			aTail(aPNEUSINI)[__TIPEIXO__] := TQ1->TQ1_TIPEIX	//[05] TIPO DE EIXO
			aTail(aPNEUSINI)[__MEDIDA__]  := TQS->TQS_MEDIDA	//[06] MEDIDA
			aTail(aPNEUSINI)[__SULCO__]   := TQS->TQS_SULCAT	//[07] SULCO
			aTail(aPNEUSINI)[__BANDA__]   := TQS->TQS_BANDAA	//[08] BANDA
			aTail(aPNEUSINI)[__DOT__]     := TQS->TQS_DOT		//[09] DOT
			aTail(aPNEUSINI)[__STATUS__]  := ST9->T9_STATUS	//[10] STATUS
			aTail(aPNEUSINI)[__SEQREL__]  := TQ1->TQ1_SEQREL	//[11] SEQ REL
			aTail(aPNEUSINI)[__MOTIVO__]  := Space(6)			//[12] MOTIVO
			aTail(aPNEUSINI)[__CODESTO__] := ST9->T9_CODESTO	//[13]  T9_CODESTO
			aTail(aPNEUSINI)[__LOCPAD__]  := IIF(lContEs,NGSEEK("TQZ",ST9->T9_CODBEM+DTOS(TQS->TQS_DTMEAT)+TQS->TQS_HRMEAT,1,"TQZ->TQZ_ALMOX"),' ')//[14] B1_LOCPAD
			aTail(aPNEUSINI)[__USUARIO__] := ''					//[15] USUARIO TZ_USUARIO
			aTail(aPNEUSINI)[__CCUSTO__]  := ST9->T9_CCUSTO	//[16] CENTRO DE CUSTO
			aTail(aPNEUSINI)[__CENTRAB__] := ST9->T9_CENTRAB   //[17] CENTRO DE TRABALHO
			aTail(aPNEUSINI)[__LIVRE__]   := ""
			aTail(aPNEUSINI)[__LOCALAM__] := Space(Len(STL->TL_LOCAL))   //[19] Almoxarifado
			aTail(aPNEUSINI)[__NUMLOTE__] := Space(Len(STL->TL_NUMLOTE)) //[20] Sub_lote
			aTail(aPNEUSINI)[__LOTECTL__] := Space(Len(STL->TL_LOTECTL)) //[21] Lote
			aTail(aPNEUSINI)[__NUMSERI__] := Space(Len(STL->TL_NUMSERI)) //[22] Numero da serie
			aTail(aPNEUSINI)[__LOCALIF__] := Space(Len(STL->TL_LOCALIZ)) //[23] Localizacao fisica
			aTail(aPNEUSINI)[__DATAVAL__] := Ctod("  /  /  ")            //[24] Data validade
			aTail(aPNEUSINI)[__CODEANT__] := ST9->T9_CODESTO             //[25] Codigo do produto no estoque antigo
		EndIf

	Next nY
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CriaRodape ³Autor ³ Vitor Emanuel Batista ³ Data ³02/06/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria todos os objetos do rodape do programa                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³oPanel   - Objeto TPaintPanel                               ³±±
±±³          ³nAltRod  - Altura para o rodape                             ³±±
±±³          ³nLargura - Largura para o rodape                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³RODADOS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CriaRodape(oPanel,nLargura,nAltRod)

	Local oScroll, oBmpPE
	Local nAltVidas := 20, nAltScroll := (nAltVidas/2)

	Local nLinBmp, nColBmp, nLinSay, nColSay, nBmpPorLin, nBmpPorAtu
	Local nX

	Local nImgX := (nLargura-537-129)/2 //Total - Distancia X da ultima imagem + Tamanho da imagem
	Local nImgY := 25 + nAltVidas
	Local nLegCorY := If(!lRodizio,0,(nAltRod/4)+If(PtGetTheme() = "MDI",18,8))
	nImgX := If(nImgX<0,0,nImgX)

	//Container com Gradient
	oPanel:addShape(	"id="+RetId()+";type=1;left=0;top=0;width="+Str(nLargura)+";height="+Str(nAltRod)+";"+;
							"gradient=1,0,0,0,180,0.0,#FFFFFF,0.1,#FDFBFD,1.0,#CDD1D4;pen-width=0;pen-color=#FFFFFF;can-move=0;can-mark=0;is-container=1;")

	//Linha acima do Gradient
	oPanel:addShape(	"id="+RetId()+";type=1;left=0;top="+Str(nLegCorY*2)+";width="+AllTrim(Str(nLargura))+";height="+cValToChar(nAltVidas)+";"+;
							"gradient=1,10,0,229,0,0.0,#F2F3F6;pen-width=0;pen-color=#F2F3F6;can-move=0;can-mark=0;is-container=0;")

	nLinBmp := nLegCorY + 1.5
	nColBmp := nImgX/2 + 30
	nLinSay := nLegCorY + 1.5
	nColSay := nImgX/2 + 45
	@ nLinBmp,nColBmp BITMAP oBmp0 RESNAME "BR_PRETO" SIZE 16,16 NOBORDER OF oPanel PIXEL
	@ nLinSay,nColSay Say STR0022 OF oPanel Pixel //"Novo"

	nColBmp += 060
	nColSay += 060
	@ nLinBmp,nColBmp BITMAP oBmp1 RESNAME "BR_VERDE" SIZE 16,16 NOBORDER OF oPanel PIXEL
	@ nLinSay,nColSay Say STR0023 OF oPanel Pixel //"1 Vida"

	nColBmp += 060
	nColSay += 060
	@ nLinBmp,nColBmp BITMAP oBmp2 RESNAME "BR_AZUL" SIZE 16,16 NOBORDER OF oPanel PIXEL
	@ nLinSay,nColSay Say STR0024 OF oPanel Pixel //"2 Vidas"

	nColBmp += 060
	nColSay += 060
	@ nLinBmp,nColBmp BITMAP oBmp3 RESNAME "BR_LARANJA" SIZE 16,16 NOBORDER OF oPanel PIXEL
	@ nLinSay,nColSay Say STR0025 OF oPanel Pixel //"3 Vidas"

	nColBmp += 060
	nColSay += 060
	@ nLinBmp,nColBmp BITMAP oBmp3 RESNAME "BR_VERMELHO" SIZE 16,16 NOBORDER OF oPanel PIXEL
	@ nLinSay,nColSay Say STR0085+If(lMaisVidas," +","") OF oPanel Pixel //"4 Vidas"
	If ExistBlock("MNTA2321") // Verifica se existe o ponto de entrada
		ExecBlock("MNTA2321",.F.,.F.,{oPanel}) // Passa objeto visual
	EndIf
	// Quando não for Rodízio
	If !lRodizio
		//Linha acima do Gradient
		oPanel:addShape(	"id="+RetId()+";type=1;left=0;top="+cValToChar(nAltVidas)+";width="+AllTrim(Str(nLargura))+";height=5;"+;
								"gradient=1,10,0,229,0,0.0,#CDD1D4;pen-width=0;pen-color=#CDD1D4;can-move=0;can-mark=0;is-container=0;")

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imagens - Status ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//Estoque
		nIdEstoque := Val(RetId())
		oPanel:addShape(	"id="+Str(nIdEstoque)+";type=8;left="+Str(nImgX)+";top="+Str(nImgY)+;
								";width=151;height=133;image-file="+lower(cImgEstoque)+";tooltip=Conserto/Recape;can-mark=1;is-container=0")
		oPanel:addShape(	"id="+Str(nIdEstoque)+";type=7;left="+Str(nImgX-20)+";top="+Str(nImgY+110)+;
								";width=175;height=60;text="+STR0026+";font=Verdana,12,1,1,3;"+; //"Estoque"
								"pen-color=#000000;pen-width=1;tooltip="+STR0026+";can-mark=1;is-container=0") //"Estoque"

		//Recape
		nIdRecape := Val(RetId())
		oPanel:addShape(	"id="+Str(nIdRecape)+";type=8;left="+Str(nImgX+192)+";top="+Str(nImgY)+;
								";width=129;height=129;image-file="+lower(cImgRecape)+";tooltip=Recape;can-mark=1;is-container=0")
		oPanel:addShape(	"id="+Str(nIdRecape)+";type=7;left="+Str(nImgX+172)+";top="+Str(nImgY+110)+;
								";width=175;height=60;text="+STR0027+";font=Verdana,12,1,1,3;"+; //"Conserto/Recape"
								"pen-color=#000000;pen-width=1;tooltip="+STR0027+";can-mark=1;is-container=0") //"Conserto/Recape"

		//Sucata
		nIdSucata := Val(RetId())
		oPanel:addShape(	"id="+Str(nIdSucata)+";type=8;left="+Str(nImgX+387)+";top="+Str(nImgY-15)+;
								";width=102;height=154;image-file="+lower(cImgSucata)+";tooltip=Sucata;can-mark=1;is-container=0")
		oPanel:addShape(	"id="+Str(nIdSucata)+";type=7;left="+Str(nImgX+347)+";top="+Str(nImgY+110)+;
								";width=175;height=60;text="+STR0028+";font=Verdana,12,1,1,3;"+; //"Sucata"
								"pen-color=#000000;pen-width=1;tooltip="+STR0028+";can-mark=1;is-container=0") //"Sucata"

		//Analise Tecnica
		nIdAnalise := Val(RetId())
		oPanel:addShape(	"id="+Str(nIdAnalise)+";type=8;left="+Str(nImgX+537)+";top="+Str(nImgY)+;
								";width=129;height=129;image-file="+lower(cImgAnalise)+";tooltip=Análise;can-mark=1;is-container=0")
		oPanel:addShape(	"id="+Str(nIdAnalise)+";type=7;left="+Str(nImgX+517)+";top="+Str(nImgY+110)+;
								";width=175;height=60;text="+STR0029+";font=Verdana,12,1,1,3;"+; //"Análise"
								"pen-color=#000000;pen-width=1;tooltip="+STR0029+";can-mark=1;is-container=0") //"Análise"
	EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CriaRodizio³Autor ³ Vitor Emanuel Batista ³ Data ³02/06/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria todos os objetos do Rodizio do programa                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³oPanel   - Objeto TPaintPanel                               ³±±
±±³          ³nLargura - Largura para o rodizio                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³RODADOS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CriaRodizio(oPanel,nLargura)
	Local nX
	Local nPosX1 := 25
	Local nPosX2 := 120
	Local nPosY  := 40
	Local cCodPneu := ""

	//Container com Gradient
	oPanel:addShape(	"id="+RetId()+";type=1;left=5;top=0;width="+AllTrim(Str(nLargura))+";height="+Str(nAltura)+";"+;
							"gradient=1,10,0,229,0,0.0,#C6C6C6,0.1,#EAEAEA,1.0,#EAEAEA;pen-width=0;"+;
							"pen-color=#FFFFFF;can-move=0;can-mark=1;is-container=1;")

	//Divisao entre o TPaintPanel do centro e do rodape com o do rodizio
	oPanel:addShape(	"id="+RetId()+";type=1;left=0;top=0;width=5;height="+Str(nAltura)+";gradient=1,10,0,229,0,0.0,#8D949E;pen-width=0;"+;
							"pen-color=#8D949E;can-move=0;can-mark=0;is-container=0;")

	oPanel:addShape(	"id="+RetId()+";type=7;left=10;top=10;width=210;height=60;text="+STR0013+";font=Verdana,11,1,0,3;"+; //"Área de Transferência"
							"pen-color=#000000;pen-width=1;can-mark=1;is-container=0")

	//Cria array contendo localizacoes possiveis para pneus em rodizio
	For nX := 1 to 30
		aAdd(aRodizio,{cCodPneu,nPosX1,nPosY,{}})
		aAdd(aRodizio,{cCodPneu,nPosX2,nPosY,{}})
		nPosY += 30
	Next nX

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ClickRodape³Autor ³ Vitor Emanuel Batista ³ Data ³02/06/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao chamada ao dar um clique da direita sobre o Rodape   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³x     - Posicao X do clique                                 ³±±
±±³          ³y     - Posicao Y do clique                                 ³±±
±±³          ³oPanel- Objeto TPaintPanel                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA232                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ClickRodape(x,y,oPanel)
	Local nShapeAtu := oPanel:ShapeAtu
	Local lOk   	 := .F.

	//Se nao houver pneu setado
	If nFocus == Nil .Or. oTFocus == Nil
		Return .F.
	ElseIf aTail(aShape[nFocus])[__INVISIBLE__] //Indica pneu invisivel
		Return .F.
	ElseIf lRodizio
		//MsgStop("Será possível retirar o pneu da estrutura somente para Serviço de Movimentação de Pneus ("+cNGSERPN+")","Atenção")
		Return .F.
	EndIf

	If DLGPNEU(nShapeAtu,nFocus)
		lOk := .T.
		NGCriaPneu(oTFocus,;
					aShape[nFocus][__IMGX__],;
					aShape[nFocus][__IMGY__],;
					aShape[nFocus][__TYPE__],;
					"",;
					0,;
					aTail(aShape[nFocus])[__ESTEPE__],;
					.F.,;
					.T.,;
					aClone(aShape[nFocus][__INFO__]),;
					"")//Tooltip

		oTFocus:DeleteItem(aShape[nFocus][__IDPNEU__])
		oTFocus:DeleteItem(aShape[nFocus][__ARRTXT__][__IDTXT__])

		aDel( aShape, nFocus )
		aSize( aShape, Len( aShape ) - 1 )

		nFocus  := Nil
		oTFocus := Nil
	EndIf

Return lOk

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³  DLGPNEU  ³Autor ³ Vitor Emanuel Batista ³ Data ³02/06/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Abre dialog para retirar ou adicionar pneu da estrutura     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nOpcao - Opcao de adicionar ou retirar pneu (id do Shape)   ³±±
±±³          ³nFocus - Posicao na array aShape do pneu Focado             ³±±
±±³          ³nShape - Posicao na array aShape do segundo pneu            ³±±
±±³          ³lArea  - Indica que pneu ira para a Area de Transferencia   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA232                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
 Static Function DLGPNEU(nOpcao,nFocus,nShape,lArea)

	Local nPosY      := 0.5 //Variavel que indica posicao dos objetos na tela
	Local lOk   	 := .F. //Se foi confirmado tela e esta tudo Ok
	Local cPneu1     := aShape[nFocus][__CODPNEU__]
	Local cPneu2     := If(!Empty(nShape),aShape[nShape][__CODPNEU__],"")
	Local lInvisible := If(!Empty(nShape),aTail(aShape[nShape])[__INVISIBLE__],.F.)
	Local cCabec     := STR0030 + AllTrim(cPneu1) //"Disponibilizacao do Rodado: "

	//Variaveis de Centro de custo e Centro de Trabalho
	Local cCCUSTO  := NGSEEK('ST9',cPneu1,1,'ST9->T9_CCUSTO')
	Local cCENTRAB := NGSEEK('ST9',cPneu1,1,'ST9->T9_CENTRAB')

	//Variavel que indica se podera ser alterado o Centro de Trabalho e Centro de Custo
	Local lMoviBem := NGSEEK('ST9',cPneu1,1,'ST9->T9_MOVIBEM') = 'S'

	//Indica se campo Status estara aberto
	Local lStatus  := .T.

	//Variaveis basicas
	Local cNomMot1	 := cNomMot2  := Space(Len(ST8->T8_NOME))
	Local cMotivo1	 := cMotivo2  := Space(Len(ST8->T8_CODOCOR))
	Local nSulco1	 := nSulco2   := 0.00
	Local nPosPneu1  := nPosPneu2 := 0

	//Variavel para validação do ponto de entrada MNTA2322
	Local l2322	:= .T.
	Local l2326 := .T.

   //Variaveis que indicam como sera a tela
	Local lSaiPneu	 := .F. //Indica que o pneu saira da tela (clicando no rodape)
	Local lAltPneu	 := .F. //Indica que Motivo Sulco do pneu serao alterados
	Local lTrocaPneu := .F. //Indica que dois pneus serao trocados na estrutura
	Local lAltLoc	 := .F. //Indica que pneu sera trocado na estrutura por uma localizacao vazia

	//Variaveis para validacoes

	Local cNomSt	:= Space(30)

	Private cNomCust	  := NGSEEK('SI3',cCCUSTO,1,'SI3->I3_DESC')
	Private cNomSHB	      := NGSEEK('SHB',cCENTRAB,1,'SHB->HB_NOME')
	Private M->TQY_STATUS := Space(Len(TQY->TQY_STATUS))
	Private lFrota	      := GetNewPar('MV_NGMNTFR','N') == 'S' // Variavel utilizada na construção da tela de inclusão de Status através do F3.

	//Variável usada para validação do status x destino no estoque
	Private cPneu   := ""
	Private lRecape := .F.

	//Variaveis de localizacao do pneu na array aPNEUSFIM
	nPosPneu1 := aSCAN(aPNEUSFIM,{|aArray| aArray[__LOCALIZ__] == (aShape[nFocus][__INFO__])[2] })
	nPosPneu2 := If(!Empty(nShape),aSCAN(aPNEUSFIM,{|aArray| aArray[__LOCALIZ__] == (aShape[nShape][__INFO__])[2] }),0)

	//Se os pneus selecionados nao estiverem na estrutura (Estiver na area de transferencia)
	If nPosPneu1 == 0 .And. nPosPneu2 == 0
		Return .F.
	EndIf

	//Verifica Familia dos pneus, nao permitindo movimentacao se forem diferentes
	If !Empty(nShape) .And. !Empty(nFocus)
		If (aShape[nFocus][__INFO__])[1] != (aShape[nShape][__INFO__])[1]
			MsgStop(STR0031,STR0009) //"Familía divergente entre os pneus."##"Atenção"
			Return .F.
		EndIf
	EndIf

	If nOpcao == 0 .And. !Empty(nFocus)

		If !Empty(nShape) .And. !lInvisible
			cCabec     := STR0032 + Trim(cPneu1) + STR0033 + Trim(cPneu2) //"Transferência de Localização entre os Pneus "###" e "
			lTrocaPneu := .T.
			If nPosPneu1 == 0
				nPosRod := aSCAN(aRodizio,{|aArray| aArray[1] == cPneu1})
				If nPosRod > 0
					cMotivo1 := aRodizio[nPosRod][4][__MOTIVO__]
					nSulco1	:= aRodizio[nPosRod][4][__SULCO__]
				EndIf
			Else
				cMotivo1 := aPNEUSFIM[nPosPneu1][__MOTIVO__]
				nSulco1	:= aPNEUSFIM[nPosPneu1][__SULCO__]
			EndIf

			If nPosPneu2 == 0
				nPosRod := aSCAN(aRodizio,{|aArray| aArray[1] == cPneu2})
				If nPosRod > 0
					cMotivo2 := aRodizio[nPosRod][4][__MOTIVO__]
					nSulco2	:= aRodizio[nPosRod][4][__SULCO__]
				EndIf
			Else
				cMotivo2 := aPNEUSFIM[nPosPneu2][__MOTIVO__]
				nSulco2	:= aPNEUSFIM[nPosPneu2][__SULCO__]

			EndIf

			//Se ja foi informado o motivo da troca nos dois pneus, nao ira aparecer dialog para informar novamente
			/*If nPosPneu1 > 0 .And. nPosPneu2 > 0
				If !Empty(cMotivo1) .And. !Empty(cMotivo2)
					cTempLoc := aPNEUSFIM[nPosPneu1][__LOCALIZ__]
					aPNEUSFIM[nPosPneu1][__LOCALIZ__] := aPNEUSFIM[nPosPneu2][__LOCALIZ__]
					aPNEUSFIM[nPosPneu2][__LOCALIZ__] := cTempLoc
					aShape[nFocus][6][2] := aPNEUSFIM[nPosPneu1][__LOCALIZ__]
					aShape[nShape][6][2] := aPNEUSFIM[nPosPneu2][__LOCALIZ__]
					Return .T.
				EndIf
			EndIf*/
		Else
			If lInvisible
				nPosPneu1 := aSCAN(aPNEUSFIM,{|aArray| aArray[__LOCALIZ__] == (aShape[nFocus][__INFO__])[2] })
				nPosPneu2 := aSCAN(aPNEUSFIM,{|aArray| aArray[__LOCALIZ__] == (aShape[nShape][__INFO__])[2] })
				cCabec    := STR0034 + Trim(cPneu1) //"Transferência de Localização do Pneu "
				lAltLoc   := .T.
			Else
				cCabec    := STR0035 + Trim(cPneu1) + STR0036 //"Alteração do pneu "###" na estrutura. "
				lAltPneu  := .T.
			EndIf

			//Se ja foi informado o motivo do pneu em alteracao
			If nPosPneu1 > 0
				//lOk := !Empty(aPNEUSFIM[nPosPneu1][__MOTIVO__])
				cMotivo1 := aPNEUSFIM[nPosPneu1][__MOTIVO__]
				nSulco1	:= aPNEUSFIM[nPosPneu1][__SULCO__]
			Else
				nPosRod := aSCAN(aRodizio,{|aArray| aArray[1] == cPneu1})
				//lOk := !Empty(aRodizio[nPosRod][4][__MOTIVO__])
				cMotivo1 := aRodizio[nPosRod][4][__MOTIVO__]
				nSulco1	:= aRodizio[nPosRod][4][__SULCO__]
			EndIf
			If nPosPneu2 > 0
				nSulco2  := aPNEUSFIM[nPosPneu2][__SULCO__]
			EndIf
		EndIf

	Else
		//Se o pneu nao estava na estrutura nao eh necessario preencher informacoes
		If aSCAN(aPNEUSINI,{|aArray| aArray[__CODBEM__] == cPneu1}) == 0
			If nPosPneu1 > 0
				If nOpcao != nIdEstoque
					ShowHelpDlg(STR0009,	{STR0092},1,; //"Não é possível fazer movimentação diferente de Estoque para pneus que ainda não estão na estrutura."
								 				{STR0093},1) //"Utilize a rotina de Analise Técnica para esta operação."
					Return .F.
				Else
					aPNEUSFIM[nPosPneu1][__CODBEM__]  := ""
				EndIf
			EndIf
			Return .T.
		EndIf

		If nOpcao == nIdEstoque
			If ExistBlock("MNTA2322")
				l2322 := ExecBlock("MNTA2322",.F.,.F.,{"E"})
				If !l2322
					Return .F.
				EndIf
			EndIf
			cCabec += STR0037 //" - Estoque"
			lSaiPneu := .T.
		ElseIf nOpcao == nIdRecape

			If ExistBlock("MNTA2322")
				l2322 := ExecBlock("MNTA2322",.F.,.F.,{"R"})
				If !l2322
					Return .F.
				EndIf
			EndIf
			cCabec   += STR0038 //" - Recape"
			lStatus  := .T.
			lSaiPneu := .T.
			lRecape  := .T.

		ElseIf nOpcao == nIdSucata
			If ExistBlock("MNTA2322")
				l2322 := ExecBlock("MNTA2322",.F.,.F.,{"S"})
				If !l2322
					Return .F.
				EndIf
			EndIf
			cCabec += STR0039 //" - Sucata"
			M->TQY_STATUS := cNGSTARS
			lStatus  := .F.
			lSaiPneu := .T.
		ElseIf nOpcao == nIdAnalise
			If ExistBlock("MNTA2322")
				l2322 := ExecBlock("MNTA2322",.F.,.F.,{"A"})
				If !l2322
					Return .F.
				EndIf
			EndIf
			cCabec += STR0040 //" - Análise"
			M->TQY_STATUS := cNGSTAAT
			lStatus  := .F.
			lSaiPneu := .T.
		Else //Se clicou no fundo branco
			Return .F.
		EndIf

		cNomSt := NGSEEK('TQY',M->TQY_STATUS,1,'TQY->TQY_DESTAT')

		//Variavel utilizada na consulta F3 TQYPAR
		If lRecape
			cFilTQYPAR := "MNTA232TQY('REC')"
		Else
			cFilTQYPAR := "MNTA232TQY('EST')"
		EndIf

		//Variaveis da validacao do Status
		Private cCodST9Est := cCodST9Alm := ""
	EndIf

	//Faz consistencia dos pneus em troca (Sulco,Medida, DOT)
	If !Empty(cPneu1) .And. !Empty(nShape)
		If !ConsisPneu(cPneu1,(aShape[nShape][__INFO__])[2],.F.)
			Return .F.
		EndIf
		If !lInvisible .And. nPosPneu1 > 0
			If !ConsisPneu(cPneu2,(aShape[nFocus][__INFO__])[2],.F.)
				Return .F.
			EndIf
		EndIf
	EndIf
	// Verifica se o pneu foi selecionado para Sucata (cNGSTARS)
	If !Empty(cPneu1) .And. M->TQY_STATUS == cNGSTARS
		If !NG232CHKBE( cPneu1, .T. )
			Return .F.
		EndIf
	EndIf

	//Variaveis da validacao do sulco
	lMultEmp := .F.
	cEmpOri  := cEmpAnt
	cHrSulco := cHORALE1

	If AllTrim(cHrSulco) == ":"
		cHrSulco := Substr(Time(),1,5)
	EndIf

	//Utiliza motivo padrao em Rodizio
	If lRodizio
		cMotivo1 := Padr(cMotivPad,Len(cMotivo1))
		cMotivo2 := Padr(cMotivPad,Len(cMotivo2))
	EndIf

	//Se motivos estiverem preenchidos, carrega nome do motivo
	If !Empty(cMotivo1)
		NGPMOT231(cMotivo1,@cNomMot1)
	EndIf
	If !Empty(cMotivo2)
		NGPMOT231(cMotivo2,@cNomMot2)
	EndIf

	If !lOk

		l2326 := .T.
		If ExistBlock("MNTA2326")
			l2326 := ExecBlock("MNTA2326", .F., .F.)
		EndIf

		If l2326
			If !NGLANCON(CPNEU1,DDTDATEM,CHORALE1,CBEMPAI)
				Return .F.
			EndIf
		EndIf

		DEFINE MSDIALOG oDlg TITLE OemToAnsi(cCabec) From 0,0 To 195,465 Pixel COLOR CLR_BLACK,CLR_WHITE
			oDlg:lEscClose := .F.
			oPnlPai := TPanel():New(00,00,,oDlg,,,,,,465,195,.F.,.F.)
			oPnlPai:Align := CONTROL_ALIGN_ALLCLIENT

			If lSaiPneu
				@nPosY,1   Say OemtoAnsi(STR0041) Of oPnlPai COLOR CLR_HBLUE //"Motivo"
				@nPosY,6.5 MSget cMotivo1 Picture "@!" VALID NGPMOT231(cMotivo1,@cNomMot1) F3 "STN" SIZE 35,10 Of oPnlPai HASBUTTON
				@nPosY,13  MsGet cNomMot1 Picture "@!" SIZE 120,10 Of oPnlPai WHEN .F.

				nPosY += 1
				@nPosY,1   Say OemtoAnsi(STR0042) Of oPnlPai COLOR CLR_HBLUE //"Centro de Custo"
				@nPosY,6.5 MsGet cCCUSTO Picture "@!" VALID CTB105CC(cCCUSTO) .And. MNTA231CC(cCCUSTO) F3 "CTT" ;
							SIZE 35,10 HASBUTTON Of oPnlPai WHEN lMoviBem
				@nPosY,13  MsGet cNomCust  Picture "@!" SIZE 120,10 Of oPnlPai WHEN .F.

				nPosY += 1
				@nPosY,1   Say OemtoAnsi(STR0043) Of oPnlPai//"C. Trabalho"
				@nPosY,6.5 MsGet cCentrab Picture "@!" VALID MNTA231CT(cCentrab,cCCUSTO) F3 "NG1" SIZE 35,10 Of oPnlPai HASBUTTON WHEN lMoviBem
				@nPosY,13  MsGet cNomSHB  Picture "@!" SIZE 120,10 Of oPnlPai WHEN .F.

				nPosY += 1
				@nPosY,1   Say OemtoAnsi(STR0044) Of oPnlPai COLOR CLR_HBLUE //"Status"
				@nPosY,6.5 MsGet M->TQY_STATUS Picture "@!" VALID ValidStatus(M->TQY_STATUS,@cNomSt,cPneu1,lStatus,lOk) F3 "TQYPAR" SIZE 35,10 Of oPnlPai WHEN lStatus HASBUTTON
				@nPosY,13  MsGet cNomSt  Picture "@!" SIZE 120,10 Of oPnlPai WHEN .F.

				nPosY += 1

				//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
				//º Ponto de Entrada - Carrega Sulco               º
				//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
				If ExistBlock("MNTA2318")
					nSulco1 := U_MNTA2318(cPneu1)
				EndIf

				@nPosY,1   Say OemtoAnsi(STR0045) Of oPnlPai COLOR CLR_HBLUE  //"Sulco"
				@nPosY,6.5 MsGet nSulco1 Picture "@E 999.99" VALID MNTA231SU(cPneu1,nSulco1,cHrSulco) SIZE 35,10 Of oPnlPai HASBUTTON
			ElseIf lTrocaPneu

				@nPosY,1 Say OemtoAnsi(Trim(cPneu1) + STR0046 + Trim((aShape[nFocus][__INFO__])[2]) + STR0047 + Trim((aShape[nShape][__INFO__])[2])) Of oPnlPai COLOR CLR_HRED //" - Localização "###" para "

				nPosY += 0.7
				@nPosY,1   Say OemtoAnsi(STR0041) Of oPnlPai COLOR CLR_HBLUE //"Motivo"
				@nPosY,6.5 MsGet cMotivo1 Picture "@!" VALID NGPMOT231(cMotivo1,@cNomMot1) F3 "STN" SIZE 35,10 Of oPnlPai HASBUTTON
				@nPosY,13  MsGet cNomMot1 Picture "@!" SIZE 120,10 Of oPnlPai WHEN .F.

				nPosY += 1
				@nPosY,1   Say OemtoAnsi(STR0045) Of oPnlPai COLOR CLR_HBLUE //"Sulco"
				@nPosY,6.5 MsGet nSulco1 Picture "@E 999.99" VALID MNTA231SU(cPneu1,nSulco1,cHrSulco) SIZE 35,10 Of oPnlPai HASBUTTON

				nPosY += 1
				@nPosY,1 Say OemtoAnsi(Trim(cPneu2) + STR0046 + Trim( (aShape[nShape][__INFO__])[2]) + STR0047 + Trim( (aShape[nFocus][__INFO__])[2])) Of oPnlPai COLOR CLR_HRED //" - Localização "###" para "

				nPosY += 0.7
				@nPosY,1   Say OemtoAnsi(STR0041) Of oPnlPai COLOR CLR_HBLUE //"Motivo"
				@nPosY,6.5 MsGet cMotivo2 Picture "@!" VALID NGPMOT231(cMotivo2,@cNomMot2) F3 "STN" SIZE 35,10 Of oPnlPai HASBUTTON
				@nPosY,13  MsGet cNomMot2 Picture "@!" SIZE 120,10 Of oPnlPai WHEN .F.

				nPosY += 1
				@nPosY,1   Say OemtoAnsi(STR0045) Of oPnlPai COLOR CLR_HBLUE //"Sulco"
				@nPosY,6.5 MsGet nSulco2 Picture "@E 999.99" VALID MNTA231SU(cPneu2,nSulco2,cHrSulco) SIZE 35,10 Of oPnlPai HASBUTTON
			Else
				If lAltLoc
					@nPosY,1 Say OemtoAnsi(Trim(cPneu1) + STR0046 + Trim( (aShape[nFocus][__INFO__])[2]) + STR0047 + Trim((aShape[nShape][__INFO__])[2])) Of oPnlPai COLOR CLR_HRED	 //" - Localização "##" para "
					nPosY += 0.7
					oDlg:nHeight += 15
				ElseIf lArea
					@nPosY,1 Say OemtoAnsi(Trim(cPneu1) + STR0046 + Trim( (aShape[nFocus][__INFO__])[2]) + STR0048) Of oPnlPai COLOR CLR_HRED	 //" - Localização "##" para a Área de Transferência"
					nPosY += 0.7
					oDlg:nHeight += 15
				EndIf

				@nPosY,1   Say OemtoAnsi(STR0041) Of oPnlPai COLOR CLR_HBLUE //"Motivo"
				@nPosY,6.5 MsGet cMotivo1 Picture "@!" VALID NGPMOT231(cMotivo1,@cNomMot1) F3 "STN" SIZE 35,10 Of oPnlPai HASBUTTON
				@nPosY,13  MsGet cNomMot1 Picture "@!" SIZE 120,10 Of oPnlPai WHEN .F.

				nPosY += 1
				@nPosY,1   Say OemtoAnsi(STR0045) Of oPnlPai COLOR CLR_HBLUE //"Sulco"
				@nPosY,6.5 MsGet nSulco1 Picture "@E 999.99" VALID MNTA231SU(cPneu1,nSulco1,cHrSulco) SIZE 35,10 Of oPnlPai HASBUTTON

				oDlg:nHeight -= 95
			EndIf
			cPneu := cPneu1
		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| lOk := .T. ,If(ValidDlgPneu(oDlg,cPneu),oDlg:End(),lOk := .F.)},{|| lOk := .F.,oDlg:End()}) CENTERED
	EndIf

	If lOk
		//Ponto de entrada para fazer validacoes adicionais
		If nPosPneu1 > 0
			nPOSV := nPosPneu1
			If ExistBlock("MNTA2313")
				If !ExecBlock("MNTA2313",.F.,.F.)
					Return .F.
				EndIf
			EndIf
		EndIf

		If lSaiPneu
			nPosPneu1 := aSCAN(aPNEUSINI,{|aArray| aArray[__CODBEM__] == cPneu1})
			nPosPneu2 := aSCAN(aPNEUSFIM,{|aArray| aArray[__CODBEM__] == cPneu1})
			If nPosPneu1 > 0 //Se pneu retirado estava na estrutura inicial
				aPNEUSINI[nPosPneu1][__MOTIVO__]  := cMotivo1
				aPNEUSINI[nPosPneu1][__CCUSTO__]  := cCCUSTO
				aPNEUSINI[nPosPneu1][__CENTRAB__] := cCENTRAB
				aPNEUSINI[nPosPneu1][__STATUS__]  := M->TQY_STATUS
				aPNEUSINI[nPosPneu1][__CODESTO__] := cCodST9Est
				aPNEUSINI[nPosPneu1][__LOCPAD__]  := cCodST9Alm
				aPNEUSINI[nPosPneu1][__SULCO__]   := nSulco1
				aPNEUSINI[nPosPneu1][__USUARIO__] := cTZUser

			EndIf
			If nPosPneu2 > 0
				aPNEUSFIM[nPosPneu2][__CODBEM__]  := ""
				aPNEUSFIM[nPosPneu2][__USUARIO__] := cTZUser
			EndIf

			nPosRod := aSCAN(aRodizio,{|aArray| aArray[1] == cPneu1})
			If nPosRod > 0 //Se pneu estava na Area de Transferencia
				aRodizio[nPosRod][1] := ""
				aRodizio[nPosRod][4] := {}

				/*oPanel:DeleteItem(aShape[nFocus][__IDPNEU__])
				oPanel:DeleteItem(aShape[nFocus][__IDTXT__])

				aDel( aShape, nFocus )
				aSize( aShape, Len( aShape ) - 1 )*/
			EndIf

		ElseIf lTrocaPneu
			If nPosPneu1 > 0 .And. nPosPneu2 > 0
				cTempLoc := aPNEUSFIM[nPosPneu1][__LOCALIZ__]
				cTipoEix := aPNEUSFIM[nPosPneu1][__TIPEIXO__]
				cTempEixo:= aPNEUSFIM[nPosPneu1][__EIXO__]
				aPNEUSFIM[nPosPneu1][__MOTIVO__]  := cMotivo1
				aPNEUSFIM[nPosPneu1][__SULCO__]   := nSulco1
				aPNEUSFIM[nPosPneu1][__USUARIO__] := cTZUser

				//aPNEUSFIM[nPosPneu1][__LOCALIZ__] := aPNEUSFIM[nPosPneu2][__LOCALIZ__]
				//aPNEUSFIM[nPosPneu2][__LOCALIZ__] := cTempLoc

				aTempPneu := aClone(aPNEUSFIM[nPosPneu1])

				aPNEUSFIM[nPosPneu2][__MOTIVO__]  := cMotivo2
				aPNEUSFIM[nPosPneu2][__SULCO__]   := nSulco2
				aPNEUSFIM[nPosPneu2][__USUARIO__] := cTZUser

				aPNEUSFIM[nPosPneu1] := aClone(aPNEUSFIM[nPosPneu2])
				aPNEUSFIM[nPosPneu2] := aClone(aTempPneu)
				aPNEUSFIM[nPosPneu2][__LOCALIZ__] := aPNEUSFIM[nPosPneu1][__LOCALIZ__]
				aPNEUSFIM[nPosPneu1][__LOCALIZ__] := cTempLoc

				aPNEUSFIM[nPosPneu2][__TIPEIXO__] := aPNEUSFIM[nPosPneu1][__TIPEIXO__]
				aPNEUSFIM[nPosPneu1][__TIPEIXO__] := cTipoEix

				aPNEUSFIM[nPosPneu2][__EIXO__] := aPNEUSFIM[nPosPneu1][__EIXO__]
				aPNEUSFIM[nPosPneu1][__EIXO__] := cTempEixo

				aShape[nShape][7][2] := aPNEUSFIM[nPosPneu1][__LOCALIZ__]
				aShape[nFocus][7][2] := aPNEUSFIM[nPosPneu2][__LOCALIZ__]

			ElseIf nPosPneu1 > 0
				cTempLoc := aPNEUSFIM[nPosPneu1][__LOCALIZ__]
				cTipoEix := aPNEUSFIM[nPosPneu1][__TIPEIXO__]
				cTempEixo:= aPNEUSFIM[nPosPneu1][__EIXO__]
				nPosRod  := aSCAN(aRodizio,{|aArray| aArray[1] == aShape[nShape][__CODPNEU__]})
				aPNEUSFIM[nPosPneu1][__MOTIVO__]  := cMotivo1
				aPNEUSFIM[nPosPneu1][__SULCO__]   := nSulco1
				aPNEUSFIM[nPosPneu1][__USUARIO__] := cTZUser
				aTempPneu := aClone(aPNEUSFIM[nPosPneu1])

				aRodizio[nPosRod][4][__MOTIVO__]  := cMotivo2
				aRodizio[nPosRod][4][__SULCO__]   := nSulco2
				aRodizio[nPosRod][4][__USUARIO__] := cTZUser

				aPNEUSFIM[nPosPneu1] := aClone(aRodizio[nPosRod][4])
				aRodizio[nPosRod][4] := aClone(aTempPneu)
				aRodizio[nPosRod][4][__LOCALIZ__] := aPNEUSFIM[nPosPneu1][__LOCALIZ__]
				aPNEUSFIM[nPosPneu1][__LOCALIZ__] := cTempLoc

				aRodizio[nPosRod][4][__TIPEIXO__] := aPNEUSFIM[nPosPneu1][__TIPEIXO__]
				aPNEUSFIM[nPosPneu1][__TIPEIXO__] := cTipoEix

				aRodizio[nPosRod][4][__EIXO__] := aPNEUSFIM[nPosPneu1][__EIXO__]
				aPNEUSFIM[nPosPneu1][__EIXO__] := cTempEixo

				aShape[nFocus][7][2] := aRodizio[nPosRod][4][__LOCALIZ__]
				aShape[nShape][7][2] := aPNEUSFIM[nPosPneu1][__LOCALIZ__]

			Else //Se estiver na area de transferencia
				nPosRod := aSCAN(aRodizio,{|aArray| aArray[1] == aShape[nFocus][__CODPNEU__]})
				cTempLoc := aRodizio[nPosRod][4][__LOCALIZ__]
				cTipoEix := aRodizio[nPosRod][4][__TIPEIXO__]
				cTempEixo:= aRodizio[nPosRod][4][__EIXO__]
				aRodizio[nPosRod][4][__MOTIVO__]  := cMotivo1
				aRodizio[nPosRod][4][__SULCO__]   := nSulco1
				aRodizio[nPosRod][4][__USUARIO__] := cTZUser

				aPNEUSFIM[nPosPneu2][__MOTIVO__]  := cMotivo2
				aPNEUSFIM[nPosPneu2][__SULCO__]   := nSulco2
				aPNEUSFIM[nPosPneu2][__USUARIO__] := cTZUser
				aTempPneu := aClone(aPNEUSFIM[nPosPneu2])

				aPNEUSFIM[nPosPneu2] := aClone(aRodizio[nPosRod][4])
				aRodizio[nPosRod][4] := aClone(aTempPneu)
				aPNEUSFIM[nPosPneu2][__LOCALIZ__] := aRodizio[nPosRod][4][__LOCALIZ__]
				aRodizio[nPosRod][4][__LOCALIZ__] := cTempLoc

				aPNEUSFIM[nPosPneu2][__TIPEIXO__] := aRodizio[nPosRod][4][__TIPEIXO__]
				aRodizio[nPosRod][4][__TIPEIXO__] := cTipoEix

				aPNEUSFIM[nPosPneu2][__EIXO__] := aRodizio[nPosRod][4][__EIXO__]
				aRodizio[nPosRod][4][__EIXO__] := cTempEixo

				aShape[nShape][7][2] := aRodizio[nPosRod][4][__LOCALIZ__]
				aShape[nFocus][7][2] := aPNEUSFIM[nPosPneu2][__LOCALIZ__]
			EndIf

		Else
			If lAltLoc
				If nPosPneu1 > 0 .And. nPosPneu2 > 0
					cTempLoc := aPNEUSFIM[nPosPneu1][__LOCALIZ__]
					cTipoEix := aPNEUSFIM[nPosPneu1][__TIPEIXO__]
					cTempEixo:= aPNEUSFIM[nPosPneu1][__EIXO__]
					aPNEUSFIM[nPosPneu1][__LOCALIZ__] := aPNEUSFIM[nPosPneu2][__LOCALIZ__]
					aPNEUSFIM[nPosPneu2][__LOCALIZ__] := cTempLoc
					aPNEUSFIM[nPosPneu2][__TIPEIXO__] := cTipoEix
					aPNEUSFIM[nPosPneu2][__EIXO__]    := cTempEixo

					aPNEUSFIM[nPosPneu1][__MOTIVO__]  := cMotivo1
					aPNEUSFIM[nPosPneu1][__SULCO__]   := nSulco1
					aPNEUSFIM[nPosPneu1][__USUARIO__] := cTZUser
				ElseIf nPosPneu1 > 0
					nPosRod  := aSCAN(aRodizio,{|aArray| aArray[1] == aShape[nShape][__CODPNEU__]})

					aShape[nFocus][7][2] := aPNEUSFIM[nPosPneu1][__LOCALIZ__]
					aShape[nShape][7][2] := aRodizio[nPosRod][4][__LOCALIZ__]
					aPNEUSFIM[nPosPneu1][__MOTIVO__]  := cMotivo1
					aPNEUSFIM[nPosPneu1][__SULCO__]   := nSulco1
					aPNEUSFIM[nPosPneu1][__USUARIO__] := cTZUser
				ElseIf nPosPneu2 > 0
					nPosRod := aSCAN(aRodizio,{|aArray| aArray[1] == aShape[nFocus][__CODPNEU__]})

					aRodizio[nPosRod][4][__LOCALIZ__] := aPNEUSFIM[nPosPneu2][__LOCALIZ__]
					aRodizio[nPosRod][4][__TIPEIXO__] := aPNEUSFIM[nPosPneu2][__TIPEIXO__]
					aRodizio[nPosRod][4][__EIXO__]    := aPNEUSFIM[nPosPneu2][__EIXO__]
					aRodizio[nPosRod][4][__MOTIVO__]  := cMotivo1
					aRodizio[nPosRod][4][__SULCO__]   := nSulco1
					aRodizio[nPosRod][4][__USUARIO__] := cTZUser

					aPNEUSFIM[nPosPneu2] := aClone(aRodizio[nPosRod][4])
				EndIf
			ElseIf lArea
				aPNEUSFIM[nPosPneu1][__MOTIVO__] := cMotivo1
				aPNEUSFIM[nPosPneu1][__SULCO__]  := nSulco1
			EndIf

		EndIf
	EndIf

Return lOk

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MNTA232TQY ³Autor ³Vitor Emanuel Batista  ³ Data ³19/08/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para filtrar consulta SXB TQYPAR                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Consulta SXB - TQYPAR                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
 Function MNTA232TQY(cOpcao)

	If cOpcao == 'EST'
		If (AllTrim(TQY->TQY_STATUS) $ cNGSTAEU .Or. AllTrim(TQY->TQY_STATUS)  == cNGSTAER .Or.;
			AllTrim(TQY->TQY_STATUS) == cNGSTAEN .Or. AllTrim(TQY->TQY_STATUS)  == cNGSTEST) .And.;
			(Empty(TQY->TQY_CATBEM) .Or. TQY->TQY_CATBEM = '3')
			Return .T.
		EndIf
	Else
		If (AllTrim(TQY->TQY_STATUS) == cNGSTAGR .Or. AllTrim(TQY->TQY_STATUS)  == cNGSTAGC) .And.;
			(Empty(TQY->TQY_CATBEM) .Or. TQY->TQY_CATBEM = '3')
			Return .T.
		EndIf
	EndIf

 Return .F.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ValidDlgPneu³Autor ³Vitor Emanuel Batista  ³ Data ³11/08/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida todo o dialog da entrada/saida do pneu na estrutura   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³oDlg   - Objeto oDlg                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidDlgPneu(oDlg,cBemPneu)
	Local nX
	Local lOk := .F.
	Local lStatMov
	Local aOldArea := GetArea()

	For nX := 1 to Len(oDlg:aControls)
		lOk := Eval(oDlg:aControls[nX]:bValid)
		If ValType(lOk) == "L" .And. !lOk
			Exit
		Else
			lOk := .T.
		EndIf
	Next nX
	//Como essa funcao pode ser chamada em uma situação em que cStatus e/ou cCodST9Est nao existam, entao testa antes pra nao da erro
	If Type("M->TQY_STATUS") == "C" .And. Type("cCodST9Est") == "C"
		//Para caso for status que movimenta estoque
		lStatMov := (M->TQY_STATUS $ cNGSTAEU) .Or. M->TQY_STATUS  == cNGSTAER .Or. M->TQY_STATUS == cNGSTAEN .Or. M->TQY_STATUS  == cNGSTEST .or.;
		M->TQY_STATUS  == cNGSTARS
		//Para caso de estar confirmando a tela de envio do produto para o estoque sem ter preenchido o codigo do produto e for status que movimenta est
		If cUsaIntEs == 'S' .And. AllTrim(GetMV("MV_NGPNEST")) == 'S' .And. Empty(cCodST9Est) .And. lStatMov
			If !(M->TQY_STATUS $ cNGSTAGR+'/'+cNGSTAAT)
				MsgStop(STR0104) //"Informe um código de estoque para destino do Pneu."
			EndIf
			lOk := MNT231DEST(cPneu,M->TQY_STATUS)
			RestArea(aOldArea)
		EndIf
	EndIf
Return lOk

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ConsisPneu ³Autor ³Vitor Emanuel Batista  ³ Data ³18/08/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Faz consistencia do pneu (Medida,DOT,Sulco)                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cPneu   - Pneu a ser alterado na estrutura                   ³±±
±±³          ³cLocaliz- Localizacao na estrutura                           ³±±
±±³          ³lConfTela - Verificar se é na confirmação de tela            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA232                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ConsisPneu(cPneu,cLocaliz,lConfTela)
	Local nPos,nZ
	Local nDifSMa, nDifSMe, nRecST9
	Local cBemPEs, cTQSDot, cCodEstST9
	Local lTesBan := .T.
	Local cProd
	Local nPosPneu
	Local lTransf := .F. //Usada para saber se o pneu esta na area de transferencia
	Local cCodAlm := Space(Len(SB1->B1_LOCPAD))
	Local cStatu := ''
	Local aOldEstoq := {}
	Local lEstNeg := GetNewPar('MV_ESTNEG','N') == 'N' // Verifica parametro que indica se aceita estoque negativo.
	Local lPneEst := GetNewPar('MV_NGPNEST','N') == 'S' // Verifica parametro de controle de estoque do pneu.
	Local cLaBel := "X3_TITULO" // Parâmetro utilizado na msg de alerta do C. Estoque vazio
	Local nSalQt := 1

	Default lConfTela := .F.

	#IFDEF SPANISH
	   cLaBel := "X3_TITSPA"
	#ELSE
	   #IFDEF ENGLISH
	      cLaBel := "X3_TITENG"
	   #ENDIF
	#ENDIF

	//Variaveis da validacao do Status ( MNT231DEST )
	Private cCodST9Est := cCodST9Alm := ""



	If aSCAN(aPNEUSINI,{|aArray| aArray[__CODBEM__] == cPneu}) == 0 .And. !Empty(dDTDATEM) // .And. cHORALE1
		cQryAlias := GetNextAlias()
		cQuery := "SELECT * FROM " +RetSqlName( "STZ" )
		cQuery += " WHERE TZ_CODBEM = '" + NGRETTXT(cPneu) + "' AND "
		cQuery += " (TZ_DATAMOV || TZ_HORAENT >= '" + DtoS(dDTDATEM) + cHORALE1 + "' "
		cQuery += "  Or TZ_DATASAI || TZ_HORASAI >= '" + DtoS(dDTDATEM) + cHORALE1 + "' )"
		cQuery += " AND D_E_L_E_T_ = ''
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cQryAlias, .F., .T.)

		dbSelectArea( cQryAlias )
		dbGoTop()
		While !Eof()
			MsgStop(STR0112)  //"Não é possível efetuar aplicação deste pneu em uma data anterior à última saída de uma estrutura."
			(cQryAlias)->(DbCloseArea())
			Return .F.
		End
		(cQryAlias)->(DbCloseArea())
	EndIf

	cQryAlias := GetNextAlias()
	cQuery := " SELECT TP_DTLEITU,TP_HORA FROM "+RetSqlName( "STP" )
	cQuery += "  WHERE TP_CODBEM = '" + NGRETTXT(cPneu) + "'"
	cQuery += "    AND TP_TIPOLAN = 'I' "
	cQuery += "    AND D_E_L_E_T_ <> '*' "
	cQuery += "  ORDER BY TP_DTLEITU,TP_HORA"
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cQryAlias, .F., .T.)

	dbSelectArea( cQryAlias )
	dbGoTop()
	//Se a data/hora da movimentação do pneu for menor que a STP, OU a data for da mov. for menor que a STP.
	If ( DToS( dDTDATEM ) < (cQryAlias)->TP_DTLEITU ) .Or. ( DToS( dDTDATEM ) == (cQryAlias)->TP_DTLEITU .And. cHORALE1 < (cQryAlias)->TP_HORA )
		MsgStop( STR0111 ) //"A data e hora de inclusão do pneu não pode ser menor que a data e hora da movimentação."
		Return .F.
	EndIf

	(cQryAlias)->(DbCloseArea())

	nPosPneu := aSCAN(aRodizio,{|aArray| aArray[1] == cPneu})
	lTransf  := nPosPneu > 0

	cProd  := NGSEEK('ST9',cPneu,1,'T9_CODESTO')
	cStatu := NGSEEK('ST9',cPneu,1,'ST9->T9_STATUS')

	// Caso codigo de produto preenchido, integracao com o estoque, empresa utilizar identificao de bem no estoque
	// e produto tiver mais de um almoxarifado, chama tela para informar a qual almoxarifado debitar.
	If lConfTela
		cCodEstST9 := ST9->T9_CODESTO
	Else
		cCodEstST9 := cProd
	EndIf
	If Empty(cCodEstST9) .and. lPneEst
		If !lConfTela
			If !MSGYESNO(STR0105+Chr(13)+STR0106+Chr(13);
					+" ( T9_CODESTO - "+Alltrim(NGSEEKDIC("SX3","T9_CODESTO",2,cLaBel))+" ) ";
					+STR0107+" "+Alltrim(NGSX2NOME("ST9"))+ChR(13);
					+STR0108+Chr(13)+Chr(13)+STR0051)
				Return .F.
			EndIf
		ElseIf lEfetLanc .And. !lConfTela
			If !MSGYESNO(STR0105+Chr(13)+STR0106+Chr(13);
					+" ( T9_CODESTO - "+Alltrim(NGSEEKDIC("SX3","T9_CODESTO",2,cLaBel))+" ) ";
					+STR0107+" "+Alltrim(NGSX2NOME("ST9"))+ChR(13);
					+STR0108+Chr(13)+Chr(13)+STR0051)
				Return .F.
			EndIf
		EndIf
	EndIf
	If cUsaIntEs == 'S' .And. lPneEst //.and. lEstNeg
		If Empty(cCodEstST9) .or. Empty(cCodAlm)
			aOldEstoq := NG231OLDES(ST9->T9_STATUS,ST9->T9_CODESTO)
			cCodAlm := aOldEstoq[2]
			cCodEstST9 := aOldEstoq[1]
		EndIf
	EndIf
	If lEstNeg .and. !Empty(cCodAlm)
		For nZ := 1 to Len(aPNEUSFIM)
			If aPNEUSFIM[nZ][__CODESTO__] == cCodEstST9 .and. aPNEUSFIM[nZ][__LOCPAD__] == cCodAlm .and. Empty(aPNEUSFIM[nZ][__STATUS__])
				If !lConfTela
					nSalQt += 1
				EndIf
			EndIf
		Next
		If !NGSALSB2(cCodEstST9,cCodAlm,nSalQt)
			cCodAlm := Space(Len(aOldEstoq[2]))
			cCodEstST9 := Space(Len(aOldEstoq[1]))
			Return .F.
		EndIf
	EndIf

	dbSelectArea("TQS")
	dbSetOrder(1)
	If !dbSeek(xFilial("TQS")+cPneu)
		Help(" ",1,"REGNOIS")
		Return .F.
	EndIf
	nDifSMa := TQS->TQS_SULCAT + nNGDIFSU
	nDifSMe := TQS->TQS_SULCAT - nNGDIFSU

	nPos  := aSCAN(aPNEUSFIM,{|aArray| aArray[__LOCALIZ__] == cLocaliz})
	If nPos >0
		nNumE := aPNEUSFIM[nPos][__EIXO__]
	Else
		Return .T.
	EndIf

	For nZ := 1 to Len(aPNEUSFIM)
		If aPNEUSFIM[nZ][__EIXO__] == nNumE
			If !Empty(aPNEUSFIM[nZ][__CODBEM__])
				If aPNEUSFIM[nZ][__CODBEM__] != cPneu

					// CONSISTENCIA DA MEDIDA
					If !lConfTela
						If aPNEUSFIM[nZ][__MEDIDA__] <> TQS->TQS_MEDIDA
							If !MSGYESNO(STR0049+Trim(cPneu)+STR0050+Chr(13)+STR0051) //"Pneu "###" não tem a mesma medida dos demais"###"Confirmar ?"
								Return .F.
							Else
								Exit
							EndIf
						EndIf
					EndIf

					// CONSISTENCIA DO SULCO
					If aPNEUSFIM[nZ][__SULCO__] < nDifSMe .And. aPNEUSFIM[nZ][__SULCO__] > nDifSMa
						If !MSGYESNO(STR0052+Trim(cPneu)+STR0053+Chr(13)+STR0051) //"Profundidade do sulco do pneu "###" está diferente dos demais pneus"##"Confirmar ?"
							Return .F.
						Else
							Exit
						EndIf
					EndIf

				EndIf
			EndIf
		EndIf
	Next

	// CONSISTENCIA DO TIPO DE EIXO
	If Val(aPNEUSFIM[nPos][__TIPEIXO__]) > 2
		If !lTEMCONT
			cBemPEs := NGBEMPAI(cPneu)
			If !Empty(cBemPEs)
				dbSelectArea("ST9")
				nRecST9 := Recno()
				dbSetOrder(1)
				If dbSeek(xFilial("ST9")+cBemPES)
					lTesBan := If(ST9->T9_TEMCONT = "S",.T.,.F.)
				EndIf
				Dbgoto(nRecST9)
			EndIf
		EndIf

		If lTesBan
			If TQS->TQS_BANDAA <> '1'
				If !MSGYESNO(STR0054+Trim(cPneu)+STR0055+Chr(13)+STR0051) //"Banda do pneu "###" está diferente da original"##"Confirmar ?"
					Return .F.
				EndIf
			EndIf
		EndIf
	EndIf

	// CONSISTENCIA DO DOT
	cTQSDot := StrZero(Val(SuBstr(TQS->TQS_DOT,3,2))+5,2)+SuBstr(TQS->TQS_DOT,1,2)
	If cSemMov > cTQSDot
		If !MSGYESNO(STR0049+Trim(cPneu)+STR0056+Chr(13)+STR0051) //"Pneu "##" com data de validade vencida"##"Confirmar ?"
			Return .F.
		EndIf
	EndIf

	//Permite realizar validações adicionais relacionados ao pneu e a localização
	If ExistBlock("MNTA2324")
		If !ExecBlock("MNTA2324",.F.,.F.,{cPneu,cLocaliz, aPNEUSFIM})
			Return .F.
		EndIf
	Endif

	//Apos a consistencia, joga o valor do almoxarifado para a posicao correspondente no array
	aPNEUSFIM[nPos][__LOCPAD__] := cCodAlm
	aPNEUSFIM[nPos][__CODESTO__] := cCodEstST9


Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ValidStatus³ Autor ³Vitor Emanuel Batista  ³ Data ³11/08/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Valida campo status no dialog de disponibilizar pneu         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cStatus - Status informado                                   ³±±
±±³          ³cNomSt  - Descricao do Status (Referencia)                   ³±±
±±³          ³cCompone- Componente (Pneu)                                  ³±±
±±³          ³lStatus - Se o campo Status esta bloqueado                   ³±±
±±³          ³lOk     - Se foi clicado no Ok do menubar                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA232                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
 Static Function ValidStatus(cStatus,cNomSt,cCompone,lStatus,lOk)

	If !lStatus
		Return .T.
	EndIf

	cNomSt := Space(30)

	If lRecape
		If cStatus != cNGSTAGR .And. cStatus != cNGSTAGC
			Help(" ",1,"REGNOIS")
			Return .F.
		EndIf
	Else
		If !(cStatus $ cNGSTAEU) .And. cStatus  != cNGSTAER .And. cStatus != cNGSTAEN .And. cStatus  != cNGSTEST
			Help(" ",1,"REGNOIS")
			Return .F.
		EndIf
	EndIf

	If !ExistCpo("TQY",cStatus)
		Return .F.
	EndIf

	cNomSt := NGSEEK('TQY',M->TQY_STATUS,1,'TQY->TQY_DESTAT')

	If cUsaIntEs == 'S' .And. AllTrim(GetMV("MV_NGPNEST")) == 'S' .And. !lOk .And. !lRecape
		MNT231DEST(cCompone,cStatus)
	EndIf

 Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ RodPOPUP ³ Autor ³ Vitor Emanuel Batista ³ Data ³28/07/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta o Menu PopUP                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oMenu  - Objeto do Menu                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RodPopUp(oMenu)

	oMenu := TMenu():New(0,0,0,0,.T.,,Nil)
	If !FindFunction("MNTC125")
		oMenu:Add(TMenuItem():New(oMenu:Owner(),STR0057,,,,{|| DetalhePneu() },,"DBG10",,,,,,,.T.)	) //"Composição"
	Else
		oMenu:Add(TMenuItem():New(oMenu:Owner(),STR0091,,,,{|| MNTC125(aShape[nFocus][__CODPNEU__]) },,"DBG10",,,,,,,.T.)	) //'Consulta Pneu'
	EndIf
	oMenu:Add(TMenuItem():New(oMenu:Owner(),STR0058,,,,{|| MNC600ORD(aShape[nFocus][__CODPNEU__])},,"NGOSVERMELHO",,,,,,,.T.)) //"Ordem de Servico"
	oMenu:Add(TMenuItem():New(oMenu:Owner(),STR0059,,,,{|| MNTA080SUH(aShape[nFocus][__CODPNEU__])},,'PAPEL_ESCRITO',,,,,,,.T.)) //"Histórico de Sulco"

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA232IMG³ Autor ³ Vitor Emanuel Batista ³ Data ³25/06/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica imagens no repositorio e exporta.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTA232IMG(aImg)
	Local nX, nY
	Local lRet     := .T.

	Local cBARRAS  := If(isSRVunix(),"/","\")
	Local cTemp    := GetTempPath() //"C:"+cBARRAS+"Temp"+cBARRAS
	Local cRodados := cTemp+"rodados"+cBARRAS
	Local cExtImg  := ".PNG"

	Local aTypeEstru	:= NGRETESTRU()
	Local aTypePneu	:= NGRETPNEUS()
	Local aAllImg		:= {	"NG_RODADOS_ANALISE","NG_RODADOS_ESTOQUE","NG_RODADOS_PLACA",;
									"NG_RODADOS_RECAPE","NG_RODADOS_SUCATA", "NG_CALOTA" }

	Local aPneus		:= {	"NG_PNEU_PRETO_CLARO_"		,"NG_PNEU_PRETO_ESCURO_"	,;
						  			"NG_PNEU_VERMELHO_CLARO_"	,"NG_PNEU_VERMELHO_ESCURO_",;
									"NG_PNEU_VERDE_CLARO_"		,"NG_PNEU_VERDE_ESCURO_"	,;
									"NG_PNEU_LARANJA_CLARO_"	,"NG_PNEU_LARANJA_ESCURO_"	,;
									"NG_PNEU_AZUL_CLARO_"		,"NG_PNEU_AZUL_ESCURO_"	}

	Local aEstruturas := {"NG_ESTRUTURA_"}

	Default aImg := {}

	//Verifica se é linux para tratar o caminho
	If GetRemoteType() == REMOTE_QT_LINUX .and. At(":",cTemp)==0
		cTemp := "l:" + cTemp   //Adiciona "l:"  ao inicio do caminho
	EndIf
	//Verifica se é linux para tratar o caminho
	If GetRemoteType() == REMOTE_QT_LINUX .and. At(":",cRodados)==0
		cRodados := "l:" + cRodados   //Adiciona "l:"  ao inicio do caminho
	EndIf

	//Inclui todas as imagens verificando os tipos existentes (NGRETPNEUS)
	For nX := 1 to Len(aTypePneu)
		For nY := 1 to Len(aPneus)
			aAdd(aAllImg,aPneus[nY]+aTypePneu[nX][1])
		Next nY
	Next nX

	For nX := 1 to Len(aTypeEstru)
		aAdd(aAllImg,aEstruturas[1]+aTypeEstru[nX][1])
	Next nX

	For nX := 1 To Len(aImg)
		aAdd(aAllImg,aImg[nX])
	Next nX

	//Cria Pasta Temp
	If !ExistDir(cTemp)
		MakeDir(cTemp)
	EndIf

	//Cria pasta no Temp
	If !ExistDir(cRodados)
		MakeDir(cRodados)
	EndIf

	ProcRegua(Len(aAllImg))

	For nX := 1 to Len(aAllImg)

		IncProc(STR0060+Transform((nX*100)/Len(aAllImg),"@E 999.99")+"%" ) //"Processando.. "

		//Se não existir a imagem, exporta do RPO
		If !File(cRodados+aAllImg[nX]+cExtImg)
			//Exporta imagens do RPO para a pasta especificada
			If !Resource2File(aAllImg[nX]+cExtImg,cRodados+aAllImg[nX]+cExtImg)
				lRet := .F.
				Exit
			EndIf
		EndIf
	Next nX

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VldOpenRod ³Autor ³ Vitor Emanuel Batista ³ Data ³05/08/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida abertura do programa de Rodados                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³lOpened- Indica que o sistema nao estava aberto             ³±±
±±³          ³cOrdem - Ordem de Servico                                   ³±±
±±³          ³cPlano - Plano da O.S                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno  ³ .T. Indica que esta tudo Ok / .F. ha problemas             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VldOpenRod(lOpened,cOrdem,cPlano)
   Local lOkImg := .F.

	If !lOpened
		//Inicializa variaveis (chumbado)
		dbSelectArea("STJ")
		dbSetOrder(2)
		dbSeek(xFilial("STJ")+"BEXT004          PNEMOV")
		dbSelectArea("ST9")
		dbSetOrder(1)
		dbSeek(xFilial("ST9")+STJ->TJ_CODBEM)
	Else
		dbSelectArea("STJ")
		dbSetOrder(1)
		If !dbSeek(xFilial("STJ")+cOrdem+cPlano)
			MsgStop(STR0061,STR0062) //"Ordem de Serviço não encontrada"###"NÃO CONFORMIDADE"
			Return .F.
		EndIf

		dbSelectArea("ST9")
		dbSetOrder(1)
		dbSeek(xFilial("ST9")+STJ->TJ_CODBEM)
	EndIf

	dbSelectArea("TQ0")
	dbSetOrder(1)
	If !dbSeek(xFilial("TQ0")+ST9->T9_CODFAMI+ST9->T9_TIPMOD) .Or. Empty(TQ0->TQ0_CODEST)
		ShowHelpDlg(STR0009,	{STR0063},1,; //"ATENÇÃO"###"Não existe o Esquema Padrão gráfico cadastrado."
										{STR0064},1) //"Cadastre um Esquema Padrão Mod 2 para utilizar esta rotina."
		Return .F.
	EndIf

	dbSelectArea("TQ1")
	dbSetOrder(1)
	If !dbSeek(xFilial('TQ1')+ST9->T9_CODFAMI+ST9->T9_TIPMOD)
		ShowHelpDlg(STR0009,	{STR0065+Trim(ST9->T9_CODFAMI)+STR0066+ST9->T9_TIPMOD},1,; //"ATENÇÃO"##"Nao Existe Itens Para Esquema de Rodado "###" Modelo "
										{STR0067},1)	 //"Cadastre os Itens em Esquema Padrão Mod 2 para utilizar esta rotina."
		Return .F.
	EndIf

	//Validacao com o tamanho da tela se menor que 1024x768
	If GetScreenRes()[2] < 768 .Or. GetScreenRes()[1] < 1024
		ShowHelpDlg(STR0009,{STR0068},1,{STR0069},2) //"Atenção"##"A resolução do seu monitor não está compatível."###"Ajustar para no mínimo 1024x768 Pixels."
		Return .F.
	EndIf

	Processa({ |lEnd| lOkImg := MNTA232IMG() },STR0070)	 //"Aguarde.. Exportando Imagens..."
	If !lOkImg //Verifica imagens no RPO e exporta para pasta no Temp
		MsgStop(	STR0071+CHR(13)+CHR(13)+; //"Existem algumas imagens necessárias para a utilização desta rotina que não foram encontradas."
					STR0072,STR0062) //"Favor alertar o administrador para que o sistema seja atualizado corretamente."##"NÃO CONFORMIDADE"
		Return .F.
	EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³EntraPneu  ³Autor ³ Vitor Emanuel Batista ³ Data ³07/08/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Abre janela F3 com os pneus disponiveis para a estrutura    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³oPanel - Objeto TPaintPanel selecionado                     ³±±
±±³          ³nShape - Posicao da array aShape do pneu selecionado        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function EntraPneu(oPanel,nShape)
	Local lCONDP, cCodPneu, nPosPneu
	Local nIdPneu  := aShape[nShape][__IDPNEU__]
	Local nImgX    := aShape[nShape][__IMGX__]
	Local nImgY    := aShape[nShape][__IMGY__]
	Local nIdTxt   := aShape[nShape][__ARRTXT__][__IDTXT__]
	Local lEstepe  := aTail(aShape[nShape])[__ESTEPE__]
	Local aInfo    := aClone(aShape[nShape][__INFO__])
	Local cType    := aShape[nShape][__TYPE__]

	Private cFilFami := aInfo[1]

	If lRodizio .Or. lCanibal
		MsgStop(STR0073+"("+cNGSERPN+")",STR0009) //"Será possível incluir um pneu da estrutura somente para Serviço de Movimentação de Pneus ("##"Atenção"
		Return .F.
	EndIf

	lCONDP := CONPAD1(NIL,NIL,NIL,"NGPNEU",NIL,NIL,.F.)
	If lCONDP
		If ConsisPneu(ST9->T9_CODBEM,aInfo[2],.F.) .And. !Empty(ST9->T9_CODBEM)
			cCodPneu := ST9->T9_CODBEM
			cToolTip := Trim(cCodPneu) + " - " + Trim(ST9->T9_NOME)
			NGCriaPneu(@oPanel,nImgX,nImgY,cType,cCodPneu,NGSEEK("TQS",cCodPneu,1,"Val(TQS->TQS_BANDAA)"),lEstepe,.F.,.F.,aInfo,cToolTip)
			nPosPneu := aSCAN(aPNEUSFIM,{|aArray| aArray[__LOCALIZ__] == aInfo[2]})
			aPNEUSFIM[nPosPneu][__CODBEM__]  := ST9->T9_CODBEM
			aPNEUSFIM[nPosPneu][__CODFAMI__] := ST9->T9_CODFAMI
			aPNEUSFIM[nPosPneu][__MEDIDA__]  := TQS->TQS_MEDIDA
			aPNEUSFIM[nPosPneu][__SULCO__]   := TQS->TQS_SULCAT
			aPNEUSFIM[nPosPneu][__BANDA__]   := TQS->TQS_BANDAA
			aPNEUSFIM[nPosPneu][__DOT__]     := TQS->TQS_DOT
			aPNEUSFIM[nPosPneu][__MOTIVO__]  := Space(Len(aPNEUSFIM[nPosPneu][__MOTIVO__]))
			aPNEUSFIM[nPosPneu][__CCUSTO__]  := ST9->T9_CCUSTO
			aPNEUSFIM[nPosPneu][__CENTRAB__] := ST9->T9_CENTRAB

			aDel( aShape, nShape )
			aSize( aShape, Len( aShape ) - 1 )

			oPanel:DeleteItem(nIdPneu)
			oPanel:DeleteItem(nIdTxt)

			//Se o pneu nao estava na estrutura eh necessario preencher informacoes sobre Almoxarifado, Lote, SubLote,Localizacao, Data Validade
			If aSCAN(aPNEUSINI,{|aArray| aArray[__CODBEM__] == cCodPneu}) == 0
			   NGIFDBSEEK("ST9",cCodPneu,1)
			   If AllTrim(GetMV("MV_NGMNTES")) == 'S' .And. !Empty(st9->t9_codesto) .And. ;
                  AllTrim(GetMV("MV_RASTRO")) == 'S' .And. AllTrim(GetMV("MV_LOCALIZ")) == 'S' .And. ;
                  NGSEEK('SB1',ST9->T9_CODESTO,1,"B1_RASTRO") = "S"
                  MNTA231LL(cCodPneu,nPosPneu)
               EndIf
			EndIf
		EndIf
	EndIf
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NGFILT232 ³Autor ³ Vitor Emanuel Batista ³ Data ³05/08/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Faz valicoes para a consulta generica NGPNEU                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA232                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGFILT232()

	If Type("cPrograma") = "C" .And. cPrograma == "MNTA232"
		//Se pneu estava ma estrutura mas foi retirado
		If aSCAN(aPNEUSINI,{|aArray| aArray[__CODBEM__] == ST9->T9_CODBEM}) > 0 .And. ;
			aSCAN(aPNEUSFIM,{|aArray| aArray[__CODBEM__] == ST9->T9_CODBEM}) == 0 .And.;
			aSCAN(aRodizio,{|aArray| aArray[1] == ST9->T9_CODBEM }) == 0
			Return .T.
		ElseIf ST9->T9_ESTRUTU != 'N' .Or. ST9->T9_CODFAMI <> cFilFami .Or. ST9->T9_SITBEM $ "I/T" .Or. ;
				aSCAN(aPNEUSFIM,{|aArray| aArray[__CODBEM__] == ST9->T9_CODBEM}) > 0 .Or. !NGFILT231() .Or.;
				aSCAN(aRodizio,{|aArray| aArray[1] == ST9->T9_CODBEM }) > 0
			Return .F.
		EndIf
	EndIf

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³DetalhePneu³Autor ³ Vitor Emanuel Batista ³ Data ³13/08/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Mostra detalhe do pneu selecionado no clique da direita     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function DetalhePneu()
	Local oDlg

	If nFocus == Nil
		Return
	EndIf

	DEFINE MsDIALOG oDlg TITLE STR0074 From 30,20 To 34.5,80 COLOR CLR_BLACK,CLR_WHITE //"Composicao do rodado do esquema"
		@0.2,0.5 SAY STR0075	+ Alltrim(aShape[nFocus][__CODPNEU__])	+'  -  '+ NGSEEK("ST9",aShape[nFocus][__CODPNEU__],1,"ST9->T9_NOME")	Of oDlg //"Rodado.........: "
		@0.9,0.5 SAY STR0076	+ Alltrim(aShape[nFocus][7][1])			+'  -  '+ NGSEEK("ST6",aShape[nFocus][7][1],1,"ST6->T6_NOME")				Of oDlg //"Família...........: "
		@1.6,0.5 SAY STR0077	+ Alltrim(aShape[nFocus][7][2])			+'  -  '+ NGSEEK("TPS",aShape[nFocus][7][2],1,"TPS->TPS_NOME")			Of oDlg //"Localização..: "
	ACTIVATE MsDIALOG oDlg Centered

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA232FIM ³Autor ³ Vitor Emanuel Batista ³ Data ³14/08/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consistencia Final para dados serem gravados                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA231/MNTA232                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTA232FIM()
	Local nX, nPos, nCountSTZ
	Local aARRAYSTC := {}
	Local cHRTROCL
	Local cQuery, cQryAlias
	Local lPneuNovo := .F.
	Local lAlterou  := .F.
	Local aArea     := GetArea()
	//Local cFORMABE  := TQ0->TQ0_DESENH+Space(Len(STC->TC_CODBEM)-Len(TQ0->TQ0_DESENH))

	Private lEfetLanc := .T.

	If !Eval(bVldCabec)
		Return .F.
	EndIf

	If !lFinalizaOs
		If lTEMCONT .And. (nPOSCONT > 0 .Or. fCheckCont(1) )
			If !(MNTA231VCO(If(lPai,cPaiEst,cBemPai),nPOSCONT,1) .And. MNTA231HIS(nPOSCONT,cHORALE1,1,.T.,If(lPai,cPaiEst,cBemPai)))
				Return .F.
			EndIf
		EndIf
		If lTEMCON2 .And. (nPOSCON2 > 0 .Or. fCheckCont(2))
			If!(MNTA231VCO(cBemPai,nPOSCON2,2) .And. MNTA231HIS(nPOSCON2,cHORALE2,2,.T.,cBemPai))
				Return .F.
			EndIf
		EndIf
	EndIf

	//Verifica se ha pneus na Area de Transferencia
	nPos := aScan(aRodizio,{|aArray| !Empty(aArray[1]) })
	If nPos > 0
		MsgStop(STR0078,STR0062) //"Ainda existem pneus na Área de Transferência."##"NÃO CONFORMIDADE"
		Return .F.
	EndIf

	dbSelectArea("STJ")
	dbSetOrder(1)
	dbSeek(xFilial("STJ")+cNumOS+cNumPL)

	If !lCanibal
		dbSelectArea("STC")
		dbSetOrder( 01 )
		If dbSeek(xFilial("STC")+cCodFami)
			While !Eof() .And. STC->TC_FILIAL == xFilial( "STC" ) .And. AllTrim( STC->TC_CODBEM ) == AllTrim( cCodFami )
                If STC->TC_TIPOEST == 'F' .And. STC->TC_TIPMOD = cTipMod
					Aadd(aARRAYSTC,{STC->TC_LOCALIZ,STC->TC_OBRIGAT})
				EndIf
				dbskip()
			EndDo
		EndIf

		//Valida se todos os pneus obrigatorios foram preenchidos
		For nX := 1 to Len(aPNEUSFIM)
			nPos := ASCAN(aARRAYSTC,{|aArray| aArray[1] == aPNEUSFIM[nX][__LOCALIZ__]})
			If nPos > 0
				If Empty(aPNEUSFIM[nX][__CODBEM__]) .And. aARRAYSTC[nPos][2] = 'S'
					MsgInfo(STR0079+Trim(aARRAYSTC[nPos][1]),STR0062) //"Não foi informado rodado para a localização "##"NÃO CONFORMIDADE"
					Return .F.
				EndIf
			EndIf
		Next nX

		//Hora da entrada para o comp que trocou de localizacao
		cHRTROCL := If(Alltrim(cHORALE1) = ":",cHRTIME1M,MTOH(HTOM(SubStr(cHORALE1,1,5))+1))
		If cHRTROCL = "24:00"
			cHRTROCL := "00:00"
		EndIf
		//Data da entrada para o comp que trocou de localizacao
		dDTROCLO := If(Alltrim(cHRTROCL) = "00:00",dDTDATEM+1,dDTDATEM)
		//Hora para o componente que saiu ou entrou na estrutura
		cHORAESA := If(Alltrim(cHORALE1) = ":",cHRTIME,Substr(cHORALE1,1,5))

		//Le a estrutura final
		For nX := 1 To Len(aPNEUSFIM)

			If !Empty(aPNEUSFIM[nX][__CODBEM__])
				nPos := ASCAN(aPNEUSINI,{|x| x[__CODBEM__] == aPNEUSFIM[nX][__CODBEM__]})
				If nPos > 0 //Componente ja existente na estrutura

					If aPNEUSINI[nPos][__LOCALIZ__] <> aPNEUSFIM[nX][__LOCALIZ__] ///Troco de Localizacao

						//Consiste a movimentacao do componente valida para a saida da localizacao inicial
						If !NGCONSTZ(aPNEUSFIM[nX][__CODBEM__],dDTDATEM,cHORAESA, ,aPNEUSINI[nPos][__LOCALIZ__])
							Return .F.
						EndIf

						//Consiste a movimentacao do componente valida para a entrada da localizacao final
						If !NGCONSTZ(aPNEUSFIM[nX][__CODBEM__],dDTROCLO,cHRTROCL,"E",aPNEUSFIM[nX][__LOCALIZ__])
							Return .F.
						EndIf
					EndIf
				Else //Componente novo adicionado na estrutura
					lPneuNovo := .T. //Indica que foi adicionado um pneu
					//Consiste a movimentacao do componente valida para a entrada na estrutura
					If !NGCONSTZ(aPNEUSFIM[nX][__CODBEM__],dDTDATEM,cHORAESA,"E",aPNEUSFIM[nX][__LOCALIZ__])
						Return .F.
					EndIf

				EndIf

				If aSCAN(aPNEUSINI,{|aArray| aArray[__CODBEM__] == aPNEUSFIM[nX][__CODBEM__]}) == 0 .And. !Empty(dDTDATEM) // .And. cHORALE1
					cQryAlias := GetNextAlias()
					cQuery := "SELECT * FROM " +RetSqlName( "STZ" )
					cQuery += " WHERE TZ_CODBEM = '" + NGRETTXT(aPNEUSFIM[nX][__CODBEM__]) + "' AND "
					cQuery += " (TZ_DATAMOV || TZ_HORAENT >= '" + DtoS(dDTDATEM) + cHORALE1 + "' "
					cQuery += "  Or TZ_DATASAI || TZ_HORASAI >= '" + DtoS(dDTDATEM) + cHORALE1 + "' )"
					cQuery += " AND D_E_L_E_T_ = ''
					cQuery := ChangeQuery(cQuery)
					dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cQryAlias, .F., .T.)

					dbSelectArea( cQryAlias )
					dbGoTop()
					While !Eof()
						MsgStop(STR0112)  //"Não é possível efetuar aplicação deste pneu em uma data anterior à última saída de uma estrutura."
						(cQryAlias)->(DbCloseArea())
						Return .F.
					End
				EndIf


			Else
				nPos := ASCAN(aPNEUSINI,{|x| x[__LOCALIZ__] == aPNEUSFIM[nX][__LOCALIZ__]})
				If !Empty(aPNEUSINI[nX][__CODBEM__])
					lPneuNovo := .T. //Indica que foi retirado um pneu
				EndIf
			EndIf

		Next nX

		//Le a estrutura inicial
		For nX := 1 To Len(aPNEUSINI)
			If !Empty(aPNEUSINI[nX][__CODBEM__])
				nPos := ASCAN(aPNEUSFIM,{|x| x[__CODBEM__] == aPNEUSINI[nX][__CODBEM__]})
				If nPos = 0 //Componente que saiu da estrutura inicial
					//Consiste a movimentacao do componente valida para a saida
                    If !NGCONSTZ(aPNEUSINI[nX][__CODBEM__],dDTDATEM,cHORAESA, ,aPNEUSINI[nX][__LOCALIZ__])
						Return .F.
					EndIf
				EndIf
			EndIf
		Next nX

        //Le a estrutura final e separa o novo componente e verifica e esta em outro estrutura
        For nX := 1 To Len(aPNEUSFIM)
           If !Empty(aPNEUSFIM[nX][__CODBEM__])
           	If !ConsisPneu(aPNEUSFIM[nX][__CODBEM__],aPNEUSFIM[nX][__LOCALIZ__],.T.)
           		Return .F.
           	EndIf
				lEfetLanc := .F.
              nPosN := ASCAN(aPNEUSINI,{|x| x[__CODBEM__] == aPNEUSFIM[nX][__CODBEM__]})
              If nPosN = 0
                 If NGIFDBSEEK("STC",aPNEUSFIM[nX][__CODBEM__],3)

                   /*
                    MsgInfo(STR0094+Chr(13)+Chr(13);
                          +STR0095+" "+STC->TC_CODBEM+Chr(13);   // Rodado
                          +STR0098+" "+aPNEUSFIM[nX][__CODBEM__]+Chr(13);   // Rodado
                          +STR0096+" "+Str(aPNEUSFIM[nX,__EIXO__],2)+Chr(13); // Eixo
                          +STR0097+" "+aPNEUSFIM[nX][__LOCALIZ__],;          // Localizacao
                           STR0062)
                  */

               NGIFDBSEEK("TQS",aPNEUSFIM[nX,__CODBEM__],1)
               MsgInfo(STR0099+Chr(13)+Chr(13)+;
                       STR0100+" "+STR0101+Chr(13)+;
                       STR0095+" "+STC->TC_CODBEM+Chr(13)+;
                       STR0098+" "+aPNEUSFIM[nX,__CODBEM__]+Chr(13)+;
                       STR0096+" "+TQS->TQS_EIXO+Chr(13)+;
                       STR0097+" "+TQS->TQS_POSIC+Chr(13)+Chr(13)+;
                       STR0100+" "+STR0102+Chr(13)+;
                       STR0095+" "+cBEM+Chr(13)+;
                       STR0098+" "+aPNEUSFIM[nX,__CODBEM__]+Chr(13)+;
                       STR0096+" "+Str(aPNEUSFIM[nX,__EIXO__],2)+Chr(13)+;
                       STR0097+" "+aPNEUSFIM[nX,__LOCALIZ__],STR0062)
                   Return .F.
                 EndIf
              EndIf
           EndIf
        Next nX

		If !lPneuNovo .And. lDisponi

			//Verifica se nesta O.S ja foram colocados ou retirados pneus na estrutura,
			//permitindo assim fazer somente rodizio.
			cQryAlias := GetNextAlias()
			cQuery := " SELECT COUNT(*) AS COUNT FROM "+RetSqlName("STZ")
			cQuery += " WHERE TZ_ORDEM||TZ_PLANO = "+ValToSql(cNumOS+cNumPL)
			cQuery += "   AND D_E_L_E_T_ = ''"
			cQuery := ChangeQuery(cQuery)
			dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cQryAlias, .F., .T.)
			nCountSTZ := (cQryAlias)->COUNT
			(cQryAlias)->(dbCloseArea())

			If nCountSTZ == 0
				MsgStop(STR0080,STR0062) //"Para serviço do tipo Movimentação, deverá ser retirado/adicionado pelo menos um pneu da estrutura."##"NÃO CONFORMIDADE"
				RestArea(aArea)
				Return .F.
			EndIf
		EndIf
	EndIf

	//Verifica se houve alteracoes na estrutura
	For nX := 1 to Len(aPNEUSINI)
		nPos := aScan(aPNEUSFIM,{|aArray| aArray[__CODBEM__] == aPNEUSINI[nX][__CODBEM__]})
		If nPos == 0
			lAlterou := .T.
			Exit
		Else
			If aPNEUSINI[nX][__LOCALIZ__] <> aPNEUSFIM[nPos][__LOCALIZ__]
				lAlterou := .T.
				Exit
			EndIf
		EndIf
	Next nX

	If !lAlterou
		MsgStop(STR0081,STR0062) //"Não foram feitas alterações na estrutura."##"NÃO CONFORMIDADE"
		RestArea(aArea)
		Return .F.
	EndIf

	RestArea(aArea)
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA232RET ³Autor ³ Vitor Emanuel Batista ³ Data ³14/08/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava alteracoes feitas na estrutura                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA232                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTA232RET()
	Local nX, xy, yx, yk, m, xk, ny
	Local lAlterou  := .F.
	Local cBEMPEST
	Local nPOSSTZ := 0

	Private nTroLoc := 7   //Tamanho do aARTROLOC
	Private cHORALE1 := If(AllTrim(cHORALE1)==":",Substr(Time(),1,5),cHORALE1)
	Private cHORALE2 := If(AllTrim(cHORALE2)==":",Substr(Time(),1,5),cHORALE2)
	Private lLanRRet := NGHISTRETR(cBemPai,dDTDATEM,cHORALE1,1,xFilial("STP"))

	//Atualiza contador 1
	If lTEMCONT .And. nPOSCONT > 0
	   NGTRETCON(If(lPai,cPaiEst,cBemPai),dDTDATEM,nPOSCONT,cHORALE1,1,,.T.)

	   nPOSSTZ := nPOSCONT

	   //Atribui o acumulado do pai(STZ)
	   If lPai
		   DbSelectArea("ST9")
		   DbSetOrder(1)
		   If DbSeek(xFilial("ST9")+cBemPai)
		       nPOSSTZ := ST9->T9_POSCONT
		   EndIf
	   EndIf

	EndIf

	//Atualiza contador 2
	If lTEMCON2 .And. nPOSCON2 > 0
	   NGTRETCON(cBemPai,dDTDATEM,nPOSCON2,cHORALE2,2,,.T.)
	EndIf

	//Verifica se houve alteracoes na estrutura
	For nX := 1 to Len(aPNEUSINI)
		nPos := aScan(aPNEUSFIM,{|aArray| aArray[__CODBEM__] == aPNEUSINI[nX][__CODBEM__]})
		If nPos == 0
			lAlterou := .T.
			Exit
		Else
			If aPNEUSINI[nX][__LOCALIZ__] <> aPNEUSFIM[nPos][__LOCALIZ__]
				lAlterou := .T.
				Exit
			EndIf
		EndIf
	Next nX

	//Se nao houve alteracoes, retorna
	If !lAlterou
		Return
	EndIf


	//Retorna o bem pai de toda a estrutura
	cBEMPEST := NGBEMPAI(cBemPai,dDTDATEM,cHORALE1)
	cBEMPEST := If(Empty(cBEMPEST),cBemPai,cBEMPEST)

	//Alimenta o arquivo temporario com os componentes que fazem parte da
	//estrutura do bem pai antes do Rodizio
	dbSelectArea("ST9")
	nREGST998 := Recno()
	cCUSTOB   := NGSEEK('ST9',cBemPai,1,'ST9->T9_CCUSTO')
	cCENTRAB  := NGSEEK('ST9',cBemPai,1,'ST9->T9_CENTRAB')
	M98ARQTRB("TRBY",cBEMPEST,.T.)

	dbSelectArea("ST9")
	DbGoto(nREGST998)

	aBENSSAIDA := {}
	aBENSENTRA := {}

	// verifica os rodados deletados e troca de localiza‡ao
	aARDELSTC := {}
	aARTROLOC := {}
	For xy := 1 To Len(aPNEUSINI)
		If !Empty(aPNEUSINI[xy][__CODBEM__])
			nPOS3 := ASCAN(aPNEUSFIM,{|x| x[__CODBEM__] == aPNEUSINI[xy][__CODBEM__]})

			//Deletado da Estrutura
			If nPOS3 = 0
				aAdd(aARDELSTC,aPNEUSINI[xy])
			Else //Troca de Localizacao
				If aPNEUSINI[xy][__LOCALIZ__] <> aPNEUSFIM[nPOS3][__LOCALIZ__]
					nPOS4 := ASCAN(aBEMLOC,{|x| x[2] == aPNEUSINI[xy][__CODBEM__]})
					//Se houver modificacoes no tamanho nesta array, devera ser alterada a variavel nTroLoc
					aAdd(aARTROLOC,{	aPNEUSINI[xy][__CODBEM__],;
											aPNEUSFIM[nPOS3][__LOCALIZ__],;
											aPNEUSINI[xy][__LOCALIZ__],;
											aPNEUSFIM[xy][__MOTIVO__],;
											cBemPai,; //aARRAYINI[xy][5],;
											aPNEUSINI[xy][__USUARIO__],;
											aPNEUSFIM[nPOS3][__USUARIO__]})

					If ExistBlock("MNTA2314")
						U_MNTA2314(xy)
					EndIf
				EndIf
			EndIf


		EndIf
	Next xy

	// deleta os rodados do STC e baixa do STZ que sairam da estrutura
	For yx := 1 To Len(aARDELSTC)
		cBEMPCOM := cBemPai //aARDELSTC[yx][5] //If(Empty(aARDELSTC[yx][5]),cBEM,aARDELSTC[yx,5])
		dbSelectArea("STC")
		dbSetOrder(1)
		If dbSeek(xFilial("STC")+cBEMPCOM+aARDELSTC[yx][__CODBEM__])
			dbSelectArea("STZ")
			dbSetOrder(1)
			If dbSeek(xFilial("STZ")+aARDELSTC[yx][__CODBEM__]+'E')
				While !Eof() .And. STZ->TZ_FILIAL == xFilial('STZ') .And. STZ->TZ_CODBEM == aARDELSTC[yx][__CODBEM__] .And. STZ->TZ_TIPOMOV = 'E'
					If Empty(STZ->TZ_DATASAI)
						nPOS4 := ASCAN(aBEMLOC,{|x| x[2] == aARDELSTC[yx][__CODBEM__]})
						RecLock("STZ",.F.)
						STZ->TZ_TIPOMOV := 'S'
						STZ->TZ_DATASAI := dDTDATEM
						STZ->TZ_HORASAI := If(Alltrim(cHORALE1) = ":",cHRTIME,cHORALE1)
						STZ->TZ_CONTSAI := nPOSSTZ
						STZ->TZ_CAUSA   := aARDELSTC[yx][__MOTIVO__]
						STZ->TZ_ORDEM   := cNumOS
						STZ->TZ_PLANO   := cNumPL
						If lTZUser
							STZ->TZ_USUARIO := aARDELSTC[yx][__USUARIO__]
						EndIf

						STZ->(MsUnLock())

						aAdd(aBENSSAIDA,{STZ->TZ_CODBEM,STZ->(Recno())})

						dbSelectArea("ST9")
						dbSetOrder(1)
						If dbSeek(xFilial("ST9")+aARDELSTC[yx][__CODBEM__])
							RecLock("ST9",.F.)
							ST9->T9_ESTRUTU := "N"
							ST9->(MsUnLock())
						EndIf

						If ExistBlock("MNTA2315")
							U_MNTA2315("D",yx)
						EndIf

						Exit
					EndIf
					Dbskip()
				End
			EndIf
			Reclock("STC",.F.)
			Dbdelete()
			STC->(MsUnlock())
		Else
			ShowHelpDlg(STR0113,{STR0114,STR0115,STR0116},5,; //"Aviso" ##"Não foi possivel atualizar a tabela:" ## "Hist. de Estrutura (STZ)" ## " e atualizar o campo T9_ESTRUTU"
				{STR0117 + aARDELSTC[yx][__CODBEM__] + STR0118,STR0117 + cBemPai + STR0119},5) //"Analisar se o bem " ## " esta na estrutura" ## "é pai da estrutura"
			ConOut(Replicate("*",100))
			ConOut(STR0120) //"Erro na atualização da estrutura"
			ConOut(STR0127 + cBEMPCOM) //"Bem Pai...........: "
			ConOut(STR0128 + aARDELSTC[yx][__CODBEM__]) //"Componente........: "
			ConOut(STR0129 + DtoS(dDTDATEM)) //"Data de saida.....: "
			ConOut(STR0130 + If(Alltrim(cHORALE1) = ":",cHRTIME,cHORALE1)) //"Horario de saida..: "
			ConOut(STR0131 + aARDELSTC[yx][__MOTIVO__]) //"Causa.............: "
			ConOut(Replicate("*",100))
		EndIf

		dbSelectArea("ST9")
		dbSetOrder(1)
		If dbSeek(xFilial("ST9")+aARDELSTC[yx][__CODBEM__])
			If ST9->T9_MOVIBEM = "S" .And. (ST9->T9_CCUSTO <> aARDELSTC[yx][__CCUSTO__] .Or. ST9->T9_CENTRAB <> aARDELSTC[yx][__CENTRAB__])
				RecLock("ST9",.F.)
				ST9->T9_CCUSTO  := aARDELSTC[yx][__CCUSTO__]
				ST9->T9_CENTRAB := aARDELSTC[yx][__CENTRAB__]
				ST9->(MsUnLock())

				//Atualiza o centro de custo no ativo fixo
				If !NGATUATF( ST9->T9_CODIMOB,ST9->T9_CCUSTO ) //Se não foi atualizado o Centro de Custo do bem via SIGAATF
					RecLock( "ST9",.F. )
					ST9->T9_CCUSTO  := aARDELSTC[yx][__CCUSTO__] //Centro de Custo
					ST9->T9_CENTRAB := aARDELSTC[yx][__CENTRAB__] //Centro de Trabalho
					MsUnLock( "ST9" )
				EndIf

				dbSelectArea("TPN")
				dbSetOrder(1)
				RecLock("TPN",.T.)
				TPN->TPN_FILIAL := xFilial("TPN")
				TPN->TPN_CODBEM := aARDELSTC[yx][__CODBEM__]
				TPN->TPN_DTINIC := dDTDATEM
				TPN->TPN_HRINIC := If(Alltrim(cHORALE1) = ":",cHRTIME,cHORALE1)
				TPN->TPN_CCUSTO := aARDELSTC[yx][__CCUSTO__]
				TPN->TPN_CTRAB  := aARDELSTC[yx][__CENTRAB__]
				TPN->TPN_UTILIZ := "U"
				TPN->TPN_POSCON := nPOSCONT
				TPN->TPN_POSCO2 := nPOSCON2
				TPN->(MsUnLock())

				//Funcao de integracao com o PIMS atraves do EAI
				If SuperGetMV("MV_PIMSINT",.F.,.F.) .And. FindFunction("NGIntPIMS")
					NGIntPIMS("TPN",TPN->(RecNo()),3)
				EndIf

				//----------------------------------------------------
				// Integração via mensagem única do cadastro de Bem
				//----------------------------------------------------
				If FindFunction("MN080INTMB") .And. MN080INTMB(ST9->T9_CODFAMI)

					DbSelectArea( "ST9" )

					// Define array private que será usado dentro da integração
					aParamMensUn    := Array( 4 )
					aParamMensUn[1] := Recno() // Indica numero do registro
					aParamMensUn[2] := 4       // Indica tipo de operação que esta invocando a mensagem unica
					aParamMensUn[3] := .F.     // Indica que se deve recuperar dados da memória
					aParamMensUn[4] := 1       // Indica se deve inativar o bem (1 ativo,2 - inativo)

					lMuEquip := .F.
					bBlock := { || FWIntegDef( "MNTA080",EAI_MESSAGE_BUSINESS,TRANS_SEND,Nil ) }

					If Type( "oMainWnd" ) == "O"
						MsgRun( "Aguarde integração com backoffice...","Equipment",bBlock )
					Else
						Eval( bBlock )
					EndIf

				EndIf

			EndIf
		EndIf
	Next yx

	// baixa do STZ os compomente que trocam de localiza‡ao
	For yk := 1 To Len(aARTROLOC)
		dbSelectArea("STZ")
		dbSetOrder(1)
		If dbSeek(xFilial("STZ")+aARTROLOC[yk][1]+'E')
			While !Eof() .And. STZ->TZ_FILIAL == xFilial('STZ') .And. STZ->TZ_CODBEM == aARTROLOC[yk][1] .And. STZ->TZ_TIPOMOV = 'E'
				If Empty(STZ->TZ_DATASAI) .And. STZ->TZ_LOCALIZ = aARTROLOC[yk][3]
					RecLock("STZ",.F.)
					STZ->TZ_TIPOMOV := 'S'
					STZ->TZ_DATASAI := dDTDATEM
					STZ->TZ_CONTSAI := nPOSSTZ
					STZ->TZ_HORASAI := If(Alltrim(cHORALE1) = ":",cHRTIME,cHORALE1)
					STZ->TZ_CAUSA   := aARTROLOC[yk][4]
					STZ->TZ_ORDEM   := cNumOS
					STZ->TZ_PLANO   := cNumPL
					If lTZUser
						STZ->TZ_USUARIO := aARTROLOC[yk][7]
					EndIf
					STZ->(MsUnLock())

					If ExistBlock("MNTA2315")
						U_MNTA2315("S",yk)
					EndIf
					aAdd(aBENSSAIDA,{STZ->TZ_CODBEM,STZ->(Recno())})

					Exit
				EndIf
				dbSkip()
			End
		Else
			ShowHelpDlg(STR0113,{STR0114,STR0115},5,; //"Aviso" ## "Não foi possivel atualizar a tabela:" ## "Hist. de Estrutura (STZ)"
				{STR0117+ aARTROLOC[yk][1] + STR0118},5) //"Analisar se o bem " ## " esta na estrutura"
			ConOut(Replicate("*",100))
			ConOut(STR0120) //"Erro na atualização da estrutura"
			ConOut(STR0121 + aARTROLOC[yk][1]) //"Componente..............: "
			ConOut(STR0123) //"De Entrada(TZ_TIPOMOV)..: E"
			ConOut(STR0124 + DtoS(dDTDATEM)) //"Data de saida...........: "
			ConOut(STR0125 + If(Alltrim(cHORALE1) = ":",cHRTIME,cHORALE1)) //"Horario de saida........: "
			ConOut(STR0126+ aARTROLOC[yk][4]) //"Causa...................: "
			ConOut(Replicate("*",100))
		EndIf

		dbSelectArea("STC")
		dbSetOrder(1)
		If dbSeek(xFilial("STC")+aARTROLOC[yk][5]+aARTROLOC[yk][1])
			RecLock("STC",.F.)
			Dbdelete()
			STC->(MsUnLock())
		EndIf
	Next yk

	// Atualiza a estrutura STC com os componentes novos
	For m := 1 to Len(aPNEUSFIM)
		If !Empty(aPNEUSFIM[m][__CODBEM__])
			cBEMPCOM := cBemPai //If(Empty(aARRAYTRB[m,5]),cBEM,aARRAYTRB[m,5])
			dbSelectArea("STC")
			dbSetOrder(1)
			If !dbSeek(xFilial("STC")+cBEMPCOM+aPNEUSFIM[m][__CODBEM__])
				Reclock("STC",.T.)
				STC->TC_FILIAL  := xFilial("STC")
				STC->TC_CODBEM  := cBEMPCOM
				STC->TC_COMPONE := aPNEUSFIM[m][__CODBEM__]
				STC->TC_LOCALIZ := aPNEUSFIM[m][__LOCALIZ__]
				STC->TC_TIPOEST := 'B'
				STC->TC_DATAINI := dDTDATEM
				STC->TC_TIPMOD  := cTipMod
				STC->(MsUnlock())

				dbSelectArea("ST9")
				dbSetOrder(1)
				If dbSeek(xFilial("ST9")+aPNEUSFIM[m][__CODBEM__])
					//Atualiza campo T9_ESTRUTU, indicando o pneu como aplicado
					RecLock("ST9",.F.)
					ST9->T9_ESTRUTU := "S"
					MsUnLock("ST9")
					If ST9->T9_MOVIBEM = "S" .And. (ST9->T9_CCUSTO <> cCUSTOB .Or. ST9->T9_CENTRAB <> cCENTRAB)
						RecLock("ST9",.F.)
						ST9->T9_CCUSTO  := cCUSTOB
						ST9->T9_CENTRAB := cCENTRAB
						ST9->T9_CALENDA := cCALENB
						ST9->T9_STATUS  := AllTrim(cNGSTAPL)
						ST9->(MsUnLock())

						//Atualiza o centro de custo no ativo fixo
						If !NGATUATF( ST9->T9_CODIMOB,ST9->T9_CCUSTO ) //Se não foi atualizado o Centro de Custo do bem via SIGAATF
							RecLock( "ST9",.F. )
							ST9->T9_CCUSTO  := cCUSTOB //Centro de Custo
							ST9->T9_CENTRAB := cCENTRAB //Centro de Trabalho
							ST9->T9_CALENDA := cCALENB //Calendário
							ST9->T9_STATUS  := AllTrim( cNGSTAPL ) //Status do Bem
							MsUnLock( "ST9" )
						EndIf

						dbSelectArea("TPN")
						dbSetOrder(1)
						If !dbSeek(xFilial("TPN")+aPNEUSFIM[m][__CODBEM__]+DTOS(dDTDATEM)+If(Alltrim(cHORALE1) = ":",cHRTIME,cHORALE1))
							RecLock("TPN",.T.)
							TPN->TPN_FILIAL := xFilial("TPN")
							TPN->TPN_CODBEM := aPNEUSFIM[m][__CODBEM__]
							TPN->TPN_DTINIC := dDTDATEM
							TPN->TPN_HRINIC := If(Alltrim(cHORALE1) = ":",cHRTIME,cHORALE1)
							TPN->TPN_CCUSTO := cCUSTOB
							TPN->TPN_CTRAB  := cCENTRAB
							TPN->TPN_UTILIZ := "U"
							TPN->TPN_POSCON := nPOSCONT
							TPN->TPN_POSCO2 := nPOSCON2
							TPN->(MsUnLock())

							//Funcao de integracao com o PIMS atraves do EAI
							If SuperGetMV("MV_PIMSINT",.F.,.F.) .And. FindFunction("NGIntPIMS")
								NGIntPIMS("TPN",TPN->(RecNo()),3)
							EndIf

							//----------------------------------------------------
							// Integração via mensagem única do cadastro de Bem
							//----------------------------------------------------
							If FindFunction("MN080INTMB") .And. MN080INTMB(ST9->T9_CODFAMI)

								DbSelectArea( "ST9" )

								// Define array private que será usado dentro da integração
								aParamMensUn    := Array( 4 )
								aParamMensUn[1] := Recno() // Indica numero do registro
								aParamMensUn[2] := 4       // Indica tipo de operação que esta invocando a mensagem unica
								aParamMensUn[3] := .F.     // Indica que se deve recuperar dados da memória
								aParamMensUn[4] := 1       // Indica se deve inativar o bem (1 ativo,2 - inativo)

								lMuEquip := .F.
								bBlock := { || FWIntegDef( "MNTA080",EAI_MESSAGE_BUSINESS,TRANS_SEND,Nil ) }

								If Type( "oMainWnd" ) == "O"
									MsgRun( "Aguarde integração com backoffice...","Equipment",bBlock )
								Else
									Eval( bBlock )
								EndIf

							EndIf

						EndIf
					EndIf
				EndIf

				cTEMCONT := ST9->T9_TEMCONT
				dbSelectArea("ST9")
				nREGST9 := Recno()
				dbSelectArea("ST9")
				dbSetOrder(1)
				dbSeek(xFilial("ST9")+cBemPai)
				cTEMCPAI := ST9->T9_TEMCONT
				Dbgoto(nREGST9)

				dbSelectArea("STZ")
                If !Dbseek(XFILIAL("STZ")+aPNEUSFIM[m][__CODBEM__]+'E')
                   RecLock("STZ",.T.)
                   STZ->TZ_FILIAL  := xFilial('STZ')
                   STZ->TZ_CODBEM  := aPNEUSFIM[m][__CODBEM__]
                   STZ->TZ_BEMPAI  := cBEMPCOM
                   STZ->TZ_TIPOMOV := 'E'

                   nPOSX := ASCAN(aPNEUSINI,{|x| x[__CODBEM__] == aPNEUSFIM[m][__CODBEM__]})
                   If nPOSX > 0 //Componente que trocou de localizacao
                       If aPNEUSFIM[m][__LOCALIZ__] <> aPNEUSINI[nPOSX][__LOCALIZ__]
                           STZ->TZ_HORAENT := If(Alltrim(cHORALE1) = ":",cHRTIME1M,MTOH(HTOM(SubStr(cHORALE1,1,5))+1))
                           If STZ->TZ_HORAENT = "24:00"
                               STZ->TZ_HORAENT := "00:00"
                           EndIf
                           If STZ->TZ_HORAENT = "00:00"
                               STZ->TZ_DATAMOV := dDTDATEM + 1

                               dbSelectArea("STC")
                               Reclock("STC",.F.)
                               STC->TC_DATAINI := STZ->TZ_DATAMOV
                               STC->(MsUnlock())
                           Else
                               STZ->TZ_DATAMOV := dDTDATEM
                           EndIf
                       EndIf
                   Else
                       STZ->TZ_HORAENT := If(Alltrim(cHORALE1) = ":",cHRTIME,cHORALE1)
                       STZ->TZ_DATAMOV := dDTDATEM
                   EndIf

                   STZ->TZ_POSCONT := nPOSSTZ
                   STZ->TZ_LOCALIZ := aPNEUSFIM[m][__LOCALIZ__]
                   STZ->TZ_TEMCONT := cTEMCONT
                   STZ->TZ_TEMCPAI := cTEMCPAI
                   //Verificar se o bem tem 1º contador
                   If cTEMCONT <> "N"
                   	STZ->TZ_HORACO1 := cHORALE1
                   EndIf
                   //Verificar se o bem tem 2º contador
                   If NGIFDBSEEK('TPE',aPNEUSFIM[m][__CODBEM__],1)
                   	STZ->TZ_HORACO2 := cHORALE2
                   EndIf
                   STZ->TZ_ORDEM   := cNumOS
                   STZ->TZ_PLANO   := cNumPL
                   If lTZUser
                       STZ->TZ_USUARIO := aPNEUSFIM[m][__USUARIO__]
                   EndIf

                   dbSelectArea("STZ")
                   STZ->(MsUnLock())
                EndIf
				If ExistBlock("MNTA2315")
					U_MNTA2315("T",m)
				EndIf
				Aadd(aBENSENTRA,{STZ->TZ_CODBEM,STZ->(Recno())})
			Else
				If STC->TC_LOCALIZ <> aPNEUSFIM[m][__LOCALIZ__]
					Reclock("STC",.F.)
					STC->TC_LOCALIZ := aPNEUSFIM[m][__LOCALIZ__]
					STC->(MsUnlock())
				EndIf
			EndIf
				/*
				Else
					MsgInfo(STR0135 + aPNEUSFIM[m][__CODBEM__]) //"Não foi possivel adicionar o novo componente : "
					ConOut(Replicate("*",100))
					ConOut(STR0136 + aPNEUSFIM[m][__CODBEM__]) //"Não foi possivel adicionar o novo componente : "
					ConOut(Replicate("*",100))
					*/
		EndIf
	Next m

	// Atualiza STZ com os rodados com nova localizacao
	For xk := 1 To Len(aARTROLOC)
		cBEMPCOM := If(Empty(aARTROLOC[xk][5]),cBEM,aARTROLOC[xk][5])
		dbSelectArea("ST9")
		dbSetOrder(1)
		nREGST9 := Recno()
		dbSeek(xFilial("ST9")+aARTROLOC[xk][1])
		cTEMCONT := ST9->T9_TEMCONT
		dbSeek(xFilial("ST9")+cBEMPCOM)
		cTEMCPAI := ST9->T9_TEMCONT
		dbGoTo(nREGST9)

		dbSelectArea("STZ")
		dbSetOrder(1)
		If !dbSeek(xFilial("STZ")+aARTROLOC[xk][1]+'E')
			RecLock("STZ",.T.)
			STZ->TZ_FILIAL  := xFilial('STZ')
			STZ->TZ_CODBEM  := aARTROLOC[xk][1]
			STZ->TZ_BEMPAI  := cBEMPCOM
			STZ->TZ_TIPOMOV := 'E'
			STZ->TZ_POSCONT := nPOSSTZ
			STZ->TZ_LOCALIZ := aARTROLOC[xk][2]
			STZ->TZ_HORAENT := If(Alltrim(cHORALE1) = ":",cHRTIME1M,MTOH(HTOM(SubStr(cHORALE1,1,5))+1))
			If STZ->TZ_HORAENT = "24:00"
				STZ->TZ_HORAENT := "00:00"
			EndIf
			If STZ->TZ_HORAENT = "00:00"
				STZ->TZ_DATAMOV := dDTDATEM + 1

				dbSelectArea("STC")
				dbSetOrder(1)
				If dbSeek(xFilial("STC")+cBEMPCOM+aARTROLOC[xk][1])
					RecLock("STC",.F.)
					STC->TC_DATAINI := STZ->TZ_DATAMOV
					STC->(MsUnLock())
				EndIf

			Else
				STZ->TZ_DATAMOV := dDTDATEM
			EndIf
			STZ->TZ_TEMCONT := cTEMCONT
			STZ->TZ_TEMCPAI := cTEMCPAI
			//Verificar se o bem tem 1º contador
			If cTEMCONT <> "N"
				STZ->TZ_HORACO1 := cHORALE1
			EndIf
			//Verificar se o bem tem 2º contador
			If NGIFDBSEEK('TPE',aARTROLOC[xk][1],1)
				STZ->TZ_HORACO2 := cHORALE2
			EndIf
			STZ->TZ_ORDEM   := cNumOS
			STZ->TZ_PLANO   := cNumPL
			If lTZUser
				STZ->TZ_USUARIO := aARTROLOC[xk][7]
			EndIf
			dbSelectArea("STZ")
			STZ->(MsUnLock())

			If ExistBlock("MNTA2315")
				U_MNTA2315("E",xk)
			EndIf
			Aadd(aBENSENTRA,{STZ->TZ_CODBEM,STZ->(Recno())})
		EndIf
	Next xk

	//Retorna a estrutura padrao do bem pai e informacao dos componentes que recebem contador
	dbSelectArea("ST9")
	dbSetOrder(1)
	dbSeek(xFilial("ST9")+cBEMPEST)
	cCODFAM232 := ST9->T9_CODFAMI+Space(Len(ST9->T9_CODBEM)-Len(ST9->T9_CODFAMI))
	cTIPMOD232 := ST9->T9_TIPMOD
	aESTFAM232 := NGCOMPEST(cCODFAM232,"F",.T.,.F.,.T.,Nil,Nil,cTIPMOD232)

	// Le array com os itens de saida
	For ny := 1 To Len(aBENSSAIDA)

		dbSelectArea("STZ")
		dbGoTo(aBENSSAIDA[ny][2])

		dbSelectArea("ST9")
		dbSetOrder(1)
		If dbSeek(xFilial("ST9")+aBENSSAIDA[ny][1])

			//Verifica se o componente e um step
			lREPAS232 := .T.

			//-------------------------------------------
			cPaiSup := ""
			lEnd := .F.

			DbSelectArea("ST9")
			DbSetOrder(01)
			Dbseek(xfilial("ST9")+cBemPai)
			cCodPai := ST9->T9_CODBEM
			cFamP232 := ST9->T9_CODFAMI+Space(Len(ST9->T9_CODBEM)-Len(ST9->T9_CODFAMI))
			cLocP232 := ""

			Dbseek(xFILIAL("ST9")+aBENSSAIDA[ny][1])
			cCodCom := ST9->T9_CODBEM
	     	cFamC232 := ST9->T9_CODFAMI+Space(Len(ST9->T9_CODBEM)-Len(ST9->T9_CODFAMI))
	     	cLocC232 := STZ->TZ_LOCALIZ

	     	//Se bem bem pai deste componente também é filho de outro componente na estrutura,
	     	//busca sua localização
	     	dbSelectArea("STC")
	     	nRecNo := STC->(RecNo())
	     	dbSetOrder(03)
	     	If dbSeek(xFilial("STC")+cCodPai)
	     		cLocP232 := STC->TC_LOCALIZ
	     		cPaiSup := STC->TC_CODBEM
	     	EndIf
	     	dbGoTo(nRecNo)

	     	nPOSF232 := 0
			If Len(aESTFAM232) > 0
				nPOSF232 := aSCAN(aESTFAM232,{|x| cFamC232+cLocC232 = x[1]+x[2].And.;
														 	 cFamP232+cLocP232 = x[6]+x[7]})
			EndIf

			If nPOSF232 > 0
				If aESTFAM232[nPOSF232,3] = "N"
					lREPAS232 := .F.
				EndIf
			ElseIf !Empty(cPaiSup)
				While !lEnd
					//se nao encontrou, busca estruturas padrao dos pais imediatos, ate o topo da estrutura
					cTpMod2 := NGSEEK('ST9',cCodPai,1,'T9_TIPMOD')
					cFamPa2 := NGSEEK('ST9',cCodPai,1,'T9_CODFAMI')+Space(Len(st9->t9_codbem)-Len(st9->t9_codfami))
					aESTFAM2 := NGCOMPEST(cFamPa2,"F",.T.,.F.,.T.,Nil,Nil,cTpMod2)

					//sobe um nivel na estrutura
					cCodCom := cCodPai
					cCodPai := cPaiSup

			      //executa busca na nova estrutura padrao
					nPOSF232 := aSCAN(aESTFAM2,{|x| cFamC232+cLocC232 = x[1]+x[2] .And.;
														  cFamP232+cLocP232 = x[6]+x[7]})
					If nPOSF232 > 0
						lREPAS232 := (aESTFAM2[nPOSF232,3] != "N")
						lEnd := .T.
					Else
				     	//Se bem bem pai deste componente também é filho de outro componente na estrutura:
				     	dbSelectArea("STC")
				     	nRecNo := STC->(RecNo())
				     	dbSetOrder(03)
				     	If dbSeek(xFilial("STC")+cCodPai)
		      			cLocP232 := STC->TC_LOCALIZ
				     		cPaiSup := STC->TC_CODBEM
				     	Else
				     		lEnd := .T.
				     	EndIf
				     	dbSelectArea("STC")
				     	dbGoTo(nRecNo)
					EndIf
				EndDo
			EndIf
			//-------------------------------------------

			If lREPAS232
				// Procura no arq. TRBY quem ‚ o pai do componente na estrutura e acessa o ST9 para obter
				// o contador e alterar o contador no STZ
				dbSelectArea("TRBY")
				dbSetOrder(02)
				If dbSeek(aBENSSAIDA[ny][1])
					If TRBY->TC_CONTRO <> "N"

						//Procura o bem pai do componente
						cVBEMPAI98 := NGTBEMPTE(aBENSSAIDA[ny][1],"TRBY")

						If !Empty(cVBEMPAI98)
							dbSelectArea("ST9")
							dbSetOrder(1)
							If dbSeek(xFilial("ST9")+cVBEMPAI98)

								dbSelectArea("STZ")
								dbGoto(aBENSSAIDA[ny][2])
								nCONT2TRBY := STZ->TZ_CONTSA2

								dbSelectArea("TPE")
								dbSetOrder(1)
								If dbSeek(xFilial("TPE")+cVBEMPAI98)
									nCONT2TRBY := TPE->TPE_POSCON
									If !dbSeek(xFilial("TPE")+aBENSSAIDA[ny][1])
										nCONT2TRBY := STZ->TZ_CONTSA2
									EndIf
								EndIf

								dbSelectArea("STZ")
								RecLock("STZ",.F.)
								STZ->TZ_CONTSAI := nPOSSTZ
								STZ->TZ_CONTSA2 := nCONT2TRBY
								STZ->TZ_ORDEM   := cNumOS
								STZ->TZ_PLANO   := cNumPL
								STZ->(MsUnLock())
							EndIf
						EndIf
					EndIf
				EndIf
			Else
				nCONT2TRBY := 0
				dbSelectArea("TPE")
				dbSetOrder(01)
				If dbSeek(xFilial("TPE")+aBENSSAIDA[ny][1])
					nCONT2TRBY := TPE->TPE_POSCON
				EndIf

				dbSelectArea("STZ")
				dbGoto(aBENSSAIDA[ny][2])
				RecLock("STZ",.F.)
				STZ->TZ_CONTSAI := nPOSSTZ
				STZ->TZ_CONTSA2 := nCONT2TRBY
				STZ->TZ_ORDEM   := cNumOS
				STZ->TZ_PLANO   := cNumPL
				STZ->(MsUnLock())
			EndIf
		EndIf
	Next ny

	//Alimenta o arquivo temporario com os componentes que fazem parte da
	//estrutura do bem pai apos o Rodizio
	dbSelectArea("STC")
	dbSetOrder(1)
	M98ARQTRB("TRBZ",cBEMPEST,.T.)

	// Le array com os itens de entrada
	For nx := 1 To Len(aBENSENTRA)

		dbSelectArea("STZ")
		DbGoto(aBENSENTRA[nx][2])

		dbSelectArea("ST9")
		dbSetOrder(01)
		If dbSeek(xFilial("ST9")+aBENSENTRA[nx][1])

			//Verifica se o componente e um step
			lREPAS232 := .T.

			//-------------------------------------------
			cPaiSup := ""
			lEnd := .F.

			DbSelectArea("ST9")
			DbSetOrder(01)
			Dbseek(xfilial("ST9")+cBemPai)
			cCodPai := ST9->T9_CODBEM
			cFamP232 := ST9->T9_CODFAMI+Space(Len(ST9->T9_CODBEM)-Len(ST9->T9_CODFAMI))
			cLocP232 := ""

			Dbseek(xFILIAL("ST9")+aBENSENTRA[nx][1])
			cCodCom := ST9->T9_CODBEM
	     	cFamC232 := ST9->T9_CODFAMI+Space(Len(ST9->T9_CODBEM)-Len(ST9->T9_CODFAMI))
	     	cLocC232 := STZ->TZ_LOCALIZ

	     	//Se bem bem pai deste componente também é filho de outro componente na estrutura,
	     	//busca sua localização
	     	dbSelectArea("STC")
	     	nRecNo := STC->(RecNo())
	     	dbSetOrder(03)
	     	If dbSeek(xFilial("STC")+cCodPai)
	     		cLocP232 := STC->TC_LOCALIZ
	     		cPaiSup := STC->TC_CODBEM
	     	EndIf
	     	dbGoTo(nRecNo)

	     	nPOSF232 := 0
			If Len(aESTFAM232) > 0
				nPOSF232 := aSCAN(aESTFAM232,{|x| cFamC232+cLocC232 = x[1]+x[2].And.;
														 	 cFamP232+cLocP232 = x[6]+x[7]})
			EndIf

			If nPOSF232 > 0
				If aESTFAM232[nPOSF232,3] = "N"
					lREPAS232 := .F.
				EndIf
			ElseIf !Empty(cPaiSup)
				While !lEnd
					//se nao encontrou, busca estruturas padrao dos pais imediatos, ate o topo da estrutura
					cTpMod2 := NGSEEK('ST9',cCodPai,1,'T9_TIPMOD')
					cFamPa2 := NGSEEK('ST9',cCodPai,1,'T9_CODFAMI')+Space(Len(st9->t9_codbem)-Len(st9->t9_codfami))
					aESTFAM2 := NGCOMPEST(cFamPa2,"F",.T.,.F.,.T.,Nil,Nil,cTpMod2)

					//sobe um nivel na estrutura
					cCodCom := cCodPai
					cCodPai := cPaiSup

			      //executa busca na nova estrutura padrao
					nPOSF232 := aSCAN(aESTFAM2,{|x| cFamC232+cLocC232 = x[1]+x[2] .And.;
														  cFamP232+cLocP232 = x[6]+x[7]})
					If nPOSF232 > 0
						lREPAS232 := (aESTFAM2[nPOSF232,3] != "N")
						lEnd := .T.
					Else
				     	//Se bem bem pai deste componente também é filho de outro componente na estrutura:
				     	dbSelectArea("STC")
				     	nRecNo := STC->(RecNo())
				     	dbSetOrder(03)
				     	If dbSeek(xFilial("STC")+cCodPai)
		      			cLocP232 := STC->TC_LOCALIZ
				     		cPaiSup := STC->TC_CODBEM
				     	Else
				     		lEnd := .T.
				     	EndIf
				     	dbSelectArea("STC")
				     	dbGoTo(nRecNo)
					EndIf
				EndDo
			EndIf
			//-------------------------------------------

			If lREPAS232
				// Procura no arq. TRBZ que ‚ o pai do componente na estrutura e acessa o ST9 e para obter
				// o contador e alterar o contador no STZ
				dbSelectArea("TRBZ")
				dbSetOrder(02)
				If dbSeek(aBENSENTRA[nx][1])
					If TRBZ->TC_CONTRO <> "N"

						nREGTRBZ := Recno()

						//Procura o bem pai do componente na estrutura
						cVBEMPAI98 := NGTBEMPTE(aBENSENTRA[nx][1],"TRBZ")

						dbSelectArea("TRBZ")
						dbGoto(nREGTRBZ)

						dbSelectArea("ST9")
						dbSetOrder(01)
						If dbSeek(xFilial("ST9")+cVBEMPAI98)

							dbSelectArea("STZ")
							DbGoto(aBENSENTRA[nx][2])
							nCONT1TRBZ := nPOSCONT
							nCONT2TRBZ := nPOSCON2
							lTEMCON2 := .F.
							dbSelectArea("TPE")
							dbSetOrder(01)
							If dbSeek(xFilial("TPE")+cVBEMPAI98)
								lTEMCON2     := .T.
								nCONT2TRBZ := nPOSCON2
								If !dbSeek(xFilial("TPE")+aBENSENTRA[nx][1])
									lTEMCON2     := .F.
									nCONT2TRBZ := nPOSCON2
								EndIf
							EndIf

							dbSelectArea("STZ")
							RecLock("STZ",.F.)
							STZ->TZ_POSCONT := nPOSSTZ
							STZ->TZ_POSCON2 := nPOSCON2
							STZ->TZ_ORDEM   := cNumOS
							STZ->TZ_PLANO   := cNumPL
							STZ->(MsUnLock())

							If nCONT1TRBZ > 0
								dbSelectArea("ST9")
								dbSetOrder(01)
								If dbSeek(xFilial("ST9")+STZ->TZ_CODBEM)

									//Inclui registro de entrada na estrutura para componente controlado por Pai da estrutura
									//ou Imediato e Contador Proprio
									If ST9->T9_TEMCONT = "S"
										NGTRETCON(STZ->TZ_CODBEM,STZ->TZ_DATAMOV,nCONT1TRBZ,STZ->TZ_HORAENT,1,,.T.)
									ElseIf ST9->T9_TEMCONT = "P" .Or. ST9->T9_TEMCONT = "I"
										NGINREGEST(STZ->TZ_CODBEM,STZ->TZ_DATAMOV,STZ->TZ_HORAENT,1,nCONT1TRBZ,ST9->T9_CONTACU,ST9->T9_VIRADAS)
									EndIf

								EndIf
							EndIf

							If nCONT2TRBZ > 0
								dbSelectArea("TPE")
								dbSetOrder(01)
								If dbSeek(xFilial("TPE")+STZ->TZ_CODBEM)

									//Inclui registro de entrada na estrutura para componente controlado por Pai da estrutura
									//ou Imediato e Contador Proprio
									If TRBZ->TC_CONTRO == "S"
										NGTRETCON(STZ->TZ_CODBEM,STZ->TZ_DATAMOV,nCONT2TRBZ,STZ->TZ_HORAENT,2,,.T.)
									ElseIf TRBZ->TC_CONTRO == "P" .Or. TRBZ->TC_CONTRO == "I"
										NGINREGEST(STZ->TZ_CODBEM,STZ->TZ_DATAMOV,STZ->TZ_HORAENT,2,nCONT2TRBZ,TPE->TPE_CONTAC,TPE->TPE_VIRADA)
									EndIf

								EndIf
							EndIf
						EndIf
					EndIf
				EndIf
			Else
				nCONT2TRBZ := 0
				dbSelectArea("TPE")
				dbSetOrder(01)
				If dbSeek(xFilial("TPE")+aBENSENTRA[nx][1])
					nCONT2TRBZ := nPOSCON2
				EndIf

				dbSelectArea("STZ")
				DbGoto(aBENSENTRA[nx][2])
				RecLock("STZ",.F.)
				STZ->TZ_POSCONT := nPOSSTZ
				STZ->TZ_POSCON2 := nPOSCON2
				STZ->TZ_ORDEM   := cNumOS
				STZ->TZ_PLANO   := cNumPL
				STZ->(MsUnLock())
			EndIf
		EndIf
	Next nx

	// Gera as pendencias TR1
	MNTA232PEN()
	MNTA232ANE()

	//GERA O.S AUTOMATICA POR CONTADOR
	dbSelectArea("ST9")
	dbSetOrder(16)
	If dbSeek(cBemPai)
	   cFilBem := ST9->T9_FILIAL
	Else
	   cFilBem := Space(Len(ST9->T9_FILIAL))
	EndIf
	If (cNGGERPR = "S" .Or. cNGGERPR = "C") .And. (!Empty(nPOSCONT) .Or. !Empty(nPOSCON2))
	   If cNGGERPR = "C"
	      If MsgYesNo(STR0082+chr(13)+chr(13); //"Deseja que seja verificado a existência de o.s automática por contador?"
	         +STR0083,STR0009) //"Confirma (Sim/Não)"#"ATENÇÃO"
	         NGGEROSAUT(cBemPai,If(!Empty(nPOSCONT),nPOSCONT,nPOSCON2),cFilBem)
	      EndIf
	   Else
	      NGGEROSAUT(cBemPai,If(!Empty(nPOSCONT),nPOSCONT,nPOSCON2),cFilBem)
	   EndIf
	EndIf

	//Fazer alteracoes apos gerar O.S Preventiva automatica por contador
	If ExistBlock("MNTA2311")
		ExecBlock("MNTA2311",.F.,.F.)
	EndIf

	If Len(aBensSaida) > 0 .And. lLanRRet
	   vVetSai := Array(Len(aPNEUSINI))
	   aFill(vVetSai,Space(Len(ST9->T9_CODBEM)))
	   vVetEnt := aClone(vVetSai)

	   // Componente que sairam

	   For xy := 1 To len(aBensSaida)
	      nPOS3 := ASCAN(aPNEUSINI,{|x| x[__CODBEM__] == aBensSaida[xy][1]})
	      If nPOS3 > 0
	         vVetSai[nPOS3] := aBensSaida[xy][1]
	      EndIf
	   Next xy

	   // Componente que entraram
	   For xy := 1 To len(aBensEntra)
	      nPOS3 := ASCAN(aPNEUSFIM,{|x| x[__CODBEM__] == aBensEntra[xy][1]})
	      If nPOS3 > 0
	         vVetEnt[nPOS3] := aBensEntra[xy][1]
	      EndIf
	   Next xy
	   cFilBem := STP->TP_FILIAL

	   NGREFMOVR(cBem,vVetEnt,vVetSai,dDTDATEM,cHORALE1,nPOSCONT,cFilBem)

	EndIf

	// Testa se o servio e CABIBALISMO
	If lCanibal
	   // Somente o bem pai recebera status de CANIBALISMO
		dbSelectArea("ST9")
		dbSetOrder(01)

		If dbSeek(xFilial("ST9")+cBemPai)
			RecLock("ST9",.F.)
			ST9->T9_STATUS := cNGSTACA
			ST9->(MsUnLock())
		EndIf

	EndIf

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA232PEN³ Autor ³Vitor Emanuel Batista  ³ Data ³14/08/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consiste as pendencias na gravacao das alteracoes feitas    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA232                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNTA232PEN()
	Local Zp := 0,V2 := Zp, nPos
	Local cCodMed
	Local lTesBa := .F.
	Private lPrimL := .T.
	Private cComPE,cBemPC,cCodPen,cLocC

	// CONSISTENCIA DA MEDIDA
	For Zp := 1 To Len(aEstruturas[nPosEstru][5])
	   cCodMed := Space(Len(TQS->TQS_MEDIDA))
	   For V2 := 1 To Len(aPNEUSFIM)
	   	nPos := aSCAN(aPNEUSINI,{|aArray| aArray[__LOCALIZ__] == aPNEUSFIM[V2][__LOCALIZ__]})
	      If aPNEUSINI[nPos][__EIXO__] == Zp
	         If !Empty(aPNEUSFIM[V2][__CODBEM__])
	            If Empty(cCodMed)
	               cCodMed := aPNEUSFIM[V2][__MEDIDA__]
	               cComPE  := aPNEUSFIM[V2][__CODBEM__]
	               cLocC   := aPNEUSFIM[V2][__LOCALIZ__]
	            Else
	               If aPNEUSFIM[V2][__MEDIDA__] <> cCodMed
	                  If lPrimL
	                     MNTA231GPEN(cComPE,'01',cLocC)
	                  EndIf
	                  MNTA231GPEN(aPNEUSFIM[V2][__CODBEM__],'01',aPNEUSFIM[V2][__LOCALIZ__])
	               EndIf
	            EndIf
	         EndIf
	      EndIf
	   Next V2
	Next Zp

	// CONSISTENCIA DO TIPO DE EIXO
	For V2 := 1 To Len(aPNEUSFIM)
	   If Val(aPNEUSFIM[V2,__TIPEIXO__]) > 2 .And. !Empty(aPNEUSFIM[V2][__CODBEM__])
	      If !lTEMCONT
	         cBemPEs := NGBEMPAI(aPNEUSFIM[V2][__CODBEM__])
	         If !Empty(cBemPEs)
	            dbSelectArea("ST9")
	            nRecST9 := Recno()
	            dbSetOrder(1)
	            If dbSeek(xFilial("ST9")+cBemPES)
	               lTesBa := If(ST9->T9_TEMCONT = "S",.T.,.F.)
	            EndIf
	            Dbgoto(nRecST9)
	         EndIf
	      Else
	         lTesBa := .T.
	      EndIf
	      If lTesBa
	         If aPNEUSFIM[V2,__BANDA__] <> '0'
	            MNTA231GPEN(aPNEUSFIM[V2][__CODBEM__],'02',aPNEUSFIM[V2][__LOCALIZ__])
	         EndIf
	      EndIf
	   EndIf
	Next V2

	// CONSISTENCIA DO SULCO
	lPrimL  := .T.
	nParSul := nNGDIFSU //GETMV("MV_NGDIFSU")
	For Zp := 1 To Len(aEstruturas[nPosEstru][5])
	   cLocC := Space(6)
	   For V2 := 1 To Len(aPNEUSFIM)
	   	nPos := aSCAN(aPNEUSINI,{|aArray| aArray[__LOCALIZ__] == aPNEUSFIM[V2][__LOCALIZ__]})
	      If aPNEUSINI[nPos][__EIXO__] = Zp
	         If !Empty(aPNEUSFIM[V2][__CODBEM__])
	            nDifSMa := aPNEUSFIM[V2][__SULCO__] + nParSul
	            nDifSMe := aPNEUSFIM[V2][__SULCO__] - nParSul
	            If aPNEUSFIM[V2][__SULCO__] >= nDifSMe .And. aPNEUSFIM[V2][__SULCO__] <= nDifSMa
	            Else
	               If Empty(cLocC)
	                  cComPE  := aPNEUSFIM[V2][__CODBEM__]
	                  cLocC   := aPNEUSFIM[V2][__LOCALIZ__]
	               Else
	                  If lPrimL
	                     MNTA231GPEN(cComPE,'03',cLocC)
	                  EndIf
	                  MNTA231GPEN(aPNEUSFIM[V2][__CODBEM__],'03',aPNEUSFIM[V2][__LOCALIZ__])
	               EndIf
	            EndIf
	         EndIf
	      EndIf
	   Next V2
	Next Zp

	// CONSISTENCIA DO DOT
	For V2 := 1 To Len(aPNEUSFIM)
	   If !Empty(aPNEUSFIM[V2][__CODBEM__])
	      cTQSDot := StrZero(Val(SuBstr(aPNEUSFIM[V2][__DOT__],3,2))+5,2)+SuBstr(aPNEUSFIM[V2][__DOT__],1,2)
	      If cSemMov > cTQSDot
	         MNTA231GPEN(aPNEUSFIM[V2][__CODBEM__],'04',aPNEUSFIM[V2][__LOCALIZ__])
	      EndIf
	   EndIf
	Next V2

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA232ANE ³ Autor ³Vitor Emanuel Batista  ³ Data ³14/08/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza o eixo do componente na cadastro de pneus           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA232                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNTA232ANE()
	Local nF
	dbSelectArea("TQS")
	dbSetOrder(1)

	//Saindo da estrutura
	For nF := 1 To Len(aPNEUSINI)
		If !Empty(aPNEUSINI[nF][__CODBEM__])
			If ASCAN(aPNEUSFIM,{|x| x[__CODBEM__] == aPNEUSINI[nF][__CODBEM__]}) == 0
				cNoEix := NGSEEK('TQ1',cCodFami+cTipMod+Str(aPNEUSINI[nF][__EIXO__],3),1,'TQ1_EIXO')
				cNoEix := If(Upper(cNoEix) == Upper(STR0021),'R',aPNEUSINI[nF][__LOCALIZ__]) //"RESERVA"
				MNTA231NC(	aPNEUSINI[nF][__CODBEM__],;
								aPNEUSINI[nF][__MEDIDA__],;
								aPNEUSINI[nF][__SULCO__],;
								aPNEUSINI[nF][__BANDA__],;
								aPNEUSINI[nF][__STATUS__],;
								'   ',;
								cNoEix,;
								aPNEUSINI[nF][__TIPEIXO__],;
								.F.,;
								aPNEUSINI[nF][__CODESTO__],;
                                aPNEUSINI[nF][__LOCPAD__],;
                                aPNEUSINI[nF][__CODEANT__])
			EndIf
		EndIf
	Next nF

	//Entrando na Estrutura
	For nF := 1 To Len(aPNEUSFIM)
		If !Empty(aPNEUSFIM[nF][__CODBEM__])
			cNoEix := NGSEEK('TQ1',cCodFami+cTipMod+Str(aPNEUSINI[nF][__EIXO__],3),1,'TQ1->TQ1_EIXO')
//			cNoEix := If(Upper(cNoEix) = Upper(STR0021),'R',Str(aPNEUSINI[nF][__EIXO__],1)) //"RESERVA"
			If Upper(Alltrim(cNoEix)) == Upper(STR0021)
				cNoEix := 'R'
			ElseIf aPNEUSINI[nF][__EIXO__] > 9
				cNoEix := Str(aPNEUSINI[nF][__EIXO__],2)
			Else
				cNoEix := Str(aPNEUSINI[nF][__EIXO__],1)
			EndIf

			//Ponto de entrada para alterar o almoxerifado
			If ExistBlock("MNTA2323") // Verifica se existe o ponto de entrada
				aPNEUSFIM[nF][__LOCPAD__] := ExecBlock("MNTA2323",.F.,.F.,{aPNEUSFIM[nF]}) // Passa o almoxerifado por parametro.
			EndIf

			MNTA231NC(	aPNEUSFIM[nF][__CODBEM__],;
							aPNEUSFIM[nF][__MEDIDA__],;
							aPNEUSFIM[nF][__SULCO__],;
							aPNEUSFIM[nF][__BANDA__],;
							cNGSTAPL,;
							cNoEix,;
							aPNEUSFIM[nF][__LOCALIZ__],;
							aPNEUSFIM[nF][__TIPEIXO__],;
							.T.,;
							aPNEUSFIM[nF][__CODESTO__],;
                            aPNEUSFIM[nF][__LOCPAD__],aPNEUSINI[nF][__CODEANT__])
		EndIf
	Next nF

	For nF := 1 To Len(aPNEUSFIM)
		If !Empty(aPNEUSFIM[nF][__CODBEM__])
			If ASCAN(aPNEUSINI,{|aArray| aArray[__CODBEM__] == aPNEUSFIM[nF][__CODBEM__]}) == 0
				MNTA231STL(aPNEUSFIM[nF][__CODBEM__],nF,aPNEUSFIM[nF][__LOCPAD__],aPNEUSFIM[nF][__CODESTO__])
			EndIf
		EndIf
	Next nF

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FinalizaOS ³Autor ³ Vitor Emanuel Batista ³ Data ³18/08/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Finaliza a Ordem de Servico e salva as alteracoes feitas    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA232                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FinalizaOS(oDlg)

	lFinalizaOs := .F.
	If Eval(bVldCabec) .And. MsgYesNo(STR0084,STR0009)	 //"Deseja realmente finalizar esta Ordem de Serviço?"##"Atenção"
		If lTEMCONT .And. (nPOSCONT > 0 .Or. fCheckCont(1) )
			If !(MNTA231VCO(If(lPai,cPaiEst,cBemPai),nPOSCONT,1) .And. MNTA231HIS(nPOSCONT,cHORALE1,1,.T.,If(lPai,cPaiEst,cBemPai)))
				Return .F.
			EndIf
		EndIf
		If lTEMCON2 .And. (nPOSCON2 > 0 .Or. fCheckCont(2))
			If!(MNTA231VCO(cBemPai,nPOSCON2,2) .And. MNTA231HIS(nPOSCON2,cHORALE2,2,.T.,cBemPai))
				Return .F.
			EndIf
		EndIf

		lFinalizaOs := .T.
		MNTA231FIN(oDlg,cBemPai,dDTDATEM,nPOSCONT,cHORALE1,nPOSCONT,cHORALE2)
	EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MNTA232IMP ³Autor ³ Vitor Emanuel Batista ³ Data ³28/07/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Gera relatorio em TMSPrinter ou gera objeto TPaintPanel da  ³±±
±±³          ³estrutura do Bem Pai.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cBem - Bem Pai                                              ³±±
±±³          ³oParse - Objeto pai                                         ³±±
±±³          ³lPrint - Indica se deve imprimir ou gerar objeto.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA232                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTA232IMP(cBem,oParse,lPrint)
	Local cCodImg
	Local nLargura, nAltura

	//Variaveis de caminhos para as imagens
	Local cBARRAS     := If(isSRVunix(),"/","\")

	Private nPosEstru := 1
	Private aEstruturas
	Private cBemPai := cBem
	Private cCodFami,cTipMod

	If IsInCallStack("MNTA232") .Or. (IsInCallStack("MNTA995") .And. !IsInCallStack("MNTR995"))
		nIdTmp    := nId
		aShapeTmp := aShape
		aAllShapeTmp := aAllShape
		aRodizioTmp  := aRodizio
		aPNEUSINITMP := aPNEUSINI
		aPNEUSFIMTMP := aPNEUSFIM
		aBEMLOCTMP   := aBEMLOC
	EndIf

	//Variaveis de controle dos shapes
	Private nId       := 0
	Private aShape    := {}
	Private aAllShape := {}
	Private aRodizio  := {}

	//Variaveis do programa
	aPNEUSINI := {}
	aPNEUSFIM := {}
	aBEMLOC   := {}

	//Variavel padrao com o diretoria das imagens
	Private cDirImg   := GetTempPath()+"rodados"+cBARRAS

	Private cImgEstru

	If NGCADICBASE("TQ0_CODEST","A","TQ0",.F.)
		dbSelectArea("ST9")
		dbSetOrder(1)
		If dbSeek(xFilial("ST9")+cBemPai)
			nRecnoST9 := Recno()
			cCodImg := NGSEEK("TQ0",ST9->T9_CODFAMI+ST9->T9_TIPMOD,1,"TQ0->TQ0_CODEST")
			If Empty(cCodImg)
				ShowHelpDlg(STR0009,	{STR0086},1,; //"Bem não possui Esquema Padrão Gráfico cadastrado."
											{STR0087},1) //"Cadastrar Esquema Padrão pela rotina Esquema Mod. 2 (MNTA221)"
				Return .F.
			EndIf
		Else
			Help(" ",1,"REGNOIS")
			Return .F.
		EndIf
	Else
		Return .F.
	EndIf

	cImgEstru   := cDirImg+"NG_ESTRUTURA_"+AllTrim(cCodImg)+".PNG"
	aEstruturas :=	NGRETESTRU(AllTrim(cCodImg))

	cCodFami := ST9->T9_CODFAMI
	cTipMod  := ST9->T9_TIPMOD

	nLargura := Val(aEstruturas[nPosEstru][2])+10
	nAltura  := Val(aEstruturas[nPosEstru][3])

	oTPanel := TPaintPanel():New(0,0,nLargura/2,nAltura/2,oParse,.F.)
		oTPanel:Hide()

	CriaCentro(oTPanel,0,0)

	ST9->(dbGoTo(nRecnoST9))
	If lPrint

		cImgEstru := GetTempPath()+cBARRAS+StrTran(Time(),":","")

		oTPanel:SaveToPng(0,0,nLargura,nAltura,cImgEstru+".png")
		oTPanel:Free()

		While !File( cImgEstru+".png" )
			Sleep( 1000 )
		End While

		//Exporta imagem para BMP para funcionar com o TMSPrinter
		oBmp := TBitmap():New(0,0,0,0,,,.T.,,,,,.F.,,,,,.T.)
			oBmp:Hide()
			If !oBmp:Load(,cImgEstru+".png")
				Return .F.
			EndIf

			oBmp:lStretch:= .T.
			oBmp:lTransparent := .T.
			oBmp:nHeight := nAltura*4
			oBmp:nWidth  := nLargura*4
			oBmp:nClrPane := CLR_WHITE
			oBmp:SaveAsBmp(cImgEstru+".bmp")
			oBmp:Free()

		oFont14 := TFont():New("Arial",14,14,,.T.,,,,.T.,.F.)
		cTitRel := STR0088+Alltrim(ST9->T9_CODBEM)+" - " //"Estrutura do Rodado...:   "
		cTitRel += ST9->T9_NOME+Space(10)+STR0089+"..: "+Alltrim(ST9->T9_TIPMOD)+" - "+ NGSEEK("TQR",ST9->T9_TIPMOD,1,"TQR_DESMOD") //"Modelo"

		oPrint  := TMSPrinter():New(STR0090) //"Impressao do Esquema de Rodado"
			oPrint:SetlandScape()
			oPrint:StartPage()
			oPrint:Say(020,0040,cTitRel,oFont14)
			oPrint:SayBitMap(200,200,cImgEstru+".bmp",nLargura*3,nAltura*3)
			oPrint:EndPage()
			oPrint:Preview()
			FErase(cImgEstru+".png")
			FErase(cImgEstru+".bmp")

	Else
		oTPanel:Show()
	EndIf

	If IsInCallStack("MNTA232") .Or. (IsInCallStack("MNTA995") .And. !IsInCallStack("MNTR995"))
		nId    := nIdTmp
		aShape := aShapeTmp
		aAllShape := aAllShapeTmp
		aRodizio  := aRodizioTmp
		aPNEUSINI := aPNEUSINITMP
		aPNEUSFIM := aPNEUSFIMTMP
		aBEMLOC   := aBEMLOCTMP
	EndIf

Return oTPanel

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MNTOPEN232 ³Autor ³ Vitor Emanuel Batista ³ Data ³17/05/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Verifica se o Bem informado pode ser aberto no modo Grafico,³±±
±±³          ³verificando se este possui estrutura gráfica                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cBem - Bem Pai                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MANUTENCAO DE ATIVOS                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTOPEN232(cBem)
	Local lNew := .F.

	If NGCADICBASE("TQ0_CODEST","A","TQ0",.F.)
		dbSelectArea("ST9")
		dbSetOrder(1)
		If dbSeek(xFilial("ST9")+cBem)
			dbSelectArea("TQ0")
			dbSetOrder(1)
			If dbSeek(xFilial("TQ0")+ST9->T9_CODFAMI+ST9->T9_TIPMOD) .And. !Empty(TQ0->TQ0_CODEST)
				lNew := .T.
			EndIf
		EndIf
	EndIf

Return lNew

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AbreEmpresa³Autor ³ Vitor Emanuel Batista ³ Data ³18/02/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Abre empresa com SIX, SX2 e SX3                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AbreEmpresa()
	Local lOpen  := .F.
	Local cCodEmp  := ""
	Local cCodFil  := ""
	Local aTable   := {"ST9","ST6","STJ","TPY","STB","DA3"}

	//Abre tabelas necessarias
	If !(Type("oMainWnd")=="O")
		Private cAcesso := ""
		Private cPaisLoc:= ""

		//PtSetTheme("MDI")
	  	//SetStyle(5)
		cCodEmp := '99'
		cCodFil := '01'

		conout("Empresa: "+cCodEmp)
		conout("Filial.: "+cCodFil)
		conout(" ")

		RPCSetType(3) //Nao utiliza licensa

		//Abre empresa/filial/modulo/arquivos
		RPCSetEnv(cCodEmp,cCodFil,"","","MNT","",aTable)

		lOpen := .T.
	EndIf

Return lOpen
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT232MOTWH³Autor ³ Jackson Machado		³ Data ³23/09/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³When do campo ST8->T8_TIPO quando via consulta pelo MNTA232 ³±±
±±³		 	 ³	ou MNTA231							                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT232MOTWH()

If IsInCallStack("MNTA232") .or. IsInCallStack("MNTA231")
	Return .F.
EndIf

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} MNT232B2LO
Valida se existe mais de um almoxarifado para o produto

@return Lógico - Retorna verdadeiro caso tenha mais de um armazem para o produto, caso contrario,
retornará falso pois tem apenas um armazem (ou nenhum)

@param cProd - Codigo do Produto a ser verificado

@sample
MNT232B2LO( 'PROD01' )

@author Jackson Machado
@since 12/02/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Function MNT232B2LO( cProd )

	Local nAlm  := 0
	Local lRet  := .T.
	Local aArea := GetArea()

	dbSelectArea( "SB2" )
	dbSetOrder( 1 )
	dbSeek( xFilial( "SB2" ) + cProd )
	While SB2->( !Eof() ) .And. SB2->B2_FILIAL == xFilial("SB2") .And. SB2->B2_COD == cProd
	    nAlm ++
		SB2->( dbSkip() )
	End

	RestArea(aArea)

	lRet := nAlm > 1

Return lRet
//---------------------------------------------------------------------
/*/{Protheus.doc} NG232CHKBE
Função que verifica se o bem possui ordem de serviço em aberto.

@param string cBemST9 - Codigo do bem a ser verificado - Obrigatorio

@author Guilherme Benkendorf
@since 16/07/13
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Function NG232CHKBE( cBemST9 )

	Local aArea		:= GetArea()
	Local cAlsTemp	:= ""
	Local cQuery	:= ""
	Local lRet		:= .T.

	#IFDEF TOP
		cAlsTemp:= GetNextAlias()
	    //Verifica a existencia de ordem de servico preventiva do Bem
		cQuery	:= "SELECT count(*) NQTD FROM " + RetSqlName("STJ") + " "
		cQuery	+= "STJ WHERE STJ.TJ_FILIAL = '" + xFilial("STJ") + "' AND "
		cQuery	+= "STJ.TJ_CODBEM = '" + NGRETTXT(Alltrim(cBemST9)) + "' AND "
		cQuery	+= "STJ.TJ_SITUACA = 'L' AND STJ.TJ_TERMINO = 'N' AND "
		cQuery	+= "STJ.D_E_L_E_T_ <> '*'"
		cQuery	:= ChangeQuery(cQuery)
		dbUseArea( .T. , "TOPCONN" , TcGenQry(,,cQuery) ,cAlsTemp,.T.,.T.)

		dbSelectArea(cAlsTemp)
		dbGoTop()
		//Caso tenha OS, sera mostrado que existe ordem e deseja continuar o processo
		If (cAlsTemp)->NQTD > 0
			lRet := .F.
		EndIf

		(cAlsTemp)->( dbCloseArea() )

	#ELSE
		If NGIFDBSEEK("STJ","B"+cBemST9,6)
			While !Eof() .AND. xFilial("STJ") == STJ->TJ_FILIAL .AND. PADR( cBemST9, TAMSX3("T9_CODBEM")[1]) == STJ->TJ_CODBEM
				If STJ->TJ_SITUACA == "L" .AND. STJ->TJ_TERMINO == "N"
					lRet := .F.
					Exit
				EndIf

	         	STJ->(dbSkip())
	     	End
		EndIf
	#ENDIF

	If !lRet
		Help("",1,STR0062,,STR0109,2,1)//"NAO CONFORMIDADE"//"Não foi possível continuar o processo."//"Existe Ordem de Serviço aberta para manutenção do bem."
	EndIf

	RestArea(aArea)

Return lRet

//---------------------------------------------------------------------
/*/{Protheus.doc} fVerTpCont
Verifica o tipo do contador do bem em questão

@author Lucas Guszak
@since 16/12/13
@version MP11
@return lRet
/*/
//---------------------------------------------------------------------
Static Function fVerTpCont()

	Local lRet := .T.

	If ST9->T9_TEMCONT == "S"
		lRet := .T.
	ElseIf ST9->T9_TEMCONT == "P" .Or. ST9->T9_TEMCONT == "I"
		lContPai := .T.
		lRet := .F.
	Else
		lRet := .F.
	EndIf

Return lRet

//---------------------------------------------------------------------
/*/{Protheus.doc} fVerBemPai
Verifica o bem pai da estrutura de acordo com a data e hora informados

OBS.: SOMENTE CONTADOR 1, FICA PEDENTE TRATAMENTO CONTADOR 2

@author Lucas Guszak
@since 17/12/13
@version MP11
@return lRet
/*/
//---------------------------------------------------------------------
Static Function fVerBemPai(oPanel,nCabecX,nCabecY,cIdShapBem,cIdShapCT1)

	Local aAreaST9 := ("ST9")->(GetArea())

	//-------------------------
	// cBemPai - Bem em questao
	// cPaiEst - Pai do cBemPai
	//-------------------------

	//Somente verifica apos de data e hora preenchidos
	If !Empty(dDTDATEM) .And. cHORALE1 != "  :  "

		DbSelectArea("ST9")
		DbSetOrder(1)
		If DbSeek(xFilial("ST9")+cBemPai)

			//Verifica se o tipo do contador do bem
			If ST9->T9_TEMCONT == "P" .Or. ST9->T9_TEMCONT == "I"

				//Preenche com o pai da estrutura
				cPaiEst := NGBEMPAI(ST9->T9_CODBEM,dDTDATEM,cHORALE1)

				DbSelectArea("ST9")
				DbSetOrder(1)
				If	DbSeek(xFilial("ST9")+If(Empty(cPaiEst),cBemPai,cPaiEst))

						lPai		:= If(Empty(cPaiEst),.F.,.T.)
						lTEMCONT	:= If(  ST9->T9_TEMCONT == "S" , .T. , .F. )
						cDescBem	:= Trim(ST9->T9_CODBEM)	+ " - " + Trim(ST9->T9_NOME)
						cDesTipMod	:= Trim(ST9->T9_TIPMOD)	+ " - " + Trim(NGSEEK("TQR",ST9->T9_TIPMOD,1,"TQR->TQR_DESMOD"))
						cDesCodFam	:= Trim(ST9->T9_CODFAMI)	+ " - " + Trim(NGSEEK("ST6",ST9->T9_CODFAMI,1,"ST6->T6_NOME"))

						//---------------------------------------
						// Apaga labels
						//---------------------------------------
						oPanel:DeleteItem(Val(cIdShapBem)) //Bem: ou Bem Pai:
						oPanel:DeleteItem(Val(cIdShapCT1)) //Contador 1:

						//-----------------------
						// Bem: ou Bem Pai:
						//-----------------------
						oPanel:addShape("id="+cIdShapBem+";type=7;left="+Str(nCabecX)+";top="+Str(nCabecY)+";width=200;height=30;"+;
						 				"text="+If(lPai,STR0110,STR0014)+";font=Verdana,08,0,0,1;pen-color=#000000;pen-width=1;is-container=0") //"Bem:" ## "Bem Pai:"

						//-----------------------
						// Contador 1:
						//-----------------------
						oPanel:addShape(	"id="+cIdShapCT1+";type=7;left="+Str(nCabecX+525)+";top="+Str(nCabecY+27)+;
										";width=200;height=30;text="+STR0018+";font=Verdana,08,0,0,1;pen-color=#"+If(lTEMCONT,"0000FF","000000")+";pen-width=1;is-container=0") //"Contador 1:"

						//Atualiza tela
						oPanel:Owner():CommitControls()

				EndIf
			EndIf
		EndIf
	EndIf

	If !lTEMCONT
		nPOSCONT := 0
	EndIf

	RestArea(aAreaST9)

Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} fCheckCont
Verifica se os Pneus tem contador próprio ou segundo contador

@param nTpCont - 1 = Primeiro contador; 2 = Segundo contador.
@param BemPai - Bem pai para buscar a estrutura dos pneus.

@author Tainã Alberto Cardoso
@since 07/12/15
@version MP11
@return lRet
/*/
//---------------------------------------------------------------------
Static Function fCheckCont(nTpCont)

	Local nX := 0, nY := 0
	Local lUPDMNTB8 := NGCADICBASE("TPE_SITUAC", "A", "TPE", .F.)
	Local lValid := .F.

	//Percorre os Pneus que ja estavam na estrutura
	For nX := 1 to Len(aPNEUSINI)

		If !Empty(aPNEUSINI[nx][__CODBEM__])

			//Verificar se é para validar o primeiro contador
			If nTpCont == 1

				dbSelectArea("ST9")
				dbSetOrder(1)
				If dbSeek(xFilial("ST9") + aPNEUSINI[nx][__CODBEM__])

					If ST9->T9_TEMCONT $ "P/I"
						lValid := .T.
						Exit
					EndIf

				EndIf

			Else //Verifica se é segundo contador

				dbSelectArea("TPE")
				dbSetOrder(1)
				If dbSeek(xFilial("TPE") + aPNEUSINI[nx][__CODBEM__])

					//Verifica se o campo TPE_SITUAC Existe
					If lUPDMNTB8

						If TPE->TPE_SITUAC == "1"

							lValid := .T.
							Exit

						EndIf
					Else

						lValid := .T.

						Exit
					EndIf

				EndIf

			EndIf

		EndIf

	next Nx

	If !lValid

		//Percorre os Pneus que vão para a estrutura
		For nX := 1 to Len(aPNEUSFIM)

			If !Empty(aPNEUSFIM[nx][__CODBEM__])

				//Verificar se é para validar o primeiro contador
				If nTpCont == 1

					dbSelectArea("ST9")
					dbSetOrder(1)
					If dbSeek(xFilial("ST9") + aPNEUSFIM[nx][__CODBEM__])

						If ST9->T9_TEMCONT $ "P/I"
							lValid := .T.
							Exit
						EndIf

					EndIf

				Else //Verifica se é segundo contador

					dbSelectArea("TPE")
					dbSetOrder(1)
					If dbSeek(xFilial("TPE") + aPNEUSFIM[nx][__CODBEM__])

						//Verifica se o campo TPE_SITUAC Existe
						If lUPDMNTB8

							If TPE->TPE_SITUAC == "1"

								lValid := .T.
								Exit

							EndIf
						Else

							lValid := .T.

							Exit
						EndIf

					EndIf

				EndIf

			EndIf

		next Nx

	EndIf


Return lValid
//---------------------------------------------------------------------
/*/{Protheus.doc} fValHrL1
Valida se o campo de hora está vazio

@param cHora: Hora
@author Wexlei Silveira
@since 23/01/2017
@version MP11
@return True
/*/
//---------------------------------------------------------------------
Static Function fValHrL1(cHora)

Local lRet := .T.

If Empty(StrTran(cHora, ":",""))
	lRet := .F.
	MsgStop(STR0137,STR0009) //O preenchimento do campo Hora Leitura é obrigatório
EndIf

Return lRet