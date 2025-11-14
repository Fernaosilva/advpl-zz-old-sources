#include 'protheus.ch'
#include 'parmtype.ch'
#include 'fiveWin.ch''
#include "xmlxfun.ch"
#include 'gpem92001.ch'

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ±±
±±|Funcao    | GPEM920  | Autor | Matheus Bizutti.        | Data | 22/11/16 |±±
±±|ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ|±±
±±|Descricao | GERA XML - AUDESP                                            |±±
±±|ÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ|±±
±±|         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.               |±±
±±|ÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ|±±
±±|Programador | Data   | BOPS   |  Motivo da Alteracao                     |±±
±±|ÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ|±±
±±|			   |        |		 |											|±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/

Function GPEM920()
                                                                  
Local bProcesso	:= { |oSelf| GPM920Proc( oSelf ) }
Local cPerg		:= "GPM920"
Local cMsg		:= ""
Local cMsg1		:= ""
Local oProc 	:= Nil

// - Variáveis para uso nas demais funções do programa.
Private cCadastro	:= OemToAnsi('AUDESP - Atos de Pessoal') 
Private nSavRec		:= RECNO()
Private aArray		:= {}                                                  
Private aCodFol		:= {}
Private cFilProc	:= "!!"
Private cVbNoValid	:= ""
Private nArq		:= ""

// - Variáveis utilizadas no tratamento de erros.
Private bErro		:= .F.			// - Controle dos Dados da Filial
Private aLog		:= {}			// - Log para impressao
Private aTotRegs	:= Array( 4 )	// - Controle do Total de Erros Encontrados
Private aTitle		:= {}			// - Controle do Relacionamento 

cMsg := "Esta rotina pode ser utilizada somente por Órgãos Públicos do Estado de São Paulo,"
cMsg += "usuários do sistema Audesp -  Auditoria do Tribunal de Contas, e tem como objetivo gerar os arquivos XML,"
cMsg += " a serem exportados para o Audesp, com dados da Fase III -  Atos de Pessoal:" + CRLF
cMsg += "Módulos " + CRLF
cMsg += "1 – Atos Normativos" + CRLF
cMsg += "2 – Quadro de Pessoal" + CRLF
cMsg += "3 – Quadro Funcional" + CRLF

// - Inicializa o Array com zeros.
aFill( aTotRegs, 0 )

// ------------------------------------------------------------
// - Colocar este trecho dentro de uma função que verifica
// - Se o compatibilizador da AUDESP foi executado.
// ------------------------------------------------------------

Pergunte( cPerg, .F. )

tNewProcess():New( "GPEM920" , cCadastro , bProcesso , cMsg , "GPM920",,.T.,,,.T.,.T.  ) 	

If bErro 
	Aviso( STR0002 , STR0003 , { STR0022 } )
	fMakeLog( aLog, aTitle,,, "XML_AUDESP_" + cEmpAnt +"_"+ dtos( dDataBase ), STR0005, "M", "P",, .F. )
EndIf

Return( Nil )

/*/{Protheus.doc}Gpm920Proc()
 - Função responsável pelo processamento da rotina. 
 
@author: 	Matheus Bizutti
@since:	 	22/11/2016
@version: 	1.0
/*/
Static Function Gpm920Proc( oProcess )

// - Variáveis de uso genérico
Local nI 		:= 0

// - Variáveis referentes ao XML
Local oXML 		:= Nil
Local cError 	:= ""
Local cWarning 	:= ""

// - Variáveis utilizadas para receber os dados do Pergunte.
Local cFilDe  	:= ""
Local cFilAte 	:= ""
Local cTpProc 	:= ""
Local cSource 	:= ""
Local cCodEnt 	:= ""
Local cCodMun 	:= ""
Local cExAno  	:= ""
Local cAnoMes	:= ""
Local cDtCompDe := ""
Local cDtCompAt := ""
Local cDataGer	:= ""
Local cSituac	:= ""
Local cCateg	:= ""
Local cTpXML	:= ""
Local cMsgReg	:= ""

/*/ ------------------------------------------
// - MV_PAR01 - Filial De ?                  ||         
// - MV_PAR02 - Filial Ate ?     	         ||          
// - MV_PAR03 - Tipo de Processamento		 || 
// - MV_PAR04 - Local de Gravacao   		 || 
// - MV_PAR05 - Codigo da Entidade			 || 
// - MV_PAR06 - Codigo do Municipio			 || 
// - MV_PAR07 - Exercicio (Ano)				 || 
// - MV_PAR08 - Mes e Ano de Competencia	 || 
// - MV_PAR09 - Data de Competência De?		 || 
// - MV_PAR10 - Data de Competência Ate?	 ||
// - MV_PAR11 - Data de Geracao			 	 || 
// - MV_PAR12 - Situacoes					 || 
// - MV_PAR13 - Categorias					 || 
// - MV_PAR14 - Tipos de XML				 || 
--------------------------------------------/*/

// - Obtém o valor do Pergunte.
cFilDe 		:= MV_PAR01 
cFilAte 	:= MV_PAR02
cTpProc 	:= cValToChar(MV_PAR03)
cSource 	:= Alltrim(MV_PAR04)
cCodEnt 	:= MV_PAR05
cCodMun 	:= MV_PAR06
cExAno  	:= MV_PAR07
cAnoMes 	:= MV_PAR08
cDtCompDe	:= DToc(MV_PAR09)
cDtCompAt	:= DToc(MV_PAR10)
cDataGer	:= DToC(MV_PAR11)
cSituac 	:= MV_PAR12
cCateg 		:= MV_PAR13
cTpXML		:= Alltrim(MV_PAR14)

oProcess:SetRegua1(6)
oProcess:SaveLog(STR0006)

For nI := 1 To 6 Step 1
	
	cMsgReg := ""

	If cValtoChar(nI) $ cTpXML .And. nI == 1
	
		nArq	:= MSFCREATE(cSource + "_AtosNormativos.xml",0)
		FWrite(nArq,criaXMLTp1(cFilDe,cFilAte,cTpProc,cSource,cCodEnt,cCodMun,cExAno,cAnoMes,cDtCompDe,cDtCompAt,cDataGer,cSituac,cCateg,cTpXML))
		FClose(nArq)
		cMsgReg :=  ": " + STR0007 + Alltrim(Str(nI)) + " - " + STR0008
			
	Elseif cValtoChar(nI) $ cTpXML .And. nI == 2

		nArq	:= MSFCREATE(cSource + "_AgentePublico.xml",0)
		FWrite(nArq,criaXMLTp2(cFilDe,cFilAte,cTpProc,cSource,cCodEnt,cCodMun,cExAno,cAnoMes,cDtCompDe,cDtCompAt,cDataGer,cSituac,cCateg,cTpXML))
		FClose(nArq)
		
		cMsgReg :=  ": " + STR0007 + Alltrim(Str(nI)) + " - " + STR0009
		
	Elseif cValtoChar(nI) $ cTpXML .And. nI == 3
		
		nArq	:= MSFCREATE(cSource + "_Cargos.xml",0)
		FWrite(nArq,criaXMLTp3(cFilDe,cFilAte,cTpProc,cSource,cCodEnt,cCodMun,cExAno,cAnoMes,cDtCompDe,cDtCompAt,cDataGer,cSituac,cCateg,cTpXML))
		FClose(nArq)
		
		cMsgReg :=  ": " + STR0007 + Alltrim(Str(nI)) + " - " + STR0009

				
	Elseif cValtoChar(nI) $ cTpXML .And. nI == 4
		nArq	:= MSFCREATE(cSource + "_Funcao.xml",0)
		FWrite(nArq,criaXMLTp4(cFilDe,cFilAte,cTpProc,cSource,cCodEnt,cCodMun,cExAno,cAnoMes,cDtCompDe,cDtCompAt,cDataGer,cSituac,cCateg,cTpXML))
		FClose(nArq)
		   
		cMsgReg :=  ": " + STR0007 + Alltrim(Str(nI)) + " - " + STR0011
		
	Elseif cValtoChar(nI) $ cTpXML .And. nI == 5
		nArq	:= MSFCREATE(cSource + "_Lotacoes.xml",0)
		FWrite(nArq,criaXMLTp5(cFilDe,cFilAte,cTpProc,cSource,cCodEnt,cCodMun,cExAno,cAnoMes,cDtCompDe,cDtCompAt,cDataGer,cSituac,cCateg,cTpXML))
		FClose(nArq)
				
		cMsgReg :=  ": " + STR0007 + Alltrim(Str(nI)) + " - " + STR0012		
				
	Elseif cValtoChar(nI) $ cTpXML .And. nI == 6
		
		nArq	:= MSFCREATE(cSource + "_QuadroPessoal.xml",0)
		FWrite(nArq,criaXMLTp6(cFilDe,cFilAte,cTpProc,cSource,cCodEnt,cCodMun,cExAno,cAnoMes,cDtCompDe,cDtCompAt,cDataGer,cSituac,cCateg,cTpXML))
		FClose(nArq)

		cMsgReg :=  ": " + STR0007 + Alltrim(Str(nI)) + " - " + STR0013	
				
	EndIf
		
	oProcess:IncRegua1(STR0014 + cMsgReg)
	
Next nI

If !oProcess:lEnd
	Aviso(STR0016, STR0015 , {STR0022})		
	oProcess:SaveLog(STR0015)			
Else
	Aviso(STR0016, STR0017, {STR0022})		
	oProcess:SaveLog(STR0015)		
EndIf

Return( Nil )

/*/{Protheus.doc}FDAudesp()
 - Função responsável por carregar o diretório onde será gravado o arquivo XML. 
 
@author: 	Matheus Bizutti
@since:	 	22/11/2016
@version: 	1.0
/*/
Function FDAudesp()

Local mvRet := Alltrim(ReadVar())
Local cFile := ""
Local oWnd 	:= Nil   
Local lRet	:= .T.                                               

