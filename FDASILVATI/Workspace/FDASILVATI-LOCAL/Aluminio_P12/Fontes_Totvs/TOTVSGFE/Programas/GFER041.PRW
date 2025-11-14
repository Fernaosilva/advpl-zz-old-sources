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
	TRCell():New(oSection1,"(cTabTemp)->DATA_NF"	,"(cTabTemp)","Dt Nota Fiscal"/*cTitle*/,/*Picture*/, nTamData/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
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
	TRCell():New(oSection1,"(cTabTemp)->DTSAI"		,"(cTabTemp)","Data de Saída"/*cTitle*/,/*Picture*/,  nTamData/*Tamanho*/,/*lPixel*/,/*{|| If ( Empty( (cTabTemp)->DTSAI ), '', DtoC(StoD( (cTabTemp)->DTSAI )) ) }*/)
	TRCell():New(oSection1,"(cTabTemp)->DTENTREG"	,"(cTabTemp)","Data de Entrega"/*cTitle*/,/*Picture*/, nTamData/*Tamanho*/,/*lPixel*/,/*{|| If ( Empty( (cTabTemp)->DTENTREG ), '', DtoC(StoD( (cTabTemp)->DTENTREG )) ) }*/)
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
	TRCell():New(oSection1,"(cTabTemp)->GW3_DTEMIS"		,"(cTabTemp)","Dt Emis Doc Frete"/*cTitle*/,/*Picture*/, nTamData/*Tamanho*/,/*lPixel*/,/*{|| If ( Empty( (cTabTemp)->GW3_DTEMIS ), '', DtoC(StoD( (cTabTemp)->GW3_DTEMIS )) ) }*/)
	TRCell():New(oSection1,"(cTabTemp)->GW3_DTENT"		,"(cTabTemp)","Dt Entrada Doc Frete"/*cTitle*/,/*Picture*/,  nTamData/*Tamanho*/,/*lPixel*/,/*{|| If ( Empty( (cTabTemp)->GW3_DTENT ), '', DtoC(StoD( (cTabTemp)->GW3_DTENT )) ) }*/)
	TRCell():New(oSection1,"(cTabTemp)->GW3_SITFIS"		,"(cTabTemp)","Sit Fis Doc Frete"/*cTitle*/,/*Picture*/,  20/*Tamanho*/,/*lPixel*/,{|| If(!Empty((cTabTemp)->GW3_SITFIS),GFEFldInfo("GW3_SITFIS",(cTabTemp)->GW3_SITFIS,2),) })
	TRCell():New(oSection1,"(cTabTemp)->GW3_DTFIS"		,"(cTabTemp)","Dt Atu Doc Frete"/*cTitle*/,/*Picture*/,  nTamData/*Tamanho*/,/*lPixel*/,/*{|| If ( Empty( (cTabTemp)->GW3_DTFIS ), '', DtoC(StoD( (cTabTemp)->GW3_DTFIS )) ) }*/)
	TRCell():New(oSection1,"(cTabTemp)->VLICMSFRE"		,"(cTabTemp)","ICMS Doc Frete"/*cTitle*/,/*Picture*/,  nTamValor/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->GW3_CRDICM"		,"(cTabTemp)","Cred ICMS"/*cTitle*/,/*Picture*/,  10/*Tamanho*/,/*lPixel*/,{|| R041SIMNAO( (cTabTemp)->GW3_CRDICM ) }/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->VLPISFRE"		,"(cTabTemp)","Pis Doc Frete"/*cTitle*/,/*Picture*/,  nTamValor/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->VLCOFIFRE"		,"(cTabTemp)","Cofins Doc Frete"/*cTitle*/,/*Picture*/,  nTamValor/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->GW3_CRDPC"		,"(cTabTemp)","Credt Pis/Cofins"/*cTitle*/,/*Picture*/,  3/*Tamanho*/,/*lPixel*/,{|| R041SIMNAO( (cTabTemp)->GW3_CRDPC ) }/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->VLISSFRE"		,"(cTabTemp)","ISS Doc Frete"/*cTitle*/,/*Picture*/,  nTamValor/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->TPPROVIS"		,"(cTabTemp)","Tipo Provisão"/*cTitle*/,/*Picture*/,  10/*Tamanho*/,/*lPixel*/,/*{|| R041TPPROV( (cTabTemp)->TPPROVIS ) }*/)
	TRCell():New(oSection1,"(cTabTemp)->NRDOCPROV"		,"(cTabTemp)","Doc Provisão"/*cTitle*/,/*Picture*/,  20/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->DTEMIPROV"		,"(cTabTemp)","Dt Emis Provisão"/*cTitle*/,/*Picture*/,  nTamData/*Tamanho*/,/*lPixel*/,/*{|| If ( Empty( (cTabTemp)->DTEMIPROV ), '', DtoC(StoD( (cTabTemp)->DTEMIPROV )) ) }*/)
	TRCell():New(oSection1,"(cTabTemp)->SITFINPROV"		,"(cTabTemp)","Sit Fin Provisão"/*cTitle*/,/*Picture*/,  10/*Tamanho*/,/*lPixel*/, {||R041SITPROV((cTabTemp)->TPPROVIS, (cTabTemp)->SITFINPROV) })
	TRCell():New(oSection1,"(cTabTemp)->DTATUPROV"		,"(cTabTemp)","Dt Atu Provisão"/*cTitle*/,/*Picture*/,  nTamData/*Tamanho*/,/*lPixel*/,/*{|| If ( Empty( (cTabTemp)->DTATUPROV ), '', DtoC(StoD( (cTabTemp)->DTATUPROV )) ) }*/)
	TRCell():New(oSection1,"(cTabTemp)->SITPREFAT"		,"(cTabTemp)","Sit Pré-fat"/*cTitle*/,/*Picture*/,  10/*Tamanho*/,/*lPixel*/,{|| R041SITPF( (cTabTemp)->SITPREFAT ) })	
	TRCell():New(oSection1,"(cTabTemp)->TPDOCCOB"		,"(cTabTemp)","Tipo Doc Cobrança"/*cTitle*/,/*Picture*/,  10/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)	
	TRCell():New(oSection1,"(cTabTemp)->DOCCOBRAN"		,"(cTabTemp)","Doc Cobrança"/*cTitle*/,/*Picture*/,  20/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"(cTabTemp)->DTEMICOB"		,"(cTabTemp)","Dt Emis Cobrança"/*cTitle*/,/*Picture*/,  nTamData/*Tamanho*/,/*lPixel*/,/*{|| If ( Empty( (cTabTemp)->DTEMICOB ), '', DtoC(StoD( (cTabTemp)->DTEMICOB )) ) }*/)
	TRCell():New(oSection1,"(cTabTemp)->SITFINCOB"		,"(cTabTemp)","Sit Financeiro"/*cTitle*/,/*Picture*/, 10/*Tamanho*/,/*lPixel*/, {||R041SITCOB((cTabTemp)->TPDOCCOB, (cTabTemp)->SITFINCOB) })
	TRCell():New(oSection1,"(cTabTemp)->DTATUCOB"		,"(cTabTemp)","Dt Atu Cobrança"/*cTitle*/,/*Picture*/,  nTamData/*Tamanho*/,/*lPixel*/,/*{|| If ( Empty( (cTabTemp)->DTATUCOB ), '', DtoC(StoD( (cTabTemp)->DTATUCOB )) ) }*/)
	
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
	Local lExistCamp := GWF->(FieldPos("GWF_CDESP")) > 0 .And. GWF->(FieldPos("GWF_EMISDF")) > 0 .And. GWF->(FieldPos("GWF_SERDF")) > 0 .And. GWF->(FieldPos("GWF_NRDF")) > 0 .And. GWF->(FieldPos("GWF_DTEMDF")) > 0 .And. (FindFunction("GFEA065VFIX") .And. GFEA065VFIX())
	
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
	//cFiltro += " AND GW1.GW1_FILIAL	>= '" + MV_PAR01 			+ "' AND GW1.GW1_FILIAL	<= '" + MV_PAR02 + "'"
	cFiltro += " AND GW1.GW1_DTEMIS	>= '" + DTOS(MV_PAR01) 	+ "' AND GW1.GW1_DTEMIS 	<= '" + DTOS(MV_PAR02) + "'"
	// Tipo Doc Carga
	If !Empty(MV_PAR03)
		cFiltro += " AND GW1.GW1_CDTPDC	= '" + MV_PAR03 + "'"
	EndIf
	// Trechos --- (Pelo menos 1 trecho pago / Todas os doc carga)
	If MV_PAR04 == 2
		// Indice 1 GWU - GWU_FILIAL+GWU_CDTPDC+GWU_EMISDC+GWU_SERDC+GWU_NRDC+GWU_SEQ
		//INNER: QUANDO HOUVER A NECESSIDADE DE EXISTIR TRECHO PAGO
		// LEFT: QUANDO O TRECHO PAGO FOR OPCIONAL
		cFilGWU += " LEFT JOIN "
		cFilGWU += " (SELECT 	GWU_FILIAL, GWU_CDTPDC, GWU_EMISDC, GWU_SERDC, GWU_NRDC, MAX(GWU_DTENT) GWU_DTENT, MAX(GWU_SEQ) GWU_SEQ"
		cFilGWU += "   FROM " + RetSQLName("GWU")
		cFilGWU += "  WHERE GWU_PAGAR = '1' AND D_E_L_E_T_ = ''"
		cFilGWU += "	GROUP BY GWU_FILIAL, GWU_CDTPDC, GWU_EMISDC, GWU_SERDC, GWU_NRDC"
		cFilGWU += " ) GWU ON GWU.GWU_FILIAL = GW1.GW1_FILIAL"
		cFilGWU += " AND GWU.GWU_CDTPDC = GW1.GW1_CDTPDC"
		cFilGWU += " AND GWU.GWU_EMISDC = GW1.GW1_EMISDC"
		cFilGWU += " AND GWU.GWU_SERDC  = GW1.GW1_SERDC"
		cFilGWU += " AND GWU.GWU_NRDC   = GW1.GW1_NRDC"
	Else
		cFilGWU += " INNER JOIN "
		cFilGWU += " (SELECT 	GWU_FILIAL, GWU_CDTPDC, GWU_EMISDC, GWU_SERDC, GWU_NRDC, MAX(GWU_DTENT) GWU_DTENT, MAX(GWU_SEQ) GWU_SEQ"
		cFilGWU += "   FROM " + RetSQLName("GWU")
		cFilGWU += "  WHERE GWU_PAGAR = '1' AND D_E_L_E_T_ = ''"
		cFilGWU += "	GROUP BY GWU_FILIAL, GWU_CDTPDC, GWU_EMISDC, GWU_SERDC, GWU_NRDC "
		cFilGWU += " ) GWU ON GWU.GWU_FILIAL = GW1.GW1_FILIAL"
		cFilGWU += " AND GWU.GWU_CDTPDC = GW1.GW1_CDTPDC"
		cFilGWU += " AND GWU.GWU_EMISDC = GW1.GW1_EMISDC"
		cFilGWU += " AND GWU.GWU_SERDC  = GW1.GW1_SERDC"
		cFilGWU += " AND GWU.GWU_NRDC   = GW1.GW1_NRDC"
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
		//VLDF.GW3_TPDF
		//cFiltro += " AND VLCR.GWF_TPCALC IN (" + cFilTpC + ")"
		cFiltro += " AND (VLCR.GWF_TPCALC IS NULL OR VLCR.GWF_TPCALC IN (" + cFilTpC + "))"
		cFiltro += " AND (VLDF.GW3_TPDF IS NULL OR VLDF.GW3_TPDF IN (" + cFilTpC + "))"
	EndIf	
	
	For nCount := 1 To Len(aGCList)
		If cLstFil == ""
			cLstFil := "'"+ aGCList[nCount] +"'"
		Else
			cLstFil += ",'"+ aGCList[nCount] +"'"
		EndIf
	Next nCount
	
	If !Empty( cLstFil )
		cFiltro += " AND GW1.GW1_FILIAL IN ("+ cLstFil +")"
	EndIf
	
	If MV_PAR12 == 2 // Somente autônomos
		cFiltro += " AND GU3TR.GU3_AUTON = '1' "
	ElseIf MV_PAR12 == 3 // Exceto autônomos
		cFiltro += " AND GU3TR.GU3_AUTON = '2' "
	EndIf
	
	// Parâmetros
	
	// ***OBS: RETIRADO O MÁXIMO POSSÍVEL DE ESPAÇOS EM BRANCO, CASO CONTRÁRIO, OCORRE ERRO DEVIDO AO GRANDE NÚMERO DE CARACTERES	
	cQuery += "SELECT DISTINCT * FROM ("
	cQuery += " SELECT GW1.GW1_FILIAL FILIAL,"
	cQuery += " GW8.GW8_UNINEG UNINEG,"
	cQuery += " GW1.GW1_DTEMIS DATA_NF,"
	cQuery += " GW1.GW1_CDTPDC TP_NF,"
	cQuery += " GW1.GW1_CDDEST CDDEST,"
	cQuery += " GW1.GW1_REPRES REPRES,"
	cQuery += " GU3TR.GU3_CDEMIT CDTRANSP,"
	cQuery += " GU3TR.GU3_NMEMIT NMTRANSP,"	
	cQuery += " GW1.GW1_EMISDC CDEMISNF,"
	cQuery += " GU3EM.GU3_NMEMIT NMEMISNF,"
	cQuery += " GU3DE.GU3_NMEMIT NMDEST,"
	cQuery += " COALESCE(GU7NF.GU7_NMCID,GU7DE.GU7_NMCID) CIDDEST,"
	cQuery += " COALESCE(GU7NF.GU7_CDUF,GU7DE.GU7_CDUF) ESTDEST,"	
	cQuery += " GW1.GW1_CDREM CDREMET,"
	cQuery += " GU3RE.GU3_NMEMIT NMREMET,"
	cQuery += " GU7RE.GU7_NMCID	CIDREMET,"
	cQuery += " GU7RE.GU7_CDUF ESTREMET,"
	cQuery += " GW1.GW1_SERDC SERIE_NF,"
	cQuery += " GW1.GW1_NRDC NR_NF,"
	cQuery += " GW8.GW8_VALOR VLR_NF,"
	cQuery += " GW8.GW8_PESOR PESO_NF,"
	cQuery += " GW8.GW8_VOLUME VOLUME_NF,"
	cQuery += " GW8.GW8_PESOC PESO_CUB,"
	cQuery += " GW1.GW1_NRROM ROMANEIO,"
	cQuery += " GW1.GW1_DTSAI DTSAI,"
	cQuery += " GWU.GWU_DTENT DTENTREG,"
	cQuery += " COALESCE(VLCR.GWF_TPCALC,VLDF.GW3_TPDF) TPFRETE,"	
	cQuery += " VLCR.GWM_VLFRET VLFRETRAT,"
	cQuery += " VLCR.GWM_NRDOC NRDOCRAT,"
	cQuery += " VLCR.GWM_VLICMS	VLICMSRAT," 
	cQuery += " VLCR.GWF_CRDICM	CRDICMS,"
	cQuery += " VLCR.GWM_VLPIS VLPISRAT,"
	cQuery += " VLCR.GWM_VLCOFI	VLCOFIRAT,"
	cQuery += " VLCR.GWF_CRDPC CRDPC,"	
	cQuery += " VLCR.GWM_VLISS VLISSRAT,"
	cQuery += " (CASE"
	cQuery += " WHEN VLCR.GWJ_NRPF IS NOT NULL THEN 'Pré-Fatura'"
	cQuery += " WHEN VLCR.GXD_NRCALC IS NOT NULL THEN 'Lote Provisão'"
	cQuery += " END) TPPROVIS,"
	cQuery += " COALESCE(VLCR.GWJ_NRPF,VLCR.GXE_CODLOT) NRDOCPROV,"
	cQuery += " COALESCE(VLCR.GWJ_DTIMPL,VLCR.GXE_DTCRIA) DTEMIPROV,"
	cQuery += " COALESCE(VLCR.GWJ_SITFIN,VLCR.GXE_SIT) SITFINPROV,"
	cQuery += " COALESCE(VLCR.GWJ_DTFIN,VLCR.GXE_DTSIT) DTATUPROV,"
	cQuery += " VLCR.GWJ_SIT SITPREFAT,"
	cQuery += " VLDF.GWM_NRDOC NRDOCFRE,"
	cQuery += " VLDF.GWM_VLFRET	VLCTRC,"
	cQuery += " VLDF.GW3_DTEMIS,"
	cQuery += " VLDF.GW3_DTENT,"
	cQuery += " VLDF.GW3_SITFIS," 
	cQuery += " VLDF.GW3_DTFIS,"
	cQuery += " VLDF.GW3_CRDICM," 
	cQuery += " VLDF.GW3_CRDPC,"
	cQuery += " VLDF.GWM_VLICMS	VLICMSFRE,"
	cQuery += " VLDF.GWM_VLPIS VLPISFRE,"
	cQuery += " VLDF.GWM_VLCOFI	VLCOFIFRE,"
	cQuery += " VLDF.GWM_VLISS VLISSFRE,"
	cQuery += " (CASE"
	cQuery += " WHEN VLDF.GW6_NRFAT IS NOT NULL THEN 'Fatura' "
	cQuery += " WHEN COB.GWM_NRDOC IS NOT NULL THEN 'Contrato' "
	cQuery += " END) TPDOCCOB,"
	cQuery += " (CASE"
	cQuery += " WHEN VLDF.GW6_NRFAT	IS NOT NULL THEN VLDF.GW6_NRFAT "
	cQuery += " WHEN COB.GW2_NRCONT	IS NOT NULL THEN COB.GW2_NRCONT "
	cQuery += " END) DOCCOBRAN,"
	cQuery += " (CASE"
	cQuery += " WHEN VLDF.GW6_DTEMIS IS NOT NULL THEN VLDF.GW6_DTEMIS "
	cQuery += " WHEN COB.GW2_DTCRIA	IS NOT NULL THEN COB.GW2_DTCRIA "
	cQuery += " END) DTEMICOB,"
	cQuery += " (CASE"
	cQuery += " WHEN VLDF.GW6_SITFIN IS NOT NULL THEN VLDF.GW6_SITFIN "
	cQuery += " WHEN COB.GW2_SITFIN	IS NOT NULL THEN COB.GW2_SITFIN "
	cQuery += " END) SITFINCOB,"
	cQuery += " (CASE"
	cQuery += " WHEN VLDF.GW6_DTFIN	IS NOT NULL THEN VLDF.GW6_DTFIN"
	cQuery += " WHEN COB.GW2_DTFIN IS NOT NULL THEN COB.GW2_DTFIN"
	cQuery += " END) DTATUCOB,"
	cQuery += " GW1.GW1_REGCOM,"
	cQuery += " GWN.GWN_CDTPOP,"
	cQuery += " GWN.GWN_CDCLFR,"
	cQuery += " GUB.GUB_DSCLFR,"
	cQuery += " GV4.GV4_DSTPOP"
	cQuery += "	FROM " + RetSQLName("GW1") + " GW1"
	cQuery += "  INNER JOIN " + RetSQLName("GU3") + " GU3EM ON GU3EM.GU3_CDEMIT = GW1.GW1_EMISDC AND GU3EM.D_E_L_E_T_ = ''"
	cQuery += "  INNER JOIN " + RetSQLName("GU3") + " GU3DE ON GU3DE.GU3_CDEMIT = GW1.GW1_CDDEST AND GU3DE.D_E_L_E_T_ = ''"
	cQuery += "  INNER JOIN " + RetSQLName("GU3") + " GU3RE ON GU3RE.GU3_CDEMIT = GW1.GW1_CDREM  AND GU3RE.D_E_L_E_T_ = ''"
	cQuery += "  INNER JOIN (SELECT GW8_FILIAL,GW8_EMISDC,GW8_CDTPDC,GW8_SERDC,GW8_NRDC, CASE WHEN COUNT(DISTINCT GW8_UNINEG) > 1 THEN '' ELSE MAX(GW8_UNINEG) END GW8_UNINEG, SUM(GW8_VALOR) GW8_VALOR, SUM(GW8_PESOR) GW8_PESOR, SUM(GW8_VOLUME) GW8_VOLUME, SUM(GW8_PESOC) GW8_PESOC"
	cQuery += "	 FROM " + RetSQLName("GW8")
	cQuery += "	WHERE D_E_L_E_T_=''"
	cQuery += "	GROUP BY GW8_FILIAL,GW8_EMISDC,GW8_CDTPDC,GW8_SERDC,GW8_NRDC"
	cQuery += "	) GW8 ON GW8.GW8_FILIAL=GW1.GW1_FILIAL"
	cQuery += " AND GW8.GW8_EMISDC=GW1.GW1_EMISDC"
	cQuery += " AND GW8.GW8_CDTPDC=GW1.GW1_CDTPDC"
	cQuery += " AND GW8.GW8_SERDC=GW1.GW1_SERDC"
	cQuery += " AND GW8.GW8_NRDC=GW1.GW1_NRDC"
	cQuery += cFilGWU
	
	// INICIO - VLR DOC FRETE
	cQuery += " LEFT JOIN ("
	cQuery += " SELECT GWM_FILIAL,GWM_CDTPDC,GWM_EMISDC,GWM_SERDC,GWM_NRDOC,GWM_CDTRP,GWM_NRDC,GW6.GW6_NRFAT,GW6.GW6_DTEMIS,GW6.GW6_DTFIN,GW6.GW6_SITFIN," 
    If lExistCamp
	   cQuery += " GW3_FILIAL,GW3_CDESP,GW3_EMISDF,GW3_SERDF,GW3_NRDF,"
	EndIf
	cQuery += " GW3_TPDF,GW3_DTEMIS,GW3_DTENT,GW3_SITFIS,GW3_DTFIS,GW3_CRDICM,GW3_CRDPC, "
	cQuery += " SUM(GWM_VLFRET)GWM_VLFRET,"
	cQuery += " SUM(GWM_VLICMS)GWM_VLICMS,"
	cQuery += " SUM(GWM_VLPIS) GWM_VLPIS,"
	cQuery += " SUM(GWM_VLCOFI) GWM_VLCOFI,"
	cQuery += " SUM(GWM_VLISS) GWM_VLISS"
	cQuery += "  FROM " + RetSQLName("GWM") + " GWM"
	cQuery += " INNER JOIN " + RetSQLName("GW3") + " GW3 ON GW3_FILIAL=GWM_FILIAL"
	cQuery += "	AND GW3_CDESP=GWM_CDESP"
	cQuery += "	AND GW3_SERDF=GWM_SERDOC"
	cQuery += "	AND GW3_NRDF=GWM_NRDOC"
	cQuery += "	AND GW3_EMISDF=GWM_CDTRP"
	cQuery += "	AND GW3.D_E_L_E_T_ = ''"
	cQuery += "  LEFT JOIN " + RetSQLName("GW6") + " GW6 ON GW6.GW6_FILIAL=GW3.GW3_FILFAT"
	cQuery += "	AND GW6.GW6_EMIFAT=GW3.GW3_EMIFAT"
	cQuery += "	AND GW6.GW6_SERFAT=GW3.GW3_SERFAT"
	cQuery += "	AND GW6.GW6_NRFAT=GW3.GW3_NRFAT"
	cQuery += "	AND GW6.GW6_DTEMIS=GW3.GW3_DTEMFA"
	cQuery += "	AND GW6.D_E_L_E_T_=''"
	cQuery += " WHERE GWM.D_E_L_E_T_='' AND GWM.GWM_TPDOC='2'"
	cQuery += " GROUP BY GWM_FILIAL,GWM_CDTPDC,GWM_EMISDC,GWM_SERDC,GWM_NRDOC,GWM_CDTRP,GWM_NRDC,GW6.GW6_NRFAT,GW6.GW6_DTEMIS,GW6.GW6_DTFIN,GW6.GW6_SITFIN,"
	If lExistCamp
	   cQuery += " GW3_FILIAL,GW3_CDESP,GW3_EMISDF,GW3_SERDF,GW3_NRDF,"
	EndIf       
	cQuery += "	GW3_TPDF,GW3_DTEMIS,GW3_DTENT,GW3_SITFIS,GW3_DTFIS,GW3_CRDICM,GW3_CRDPC"
	cQuery += ") VLDF ON VLDF.GWM_FILIAL=GW1.GW1_FILIAL"
	cQuery += " AND VLDF.GWM_CDTPDC=GW1.GW1_CDTPDC"
	cQuery += " AND VLDF.GWM_EMISDC=GW1.GW1_EMISDC"
	cQuery += " AND VLDF.GWM_SERDC=GW1.GW1_SERDC"
	cQuery += " AND VLDF.GWM_NRDC=GW1.GW1_NRDC"
	// FIM - VLR DOC FRETE

	// INICIO - VLR CALC RATEIO
	cQuery += " LEFT JOIN("
	cQuery += " SELECT GWM_FILIAL,GWM_CDTPDC,GWM_EMISDC,GWM_SERDC,GWM_NRDOC,GWM_CDTRP,GWM_NRDC,GWF_TPCALC,GWF_NRPREF,GWF_CRDICM,GWF_CRDPC,"  
	cQuery += " GWJ.GWJ_NRPF,GWJ.GWJ_DTIMPL,GWJ.GWJ_DTFIN,GWJ.GWJ_SITFIN,GWJ_SIT,"
	cQuery += " GXE_CODLOT,GXE_DTCRIA,GXE_SIT,GXE_DTSIT,GXD_NRCALC,"
	IF lExistCamp
	   cQuery += " GWF_FILIAL,GWF_CDESP,GWF_EMISDF,GWF_SERDF,GWF_NRDF,GWF_DTEMDF,"
	EndIf
	cQuery += " SUM(GWM_VLFRET)	GWM_VLFRET,"
	cQuery += " SUM(GWM_VLICMS)	GWM_VLICMS,"
	cQuery += " SUM(GWM_VLPIS) GWM_VLPIS,"
	cQuery += " SUM(GWM_VLCOFI) GWM_VLCOFI,"
	cQuery += " SUM(GWM_VLISS) GWM_VLISS"
	cQuery += "  FROM " + RetSQLName("GWM") + " GWM"
	cQuery += " INNER JOIN " + RetSQLName("GWF") + " GWF ON GWF.D_E_L_E_T_=''" 
	cQuery += "  AND GWF.GWF_FILIAL=GWM.GWM_FILIAL"
	cQuery += "  AND GWF.GWF_NRCALC=GWM.GWM_NRDOC"
	cQuery += "  AND GWF.GWF_TRANSP=GWM.GWM_CDTRP"
	cQuery += "  LEFT JOIN " + RetSQLName("GWJ") + " GWJ ON GWJ.D_E_L_E_T_=''"
	cQuery += "  AND GWJ.GWJ_FILIAL=GWF.GWF_FILPRE"
	cQuery += "  AND GWJ.GWJ_NRPF=GWF.GWF_NRPREF"
	// PROVISÃO
	cQuery += " LEFT JOIN " + RetSQLName("GXD") + " GXD ON GXD.D_E_L_E_T_=''"
	cQuery += "  AND GXD.GXD_FILIAL=GWF.GWF_FILIAL" 
	cQuery += "  AND GXD.GXD_NRCALC=GWF.GWF_NRCALC"
	cQuery += " LEFT JOIN " + RetSQLName("GXE") + " GXE ON GXE.D_E_L_E_T_=''"
	cQuery += "  AND GXE.GXE_FILIAL=GXD.GXD_FILIAL" 
	cQuery += "  AND GXE.GXE_CODLOT=GXD.GXD_CODLOT"
	// PROVISÃO
	cQuery += " WHERE GWM.D_E_L_E_T_='' AND GWM.GWM_TPDOC='1'"
	cQuery += " GROUP BY GWM_FILIAL,GWM_CDTPDC,GWM_EMISDC,GWM_SERDC,GWM_NRDOC,GWM_CDTRP,GWM_NRDC,GWF_TPCALC,GWF_NRPREF,GWF_CRDICM,GWF_CRDPC,"
	cQuery += "	GWJ.GWJ_NRPF,GWJ.GWJ_DTIMPL,GWJ.GWJ_DTFIN,GWJ.GWJ_SITFIN,GWJ_SIT,"
	cQuery += "	GXE_CODLOT,GXE_DTCRIA,GXE_SIT,GXE_DTSIT,GXD_NRCALC"
    If lExistCamp
	   cQuery += ",GWF_FILIAL,GWF_CDESP,GWF_EMISDF,GWF_SERDF,GWF_NRDF,GWF_DTEMDF"
	EndIf
	cQuery += ")VLCR ON VLCR.GWM_FILIAL=GW1.GW1_FILIAL"
	cQuery += " AND VLCR.GWM_CDTPDC=GW1.GW1_CDTPDC"
	cQuery += " AND VLCR.GWM_EMISDC=GW1.GW1_EMISDC"
	cQuery += " AND VLCR.GWM_SERDC=GW1.GW1_SERDC"
	cQuery += " AND VLCR.GWM_NRDC=GW1.GW1_NRDC"
	cQuery += " AND (VLDF.GWM_CDTRP=VLCR.GWM_CDTRP OR VLDF.GWM_CDTRP IS NULL)"
	If lExistCamp //Utiliza novo indice entre GWF e GW3
		cQuery += " AND((VLDF.GW3_FILIAL=VLCR.GWF_FILIAL"
		cQuery += " AND VLDF.GW3_CDESP=VLCR.GWF_CDESP"
		cQuery += " AND VLDF.GW3_EMISDF=VLCR.GWF_EMISDF"
		cQuery += " AND VLDF.GW3_SERDF=VLCR.GWF_SERDF"
		cQuery += " AND VLDF.GW3_NRDF=VLCR.GWF_NRDF"
		cQuery += " AND VLDF.GW3_DTEMIS=VLCR.GWF_DTEMDF) OR VLDF.GW3_TPDF IS NULL)"
	Else //Modo antigo
		cQuery += " AND (VLDF.GW3_TPDF=VLCR.GWF_TPCALC OR VLDF.GW3_TPDF IS NULL)"
	EndIf
	
	// FIM - VLR CALC RATEIO
	
	// INICIO - COBRANÇA
	cQuery += " LEFT JOIN ("
	cQuery += " SELECT GWM_FILIAL,GWM_CDTPDC,GWM_EMISDC,GWM_SERDC,GWM_NRDC,GWM_NRDOC,GW2_NRCONT,GW2_DTCRIA,GW2_SITFIN,GW2_DTFIN"
	cQuery += "	FROM " + RetSQLName("GWM") + " GWM"
	cQuery += "	LEFT JOIN " + RetSQLName("GW2") + " GW2 ON GW2.D_E_L_E_T_=''"
	cQuery += "	AND GW2_FILIAL=GWM_FILIAL"
	cQuery += "	AND GW2_NRCONT=GWM_NRDOC"	//	GW2_NRCONT=8caracteres e GWM_NRDOC=16caracteres 
	cQuery += " WHERE GWM.D_E_L_E_T_='' AND GWM.GWM_TPDOC='3'"
	cQuery += " GROUP BY GWM_FILIAL,GWM_CDTPDC,GWM_EMISDC,GWM_SERDC,GWM_NRDC,GWM_NRDOC,GW2_NRCONT,GW2_DTCRIA,GW2_SITFIN,GW2_DTFIN"	
	cQuery += ") COB ON COB.GWM_FILIAL=GW1.GW1_FILIAL"
	cQuery += " AND COB.GWM_CDTPDC=GW1.GW1_CDTPDC"
	cQuery += " AND COB.GWM_EMISDC=GW1.GW1_EMISDC"
	cQuery += " AND COB.GWM_SERDC=GW1.GW1_SERDC"
	cQuery += " AND COB.GWM_NRDC=GW1.GW1_NRDC"
	// FIM - COBRANÇA
	
	cQuery += " LEFT JOIN " + RetSQLName("GU7") + " GU7NF ON GU7NF.GU7_NRCID=GW1.GW1_ENTNRC AND GU7NF.D_E_L_E_T_=''"
	cQuery += " LEFT JOIN " + RetSQLName("GU7") + " GU7DE ON GU7DE.GU7_NRCID=GU3DE.GU3_NRCID AND GU7DE.D_E_L_E_T_=''"
	cQuery += " LEFT JOIN " + RetSQLName("GU7") + " GU7RE ON GU7RE.GU7_NRCID=GU3RE.GU3_NRCID AND GU7DE.D_E_L_E_T_=''"
	cQuery += " LEFT JOIN " + RetSQLName("GU3") + " GU3TR ON GU3TR.GU3_CDEMIT=COALESCE(VLCR.GWM_CDTRP, VLDF.GWM_CDTRP) AND GU3TR.D_E_L_E_T_=''"
	cQuery += " LEFT JOIN " + RetSQLName("GWN") + " GWN ON GWN.GWN_FILIAL=GW1.GW1_FILIAL AND GWN.GWN_NRROM=GW1.GW1_NRROM AND GWN.D_E_L_E_T_=''"
	cQuery += " LEFT JOIN " + RetSQLName("GUB") + " GUB ON GUB.GUB_CDCLFR=GWN.GWN_CDCLFR AND GUB.D_E_L_E_T_=''"
	cQuery += " LEFT JOIN " + RetSQLName("GV4") + " GV4	ON GV4.GV4_CDTPOP=GWN.GWN_CDTPOP AND GV4.D_E_L_E_T_=''"
	cQuery += " WHERE GW1.D_E_L_E_T_='' "+ cFiltro
	
	cQuery += " UNION ALL"
	
	cQuery += " SELECT GW1.GW1_FILIAL FILIAL,"
	cQuery += " GW8.GW8_UNINEG UNINEG,"
	cQuery += " GW1.GW1_DTEMIS DATA_NF,"
	cQuery += " GW1.GW1_CDTPDC TP_NF,"
	cQuery += " GW1.GW1_CDDEST CDDEST,"
	cQuery += " GW1.GW1_REPRES REPRES,"
	cQuery += " GU3TR.GU3_CDEMIT CDTRANSP,"
	cQuery += " GU3TR.GU3_NMEMIT NMTRANSP,"	
	cQuery += " GW1.GW1_EMISDC CDEMISNF,"
	cQuery += " GU3EM.GU3_NMEMIT NMEMISNF,"
	cQuery += " GU3DE.GU3_NMEMIT NMDEST,"
	cQuery += " COALESCE(GU7NF.GU7_NMCID, GU7DE.GU7_NMCID) CIDDEST,"
	cQuery += " COALESCE(GU7NF.GU7_CDUF, GU7DE.GU7_CDUF) ESTDEST,"	
	cQuery += " GW1.GW1_CDREM CDREMET,"
	cQuery += " GU3RE.GU3_NMEMIT NMREMET,"
	cQuery += " GU7RE.GU7_NMCID	CIDREMET,"
	cQuery += " GU7RE.GU7_CDUF ESTREMET,"
	cQuery += " GW1.GW1_SERDC SERIE_NF,"
	cQuery += " GW1.GW1_NRDC NR_NF,"
	cQuery += " GW8.GW8_VALOR VLR_NF,"
	cQuery += " GW8.GW8_PESOR PESO_NF,"
	cQuery += " GW8.GW8_VOLUME VOLUME_NF,"
	cQuery += " GW8.GW8_PESOC PESO_CUB,"
	cQuery += " GW1.GW1_NRROM ROMANEIO,"
	cQuery += " GW1.GW1_DTSAI DTSAI,"
	cQuery += " GWU.GWU_DTENT DTENTREG,"
	cQuery += " COALESCE(VLCR.GWF_TPCALC, VLDF.GW3_TPDF) TPFRETE,"
	cQuery += " VLCR.GWM_VLFRET VLFRETRAT,"
	cQuery += " VLCR.GWM_NRDOC NRDOCRAT,"
	cQuery += " VLCR.GWM_VLICMS	VLICMSRAT," 
	cQuery += " VLCR.GWF_CRDICM	CRDICMS,"
	cQuery += " VLCR.GWM_VLPIS VLPISRAT,"
	cQuery += " VLCR.GWM_VLCOFI	VLCOFIRAT,"
	cQuery += " VLCR.GWF_CRDPC CRDPC,"
	cQuery += " VLCR.GWM_VLISS VLISSRAT,"
	cQuery += " (CASE"
	cQuery += " WHEN VLCR.GWJ_NRPF IS NOT NULL THEN 'Pré-Fatura'"
	cQuery += " WHEN VLCR.GXD_NRCALC IS NOT NULL THEN 'Lote Provisão'"
	cQuery += " END) TPPROVIS,"
	cQuery += " COALESCE(VLCR.GWJ_NRPF, VLCR.GXE_CODLOT) NRDOCPROV,"
	cQuery += " COALESCE(VLCR.GWJ_DTIMPL, VLCR.GXE_DTCRIA) DTEMIPROV,"
	cQuery += " COALESCE(VLCR.GWJ_SITFIN, VLCR.GXE_SIT) SITFINPROV,"
	cQuery += " COALESCE(VLCR.GWJ_DTFIN, VLCR.GXE_DTSIT) DTATUPROV,"
	cQuery += " VLCR.GWJ_SIT SITPREFAT,"
	cQuery += " VLDF.GWM_NRDOC NRDOCFRE,"
	cQuery += " VLDF.GWM_VLFRET	VLCTRC,"
	cQuery += " VLDF.GW3_DTEMIS,"
	cQuery += " VLDF.GW3_DTENT,"
	cQuery += " VLDF.GW3_SITFIS," 
	cQuery += " VLDF.GW3_DTFIS,"
	cQuery += " VLDF.GW3_CRDICM," 
	cQuery += " VLDF.GW3_CRDPC,"
	cQuery += " VLDF.GWM_VLICMS	VLICMSFRE,"
	cQuery += " VLDF.GWM_VLPIS VLPISFRE,"
	cQuery += " VLDF.GWM_VLCOFI	VLCOFIFRE,"
	cQuery += " VLDF.GWM_VLISS VLISSFRE,"
	cQuery += " (CASE"
	cQuery += " WHEN VLDF.GW6_NRFAT IS NOT NULL THEN 'Fatura' "
	cQuery += " WHEN COB.GWM_NRDOC IS NOT NULL THEN 'Contrato' "
	cQuery += " END) TPDOCCOB,"
	cQuery += " (CASE"
	cQuery += " WHEN VLDF.GW6_NRFAT	IS NOT NULL THEN VLDF.GW6_NRFAT "
	cQuery += " WHEN COB.GW2_NRCONT	IS NOT NULL THEN COB.GW2_NRCONT "
	cQuery += " END) DOCCOBRAN,"
	cQuery += " (CASE"
	cQuery += " WHEN VLDF.GW6_DTEMIS IS NOT NULL THEN VLDF.GW6_DTEMIS "
	cQuery += " WHEN COB.GW2_DTCRIA	IS NOT NULL THEN COB.GW2_DTCRIA "
	cQuery += " END) DTEMICOB,"
	cQuery += " (CASE"
	cQuery += " WHEN VLDF.GW6_SITFIN IS NOT NULL THEN VLDF.GW6_SITFIN "
	cQuery += " WHEN COB.GW2_SITFIN	IS NOT NULL THEN COB.GW2_SITFIN "
	cQuery += " END) SITFINCOB,"
	cQuery += " (CASE"
	cQuery += " WHEN VLDF.GW6_DTFIN	IS NOT NULL THEN VLDF.GW6_DTFIN"
	cQuery += " WHEN COB.GW2_DTFIN	IS NOT NULL THEN COB.GW2_DTFIN"
	cQuery += " END) DTATUCOB,"
	cQuery += " GW1.GW1_REGCOM,"
	cQuery += " GWN.GWN_CDTPOP,"
	cQuery += " GWN.GWN_CDCLFR,"
	cQuery += " GUB.GUB_DSCLFR,"
	cQuery += " GV4.GV4_DSTPOP"
	cQuery += "	FROM " + RetSQLName("GW1") + " GW1"
	cQuery += "  INNER JOIN " + RetSQLName("GU3") + " GU3EM ON GU3EM.GU3_CDEMIT=GW1.GW1_EMISDC AND GU3EM.D_E_L_E_T_=''"
	cQuery += "  INNER JOIN " + RetSQLName("GU3") + " GU3DE ON GU3DE.GU3_CDEMIT=GW1.GW1_CDDEST AND GU3DE.D_E_L_E_T_=''"
	cQuery += "  INNER JOIN " + RetSQLName("GU3") + " GU3RE ON GU3RE.GU3_CDEMIT=GW1.GW1_CDREM  AND GU3RE.D_E_L_E_T_=''"
	cQuery += "  INNER JOIN (SELECT GW8_FILIAL,GW8_EMISDC,GW8_CDTPDC,GW8_SERDC,GW8_NRDC, CASE WHEN COUNT(DISTINCT GW8_UNINEG) > 1 THEN '' ELSE MAX(GW8_UNINEG) END GW8_UNINEG, SUM(GW8_VALOR) GW8_VALOR, SUM(GW8_PESOR) GW8_PESOR, SUM(GW8_VOLUME) GW8_VOLUME, SUM(GW8_PESOC) GW8_PESOC"
	cQuery += "	  FROM " + RetSQLName("GW8")
	cQuery += "	  WHERE D_E_L_E_T_=''"
	cQuery += "	  GROUP BY GW8_FILIAL,GW8_EMISDC,GW8_CDTPDC,GW8_SERDC,GW8_NRDC"
	cQuery += "	) GW8 ON GW8.GW8_FILIAL=GW1.GW1_FILIAL"
	cQuery += " AND GW8.GW8_EMISDC=GW1.GW1_EMISDC"
	cQuery += " AND GW8.GW8_CDTPDC=GW1.GW1_CDTPDC"
	cQuery += " AND GW8.GW8_SERDC=GW1.GW1_SERDC"
	cQuery += " AND GW8.GW8_NRDC=GW1.GW1_NRDC"
	cQuery += cFilGWU
	
	// INICIO - VLR CALC RATEIO
	cQuery += " LEFT JOIN("
	cQuery += " SELECT GWM_FILIAL,GWM_CDTPDC,GWM_EMISDC,GWM_SERDC,GWM_NRDOC,GWM_CDTRP,GWM_NRDC,GWF_TPCALC,GWF_NRPREF,GWF_CRDICM,GWF_CRDPC," 
	cQuery += " GWJ.GWJ_NRPF,GWJ.GWJ_DTIMPL,GWJ.GWJ_DTFIN,GWJ.GWJ_SITFIN,GWJ_SIT,"
	cQuery += " GXE_CODLOT,GXE_DTCRIA,GXE_SIT,GXE_DTSIT,GXD_NRCALC,"
    If lExistCamp
	   cQuery += " GWF_FILIAL,GWF_CDESP,GWF_EMISDF,GWF_SERDF,GWF_NRDF,GWF_DTEMDF,"
	EndIf
	cQuery += " SUM(GWM_VLFRET)	GWM_VLFRET,"
	cQuery += " SUM(GWM_VLICMS)	GWM_VLICMS,"
	cQuery += " SUM(GWM_VLPIS) GWM_VLPIS,"
	cQuery += " SUM(GWM_VLCOFI)	GWM_VLCOFI,"
	cQuery += " SUM(GWM_VLISS) GWM_VLISS"
	cQuery += "  FROM " + RetSQLName("GWM") + " GWM"
	cQuery += " INNER JOIN " + RetSQLName("GWF") + " GWF ON GWF.D_E_L_E_T_=''" 
	cQuery += "  AND GWF.GWF_FILIAL=GWM.GWM_FILIAL"
	cQuery += "  AND GWF.GWF_NRCALC=GWM.GWM_NRDOC"
	cQuery += "  AND GWF.GWF_TRANSP=GWM.GWM_CDTRP"
	cQuery += "  LEFT JOIN " + RetSQLName("GWJ") + " GWJ ON GWJ.D_E_L_E_T_=''"
	cQuery += "   AND GWJ.GWJ_FILIAL=GWF.GWF_FILPRE"
	cQuery += "   AND GWJ.GWJ_NRPF=GWF.GWF_NRPREF"
	// PROVISÃO
	cQuery += " LEFT JOIN " + RetSQLName("GXD") + " GXD ON GXD.D_E_L_E_T_=''"
	cQuery += "  AND GXD.GXD_FILIAL=GWF.GWF_FILIAL" 
	cQuery += "  AND GXD.GXD_NRCALC=GWF.GWF_NRCALC"
	cQuery += " LEFT JOIN " + RetSQLName("GXE") + " GXE ON GXE.D_E_L_E_T_=''"
	cQuery += "  AND GXE.GXE_FILIAL=GXD.GXD_FILIAL" 
	cQuery += "  AND GXE.GXE_CODLOT=GXD.GXD_CODLOT"
	// PROVISÃO
	cQuery += " WHERE GWM.D_E_L_E_T_='' AND GWM.GWM_TPDOC='1'"
	cQuery += " GROUP BY GWM_FILIAL, GWM_CDTPDC,GWM_EMISDC,GWM_SERDC,GWM_NRDOC,GWM_CDTRP,GWM_NRDC,GWF_TPCALC,GWF_NRPREF,GWF_CRDICM,GWF_CRDPC,"
	cQuery += "	GWJ.GWJ_NRPF,GWJ.GWJ_DTIMPL,GWJ.GWJ_DTFIN,GWJ.GWJ_SITFIN,GWJ_SIT,"
	cQuery += "	GXE_CODLOT,GXE_DTCRIA,GXE_SIT,GXE_DTSIT,GXD_NRCALC"
	If lExistCamp
	   cQuery += ",GWF_FILIAL,GWF_CDESP,GWF_EMISDF,GWF_SERDF,GWF_NRDF,GWF_DTEMDF"
	EndIf
	cQuery += ") VLCR ON VLCR.GWM_FILIAL=GW1.GW1_FILIAL"
	cQuery += " AND VLCR.GWM_CDTPDC=GW1.GW1_CDTPDC"
	cQuery += " AND VLCR.GWM_EMISDC=GW1.GW1_EMISDC"
	cQuery += " AND VLCR.GWM_SERDC=GW1.GW1_SERDC"
	cQuery += " AND VLCR.GWM_NRDC=GW1.GW1_NRDC"
	// FIM - VLR CALC RATEIO
	
	// INICIO - VLR DOC FRETE
	cQuery += " LEFT JOIN ("
	cQuery += " SELECT GWM_FILIAL,GWM_CDTPDC,GWM_EMISDC,GWM_SERDC,GWM_NRDOC,GWM_CDTRP,GWM_NRDC,GW6.GW6_NRFAT,GW6.GW6_DTEMIS,GW6.GW6_DTFIN,GW6.GW6_SITFIN, "
	IF lExistCamp
	   cQuery += " GW3_FILIAL,GW3_CDESP,GW3_EMISDF,GW3_SERDF,GW3_NRDF,"
	EndIf
	cQuery += " GW3_TPDF,GW3_DTEMIS,GW3_DTENT,GW3_SITFIS,GW3_DTFIS,GW3_CRDICM,GW3_CRDPC, "
	cQuery += " SUM(GWM_VLFRET)	GWM_VLFRET,"
	cQuery += " SUM(GWM_VLICMS)	GWM_VLICMS,"
	cQuery += " SUM(GWM_VLPIS) GWM_VLPIS,"
	cQuery += " SUM(GWM_VLCOFI)	GWM_VLCOFI,"
	cQuery += " SUM(GWM_VLISS) GWM_VLISS"
	cQuery += " FROM " + RetSQLName("GWM") + " GWM"
	cQuery += " INNER JOIN " + RetSQLName("GW3") + " GW3 ON GW3_FILIAL=GWM_FILIAL"
	cQuery += "	AND GW3_CDESP=GWM_CDESP"
	cQuery += "	AND GW3_SERDF=GWM_SERDOC"
	cQuery += "	AND GW3_NRDF=GWM_NRDOC"
	cQuery += "	AND GW3_EMISDF=GWM_CDTRP"
	cQuery += "	AND GW3.D_E_L_E_T_=''"
	cQuery += " LEFT JOIN " + RetSQLName("GW6") + " GW6 ON GW6.GW6_FILIAL=GW3.GW3_FILFAT"
	cQuery += "	AND GW6.GW6_EMIFAT=GW3.GW3_EMIFAT"
	cQuery += "	AND GW6.GW6_SERFAT=GW3.GW3_SERFAT"
	cQuery += "	AND GW6.GW6_NRFAT=GW3.GW3_NRFAT"
	cQuery += "	AND GW6.GW6_DTEMIS=GW3.GW3_DTEMFA"
	cQuery += "	AND GW6.D_E_L_E_T_=''"
	cQuery += " WHERE GWM.D_E_L_E_T_='' AND GWM.GWM_TPDOC='2'"
	cQuery += " GROUP BY GWM_FILIAL,GWM_CDTPDC,GWM_EMISDC,GWM_SERDC,GWM_NRDOC,GWM_CDTRP,GWM_NRDC,GW6.GW6_NRFAT,GW6.GW6_DTEMIS,GW6.GW6_DTFIN,GW6.GW6_SITFIN,"
	If lExistCamp
	   cQuery += " GW3_FILIAL,GW3_CDESP,GW3_EMISDF,GW3_SERDF,GW3_NRDF,"
	EndIf
	cQuery += "	GW3_TPDF, GW3_DTEMIS,GW3_DTENT,GW3_SITFIS,GW3_DTFIS,GW3_CRDICM,GW3_CRDPC"
	cQuery += ") VLDF ON VLDF.GWM_FILIAL=GW1.GW1_FILIAL"
	cQuery += " AND VLDF.GWM_CDTPDC=GW1.GW1_CDTPDC"
	cQuery += " AND VLDF.GWM_EMISDC=GW1.GW1_EMISDC"
	cQuery += " AND VLDF.GWM_SERDC=GW1.GW1_SERDC"
	cQuery += " AND VLDF.GWM_NRDC=GW1.GW1_NRDC"
	cQuery += " AND (VLDF.GWM_CDTRP=VLCR.GWM_CDTRP OR VLCR.GWM_CDTRP IS NULL)"
	If lExistCamp //Utiliza novo indice entre GWF e GW3
		cQuery += " AND VLDF.GW3_FILIAL=VLCR.GWF_FILIAL"
		cQuery += " AND VLDF.GW3_CDESP=VLCR.GWF_CDESP"
		cQuery += " AND VLDF.GW3_EMISDF=VLCR.GWF_EMISDF"
		cQuery += " AND VLDF.GW3_SERDF=VLCR.GWF_SERDF"
		cQuery += " AND VLDF.GW3_NRDF=VLCR.GWF_NRDF"
		cQuery += " AND VLDF.GW3_DTEMIS=VLCR.GWF_DTEMDF"
	Else //Modo antigo
		cQuery += " AND (VLDF.GW3_TPDF=VLCR.GWF_TPCALC OR VLCR.GWF_TPCALC IS NULL)"
	EndIf

	// FIM - VLR DOC FRETE
	
	// INICIO - COBRANÇA
	cQuery += " LEFT JOIN("
	cQuery += " SELECT GWM_FILIAL,GWM_CDTPDC,GWM_EMISDC,GWM_SERDC,GWM_NRDC,GWM_NRDOC,GW2_NRCONT,GW2_DTCRIA,GW2_SITFIN,GW2_DTFIN"
	cQuery += "	FROM " + RetSQLName("GWM") + " GWM"
	cQuery += "	LEFT JOIN " + RetSQLName("GW2") + " GW2 ON GW2.D_E_L_E_T_=''"
	cQuery += "	AND GW2_FILIAL=GWM_FILIAL"
	cQuery += "	AND GW2_NRCONT=GWM_NRDOC"	//	GW2_NRCONT=8caracteres e GWM_NRDOC=16caracteres 
	cQuery += " WHERE GWM.D_E_L_E_T_='' AND GWM.GWM_TPDOC='3'"
	cQuery += " GROUP BY GWM_FILIAL,GWM_CDTPDC,GWM_EMISDC,GWM_SERDC,GWM_NRDC,GWM_NRDOC,GW2_NRCONT,GW2_DTCRIA,GW2_SITFIN,GW2_DTFIN"	
	cQuery += ")COB ON COB.GWM_FILIAL=GW1.GW1_FILIAL"
	cQuery += " AND COB.GWM_CDTPDC=GW1.GW1_CDTPDC"
	cQuery += " AND COB.GWM_EMISDC=GW1.GW1_EMISDC"
	cQuery += " AND COB.GWM_SERDC=GW1.GW1_SERDC"
	cQuery += " AND COB.GWM_NRDC=GW1.GW1_NRDC"
	// FIM - COBRANÇA
	
	cQuery += " LEFT JOIN " + RetSQLName("GU7") + " GU7NF ON GU7NF.GU7_NRCID=GW1.GW1_ENTNRC AND GU7NF.D_E_L_E_T_=''"
	cQuery += " LEFT JOIN " + RetSQLName("GU7") + " GU7DE ON GU7DE.GU7_NRCID=GU3DE.GU3_NRCID AND GU7DE.D_E_L_E_T_=''"
	cQuery += " LEFT JOIN " + RetSQLName("GU7") + " GU7RE ON GU7RE.GU7_NRCID=GU3RE.GU3_NRCID AND GU7DE.D_E_L_E_T_=''"
	cQuery += " LEFT JOIN " + RetSQLName("GU3") + " GU3TR ON GU3TR.GU3_CDEMIT=COALESCE(VLCR.GWM_CDTRP,VLDF.GWM_CDTRP) AND GU3TR.D_E_L_E_T_=''"
	cQuery += " LEFT JOIN " + RetSQLName("GWN") + " GWN	ON GWN.GWN_FILIAL=GW1.GW1_FILIAL AND GWN.GWN_NRROM=GW1.GW1_NRROM AND GWN.D_E_L_E_T_=''"
	cQuery += " LEFT JOIN " + RetSQLName("GUB") + " GUB	ON GUB.GUB_CDCLFR=GWN.GWN_CDCLFR AND GUB.D_E_L_E_T_=''"
	cQuery += " LEFT JOIN " + RetSQLName("GV4") + " GV4	ON GV4.GV4_CDTPOP=GWN.GWN_CDTPOP AND GV4.D_E_L_E_T_=''"
	
	cQuery += " WHERE GW1.D_E_L_E_T_='' "+ cFiltro
	cQuery += ") A "
	cQuery += "ORDER BY FILIAL,SERIE_NF,DATA_NF,TP_NF,CDEMISNF"	
	
	cQuery		:= ChangeQuery(cQuery)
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