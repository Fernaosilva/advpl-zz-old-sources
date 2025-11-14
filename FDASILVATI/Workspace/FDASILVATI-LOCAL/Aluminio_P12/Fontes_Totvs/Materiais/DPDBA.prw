// #########################################################################################
// Projeto:
// Modulo :
// Fonte  : DPDBA
// ---------+-------------------+-----------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+-----------------------------------------------------------
// 29/02/16 | Jonatas Almeida   | Declaração do Programa Desenvolve
// ---------+-------------------+-----------------------------------------------------------
// referência:
// http://tdn.totvs.com/display/public/PROT/FIS0001_Parcela_Incentivada_Desenvolve_BA
// -----------------------------------------------------------------------------------------

#define EOL chr(13) + chr(10)

#include "protheus.ch"
#include "apwizard.ch"
#include "fileio.ch"
#include "totvs.ch"
#include "topconn.ch"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} DPDBA
Declaração do Programa Desenvolve - DPD (BA)

@author    Jonatas Almeida
@version   1.xx
@since     29/02/2016
/*/
//------------------------------------------------------------------------------------------
//MV_USASPED	= T Indica uso do SPED - Fiscal
//MV_P9AUTO		= T Informa se as linhas referentes aos valores do ICMS Complementar serao geradas automaticamente na apuracao do ICMS
//MV_P9SPED		= T Indica se os arquivos P9AUTOTEXT devem ser processados quando o parametro MV_USASPED estiver configurado como T (True)

//MV_DSVIC		= CFOP's que serão considerados como créditos não vinculados ao Desenvolve.
//MV_DSVEC		= CFOP's que serão considerados como débitos não vinculados ao Desenvolve.
//MV_DSVIND		= CFOP’s considerados como industrialização de terceiros (cálculo do fator para Desenvolve).
//MV_DESENV		= Configurações para processamento e calculo das operações enquadradas no Incentivo Fiscal: Desenvolve / BA

//MV_ESTADO		= Sigla do estado da empresa usuaria do Sistema, para efeito de calculo de ICMS (7, 12 ou 18%). / BA
//				exemplo:{"01/06/2023",90,10,70,1,5,10,,"DSV",}

//MV_RESF3FT	= Indica se, na apuração de ICMS-ST, as informações serão consideradas da tabela SF3 (Livros Fiscais) ou da tabela SFT
//				(Itens Livros Fiscais) para o campo Créd./Déb. Substituição tributária   (CREDST).
//				Este parâmetro foi criado para que seja possível, na mesma Nota Fiscal, haver dois ou mais itens de produtos com ST,
//				com os campos Créd./Déb. Substituição tributária diferentes. Este campo não faz parte da chave principal, portanto
//				os itens podem ser aglutinados considerando a informação somente do primeiro item referente a este campo.
//------------------------------------------------------------------------------------------

function DPDBA()
	Local oNo 		:= LoadBitmap( GetResources(), "LBNO" )
	Local oOk 		:= LoadBitmap( GetResources(), "LBTIK" )
	
	Local nPanel
	Local oTMultiGet

	Local nx
	local cTitulo	:= "A Declaração do Programa Desenvolve é o Informativo Econômico Fiscal que deve ser apresentado " + EOL +;
		"pelos contribuintes beneficiados pelo Programa de Desenvolvimento e de Integração Econômica " + EOL +;
		"do Estado da Bahia (DESENVOLVE), mensalmente até o dia 15 do mês subseqüente referente às " + EOL +;
		"operações do mês anterior. Este prazo foi estabelecido na Portaria 207/2009." + EOL + EOL +;
		"Este programa tem como objetivo permitir que o contribuinte beneficiado possa emitir o" + EOL +;
		"'documento específico' definido no § 1º. do Art. 5º do Decreto nº. 8.205; ou seja," + EOL +;
		"a declaração de apuração do programa desenvolve."
	
	private lWiz		:= .F.
	private aDesenv		:= &(GetNewPar('MV_DESENV','{}'))
	private cE2Prefix	:= iif(len(allTrim(aDesenv[9])) == 0,space(tamSX3("E2_PREFIXO")[01]),aDesenv[9])
	private cConteudo	:= ""
	private cMsg		:= ""

	private aCB1		:= {}
	private aLograd		:= tpLograd()				// Tipos de logradouros
	
	private aTitulos	:= {}

	private aPanel2		:= {}
	private aPanel3		:= {}
	private aPanel4		:= {}
	private aPanel5		:= {}
	private aPanel6		:= {}
	private nHandle		:= -1

	private cMvEstado 	:= superGetMv("MV_ESTADO")
	private lResF3FT	:= getNewPar("MV_RESF3FT",.F.)
	
	//--< variáveis PAINEL 2 >---------------------------------------------------------------------------
	private oP3Get1, oP3Get2, oP3Get3, oP3Get4, oP3Get5
	private cNome		:= space(35)				// Nome do responsavel pela declaracao
	private cCPF		:= space(11)				// Numero do CPF do responsavel
	private cUFCont		:= space(02)				// Sigla da Unidade da Federacao do responsavel
	private cCodMun		:= space(05)				// Codigo do municipio do responsavel
	private cCRC		:= space(07)				// Número do CRC do contador
	private cUFRes		:= space(02)				// Unidade da Federação do CRC do Contabilista
	private cEndereco	:= space(30)				// Descrição do logradouro - Endereco
	private cBairro		:= space(16)				// Bairro do logradouro
	private cNumEnd		:= space(10)				// Número do logradouro
	private cCEP		:= space(08)				// Número de CEP do Contabilista
	private cMunicip	:= space(30)				// Descricao do Municipio do Contabilista - Cidade
	private cDDD		:= space(04)				// Numero de DDD do Contabilista
	private cNumTel		:= space(08)				// Numero de Telefone do Contabilista
	private cRamal		:= space(04)				// Numero de Ramal do Contabilista
	private cTipoEnd	:= ""						// Tipo de Endereco
	private cTPLog		:= space(03)				// Tipo de logradouro do responsavel
	
	//--< variáveis PAINEL 3 >---------------------------------------------------------------------------
	private dDTIniVig	:= ctod("  /  /    ")		// Data de inicio vigencia da resolucao
	private cTJLP		:= space(04)				// Percentual da TJLP
	private cNumRes		:= space(12)				// Numero da resolucao
	private dFruiIni	:= ctod("  /  /    ") 		// Data Inicio Vigência do prazo de fruição do benefício
	private dDtFruiFim	:= ctod("  /  /    ") 		// Data Fim Vigência do prazo de fruição do benefício
	private cFruicao	:= space(3)					// Fruicao
	private cCarenc		:= space(2)					// Carencia
	Private dPisoIni	:= ctod("  /  /    ")		// Data Inicio Piso Mensal
	private dPisoFim	:= ctod("  /  /    ")		// Data Fim Piso Mensal
	private nValPiso	:= 0						// Valor piso mensal
	private cMesDec		:= space(02)				// mes declaracao
	private cAnoDec		:= space(04)				// ano declaracao
	private cMesRef		:= space(02)				// mes referencia
	private cAnoRef		:= space(04)				// ano referencia
	private nSaldo		:= 0
	private nVlIncent	:= 0
	private nVlICMDl	:= 0
	private nVlICMNDl	:= 0
	private nVlNomDil	:= 0
	private nVlDlAtu	:= 0
	private nVlAtuPg	:= 0
	private dDtPgto		:= ctod("  /  /    ")
	
	//--< variáveis PAINEL 4 >---------------------------------------------------------------------------
	private cArqTXT		:= "Adpd.txt" + space(21)	// nome do arquivo
	private cCaminho	:= "C:\" + space(47)		// salvar arquivo em
	private cAnoLay		:= "2012"					// ano do layout
	private cVerDPD		:= "122W"					// versao do sistema dpd que analisou o documento
	private cLogin		:= space(12)				// login
	private cSenha		:= space(07)				// senha
	
	private cCombo2, cCombo3
	
	//--< variáveis PAINEL 5 >---------------------------------------------------------------------------
	private aFilial //:= {{.F., "1"},{.F., "2"}}
	private oLbFil
	private oChkTWiz
	private oChkIWiz
	private lMarc		:= .F.
	private lChkIWiz	:= .F.
	
	private oWizard
	private oChkRet
	private lChkRet		:= .F.
	private oChkBai
	private lChkBai		:= .F.
	private oChkPar
	private lChkPar		:= .F.
	
	private nRadDec
	
	private nTotReg		:= 0
	private aIncent		:= {}
	private nQtdMsg		:= 0
	
	private aCB2		:= {}
	private aCB3		:= {}
	private oCombo3
	private oCombo4
	private aClasse		:= {}
	private aModEnq		:= {}
	private aMunicip	:= {}
	private aCC2		:= {}
	
	private oGet10
	
	//--< PRE-VALIDACOES >---------------------------------------------
	if empty( &(GetNewPar('MV_DESENV','{}')))
		alert( "O parâmetro MV_DESENV deve ser preenchido com as informações do Incentivo Fiscal" )
		return .F.
	Endif
	
	if(upper(allTrim(cMvEstado)) <> "BA")
		alert("Por favor, verifique a configuração do parâmetro MV_ESTADO (Somente BA-Bahia).")
		return .F.
	endIf
	
	if(SB5->(fieldPos("B5_PROJDES")) == 0)
		alert("O campo B5_PROJDES deve ser criado no Dicionário de Dados.")
		return .F.
	endIf
	
	if(!lResF3FT)
		alert("Por favor, verifique a configuração do parâmetro MV_RESF3FT (Somente .T.)")
		return .F.
	endIf
	
	//--< FILIAIS >---------------------------------------------
	aArea	:= getArea()
	aFilial	:= {}
	lOK		:= .F.
	SM0->(dbGoTop())
	while(SM0->(!eof()))
		iif(cEmpAnt == SM0->M0_CODIGO .and. SM0->M0_CODFIL == cFilAnt,lOK := .T.,lOK := .F.)
		aadd(aFilial,{lOK, SM0->M0_CODIGO, upper(allTrim(SM0->M0_NOME)), upper(allTrim(SM0->M0_FILIAL))})
		SM0->(dbSkip())
	endDo
	restArea(aArea)
	
	//--< PAINEL 1 >---------------------------------------------
	DEFINE WIZARD oWizard TITLE "DPD Bahia" HEADER "DECLARAÇÃO MENSAL DE APURAÇÃO DO PROGRAMA DESENVOLVE (DPD)" MESSAGE " ";
		TEXT cTitulo PANEL;
		NEXT	{|| .T.};
		FINISH	{|| .T.}
			
	//--< PAINEL 2 >---------------------------------------------
	CREATE PANEL oWizard HEADER "Sócio ou Responsável Legal" MESSAGE "Por favor, preencha todas as informações corretamente" PANEL;
		BACK {|| .T.};
		NEXT {|| vldPnl1()}
		
	oScrP2 := tScrollBox():New(oWizard:oMPanel[2],10,10,125,280,.T.,.F.,.T.)
	@ 8, 125 TO 32,245 OF oScrP2 PIXEL // LINHA

	oGet1 := TGet():New(10,10,{|u| IIF(PCount()>0,cCPF:=u,cCPF)},oScrP2,080,009,"@R 999.999.999-99",{|| CGC(cCPF)},,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"cCPF",,,,.T.,,,"CPF:",1)
	oGet1:BHelp := {|| ShowHelpCpo("oGet1",;
		{"Texto Linha 1" + EOL + "Texto Linha 2"},2,;
		{"Solução Linha 1"},2)}
		
	oGet2 := TGet():New(10,130,{|u| IIF(PCount()>0,cCRC:=u,cCRC)},oScrP2,080,009,"@!",{|| },,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"cCRC",,,,.T.,.F.,,"CRC:",1)
	oGet3 := TGet():New(10,220,{|u| IIF(PCount()>0,cUFCont:=u,cUFCont)},oScrP2,020,009,"@!",,,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"cUFCont",,,,.T.,,,"UF:",1)
	oGet3:CF3 := "12"
	oGet4 := TGet():New(35,10,{|u| IIF(PCount()>0,cNome:=u,cNome)},oScrP2,110,009,"@!",,,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"cNome",,,,.T.,,,"Nome:",1)
	oGet5 := TGet():New(35,130,{|u| IIF(PCount()>0,cDDD:=u,cDDD)},oScrP2,020,009,"9999",,,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"cDDD",,,,.T.,,,"DDD:",1)
	oGet5 := TGet():New(35,160,{|u| IIF(PCount()>0,cNumTel:=u,cNumTel)},oScrP2,050,009,"99999999",,,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"cNumTel",,,,.T.,,,"Tel:",1)
	oGet6 := TGet():New(35,220,{|u| IIF(PCount()>0,cRamal:=u,cRamal)},oScrP2,020,009,"9999",,,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"cRamal",,,,.T.,,,"Ramal:",1)
		
	aCB1 := {}
	for nx:=1 to len(aLograd)
		aadd(aCB1,aLograd[nx][2])
	next nx
		
	cTipoEnd := aCB1[1]
	cTPLog := aLograd[ascan(aLograd,{|x| x[2] == cTipoEnd})][1]
	oCombo1 := TComboBox():New(60,10,{|u|if(PCount()>0,cTipoEnd:=u,cTipoEnd)},aCB1,080,09,oScrP2,,{|| cTPLog := aLograd[ascan(aLograd,{|x| x[2] == cTipoEnd})][1]},,,,.T.,,,,,,,,,'cTipoEnd',"Tipo de Endereço:",1)
	oGet7  := TGet():New(60,100,{|u| IIF(PCount()>0,cEndereco:=u,cEndereco)},oScrP2,110,009,"@!",,,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"cEndereco",,,,.T.,,,"Endereço:",1)
	oGet8  := TGet():New(60,220,{|u| IIF(PCount()>0,cNumEnd:=u,cNumEnd)},oScrP2,020,009,"@R 999999999",,,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"cNumEnd",,,,.T.,,,"Número:",1)
	oGet9  := TGet():New(85,10,{|u| IIF(PCount()>0,cBairro:=u,cBairro)},oScrP2,080,009,"@!",,,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"cBairro",,,,.T.,,,"Bairro:",1)
	
	oGet10 := TGet():New(85,100,{|u| IIF(PCount()>0,cUFRes:=u,cUFRes)},oScrP2,020,009,"@!",,,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"cUFRes",,,,.T.,,,"UF:",1)
	oGet10:CF3		:= "12"
	oGet10:bChange	:= {|| aMunicip := getEstado(cUFRes),oCombo4:setItems(aMunicip),oCombo4:nAt := 1}
	
	oCombo4 := TComboBox():New(85,125,{|u|if(PCount()>0,cCodMun:=u,cCodMun)},aMunicip,085,09,oScrP2,,,,,,.T.,,,,,,,,,'cCodMun',"Município",1)
	oCombo4:bChange	:= {|| iif(oCombo4:nAt <> 0,cCodMun := aCC2[oCombo4:nAt][2],nil)}

	oGet13 := TGet():New(85,220,{|u| IIF(PCount()>0,cCEP:=u,cCEP)},oScrP2,030,009,"@R 99999-999",,,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"cCEP",,,,.T.,,,"CEP:",1)
		
	//--< PAINEL 3 >---------------------------------------------
	CREATE PANEL oWizard HEADER "Dados da Resolução" MESSAGE "Por favor, preencha todas as informações corretamente" PANEL;
		BACK	{|| .T.};
		NEXT	{|| vldPnl2()};
		FINISH	{|| .T.};
		EXEC	{|| .T.}
	oScrP3 := tScrollBox():New(oWizard:oMPanel[3],10,10,125,280,.T.,.F.,.T.)
			
	oGet14 := TGet():New(10,10,{|u| IIF(PCount()>0,dDTIniVig:=u,dDTIniVig)},oScrP3,080,009,"D",,,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"dDTIniVig",,,,.T.,,,"Data início da vigência da Resolução:",1)
	oGet15 := TGet():New(10,110,{|u| IIF(PCount()>0,cTJLP:=u,cTJLP)},oScrP3,070,009,"@R 9999",,,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"cTJLP",,,,.T.,,,"% da TJLP na Resolução:",1)
	oGet16 := TGet():New(10,190,{|u| IIF(PCount()>0,cNumRes:=u,cNumRes)},oScrP3,080,009,"@R 999" + "/" + allTrim(str(year(dDataBase))),,,,,.F.,,.T.,,.F.,{|| },.F.,.F.,,.F.,.F.,,"cNumRes",,,,.T.,,,"Número da Resolução:",1)
		
	oGrp01 := TGroup():New(35,10,60,180,'Vigência do prazo de fruição do benefício',oScrP3,,,.T.)
	oGet17 := TGet():New(45,20,{|u| IIF(PCount()>0,dFruiIni:=u,dFruiIni)},oGrp01,050,009,"D",,,,,.F.,,.T.,,.F.,{|| },.F.,.F.,,.F.,.F.,,"dFruiIni",,,,.T.,,,"Início:",2)
	oGet18 := TGet():New(45,100,{|u| IIF(PCount()>0,dDtFruiFim:=u,dDtFruiFim)} ,oGrp01,050,009,"D",,,,,.F.,,.T.,,.F.,{|| .F.},.F.,.F.,,.F.,.F.,,"dDtFruiFim",,,,.T.,,,"Fim:",2)

	oCombo2 := TComboBox():New(35,190,{|u|if(PCount()>0,cCombo2:=u,cCombo2)},modEnquad(),080,09,oScrP3,,{|| iif(oCombo2:nat == 4,oCombo3:setItems(classeEn(.T.)),oCombo3:setItems(classeEn(.F.)))},,,,.T.,,,,,,,,,'cCombo2',"Modalidade de enquadramento:",1)

	oGrp02 := TGroup():New(65,10,90,180,'Prazo',oScrP3,,,.T.)
	oGet19 := TGet():New(73,20,{|u| IIF(PCount()>0,cFruicao:=u,cFruicao)},oGrp02,030,009,"@R 999",,,,,.F.,,.T.,,.F.,,.F.,.F.,{|| dDtFruiFim := UltimoDia(MonthSub(MonthSum(dFruiIni,val(cFruicao)),1))},.F.,.F.,,"cFruicao",,,,.T.,,,"Fruição (meses):",2)
	oGet20 := TGet():New(73,100,{|u| IIF(PCount()>0,cCarenc:=u,cCarenc)},oGrp02,030,009,"@R 99",,,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"cCarenc",,,,.T.,,,"Carência (anos):",2)
	
	oCombo3 := TComboBox():New(65,190,{|u|if(PCount()>0,cCombo3:=u,cCombo3)},classeEn(.F.),080,09,oScrP3,,{|| },,,,.T.,,,,,,,,,'cCombo3',"Classe de enquadramento:",1)
	
	oGrp04 := TGroup():New(95,10,120,270,'Piso Mensal',oScrP3,,,.T.)
	oGet29 := TGet():New(103,020,{|u| IIF(PCount()>0,dPisoIni:=u,dPisoIni)},oGrp04,050,009,"D",,,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"dPisoIni",,,,.T.,,,"Início:",2)
	oGet30 := TGet():New(103,100,{|u| IIF(PCount()>0,dPisoFim:=u,dPisoFim)},oGrp04,050,009,"D",,,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"dPisoFim",,,,.T.,,,"Fim:",2)
	oGet31 := TGet():New(103,170,{|u| IIF(PCount()>0,nValPiso:=u,nValPiso)},oGrp04,070,009,"@E 9,999,999,999.99",,,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"nValPiso",,,,.T.,,,"Valor Piso",2)

	//--< PAINEL 4 >---------------------------------------------
	CREATE PANEL oWizard HEADER "Dados da Declaração" MESSAGE "Por favor, preencha todas as informações corretamente" PANEL;
		BACK	{|| .T.};
		NEXT	{|| iif(nSaldo < nValPiso,(alert("O valor do 'Saldo Apurado' deverá ser maior que o Piso Mensal."),.F.),.T.) .and. iif(nQtdMsg <= 150,.T.,(alert("Limite de caracteres excedido no campo 'Observações'."),.F.)) .and. vldFruic() .and. vldParc()};
		FINISH	{|| .T.};
		EXEC	{|| .T.}

	aTFolder := {'Declaração', 'Liquidação de Parcelas', 'Observação'}
  	oTFolder := TFolder():New(00,10,aTFolder,,oWizard:oMPanel[4],,,,.T.,,280,135)
	
	oScrP4 := tScrollBox():New(oTFolder:aDialogs[1],00,00,125,280,.T.,.F.,.F.)
	
	nRadDec := 1
	aItens := {'Declaração com movimento','Declaração sem movimento (Saldo apurado CREDOR no período)'}
	oRadio := TRadMenu():New (10,10,aItens,,oScrP4,,,,,,,,170,12,,,,.T.)
	oRadio:bSetGet := {|u|Iif (PCount()==0,nRadDec,nRadDec:=u)}
		
	oChkRet := TCheckBox():New(35,10,'A declaração é uma retificação de outra declaração já prestada',,oScrP4,170,09,,,,,,,,.T.,,,)
	oChkRet:bSetGet		:= {|| lChkRet}
	oChkRet:bLClicked	:= {|| lChkRet := !lChkRet }
	oChkRet:bWhen		:= {|| .T. }
	//oChkRet:bValid	:= {|| }
	
	oChkBai := TCheckBox():New(45,10,'A declaração é por motivo de baixa do programa',,oScrP4,150,09,,,,,,,,.T.,,,)
	oChkBai:bSetGet		:= {|| lChkBai}
	oChkBai:bLClicked	:= {|| lChkBai := !lChkBai}
	oChkBai:bWhen		:= {|| .T. }
	
	//--< ABA1 >---------------------------------------------
	oGrp05 := TGroup():New(58,10,117,270,'Apuração',oScrP4,,,.T.)
	
	dDTSub := MonthSub(ctod("01" + "/" + cMesDec + "/" + cAnoDec),1)
	oGet21 := TGet():New(70,15,{|u| IIF(PCount()>0,cMesDec:=u,cMesDec)},oScrP4,020,009,"@R 99",,,,,.F.,,.T.,,.F.,,.F.,.F.,{|| dDTSub := MonthSub(ctod("01" + "/" + cMesDec + "/" + cAnoDec),1), cMesRef := strZero(Month(dDTSub),2), cAnoRef := allTrim(str(Year(dDTSub)))},.F.,.F.,,"cMesDec",,,,.T.,,,"Mês da declaração:",1)
	oGet22 := TGet():New(77,36,{|u| IIF(PCount()>0,cAnoDec:=u,cAnoDec)},oScrP4,030,009,"@R 9999",{|| iif(vldFruic(),(setValores(IncentBA(dDTSub,ultimoDia(dDTSub))),.T.),.F.)},,,,.F.,,.T.,,.F.,,.F.,.F.,{|| dDTSub := MonthSub(ctod("01" + "/" + cMesDec + "/" + cAnoDec),1), cMesRef := strZero(Month(dDTSub),2), cAnoRef := allTrim(str(Year(dDTSub)))},.F.,.F.,,"cAnoDec",,,,.T.,,,"/",2)
	
	oGet32 := TGet():New(70,75,{|u| IIF(PCount()>0,cMesRef:=u,cMesRef)},oScrP4,020,009,"@R 99",,,,,.F.,,.T.,,.F.,{|| .F.},.F.,.F.,,.F.,.F.,,"cMesRef",,,,.T.,,,"Mês de referência:",1)
	oGet33 := TGet():New(77,96,{|u| IIF(PCount()>0,cAnoRef:=u,cAnoRef)},oScrP4,030,009,"@R 9999",,,,,.F.,,.T.,,.F.,{|| .F.},.F.,.F.,,.F.,.F.,,"cAnoRef",,,,.T.,,,"/",2)
	
	oGet34 := TGet():New(70,135,{|u| IIF(PCount()>0,nSaldo:=u,nSaldo)},oScrP4,080,009,"@E 9,999,999,999.99",,,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"nSaldo",,,,.T.,,,"Saldo apurado Desenvolve:",1)
	oGet35 := TGet():New(95,15,{|u| IIF(PCount()>0,nValPiso:=u,nValPiso)},oScrP4,050,009,"@E 9,999,999,999.99",,,,,.F.,,.T.,,.F.,{|| .F.},.F.,.F.,,.F.,.F.,,"nValPiso",,,,.T.,,,"Piso mensal:",1)
	oGet36 := TGet():New(95,75,{|u| IIF(PCount()>0,nVlIncent:=u,nVlIncent)},oScrP4,050,009,"@E 9,999,999,999.99",,,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"nVlIncent",,,,.T.,,,"Vlr. sujeito incentivo",1)
	oGet37 := TGet():New(95,135,{|u| IIF(PCount()>0,nVlICMDl:=u,nVlICMDl)},oScrP4,050,009,"@E 9,999,999,999.99",,,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"nVlICMDl",,,,.T.,,,"ICMS dilatado",1)
	oGet38 := TGet():New(95,195,{|u| IIF(PCount()>0,nVlICMNDl:=u,nVlICMNDl)},oScrP4,050,009,"@E 9,999,999,999.99",,,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"nVlICMNDl",,,,.T.,,,"ICMS não dilatado",1)
	
	//--< ABA2 >---------------------------------------------
	oChkPar := TCheckBox():New(05,10,'Marque para liquidar a parcela',,oTFolder:aDialogs[2],150,09,,,,,,,,.T.,,,)
	oChkPar:bSetGet		:= {|| lChkPar}
	oChkPar:bLClicked	:= {|| lChkPar := !lChkPar, iif(lChkPar,oGet39:bWhen := oGet40:bWhen := oGet41:bWhen := oGet42:bWhen := {|| .T.},oGet39:bWhen := oGet40:bWhen := oGet41:bWhen := oGet42:bWhen := {|| .F.})}
	oChkPar:bWhen		:= {|| .T. }
	
	oGrp05 := TGroup():New(15,10,117,270,'Demonstrativo da parcela',oTFolder:aDialogs[2],,,.T.)
	oGet39 := TGet():New(25,15,{|u| IIF(PCount()>0,nVlNomDil:=u,nVlNomDil)},oTFolder:aDialogs[2],050,009,"@E 9,999,999,999.99",,,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"nVlNomDil",,,,.T.,,,"Vlr. nominal dilatado:",1)
	oGet40 := TGet():New(25,75,{|u| IIF(PCount()>0,nVlDlAtu:=u,nVlDlAtu)},oTFolder:aDialogs[2],050,009,"@E 9,999,999,999.99",,,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"nVlDlAtu",,,,.T.,,,"Vlr. dilatado atualizado:",1)
	oGet41 := TGet():New(25,135,{|u| IIF(PCount()>0,nVlAtuPg:=u,nVlAtuPg)},oTFolder:aDialogs[2],050,009,"@E 9,999,999,999.99",,,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"nVlAtuPg",,,,.T.,,,"Vlr. atualizado a pagar:",1)
	oGet42 := TGet():New(25,195,{|u| IIF(PCount()>0,dDtPgto:=u,dDtPgto)} ,oTFolder:aDialogs[2],050,009,"D",,,,,.F.,,.T.,,.F.,{|| .T.},.F.,.F.,,.F.,.F.,,"dDtPgto",,,,.T.,,,"Data do pagamento:",1)
	iif(lChkPar,oGet39:bWhen := oGet40:bWhen := oGet41:bWhen := oGet42:bWhen := {|| .T.},oGet39:bWhen := oGet40:bWhen := oGet41:bWhen := oGet42:bWhen := {|| .F.})
	
	//--< ABA3 >---------------------------------------------
	oTMultiGet := TMultiget():New(10,10,{|u|if(Pcount()>0,cMsg:=u,cMsg)},oTFolder:aDialogs[3],260,40,,,,,,.T.,,,{|| nQtdMsg := len(allTrim(cMsg)),.T.},,,,,,,.T.,.T.,"Observações (máx. 150 caracteres)",1)
	oGet43 := TGet():New(65,10,{|u| IIF(PCount()>0,nQtdMsg:=u,nQtdMsg)},oTFolder:aDialogs[3],030,009,"@R 999",,,,,.F.,,.T.,,.F.,{|| .F.},.F.,.F.,,.F.,.F.,,"nQtdMsg",,,,.T.,,,"Total de Caracteres:",2)
	
	//--< PAINEL 5 >---------------------------------------------
	CREATE PANEL oWizard HEADER "Dados para geração do arquivo" MESSAGE "Por favor, preencha todas as informações corretamente" PANEL;
		BACK	{|| .T.};
		NEXT	{|| .T.};
		FINISH	{|| .T.};
		EXEC	{|| .T.}
	oScrP5 := tScrollBox():New(oWizard:oMPanel[5],10,10,125,280,.T.,.F.,.T.)
	oGet27 := TGet():New(10,10,{|u| IIF(PCount()>0,cArqTXT:=u,cArqTXT)},oScrP5,080,009,"@!",,,,,.F.,,.T.,,.F.,{|| .F.},.F.,.F.,,.F.,.F.,,"cArqTXT",,,,.T.,,,"Nome do arquivo:",1)
	oGet28 := TGet():New(10,130,{|u| IIF(PCount()>0,cCaminho:=u,cCaminho)},oScrP5,080,009,"@!",,,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"cCaminho",,,,.T.,,,"Salvar em:",1)
	oBtn01 := TButton():New(18,210,"Procurar",oScrP5,{|| cCaminho:= cGetFile('*.txt','Textos (TXT)',1,'C:\',.F.,nOR(GETF_LOCALHARD,GETF_LOCALFLOPPY,GETF_RETDIRECTORY),.T.,.T.)},40,09,,,.F.,.T.,.F.,,.F.,,,.F.)
		
	oGet23 := TGet():New(40,10,{|u| IIF(PCount()>0,cAnoLay:=u,cAnoLay)},oScrP5,080,009,"@R 9999",,,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"cAnoLay",,,,.T.,,,"Ano do layout:",1)
	oGet24 := TGet():New(40,130,{|u| IIF(PCount()>0,cVerDPD:=u,cVerDPD)},oScrP5,080,009,"@!",,,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"cVerDPD",,,,.T.,,,"Versão sistema DPD:",1)
		
	oGrp03 := TGroup():New(70,10,115,270,'Credenciais para entrega de documentos fiscais',oScrP5,,,.T.)
	oGet25 := TGet():New(85,20,{|u| IIF(PCount()>0,cLogin:=u,cLogin)},oScrP5,080,009,"",,,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"cLogin",,,,.T.,,,"Login:",1)
	oGet26 := TGet():New(85,130,{|u| IIF(PCount()>0,cSenha:=u,cSenha)},oScrP5,080,009,"",,,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.T.,,"cSenha",,,,.T.,,,"Senha:",1)
			
	//--< PAINEL 6 >---------------------------------------------
	CREATE PANEL oWizard HEADER "Seleção de filiais" MESSAGE "Por favor, preencha todas as informações corretamente" PANEL;
		BACK	{|| /*oWizard:nPanel := 3,*/ .T.};
		NEXT	{|| If(Ascan(aFilial,{|x| x[1] == .T.}) == 0, (MsgStop('Por favor selecione pelo menos um registro no listbox.'), .F.), .T. )};
		EXEC	{|| lMarc := .F., .T.};
		FINISH	{|| lWiz := .T.,.T. }
	
	oScrP6 := tScrollBox():New(oWizard:oMPanel[6],10,10,125,280,.T.,.F.,.T.)
	@ 10, 10 SAY oP7Say1 VAR "Selecione as filiais desejadas" OF oScrP6 PIXEL
	@ 20, 10 LISTBOX oLbFil FIELDS HEADER "","Código","Nome","Filial" SIZE 250, 88 ON DBLCLICK (aFilial[oLbFil:nAt,1] := !aFilial[oLbFil:nAt,1],If(!aFilial[oLbFil:nAt,1],lMarc := .F., ),oLbFil:Refresh(.f.),ApSxVerChk(@lMarc,@aFilial,@oLbFil,@oChkTWiz)) OF oScrP6 PIXEL
		
	oLbFil:SetArray(aFilial)
	oLbFil:bLine := {|| {If(aFilial[oLbFil:nAt,1],oOK,oNO),aFilial[oLbFil:nAt,2]}}
	oLbFil:bRClicked := {|| AEval(aFilial,{|x|x[1]:=!x[1]}),oLbFil:Refresh(.F.)}
	    	
	@ 112, 10 CHECKBOX oChkTWiz VAR lMarc PROMPT "Marcar Todos" SIZE 62, 10 OF oScrP6 PIXEL
	oChkTWiz:blClicked := {|| AEval( aFilial,{|x,y| x[1] := lMarc , If(lMarc, (lChkIWiz := .F.,oChkIWiz:Refresh()), )})}
	
	@ 112, 90 CHECKBOX oChkIWiz VAR lChkIWiz PROMPT "Inverter Marca" SIZE 62, 10 OF oScrP6 PIXEL
	oChkIWiz:blClicked := {|| AEval( aFilial,{|x,y| x[1] := !x[1]}), lMarc := (Ascan(aFilial,{|x|!x[1]}) == 0), oChkTWiz:Refresh()}

	oWizard:oDlg:lEscClose := .F.
	ACTIVATE WIZARD oWizard CENTERED VALID {|| .T. }
	
	If lWiz
		if(criaTXT(allTrim(cCaminho) + allTrim(cArqTXT),@nHandle))	// cria arquivo txt
			dbSelectArea("SM0")
			SM0->(dbGoTop())
			
			REGTP00()
			REGTP01()
			REGTP02()
			REGTP03()
			
			if(lChkPar)
				REGTP04()
			endIf
			
			//REGTP05()
			REGTP06()
			REGTP07()
			REGTP08()
			//REGTP15()
			REGTP99()

			if(nHandle >= 0)
				fClose(nHandle)
				msgInfo("Arquivo gerado com sucesso!")
			endIf
		endIf
	endIf
