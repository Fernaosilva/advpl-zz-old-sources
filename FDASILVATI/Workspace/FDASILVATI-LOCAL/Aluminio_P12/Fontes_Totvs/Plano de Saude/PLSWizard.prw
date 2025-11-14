#INCLUDE "TOTVS.CH"
#INCLUDE "APWIZARD.CH"    
#INCLUDE "FWBROWSE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} plsWizard
Wizard do modulo plano de saude

@author  PLS TEAM
@version P11
@since   25/08/2014
/*/
//-------------------------------------------------------------------  
function plsWizard()
local oWizard	 	:= nil
local cFileTAR	:= 'plswizard.tar'
local cFileGZ		:= 'plswizard.tar.gz'
local aChkFile	:= {}

private __WIZFILE 	:= "\plswizard"
private __logWizard	:= "plswizard"+strTran(time(),':','')+'.log'
private __nLinBrw	:= 1
private __aDad		:= {{}}
private __cCodOpe	:= space(4)  
private __cNomOpe	:= space(60)
private __cCNPJ		:= space(14)
private __cRegAns	:= space(6)

private __cAbrange	:= space(30) 
private __cModOpe	:= space(30) 
private __lOdonto	:= .f.
private __lTiss		:= .f.
private __lPortal	:= .f.
private __lDemo		:= .f.
private __lExec		:= .f.

private __aMatAbr	:= {}
private __aMatMod	:= {}
private __aRecnoSM0	:= {}
private __aMatOpe	:= {}
private __aMatBase	:= {}

//verifica se o diretorio existe se nao cria
if !existDir(__WIZFILE)
	if makeDir(__WIZFILE) <> 0
		msgAlert('Impossivel criar diretorio plswizard')
		return
	endIf
endIf

//verifica se existe arquivos CSV ja descompactados na pasta e nao descompacta novamente
aChkFile := directory(__WIZFILE + '\' + "*.csv")

//descompacta se nao existir arquivos CSV na pasta
if len(aChkFile)==0
	if file(__WIZFILE + '\' + cFileGZ) 
		
		//Linux entra na pasta onde estao os arquivo do WIZARD e digite tar -zcvf plswizard.tar.gz *.*
		
		//Windows 
		//Baixar TAR (http://gnuwin32.sourceforge.net/packages/gtar.htm) 
		//GZIP (http://gnuwin32.sourceforge.net/packages/gzip.htm)
		//Entre no command digite CMD. Com o command aberto digite "path =C:\Program Files (x86)\GnuWin32\bin" e ENTER
		//Na pasta contendo os arquivos do WIZARD digite o comando abaixo.
		//tar -cvf plswizard.tar *.* e depois gzip plswizard.tar. Vai criar o arquivo plswizard.tar.gz
		//ou baixe o 7zip e siga o mesmo passo acima (windows) com a diferenca de usando interface grafica.
		
		if gzDecomp( __WIZFILE + '\' + cFileGZ, __WIZFILE )
		
			if tarDecomp( __WIZFILE + '\' + cFileTAR, __WIZFILE )
				fErase(__WIZFILE + '\' + cFileTAR)
			else	
				msgAlert('Não foi possível deconpactar arquivo ['+__WIZFILE + '\' + cFileTAR+']')
				return
			endIf
		else
			msgAlert('Não foi possível deconpactar arquivo ['+__WIZFILE + '\' + cFileGZ+']')
			return
		endIf	
	else	
		msgAlert('Arquivo de dados não encontrado ['+__WIZFILE + '\' + cFileTAR+']')
		return
	endIf
endIf

//ajuste pasta 
__WIZFILE := PLSMUDSIS(__WIZFILE + '\')

//monta matriz usado no combo
__aMatAbr	:= getConField('BF7','BF7_DESORI')
__aMatMod	:= getConField('BTZ','BTZ_DESCRI')

//verifica se existe ao menos uma operadora
__lExec := getBA0()

//wizard
DEFINE WIZARD oWizard;
		TITLE 'Preparação do modulo plano de saúde.';
		HEADER 'Carga de dados iniciais';
		TEXT "Bem vindo ao assistente de configuração do plano de saude,"+ CRLF +"após alguns passos o modulo estará pronto para utilização."+ CRLF +"Clique em Avançar para prosseguir.";
		PANEL

//Não permite o usuário sair do Wizard pelo ESC.		
oWizard:oDlg:lEscClose := .F. 

//Identificação do negocio - panel 2
PLWPassoIN(@oWizard)

//Complementacao abrangencia, modalidade etc - panel 3
PLWPassoAM(@oWizard)

//Portal - panel 4
PLWPassoPO(@oWizard)

//Filial - panel 5
PLWPassoFI(@oWizard)

//Conclusao - panel 6
PLWPassoCC(@oWizard)

ACTIVATE WIZARD oWizard CENTERED VALID {|| iIf(__lExec,.t., getVld() ) }

return

//---------------------------------------------------------------------------------
/*/{Protheus.doc} PLWPassoIN
Painel para identificação do negocio
@param oWizard	Objeto onde os componentes serão criados

@author  PLS TEAM
@version P11
@since   25/08/2014
/*/
//---------------------------------------------------------------------------------
static function PLWPassoIN(oWizard)	
local oPanel 	:= nil

//Panel
CREATE PANEL oWizard;
		HEADER "Identificação";
		MESSAGE CRLF + "Informações da Operadora.";
		BACK {||.t.};
		NEXT {|| showNextParam(oWizard) };
		PANEL
	
	oPanel := oWizard:getPanel(oWizard:nTPanel)

	@ 010, 005 SAY 'Código' OF oPanel SIZE 150, 008 PIXEL
	@ 018, 005 msGet __cCodOpe OF oPanel SIZE 10, 9 PIXEL Picture "@R !.!!!" VALID !(len(alltrim(__cCodOpe)) <> 4) WHEN getAltera()

	@ 030, 005 SAY 'Nome' OF oPanel SIZE 150, 008 PIXEL
	@ 038, 005 msGet __cNomOpe OF oPanel SIZE 250, 9 PIXEL WHEN getAltera()

	@ 050, 005 SAY 'CNPJ' OF oPanel SIZE 150, 008 PIXEL
	@ 058, 005 msGet __cCNPJ OF oPanel SIZE 150, 9 PIXEL Picture "@R 99.999.999/9999-99" VALID !(len(alltrim(__cCNPJ)) <> 14) WHEN getAltera()

	@ 070, 005 SAY 'Registro ANS' OF oPanel SIZE 150, 008 PIXEL
	@ 078, 005 msGet __cRegAns OF oPanel SIZE 50, 9 PIXEL Picture "999999" WHEN getAltera()


return

//-------------------------------------------------------------------
/*/{Protheus.doc} PLWPassoAM
Informacoes complementares

