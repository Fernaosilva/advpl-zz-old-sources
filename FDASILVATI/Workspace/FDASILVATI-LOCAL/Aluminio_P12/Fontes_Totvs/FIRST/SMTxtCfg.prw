#Include "smtxtcfg.ch"
#Include "PROTHEUS.CH"
#INCLUDE "SDIC.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ SMInTxtCfg  ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chama as rotinas de leitura de arquivo texto gerado pelo        ³±±
±±³          ³ assistente de configuracao para a base de dadoss.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SMInTxtCfg( cPath )

DEFAULT cPath := ""
	
	// importa as configuracoes de e-mail
	ImpTxtEmail( cPath )
	
	// Importa as Moedas
	ImpTxtMoeda( cPath )
	
	// importa as Configuracoes Fiscais
	ImpTxtFiscal( cPath )
	
	// importa a mascara das categorias financeiras
	ImpTxtMascNat( cPath )
	
	// Importa os tipo de movimentacao
	ImpTxtCatFin( cPath )
	
	// Importa as contas bancarias
	ImpTxtBancos( cPath )
	                              
	// Importa os produtos
	ImpTxtProdutos( cPath )
	
	// Importa o Parametros de quebra
	ImpTxtQuebra( cPath )        
	
	// Importa os tipos de movimentacoes
	ImpTxtTipMov( cPath )
	
	// Importa as condicoes de pagamentos
	ImpTxtCondPagto( cPath )
	                                   
	// Importa o custo de entrada
	ImpTxtCustEnt( cPath )
	                      
	// Importa o nome das tabelas de preços de produtos
	ImpTxtTabPrec( cPath )
	
	// Importa especie de volumes
	ImpTxtEspecie( cPath )
	
	// Importa os tipos de notas fiscais
	ImpTxtNF( cPath )
	
	// Pre configura as TES conforme o ramo de atividade
	ImpTxtTES( cPath )
	
Return( .T. )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ SMOutTxtCfg ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chama as rotinas de geracao de arquivo texto gerado a partir da ³±±
±±³          ³ a base de dados para que o assistente de configuracao possa ler.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SMOutTxtCfg( cPath )
	
DEFAULT cPath := ""

	ExpTxtHelp( cPath )

	// Exporta as configuracoes de e-mail
	ExpTxtEmail( cPath )
	
	// Exporta as Moedas
	ExpTxtMoeda( cPath )
	
	// Exporta  as Configuracoes Fiscais
	ExpTxtFiscal( cPath )
	
	// Exporta  a mascara das categorias financeiras
	ExpTxtMascNat( cPath )
	
	// Exporta os tipo de movimentacao
	ExpTxtCatFin( cPath )
	
	// Exporta as contas bancarias
	ExpTxtBancos( cPath )
	                              
	// Exporta os produtos
	ExpTxtProdutos( cPath )
	
	// Exporta  o Parametros de quebra
	ExpTxtQuebra( cPath )        
	
	// Exporta os tipos de movimentacoes
	ExpTxtTipMov( cPath )
	
	// Exporta as condicoes de pagamentos
	ExpTxtCondPagto( cPath )
	                                   
	// Exporta  o custo de entrada
	ExpTxtCustEnt( cPath )
	                      
	// Exporta  o nome das tabelas de preços de produtos
	ExpTxtTabPrec( cPath )
	
	// Exporta  especie de volumes
	ExpTxtEspecie( cPath )
	
	// Exporta os tipos de notas fiscais
	ExpTxtNF( cPath )
	
	// gera a mascara das categorias financeiras padrao.
	ExpMascNatPadr( cPath )
	
	// gera as categorias financeiras padrao.
	ExpCatFinPadr( cPath ) 
	                      
	// gera os codigos de unidades de medidas padrao.
	ExpTxtCodUM( cPath )
		
Return( .T. )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImpTxtEmail ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Le o arquivo USERS.TXT com as configuracoes de email para o     ³±±
±±³          ³ First.                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpTxtEmail( cPath )
Local aRegistro := {}

DEFAULT cPath := ""

aRegistro := TxtReadFile( cPath + "users.txt" )

If ! empty( aRegistro )
	//e-mail	
	PutMV("MV_RELFROM" ,aRegistro[1][1] )
	
	//Nome da conta	
	PutMV("MV_RELACNT" ,aRegistro[1][2] )
	
	//Senha	
	PutMV("MV_RELPSW" ,aRegistro[1][3] )
	
	//Nome do servidor SMTP	
	PutMV("MV_RELSERV" ,aRegistro[1][4] )
EndIf
	
Return( NIL )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ExpTxtEmail     ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera o arquivo USERS.TXT com as configuracoes de email do First.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ExpTxtEmail( cPath )
Local cValor := ""
Local cLinha := ""
Local nHandle := 0

DEFAULT cPath := ""

If (nHandle := FCreate(cPath + "Users.txt"))== -1 
Else	
	//e-mail         
	cValor := GetMV("MV_RELFROM" )
	cLinha += ConvStr( cValor )
	
	//Nome da conta	      
	cValor := GetMV("MV_RELACNT" )
	cLinha += ";"+ ConvStr( cValor )
	
	//Senha	              
	cValor := GetMV("MV_RELPSW" )
	cLinha += ";"+ ConvStr( cValor )
	
	//Nome do servidor SMTP	
	cValor := GetMV("MV_RELSERV" )
	cLinha += ";"+ ConvStr( cValor )
	
	cLinha += CHR(13) + CHR(10)
	
	If FWrite( nHandle ,cLinha ,Len(cLinha) ) != Len(cLinha)
		// alert( "Erro na gravacao do registro no arquivo texto." )
	Endif
	FClose(nHandle)	
	
EndIf	                

Return( NIL )



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ExpTxtHelp  ³ Autor ³                       ³ Data ³   .  .     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Le o arquivo Help.TXT para o First.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ExpTxtHelp( cPath )

Local cLinha := ""
Local nHandle := 0

DEFAULT cPath := ""

If (nHandle := FCreate(cPath + "Help.txt"))== -1 
Else	
	//e-mail         
	cLinha := "http://"+AllTrim(CompanyInfo("HELPSERVER",""))+"/"

	If FWrite( nHandle ,cLinha ,Len(cLinha) ) != Len(cLinha)
		// alert( "Erro na gravacao do registro no arquivo texto." )
	Endif
	FClose(nHandle)	
	
EndIf	                

Return( NIL )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImpTxtMoeda ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Le o arquivo Moedas.TXT com os tipos de moedas para o First.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpTxtMoeda( cPath )

Local aRegistro := {}
Local nCount := 0
Local lNewEdt := .F.
Local aArea := {}

Private cPos := ""
 
DEFAULT cPath := ""

aRegistro := TxtReadFile( cPath + "moedas.txt" )

If ! empty( aRegistro )

	aArea := GetArea()
	dbSelectArea( "SM2" )
	
	For nCount := 1 to len(aRegistro)
	
		// Simbolo moeda
		PutMV("MV_SIMB"+alltrim(str(nCount)) ,aRegistro[nCount][1] )
		
		//Nome da moeda	
		PutMV("MV_MOEDA"+alltrim(str(nCount)) ,aRegistro[nCount][2] )
		
		If nCount > 1
			lNewEdt := If(dbSeek(xFilial("SM2")+DTOS(date()) ),.F.,.T.)
			RecLock("SM2",lNewEdt)
				cPos := alltrim(str(nCount))
				SM2->M2_DATA := date()
				SM2->&("M2_MOEDA"+cPos) := VAL(aRegistro[nCount][3])
				If lNewEdt == .T.
					SM2->M2_FILIAL := xFilial("SM2")
				Endif
			MsUnlock()
		Endif
	Next nCount
	restArea( aArea )
	
Endif

Return( NIL )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ExpTxtMoeda     ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera o arquivo MOEDAS.TXT com os tipos de moedas do First.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ExpTxtMoeda( cPath )
Local nCount := 0         
Local cLinha := ""
Local uValor 

Private cPos := ""

DEFAULT cPath := ""

If (nHandle := FCreate(cPath + "moedas.txt" ))== -1 
Else	
	dbselectarea("SM2")
	dbGoBottom()
	dbSeek(xFilial("SM2")+ DTOS(date()) )	
	For nCount := 1 to 5
		// Simbolo moeda
		uValor := GetMV("MV_SIMB" + alltrim(str( nCount )) )
		cLinha := ConvStr( uValor )	
		//Nome da moeda	
		uValor := GetMV("MV_MOEDA" + alltrim(str( nCount )) )
		cLinha += ";" + ConvStr( uValor )	

		If nCount > 1
			// cotacao
			cPos := alltrim(str(nCount))
			cLinha += ";" + alltrim(str(SM2->&("M2_MOEDA"+ cPos)))
		Else             
			cLinha += ";"
		EndIf
		cLinha += CHR(13) + CHR(10)	
		
		If FWrite( nHandle ,cLinha ,Len(cLinha) ) != Len(cLinha)
			// alert( "Erro na gravacao do registro no arquivo texto." )
		Endif
		
	Next nCount
	
	FClose(nHandle)	
	
EndIf
	
Return( NIL )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImpTxtFiscal³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Le o arquivo ESTADO.TXT com as configuracoes fiscais para o     ³±±
±±³          ³ First.                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpTxtFiscal( cPath )
Local aRegistro := {}
Local cValor	:= "" 

DEFAULT cPath := ""

aRegistro := TxtReadFile( cPath + "estado.txt" )

If ! empty( aRegistro )
	//Siga do Estado
	PutMV( "MV_ESTADO" ,aRegistro[1][1] )
	//ICMS Interna
	PutMV( "MV_ICMPAD" ,aRegistro[1][2] )
	
	cValor := alltrim(aRegistro[1][3])
	cValor := strzero(val(cValor),2)+",1"
	//No. dias pagto ICMS
	PutMV( "MV_ICMVENC" ,cValor )
	
	//ISS Interna
	PutMV( "MV_ALIQISS" ,aRegistro[1][4] )
	//Redução ICMS
	PutMV( "MV_BASERET" ,Iif( aRegistro[1][5]=='1','S','N') )
	
	//ramos de atividade do cliente
	PutMV("MV_ATIVIDA" ,aRegistro[1][6] )
	
	//Calcula ICMS em operacao de industria
	PutMV("MV_ICMSIND" ,aRegistro[1][7] )
	
EndIf
	
Return( NIL )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ExpTxtFiscal    ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera o arquivo ESTADO.TXT com as configuracoes fiscais do First.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ExpTxtFiscal( cPath )
Local cValor := ""
Local cLinha := ""
Local nHandle := 0