Return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} REGTP00
Permite a manutenção de dados armazenados em .

@author    TOTVS | Developer Studio - Gerado pelo Assistente de Código
@version   1.xx
@since     29/02/2016
/*/
//------------------------------------------------------------------------------------------
static function REGTP00()
	local lRet := .F.
	
	cConteudo := ""
	cConteudo := "00"											// fixo
	cConteudo += "DPD  "										// fixo
	cConteudo += "D"											// fixo
	cConteudo += StrZero(val(subStr(allTrim(cCPF),1,9)),9)		// cpf
	cConteudo += StrZero(val(subStr(allTrim(cCPF),10,2)),2)		// dig CPF
	cConteudo += cNome											// nome responsavel
	cConteudo += cAnoLay										// ano do layout: 2011
	cConteudo += space(10)										// fixo
	cConteudo += "X"											// fixo
	cConteudo += "I"											// fixo
	cConteudo += cVerDPD										// versao do sistema DPD que analisou o documento
	cConteudo += cLogin											// login
	cConteudo += md5(allTrim(cSenha),1)									// senha
	cConteudo += cUFCont										// sigla da unidade da federação do responsavel
	cConteudo += cTPLog											// tipo de logradouro do responsavel
	cConteudo += cCodMun										// codigo do município do responsavel
	cConteudo += EOL
	
	if(fWrite(nHandle,cConteudo,len(cConteudo)) > 0)
		lRet := .T.
	else
		msgAlert("Erro ao gravar o arquivo de texto - REGTP00")
	endIf
return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} REGTP01
Permite a manutenção de dados armazenados em .

@author    TOTVS | Developer Studio - Gerado pelo Assistente de Código
@version   1.xx
@since     29/02/2016
/*/
//------------------------------------------------------------------------------------------
static function REGTP01()
	local lRet := .F.
	
	cConteudo := ""
	cConteudo := "01"													// tipo do registro
	cConteudo += cAnoDec												// ano de referencia da DPD
	cConteudo += cMesDec												// mes de referencia da DPD
	cConteudo += strZero(val(allTrim(subStr(SM0->(M0_INSC),1,9))),9)	// Número de inscrição estadual
	cConteudo += iif(lChkRet,"S","N")									// Informação se a declaração é uma retificação de outra declaração já prestada
	cConteudo += iif(lChkBai,"S","N")									// Informação se a declaração é por motivo de baixa do programa
	cConteudo += iif(nRadDec == 1,"S","N")								// Informação se DPD com movimento
	cConteudo += SM0->(M0_NOME) + space(10)								// Firma ou Razão Social
	cConteudo += strZero(val(allTrim(subStr(SM0->(M0_CGC),1,8))),8)		// Cnpj Base
	cConteudo += "/"
	cConteudo += strZero(val(allTrim(subStr(SM0->(M0_CGC),9,4))),4)		// cnpj filial
	cConteudo += "-"
	cConteudo += strZero(val(allTrim(subStr(SM0->(M0_CGC),13,2))),2)	// cnpj digito
	cConteudo += EOL
	
	if(fWrite(nHandle,cConteudo,len(cConteudo)) > 0)
		nTotReg++
		lRet := .T.
	else
		msgAlert("Erro ao gravar o arquivo de texto - REGTP00")
	endIf