oWnd 	:= GetWndDefault()
cFile 	:= cGetFile(STR0018,OemToAnsi(STR0019),,,,nOR( GETF_MULTISELECT,GETF_LOCALFLOPPY, GETF_LOCALHARD, GETF_NETWORKDRIVE ) )   

If Empty(cFile)
	lRet := .F.
Endif

cDrive := Alltrim(Upper(cFile))

&mvRet := cFile

If oWnd != Nil
	GetdRefresh()
EndIf

Return( lRet )


/*/{Protheus.doc}AudXML()
- Função responsável pela carga dos tipos de XML da AUDESP.

@author: 	Matheus Bizutti
@since:	 	22/11/2016
@version: 	1.0
/*/
Function AudXML(l1Elem,lTipoRet)

Local cTitulo:=""
Local MvPar
Local MvParDef:=""

Private aTipos:={}

l1Elem := If (l1Elem = Nil , .F. , .T.)

DEFAULT lTipoRet := .T.

cAlias := Alias() 					 	// - Salva Alias Anterior

IF lTipoRet
	MvPar := &(Alltrim(ReadVar()))		 // - Carrega Nome da Variavel do Get em Questao
	mvRet := Alltrim(ReadVar())			 // - Iguala Nome da Variavel ao Nome variavel de Retorno
EndIF

// - Array com os tipos de XML disponíveis.
aTipos := {;
			"1 - " + 'Atos Normativos',;	
			"2 - " + 'Agente Público',;	
			"3 - " + 'Cargos',;	
			"4 - " + 'Funções',;	
			"5 - " + 'Lotações Agentes Públicos',;
			"6 - " + 'Quadro de Pessoal';	
		}
		
MvParDef :="123456" // - Valor Default
cTitulo := STR0020  

IF lTipoRet
	IF f_Opcoes(@MvPar,cTitulo,aTipos,MvParDef,12,49,l1Elem)  // - Chama funcao f_Opcoes
		&MvRet := mvpar 									  // - Devolve Resultado
	EndIF
EndIF

dbSelectArea(cAlias) // - Retorna o Alias

Return( IF( lTipoRet , .T. , MvParDef ) )

/*/{Protheus.doc}criaXMLTp1()
- Função responsável por gerar o XML para o tipo 1 - Atos Normativos.

@author: 	Matheus Bizutti
@since:	 	22/11/2016
@version: 	1.0
/*/
Static Function criaXMLTp1(cFilDe,cFilAte,cTpProc,cSource,cCodEnt,cCodMun,cExAno,cAnoMes,cDtCompDe,cDtCompAt,cDataGer,cSituac,cCateg,cTpXML)
	
Local cEstrut 	:= ""
Local cMesRI5 	:= ""
Local cAnoRI5 	:= ""
Local cMesAux 	:= ""
Local cAnoAux 	:= ""
Local cTipDoc	:= ""
Local cNumDoc	:= ""
Local cArqTemp  := ""
Local cIndTemp  := ""
Local cRetText  := ""
Local nInd	  	:= 1 
Local oTSmpEdit := Nil // Irá remover o HTML do campo RI6->RI6_TXTHIS
Local oTSmp2	:= Nil
	
// - Valida os valores passados como parâmetro para a função.
DEFAULT cFilDe 		:= MV_PAR01
DEFAULT cFilAte 	:= MV_PAR02
DEFAULT cTpProc 	:= cValToChar(MV_PAR03)
DEFAULT cSource 	:= Alltrim(MV_PAR04)
DEFAULT cCodEnt 	:= MV_PAR05
DEFAULT cCodMun 	:= MV_PAR06
DEFAULT cExAno  	:= MV_PAR07
DEFAULT cAnoMes 	:= MV_PAR08
DEFAULT cDtCompDe	:= DToc(MV_PAR09)
DEFAULT cDtCompAt	:= DToc(MV_PAR10)
DEFAULT cDataGer	:= DToC(MV_PAR11)
DEFAULT cSituac 	:= Alltrim(MV_PAR12)
DEFAULT cCateg 		:= Alltrim(MV_PAR13)
DEFAULT cTpXML		:= Alltrim(MV_PAR14)

// - Exemplo para o tipo 1
cEstrut := '<?xml version="1.0" encoding="ISO-8859-1"?>' +CHR(10)
cEstrut += '<an:AtosNormativos xmlns:gen="http://www.tce.sp.gov.br/audesp/xml/generico" '  +CHR(10)
cEstrut += 'xmlns:an="http://www.tce.sp.gov.br/audesp/xml/atosnormativos" '
cEstrut += 'xmlns:ap="http://www.tce.sp.gov.br/audesp/xml/atospessoal" '
cEstrut += 'xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" '
cEstrut += 'xsi:schemaLocation="http://www.tce.sp.gov.br/audesp/xml/atosnormativos ../atosnormativos/AUDESP_ATOSNORMATIVOS_2016_A.XSD"> '
cEstrut +=  "<an:Descritor>" +CHR(10)
cEstrut += 		"<gen:AnoExercicio>"
cEstrut += 			cExAno
cEstrut += 		"</gen:AnoExercicio>" +CHR(10)
cEstrut	+= 		"<gen:TipoDocumento>"
cEstrut +=			"Atos Normativos"
cEstrut += 		"</gen:TipoDocumento>" +CHR(10)
cEstrut += 		"<gen:Entidade>"
cEstrut += 			cCodent
cEstrut += 		"</gen:Entidade>" +CHR(10)
cEstrut +=		"<gen:Municipio>"
cEstrut +=			cCodMun
cEstrut += 		"</gen:Municipio>" +CHR(10)
cEstrut +=		"<gen:DataCriacaoXML>" 
cEstrut += 			Substr(cDataGer,7,4) + "-" + Substr(cDataGer,4,2) + "-" + Substr(cDataGer,1,2)
cEstrut +=		"</gen:DataCriacaoXML>" +CHR(10)
cEstrut +=  "</an:Descritor>" +CHR(10)
cEstrut +=  "<an:ListaAtosNormativos>" +CHR(10)

cMesAux := Substr(cAnoMes,1,2)
cAnoAux	:= SubStr(cAnoMes,3,4)

DbSelectArea("RI5")
RI5->(DbSetOrder(nInd))
RI5->(DbGoTop())

DBSelectArea("RI6")
cArqTemp := CriaTrab(NIL,.F.)
cIndTemp := ( "RI6_FILIAL+RI6_ANO+RI6_NUMDOC+RI6_TIPDOC" )
IndRegua( 'RI6', cArqTemp, cIndTemp )

While RI5->(!Eof()) .And. RI5->RI5_FILIAL <= cFilAte
		
	cMesRI5 := Substr(DTOC(RI5->RI5_DTAPUB),4,2)
	cAnoRI5 := Substr(DTOC(RI5->RI5_DTAPUB),7,4)
	
	cTipDoc := RI5->RI5_TIPDOC
	cNumDoc := RI5->RI5_NUMDOC
	
	// ------------------------------------------------------------------
	// - Caso a carga seja MENSAL, deverá respeitar ano e mês informados.
	// ------------------------------------------------------------------
	If cTpProc == "2" .And. (cMesRI5 != cMesAux .Or. cAnoRI5 != cAnoAux)
		RI5->(DbSkip())
		Loop
	EndIf

	// ------------------------------------------------------------
	// - A Partir do registro que está sendo processado
	// - é efetuada a busca na RI6 dos registros com mesmo mês e ano 
	// - aos que foram informados em tela, através do pergunte - 
	// - Mês e Ano de Competência 
	// - (MV_PAR08).
	// ------------------------------------------------------------	  
	
	If RI6->(DbSeek(RI5->RI5_FILIAL+RI5->RI5_ANO+RI5->RI5_NUMDOC+RI5->RI5_TIPDOC))  
	
		oTSmp2 := TSimpleEditor():Create( )
		oTSmp2:Load(RI6->RI6_TXTHIS) // - Carrega o conteúdo gerado pelo editor em HTML.
		oTSmp2:TextFormat(2) // - Transforma para texto puro.
		cRetText := oTSmp2:RetText() // - Captura o texto.	
		
		cEstrut +=	  "<an:AtoNormativo>" +CHR(10)
		cEstrut +=		 "<an:numeroDoAto>"
		cEstrut +=		 	Alltrim(RI6->RI6_NUMDOC)
		cEstrut +=		 "</an:numeroDoAto>" +CHR(10)
		cEstrut +=		 "<an:anoDoAto>"
		cEstrut +=		 	RI6->RI6_ANO
		cEstrut +=		 "</an:anoDoAto>" +CHR(10)
		cEstrut +=		 "<an:tipoDeNorma>"
		cEstrut +=		 	RI6->RI6_TIPDOC
		cEstrut +=		 "</an:tipoDeNorma>" +CHR(10)
		cEstrut +=		 "<an:descricao>"
		cEstrut +=		 	cRetText // - (cAliasQry)->RI6_TXTHIS
		cEstrut +=		 "</an:descricao>" +CHR(10)
		cEstrut +=		 "<an:dataPublicacao>"
		cEstrut +=		 	Substr(DToS(RI5->RI5_DTAPUB),1,4) + "-" + Substr(DToS(RI5->RI5_DTAPUB),5,2) + "-" + Substr(DToS(RI5->RI5_DTAPUB),7,2)
		cEstrut +=		 "</an:dataPublicacao>" +CHR(10)
		cEstrut +=		 "<an:dataVigencia>"
		cEstrut +=			Substr(DToS(RI6->RI6_DTEFEI),1,4) + "-" + Substr(DToS(RI6->RI6_DTEFEI),5,2) + "-" + Substr(DToS(RI6->RI6_DTEFEI),7,2)
		cEstrut +=		 "</an:dataVigencia>" +CHR(10)
		cEstrut +=	  "</an:AtoNormativo>" +CHR(10)  
		
		While RI6->(!Eof())
						
			// - --------------------------------------------------------------------------
			// - Transformar o conteúdo do editor que vem em HTML para texto puro.
			// - Criar o objeto dentro do laço, pois a classe não possui DESTROY.
			// - Mais detalhes visualizar: http://tdn.totvs.com/display/tec/TSimpleEditor
			// - --------------------------------------------------------------------------
				
			oTSmpEdit := TSimpleEditor():Create( )
			oTSmpEdit:Load(RI6->RI6_TXTHIS) // - Carrega o conteúdo gerado pelo editor em HTML.
			oTSmpEdit:TextFormat(2) // - Transforma para texto puro.
			cRetText := oTSmpEdit:RetText() // - Captura o texto.				
						
			cEstrut +=	  "<an:AtoNormativo>" +CHR(10)
			cEstrut +=		 "<an:numeroDoAto>"
			cEstrut +=		 	Alltrim(RI6->RI6_NUMDOC)
			cEstrut +=		 "</an:numeroDoAto>" +CHR(10)
			cEstrut +=		 "<an:anoDoAto>"
			cEstrut +=		 	RI6->RI6_ANO
			cEstrut +=		 "</an:anoDoAto>" +CHR(10)
			cEstrut +=		 "<an:tipoDeNorma>"
			cEstrut +=		 	RI6->RI6_TIPDOC
			cEstrut +=		 "</an:tipoDeNorma>" +CHR(10)
			cEstrut +=		 "<an:descricao>"
			cEstrut +=		 	Alltrim(cRetText)
			cEstrut +=		 "</an:descricao>" +CHR(10)
			cEstrut +=		 "<an:dataPublicacao>"
			cEstrut +=		 	Substr(DToS(RI5->RI5_DTAPUB),1,4) + "-" + Substr(DToS(RI5->RI5_DTAPUB),5,2) + "-" + Substr(DToS(RI5->RI5_DTAPUB),7,2)
			cEstrut +=		 "</an:dataPublicacao>" +CHR(10)
			cEstrut +=		 "<an:dataVigencia>"
			cEstrut +=		 	Substr(DToS(RI6->RI6_DTEFEI),1,4) + "-" + Substr(DToS(RI6->RI6_DTEFEI),5,2) + "-" + Substr(DToS(RI6->RI6_DTEFEI),7,2)
			cEstrut +=		 "</an:dataVigencia>" +CHR(10)
			cEstrut +=	  "</an:AtoNormativo>" +CHR(10)
			
			oTSmpEdit := Nil
		
			RI6->(DbSkip())
		
		EndDo
	 
	EndIf
				
	RI5->(DbSkip())

