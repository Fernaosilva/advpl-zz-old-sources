#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "REPORT.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWBROWSE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} FISR133
Relatorio de Livros Fiscais - SFT

@author  Simone Oliveira
@version P12
@since   08/03/2017
/*/
//-------------------------------------------------------------------
function FISR133()

	local oReport		:= nil
	local lProcessa 	:= .t.
	
	private cAliasSFT:= GetNextAlias()
	
	if !TRepInUse()
		Alert("A impressão em TREPORT deverá estar habilitada. Favor verificar o parâmetro MV_TREPORT.")
		lProcessa := .f.
	endif
	
	if lProcessa
		oReport:=ReportDef()
		oReport:PrintDialog()
	endif

return

//-------------------------------------------------------------------
/*/{Protheus.doc} ReportDef
Criacao dos componentes de impressao

@author  Simone Oliveira
@version P12
@since   08/03/2017
/*/
//-------------------------------------------------------------------
static function ReportDef()

	local oReport, oSection1, oBreak1, oBreak 		
	
	local cFilter   := ""
	local nI        := 0
	local aFields   := { }
	
 	//Criação do componente de impressão  
   
	oReport := TReport():New("FISR133",'Relatório de Livros Fiscais Por Item',"FISR133", {|oReport| ReportPrint(oReport)},'Relatório de Livros Fiscais Por Item' ) 
	oReport:SetLandscape()
	
	Pergunte(oReport:uParam,.T.)

	//Criação da seção utilizada pelo relatório 
	
	oSection1:= TRSection():New(oReport,'Livros Fiscais Por Item',{"SFT"},/*aOrdem*/) 
	oSection1:SetHeaderPage()

	//Criação das celulas da seção do relatório
	TRCell():New(oSection1,"FT_NFISCAL",cAliasSFT,'Documento',/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"FT_SERIE"  ,cAliasSFT,'Serie',"!!!",/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"FT_CLIEFOR",cAliasSFT,'Cli/Forn',/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"FT_LOJA"   ,cAliasSFT,'Loja',/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"FT_EMISSAO",cAliasSFT,'Emissao',/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"FT_VALCONT",cAliasSFT,'Val. Contabil',/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"FT_BASEICM",cAliasSFT,'Base ICMS',/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"FT_VALICM" ,cAliasSFT,'Valor ICMS',/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	
	oSection1 :SetTotalInLine(.F.)
	TRFunction():New(oSection1:Cell("FT_VALCONT"),nil,"SUM",,,/*cPicture*/,/*uFormula*/,.T.,.T.) 
	TRFunction():New(oSection1:Cell("FT_BASEICM") ,nil,"SUM",,,/*cPicture*/,/*uFormula*/,.T.,.T.) 
	TRFunction():New(oSection1:Cell("FT_VALICM") ,nil,"SUM",,,/*cPicture*/,/*uFormula*/,.T.,.T.) 
		
		
return(oReport)

//-------------------------------------------------------------------
/*/{Protheus.doc} ReportPrint
Relatorio Livros Fiscais Por Item

@author  Simone Oliveira
@version P12
@since   08/03/2017
/*/
//-------------------------------------------------------------------
static function ReportPrint( oReport )

	local oSection1 := oReport:Section(1)
	local aFilsCalc := {}
	local aAreaSM0  := SM0->(GetArea())
	local nForFilial:= 0
		
	//-- Seleciona Filiais
	If MV_PAR03==1
		aFilsCalc := MatFilCalc(.T.)
	Else
		aFilsCalc := {{.T.,cFilAnt}}
	EndIf
		
	for nForFilial := 1 to len(aFilsCalc)
		if aFilsCalc[ nForFilial, 1 ]
			cFilAnt := aFilsCalc[ nForFilial, 2 ]
			SM0->(dbsetorder(1))
			SM0->(dbseek(cEmpAnt + cFilAnt))
	
			//-------------------------------------------------------------------
			// Monta a Query com a Regra de Negocio do Relatorio.
			//-------------------------------------------------------------------
			BEGINSQL ALIAS cAliasSFT
				
				COLUMN FT_EMISSAO AS DATE
				COLUMN FT_ENTRADA AS DATE
				
				SELECT * FROM %table:SFT% SFT
				
				WHERE 	SFT.FT_FILIAL = %xFILIAL:SFT%
				AND SFT.FT_EMISSAO BETWEEN %Exp:DToS(MV_PAR01)% AND %Exp:DToS(MV_PAR02)%
				AND SFT.%NOTDEL%
			
			ENDSQL

			//TRPosition() é necessário para que o usuário ao utilizar o relatório possa acrescentar qualquer coluna das tabelas que compoem a secao. 	
			TRPosition():New(oSection1,"SFT",1,{|| xFilial("SFT") + (cAliasSFT)->FT_TIPOMOV + (cAliasSFT)->FT_SERIE + (cAliasSFT)->FT_NFISCAL + (cAliasSFT)->FT_CLIEFOR + (cAliasSFT)->FT_LOJA + (cAliasSFT)->FT_ITEM + (cAliasSFT)->FT_PRODUTO})

			oSection1:Init()
		
			dbSelectArea( cAliasSFT )
			(cAliasSFT)->(DbGoTop())
					
			oReport:SetMeter((cAliasSFT)->(LastRec()))
		
			while !oReport:Cancel() .And. !(cAliasSFT)->(eof())
						
				if oReport:Cancel()
					Exit
				endif
				
				oReport:IncMeter()
				
				oSection1:PrintLine()
				
				( cAliasSFT )->( dbskip() )
				
			enddo
		
			oSection1:Finish()
			(cAliasSFT)->( DbCloseArea() )
		endif
	next nForFilial
	
	cFilAnt := FWGETCODFILIAL
	RestArea(aAreaSM0)

return