return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} REGTP02
Permite a manutenção de dados armazenados em .

@author    TOTVS | Developer Studio - Gerado pelo Assistente de Código
@version   1.xx
@since     29/02/2016
/*/
//------------------------------------------------------------------------------------------
static function REGTP02()
	local lRet := .F.
	
	cConteudo := ""
	cConteudo := "02"														// tipo do registro
	cConteudo += cAnoDec													// ano de referencia da DPD
	cConteudo += cMesDec													// mes de referencia da DPD
	cConteudo += strZero(val(allTrim(subStr(SM0->(M0_INSC),1,9))),9)		// Número de inscrição estadual
	
	classeEn(.T.,@aClasse)
	cConteudo += aClasse[ascan(aClasse,{|x| x[2] == cCombo3})][1]			// Indica Classe do benefício
	
	cConteudo += allTrim(cNumRes) + "/" + str(year(dDataBase),4) + space(4) // Numero da resolucao DPD
					
	modEnquad(@aModEnq)
	cConteudo += aModEnq[ascan(aModEnq,{|x| x[2] == cCombo2})][1]			// Modalidade de enquadramento
	
	nValPiso  := str(nValPiso,12)
	nValPiso  := strTran(nValPiso,".",",")
	cConteudo += strZero(val(nValPiso),12)									// Valor do Piso Mensal
	cConteudo += strZero(val(cFruicao),3)									// Valor do prazo de fruição
	cConteudo += strZero(val(cCarenc),2)									// Valor do prazo de carência
	
	cConteudo += subStr(dToS(dDTIniVig),7,2) +;
				 subStr(dToS(dDTIniVig),5,2) +;
				 subStr(dToS(dDTIniVig),1,4)								// Data inicio vigencia resolucao
					
	cConteudo += subStr(dToS(dDtFruiFim),7,2) +;
				 subStr(dToS(dDtFruiFim),5,2) +;
				 subStr(dToS(dDtFruiFim),1,4)								// Data de encerramento do programa
	
	cConteudo += strZero(aDesenv[02],5)										// Valor Percentual Incentivado
	cConteudo += str(val(cTJLP),4)											// Percentual da TJLP
	cConteudo += space(10)													// fixo
	cConteudo += subStr(dToS(dFruiIni),7,2)+ "/" +;
				 subStr(dToS(dFruiIni),5,2)+ "/" +;
				 subStr(dToS(dFruiIni),1,4)									// Data de início do programa
	cConteudo += EOL
	
	if(fWrite(nHandle,cConteudo,len(cConteudo)) > 0)
		lRet := .T.
	else
		msgAlert("Erro ao gravar o arquivo de texto - REGTP02")
	endIf
return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} REGTP03
Permite a manutenção de dados armazenados em .

@author    TOTVS | Developer Studio - Gerado pelo Assistente de Código
@version   1.xx
@since     11/03/2016
/*/
//------------------------------------------------------------------------------------------
static function REGTP03()
	local lRet := .F.
	
	cConteudo := ""
	cConteudo := "03"													// tipo do registro
	cConteudo += cAnoDec												// ano de referencia da DPD
	cConteudo += cMesDec												// mes de referencia da DPD
	cConteudo += strZero(val(allTrim(subStr(SM0->(M0_INSC),1,9))),9)	// Numero de inscricao estadual
	cConteudo += strTran(str(nSaldo,13,2),".","")						// Valor Imposto Devido 
	cConteudo += strTran(str(nVlICMDl,13,2),".","")						// Valor Imposto Incentivado
	cConteudo += strTran(str(nVlICMNDl,13,2),".","")					// Valor Imposto Nao Incentivado 
	cConteudo += strTran(str(nVlNomDil,16,2),".","")					// Valor Total da Liquidacao Antecipada do mes 
	cConteudo += strTran(str(nVlICMNDl,16,2),".","")					// Valor Total a Recolher
	cConteudo += space(15)												// Valor do Saldo Incentivado Periodo Anterior
	cConteudo += space(15)												// Valor do Saldo Incentivado Periodo Seguinte
	cConteudo += str(val(cNumRes),7) + "/" + str(year(dDataBase),4)		// Numero da Resolucao
	cConteudo += EOL
	
	if(fWrite(nHandle,cConteudo,len(cConteudo)) > 0)
		lRet := .T.
	else
		msgAlert("Erro ao gravar o arquivo de texto - REGTP03")
	endIf