EndDo

cEstrut +=  "</an:ListaAtosNormativos>" +CHR(10)
cEstrut += "</an:AtosNormativos>"

	
Return( cEstrut )

/*/{Protheus.doc}criaXMLTp2()
- Função responsável por gerar o XML para o tipo 2 - Agente Público

@author: 	Matheus Bizutti
@since:	 	22/11/2016
@version: 	1.0
/*/
Static Function criaXMLTp2(cFilDe,cFilAte,cTpProc,cSource,cCodEnt,cCodMun,cExAno,cAnoMes,cDtCompDe,cDtCompAt,cDataGer,cSituac,cCateg,cTpXML)
	
Local cEstrut := ""
	
Local cMesAux := ""
Local cAnoAux	:= ""

// - Valida os valores passados como parâmetro para a função.
DEFAULT cFilDe 		:= MV_PAR01
DEFAULT cFilAte 	:= MV_PAR02
DEFAULT cTpProc 	:= cValToChar(MV_PAR03)
DEFAULT cSource 	:= Alltrim(MV_PAR04)
DEFAULT cCodEnt 	:= MV_PAR05
DEFAULT cCodMun 	:= MV_PAR06
DEFAULT cExAno  	:= MV_PAR07
DEFAULT cAnoMes 	:= MV_PAR08 
DEFAULT cDtCompDe	:= DToc(MV_PAR09)
DEFAULT cDtCompAt	:= DToc(MV_PAR10)
DEFAULT cDataGer	:= DToC(MV_PAR11)
DEFAULT cSituac 	:= MV_PAR12
DEFAULT cCateg 	:= Alltrim(MV_PAR13)
DEFAULT cTpXML	:= Alltrim(MV_PAR14)

cMesAux := Substr(cAnoMes,1,2)
cAnoAux	:= SubStr(cAnoMes,3,4)	

cEstrut := '<?xml version="1.0" encoding="ISO-8859-1"?>' +CHR(10)
cEstrut += "<ag:AgentesPublicos xmlns:gen='http://www.tce.sp.gov.br/audesp/xml/generico' "+CHR(10)
cEstrut += "xmlns:ap='http://www.tce.sp.gov.br/audesp/xml/atospessoal' "+CHR(10)
cEstrut += "xmlns:ag='http://www.tce.sp.gov.br/audesp/xml/quadrofuncional-agentepublico' "+CHR(10)
cEstrut += "xmlns:xsi='http://www.w3.org/2001/XMLSchema-instance' "+CHR(10)
cEstrut += "xsi:schemaLocation='http://www.tce.sp.gov.br/audesp/xml/quadrofuncional-agentepublico ../quadrofuncional/AUDESP_AGENTEPUBLICO_2016_A.XSD'> "

cEstrut += "<ag:Descritor>"
cEstrut += 		"<gen:AnoExercicio>"
cEstrut += 			cExAno
cEstrut += 		"</gen:AnoExercicio>"
cEstrut	+= 		"<gen:TipoDocumento>"
cEstrut +=			"Agente Público"
cEstrut += 		"</gen:TipoDocumento>"
cEstrut += 		"<gen:Entidade>"
cEstrut += 			cCodent
cEstrut += 		"</gen:Entidade>"
cEstrut +=		"<gen:Municipio>"
cEstrut +=			cCodMun
cEstrut += 		"</gen:Municipio>"
cEstrut +=		"<gen:DataCriacaoXML>" 
cEstrut += 			Substr(cDataGer,7,4) + "-" + Substr(cDataGer,4,2) + "-" + Substr(cDataGer,1,2)
cEstrut +=		"</gen:DataCriacaoXML>"
cEstrut += 	"</ag:Descritor>"

DbSelectArea("RS9")
RS9->(DbSetOrder(1))
RS9->(DbGoTop())

dbSeek( cFilDe, .T. )

	cEstrut += 	"<ag:ListaAgentePublico>"

	While RS9->(!Eof()) .And. RS9->RS9_FILIAL <= cFilAte
		aArea		:= GetArea()
		DbSelectArea("SRA")
		SRA->(DbSetOrder(1))
		if SRA->(dbSeek(RS9->RS9_FILIAL+RS9->RS9_MAT))
			if ( SRA->RA_SITFOLH $ cSituac ) .and. (SRA->RA_CATFUNC $ cCateg ) .and.; 
				cTpProc == "1" .or. (cTpProc == "2" .and. (SUBSTR(DTOC(SRA->RA_ADMISSA),4,2) == cMesAux .and. SUBSTR(DTOC(SRA->RA_admissa),7,4) == cAnoAux))
				cEstrut += 	"<ag:AgentePublico>"
				cEstrut += 	"<ag:nome>"
				if !empty(SRA->RA_NOMECMP) 
					cEstrut += 	alltrim(SRA->RA_NOMECMP)
				Else
					cEstrut += 	alltrim(SRA->RA_NOME)
				endif
				cEstrut += 	"</ag:nome>"
			
				cEstrut += 	"<ag:cpf Tipo='02'>"
				cEstrut += 	"<gen:Numero>"
				cEstrut +=     SRA->RA_CIC
				cEstrut += 	"</gen:Numero>"
				cEstrut +="	</ag:cpf>"
			
			
				cEstrut += 	"<ag:pis_pasep>"
				cEstrut +=     alltrim(SRA->RA_PIS)
				cEstrut += 	"</ag:pis_pasep>"
			
				cEstrut += 	"<ag:dataNascimento>"
				cEstrut +=     subsTR(DTOC(SRA->RA_NASC),7,4)+"-"+subsTR(DTOC(SRA->RA_NASC),4,2)+"-"+subsTR(DTOC(SRA->RA_NASC),1,2)
				cEstrut += 	"</ag:dataNascimento>"

				cEstrut += 	"<ag:sexo>"
				if SRA->RA_SEXO == "M"
					cEstrut +=     "1"
				else
					cEstrut +=     "2"
				Endif
				cEstrut += 	"</ag:sexo>"
		
				cEstrut += 	"<ag:nacionalidade>"
				If SRA->RA_NACIONA == "10" .or. SRA->RA_NACIONA == "20" 
					cEstrut += SUBSTR(SRA->RA_NACIONA,1,1)
				Else
					cEstrut +=     "3"
				EndIf 
				cEstrut += 	"</ag:nacionalidade>"
			
				cEstrut +=    "<ag:escolaridade>"
				cEstrut += alltrim(RS9->RS9_APESC)
				cEstrut +=    "</ag:escolaridade>"
			 
				cEstrut +=    "<ag:especialidade>"
				cEstrut += alltrim(RS9->RS9_APESP)
				cEstrut +=    "</ag:especialidade>"

				cEstrut += 	"</ag:AgentePublico>"
			Endif
		Endif
		RestArea( aArea )
		RS9->(DbSkip())
	Enddo
	cEstrut += 	"</ag:ListaAgentePublico>"
	cEstrut += "</ag:AgentesPublicos>
Return( cEstrut )

/*/{Protheus.doc}criaXMLTp3()
- Função responsável por gerar o XML para o tipo 3 - Cargos

@author: 	Matheus Bizutti
@since:	 	22/11/2016
@version: 	1.0
/*/
Static Function criaXMLTp3(cFilDe,cFilAte,cTpProc,cSource,cCodEnt,cCodMun,cExAno,cAnoMes,cDtCompDe,cDtCompAt,cDataGer,cSituac,cCateg,cTpXML)
	
