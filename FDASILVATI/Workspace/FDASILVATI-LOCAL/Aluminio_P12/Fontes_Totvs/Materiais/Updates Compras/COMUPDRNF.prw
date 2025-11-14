#Include 'Protheus.ch'

//FILIAL
#DEFINE X3_USADO_NAOUSADO 		"€€€€€€€€€€€€€€€"
#DEFINE X3_RES					"€€"

//OBRIGATORIO-NAO ALTERAVEL
#DEFINE X3_USADO_OBRIGATO 		"€€€€€€€€€€€€€€ "
#DEFINE X3_RES_NAO_ALT			"Ü+"

//VIRTUAL

#DEFINE X3_USADO_VIRTUAL			"€€€€€€€€€€€€€€ "
#DEFINE X3_RES_VIRTUAL			"’€" 
 
//NORMAL
#DEFINE X3_USADO_NORMAL			"€€€€€€€€€€€€€€ "
#DEFINE X3_RES_NORMAL			"šA" 

//OBRIGATORIO-ALTERAVEL
#DEFINE X3_USADO_OBRIG_ALT 		"€€€€€€€€€€€€€€ " 
#DEFINE X3_RESEROBRIG 			"…€"
 
//OBRIGATORIO - NAO USADO 
#DEFINE X3_USADO_OBRINAOU 		"€€€€€€€€€€€€€€°" 
#DEFINE X3_RES_NAO_USADO			"…€"

/*/{Protheus.doc}ComUpdRnf
Função para a criação da SX3    
@return aSX3, array, array com os registros de campos da SX3 

@author Carlos Capeli
@since  30/08/2016
		 
/*/

Main Function ComUpdRnf()

// As atualizacoes de dicionario referentes ao REINF devem ser feitas chamando o update UPDREINF.
// Este fonte foi criado para manter separadas as funcoes referenets ao modulo de Compras para futura manutencao

Alert("Para atualização dos campos referentes ao REINF, utilize o update UPDREINF.")

Return

/*/{Protheus.doc}RetornaOrdem
Função para verificar a ordem dos campos
@param   cTabela, caracter, nome do alias
@param   aOrdem, array, array com as ordens dos campos
@param   cUpdate, caracter, nome do update
 
@return  cProxOrdem, caracter, retorna proxima ordem do campo

@author Karen Honda 
@since  26/07/2016
		 
/*/
Static Function RetornaOrdem(cTabela, aOrdem, cUpdate)
 
Local aAreaSX3 := SX3->(GetArea())
Local nX:= aScan(aOrdem,{ |x| x[1] == cTabela})
Local nOrdem:= 0 

Default cUpdate :=  " "

If nX > 0
	cProxOrdem:= Soma1(aOrdem[nX][2])
	aOrdem[nX][2]:= cProxOrdem 
Else
	dbSelectArea("SX3")
	dbSetOrder(1)
	If MsSeek(cTabela)
		Do While SX3->X3_ARQUIVO == cTabela .And. !SX3->(Eof())
		  	cOrdem := SX3->X3_ORDEM   
			nOrdem ++
			SX3->(dbSkip())
		Enddo
	Else
		cOrdem := "00"
	EndIf

	If cUpdate $ "REINFFIN" 
   		cProxOrdem := RetAsc(Str(nOrdem+1),2,.T.)
	Else
		cProxOrdem := Soma1(cOrdem) 
	Endif
	aadd(aOrdem,{cTabela,cProxOrdem})
EndIf

SX3->(RestArea(aAreaSX3))

Return cProxOrdem

/*/{Protheus.doc}RetornaOrdem
Função para retornar ordem da tabela buscando uma sequencia livre
@param   cCampo, caracter, nome do cCampo
 
@return  cOrdem, caracter, retorna ordem do campo

@author Karen Honda 
@since  26/07/2016
		 
/*/
Static Function GetOrdem(cCampo)

Local cOrdem := ''
Local aAreaSX3 := SX3->(GetArea())
	
	dbSelectArea("SX3")
	dbSetOrder(2)
	If MsSeek(cCampo)
		cOrdem := SX3->X3_ORDEM		
	EndIf

	SX3->(RestArea(aAreaSX3))

Return cOrdem

/*/{Protheus.doc}ComAtuSX3
Função para a criação da SX3    
@return aSX3, array, array com os registros de campos da SX3 

@author Carlos Capeli
@since  30/08/2016
		 
/*/

Function ComAtuSX3( aOrdem,cUpdate )
Local aSX3      := {}
Local cOrdem		:= ''

//Criação do campo no Fornecedor
If (SA2->(FieldPos('A2_DESPORT')) == 0)
	cOrdem:=RetornaOrdem("SA2",@aOrdem,cUpdate)
Else
   	cOrdem:=GetOrdem('A2_DESPORT')
Endif