return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} REGTP04
Permite a manutenção de dados armazenados em .

@author    TOTVS | Developer Studio - Gerado pelo Assistente de Código
@version   1.xx
@since     14/03/2016
/*/
//------------------------------------------------------------------------------------------
static function REGTP04()
	local lRet	:= .F.
	//local aParc	:= getParcelas()
	local nx
	
	//if(len(aParc) > 0)
	//	for nx:=1 to len(aParc)
			cConteudo := ""
			cConteudo := "04"													// tipo do registro
			cConteudo += cAnoDec												// ano de referencia da DPD
			cConteudo += cMesDec												// mes de referencia da DPD
			cConteudo += strZero(val(allTrim(subStr(SM0->(M0_INSC),1,9))),9)	// Numero de inscricao estadual
			cConteudo += "2016"													// Ano da parcela que está sendo liquidada 
			cConteudo += "02"													// Mês da parcela que está sendo liquidada
			cConteudo += allTrim(cNumRes) + "/" + allTrim(str(year(dDataBase)))	// Numero da Resolucao
			cConteudo += subStr(dtos(dDtPgto),7,2) + ;
						 subStr(dtos(dDtPgto),5,2) + ;
						 subStr(dtos(dDtPgto),1,4)								// Data do Pagamento da Parcela 
			cConteudo += "  1"													// Número da parcela
			cConteudo += strTran(str(nVlNomDil,13,2),".","")					// Valor Nominal da Parcela que está sendo liquidada
			cConteudo += strTran(str(nVlDlAtu,13,2),".","")						// Valor da Parcela após desconto da classe 
			cConteudo += strTran(str(nVlAtuPg,13,2),".","")						// Valor Atualizado da Parcela que está sendo liquidada
			cConteudo += strTran(str(nVlAtuPg,13,2),".","")						// Valor Pago da Parcela que está sendo liquidada
			cConteudo += space(42)												// Fixo
			cConteudo += space(12)												// Dígitos Verificadores da Linha (Gerados pelo sistema)
			cConteudo += EOL
			
			if(fWrite(nHandle,cConteudo,len(cConteudo)) > 0)
				lRet := .T.
			else
				msgAlert("Erro ao gravar o arquivo de texto - REGTP04")
			endIf
	//	next nx
	//endIf
return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} REGTP05
Permite a manutenção de dados armazenados em .

@author    TOTVS | Developer Studio - Gerado pelo Assistente de Código
@version   1.xx
@since     14/03/2016
/*/
//------------------------------------------------------------------------------------------
static function REGTP05()
	local lRet := .F.
	
	cConteudo := ""
	cConteudo := "05"													// tipo do registro
	cConteudo += cAnoDec												// ano de referencia da DPD
	cConteudo += cMesDec												// mes de referencia da DPD
	cConteudo += strZero(val(allTrim(subStr(SM0->(M0_INSC),1,9))),9)	// Numero de inscricao estadual
	cConteudo += strZero(year(dDTIniVig),4)								// Ano remessa trimestral de previsão do ICMS 
	cConteudo += strZero(month(dDTIniVig),2)							// Mês remessa trimestral de previsão do ICMS
	cConteudo += strZero(0,12)											// Valor da remessa trimestral de previsão do ICMS
	cConteudo += EOL
	
	if(fWrite(nHandle,cConteudo,len(cConteudo)) > 0)
		lRet := .T.
	else
		msgAlert("Erro ao gravar o arquivo de texto - REGTP05")
	endIf