Local cEstrut 		:= ""
Local cEstrutC		:= ""
Local cEstrutV		:= ""
Local cMesAux 		:= ""
Local cAnoAux 		:= ""
Local cDiaRS8		:= ""
Local cMesRS8 		:= ""
Local cAnoRS8 		:= ""
Local nInd 	  		:= 1
Local aArea   		:= GetArea()
Local cAliasQry		:= GetNextAlias()
Local cAliasQryTp2	:= GetNextAlias()
Local cCargo		:= ""
Local cCargoAux		:= ""
	
// - Valida os valores passados como parâmetro para a função.
DEFAULT cFilDe 		:= MV_PAR01
DEFAULT cFilAte 	:= MV_PAR02
DEFAULT cTpProc 	:= cValToChar(MV_PAR03)
DEFAULT cSource 	:= Alltrim(MV_PAR04)
DEFAULT cCodEnt 	:= MV_PAR05
DEFAULT cCodMun 	:= MV_PAR06
DEFAULT cExAno  	:= MV_PAR07
DEFAULT cAnoMes 	:= MV_PAR08
DEFAULT cDtCompDe	:= DToc(MV_PAR09)
DEFAULT cDtCompAt	:= DToc(MV_PAR10)
DEFAULT cDataGer	:= DToC(MV_PAR11)
DEFAULT cSituac 	:= Alltrim(MV_PAR12)
DEFAULT cCateg 		:= Alltrim(MV_PAR13)
DEFAULT cTpXML		:= Alltrim(MV_PAR14)

// - Exemplo para o tipo 3
cEstrut := '<?xml version="1.0" encoding="ISO-8859-1"?>' +CHR(10)
cEstrut += "<qpc:Cargos xmlns:gen='http://www.tce.sp.gov.br/audesp/xml/generico' " +CHR(10)
cEstrut += "xmlns:qpc='http://www.tce.sp.gov.br/audesp/xml/quadropessoal-cargos' " +CHR(10)
cEstrut += "xmlns:ap='http://www.tce.sp.gov.br/audesp/xml/atospessoal' " +CHR(10)
cEstrut += "xmlns:xsi='http://www.w3.org/2001/XMLSchema-instance' " +CHR(10)
cEstrut += "xsi:schemaLocation='http://www.tce.sp.gov.br/audesp/xml/quadropessoal-cargos ../quadropessoal/AUDESP_CARGO_2016_A.XSD'> "+CHR(10)
cEstrut += "<qpc:Descritor>"+CHR(10)
cEstrut += 		"<gen:AnoExercicio>"
cEstrut += 			cExAno
cEstrut += 		"</gen:AnoExercicio>"+CHR(10)
cEstrut	+= 		"<gen:TipoDocumento>"
cEstrut +=			"Cargos"
cEstrut += 		"</gen:TipoDocumento>"+CHR(10)
cEstrut += 		"<gen:Entidade>"
cEstrut += 			ALLTRIM(cCodent)
cEstrut += 		"</gen:Entidade>"+CHR(10)
cEstrut +=		"<gen:Municipio>"
cEstrut +=			ALLTRIM(cCodMun)
cEstrut += 		"</gen:Municipio>"+CHR(10)
cEstrut +=		"<gen:DataCriacaoXML>" 
cEstrut += 			Substr(cDataGer,7,4) + "-" + Substr(cDataGer,4,2) + "-" + Substr(cDataGer,1,2)
cEstrut +=		"</gen:DataCriacaoXML>"+CHR(10)
cEstrut += 	"</qpc:Descritor>"+CHR(10)

cMesAux := Substr(cAnoMes,1,2)
cAnoAux	:= SubStr(cAnoMes,3,4)	

DbSelectArea("SQ3")
SQ3->(DbSetOrder(nInd))
SQ3->(DbGoTop())

If cTpProc == "1"

	While SQ3->(!Eof()) .And. SQ3->Q3_FILIAL <= cFilAte
	
		cEstrutC += 		"<qpc:Cargo>"+CHR(10)
		cEstrutC +=			"<qpc:codigoCargo>"
		cEstrutC +=				ALLTRIM(SQ3->Q3_CARGO)
		cEstrutC +=			"</qpc:codigoCargo>"+CHR(10)
		cEstrutC +=			"<qpc:nomeCargo>"
		cEstrutC +=				ALLTRIM(SQ3->Q3_DESCSUM)
		cEstrutC +=			"</qpc:nomeCargo>"+CHR(10)
		cEstrutC +=			"<qpc:tipoCargo>"
		cEstrutC +=				ALLTRIM(SQ3->Q3_ADTPCAR)
		cEstrutC +=			"</qpc:tipoCargo>"+CHR(10)
		cEstrutC +=			"<qpc:regimeJuridico>"
		cEstrutC +=				ALLTRIM(SQ3->Q3_ADTPJU)
		cEstrutC +=			"</qpc:regimeJuridico>"+CHR(10)
		cEstrutC +=			"<qpc:escolaridade>"
		cEstrutC +=				ALLTRIM(SQ3->Q3_ADTPESC)
		cEstrutC +=			"</qpc:escolaridade>"+CHR(10)
		cEstrutC +=			"<qpc:exercicioAtividade>"
		cEstrutC +=				ALLTRIM(SQ3->Q3_ADATIV)
		cEstrutC +=			"</qpc:exercicioAtividade>"+CHR(10)
		cEstrutC +=			"<qpc:formaProvimento>"
		cEstrutC +=				ALLTRIM(SQ3->Q3_ADTPROV)
		cEstrutC +=			"</qpc:formaProvimento>"+CHR(10)
		cEstrutC +=			"<qpc:totalHorasTrabalho>"
		cEstrutC +=				cValToChar(SQ3->Q3_ADHORAS)
		cEstrutC +=			"</qpc:totalHorasTrabalho>"+CHR(10)
		cEstrutC +=			"<qpc:cargoPolitico>"
		cEstrutC +=			"</qpc:cargoPolitico>" +CHR(10)
		cEstrutC +=			"<qpc:responsavelPelaEntidade>"
		cEstrutC +=				"<qpc:Vigencia>"
		cEstrutC +=					"<qpc:dataInicial>"
		cEstrutC += 						Substr(Dtos(SQ3->Q3_ADRESP),1,4) + "-" + Substr(Dtos(SQ3->Q3_ADRESP),5,2) + "-" + Substr(Dtos(SQ3->Q3_ADRESP),7,2)
		cEstrutC += 					"</qpc:dataInicial>"
		cEstrutC +=				"</qpc:Vigencia>"
		cEstrutC +=			"</qpc:responsavelPelaEntidade>"+CHR(10)
		cEstrutC += 		"</qpc:Cargo>"
		
		// --------------------------------------------------
		// - Gera o Histórico referente ao cargo que estará
		// - percorrendo.  
		// --------------------------------------------------
		
		cCargo := SQ3->Q3_CARGO

		BeginSql alias cAliasQry
			SELECT * FROM %table:RS8% RS8
				WHERE RS8.RS8_FILIAL >= %exp:cFilDe% 	AND
				 	  RS8.RS8_FILIAL <= %exp:cFilAte%	AND  
					  RS8.RS8_ADCCAR = %exp:cCargo% 	AND 
					  RS8.%notDel%
			    EndSQL

		// ------------------------------------------------------------
		// - A Partir do cargo que está sendo processado
		// - é efetuada a busca na RS8 - Histórico de Movimentação
		// - dos registros com mesmo mês e ano aos que foram informados
		// - em tela, através do pergunte - Mês e Ano de Competência 
		// - (MV_PAR08).
		// ------------------------------------------------------------	    	
		While (cAliasQry)->(!Eof())
		
			cEstrutV +=		"<qpc:HistoricoVaga>"+CHR(10)
			cEstrutV +=			"<qpc:codigoCargo>"
			cEstrutV +=				ALLTRIM(cCargo)	
			cEstrutV +=			"</qpc:codigoCargo>"+CHR(10)
			cEstrutV +=			"<qpc:tipoAlteracao>"
			cEstrutV +=				ALLTRIM((cAliasQry)->RS8_ADDTMO)	
			cEstrutV +=			"</qpc:tipoAlteracao>"	+CHR(10)
			cEstrutV +=			"<qpc:quantidadeVagas>"
			cEstrutV +=				cValToChar((cAliasQry)->RS8_ADQTDE)	
			cEstrutV +=			"</qpc:quantidadeVagas>"
			cEstrutV +=			"<qpc:data>"
			cEstrutV +=				Substr((cAliasQry)->RS8_ADDTMV,1,4) + "-" + Substr((cAliasQry)->RS8_ADDTMV,5,2) + "-" + Substr((cAliasQry)->RS8_ADDTMV,7,8)
			cEstrutV +=			"</qpc:data>"+CHR(10)
			cEstrutV +=			"<qpc:fundamentoLegal>" +CHR(10)
			cEstrutV +=				"<qpc:numeroDoAto>"
			cEstrutV +=					Alltrim((cAliasQry)->RS8_ADATO)
			cEstrutV +=				"</qpc:numeroDoAto>"+CHR(10)
			cEstrutV +=				"<qpc:anoDoAto>"
			cEstrutV +=					(cAliasQry)->RS8_ADANO
			cEstrutV +=				"</qpc:anoDoAto>"+CHR(10)
			cEstrutV +=				"<qpc:tipoDeNorma>"
			cEstrutV +=					(cAliasQry)->RS8_ADTPNOR
			cEstrutV +=				"</qpc:tipoDeNorma>"
			cEstrutV +=			"</qpc:fundamentoLegal>"+CHR(10)	
			cEstrutV +=		"</qpc:HistoricoVaga>"+CHR(10)
		
			(cAliasQry)->(DbSkip())
			
		EndDo
		
		(cAliasQry)->(DbCloseArea())
		
		SQ3->(DbSkip())
		
	EndDo
