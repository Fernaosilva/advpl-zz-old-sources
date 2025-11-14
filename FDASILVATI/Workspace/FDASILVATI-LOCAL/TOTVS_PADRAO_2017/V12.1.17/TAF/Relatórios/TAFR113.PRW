#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"  
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "TAFR113.CH"

#DEFINE IMP_SPOOL 	2
#Define cPicture 	"@E 999,999,999,999,999.99"
#Define cPictNcm 	"@R 9999.99.99"                                
#Define oArial06	TFont():New("Arial",06,06,,.F.,,,,.T.,.F.)
#Define oArial06N	TFont():New("Arial",06,06,,.T.,,,,.T.,.F.)
#Define oArial09N	TFont():New("Arial",09,09,,.T.,,,,.T.,.F.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTAFR113   บAutor  ณDanilo L. Zanaga    บ Data ณ  26/11/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRelatorio TABELA DE CODIGO DE MERCADORIAS - LCP - MODELO P11บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function TAFR113()

Local cAliasQry :=  GetNextAlias() 
Local nPrintType := 0
Local nLocal     := 0
Local aDevice    := {} 
Local aLisFil	 := {}
Local cFil		 := "" // Filial corrente 
Local nFil		 := 0
Local cArq		 := ""	
Local aStru		 := {} 
Local cAlias	 := ""
Local cIndice	 := "" 
Local cTitulo	 := STR0001 //"TABELA DE CำDIGO DE MERCADORIAS - LCP - MODELO P11"
Local cFilIn     := "" //Filiais a inserir no IN do Where 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVariaveis Necessarias quando utilizado o Objeto FwPrintsetup() que define as opcoesณ
//ณnecessarias para a emissao do relatorio                                            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local cSession   := GetPrinterSession()
Local cDevice    := GetProfString( cSession, "PRINTTYPE", "SPOOL", .T. )
Local nFlags     := PD_ISTOTVSPRINTER+PD_DISABLEORIENTATION+PD_DISABLEPAPERSIZE+PD_DISABLEPREVIEW 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVariavel para criacao do Objeto FwPrintsetup()ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local oSetup     := Nil   

Private Nomeprog     := "TAFR113"                   
Private cPerg 		 := "TAFR113" 
Private oPrint	     := FWMSPrinter():New( cTitulo, IMP_SPOOL , .F., , .T., , oSetup ) 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefine os Tipos de Impressao validos ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AADD(aDevice,"DISCO") 
AADD(aDevice,"SPOOL") 
AADD(aDevice,"EMAIL") 
AADD(aDevice,"EXCEL") 
AADD(aDevice,"HTML" ) 
AADD(aDevice,"PDF"  ) 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRealiza as configuracoes necessarias para a impressao da GNREณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nPrintType := aScan(aDevice,{|x| x == cDevice }) 
nLocal     := If(GetProfString(cSession,"LOCAL","SERVER",.T.)=="SERVER",1,2 )                                                                                                                                                                                                                         

oSetup := FWPrintSetup():New(nFlags, "P7")
oSetup:SetUserParms( {|| Pergunte(cPerg, .T.) } ) 
oSetup:SetPropert(PD_PRINTTYPE   , nPrintType)
oSetup:SetPropert(PD_ORIENTATION , 2) 
oSetup:SetPropert(PD_DESTINATION , nLocal)
oSetup:SetPropert(PD_MARGIN      , {60,60,60,60})
oSetup:SetPropert(PD_PAPERSIZE   , 2) 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณConfirmando a tela de Configuracao eu inicio a Impressao do Relatorioณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If oSetup:Activate() == PD_OK                		 			
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCaso o Usuario nao tenha acionado o botao de parametros realizo a inicializacaoณ
	//ณdas variavies MV_ neste momento                                                ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Pergunte( cPerg, .F. )
    
	//Seleciona filiais
	If MV_PAR06 == 1   
		aLisFil  :=	xFunTelaFil(.T.)
		If Empty(aLisFil)
			MsgAlert(OemToAnsi(STR0015))	//"Nenhuma filial foi selecionada para o processamento. Serแ considerada a filial corrente."
		EndIf		
	EndIf       
	cFil := FWGETCODFILIAL	
    cFilIn := "('" + cFil + "')"	
	If Len(aLisFil) > 0 .And. !FWModeAccess( 'C20' , 3 ) == 'C'
	  cFilIn := RetornaIn(aLisFil)
	EndIf	
	
	R113Qry(@cAliasQry,cFilIn) //Retorna a query
   	R113Fonte(cAliasQry,oSetup)     // Inicializa o relatorio mesmo que a query nao retorne nada, pois ainda preciso imprimir as paginas sem movimento			
