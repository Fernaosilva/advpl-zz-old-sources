#INCLUDE "RWMAKE.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "fwmbrowse.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} KF1AR17
Gereciamento de ARQTRF_MaterialListaFalta
          
@param: Nil
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  5.00.00
@Uso: KQC1B025
/*/
//-------------------------------------------------------------------
User Function KF1AR17()

Local oReport
Local   aArea						     := GetArea()
Private	oModel				      :=	FWModelActive()
Private oModelXX7			    :=	oModel:GetModel('KF1AM45_XX7') 
Private lLinAtiva       := Nil
Private aSaveLines      := FWSaveRows()
Private nX              := 0
Private nLinXX7         := Nil
Private nContadeletados := 0
//Private aAmb010OnLineDicionarioApoio	:= cPar01ArrayCamposHeader	
Private aAmb007ARQTRF_ViewCampos := {}
Private cNomeArq								:=	""

//aAmb010OnLineDicionarioApoio	:= {}

	
	
//////////////////////////////////////////////////////////////////////////
// Gera arquivo temporario		                     																							//
//////////////////////////////////////////////////////////////////////////
cAliasTMP01 := CriaTabTmp()
	
//////////////////////////////////////////////////////////////////////////
// Atualiza/Popula arquivo temporario		          																							//
//////////////////////////////////////////////////////////////////////////
AtualTabTmp()

DBSelectArea("cAliasTMP01")
dbGotop()

	//If FindFunction("TRepInUse") .And. TRepInUse()
				oReport := ReportDef()
				oReport:PrintDialog()
	//EndIf

// Fecha tabela temporaria	
dbSelectArea("cAliasTMP01")
cAliasTMP01->(DbCloseArea())
// Exclui tabela tem´poraria
If TCCanOpen(cNomeArq)
	TCDelFile(cNomeArq)
EndIf




	
RestArea(aArea)	
FWRestRows(aSaveLines)
Return Nil


//--------------------------------------------------------------------------------------------------------
/*/ {Protheus.doc}  ReportDef
A funcao estatica ReportDef devera ser criada para todos os relatorios que poderao ser agendados pelo usuario. 

@author Prima Paulo Melo
@version 1.0
@since 25/07/2013
@return oReport Objeto do Relatorio.

/*/
//--------------------------------------------------------------------------------------------------------

Static Function ReportDef()
Local oReport, oSection  // , oSection2
Local cNameReport   := "Prima_WP5_" + "LISTA_FALTA_MATERIAL"	+ "_" + Dtos(Date()) + Substr(Time(),1,2)+Substr(Time(),4,2)+Substr(Time(),7,2) 
Local cTituloReport := cNameReport

	//+------------------------------------------------------------------------+
//| "Criacao do componente de impressao                                      | "
//| "                                                                        | "
//| "TReport():New                                                           | "
//| "ExpC1 : Nome do relatorio                                               | "
//| "ExpC2 : Titulo                                                          | "
//| "ExpC3 : Pergunte                                                        | "
//| "ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  | "
//| "ExpC5 : Descricao                                                       | "
//| "                                                                        | "
//+------------------------------------------------------------------------+

oReport := TReport():New(cNameReport,cTituloReport,"cAliasTMP01", {|oReport| ReportPrint(oReport)}, "Emite relatório de LISTA_FALTA_MATERIAL"  /*Descricao do relatório*/)	
oReport:SetLandscape(.T.)   //Define a oriadmientação de página do relatório como paisagem  ou retrato. .F.=Retrato; .T.=Paisagem
oReport:SetTotalInLine(.T.) //Define se os totalizadores serão impressos em linha ou coluna 
// oReport:HideParamPage() //Oculta página de parametros

