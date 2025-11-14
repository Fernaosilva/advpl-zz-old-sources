#Include "Protheus.ch"
#include "TbiConn.ch"
#include "TbiCode.ch"
#Include "TopConn.ch"
/*/{Protheus.doc} ALUFATB6
@author 		Fabio Santos
@since 			20/10/2016
@version 		P11
@obs 			Complemento de preco Resende
@obs 			Projeto A008/16
@accessLevel 	Manutencao
@build			7.00.131227A-20150908 - 32 bits
@country		Brasil
@database		ORACLE
@defvalue		MVC
@description	Programa de geracao de NFS de complemento de precos para Resende
@example		Nao ha.
@language		PT-BR
@link			http://www.totvs.com
@proptype		msAuto
@return			NIL,Vazio
@source			ALUFATB6
@systemOper		Windows 32/64, Linux, MacOSx
@see			http://www.totvs.com
@since			09/11/2016
@table			SC5,SC6,SC9,SD2,SF2,PAB
@todo			Arredondamento de casas decimais
@type			function
/*/    
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ CRWFAT01 ³ Autor ³ Marcos/Felipe         ³ Data ³ 24/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descriçào ³ Relatório de faturamento por grupo de cliente              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Sigafat                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³02/02/18³Chamado 362811. Ajuste  Protheus 12           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

//Constantes
#Define STR_PULA Chr(13)+Chr(10)
#DEFINE MAXPASSO 4

//Entry Point - Pontos de Entrada
#DEFINE EP_M460MKB	 		01
#DEFINE EP_M461IMPF			02
#DEFINE EP_SF2460I	 		03
#DEFINE EP_M460IPI	 		04
#DEFINE EP_M460ICM	 		05
#DEFINE EP_M460SOLI 		06
#DEFINE EP_MSD2UM2	 		07
#DEFINE EP_MSD2460	 		08
#DEFINE EP_MTASF2	 		09
#DEFINE EP_F440COM	 		10
#DEFINE EP_M460IREN 		11
#DEFINE EP_M460ISS		 	12
#DEFINE EP_M460VISS 		13
#DEFINE EP_M460ATEC 		14
#DEFINE EP_M460NITE			15
#DEFINE EP_M460PROC 		16
#DEFINE EP_M460QRY  		17
#DEFINE EP_M460FIL  		18
#DEFINE EP_M460RTPD 		19
#DEFINE EP_M460FIM  		20
#DEFINE EP_M460COND 		21
#DEFINE EP_M460INSS 		22
#DEFINE EP_M460ITPD 		23
#DEFINE EP_M460ORD  		24
#DEFINE EP_M460MOED 		25
#DEFINE EP_M460FIT  		26
#DEFINE EP_M460IPT	 		27
#DEFINE EP_M460QRT  		28
#DEFINE EP_M460SOT  		29
#DEFINE EP_MSD246T		 	30
#DEFINE EP_MSD2UMT		 	31
#DEFINE EP_SF2460T	 		32
#DEFINE EP_M460RAT  		33
#DEFINE EP_M461ACRE 		34