return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} REGTP06
Permite a manutenção de dados armazenados em .

@author    TOTVS | Developer Studio - Gerado pelo Assistente de Código
@version   1.xx
@since     14/03/2016
/*/
//------------------------------------------------------------------------------------------
static function REGTP06()
	local lRet := .F.
	
	cConteudo := ""
	cConteudo := "06"													// tipo do registro
	cConteudo += cAnoDec												// ano de referencia da DPD
	cConteudo += cMesDec												// mes de referencia da DPD
	cConteudo += strZero(val(allTrim(subStr(SM0->(M0_INSC),1,9))),9)	// Numero de inscricao estadual
	cConteudo += cCRC													// Número do CRC do contador 
	cConteudo += cUFCont												// Unidade da Federação do CRC do Contabilista
	cConteudo += cNome													// Nome do contabilista ou responsável
	cConteudo += cTPLog													// Tipo de logradouro do endereço do contabilista 
	cConteudo += cEndereco 												// Descrição do logradouro
	cConteudo += EOL
	
	if(fWrite(nHandle,cConteudo,len(cConteudo)) > 0)
		lRet := .T.
	else
		msgAlert("Erro ao gravar o arquivo de texto - REGTP06")
	endIf
return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} REGTP07
Permite a manutenção de dados armazenados em .

@author    TOTVS | Developer Studio - Gerado pelo Assistente de Código
@version   1.xx
@since     14/03/2016
/*/
//------------------------------------------------------------------------------------------
static function REGTP07()
	local lRet := .F.
	
	cConteudo := ""
	cConteudo := "07"													// tipo do registro
	cConteudo += cAnoDec												// ano de referencia da DPD
	cConteudo += cMesDec												// mes de referencia da DPD
	cConteudo += strZero(val(allTrim(subStr(SM0->(M0_INSC),1,9))),9)	// Numero de inscricao estadual
	cConteudo += cBairro												// Bairro do logradouro
	cConteudo += cNumEnd												// Número do logradouro
	cConteudo += cDDD													// Número de DDD do Contabilista
	cConteudo += cNumTel												// Número de Telefone do Contabilista
	cConteudo += cRamal 												// Número de Ramal do Contabilista
	cConteudo += cCEP													// Número de CEP do Contabilista
	cConteudo += cCodMun												// Código do Município do Contabilista
	cConteudo += cMunicip												// Descrição do Município do Contabilista
	cConteudo += cUFRes													// Unidade da Federação do endereço
	cConteudo += EOL
	
	if(fWrite(nHandle,cConteudo,len(cConteudo)) > 0)
		lRet := .T.
	else
		msgAlert("Erro ao gravar o arquivo de texto - REGTP07")
	endIf