DEFAULT cPath := ""

If (nHandle := FCreate(cPath + "estado.txt" ))== -1 
Else	
	//Siga do Estado
	cValor := GetMV( "MV_ESTADO" )
	cLinha += cValor 
	//ICMS Interna
	cValor := GetMV( "MV_ICMPAD" )
	cLinha += ";" + ConvStr( cValor )
	//No. dias pagto ICMS
	cValor := GetMV( "MV_ICMVENC" )
	cLinha += ";" + left(ConvStr( cValor ),2)
	//ISS Interna
	cValor := GetMV( "MV_ALIQISS" )
	cLinha += ";" + ConvStr( cValor )
	//Redução ICMS
	cValor := GetMV( "MV_BASERET" )
	cLinha += ";" + Iif( ConvStr( cValor )=='S','1','2')
	
	//ramos de atividade do cliente
	cValor := GetMV( "MV_ATIVIDA" )
	cLinha += ";" + ConvStr( cValor )
	
	//Calcula ICMS em operacao de industria
	cValor := GetMV( "MV_ICMSIND" )
	cLinha += ";" + ConvStr( cValor )

	cLinha += CHR(13) + CHR(10)	
	
	If FWrite( nHandle ,cLinha ,Len(cLinha) ) != Len(cLinha)
			// alert( "Erro na gravacao do registro no arquivo texto." )
	Endif
	FClose(nHandle)	
	
EndIf

Return( NIL )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImpTxtMascNat ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Le o arquivo MASCNAT.TXT com a mascara das categorias financeiras ³±±
±±³          ³ para o First.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpTxtMascNat( cPath )
Local aRegistro := {}

DEFAULT cPath := ""

aRegistro := TxtReadFile( cPath + "Mascnat.txt" )

If ! empty( aRegistro )
	//Mascara	
	PutMV( "MV_MASCNAT" ,aRegistro[1][1] )
EndIf

Return( NIL )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ExpTxtMascNat   ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera o arquivo MASCNAT.TXT com a mascara das categorias financeiras ³±±
±±³          ³ do First.                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ExpTxtMascNat( cPath )
Local cValor := ""
Local cLinha := ""
Local nHandle := 0

DEFAULT cPath := ""

If (nHandle := FCreate(cPath + "Mascnat.txt" ))== -1 
Else	
	//Siga do Estado
	cValor := GetMV( "MV_MASCNAT" )
	cLinha += ConvStr( cValor )
	
	cLinha += CHR(13) + CHR(10)	
	
	If FWrite( nHandle ,cLinha ,Len(cLinha) ) != Len(cLinha)
		// alert( "Erro na gravacao do registro no arquivo texto." )
	Endif
	FClose(nHandle)	
EndIf

Return( NIL )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImpTxtCatFin  ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Le o arquivo CATEG.TXT com as categorias financeiras para o First.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpTxtCatFin( cPath )
Local aRegistro := {}
Local nCount := 0
Local aArea := {}

DEFAULT cPath := ""

aRegistro := TxtReadFile( cPath + "Categ.txt" )

If ! empty( aRegistro )
	aArea := GetArea()
	dbSelectArea( "SED" )
	
	For nCount := 1 to len(aRegistro)
		If ! dbSeek(xFilial("SED")+ aRegistro[nCount][1] )
			RecLock("SED",.T.)
				SED->ED_CODCAT := aRegistro[nCount][1]
				SED->ED_DESCRI := aRegistro[nCount][2]
				SED->ED_TPCART := aRegistro[nCount][3]
				SED->ED_FILIAL := xFilial("SED")
			MsUnlock()
		EndIf
		
	Next nCount
	restArea( aArea )
	
Endif

Return( NIL )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ExpTxtCatFin    ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera o arquivo CATEG.TXT com as categorias financeiras do First.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ExpTxtCatFin( cPath )
Local cLinha := "" 
Local aArea := {}

DEFAULT cPath := ""

If (nHandle := FCreate(cPath + "Categ.txt" ))== -1 
Else	
	aArea := GetArea()
	dbSelectArea( "SED" )
	xFilial("SED")
	while SED->ED_FILIAL == xFilial("SED") .And. ! SED->(eof())
		cLinha := ConvStr( SED->ED_CODCAT ) + ";"
		cLinha += ConvStr( SED->ED_DESCRI ) + ";"
		cLinha += ConvStr( SED->ED_TPCART ) 
		cLinha += CHR(13) + CHR(10)	
		dbSkip()	
		
		If FWrite( nHandle ,cLinha ,Len(cLinha) ) != Len(cLinha)
			// alert( "Erro na gravacao do registro no arquivo texto." )
		Endif
	End	
	restArea( aArea )
	FClose(nHandle)	

EndIf
	
Return( NIL )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImpTxtBancos  ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Le o arquivo BANCOS.TXT com os bancos para o First.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpTxtBancos( cPath )
Local aRegistro := {}
Local nCount 	:= 0
Local lNewEdt 	:= .F.
Local aArea 	:= {}
Local nTam 		:= 0
Local nSaldo 	:= 0
Local nSaldoInf := 0
Local nVlrMov   := 0
Local cTpMov 	:= ""
Local cHistori 	:= ""
Local cSinal 	:= ""
Local cVlrFmt	:= ""

DEFAULT cPath := ""

aRegistro := TxtReadFile( cPath + "bancos.txt" )

If ! empty( aRegistro )
	aArea := GetArea()
	For nCount := 1 to len(aRegistro)
	
		nTam := FieldDIC( "A6_BANCO" ,SD_FSIZE, "SA6" )
		aRegistro[nCount][1] := alltrim(aRegistro[nCount][1])
		aRegistro[nCount][1] := aRegistro[nCount][1] + space(nTam - len(aRegistro[nCount][1]))
		
		nTam := FieldDIC( "A6_AGENCIA" ,SD_FSIZE, "SA6" )
		aRegistro[nCount][2] := alltrim(aRegistro[nCount][2])
		aRegistro[nCount][2] := aRegistro[nCount][2] + space(nTam - len(aRegistro[nCount][2]))
		
		nTam := FieldDIC( "A6_CONTA" ,SD_FSIZE, "SA6" )
		aRegistro[nCount][3] := alltrim(aRegistro[nCount][3])
		aRegistro[nCount][3] := aRegistro[nCount][3] + space(nTam - len(aRegistro[nCount][3]))
		
		// cadastro de banco
		dbSelectArea( "SA6" )				
		lNewEdt := If(dbSeek(xFilial("SA6")+aRegistro[nCount][1]+aRegistro[nCount][2]+aRegistro[nCount][3] ),.F.,.T.)
		RecLock("SA6",lNewEdt)
			SA6->A6_BANCO 	:= aRegistro[nCount][1]
			SA6->A6_AGENCIA := aRegistro[nCount][2]
			SA6->A6_CONTA 	:= aRegistro[nCount][3]
			SA6->A6_NOME 	:= aRegistro[nCount][4]
			SA6->A6_FLUXO 	:= aRegistro[nCount][5]
			SA6->A6_MOEDA 	:= '1'
			SA6->A6_FILIAL  := xFilial("SA6")
		MsUnlock()
		            
		// novo saldo

		If type(aRegistro[nCount][6]) == "N"
			cVlrFmt	:= transform(aRegistro[nCount][6] ,"")
		Else
			cVlrFmt := aRegistro[nCount][6]
		Endif		
		
		cVlrFmt	:= strtran(cVlrFmt ,"," ,".")
		nSaldoInf := val(cVlrFmt)
		
		
		// Saldo atual		
		nSaldo := SmSldBanco(SA6->A6_BANCO,SA6->A6_AGENCIA,SA6->A6_CONTA,date() )
		
		// Valor a ser movimentado
		nVlrMov := nSaldoInf - nSaldo
		
		If nVlrMov <> 0
			If nVlrMov > 0
				cSinal := "+"
				cTpMov := 'R'
				If lNewEdt
					cHistori := STR0001
				Else                           
					cHistori := STR0002 
				Endif
				
			ElseIf nVlrMov < 0
				cSinal := "-"
				nVlrMov := nVlrMov *-1
				cTpMov := 'P'			
				cHistori := STR0002 
			Endif
			
			// movimentos bancarios
			dbSelectArea( "SE5" )
			lNewEdt := If(dbSeek(xFilial("SE5")+dtos(date())+aRegistro[nCount][1]+aRegistro[nCount][2]+aRegistro[nCount][3] ),.F.,.T.)
			RecLock("SE5",lNewEdt)
				SE5->E5_BANCO		:= aRegistro[nCount][1]
				SE5->E5_AGENCIA	:= aRegistro[nCount][2]
				SE5->E5_CONTA		:= aRegistro[nCount][3]
				SE5->E5_VALPAG 	:= nVlrMov
				SE5->E5_RECPAG		:=	cTpMov
				SE5->E5_MOVBCO		:=	'1'
				SE5->E5_HISTORI	:=	cHistori 
				SE5->E5_DATA		:=	Date()
				SE5->E5_CODCAT		:=	''
				SE5->E5_FILIAL		:= xFilial("SE5")
				SE5->E5_FLUXO		:= "1" //"Sim"
				SE5->E5_DTCRED	:=	Date()
			MsUnlock()
			        
			// Atualiza Saldo Bancario
			SmAtuSalBco(aRegistro[nCount][1] ,aRegistro[nCount][2] ,aRegistro[nCount][3],date(),nVlrMov ,cSinal )
		EndIf	
	Next nCount
	restArea( aArea )
	
Endif

Return( NIL )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ExpTxtBancos    ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera o arquivo Bancos.TXT com as contas bancarias do First.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ExpTxtBancos( cPath )
Local cLinha := "" 
Local aArea := {}

DEFAULT cPath := ""

If (nHandle := FCreate(cPath + "BANCOS.txt" ))== -1 
Else	
	aArea := GetArea()
	dbSelectArea( "SA6" )
	xFilial("SA6")
	while SA6->A6_FILIAL == xFilial("SA6") .And. ! SA6->(eof())
		// Cadastro de banco
		dbSelectArea( "SA6" )
		cLinha := ConvStr( SA6->A6_BANCO ) + ";"
		cLinha += ConvStr( SA6->A6_AGENCIA ) + ";"
		cLinha += ConvStr( SA6->A6_CONTA ) + ";"
		cLinha += ConvStr( SA6->A6_NOME ) + ";"
		cLinha += ConvStr( SA6->A6_FLUXO ) + ";"
		
		// Procura saldo bancario 
		nSaldo := SmSldBanco(SA6->A6_BANCO,SA6->A6_AGENCIA,SA6->A6_CONTA,date() )
		                                                                                       
		cLinha += ConvStr( nSaldo )