@author  PLS TEAM
@version P11
@since   25/08/2014
/*/
//-------------------------------------------------------------------
static function PLWPassoAM(oWizard)
local oPanel		:= nil
local oOdonto		:= nil 
local oTiss		:= nil 
local oPortal		:= nil
local oDemo		:= nil 

//Panel
CREATE PANEL oWizard;
		HEADER "Informações complementares";
		MESSAGE CRLF + "Informações complementares";
		BACK {||.t.};
		NEXT {|| showNextParam(oWizard) };
		PANEL
	
	oPanel := oWizard:getPanel(oWizard:nTPanel)

	@ 010, 005 SAY 'Abrangência' OF oPanel SIZE 150, 008 PIXEL
	@ 018, 005 msCombobox __cAbrange ITEMS __aMatAbr SIZE 200, 9 OF oPanel PIXEL WHEN getAltera()

	@ 030, 005 SAY 'Modalidade' OF oPanel SIZE 150, 008 PIXEL 
	@ 038, 005 msCombobox __cModOpe ITEMS __aMatMod SIZE 250, 9 OF oPanel ON CHANGE __lOdonto := at(upper('ODONTO'),upper(__cModOpe))>0 PIXEL WHEN getAltera()

	@ 055, 005 CHECKBOX oOdonto VAR __lOdonto PROMPT 'Comercializa plano Odontológico' OF oPanel SIZE 250, 009 PIXEL
	
	@ 065, 005 CHECKBOX oTiss VAR __lTiss PROMPT 'Digitação de guias ou recebimento de arquivos TISS' OF oPanel SIZE 250, 009 PIXEL

	@ 075, 005 CHECKBOX oPortal VAR __lPortal PROMPT 'Utilizará Portal para Autorização' OF oPanel SIZE 250, 009 PIXEL

	@ 085, 005 CHECKBOX oDemo VAR __lDemo PROMPT 'Popular tabelas para demonstração?' OF oPanel SIZE 250, 009 PIXEL

return   

//-------------------------------------------------------------------
/*/{Protheus.doc} PLWPassoPO
Portal

@author  PLS TEAM
@version P11
@since   25/08/2014
/*/
//-------------------------------------------------------------------
static function PLWPassoPO(oWizard)
local oPanel		:= nil
local oConf		:= nil
local cIni 		:= ''

//Panel
CREATE PANEL oWizard;
		HEADER "Configuração";
		MESSAGE CRLF + "Exemplo de configuração para utilização do Portal e Robo XML";
		BACK {|| .t. };
		NEXT {|| .t. };
		EXEC {|| cIni := carIni() };
		PANEL

//montra browse
oPanel := oWizard:GetPanel(oWizard:nTPanel)

@ 010,010 GET oConf VAR cIni SIZE 285,125 OF oPanel MULTILINE HSCROLL Pixel READONLY
oConf:bRClicked 	:= {||AllwaysTrue()}
oConf:oFont		:= TFont():New("Courier New",0,16)

return   

//-------------------------------------------------------------------
/*/{Protheus.doc} PLWPassoFI
Filial

@author  PLS TEAM
@version P11
@since   25/08/2014
/*/
//-------------------------------------------------------------------
static function PLWPassoFI(oWizard)
local nI			:= 0
local oBrwFil		:= nil
local oPanel		:= nil
local aMatCab		:= {}
local aRecSM0		:= {}

//Panel
CREATE PANEL oWizard;
		HEADER "Registro de empresa e filial";
		MESSAGE CRLF + "Empresa e Filial";
		BACK {|| showPrevParam(oWizard) };
		NEXT {|| showNextParam(oWizard) };
		PANEL

oPanel := oWizard:GetPanel(oWizard:nTPanel)

dbSelectArea("SM0")

//Carrega o vetor conforme a condicao
dbGotop()

aRecSM0 := fWLoadSM0()

for nI:=1 to  len(aRecSM0)
	aadd(__aRecnoSM0,{aRecSM0[nI][1],aRecSM0[nI][6],aRecSM0[nI][2],aRecSM0[nI][3],aRecSM0[nI][4],aRecSM0[nI][5],aRecSM0[nI][7],allTrim(cValToChar(aRecSM0[nI][12])),.f.})
next nI

//Monta a tela para usuario visualizar consulta
if len(__aRecnoSM0)>0
	aadd(aMatCab,{"Grupo Emp","@!",050})
	aadd(aMatCab,{"Descrição","@!",100})
	aadd(aMatCab,{"Código","@!",030})
	aadd(aMatCab,{"Empresa","@!",030})
	aadd(aMatCab,{"Unidade","@!",030})
	aadd(aMatCab,{"Filial","@!",030})
	aadd(aMatCab,{"Descrição","@!",100})
	aadd(aMatCab,{"Recno","@!",030})
endIf

oBrwFil := PLSSELOPT("","Marca e Desmarca todos",__aRecnoSM0,aMatCab,3,.t.,.t.,.f.,oPanel,000,010,115,294)

return   

//-------------------------------------------------------------------
/*/{Protheus.doc} PLWPassoCC
Conclusao

@author  PLS TEAM
@version P11
@since   25/08/2014
/*/
//-------------------------------------------------------------------
static function PLWPassoCC(oWizard)
local oPanel	:= nil

//Panel
CREATE PANEL oWizard;
		HEADER "Registro da Operadora";
		MESSAGE CRLF + "Operadora(s)";
		BACK {|| showPrevParam(oWizard) };
		FINISH {|| showFinish(@oWizard) };
		EXEC {|| carDad(oPanel) };
		PANEL

oPanel := oWizard:GetPanel(oWizard:nTPanel)

//Browse de operadora carrega no EXEC

@ 125,005 BUTTON "Incluir outra Operadora" ACTION eval( {|| setNew(@oWizard) } ) SIZE 60, 11 OF oPanel PIXEL

return   

//-------------------------------------------------------------------
/*/{Protheus.doc} showFinish
Move para o fim dos parametros