AADD( aSX3, {	'SA2'			,cOrdem			,'A2_DESPORT'		,'C' 					,1						,0 ,;
				'Assoc. Desp.', 'Asoc. Depor.'	,'Sports Asso.'	,'Associação Desportiva'	,'Asociación Deportiva','Sports Association',;
				'@!'			,'Pertence("01")',X3_USADO_NORMAL	,''						,''						,1,;
				X3_RES_NORMAL	,'' 				,'' 				,'' 					,'N' 					,'A' ,;
				'R' 			,'' 				,'' 				,'0=Não;1=Sim'		,'0=No;1=Sí'			,'0=No,1=Yes',;
				''				,'' 				,'' 				,'' 					,'8'					,'S'})

//Criação dos campos nos Dados Adicionais do Produto		
If (SB5->(FieldPos('B5_INDCPRB')) == 0)
	cOrdem:=RetornaOrdem("SB5",@aOrdem,cUpdate)
Else
   	cOrdem:=GetOrdem('B5_INDCPRB')
Endif
AADD( aSX3, { 'SB5'			,cOrdem			,'B5_INDCPRB'		,'C' 					,1						,0 ,;
				'Ind. CPRB'	,'Ind. CPRB'		,'Ind. CPRB'		,'Indicador CPRB'		,'Indicador CPRB'		,'CPRB indicator'	,;
				'@!'			,'Pertence("01")',X3_USADO_NORMAL	,''						,''						,1,;
			    X3_RES_NORMAL	,'' 				,'' 				,'' 					,'N' 					,'A',;
			    'R' 			,'' 				,'' 				,'0=Não;1=Sim'		,'0=No;1=Sí'			,'0=No;1=Yes',;
			    ''				,'' 				,'' 				,'' 					,''						,'S'})

If (SB5->(FieldPos('B5_TPESOC')) == 0)
	cOrdem:=RetornaOrdem("SB5",@aOrdem, cUpdate)
Else
  	cOrdem:=GetOrdem('B5_TPESOC')
Endif	
		
AADD( aSX3, { 'SB5'			,cOrdem			,'B5_TPESOC'		,'C' 					,2						,0 ,;
				'Tipo de Serv','Tp servicio'	,'Service type'	,'Classif. Tipo Serviço'	,'Clasif tipo de servicio','Type of service classif',;
				'@!'			,"Vazio() .Or. ExistCpo('SX5','DZ'+ M->B5_TPESOC)",X3_USADO_NORMAL	,''	,'DZ'	,1,;
			    X3_RES_NORMAL	,'' 				,'' 				,'' 					,'N' 					,'A',;
			    'R' 			,'' 				,'' 				,''						,''						,'',;
			    ''				,'' 				,'' 				,'' 					,''						,'S'})

//Criação dos campos nos Itens da Nota Fiscal de Entrada
If (SD1->(FieldPos('D1_ABATALM')) == 0)
	cOrdem:=RetornaOrdem("SD1",@aOrdem, cUpdate)
Else
  	cOrdem:=GetOrdem('D1_ABATALM')
Endif	
		
AADD( aSX3, { 'SD1'			,cOrdem			,'D1_ABATALM'		,'N'					,14						,2 ,;
				'Abat. Alim.'	,'Red. Alim.'		,'Abat. Food'		,'Abatimento Alimentação','Reducción Alimentación','Abatement Food',;
				'@E 99,999,999,999.99',''		,X3_USADO_NORMAL	,''						,''						,1,;
			    X3_RES_NORMAL	,'' 				,'' 				,''						,'N'					,'A',;
			    'R' 			,'' 				,'' 				,''						,''						,'',;
			    ''				,'' 				,'' 				,''						,''						,'S'})

If (SD1->(FieldPos('D1_ABATTRA')) == 0)
	cOrdem:=RetornaOrdem("SD1",@aOrdem, cUpdate)
Else
  	cOrdem:=GetOrdem('D1_ABATTRA')
Endif	
		
AADD( aSX3, { 'SD1'			,cOrdem			,'D1_ABATTRA'		,'N'					,14						,2 ,;
				'Abat. Tran.'	,'Red. Trans.'	,'Abat. Trans.'	,'Abatimento Transporte','Reducción de Transporte','Abatement Transport',;
				'@E 99,999,999,999.99',''		,X3_USADO_NORMAL	,''						,''						,1,;
			    X3_RES_NORMAL	,'' 				,'' 				,''						,'N'					,'A',;
			    'R' 			,'' 				,'' 				,''						,''						,'',;
			    ''				,'' 				,'' 				,''						,''						,'S'})

If (SD1->(FieldPos('D1_VRETSUB')) == 0)
	cOrdem:=RetornaOrdem("SD1",@aOrdem, cUpdate)
Else
  	cOrdem:=GetOrdem('D1_VRETSUB')
Endif	
		