//		cLinha += ConvStr( SmSldBanco( SA6->A6_BANCO ,SA6->A6_AGENCIA ,SA6->A6_CONTA ,date()) )
		
		cLinha += CHR(13) + CHR(10)	
		SA6->(dbSkip())
		
		If FWrite( nHandle ,cLinha ,Len(cLinha) ) != Len(cLinha)
			// alert( "Erro na gravacao do registro no arquivo texto." )
		Endif
	End	
	restArea( aArea )
	FClose(nHandle)	

EndIf
	
Return( NIL )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImpTxtProdutos³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Le o arquivo PRODUTOS.TXT com os produtos para o First.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpTxtProdutos( cPath )
Local aRegistro  := {}
Local nCount     := 0
Local lNewEdt    := .F.
Local aArea      := {}
Local aSaldo     := {}
Local nSaldo     := 0
Local lFound     := .F.
Local cMsExp
DEFAULT cPath := ""

aRegistro := TxtReadFile( cPath + "produtos.txt" )

If ! empty( aRegistro )
	aArea := GetArea()
	For nCount := 1 to len(aRegistro)
		// Cadastro de produ1to
		dbSelectArea( "SB1" )
		lNewEdt := If(dbSeek(xFilial("SB1")+aRegistro[nCount][1] ),.F.,.T.)
		RecLock("SB1",lNewEdt)
			SB1->B1_CODPROD := aRegistro[nCount][1]
			SB1->B1_DESCRI 	:= aRegistro[nCount][2]
			SB1->B1_TIPO 	:= aRegistro[nCount][3]
			SB1->B1_CODUM 	:= aRegistro[nCount][4]
			SB1->B1_LOCAL 	:= aRegistro[nCount][5]
			SB1->B1_FILIAL  := xFilial("SB1")
		MsUnlock()
		    
		// Saldo inicial do produto
		dbSelectArea( "SB9" )
		lNewEdt := If(dbSeek(xFilial("SB9")+aRegistro[nCount][1] ),.F.,.T.)
		RecLock("SB9",lNewEdt)
			SB9->B9_CODPROD := aRegistro[nCount][1]
			SB9->B9_LOCAL 	:= aRegistro[nCount][5]
			SB9->B9_QINI	:= VAL(aRegistro[nCount][6])
			SB9->B9_FILIAL  := xFilial("SB9")
		MsUnlock()

		// saldo em estoque
		aSaldo := SMCalEst( SB9->B9_CODPROD ,SB9->B9_LOCAL ,Ctod("31/12/49","ddmmyy"),SB9->B9_LOTE)
		nSaldo := aSaldo[1]  // quantidade

		If SMSeekSB2( SB9->B9_CODPROD ,SB9->B9_LOCAL,"",SB9->B9_LOTE,SB9->B9_DTVALID ,SB9->B9_DTFABRI)
			lFound := SB2->B2_QATU	!= nSaldo
			cMsExp := SB2->B2_MSEXP
			RecLock("SB2",.F.)
			SB2->B2_QATU	:= nSaldo
			SB2->B2_FILIAL := xFilial("SB2")
			If !lFound
				SB2->B2_MSEXP := cMsExp
			EndIf
			MsUnlock()
		EndIf
			
	Next nCount
	If lFound
		SmIntegEst()//Envia Saldo em Estoque dos produtos para PDV
	EndIf
	restArea( aArea )
	
Endif
Return( NIL )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ExpTxtProdutos  ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera o arquivo PRODUTOS.TXT com os produtos do First.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ExpTxtProdutos( cPath )
Local cLinha := "" 
Local aArea := {}
Local aSaldo := {}
Local nSaldo := 0

DEFAULT cPath := ""

If (nHandle := FCreate(cPath + "produtos.txt" ))== -1 
Else	
	aArea := GetArea()
	dbSelectArea( "SB1" )
	xFilial("SB1")
	while SB1->B1_FILIAL == xFilial("SB1") .And. ! SB1->(eof())
		dbSelectArea( "SB1" )
		cLinha := ConvStr( SB1->B1_CODPROD ) + ";"
		cLinha += ConvStr( SB1->B1_DESCRI ) + ";"
		cLinha += ConvStr( SB1->B1_TIPO ) + ";"
		cLinha += ConvStr( SB1->B1_CODUM ) + ";"
		cLinha += ConvStr( SB1->B1_LOCAL ) + ";"
		
		// Retorna o Saldo inicial por Produto/Local 
		aSaldo := SMCalEst( SB1->B1_CODPROD ,SB1->B1_LOCAL ,Ctod("31/12/49","ddmmyy"),SB9->B9_LOTE)
		nSaldo := aSaldo[1]  // quantidade

		cLinha += ConvStr( nSaldo )
		
		cLinha += CHR(13) + CHR(10)	
		SB1->(dbSkip())
		
		If FWrite( nHandle ,cLinha ,Len(cLinha) ) != Len(cLinha)
			// alert( "Erro na gravacao do registro no arquivo texto." )
		Endif
	End	
	restArea( aArea )
	FClose(nHandle)

EndIf

Return( NIL )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImpTxtQuebra  ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Le o arquivo ESTQUEBR.TXT com os parametros de quebra para o      ³±±
±±³          ³ First.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpTxtQuebra( cPath )
Local aRegistro := {}

DEFAULT cPath := ""

aRegistro := TxtReadFile( cPath + "EstQuebr.txt" )

If ! empty( aRegistro )
	//Lote econômico OP	
	PutMv("MV_QUEBROP" ,Iif( aRegistro[1][1]=='1' ,'S','N') )
	//Lote econômico SC	      
	PutMv("MV_QUEBRSC" ,Iif( aRegistro[1][2]=='1','S','N') )
EndIf
	
Return( NIL )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ExpTxtQuebra    ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera o arquivo ESTQUEBR.TXT com os parametros de quebra do First.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ExpTxtQuebra( cPath )
Local cValor := ""
Local cLinha := ""
Local nHandle := 0

DEFAULT cPath := ""

If (nHandle := FCreate(cPath + "EstQuebr.txt" ))== -1 
Else	
	//Lote econômico OP	
	cValor := GetMv( "MV_QUEBROP" )
	cLinha += Iif( ConvStr( cValor )=='S','1','2')
	//Lote econômico SC	      
	cValor := GetMv( "MV_QUEBRSC" )
	cLinha += ";" + Iif( ConvStr( cValor )=='S','1','2')
	cLinha += CHR(13) + CHR(10)	
	
	If FWrite( nHandle ,cLinha ,Len(cLinha) ) != Len(cLinha)
		// alert( "Erro na gravacao do registro no arquivo texto." )
	Endif
	
	FClose(nHandle)	
	
EndIf

Return( NIL )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImpTxtTipMov  ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Le o arquivo TM.TXT com os tipos de movimentacao para o First.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpTxtTipMov( cPath )
Local nCount := 0
Local aRegistro := {}
Local lNewEdt := .F.
Local aArea := {}

DEFAULT cPath := ""

aRegistro := TxtReadFile( cPath + "TM.txt" )

If ! empty( aRegistro )
	aArea := GetArea()
	dbSelectArea( "SF5" )
	For nCount := 1 to len(aRegistro)

		lNewEdt := If(dbSeek(xFilial("SF5")+aRegistro[nCount][2] ),.F.,.T.)
		RecLock("SF5",lNewEdt)
			SF5->F5_TIPO 	:= aRegistro[nCount][1]
			SF5->F5_CODTM 	:= aRegistro[nCount][2]
			SF5->F5_DESCRI 	:= aRegistro[nCount][3]
			SF5->F5_ATUEMP 	:= aRegistro[nCount][4]
			SF5->F5_FILIAL  := xFilial("SF5")
		MsUnlock()
		
	Next nCount
	restArea( aArea )
	
Endif
Return( NIL )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ExpTxtTipMov    ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera o arquivo TM.TXT com os tipos de movimentacao do First.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ExpTxtTipMov( cPath )
Local cLinha := "" 
Local aArea := {}

DEFAULT cPath := ""

If (nHandle := FCreate(cPath + "TM.txt" ))== -1 
Else	
	aArea := GetArea()
	dbSelectArea( "SF5" )
	xFilial("SF5")
	while SF5->F5_FILIAL == xFilial("SF5") .And. ! SF5->(eof())
		cLinha := ConvStr( SF5->F5_TIPO  ) + ";"
		cLinha += ConvStr( SF5->F5_CODTM ) + ";"
		cLinha += ConvStr( SF5->F5_DESCRI ) + ";"
		cLinha += ConvStr( SF5->F5_ATUEMP ) 
		cLinha += CHR(13) + CHR(10)	
		dbSkip()	
		
		If FWrite( nHandle ,cLinha ,Len(cLinha) ) != Len(cLinha)
			// alert( "Erro na gravacao do registro no arquivo texto." )
		Endif
	End	
	restArea( aArea )
	FClose(nHandle)	

EndIf
	
Return( NIL )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImpTxtCondPagto ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Le o arquivo COND.TXT com as condicoes de pagamento para o First.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpTxtCondPagto( cPath )
Local aRegistro := {}
Local nCount := 0
Local lNewEdt := .F.
Local aArea := {}

DEFAULT cPath := ""

aRegistro := TxtReadFile( cPath + "Cond.txt" )

If ! empty( aRegistro )
	aArea := GetArea()
	dbSelectArea( "SE6" )
	xFilial("SE6")
	For nCount := 1 to len(aRegistro)
		lNewEdt := If(dbSeek(xFilial("SE6")+aRegistro[nCount][2] ),.F.,.T.)
		RecLock("SE6",lNewEdt)
			SE6->E6_TIPO 	:= aRegistro[nCount][1]
			SE6->E6_CODCND 	:= aRegistro[nCount][2]
			SE6->E6_DESCRI 	:= aRegistro[nCount][3]
			SE6->E6_COND 	:= aRegistro[nCount][4]
			SE6->E6_FILIAL  := xFilial("SE6")
		MsUnlock()
		
	Next nCount
	restArea( aArea )
	
Endif

Return( NIL )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ExpTxtCondPagto ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera o arquivo COND.TXT com as condicoes de pagamento do First.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ExpTxtCondPagto( cPath )
Local cLinha := "" 
Local aArea := {}

DEFAULT cPath := ""