@author  PLS TEAM
@version P11
@since   25/08/2014
/*/
//-------------------------------------------------------------------
static function showFinish(oWizard)
local lRet := .t.

private oProcess	:= nil
private _lEnd	:= .f.

//verifica se ao menos uma operadora foi selecionada
lRet := aScan(__aMatOpe,{|x| x[len(__aMatOpe[1])] == .t.})>0

if !lRet
	msgAlert('Selecione ao menos uma Operadora.')
else
	if msgYesNo("Confirma a atualização dos dados?","Atenção")
		oProcess := msNewProcess():new( {|_lEnd| __lExec := gravaDad() },'Aguarde..','Processando',.T.)
		oProcess:activate()
	endIf
	oWizard:setFinish()
endIf		

return(lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} showNextParam
Validacao do paniel se passa para o proximo ou nao

@author  PLS TEAM
@version P11
@since   25/08/2014
/*/
//-------------------------------------------------------------------
static function showNextParam(oWizard)
local lRet := .t.

do case
	//Identificacao do Negocio - PLWPassoIN 
	case oWizard:nPanel == 2  
		
		if empty(__cCodOpe) .or. empty(__cNomOpe) .or. empty(__cCNPJ) .or. empty(__cRegAns)
			lRet := .f.
		endIf
		
		if !lRet
			msgAlert('Infome um conteúdo para os campos')
		else
			setCon('CODOPE',__cCodOpe,"Código","@R !.!!!",030)
			setCon('NOMINT',__cNomOpe,"Nome","@C",160)
			setCon('CNPJ',__cCNPJ,"CNPJ","@R 99.999.999/9999-99",070)
			setCon('REGISTROANS',__cRegAns,"Registro ANS","999999",050)
		endIf
		
	//Abrangencia e Modalidade - PLWPassoAM
	case oWizard:nPanel == 3  
	
		setCon('ABRANGENCIA',__cAbrange,"Abrangência","@C",080)
		setCon('MODALIDADEOPERADORA',__cModOpe,"Modalidade","@C",100)
		setCon('ODONTO',iif(__lOdonto,'SIM','NAO'),"Odontologia","@!",040)
		setCon('TISS',iif(__lTiss,'SIM','NAO'),"Tiss/Guias","@!",040)
		setCon('PORTAL',iif(__lPortal,'SIM','NAO'),"Portal","@!",040)
		setCon('DEMO',iif(__lDemo,'SIM','NAO'),"Demonstração","@!",040)
		
		//verifica se exibe o Passo - ini de configuracao
		if getCon('PORTAL')!='SIM'
			oWizard:nPanel := 4	
		endIf
		
	//Filial - PLWPassoFI
	case oWizard:nPanel == 5

		lRet := aScan(__aRecnoSM0,{|x| x[len(__aRecnoSM0[1])] == .t.})>0
		
		if !lRet
			msgAlert('Selecione ao menos uma Empresa/Filial.')
		endIf
	  
endCase
 
return(lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} showPrevParam
Validacao do paniel se volta ou nao

@author  PLS TEAM
@version P11
@since   25/08/2014
/*/
//-------------------------------------------------------------------
static function showPrevParam(oWizard)

do case
	//Filial - PLWPassoFI	
	case oWizard:nPanel == 5  
		
		//verifica se exibe o Portal - PLWPassoPO
		if getCon('PORTAL')!='SIM'
			oWizard:nPanel := 4	
		endIf
			
	//Conclusao - PLWPassoCC	
	case oWizard:nPanel == 6
		//atualiza variaveis
		__cCodOpe 	:= getCon('CODOPE')
		__cNomOpe 	:= getCon('NOMINT')
		__cCNPJ 	:= getCon('CNPJ')
		__cRegAns 	:= getCon('REGISTROANS')
		
		__cAbrange	:= getCon('ABRANGENCIA')
		__cModOpe	:= getCon('MODALIDADEOPERADORA')
		
		__lOdonto	:= getCon('ODONTO')=='SIM'
		__lTiss	:= getCon('TISS')=='SIM'
		__lPortal	:= getCon('PORTAL')=='SIM'
		__lDemo	:= getCon('DEMO')=='SIM'
	  
endCase

return(.t.)

//-------------------------------------------------------------------
/*/{Protheus.doc} setNew
Novo registro

@author  PLS TEAM
@version P11
@since   25/08/2014
/*/
//-------------------------------------------------------------------
static function setNew(oWizard,lMudPN)
default oWizard	:= nil
default lMudPN 	:= .t.

__nLinBrw := len(__aDad) + 1

if __nLinBrw > len(__aDad)
	aadd(__aDad,{})
endIf

__cCodOpe	:= space(4)  
__cNomOpe	:= space(60)
__cCNPJ	:= space(14)
__cRegAns	:= space(6)

__cAbrange	:= iIf(len(__aMatAbr)>1,__aMatAbr[1],space(30)) 
__cModOpe	:= iIf(len(__aMatMod)>1,__aMatMod[1],space(30)) 

__lOdonto	:= .f.
__lTiss	:= .f.
__lPortal	:= .f.
__lDemo	:= .f.


if lMudPN
	oWizard:getPanel(2) 
	oWizard:setPanel(2) 
	oWizard:refreshButtons()
endIf

return

//-------------------------------------------------------------------
/*/{Protheus.doc} carDad
Carrega browse das operadora

@author  PLS TEAM
@version P11
@since   25/08/2014
/*/
//-------------------------------------------------------------------
static function carDad(oPanel)
local nFor,nI	:= 0
local cMacro	:= ''
local bBlock	:= ''
local lCab	:= .t.
local aMatCab	:= {}
local aDad	:= {}
local oBrwWiz	:= nil

__aMatOpe := {}

//monta cabecalho e corpo do browse
for nI:=1 to len(__aDad)

	aDad := __aDad[nI]
	
	cMacro := '{||aadd(__aMatOpe,{'
	
	for nFor:=1 to len(aDad)
		if lCab
			aadd(aMatCab,{aDad[nFor,1],aDad[nFor,2],aDad[nFor,3]})
		endIf	
		
		cMacro += " '"+aDad[nFor,5]+"'"+ iif(len(aDad)!=nFor,',','')
	next
	
	cMacro += ',.f.})}'
	
	eval(&cMacro)
	lCab := .f.
next

oBrwWiz := PLSSELOPT("","Marca e Desmarca todos",__aMatOpe,aMatCab,3,.t.,.t.,.f.,oPanel,000,010,100,294)

oBrwWiz:bChange := {|| __nLinBrw := oBrwWiz:nAt }

__nLinBrw := oBrwWiz:nAt
return

//-------------------------------------------------------------------
/*/{Protheus.doc} retCol
retorna o conteudo da coluna