Else                                                                                              

	While SQ3->(!Eof()) .And. SQ3->Q3_FILIAL <= cFilAte
				
		cCargo 		:= SQ3->Q3_CARGO 

		BeginSql alias cAliasQryTp2
			SELECT * FROM %table:RS8% RS8
				WHERE RS8.RS8_FILIAL >= %exp:cFilDe% 	AND
				 	  RS8.RS8_FILIAL <= %exp:cFilAte%	AND  
					  RS8.RS8_ADCCAR = %exp:cCargo% 	AND 
					  RS8.%notDel%
			    EndSQL	
			    
		While (cAliasQryTp2)->(!Eof())
						
			// -----------------------------------------------------------	
			// - MONTA A DATA DO CARGO QUE ESTÁ SENDO LIDO.
			// -----------------------------------------------------------
			cDiaRS8	:= SubStr((cAliasQryTp2)->RS8_ADDTMV,7,2)
			cMesRS8 := SubStr((cAliasQryTp2)->RS8_ADDTMV,5,2)
			cAnoRS8 := SubStr((cAliasQryTp2)->RS8_ADDTMV,1,4)
												
			// -----------------------------------------------------------
			// - Valida as datas para não gerar error.log.
			// -----------------------------------------------------------
			If !Empty(CToD(cDiaRS8+"/"+cMesRS8+"/"+cAnoRS8)) .And. !Empty(CToD(cDtCompDe)) .And. !Empty(CToD(cDiaRS8+"/"+cMesRS8+"/"+cAnoRS8)) .And. !Empty(CTod(cDtCompAt))
				
				// -----------------------------------------------------------
				// - Consiste período entre a data de competência informada.
				// -----------------------------------------------------------
				If CToD(cDiaRS8+"/"+cMesRS8+"/"+cAnoRS8) >= CToD(cDtCompDe) .And. CToD(cDiaRS8+"/"+cMesRS8+"/"+cAnoRS8) <= CTod(cDtCompAt) 
					
					// -----------------------------------------------------------
					// - DETALHES DO CARGO.
					// -----------------------------------------------------------				
					If cCargoAux != SQ3->Q3_CARGO	
						cEstrutC += 		"<qpc:Cargo>"
						cEstrutC +=			"<qpc:codigoCargo>"
						cEstrutC +=				SQ3->Q3_CARGO
						cEstrutC +=			"</qpc:codigoCargo>"+CHR(10)
						cEstrutC +=			"<qpc:nomeCargo>"
						cEstrutC +=				SQ3->Q3_DESCSUM
						cEstrutC +=			"</qpc:nomeCargo>"+CHR(10)
						cEstrutC +=			"<qpc:tipoCargo>"
						cEstrutC +=				SQ3->Q3_ADTPCAR
						cEstrutC +=			"</qpc:tipoCargo>"
						cEstrutC +=			"<qpc:regimeJuridico>"
						cEstrutC +=				SQ3->Q3_ADTPJU
						cEstrutC +=			"</qpc:regimeJuridico>"+CHR(10)
						cEstrutC +=			"<qpc:escolaridade>"
						cEstrutC +=				SQ3->Q3_ADTPESC
						cEstrutC +=			"</qpc:escolaridade>"+CHR(10)
						cEstrutC +=			"<qpc:exercicioAtividade>"
						cEstrutC +=				SQ3->Q3_ADATIV
						cEstrutC +=			"</qpc:exercicioAtividade>"+CHR(10)
						cEstrutC +=			"<qpc:formaProvimento>"
						cEstrutC +=				SQ3->Q3_ADTPROV
						cEstrutC +=			"</qpc:formaProvimento>"+CHR(10)
						cEstrutC +=			"<qpc:totalHorasTrabalho>"
						cEstrutC +=				cValToChar(SQ3->Q3_ADHORAS)
						cEstrutC +=			"</qpc:totalHorasTrabalho>"+CHR(10)
						cEstrutC +=			"<qpc:responsavelPelaEntidade>"+CHR(10)
						cEstrutC +=				"<qpc:Vigencia>"+CHR(10)
						cEstrutC +=					"<qpc:dataInicial>"
						cEstrutC += 						Substr(Dtos(SQ3->Q3_ADRESP),1,4) + "-" + Substr(Dtos(SQ3->Q3_ADRESP),5,2) + "-" + Substr(Dtos(SQ3->Q3_ADRESP),7,2)
						cEstrutC += 					"</qpc:dataInicial>"+CHR(10)
						cEstrutC +=				"</qpc:Vigencia>"+CHR(10)
						cEstrutC +=			"</qpc:responsavelPelaEntidade>"+CHR(10)
						cEstrutC += 		"</qpc:Cargo>"+CHR(10)
						
					EndIf
					
					// - Alimenta a variável para não imprimir dois cabeçalhos do mesmo cargo.
					cCargoAux := SQ3->Q3_CARGO
					
					// -----------------------------------------------------------
					// - HISTÓRICO DA VAGA.
					// -----------------------------------------------------------
					cEstrutV +=		"<qpc:HistoricoVaga>"+CHR(10)
					cEstrutV +=			"<qpc:codigoCargo>"
					cEstrutV +=				alltrim(cCargo)	
					cEstrutV +=			"</qpc:codigoCargo>"+CHR(10)
					cEstrutV +=			"<qpc:tipoAlteracao>"
					cEstrutV +=				alltrim((cAliasQryTp2)->RS8_ADDTMO)	
					cEstrutV +=			"</qpc:tipoAlteracao>"+CHR(10)	
					cEstrutV +=			"<qpc:quantidadeVagas>"
					cEstrutV +=				cValToChar((cAliasQryTp2)->RS8_ADQTDE)	
					cEstrutV +=			"</qpc:quantidadeVagas>"+CHR(10)
					cEstrutV +=			"<qpc:data>"
					cEstrutV +=			Substr((cAliasQryTp2)->RS8_ADDTMV,1,4) + "-" + Substr((cAliasQryTp2)->RS8_ADDTMV,5,2) + "-" + Substr((cAliasQryTp2)->RS8_ADDTMV,7,2)
					cEstrutV +=			"</qpc:data>"
					cEstrutV +=			"<qpc:fundamentoLegal>" +CHR(10)
					cEstrutV +=				"<qpc:numeroDoAto>"
					cEstrutV +=					Alltrim((cAliasQryTp2)->RS8_ADATO)
					cEstrutV +=				"</qpc:numeroDoAto>"+CHR(10)
					cEstrutV +=				"<qpc:anoDoAto>"
					cEstrutV +=					(cAliasQryTp2)->RS8_ADANO
					cEstrutV +=				"</qpc:anoDoAto>"+CHR(10)
					cEstrutV +=				"<qpc:tipoDeNorma>"
					cEstrutV +=					alltrim((cAliasQryTp2)->RS8_ADTPNOR)
					cEstrutV +=				"</qpc:tipoDeNorma>"+CHR(10)
					cEstrutV +=			"</qpc:fundamentoLegal>"	+CHR(10)
					cEstrutV +=		"</qpc:HistoricoVaga>"+CHR(10)
					
				EndIf	
				
			EndIf
			
			(cAliasQryTp2)->(DbSkip())
		
		EndDo
			
		(cAliasQryTp2)->(DbCloseArea())
			
		SQ3->(DbSkip())
	EndDo

EndIf

// - Corpo do XML.
cEstrut += 	"<qpc:ListaCargos>"
cEstrut += 		cEstrutC
cEstrut += 	"</qpc:ListaCargos>"+CHR(10)
cEstrut += 	"<qpc:ListaHistoricoVagas>"
cEstrut += 		cEstrutV
cEstrut += 	"</qpc:ListaHistoricoVagas>"+CHR(10)
cEstrut += "</qpc:Cargos>"

RestArea(aArea)
	
Return( cEstrut )

/*/{Protheus.doc}criaXMLTp4()
- Função responsável por gerar o XML para o tipo 4 - Funções

@author: 	Matheus Bizutti
@since:	 	22/11/2016
@version: 	1.0
/*/
Static Function criaXMLTp4(cFilDe,cFilAte,cTpProc,cSource,cCodEnt,cCodMun,cExAno,cAnoMes,cDtCompDe,cDtCompAt,cDataGer,cSituac,cCateg,cTpXML)
	
Local cEstrut := ""
Local cMesAux := ""
Local cAnoAux := ""
Local cMesSRJ := ""
Local cAnoSRJ := ""
Local nInd 	  := 1
Local aArea   := GetArea()
	
// - Valida os valores passados como parâmetro para a função.
DEFAULT cFilDe 		:= MV_PAR01
DEFAULT cFilAte 	:= MV_PAR02
DEFAULT cTpProc 	:= cValToChar(MV_PAR03)
DEFAULT cSource 	:= Alltrim(MV_PAR04)
DEFAULT cCodEnt 	:= MV_PAR05
DEFAULT cCodMun 	:= MV_PAR06
DEFAULT cExAno  	:= MV_PAR07
DEFAULT cAnoMes 	:= MV_PAR08
DEFAULT cDtCompDe	:= DToc(MV_PAR09)
DEFAULT cDtCompAt	:= DToc(MV_PAR10)
DEFAULT cDataGer	:= DToC(MV_PAR11)
DEFAULT cSituac 	:= Alltrim(MV_PAR12)
DEFAULT cCateg 		:= Alltrim(MV_PAR13)
DEFAULT cTpXML		:= Alltrim(MV_PAR14)