return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} REGTP08
Permite a manutenção de dados armazenados em .

@author    TOTVS | Developer Studio - Gerado pelo Assistente de Código
@version   1.xx
@since     14/03/2016
/*/
//------------------------------------------------------------------------------------------
static function REGTP08()
	local lRet := .F.
	
	cConteudo := ""
	cConteudo := "08"													// tipo do registro
	cConteudo += cAnoDec												// ano de referencia da DPD
	cConteudo += cMesDec												// mes de referencia da DPD
	cConteudo += strZero(val(allTrim(subStr(SM0->(M0_INSC),1,9))),9)	// Numero de inscricao estadual
	cConteudo += cCPF													// Número do CPF do responsável
	cConteudo += cCRC													// CRC do Contador
	cConteudo += cUFCont												// Unidade da Federação do endereço
	cConteudo += cMunicip												// Descrição do Município do Contabilista
	cConteudo += cCEP													// Número de CEP do Contabilista
	cConteudo += cBairro												// Descrição do Bairro
	cConteudo += cDDD													// Número de DDD do Contabilista
	cConteudo += cNumTel												// Número de Telefone do Contabilista
	cConteudo += cRamal													// Ramal
	cConteudo += cCEP													// CEP
	cConteudo += cTPLog													// Tipo de logradouro do endereço do contabilista 
	cConteudo += cCodMun												// Código do Município do Contabilista
	cConteudo += EOL
	
	if(fWrite(nHandle,cConteudo,len(cConteudo)) > 0)
		lRet := .T.
	else
		msgAlert("Erro ao gravar o arquivo de texto - REGTP08")
	endIf
return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} REGTP15
Permite a manutenção de dados armazenados em .

@author    TOTVS | Developer Studio - Gerado pelo Assistente de Código
@version   1.xx
@since     14/03/2016
/*/
//------------------------------------------------------------------------------------------
static function REGTP15()
	local lRet := .F.
	
	cConteudo := ""
	cConteudo := "15"													// Tipo do registro
	cConteudo += cMsg													// Descrição observação
	cConteudo += EOL

	if(fWrite(nHandle,cConteudo,len(cConteudo)) > 0)
		lRet := .T.
	else
		msgAlert("Erro ao gravar o arquivo de texto - REGTP15")
	endIf
return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} REGTP99
Permite a manutenção de dados armazenados em .

@author    TOTVS | Developer Studio - Gerado pelo Assistente de Código
@version   1.xx
@since     14/03/2016
/*/
//------------------------------------------------------------------------------------------
static function REGTP99()
	local lRet := .F.
	
	cConteudo := ""
	cConteudo := "99"													// tipo do registro
	cConteudo += strZero(nTotReg,5)										// Quantidade de DPD existente no arquivo
	cConteudo += space(8)												// fixo
	cConteudo += time()													// Hora da geração da Declaração
	cConteudo += subStr(dTos(dDataBase),7,2) + "/" +;					
					subStr(dTos(dDataBase),5,2) + "/" +;
					subStr(dTos(dDataBase),1,4)							// Data da geração da Declaração
	//cConteudo += 														// (digito_global - 15)
	//cConteudo += 														// (digito_verificador_global - 2)
	cConteudo += allTrim(str(month(dDataBase)))							// Mês de referência da geração da Declaração
	cConteudo += allTrim(str(year(dDataBase)))							// Ano de referência da geração da Declaração
	cConteudo += cCPF													// Número do CPF do responsável
	cConteudo += EOL
	
	if(fWrite(nHandle,cConteudo,len(cConteudo)) > 0)
		lRet := .T.
	else
		msgAlert("Erro ao gravar o arquivo de texto - REGTP99")
	endIf
return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} criaTXT(cAlias, cFile)
Permite a manutenção de dados armazenados em .
@type function

@author    TOTVS | Developer Studio - Gerado pelo Assistente de Código
@version   1.xx
@since     29/02/2016

@param cFile, nHandle
@return lRet
/*/
//------------------------------------------------------------------------------------------
static function criaTXT(cFile, nHandle)
	local lRet := .F.
	
	if(file(cFile))
		FErase (cFile)
	endIf
	
	nHandle	:=	msFCreate(cFile)
	
	if(nHandle < 0)
		msgStop("Erro ao criar o arquivo text.")
	else
		lRet := .T.
	endIf
return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} classeEn
Permite a manutenção de dados armazenados em .

@author    TOTVS | Developer Studio - Gerado pelo Assistente de Código
@version   1.xx
@since     04/03/2016
/*/
//------------------------------------------------------------------------------------------
static function classeEn(lImplant,aClasse)
	local aArray := {}
	local nx
	
	lImplant := iif(lImplant == nil,.F.,lImplant)
	
	if(lImplant)
		aadd(aArray,{"01","I"	,6,6,144,144,90})
		aadd(aArray,{"02","II"	,6,6,001,144,80})
		aadd(aArray,{"03","III"	,6,6,001,120,70})
		aadd(aArray,{"04","IV"	,6,6,001,008,60})
		aadd(aArray,{"05","V"	,6,6,001,096,50})
		aadd(aArray,{"06","VI"	,6,6,001,096,40})
		aadd(aArray,{"07","VII"	,6,6,001,096,35})
	else
		aadd(aArray,{"01","I"	,6,6,144,144,90})
		aadd(aArray,{"02","II"	,6,6,001,144,80})
		aadd(aArray,{"03","III"	,6,6,001,120,70})
	endIf
	
	if(aClasse <> nil)
		aClasse := aArray
	endIf
	
	aCB3 := {}
	for nx:=1 to len(aArray)
		aadd(aCB3,aArray[nx][2])
	next nx
return aCB3

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} modEnquad
Permite a manutenção de dados armazenados em .

@author    TOTVS | Developer Studio - Gerado pelo Assistente de Código
@version   1.xx
@since     04/03/2016
/*/
//------------------------------------------------------------------------------------------
static function modEnquad(aModEnq)
	local aArray := {}
	local nx
	
	aadd(aArray,{"01","Implantação"})
	aadd(aArray,{"02","Ampliação"})
	aadd(aArray,{"03","Modernização"})
	aadd(aArray,{"05","Migração"})
	aadd(aArray,{"04","Outras"})
	
	if(aModEnq <> nil)
		aModEnq := aArray 
	endIf
	
	aCB2 := {}
	for nx:=1 to len(aArray)
		aadd(aCB2,aArray[nx][2])
	next nx