@author  PLS TEAM
@version P11
@since   25/08/2014
/*/
//-------------------------------------------------------------------
static function retCol(oBrwWiz,nFor)
local aMatDad := oBrwWiz:aArray

cRet := OemToAnsi( iIf(oBrwWiz:nAt<=len(aMatDad),aMatDad[oBrwWiz:nAt,nFor],'') )
	
return cRet

/*/{Protheus.doc} getCon
Retorna conteudo conforme campo

@author Alexander Santos
@since 25/09/14
@version 1.0
/*/
static function getCon(cCampo,lPos)
local xConteudo 	:= ''
local nPos		:= 0
default lPos		:= .f.

if (nPos := exisCon(cCampo))>0
	xConteudo := iIf(lPos,nPos,upper(__aDad[__nLinBrw,nPos,5]))
endIf

return(xConteudo)

//-------------------------------------------------------------------
/*/{Protheus.doc} setCon
set conteudo na matriz de dados

@author  PLS TEAM
@version P11
@since   25/08/2014
/*/
//-------------------------------------------------------------------
static function setCon(cCampo,cConteudo,cDescri,cPic,cTam)
local nPos := 0

if (nPos := exisCon(cCampo))==0
	aadd(__aDad[__nLinBrw],{cDescri,cPic,cTam,cCampo,cConteudo})
else
	__aDad[__nLinBrw,nPos,5]	:= cConteudo
endIf

return

//-------------------------------------------------------------------
/*/{Protheus.doc} exisCon
verifica se o registro ja existe

@author  PLS TEAM
@version P11
@since   25/08/2014
/*/
//-------------------------------------------------------------------
static function exisCon(cCampo)
local nPos := 0
	
nPos := aScan(__aDad[__nLinBrw],{|x| upper(x[4]) == upper(cCampo)})
	
return(nPos)

//-------------------------------------------------------------------
/*/{Protheus.doc} getConField
Retorna o conteudo de campos de um arquivo

@author  PLS TEAM
@version P11
@since   25/08/2014
/*/
//-------------------------------------------------------------------
static function getConField(cFile,cCampo)
local lRet 		:= .t.
local nH	 		:= 0
local nI			:= 0
local nQtdReg		:= 0
local nPos		:= 0
local cSeparador	:= ';'
local cLine		:= ''
local aMatCab		:= {}
local aMatLine	:= {}
local aMatDad		:= {}
local aArq 		:= directory(__WIZFILE+"*.csv")

//procura o arquivo no diretorio e retorna o nome completo.
if (nPos := aScan(aArq,{|x| upper(cFile) $ upper(x[1]) })) > 0
	
	cFile := allTrim(aArq[nPos,1])

	nH := ft_fUse(allTrim(__WIZFILE)+cFile)
	
	ft_fGotop()
	while (!ft_fEof())
	
		cLine := upper(ft_fReadLn())
		
		if empty(cLine)
			ft_fSkip()
			loop
		endIf
		
		nQtdReg++
		
		if nQtdReg==1
			aMatCab := strToKarr(cLine,cSeparador)
			
			if (nPos := aScan(aMatCab,{|x| x == upper(cCampo)}))==0
				plslogfil("Campo ["+cCampo+"] nao encontrado no arquivo ["+cFile+"]",__logWizard)
				exit
			endIf
			ft_fSkip()
			loop
		else
			aMatLine := strToKarr(cLine,cSeparador)
		endIf	
		//inclui o conteudo do arquivo na matriz
		if nPos>0
			aadd(aMatDad,aMatLine[nPos])
		endIf	
		
	ft_fSkip()
	endDo	
	
	ft_fUse()
	nH := nil
else
	plslogfil("Arquivo ["+__WIZFILE+cFile+"] nao encontrado!",__logWizard)		
endIf

return(aMatDad)


//-------------------------------------------------------------------
/*/{Protheus.doc} getMat
Montra matriz para tratamento de operadora odonto ou de saude

@author Alexander Santos
@since 25/09/14
@version 1.0
/*/
//-------------------------------------------------------------------
static function getMat(aMatRel,aMatTiss,aTabOdo,aMatOdo,aNTabOdo,aMatRetO,aMatFicO,aMatNVld)
local nH			:= 0 
local cFile		:= 'termos-odonto-medico.ini'
local cLinha		:= ''
local cTipo		:= ''
local cSeparador	:= ';'
local aAux		:= {}

if file(__WIZFILE+cFile)

	nH := FT_FUse(__WIZFILE+cFile)
	
	FT_FGotop()
	
	//Todas as linhas se arquivos
	if nH <> -1
		while (!FT_FEof())
		
			cLinha := FT_FREADLN()
			
			if empty(cLinha)
				FT_FSkip()
				loop
			endIf

			if left(cLinha,1) == '#'
				cTipo := left(cLinha,5)
				FT_FSkip()
				loop
			endIf	
			
			do case
				// #1010-De/Para do cabeçalho das tabelas TISS disponibilizadas pela ANS
				case cTipo == '#1010'
					
					aAux := strToKarr(cLinha,cSeparador)
					
					aadd(aMatRel,{aAux[1],aAux[2]})
	
				// #1020-Arquivos relacionados ao processo TISS
				case cTipo == '#1020'
					
					aadd(aMatTiss,cLinha)
	
				// #1030-Arquivos exclusivos da operadora odontologia   
				case cTipo == '#1030'
					
					aadd(aTabOdo,cLinha)
	
				// #1040-Termos relacionados a operadora odontologia  
				case cTipo == '#1040'
					
					aadd(aMatOdo,cLinha)
	
				// #1050-Arquivos exclusivos da operadora de saúde 
				case cTipo == '#1050'
					aadd(aNTabOdo,cLinha)
	
				// #1060-Termos relacionados a operadora de saúde que serão retirados quando for somente operadora odontológica  
				case cTipo == '#1060'
	
					aadd(aMatRetO,cLinha)
	
				// #1070-Tabela e Termos relacionados a operadora odontológica que ficam quando for somente operadora odontológica 
				case cTipo == '#1070'
					aadd(aMatFicO,cLinha)
					
				// #1080-Tabelas que não sao verificadas pela rela 1040,1060 e 1070
				case cTipo == '#1080'
					
					aadd(aMatNVld,cLinha)
					
			endCase	
			
		FT_FSkip()
		endDo
		
		FT_FUse()
	endIf
else
	plslogfil('Arquivo contendo termos de tratamento de operadora odontologica e de saude nao encontrado',__logWizard)		
endIf

return()

//-------------------------------------------------------------------
/*/{Protheus.doc} gravaDad
Grava dados