Else
	MsgInfo( STR0002 )//"Relat๓rio cancelado pelo usuแrio."      
	oPrint:Deactivate()  //Libera o arquivo criado da memoria para que possa ser usado novamente caso o usuario entre na rotina de novo.
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTAFR113   บAutor  ณDanilo L Zanaga     บ Data ณ  26/11/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Query do relatorio                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cAliasQry	Alias da query								  บฑฑ
ฑฑบ			 ณ cFil			Codigo da filial a selecionar				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบDesc.     ณ Executa query do relatorio                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function R113Qry(cAliasQry,cFilIn)
Local cWhere 	 := " " 
Local cFrom 	 := " "

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMONTAGEM DO FROM ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cFrom	:= "%" + RetSqlName('C20') + " C20,"+ RetSqlName('C30') + " C30," + RetSqlName('C02') + " C02," + RetSqlName('C1L') + " C1L "
If FWModeAccess( 'C0A' , 3 ) == 'C'
	cFrom	+= " LEFT JOIN " + RetSqlName('C0A') + " C0A ON ( C0A.C0A_FILIAL = '" + xFilial("C0A") + "' AND C1L.C1L_CODNCM = C0A.C0A_ID AND C0A.D_E_L_E_T_ = '')%"
Else
	cFrom	+= " LEFT JOIN " + RetSqlName('C0A') + " C0A ON ( C0A.C0A_FILIAL IN" + cFinin + " AND C1L.C1L_CODNCM = C0A.C0A_ID AND C0A.D_E_L_E_T_ = '')%"
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFiltro pela Filial ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cWhere := "%C20.C20_FILIAL IN" + cFilIn
cWhere += " AND C30.C30_FILIAL IN" + cFilIn  
If FWModeAccess( 'C1L' , 3 ) == 'C'
	cWhere += " AND C1L.C1L_FILIAL = '" + xFilial("C1L") + "' "
Else
	cWhere += " AND C1L.C1L_FILIAL IN" + cFilin 
EndIf
If FWModeAccess( 'C02' , 3 ) == 'C'
	cWhere += " AND C02.C02_FILIAL = '" + xFilial("C02") + "' "
Else
	cWhere += " AND C02.C02_FILIAL IN" + cFilin
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSem notas canceladas ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cWhere += " AND C20.C20_CODSIT = C02.C02_ID AND C02.C02_CODIGO <> '02' "
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFiltro pelo periodo ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cWhere += " AND C20.C20_DTES>='" + DtoS(MV_PAR01) + "' AND C20.C20_DTES<='" + DtoS(MV_PAR02) + "' "
cWhere += " AND C20.C20_CHVNF = C30.C30_CHVNF AND C1L.C1L_ID = C30.C30_CODITE "

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFiltro pelo Produto inicial ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Alltrim(MV_PAR04) <> "" 
	cWhere += " AND C1L.C1L_CODIGO >= '" + MV_PAR04 + "' " 
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFiltro pelo Produto finalณ   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Alltrim(MV_PAR05) <> "" 
	cWhere += " AND C1L.C1L_CODIGO <= '" + MV_PAR05 + "' " 
EndIf

cWhere += " AND C1L.D_E_L_E_T_ = '' AND C30.D_E_L_E_T_ = '' AND C20.D_E_L_E_T_ = ''%" 

BeginSql Alias cAliasQry                
    SELECT DISTINCT
		C1L.C1L_CODIGO,C1L.C1L_DESCRI,C0A.C0A_CODIGO 
    FROM 
        %Exp:cFrom%                                                                                                      
	WHERE
		%Exp:cWhere%    
	ORDER BY C1L.C1L_CODIGO
EndSql                                                     

DbSelectArea(cAliasQry)
(cAliasQry)->(DbGoTop())
Return ( Nil )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTAFR113   บAutor  ณDanilo L Zanaga     บ Data ณ  11/27/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบParametrosณ aListaFil	Array com as filiais do sistema               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta condicao IN para selecao de filiais                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RetornaIn(aListaFil)
Local cIn 	:= ""
Local nLista:= 0