return aCB2

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} tpLograd
Permite a manutenção de dados armazenados em .

@author    TOTVS | Developer Studio - Gerado pelo Assistente de Código
@version   1.xx
@since     04/03/2016
/*/
//------------------------------------------------------------------------------------------
static function tpLograd()
	local aArray := {}
	
	aadd(aArray,{"ACP","ACAMPAMENTO"})
	aadd(aArray,{"AER","AEROPORTO"})
	aadd(aArray,{"ALD","ALAMEDA"})
	aadd(aArray,{"ALT","ALTO"})
	aadd(aArray,{"AVE","AVENIDA"})
	aadd(aArray,{"BEC","BECO"})
	aadd(aArray,{"BOU","BOULEVARD"})
	aadd(aArray,{"BXA","BAIXA"})
	aadd(aArray,{"CAI","CAIS"})
	aadd(aArray,{"CAM","CAMINHO"})
	aadd(aArray,{"CAN","CANTEIRO"})
	aadd(aArray,{"CEN","CENTRO"})
	aadd(aArray,{"COJ","CONJUNTO"})
	aadd(aArray,{"CON","CONDOMINIO"})
	aadd(aArray,{"COR","CORREDOR"})
	aadd(aArray,{"CPO","CAMPO"})
	aadd(aArray,{"ENG","ENGENHO"})
	aadd(aArray,{"ESC","ESCADA"})
	aadd(aArray,{"EST","ESTACAO"})
	aadd(aArray,{"ETR","ESTRADA"})
	aadd(aArray,{"FAV","FAVELA"})
	aadd(aArray,{"FAZ","FAZENDA"})
	aadd(aArray,{"FEI","FEIRA"})
	aadd(aArray,{"FLO","FLORESTA"})
	aadd(aArray,{"FOR","FORTALEZA"})
	aadd(aArray,{"ILH","ILHA"})
	aadd(aArray,{"JAR","JARDIM"})
	aadd(aArray,{"LAD","LADEIRA"})
	aadd(aArray,{"LAG","LAGOA"})
	aadd(aArray,{"LGO","LAGO"})
	aadd(aArray,{"LOC","LOCALIDADE"})
	aadd(aArray,{"LOT","LOTEAMENTO"})
	aadd(aArray,{"LRG","LARGO"})
	aadd(aArray,{"LUG","LUGAR"})
	aadd(aArray,{"MOR","MORRO"})
	aadd(aArray,{"PAS","PASSAGEM"})
	aadd(aArray,{"PAT","PATIO"})
	aadd(aArray,{"PCA","PRACA"})
	aadd(aArray,{"PRA","PRAIA"})
	aadd(aArray,{"PRQ","PARQUE"})
	aadd(aArray,{"PRT","PORTO"})
	aadd(aArray,{"PTE","PONTE"})
	aadd(aArray,{"PTO","PONTO"})
	aadd(aArray,{"QUA","QUADRA"})
	aadd(aArray,{"QUI","QUINTA"})
	aadd(aArray,{"ROD","RODOVIA"})
	aadd(aArray,{"ROT","ROTULA"})
	aadd(aArray,{"RUA","RUA"})
	aadd(aArray,{"SER","SERRA"})
	aadd(aArray,{"SIT","SITIO"})
	aadd(aArray,{"TER","TERRENO"})
	aadd(aArray,{"TRM","TERMINAL"})
	aadd(aArray,{"TRV","TRAVESSA"})
	aadd(aArray,{"TUN","TUNEL"})
	aadd(aArray,{"TVL","TRANSVERSAL"})
	aadd(aArray,{"VAL","VALE"})
	aadd(aArray,{"VIA","VIA"})
	aadd(aArray,{"VIE","VIELA"})
	aadd(aArray,{"VIL","VILA"})
	aadd(aArray,{"VTO","VIADUTO"})
return aArray

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ApSxVerChk
Permite a manutenção de dados armazenados em .

@author    TOTVS | Developer Studio - Gerado pelo Assistente de Código
@version   1.xx
@since     29/02/2016
/*/
//------------------------------------------------------------------------------------------
Static Function ApSxVerChk(lChkTudo,aAlias,oLbx,oChk)
	Local nI
	Local nCount := 0
	Local nSize
	
	nSize := len(aAlias)

	For nI := 1 to nSize
		If !aAlias[nI,1]
			nCount++
		EndIf
	Next

	If nCount > 0
		lChkTudo := .F.
	Else
		lChkTudo := .T.
	EndIf

	oLbx:Refresh()
	oChk:Refresh()
Return lChkTudo

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} IncentBA (DESENVOLVE - BA)
Programa de Desenvolvimento Industrial e de Integracao Economica do Estado da Bahia
Embasamento legal:
Resolucao  No 123/2009 (regime especial) , Lei no 7.980/2001 e Decreto no 8.205/2002

@author    TOTVS | Developer Studio - Gerado pelo Assistente de Código
@version   1.xx
@since     17/03/2016
/*/
//------------------------------------------------------------------------------------------
static function IncentBA(dDTINI, dDTFIM)
	local cQuery	:= ''
	local cAliasCDH	:= GetNextAlias()
	local cAliasSE2	:= GetNextAlias()
	local cCodItDPD	:= iif(aDesenv[8] == nil,"012.02",aDesenv[8])

	local cDTINI	:= dToS(dDTINI)
	local cDTFIM	:= dToS(dDTFIM)

	local nImpDev	:= 0
	local nVlrDPD	:= 0
	local nDeducao	:= 0
	local nImpRec	:= 0

	local aRet		:= {}

	cQuery := " SELECT * "
	cQuery += " FROM "
	cQuery += 		retSQLName("CDH") + " AS CDH"
	cQuery += " WHERE"
	cQuery += " 	CDH.CDH_SEQUEN = (	SELECT"
	cQuery += " 							MAX(CDH_SEQUEN)"
	cQuery += " 						FROM "
	cQuery += 								retSQLName("CDH") 
	cQuery += " 						WHERE"
	cQuery += " 							CDH_FILIAL	= CDH.CDH_FILIAL AND" 
	cQuery += " 							CDH_LINHA	= CDH.CDH_LINHA AND"
	cQuery += " 							CDH_DTINI	= CDH.CDH_DTINI AND"
	cQuery += " 							CDH_DTFIM	= CDH.CDH_DTFIM AND"
	cQuery += " 							D_E_L_E_T_	= CDH.D_E_L_E_T_) AND"
	cQuery += " 	CDH.CDH_LINHA IN ('011','012','013','GNR') AND"
	cQuery += " 	CDH.CDH_DTINI >= '"+ dToS(dDTINI) +"' AND"
	cQuery += " 	CDH.CDH_DTFIM <= '"+ dToS(dDTFIM) +"' AND"
	cQuery += " 	CDH.CDH_TIPOIP = 'IC' AND"
	cQuery += " 	CDH.D_E_L_E_T_ = ''"
	cQuery += " ORDER BY CDH.CDH_LINHA, CDH.CDH_SUBITE"
	dbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),cAliasCDH,.F.,.T.)
	
	(cAliasCDH)->(dbGoTop())
	
	while((cAliasCDH)->(!eof()))
		//--< SALDO DEVEDOR >----------------------------------------
		if(allTrim((cAliasCDH)->(CDH_LINHA)) == "011")
			nImpDev := (cAliasCDH)->(CDH_VALOR)
		endIf

		//--< DEDUCOES >---------------------------------------------
		if(allTrim((cAliasCDH)->(CDH_LINHA)) == "012")
			If(allTrim((cAliasCDH)->(CDH_SUBITE)) == "012.00")			// DEDUCOES
				nDeducao := (cAliasCDH)->(CDH_VALOR)
			elseIf(allTrim((cAliasCDH)->(CDH_SUBITE)) == cCodItDPD)		// DESENVOLVE
				nVlrDPD := (cAliasCDH)->(CDH_VALOR)
			endIf
		endIf
		
		//--< IMPOSTO A RECOLHER >-----------------------------------
		if(allTrim((cAliasCDH)->(CDH_LINHA)) == "013")
			nImpRec := (cAliasCDH)->(CDH_VALOR)
		endIf
		
		//--< TITULOS FINANCEIROS >-----------------------------------
		if(allTrim((cAliasCDH)->(CDH_LINHA)) == "GNR")
			aadd(aTitulos,(cAliasCDH)->(CDH_GNRE))
		endIf
	
		(cAliasCDH)->(dbSkip())
	endDo
	
	(cAliasCDH)->(dbCloseArea())
	
	aadd(aRet,nImpDev)
	aadd(aRet,nVlrDPD)
	aadd(aRet,nDeducao)
	aadd(aRet,nImpRec)
return aRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} getParcela
Permite a manutenção de dados armazenados em .

@author    TOTVS | Developer Studio - Gerado pelo Assistente de Código
@version   1.xx
@since     17/03/2016
/*/
//------------------------------------------------------------------------------------------
static function getParcelas()
	local nx
	local aParcela := {}

	SE2->(dbSetOrder(1)) //E2_FILIAL, E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, E2_FORNECE, E2_LOJA

	for nx:=1 to len(aTitulos)
		if(SE2->(dbSeek(xFilial("SE2") + subStr(aTitulos[nx],1,3) + subStr(aTitulos[nx],4))) .or.;
		SE2->(dbSeek(xFilial("SE2") + cE2Prefix + subStr(aTitulos[nx],4))))
			//if(!Empty(SE2->E2_BAIXA))
				aadd(aParcela,{allTrim(str(year(SE2->E2_EMISSAO))),;
					allTrim(str(month(SE2->E2_EMISSAO))),;
					allTrim(dtoc(SE2->E2_BAIXA)),;
					SE2->E2_PARCELA,;
					strZero(SE2->E2_VALOR,12),;
					strZero(SE2->E2_VALOR,12) /*- VLR CLASSE*/,; 
					strZero(SE2->E2_VALOR,12),;
					strZero(SE2->E2_VALOR,12);
				})
			//endIf
		endIf
	next nx
