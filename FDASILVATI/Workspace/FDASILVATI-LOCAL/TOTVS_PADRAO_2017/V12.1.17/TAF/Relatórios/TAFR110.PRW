#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"  
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "TAFR110.CH"

#DEFINE IMP_SPOOL 	
#Define cPicture 	"@E 999,999,999,999,999.99"
#Define cPictNcm 	"@R 9999.99.99"                                
#Define oArial06	TFont():New("Arial",06,06,,.F.,,,,.T.,.F.)
#Define oArial06N	TFont():New("Arial",06,06,,.T.,,,,.T.,.F.)
#Define oArial09N	TFont():New("Arial",09,09,,.T.,,,,.T.,.F.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTAFR110   บAutor  ณDanilo L. Zanaga    บ Data ณ  23/11/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRelatorio Livro Registro de Inventario MODELO P7            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function TAFR110()

Local cAliasQry :=  GetNextAlias() 
Local nPrintType := 0
Local nLocal     := 0
Local aDevice    := {} 
Local aLisFil	 := {}
Local cFil		 := "" // Filial para impressao 
Local nFil		 := 0
Local cArq		  := ""	
Local aStru		  := {} 
Local cAlias	  := ""
Local cIndice	  := "" 
Local cTitulo	 := STR0001 //"LIVRO_REGISTRO_INVENTARIO_P7"
Local	cArq2	:=	''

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

Private Nomeprog     := "TAFR110"                   
Private cPerg 		 := "TAFR110" 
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

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRealiza as configuracoes necessarias para a impressaoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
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
    
	cArq := CriaTRB(@cArq2)
	//Seleciona filiais
	If MV_PAR09 == 1   
		aLisFil  :=	xFunTelaFil(.T.)
		If Empty(aLisFil)
			MsgAlert(OemToAnsi(STR0020))	//"Nenhuma filial foi selecionada para o processamento. Serแ considerada a filial corrente."
		EndIf		
	EndIf       
	cFil := FWGETCODFILIAL
	If Len(aLisFil)>0 .And. !FWModeAccess( 'C5A' , 3 ) == 'C'        
		For nFil := 1 To Len(aLisFil)
			If (aLisFil[nFil,1]) // Existe e esta marcada
			   	SM0->(DbSeek (cEmpAnt+aLisFil[nFil,2], .T.))
				cFilAnt := FWGETCODFILIAL
				R110Qry(@cAliasQry) //Retorna a query
		    	AddTrb(@cAliasQry,@cArq)
		   	EndIf
		Next nFil
	Else
		R110Qry( @cAliasQry) //Retorna a query
		AddTrb(@cAliasQry,@cArq)
	EndIf
   	SM0->(DbSeek (cEmpAnt+cFil, .T.))
	cFilAnt := FWGETCODFILIAL
   	R110Fonte(oSetup,cArq) // Inicializa o relatorio mesmo que a query nao retorne nada, pois ainda preciso imprimir as paginas sem movimento
 //  	CriaTRB(cArq2)			