cIn	:= "("
For nLista := 1 To Len(aListaFil)
  	If aListaFil[nLista,1] 
		cIn := cIn + "'" + aListaFil[nLista,2] + "',"
	EndIf
Next nLista	
cIn := Substr(cIn,1,Len(cIn)-1) + ")"
Return cIn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |R113Fonte บAutor  ณDanilo L Zanaga     บ Data ณ  26/11/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Chamada de impressao do relatorio                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function R113Fonte(cAliasQry,oSetup)

Private cTitulo     := STR0003//"TABELA DE CำDIGO DE MERCADORIAS - LCP - MODELO P11"						

Private nLin        := 60            

MsgRun(STR0004,"",{|| CursorWait(), R113IMP(cAliasQry,oSetup) ,CursorArrow()}) //"Gerando Relatorio, Aguarde."

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |R113IMP   บAutor  ณDanilo L Zanaga     บ Data ณ  26/11/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Setup do relatorio                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function R113IMP( cAliasQry,oSetup)

Local	cDescri		:= ""
PRIVATE nImpTerm 	:= 0
PRIVATE nPagIni	    := mv_par03 

PRIVATE nPag		:= nPagIni

PRIVATE lAbortPrint	:=.F.	

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInicializacao do objeto grafico  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oPrint:lServer := oSetup:GetProperty(PD_DESTINATION)==AMB_SERVER                      
//Formato da impressao -> Retrato
oPrint:SetResolution(75)
oPrint:SetLandscape()       
oPrint:SetPaperSize(DMPAPER_A4)
oPrint:SetMargin(60,60,60,60)

// ----------------------------------------------
// Define saida de impressใo
// ----------------------------------------------
If oSetup:GetProperty(PD_PRINTTYPE) == IMP_SPOOL
	oPrint:nDevice := IMP_SPOOL
	// ----------------------------------------------
	// Salva impressora selecionada
	// ----------------------------------------------
	WriteProfString(GetPrinterSession(),"DEFAULT", oSetup:aOptions[PD_VALUETYPE], .T.)  //fabio
	oPrint:cPrinter := oSetup:aOptions[PD_VALUETYPE]
ElseIf oSetup:GetProperty(PD_PRINTTYPE) == IMP_PDF
	oPrint:nDevice := IMP_PDF
	// ----------------------------------------------
	// Define para salvar o PDF
	// ----------------------------------------------
	oPrint:cPathPDF := oSetup:aOptions[PD_VALUETYPE]
Endif 


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValida se no perํodo informado houve movimentacoes,ณ
//ณse nao houve, imprime pagina com a mensagem:       ณ
//ณ"NAO HOUVE MOVIMENTO"                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DbSelectArea(cAliasQry)
IF (cAliasQry)->(EOF())
	nLin := 200            
	oPrint:StartPage()		
	R113Layout(nPag)		
	oPrint:SayAlign( nLin,350,STR0005,oArial09N,100,100,,0)//"********************************* NรO HOUVE MOVIMENTO *********************************"						
	oPrint:EndPage()		
	oPrint:Preview()	
	(cAliasQry)->(DBCLOSEAREA())
	Return
ENDIF

			
(cAliasQry)->(DbGoTop())

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInicia a impressใo do relatorioณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oPrint:StartPage()
R113Layout(nPag)
nLin:=160                                   
oPrint:Say( 121,60,Transform(StrZero(nPag,6),"@R 999.999"),oArial06,100,100,,0)

While !(cAliasQry)->(eof())
	If Interrupcao(@lAbortPrint)
		Exit
	Endif		
		
	nLin += 10
   	cDescri := AllTrim((cAliasQry)->C1L_DESCRI)
	oPrint:SayAlign( nLin,024,(cAliasQry)->C1L_CODIGO,oArial06,550,100,,0)
	If Len(cDescri) > 122
		oPrint:SayAlign( nLin,254,SubStr(cDescri,1,122),oArial06,550,100,,0)
		oPrint:SayAlign( nLin,724,TRANSFORM((cAliasQry)->C0A_CODIGO,cPictNcm),oArial06,100,100,,0)
		nLin += 10
		If nLin > 470 				
			nLin:=160      
			nPag++                             
			R113Layout(nPag)			
	    EndIf
		oPrint:SayAlign( nLin,254,SubStr(cDescri,123,97),oArial06,550,100,,0)
		nLin += 10
		If nLin > 470 				
			nLin:=160      
			nPag++                             
			R113Layout(nPag)			
	    EndIf
	Else
		oPrint:SayAlign( nLin,254,cDescri,oArial06,550,100,,0)		
		oPrint:SayAlign( nLin,724,TRANSFORM((cAliasQry)->C0A_CODIGO,cPictNcm),oArial06,100,100,,0)			
	EndIf
	            
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤธ
	//ณQuebra a pagina.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If nLin > 470 				
		nLin:=160      
		nPag++                             
		R113Layout(nPag)			
    EndIf
                                             
	(cAliasQry)->(DbSkip()) 		