@author Alexander Santos
@since 25/09/14
@version 1.0
/*/
//-------------------------------------------------------------------
static function gravaDad() 
local nI,nY,nX	:= 0
local nH,nOpe		:= 0	
local nPos		:= 0
local nQtdLin		:= 0
local nQtdReg		:= 0
local nPosCP 		:= 0
local nPosNP 		:= 0
local nHoraBase 	:= seconds()
local cHoraBase 	:= time()
local cFile		:= ''
local cLine		:= ''
local cDesCmp		:= ''
local cAlias		:= ''
local	cModOpe	:= ''
local aArq 		:= directory(__WIZFILE+"*.csv")
local nQtdFile 	:= len(aArq) 
local cSeparador	:= ';'
local lFirst		:= .t.
local aMatLine	:= {}
local aMatCab		:= {}

local aMatRel		:= {}
local aMatTiss	:= {}
local aTabOdo		:= {}
local aMatOdo		:= {}
local aNTabOdo	:= {}
local aMatRetO	:= {}
local aMatFicO	:= {}
local aMatNVld	:= {}

local aMatUsr		:= {}
local aMatTro		:= {}
local aTabNP		:= {}
local aAux		:= {}
local aMatSix		:= {}
local lTiss 		:= .f.
local lOdonto		:= .f.
local lDemo		:= .f.
local lOnlyOd		:= .f.

//montra matriz para tratamento entre operadora odonto e de saude
getMat(aMatRel,aMatTiss,aTabOdo,aMatOdo,aNTabOdo,aMatRetO,aMatFicO,aMatNVld)

// Processamento 
oProcess:setRegua1(nQtdFile)

//Quantidade de operadoras
for nOpe:=1 to len(__aMatOpe)

	if __aMatOpe[nOpe,len(__aMatOpe[nOpe])]
	 
		__nLinBrw	:= nOpe
		
		//pega dados da operadora que esta sendo processada
		cModOpe	:= getCon('MODALIDADEOPERADORA')
		lTiss 		:= getCon('TISS')=='SIM'
		lOdonto	:= getCon('ODONTO')=='SIM'
		lDemo		:= getCon('DEMO')=='SIM'
		lOnlyOd	:= at('ODONTO',getCon('MODALIDADEOPERADORA'))>0
		
		//Quantidade de arquivos
		for nI:=1 to nQtdFile
			cFile 		:= allTrim(aArq[nI,1])
			cAlias	 	:= left(cFile,3)
			nQtdReg	:= 0
			aMatTro	:= {}
			aMatSix	:= {}
			
			// abre a area 
			dbSelectArea(cAlias)
			
			//verifica se a tabela e de demonstracao 
			if !lDemo .and. at('DEMONSTRACAO',upper(cFile))>1
				loop
			endIf
			
			//Tabelas do questionario que nao serao processadoas serve para combo de opcao
			if !lFirst .and. cAlias == 'BTQ'
				loop
			endIf
			
			//odontologia - 1050 
			if lOnlyOd	
				if aScan(aNTabOdo,{|x| upper(x) $ upper(cFile) })>0
					plslogfil('regra 1050 - Tabela ['+cFile+']',__logWizard)
					loop
				endIf
				lOdonto := .t.
			endIf
		   
		   //se nao for odontologia - 1030
			if !lOdonto
				if aScan(aTabOdo,{|x| upper(x) $ upper(cFile) })>0
					plslogfil('regra 1030 - Tabela ['+cFile+']',__logWizard)
					loop
				endIf
			endIf
			
			//TISS - 1020
			if !lTiss
				if aScan(aMatTiss,{|x| upper(x) $ upper(cFile) })>0
					plslogfil('regra 1020 - Tabela ['+cFile+']',__logWizard)				
					loop
				endIf	
			endIf

			//abre o arquivo
			nH 		 := ft_fUse(allTrim(__WIZFILE)+cFile)
			nQtdLin := ft_fLastRec()

			//se for BX4 pega usuario do configuradora
			if 'BX4' == cAlias
				
				//Carrega usuarios do configurado 
				aAux := allUsers()
		
				for nX:=1 to len(aAux)
					
					//Verifica se o usuario do configurador pertence ao modulo pls 
					if aScan(aAux[nX,3],{|x| "335" $ x })>0
						aadd(aMatUsr,{aAux[nX,1,1],aAux[nX,1,2]})
					endIf
				next
				
				nQtdLin := len(aMatUsr)
			endIf
			
			// seta barra 
			oProcess:incRegua1('Arquivo: ' + left(cFile,30) )
			oProcess:setRegua2(nQtdLin)
			
			// transacao 
			BEGIN TRANSACTION
			
			// lendo arquivo
			ft_fGotop()
			while (!ft_fEof())
		
				cLine := upper(ft_fReadLn())
				
				if empty(cLine)
					ft_fSkip()
					loop
				endIf

				nQtdReg++
				
				if nQtdReg==1
					if at('$',cLine)>0
						cSeparador := '$'
					elseif at('~',cLine)>0
						cSeparador := '~'
					else
						cSeparador := ';' 
					endIf
				endIf	
		
				cLine := strTran(cLine,cSeparador,cSeparador+" ")
				
				//cabecalho
				if nQtdReg==1
				
					aMatCab := strToKarr(cLine,cSeparador)
					
					//Se nao for a a primeira operadora so deixa passar para tabelas que tem codint ou codope 
					if !lFirst
						if aScan(aMatCab,{|x| '_CODINT' $ x }) == 0 .and. aScan(aMatCab,{|x| '_CODOPE' $ x }) == 0
							exit
						endIf 
					endIf
					
					//ajusta cabecalho das tabelas TISS TAB?? - 1010
					if cAlias == 'BTQ'
					
						for nX:=1 to len(aMatCab)
							cDesCmp := FwNoAccent(allTrim(aMatCab[nX]))
							
							if empty(cDesCmp)
								cDesCmp := 'BRANCO'
							endIf
							
							if (nPos := aScan(aMatRel,{|x| cDesCmp == x[1] }))>0
								aMatCab[nX] := aMatRel[nPos,2]
							endIf
						next
						aadd(aMatCab,'BTQ_CODTAB')
					endIf
					
					//verifica a opcao e troca o conteudo do arquivo por dados do questionario
					if cAlias == 'BA0'
						setTro(aMatTro,aMatCab,'BA0_CODIDE',left(getCon('CODOPE'),1))
						setTro(aMatTro,aMatCab,'BA0_CODINT',right(getCon('CODOPE'),3))
						setTro(aMatTro,aMatCab,'BA0_NOMINT',getCon('NOMINT'))
						setTro(aMatTro,aMatCab,'BA0_CGC',getCon('CNPJ'))
						setTro(aMatTro,aMatCab,'BA0_SUSEP',getCon('REGISTROANS'))
						setTro(aMatTro,aMatCab,'BA0_GRUOPE',getPGM(__aMatAbr,getCon('ABRANGENCIA')) )
						setTro(aMatTro,aMatCab,'BA0_MODOPE',getPGM(__aMatMod,getCon('MODALIDADEOPERADORA')) )
					
					//posicao inicial do codigo e a operadora	
					elseIf cAlias $ 'BJ3,BJ9,BIL'	
						setTro(aMatTro,aMatCab,'_CODIGO',getCon('CODOPE'),'*')
					else
						if cAlias != 'BX4'
							setTro(aMatTro,aMatCab,'_CODOPE',getCon('CODOPE'))
						endIf	
						setTro(aMatTro,aMatCab,'_CODINT',getCon('CODOPE'))
						setTro(aMatTro,aMatCab,'_NOMINT',getCon('NOMINT'))
						setTro(aMatTro,aMatCab,'_ABRANG',getPGM(__aMatAbr,getCon('ABRANGENCIA')))
					endIf
					
					ft_fSkip()
					loop
				else
					oProcess:incRegua2('Registro: ' + cValtoChar(nQtdReg) + ' de '+ cValToChar(nQtdLin))
					
					//somente se nao tiver na regra - 1080
					if aScan(aMatNVld,{|x| upper(x) == upper(cAlias) })==0  
					
						//Verifica modalidade
						if cAlias == 'BTZ' .and. !(upper(allTrim(cModOpe)) $ cLine) 
							ft_fSkip()
							loop
						endIf
	
						//se nao for odontologia - 1040 
						if !lOdonto
							if aScan(aMatOdo,{|x| upper(x) $ cLine })>0
								plslogfil('regra 1040 - Tabela ['+cFile+'] conteudo da linha ['+cLine+']',__logWizard)
								ft_fSkip()
								loop
							endIf 
						endIf
						
						//somente odonto - 1060
						if lOnlyOd .and.  !('ODONTO' $ cLine) 
						
							//somente tabelas que nao sao do processo odonto - 1030
							if aScan(aTabOdo,{|x| upper(x) $ upper(cFile) }) == 0
								
								//termos retirados quando e somente odonto - 1060
								if aScan(aMatRetO,{|x| upper(x) $ cLine })>0
									plslogfil('regra 1060 - Tabela ['+cFile+'] conteudo da linha ['+cLine+']',__logWizard)
									ft_fSkip()
									loop
								endIf
								
								//termos que ficam quando e somente odontologico o restante retira - 1070
								if (nPos := aScan(aMatFicO,{|x| cAlias $ upper(x) }))>0
									
									aAux := strToKarr(right(aMatFicO[nPos],len(aMatFicO[nPos])-4),';')
									
									//se nao pertence retira 
									if aScan(aAux,{|x| upper(x) $ cLine })==0
										plslogfil('regra 1070 - Tabela ['+cFile+'] conteudo da linha ['+cLine+']',__logWizard)
										ft_fSkip()
										loop
									endIf
								endIf
							endIf
						endIf	
					endIf
					
					aMatLine := strToKarr(cLine,cSeparador)
					
					if cAlias == 'BTQ'
						aadd(aMatLine,subStr(cFile,8,2))
					endIf
				endIf	
				
				//verifica colunas cabecalho x conteudo
				if len(aMatCab) <> len(aMatLine)
		
					plslogfil(replicate('*',30),__logWizard)
					plslogfil('Arquivo ['+cFile+']',__logWizard)
					plslogfil('Verifique a tabela ['+cAlias+']',__logWizard)
					plslogfil('conteudo da linha ['+cValToChar(nQtdReg)+']',__logWizard)
					plslogfil('Quantidade no cabelho ['+cValtoChar(len(aMatCab))+']',__logWizard)
					plslogfil('Quantidade na linha   ['+cValtoChar(len(aMatLine))+']',__logWizard)
					
					aadd(aTabNP,{cAlias,nQtdReg,len(aMatCab),len(aMatLine),cFile} )
					exit
				endIf
				
				//carregamento integrado BX4 - usuarios do CFG (configurador)
				if cAlias == 'BX4'
				
					nPosCP := aScan(aMatCab,{|x| allTrim(x) == 'BX4_CODOPE'})
					nPosNP := aScan(aMatCab,{|x| allTrim(x) == 'BX4_NOMOPE'})
					
					if nPosCP>0 .and. nPosNP>0
						
						//Carrega usuarios do configurado 
						for nX:=1 to len(aMatUsr)
							
							oProcess:incRegua2('Registro: ' + cValtoChar(nX) + ' de '+ cValToChar(nQtdLin))
						
							aMatLine[nPosCP] := aMatUsr[nX,1]
							aMatLine[nPosNP] := aMatUsr[nX,2]
							
							//grava registro 
							recDad(cAlias,aMatCab,aMatLine,aMatTro,aMatSix)
						next
						exit
					else
						plslogfil('Campos BX4_CODOPE ou BX4_NOMOPE não estao presentes no layout da tabela BX4',__logWizard)
					endIf	
					exit
				else
					//grava conteudo na tabela 
					recDad(cAlias,aMatCab,aMatLine,aMatTro,aMatSix)
				endIf	
				
				//proxima linha 
				ft_fSkip()
			endDo
			dbCommitAll()

			END TRANSACTION
		
			ft_fUse()
			nH := nil
			
			//deleta arquivo processado
			if aScan(aTabNP,{|x| x[1] == cAlias})==0
				fErase(__WIZFILE + cFile)
			endIf	
		next
		lFirst := .f.	
	endIf
			
next

cONout("inicio ["+cHoraBase+"] duracao ["+allTrim(str((seconds()-nHoraBase)/60,12,3))+"] minutos")

if !empty(aTabNP)
 	PLSCRIGEN(aTabNP,{ {'Tabela',"@C",30},{'Linha',"@C",50},{'Qtd. Coluna CAB.',"@!",70},{'Qtd. Coluna LINHA',"@!",70},{'Arquivo',"@C",110} },'Verifique as tabelas não processadas')
endIf

return(.t.)

/*/{Protheus.doc} retCHK
Retorna a chave do alias