Else
	MsgInfo( STR0002 )//"Relat๓rio cancelado pelo usuแrio."
	oPrint:Deactivate()  //Libera o arquivo criado da memoria para que possa ser usado novamente caso o usuario entre na rotina de novo.
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTAFR110   บAutor  ณDanilo L Zanaga     บ Data ณ  23/11/12   บฑฑ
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
Static Function R110Qry(cAliasQry)
Local cWhere 	 := " " 
Local cFrom  	 := " "


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMONTAGEM DO FROM ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cFrom	:= "%" + RetSQLTab('C5A') 
cFrom	+= " JOIN " + RetSqlName('C5B') + " C5B ON ( C5B.C5B_FILIAL = '" + xFilial('C5B') + "' AND C5B.C5B_ID = C5A.C5A_ID AND C5B.D_E_L_E_T_ = '') "
cFrom	+= " JOIN " + RetSqlName('C1J') + " C1J ON ( C1J.C1J_FILIAL = '" + xFilial('C1J') + "' AND C1J.C1J_ID = C5B.C5B_UNID AND C1J.D_E_L_E_T_ = '') "
cFrom	+= " JOIN " + RetSqlName('C1l') + " C1L ON ( C1L.C1L_FILIAL = '" + xFilial('C1L') + "' AND C1L.C1L_ID = C5B.C5B_CODITE AND C1L.D_E_L_E_T_ = '') "
cFrom	+= " LEFT JOIN " + RetSqlName('C0A') + " C0A ON ( C0A.C0A_FILIAL = '" + xFilial('C0A') + "' AND C1L.C1L_CODNCM = C0A.C0A_ID AND C0A.D_E_L_E_T_ = '')%"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFiltro pela Data de Estoque ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cWhere := "%C5A.C5A_FILIAL = '" + xFilial('C5A') + "' AND C5B.C5B_FILIAL = '" + xFilial('C5B') + "' "
cWhere += " AND C5A.C5A_DTINV = '" + DTOS(MV_PAR01) + "' "

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFiltro pelo NCM inicial ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Alltrim(MV_PAR02) <> ""
	cWhere += " AND C0A.C0A_CODIGO >= '" + MV_PAR02 + "' " 
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFiltro pelo NCM final   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Alltrim(MV_PAR03) <> ""
	cWhere += " AND C0A.C0A_CODIGO <= '" + MV_PAR03 + "' " 
EndIf                  


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTratamento de INCPRO de acordo com a pergunta ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If	MV_PAR08 == 1
		MV_PAR08 := 0
ElseIf 	MV_PAR08 == 2
		MV_PAR08 := 1
ElseIf 	MV_PAR08 == 3
		MV_PAR08 := 2
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFiltro pelo poder 3o ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cWhere += " AND C5B.C5B_INDPRO = '" + Alltrim(Str(MV_PAR08)) + "' "   

cWhere += " AND C5A.D_E_L_E_T_ = ''%" 
//alterado por Roberto R.Mezzalira 25/11/14 - inclusao do campo C1L_CODIGO
BeginSql Alias cAliasQry                
    SELECT 
		C0A.C0A_CODIGO,C1L.C1L_CODIGO,C1J.C1J_CODIGO,C0A.C0A_DESCRI,C5B.C5B_INDPRO,C5B.C5B_QTD,C5B.C5B_VUNIT,C5B.C5B_VITEM 
    FROM 
        %Exp:cFrom%                                                                                                      
	WHERE
		%Exp:cWhere%    
ORDER BY 
	1, 2
EndSql                                                     