If (nHandle := FCreate(cPath + "Cond.txt" ))== -1 
Else	
	aArea := GetArea()
	dbSelectArea( "SE6" )
	xFilial("SE6")
	while SE6->E6_FILIAL == xFilial("SE6") .And. ! SE6->(eof())
		cLinha := ConvStr( SE6->E6_TIPO ) + ";"
		cLinha += ConvStr( SE6->E6_CODCND ) + ";"
		cLinha += ConvStr( SE6->E6_DESCRI ) + ";"
		cLinha += ConvStr( SE6->E6_COND ) 
		cLinha += CHR(13) + CHR(10)	
		dbSkip()	
		
		If FWrite( nHandle ,cLinha ,Len(cLinha) ) != Len(cLinha)
			// alert( "Erro na gravacao do registro no arquivo texto." )
		Endif
	End	
	restArea( aArea )
	FClose(nHandle)	

EndIf

Return( NIL )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImpTxtCustEnt   ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Le o arquivo COMENT.TXT com o custo de entrada para o First.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpTxtCustEnt( cPath )
Local aRegistro := {}

DEFAULT cPath := ""

aRegistro := TxtReadFile( cPath + "comcent.txt" )

If ! empty( aRegistro )
	//Parametrização do custo de entrada	
	PutMv( "MV_CUSENT" ,aRegistro[1][1] )
Endif

Return( NIL )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ExpTxtCustEnt   ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera o arquivo COMCENT.TXT com o custo de entrada do First.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ExpTxtCustEnt( cPath )
Local cValor := ""
Local cLinha := ""
Local nHandle := 0

DEFAULT cPath := ""

If (nHandle := FCreate(cPath + "Comcent.txt" ))== -1 
Else	
	//Parametrização do custo de entrada	
	cValor := GetMv( "MV_CUSENT" )
	cLinha += ConvStr( cValor )
	cLinha += CHR(13) + CHR(10)	
	If FWrite( nHandle ,cLinha ,Len(cLinha) ) != Len(cLinha)
		// alert( "Erro na gravacao do registro no arquivo texto." )
	Endif
	FClose(nHandle)	
EndIf

Return( NIL )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImpTxtTabPrec   ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Le o arquivo TABPRC.TXT com os nomes das tabelas de precos para o   ³±±
±±³          ³ First.                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpTxtTabPrec( cPath )
Local aRegistro := {}

DEFAULT cPath := ""

aRegistro := TxtReadFile( cPath + "tabprc.txt" )

If ! empty( aRegistro )
	//Descrição da tabela 1	
	PutMv("MV_PRCVEN1" ,aRegistro[1][1] )

	//Descrição da tabela 2	
	PutMv( "MV_PRCVEN2" ,aRegistro[1][2] ) 
	
	//Descrição da tabela 3	
	PutMv( "MV_PRCVEN3" ,aRegistro[1][3] ) 
	
Endif

Return( NIL )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ExpTxtTabPrec   ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera o arquivo TABPRC.TXT com os nomes das tabelas de preco do      ³±±
±±³          ³ First.                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ExpTxtTabPrec( cPath )
Local cValor := ""
Local cLinha := ""
Local nHandle := 0

DEFAULT cPath := ""

If (nHandle := FCreate(cPath + "tabprc.txt" ))== -1 
Else	
	//Descrição da tabela 1	
	cValor := GetMv("MV_PRCVEN1" )
	cLinha += ConvStr( cValor )

	//Descrição da tabela 2	
	cValor := GetMv( "MV_PRCVEN2" )
	cLinha += ";" + ConvStr( cValor )
	
	//Descrição da tabela 3	
	cValor := GetMv( "MV_PRCVEN3" )
	cLinha += ";" + ConvStr( cValor )

	cLinha += CHR(13) + CHR(10)
	
	If FWrite( nHandle ,cLinha ,Len(cLinha) ) != Len(cLinha)
		// alert( "Erro na gravacao do registro no arquivo texto." )
	Endif
	FClose(nHandle)	
EndIf

Return( NIL )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImpTxtEspecie   ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Le o arquivo FATESP.TXT com a especie de volume para os documentos  ³±±
±±³          ³ de saida utilizados no First.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpTxtEspecie( cPath )
Local aRegistro := {}

DEFAULT cPath := ""

aRegistro := TxtReadFile( cPath + "fatesp.txt" )

If ! empty( aRegistro )
	//Parametrização da especie no documento de saida
	PutMv( "MV_ESPPADS" ,aRegistro[1][1] )
Endif

Return( NIL )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ExpTxtEspecie   ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera o arquivo FATESP.TXT com a especie de volume para os documentos³±±
±±³          ³ de saida utilizados no First.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ExpTxtEspecie( cPath )
Local cValor := ""
Local cLinha := ""
Local nHandle := 0

DEFAULT cPath := ""

If (nHandle := FCreate(cPath + "fatesp.txt" ))== -1 
Else	
	//Parametrização da especie no documento de saida
	cValor := GetMv( "MV_ESPPADS" )
	cLinha += ConvStr( cValor )
	
	cLinha += CHR(13) + CHR(10)

	If FWrite( nHandle ,cLinha ,Len(cLinha) ) != Len(cLinha)
		// alert( "Erro na gravacao do registro no arquivo texto." )
	Endif
	FClose(nHandle)	
EndIf

Return( NIL )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImpTxtNF        ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Le o arquivo FATDOC.TXT com as series e respectivamente a numeracao ³±±
±±³          ³ das notas fiscais para o First.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpTxtNF( cPath )
Local aRegistro := {}
Local nCount := 0
Local cValor := "" 

DEFAULT cPath := ""

aRegistro := TxtReadFile( cPath + "fatdoc.txt" )

If ! empty( aRegistro )
	For nCount := 1 to len(aRegistro)
		cValor += ConvStr( aRegistro[nCount][1] )
		cValor += "=" + ConvStr( aRegistro[nCount][2] ) + ";"
	Next nCount
	cValor := Substr(cValor,0,Len(cValor)-1)
	
	//Parametrização da especie no documento de saida
	PutMv( "MV_NUMNF" ,cValor )
	
Endif

Return( NIL )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ExpTxtNF        ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera o arquivo FATDOC.TXT com as series e respectivamente a         ³±±
±±³          ³ numeracao das notas fiscais do First.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ExpTxtNF( cPath )
Local cValor := ""
Local cLinha := ""
Local cSeparador := ""
Local cAttrib := ""
Local nHandle := 0

DEFAULT cPath := ""

If (nHandle := FCreate(cPath + "fatdoc.txt" ))== -1 
Else	
	cSeparador := ";"
	cAttrib := "="
	//Parametrização da especie no documento de saida
	cValor := GetMv( "MV_NUMNF" )
	cValor += cSeparador
	While At(cSeparador,cValor)>0 
		// obtem a serie e a numeracao da serie
		cLinha := Substr(cValor,1,At(cSeparador,cValor)-1)
		
		// monta a serie e a numeracao da serie separado por ponto-e-virgula(;)
		cLinha := StrTran(cLinha ,cAttrib ,cSeparador)
		cLinha += CHR(13) + CHR(10)
	
		If FWrite( nHandle ,cLinha ,Len(cLinha) ) != Len(cLinha)
			// alert( "Erro na gravacao do registro no arquivo texto." )
		Endif
		cValor := Substr(cValor,At(cSeparador,cValor)+1,Len(cValor)-At(cSeparador,cValor))
	End
	FClose(nHandle)	
EndIf

Return( NIL )
  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ TxtReadFile ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao que le arquivo texto e retorna um array.                 ³±±
±±³          ³ Linha eh um registro                                            ³±±
±±³          ³ ponto-e-virgula é um campo                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TxtReadFile( cFileTXT )
Local aAuxText := {}
Local cSeparador := ""
Local cLinha := ""
Local nCampo := 0

// arquivo existe?                             
If File( cFileTXT )
	// arquivo em uso
	If FT_FUSE( cFileTXT ) == -1 
	Else
		aAuxText := {}
		cSeparador := ";"
		FT_FGOTOP()
		While !FT_FEOF()
			// le uma linha do arquivo texto
			cLinha := FT_FREADLN()
			cLinha += ";"
			AADD(aAuxText,{})
			nCampo := 1
			While At(cSeparador,cLinha)>0
				
				aAdd(aAuxText[Len(aAuxText)],Substr(cLinha,1,At(cSeparador,cLinha)-1))
				nCampo ++
				cLinha := StrTran(Substr(cLinha,At(cSeparador,cLinha)+1,Len(cLinha)-At(cSeparador,cLinha)),'"','')
			End
			If Len(AllTrim(cLinha)) > 0
				aAdd(aAuxText[Len(aAuxText)],StrTran(Substr(cLinha,1,Len(cLinha)),'"','') )
			Endif	
			FT_FSKIP()
		End
		FT_FUSE()
			  
	EndIf
EndIf
		
Return( aAuxText )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ConvStr     ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 20.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Converte o valor passado em string.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ConvStr( uValor )
Local cValor := ""

	If ( ValType(uValor) == 'D' )                     
		cValor := Dtoc(uValor)
	ElseIf ( ValType(uValor) == 'N' )
		cValor	:= AllTrim( Str(uValor) )
	ElseIf ( ValType(uValor) == 'L' )
		cValor	:= Iif( cValor , '.T.', '.F.' )
	Else
		cValor := AllTrim( uValor )
	EndIf
	
Return( cValor )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ImpTxtTES    ³ Autor ³ Edson Maricate        ³ Data ³ 10.06.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria o arquivo de TES a partir das configuracoes Iniciais.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ImpTxtTES(cPath)

Local aTES := {}
Local nCount := 0
Local nPos := 0
Local nAchou := 0
Local lNewEdt := .F.                    

Local cRamoAtiv := GetMV( "MV_ATIVIDA" )
Local nICMSInd := GetMV( "MV_ICMSIND" )