@author Alexander Santos
@since 25/09/14
@version 1.0
/*/
static function retCHK(cAlias,aMatCab,aMatLine,aMatSix,cCmpFil)
local nX,nPos		:= 0
local nPosI		:= 0
local cChave		:= ''
local cCampo		:= ''
local cConteudo 	:= ''
default aMatSix 	:= {}

if len(aMatSix)==0
	SIX->(dbSetOrder(1))
	if SIX->(msSeek(cAlias+"1"))
		aMatSix := strToKarr(SIX->CHAVE,'+')
	else 
		plslogfil("Indice 1 não encontrado na tabela ["+cAlias+"]",__logWizard)
	endIf	
endIf

for nX:=1 to len(aMatSix)
	
	cCampo := upper(allTrim(aMatSix[nX]))
	
	if cCampo <> cCmpFil 
	
		if (nPos := aScan(aMatCab,{|x| allTrim(x) = cCampo }))>0
		
			if (nPosI := (cAlias)->(fieldPos(cCampo)))>0
			
				cConteudo := retType(cAlias,nPosI,allTrim(aMatLine[nPos]),.t.) 
				
				cChave += cConteudo + space( (cAlias)->(tamSx3(cCampo)[1])-len(cConteudo) )
			endIf	
		else
			exit	
		endIf
		
	endIf	 
next

return(cChave)


/*/{Protheus.doc} setTro
Inclui registro na matriz de troca