return aParcela

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} vldPnl1
Permite a manutenção de dados armazenados em .

@author    TOTVS | Developer Studio - Gerado pelo Assistente de Código
@version   1.xx
@since     29/02/2016
/*/
//------------------------------------------------------------------------------------------
static function vldPnl1()
	local lRet := .T.
	local cMsgErro
		
	cMsgErro := "Foram encontrados alguns erros no preenchimento deste Painel, segue abaixo:" + EOL
		
	if(Empty(allTrim(cNome)))
		cMsgErro += " - Preencher corretamente o campo 'NOME'" + EOL
		lRet := .F.
	endIf
	
	If(Empty(allTrim(cCPF)))
		cMsgErro += " - Preencher corretamente o campo 'CPF'" + EOL
		lRet := .F.
	endIf
	
	If(Empty(allTrim(cEndereco)))
		cMsgErro += " - Preencher corretamente o campo 'ENDEREÇO'" + EOL
		lRet := .F.
	endIf
	
	If(Empty(allTrim(cNumEnd)))
		cMsgErro += " - Preencher corretamente o campo 'NÚMERO'" + EOL
		lRet := .F.
	endIf
	
	If(Empty(allTrim(cBairro)))
		cMsgErro += " - Preencher corretamente o campo 'BAIRRO'" + EOL
		lRet := .F.
	endIf
	
	If(Empty(allTrim(cUFRes)))
		cMsgErro += " - Preencher corretamente o campo 'UF' (responsável)" + EOL
		lRet := .F.
	endIf
	
	If(Empty(allTrim(cCEP)))
		cMsgErro += " - Preencher corretamente o campo 'CEP'" + EOL
		lRet := .F.
	endIf

	if(!lRet)
		alert(cMsgErro)
	endIf
return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} vldPnl2
Permite a manutenção de dados armazenados em .

@author    TOTVS | Developer Studio - Gerado pelo Assistente de Código
@version   1.xx
@since     18/03/2016
/*/
//------------------------------------------------------------------------------------------
static function vldPnl2()
	local lRet := .T.
	local cMsgErro
		
	cMsgErro := "Foram encontrados alguns erros no preenchimento deste Painel, segue abaixo:" + EOL
	
	If(Empty(allTrim(cTJLP)))
		cMsgErro += " - Preencher corretamente o campo '% da TJLP'" + EOL
		lRet := .F.
	else
		if(val(cTJLP) < 50)
			cMsgErro += " - O valor do '% da TJLP' deve ser maior que 50! (Atualização do Saldo Dilatado)" + EOL
			lRet := .F.
		endIf
	endIf
	
	If(Empty(allTrim(cNumRes)))
		cMsgErro += " - Preencher corretamente o campo 'Número da Resolução'" + EOL
		lRet := .F.
	endIf
	
	If(Empty(dDTIniVig))
		cMsgErro += " - Preencher corretamente o campo 'Data início da vigência da Resolução'" + EOL
		lRet := .F.
	endIf
	
	If(Empty(dFruiIni))
		cMsgErro += " - Preencher corretamente o campo 'Data início do prazo de Fruição'" + EOL
		lRet := .F.
	endIf

	If(Empty(cFruicao))
		cMsgErro += " - Preencher corretamente o campo 'Fruição (meses)'" + EOL
		lRet := .F.
	endIf
	
	If(Empty(cCarenc))
		cMsgErro += " - Preencher corretamente o campo 'Carência (anos)'" + EOL
		lRet := .F.
	endIf
	
	if(!lRet)
		alert(cMsgErro)
	endIf
return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} vldFruic
Permite a manutenção de dados armazenados em .

@author    TOTVS | Developer Studio - Gerado pelo Assistente de Código
@version   1.xx
@since     22/03/2016
/*/
//------------------------------------------------------------------------------------------
static function vldFruic()
	local lret		:= .F.
	//local dDataDec	:= ctod("01/" + cMesDec + "/" + cAnoDec)
	
	//if(dFruiIni < dDataBase .and. DateDiffMonth(dFruiIni,dDataBase) >= 1 .and. dDataDec <= dDataBase)
		lret		:= .T.
	//else
	//	alert("Não existem resoluções para esse período")
	//endIf
return lret

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} setValores
Permite a manutenção de dados armazenados em .

@author    TOTVS | Developer Studio - Gerado pelo Assistente de Código
@version   1.xx
@since     22/03/2016
/*/
//------------------------------------------------------------------------------------------
static function setValores(aIncent)
	nSaldo		:= aIncent[1]
	nVlIncent	:= aIncent[1]
	nVlICMDl	:= nSaldo * (aDesenv[2] / 100)
	nVlICMNDl	:= nSaldo - nVlICMDl
	
	//--< Valores para liquidacao de parcelas >---------------------------------------------
	nVlNomDil	:= nVlICMDl
	nVlDlAtu	:= nVlNomDil
	nVlAtuPg	:= nVlNomDil * (aDesenv[2] / 100)
return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} vldParc
Permite a manutenção de dados armazenados em .

@author    TOTVS | Developer Studio - Gerado pelo Assistente de Código
@version   1.xx
@since     23/03/2016
/*/
//------------------------------------------------------------------------------------------
static function vldParc()
	local lRet := .F.
	
	if(lChkPar)
		if(empty(dDtPgto))
			alert("Por favor, preencha a data de pagamento!")
		else
			lRet := .T.
		endIf
	else
		lRet := .T.
	endIf
return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} getEstado
Permite a manutenção de dados armazenados em .

@author    TOTVS | Developer Studio - Gerado pelo Assistente de Código
@version   1.xx
@since     24/03/2016
/*/
//------------------------------------------------------------------------------------------
static function getEstado(cUF)
	local cQuery	:= ""
	local cAliasCC2	:= GetNextAlias()
	local aMun		:= {}
	
	if(len(allTrim(cUF)) > 0)
		cAliasCC2	:= GetNextAlias()
		aCC2 := {}
		
		cQuery := " SELECT * "
		cQuery += "	FROM " + retSQLName("CC2") + " AS CC2 "
		cQuery += "	WHERE "
		cQuery += "		CC2.CC2_FILIAL	= '"+ xFilial("CC2") +"' AND "
		cQuery += "		CC2.CC2_EST		= '"+ cUF +"' AND "
		cQuery += "		CC2.D_E_L_E_T_	= '' "
		cQuery += "	ORDER BY "
		cQuery += "		CC2.CC2_MUN "
		dbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),cAliasCC2,.F.,.T.)
		
		(cAliasCC2)->(dbGoTop())
		while((cAliasCC2)->(!eof()))
			aadd(aCC2, {(cAliasCC2)->(CC2_EST), (cAliasCC2)->(CC2_CODMUN), allTrim((cAliasCC2)->(CC2_MUN))})
			aadd(aMun, allTrim((cAliasCC2)->(CC2_MUN)))
			(cAliasCC2)->(dbSkip())
		endDo
		
		(cAliasCC2)->(dbCloseArea())
	else
		aMun		:= {''}
	endIf
return aMun