EndDo	

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFinaliza Pagina e abre o Previewณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู                                                    
oPrint:EndPage()         
oPrint:Preview() 

(cAliasQry)->(DBCLOSEAREA())
              
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTAFR113   บAutor  ณDanilo L Zanaga     บ Data ณ  26/11/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Lay-Out do relatorio                                       บฑฑ
ฑฑบออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออบฑฑ
ฑฑบParametrosณ nPag			Pagina a exibir								  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function R113Layout(nPag)


Local cFirma 	  := SM0->M0_NOMECOM
Local cInscr	  := InscrEst()  
Local cCGC		  := ""	
Local cMes		  := ""   
Local dDtIni      := DtoS(StoD("01/10/2012"))
Default nPag	  := 1

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se o campo "CGC" nao esta sendo utilizado para armazenar outro tipo de informacao.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If SM0->M0_TPINSC == 2 .Or. SM0->M0_TPINSC == 0
	cCGC  := Transform( SM0->M0_CGC, "@R 99.999.999/9999-99" )
Else
	cCGC  := ""	
Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณInicializa a Paginaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If nPag > 1
   		oPrint:StartPage()    
	EndIf
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca o nome do mes por extensoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cMes := MesExtenso(SubStr(dDtIni,5,2))                                                         

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณBox Principalณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oPrint:Box( 010,020,580,820,"-2")  
		
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณRegistro P11  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oPrint:Say( 030,021,STR0006,oArial06N)	//"TABELA CODIGO DE MERCADORIAS"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
	 
	//ฺฤฤฤฤฤฟ
	//ณFirmaณ
	//ภฤฤฤฤฤู
	oPrint:Say( 055,021,STR0007,oArial06N)//"FIRMA:"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            
	oPrint:Say( 055,045,cFirma,oArial06)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณInscricao Estadualณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oPrint:Say( 085,021,STR0008,oArial06N)//"INSC. EST.:"
	oPrint:Say( 085,060,cInscr,oArial06)

	//ฺฤฤฤฤฤฤฟ
	//ณFolha ณ
	//ภฤฤฤฤฤฤู	
	oPrint:SayAlign( 115,021,STR0009,oArial06N ,100, 100 , , 0 )//"FOLHA:"
	        	                                            
	//ฺฤฤฤฤฤฤฤฤฟ
	//ณCGC (MF)ณ
	//ภฤฤฤฤฤฤฤฤู
	oPrint:Say( 085,291,STR0010,oArial06N)//"CGC (MF):"
	oPrint:Say( 085,325,cCGC,oArial06)
    
	//ฺฤฤฤฤฟ
	//ณDataณ
	//ภฤฤฤฤู
	oPrint:Say( 115,291,STR0011,oArial06N)//"DATA:"
	oPrint:Say( 115,335,DtoC(Date()),oArial06)
		                                                   
	oPrint:Box( 140,020,158,820,"-2")  
	oPrint:Box( 140,020,158,718,"-2")  
	oPrint:Box( 140,020,158,248,"-2")  

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณRealiza a impressao da numeracao da paginaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oPrint:Say( 121,60,Transform(StrZero(nPag,6),"@R 999.999"),oArial06,100,100,,0)

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณRealiza a Impressao dos Titulosณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู                                               
    oPrint:Say( 152,21,STR0012,oArial06N)//"COD PRODUTO"
	oPrint:Say( 152,251,STR0013,oArial06N)//"DISCRIMINACAO"   	
	oPrint:Say( 152,721,STR0014,oArial06N)//"CLASSIFICACAO FISCAL"   	
    
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณBox de Impressao dos Conteudosณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู			             

	oPrint:Box( 158,020,580,820,"-2")  
	oPrint:Box( 158,020,580,718,"-2")  
	oPrint:Box( 158,020,580,248,"-2")  

Return(.T.)  