DbSelectArea(cAliasQry)
(cAliasQry)->(DbGoTop())
Return ( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |R110Fonte บAutor  ณMicrosiga           บ Data ณ  23/11/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Chamada de impressao do relatorio                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function R110Fonte(oSetup,cArq)

Private cTitulo     := STR0003//"LIVRO REGISTRO DE INVENTARIO - MODELO P7"						

Private nLin        := 60            

MsgRun(STR0004,"",{|| CursorWait(), R110IMP(oSetup,cArq) ,CursorArrow()}) //"Gerando Relatorio, Aguarde."

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |R110IMP   บAutor  ณDanilo L Zanaga     บ Data ณ  23/11/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Setup do relatorio                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function R110IMP( oSetup,cArq )

Local         nTotncm     := 0        //alterado por Roberto R.Mezzalira total por ncm
Local         cQbncm     :=  ' '      //alterado por Roberto R.Mezzalira controla total por ncm
PRIVATE nImpTerm 	:= mv_par05  
PRIVATE nPagIni		:= mv_par06 
PRIVATE nQtFeixe	    := mv_par07
PRIVATE nPag		    := nPagIni
PRIVATE cDescri		:= ""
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

//oPrint:SetLandscape()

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


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณImprime somente os termos de abertura e encerramento ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nImpTerm == 2
	R110Termos( "A" )
	R110Termos( "E" )
	oPrint:Preview()
Else

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณValida se no perํodo informado houve movimentacoes,ณ
	//ณse nao houve, imprime pagina com a mensagem:       ณ
	//ณ"NAO HOUVE MOVIMENTO"                              ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	DbSelectArea(cArq)
	IF (cArq)->(EOF())
		If nImpTerm <> 1		
			R110Termos( "A" )      
		EndIf	
		nLin := 200            
		oPrint:StartPage()		
		R110Layout(nPag)		
		oPrint:Say( nLin,175,STR0005,oArial09N,100,100,,0)//"********************************* NรO HOUVE MOVIMENTO *********************************"						
		oPrint:EndPage()		
		If nImpTerm <> 1		
			R110Termos( "E" )      
		EndIf	
		oPrint:Preview()	
		//(cArq)->(DBCLOSEAREA())
		Return
	ENDIF

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณIndica se deve imprimir o termo de abertura do relatorio.ณ
	//ณQuebrando pelo numero de paginas por Feixe.              ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If nImpTerm == 3   	
		R110Termos( "A" )
	EndIf
			
	(cArq)->(DbGoTop())
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณInicia a impressใo do relatorioณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oPrint:StartPage()
	R110Layout(nPag)
	nLin:=170                                   
	oPrint:Say( 121,60,Transform(StrZero(nPag,6),"@R 999.999"),oArial06,100,100,,0)
	
	//incluso por Roberto R.Mezzalira - 25/11/14 - controle de  total por ncm
	cQbncm      := (cArq)->TRB_CLASFI     
	 nTotncm     := 0  
	 
	While !(cArq)->(eof())
		
		If Interrupcao(@lAbortPrint)
			Exit
		Endif		
		 //incluso por Roberto R.Mezzalira - 25/11/14 - total por ncm
		 IF 	cQbncm <>  (cArq)->TRB_CLASFI
	 	
	 	 	  nLin += 15
	 	 	  oPrint:SayAlign( nLin,640," T O T A L :",oArial09N,350,100,,0)
		 	  oPrint:SayAlign( nLin,719,TRANSFORM(  nTotncm ,cPicture),oArial09N,100,100,,1)		   						   		
		      	nLin += 5
		      cQbncm      :=  (cArq)->TRB_CLASFI 
	 		  nTotncm     :=   (cArq)->TRB_VLRTOT  
		
		 ELSE
		       nTotncm   += (cArq)->TRB_VLRTOT
		 ENDIF                                                      
		 
		cDescri	:= 	Alltrim((cArq)->TRB_DISCRI)
		nLin += 10
		oPrint:SayAlign( nLin,071,TRANSFORM((cArq)->TRB_CLASFI,cPictNcm),oArial06,100,100,,0)
		
		//Quebra a descricao do NCM se necessario for
		If Len(cDescri) > 88 .And. Len(cDescri) < 160
			oPrint:SayAlign( nLin,121,Substr((cArq)->TRB_DISCRI,1,88),oArial06,350,100,,0)
			oPrint:SayAlign( nLin,490,(cArq)->TRB_UNIDAD,oArial06,100,100,,0)
			oPrint:SayAlign( nLin,510,TRANSFORM((cArq)->TRB_QUANTI,cPicture),oArial06,100,100,,1)
			oPrint:SayAlign( nLin,617,TRANSFORM((cArq)->TRB_VLRUNI,cPicture),oArial06,100,100,,1)
			oPrint:SayAlign( nLin,719,TRANSFORM((cArq)->TRB_VLRTOT,cPicture),oArial06,100,100,,1)		   						   		
			nLin += 10
			If nLin > 470 				
				nLin:=170      
				If nPag > nQtFeixe .And. nImpTerm == 3   	
					R110Termos( "E" )		
					R110Termos( "A" )	
				EndIf
				nPag++                             
				R110Layout(nPag)			
	        EndIf
			oPrint:SayAlign( nLin,121,Substr((cArq)->TRB_DISCRI,89,71),oArial06,350,100,,0)
		ElseIf Len(cDescri) > 160            
			oPrint:SayAlign( nLin,121,Substr((cArq)->TRB_DISCRI,1,88),oArial06,350,100,,0)
			oPrint:SayAlign( nLin,490,(cArq)->TRB_UNIDAD,oArial06,100,100,,0)
			oPrint:SayAlign( nLin,510,TRANSFORM((cArq)->TRB_QUANTI,cPicture),oArial06,100,100,,1)
			oPrint:SayAlign( nLin,617,TRANSFORM((cArq)->TRB_VLRUNI,cPicture),oArial06,100,100,,1)
			oPrint:SayAlign( nLin,719,TRANSFORM((cArq)->TRB_VLRTOT,cPicture),oArial06,100,100,,1)		   						   		
			nLin += 10
			If nLin > 470 				
				nLin:=170      
				If nPag > nQtFeixe .And. nImpTerm == 3   	
					R110Termos( "E" )		
					R110Termos( "A" )	
				EndIf
				nPag++                             
				R110Layout(nPag)			
	        EndIf
			oPrint:SayAlign( nLin,121,Substr((cArq)->TRB_DISCRI,89,70),oArial06,350,100,,0)
			nLin += 10
			If nLin > 470 				
				If nPag > nQtFeixe .And. nImpTerm == 3   	
					R110Termos( "E" )		
					R110Termos( "A" )	
				EndIf
				nLin:=170      
				nPag++                             
				R110Layout(nPag)			
	        EndIf
			oPrint:SayAlign( nLin,121,Substr((cArq)->TRB_DISCRI,160,62),oArial06,350,100,,0)
		Else
			oPrint:SayAlign( nLin,121,(cArq)->TRB_DISCRI,oArial06,350,100,,0)
			oPrint:SayAlign( nLin,490,(cArq)->TRB_UNIDAD,oArial06,100,100,,0)
			oPrint:SayAlign( nLin,510,TRANSFORM((cArq)->TRB_QUANTI,cPicture),oArial06,100,100,,1)
			oPrint:SayAlign( nLin,617,TRANSFORM((cArq)->TRB_VLRUNI,cPicture),oArial06,100,100,,1)
			oPrint:SayAlign( nLin,719,TRANSFORM((cArq)->TRB_VLRTOT,cPicture),oArial06,100,100,,1)		   						   				
		EndIf
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤธ
		//ณQuebra a pagina.ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If nLin > 470 				
			nLin:=170      
			nPag++                             
			oPrint:EndPage()		
			oPrint:StartPage()
			R110Layout(nPag)			
        EndIf
                                             
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณQuebra por Feixeณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If nPag > nQtFeixe .And. nImpTerm == 3   	
			R110Termos( "E" )		
			R110Termos( "A" )	
		EndIf
		(cArq)->(DbSkip()) 		
	EndDo	
    //incluso por Roberto R.Mezzalira - total por ncm
    nLin += 15
	oPrint:SayAlign( nLin,640," T O T A L :",oArial09N,350,100,,0)
	oPrint:SayAlign( nLin,719,TRANSFORM(  nTotncm ,cPicture),oArial09N,100,100,,1)		   						   		
	nLin += 5
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณImprime termo de encerramento.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If nImpTerm == 3
		R110Termos("E")
	EndIF

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณFinaliza Pagina e abre o Previewณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู                                                    
	oPrint:EndPage()         
	oPrint:Preview() 
	(cArq)->(DBCLOSEAREA())

EndIf
              
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTAFR110   บAutor  ณDanilo L Zanaga     บ Data ณ  23/11/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Lay-Out do relatorio                                       บฑฑ
ฑฑบออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออบฑฑ
ฑฑบParametrosณ nPag			Pagina a exibir								  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function R110Layout(nPag)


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

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca o nome do mes por extensoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cMes := MesExtenso(SubStr(dDtIni,5,2))                                                         

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณBox Principalณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oPrint:Box( 010,020,580,820,"-2")  
		
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณRegistro de INVENTARIO  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oPrint:Say( 030,315,STR0006,oArial09N)	//"REGISTRO DE INVENTARIO"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
	 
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
	oPrint:Say( 121,021,STR0009,oArial06N ,100, 100 , , 0 )//"FOLHA:"
	        	                                            
	//ฺฤฤฤฤฤฤฤฤฟ
	//ณCGC (MF)ณ
	//ภฤฤฤฤฤฤฤฤู
	oPrint:Say( 085,291,STR0010,oArial06N)//"CGC (MF):"
	oPrint:Say( 085,325,cCGC,oArial06)
    
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEstoques existentes emณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oPrint:Say( 115,291,STR0011,oArial06N)//"ESTOQUES EXISTENTES EM:"
	oPrint:Say( 115,385,DtoC(mv_par01),oArial06)
		                                                   
	oPrint:Box( 140,020,170,820,"-2")  
	oPrint:Box( 140,020,170,618,"-2")  
	oPrint:Box( 140,020,170,518,"-2")  
	oPrint:Box( 140,020,170,468,"-2")  
	oPrint:Box( 140,020,170,118,"-2")  

	oPrint:Box( 158,618,170,820,"-2")  
	oPrint:Box( 158,618,170,718,"-2")  


	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณRealiza a impressao da numeracao da paginaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oPrint:Say( 121,60,Transform(StrZero(nPag,6),"@R 999.999"),oArial06,100,100,,0)

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณRealiza a Impressao dos Titulosณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู                                               
    oPrint:Say( 152,25,STR0012,oArial06N)//"CLASSIFICACAO"
	oPrint:Say( 167,30,STR0013,oArial06N)//"FISCAL"
	oPrint:Say( 152,121,STR0014,oArial06N)//"DISCRIMINACAO"   	
	oPrint:Say( 152,475,STR0015,oArial06N)//"UNIDADE"   	
	oPrint:Say( 152,541,STR0016,oArial06N)//"QUANTIDADE"   	
	oPrint:Say( 152,711,STR0017,oArial09N)//"VALORES"   	
	oPrint:Say( 167,641,STR0018,oArial06N)//"UNITARIO"   	
	oPrint:Say( 167,755,STR0019,oArial06N)//"TOTAL"   	
    
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณBox de Impressao dos Conteudosณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู			             

	oPrint:Box( 170,020,580,820,"-2")  
	oPrint:Box( 170,020,580,718,"-2")  
	oPrint:Box( 170,020,580,618,"-2")  
	oPrint:Box( 170,020,580,518,"-2")  
	oPrint:Box( 170,020,580,468,"-2")  
	oPrint:Box( 170,020,580,118,"-2")                                                                                                                                                                      
Return(.T.)  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTAFR110   บAutor  ณDanilo L Zanaga     บ Data ณ  23/11/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบParametrosณ cTipoTermo	Tipo do Termo (A)bertura (E)ncerramento		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบDesc.     ณ Chama funcao de impressao dos termos de acordo com o tipo  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function R110Termos(cTipoTermo)

Local cTermoAb	:= GetNewPar( "MV_TAFP7AB", "TAFP7AB.TRM" )
Local cTermoEn	:= GetNewPar( "MV_TAFP7EN", "TAFP7EN.TRM" )

Local nLargMax  := 220      

Default cTipoTermo := "A"
                              
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se foi solicitada a impressao dos termos e se o termo eh de ณ
//ณabertura                                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If cTipoTermo == "A"
	oPrint:StartPage()
		xFunImpTer( cTermoAb, nLargMax, cPerg )
	oPrint:EndPage()		
Endif                                       

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se foi solicitada a impressao dos termos e se o termo eh de ณ
//ณencerramento                                                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If cTipoTermo == "E"
	oPrint:StartPage()
		xFunImpTer( cTermoEn, nLargMax, cPerg )
	oPrint:EndPage()		
Endif                                       

Return ( Nil )          

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTAFR110   บAutor  ณDanilo L Zanaga     บ Data ณ  23/11/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบParametrosณ cAliasQry	Alias da query								  บฑฑ
ฑฑบ			 ณ cArq			Alias do arquivo temporario					  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบDesc.     ณ Adiciona registros na tabela temporaria                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AddTRB(cAliasQry,cArq)
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Alimenta arquivo temporario  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
	DbSelectArea( cAliasQry )
	( cAliasQry )->( DbGoTop( ) )
	While !(cAliasQry)->(eof())         		
	    //Verifica chave
	    //ALTERADO POR ROBERTO R.MEZZALIRA - 25/11/14 FAZER A QUEBRA PELO NCM+CODIGO
	    If (cArq)->(MsSeek((cAliasQry)->C0A_CODIGO+(cAliasQry)->C1L_CODIGO)) //(cAliasQry)->C1J_CODIGO))
 			//Acumula
			RecLock(cArq,.F.) 			 			
	  	    (cArq)->TRB_QUANTI += (cAliasQry)->C5B_QTD
	  	    (cArq)->TRB_VLRUNI += (cAliasQry)->C5B_VUNIT
	  	    (cArq)->TRB_VLRTOT += (cAliasQry)->C5B_VITEM     	     
 		Else 			 			
	 		RecLock(cArq,.T.)	  	           	  	       
	  	    (cArq)->TRB_CLASFI := (cAliasQry)->C0A_CODIGO       
	  	    (cArq)->TRB_CODIGO:= (cAliasQry)->C1L_CODIGO
	  	    (cArq)->TRB_DISCRI := ALLTRIM((cAliasQry)->C1L_CODIGO)+'  -  '+AllTrim((cAliasQry)->C0A_DESCRI)
	  	    (cArq)->TRB_UNIDAD := (cAliasQry)->C1J_CODIGO
	  	    (cArq)->TRB_QUANTI := (cAliasQry)->C5B_QTD
	  	    (cArq)->TRB_VLRUNI := (cAliasQry)->C5B_VUNIT
	  	    (cArq)->TRB_VLRTOT := (cAliasQry)->C5B_VITEM     	     
  	    EndIf	          			      	             	      	        	        	        	      	        	    
  	    (cArq)->(MsUnLock())	
		(cAliasQry)->(DbSkip()) 					 			      
	EndDo 
	(cAliasQry)->(DBCLOSEAREA())
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTAFR110   บAutor  ณDanilo L Zanaga     บ Data ณ  26/11/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cria a tabela temporaria para posterior inclusao de dados  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CriaTRB(cArq2)
Local	cAlias 	:= 	"TRB"
Local	cIndice	:=	''
Local	aStru	:=	{}

Default	cArq2	:=	''
	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCriacao da tabela temporariaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Empty( cArq2 )
	aStru	:=	{}		
	aAdd( aStru,{ cAlias+"_CLASFI",   "C",	008,	0 } )         
	aAdd( aStru,{ cAlias+"_CODIGO",   "C",060,	0 } )         
	aAdd( aStru,{ cAlias+"_DISCRI",   "C",	220,	0 } )
	aAdd( aStru,{ cAlias+"_UNIDAD",	   "C",	020,	0 } )
	aAdd( aStru,{ cAlias+"_QUANTI",	   "N",	018,	2 } )
	aAdd( aStru,{ cAlias+"_VLRUNI",	   "N",	018,	2 } )
	aAdd( aStru,{ cAlias+"_VLRTOT",	   "N",	018,	2 } )		
 
	cArq2	:=	CriaTrab(aStru)  
	//cIndice :=	"TRB_CLASFI+TRB_UNIDAD" 
	cIndice :=	"TRB_CLASFI+TRB_CODIGO"
	dbUseArea(.T.,__localdriver,cArq2,cAlias)	
	IndRegua(cAlias,cArq2,cIndice)

Else
	dbSelectArea(cAlias)
	dbCloseArea()
	Ferase(cArq2+GetDBExtension())
	Ferase(cArq2+OrdBagExt())
EndIf	
Return cAlias