// - Exemplo para o tipo 4
cEstrut := '<?xml version="1.0" encoding="ISO-8859-1"?>' +CHR(10)
cEstrut += "<qpf:Funcoes xmlns:qpf='http://www.tce.sp.gov.br/audesp/xml/quadropessoal-funcoes' "+CHR(10)
cEstrut += "xmlns:gen='http://www.tce.sp.gov.br/audesp/xml/generico' "+CHR(10)
cEstrut += "xmlns:ap='http://www.tce.sp.gov.br/audesp/xml/atospessoal' "+CHR(10)
cEstrut += "xmlns:xsi='http://www.w3.org/2001/XMLSchema-instance' "+CHR(10)
cEstrut += "xsi:schemaLocation='http://www.tce.sp.gov.br/audesp/xml/quadropessoal-funcoes ../quadropessoal/AUDESP_FUNCAO_2016_A.XSD'>"+CHR(10)
cEstrut += "<qpf:Descritor>"+CHR(10)
cEstrut += 		"<gen:AnoExercicio>"
cEstrut += 			cExAno
cEstrut += 		"</gen:AnoExercicio>"+CHR(10)
cEstrut += 		"<gen:TipoDocumento>"
cEstrut +=			"Funções"
cEstrut += 		"</gen:TipoDocumento>"+CHR(10)
cEstrut += 		"<gen:Entidade>"
cEstrut += 			cCodent
cEstrut += 		"</gen:Entidade>"+CHR(10)
cEstrut +=		"<gen:Municipio>"
cEstrut +=			cCodMun
cEstrut += 		"</gen:Municipio>"+CHR(10)
cEstrut +=		"<gen:DataCriacaoXML>" 
cEstrut += 			Substr(cDataGer,7,4) + "-" + Substr(cDataGer,4,2) + "-" + Substr(cDataGer,1,2)
cEstrut +=		"</gen:DataCriacaoXML>"+CHR(10)
cEstrut += 	"</qpf:Descritor>"+CHR(10)
cEstrut += 	"<qpf:ListaFuncoes>"+CHR(10)
	
cMesAux := Substr(cAnoMes,1,2)
cAnoAux	:= SubStr(cAnoMes,3,4)	
		
DbSelectArea("SRJ")
SRJ->(DbSetOrder(nInd))
SRJ->(DbGoTop())

While SRJ->(!Eof()) .And. SRJ->RJ_FILIAL <= cFilAte
	
	cMesSRJ := Substr(DTOC(SRJ->RJ_ADDATA),4,2)
	cAnoSRJ := Substr(DTOC(SRJ->RJ_ADDATA),7,4)
	
	// ------------------------------------------------------------------
	// - Caso o Tipo de Processamente seja períodico, só deverão ser
	// - geradas no .XML as funções alteradas/criadas no mesmo mês/ano
	// - indicado em tela, através do pergunte - Mês e Ano de Competência 
	// - (MV_PAR08).
	// ------------------------------------------------------------------
	If cTpProc == "2" .And. (cMesSRJ != cMesAux .Or. cAnoSRJ != cAnoAux)
		SRJ->(DbSkip())
		Loop
	EndIf
	
	cEstrut += "<qpf:Funcao>"+CHR(10)
	cEstrut += 		"<qpf:codigoFuncao>"
	cEstrut +=  		Alltrim(SRJ->RJ_FUNCAO)
	cEstrut += 		"</qpf:codigoFuncao>"+CHR(10)
	cEstrut +=		"<qpf:nomeFuncao>"
	cEstrut +=			Alltrim(SRJ->RJ_DESC)
	cEstrut +=		"</qpf:nomeFuncao>"+CHR(10)
	cEstrut +=		"<qpf:tipoFuncao>"
	cEstrut +=			Alltrim(SRJ->RJ_ADTPFUN) 
	cEstrut +=		"</qpf:tipoFuncao>"+CHR(10)
	cEstrut +=		"<qpf:regimeJuridico>"
	cEstrut +=			Alltrim(SRJ->RJ_ADTPJU)
	cEstrut +=		"</qpf:regimeJuridico>"+CHR(10)
	cEstrut +=		"<qpf:escolaridade>"
	cEstrut +=			Alltrim(SRJ->RJ_ADTPESC)
	cEstrut +=		"</qpf:escolaridade>"+CHR(10)
	cEstrut +=		"<qpf:exercicioAtividade>"
	cEstrut +=			Alltrim(SRJ->RJ_ADATIV)
	cEstrut +=		"</qpf:exercicioAtividade>"+CHR(10)
	cEstrut +=		"<qpf:formaProvimento>"
	cEstrut +=			Alltrim(SRJ->RJ_ADTPROV)
	cEstrut +=		"</qpf:formaProvimento>"+CHR(10)
	cEstrut +=		"<qpf:totalHorasTrabalho>"
	cEstrut +=			cValToChar(SRJ->RJ_ADHORAS)
	cEstrut +=		"</qpf:totalHorasTrabalho>"+CHR(10)
	cEstrut += "</qpf:Funcao>"+CHR(10)
	
	SRJ->(DbSkip())
	
EndDo

cEstrut +=  "</qpf:ListaFuncoes>"+CHR(10)

cEstrut += "</qpf:Funcoes>"+CHR(10)
RestArea(aArea)
	
Return( cEstrut )

/*/{Protheus.doc}criaXMLTp5()
- Função responsável por gerar o XML para o tipo 5 - Lotações Agentes Públicos

@author: 	Matheus Bizutti
@since:	 	22/11/2016
@version: 	1.0
/*/
Static Function criaXMLTp5(cFilDe,cFilAte,cTpProc,cSource,cCodEnt,cCodMun,cExAno,cAnoMes,cDtCompDe,cDtCompAt,cDataGer,cSituac,cCateg,cTpXML)
	
Local cEstrut  		:= ""
Local cEstrutL		:= ""
Local cEstrutH		:= ""
Local cCTTCodMun	:= ""
Local cCTTNome		:= ""
Local cAliasQry		:= GetNextAlias()
Local cArqTemp		:= ""
Local cIndiTemp		:= ""
Local cSitAfast		:= ""
Local lExp			:= .F.
	
// - Valida os valores passados como parâmetro para a função.
DEFAULT cFilDe 		:= MV_PAR01
DEFAULT cFilAte 	:= MV_PAR02
DEFAULT cTpProc 	:= cValToChar(MV_PAR03)
DEFAULT cSource 	:= Alltrim(MV_PAR04)
DEFAULT cCodEnt 	:= MV_PAR05
DEFAULT cCodMun 	:= MV_PAR06
DEFAULT cExAno  	:= MV_PAR07
DEFAULT cAnoMes 	:= MV_PAR08
DEFAULT cDtCompDe	:= DToS(MV_PAR09)
DEFAULT cDtCompAt	:= DToS(MV_PAR10)
DEFAULT cDataGer	:= DToS(MV_PAR11)
DEFAULT cSituac 	:= Alltrim(MV_PAR12)
DEFAULT cCateg 		:= Alltrim(MV_PAR13)
DEFAULT cTpXML		:= Alltrim(MV_PAR14)

cDtCompDe := DTOS(MV_PAR09)
cDtCompAt := DTOS(MV_PAR10)

// - Exemplo para o tipo 5
cEstrut := '<?xml version="1.0" encoding="ISO-8859-1"?>' +CHR(10)
cEstrut += "<LotacaoAgentePublico xmlns:gen='http://www.tce.sp.gov.br/audesp/xml/generico' "+CHR(10)
cEstrut += "xmlns:ap='http://www.tce.sp.gov.br/audesp/xml/atospessoal' "+CHR(10)
cEstrut += "xmlns:qpla='http://www.tce.sp.gov.br/audesp/xml/quadrofuncional-lotacaoagentepublico' "+CHR(10)
cEstrut += "xmlns='http://www.tce.sp.gov.br/audesp/xml/quadrofuncional-lotacaoagentepublico' "+CHR(10)
cEstrut += "xmlns:xsi='http://www.w3.org/2001/XMLSchema-instance' "+CHR(10)
cEstrut += "xsi:schemaLocation='http://www.tce.sp.gov.br/audesp/xml/quadrofuncional-lotacaoagentepublico ../quadrofuncional/AUDESP_LOTACAOAGENTEPUBLICO_2016_A.XSD'> "+CHR(10)
cEstrut += "<Descritor>" +CHR(10)
cEstrut += 		"<gen:AnoExercicio>"
cEstrut += 			cExAno
cEstrut += 		"</gen:AnoExercicio>"+CHR(10)
cEstrut	+= 		"<gen:TipoDocumento>"
cEstrut +=			"Lotação Agente Público"
cEstrut += 		"</gen:TipoDocumento>"+CHR(10)
cEstrut += 		"<gen:Entidade>"
cEstrut += 			Alltrim(cCodent)
cEstrut += 		"</gen:Entidade>"+CHR(10)
cEstrut +=		"<gen:Municipio>"
cEstrut +=			cCodMun
cEstrut += 		"</gen:Municipio>"+CHR(10)
cEstrut +=		"<gen:DataCriacaoXML>" 
cEstrut += 			Substr(cDataGer,7,4) + "-" + Substr(cDataGer,4,2) + "-" + Substr(cDataGer,1,2)
cEstrut +=		"</gen:DataCriacaoXML>"+CHR(10)
cEstrut += 	"</Descritor>"+CHR(10)

BeginSQL Alias cAliasQry
	SELECT * FROM %table:RS9% RS9
			 INNER JOIN %table:SRA% SRA
			 ON RS9.RS9_FILIAL + RS9.RS9_MAT = SRA.RA_FILIAL + SRA.RA_MAT AND
			 RS9.%notDel% AND
			 SRA.%notDel%
EndSQL

DBSelectArea("SR8")
cArqTemp := CriaTrab(NIL,.F.)
cIndTemp := ( "R8_FILIAL+R8_MAT" )
IndRegua( 'SR8', cArqTemp, cIndTemp )