User Function ALUFATB6


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
	//?Declaracao de Variaveis                                             ?
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?

	Local cDesc1				:= "Este programa tem como objetivo gerar "
	Local cDesc2				:= "relat?io e notas fiscais de complemento de pre? para"
	Local cDesc3				:= "o armaz? Resende"
	Local cPict         	 	:= ""
	Local titulo    	   		:= "Complemento de pre?"
	Local nLin    	     		:= 80

	//	 012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
	//		              10               20              30              40              50              60              70              80              90              100            110            120            130
	Local Cabec1      			:= "Data         NF              Vlr.Unit.     Vlr.Total        Data         NF                Qtde.          Vlr.Unit.     Vlr.Total        SKU            Cliente                   Vlr."
	Local Cabec2      			:= "Remessa      Remessa         Remessa       Remessa          Venda        Venda             Venda          Venda         Venda            Venda          Venda                     Complemento"
	Local imprime     			:= .T.
	Local aOrd 					:= {}
	Private lEnd				:= .F.
	Private lAbortPrint			:= .F.
	Private CbTxt				:= ""
	Private limite				:= 220
	Private tamanho				:= "G"
	Private nomeprog			:= "ALUFATB6" // Coloque aqui o nome do programa para impressao no cabecalho
	Private nTipo				:= 15
	Private aReturn				:= { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
	Private nLastKey			:= 0
	Private cPerg				:=	"ALUFATB6"
	Private m_pag     			:= 01
	Private wnrel     			:= "ALUFATB6" // Coloque aqui o nome do arquivo usado para impressao em disco
	Private _cArqQry			:=	""
	Private cCodRes				:=	""
	Private cString 			:= "PAB"
	Private nRegs 				:= 0
	Private dDataRem			:=	CtoD("  /  /    ")
	Private dDataVen			:=	CtoD("  /  /    ")
	Private nValComp			:=	0
	Private nTotRem				:=	0
	Private nTotVen				:=	0
	Private cTipo				:=	"C"
	Private cDocPed				:=	""
	Private cCod				:=	""
	Private cTes				:= ""
	Private dDataDe				:=	CtoD("  /  /    ")
	Private dDataAte			:=	CtoD("  /  /    ")
	Private cClienteDe			:=	""
	Private cClienteAte			:=	""
	Private cLojaRes			:=	""// Loja Resende
	Private cGeraCom			:=	""
	Private cC5crwtp			:=	"R"
	Private nItemNf				:=	""
	Private _aArray				:= 	{}
	Private cMenNota			:=	"Operacao amparada pelo Regime Especial n?016/2016 e Protocolo ICMS 22 / 99  - NF de venda 691 "
	Private aNotas				:= {}
	Private aArea				:= GetArea()
	Private cQuery				:= ""
	Private cArquivo			:= GetTempPath()+DtoS(Date())+' - '+'Notas.xml'
	Private cArquivo2			:= GetTempPath()+DtoS(Date())+' - '+'Complemento.xml'
	Private lRet				:=	.F.
	Private dEmisSD2			:=	CtoD("  /  /    ")
	Private cDocSD2				:=	""
	Private cGeraP1				:=	""
	Private oFWMsExcel
	Private oExcel
	Public	 aEntry  			:= {} //variavel de ponto de entrada do faturamento

	//carrega as variaveis para ponto de entrada para o faturamento
	If ( Empty(aEntry) )
		aEntry:= Array(34)
		aEntry[EP_M460MKB   ]	:= ExistBlock("M460MKB")
		aEntry[EP_M461IMPF  ]	:= ExistBlock("M461IMPF",,.T.)
		aEntry[EP_SF2460T   ]   := ExistTemplate("SF2460I",,.T.)
		aEntry[EP_SF2460I   ]   := ExistBlock("SF2460I",,.T.)
		aEntry[EP_M460IPT   ]	:= ExistTemplate("M460IPI")
		aEntry[EP_M460IPI   ]	:= ExistBlock("M460IPI")
		aEntry[EP_M460ICM   ]   := ExistBlock("M460ICM")
		aEntry[EP_M460SOT   ]   := ExistTemplate("M460SOLI")
		aEntry[EP_M460SOLI  ]   := ExistBlock("M460SOLI")
		aEntry[EP_MSD2UMT   ]   := ExistTemplate("MSD2UM2")
		aEntry[EP_MSD2UM2   ]   := ExistBlock("MSD2UM2")
		aEntry[EP_MSD246T   ]   := ExistTemplate("MSD2460")
		aEntry[EP_MSD2460   ]   := ExistBlock("MSD2460")
		aEntry[EP_MTASF2    ]   := ExistBlock("MTASF2")
		aEntry[EP_F440COM   ]   := ExistBlock("F440COM")
		aEntry[EP_M460IREN  ]   := ExistBlock("M460IREN")
		aEntry[EP_M460ISS   ]   := ExistBlock("M460ISS")
		aEntry[EP_M460VISS  ]   := ExistBlock("M460VISS")
		aEntry[EP_M460ATEC  ]   := ExistBlock("M460ATEC")
		aEntry[EP_M460NITE  ]   := ExistBlock("M460NITE")
		aEntry[EP_M460PROC  ]   := ExistBlock("M460PROC")
		aEntry[EP_M460QRT   ]   := ExistTemplate("M460QRY")
		aEntry[EP_M460QRY   ]   := ExistBlock("M460QRY")
		aEntry[EP_M460FIT   ]   := ExistTemplate("M460FIL")
		aEntry[EP_M460FIL   ]   := ExistBlock("M460FIL")
		aEntry[EP_M460RTPD  ]   := ExistBlock("M460RTPD")
		aEntry[EP_M460FIM   ]   := ExistBlock("M460FIM")
		aEntry[EP_M460COND  ]   := ExistBlock("M460COND")
		aEntry[EP_M460INSS  ]   := ExistBlock("M460INSS")
		aEntry[EP_M460ITPD  ]   := ExistBlock("M460ITPD")
		aEntry[EP_M460ORD   ]   := ExistBlock("M460ORD")
		aEntry[EP_M460MOED  ]   := ExistBlock("M460MOED")
		aEntry[EP_M460RAT   ]   := ExistBlock("M460RAT")
		aEntry[EP_M461ACRE  ]   := ExistBlock("M461ACRE")
	EndIf


	DbSelectArea(cString)
	DbSetOrder(1)


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
	//?Monta a interface padrao com o usuario...                           ?
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?

	wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

	pergunte(cPerg,.F.)
	If nLastKey == 27
		Return
	Endif

	cDataDe				:=	MV_PAR01
	cDataate			:=	MV_PAR02
	cGeraCom			:=	MV_PAR03
	cTes		   		:=	MV_PAR04
	cClienteDe   	 	:=	MV_PAR05
	cClienteAte			:=	MV_PAR06
	cCodRes				:=	MV_PAR07
	cLojaRes			:=	MV_PAR08
	cGeraP1				:=	MV_PAR09

	SetDefault(aReturn,cString)

	If nLastKey == 27
		Return
	Endif

	nTipo := If(aReturn[4]==1,15,18)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
	//?Processamento. RPTSTATUS monta janela com a regua de processamento. ?
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?

	RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

	Local nOrdem

	Processa ({||ALUFB6_A()}) // Monta arquivo temporario
	dbSelectArea(_cArqQry)
	SetRegua(nRegs)

	dbGoTop()


	//Criando o objeto que ir?gerar o conte?o do Excel
	oFWMsExcel := FWMSExcel():New()
	//Alterando atributos
	oFWMsExcel:SetFontSize(11)                 //Tamanho Geral da Fonte
	oFWMsExcel:SetFont("Calibri")                //Fonte utilizada
	//foFWMsExcel:SetBgGeneralColor("#FFFFFF")    //Cor de Fundo Geral - Branco
	oFWMsExcel:SetTitleBold(.T.)               //T?ulo Negrito
	//oFWMsExcel:SetTitleFrColor("#94eaff")      //Cor da Fonte do titulo - Azul Claro
	//oFWMsExcel:SetLineFrColor("#d4d4d4")       //Cor da Fonte da primeira linha - Cinza Claro
	//oFWMsExcel:Set2LineFrColor("#000000")      //Cor da Fonte da segunda linha - Preto

	//Aba 01 - Teste
	oFWMsExcel:AddworkSheet("Complemento") //N? utilizar n?ero junto com sinal de menos. Ex.: 1-
	//Criando a Tabela
	oFWMsExcel:AddTable("Complemento","Complemento de Pre? Resende")
	//Criando Colunas
	oFWMsExcel:AddColumn("Complemento","Complemento de Pre? Resende","Remessa"	,1,4)//Data //1 = Modo Texto - 2 = Valor sem R$ - 3 = Valor com R$ - 4 = Formato Data
	oFWMsExcel:AddColumn("Complemento","Complemento de Pre? Resende",""		,1,1)//NF
	oFWMsExcel:AddColumn("Complemento","Complemento de Pre? Resende",""		,1,3)//Vlr Unit
	oFWMsExcel:AddColumn("Complemento","Complemento de Pre? Resende",""		,1,3)//Vlr Total
	oFWMsExcel:AddColumn("Complemento","Complemento de Pre? Resende","Venda"	,1,4)//Data
	oFWMsExcel:AddColumn("Complemento","Complemento de Pre? Resende",""		,1,1)//NF
	oFWMsExcel:AddColumn("Complemento","Complemento de Pre? Resende",""		,1,2)//Quantidade
	oFWMsExcel:AddColumn("Complemento","Complemento de Pre? Resende",""		,1,3)//Vlr Unit
	oFWMsExcel:AddColumn("Complemento","Complemento de Pre? Resende",""		,1,3)//Vlr Total
	oFWMsExcel:AddColumn("Complemento","Complemento de Pre? Resende",""		,1,1)//SKU
	oFWMsExcel:AddColumn("Complemento","Complemento de Pre? Resende",""		,1,3)//Cliente
	oFWMsExcel:AddColumn("Complemento","Complemento de Pre? Resende",""		,1,3)//Valor Complemento
	//Criando as Linhas
	oFWMsExcel:AddRow("Complemento","Complemento de Pre? Resende"		,{"Data"	 			,"NF"						,"Valor Unit."				,"Valor Total"				,"Data"			,"NF"						,"Quantidade"				,"Valor Unit."				,"Valor Total"						,"SKU"						,"Cliente"			,"Valor do Complemento"})
	While !EOF()
		nTotVen		:=	Round(&(_cArqQry+"->VUNITVEN"),4)*Round(&(_cArqQry+"->QTDVEN"),4)
		nTotRem		:=	Round(&(_cArqQry+"->VUNITREM"),4)*Round(&(_cArqQry+"->QTDVEN"),4)
		nValComp	:=	Round(nTotVen,4) - Round(nTotRem,4)

		If &(_cArqQry+"->A1_COD")>=cClienteDe .AND. &(_cArqQry+"->A1_COD") <= cClienteAte .AND. nValComp > 0
			dDataRem	:=	StoD(&(_cArqQry+"->PAB_A_DNFO"))
			dDataRem	:=	DtoC(dDataRem)
			dDataven	:=	StoD(&(_cArqQry+"->PAB_A_DTFT"))
			dDataven	:=	DtoC(dDataven)

			/*
			BEGINDOC
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
			//?TILIZANDO O COMANDO ROUND() NOS CAMPOS DE VALORES       ?
			//?OIS O RELAT?IO ENVIADO PARA VALIDAÇÃO NO PROJETO SEMPRE?
			//?RREDONDA PARA DUAS CASAS                                ?
			//?ABIO SANTOS - 20/09/16                                  ?
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
			ENDDOC
			*/

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
			//?Verifica o cancelamento pelo usuario...                             ?
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?

			If lAbortPrint
				@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
				Exit
			Endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
			//?Impressao do cabecalho do relatorio. . .                            ?
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?

			If nLin > 55 // Salto de P?ina. Neste caso o formulario tem 55 linhas...
				Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
				nLin := 9
			Endif

			@nLin,000 pSay dDataRem
			@nLin,013 pSay &(_cArqQry+"->PAB_A_NFOR")
			@nLin,022 pSay &(_cArqQry+"->VUNITREM") 					PICTURE "@e 999,999,999.9999"
			@nLin,040 pSay nTotRem   									PICTURE "@e 999,999,999.9999"
			@nLin,060 pSay dDataven
			@nLin,073 pSay &(_cArqQry+"->PAB_A_NFFT")
			@nLin,084 pSay &(_cArqQry+"->QTDVEN")   					PICTURE "@e 999,999,999.9999"
			@nLin,099 pSay &(_cArqQry+"->VUNITVEN")   					PICTURE "@e 999,999,999.9999"
			@nLin,116 pSay nTotVen   	   								PICTURE "@e 999,999,999.9999"
			@nLin,136 pSay &(_cArqQry+"->PAB_A_PROD")
			@nLin,150 pSay&(_cArqQry+"->A1_NREDUZ")
			@nLin,173 pSay nValComp 							  		PICTURE "@e 999,999,999.9999"
			//aadd(_aArray,													{dDataRem				,&(_cArqQry+"->PAB_A_NFOR")	,&(_cArqQry+"->VUNITREM")	,nTotRem					,dDataven		,&(_cArqQry+"->PAB_A_NFFT")	,&(_cArqQry+"->QTDVEN")		,&(_cArqQry+"->VUNITVEN")	,nTotVen							,&(_cArqQry+"->PAB_A_PROD")	,&(_cArqQry+"->A1_NREDUZ") 			,SD2->D2_EMISSAO	,SD2->D2_DOC	,"Resende"			,nValComp})
			oFWMsExcel:AddRow("Complemento","Complemento de Pre? Resende"	,{dDataRem				,&(_cArqQry+"->PAB_A_NFOR")	,&(_cArqQry+"->VUNITREM")	,nTotRem					,dDataven		,&(_cArqQry+"->PAB_A_NFFT")	,&(_cArqQry+"->QTDVEN")		,&(_cArqQry+"->VUNITVEN")	,nTotVen							,&(_cArqQry+"->PAB_A_PROD")	,&(_cArqQry+"->A1_NREDUZ"), nValComp})
			nLin := nLin + 1 // Avanca a linha de impressao
		Endif
		dbSkip() // Avanca o ponteiro do registro no arquivo
	EndDo

	If cGeraP1 == 1
		//Ativando o arquivo e gerando o xml
		oFWMsExcel:Activate()
		oFWMsExcel:GetXMLFile(cArquivo2)
		//Abrindo o excel e abrindo o arquivo xml
		oExcel := MsExcel():New()           //Abre uma nova conex? com Excel
		oExcel:WorkBooks:Open(cArquivo2)     //Abre uma planilha
		oExcel:SetVisible(.T.)              //Visualiza a planilha
		oExcel:Destroy()                    //Encerra o processo do gerenciador de tarefas
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
	//?Finaliza a execucao do relatorio...                                 ?
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?

	SET DEVICE TO SCREEN

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
	//?Se impressao em disco, chama o gerenciador de impressao...          ?
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?

	If aReturn[5]==1
		dbCommitAll()
		SET PRINTER TO
		OurSpool(wnrel)
	Endif


	If cGeraCom	== 1
		If MsgYesNo("Deseja gerar as notas fiscais de Complemento ?")
			If MsgYesNo("As informações visualizadas no relat?io est? corretas ?")
				Processa( {||ALUFB6_B()}, "Aguarde...", "Gerando Notas Fiscais...",.F.)
				If lRet
					Processa( {||ALUFB6_C()}, "Aguarde...", "Gerando planilha Excel...",.F.)
				Endif
			Endif
		Endif
	Endif

	If Select(_cArqQry) > 0
		dbselectArea(_cArqQry)
		dbCloseArea()
	EndIf

	MS_FLUSH()

Return

Static Function ALUFB6_A()

	Local _nRet := 0
	Local _cQuery
	_cArqQry:= GetNextAlias()

	_cQuery :=	"SELECT "																						+ STR_PULA
	_cQuery += 	"PAB_A_ARM, PAB_A_DNFO,PAB_A_NFOR, "															+ STR_PULA
	_cQuery += 	"(SELECT D2_PRCVEN "																			+ STR_PULA
	_cQuery +=	"FROM "+RetSqlName("SD2")+" SD2 WHERE D2_FILIAL = '"+xFilial("SD2")+"' "						+ STR_PULA
	_cQuery +=	"AND D2_CLIENTE = SUBSTR(PAB_A_ARM,1,6) AND D2_LOJA = SUBSTR(PAB_A_ARM,7,2) "					+ STR_PULA
	_cQuery +=	"AND D2_DOC = PAB_A_NFOR AND D2_SERIE = PAB_A_SERO AND D2_COD = PAB_A_PROD AND SD2.D_E_L_E_T_ = ' ' )  AS VUNITREM, "		+ STR_PULA
	_cQuery +=	"SUM((SELECT PAB_A_QTD "																		+ STR_PULA
	_cQuery +=	"FROM "+RetSqlName("SD2")+" SD2 WHERE D2_FILIAL = '"+xFilial("SD2")+"' "						+ STR_PULA
	_cQuery +=	"AND D2_DOC = PAB_A_NFFT AND D2_SERIE = PAB_A_SERF "											+ STR_PULA
	_cQuery +=	"AND D2_COD = PAB_A_PROD  AND SD2.D_E_L_E_T_ = ' ' ))  AS QTDVEN, "														+ STR_PULA
	_cQuery +=	"(SELECT DISTINCT D2_PRCVEN "																	+ STR_PULA
	_cQuery +=	"FROM "+RetSqlName("SD2")+" SD2 WHERE D2_FILIAL = '"+xFilial("SD2")+"' "						+ STR_PULA
	_cQuery +=	"AND D2_DOC = PAB_A_NFFT AND D2_SERIE = PAB_A_SERF "											+ STR_PULA
	_cQuery +=	"AND D2_COD = PAB_A_PROD AND SD2.D_E_L_E_T_ = ' ' )  AS VUNITVEN, "														+ STR_PULA
	_cQuery +=	"PAB_A_SERO,PAB_A_DTFT, PAB_A_NFFT,PAB_A_SERF, PAB_A_PROD, "									+ STR_PULA
	_cQuery +=	"(SELECT DISTINCT A1_COD "																		+ STR_PULA
	_cQuery +=	"FROM  "+RetSqlName("SA1")+" SA1 , "+RetSqlName("SD2")+" SD2  WHERE A1_FILIAL = '"+xFilial("SA1")+"' AND D2_FILIAL = '"+xFilial("SD2")+"' "	+ STR_PULA
	_cQuery +=	"AND A1_COD = D2_CLIENTE AND A1_LOJA = D2_LOJA  AND D2_DOC = PAB_A_NFFT AND D2_SERIE = PAB_A_SERF AND D2_COD = PAB_A_PROD AND SD2.D_E_L_E_T_ = ' ' AND SA1.D_E_L_E_T_ = ' ') AS A1_COD, "			+ STR_PULA
	_cQuery +=	"(SELECT DISTINCT A1_LOJA "                                                                    	+ STR_PULA
	_cQuery +=	"FROM  "+RetSqlName("SA1")+" SA1 , "+RetSqlName("SD2")+" SD2  WHERE A1_FILIAL = '"+xFilial("SA1")+"' AND D2_FILIAL = '"+xFilial("SD2")+"' "	+ STR_PULA
	_cQuery +=	"AND A1_COD = D2_CLIENTE AND A1_LOJA = D2_LOJA  AND D2_DOC = PAB_A_NFFT AND D2_SERIE = PAB_A_SERF AND D2_COD = PAB_A_PROD AND SD2.D_E_L_E_T_ = ' ' AND SA1.D_E_L_E_T_ = ' ' ) AS A1_LOJA, "		+ STR_PULA
	_cQuery +=	"(SELECT DISTINCT A1_NREDUZ "																	+ STR_PULA
	_cQuery +=	"FROM  "+RetSqlName("SA1")+" SA1 , "+RetSqlName("SD2")+" SD2  WHERE A1_FILIAL = '"+xFilial("SA1")+"' AND D2_FILIAL = '"+xFilial("SD2")+"' "
	_cQuery +=	"AND A1_COD = D2_CLIENTE "																		+ STR_PULA
	_cQuery +=	"AND A1_LOJA = D2_LOJA  AND D2_DOC = PAB_A_NFFT AND D2_SERIE = PAB_A_SERF AND D2_COD = PAB_A_PROD AND SA1.D_E_L_E_T_ = ' ' AND SA1.D_E_L_E_T_ = ' ' ) AS A1_NREDUZ "								+ STR_PULA
	_cQuery += 	"FROM  "+RetSqlName("PAB")+" PAB WHERE PAB_FILIAL = '"+xFilial("PAB")+"' "						+ STR_PULA
	_cQuery += 	"AND  PAB_A_NFFT <> ' '  AND PAB_A_DTFT "														+ STR_PULA
	_cQuery += 	"BETWEEN   '"+DtoS(MV_PAR01)+"' AND  '"+DtoS(MV_PAR02)+ "' "									+ STR_PULA
	_cQuery += 	"AND PAB.D_E_L_E_T_ = ' ' "																		+ STR_PULA
	_cQuery += 	"GROUP BY PAB_A_ARM, PAB_A_NFFT, PAB_A_SERF, PAB_A_DTFT, PAB_A_DNFO,PAB_A_NFOR, PAB_A_SERO,PAB_A_PROD "											+ STR_PULA
	_cQuery += 	"ORDER BY PAB_A_DTFT "																			+ STR_PULA

	MemoWrit("ALUFTB6_A.SQL",_cQuery)
	_cQuery := ChangeQuery(_cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,_cQuery),_cArqQry,.F.,.T.)
	DbSelectArea(_cArqQry)
	Count to nRegs