/*---------------------------------------------------------------------------------------------------------
\\	aTES[x][01]	"ICS"			Define o ramo de Atividade que aceita o TES (I=Industria,C=comercio,S=Servicos)
\\	aTES[x][02]	SF4->F4_COD		Codigo do Tipo de Entrada e Saida
\\	aTES[x][03]	SF4->F4_TIPO	Tipo do TES
\\	aTES[x][04]	SF4->F4_DESCRI	Descricao do Tipo de Entrada e Saida
\\	aTES[x][05]	SF4->F4_DUPLIC	Indica se o o TES ira gerar Duplicatas a  Pagar ( Compras ) ou Receber ( Vendas ) no Financeiro
\\	aTES[x][06]	SF4->F4_ESTOQUE Indica se o o TES atualiza o Estoque
\\	aTES[x][07]	SF4->F4_CF		Codigo Fiscal de Operacao
\\	aTES[x][08]	SF4->F4_TESDV	Codigo do TES de Devolucao a ser utilizado automaticamente nas Notas Fiscais de Devolucao.
\\	aTES[x][09]	SF4->F4_ICM		Indica se o TES calcula ICMS.
\\	aTES[x][10]	SF4->F4_IPI		Indica se o TES calcula IPI.
\\	aTES[x][11]	SF4->F4_INCIDE	Indica se incide IPI na base de ICMS.
\\	aTES[x][12]	SF4->F4_COMPL	Indica se calcula ICMS Complementar na compra de Material de consumo de outros Estados da federacao.
\\	aTES[x][13]	SF4->F4_IPIFRET Indica se incide IPI no Frete.
\\	aTES[x][14]	SF4->F4_ISS		Indica se calcula ISS.
\\	aTES[x][15]	SF4->F4_INCSOL	Define se agrega o valor do ICMS Solidario no Total da NF.
\\	aTES[x][16]	SF4->F4_DESPIPI Define se as despesas acessorias compoem
\\	aTES[x][17]	SF4->F4_CREDICM Indica se o TES credita ICMS.
\\	aTES[x][18]	SF4->F4_CREDIPI Indica se o TES credita o IPI
\\	aTES[x][19]	SF4->F4_BASEIPI Percentual para Base IPI.
\\	aTES[x][20]	SF4->F4_BASEICM Percentual para Base ICMS
\\	aTES[x][21]	SF4->F4_SITTRIB Codigo da Tributacao do ICMS
\\	aTES[x][22]	SF4->F4_AGREG	Agrega valor do ICMS na mercadoria
\\	aTES[x][23]	SF4->F4_PISCOF	Indica se o TES calcula PIS/COFINS
\\	aTES[x][24]	SF4->F4_PISCRED Indica se o TES credita PIS/COFINS
\\	aTES[x][25]	SF4->F4_BASEPIS Perc.Reducao PIS
\\	aTES[x][26]	SF4->F4_BASECOF Perc.Reducao COFINS
--------------------------------------------------------------------------------------------------------*/

If ! Empty(cRamoAtiv)

	/*
	ENTRADAS
	*/
	aAdd( aTes ,{"ICS" ,"010","1","COMP. MATERIAL PARA USO/CONSUMO"                    ,"1","1","1556","","1","1","2","2","2","2","2","2","2","2",0,0,"","","3","2",0,0})
	aAdd( aTes ,{"S"   ,"020","1","COMPRA PARA UTILIZACAO NA PRESTACAO DE SERVICO"     ,"1","1","1126","","1","1","2","2","2","2","2","2","2","2",0,0,"","","4","2",0,0})
	aAdd( aTes ,{"I"   ,"030","1","COMPRA P/ INDUSTRIALIZACAO"                         ,"1","1","1101","","1","1","2","2","2","2","2","2","1","2",0,0,"","","3","1",0,0})
	aAdd( aTes ,{"C"   ,"040","1","COMPRA P/ REVENDA"                                  ,"1","1","1102","","1","1","2","2","2","2","2","2","1","2",0,0,"","","3","2",0,0})
	
	/* AQUISICAO DE SERVICO DE TRANSPORTE */
	aAdd( aTes ,{"I"   ,"050","1","AQUISICAO DE SERVICO DE TRANSPORTE ESTAB. INDUSTR"  ,"1","2","1352","","2","2","2","2","2","1","2","2","2","2",0,0,"","","4","2",0,0})
	aAdd( aTes ,{"C"   ,"051","1","AQUISICAO DE SERVICO DE TRANSPORTE ESTAB. COMERCI"  ,"1","2","1353","","2","2","2","2","2","1","2","2","2","2",0,0,"","","4","2",0,0})
	
	aAdd( aTes ,{"ICS" ,"060","1","COMPRA ATIVO IMOB."                                 ,"1","2","1551","","1","1","2","2","2","2","2","2","2","2",0,0,"","","3","2",0,0})
	
	/* devolucao de venda */
	aAdd( aTes ,{"ICS" ,"070","1","DEVOLUCAO DE VENDA DE BEM DO ATIVO IMOBILIZADO"     ,"1","2","1553","","1","1","2","2","2","2","2","2","2","2",0,0,"","","3","2",0,0})
	aAdd( aTes ,{"ICS" ,"071","1","DEVOLUCAO DE VENDA DE PRODUCAO DO ESTABELECIMENTO"  ,"2","1","1201","","1","1","2","2","2","2","2","2","2","2",0,0,"","","3","2",0,0})
	aAdd( aTes ,{"ICS" ,"072","1","DEVOLUCAO DE VENDA MERC. ADQUIRIDA / RECEB. TERC"   ,"2","2","1202","","1","2","2","2","2","2","2","2","2","2",0,0,"","","3","2",0,0})
	
	aAdd( aTes ,{"ICS" ,"080","1","REC. MERC. EM CONSIG"                               ,"2","2","1917","","1","2","2","2","2","2","2","2","2","2",0,0,"","","4","2",0,0})
	aAdd( aTes ,{"ICS" ,"090","1","DEVOLUCAO MERCADORIA REMETIDA EM CONSIGNACAO MERC." ,"2","2","1918","","1","2","2","2","2","2","2","2","2","2",0,0,"","","3","2",0,0})
	aAdd( aTes ,{"ICS" ,"100","1","ENTRADA DE BONIFICACAO, DOACAO OU BRINDE"           ,"2","1","1910","","1","2","2","2","2","2","2","2","2","2",0,0,"","","3","2",0,0})
	aAdd( aTes ,{"ICS" ,"110","1","COMPL. CUSTO DE COMPRA PARA INDUSTRIALIZACAO"       ,"1","2","1101","","1","1","2","2","2","2","2","2","1","1",0,0,"","","3","2",0,0})
	aAdd( aTes ,{"C"   ,"120","1","RETORNO DE REMESSA PARA VENDA FORA DO ESTABELECIME" ,"2","1","1904","","1","2","2","2","2","2","2","2","2","2",0,0,"","","3","2",0,0})
	aAdd( aTes ,{"ICS" ,"130","1","RETORNO DE MERCADORIA OU BEM REMETIDO PARA CONSERT" ,"2","1","1916","","1","1","2","2","2","2","2","2","2","2",0,0,"","","3","1",0,0})
	
	/*
	
	SAIDAS
	
	*/
	
	/* vendas */
	aAdd( aTes ,{"IC"  ,"510","2","VENDA DE PRODUCAO DO ESTABELECIMENTO"               ,"1","1","5101","","1","1","2","2","2","2","2","2","2","2",0,0,"","","3","2",0,0})
	aAdd( aTes ,{"C"   ,"511","2","VENDAS DE MERC. ADQUIRIDAS E/OU RECEBIDAS DE TERCE" ,"1","2","5102","","1","1","2","2","2","2","2","2","2","2",0,0,"","","3","2",0,0})
	
	aAdd( aTes ,{"ICS" ,"520","2","VENDA SERVICOS"                                     ,"1","2","5949","","2","2","2","2","2","1","2","2","2","2",0,0,"","","4","2",0,0})
	aAdd( aTes ,{"I"   ,"530","2","VENDA DE PRODUCAO ESTAB. REMET. CONSIGNACAO INDUST" ,"1","1","5111","","1","1","2","2","2","2","2","2","2","2",0,0,"","","3","2",0,0})
	aAdd( aTes ,{"C"   ,"540","2","REMESSA PARA VENDA FORA DO ESTABELECIMENTO"         ,"2","1","5904","","1","1","2","2","2","2","2","2","2","2",0,0,"","","3","2",0,0})
	aAdd( aTes ,{"IC"  ,"550","2","REMESSA EM BONIFICACAO DOACAO OU BRINDE"            ,"2","1","5910","","1","1","2","2","2","2","2","2","2","2",0,0,"","","3","2",0,0})
	aAdd( aTes ,{"I"   ,"560","2","INDUSTRIALIZACAO EFETUADA PARA OUTRA EMPRESA"       ,"1","1","5124","","1","1","2","2","2","2","2","2","2","2",0,0,"","","3","2",0,0})
	aAdd( aTes ,{"ICS" ,"570","2","REMESSA EM BONIFICACAO DOACAO OU BRINDE"            ,"2","1","5910","","1","1","2","2","2","2","2","2","2","2",0,0,"","","3","2",0,0})
	
	/* devolucao */
	aAdd( aTes ,{"I"   ,"580","2","DEVOLUCAO DE COMPRA PARA INDUSTRIALIZACAO"          ,"2","1","5201","","1","2","2","2","2","2","2","2","2","2",0,0,"","","3","2",0,0})
	aAdd( aTes ,{"C"   ,"581","2","DEVOLUCAO DE COMPRA PARA COMERCIALIZACAO"           ,"2","1","5202","","1","2","2","2","2","2","2","2","2","2",0,0,"","","3","2",0,0})
	
	aAdd( aTes ,{"ICS" ,"590","2","VENDA DE BEM DO ATIVO IMOBILIZADO"                  ,"1","2","5551","","1","2","2","2","2","2","2","2","2","2",0,0,"","","3","2",0,0})
	aAdd( aTes ,{"ICS" ,"600","2","MATERIAL PROMOCIONAL"                               ,"2","1","5910","","1","1","2","2","2","2","2","2","2","2",0,0,"","","3","2",0,0})
	aAdd( aTes ,{"ICS" ,"610","2","REMESSA DE MERCADORIA OU BEM PARA CONSERTO OU REPA" ,"2","1","5915","","2","2","2","2","2","2","2","2","2","2",0,0,"","","3","2",0,0})
	
	/* venda para zona franca */
	aAdd( aTes ,{"I"   ,"620","2","VENDA MERC. RECEBIDA TERC. DESTINADA A Z.FRANCA"    ,"1","1","5110","","1","1","2","2","2","2","2","2","2","2",0,0,"","","3","2",0,0})
	aAdd( aTes ,{"I"   ,"621","2","VENDA PRODUCAO DO ESTAB. DESTINADA A Z.FRANCA DE"   ,"1","1","5109","","1","1","2","2","2","2","2","2","2","2",0,0,"","","3","2",0,0})
	
	/* venda consignacao */
	aAdd( aTes ,{"I"   ,"630","2","VENDA DE PRODUCAO ESTAB. REMET. CONSIGNACAO INDUST" ,"1","1","5111","","1","1","2","2","2","2","2","2","2","2",0,0,"","","3","2",0,0})
	aAdd( aTes ,{"C"   ,"631","2","VENDA PRODUCAO ESTAB. REMET. CONSIGNACAO MERCANTIL" ,"1","1","5113","","1","1","2","2","2","2","2","2","2","2",0,0,"","","3","2",0,0})
	
	/* venda terceiros consignacao */
	aAdd( aTes ,{"C"   ,"650","2","VENDA MERC. RECEB. TERCEIROS REMET. CONSIGNACAO ME" ,"1","2","5114","","1","2","2","2","2","2","2","2","2","2",0,0,"","","3","2",0,0})
	aAdd( aTes ,{"C"   ,"661","2","VENDA MERC. RECEB. TERCEIROS RECEB. CONSIGNACAO ME" ,"1","2","5115","","1","2","2","2","2","2","2","2","2","2",0,0,"","","3","2",0,0})
	aAdd( aTes ,{"I"   ,"662","2","VENDA MERC. RECEB. TERCEIROS REMET. CONSIGNACAO IN" ,"1","2","5112","","1","2","2","2","2","2","2","2","2","2",0,0,"","","3","2",0,0})
	
	aAdd( aTes ,{"ICS" ,"670","2","DEVOLUCAO DE COMPRA DE MATERIAL DE USO OU CONSUMO"  ,"2","2","5556","","1","2","2","2","2","2","2","2","2","2",0,0,"","","3","2",0,0})
	aAdd( aTes ,{"IC"  ,"680","2","REMESSA PARA VENDA FORA DO ESTABELECIMENTO"         ,"2","1","5904","","1","2","2","2","2","2","2","2","2","2",0,0,"","","3","2",0,0})
	
	aArea := GetArea()
	dbSelectArea( "SF4" )
	
	For nCount := 1 to len(aTes)
			
		nAchou := 0
		// verifica se o ramo de atividade do cliente utiliza a TES
		For nPos := 1 to len(cRamoAtiv)	
			nAchou := At( substr( cRamoAtiv ,nPos ,1 ) ,aTES[nCount][01] )
			If nAchou > 0
				Exit
			EndIf
		Next nPos
		
		If nAchou > 0
	
			lNewEdt := IIf(dbSeek(xFilial("SF4")+aTES[nCount][02] ),.F.,.T.)
			RecLock("SF4",lNewEdt)
				SF4->F4_COD		:= aTES[nCount][02]
				SF4->F4_TIPO	:= aTES[nCount][03]
				SF4->F4_DESCRI	:= aTES[nCount][04]	
				SF4->F4_DUPLIC	:= aTES[nCount][05]
				SF4->F4_ESTOQUE := aTES[nCount][06]
				SF4->F4_CF		:= aTES[nCount][07]
				SF4->F4_TESDV	:= aTES[nCount][08]
				
				// Calcula ICMS nas operacoes de industria, conforme 
				// informado no assistente de configuracao
				IF (nICMSInd > 0) .AND. (At("I" ,aTES[nCount][01])>0)
					SF4->F4_ICM		:= alltrim(Str(nICMSInd))
				Else                                   
					SF4->F4_ICM		:= aTES[nCount][09]
				EndIf

				SF4->F4_IPI		:= aTES[nCount][10]
				SF4->F4_INCIDE	:= aTES[nCount][11]
				SF4->F4_COMPL	:= aTES[nCount][12]
				SF4->F4_IPIFRET	:= aTES[nCount][13]
				SF4->F4_ISS		:= aTES[nCount][14]				
				SF4->F4_INCSOL	:= aTES[nCount][15]			
				SF4->F4_DESPIPI := aTES[nCount][16]
				SF4->F4_CREDICM := aTES[nCount][17]
				SF4->F4_CREDIPI := aTES[nCount][18]
				SF4->F4_BASEIPI := aTES[nCount][19]
				SF4->F4_BASEICM := aTES[nCount][20]
				SF4->F4_SITTRIB := aTES[nCount][21]
				SF4->F4_AGREG	:= aTES[nCount][22]
				SF4->F4_PISCOF	:= aTES[nCount][23]
				SF4->F4_PISCRED := aTES[nCount][24]
				SF4->F4_BASEPIS := aTES[nCount][25]
				SF4->F4_BASECOF := aTES[nCount][26]
				SF4->F4_FILIAL  := xFilial("SF4")
			MsUnlock()
		EndIf
	Next nCount
	restArea( aArea )
