#INCLUDE "PROTHEUS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} GFER041 - Movimentação Doc Carga

@author Helder Fuckner dos Santos
@since 10/11/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFER041()
	Local oReport
	Local aArea := GetArea()

	Private cTabTemp
	Private nTmpMedMov	:= 0
	Private nContMed		:= 0
	Private nTmpEspera	:= 0
	Private nQtdReprov	:= 0
	Private nQtdCanc		:= 0
	Private cCdOper 		:= ""
	Private cSeqOper 		:= ""
	Private cDsConf 		:= ""
	Private cFilMov		:= ""
	Private cNrMov		:= ""
	
	If FindFunction("TRepInUse") .And. TRepInUse()
		//-- Interface de impressao
		oReport := ReportDef()
		oReport:PrintDialog()
	EndIf

	RestArea( aArea )

	GFEDelTab(cTabTemp)

Return

//---------------------------------------------------------------------------
//Descrição A funcao estatica ReportDef devera ser criada para todos os 
//          relatorios que poderao ser agendados pelo usuario.          
//
//Uso       GFER041                                                    
//---------------------------------------------------------------------------

Static Function ReportDef()                                                                      	
	Local oReport, oSection0, oSection1
	Local aOrdem    	:= {}
	Local oFldHid
	
	//--------------------------------------------------------------------------
	//Criacao do componente de impressao                                      
	//--------------------------------------------------------------------------
	//TReport():New                                                           
	//ExpC1 : Nome do relatorio                                               
	//ExpC2 : Titulo                                                          
	//ExpC3 : Pergunte                                                        
	//ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  
	//ExpC5 : Descricao                                                       
	//--------------------------------------------------------------------------
	
	oReport:= TReport():New("GFER041","Movimentação Doc Carga","GFER041", {|oReport| ReportPrint(oReport)},"Emite relatório de Movimentação Doc Carga conforme os parâmetros informados.") //"Movimentação Doc Carga"
	oReport:SetLandscape(.T.)   //Define a orientação de página do relatório como paisagem  ou retrato. .F.=Retrato; .T.=Paisagem
	oReport:SetTotalInLine(.T.) //Define se os totalizadores serão impressos em linha ou coluna
	oReport:HideParamPage()   	// Desabilita a impressao da pagina de parametros
	
	If !Empty(oReport:uParam)
	    Pergunte(oReport:uParam,.F.)
	EndIf

	//--------------------------------------------------------------------------
	//Criacao da secao utilizada pelo relatorio                               
	//--------------------------------------------------------------------------
	//TRSection():New                                                         
	//ExpO1 : Objeto TReport que a secao pertence                             
	//ExpC2 : Descricao da seçao                                              
	//ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela   
	//        sera considerada como principal para a seção.                   
	//ExpA4 : Array com as Ordens do relatório                                
	//ExpL5 : Carrega campos do SX3 como celulas                              
	//        Default : False                                                 
	//ExpL6 : Carrega ordens do Sindex                                        
	//        Default : False                                                 
	//--------------------------------------------------------------------------
	//Criacao da celulas da secao do relatorio                                
	//                                                                        
	//TRCell():New                                                            
	//ExpO1 : Objeto TSection que a secao pertence                            
	//ExpC2 : Nome da celula do relatório. O SX3 será consultado              
	//ExpC3 : Nome da tabela de referencia da celula                          
	//ExpC4 : Titulo da celula                                                
	//        Default : X3Titulo()                                            
	//ExpC5 : Picture                                                         
	//        Default : X3_PICTURE                                            
	//ExpC6 : Tamanho                                                         
	//        Default : X3_TAMANHO                                            
	//ExpL7 : Informe se o tamanho esta em pixel                              
	//        Default : False                                                 
	//ExpB8 : Bloco de código para impressao.                                 
	//        Default : ExpC2                                                 
	//--------------------------------------------------------------------------     
	
	Aadd( aOrdem, "Movimentação Doc Carga" ) // "Movimentação Doc Carga"
	
	/*
		Seção "Oculta" necessária pois o botão "Gestão de Empresas" somente aprece se houver uma tabela padrão do dicionário.
	*/
	oSection0 := TRSection():New(oReport,"-",{"GW1"},{"-"}) //"Movimentação Doc Carga"
	oSection0:Hide()
	oSection0:Disable()
	oSection0:lReadOnly := .T.
	oSection0:lUserVisible := .F.
	
	oSection1 := TRSection():New(oReport,"Movimentação Doc Carga",{"(cTabTemp)"},aOrdem) //"Movimentação Doc Carga"
	oSection1:SetTotalInLine(.T.)
	oSection1:SetHeaderSection(.T.) //Define que imprime cabeçalho das células na quebra de seção
	
	//Tamanhos padrão
	nTamValor 	:= TamSX3("GWF_VLAJUS")[1]+TamSX3("GWF_VLAJUS")[2]
	nTamData	:= TamSX3("GW1_DTEMIS")[1]+2
	nTamCdEmis	:= TamSX3("GU3_CDEMIT")[1]
	nTamNmEmis	:= TamSX3("GU3_NMEMIT")[1]
	nTamCid 	:= TamSX3("GW1_ENTCID")[1]
	nTamUF		:= 2
	
	TRCell():New(oSection1,"(cTabTemp)->FILIAL"		,"(cTabTemp)","Filial"/*cTitle*/,"@!"/*Picture*/, TamSX3("GW1_FILIAL")[1]/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"DtoC((cTabTemp)->DATA_NF)"	,"(cTabTemp)","Dt Nota Fiscal"/*cTitle*/,/*Picture*/, nTamData/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->TP_NF"		,"(cTabTemp)","Tipo NF"/*cTitle*/,/*Picture*/,  TamSX3("GW1_CDTPDC")[1]/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->CDEMISNF"	,"(cTabTemp)","Cod Emissor"/*cTitle*/,/*Picture*/,  nTamCdEmis/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->NMEMISNF"	,"(cTabTemp)","Nome Emissor"/*cTitle*/,/*Picture*/,  nTamNmEmis/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->SERIE_NF"	,"(cTabTemp)","Serie NF"/*cTitle*/,/*Picture*/,  TamSX3("GW1_SERDC")[1]/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)	
	TRCell():New(oSection1,"(cTabTemp)->NR_NF"		,"(cTabTemp)","Número"/*cTitle*/,/*Picture*/,  TamSX3("GW1_NRDC")[1]/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->VLR_NF"		,"(cTabTemp)","Valor Doc Carga"/*cTitle*/,/*Picture*/,  TamSX3("GW8_VALOR")[1]+TamSX3("GW8_VALOR")[2]/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->PESO_NF"	,"(cTabTemp)","Peso (kg) Doc Carga"/*cTitle*/,/*Picture*/,  TamSX3("GW8_PESOR")[1]+TamSX3("GW8_PESOR")[2]/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->VOLUME_NF"	,"(cTabTemp)","Volume (m3) Doc Carga"/*cTitle*/,/*Picture*/,  TamSX3("GW8_VOLUME")[1]+TamSX3("GW8_VOLUME")[2]/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->CDDEST"		,"(cTabTemp)","Cod Destinatário"/*cTitle*/,/*Picture*/,  nTamCdEmis/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->NMDEST"		,"(cTabTemp)","Destinatário"/*cTitle*/,/*Picture*/,  nTamNmEmis/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->CIDDEST"	,"(cTabTemp)","Cidade Destino"/*cTitle*/,/*Picture*/,  nTamCid/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->ESTDEST"	,"(cTabTemp)","Estado Destino"/*cTitle*/,/*Picture*/,  nTamUF/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->ROMANEIO"	,"(cTabTemp)","Nr Romaneio"/*cTitle*/,/*Picture*/,  TamSX3("GW1_NRROM")[1]/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)	
	TRCell():New(oSection1,"(cTabTemp)->CDTRANSP"	,"(cTabTemp)","Cod Transportador"/*cTitle*/,/*Picture*/,  nTamCdEmis/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->NMTRANSP"	,"(cTabTemp)","Transportador"/*cTitle*/,/*Picture*/,  nTamNmEmis/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"DtoC((cTabTemp)->DTSAI)"		,"(cTabTemp)","Data de Saída"/*cTitle*/,/*Picture*/,  nTamData/*Tamanho*/,/*lPixel*/,/*{|| If ( Empty( (cTabTemp)->DTSAI ), '', DtoC(StoD( (cTabTemp)->DTSAI )) ) }*/)
	TRCell():New(oSection1,"DtoC((cTabTemp)->DTENTREG)"	,"(cTabTemp)","Data de Entrega"/*cTitle*/,/*Picture*/, nTamData/*Tamanho*/,/*lPixel*/,/*{|| If ( Empty( (cTabTemp)->DTENTREG ), '', DtoC(StoD( (cTabTemp)->DTENTREG )) ) }*/)
	TRCell():New(oSection1,"(cTabTemp)->TPFRETE"	,"(cTabTemp)","Tipo de Frete"/*cTitle*/,/*Picture*/,  20/*Tamanho*/,/*lPixel*/,{|| R041TPFRE( (cTabTemp)->TPFRETE ) } )
	//GW3_TPDF
	//1=Normal;2=Complementar Valor;3=Complementar Imposto;4=Reentrega;5=Devolucao;6=Redespacho;7=Servico	
	//GWF_TPCALC
	//1=Normal;2=Compl Valor;3=Compl Imposto;4=Reentrega;5=Devolucao;6=Redespacho;7=Servico;8=Estimativa	
	
	
	TRCell():New(oSection1,"(cTabTemp)->VLFRETRAT"		,"(cTabTemp)","Valor Calc"/*cTitle*/,/*Picture*/,  nTamValor/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->NRDOCRAT"		,"(cTabTemp)","Nr Calc"/*cTitle*/,/*Picture*/,  TamSX3("GWF_NRCALC")[1]/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->VLICMSRAT"		,"(cTabTemp)","ICMS Calc"/*cTitle*/,/*Picture*/,  nTamValor/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->CRDICMS"		,"(cTabTemp)","Cred ICMS"/*cTitle*/,/*Picture*/,  10/*Tamanho*/,/*lPixel*/,{|| R041SIMNAO( (cTabTemp)->CRDICMS ) })
	TRCell():New(oSection1,"(cTabTemp)->VLPISRAT"		,"(cTabTemp)","Pis Calc"/*cTitle*/,/*Picture*/,  nTamValor/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->VLCOFIRAT"		,"(cTabTemp)","Cofins Calc"/*cTitle*/,/*Picture*/,  nTamValor/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->CRDPC"			,"(cTabTemp)","Cred Pis/Cofins"/*cTitle*/,/*Picture*/,  10/*Tamanho*/,/*lPixel*/,{|| R041SIMNAO( (cTabTemp)->CRDPC ) })
	TRCell():New(oSection1,"(cTabTemp)->VLISSRAT"		,"(cTabTemp)","ISS Calc"/*cTitle*/,/*Picture*/,  nTamValor/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)	
	TRCell():New(oSection1,"(cTabTemp)->VLCTRC"			,"(cTabTemp)","Valor Doc Frete"/*cTitle*/,/*Picture*/,  nTamValor/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->NRDOCFRE"		,"(cTabTemp)","Nr Doc Frete"/*cTitle*/,/*Picture*/, TamSX3("GW3_NRDF")[1]/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"DtoC((cTabTemp)->GW3_DTEMIS)"		,"(cTabTemp)","Dt Emis Doc Frete"/*cTitle*/,/*Picture*/, nTamData/*Tamanho*/,/*lPixel*/,/*{|| If ( Empty( (cTabTemp)->GW3_DTEMIS ), '', DtoC(StoD( (cTabTemp)->GW3_DTEMIS )) ) }*/)
	TRCell():New(oSection1,"DtoC((cTabTemp)->GW3_DTENT)"		,"(cTabTemp)","Dt Entrada Doc Frete"/*cTitle*/,/*Picture*/,  nTamData/*Tamanho*/,/*lPixel*/,/*{|| If ( Empty( (cTabTemp)->GW3_DTENT ), '', DtoC(StoD( (cTabTemp)->GW3_DTENT )) ) }*/)
	TRCell():New(oSection1,"(cTabTemp)->GW3_SITFIS"		,"(cTabTemp)","Sit Fis Doc Frete"/*cTitle*/,/*Picture*/,  20/*Tamanho*/,/*lPixel*/,{|| If(!Empty((cTabTemp)->GW3_SITFIS),GFEFldInfo("GW3_SITFIS",(cTabTemp)->GW3_SITFIS,2),) })
	TRCell():New(oSection1,"DtoC((cTabTemp)->GW3_DTFIS)"		,"(cTabTemp)","Dt Atu Doc Frete"/*cTitle*/,/*Picture*/,  nTamData/*Tamanho*/,/*lPixel*/,/*{|| If ( Empty( (cTabTemp)->GW3_DTFIS ), '', DtoC(StoD( (cTabTemp)->GW3_DTFIS )) ) }*/)
	TRCell():New(oSection1,"(cTabTemp)->VLICMSFRE"		,"(cTabTemp)","ICMS Doc Frete"/*cTitle*/,/*Picture*/,  nTamValor/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->GW3_CRDICM"		,"(cTabTemp)","Cred ICMS"/*cTitle*/,/*Picture*/,  10/*Tamanho*/,/*lPixel*/,{|| R041SIMNAO( (cTabTemp)->GW3_CRDICM ) }/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->VLPISFRE"		,"(cTabTemp)","Pis Doc Frete"/*cTitle*/,/*Picture*/,  nTamValor/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->VLCOFIFRE"		,"(cTabTemp)","Cofins Doc Frete"/*cTitle*/,/*Picture*/,  nTamValor/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->GW3_CRDPC"		,"(cTabTemp)","Credt Pis/Cofins"/*cTitle*/,/*Picture*/,  3/*Tamanho*/,/*lPixel*/,{|| R041SIMNAO( (cTabTemp)->GW3_CRDPC ) }/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->VLISSFRE"		,"(cTabTemp)","ISS Doc Frete"/*cTitle*/,/*Picture*/,  nTamValor/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->TPPROVIS"		,"(cTabTemp)","Tipo Provisão"/*cTitle*/,/*Picture*/,  10/*Tamanho*/,/*lPixel*/,/*{|| R041TPPROV( (cTabTemp)->TPPROVIS ) }*/)
	TRCell():New(oSection1,"(cTabTemp)->NRDOCPROV"		,"(cTabTemp)","Doc Provisão"/*cTitle*/,/*Picture*/,  20/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"DtoC((cTabTemp)->DTEMIPROV)"		,"(cTabTemp)","Dt Emis Provisão"/*cTitle*/,/*Picture*/,  nTamData/*Tamanho*/,/*lPixel*/,/*{|| If ( Empty( (cTabTemp)->DTEMIPROV ), '', DtoC(StoD( (cTabTemp)->DTEMIPROV )) ) }*/)
	TRCell():New(oSection1,"(cTabTemp)->SITFINPROV"		,"(cTabTemp)","Sit Fin Provisão"/*cTitle*/,/*Picture*/,  10/*Tamanho*/,/*lPixel*/, {||R041SITPROV((cTabTemp)->TPPROVIS, (cTabTemp)->SITFINPROV) })
	TRCell():New(oSection1,"DtoC((cTabTemp)->DTATUPROV)"		,"(cTabTemp)","Dt Atu Provisão"/*cTitle*/,/*Picture*/,  nTamData/*Tamanho*/,/*lPixel*/,/*{|| If ( Empty( (cTabTemp)->DTATUPROV ), '', DtoC(StoD( (cTabTemp)->DTATUPROV )) ) }*/)
	TRCell():New(oSection1,"(cTabTemp)->SITPREFAT"		,"(cTabTemp)","Sit Pré-fat"/*cTitle*/,/*Picture*/,  10/*Tamanho*/,/*lPixel*/,{|| R041SITPF( (cTabTemp)->SITPREFAT ) })	
	TRCell():New(oSection1,"(cTabTemp)->TPDOCCOB"		,"(cTabTemp)","Tipo Doc Cobrança"/*cTitle*/,/*Picture*/,  10/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)	
	TRCell():New(oSection1,"(cTabTemp)->DOCCOBRAN"		,"(cTabTemp)","Doc Cobrança"/*cTitle*/,/*Picture*/,  20/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"DtoC((cTabTemp)->DTEMICOB)"		,"(cTabTemp)","Dt Emis Cobrança"/*cTitle*/,/*Picture*/,  nTamData/*Tamanho*/,/*lPixel*/,/*{|| If ( Empty( (cTabTemp)->DTEMICOB ), '', DtoC(StoD( (cTabTemp)->DTEMICOB )) ) }*/)
	TRCell():New(oSection1,"(cTabTemp)->SITFINCOB"		,"(cTabTemp)","Sit Financeiro"/*cTitle*/,/*Picture*/, 10/*Tamanho*/,/*lPixel*/, {||R041SITCOB((cTabTemp)->TPDOCCOB, (cTabTemp)->SITFINCOB) })
	TRCell():New(oSection1,"DtoC((cTabTemp)->DTATUCOB)"		,"(cTabTemp)","Dt Atu Cobrança"/*cTitle*/,/*Picture*/,  nTamData/*Tamanho*/,/*lPixel*/,/*{|| If ( Empty( (cTabTemp)->DTATUCOB ), '', DtoC(StoD( (cTabTemp)->DTATUCOB )) ) }*/)
	
	// Campos somente visíveis para personalizar
	oFldHid := TRCell():New(oSection1,"(cTabTemp)->UNINEG"		,"(cTabTemp)","Unidade de Negócio"/*cTitle*/,/*Picture*/,  TamSX3("GW8_UNINEG")[1]/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	oFldHid:lUserEnabled := .F.
	oFldHid := TRCell():New(oSection1,"(cTabTemp)->GW1_REGCOM"	,"(cTabTemp)","Região Comercial"/*cTitle*/,/*Picture*/,  TamSX3("GW1_REGCOM")[1]/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	oFldHid:lUserEnabled := .F. 	
	oFldHid := TRCell():New(oSection1,"(cTabTemp)->REPRES"		,"(cTabTemp)","Representante"/*cTitle*/,/*Picture*/,  TamSX3("GW1_REPRES")[1]/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)	
	oFldHid:lUserEnabled := .F.
	oFldHid := TRCell():New(oSection1,"(cTabTemp)->PESO_CUB"	,"(cTabTemp)","Peso Cubado (kg/m3) Doc Carga"/*cTitle*/,/*Picture*/,  TamSX3("GW8_PESOC")[1]+TamSX3("GW8_PESOC")[2]/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	oFldHid:lUserEnabled := .F.
	oFldHid := TRCell():New(oSection1,"(cTabTemp)->GWN_CDCLFR"	,"(cTabTemp)","Cl Frete Romaneio"/*cTitle*/,/*Picture*/,  TamSX3("GWN_CDCLFR")[1]/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	oFldHid:lUserEnabled := .F.
	oFldHid := TRCell():New(oSection1,"(cTabTemp)->GUB_DSCLFR"	,"(cTabTemp)","Desc Cl Frete"/*cTitle*/,/*Picture*/,  TamSX3("GUB_DSCLFR")[1]/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	oFldHid:lUserEnabled := .F.
	oFldHid := TRCell():New(oSection1,"(cTabTemp)->GWN_CDTPOP"	,"(cTabTemp)","Tp Oper Romaneio"/*cTitle*/,/*Picture*/,  TamSX3("GWN_CDTPOP")[1]/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	oFldHid:lUserEnabled := .F.
	oFldHid := TRCell():New(oSection1,"(cTabTemp)->GV4_DSTPOP"	,"(cTabTemp)","Desc Tp Oper"/*cTitle*/,/*Picture*/,  TamSX3("GV4_DSTPOP")[1]/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	oFldHid:lUserEnabled := .F.
	oFldHid := TRCell():New(oSection1,"(cTabTemp)->CDREMET"		,"(cTabTemp)","Cod Remetente"/*cTitle*/,/*Picture*/, nTamCdEmis /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	oFldHid:lUserEnabled := .F.
	oFldHid := TRCell():New(oSection1,"(cTabTemp)->NMREMET"		,"(cTabTemp)","Nome Remetente"/*cTitle*/,/*Picture*/,  nTamNmEmis/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	oFldHid:lUserEnabled := .F.
	oFldHid := TRCell():New(oSection1,"(cTabTemp)->CIDREMET"	,"(cTabTemp)","Cidade Origem"/*cTitle*/,/*Picture*/,  nTamCid/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	oFldHid:lUserEnabled := .F.
	oFldHid := TRCell():New(oSection1,"(cTabTemp)->ESTREMET"	,"(cTabTemp)","Estado Origem"/*cTitle*/,/*Picture*/,  nTamUF/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	oFldHid:lUserEnabled := .F.
	
Return(oReport)

//---------------------------------------------------------------------------
//Descrição A funcao estatica ReportDef devera ser criada para todos os 
//          relatorios que poderao ser agendados pelo usuario.         
//---------------------------------------------------------------------------
//Parametros³ExpO1: Objeto Report do Relatório
//---------------------------------------------------------------------------
//Uso  GFER041                                                    
//---------------------------------------------------------------------------

Static Function ReportPrint(oReport)
	Local oSection1 	:= oReport:Section(2)
	Local aGCList 	:= {}

	aGCList := oReport:GetGCList()	// Função retorna array com filiais que o usuário tem acesso

	CarregaDados(aGCList)
	
	//----------------------------------------------------------
	//Seta regua de processamento
	//----------------------------------------------------------
	(cTabTemp)->(dbGoTop())
	oReport:SetMeter((cTabTemp)->(LastRec()))

	oSection1:Init()
	
	While !oReport:Cancel() .And. (cTabTemp)->(!Eof())
		
		oSection1:PrintLine()
		(cTabTemp)->(dbSkip())
		
	EndDo

	oSection1:Finish()
Return

//--------------------------------------------------------------------------------------------------------
/*/ {Protheus.doc}  CarregaDados
A funcao estatica CarregaDados Alimentam as tabelas temporárias cTabTemp 
Faz a leitura do Pergunte GFER041
@author helder.santos
@version 1.0
@since 03/03/2014
@return Nil

/*/
//--------------------------------------------------------------------------------------------------------

Static Function CarregaDados(aGCList)
	Local cQuery 	:= ""
	Local cFiltro := ""
	Local cFilGWU := ""
	Local cFilTpC := "" 
	Local cLstFil	:= ""
	Local nCount	:= 0
	Local cAliasIO
	Local lExistCamp := GFXCP12116("GWF","GWF_CDESP") .And. (SuperGetMV("MV_DPSERV", .F., "1") == "1") .And. (FindFunction("GFEA065VFIX") .And. GFEA065VFIX())
	Local oFilUser := GFEFilialPermissaoUsuario():New()

	/* ### PARÂMETROS ###
	2)	Faixa de Data de emissão Notas (Dt Emis De / Dt Emis Até)
	3)	Tipo de doc carga (Informado ou todos (GW1_CDTPDC) Cons. Padr "GV5"
	4)	Selecionar Combo-Box (Ao menos 1 Trecho Pago / Todos Doc Carga) Relacionar com "GWU" - "tabela de trechos" se opção "1"

	####### Tipo de frete (GWF_TPCALC exceto estimativa + todos) ORIGINAL = "1=Normal;2=Compl Valor;3=Compl Imposto;4=Reentrega;5=Devolucao;6=Redespacho;7=Servico;8=Estimativa"
	5) Frete Normal 			(1=Mostrar;2=Não mostrar)
	6) Frete Compl Valor 	(1=Mostrar;2=Não mostrar)
	7) Frete Compl Imposto	(1=Mostrar;2=Não mostrar)
	8) Frete Reentrega		(1=Mostrar;2=Não mostrar)
	9) Frete Devolução		(1=Mostrar;2=Não mostrar)
	10)Frete Redespacho 		(1=Mostrar;2=Não mostrar)
	11)Frete Serviço			(1=Mostrar;2=Não mostrar)
	*/

	// Parâmetros
	//cFiltro += " AND B.GW1_FILIAL	>= '" + MV_PAR01 			+ "' AND B.GW1_FILIAL	<= '" + MV_PAR02 + "'"
	cFiltro += " AND B.GW1_DTEMIS	>='" + DTOS(MV_PAR01) + "' AND B.GW1_DTEMIS	<='" + DTOS(MV_PAR02) + "'"
	// Tipo Doc Carga
	If !Empty(MV_PAR03)
		cFiltro += " AND B.GW1_CDTPDC='" + MV_PAR03 + "'"
	EndIf
	// Trechos --- (Pelo menos 1 trecho pago / Todas os doc carga)
	If MV_PAR04 == 2
		// Indice 1 GWU - GWU_FILIAL+GWU_CDTPDC+GWU_EMISDC+GWU_SERDC+GWU_NRDC+GWU_SEQ
		//INNER: QUANDO HOUVER A NECESSIDADE DE EXISTIR TRECHO PAGO
		// LEFT: QUANDO O TRECHO PAGO FOR OPCIONAL
		cFilGWU += " LEFT JOIN "
		cFilGWU += " (SELECT GWU_FILIAL,GWU_CDTPDC,GWU_EMISDC,GWU_SERDC,GWU_NRDC,MAX(GWU_DTENT) GWU_DTENT,MAX(GWU_SEQ) GWU_SEQ"
		cFilGWU += " FROM " + RetSQLName("GWU")
		cFilGWU += " WHERE GWU_PAGAR = '1' AND D_E_L_E_T_ = ''"
		cFilGWU += " GROUP BY GWU_FILIAL,GWU_CDTPDC,GWU_EMISDC,GWU_SERDC,GWU_NRDC"
		cFilGWU += " ) I ON I.GWU_FILIAL=B.GW1_FILIAL"
		cFilGWU += " AND I.GWU_CDTPDC=B.GW1_CDTPDC"
		cFilGWU += " AND I.GWU_EMISDC=B.GW1_EMISDC"
		cFilGWU += " AND I.GWU_SERDC=B.GW1_SERDC"
		cFilGWU += " AND I.GWU_NRDC=B.GW1_NRDC"
	Else
		cFilGWU += " INNER JOIN "
		cFilGWU += " (SELECT GWU_FILIAL,GWU_CDTPDC,GWU_EMISDC,GWU_SERDC,GWU_NRDC,MAX(GWU_DTENT) GWU_DTENT,MAX(GWU_SEQ) GWU_SEQ"
		cFilGWU += " FROM " + RetSQLName("GWU")
		cFilGWU += " WHERE GWU_PAGAR = '1' AND D_E_L_E_T_ = ''"
		cFilGWU += " GROUP BY GWU_FILIAL,GWU_CDTPDC,GWU_EMISDC,GWU_SERDC,GWU_NRDC "
		cFilGWU += " ) I ON I.GWU_FILIAL=B.GW1_FILIAL"
		cFilGWU += " AND I.GWU_CDTPDC=B.GW1_CDTPDC"
		cFilGWU += " AND I.GWU_EMISDC=B.GW1_EMISDC"
		cFilGWU += " AND I.GWU_SERDC=B.GW1_SERDC"
		cFilGWU += " AND I.GWU_NRDC=B.GW1_NRDC"
	EndIf
	
	// Frete Normal
	If MV_PAR05 == 1
		cFilTpC += "'1'"
	EndIf
	If MV_PAR06 == 1
		If cFilTpC == ""
			cFilTpC += "'2'"
		Else
			cFilTpC += ",'2'"
		EndIf
	EndIf
	If MV_PAR07 == 1
		If cFilTpC == ""
			cFilTpC += "'3'"
		Else
			cFilTpC += ",'3'"
		EndIf
	EndIf
	If MV_PAR08 == 1
		If cFilTpC == ""
			cFilTpC += "'4'"
		Else
			cFilTpC += ",'4'"
		EndIf
	EndIf
	If MV_PAR09 == 1
		If cFilTpC == ""
			cFilTpC += "'5'"
		Else
			cFilTpC += ",'5'"
		EndIf
	EndIf
	If MV_PAR10 == 1
		If cFilTpC == ""
			cFilTpC += "'6'"
		Else
			cFilTpC += ",'6'"
		EndIf
	EndIf
	If MV_PAR11 == 1
		If cFilTpC == ""
			cFilTpC += "'7'"
		Else
			cFilTpC += ",'7'"
		EndIf
	EndIf
	
	If cFilTpC != ""
		//L.GW3_TPDF
		//cFiltro += " AND K.GWF_TPCALC IN (" + cFilTpC + ")"
		cFiltro += " AND (K.GWF_TPCALC IS NULL OR K.GWF_TPCALC IN (" + cFilTpC + "))"
		cFiltro += " AND (L.GW3_TPDF IS NULL OR L.GW3_TPDF IN (" + cFilTpC + "))"
	EndIf
	
	For nCount := 1 To Len(aGCList)
		oFilUser:setAddFilUser(aGCList[nCount])
	Next nCount

	oFilUser:MontaFilUsr()
	cLstFil := oFilUser:getFilSQLIn()
	oFilUser:Destroy()
	
	If !Empty( cLstFil )
		cFiltro += " AND B.GW1_FILIAL IN ("+ cLstFil +")"
	EndIf
	
	If MV_PAR12 == 2 // Somente autônomos
		cFiltro += " AND C.GU3_AUTON='1' "
	ElseIf MV_PAR12 == 3 // Exceto autônomos
		cFiltro += " AND C.GU3_AUTON='2' "
	EndIf
	
	// Parâmetros
	
	// ***OBS: RETIRADO O MÁXIMO POSSÍVEL DE ESPAÇOS EM BRANCO, CASO CONTRÁRIO, OCORRE ERRO DEVIDO AO GRANDE NÚMERO DE CARACTERES	
	cQuery += "SELECT DISTINCT * FROM ("
	cQuery += "SELECT B.GW1_FILIAL FILIAL,"
	cQuery += "A.GW8_UNINEG UNINEG,"
	cQuery += "B.GW1_DTEMIS DATA_NF,"
	cQuery += "B.GW1_CDTPDC TP_NF,"
	cQuery += "B.GW1_CDDEST CDDEST,"
	cQuery += "B.GW1_REPRES REPRES,"
	cQuery += "C.GU3_CDEMIT CDTRANSP,"
	cQuery += "C.GU3_NMEMIT NMTRANSP,"
	cQuery += "B.GW1_EMISDC CDEMISNF,"
	cQuery += "D.GU3_NMEMIT NMEMISNF,"
	cQuery += "J.GU3_NMEMIT NMDEST,"
	cQuery += "COALESCE(E.GU7_NMCID,F.GU7_NMCID) CIDDEST,"
	cQuery += "COALESCE(E.GU7_CDUF,F.GU7_CDUF) ESTDEST,"
	cQuery += "B.GW1_CDREM CDREMET,"
	cQuery += "G.GU3_NMEMIT NMREMET,"
	cQuery += "H.GU7_NMCID CIDREMET,"
	cQuery += "H.GU7_CDUF ESTREMET,"
	cQuery += "B.GW1_SERDC SERIE_NF,"
	cQuery += "B.GW1_NRDC NR_NF,"
	cQuery += "A.GW8_VALOR VLR_NF,"
	cQuery += "A.GW8_PESOR PESO_NF,"
	cQuery += "A.GW8_VOLUME VOLUME_NF,"
	cQuery += "A.GW8_PESOC PESO_CUB,"
	cQuery += "B.GW1_NRROM ROMANEIO,"
	cQuery += "B.GW1_DTSAI DTSAI,"
	cQuery += "I.GWU_DTENT DTENTREG,"
	cQuery += "COALESCE(K.GWF_TPCALC,L.GW3_TPDF) TPFRETE,"
	cQuery += "K.GWM_VLFRET VLFRETRAT,"
	cQuery += "K.GWM_NRDOC NRDOCRAT,"
	cQuery += "K.GWM_VLICMS VLICMSRAT," 
	cQuery += "K.GWF_CRDICM CRDICMS,"
	cQuery += "K.GWM_VLPIS VLPISRAT,"
	cQuery += "K.GWM_VLCOFI VLCOFIRAT,"
	cQuery += "K.GWF_CRDPC CRDPC,"
	cQuery += "K.GWM_VLISS VLISSRAT,"
	cQuery += "(CASE"
	cQuery += " WHEN K.GWJ_NRPF IS NOT NULL THEN 'Pré-Fatura'"
	cQuery += " WHEN K.GXD_NRCALC IS NOT NULL THEN 'Lote Provisão'"
	cQuery += " END) TPPROVIS,"
	cQuery += "COALESCE(K.GWJ_NRPF,K.GXE_CODLOT) NRDOCPROV,"
	cQuery += "COALESCE(K.GWJ_DTIMPL,K.GXE_DTCRIA) DTEMIPROV,"
	cQuery += "COALESCE(K.GWJ_SITFIN,K.GXE_SIT) SITFINPROV,"
	cQuery += "COALESCE(K.GWJ_DTFIN,K.GXE_DTSIT) DTATUPROV,"
	cQuery += "K.GWJ_SIT SITPREFAT,"
	cQuery += "L.GWM_NRDOC NRDOCFRE,"
	cQuery += "L.GWM_VLFRET VLCTRC,"
	cQuery += "L.GW3_DTEMIS,"
	cQuery += "L.GW3_DTENT,"
	cQuery += "L.GW3_SITFIS," 
	cQuery += "L.GW3_DTFIS,"
	cQuery += "L.GW3_CRDICM," 
	cQuery += "L.GW3_CRDPC,"
	cQuery += "L.GWM_VLICMS VLICMSFRE,"
	cQuery += "L.GWM_VLPIS VLPISFRE,"
	cQuery += "L.GWM_VLCOFI VLCOFIFRE,"
	cQuery += "L.GWM_VLISS VLISSFRE,"
	cQuery += "(CASE"
	cQuery += " WHEN L.GW6_NRFAT IS NOT NULL THEN 'Fatura'"
	cQuery += " WHEN M.GWM_NRDOC IS NOT NULL THEN 'Contrato'"
	cQuery += " END) TPDOCCOB,"
	cQuery += "(CASE"
	cQuery += " WHEN L.GW6_NRFAT IS NOT NULL THEN L.GW6_NRFAT"
	cQuery += " WHEN M.GW2_NRCONT IS NOT NULL THEN M.GW2_NRCONT"
	cQuery += " END) DOCCOBRAN,"
	cQuery += "(CASE"
	cQuery += " WHEN L.GW6_DTEMIS IS NOT NULL THEN L.GW6_DTEMIS"
	cQuery += " WHEN M.GW2_DTCRIA IS NOT NULL THEN M.GW2_DTCRIA"
	cQuery += " END) DTEMICOB,"
	cQuery += "(CASE"
	cQuery += " WHEN L.GW6_SITFIN IS NOT NULL THEN L.GW6_SITFIN"
	cQuery += " WHEN M.GW2_SITFIN IS NOT NULL THEN M.GW2_SITFIN"
	cQuery += " END) SITFINCOB,"
	cQuery += "(CASE"
	cQuery += " WHEN L.GW6_DTFIN IS NOT NULL THEN L.GW6_DTFIN"
	cQuery += " WHEN M.GW2_DTFIN IS NOT NULL THEN M.GW2_DTFIN"
	cQuery += " END) DTATUCOB,"
	cQuery += "B.GW1_REGCOM,"
	cQuery += "N.GWN_CDTPOP,"
	cQuery += "N.GWN_CDCLFR,"
	cQuery += "O.GUB_DSCLFR,"
	cQuery += "Q.GV4_DSTPOP"
	cQuery += " FROM " + RetSQLName("GW1") + " B"
	cQuery += " INNER JOIN " + RetSQLName("GU3") + " D ON D.GU3_CDEMIT=B.GW1_EMISDC AND D.D_E_L_E_T_=''"
	cQuery += " INNER JOIN " + RetSQLName("GU3") + " J ON J.GU3_CDEMIT=B.GW1_CDDEST AND J.D_E_L_E_T_=''"
	cQuery += " INNER JOIN " + RetSQLName("GU3") + " G ON G.GU3_CDEMIT=B.GW1_CDREM AND G.D_E_L_E_T_=''"
	cQuery += " INNER JOIN (SELECT GW8_FILIAL,GW8_EMISDC,GW8_CDTPDC,GW8_SERDC,GW8_NRDC,CASE WHEN COUNT(DISTINCT GW8_UNINEG) > 1 THEN '' ELSE MAX(GW8_UNINEG) END GW8_UNINEG,SUM(GW8_VALOR) GW8_VALOR,SUM(GW8_PESOR) GW8_PESOR,SUM(GW8_VOLUME) GW8_VOLUME,SUM(GW8_PESOC) GW8_PESOC"
	cQuery += " FROM " + RetSQLName("GW8")
	cQuery += " WHERE D_E_L_E_T_=''"
	cQuery += " GROUP BY GW8_FILIAL,GW8_EMISDC,GW8_CDTPDC,GW8_SERDC,GW8_NRDC"
	cQuery += ") A ON A.GW8_FILIAL=B.GW1_FILIAL"
	cQuery += " AND A.GW8_EMISDC=B.GW1_EMISDC"
	cQuery += " AND A.GW8_CDTPDC=B.GW1_CDTPDC"
	cQuery += " AND A.GW8_SERDC=B.GW1_SERDC"
	cQuery += " AND A.GW8_NRDC=B.GW1_NRDC"
	cQuery += cFilGWU
	
	// INICIO - VLR DOC FRETE
	cQuery += " LEFT JOIN ("
	cQuery += "SELECT GWM_FILIAL,GWM_CDTPDC,GWM_EMISDC,GWM_SERDC,GWM_NRDOC,GWM_CDTRP,GWM_NRDC,GW6.GW6_NRFAT,GW6.GW6_DTEMIS,GW6.GW6_DTFIN,GW6.GW6_SITFIN," 
	If lExistCamp
		cQuery += "GW3_FILIAL,GW3_CDESP,GW3_EMISDF,GW3_SERDF,GW3_NRDF,
	EndIf
	cQuery += "GW3_TPDF,GW3_DTEMIS,GW3_DTENT,GW3_SITFIS,GW3_DTFIS,GW3_CRDICM,GW3_CRDPC, "
	cQuery += "SUM(GWM_VLFRET)GWM_VLFRET,"
	cQuery += "SUM(GWM_VLICMS)GWM_VLICMS,"
	cQuery += "SUM(GWM_VLPIS) GWM_VLPIS,"
	cQuery += "SUM(GWM_VLCOFI) GWM_VLCOFI,"
	cQuery += "SUM(GWM_VLISS) GWM_VLISS"
	cQuery += " FROM " + RetSQLName("GWM") + " GWM"
	cQuery += " INNER JOIN " + RetSQLName("GW3") + " GW3 ON GW3_FILIAL=GWM_FILIAL"
	cQuery += " AND GW3_CDESP=GWM_CDESP"
	cQuery += " AND GW3_SERDF=GWM_SERDOC"
	cQuery += " AND GW3_NRDF=GWM_NRDOC"
	cQuery += " AND GW3_EMISDF=GWM_CDTRP"
	cQuery += " AND GW3.D_E_L_E_T_=''"
	cQuery += " LEFT JOIN " + RetSQLName("GW6") + " GW6 ON GW6.GW6_FILIAL=GW3.GW3_FILFAT"
	cQuery += " AND GW6.GW6_EMIFAT=GW3.GW3_EMIFAT"
	cQuery += " AND GW6.GW6_SERFAT=GW3.GW3_SERFAT"
	cQuery += " AND GW6.GW6_NRFAT=GW3.GW3_NRFAT"
	cQuery += " AND GW6.GW6_DTEMIS=GW3.GW3_DTEMFA"
	cQuery += " AND GW6.D_E_L_E_T_=''"
	cQuery += " WHERE GWM.D_E_L_E_T_='' AND GWM.GWM_TPDOC='2'"
	cQuery += " GROUP BY GWM_FILIAL,GWM_CDTPDC,GWM_EMISDC,GWM_SERDC,GWM_NRDOC,GWM_CDTRP,GWM_NRDC,GW6.GW6_NRFAT,GW6.GW6_DTEMIS,GW6.GW6_DTFIN,GW6.GW6_SITFIN,"
	If lExistCamp
	cQuery += "GW3_FILIAL,GW3_CDESP,GW3_EMISDF,GW3_SERDF,GW3_NRDF,"
	EndIf
	cQuery += "GW3_TPDF,GW3_DTEMIS,GW3_DTENT,GW3_SITFIS,GW3_DTFIS,GW3_CRDICM,GW3_CRDPC"
	cQuery += ") L ON L.GWM_FILIAL=B.GW1_FILIAL"
	cQuery += " AND L.GWM_CDTPDC=B.GW1_CDTPDC"
	cQuery += " AND L.GWM_EMISDC=B.GW1_EMISDC"
	cQuery += " AND L.GWM_SERDC=B.GW1_SERDC"
	cQuery += " AND L.GWM_NRDC=B.GW1_NRDC"
	// FIM - VLR DOC FRETE

	// INICIO - VLR CALC RATEIO
	cQuery += " LEFT JOIN("
	cQuery += "SELECT GWM_FILIAL,GWM_CDTPDC,GWM_EMISDC,GWM_SERDC,GWM_NRDOC,GWM_CDTRP,GWM_NRDC,GWF_TPCALC,GWF_NRPREF,GWF_CRDICM,GWF_CRDPC,"
	cQuery += "GWJ.GWJ_NRPF,GWJ.GWJ_DTIMPL,GWJ.GWJ_DTFIN,GWJ.GWJ_SITFIN,GWJ_SIT,"
	cQuery += "GXE_CODLOT,GXE_DTCRIA,GXE_SIT,GXE_DTSIT,GXD_NRCALC,"
	IF lExistCamp
		cQuery += "GWF_FILIAL,GWF_CDESP,GWF_EMISDF,GWF_SERDF,GWF_NRDF,GWF_DTEMDF,"
	EndIf
	cQuery += "SUM(GWM_VLFRET) GWM_VLFRET,"
	cQuery += "SUM(GWM_VLICMS) GWM_VLICMS,"
	cQuery += "SUM(GWM_VLPIS) GWM_VLPIS,"
	cQuery += "SUM(GWM_VLCOFI) GWM_VLCOFI,"
	cQuery += "SUM(GWM_VLISS) GWM_VLISS"
	cQuery += " FROM " + RetSQLName("GWM") + " GWM"
	cQuery += " INNER JOIN " + RetSQLName("GWF") + " P ON P.D_E_L_E_T_=''" 
	cQuery += " AND P.GWF_FILIAL=GWM.GWM_FILIAL"
	cQuery += " AND P.GWF_NRCALC=GWM.GWM_NRDOC"
	cQuery += " AND P.GWF_TRANSP=GWM.GWM_CDTRP"
	cQuery += " LEFT JOIN " + RetSQLName("GWJ") + " GWJ ON GWJ.D_E_L_E_T_=''"
	cQuery += " AND GWJ.GWJ_FILIAL=P.GWF_FILPRE"
	cQuery += " AND GWJ.GWJ_NRPF=P.GWF_NRPREF"
	// PROVISÃO
	cQuery += " LEFT JOIN " + RetSQLName("GXD") + " GXD ON GXD.D_E_L_E_T_=''"
	cQuery += " AND GXD.GXD_FILIAL=P.GWF_FILIAL" 
	cQuery += " AND GXD.GXD_NRCALC=P.GWF_NRCALC"
	cQuery += " LEFT JOIN " + RetSQLName("GXE") + " GXE ON GXE.D_E_L_E_T_=''"
	cQuery += " AND GXE.GXE_FILIAL=GXD.GXD_FILIAL" 
	cQuery += " AND GXE.GXE_CODLOT=GXD.GXD_CODLOT"
	// PROVISÃO
	cQuery += " WHERE GWM.D_E_L_E_T_='' AND GWM.GWM_TPDOC='1'"
	cQuery += " GROUP BY GWM_FILIAL,GWM_CDTPDC,GWM_EMISDC,GWM_SERDC,GWM_NRDOC,GWM_CDTRP,GWM_NRDC,GWF_TPCALC,GWF_NRPREF,GWF_CRDICM,GWF_CRDPC,"
	cQuery += " GWJ.GWJ_NRPF,GWJ.GWJ_DTIMPL,GWJ.GWJ_DTFIN,GWJ.GWJ_SITFIN,GWJ_SIT,"
	cQuery += " GXE_CODLOT,GXE_DTCRIA,GXE_SIT,GXE_DTSIT,GXD_NRCALC"
	If lExistCamp
		cQuery += ",GWF_FILIAL,GWF_CDESP,GWF_EMISDF,GWF_SERDF,GWF_NRDF,GWF_DTEMDF"
	EndIf
	cQuery += ")K ON K.GWM_FILIAL=B.GW1_FILIAL"
	cQuery += " AND K.GWM_CDTPDC=B.GW1_CDTPDC"
	cQuery += " AND K.GWM_EMISDC=B.GW1_EMISDC"
	cQuery += " AND K.GWM_SERDC=B.GW1_SERDC"
	cQuery += " AND K.GWM_NRDC=B.GW1_NRDC"
	cQuery += " AND (L.GWM_CDTRP=K.GWM_CDTRP OR L.GWM_CDTRP IS NULL)"
	If lExistCamp //Utiliza novo indice entre GWF e GW3
		cQuery += " AND((L.GW3_FILIAL=K.GWF_FILIAL"
		cQuery += " AND L.GW3_CDESP=K.GWF_CDESP"
		cQuery += " AND L.GW3_EMISDF=K.GWF_EMISDF"
		cQuery += " AND L.GW3_SERDF=K.GWF_SERDF"
		cQuery += " AND L.GW3_NRDF=K.GWF_NRDF"
		cQuery += " AND L.GW3_DTEMIS=K.GWF_DTEMDF) OR L.GW3_TPDF IS NULL)"
	Else //Modo antigo
		cQuery += " AND (L.GW3_TPDF=K.GWF_TPCALC OR L.GW3_TPDF IS NULL)"
	EndIf
	
	// FIM - VLR CALC RATEIO
	
	// INICIO - COBRANÇA
	cQuery += " LEFT JOIN ("
	cQuery += " SELECT GWM_FILIAL,GWM_CDTPDC,GWM_EMISDC,GWM_SERDC,GWM_NRDC,GWM_NRDOC,GW2_NRCONT,GW2_DTCRIA,GW2_SITFIN,GW2_DTFIN"
	cQuery += " FROM " + RetSQLName("GWM") + " GWM"
	cQuery += " LEFT JOIN " + RetSQLName("GW2") + " GW2 ON GW2.D_E_L_E_T_=''"
	cQuery += " AND GW2_FILIAL=GWM_FILIAL"
	cQuery += " AND GW2_NRCONT=GWM_NRDOC"// GW2_NRCONT=8caracteres e GWM_NRDOC=16caracteres 
	cQuery += " WHERE GWM.D_E_L_E_T_='' AND GWM.GWM_TPDOC='3'"
	cQuery += " GROUP BY GWM_FILIAL,GWM_CDTPDC,GWM_EMISDC,GWM_SERDC,GWM_NRDC,GWM_NRDOC,GW2_NRCONT,GW2_DTCRIA,GW2_SITFIN,GW2_DTFIN"
	cQuery += ") M ON M.GWM_FILIAL=B.GW1_FILIAL"
	cQuery += " AND M.GWM_CDTPDC=B.GW1_CDTPDC"
	cQuery += " AND M.GWM_EMISDC=B.GW1_EMISDC"
	cQuery += " AND M.GWM_SERDC=B.GW1_SERDC"
	cQuery += " AND M.GWM_NRDC=B.GW1_NRDC"
	// FIM - COBRANÇA
	
	cQuery += " LEFT JOIN " + RetSQLName("GU7") + " E ON E.GU7_NRCID=B.GW1_ENTNRC AND E.D_E_L_E_T_=''"
	cQuery += " LEFT JOIN " + RetSQLName("GU7") + " F ON F.GU7_NRCID=J.GU3_NRCID AND F.D_E_L_E_T_=''"
	cQuery += " LEFT JOIN " + RetSQLName("GU7") + " H ON H.GU7_NRCID=G.GU3_NRCID AND F.D_E_L_E_T_=''"
	cQuery += " LEFT JOIN " + RetSQLName("GU3") + " C ON C.GU3_CDEMIT=COALESCE(K.GWM_CDTRP, L.GWM_CDTRP) AND C.D_E_L_E_T_=''"
	cQuery += " LEFT JOIN " + RetSQLName("GWN") + " N ON N.GWN_FILIAL=B.GW1_FILIAL AND N.GWN_NRROM=B.GW1_NRROM AND N.D_E_L_E_T_=''"
	cQuery += " LEFT JOIN " + RetSQLName("GUB") + " O ON O.GUB_CDCLFR=N.GWN_CDCLFR AND O.D_E_L_E_T_=''"
	cQuery += " LEFT JOIN " + RetSQLName("GV4") + " Q ON Q.GV4_CDTPOP=N.GWN_CDTPOP AND Q.D_E_L_E_T_=''"
	cQuery += " WHERE B.D_E_L_E_T_='' "+ cFiltro
	
	cQuery += " UNION ALL"
	
	cQuery += " SELECT B.GW1_FILIAL FILIAL,"
	cQuery += "A.GW8_UNINEG UNINEG,"
	cQuery += "B.GW1_DTEMIS DATA_NF,"
	cQuery += "B.GW1_CDTPDC TP_NF,"
	cQuery += "B.GW1_CDDEST CDDEST,"
	cQuery += "B.GW1_REPRES REPRES,"
	cQuery += "C.GU3_CDEMIT CDTRANSP,"
	cQuery += "C.GU3_NMEMIT NMTRANSP,"
	cQuery += "B.GW1_EMISDC CDEMISNF,"
	cQuery += "D.GU3_NMEMIT NMEMISNF,"
	cQuery += "J.GU3_NMEMIT NMDEST,"
	cQuery += "COALESCE(E.GU7_NMCID, F.GU7_NMCID) CIDDEST,"
	cQuery += "COALESCE(E.GU7_CDUF, F.GU7_CDUF) ESTDEST,"
	cQuery += "B.GW1_CDREM CDREMET,"
	cQuery += "G.GU3_NMEMIT NMREMET,"
	cQuery += "H.GU7_NMCID CIDREMET,"
	cQuery += "H.GU7_CDUF ESTREMET,"
	cQuery += "B.GW1_SERDC SERIE_NF,"
	cQuery += "B.GW1_NRDC NR_NF,"
	cQuery += "A.GW8_VALOR VLR_NF,"
	cQuery += "A.GW8_PESOR PESO_NF,"
	cQuery += "A.GW8_VOLUME VOLUME_NF,"
	cQuery += "A.GW8_PESOC PESO_CUB,"
	cQuery += "B.GW1_NRROM ROMANEIO,"
	cQuery += "B.GW1_DTSAI DTSAI,"
	cQuery += "I.GWU_DTENT DTENTREG,"
	cQuery += "COALESCE(K.GWF_TPCALC, L.GW3_TPDF) TPFRETE,"
	cQuery += "K.GWM_VLFRET VLFRETRAT,"
	cQuery += "K.GWM_NRDOC NRDOCRAT,"
	cQuery += "K.GWM_VLICMS VLICMSRAT," 
	cQuery += "K.GWF_CRDICM CRDICMS,"
	cQuery += "K.GWM_VLPIS VLPISRAT,"
	cQuery += "K.GWM_VLCOFI VLCOFIRAT,"
	cQuery += "K.GWF_CRDPC CRDPC,"
	cQuery += "K.GWM_VLISS VLISSRAT,"
	cQuery += "(CASE"
	cQuery += " WHEN K.GWJ_NRPF IS NOT NULL THEN 'Pré-Fatura'"
	cQuery += " WHEN K.GXD_NRCALC IS NOT NULL THEN 'Lote Provisão'"
	cQuery += " END) TPPROVIS,"
	cQuery += "COALESCE(K.GWJ_NRPF,K.GXE_CODLOT) NRDOCPROV,"
	cQuery += "COALESCE(K.GWJ_DTIMPL,K.GXE_DTCRIA) DTEMIPROV,"
	cQuery += "COALESCE(K.GWJ_SITFIN,K.GXE_SIT) SITFINPROV,"
	cQuery += "COALESCE(K.GWJ_DTFIN,K.GXE_DTSIT) DTATUPROV,"
	cQuery += "K.GWJ_SIT SITPREFAT,"
	cQuery += "L.GWM_NRDOC NRDOCFRE,"
	cQuery += "L.GWM_VLFRET VLCTRC,"
	cQuery += "L.GW3_DTEMIS,"
	cQuery += "L.GW3_DTENT,"
	cQuery += "L.GW3_SITFIS," 
	cQuery += "L.GW3_DTFIS,"
	cQuery += "L.GW3_CRDICM," 
	cQuery += "L.GW3_CRDPC,"
	cQuery += "L.GWM_VLICMS VLICMSFRE,"
	cQuery += "L.GWM_VLPIS VLPISFRE,"
	cQuery += "L.GWM_VLCOFI VLCOFIFRE,"
	cQuery += "L.GWM_VLISS VLISSFRE,"
	cQuery += "(CASE"
	cQuery += " WHEN L.GW6_NRFAT IS NOT NULL THEN 'Fatura'"
	cQuery += " WHEN M.GWM_NRDOC IS NOT NULL THEN 'Contrato'"
	cQuery += " END) TPDOCCOB,"
	cQuery += "(CASE"
	cQuery += " WHEN L.GW6_NRFAT IS NOT NULL THEN L.GW6_NRFAT"
	cQuery += " WHEN M.GW2_NRCONT IS NOT NULL THEN M.GW2_NRCONT"
	cQuery += " END) DOCCOBRAN,"
	cQuery += "(CASE"
	cQuery += " WHEN L.GW6_DTEMIS IS NOT NULL THEN L.GW6_DTEMIS"
	cQuery += " WHEN M.GW2_DTCRIA IS NOT NULL THEN M.GW2_DTCRIA"
	cQuery += " END) DTEMICOB,"
	cQuery += "(CASE"
	cQuery += " WHEN L.GW6_SITFIN IS NOT NULL THEN L.GW6_SITFIN"
	cQuery += " WHEN M.GW2_SITFIN IS NOT NULL THEN M.GW2_SITFIN"
	cQuery += " END) SITFINCOB,"
	cQuery += "(CASE"
	cQuery += " WHEN L.GW6_DTFIN IS NOT NULL THEN L.GW6_DTFIN"
	cQuery += " WHEN M.GW2_DTFIN IS NOT NULL THEN M.GW2_DTFIN"
	cQuery += " END) DTATUCOB,"
	cQuery += "B.GW1_REGCOM,"
	cQuery += "N.GWN_CDTPOP,"
	cQuery += "N.GWN_CDCLFR,"
	cQuery += "O.GUB_DSCLFR,"
	cQuery += "Q.GV4_DSTPOP"
	cQuery += " FROM " + RetSQLName("GW1") + " B"
	cQuery += " INNER JOIN " + RetSQLName("GU3") + " D ON D.GU3_CDEMIT=B.GW1_EMISDC AND D.D_E_L_E_T_=''"
	cQuery += " INNER JOIN " + RetSQLName("GU3") + " J ON J.GU3_CDEMIT=B.GW1_CDDEST AND J.D_E_L_E_T_=''"
	cQuery += " INNER JOIN " + RetSQLName("GU3") + " G ON G.GU3_CDEMIT=B.GW1_CDREM AND G.D_E_L_E_T_=''"
	cQuery += " INNER JOIN (SELECT GW8_FILIAL,GW8_EMISDC,GW8_CDTPDC,GW8_SERDC,GW8_NRDC, CASE WHEN COUNT(DISTINCT GW8_UNINEG) > 1 THEN '' ELSE MAX(GW8_UNINEG) END GW8_UNINEG,SUM(GW8_VALOR) GW8_VALOR,SUM(GW8_PESOR) GW8_PESOR,SUM(GW8_VOLUME) GW8_VOLUME,SUM(GW8_PESOC) GW8_PESOC"
	cQuery += " FROM " + RetSQLName("GW8")
	cQuery += " WHERE D_E_L_E_T_=''"
	cQuery += " GROUP BY GW8_FILIAL,GW8_EMISDC,GW8_CDTPDC,GW8_SERDC,GW8_NRDC"
	cQuery += ") A ON A.GW8_FILIAL=B.GW1_FILIAL"
	cQuery += " AND A.GW8_EMISDC=B.GW1_EMISDC"
	cQuery += " AND A.GW8_CDTPDC=B.GW1_CDTPDC"
	cQuery += " AND A.GW8_SERDC=B.GW1_SERDC"
	cQuery += " AND A.GW8_NRDC=B.GW1_NRDC"
	cQuery += cFilGWU
	
	// INICIO - VLR CALC RATEIO
	cQuery += " LEFT JOIN("
	cQuery += "SELECT GWM_FILIAL,GWM_CDTPDC,GWM_EMISDC,GWM_SERDC,GWM_NRDOC,GWM_CDTRP,GWM_NRDC,GWF_TPCALC,GWF_NRPREF,GWF_CRDICM,GWF_CRDPC," 
	cQuery += "GWJ.GWJ_NRPF,GWJ.GWJ_DTIMPL,GWJ.GWJ_DTFIN,GWJ.GWJ_SITFIN,GWJ_SIT,"
	cQuery += "GXE_CODLOT,GXE_DTCRIA,GXE_SIT,GXE_DTSIT,GXD_NRCALC,"
	If lExistCamp
		cQuery += "GWF_FILIAL,GWF_CDESP,GWF_EMISDF,GWF_SERDF,GWF_NRDF,GWF_DTEMDF,"
	EndIf
	cQuery += "SUM(GWM_VLFRET) GWM_VLFRET,"
	cQuery += "SUM(GWM_VLICMS) GWM_VLICMS,"
	cQuery += "SUM(GWM_VLPIS) GWM_VLPIS,"
	cQuery += "SUM(GWM_VLCOFI) GWM_VLCOFI,"
	cQuery += "SUM(GWM_VLISS) GWM_VLISS"
	cQuery += " FROM " + RetSQLName("GWM") + " GWM"
	cQuery += " INNER JOIN " + RetSQLName("GWF") + " P ON P.D_E_L_E_T_=''" 
	cQuery += " AND P.GWF_FILIAL=GWM.GWM_FILIAL"
	cQuery += " AND P.GWF_NRCALC=GWM.GWM_NRDOC"
	cQuery += " AND P.GWF_TRANSP=GWM.GWM_CDTRP"
	cQuery += " LEFT JOIN " + RetSQLName("GWJ") + " GWJ ON GWJ.D_E_L_E_T_=''"
	cQuery += " AND GWJ.GWJ_FILIAL=P.GWF_FILPRE"
	cQuery += " AND GWJ.GWJ_NRPF=P.GWF_NRPREF"
	// PROVISÃO
	cQuery += " LEFT JOIN " + RetSQLName("GXD") + " GXD ON GXD.D_E_L_E_T_=''"
	cQuery += " AND GXD.GXD_FILIAL=P.GWF_FILIAL" 
	cQuery += " AND GXD.GXD_NRCALC=P.GWF_NRCALC"
	cQuery += " LEFT JOIN " + RetSQLName("GXE") + " GXE ON GXE.D_E_L_E_T_=''"
	cQuery += " AND GXE.GXE_FILIAL=GXD.GXD_FILIAL" 
	cQuery += " AND GXE.GXE_CODLOT=GXD.GXD_CODLOT"
	// PROVISÃO
	cQuery += " WHERE GWM.D_E_L_E_T_='' AND GWM.GWM_TPDOC='1'"
	cQuery += " GROUP BY GWM_FILIAL, GWM_CDTPDC,GWM_EMISDC,GWM_SERDC,GWM_NRDOC,GWM_CDTRP,GWM_NRDC,GWF_TPCALC,GWF_NRPREF,GWF_CRDICM,GWF_CRDPC,"
	cQuery += "GWJ.GWJ_NRPF,GWJ.GWJ_DTIMPL,GWJ.GWJ_DTFIN,GWJ.GWJ_SITFIN,GWJ_SIT,"
	cQuery += "GXE_CODLOT,GXE_DTCRIA,GXE_SIT,GXE_DTSIT,GXD_NRCALC"
	If lExistCamp
		cQuery += ",GWF_FILIAL,GWF_CDESP,GWF_EMISDF,GWF_SERDF,GWF_NRDF,GWF_DTEMDF"
	EndIf
	cQuery += ") K ON K.GWM_FILIAL=B.GW1_FILIAL"
	cQuery += " AND K.GWM_CDTPDC=B.GW1_CDTPDC"
	cQuery += " AND K.GWM_EMISDC=B.GW1_EMISDC"
	cQuery += " AND K.GWM_SERDC=B.GW1_SERDC"
	cQuery += " AND K.GWM_NRDC=B.GW1_NRDC"
	// FIM - VLR CALC RATEIO
	
	// INICIO - VLR DOC FRETE
	cQuery += " LEFT JOIN ("
	cQuery += "SELECT GWM_FILIAL,GWM_CDTPDC,GWM_EMISDC,GWM_SERDC,GWM_NRDOC,GWM_CDTRP,GWM_NRDC,GW6.GW6_NRFAT,GW6.GW6_DTEMIS,GW6.GW6_DTFIN,GW6.GW6_SITFIN, "
	IF lExistCamp
		cQuery += "GW3_FILIAL,GW3_CDESP,GW3_EMISDF,GW3_SERDF,GW3_NRDF,"
	EndIf
	cQuery += "GW3_TPDF,GW3_DTEMIS,GW3_DTENT,GW3_SITFIS,GW3_DTFIS,GW3_CRDICM,GW3_CRDPC, "
	cQuery += "SUM(GWM_VLFRET) GWM_VLFRET,"
	cQuery += "SUM(GWM_VLICMS) GWM_VLICMS,"
	cQuery += "SUM(GWM_VLPIS) GWM_VLPIS,"
	cQuery += "SUM(GWM_VLCOFI) GWM_VLCOFI,"
	cQuery += "SUM(GWM_VLISS) GWM_VLISS"
	cQuery += " FROM " + RetSQLName("GWM") + " GWM"
	cQuery += " INNER JOIN " + RetSQLName("GW3") + " GW3 ON GW3_FILIAL=GWM_FILIAL"
	cQuery += " AND GW3_CDESP=GWM_CDESP"
	cQuery += " AND GW3_SERDF=GWM_SERDOC"
	cQuery += " AND GW3_NRDF=GWM_NRDOC"
	cQuery += " AND GW3_EMISDF=GWM_CDTRP"
	cQuery += " AND GW3.D_E_L_E_T_=''"
	cQuery += " LEFT JOIN " + RetSQLName("GW6") + " GW6 ON GW6.GW6_FILIAL=GW3.GW3_FILFAT"
	cQuery += " AND GW6.GW6_EMIFAT=GW3.GW3_EMIFAT"
	cQuery += " AND GW6.GW6_SERFAT=GW3.GW3_SERFAT"
	cQuery += " AND GW6.GW6_NRFAT=GW3.GW3_NRFAT"
	cQuery += " AND GW6.GW6_DTEMIS=GW3.GW3_DTEMFA"
	cQuery += " AND GW6.D_E_L_E_T_=''"
	cQuery += " WHERE GWM.D_E_L_E_T_='' AND GWM.GWM_TPDOC='2'"
	cQuery += " GROUP BY GWM_FILIAL,GWM_CDTPDC,GWM_EMISDC,GWM_SERDC,GWM_NRDOC,GWM_CDTRP,GWM_NRDC,GW6.GW6_NRFAT,GW6.GW6_DTEMIS,GW6.GW6_DTFIN,GW6.GW6_SITFIN,"
	If lExistCamp
	cQuery += "GW3_FILIAL,GW3_CDESP,GW3_EMISDF,GW3_SERDF,GW3_NRDF,"
	EndIf
	cQuery += "GW3_TPDF, GW3_DTEMIS,GW3_DTENT,GW3_SITFIS,GW3_DTFIS,GW3_CRDICM,GW3_CRDPC"
	cQuery += ") L ON L.GWM_FILIAL=B.GW1_FILIAL"
	cQuery += " AND L.GWM_CDTPDC=B.GW1_CDTPDC"
	cQuery += " AND L.GWM_EMISDC=B.GW1_EMISDC"
	cQuery += " AND L.GWM_SERDC=B.GW1_SERDC"
	cQuery += " AND L.GWM_NRDC=B.GW1_NRDC"
	cQuery += " AND (L.GWM_CDTRP=K.GWM_CDTRP OR K.GWM_CDTRP IS NULL)"
	If lExistCamp //Utiliza novo indice entre GWF e GW3
		cQuery += " AND L.GW3_FILIAL=K.GWF_FILIAL"
		cQuery += " AND L.GW3_CDESP=K.GWF_CDESP"
		cQuery += " AND L.GW3_EMISDF=K.GWF_EMISDF"
		cQuery += " AND L.GW3_SERDF=K.GWF_SERDF"
		cQuery += " AND L.GW3_NRDF=K.GWF_NRDF"
		cQuery += " AND L.GW3_DTEMIS=K.GWF_DTEMDF"
	Else //Modo antigo
		cQuery += " AND (L.GW3_TPDF=K.GWF_TPCALC OR K.GWF_TPCALC IS NULL)"
	EndIf

	// FIM - VLR DOC FRETE
	
	// INICIO - COBRANÇA
	cQuery += " LEFT JOIN("
	cQuery += " SELECT GWM_FILIAL,GWM_CDTPDC,GWM_EMISDC,GWM_SERDC,GWM_NRDC,GWM_NRDOC,GW2_NRCONT,GW2_DTCRIA,GW2_SITFIN,GW2_DTFIN"
	cQuery += " FROM " + RetSQLName("GWM") + " GWM"
	cQuery += " LEFT JOIN " + RetSQLName("GW2") + " GW2 ON GW2.D_E_L_E_T_=''"
	cQuery += " AND GW2_FILIAL=GWM_FILIAL"
	cQuery += " AND GW2_NRCONT=GWM_NRDOC"//GW2_NRCONT=8caracteres e GWM_NRDOC=16caracteres 
	cQuery += " WHERE GWM.D_E_L_E_T_='' AND GWM.GWM_TPDOC='3'"
	cQuery += " GROUP BY GWM_FILIAL,GWM_CDTPDC,GWM_EMISDC,GWM_SERDC,GWM_NRDC,GWM_NRDOC,GW2_NRCONT,GW2_DTCRIA,GW2_SITFIN,GW2_DTFIN"
	cQuery += ")M ON M.GWM_FILIAL=B.GW1_FILIAL"
	cQuery += " AND M.GWM_CDTPDC=B.GW1_CDTPDC"
	cQuery += " AND M.GWM_EMISDC=B.GW1_EMISDC"
	cQuery += " AND M.GWM_SERDC=B.GW1_SERDC"
	cQuery += " AND M.GWM_NRDC=B.GW1_NRDC"
	// FIM - COBRANÇA
	
	cQuery += " LEFT JOIN " + RetSQLName("GU7") + " E ON E.GU7_NRCID=B.GW1_ENTNRC AND E.D_E_L_E_T_=''"
	cQuery += " LEFT JOIN " + RetSQLName("GU7") + " F ON F.GU7_NRCID=J.GU3_NRCID AND F.D_E_L_E_T_=''"
	cQuery += " LEFT JOIN " + RetSQLName("GU7") + " H ON H.GU7_NRCID=G.GU3_NRCID AND F.D_E_L_E_T_=''"
	cQuery += " LEFT JOIN " + RetSQLName("GU3") + " C ON C.GU3_CDEMIT=COALESCE(K.GWM_CDTRP,L.GWM_CDTRP) AND C.D_E_L_E_T_=''"
	cQuery += " LEFT JOIN " + RetSQLName("GWN") + " N ON N.GWN_FILIAL=B.GW1_FILIAL AND N.GWN_NRROM=B.GW1_NRROM AND N.D_E_L_E_T_=''"
	cQuery += " LEFT JOIN " + RetSQLName("GUB") + " O ON O.GUB_CDCLFR=N.GWN_CDCLFR AND O.D_E_L_E_T_=''"
	cQuery += " LEFT JOIN " + RetSQLName("GV4") + " Q ON Q.GV4_CDTPOP=N.GWN_CDTPOP AND Q.D_E_L_E_T_=''"
	
	cQuery += " WHERE B.D_E_L_E_T_='' "+ cFiltro
	cQuery += ") A "
	cQuery += "ORDER BY FILIAL,SERIE_NF,DATA_NF,TP_NF,CDEMISNF"	
	
	cTabTemp 	:= GetNextAlias()
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cTabTemp, .F., .T.)
	
	// Converte DATA AAAAMMDD para DDMMAAAA 
	TCSetField(cTabTemp, 'DATA_NF', 'D')
	TCSetField(cTabTemp, 'DTSAI', 'D')
	TCSetField(cTabTemp, 'DTENTREG', 'D')
	TCSetField(cTabTemp, 'GW3_DTEMIS', 'D')
	TCSetField(cTabTemp, 'GW3_DTENT', 'D')
	TCSetField(cTabTemp, 'GW3_DTFIS', 'D')
	TCSetField(cTabTemp, 'DTEMIPROV', 'D')
	TCSetField(cTabTemp, 'DTATUPROV', 'D')
	TCSetField(cTabTemp, 'DTEMICOB', 'D')
	TCSetField(cTabTemp, 'DTATUCOB', 'D')
	
	dbSelectArea( (cTabTemp) )
	(cTabTemp)->( dbGoTop() )
Return


Static Function R041TPFRE( TpFrete )
	Local cRet := "";

	DO CASE
		CASE TpFrete = '1'
			cRet := 'Normal'
		CASE TpFrete = '2'
			cRet := 'Complementar Valor'
		CASE TpFrete = '3'	
			cRet := 'Complementar Imposto'
		CASE TpFrete = '4'	
			cRet := 'Reentrega'
		CASE TpFrete = '5'	
			cRet := 'Devolução'
		CASE TpFrete = '6'	
			cRet := 'Redespacho'
		CASE TpFrete = '7'
			cRet := 'Serviço'
		CASE TpFrete = '8'
			cRet := 'Estimativa'
	ENDCASE

Return cRet

Static Function R041SITPF( cSitPF )
	Local cRet := "";

	DO CASE
		CASE cSitPF = '1'
			cRet := 'Pendente'
		CASE cSitPF = '2'
			cRet := 'Enviada'
		CASE cSitPF = '3'	
			cRet := 'Confirmada'
		CASE cSitPF = '4'	
			cRet := 'Cancelada'
	ENDCASE

Return cRet

Static Function R041SIMNAO( cResult )
	Local cRet := "";

	DO CASE
		CASE cResult = '1'
			cRet := 'Sim'
		CASE cResult = '2'
			cRet := 'Não'
	ENDCASE

Return cRet

Static Function R041SITPROV(cTpProvis, cSitFinProv)
	Local cRet 		:= ''
	Local cCampo 	:= ''
	
	If !Empty(cSitFinProv)
		cCampo	:= If(AllTrim(cTpProvis) == "Pré-Fatura", "GWJ_SITFIN", "GXE_SIT")
		cRet 	:= GFEFldInfo(cCampo,cSitFinProv,2)
	EndIf	
Return cRet

Static Function R041SITCOB(cTpCob, cSitFinCob)
	Local cRet 		:= ''
	Local cCampo 	:= ''
	
	If !Empty(cSitFinCob)
		cCampo	:= If(AllTrim(cTpCob) == "Fatura", "GW6_SITFIN", "GW2_SITFIN")
		cRet 	:= GFEFldInfo(cCampo,cSitFinCob,2)
	EndIf	
Return cRet