Return

Static Function ALUFB6_B()

	dbSelectArea(_cArqQry)
	dbGoTop()

	If nRegs > 0
		While !Eof()


			nTotVen	:=	Round(&(_cArqQry+"->VUNITVEN"),4)*Round(&(_cArqQry+"->QTDVEN"),4)
			nTotRem	:=	Round(&(_cArqQry+"->VUNITREM"),4)*Round(&(_cArqQry+"->QTDVEN"),4)
			nValComp	:=	Round(nTotVen,4) - Round(nTotRem,4)
			If &(_cArqQry+"->A1_COD")>=cClienteDe .AND. &(_cArqQry+"->A1_COD") <= cClienteAte .AND. nValComp > 0
				ConOut("Inicio: "+Time())
				lMsErroAuto := .F.
				cDocPed := GetSxeNum("SC5","C5_NUM")
				RollBAckSx8()
				aCabec := {}
				aItens := {}
				aadd(aCabec,{"C5_NUM"		,cDocPed						,Nil})
				aadd(aCabec,{"C5_TIPO"		,"C"							,Nil})
				aadd(aCabec,{"C5_CLIENTE"	,cCodRes						,Nil})
				aadd(aCabec,{"C5_LOJACLI"	,cLojaRes						,Nil})
				aadd(aCabec,{"C5_CRWTIPO"	,cC5crwtp						,Nil})
				aadd(aCabec,{"C5_MENNOTA"	,cMenNota						,Nil})
				aadd(aCabec,{"C5_LOJAENT"	,cLojaRes						,Nil}) 
				aadd(aCabec,{"C5_TPCOMPL"	,"1"      						,Nil}) // - TIPO DE COMPLEMENTO 1 - PRECO - CORRECAO P12 - LUIZ CESAR - 20/03/2018

				aLinha := {}

				aadd(aLinha,{"C6_ITEM"		,StrZero(1,2)					,Nil})
				aadd(aLinha,{"C6_PRODUTO"	,&(_cArqQry+"->PAB_A_PROD")		,Nil})
				aadd(aLinha,{"C6_NFORI"		,&(_cArqQry+"->PAB_A_NFOR")		,Nil})
				aadd(aLinha,{"C6_SERIORI"	,&(_cArqQry+"->PAB_A_SERO")		,Nil})		//Chamado: 357307 - Andre - Correcao da insercao do numero de serie
				aadd(aLinha,{"C6_QTDVEN"	,1								,Nil})
				aadd(aLinha,{"C6_PRCVEN"	,Round(nValComp,4)				,Nil})
				aadd(aLinha,{"C6_VALOR"		,Round(nValComp,2)				,Nil})
				aadd(aLinha,{"C6_TES"		,cTes							,Nil})
				aadd(aItens,aLinha)
				MATA410(aCabec,aItens,3)
				If lMsErroAuto
					//ConOut("Incluido com sucesso! "+cDocPed)
					//Alert(cDocPed)
					//Else
					ConOut("Erro na inclusao!")
					Alert("Corrija os erros informados na janela a seguir e tente novamente !")
					lRet	:=	.F.
					MostraErro()
					Return
				Endif

				//GERA NOTA FISCAL DE SA?A
				aPvlNfs := {}
				cSerie  := "1"

				CONOUT("INICIO PROCESSAMENTO DE NOTAS FISCAIS")

				nItemNf := a460NumIt(cSerie)

				//abre o cabecalho dos pedidos
				SC5->(DbSetOrder(1))
				SC5->(MsSeek(xFilial("SC5")+cDocPed))
				//abre os itens dos pedidos
				SC6->(dbSetOrder(1))
				SC6->(MsSeek(xFilial("SC6")+cDocPed+StrZero(1,2)))

				SC9->(DbSetOrder(1))
				SE4->(DbSetOrder(1))
				SE4->(MsSeek(xFilial("SE4")+SC5->C5_CONDPAG) )  //FILIAL+CONDICAO PAGTO

				SB1->(DbSetOrder(1))
				SB1->(MsSeek(xFilial("SB1")+SC6->C6_PRODUTO))    //FILIAL+PRODUTO

				SB2->(DbSetOrder(1))
				SB2->(MsSeek(xFilial("SB2")+SC6->(C6_PRODUTO+C6_LOCAL))) //FILIAL+PRODUTO+LOCAL

				SF4->(DbSetOrder(1))
				SF4->(MsSeek(xFilial("SF4")+SC6->C6_TES))   //FILIAL+TES

				nValComp := SC9->C9_PRCVEN
				If ( SC5->C5_MOEDA <> 1 )
					nValComp := xMoeda(nValComp,SC5->C5_MOEDA,1,dDataBase)
				EndIf
				CONOUT(ALLTRIM(STR(SC9->C9_QTDLIB)+"-"+SC9->C9_NFISCAL))
				Aadd(aPvlNfs,{ 	SC9->C9_PEDIDO	,;
				SC9->C9_ITEM					,;
				SC9->C9_SEQUEN	   				,;
				SC9->C9_QTDLIB					,;
				nValComp					   	,;
				SC9->C9_PRODUTO	   				,;
				.f.								,;
				SC9->(RecNo())					,;
				SC5->(RecNo())					,;
				SC6->(RecNo())					,;
				SE4->(RecNo())					,;
				SB1->(RecNo())					,;
				SB2->(RecNo())					,;
				SF4->(RecNo())					})

				//EMITE A ULTIMA NF
				cNota := MaPvlNfs(aPvlNfs,cserie, .F.    , .F.    , .F.     , .T.    , .F.    , 0      , 0          , .F.  ,.F.)
				cDocSD2		:=	SC9->C9_NFISCAL
				dEmisSD2	:=	SC9->C9_DATALIB
				//ZERA O ARRAY E VAI PARA O PR?IMO REGISTRO
				aPvlNfs := {}
				//Alert("Por favor anote o n?ero da nota fiscal gerada " +SD2->D2_DOC)
				aadd(_aArray,{dDataRem,&(_cArqQry+"->PAB_A_NFOR"),&(_cArqQry+"->VUNITREM"),nTotRem,dDataven,&(_cArqQry+"->PAB_A_NFFT"),&(_cArqQry+"->QTDVEN"),&(_cArqQry+"->VUNITVEN"),nTotVen,&(_cArqQry+"->PAB_A_PROD"),&(_cArqQry+"->A1_NREDUZ"),dEmisSD2,cDocSD2,GetAdvFVal("SA1",{"A1_NREDUZ"},xFilial("SA1")+cCodRes+cLojaRes,1),nValComp})
				ConOut("Complemento de Pre? Resende. Pedido: "+cDocPed+" Nota Fiscal "+cDocSD2)
				If Len(Alltrim(SD2->D2_DOC)) > 0
					lRet	:=	.T.
				Endif
				//FIM GERAÇÃO DE NOTA FISCAL DE SA?A
			Endif
			dbSelectArea(_cArqQry)
			dbSkip()
		End
	EndIf
	//Alert("Anote o n?ero das notas fiscais de complemento de pre? geradas. ")
	ConOut("Complemento de pre? Resende.Registros processados "+Str(nRegs)+".")