AADD( aSX3, { 'SD1'			,cOrdem			,'D1_VRETSUB'		,'N'					,14						,2 ,;
				'Ret. Sub.'	,'Ret. Subcon.'	,'Sub. Ret.'		,'Retenção Subcontratada','Retención de Subcontratista','Subcontractor Retention',;
				'@E 99,999,999,999.99',''		,X3_USADO_NORMAL	,''						,''						,1,;
			    X3_RES_NORMAL	,'' 				,'' 				,''						,'N'					,'A',;
			    'R' 			,'' 				,'' 				,''						,''						,'',;
			    ''				,'' 				,'' 				,''						,''						,'S'})

If (SD1->(FieldPos('D1_TPREPAS')) == 0)
	cOrdem:=RetornaOrdem("SD1",@aOrdem, cUpdate)
Else
  	cOrdem:=GetOrdem('D1_TPREPAS')
Endif	
		
AADD( aSX3, { 'SD1'			,cOrdem			,'D1_TPREPAS'		,'C'					,1						,0 ,;
				'Tipo Repasse','Tipo Trasf.'	,'Transf. Type'	,'Tipo de Repasse'	,'Tipo de Transferencia','Type of Transfer',;
				'@!'			,'Pertence("12345")',X3_USADO_NORMAL,''					,''						,1,;
			    X3_RES_NORMAL	,'' 				,'' 				,''						,'N'					,'A',;
			    'R' 			,'' 				,'' 				,'1=Patrocínio;2=Licenciamento de marcas e símbolos;3=Publicidade;4=Propaganda;5=Transmissão de espetáculos','1=Patrocinio;2=Concesión de licencias de marcas y símbolos;3=Publicidad;4=Propaganda;5=Difusión de espectáculos','1=Sponsorship;2=Licensing of trademarks and symbols;3=Advertising;4=Propaganda;5=Broadcast shows',;
			    ''				,'A103TpRep()'	,'' 				,''						,''						,'S'})

Return aSx3

/*/{Protheus.doc}ComAtuHelp
Função para atualizar os helps
@return nil 

@author Carlos Capeli 
@since  30/08/2016
		 
/*/
Function ComAtuHelp()
Local aPHelpPor := {}
Local aPHelpEng := {}
Local aPHelpSpa := {}

// Campo novo da SA2
aPHelpPor := {"Indica se é associação desportiva que ",;
				"mantém clube de futebol."}

aPHelpEng := {"Indicates whether sports association ",;
				"that keeps football club."}

aPHelpSpa := {"Indica si asociación deportiva que ",;
				"mantiene el club de fútbol."}

PutHelp("PA2_DESPORT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

// Campos novos da SB5
aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Indicativo de incidência da Contribuição",;
				"Previdenciária sobre a Receita Bruta ",;
				"(CPRB)."}

aPHelpEng := {"Incidence of the social security ",;
				"contribution on gross revenue (CPRB)."}

aPHelpSpa :={"Incidencia de la contribución de la ",;
				"seguridad social sobre los ingresos ",;
				"brutos (CPRB)."}

PutHelp("PB5_INDCPRB",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
aPHelpPor := aPHelpEng := aPHelpSpa := {}		
aPHelpPor := {"Informe o tipo de serviço prestado."}
aPHelpEng := {"Enter type of service provided."}
aPHelpSpa := {"Informe el tipo de servicio prestado."}
						
PutHelp("PB5_TPESOC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//Campos novos da SD1
aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Valor referente a alimentação que será ",;
				"utilizado para abatimento no cálculo do",;
				"INSS."}

aPHelpEng := {"This amount refers to food that will be",;
				"used for deduction in the calculation",;
				"of INSS."}

aPHelpSpa := {"Esta cantidad se refiere a los alimentos",;
				"que se utilizará para la deducción en el",;
				"cálculo del INSS."}
		
PutHelp("PD1_ABATALM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Valor referente a transportes que será ",;
				"utilizado para abatimento no cálculo do",;
				"INSS."}

aPHelpEng := {"This amount refers to transportation",;
				"that will be used for deduction in the",;
				"calculation of INSS."}

aPHelpSpa := {"Esta cantidad se refiere a los",;
				"transportes que se utilizará para la",;
				"deducción en el cálculo del INSS."}
		
PutHelp("PD1_ABATTRA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Valor referente a retenção de serviços",;
				"subcontratados."}

aPHelpEng := {"This amount refers to retention of",;
				"subcontracted services."}

aPHelpSpa := {"Esta cantidad se refiere a la retención",;
				"de los servicios subcontratados."}
		
PutHelp("PD1_VRETSUB",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Tipo de repasse efetuado por associação",;
				"desportiva que mantenha equipe de",;
				"futebol."}

aPHelpEng := {"Transfer type performed by sports",;
				"association which maintains football",;
				"team."}

aPHelpSpa := {"tipo de transferencia realizado por",;
				"la asociación deportiva que mantiene el",;
				"equipo de fútbol."}
		
PutHelp("PD1_TPREPAS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

Return