@author Alexander Santos
@since 25/09/14
@version 1.0
/*/
static function setTro(aMatTro,aMatCab,cCampo,cConteudo,cConCat)
local nPos := 0
default cConCat := ''

if (nPos := aScan(aMatCab,{|x| upper(cCampo) $ x }))>0
	aadd(aMatTro,{nPos,cConteudo,cConCat})
endIf

return
			

/*/{Protheus.doc} recDad
Gravacao dos dados no alias correspondete

@author Alexander Santos
@since 25/09/14
@version 1.0
/*/
static function recDad(cAlias,aMatCab,aMatLine,aMatTro,aMatSix)
local nI,nX		:= 0
local nPos		:= 0
local cAuxCmp		:= ''
local cCampo		:= ''
local cConteudo	:= ''
local cFilTab		:= ''
local cCmpFil 	:= iIf(left(cAlias,1) == 'S',right(cAlias,2)+"_FILIAL",cAlias+"_FILIAL")
local cChaveIdx	:= ''
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ filial 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cFilTab := (cAlias)->(xFilial(cAlias))
if cFilTab == nil
	cFilTab := (cAlias)->(xFilial(cAlias))
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ troca conteudo 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
for nI:=1 to len(aMatTro)
	if aMatTro[nI,1]>0
		//parte inicial do codigo e a operadora
		if !empty(aMatTro[nI,3])
			aMatLine[aMatTro[nI,1]] := aMatTro[nI,2] + right(aMatLine[aMatTro[nI,1]],4)
		else
			aMatLine[aMatTro[nI,1]] := aMatTro[nI,2]
		endIf	
	endIf
next

//Retorna chave do idx 1 
cChaveIdx := retCHK(cAlias,aMatCab,aMatLine,aMatSix,cCmpFil)

//inclui o registro para as filiais
for nI:=1 to len(__aRecnoSM0)
	
	//se for exclusiva
	if !empty(cFilTab)
		if __aRecnoSM0[nI,len(__aRecnoSM0[nI])]
			cFilTab := __aRecnoSM0[nI,6]	
		else
			loop	
		endIf	
	endIf
	
	//verifica se o registro existe
	(cAlias)->(dbSetOrder(1))
	if !(cAlias)->(msSeek(cFilTab+cChaveIdx))
		//gravacao dos dados
		(cAlias)->(recLock(cAlias,.t.))
			
			//Filial
			if (nPos := (cAlias)->(fieldPos(cCmpFil)))>0
				(cAlias)->(fieldPut(nPos,cFilTab))
			endIf
			//Outros Campos
			for nX:=1 to len(aMatCab)
				cCampo := allTrim(aMatCab[nX])
				
				//tratamento para campos concatenados 
				if cCampo != cAuxCmp
					cAuxCmp 	:= cCampo
					cConteudo 	:= allTrim(aMatLine[nX])
				else
					cConteudo 	+= ', ' + allTrim(aMatLine[nX])
				endIf
				
				if !empty(cConteudo)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
					//³ seta campo 
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
					if (nPos := (cAlias)->(fieldPos(cCampo)))>0
						
						cConteudo := retType(cAlias,nPos,cConteudo)
						
						(cAlias)->(fieldPut(nPos,cConteudo))
					endIf
				endIf		
			next
		(cAlias)->(msUnlock())
	endIf
	//se for compartilhada finaliza
	if empty(cFilTab)
		exit
	endIf	
next
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} retType
Converte conteudo conforme o type

@author  PLS TEAM
@version P11
@since   25/08/2014
/*/
//-------------------------------------------------------------------
static function retType(cAlias,nPos,cConteudo,lString)
local xConteudo := ''
default lString := .f.

if valType((cAlias)->(fieldGet(nPos))) == 'N'
		xConteudo :=  iIf(!lString,val(cConteudo),cConteudo)
elseIf	 valType((cAlias)->(fieldGet(nPos))) == 'D' .and. at('/',cConteudo)>0
	xConteudo := dtos(cTod(cConteudo))
elseIf	 valType((cAlias)->(fieldGet(nPos))) == 'L'
	xConteudo := iIf(cConteudo=='TRUE' .or. cConteudo=='VERDADEIRO' ,.t.,.f.)
elseIf !empty(cConteudo)
	xConteudo := decodeUTF8(cConteudo)
	
	//DecodeUTF8 retornou nil
	if xConteudo == nil .or. empty(xConteudo)
		xConteudo := upper(FwNoAccent(cConteudo))
	else
		xConteudo := upper(FwNoAccent(xConteudo))
	endIf
	