Return


Static Function ALUFB6_C()

	Local _nI	:=	0

	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ?
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
	±ÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
	±±?rograma  ?LUFB6_C  ?utor  ?abio Santos        ?Data ? 10/03/16   º±?
	±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±?
	±±?esc.     ?ria planilha Excel utilizando objeto xml com base em       º±?
	±±?         ?nformacoes complemento NF Resende                          º±?
	±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±?
	±±?so       ?ALUFATB6                                                   º±?
	±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±?
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß?
	*/


	If Len(_aArray) > 0

		//Criando o objeto que ir?gerar o conte?o do Excel
		oFWMsExcel := FWMSExcel():New()
		//Alterando atributos
		oFWMsExcel:SetFontSize(11)                 //Tamanho Geral da Fonte
		oFWMsExcel:SetFont("Calibri")                //Fonte utilizada
		//foFWMsExcel:SetBgGeneralColor("#FFFFFF")    //Cor de Fundo Geral - Branco
		oFWMsExcel:SetTitleBold(.T.)               //T?ulo Negrito
		//oFWMsExcel:SetTitleFrColor("#94eaff")      //Cor da Fonte do titulo - Azul Claro
		//oFWMsExcel:SetLineFrColor("#d4d4d4")       //Cor da Fonte da primeira linha - Cinza Claro
		//oFWMsExcel:Set2LineFrColor("#000000")      //Cor da Fonte da segunda linha - Preto

		//Aba 01 - Teste
		oFWMsExcel:AddworkSheet("Complemento") //N? utilizar n?ero junto com sinal de menos. Ex.: 1-
		//Criando a Tabela
		oFWMsExcel:AddTable("Complemento","Complemento de Pre? Resende")
		//Criando Colunas
		oFWMsExcel:AddColumn("Complemento","Complemento de Pre? Resende","Remessa"		,1,4)//Data //1 = Modo Texto - 2 = Valor sem R$ - 3 = Valor com R$ - 4 = Formato Data
		oFWMsExcel:AddColumn("Complemento","Complemento de Pre? Resende",""			,1,1)//NF
		oFWMsExcel:AddColumn("Complemento","Complemento de Pre? Resende",""			,1,3)//Vlr Unit
		oFWMsExcel:AddColumn("Complemento","Complemento de Pre? Resende",""			,1,3)//Vlr Total
		oFWMsExcel:AddColumn("Complemento","Complemento de Pre? Resende","Venda"		,1,4)//Data
		oFWMsExcel:AddColumn("Complemento","Complemento de Pre? Resende",""			,1,1)//NF
		oFWMsExcel:AddColumn("Complemento","Complemento de Pre? Resende",""			,1,2)//Quantidade
		oFWMsExcel:AddColumn("Complemento","Complemento de Pre? Resende",""			,1,3)//Vlr Unit
		oFWMsExcel:AddColumn("Complemento","Complemento de Pre? Resende",""			,1,3)//Vlr Total
		oFWMsExcel:AddColumn("Complemento","Complemento de Pre? Resende",""			,1,1)//SKU
		oFWMsExcel:AddColumn("Complemento","Complemento de Pre? Resende",""			,1,3)//Cliente
		oFWMsExcel:AddColumn("Complemento","Complemento de Pre? Resende","Complemento"	,1,4)//Data
		oFWMsExcel:AddColumn("Complemento","Complemento de Pre? Resende",""			,1,1)//NF
		oFWMsExcel:AddColumn("Complemento","Complemento de Pre? Resende",""			,1,1)//Cliente
		oFWMsExcel:AddColumn("Complemento","Complemento de Pre? Resende",""			,1,3)//Valor Complemento
		//Criando as Linhas
		oFWMsExcel:AddRow("Complemento","Complemento de Pre? Resende"		,{"Data"	 			,"NF"						,"Valor Unit."				,"Valor Total"				,"Data"			,"NF"						,"Quantidade"				,"Valor Unit."				,"Valor Total"						,"SKU"						,"Cliente"							,"Data"				,"NF"     		,"Cliente"			,"Complemento"	})
		For _nI	:= 1 to Len(_aArray)
			//aadd(_aArray,													{dDataRem				,&(_cArqQry+"->PAB_A_NFOR")	,&(_cArqQry+"->VUNITREM")	,nTotRem					,dDataven		,&(_cArqQry+"->PAB_A_NFFT")	,&(_cArqQry+"->QTDVEN")		,&(_cArqQry+"->VUNITVEN")	,nTotVen							,&(_cArqQry+"->PAB_A_PROD")	,&(_cArqQry+"->A1_NREDUZ") 			,SD2->D2_EMISSAO	,SD2->D2_DOC	,"Resende"			,nValComp})
			oFWMsExcel:AddRow("Complemento","Complemento de Pre? Resende"	,{_aArray[_nI][1]		,_aArray[_nI][2]				,_aArray[_nI][3]				,_aArray[_nI][4]				,_aArray[_nI][5]	,_aArray[_nI][6]				,_aArray[_nI][7]          	,_aArray[_nI][8]           	,_aArray[_nI][9]						,_aArray[_nI][10]			,_aArray[_nI][11]  		  			,_aArray[_nI][12]	,_aArray[_nI][13],_aArray[_nI][14]	,_aArray[_nI][15]})
		Next
		//Ativando o arquivo e gerando o xml
		oFWMsExcel:Activate()
		oFWMsExcel:GetXMLFile(cArquivo)
		//Abrindo o excel e abrindo o arquivo xml
		oExcel := MsExcel():New()           //Abre uma nova conex? com Excel
		oExcel:WorkBooks:Open(cArquivo)     //Abre uma planilha
		oExcel:SetVisible(.T.)              //Visualiza a planilha
		oExcel:Destroy()                    //Encerra o processo do gerenciador de tarefas
	Endif
	RestArea(aArea)
Return