oSection := TRSection():New(oReport,"LISTA_FALTA_MATERIAL" ,{"(cAliasTMP01)","cAliasTMP01"},{"LISTA_FALTA_MATERIAL"  }/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oSection:SetTotalInLine(.T.)  //Define se os totalizadores serão impressos em linha ou coluna. .F.=Coluna; .T.=Linha
	
//+------------------------------------------------------------------------+
//|Criacao da celulas da secao do relatorio                                |
//|                                                                        |
//|TRCell():New                                                            |
//|ExpO1 : Objeto TSection que a secao pertence                            |
//|ExpC2 : Nome da celula do relatório. O SX3 será consultado              |
//|ExpC3 : Nome da tabela de referencia da celula                          |
//|ExpC4 : Titulo da celula                                                |
//|        Default : X3Titulo()                                            |
//|ExpC5 : Picture                                                         |
//|        Default : X3_PICTURE                                            |
//|ExpC6 : Tamanho                                                         |
//|        Default : X3_TAMANHO                                            |
//|ExpL7 : Informe se o tamanho esta em pixel                              |
//|        Default : False                                                 |
//|ExpB8 : Bloco de código para impressao.                                 |
//|        Default : ExpC2                                                 |
//|                                                                        |
//+------------------------------------------------------------------------+
//	GetSx3Inf @return aRetorno Array {cTitulo,cCbox,cPicture}
//TRCell():New(oSection,/*X3_CAMPO*/,/*Tabela*/,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

///////////////////////////////////////////////////////////
// Define campos participantes																											//
///////////////////////////////////////////////////////////

aA1ARQTRF_ReportHeader						:= { "P01ORDEMPR"	,"P02CODIGO" ,"P03DESCRIC"	,"P04UM"	,"P05ARMO"	,"P06ARMD",	"P10QTDCALC",	"P11SALDOOR"	,"P13FALTA"   }
aAmb007ARQTRF_ViewCampos 			:= aA1ARQTRF_ReportHeader

For nProc1Run := 1 To Len(aAmb007ARQTRF_ViewCampos)
    // Procura inicialmente no array de Campos Online aAmb010OnLineDicionarioApoio
				For Lk1Next := 1 To Len(aAmb010OnLineDicionarioApoio)
        If aAmb010OnLineDicionarioApoio[Lk1Next][01] = aAmb007ARQTRF_ViewCampos[nProc1Run]
											//TRCell():New(oSection,/*X3_CAMPO*/                    										,/*Tabela*/ 			,/*Titulo*/                      										,/*Picture*/                     										,/*Tamanho*/                     ,/*lPixel*/,/*{|| code-block de impressao }*/)
											TRCell():New(oSection  ,aAmb010OnLineDicionarioApoio[Lk1Next][01] ,"cAliasTMP01" ,aAmb010OnLineDicionarioApoio[Lk1Next][34] ,aAmb010OnLineDicionarioApoio[Lk1Next][05] ,aAmb010OnLineDicionarioApoio[Lk1Next][03] ,/*lPixel*/,/*{|| code-block de impressao }*/)	
           Exit
        Endif
    Next Lk1Next    
Next nProc1Run

Return oReport









//--------------------------------------------------------------------------------------------------------
/*/ {Protheus.doc}  ReportPrint
A funcao estatica ReportDef devera ser criada para todos os relatorios que poderao ser agendados pelo usuario.  

@param oReport Objeto do relatório  
@author Prima Paulo Melo
@version 1.0
@since 01/08/2013
@return Nil
/*/
//--------------------------------------------------------------------------------------------------------
Static Function ReportPrint(oReport)

Local oSection  := oReport:Section(1)
//	Local oSection2  := oReport:Section(1):Section(1)
Local   aArea := GetArea()

dbSelectArea("cAliasTMP01")
	While !Eof()
		oSection:Init()
		oReport:IncMeter()
		oSection:PrintLine()
		
		dbSkip()
		// oSection:Finish()  // totalizador quando relatorio tiver 2 seção
	EndDo

	RestArea(aArea)
Return Nil













//-------------------------------------------------------------------
/*/{Protheus.doc} CriaTabTmp
GFI  - KF1AR17_InvoiceMaterialPlanilhaResumo
Gera/Prepara arquivo temporario
          
@param: Nil
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  P01A
@Uso: KQC1P100
/*/
//-------------------------------------------------------------------

Static Function CriaTabTmp()

Local aCampos := {}
Local cAlias  := ""

/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Tratamento exibir campos conforme a  função que esta sendo executada bem como sua ordem de apresentação na VIEWDEF		//
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
For nProc1Run := 1 To Len(aA1ARQTRF_ReportHeader)
				// Procura inicialmente no array de Campos Online aAmb010OnLineDicionarioApoio
				For Lk1Next := 1 To Len(aAmb010OnLineDicionarioApoio)
   					If aAmb010OnLineDicionarioApoio[Lk1Next][01] = aA1ARQTRF_ReportHeader[nProc1Run]
											//             01-Nome do Campo                										,02-Tipo Campo                    									,03-Tamanho campo         				    									,04-Decimais Campo
											AADD(aCampos, {aAmb010OnLineDicionarioApoio[Lk1Next][01] ,aAmb010OnLineDicionarioApoio[Lk1Next][02] ,aAmb010OnLineDicionarioApoio[Lk1Next][03]	,aAmb010OnLineDicionarioApoio[Lk1Next][04] })	
      					Exit
   					Endif
				Next Lk1Next    
Next nProc1Run


//----------------------------------------------------------------+
// Cria Arquivo Temporario no Banco de Dados                                      +
//----------------------------------------------------------------+

cNomeArq:=CriaTrab(Nil,.F.)
IF TCCanOpen(cNomeArq)
	TCDelFile(cNomeArq)
ENDIF
DBCreate(cNomeArq,aCampos, "TOPCONN")
DbUseArea(.T.,"TOPCONN",cNomeArq,"cAliasTMP01")
DBSelectArea("cAliasTMP01")
cChave := "P01ORDEMPR+P02CODIGO"
cAliasTMP01->(DbCreateIndex(cNomeArq, cChave,{|| &cChave},.F.))
Return Nil









//-------------------------------------------------------------------
/*/{Protheus.doc} AtualTabTmp
GFI  - KF1AR17_InvoiceMaterialPlanilhaResumo
Gera/Prepara arquivo temporario
          
@param: Nil
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  P01A
@Uso: KQC1P100
/*/
//-------------------------------------------------------------------
Static Function AtualTabTmp()


For nX := 1 To oModelXX7:Length()
  	 oModelXX7:GoLine( nX )
				If oModelXX7:IsDeleted() 
							Loop
				Endif						  	 
				If oModelXX7:GetValue("MATCUSTO") =  "S"  // Informa se material é relacionado a CUSTOS DE PRODUÇÃO = S/N
							Loop
				Endif			
				
				If oModelXX7:GetValue("P13FALTA") = 0
							Loop
				Endif							

				If Substr(oModelXX7:GetValue("P00SERAPRO") ,1,3)	= "NAO"
							Loop
				Endif							
				If "FATAL" $  oModelXX7:GetValue("CRITICA01")
							Loop
				Endif							
				If oModelXX7:GetValue("P33DEL")  = "DEL"
							Loop
				Endif										
				
				/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				// Tratamento exibir campos conforme a  função que esta sendo executada bem como sua ordem de apresentação na VIEWDEF		//
				/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				DBSelectArea("cAliasTMP01")
				Reclock("cAliasTMP01",.T.)
				For nProc1Run := 1 To Len(aA1ARQTRF_ReportHeader)
								// Procura inicialmente no array de Campos Online aAmb010OnLineDicionarioApoio
								For Lk1Next := 1 To Len(aAmb010OnLineDicionarioApoio)
   									If aAmb010OnLineDicionarioApoio[Lk1Next][01] = aA1ARQTRF_ReportHeader[nProc1Run]
															xVar01NomeVar	:= Nil
															xVar02Result		:= Nil

															xVar01NomeVar	:= aAmb010OnLineDicionarioApoio[Lk1Next][01]
															xVar02Result		:= oModelXX7:GetValue(aAmb010OnLineDicionarioApoio[Lk1Next][01])

															Replace 	&xVar01NomeVar	With xVar02Result
      									Exit
   									Endif
								Next Lk1Next    
				Next nProc1Run
				DBSelectArea("cAliasTMP01")
   	MsUnlock()				
Next nX				


Return Nil



