endIf	

return(xConteudo)

//-------------------------------------------------------------------
/*/{Protheus.doc} carIni
Carrega ini exemplo

@author  PLS TEAM
@version P11
@since   25/08/2014
/*/
//-------------------------------------------------------------------
static function carIni()
local nH			:= 0
local nTamanho	:= 0
local cFile		:= 'exmplo-ini-portal-tissonline-roboxml.txt'
local cIni		:= 'Arquivo indisponivel no momento'

//abre arquivo de ini		
if file(__WIZFILE+cFile)
   if (nH := fOpen(__WIZFILE+cFile) ) != -1
		nTamanho := fSeek(nH,0,2)
		 
		fSeek(nH,0,0)
		fRead(nH, @cIni, nTamanho)
   endIf
   fClose(nH)
endIf

return(cIni)

//-------------------------------------------------------------------
/*/{Protheus.doc} getBA0
Verifica se existe operadora e carrega

@author  PLS TEAM
@version P11
@since   25/08/2014
/*/
//-------------------------------------------------------------------
static function getBA0()
local nPos := 0
local lRet := .f.

BA0->(dbSetOrder(1))//BA0_FILIAL+BA0_CODIDE+BA0_CODINT
if BA0->(msSeek(xFilial('BA0')))
	lRet := .t.
	while !BA0->(eof())
		
		//linha na __aDad
		if !empty(__cCodOpe)
			setNew(nil,.f.)
		endIf	
		
		//alimenta dados da BA0
		__cCodOpe	:= BA0->(BA0_CODIDE+BA0_CODINT)  
		__cNomOpe	:= BA0->BA0_NOMINT
		__cCNPJ	:= BA0->BA0_CGC
		__cRegAns	:= BA0->BA0_SUSEP
		
		nPos := val(BA0->BA0_GRUOPE)
		
		if nPos>0 .and. nPos <= len(__aMatAbr)
			__cAbrange	:= __aMatAbr[nPos]
		endIf	 
		
		nPos := val(BA0->BA0_MODOPE)
	
		if nPos>0 .and. nPos <= len(__aMatMod)
			__cModOpe	:= __aMatMod[nPos]
			
			if 'ODONTO' $ upper(__cModOpe)
				__lOdonto := .t.
			endIf
		endIf	
		
		if !__lOdonto
			
			BCJ->(dbSetOrder(1))//BCJ_FILIAL+BCJ_CODOPE+BCJ_TIPSER
			
			__lOdonto := BCJ->(msSeek(xFilial('BCJ')+__cCodOpe+'02'))
			
		endIf	
		
		if !__lTiss
			
			BTP->(dbSetOrder(1))//BTP_FILIAL+BTP_CODTAB
			
			__lTiss := BTP->(msSeek(xFilial('BTP')))
			
		endIf 
		
		setCon('CODOPE',__cCodOpe,"Código","@R !.!!!",030)
		setCon('NOMINT',__cNomOpe,"Nome","@C",160)
		setCon('CNPJ',__cCNPJ,"CNPJ","@R 99.999.999/9999-99",070)
		setCon('REGISTROANS',__cRegAns,"Registro ANS","999999",050)
		setCon('ABRANGENCIA',__cAbrange,"Abrangência","@C",080)
		setCon('MODALIDADEOPERADORA',__cModOpe,"Modalidade","@C",100)
		setCon('ODONTO',iif(__lOdonto,'SIM','NAO'),"Odontologia","@!",040)
		setCon('TISS',iif(__lTiss,'SIM','NAO'),"Tiss/Guias","@!",040)
		setCon('PORTAL',iif(__lPortal,'SIM','NAO'),"Portal","@!",040)
		setCon('DEMO',iif(__lDemo,'SIM','NAO'),"Demonstração","@!",040)
		
		//para verificar se pode ou nao alterar os dados
		aadd(__aMatBase,__cCodOpe)
		
	BA0->(dbSkip())
	endDo
	
	__nLinBrw	:= 1
	__cCodOpe 	:= getCon('CODOPE')
	__cNomOpe 	:= getCon('NOMINT')
	__cCNPJ 	:= getCon('CNPJ')
	__cRegAns 	:= getCon('REGISTROANS')
	
	__cAbrange	:= getCon('ABRANGENCIA')
	__cModOpe	:= getCon('MODALIDADEOPERADORA')
	
	__lOdonto	:= getCon('ODONTO')=='SIM'
	__lTiss	:= getCon('TISS')=='SIM'
	__lPortal	:= getCon('PORTAL')=='SIM'
	__lDemo	:= getCon('DEMO')=='SIM'
	
endIf

return(lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} getPGM
Retorna a pocisao do combo comforme o conteudo. abrangencia e modalidade

@author  PLS TEAM
@version P11
@since   25/08/2014
/*/
//-------------------------------------------------------------------
static function getPGM(aMat,cConteudo)
local cRet := ''

cRet := strZero(aScan(aMat,{|x| upper(x) == upper(cConteudo)}),2)

return(cRet)

//---------------------------------------------------------------------------------
/*/{Protheus.doc} getMSGVld
Retorna mensagem e nao deixa fechar a tela

@author  PLS TEAM
@version P11
@since   25/08/2014
/*/
//---------------------------------------------------------------------------------
static function getVld()

msgAlert('Necessário concluir o processo do WIZARD para que todas as tabelas do modulo sejam populadas !')

return(__lExec)

//-------------------------------------------------------------------
/*/{Protheus.doc} getAltera()
Verifica se pode alterar os dados

@author  PLS TEAM
@version P11
@since   25/08/2014
/*/
//-------------------------------------------------------------------
static function getAltera()
local lRet := (aScan(__aMatBase,{|x| x == __cCodOpe}))==0

return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} isNumeric
Funcao para verificar que uma string contém somente números

@author  PLS TEAM
@version P11
@since   25/08/2014
/*/
//-------------------------------------------------------------------
static function isNumeric(xValue)
local nInd := 0
local cAux := ''
local lRet := .t.

if !(valtype(xValue) == "N")
	for nInd := 1 to len(xValue)
	
		cAux := substr(xValue, nInd, 1)
		
		if !isDigit(cAux)
			lRet := .f.
			exit
		endif
	next
endIf

if !lRet
	apMsgStop('Conteudo não é numerico')
endIf

return(lRet)