While (cAliasQry)->(!Eof()) .And. (cAliasQry)->RS9_FILIAL >= cFilDe .And. (cAliasQry)->RS9_FILIAL <= cFilAte


	If SR8->(DbSeek(xFilial("RS9") + (cAliasQry)->RS9_MAT))
	
		If ( DTOS(SR8->R8_DATAINI) >= cDtCompDe .And. ( Empty(DTOS(SR8->R8_DATAFIM)) .Or. (DTOS(SR8->R8_DATAFIM) <= cDtCompAt) ) ) .Or. ;
			 DTOS(SR8->R8_DATAFIM) >= cDtCompDe .And. DTOS(SR8->R8_DATAFIM) <= cDtCompAt
			 
			 lExp := .T.
			 	
		EndIf		
		
	EndIf

	If ( (cAliasQry)->RA_SITFOLH $ cSituac .And.  (cAliasQry)->RA_CATFUNC $ cCateg ) .or. ( (cAliasQry)->RA_DEMISSA >= cDtCompDe .And. (cAliasQry)->RA_DEMISSA <= cDtCompAt );
		 .Or. ( (cAliasQry)->RA_ADMISSA >= cDtCompDe .And. (cAliasQry)->RA_ADMISSA <= cDtCompAt ) .Or. lExp

		// - Trecho referente a lotação do agente público.
		cEstrutL 	:= "<LotacaoAgentePublico>"+CHR(10)
		cEstrutL 	+= 	"<cpf Tipo='02'>"+CHR(10)
		cEstrutL 	+= 		"<gen:Numero>"
		cEstrutL 	+=     		Alltrim((cAliasQry)->RA_CIC)
		cEstrutL 	+= 		"</gen:Numero>" +CHR(10)
		cEstrutL 	+=		"</cpf>"+CHR(10)
		
		cEstrutL 	+= 		"<dataLotacao>"
		cEstrutL	+=     		Substr((cAliasQry)->RA_ADMISSA ,1,4) + "-" + Substr((cAliasQry)->RA_ADMISSA ,5,2) + "-" + Substr((cAliasQry)->RA_ADMISSA ,7,2)
		cEstrutL	+= 		"</dataLotacao>" +CHR(10)

		
		cEstrutL	+= 		"<exercicioAtividade>"
		
		// - Posicionar na CTT.
		DbSelectArea("CTT")
		CTT->(DbSetOrder(1))
		
		If CTT->( dbSeek(xFilial("CTT")+(cAliasQry)->RA_CC))
			cEstrutL 	+=  Alltrim((cAliasQry)->RS9_APATIV)
			cCTTCodMun  := 	cCodMun
			cCTTNome  := 	Alltrim(CTT->CTT_DESC01)
		Else
			cEstrutL 	+=  "2"
		Endif
				
		cEstrutL	 	+= "</exercicioAtividade>"+CHR(10)

		cEstrutL	 	+= "<codigoMunicipioCargo>"
		cEstrutL	 	+= 		cCTTCodMun
		cEstrutL	 	+= "</codigoMunicipioCargo>"+CHR(10)
	
		cEstrutL	 	+= "<codigoEntidadeCargo>"
		cEstrutL	 	+=    	cCodEnt
		cEstrutL	 	+= "</codigoEntidadeCargo>"+CHR(10)
	
		cEstrutL	 	+= "<codigoCargo>"
		cEstrutL	 	+=    Alltrim((cAliasQry)->RA_CARGO)
		cEstrutL	 	+= "</codigoCargo>"+CHR(10)
		
		cEstrutL	 	+= "<cargoRemunerado>"
		cEstrutL	 	+=    ""
		cEstrutL	 	+= "</cargoRemunerado>"+CHR(10)
		
		cEstrutL	 	+= "<unidadeLotacao>"
		cEstrutL	 	+=    cCTTNome
		cEstrutL	 	+= "</unidadeLotacao>"+CHR(10)
		
		cEstrutL	 	+= "<funcaoGoverno>"
		cEstrutL	 	+=   strzero(VAL((cAliasQry)->RS9_APFUN),2)
		cEstrutL	 	+= "</funcaoGoverno>"+CHR(10)
		
		cEstrutL	 	+= "<formaProvimento>"
		cEstrutL	 	+=    (cAliasQry)->RS9_APFPRO
		cEstrutL	 	+= "</formaProvimento>"+CHR(10)

		cEstrutL	 	+= "<dataExercicio>"
		cEstrutL	 	+=   Substr((cAliasQry)->RS9_APEXER,1,4) + "-" + Substr((cAliasQry)->RS9_APEXER,5,2) + "-" + Substr((cAliasQry)->RS9_APEXER,7,2)
		cEstrutL	 	+= "</dataExercicio>"+CHR(10)
		
		cEstrutL 		+= "</LotacaoAgentePublico>" +CHR(10)
		
		
		If ( (cAliasQry)->RA_ADMISSA >= cDtCompDe .And. (cAliasQry)->RA_ADMISSA <= cDtCompAt )
			// - Trecho referente ao histórico da lotação.
			cEstrutH := "<HistoricoLotacaoAgentePublico>"+CHR(10)
			
			cEstrutH += "<cpf Tipo='02'>"+CHR(10)
            cEstrutH += 	"<gen:Numero>" 
            cEstrutH += 		Alltrim((cAliasQry)->RA_CIC) 
            cEstrutH += 	"</gen:Numero>" +CHR(10)
            cEstrutH += "</cpf>" +CHR(10)
            cEstrutH += "<dataExercicio>" 
			cEstrutH +=		Substr((cAliasQry)->RS9_APEXER,1,4) + "-" + Substr((cAliasQry)->RS9_APEXER,5,2) + "-" + Substr((cAliasQry)->RS9_APEXER,7,2)
			cEstrutH += "</dataExercicio>"+CHR(10)
			cEstrutH += "<dataLotacao>" 
			cEstrutH +=		Substr((cAliasQry)->RA_ADMISSA ,1,4) + "-" + Substr((cAliasQry)->RA_ADMISSA ,5,2) + "-" + Substr((cAliasQry)->RA_ADMISSA ,7,2)
			cEstrutH += "</dataLotacao>" +CHR(10)
            cEstrutH += "<codigoMunicipioCargo>" 
            cEstrutH +=  	cCTTCodMun 
            cEstrutH += "</codigoMunicipioCargo>" +CHR(10)
            cEstrutH += "<codigoEntidadeCargo>" 
            cEstrutH += 	cCodEnt 
            cEstrutH += "</codigoEntidadeCargo>" +CHR(10)
            cEstrutH += "<codigoCargo>" 
            cEstrutH += 	(cAliasQry)->RA_CODFUNC
            cEstrutH += "</codigoCargo>" +CHR(10)
            cEstrutH += "<dataHistoricoLotacao>"
            cEstrutH +=		Substr((cAliasQry)->RA_ADMISSA ,1,4) + "-" + Substr((cAliasQry)->RA_ADMISSA ,5,2) + "-" + Substr((cAliasQry)->RA_ADMISSA ,7,2)
            cEstrutH += "</dataHistoricoLotacao>" +CHR(10)
            cEstrutH += "<situacao>" 
            cEstrutH += 	"1"
            cEstrutH +=  "</situacao>" +CHR(10) // - <!-- ATIVO. -->
            
            cEstrutH += "</HistoricoLotacaoAgentePublico>"+CHR(10)
            
		 ElseIf Select( "SR8" ) > 0 .And. SR8->R8_TPEFD == "21" .And. SR8->R8_TIPO = "P" .And. SR8->R8_DURACAO >= 15 

			cEstrutH := "<HistoricoLotacaoAgentePublico>"+CHR(10)
			cEstrutH += "<cpf Tipo='02'>" +CHR(10)
            cEstrutH += 	"<gen:Numero>"
            cEstrutH +=			Alltrim((cAliasQry)->RA_CIC) 
            cEstrutH +=  	"</gen:Numero>" +CHR(10)
            cEstrutH += "</cpf>" +CHR(10)
            cEstrutH += "<dataExercicio>" 
			cEstrutH +=		Substr((cAliasQry)->RS9_APEXER,1,4) + "-" + Substr((cAliasQry)->RS9_APEXER,5,2) + "-" + Substr((cAliasQry)->RS9_APEXER,7,2)
			cEstrutH += "</dataExercicio>" +CHR(10)
			cEstrutH += "<dataLotacao>" 
			cEstrutH +=		Substr((cAliasQry)->RA_ADMISSA ,1,4) + "-" + Substr((cAliasQry)->RA_ADMISSA ,5,2) + "-" + Substr((cAliasQry)->RA_ADMISSA ,7,2)  
			cEstrutH += "</dataLotacao>" +CHR(10)
            cEstrutH += "<codigoMunicipioCargo>" 
            cEstrutH +=  	cCTTCodMun 
            cEstrutH += "</codigoMunicipioCargo>" +CHR(10)
            cEstrutH += "<codigoEntidadeCargo>"
            cEstrutH += 	cCodEnt 
            cEstrutH += "</codigoEntidadeCargo>"  +CHR(10)
            cEstrutH += "<codigoCargo>" 
            cEstrutH += 	(cAliasQry)->RA_CODFUN 
            cEstrutH += "</codigoCargo>" +CHR(10)
            cEstrutH += "<dataHistoricoLotacao>"
            cEstrutH +=		Substr(DTOS(SR8->R8_DATAFIM) ,1,4) + "-" + Substr(DTOS(SR8->R8_DATAFIM) ,5,2) + "-" + Substr(DTOS(SR8->R8_DATAFIM) ,7,2)
            cEstrutH += "</dataHistoricoLotacao>"  +CHR(10)
            cEstrutH += "<situacao>" 
            cEstrutH += 	"1"
            cEstrutH += "</situacao>" +CHR(10) // - <!-- ATIVO. -->	 
            
            cEstrutH += "</HistoricoLotacaoAgentePublico>"+CHR(10) 
              
         Else
         	         	
         	Do Case
							 
				Case SR8->R8_TPEFD == "21"
					 cSitAfast := "10"
		
				Case SR8->R8_TIPO = "P" .And. SR8->R8_DURACAO >= 15
					cSitAfast := "11"
		
				Case (cAliasQry)->RA_RESCRAI == "70"
					 cSitAfast := "2"		
				
				Case (cAliasQry)->RA_RESCRAI == "23"
					 cSitAfast := "7"
					 
				Case (cAliasQry)->RA_RESCRAI == "26"
					 cSitAfast := "6"
					 
				Case (cAliasQry)->RA_RESCRAI $ "09||10"
					 cSitAfast := "8"
					 
				Case (cAliasQry)->RA_RESCRAI == "21"
					 cSitAfast := "12"
					 
				Case (cAliasQry)->RA_RESCRAI == "22"
					 cSitAfast := "13"
					 
				Otherwise
					 cSitAfast := "5"
			EndCase
			
			cEstrutH := "<HistoricoLotacaoAgentePublico>"+CHR(10)
			cEstrutH += "<cpf Tipo='02'>" +CHR(10)
            cEstrutH += 	"<gen:Numero>" 
            cEstrutH += 		Alltrim((cAliasQry)->RA_CIC)
            cEstrutH += 	"</gen:Numero>" +CHR(10)
            cEstrutH += "</cpf>" +CHR(10)
            cEstrutH += "<dataExercicio>" 
			cEstrutH +=		Substr((cAliasQry)->RS9_APEXER,1,4) + "-" + Substr((cAliasQry)->RS9_APEXER,5,2) + "-" + Substr((cAliasQry)->RS9_APEXER,7,2)
			cEstrutH += "</dataExercicio>" +CHR(10)
			cEstrutH += "<dataLotacao>" 
			cEstrutH +=		Substr((cAliasQry)->RA_ADMISSA ,1,4) + "-" + Substr((cAliasQry)->RA_ADMISSA ,5,2) + "-" + Substr((cAliasQry)->RA_ADMISSA ,7,2)
			cEstrutH += "</dataLotacao>" +CHR(10)
            cEstrutH += "<codigoMunicipioCargo>" 
            cEstrutH += 	cCTTCodMun
            cEstrutH += "</codigoMunicipioCargo>"  +CHR(10)
            cEstrutH += "<codigoEntidadeCargo>" 
            cEstrutH += 	cCodEnt 
            cEstrutH += "</codigoEntidadeCargo>"  +CHR(10)
            cEstrutH += "<codigoCargo>" 
            cEstrutH += 	(cAliasQry)->RA_CODFUNC 
            cEstrutH += "</codigoCargo>" +CHR(10)
            cEstrutH += "<dataHistoricoLotacao>"
            cEstrutH +=		Substr((cAliasQry)->RA_ADMISSA ,1,4) + "-" + Substr((cAliasQry)->RA_ADMISSA ,5,2) + "-" + Substr((cAliasQry)->RA_ADMISSA ,7,2)
            cEstrutH += "</dataHistoricoLotacao>"  +CHR(10)
            cEstrutH += "<situacao>"
            cEstrutH +=  	cSitAfast
            cEstrutH += "</situacao>" +CHR(10)
				
			cEstrutH += "</HistoricoLotacaoAgentePublico>"+CHR(10) 
				
		EndIf
						
		CTT->(DbCloseArea())
	EndIf

	(cAliasQry)->(DbSkip())