EndIf

Return( .T. )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ExpMascNatPadr  ³ Autor ³ Reynaldo T. Miyashita ³ Data ³ 05.07.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera o arquivo MASCNAT1.TXT com a mascara das categorias            ³±±
±±³          ³ financeiras padrao do First.                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ExpMascNatPadr( cPath )
Local cValor := ""
Local cLinha := ""
Local nHandle := 0

DEFAULT cPath := ""

If (nHandle := FCreate(cPath + "Mascnat1.txt" ))== -1 
Else	
	//mascara das categorias financeiras
	cValor := "222"
	cLinha += ConvStr( cValor )
	
	cLinha += CHR(13) + CHR(10)	
	
	If FWrite( nHandle ,cLinha ,Len(cLinha) ) != Len(cLinha)
		// alert( "Erro na gravacao do registro no arquivo texto." )
	Endif
	FClose(nHandle)	
EndIf

Return( NIL )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ExpCatFinPadr³ Autor ³ Reynaldo Miyashita    ³ Data ³ 02.07.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria o arquivo texto com as categorias financeiras padrao.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ExpCatFinPadr( cPath )
Local cLinha := "" 
Local nCount := 0
Local aCatFin := {}

DEFAULT cPath := ""

aAdd( aCatFin ,{ "01"     ,"Receitas"                                  ,"1"})
aAdd( aCatFin ,{ "0101"   ,"Receitas Operacionais"                     ,"1"})
aAdd( aCatFin ,{ "0102"   ,"Receitas Projetos"                         ,"1"})
aAdd( aCatFin ,{ "0103"   ,"Receitas Administração"                    ,"1"})
aAdd( aCatFin ,{ "0104"   ,"Receitas Relacionamento"                   ,"1"})
aAdd( aCatFin ,{ "0105"   ,"Reembolsáveis"                             ,"1"})
aAdd( aCatFin ,{ "0106"   ,"Receitas Aluguel"                          ,"1"})
aAdd( aCatFin ,{ "0107"   ,"Receitas Marketing"                        ,"1"})
aAdd( aCatFin ,{ "0108"   ,"Receitas Financeiras"                      ,"1"})
aAdd( aCatFin ,{ "0109"   ,"Impostos Retidos"                          ,"1"})
aAdd( aCatFin ,{ "010901" ,"IR retido por terceiros"                   ,"1"})
aAdd( aCatFin ,{ "010902"  ,"COFINS retido por terceiros"              ,"1"})
aAdd( aCatFin ,{ "010903"  ,"PIS retido por terceiros"                 ,"1"})
aAdd( aCatFin ,{ "010904"  ,"CSSL retido por terceiros"                ,"1"})
                                                                      
aAdd( aCatFin ,{ "02"     ,"Custo Operacional"                         ,"2"})
aAdd( aCatFin ,{ "0201"   ,"Custo Grupo I"                             ,"0"})
aAdd( aCatFin ,{ "0202"   ,"Custo Grupo II"                            ,"0"})
aAdd( aCatFin ,{ "0203"   ,"Custo Grupo III"                           ,"0"})
aAdd( aCatFin ,{ "0204"   ,"Custo Grupo IV"                            ,"0"})
aAdd( aCatFin ,{ "0210"   ,"Custo Cartão de Crédito"                   ,"2"})
aAdd( aCatFin ,{ "0220"   ,"Comissões"                                 ,"2"})
                                                                      
aAdd( aCatFin ,{ "03"     ,"Despesas MO"                               ,"2"})
aAdd( aCatFin ,{ "0301"   ,"Salário Líquido"                           ,"2"})
aAdd( aCatFin ,{ "0302"   ,"RV"                                        ,"2"})
aAdd( aCatFin ,{ "0303"   ,"INSS"                                      ,"2"})
aAdd( aCatFin ,{ "0304"   ,"FGTS"                                      ,"2"})
aAdd( aCatFin ,{ "0305"   ,"IR Folha"                                  ,"2"})
aAdd( aCatFin ,{ "0306"   ,"Assistência Médica"                        ,"2"})
aAdd( aCatFin ,{ "0307"   ,"Assistência Odontológica"                  ,"2"})
aAdd( aCatFin ,{ "0308"   ,"Seguro de Vida"                            ,"2"})
aAdd( aCatFin ,{ "0309"   ,"Empréstimos"                               ,"2"})
aAdd( aCatFin ,{ "0310"   ,"Ticket Refeição"                           ,"2"})
aAdd( aCatFin ,{ "0311"   ,"Vale Transporte"                           ,"2"})
aAdd( aCatFin ,{ "0312"   ,"Contribuição Sindical"                     ,"2"})
aAdd( aCatFin ,{ "0313"   ,"Treinamento"                               ,"2"})
aAdd( aCatFin ,{ "0314"   ,"Auxílio Moradia"                           ,"2"})
aAdd( aCatFin ,{ "0315"   ,"Auxílio Enfermidade"                       ,"2"})
aAdd( aCatFin ,{ "0316"   ,"Auxílio Escola"                            ,"2"})
aAdd( aCatFin ,{ "0317"   ,"Outros Benefícios"                         ,"2"})
aAdd( aCatFin ,{ "0318"   ,"Provisão Férias"                           ,"8"})
aAdd( aCatFin ,{ "0319"   ,"Provisão 13 Salário"                       ,"8"})
aAdd( aCatFin ,{ "0320"   ,"Rescisão"                                  ,"2"})
aAdd( aCatFin ,{ "0321"   ,"Temporários"                               ,"2"})
aAdd( aCatFin ,{ "0322"   ,"Estagiários"                               ,"2"})
aAdd( aCatFin ,{ "0323"   ,"Terceirização Grupo I"                     ,"2"})
aAdd( aCatFin ,{ "0324"   ,"Terceirização Grupo II"                    ,"2"})
aAdd( aCatFin ,{ "0325"   ,"Terceirização Grupo III"                   ,"2"})
aAdd( aCatFin ,{ "0326"   ,"Terceirização Grupo IV"                    ,"2"})
aAdd( aCatFin ,{ "0399"   ,"Outros - MO"                               ,"2"})
                                                                      