EndDo

(cAliasQry)->(DbCloseArea())

// - Corpo do XML.
cEstrut += 	"<ListaLotacaoAgentePublico>"+CHR(10)
cEstrut += 		cEstrutL 
cEstrut += 	"</ListaLotacaoAgentePublico>"+CHR(10)
cEstrut += 	"<ListaHistoricoLotacaoAgentePublico>" +CHR(10)
cEstrut += 		cEstrutH
cEstrut += 	"</ListaHistoricoLotacaoAgentePublico>" +CHR(10)
cEstrut += "</LotacaoAgentePublico>"
	
Return( cEstrut )


Function VldDtComp(dData1, dData2)

Local lRet := .T.

DEFAULT dData1 := MV_PAR09
DEFAULt dData2 := MV_PAR10

If dData1 > dData2
	Aviso( STR0002, STR0021, { STR0022 } )
	//MsgInfo("A data de término da competência deve ser menor que a data inicial.")
	lRet := .F.
EndIf

Return( lRet )


/*/{Protheus.doc}criaXMLTp6()
- Função responsável por gerar o XML para o tipo 6 - Quadro de Pessoal

@author: 	Marcia Moura
@since:	 	28/11/2016
@version: 	1.0
/*/
Static Function criaXMLTp6(cFilDe,cFilAte,cTpProc,cSource,cCodEnt,cCodMun,cExAno,cAnoMes,cDtCompDe,cDtCompAt,cDataGer,cSituac,cCateg,cTpXML)
	
Local cEstrut 		:= ""
Local cEstrutC		:= ""
Local cEstrutV		:= ""
Local cMesAux 		:= ""
Local cAnoAux 		:= ""
Local cDiaRCL		:= ""
Local cMesRCL	 	:= ""
Local cAnoRCL 		:= ""
Local nInd 	  		:= 1
Local aArea   		:= GetArea()
Local cCargo		:= ""
Local cCargoAux		:= ""
Local cQtTot		:= ""
Local nQtTot		:=0
Local cQtPrv		:= ""
Local nQtPrv		:=0
Local cQtNPrv		:= ""
Local nQtNPrv		:=0

	
// - Valida os valores passados como parâmetro para a função.
DEFAULT cFilDe 		:= MV_PAR01
DEFAULT cFilAte 	:= MV_PAR02
DEFAULT cTpProc 	:= cValToChar(MV_PAR03)
DEFAULT cSource 	:= Alltrim(MV_PAR04)
DEFAULT cCodEnt 	:= MV_PAR05
DEFAULT cCodMun 	:= MV_PAR06
DEFAULT cExAno  	:= MV_PAR07
DEFAULT cAnoMes 	:= MV_PAR08
DEFAULT cDtCompDe	:= DToc(MV_PAR09)
DEFAULT cDtCompAt	:= DToc(MV_PAR10)
DEFAULT cDataGer	:= DToC(MV_PAR11)
DEFAULT cSituac 	:= Alltrim(MV_PAR12)
DEFAULT cCateg 		:= Alltrim(MV_PAR13)
DEFAULT cTpXML		:= Alltrim(MV_PAR14)

// - Exemplo para o tipo 6
cEstrut := '<?xml version="1.0" encoding="ISO-8859-1"?>' +CHR(10)
cEstrut += "<qp:QuadroPessoal xmlns:qp='http://www.tce.sp.gov.br/audesp/xml/quadropessoal' " +CHR(10)
cEstrut += "xmlns:gen='http://www.tce.sp.gov.br/audesp/xml/generico' " +CHR(10)
cEstrut += "xmlns:ap='http://www.tce.sp.gov.br/audesp/xml/atospessoal' " +CHR(10)
cEstrut += "xmlns:xsi='http://www.w3.org/2001/XMLSchema-instance' " +CHR(10)
cEstrut += "xsi:schemaLocation='http://www.tce.sp.gov.br/audesp/xml/quadropessoal ../quadropessoal/AUDESP_QUADROPESSOAL_2016_A.XSD'> " +CHR(10)

cEstrut += "<qp:Descritor>" +CHR(10)
cEstrut += 		"<gen:AnoExercicio>"
cEstrut += 			cExAno
cEstrut += 		"</gen:AnoExercicio>" +CHR(10)
cEstrut	+= 		"<gen:TipoDocumento>"
cEstrut +=			"Quadro de Pessoal"
cEstrut += 		"</gen:TipoDocumento>" +CHR(10)
cEstrut += 		"<gen:Entidade>"
cEstrut += 			cCodent
cEstrut += 		"</gen:Entidade>" +CHR(10)
cEstrut +=		"<gen:Municipio>"
cEstrut +=			cCodMun
cEstrut += 		"</gen:Municipio>" +CHR(10)
cEstrut +=		"<gen:DataCriacaoXML>" 
cEstrut += 			Substr(cDataGer,7,4) + "-" + Substr(cDataGer,4,2) + "-" + Substr(cDataGer,1,2)
cEstrut +=		"</gen:DataCriacaoXML>" +CHR(10)
cEstrut +=		"<gen:MesExercicio>" 
cEstrut += 			Substr(cAnoMes,1,2)
cEstrut +=		"</gen:MesExercicio>" +CHR(10)
cEstrut += 	"</qp:Descritor>" +CHR(10)

cMesAux := Substr(cAnoMes,1,2)
cAnoAux	:= SubStr(cAnoMes,3,4)	

DbSelectArea("RCL")
RCL->(DbSetOrder(5))
RCL->(DbGoTop())

If cTpProc == "1" .or. cTpProc == "2" 
	
	dbSeek( cFilDe, .T. )
	cCargo := RCL->RCL_CARGO 

	While RCL->(!Eof()) .And. RCL->RCL_FILIAL >= cFilDe .And. RCL->RCL_FILIAL <= cFilAte
	
		cEstrut += 	"<qp:ListaQuadroPessoal>" +CHR(10)
		
		// --------------------------------------------------------
		// - Efetua a Totalização
		// - E após haver a troca de Cargo é gerado o corpo do XML.
		// --------------------------------------------------------
		If cCargo == RCL->RCL_CARGO
			nQtTot =+ RCL->RCL_NPOSTO
			nQtPrv =+ RCL->RCL_OPOSTO
		Else
			cEstrut += 		"<qp:QuadroPessoal>" +CHR(10)
			cEstrut +=			"<qp:codigoCargo>"
			cEstrut +=				cCargo
			cEstrut +=			"</qp:codigoCargo>" +CHR(10)
		
			cEstrut +=			"<qp:quantidadeTotalVagas>"
			cEstrut +=				strzero(nQtTot)
			cEstrut +=			"</qp:quantidadeTotalVagas>" +CHR(10)

			cEstrut +=			"<qp:quantidadeVagasProvidas>"
			cEstrut +=				strzero(nQtPrv,3)
			cEstrut +=			"</qp:quantidadeVagasProvidas>" +CHR(10)

			cEstrut +=			"<qp:quantidadeVagasNaoProvidas>"
			cEstrut +=				strzero(nQtPrv-nQtPrv)
			cEstrut +=			"</qp:quantidadeVagasNaoProvidas>" +CHR(10)

			cEstrut += 		"</qp:QuadroPessoal>" +CHR(10)
			
			cCargo := RCL->RCL_CARGO
			nQtPrv := 0
			nQtTot := 0
		Endif
		
		cEstrut += 	"</qp:ListaQuadroPessoal>" +CHR(10)
		
		RCL->(DbSkip())
	EndDo

EndIf

cEstrut += "</qp:QuadroPessoal>" +CHR(10)

RestArea(aArea)
	
Return( cEstrut )