aAdd( aCatFin ,{ "04"     ,"Despesas Fixas"                            ,"2"})
aAdd( aCatFin ,{ "0401"   ,"Aluguel / Cond / IR"                       ,"2"})
aAdd( aCatFin ,{ "0402"   ,"Seguro"                                    ,"2"})
aAdd( aCatFin ,{ "0403"   ,"IPTU / Outras Taxas"                       ,"2"})
aAdd( aCatFin ,{ "0404"   ,"Telefone"                                  ,"2"})
aAdd( aCatFin ,{ "0405"   ,"Telefone Celular"                          ,"2"})
aAdd( aCatFin ,{ "0406"   ,"Internet"                                  ,"2"})     
aAdd( aCatFin ,{ "0407"   ,"Água"                                      ,"2"})
aAdd( aCatFin ,{ "0408"   ,"Luz"                                       ,"2"})
aAdd( aCatFin ,{ "0409"   ,"Gás"                                       ,"2"})
aAdd( aCatFin ,{ "0410"   ,"Serviços Contábeis"                        ,"2"})
aAdd( aCatFin ,{ "0411"   ,"Informática"                               ,"2"})
aAdd( aCatFin ,{ "0412"   ,"Leasing Equipamentos"                      ,"2"})
aAdd( aCatFin ,{ "0413"   ,"Leasing Veículos"                          ,"2"})
aAdd( aCatFin ,{ "0414"   ,"Aluguéis de Equipamento"                   ,"2"})
aAdd( aCatFin ,{ "0415"   ,"Jornais e Revistas"                        ,"2"})
aAdd( aCatFin ,{ "0416"   ,"Aluguéis Outros"                           ,"2"})
aAdd( aCatFin ,{ "0417"   ,"Serviços de Segurança"                     ,"2"})
aAdd( aCatFin ,{ "0418"   ,"Contratos Fixos - Manutenção"              ,"2"})
aAdd( aCatFin ,{ "0499"   ,"Outros IR retido na fonte"                 ,"2"})
                                                                      
aAdd( aCatFin ,{ "05"     ,"Despesas Variáveis"                        ,"2"})
aAdd( aCatFin ,{ "0501"   ,"Caixa Administrativo"                      ,"2"})
aAdd( aCatFin ,{ "0502"   ,"Despesas Reembolsáveis"                    ,"2"})
aAdd( aCatFin ,{ "0503"   ,"Despesas Financeiras"                      ,"2"})
aAdd( aCatFin ,{ "0504"   ,"Adm - Associação de Classe"                ,"2"})
aAdd( aCatFin ,{ "0505"   ,"Adm - Desp. Bancárias"                     ,"2"})
aAdd( aCatFin ,{ "0506"   ,"Adm - Correspondência"                     ,"2"})
aAdd( aCatFin ,{ "0507"   ,"Adm - Marcas e Patentes"                   ,"2"})
aAdd( aCatFin ,{ "0508"   ,"Adm - Xerox"                               ,"2"})
aAdd( aCatFin ,{ "0509"   ,"Adm - Serviços de Entrega"                 ,"2"})
aAdd( aCatFin ,{ "0510"   ,"Suprimento Limpeza / Copa"                 ,"2"})
aAdd( aCatFin ,{ "0511"   ,"Suprimento Serviços Gerais"                ,"2"})
aAdd( aCatFin ,{ "0512"   ,"Suprimento Escritório"                     ,"2"})
aAdd( aCatFin ,{ "0513"   ,"Suprimento Material Gráfico"               ,"2"})
aAdd( aCatFin ,{ "0514"   ,"Desp. Estacionamento"                      ,"2"})
aAdd( aCatFin ,{ "0515"   ,"Desp. Frota Combustível"                   ,"2"})
aAdd( aCatFin ,{ "0516"   ,"Desp. Frota Oficina"                       ,"2"})
aAdd( aCatFin ,{ "0517"   ,"Desp. Frota IPVA / Seguros"                ,"2"})
aAdd( aCatFin ,{ "0518"   ,"Desp. Frota Licenciamento"                 ,"2"})
aAdd( aCatFin ,{ "0519"   ,"Manutenção Equipamentos"                   ,"2"})
aAdd( aCatFin ,{ "0520"   ,"Manutenção Prédio"                         ,"2"})
aAdd( aCatFin ,{ "0521"   ,"Serviços de Advocacia"                     ,"2"})
aAdd( aCatFin ,{ "0522"   ,"Desp. Marketing e Propaganda"              ,"2"})
aAdd( aCatFin ,{ "0523"   ,"Eventos e Divulgação"                      ,"2"})
aAdd( aCatFin ,{ "0524"   ,"Assessoria de Imprensa"                    ,"2"})
aAdd( aCatFin ,{ "0525"   ,"Brindes / Folhetos"                        ,"2"})
aAdd( aCatFin ,{ "0526"   ,"Serviços de Terceiros"                     ,"2"})
aAdd( aCatFin ,{ "0527"   ,"Depreciação"                               ,"9"})
aAdd( aCatFin ,{ "0528"   ,"PDD - Devedores Duvidosos"                 ,"8"})
aAdd( aCatFin ,{ "0599"   ,"Outras Variáveis"                          ,"2"})
                                                                      
aAdd( aCatFin ,{ "06"     ,"Impostos"                                  ,"2"})
aAdd( aCatFin ,{ "0601"   ,"CPMF"                                      ,"2"})
aAdd( aCatFin ,{ "0602"   ,"ICMS(ECF)"                                 ,"2"})
aAdd( aCatFin ,{ "0603"   ,"COFINS"                                    ,"2"})
aAdd( aCatFin ,{ "0604"   ,"PIS"                                       ,"2"})
aAdd( aCatFin ,{ "0605"   ,"ISS"                                       ,"2"})
aAdd( aCatFin ,{ "0606"   ,"IR"                                        ,"2"})
aAdd( aCatFin ,{ "0607"   ,"CSSL"                                      ,"2"})
aAdd( aCatFin ,{ "0608"   ,"Taxas Municipais"                          ,"2"})
aAdd( aCatFin ,{ "0609"   ,"Taxas Estaduais"                           ,"2"})
aAdd( aCatFin ,{ "0699"   ,"Outros Impostos"                           ,"2"})
                                                                      
aAdd( aCatFin ,{ "07"     ,"Pro-Labore"                                ,"2"})
aAdd( aCatFin ,{ "0701"   ,"PL - ADM I"                                ,"2"})
aAdd( aCatFin ,{ "0702"   ,"PL - ADM II"                               ,"2"})
aAdd( aCatFin ,{ "0703"   ,"PL - ADM III"                              ,"2"})
aAdd( aCatFin ,{ "0704"   ,"PL - ADM IV"                               ,"2"})
aAdd( aCatFin ,{ "0705"   ,"INSS - PL"                                 ,"2"})
aAdd( aCatFin ,{ "0706"   ,"IR - PL"                                   ,"2"})
                                                                      
aAdd( aCatFin ,{ "08"     ,"Distribuição de Lucros"                    ,"6"})
aAdd( aCatFin ,{ "0801"   ,"DL - Sócio I"                              ,"6"})
aAdd( aCatFin ,{ "0802"   ,"DL - Sócio II"                             ,"6"})
aAdd( aCatFin ,{ "0803"   ,"DL - Sócio III"                            ,"6"})
aAdd( aCatFin ,{ "0804"   ,"DL - Sócio IV"                             ,"6"})
                                                                      
aAdd( aCatFin ,{ "09"     ,"Estoque"                                   ,"4"})
aAdd( aCatFin ,{ "0901"   ,"Compras do Grupo I"                        ,"4"})
aAdd( aCatFin ,{ "0902"   ,"Compras do Grupo II"                       ,"4"})
aAdd( aCatFin ,{ "0903"   ,"Compras do Grupo III"                      ,"4"})
aAdd( aCatFin ,{ "0904"   ,"Compras do Grupo IV"                       ,"4"})
                                                                      
aAdd( aCatFin ,{ "10"     ,"Ativos"                                    ,"3"})
aAdd( aCatFin ,{ "1001"   ,"Investimento Inicial"                      ,"3"})
aAdd( aCatFin ,{ "1002"   ,"Equipamentos"                              ,"3"})
aAdd( aCatFin ,{ "1003"   ,"Móveis"                                    ,"3"})
aAdd( aCatFin ,{ "1004"   ,"Acessórios"                                ,"3"})
aAdd( aCatFin ,{ "1005"   ,"Informática"                               ,"3"})
aAdd( aCatFin ,{ "1006"   ,"Veículos"                                  ,"3"})
aAdd( aCatFin ,{ "1099"   ,"Outros Investimentos"                      ,"3"})
                                                                      
aAdd( aCatFin ,{ "11"     ,"Realização de Provisões"                   ,"5"})
aAdd( aCatFin ,{ "1101"   ,"13 Salário antecipado"                     ,"5"})
aAdd( aCatFin ,{ "1102"   ,"13 Salário líquido"                        ,"5"})
aAdd( aCatFin ,{ "1103"   ,"13 INSS"                                   ,"5"})
aAdd( aCatFin ,{ "1104"   ,"13 IR na Folha"                            ,"5"})
aAdd( aCatFin ,{ "1105"   ,"Férias Realizadas"                         ,"5"})
aAdd( aCatFin ,{ "1106"   ,"Baixa PDD - Dev. Duvidosos"                ,"5"})
               
//             
// Investimento na Incorporação Imobiliária
//             
aAdd( aCatFin ,{ "50"     ,"Investimento na Aquisição"                 ,"3"})
aAdd( aCatFin ,{ "5001"   ,"Imóvel"                                    ,"3"})
aAdd( aCatFin ,{ "5002"   ,"Impostos e Taxas da Aquisição"             ,"3"})
aAdd( aCatFin ,{ "5003"   ,"Incorporação"                              ,"3"})
aAdd( aCatFin ,{ "5004"   ,"Despesas advocaticias"                     ,"3"})
                                                                      
aAdd( aCatFin ,{ "51"     ,"Fase I - Projetos"                         ,"3"})
aAdd( aCatFin ,{ "5101"   ,"Projetos"                                  ,"3"})
aAdd( aCatFin ,{ "510101" ,"Projeto Arquitetônico"                     ,"3"})
aAdd( aCatFin ,{ "510102" ,"Projeto Elétrico"                          ,"3"})
aAdd( aCatFin ,{ "510103" ,"Projeto Estrutural"                        ,"3"})
aAdd( aCatFin ,{ "510104" ,"Projeto Fundações / Arrimo"                ,"3"})
aAdd( aCatFin ,{ "510105" ,"Projeto de Terraplanagem"                  ,"3"})
aAdd( aCatFin ,{ "510106" ,"Projeto Hidráulico"                        ,"3"})
aAdd( aCatFin ,{ "510107" ,"Projeto de Paisagismo"                     ,"3"})
aAdd( aCatFin ,{ "510108" ,"Projeto de Segurança / Comunicação Visual" ,"3"})
aAdd( aCatFin ,{ "510109" ,"Projetos Mecânicos"                        ,"3"})
aAdd( aCatFin ,{ "510110" ,"Projeto Lógico / Som / Comunicação"        ,"3"})
aAdd( aCatFin ,{ "510111" ,"Projeto de Iluminação"                     ,"3"})
aAdd( aCatFin ,{ "510112" ,"Projeto de Decoração"                      ,"3"})
aAdd( aCatFin ,{ "510113" ,"Projeto de Instalação Específica"          ,"3"})
aAdd( aCatFin ,{ "510114" ,"Taxas e Impostos de aprovação"             ,"3"})
aAdd( aCatFin ,{ "510115" ,"Consultorias Específicas"                  ,"3"})
aAdd( aCatFin ,{ "510199" ,"Outros Projetos"                           ,"3"})
                
aAdd( aCatFin ,{ "5102"   ,"Serviços Preliminares"                     ,"3"})
aAdd( aCatFin ,{ "510201" ,"Levantamento Topográfico e afins"          ,"3"})
aAdd( aCatFin ,{ "510202" ,"Limpeza do terreno"                        ,"3"})
aAdd( aCatFin ,{ "510203" ,"Sondagem"                                  ,"3"})
aAdd( aCatFin ,{ "510204" ,"Outros - Serviços Preliminares"            ,"3"})
                
aAdd( aCatFin ,{ "52"     ,"Fase II - Infra-estrutura básica"          ,"3"})
aAdd( aCatFin ,{ "5201"   ,"Instalação do Canteiro de Obra"            ,"3"})
aAdd( aCatFin ,{ "5202"   ,"Manejo da vegetação"                       ,"3"})
aAdd( aCatFin ,{ "5203"   ,"Licença Ambiental"                         ,"3"})
aAdd( aCatFin ,{ "5204"   ,"Demolição"                                 ,"3"})
aAdd( aCatFin ,{ "5205"   ,"Terraplanagem"                             ,"3"})
aAdd( aCatFin ,{ "5206"   ,"Muro de Arrimo"                            ,"3"})
aAdd( aCatFin ,{ "5207"   ,"Drenagem"                                  ,"3"})
aAdd( aCatFin ,{ "5208"   ,"Fundação"                                  ,"3"})
                
aAdd( aCatFin ,{ "53"     ,"Fase III - Estrutura"                      ,"3"})
aAdd( aCatFin ,{ "5301"   ,"Estrutura"                                 ,"3"})
aAdd( aCatFin ,{ "5302"   ,"Paredes e Painéis"                         ,"3"})
aAdd( aCatFin ,{ "5303"   ,"Cobertura e Telhado"                       ,"3"})
aAdd( aCatFin ,{ "5304"   ,"Impermeabilização"                         ,"3"})
                
aAdd( aCatFin ,{ "54"     ,"Fase IV - Revestimento e Instalações"      ,"3"})
aAdd( aCatFin ,{ "5401"   ,"Revestimentos Internos"                    ,"3"})
aAdd( aCatFin ,{ "5402"   ,"Revestimentos Externos"                    ,"3"})
aAdd( aCatFin ,{ "5403"   ,"Instalações Hidráulicas"                   ,"3"})
aAdd( aCatFin ,{ "5404"   ,"Instalações Elétricas"                     ,"3"})
                
aAdd( aCatFin ,{ "55"     ,"Fase V - Acabamento"                       ,"3"})
aAdd( aCatFin ,{ "5501"   ,"Esquadrias Metálicas"                      ,"3"})
aAdd( aCatFin ,{ "5502"   ,"Esquadrias Madeira"                        ,"3"})
aAdd( aCatFin ,{ "5503"   ,"Ferragens"                                 ,"3"})
aAdd( aCatFin ,{ "5504"   ,"Pisos"                                     ,"3"})
aAdd( aCatFin ,{ "5505"   ,"Paredes"                                   ,"3"})
aAdd( aCatFin ,{ "5506"   ,"Teto"                                      ,"3"})
aAdd( aCatFin ,{ "5506"   ,"Louças e Metais"                           ,"3"})
aAdd( aCatFin ,{ "5507"   ,"Vidros e Fechamentos"                      ,"3"})
aAdd( aCatFin ,{ "5508"   ,"Pintura"                                   ,"3"})
aAdd( aCatFin ,{ "5509"   ,"Área Externa"                              ,"3"})
                         
aAdd( aCatFin ,{ "56"     ,"Fase VI - Instalações e Automatização"     ,"3"})
aAdd( aCatFin ,{ "5601"   ,"Instalações Mecânicas / Outros"            ,"3"})
aAdd( aCatFin ,{ "560101" ,"Elevadores"                                ,"3"})
aAdd( aCatFin ,{ "560102" ,"Ar condicionado"                           ,"3"})
aAdd( aCatFin ,{ "560103" ,"Incêndio"                                  ,"3"})
aAdd( aCatFin ,{ "560104" ,"Segurança / Comunicação visual"            ,"3"})
aAdd( aCatFin ,{ "560105" ,"Aquecimento"                               ,"3"})
aAdd( aCatFin ,{ "5602"   ,"Instalações Lógicas / Comunicação"         ,"3"})
aAdd( aCatFin ,{ "560201" ,"Rede Interna"                              ,"3"})
aAdd( aCatFin ,{ "560202" ,"Comunicação"                               ,"3"})
aAdd( aCatFin ,{ "560203" ,"Som"                                       ,"3"})
aAdd( aCatFin ,{ "5603"   ,"Instalações específicas"                   ,"3"})
                
aAdd( aCatFin ,{ "57"     ,"Fase VII - Entrega"                        ,"3"})
aAdd( aCatFin ,{ "5701"   ,"Paisagismo"                                ,"3"})
aAdd( aCatFin ,{ "5702"   ,"Limpeza"                                   ,"3"})
                                                                         
aAdd( aCatFin ,{ "58"     ,"Fase VIII - Decoração"                     ,"3"})
aAdd( aCatFin ,{ "5801"   ,"Mobiliário"                                ,"3"})
aAdd( aCatFin ,{ "5802"   ,"Iluminação"                                ,"3"})
aAdd( aCatFin ,{ "5803"   ,"Objetos de Arte"                           ,"3"})
aAdd( aCatFin ,{ "5804"   ,"Cortinas"                                  ,"3"})
aAdd( aCatFin ,{ "5805"   ,"Tapeçaria"                                 ,"3"})
aAdd( aCatFin ,{ "5806"   ,"Utensílios"                                ,"3"})
aAdd( aCatFin ,{ "5807"   ,"Tecidos"                                   ,"3"})
                
aAdd( aCatFin ,{ "59"     ,"Administração"                             ,"3"})
aAdd( aCatFin ,{ "5901"   ,"Taxa de Administração"                     ,"3"})
aAdd( aCatFin ,{ "5902"   ,"Despesas Reembolsáveis"                    ,"3"})
                                                                          
aAdd( aCatFin ,{ "60"     ,"Finalização"                               ,"3"})                
aAdd( aCatFin ,{ "6001"   ,"ISS"                                       ,"3"})
aAdd( aCatFin ,{ "6002"   ,"Habite-se"                                 ,"3"})
aAdd( aCatFin ,{ "6003"   ,"INSS"                                      ,"3"})
aAdd( aCatFin ,{ "6004"   ,"Registro de Imóveis"                       ,"3"})
aAdd( aCatFin ,{ "6005"   ,"Licenças"                                  ,"3"})
aAdd( aCatFin ,{ "6006"   ,"Convenção e especificação condomínio"      ,"3"})
aAdd( aCatFin ,{ "6007"   ,"Outras Despesas"                           ,"3"})
                
aAdd( aCatFin ,{ "61"     ,"Aporte de Capital e Empréstimos"           ,"7"})
aAdd( aCatFin ,{ "6101"   ,"Aporte Sócio I"                            ,"7"})
aAdd( aCatFin ,{ "6102"   ,"Aporte Sócio II"                           ,"7"})
aAdd( aCatFin ,{ "6103"   ,"Aporte Sócio III"                          ,"7"})
aAdd( aCatFin ,{ "6104"   ,"Aporte Sócio IV"                           ,"7"})
aAdd( aCatFin ,{ "6105"   ,"Aporte Sócio V"                            ,"7"})
aAdd( aCatFin ,{ "6106"   ,"Aporte Sócio VI"                           ,"7"})
aAdd( aCatFin ,{ "6107"   ,"Aporte Sócio VII"                          ,"7"})
aAdd( aCatFin ,{ "6108"   ,"Aporte Sócio VIII"                         ,"7"})
aAdd( aCatFin ,{ "6109"   ,"Aporte Sócio IX"                           ,"7"})
aAdd( aCatFin ,{ "6110"   ,"Aporte Sócio X"                            ,"7"})
aAdd( aCatFin ,{ "6111"   ,"Empréstimos"                               ,"7"}) 
aAdd( aCatFin ,{ "6112"   ,"Pagamento de empréstimos"                  ,"6"})
	
If (nHandle := FCreate(cPath + "Categ1.txt" ))== -1 
Else	
	For nCount := 1 to len(aCatFin)
		cLinha := aCatFin[nCount][1] + ";"
		cLinha += aCatFin[nCount][2] + ";"
		cLinha += aCatFin[nCount][3]
		cLinha += CHR(13) + CHR(10)	
		
		If FWrite( nHandle ,cLinha ,Len(cLinha) ) != Len(cLinha)
			// alert( "Erro na gravacao do registro no arquivo texto." )
		Endif
	Next nCount
	
	FClose(nHandle)	

EndIf
	
Return( aCatFin )    

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ExpTxtCodUM	   ³ Autor ³ Thiago Cachello	   ³ Data ³ 02.06.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera o arquivo CODUM.TXT com as unidades de medidas		 		   ³±±  
±±³			 ³ cadastradas no First para validacao no cadastro de produtos.		   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ExpTxtCodUM( cPath )
Local cLinha := "" 
Local aArea := {}

DEFAULT cPath := ""

If (nHandle := FCreate(cPath + "Codum.txt" ))== -1 
Else	
	aArea := GetArea()
	dbSelectArea( "SAH" )
	xFilial("SAH")
	while SAH->AH_FILIAL == xFilial("SAH") .And. ! SAH->(eof())
		cLinha := ConvStr( SAH->AH_CODUM ) + ";"
   		cLinha += ConvStr( SAH->AH_DESCRI )
		cLinha += CHR(13) + CHR(10)	
		dbSkip()	
		
		If FWrite( nHandle ,cLinha ,Len(cLinha) ) != Len(cLinha)
			// alert( "Erro na gravacao do registro no arquivo texto." )
		Endif
	End	                                
	restArea( aArea )
	FClose(nHandle)	

EndIf
	
Return( NIL )
